
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd6197c0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc>:
2bd6197c0:     	hint	#27
2bd6197c4:     	stp	x28, x27, [sp, #-96]!
2bd6197c8:     	stp	x26, x25, [sp, #16]
2bd6197cc:     	stp	x24, x23, [sp, #32]
2bd6197d0:     	stp	x22, x21, [sp, #48]
2bd6197d4:     	stp	x20, x19, [sp, #64]
2bd6197d8:     	stp	x29, x30, [sp, #80]
2bd6197dc:     	add	x29, sp, #80
2bd6197e0:     	mov	w9, #11424
2bd6197e4:     	movk	w9, #1, lsl #16
2bd6197e8:     	adrp	x17, #301654016
2bd6197ec:     	add	x17, x17, #1936
2bd6197f0:     	ldr	x16, [x17]
2bd6197f4:     	<unknown>
2bd6197f8:     	sub	sp, sp, #18, lsl #12
2bd6197fc:     	sub	sp, sp, #3232
2bd619800:     	mov	x21, x2
2bd619804:     	mov	x20, x1
2bd619808:     	mov	x19, x0
2bd61980c:     	adrp	x8, #179019776
2bd619810:     	ldr	x8, [x8, #3984]
2bd619814:     	ldr	x8, [x8]
2bd619818:     	stur	x8, [x29, #-96]
2bd61981c:     	mov	w0, #40
2bd619820:     	mov	w1, #7
2bd619824:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619828:     	cbz	w0, 0x2bd6198c8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x108>
2bd61982c:     	mov	w0, #40
2bd619830:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619834:     	mov	x23, x0
2bd619838:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61983c:     	mov	x22, x0
2bd619840:     	mov	w0, #7
2bd619844:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619848:     	cbz	w23, 0x2bd61989c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xdc>
2bd61984c:     	stp	x20, x21, [sp, #40]
2bd619850:     	adrp	x23, #1830912
2bd619854:     	add	x23, x23, #1421
2bd619858:     	stp	x23, x19, [sp, #24]
2bd61985c:     	str	x0, [sp, #16]
2bd619860:     	mov	w24, #40
2bd619864:     	adrp	x0, #1544192
2bd619868:     	add	x0, x0, #2344
2bd61986c:     	stp	x22, x24, [sp]
2bd619870:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619874:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619878:     	mov	x22, x0
2bd61987c:     	mov	w0, #7
2bd619880:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619884:     	stp	x20, x21, [sp, #40]
2bd619888:     	stp	x23, x19, [sp, #24]
2bd61988c:     	stp	x24, x0, [sp, #8]
2bd619890:     	adrp	x1, #1544192
2bd619894:     	add	x1, x1, #2407
2bd619898:     	b	0x2bd6198bc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xfc>
2bd61989c:     	stp	x20, x21, [sp, #40]
2bd6198a0:     	adrp	x8, #1830912
2bd6198a4:     	add	x8, x8, #1421
2bd6198a8:     	stp	x8, x19, [sp, #24]
2bd6198ac:     	mov	w8, #40
2bd6198b0:     	adrp	x1, #1544192
2bd6198b4:     	add	x1, x1, #2407
2bd6198b8:     	stp	x8, x0, [sp, #8]
2bd6198bc:     	str	x22, [sp]
2bd6198c0:     	mov	w0, #3
2bd6198c4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6198c8:     	cbz	x19, 0x2bd61994c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x18c>
2bd6198cc:     	cbz	x20, 0x2bd61994c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x18c>
2bd6198d0:     	ldr	x8, [x20]
2bd6198d4:     	cbz	x8, 0x2bd6199d8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x218>
2bd6198d8:     	ldr	x9, [x20, #8]
2bd6198dc:     	cbz	x9, 0x2bd6199d8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x218>
2bd6198e0:     	ldr	x9, [x20, #16]
2bd6198e4:     	cbz	x9, 0x2bd6199d8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x218>
2bd6198e8:     	ldr	w8, [x8, #88]
2bd6198ec:     	cmp	w8, #3
2bd6198f0:     	b.eq	0x2bd619cd8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x518>
2bd6198f4:     	cmp	w8, #2
2bd6198f8:     	b.eq	0x2bd619bf0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x430>
2bd6198fc:     	cmp	w8, #1
2bd619900:     	b.ne	0x2bd619ec0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x700>
2bd619904:     	ldr	x8, [x20, #3864]
2bd619908:     	cbnz	x8, 0x2bd619ce0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x520>
2bd61990c:     	mov	w0, #40
2bd619910:     	mov	w1, #4
2bd619914:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619918:     	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61991c:     	mov	w0, #40
2bd619920:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619924:     	mov	x23, x0
2bd619928:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61992c:     	mov	x22, x0
2bd619930:     	mov	w0, #4
2bd619934:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619938:     	cbz	w23, 0x2bd61a238 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa78>
2bd61993c:     	adrp	x23, #1830912
2bd619940:     	add	x23, x23, #1698
2bd619944:     	mov	w24, #567
2bd619948:     	b	0x2bd61a030 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x870>
2bd61994c:     	mov	w0, #40
2bd619950:     	mov	w1, #4
2bd619954:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619958:     	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61995c:     	mov	w0, #40
2bd619960:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619964:     	mov	x23, x0
2bd619968:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61996c:     	mov	x22, x0
2bd619970:     	mov	w0, #4
2bd619974:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619978:     	cbz	w23, 0x2bd619a80 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2c0>
2bd61997c:     	stp	x19, x20, [sp, #48]
2bd619980:     	adrp	x23, #1830912
2bd619984:     	add	x23, x23, #1441
2bd619988:     	mov	w24, #554
2bd61998c:     	stp	x24, x23, [sp, #32]
2bd619990:     	adrp	x25, #1830912
2bd619994:     	add	x25, x25, #1421
2bd619998:     	stp	x0, x25, [sp, #16]
2bd61999c:     	mov	w26, #40
2bd6199a0:     	adrp	x0, #1630208
2bd6199a4:     	add	x0, x0, #1065
2bd6199a8:     	stp	x22, x26, [sp]
2bd6199ac:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6199b0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6199b4:     	mov	x22, x0
2bd6199b8:     	mov	w0, #4
2bd6199bc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6199c0:     	stp	x19, x20, [sp, #48]
2bd6199c4:     	stp	x24, x23, [sp, #32]
2bd6199c8:     	stp	x0, x25, [sp, #16]
2bd6199cc:     	adrp	x1, #1630208
2bd6199d0:     	add	x1, x1, #1173
2bd6199d4:     	b	0x2bd619a78 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2b8>
2bd6199d8:     	mov	w0, #40
2bd6199dc:     	mov	w1, #4
2bd6199e0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6199e4:     	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd6199e8:     	mov	w0, #40
2bd6199ec:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6199f0:     	mov	x23, x0
2bd6199f4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6199f8:     	mov	x22, x0
2bd6199fc:     	mov	w0, #4
2bd619a00:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619a04:     	ldp	x8, x9, [x20]
2bd619a08:     	ldr	x10, [x20, #16]
2bd619a0c:     	cbz	w23, 0x2bd619ab0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2f0>
2bd619a10:     	stp	x9, x10, [sp, #56]
2bd619a14:     	adrp	x23, #1830912
2bd619a18:     	add	x23, x23, #1483
2bd619a1c:     	mov	w24, #559
2bd619a20:     	stp	x23, x8, [sp, #40]
2bd619a24:     	adrp	x25, #1830912
2bd619a28:     	add	x25, x25, #1421
2bd619a2c:     	stp	x25, x24, [sp, #24]
2bd619a30:     	str	x0, [sp, #16]
2bd619a34:     	mov	w26, #40
2bd619a38:     	adrp	x0, #1826816
2bd619a3c:     	add	x0, x0, #1221
2bd619a40:     	stp	x22, x26, [sp]
2bd619a44:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619a48:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619a4c:     	mov	x22, x0
2bd619a50:     	mov	w0, #4
2bd619a54:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619a58:     	ldr	q0, [x20]
2bd619a5c:     	ldr	x8, [x20, #16]
2bd619a60:     	str	x8, [sp, #64]
2bd619a64:     	str	q0, [sp, #48]
2bd619a68:     	stp	x24, x23, [sp, #32]
2bd619a6c:     	stp	x0, x25, [sp, #16]
2bd619a70:     	adrp	x1, #1826816
2bd619a74:     	add	x1, x1, #1275
2bd619a78:     	str	x26, [sp, #8]
2bd619a7c:     	b	0x2bd619ae4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x324>
2bd619a80:     	stp	x19, x20, [sp, #48]
2bd619a84:     	adrp	x8, #1830912
2bd619a88:     	add	x8, x8, #1441
2bd619a8c:     	mov	w9, #554
2bd619a90:     	stp	x9, x8, [sp, #32]
2bd619a94:     	adrp	x8, #1830912
2bd619a98:     	add	x8, x8, #1421
2bd619a9c:     	stp	x0, x8, [sp, #16]
2bd619aa0:     	mov	w8, #40
2bd619aa4:     	adrp	x1, #1630208
2bd619aa8:     	add	x1, x1, #1173
2bd619aac:     	b	0x2bd619ae0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x320>
2bd619ab0:     	stp	x9, x10, [sp, #56]
2bd619ab4:     	str	x8, [sp, #48]
2bd619ab8:     	adrp	x8, #1830912
2bd619abc:     	add	x8, x8, #1483
2bd619ac0:     	mov	w9, #559
2bd619ac4:     	stp	x9, x8, [sp, #32]
2bd619ac8:     	adrp	x8, #1830912
2bd619acc:     	add	x8, x8, #1421
2bd619ad0:     	stp	x0, x8, [sp, #16]
2bd619ad4:     	mov	w8, #40
2bd619ad8:     	adrp	x1, #1826816
2bd619adc:     	add	x1, x1, #1275
2bd619ae0:     	str	x8, [sp, #8]
2bd619ae4:     	str	x22, [sp]
2bd619ae8:     	mov	w0, #3
2bd619aec:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd619af0:     	mov	w22, #-1001
2bd619af4:     	mov	w0, #40
2bd619af8:     	mov	w1, #7
2bd619afc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619b00:     	cbz	w0, 0x2bd619bb0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x3f0>
2bd619b04:     	mov	w0, #40
2bd619b08:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619b0c:     	mov	x24, x0
2bd619b10:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619b14:     	mov	x23, x0
2bd619b18:     	mov	w0, #7
2bd619b1c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619b20:     	cbz	w24, 0x2bd619b7c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x3bc>
2bd619b24:     	mov	x24, x22
2bd619b28:     	stp	x21, x24, [sp, #48]
2bd619b2c:     	stp	x19, x20, [sp, #32]
2bd619b30:     	adrp	x25, #1830912
2bd619b34:     	add	x25, x25, #1421
2bd619b38:     	stp	x0, x25, [sp, #16]
2bd619b3c:     	mov	w26, #40
2bd619b40:     	adrp	x0, #1544192
2bd619b44:     	add	x0, x0, #2579
2bd619b48:     	stp	x23, x26, [sp]
2bd619b4c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619b50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619b54:     	mov	x23, x0
2bd619b58:     	mov	w0, #7
2bd619b5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619b60:     	stp	x21, x24, [sp, #48]
2bd619b64:     	stp	x19, x20, [sp, #32]
2bd619b68:     	stp	x0, x25, [sp, #16]
2bd619b6c:     	adrp	x1, #1544192
2bd619b70:     	add	x1, x1, #2616
2bd619b74:     	str	x26, [sp, #8]
2bd619b78:     	b	0x2bd619ba4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x3e4>
2bd619b7c:     	mov	x8, x22
2bd619b80:     	stp	x21, x8, [sp, #48]
2bd619b84:     	stp	x19, x20, [sp, #32]
2bd619b88:     	adrp	x8, #1830912
2bd619b8c:     	add	x8, x8, #1421
2bd619b90:     	stp	x0, x8, [sp, #16]
2bd619b94:     	mov	w8, #40
2bd619b98:     	adrp	x1, #1544192
2bd619b9c:     	add	x1, x1, #2616
2bd619ba0:     	str	x8, [sp, #8]
2bd619ba4:     	str	x23, [sp]
2bd619ba8:     	mov	w0, #3
2bd619bac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd619bb0:     	ldur	x8, [x29, #-96]
2bd619bb4:     	adrp	x9, #179019776
2bd619bb8:     	ldr	x9, [x9, #3984]
2bd619bbc:     	ldr	x9, [x9]
2bd619bc0:     	cmp	x9, x8
2bd619bc4:     	b.ne	0x2bd61a280 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xac0>
2bd619bc8:     	mov	x0, x22
2bd619bcc:     	add	sp, sp, #18, lsl #12
2bd619bd0:     	add	sp, sp, #3232
2bd619bd4:     	ldp	x29, x30, [sp, #80]
2bd619bd8:     	ldp	x20, x19, [sp, #64]
2bd619bdc:     	ldp	x22, x21, [sp, #48]
2bd619be0:     	ldp	x24, x23, [sp, #32]
2bd619be4:     	ldp	x26, x25, [sp, #16]
2bd619be8:     	ldp	x28, x27, [sp], #96
2bd619bec:     	<unknown>
2bd619bf0:     	ldr	x8, [x20, #3872]
2bd619bf4:     	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619bf8:     	ldr	x8, [x20, #3880]
2bd619bfc:     	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619c00:     	ldr	x8, [x20, #3896]
2bd619c04:     	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619c08:     	ldr	x8, [x20, #3912]
2bd619c0c:     	cbz	x8, 0x2bd619c18 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x458>
2bd619c10:     	ldr	x8, [x20, #3920]
2bd619c14:     	cbnz	x8, 0x2bd619ce0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x520>
2bd619c18:     	mov	w0, #40
2bd619c1c:     	mov	w1, #4
2bd619c20:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619c24:     	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd619c28:     	mov	w0, #40
2bd619c2c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619c30:     	mov	x23, x0
2bd619c34:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619c38:     	mov	x22, x0
2bd619c3c:     	mov	w0, #4
2bd619c40:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619c44:     	ldr	x8, [x20, #3872]
2bd619c48:     	ldr	x9, [x20, #3880]
2bd619c4c:     	ldr	x10, [x20, #3896]
2bd619c50:     	ldr	x11, [x20, #3912]
2bd619c54:     	ldr	x12, [x20, #3920]
2bd619c58:     	cbz	w23, 0x2bd61a0a4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x8e4>
2bd619c5c:     	stp	x11, x12, [sp, #72]
2bd619c60:     	stp	x9, x10, [sp, #56]
2bd619c64:     	adrp	x23, #1830912
2bd619c68:     	add	x23, x23, #1886
2bd619c6c:     	mov	w24, #580
2bd619c70:     	stp	x23, x8, [sp, #40]
2bd619c74:     	adrp	x25, #1830912
2bd619c78:     	add	x25, x25, #1421
2bd619c7c:     	stp	x25, x24, [sp, #24]
2bd619c80:     	str	x0, [sp, #16]
2bd619c84:     	mov	w26, #40
2bd619c88:     	adrp	x0, #1830912
2bd619c8c:     	add	x0, x0, #1826
2bd619c90:     	stp	x22, x26, [sp]
2bd619c94:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619c98:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619c9c:     	mov	x22, x0
2bd619ca0:     	mov	w0, #4
2bd619ca4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619ca8:     	ldr	q0, [x20, #3872]
2bd619cac:     	ldr	x8, [x20, #3896]
2bd619cb0:     	ldr	x9, [x20, #3912]
2bd619cb4:     	ldr	x10, [x20, #3920]
2bd619cb8:     	stp	x9, x10, [sp, #72]
2bd619cbc:     	str	x8, [sp, #64]
2bd619cc0:     	str	q0, [sp, #48]
2bd619cc4:     	stp	x24, x23, [sp, #32]
2bd619cc8:     	stp	x0, x25, [sp, #16]
2bd619ccc:     	adrp	x1, #1830912
2bd619cd0:     	add	x1, x1, #2088
2bd619cd4:     	b	0x2bd619a78 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2b8>
2bd619cd8:     	ldr	x8, [x20, #3928]
2bd619cdc:     	cbz	x8, 0x2bd619ff4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x834>
2bd619ce0:     	add	x0, x19, #1856
2bd619ce4:     	add	x1, x20, #56
2bd619ce8:     	mov	w2, #3808
2bd619cec:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619cf0:     	ldr	x1, [x20]
2bd619cf4:     	add	x0, x19, #384
2bd619cf8:     	mov	w2, #1472
2bd619cfc:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619d00:     	mov	w8, #5664
2bd619d04:     	ldr	x1, [x20, #8]
2bd619d08:     	add	x0, x19, x8
2bd619d0c:     	mov	w2, #276
2bd619d10:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619d14:     	mov	w8, #5940
2bd619d18:     	ldr	x1, [x20, #16]
2bd619d1c:     	add	x0, x19, x8
2bd619d20:     	mov	w2, #708
2bd619d24:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619d28:     	ldr	w8, [x19, #8]
2bd619d2c:     	sub	w8, w8, #2
2bd619d30:     	cmp	w8, #4
2bd619d34:     	b.hs	0x2bd619f5c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x79c>
2bd619d38:     	add	x22, sp, #136
2bd619d3c:     	add	x0, x22, #8
2bd619d40:     	mov	w1, #11264
2bd619d44:     	movk	w1, #1, lsl #16
2bd619d48:     	bl	0x2c00e6280 <_vsnprintf+0x2c00e6280>
2bd619d4c:     	ldr	x8, [x19]
2bd619d50:     	str	x8, [sp, #136]
2bd619d54:     	adrp	x8, #1630208
2bd619d58:     	add	x8, x8, #2228
2bd619d5c:     	cmp	x21, #0
2bd619d60:     	csel	x8, x8, x21, eq
2bd619d64:     	str	x8, [sp]
2bd619d68:     	adrp	x2, #1814528
2bd619d6c:     	add	x2, x2, #2475
2bd619d70:     	add	x0, x22, #40
2bd619d74:     	mov	w1, #512
2bd619d78:     	bl	0x2bd5fadd8 <_AVE_SNPrintf>
2bd619d7c:     	add	x8, x22, #552
2bd619d80:     	mov	w9, #6424
2bd619d84:     	add	x23, x19, x9
2bd619d88:     	ldp	q0, q1, [x23, #32]
2bd619d8c:     	stp	q0, q1, [x8, #32]
2bd619d90:     	ldp	q1, q0, [x23]
2bd619d94:     	stp	q1, q0, [x8]
2bd619d98:     	ldr	w8, [x19, #6488]
2bd619d9c:     	str	w8, [sp, #752]
2bd619da0:     	mov	w8, #6492
2bd619da4:     	add	x8, x19, x8
2bd619da8:     	ldp	q0, q1, [x8, #32]
2bd619dac:     	add	x9, sp, #601
2bd619db0:     	stur	q0, [x9, #255]
2bd619db4:     	add	x9, sp, #617
2bd619db8:     	stur	q1, [x9, #255]
2bd619dbc:     	ldr	w9, [x19, #6556]
2bd619dc0:     	str	w9, [sp, #888]
2bd619dc4:     	ldp	q1, q0, [x8]
2bd619dc8:     	add	x8, sp, #585
2bd619dcc:     	stur	q0, [x8, #255]
2bd619dd0:     	add	x8, sp, #569
2bd619dd4:     	stur	q1, [x8, #255]
2bd619dd8:     	mov	w8, #35200
2bd619ddc:     	movk	w8, #1800, lsl #16
2bd619de0:     	str	x8, [sp, #160]
2bd619de4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619de8:     	str	x0, [sp, #168]
2bd619dec:     	add	x0, x22, #824
2bd619df0:     	add	x1, x19, #384
2bd619df4:     	mov	w2, #10448
2bd619df8:     	movk	w2, #1, lsl #16
2bd619dfc:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd619e00:     	movi.2d	v0, #0000000000000000
2bd619e04:     	stp	q0, q0, [sp, #96]
2bd619e08:     	ldr	x0, [x19, #40]
2bd619e0c:     	add	x1, sp, #136
2bd619e10:     	add	x2, sp, #96
2bd619e14:     	bl	0x2bd61a284 <__ZN7AVE_DAL9UCPrepareEP23S_AVE_UCInParam_PrepareP24S_AVE_UCOutParam_Prepare>
2bd619e18:     	mov	x22, x0
2bd619e1c:     	cbz	w0, 0x2bd619fac <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x7ec>
2bd619e20:     	mov	w0, #40
2bd619e24:     	mov	w1, #4
2bd619e28:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619e2c:     	cbz	w0, 0x2bd619af4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x334>
2bd619e30:     	mov	w0, #40
2bd619e34:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619e38:     	mov	x24, x0
2bd619e3c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619e40:     	mov	x23, x0
2bd619e44:     	mov	w0, #4
2bd619e48:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619e4c:     	cbz	w24, 0x2bd61a0dc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x91c>
2bd619e50:     	add	x8, sp, #96
2bd619e54:     	add	x25, sp, #136
2bd619e58:     	stp	x8, x22, [sp, #56]
2bd619e5c:     	adrp	x26, #1544192
2bd619e60:     	add	x26, x26, #3586
2bd619e64:     	mov	w27, #677
2bd619e68:     	stp	x26, x25, [sp, #40]
2bd619e6c:     	adrp	x28, #1830912
2bd619e70:     	add	x28, x28, #1421
2bd619e74:     	stp	x28, x27, [sp, #24]
2bd619e78:     	str	x0, [sp, #16]
2bd619e7c:     	mov	w24, #40
2bd619e80:     	adrp	x0, #1830912
2bd619e84:     	add	x0, x0, #2284
2bd619e88:     	stp	x23, x24, [sp]
2bd619e8c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619e90:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619e94:     	mov	x23, x0
2bd619e98:     	mov	w0, #4
2bd619e9c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619ea0:     	add	x8, sp, #96
2bd619ea4:     	stp	x8, x22, [sp, #56]
2bd619ea8:     	stp	x26, x25, [sp, #40]
2bd619eac:     	stp	x28, x27, [sp, #24]
2bd619eb0:     	stp	x24, x0, [sp, #8]
2bd619eb4:     	adrp	x1, #1830912
2bd619eb8:     	add	x1, x1, #2339
2bd619ebc:     	b	0x2bd61a11c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x95c>
2bd619ec0:     	mov	w0, #40
2bd619ec4:     	mov	w1, #4
2bd619ec8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd619ecc:     	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd619ed0:     	mov	w0, #40
2bd619ed4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd619ed8:     	mov	x23, x0
2bd619edc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619ee0:     	mov	x22, x0
2bd619ee4:     	mov	w0, #4
2bd619ee8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619eec:     	ldr	x8, [x20]
2bd619ef0:     	ldr	w8, [x8, #88]
2bd619ef4:     	cbz	w23, 0x2bd61a074 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x8b4>
2bd619ef8:     	str	x8, [sp, #48]
2bd619efc:     	adrp	x23, #1548288
2bd619f00:     	add	x23, x23, #1566
2bd619f04:     	mov	w24, #595
2bd619f08:     	stp	x24, x23, [sp, #32]
2bd619f0c:     	adrp	x25, #1830912
2bd619f10:     	add	x25, x25, #1421
2bd619f14:     	stp	x0, x25, [sp, #16]
2bd619f18:     	mov	w26, #40
2bd619f1c:     	adrp	x0, #1830912
2bd619f20:     	add	x0, x0, #2187
2bd619f24:     	stp	x22, x26, [sp]
2bd619f28:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd619f2c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd619f30:     	mov	x22, x0
2bd619f34:     	mov	w0, #4
2bd619f38:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd619f3c:     	ldr	x8, [x20]
2bd619f40:     	ldr	w8, [x8, #88]
2bd619f44:     	stp	x23, x8, [sp, #40]
2bd619f48:     	stp	x25, x24, [sp, #24]
2bd619f4c:     	str	x0, [sp, #16]
2bd619f50:     	adrp	x1, #1830912
2bd619f54:     	add	x1, x1, #2236
2bd619f58:     	b	0x2bd619a78 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x2b8>
2bd619f5c:     	ldr	x8, [x20]
2bd619f60:     	ldr	w8, [x8, #88]
2bd619f64:     	cmp	w8, #3
2bd619f68:     	b.eq	0x2bd61a1bc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x9fc>
2bd619f6c:     	cmp	w8, #2
2bd619f70:     	b.eq	0x2bd61a12c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x96c>
2bd619f74:     	cmp	w8, #1
2bd619f78:     	b.ne	0x2bd61a1dc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa1c>
2bd619f7c:     	mov	w8, #6648
2bd619f80:     	add	x8, x19, x8
2bd619f84:     	ldr	x9, [x20, #3864]
2bd619f88:     	ldp	q0, q1, [x9]
2bd619f8c:     	ldp	q2, q3, [x9, #32]
2bd619f90:     	stp	q2, q3, [x8, #32]
2bd619f94:     	stp	q0, q1, [x8]
2bd619f98:     	ldp	q0, q1, [x9, #64]
2bd619f9c:     	ldp	q2, q3, [x9, #96]
2bd619fa0:     	stp	q2, q3, [x8, #96]
2bd619fa4:     	stp	q0, q1, [x8, #64]
2bd619fa8:     	b	0x2bd619d38 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x578>
2bd619fac:     	mov	x11, #0
2bd619fb0:     	ldr	x8, [x20, #16]
2bd619fb4:     	add	x8, x8, #484
2bd619fb8:     	mov	w12, #1
2bd619fbc:     	mov	x10, #0
2bd619fc0:     	mov	x9, x12
2bd619fc4:     	mov	w12, #17
2bd619fc8:     	add	x11, x11, x11, lsl #4
2bd619fcc:     	add	x13, x23, x11, lsl #2
2bd619fd0:     	ldr	w13, [x13, x10, lsl #2]
2bd619fd4:     	add	x14, x8, x11, lsl #2
2bd619fd8:     	str	w13, [x14, x10, lsl #2]
2bd619fdc:     	add	x10, x10, #1
2bd619fe0:     	subs	x12, x12, #1
2bd619fe4:     	b.ne	0x2bd619fcc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x80c>
2bd619fe8:     	mov	w11, #1
2bd619fec:     	tbnz	w9, #0, 0x2bd619fbc <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x7fc>
2bd619ff0:     	b	0x2bd619af4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x334>
2bd619ff4:     	mov	w0, #40
2bd619ff8:     	mov	w1, #4
2bd619ffc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a000:     	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61a004:     	mov	w0, #40
2bd61a008:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a00c:     	mov	x23, x0
2bd61a010:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a014:     	mov	x22, x0
2bd61a018:     	mov	w0, #4
2bd61a01c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a020:     	cbz	w23, 0x2bd61a228 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa68>
2bd61a024:     	adrp	x23, #1826816
2bd61a028:     	add	x23, x23, #2147
2bd61a02c:     	mov	w24, #588
2bd61a030:     	stp	x24, x23, [sp, #32]
2bd61a034:     	adrp	x25, #1826816
2bd61a038:     	add	x25, x25, #1421
2bd61a03c:     	stp	x0, x25, [sp, #16]
2bd61a040:     	mov	w26, #40
2bd61a044:     	stp	x22, x26, [sp]
2bd61a048:     	adrp	x0, #1826816
2bd61a04c:     	add	x0, x0, #1609
2bd61a050:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd61a054:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a058:     	mov	x22, x0
2bd61a05c:     	mov	w0, #4
2bd61a060:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a064:     	stp	x24, x23, [sp, #32]
2bd61a068:     	stp	x0, x25, [sp, #16]
2bd61a06c:     	str	x26, [sp, #8]
2bd61a070:     	b	0x2bd61a25c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa9c>
2bd61a074:     	str	x8, [sp, #48]
2bd61a078:     	adrp	x8, #1544192
2bd61a07c:     	add	x8, x8, #1566
2bd61a080:     	mov	w9, #595
2bd61a084:     	stp	x9, x8, [sp, #32]
2bd61a088:     	adrp	x8, #1826816
2bd61a08c:     	add	x8, x8, #1421
2bd61a090:     	stp	x0, x8, [sp, #16]
2bd61a094:     	mov	w8, #40
2bd61a098:     	adrp	x1, #1826816
2bd61a09c:     	add	x1, x1, #2236
2bd61a0a0:     	b	0x2bd619ae0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x320>
2bd61a0a4:     	stp	x11, x12, [sp, #72]
2bd61a0a8:     	stp	x9, x10, [sp, #56]
2bd61a0ac:     	str	x8, [sp, #48]
2bd61a0b0:     	adrp	x8, #1826816
2bd61a0b4:     	add	x8, x8, #1886
2bd61a0b8:     	mov	w9, #580
2bd61a0bc:     	stp	x9, x8, [sp, #32]
2bd61a0c0:     	adrp	x8, #1826816
2bd61a0c4:     	add	x8, x8, #1421
2bd61a0c8:     	stp	x0, x8, [sp, #16]
2bd61a0cc:     	mov	w8, #40
2bd61a0d0:     	adrp	x1, #1826816
2bd61a0d4:     	add	x1, x1, #2088
2bd61a0d8:     	b	0x2bd619ae0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x320>
2bd61a0dc:     	mov	x8, x22
2bd61a0e0:     	str	x8, [sp, #64]
2bd61a0e4:     	add	x8, sp, #96
2bd61a0e8:     	add	x9, sp, #136
2bd61a0ec:     	stp	x9, x8, [sp, #48]
2bd61a0f0:     	adrp	x8, #1540096
2bd61a0f4:     	add	x8, x8, #3586
2bd61a0f8:     	mov	w9, #677
2bd61a0fc:     	stp	x9, x8, [sp, #32]
2bd61a100:     	adrp	x8, #1826816
2bd61a104:     	add	x8, x8, #1421
2bd61a108:     	stp	x0, x8, [sp, #16]
2bd61a10c:     	mov	w8, #40
2bd61a110:     	adrp	x1, #1826816
2bd61a114:     	add	x1, x1, #2339
2bd61a118:     	str	x8, [sp, #8]
2bd61a11c:     	str	x23, [sp]
2bd61a120:     	mov	w0, #3
2bd61a124:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd61a128:     	b	0x2bd619af4 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x334>
2bd61a12c:     	mov	w8, #6648
2bd61a130:     	ldr	x1, [x20, #3872]
2bd61a134:     	add	x0, x19, x8
2bd61a138:     	mov	w2, #10960
2bd61a13c:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a140:     	mov	w8, #17608
2bd61a144:     	mov	w22, #32176
2bd61a148:     	ldr	x1, [x20, #3880]
2bd61a14c:     	add	x0, x19, x8
2bd61a150:     	mov	w2, #7284
2bd61a154:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a158:     	ldr	x1, [x20, #3896]
2bd61a15c:     	add	x0, x19, x22
2bd61a160:     	mov	w2, #8576
2bd61a164:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a168:     	mov	w8, #24892
2bd61a16c:     	ldr	x1, [x20, #3888]
2bd61a170:     	add	x0, x19, x8
2bd61a174:     	mov	w2, #7284
2bd61a178:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a17c:     	mov	w8, #40752
2bd61a180:     	ldr	x1, [x20, #3904]
2bd61a184:     	add	x0, x19, x8
2bd61a188:     	mov	w2, #8576
2bd61a18c:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a190:     	mov	w8, #49328
2bd61a194:     	ldr	x1, [x20, #3912]
2bd61a198:     	add	x0, x19, x8
2bd61a19c:     	mov	w2, #3016
2bd61a1a0:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a1a4:     	mov	w8, #52344
2bd61a1a8:     	ldr	x1, [x20, #3920]
2bd61a1ac:     	add	x0, x19, x8
2bd61a1b0:     	mov	w2, #24024
2bd61a1b4:     	bl	0x2c00e64e0 <_vsnprintf+0x2c00e64e0>
2bd61a1b8:     	b	0x2bd619d38 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x578>
2bd61a1bc:     	mov	w8, #6648
2bd61a1c0:     	add	x8, x19, x8
2bd61a1c4:     	ldr	x9, [x20, #3928]
2bd61a1c8:     	ldp	q0, q1, [x9]
2bd61a1cc:     	ldr	x9, [x9, #32]
2bd61a1d0:     	str	x9, [x19, #6680]
2bd61a1d4:     	stp	q0, q1, [x8]
2bd61a1d8:     	b	0x2bd619d38 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x578>
2bd61a1dc:     	mov	w0, #40
2bd61a1e0:     	mov	w1, #4
2bd61a1e4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd61a1e8:     	cbz	w0, 0x2bd619af0 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x330>
2bd61a1ec:     	mov	w0, #40
2bd61a1f0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd61a1f4:     	mov	x23, x0
2bd61a1f8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd61a1fc:     	mov	x22, x0
2bd61a200:     	mov	w0, #4
2bd61a204:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd61a208:     	ldr	x8, [x20]
2bd61a20c:     	ldr	w8, [x8, #88]
2bd61a210:     	cbz	w23, 0x2bd61a26c <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xaac>
2bd61a214:     	str	x8, [sp, #48]
2bd61a218:     	adrp	x23, #1544192
2bd61a21c:     	add	x23, x23, #1566
2bd61a220:     	mov	w24, #647
2bd61a224:     	b	0x2bd619f08 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x748>
2bd61a228:     	adrp	x8, #1826816
2bd61a22c:     	add	x8, x8, #2147
2bd61a230:     	mov	w9, #588
2bd61a234:     	b	0x2bd61a244 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0xa84>
2bd61a238:     	adrp	x8, #1826816
2bd61a23c:     	add	x8, x8, #1698
2bd61a240:     	mov	w9, #567
2bd61a244:     	stp	x9, x8, [sp, #32]
2bd61a248:     	adrp	x8, #1826816
2bd61a24c:     	add	x8, x8, #1421
2bd61a250:     	stp	x0, x8, [sp, #16]
2bd61a254:     	mov	w8, #40
2bd61a258:     	str	x8, [sp, #8]
2bd61a25c:     	str	x22, [sp]
2bd61a260:     	adrp	x1, #1826816
2bd61a264:     	add	x1, x1, #1738
2bd61a268:     	b	0x2bd619ae8 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x328>
2bd61a26c:     	str	x8, [sp, #48]
2bd61a270:     	adrp	x8, #1544192
2bd61a274:     	add	x8, x8, #1566
2bd61a278:     	mov	w9, #647
2bd61a27c:     	b	0x2bd61a084 <__Z19AVE_USL_Drv_PreparePvP23AppleAVEVA_InitSettingsPKc+0x8c4>
2bd61a280:     	bl	0x2c00e6210 <_vsnprintf+0x2c00e6210>
