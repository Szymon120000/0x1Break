
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6f635c <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv>:
2bd6f635c:     	hint	#27
2bd6f6360:     	sub	sp, sp, #208
2bd6f6364:     	stp	x28, x27, [sp, #112]
2bd6f6368:     	stp	x26, x25, [sp, #128]
2bd6f636c:     	stp	x24, x23, [sp, #144]
2bd6f6370:     	stp	x22, x21, [sp, #160]
2bd6f6374:     	stp	x20, x19, [sp, #176]
2bd6f6378:     	stp	x29, x30, [sp, #192]
2bd6f637c:     	add	x29, sp, #192
2bd6f6380:     	mov	x22, x3
2bd6f6384:     	mov	x21, x2
2bd6f6388:     	mov	x20, x1
2bd6f638c:     	mov	x19, x0
2bd6f6390:     	stur	wzr, [x29, #-84]
2bd6f6394:     	cbz	x0, 0x2bd6f6498 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x13c>
2bd6f6398:     	cbz	x20, 0x2bd6f6498 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x13c>
2bd6f639c:     	cbz	x21, 0x2bd6f6498 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x13c>
2bd6f63a0:     	cbz	x22, 0x2bd6f6498 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x13c>
2bd6f63a4:     	add	x8, x19, #17, lsl #12
2bd6f63a8:     	add	x25, x8, #3336
2bd6f63ac:     	ldr	x8, [x25]
2bd6f63b0:     	cbz	x8, 0x2bd6f65f8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x29c>
2bd6f63b4:     	bl	0x2c01002d0 <_vsnprintf+0x2c01002d0>
2bd6f63b8:     	mov	x23, x0
2bd6f63bc:     	mov	x0, x22
2bd6f63c0:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f63c4:     	cmp	x23, x0
2bd6f63c8:     	b.ne	0x2bd6f6530 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x1d4>
2bd6f63cc:     	ldr	x0, [x25]
2bd6f63d0:     	cbz	x0, 0x2bd6f673c <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x3e0>
2bd6f63d4:     	add	x8, x19, #19, lsl #12
2bd6f63d8:     	add	x24, x8, #376
2bd6f63dc:     	ldr	w2, [x24, #8]
2bd6f63e0:     	mov	x1, x22
2bd6f63e4:     	mov	x3, x24
2bd6f63e8:     	bl	0x2bd738530 <__ZN7AVE_VCP8AllocDPBEPK14__CFDictionaryjPPK9__CFArray>
2bd6f63ec:     	cbz	w0, 0x2bd6f6814 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x4b8>
2bd6f63f0:     	mov	x23, x0
2bd6f63f4:     	mov	w0, #30
2bd6f63f8:     	mov	w1, #4
2bd6f63fc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f6400:     	cbz	w0, 0x2bd6f6ce8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x98c>
2bd6f6404:     	mov	w0, #30
2bd6f6408:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f640c:     	mov	x25, x0
2bd6f6410:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6414:     	mov	x24, x0
2bd6f6418:     	mov	w0, #4
2bd6f641c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6420:     	ldr	x8, [x19, #64]
2bd6f6424:     	cbz	w25, 0x2bd6f6a4c <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x6f0>
2bd6f6428:     	stp	x21, x22, [sp, #72]
2bd6f642c:     	stp	x8, x20, [sp, #56]
2bd6f6430:     	adrp	x25, #638976
2bd6f6434:     	add	x25, x25, #3586
2bd6f6438:     	mov	w26, #6613
2bd6f643c:     	stp	x25, x19, [sp, #40]
2bd6f6440:     	adrp	x27, #761856
2bd6f6444:     	add	x27, x27, #1499
2bd6f6448:     	stp	x27, x26, [sp, #24]
2bd6f644c:     	str	x0, [sp, #16]
2bd6f6450:     	mov	w28, #30
2bd6f6454:     	adrp	x0, #696320
2bd6f6458:     	add	x0, x0, #1630
2bd6f645c:     	stp	x24, x28, [sp]
2bd6f6460:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f6464:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6468:     	mov	x24, x0
2bd6f646c:     	mov	w0, #4
2bd6f6470:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6474:     	ldr	x8, [x19, #64]
2bd6f6478:     	stp	x21, x22, [sp, #72]
2bd6f647c:     	stp	x8, x20, [sp, #56]
2bd6f6480:     	stp	x25, x19, [sp, #40]
2bd6f6484:     	stp	x27, x26, [sp, #24]
2bd6f6488:     	stp	x28, x0, [sp, #8]
2bd6f648c:     	adrp	x1, #696320
2bd6f6490:     	add	x1, x1, #1691
2bd6f6494:     	b	0x2bd6f6a80 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x724>
2bd6f6498:     	mov	w0, #30
2bd6f649c:     	mov	w1, #4
2bd6f64a0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f64a4:     	cbz	w0, 0x2bd6f6734 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x3d8>
2bd6f64a8:     	mov	w0, #30
2bd6f64ac:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f64b0:     	mov	x24, x0
2bd6f64b4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f64b8:     	mov	x23, x0
2bd6f64bc:     	mov	w0, #4
2bd6f64c0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f64c4:     	cbz	w24, 0x2bd6f66f4 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x398>
2bd6f64c8:     	stp	x21, x22, [sp, #64]
2bd6f64cc:     	stp	x19, x20, [sp, #48]
2bd6f64d0:     	adrp	x24, #679936
2bd6f64d4:     	add	x24, x24, #3789
2bd6f64d8:     	mov	w25, #6578
2bd6f64dc:     	stp	x25, x24, [sp, #32]
2bd6f64e0:     	adrp	x26, #761856
2bd6f64e4:     	add	x26, x26, #1499
2bd6f64e8:     	stp	x0, x26, [sp, #16]
2bd6f64ec:     	mov	w27, #30
2bd6f64f0:     	adrp	x0, #643072
2bd6f64f4:     	add	x0, x0, #2616
2bd6f64f8:     	stp	x23, x27, [sp]
2bd6f64fc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f6500:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6504:     	mov	x23, x0
2bd6f6508:     	mov	w0, #4
2bd6f650c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6510:     	stp	x21, x22, [sp, #64]
2bd6f6514:     	stp	x19, x20, [sp, #48]
2bd6f6518:     	stp	x25, x24, [sp, #32]
2bd6f651c:     	stp	x0, x26, [sp, #16]
2bd6f6520:     	adrp	x1, #643072
2bd6f6524:     	add	x1, x1, #2725
2bd6f6528:     	str	x27, [sp, #8]
2bd6f652c:     	b	0x2bd6f6728 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x3cc>
2bd6f6530:     	mov	w0, #30
2bd6f6534:     	mov	w1, #4
2bd6f6538:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f653c:     	cbz	w0, 0x2bd6f680c <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x4b0>
2bd6f6540:     	mov	w0, #30
2bd6f6544:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f6548:     	mov	x25, x0
2bd6f654c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6550:     	mov	x23, x0
2bd6f6554:     	mov	w0, #4
2bd6f6558:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f655c:     	mov	x24, x0
2bd6f6560:     	ldr	x26, [x19, #64]
2bd6f6564:     	mov	x0, x22
2bd6f6568:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f656c:     	cbz	w25, 0x2bd6f67c8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x46c>
2bd6f6570:     	stp	x22, x0, [sp, #80]
2bd6f6574:     	stp	x20, x21, [sp, #64]
2bd6f6578:     	stp	x19, x26, [sp, #48]
2bd6f657c:     	adrp	x8, #696320
2bd6f6580:     	add	x8, x8, #1467
2bd6f6584:     	mov	w26, #6603
2bd6f6588:     	stp	x26, x8, [sp, #32]
2bd6f658c:     	adrp	x27, #761856
2bd6f6590:     	add	x27, x27, #1499
2bd6f6594:     	stp	x24, x27, [sp, #16]
2bd6f6598:     	mov	w28, #30
2bd6f659c:     	adrp	x0, #679936
2bd6f65a0:     	add	x0, x0, #3862
2bd6f65a4:     	stp	x23, x28, [sp]
2bd6f65a8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f65ac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f65b0:     	mov	x23, x0
2bd6f65b4:     	mov	w0, #4
2bd6f65b8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f65bc:     	mov	x24, x0
2bd6f65c0:     	ldr	x25, [x19, #64]
2bd6f65c4:     	mov	x0, x22
2bd6f65c8:     	bl	0x2c00ef880 <_vsnprintf+0x2c00ef880>
2bd6f65cc:     	stp	x22, x0, [sp, #80]
2bd6f65d0:     	stp	x20, x21, [sp, #64]
2bd6f65d4:     	stp	x19, x25, [sp, #48]
2bd6f65d8:     	adrp	x8, #696320
2bd6f65dc:     	add	x8, x8, #1467
2bd6f65e0:     	stp	x26, x8, [sp, #32]
2bd6f65e4:     	stp	x24, x27, [sp, #16]
2bd6f65e8:     	adrp	x1, #679936
2bd6f65ec:     	add	x1, x1, #3974
2bd6f65f0:     	str	x28, [sp, #8]
2bd6f65f4:     	b	0x2bd6f6800 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x4a4>
2bd6f65f8:     	mov	x23, #29896
2bd6f65fc:     	movk	x23, #31218, lsl #16
2bd6f6600:     	movk	x23, #3136, lsl #32
2bd6f6604:     	movk	x23, #264, lsl #48
2bd6f6608:     	mov	w0, #72
2bd6f660c:     	mov	x1, x23
2bd6f6610:     	bl	0x2c0109480 <_vsnprintf+0x2c0109480>
2bd6f6614:     	mov	x24, x0
2bd6f6618:     	bl	0x2bd737680 <__ZN7AVE_VCPC1Ev>
2bd6f661c:     	str	x24, [x25]
2bd6f6620:     	ldr	x1, [x19, #64]
2bd6f6624:     	ldr	w2, [x19, #776]
2bd6f6628:     	ldr	w3, [x19, #748]
2bd6f662c:     	ldr	w4, [x19, #752]
2bd6f6630:     	mov	x0, x24
2bd6f6634:     	bl	0x2bd7379fc <__ZN7AVE_VCP4InitEy14_E_AVE_EncTypeii>
2bd6f6638:     	cbz	w0, 0x2bd6f63b4 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x58>
2bd6f663c:     	mov	x23, x0
2bd6f6640:     	mov	w0, #30
2bd6f6644:     	mov	w1, #4
2bd6f6648:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f664c:     	cbz	w0, 0x2bd6f6ce8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x98c>
2bd6f6650:     	mov	w0, #30
2bd6f6654:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f6658:     	mov	x21, x0
2bd6f665c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6660:     	mov	x20, x0
2bd6f6664:     	mov	w0, #4
2bd6f6668:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f666c:     	ldr	x8, [x19, #64]
2bd6f6670:     	ldr	w9, [x19, #748]
2bd6f6674:     	ldr	w10, [x19, #752]
2bd6f6678:     	cbz	w21, 0x2bd6f6a0c <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x6b0>
2bd6f667c:     	stp	x10, x23, [sp, #72]
2bd6f6680:     	stp	x8, x9, [sp, #56]
2bd6f6684:     	adrp	x21, #638976
2bd6f6688:     	add	x21, x21, #3586
2bd6f668c:     	mov	w22, #6596
2bd6f6690:     	stp	x21, x19, [sp, #40]
2bd6f6694:     	adrp	x24, #761856
2bd6f6698:     	add	x24, x24, #1499
2bd6f669c:     	stp	x24, x22, [sp, #24]
2bd6f66a0:     	str	x0, [sp, #16]
2bd6f66a4:     	mov	w25, #30
2bd6f66a8:     	adrp	x0, #638976
2bd6f66ac:     	add	x0, x0, #3732
2bd6f66b0:     	stp	x20, x25, [sp]
2bd6f66b4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f66b8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f66bc:     	mov	x20, x0
2bd6f66c0:     	mov	w0, #4
2bd6f66c4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f66c8:     	ldr	x8, [x19, #64]
2bd6f66cc:     	ldr	w9, [x19, #748]
2bd6f66d0:     	ldr	w10, [x19, #752]
2bd6f66d4:     	stp	x10, x23, [sp, #72]
2bd6f66d8:     	stp	x8, x9, [sp, #56]
2bd6f66dc:     	stp	x21, x19, [sp, #40]
2bd6f66e0:     	stp	x24, x22, [sp, #24]
2bd6f66e4:     	stp	x25, x0, [sp, #8]
2bd6f66e8:     	adrp	x1, #638976
2bd6f66ec:     	add	x1, x1, #3800
2bd6f66f0:     	b	0x2bd6f6a44 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x6e8>
2bd6f66f4:     	stp	x21, x22, [sp, #64]
2bd6f66f8:     	stp	x19, x20, [sp, #48]
2bd6f66fc:     	adrp	x8, #679936
2bd6f6700:     	add	x8, x8, #3789
2bd6f6704:     	mov	w9, #6578
2bd6f6708:     	stp	x9, x8, [sp, #32]
2bd6f670c:     	adrp	x8, #761856
2bd6f6710:     	add	x8, x8, #1499
2bd6f6714:     	stp	x0, x8, [sp, #16]
2bd6f6718:     	mov	w8, #30
2bd6f671c:     	adrp	x1, #643072
2bd6f6720:     	add	x1, x1, #2725
2bd6f6724:     	str	x8, [sp, #8]
2bd6f6728:     	str	x23, [sp]
2bd6f672c:     	mov	w0, #3
2bd6f6730:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f6734:     	mov	w23, #-1001
2bd6f6738:     	b	0x2bd6f6ce8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x98c>
2bd6f673c:     	mov	w0, #30
2bd6f6740:     	mov	w1, #4
2bd6f6744:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f6748:     	cbz	w0, 0x2bd6f6ac0 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x764>
2bd6f674c:     	mov	w0, #30
2bd6f6750:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f6754:     	mov	x21, x0
2bd6f6758:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f675c:     	mov	x20, x0
2bd6f6760:     	mov	w0, #4
2bd6f6764:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6768:     	cbz	w21, 0x2bd6f6a88 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x72c>
2bd6f676c:     	adrp	x21, #696320
2bd6f6770:     	add	x21, x21, #1561
2bd6f6774:     	mov	w22, #6606
2bd6f6778:     	stp	x21, x19, [sp, #40]
2bd6f677c:     	adrp	x23, #761856
2bd6f6780:     	add	x23, x23, #1499
2bd6f6784:     	stp	x23, x22, [sp, #24]
2bd6f6788:     	str	x0, [sp, #16]
2bd6f678c:     	mov	w24, #30
2bd6f6790:     	adrp	x0, #696320
2bd6f6794:     	add	x0, x0, #1514
2bd6f6798:     	stp	x20, x24, [sp]
2bd6f679c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f67a0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f67a4:     	mov	x20, x0
2bd6f67a8:     	mov	w0, #4
2bd6f67ac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f67b0:     	stp	x21, x19, [sp, #40]
2bd6f67b4:     	stp	x23, x22, [sp, #24]
2bd6f67b8:     	stp	x24, x0, [sp, #8]
2bd6f67bc:     	adrp	x1, #696320
2bd6f67c0:     	add	x1, x1, #1584
2bd6f67c4:     	b	0x2bd6f6ab4 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x758>
2bd6f67c8:     	stp	x22, x0, [sp, #80]
2bd6f67cc:     	stp	x20, x21, [sp, #64]
2bd6f67d0:     	stp	x19, x26, [sp, #48]
2bd6f67d4:     	adrp	x8, #696320
2bd6f67d8:     	add	x8, x8, #1467
2bd6f67dc:     	mov	w9, #6603
2bd6f67e0:     	stp	x9, x8, [sp, #32]
2bd6f67e4:     	adrp	x8, #761856
2bd6f67e8:     	add	x8, x8, #1499
2bd6f67ec:     	stp	x24, x8, [sp, #16]
2bd6f67f0:     	mov	w8, #30
2bd6f67f4:     	adrp	x1, #679936
2bd6f67f8:     	add	x1, x1, #3974
2bd6f67fc:     	str	x8, [sp, #8]
2bd6f6800:     	str	x23, [sp]
2bd6f6804:     	mov	w0, #3
2bd6f6808:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f680c:     	mov	w23, #-2003
2bd6f6810:     	b	0x2bd6f6ce8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x98c>
2bd6f6814:     	adrp	x8, #177778688
2bd6f6818:     	ldr	x8, [x8, #4000]
2bd6f681c:     	ldr	x1, [x8]
2bd6f6820:     	mov	x0, x22
2bd6f6824:     	bl	0x2c00f0190 <_vsnprintf+0x2c00f0190>
2bd6f6828:     	sub	x2, x29, #84
2bd6f682c:     	mov	w1, #3
2bd6f6830:     	bl	0x2c00ef8b0 <_vsnprintf+0x2c00ef8b0>
2bd6f6834:     	ldur	w8, [x29, #-84]
2bd6f6838:     	str	w8, [x25, #1860]
2bd6f683c:     	adrp	x8, #177778688
2bd6f6840:     	ldr	x8, [x8, #3992]
2bd6f6844:     	ldr	x1, [x8]
2bd6f6848:     	mov	x0, x22
2bd6f684c:     	bl	0x2c00f0190 <_vsnprintf+0x2c00f0190>
2bd6f6850:     	bl	0x2c00ef4e0 <_vsnprintf+0x2c00ef4e0>
2bd6f6854:     	str	w0, [x25, #1856]
2bd6f6858:     	ldr	x8, [x19, #1704]
2bd6f685c:     	and	x8, x8, #0xfffffffffffbffff
2bd6f6860:     	cmp	w0, #0
2bd6f6864:     	mov	w9, #262144
2bd6f6868:     	csel	x9, xzr, x9, eq
2bd6f686c:     	orr	x8, x8, x9
2bd6f6870:     	str	x8, [x19, #1704]
2bd6f6874:     	ldur	w8, [x29, #-84]
2bd6f6878:     	cbz	w8, 0x2bd6f6ac8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x76c>
2bd6f687c:     	mov	x23, x0
2bd6f6880:     	ldr	x0, [x24]
2bd6f6884:     	bl	0x2c00f5180 <_vsnprintf+0x2c00f5180>
2bd6f6888:     	ldur	w8, [x29, #-84]
2bd6f688c:     	lsl	w9, w8, w23
2bd6f6890:     	cmp	x0, w9, sxtw
2bd6f6894:     	b.ne	0x2bd6f6b28 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x7cc>
2bd6f6898:     	mov	w9, #1
2bd6f689c:     	strb	w9, [x19, #2912]
2bd6f68a0:     	str	w8, [x19, #2916]
2bd6f68a4:     	cmp	w8, #1
2bd6f68a8:     	b.lt	0x2bd6f6a04 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x6a8>
2bd6f68ac:     	mov	x21, #0
2bd6f68b0:     	add	x28, x19, #2920
2bd6f68b4:     	add	x22, x19, #2988
2bd6f68b8:     	mov	w25, #30
2bd6f68bc:     	ldr	x0, [x24]
2bd6f68c0:     	mov	x1, x21
2bd6f68c4:     	bl	0x2c00f51a0 <_vsnprintf+0x2c00f51a0>
2bd6f68c8:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd6f68cc:     	str	w0, [x28, x21, lsl #2]
2bd6f68d0:     	mov	w0, #30
2bd6f68d4:     	mov	w1, #6
2bd6f68d8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f68dc:     	cbz	w0, 0x2bd6f694c <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x5f0>
2bd6f68e0:     	mov	w0, #30
2bd6f68e4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f68e8:     	mov	x27, x0
2bd6f68ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f68f0:     	mov	x26, x0
2bd6f68f4:     	mov	w0, #6
2bd6f68f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f68fc:     	ldr	w8, [x28, x21, lsl #2]
2bd6f6900:     	cbz	w27, 0x2bd6f6930 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x5d4>
2bd6f6904:     	stp	x21, x8, [sp, #24]
2bd6f6908:     	stp	x25, x0, [sp, #8]
2bd6f690c:     	str	x26, [sp]
2bd6f6910:     	adrp	x0, #761856
2bd6f6914:     	add	x0, x0, #1693
2bd6f6918:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f691c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6920:     	mov	x26, x0
2bd6f6924:     	mov	w0, #6
2bd6f6928:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f692c:     	ldr	w8, [x28, x21, lsl #2]
2bd6f6930:     	stp	x21, x8, [sp, #24]
2bd6f6934:     	stp	x25, x0, [sp, #8]
2bd6f6938:     	str	x26, [sp]
2bd6f693c:     	mov	w0, #3
2bd6f6940:     	adrp	x1, #761856
2bd6f6944:     	add	x1, x1, #1755
2bd6f6948:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f694c:     	cbz	w23, 0x2bd6f69f4 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x698>
2bd6f6950:     	ldr	x0, [x24]
2bd6f6954:     	ldursw	x8, [x29, #-84]
2bd6f6958:     	add	x1, x21, x8
2bd6f695c:     	bl	0x2c00f51a0 <_vsnprintf+0x2c00f51a0>
2bd6f6960:     	bl	0x2c0102cd0 <_vsnprintf+0x2c0102cd0>
2bd6f6964:     	str	w0, [x22, x21, lsl #2]
2bd6f6968:     	mov	w0, #30
2bd6f696c:     	mov	w1, #6
2bd6f6970:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f6974:     	cbz	w0, 0x2bd6f69f4 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x698>
2bd6f6978:     	mov	w0, #30
2bd6f697c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f6980:     	mov	x27, x0
2bd6f6984:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6988:     	mov	x26, x0
2bd6f698c:     	mov	w0, #6
2bd6f6990:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6994:     	ldur	w8, [x29, #-84]
2bd6f6998:     	add	x8, x21, x8
2bd6f699c:     	ldr	w9, [x22, x21, lsl #2]
2bd6f69a0:     	cbz	w27, 0x2bd6f69d8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x67c>
2bd6f69a4:     	stp	x8, x9, [sp, #24]
2bd6f69a8:     	stp	x25, x0, [sp, #8]
2bd6f69ac:     	str	x26, [sp]
2bd6f69b0:     	adrp	x0, #761856
2bd6f69b4:     	add	x0, x0, #1693
2bd6f69b8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f69bc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f69c0:     	mov	x26, x0
2bd6f69c4:     	mov	w0, #6
2bd6f69c8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f69cc:     	ldur	w8, [x29, #-84]
2bd6f69d0:     	add	x8, x21, x8
2bd6f69d4:     	ldr	w9, [x22, x21, lsl #2]
2bd6f69d8:     	stp	x8, x9, [sp, #24]
2bd6f69dc:     	stp	x25, x0, [sp, #8]
2bd6f69e0:     	str	x26, [sp]
2bd6f69e4:     	mov	w0, #3
2bd6f69e8:     	adrp	x1, #761856
2bd6f69ec:     	add	x1, x1, #1755
2bd6f69f0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f69f4:     	add	x21, x21, #1
2bd6f69f8:     	ldursw	x8, [x29, #-84]
2bd6f69fc:     	cmp	x21, x8
2bd6f6a00:     	b.lt	0x2bd6f68bc <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x560>
2bd6f6a04:     	mov	w23, #0
2bd6f6a08:     	b	0x2bd6f6c34 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x8d8>
2bd6f6a0c:     	mov	x11, x23
2bd6f6a10:     	stp	x10, x11, [sp, #72]
2bd6f6a14:     	stp	x8, x9, [sp, #56]
2bd6f6a18:     	adrp	x8, #638976
2bd6f6a1c:     	add	x8, x8, #3586
2bd6f6a20:     	mov	w9, #6596
2bd6f6a24:     	stp	x8, x19, [sp, #40]
2bd6f6a28:     	adrp	x8, #761856
2bd6f6a2c:     	add	x8, x8, #1499
2bd6f6a30:     	stp	x8, x9, [sp, #24]
2bd6f6a34:     	mov	w8, #30
2bd6f6a38:     	adrp	x1, #638976
2bd6f6a3c:     	add	x1, x1, #3800
2bd6f6a40:     	stp	x8, x0, [sp, #8]
2bd6f6a44:     	str	x20, [sp]
2bd6f6a48:     	b	0x2bd6f6ce0 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x984>
2bd6f6a4c:     	stp	x21, x22, [sp, #72]
2bd6f6a50:     	stp	x8, x20, [sp, #56]
2bd6f6a54:     	adrp	x8, #638976
2bd6f6a58:     	add	x8, x8, #3586
2bd6f6a5c:     	mov	w9, #6613
2bd6f6a60:     	stp	x8, x19, [sp, #40]
2bd6f6a64:     	adrp	x8, #761856
2bd6f6a68:     	add	x8, x8, #1499
2bd6f6a6c:     	stp	x8, x9, [sp, #24]
2bd6f6a70:     	mov	w8, #30
2bd6f6a74:     	adrp	x1, #696320
2bd6f6a78:     	add	x1, x1, #1691
2bd6f6a7c:     	stp	x8, x0, [sp, #8]
2bd6f6a80:     	str	x24, [sp]
2bd6f6a84:     	b	0x2bd6f6ce0 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x984>
2bd6f6a88:     	adrp	x8, #696320
2bd6f6a8c:     	add	x8, x8, #1561
2bd6f6a90:     	mov	w9, #6606
2bd6f6a94:     	stp	x8, x19, [sp, #40]
2bd6f6a98:     	adrp	x8, #761856
2bd6f6a9c:     	add	x8, x8, #1499
2bd6f6aa0:     	stp	x8, x9, [sp, #24]
2bd6f6aa4:     	mov	w8, #30
2bd6f6aa8:     	adrp	x1, #696320
2bd6f6aac:     	add	x1, x1, #1584
2bd6f6ab0:     	stp	x8, x0, [sp, #8]
2bd6f6ab4:     	str	x20, [sp]
2bd6f6ab8:     	mov	w0, #3
2bd6f6abc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f6ac0:     	mov	w23, #-1015
2bd6f6ac4:     	b	0x2bd6f6ce8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x98c>
2bd6f6ac8:     	mov	w0, #30
2bd6f6acc:     	mov	w1, #6
2bd6f6ad0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f6ad4:     	cbz	w0, 0x2bd6f6bd4 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x878>
2bd6f6ad8:     	mov	w0, #30
2bd6f6adc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f6ae0:     	mov	x22, x0
2bd6f6ae4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6ae8:     	mov	x21, x0
2bd6f6aec:     	mov	w0, #6
2bd6f6af0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6af4:     	cbz	w22, 0x2bd6f6bb8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x85c>
2bd6f6af8:     	mov	w22, #30
2bd6f6afc:     	stp	x22, x0, [sp, #8]
2bd6f6b00:     	str	x21, [sp]
2bd6f6b04:     	adrp	x0, #761856
2bd6f6b08:     	add	x0, x0, #1532
2bd6f6b0c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f6b10:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6b14:     	mov	x21, x0
2bd6f6b18:     	mov	w0, #6
2bd6f6b1c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6b20:     	stp	x22, x0, [sp, #8]
2bd6f6b24:     	b	0x2bd6f6bc0 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x864>
2bd6f6b28:     	mov	w0, #30
2bd6f6b2c:     	mov	w1, #4
2bd6f6b30:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f6b34:     	cbz	w0, 0x2bd6f6c20 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x8c4>
2bd6f6b38:     	mov	w0, #30
2bd6f6b3c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f6b40:     	mov	x24, x0
2bd6f6b44:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6b48:     	mov	x23, x0
2bd6f6b4c:     	mov	w0, #4
2bd6f6b50:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6b54:     	ldur	w8, [x29, #-84]
2bd6f6b58:     	cbz	w24, 0x2bd6f6bec <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x890>
2bd6f6b5c:     	mov	w24, #-2004
2bd6f6b60:     	stp	x8, x24, [sp, #40]
2bd6f6b64:     	mov	w25, #6668
2bd6f6b68:     	adrp	x26, #761856
2bd6f6b6c:     	add	x26, x26, #1499
2bd6f6b70:     	stp	x26, x25, [sp, #24]
2bd6f6b74:     	str	x0, [sp, #16]
2bd6f6b78:     	mov	w27, #30
2bd6f6b7c:     	adrp	x0, #761856
2bd6f6b80:     	add	x0, x0, #1816
2bd6f6b84:     	stp	x23, x27, [sp]
2bd6f6b88:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f6b8c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6b90:     	mov	x23, x0
2bd6f6b94:     	mov	w0, #4
2bd6f6b98:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6b9c:     	ldur	w8, [x29, #-84]
2bd6f6ba0:     	stp	x8, x24, [sp, #40]
2bd6f6ba4:     	stp	x26, x25, [sp, #24]
2bd6f6ba8:     	stp	x27, x0, [sp, #8]
2bd6f6bac:     	adrp	x1, #761856
2bd6f6bb0:     	add	x1, x1, #1851
2bd6f6bb4:     	b	0x2bd6f6c14 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x8b8>
2bd6f6bb8:     	mov	w8, #30
2bd6f6bbc:     	stp	x8, x0, [sp, #8]
2bd6f6bc0:     	str	x21, [sp]
2bd6f6bc4:     	adrp	x1, #761856
2bd6f6bc8:     	add	x1, x1, #1613
2bd6f6bcc:     	mov	w0, #3
2bd6f6bd0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f6bd4:     	mov	w23, #0
2bd6f6bd8:     	mov	w8, #1
2bd6f6bdc:     	strb	w8, [x19, #2912]
2bd6f6be0:     	ldur	w8, [x29, #-84]
2bd6f6be4:     	str	w8, [x19, #2916]
2bd6f6be8:     	b	0x2bd6f6c34 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x8d8>
2bd6f6bec:     	mov	w9, #-2004
2bd6f6bf0:     	stp	x8, x9, [sp, #40]
2bd6f6bf4:     	mov	w9, #6668
2bd6f6bf8:     	adrp	x8, #761856
2bd6f6bfc:     	add	x8, x8, #1499
2bd6f6c00:     	stp	x8, x9, [sp, #24]
2bd6f6c04:     	mov	w8, #30
2bd6f6c08:     	adrp	x1, #761856
2bd6f6c0c:     	add	x1, x1, #1851
2bd6f6c10:     	stp	x8, x0, [sp, #8]
2bd6f6c14:     	str	x23, [sp]
2bd6f6c18:     	mov	w0, #3
2bd6f6c1c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f6c20:     	mov	x0, x21
2bd6f6c24:     	bl	0x2c0109030 <_vsnprintf+0x2c0109030>
2bd6f6c28:     	mov	x0, x22
2bd6f6c2c:     	bl	0x2c0109030 <_vsnprintf+0x2c0109030>
2bd6f6c30:     	mov	w23, #-2004
2bd6f6c34:     	mov	w0, #30
2bd6f6c38:     	mov	w1, #7
2bd6f6c3c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6f6c40:     	cbz	w0, 0x2bd6f6ce8 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x98c>
2bd6f6c44:     	mov	w0, #30
2bd6f6c48:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6f6c4c:     	mov	x22, x0
2bd6f6c50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6c54:     	mov	x21, x0
2bd6f6c58:     	mov	w0, #7
2bd6f6c5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6c60:     	ldr	x8, [x19, #64]
2bd6f6c64:     	ldr	x9, [x20]
2bd6f6c68:     	ldur	w10, [x29, #-84]
2bd6f6c6c:     	cbz	w22, 0x2bd6f6cc4 <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x968>
2bd6f6c70:     	stp	x9, x10, [sp, #40]
2bd6f6c74:     	stp	x19, x8, [sp, #24]
2bd6f6c78:     	str	x0, [sp, #16]
2bd6f6c7c:     	mov	w22, #30
2bd6f6c80:     	adrp	x0, #696320
2bd6f6c84:     	add	x0, x0, #1098
2bd6f6c88:     	stp	x21, x22, [sp]
2bd6f6c8c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6f6c90:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6f6c94:     	mov	x21, x0
2bd6f6c98:     	mov	w0, #7
2bd6f6c9c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6f6ca0:     	ldr	x8, [x19, #64]
2bd6f6ca4:     	ldr	x9, [x20]
2bd6f6ca8:     	ldur	w10, [x29, #-84]
2bd6f6cac:     	stp	x9, x10, [sp, #40]
2bd6f6cb0:     	stp	x19, x8, [sp, #24]
2bd6f6cb4:     	stp	x22, x0, [sp, #8]
2bd6f6cb8:     	adrp	x1, #696320
2bd6f6cbc:     	add	x1, x1, #1138
2bd6f6cc0:     	b	0x2bd6f6cdc <__Z32AVE_Prop_HEVC_SetDPBRequirementsPvS_PK10__CFStringPKv+0x980>
2bd6f6cc4:     	stp	x9, x10, [sp, #40]
2bd6f6cc8:     	stp	x19, x8, [sp, #24]
2bd6f6ccc:     	mov	w8, #30
2bd6f6cd0:     	adrp	x1, #696320
2bd6f6cd4:     	add	x1, x1, #1138
2bd6f6cd8:     	stp	x8, x0, [sp, #8]
2bd6f6cdc:     	str	x21, [sp]
2bd6f6ce0:     	mov	w0, #3
2bd6f6ce4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6f6ce8:     	mov	x0, x23
2bd6f6cec:     	ldp	x29, x30, [sp, #192]
2bd6f6cf0:     	ldp	x20, x19, [sp, #176]
2bd6f6cf4:     	ldp	x22, x21, [sp, #160]
2bd6f6cf8:     	ldp	x24, x23, [sp, #144]
2bd6f6cfc:     	ldp	x26, x25, [sp, #128]
2bd6f6d00:     	ldp	x28, x27, [sp, #112]
2bd6f6d04:     	add	sp, sp, #208
2bd6f6d08:     	<unknown>
2bd6f6d0c:     	mov	x19, x0
2bd6f6d10:     	mov	x0, x24
2bd6f6d14:     	mov	x1, x23
2bd6f6d18:     	bl	0x2c0109460 <_vsnprintf+0x2c0109460>
2bd6f6d1c:     	mov	x0, x19
2bd6f6d20:     	bl	0x2c00e6200 <_vsnprintf+0x2c00e6200>
