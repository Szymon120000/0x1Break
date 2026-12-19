00000002bd737694 <__ZN7AVE_VCP6UninitEv>:
2bd737694:     	hint	#27
2bd737698:     	sub	sp, sp, #176
2bd73769c:     	stp	x28, x27, [sp, #80]
2bd7376a0:     	stp	x26, x25, [sp, #96]
2bd7376a4:     	stp	x24, x23, [sp, #112]
2bd7376a8:     	stp	x22, x21, [sp, #128]
2bd7376ac:     	stp	x20, x19, [sp, #144]
2bd7376b0:     	stp	x29, x30, [sp, #160]
2bd7376b4:     	add	x29, sp, #160
2bd7376b8:     	mov	x19, x0
2bd7376bc:     	ldr	x20, [x0]
2bd7376c0:     	mov	w0, #19
2bd7376c4:     	mov	w1, #6
2bd7376c8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7376cc:     	cbz	w0, 0x2bd73777c <__ZN7AVE_VCP6UninitEv+0xe8>
2bd7376d0:     	mov	w0, #19
2bd7376d4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7376d8:     	mov	x22, x0
2bd7376dc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7376e0:     	mov	x21, x0
2bd7376e4:     	mov	w0, #6
2bd7376e8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7376ec:     	cbz	w22, 0x2bd737748 <__ZN7AVE_VCP6UninitEv+0xb4>
2bd7376f0:     	stp	x19, x20, [sp, #40]
2bd7376f4:     	adrp	x22, #466944
2bd7376f8:     	add	x22, x22, #2058
2bd7376fc:     	adrp	x23, #532480
2bd737700:     	add	x23, x23, #398
2bd737704:     	stp	x23, x22, [sp, #24]
2bd737708:     	str	x0, [sp, #16]
2bd73770c:     	mov	w24, #19
2bd737710:     	adrp	x0, #466944
2bd737714:     	add	x0, x0, #2020
2bd737718:     	stp	x21, x24, [sp]
2bd73771c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737720:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737724:     	mov	x21, x0
2bd737728:     	mov	w0, #6
2bd73772c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737730:     	stp	x19, x20, [sp, #40]
2bd737734:     	stp	x23, x22, [sp, #24]
2bd737738:     	stp	x24, x0, [sp, #8]
2bd73773c:     	adrp	x1, #466944
2bd737740:     	add	x1, x1, #2065
2bd737744:     	b	0x2bd737770 <__ZN7AVE_VCP6UninitEv+0xdc>
2bd737748:     	stp	x19, x20, [sp, #40]
2bd73774c:     	adrp	x8, #466944
2bd737750:     	add	x9, x8, #2058
2bd737754:     	adrp	x8, #532480
2bd737758:     	add	x8, x8, #398
2bd73775c:     	stp	x8, x9, [sp, #24]
2bd737760:     	mov	w8, #19
2bd737764:     	adrp	x1, #466944
2bd737768:     	add	x1, x1, #2065
2bd73776c:     	stp	x8, x0, [sp, #8]
2bd737770:     	str	x21, [sp]
2bd737774:     	mov	w0, #3
2bd737778:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd73777c:     	mov	w24, #20
2bd737780:     	movk	w24, #11174, lsl #16
2bd737784:     	mov	w0, #20
2bd737788:     	movk	w0, #11174, lsl #16
2bd73778c:     	mov	x1, x20
2bd737790:     	mov	w2, #2
2bd737794:     	mov	x3, #0
2bd737798:     	mov	x4, #0
2bd73779c:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd7377a0:     	ldr	x0, [x19, #24]
2bd7377a4:     	cbz	x0, 0x2bd7378c0 <__ZN7AVE_VCP6UninitEv+0x22c>
2bd7377a8:     	ldr	x8, [x19, #32]
2bd7377ac:     	cbz	x8, 0x2bd7378b8 <__ZN7AVE_VCP6UninitEv+0x224>
2bd7377b0:     	adrp	x1, #528384
2bd7377b4:     	add	x1, x1, #2613
2bd7377b8:     	bl	0x2c00e63f0 <_vsnprintf+0x2c00e63f0>
2bd7377bc:     	cbz	x0, 0x2bd7377d0 <__ZN7AVE_VCP6UninitEv+0x13c>
2bd7377c0:     	mov	x8, x0
2bd7377c4:     	ldr	x0, [x19, #32]
2bd7377c8:     	<unknown>
2bd7377cc:     	b	0x2bd7378b8 <__ZN7AVE_VCP6UninitEv+0x224>
2bd7377d0:     	mov	w0, #19
2bd7377d4:     	mov	w1, #5
2bd7377d8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7377dc:     	cbz	w0, 0x2bd7378b8 <__ZN7AVE_VCP6UninitEv+0x224>
2bd7377e0:     	mov	w0, #19
2bd7377e4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd7377e8:     	mov	x23, x0
2bd7377ec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd7377f0:     	mov	x21, x0
2bd7377f4:     	mov	w0, #5
2bd7377f8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd7377fc:     	mov	x22, x0
2bd737800:     	ldr	x25, [x19]
2bd737804:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737808:     	cbz	w23, 0x2bd73787c <__ZN7AVE_VCP6UninitEv+0x1e8>
2bd73780c:     	stp	x25, x0, [sp, #56]
2bd737810:     	mov	w23, #168
2bd737814:     	adrp	x25, #466944
2bd737818:     	add	x25, x25, #2058
2bd73781c:     	stp	x23, x19, [sp, #40]
2bd737820:     	adrp	x26, #532480
2bd737824:     	add	x26, x26, #398
2bd737828:     	stp	x26, x25, [sp, #24]
2bd73782c:     	mov	w27, #19
2bd737830:     	adrp	x0, #528384
2bd737834:     	add	x0, x0, #2634
2bd737838:     	stp	x27, x22, [sp, #8]
2bd73783c:     	str	x21, [sp]
2bd737840:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737844:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737848:     	mov	x21, x0
2bd73784c:     	mov	w0, #5
2bd737850:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737854:     	mov	x22, x0
2bd737858:     	ldr	x28, [x19]
2bd73785c:     	bl	0x2c00e63d0 <_vsnprintf+0x2c00e63d0>
2bd737860:     	stp	x28, x0, [sp, #56]
2bd737864:     	stp	x23, x19, [sp, #40]
2bd737868:     	stp	x26, x25, [sp, #24]
2bd73786c:     	stp	x27, x22, [sp, #8]
2bd737870:     	adrp	x1, #528384
2bd737874:     	add	x1, x1, #2702
2bd737878:     	b	0x2bd7378ac <__ZN7AVE_VCP6UninitEv+0x218>
2bd73787c:     	stp	x25, x0, [sp, #56]
2bd737880:     	mov	w8, #168
2bd737884:     	adrp	x9, #466944
2bd737888:     	add	x9, x9, #2058
2bd73788c:     	stp	x8, x19, [sp, #40]
2bd737890:     	adrp	x8, #532480
2bd737894:     	add	x8, x8, #398
2bd737898:     	stp	x8, x9, [sp, #24]
2bd73789c:     	mov	w8, #19
2bd7378a0:     	adrp	x1, #528384
2bd7378a4:     	add	x1, x1, #2702
2bd7378a8:     	stp	x8, x22, [sp, #8]
2bd7378ac:     	str	x21, [sp]
2bd7378b0:     	mov	w0, #3
2bd7378b4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd7378b8:     	ldr	x0, [x19, #24]
2bd7378bc:     	bl	0x2c00e9620 <_vsnprintf+0x2c00e9620>
2bd7378c0:     	str	xzr, [x19, #64]
2bd7378c4:     	movi.2d	v0, #0000000000000000
2bd7378c8:     	stp	q0, q0, [x19, #32]
2bd7378cc:     	stp	q0, q0, [x19]
2bd7378d0:     	add	w0, w24, #4
2bd7378d4:     	mov	x1, x20
2bd7378d8:     	mov	w2, #2
2bd7378dc:     	mov	x3, #0
2bd7378e0:     	mov	x4, #0
2bd7378e4:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd7378e8:     	mov	w0, #19
2bd7378ec:     	mov	w1, #6
2bd7378f0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd7378f4:     	cbz	w0, 0x2bd7379ac <__ZN7AVE_VCP6UninitEv+0x318>
2bd7378f8:     	mov	w0, #19
2bd7378fc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd737900:     	mov	x22, x0
2bd737904:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd737908:     	mov	x21, x0
2bd73790c:     	mov	w0, #6
2bd737910:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737914:     	cbz	w22, 0x2bd737974 <__ZN7AVE_VCP6UninitEv+0x2e0>
2bd737918:     	stp	x20, xzr, [sp, #48]
2bd73791c:     	adrp	x22, #466944
2bd737920:     	add	x22, x22, #2058
2bd737924:     	stp	x22, x19, [sp, #32]
2bd737928:     	adrp	x23, #532480
2bd73792c:     	add	x23, x23, #398
2bd737930:     	stp	x0, x23, [sp, #16]
2bd737934:     	mov	w24, #19
2bd737938:     	adrp	x0, #466944
2bd73793c:     	add	x0, x0, #2102
2bd737940:     	stp	x21, x24, [sp]
2bd737944:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd737948:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd73794c:     	mov	x21, x0
2bd737950:     	mov	w0, #6
2bd737954:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd737958:     	stp	x20, xzr, [sp, #48]
2bd73795c:     	stp	x22, x19, [sp, #32]
2bd737960:     	stp	x0, x23, [sp, #16]
2bd737964:     	adrp	x1, #466944
2bd737968:     	add	x1, x1, #2142
2bd73796c:     	str	x24, [sp, #8]
2bd737970:     	b	0x2bd7379a0 <__ZN7AVE_VCP6UninitEv+0x30c>
2bd737974:     	stp	x20, xzr, [sp, #48]
2bd737978:     	adrp	x8, #466944
2bd73797c:     	add	x8, x8, #2058
2bd737980:     	stp	x8, x19, [sp, #32]
2bd737984:     	adrp	x8, #532480
2bd737988:     	add	x8, x8, #398
2bd73798c:     	stp	x0, x8, [sp, #16]
2bd737990:     	mov	w8, #19
2bd737994:     	adrp	x1, #466944
2bd737998:     	add	x1, x1, #2142
2bd73799c:     	str	x8, [sp, #8]
2bd7379a0:     	str	x21, [sp]
2bd7379a4:     	mov	w0, #3
2bd7379a8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd7379ac:     	mov	w0, #0
2bd7379b0:     	ldp	x29, x30, [sp, #160]
2bd7379b4:     	ldp	x20, x19, [sp, #144]
2bd7379b8:     	ldp	x22, x21, [sp, #128]
2bd7379bc:     	ldp	x24, x23, [sp, #112]
2bd7379c0:     	ldp	x26, x25, [sp, #96]
2bd7379c4:     	ldp	x28, x27, [sp, #80]
2bd7379c8:     	add	sp, sp, #176
2bd7379cc:     	<unknown>

