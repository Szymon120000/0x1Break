00000002bd66b56c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process>:
2bd66b56c:     	hint	#27
2bd66b570:     	sub	sp, sp, #192
2bd66b574:     	stp	x28, x27, [sp, #96]
2bd66b578:     	stp	x26, x25, [sp, #112]
2bd66b57c:     	stp	x24, x23, [sp, #128]
2bd66b580:     	stp	x22, x21, [sp, #144]
2bd66b584:     	stp	x20, x19, [sp, #160]
2bd66b588:     	stp	x29, x30, [sp, #176]
2bd66b58c:     	add	x29, sp, #176
2bd66b590:     	mov	x21, x2
2bd66b594:     	mov	x20, x1
2bd66b598:     	mov	x19, x0
2bd66b59c:     	mov	w0, #36
2bd66b5a0:     	mov	w1, #8
2bd66b5a4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66b5a8:     	cbz	w0, 0x2bd66b67c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x110>
2bd66b5ac:     	mov	w0, #36
2bd66b5b0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66b5b4:     	mov	x23, x0
2bd66b5b8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b5bc:     	mov	x22, x0
2bd66b5c0:     	mov	w0, #8
2bd66b5c4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b5c8:     	ldr	x8, [x19]
2bd66b5cc:     	ldr	x9, [x19, #40]
2bd66b5d0:     	cbz	w23, 0x2bd66b640 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0xd4>
2bd66b5d4:     	stp	x20, x21, [sp, #64]
2bd66b5d8:     	stp	x8, x9, [sp, #48]
2bd66b5dc:     	adrp	x23, #1388544
2bd66b5e0:     	add	x23, x23, #2587
2bd66b5e4:     	stp	x23, x19, [sp, #32]
2bd66b5e8:     	adrp	x24, #1392640
2bd66b5ec:     	add	x24, x24, #2408
2bd66b5f0:     	stp	x0, x24, [sp, #16]
2bd66b5f4:     	mov	w25, #36
2bd66b5f8:     	adrp	x0, #1388544
2bd66b5fc:     	add	x0, x0, #943
2bd66b600:     	stp	x22, x25, [sp]
2bd66b604:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66b608:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b60c:     	mov	x22, x0
2bd66b610:     	mov	w0, #8
2bd66b614:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b618:     	ldr	x8, [x19]
2bd66b61c:     	ldr	x9, [x19, #40]
2bd66b620:     	stp	x20, x21, [sp, #64]
2bd66b624:     	stp	x8, x9, [sp, #48]
2bd66b628:     	stp	x23, x19, [sp, #32]
2bd66b62c:     	stp	x0, x24, [sp, #16]
2bd66b630:     	adrp	x1, #1388544
2bd66b634:     	add	x1, x1, #990
2bd66b638:     	str	x25, [sp, #8]
2bd66b63c:     	b	0x2bd66b670 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x104>
2bd66b640:     	stp	x20, x21, [sp, #64]
2bd66b644:     	stp	x8, x9, [sp, #48]
2bd66b648:     	adrp	x8, #1388544
2bd66b64c:     	add	x8, x8, #2587
2bd66b650:     	stp	x8, x19, [sp, #32]
2bd66b654:     	adrp	x8, #1392640
2bd66b658:     	add	x8, x8, #2408
2bd66b65c:     	stp	x0, x8, [sp, #16]
2bd66b660:     	mov	w8, #36
2bd66b664:     	adrp	x1, #1388544
2bd66b668:     	add	x1, x1, #990
2bd66b66c:     	str	x8, [sp, #8]
2bd66b670:     	str	x22, [sp]
2bd66b674:     	mov	w0, #3
2bd66b678:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66b67c:     	cbz	x20, 0x2bd66b764 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x1f8>
2bd66b680:     	cbz	x21, 0x2bd66b764 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x1f8>
2bd66b684:     	ldr	x0, [x19, #40]
2bd66b688:     	mov	x1, x20
2bd66b68c:     	mov	x2, x21
2bd66b690:     	bl	0x2bd66b9e0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process>
2bd66b694:     	mov	x22, x0
2bd66b698:     	cbz	w0, 0x2bd66b824 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x2b8>
2bd66b69c:     	mov	w23, #4
2bd66b6a0:     	mov	w0, #36
2bd66b6a4:     	mov	w1, #4
2bd66b6a8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66b6ac:     	cbz	w0, 0x2bd66b87c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x310>
2bd66b6b0:     	mov	w0, #36
2bd66b6b4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66b6b8:     	mov	x24, x0
2bd66b6bc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b6c0:     	mov	x23, x0
2bd66b6c4:     	mov	w0, #4
2bd66b6c8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b6cc:     	ldr	x8, [x19]
2bd66b6d0:     	cbz	w24, 0x2bd66b98c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x420>
2bd66b6d4:     	stp	x21, x22, [sp, #80]
2bd66b6d8:     	adrp	x9, #1208320
2bd66b6dc:     	add	x9, x9, #3586
2bd66b6e0:     	stp	x8, x20, [sp, #64]
2bd66b6e4:     	stp	x9, x19, [sp, #48]
2bd66b6e8:     	mov	w26, #907
2bd66b6ec:     	adrp	x27, #1388544
2bd66b6f0:     	add	x27, x27, #2587
2bd66b6f4:     	stp	x27, x26, [sp, #32]
2bd66b6f8:     	adrp	x28, #1392640
2bd66b6fc:     	add	x28, x28, #2408
2bd66b700:     	stp	x0, x28, [sp, #16]
2bd66b704:     	mov	w25, #36
2bd66b708:     	adrp	x0, #1388544
2bd66b70c:     	add	x0, x0, #2597
2bd66b710:     	stp	x23, x25, [sp]
2bd66b714:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66b718:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b71c:     	mov	x24, x0
2bd66b720:     	mov	w23, #4
2bd66b724:     	mov	w0, #4
2bd66b728:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b72c:     	ldr	x8, [x19]
2bd66b730:     	stp	x21, x22, [sp, #80]
2bd66b734:     	stp	x8, x20, [sp, #64]
2bd66b738:     	adrp	x8, #1208320
2bd66b73c:     	add	x8, x8, #3586
2bd66b740:     	stp	x8, x19, [sp, #48]
2bd66b744:     	stp	x27, x26, [sp, #32]
2bd66b748:     	stp	x0, x28, [sp, #16]
2bd66b74c:     	adrp	x1, #1388544
2bd66b750:     	add	x1, x1, #2662
2bd66b754:     	stp	x24, x25, [sp]
2bd66b758:     	mov	w0, #3
2bd66b75c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66b760:     	b	0x2bd66b87c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x310>
2bd66b764:     	mov	w23, #4
2bd66b768:     	mov	w0, #36
2bd66b76c:     	mov	w1, #4
2bd66b770:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66b774:     	cbz	w0, 0x2bd66b878 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x30c>
2bd66b778:     	mov	w0, #36
2bd66b77c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66b780:     	mov	x23, x0
2bd66b784:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b788:     	mov	x22, x0
2bd66b78c:     	mov	w0, #4
2bd66b790:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b794:     	ldr	x8, [x19]
2bd66b798:     	cbz	w23, 0x2bd66b82c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x2c0>
2bd66b79c:     	stp	x20, x21, [sp, #72]
2bd66b7a0:     	adrp	x24, #1388544
2bd66b7a4:     	add	x24, x24, #1869
2bd66b7a8:     	stp	x19, x8, [sp, #56]
2bd66b7ac:     	mov	w25, #903
2bd66b7b0:     	adrp	x26, #1388544
2bd66b7b4:     	add	x26, x26, #2587
2bd66b7b8:     	stp	x25, x24, [sp, #40]
2bd66b7bc:     	adrp	x27, #1392640
2bd66b7c0:     	add	x27, x27, #2408
2bd66b7c4:     	stp	x27, x26, [sp, #24]
2bd66b7c8:     	str	x0, [sp, #16]
2bd66b7cc:     	mov	w28, #36
2bd66b7d0:     	adrp	x0, #1388544
2bd66b7d4:     	add	x0, x0, #1036
2bd66b7d8:     	stp	x22, x28, [sp]
2bd66b7dc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66b7e0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b7e4:     	mov	x22, x0
2bd66b7e8:     	mov	w23, #4
2bd66b7ec:     	mov	w0, #4
2bd66b7f0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b7f4:     	ldr	x8, [x19]
2bd66b7f8:     	stp	x20, x21, [sp, #72]
2bd66b7fc:     	stp	x19, x8, [sp, #56]
2bd66b800:     	stp	x25, x24, [sp, #40]
2bd66b804:     	stp	x27, x26, [sp, #24]
2bd66b808:     	stp	x28, x0, [sp, #8]
2bd66b80c:     	adrp	x1, #1388544
2bd66b810:     	add	x1, x1, #1132
2bd66b814:     	str	x22, [sp]
2bd66b818:     	mov	w0, #3
2bd66b81c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66b820:     	b	0x2bd66b878 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x30c>
2bd66b824:     	mov	w23, #8
2bd66b828:     	b	0x2bd66b87c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x310>
2bd66b82c:     	stp	x20, x21, [sp, #72]
2bd66b830:     	stp	x19, x8, [sp, #56]
2bd66b834:     	adrp	x8, #1388544
2bd66b838:     	add	x10, x8, #1869
2bd66b83c:     	mov	w8, #903
2bd66b840:     	adrp	x9, #1388544
2bd66b844:     	add	x9, x9, #2587
2bd66b848:     	stp	x8, x10, [sp, #40]
2bd66b84c:     	adrp	x8, #1392640
2bd66b850:     	add	x8, x8, #2408
2bd66b854:     	stp	x8, x9, [sp, #24]
2bd66b858:     	mov	w8, #36
2bd66b85c:     	adrp	x1, #1388544
2bd66b860:     	add	x1, x1, #1132
2bd66b864:     	stp	x8, x0, [sp, #8]
2bd66b868:     	str	x22, [sp]
2bd66b86c:     	mov	w0, #3
2bd66b870:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66b874:     	mov	w23, #4
2bd66b878:     	mov	w22, #-1001
2bd66b87c:     	mov	w0, #36
2bd66b880:     	mov	x1, x23
2bd66b884:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66b888:     	cbz	w0, 0x2bd66b968 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x3fc>
2bd66b88c:     	mov	w0, #36
2bd66b890:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66b894:     	mov	x25, x0
2bd66b898:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b89c:     	mov	x24, x0
2bd66b8a0:     	mov	x0, x23
2bd66b8a4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b8a8:     	ldr	x8, [x19]
2bd66b8ac:     	ldr	x9, [x19, #40]
2bd66b8b0:     	cbz	w25, 0x2bd66b928 <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x3bc>
2bd66b8b4:     	mov	x25, x22
2bd66b8b8:     	stp	x21, x25, [sp, #72]
2bd66b8bc:     	stp	x9, x20, [sp, #56]
2bd66b8c0:     	stp	x19, x8, [sp, #40]
2bd66b8c4:     	adrp	x26, #1388544
2bd66b8c8:     	add	x26, x26, #2587
2bd66b8cc:     	adrp	x27, #1392640
2bd66b8d0:     	add	x27, x27, #2408
2bd66b8d4:     	stp	x27, x26, [sp, #24]
2bd66b8d8:     	str	x0, [sp, #16]
2bd66b8dc:     	mov	w28, #36
2bd66b8e0:     	adrp	x0, #1388544
2bd66b8e4:     	add	x0, x0, #1193
2bd66b8e8:     	stp	x24, x28, [sp]
2bd66b8ec:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66b8f0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66b8f4:     	mov	x24, x0
2bd66b8f8:     	mov	x0, x23
2bd66b8fc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66b900:     	ldr	x8, [x19]
2bd66b904:     	ldr	x9, [x19, #40]
2bd66b908:     	stp	x21, x25, [sp, #72]
2bd66b90c:     	stp	x9, x20, [sp, #56]
2bd66b910:     	stp	x19, x8, [sp, #40]
2bd66b914:     	stp	x27, x26, [sp, #24]
2bd66b918:     	stp	x28, x0, [sp, #8]
2bd66b91c:     	adrp	x1, #1388544
2bd66b920:     	add	x1, x1, #1242
2bd66b924:     	b	0x2bd66b95c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x3f0>
2bd66b928:     	mov	x10, x22
2bd66b92c:     	stp	x21, x10, [sp, #72]
2bd66b930:     	stp	x9, x20, [sp, #56]
2bd66b934:     	stp	x19, x8, [sp, #40]
2bd66b938:     	adrp	x8, #1388544
2bd66b93c:     	add	x9, x8, #2587
2bd66b940:     	adrp	x8, #1392640
2bd66b944:     	add	x8, x8, #2408
2bd66b948:     	stp	x8, x9, [sp, #24]
2bd66b94c:     	mov	w8, #36
2bd66b950:     	adrp	x1, #1388544
2bd66b954:     	add	x1, x1, #1242
2bd66b958:     	stp	x8, x0, [sp, #8]
2bd66b95c:     	str	x24, [sp]
2bd66b960:     	mov	w0, #3
2bd66b964:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66b968:     	mov	x0, x22
2bd66b96c:     	ldp	x29, x30, [sp, #176]
2bd66b970:     	ldp	x20, x19, [sp, #160]
2bd66b974:     	ldp	x22, x21, [sp, #144]
2bd66b978:     	ldp	x24, x23, [sp, #128]
2bd66b97c:     	ldp	x26, x25, [sp, #112]
2bd66b980:     	ldp	x28, x27, [sp, #96]
2bd66b984:     	add	sp, sp, #192
2bd66b988:     	<unknown>
2bd66b98c:     	mov	x9, x22
2bd66b990:     	stp	x21, x9, [sp, #80]
2bd66b994:     	stp	x8, x20, [sp, #64]
2bd66b998:     	adrp	x8, #1208320
2bd66b99c:     	add	x8, x8, #3586
2bd66b9a0:     	stp	x8, x19, [sp, #48]
2bd66b9a4:     	mov	w8, #907
2bd66b9a8:     	adrp	x9, #1388544
2bd66b9ac:     	add	x9, x9, #2587
2bd66b9b0:     	stp	x9, x8, [sp, #32]
2bd66b9b4:     	adrp	x8, #1392640
2bd66b9b8:     	add	x8, x8, #2408
2bd66b9bc:     	stp	x0, x8, [sp, #16]
2bd66b9c0:     	mov	w8, #36
2bd66b9c4:     	adrp	x1, #1388544
2bd66b9c8:     	add	x1, x1, #2662
2bd66b9cc:     	stp	x23, x8, [sp]
2bd66b9d0:     	mov	w0, #3
2bd66b9d4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66b9d8:     	mov	w23, #4
2bd66b9dc:     	b	0x2bd66b87c <__ZN7AVE_DAL9UCProcessEP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x310>

