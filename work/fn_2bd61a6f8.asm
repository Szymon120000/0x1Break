00000002bd61a6f8 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>:
2bd61a6f8:     	hint	#27
2bd61a6fc:     	sub	sp, sp, #192
2bd61a700:     	stp	x28, x27, [sp, #96]
2bd61a704:     	stp	x26, x25, [sp, #112]
2bd61a708:     	stp	x24, x23, [sp, #128]
2bd61a70c:     	stp	x22, x21, [sp, #144]
2bd61a710:     	stp	x20, x19, [sp, #160]
2bd61a714:     	stp	x29, x30, [sp, #176]
2bd61a718:     	add	x29, sp, #176
2bd61a71c:     	mov	x21, x2
2bd61a720:     	mov	x20, x1
2bd61a724:     	mov	x19, x0
2bd61a728:     	mov	w8, #32
2bd61a72c:     	str	x8, [sp, #88]
2bd61a730:     	mov	w0, #35
2bd61a734:     	mov	w1, #6
2bd61a738:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a73c:     	cbz	w0, 0x2bd61a7dc <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xe4>
2bd61a740:     	mov	w0, #35
2bd61a744:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a748:     	mov	x23, x0
2bd61a74c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a750:     	mov	x22, x0
2bd61a754:     	mov	w0, #6
2bd61a758:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a75c:     	cbz	w23, 0x2bd61a7b0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xb8>
2bd61a760:     	stp	x20, x21, [sp, #40]
2bd61a764:     	adrp	x23, #1839104
2bd61a768:     	add	x23, x23, #2601
2bd61a76c:     	stp	x23, x19, [sp, #24]
2bd61a770:     	str	x0, [sp, #16]
2bd61a774:     	mov	w24, #35
2bd61a778:     	adrp	x0, #1540096
2bd61a77c:     	add	x0, x0, #2344
2bd61a780:     	stp	x22, x24, [sp]
2bd61a784:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a788:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a78c:     	mov	x22, x0
2bd61a790:     	mov	w0, #6
2bd61a794:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a798:     	stp	x20, x21, [sp, #40]
2bd61a79c:     	stp	x23, x19, [sp, #24]
2bd61a7a0:     	stp	x24, x0, [sp, #8]
2bd61a7a4:     	adrp	x1, #1540096
2bd61a7a8:     	add	x1, x1, #2407
2bd61a7ac:     	b	0x2bd61a7d0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0xd8>
2bd61a7b0:     	stp	x20, x21, [sp, #40]
2bd61a7b4:     	adrp	x8, #1839104
2bd61a7b8:     	add	x8, x8, #2601
2bd61a7bc:     	stp	x8, x19, [sp, #24]
2bd61a7c0:     	mov	w8, #35
2bd61a7c4:     	adrp	x1, #1540096
2bd61a7c8:     	add	x1, x1, #2407
2bd61a7cc:     	stp	x8, x0, [sp, #8]
2bd61a7d0:     	str	x22, [sp]
2bd61a7d4:     	mov	w0, #3
2bd61a7d8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a7dc:     	cbz	x19, 0x2bd61a90c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x214>
2bd61a7e0:     	cbz	x20, 0x2bd61a90c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x214>
2bd61a7e4:     	cbz	x21, 0x2bd61a90c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x214>
2bd61a7e8:     	ldp	x2, x3, [x20]
2bd61a7ec:     	ldr	x4, [x20, #16]
2bd61a7f0:     	mov	w23, #44
2bd61a7f4:     	movk	w23, #11174, lsl #16
2bd61a7f8:     	mov	w0, #44
2bd61a7fc:     	movk	w0, #11174, lsl #16
2bd61a800:     	mov	w1, #6
2bd61a804:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd61a808:     	add	x5, sp, #88
2bd61a80c:     	mov	x0, x19
2bd61a810:     	mov	w1, #4
2bd61a814:     	mov	x2, x20
2bd61a818:     	mov	w3, #11272
2bd61a81c:     	movk	w3, #1, lsl #16
2bd61a820:     	mov	x4, x21
2bd61a824:     	bl	0x2c0100660 <_vsnprintf+0x2c0100660>
2bd61a828:     	mov	x24, x0
2bd61a82c:     	bl	0x2bd5faf78 <__Z20AVE_IOReturn2RetCodei>
2bd61a830:     	mov	x22, x0
2bd61a834:     	ldp	x2, x3, [x20]
2bd61a838:     	sxtw	x4, w22
2bd61a83c:     	add	w0, w23, #4
2bd61a840:     	mov	w1, #6
2bd61a844:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd61a848:     	cbz	w22, 0x2bd61a9b4 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2bc>
2bd61a84c:     	mov	w23, #4
2bd61a850:     	mov	w0, #35
2bd61a854:     	mov	w1, #4
2bd61a858:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a85c:     	cbz	w0, 0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61a860:     	mov	w0, #35
2bd61a864:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a868:     	mov	x25, x0
2bd61a86c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a870:     	mov	x23, x0
2bd61a874:     	mov	w0, #4
2bd61a878:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a87c:     	cbz	w25, 0x2bd61abac <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x4b4>
2bd61a880:     	mov	x26, x22
2bd61a884:     	stp	x24, x26, [sp, #72]
2bd61a888:     	stp	x20, x21, [sp, #56]
2bd61a88c:     	adrp	x8, #1540096
2bd61a890:     	add	x8, x8, #3586
2bd61a894:     	mov	w9, #327
2bd61a898:     	stp	x8, x19, [sp, #40]
2bd61a89c:     	adrp	x27, #1839104
2bd61a8a0:     	add	x27, x27, #2601
2bd61a8a4:     	stp	x27, x9, [sp, #24]
2bd61a8a8:     	str	x0, [sp, #16]
2bd61a8ac:     	mov	w28, #35
2bd61a8b0:     	adrp	x0, #1839104
2bd61a8b4:     	add	x0, x0, #2616
2bd61a8b8:     	stp	x23, x28, [sp]
2bd61a8bc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a8c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a8c4:     	mov	x25, x0
2bd61a8c8:     	mov	w23, #4
2bd61a8cc:     	mov	w0, #4
2bd61a8d0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a8d4:     	stp	x24, x26, [sp, #72]
2bd61a8d8:     	stp	x20, x21, [sp, #56]
2bd61a8dc:     	adrp	x8, #1540096
2bd61a8e0:     	add	x8, x8, #3586
2bd61a8e4:     	stp	x8, x19, [sp, #40]
2bd61a8e8:     	mov	w8, #327
2bd61a8ec:     	stp	x27, x8, [sp, #24]
2bd61a8f0:     	stp	x28, x0, [sp, #8]
2bd61a8f4:     	adrp	x1, #1839104
2bd61a8f8:     	add	x1, x1, #2677
2bd61a8fc:     	str	x25, [sp]
2bd61a900:     	mov	w0, #3
2bd61a904:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a908:     	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61a90c:     	mov	w23, #4
2bd61a910:     	mov	w0, #35
2bd61a914:     	mov	w1, #4
2bd61a918:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a91c:     	cbz	w0, 0x2bd61aa0c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x314>
2bd61a920:     	mov	w0, #35
2bd61a924:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a928:     	mov	x23, x0
2bd61a92c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a930:     	mov	x22, x0
2bd61a934:     	mov	w0, #4
2bd61a938:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a93c:     	cbz	w23, 0x2bd61a9cc <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x2d4>
2bd61a940:     	stp	x20, x21, [sp, #56]
2bd61a944:     	adrp	x24, #1839104
2bd61a948:     	add	x24, x24, #1825
2bd61a94c:     	mov	w25, #314
2bd61a950:     	stp	x24, x19, [sp, #40]
2bd61a954:     	adrp	x26, #1839104
2bd61a958:     	add	x26, x26, #2601
2bd61a95c:     	stp	x26, x25, [sp, #24]
2bd61a960:     	str	x0, [sp, #16]
2bd61a964:     	mov	w27, #35
2bd61a968:     	adrp	x0, #1540096
2bd61a96c:     	add	x0, x0, #2441
2bd61a970:     	stp	x22, x27, [sp]
2bd61a974:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a978:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a97c:     	mov	x22, x0
2bd61a980:     	mov	w23, #4
2bd61a984:     	mov	w0, #4
2bd61a988:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a98c:     	stp	x20, x21, [sp, #56]
2bd61a990:     	stp	x24, x19, [sp, #40]
2bd61a994:     	stp	x26, x25, [sp, #24]
2bd61a998:     	stp	x27, x0, [sp, #8]
2bd61a99c:     	adrp	x1, #1540096
2bd61a9a0:     	add	x1, x1, #2527
2bd61a9a4:     	str	x22, [sp]
2bd61a9a8:     	mov	w0, #3
2bd61a9ac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a9b0:     	b	0x2bd61aa0c <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x314>
2bd61a9b4:     	ldr	x8, [sp, #88]
2bd61a9b8:     	cmp	x8, #31
2bd61a9bc:     	b.ls	0x2bd61aaf0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3f8>
2bd61a9c0:     	mov	w22, #0
2bd61a9c4:     	mov	w23, #6
2bd61a9c8:     	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61a9cc:     	stp	x20, x21, [sp, #56]
2bd61a9d0:     	adrp	x8, #1839104
2bd61a9d4:     	add	x8, x8, #1825
2bd61a9d8:     	mov	w9, #314
2bd61a9dc:     	stp	x8, x19, [sp, #40]
2bd61a9e0:     	adrp	x8, #1839104
2bd61a9e4:     	add	x8, x8, #2601
2bd61a9e8:     	stp	x8, x9, [sp, #24]
2bd61a9ec:     	mov	w8, #35
2bd61a9f0:     	adrp	x1, #1540096
2bd61a9f4:     	add	x1, x1, #2527
2bd61a9f8:     	stp	x8, x0, [sp, #8]
2bd61a9fc:     	str	x22, [sp]
2bd61aa00:     	mov	w0, #3
2bd61aa04:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61aa08:     	mov	w23, #4
2bd61aa0c:     	mov	w22, #-1001
2bd61aa10:     	mov	w0, #35
2bd61aa14:     	mov	x1, x23
2bd61aa18:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61aa1c:     	cbz	w0, 0x2bd61aacc <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3d4>
2bd61aa20:     	mov	w0, #35
2bd61aa24:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61aa28:     	mov	x25, x0
2bd61aa2c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61aa30:     	mov	x24, x0
2bd61aa34:     	mov	x0, x23
2bd61aa38:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61aa3c:     	cbz	w25, 0x2bd61aa98 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3a0>
2bd61aa40:     	mov	x25, x22
2bd61aa44:     	stp	x21, x25, [sp, #48]
2bd61aa48:     	stp	x19, x20, [sp, #32]
2bd61aa4c:     	adrp	x26, #1839104
2bd61aa50:     	add	x26, x26, #2601
2bd61aa54:     	stp	x0, x26, [sp, #16]
2bd61aa58:     	mov	w27, #35
2bd61aa5c:     	adrp	x0, #1540096
2bd61aa60:     	add	x0, x0, #2579
2bd61aa64:     	stp	x24, x27, [sp]
2bd61aa68:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61aa6c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61aa70:     	mov	x24, x0
2bd61aa74:     	mov	x0, x23
2bd61aa78:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61aa7c:     	stp	x21, x25, [sp, #48]
2bd61aa80:     	stp	x19, x20, [sp, #32]
2bd61aa84:     	stp	x0, x26, [sp, #16]
2bd61aa88:     	adrp	x1, #1540096
2bd61aa8c:     	add	x1, x1, #2616
2bd61aa90:     	str	x27, [sp, #8]
2bd61aa94:     	b	0x2bd61aac0 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x3c8>
2bd61aa98:     	mov	x8, x22
2bd61aa9c:     	stp	x21, x8, [sp, #48]
2bd61aaa0:     	stp	x19, x20, [sp, #32]
2bd61aaa4:     	adrp	x8, #1839104
2bd61aaa8:     	add	x8, x8, #2601
2bd61aaac:     	stp	x0, x8, [sp, #16]
2bd61aab0:     	mov	w8, #35
2bd61aab4:     	adrp	x1, #1540096
2bd61aab8:     	add	x1, x1, #2616
2bd61aabc:     	str	x8, [sp, #8]
2bd61aac0:     	str	x24, [sp]
2bd61aac4:     	mov	w0, #3
2bd61aac8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61aacc:     	mov	x0, x22
2bd61aad0:     	ldp	x29, x30, [sp, #176]
2bd61aad4:     	ldp	x20, x19, [sp, #160]
2bd61aad8:     	ldp	x22, x21, [sp, #144]
2bd61aadc:     	ldp	x24, x23, [sp, #128]
2bd61aae0:     	ldp	x26, x25, [sp, #112]
2bd61aae4:     	ldp	x28, x27, [sp, #96]
2bd61aae8:     	add	sp, sp, #192
2bd61aaec:     	<unknown>
2bd61aaf0:     	mov	w23, #4
2bd61aaf4:     	mov	w0, #35
2bd61aaf8:     	mov	w1, #4
2bd61aafc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61ab00:     	cbz	w0, 0x2bd61ac40 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x548>
2bd61ab04:     	mov	w0, #35
2bd61ab08:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61ab0c:     	mov	x23, x0
2bd61ab10:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61ab14:     	mov	x22, x0
2bd61ab18:     	mov	w0, #4
2bd61ab1c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61ab20:     	ldr	w8, [sp, #88]
2bd61ab24:     	cbz	w23, 0x2bd61abf8 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x500>
2bd61ab28:     	mov	w24, #32
2bd61ab2c:     	stp	x8, x24, [sp, #72]
2bd61ab30:     	stp	x20, x21, [sp, #56]
2bd61ab34:     	adrp	x25, #1839104
2bd61ab38:     	add	x25, x25, #2737
2bd61ab3c:     	mov	w26, #331
2bd61ab40:     	stp	x25, x19, [sp, #40]
2bd61ab44:     	adrp	x27, #1839104
2bd61ab48:     	add	x27, x27, #2601
2bd61ab4c:     	stp	x27, x26, [sp, #24]
2bd61ab50:     	str	x0, [sp, #16]
2bd61ab54:     	mov	w28, #35
2bd61ab58:     	adrp	x0, #1839104
2bd61ab5c:     	add	x0, x0, #1997
2bd61ab60:     	stp	x22, x28, [sp]
2bd61ab64:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61ab68:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61ab6c:     	mov	x22, x0
2bd61ab70:     	mov	w23, #4
2bd61ab74:     	mov	w0, #4
2bd61ab78:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61ab7c:     	ldr	x8, [sp, #88]
2bd61ab80:     	stp	x8, x24, [sp, #72]
2bd61ab84:     	stp	x20, x21, [sp, #56]
2bd61ab88:     	stp	x25, x19, [sp, #40]
2bd61ab8c:     	stp	x27, x26, [sp, #24]
2bd61ab90:     	stp	x28, x0, [sp, #8]
2bd61ab94:     	adrp	x1, #1839104
2bd61ab98:     	add	x1, x1, #2103
2bd61ab9c:     	str	x22, [sp]
2bd61aba0:     	mov	w0, #3
2bd61aba4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61aba8:     	b	0x2bd61ac40 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x548>
2bd61abac:     	mov	x8, x22
2bd61abb0:     	stp	x24, x8, [sp, #72]
2bd61abb4:     	stp	x20, x21, [sp, #56]
2bd61abb8:     	adrp	x8, #1540096
2bd61abbc:     	add	x8, x8, #3586
2bd61abc0:     	mov	w9, #327
2bd61abc4:     	stp	x8, x19, [sp, #40]
2bd61abc8:     	adrp	x8, #1839104
2bd61abcc:     	add	x8, x8, #2601
2bd61abd0:     	stp	x8, x9, [sp, #24]
2bd61abd4:     	mov	w8, #35
2bd61abd8:     	adrp	x1, #1839104
2bd61abdc:     	add	x1, x1, #2677
2bd61abe0:     	stp	x8, x0, [sp, #8]
2bd61abe4:     	str	x23, [sp]
2bd61abe8:     	mov	w0, #3
2bd61abec:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61abf0:     	mov	w23, #4
2bd61abf4:     	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>
2bd61abf8:     	mov	w9, #32
2bd61abfc:     	stp	x8, x9, [sp, #72]
2bd61ac00:     	stp	x20, x21, [sp, #56]
2bd61ac04:     	adrp	x8, #1839104
2bd61ac08:     	add	x8, x8, #2737
2bd61ac0c:     	mov	w9, #331
2bd61ac10:     	stp	x8, x19, [sp, #40]
2bd61ac14:     	adrp	x8, #1839104
2bd61ac18:     	add	x8, x8, #2601
2bd61ac1c:     	stp	x8, x9, [sp, #24]
2bd61ac20:     	mov	w8, #35
2bd61ac24:     	adrp	x1, #1839104
2bd61ac28:     	add	x1, x1, #2103
2bd61ac2c:     	stp	x8, x0, [sp, #8]
2bd61ac30:     	str	x22, [sp]
2bd61ac34:     	mov	w0, #3
2bd61ac38:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61ac3c:     	mov	w23, #4
2bd61ac40:     	mov	w22, #-1015
2bd61ac44:     	b	0x2bd61aa10 <__Z14AVE_UC_PreparePvP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare+0x318>

