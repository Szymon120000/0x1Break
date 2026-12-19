00000002bd64f6cc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC>:
2bd64f6cc:     	hint	#27
2bd64f6d0:     	sub	sp, sp, #240
2bd64f6d4:     	stp	x28, x27, [sp, #144]
2bd64f6d8:     	stp	x26, x25, [sp, #160]
2bd64f6dc:     	stp	x24, x23, [sp, #176]
2bd64f6e0:     	stp	x22, x21, [sp, #192]
2bd64f6e4:     	stp	x20, x19, [sp, #208]
2bd64f6e8:     	stp	x29, x30, [sp, #224]
2bd64f6ec:     	add	x29, sp, #224
2bd64f6f0:     	mov	x19, x0
2bd64f6f4:     	add	x8, x0, #18, lsl #12
2bd64f6f8:     	add	x25, x8, #3376
2bd64f6fc:     	add	x8, x0, #17, lsl #12
2bd64f700:     	add	x24, x8, #3236
2bd64f704:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd64f708:     	mov	x20, x0
2bd64f70c:     	stur	wzr, [x29, #-84]
2bd64f710:     	stur	xzr, [x29, #-96]
2bd64f714:     	mov	w0, #12
2bd64f718:     	mov	w1, #7
2bd64f71c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64f720:     	cbz	w0, 0x2bd64f790 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xc4>
2bd64f724:     	mov	w0, #12
2bd64f728:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64f72c:     	mov	x22, x0
2bd64f730:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f734:     	mov	x21, x0
2bd64f738:     	mov	w0, #7
2bd64f73c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f740:     	cbz	w22, 0x2bd64f774 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xa8>
2bd64f744:     	mov	w22, #12
2bd64f748:     	stp	x22, x0, [sp, #8]
2bd64f74c:     	str	x21, [sp]
2bd64f750:     	adrp	x0, #1425408
2bd64f754:     	add	x0, x0, #302
2bd64f758:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64f75c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f760:     	mov	x21, x0
2bd64f764:     	mov	w0, #7
2bd64f768:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f76c:     	stp	x22, x0, [sp, #8]
2bd64f770:     	b	0x2bd64f77c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xb0>
2bd64f774:     	mov	w8, #12
2bd64f778:     	stp	x8, x0, [sp, #8]
2bd64f77c:     	str	x21, [sp]
2bd64f780:     	adrp	x1, #1425408
2bd64f784:     	add	x1, x1, #360
2bd64f788:     	mov	w0, #3
2bd64f78c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd64f790:     	add	x8, x24, #1828
2bd64f794:     	ldr	d0, [x8]
2bd64f798:     	fcmp	d0, #0.0
2bd64f79c:     	b.lt	0x2bd64f828 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x15c>
2bd64f7a0:     	mov	x0, x19
2bd64f7a4:     	bl	0x2bd6de18c <__Z20AVE_HEVC_SetCQFactordP19_S_AVE_Session_HEVC>
2bd64f7a8:     	cbz	w0, 0x2bd64f828 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x15c>
2bd64f7ac:     	mov	w0, #16
2bd64f7b0:     	mov	w1, #5
2bd64f7b4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64f7b8:     	cbz	w0, 0x2bd64f828 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x15c>
2bd64f7bc:     	mov	w0, #16
2bd64f7c0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64f7c4:     	mov	x22, x0
2bd64f7c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f7cc:     	mov	x21, x0
2bd64f7d0:     	mov	w0, #5
2bd64f7d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f7d8:     	cbz	w22, 0x2bd64f80c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x140>
2bd64f7dc:     	mov	w22, #16
2bd64f7e0:     	stp	x22, x0, [sp, #8]
2bd64f7e4:     	str	x21, [sp]
2bd64f7e8:     	adrp	x0, #1335296
2bd64f7ec:     	add	x0, x0, #2088
2bd64f7f0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64f7f4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f7f8:     	mov	x21, x0
2bd64f7fc:     	mov	w0, #5
2bd64f800:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f804:     	stp	x22, x0, [sp, #8]
2bd64f808:     	b	0x2bd64f814 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x148>
2bd64f80c:     	mov	w8, #16
2bd64f810:     	stp	x8, x0, [sp, #8]
2bd64f814:     	str	x21, [sp]
2bd64f818:     	adrp	x1, #1335296
2bd64f81c:     	add	x1, x1, #2222
2bd64f820:     	mov	w0, #3
2bd64f824:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd64f828:     	ldr	w8, [x25, #888]
2bd64f82c:     	ldr	w9, [x24, #1720]
2bd64f830:     	stp	w8, w9, [x24, #136]
2bd64f834:     	ldr	w8, [x24, #1728]
2bd64f838:     	ldr	w9, [x24, #1780]
2bd64f83c:     	stp	w8, w9, [x24, #144]
2bd64f840:     	ldr	w8, [x24, #1820]
2bd64f844:     	ldr	w10, [x24, #1772]
2bd64f848:     	add	x9, x24, #1812
2bd64f84c:     	ldr	d0, [x9]
2bd64f850:     	ldr	w9, [x24, #1836]
2bd64f854:     	fcmp	d0, #0.0
2bd64f858:     	str	w8, [x24, #152]
2bd64f85c:     	stp	w9, w10, [x24, #156]
2bd64f860:     	b.lt	0x2bd64f8ec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x220>
2bd64f864:     	mov	x0, x19
2bd64f868:     	bl	0x2bd627ba8 <__Z19AVE_HEVC_SetQualitydP19_S_AVE_Session_HEVC>
2bd64f86c:     	cbz	w0, 0x2bd64f8ec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x220>
2bd64f870:     	mov	w0, #16
2bd64f874:     	mov	w1, #5
2bd64f878:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64f87c:     	cbz	w0, 0x2bd64f8ec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x220>
2bd64f880:     	mov	w0, #16
2bd64f884:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64f888:     	mov	x22, x0
2bd64f88c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f890:     	mov	x21, x0
2bd64f894:     	mov	w0, #5
2bd64f898:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f89c:     	cbz	w22, 0x2bd64f8d0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x204>
2bd64f8a0:     	mov	w22, #16
2bd64f8a4:     	stp	x22, x0, [sp, #8]
2bd64f8a8:     	str	x21, [sp]
2bd64f8ac:     	adrp	x0, #1425408
2bd64f8b0:     	add	x0, x0, #417
2bd64f8b4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64f8b8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f8bc:     	mov	x21, x0
2bd64f8c0:     	mov	w0, #5
2bd64f8c4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f8c8:     	stp	x22, x0, [sp, #8]
2bd64f8cc:     	b	0x2bd64f8d8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x20c>
2bd64f8d0:     	mov	w8, #16
2bd64f8d4:     	stp	x8, x0, [sp, #8]
2bd64f8d8:     	str	x21, [sp]
2bd64f8dc:     	adrp	x1, #1425408
2bd64f8e0:     	add	x1, x1, #545
2bd64f8e4:     	mov	w0, #3
2bd64f8e8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd64f8ec:     	ldr	w8, [x19, #1748]
2bd64f8f0:     	and	w8, w8, #0xfffffffe
2bd64f8f4:     	cmp	w8, #6
2bd64f8f8:     	b.ne	0x2bd64f9cc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x300>
2bd64f8fc:     	ldr	w0, [x20, #824]
2bd64f900:     	ldr	w1, [x24, #1784]
2bd64f904:     	sub	x2, x29, #84
2bd64f908:     	bl	0x2bd74de78 <__Z26AVE_RC_DecideVBVMaxBitRateiiPi>
2bd64f90c:     	cbz	w0, 0x2bd64f9c4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2f8>
2bd64f910:     	mov	x21, x0
2bd64f914:     	mov	w0, #16
2bd64f918:     	mov	w1, #4
2bd64f91c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64f920:     	cbz	w0, 0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd64f924:     	mov	w0, #16
2bd64f928:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64f92c:     	mov	x23, x0
2bd64f930:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f934:     	mov	x22, x0
2bd64f938:     	mov	w0, #4
2bd64f93c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f940:     	ldr	x8, [x19, #64]
2bd64f944:     	ldr	w9, [x20, #824]
2bd64f948:     	ldr	w10, [x24, #1784]
2bd64f94c:     	cbz	w23, 0x2bd64fcd4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x608>
2bd64f950:     	stp	x9, x10, [sp, #64]
2bd64f954:     	stp	x19, x8, [sp, #48]
2bd64f958:     	adrp	x23, #1323008
2bd64f95c:     	add	x23, x23, #3586
2bd64f960:     	mov	w25, #3438
2bd64f964:     	stp	x25, x23, [sp, #32]
2bd64f968:     	adrp	x26, #1335296
2bd64f96c:     	add	x26, x26, #2058
2bd64f970:     	stp	x0, x26, [sp, #16]
2bd64f974:     	mov	w27, #16
2bd64f978:     	adrp	x0, #1335296
2bd64f97c:     	add	x0, x0, #2570
2bd64f980:     	stp	x22, x27, [sp]
2bd64f984:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64f988:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64f98c:     	mov	x22, x0
2bd64f990:     	mov	w0, #4
2bd64f994:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64f998:     	ldr	x8, [x19, #64]
2bd64f99c:     	ldr	w9, [x20, #824]
2bd64f9a0:     	ldr	w10, [x24, #1784]
2bd64f9a4:     	stp	x9, x10, [sp, #64]
2bd64f9a8:     	stp	x19, x8, [sp, #48]
2bd64f9ac:     	stp	x25, x23, [sp, #32]
2bd64f9b0:     	stp	x0, x26, [sp, #16]
2bd64f9b4:     	adrp	x1, #1335296
2bd64f9b8:     	add	x1, x1, #2638
2bd64f9bc:     	str	x27, [sp, #8]
2bd64f9c0:     	b	0x2bd64fd44 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x678>
2bd64f9c4:     	ldur	w8, [x29, #-84]
2bd64f9c8:     	str	w8, [x19, #1824]
2bd64f9cc:     	ldr	d0, [x20, #832]
2bd64f9d0:     	ldr	d1, [x25, #896]
2bd64f9d4:     	add	x26, x24, #1796
2bd64f9d8:     	ldr	d2, [x26]
2bd64f9dc:     	ldr	x0, [x19, #1704]
2bd64f9e0:     	sub	x1, x29, #96
2bd64f9e4:     	bl	0x2bd61c490 <__Z26AVE_RC_DecideVBVBufferSizedddyPd>
2bd64f9e8:     	cbz	w0, 0x2bd64fabc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3f0>
2bd64f9ec:     	mov	x21, x0
2bd64f9f0:     	mov	w0, #16
2bd64f9f4:     	mov	w1, #4
2bd64f9f8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64f9fc:     	cbz	w0, 0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd64fa00:     	mov	w0, #16
2bd64fa04:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64fa08:     	mov	x23, x0
2bd64fa0c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fa10:     	mov	x22, x0
2bd64fa14:     	mov	w0, #4
2bd64fa18:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fa1c:     	ldr	x8, [x19, #64]
2bd64fa20:     	ldr	d0, [x20, #832]
2bd64fa24:     	ldr	d1, [x25, #896]
2bd64fa28:     	ldr	d2, [x26]
2bd64fa2c:     	ldr	x9, [x19, #1736]
2bd64fa30:     	cbz	w23, 0x2bd64fbc0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4f4>
2bd64fa34:     	str	x9, [sp, #88]
2bd64fa38:     	stp	d1, d2, [sp, #72]
2bd64fa3c:     	str	d0, [sp, #64]
2bd64fa40:     	stp	x19, x8, [sp, #48]
2bd64fa44:     	adrp	x23, #1323008
2bd64fa48:     	add	x23, x23, #3586
2bd64fa4c:     	mov	w24, #3449
2bd64fa50:     	stp	x24, x23, [sp, #32]
2bd64fa54:     	adrp	x27, #1335296
2bd64fa58:     	add	x27, x27, #2058
2bd64fa5c:     	stp	x0, x27, [sp, #16]
2bd64fa60:     	mov	w28, #16
2bd64fa64:     	adrp	x0, #1335296
2bd64fa68:     	add	x0, x0, #2705
2bd64fa6c:     	stp	x22, x28, [sp]
2bd64fa70:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64fa74:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fa78:     	mov	x22, x0
2bd64fa7c:     	mov	w0, #4
2bd64fa80:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fa84:     	ldr	x8, [x19, #64]
2bd64fa88:     	ldr	d0, [x20, #832]
2bd64fa8c:     	ldr	d1, [x25, #896]
2bd64fa90:     	ldr	d2, [x26]
2bd64fa94:     	ldr	x9, [x19, #1736]
2bd64fa98:     	str	x9, [sp, #88]
2bd64fa9c:     	stp	d1, d2, [sp, #72]
2bd64faa0:     	str	d0, [sp, #64]
2bd64faa4:     	stp	x19, x8, [sp, #48]
2bd64faa8:     	stp	x24, x23, [sp, #32]
2bd64faac:     	stp	x0, x27, [sp, #16]
2bd64fab0:     	adrp	x1, #1335296
2bd64fab4:     	add	x1, x1, #2786
2bd64fab8:     	b	0x2bd64fbb8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4ec>
2bd64fabc:     	ldur	d3, [x29, #-96]
2bd64fac0:     	str	d3, [x19, #1832]
2bd64fac4:     	ldr	d0, [x20, #840]
2bd64fac8:     	ldr	d1, [x25, #904]
2bd64facc:     	add	x26, x24, #1804
2bd64fad0:     	ldr	d2, [x26]
2bd64fad4:     	ldr	x0, [x19, #1704]
2bd64fad8:     	sub	x1, x29, #96
2bd64fadc:     	bl	0x2bd61ca84 <__Z28AVE_RC_DecideVBVInitialDelayddddyPd>
2bd64fae0:     	cbz	w0, 0x2bd64fbfc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x530>
2bd64fae4:     	mov	x21, x0
2bd64fae8:     	mov	w0, #16
2bd64faec:     	mov	w1, #4
2bd64faf0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64faf4:     	cbz	w0, 0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd64faf8:     	mov	w0, #16
2bd64fafc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64fb00:     	mov	x23, x0
2bd64fb04:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fb08:     	mov	x22, x0
2bd64fb0c:     	mov	w0, #4
2bd64fb10:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fb14:     	ldr	x8, [x19, #64]
2bd64fb18:     	ldr	d0, [x20, #840]
2bd64fb1c:     	ldr	d1, [x25, #904]
2bd64fb20:     	ldr	d2, [x26]
2bd64fb24:     	ldr	d3, [x19, #1832]
2bd64fb28:     	ldr	x9, [x19, #1736]
2bd64fb2c:     	cbz	w23, 0x2bd64fd08 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x63c>
2bd64fb30:     	str	x9, [sp, #96]
2bd64fb34:     	stp	d2, d3, [sp, #80]
2bd64fb38:     	stp	d0, d1, [sp, #64]
2bd64fb3c:     	stp	x19, x8, [sp, #48]
2bd64fb40:     	adrp	x23, #1323008
2bd64fb44:     	add	x23, x23, #3586
2bd64fb48:     	mov	w24, #3462
2bd64fb4c:     	stp	x24, x23, [sp, #32]
2bd64fb50:     	adrp	x27, #1335296
2bd64fb54:     	add	x27, x27, #2058
2bd64fb58:     	stp	x0, x27, [sp, #16]
2bd64fb5c:     	mov	w28, #16
2bd64fb60:     	adrp	x0, #1335296
2bd64fb64:     	add	x0, x0, #2866
2bd64fb68:     	stp	x22, x28, [sp]
2bd64fb6c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64fb70:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fb74:     	mov	x22, x0
2bd64fb78:     	mov	w0, #4
2bd64fb7c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fb80:     	ldr	x8, [x19, #64]
2bd64fb84:     	ldr	d0, [x20, #840]
2bd64fb88:     	ldr	d1, [x25, #904]
2bd64fb8c:     	ldr	d2, [x26]
2bd64fb90:     	ldr	d3, [x19, #1832]
2bd64fb94:     	ldr	x9, [x19, #1736]
2bd64fb98:     	str	x9, [sp, #96]
2bd64fb9c:     	stp	d2, d3, [sp, #80]
2bd64fba0:     	stp	d0, d1, [sp, #64]
2bd64fba4:     	stp	x19, x8, [sp, #48]
2bd64fba8:     	stp	x24, x23, [sp, #32]
2bd64fbac:     	stp	x0, x27, [sp, #16]
2bd64fbb0:     	adrp	x1, #1335296
2bd64fbb4:     	add	x1, x1, #2949
2bd64fbb8:     	str	x28, [sp, #8]
2bd64fbbc:     	b	0x2bd64fd44 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x678>
2bd64fbc0:     	str	x9, [sp, #88]
2bd64fbc4:     	stp	d1, d2, [sp, #72]
2bd64fbc8:     	str	d0, [sp, #64]
2bd64fbcc:     	stp	x19, x8, [sp, #48]
2bd64fbd0:     	adrp	x8, #1323008
2bd64fbd4:     	add	x8, x8, #3586
2bd64fbd8:     	mov	w9, #3449
2bd64fbdc:     	stp	x9, x8, [sp, #32]
2bd64fbe0:     	adrp	x8, #1335296
2bd64fbe4:     	add	x8, x8, #2058
2bd64fbe8:     	stp	x0, x8, [sp, #16]
2bd64fbec:     	mov	w8, #16
2bd64fbf0:     	adrp	x1, #1335296
2bd64fbf4:     	add	x1, x1, #2786
2bd64fbf8:     	b	0x2bd64fd40 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x674>
2bd64fbfc:     	ldur	d0, [x29, #-96]
2bd64fc00:     	str	d0, [x19, #1840]
2bd64fc04:     	ldr	w8, [x24, #1932]
2bd64fc08:     	cmp	w8, #0
2bd64fc0c:     	b.gt	0x2bd64fc2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x560>
2bd64fc10:     	ldr	w8, [x19, #2588]
2bd64fc14:     	ldr	w9, [x19, #1728]
2bd64fc18:     	cmp	w8, w9
2bd64fc1c:     	b.lt	0x2bd64fc2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x560>
2bd64fc20:     	str	wzr, [x19, #2588]
2bd64fc24:     	mov	w8, #1
2bd64fc28:     	str	w8, [x19, #1984]
2bd64fc2c:     	ldr	w8, [x19, #88]
2bd64fc30:     	cmp	w8, #29
2bd64fc34:     	b.lt	0x2bd64fdb4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x6e8>
2bd64fc38:     	ldrb	w8, [x19, #2036]
2bd64fc3c:     	tbz	w8, #6, 0x2bd64fdbc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x6f0>
2bd64fc40:     	ldr	w8, [x19, #2160]
2bd64fc44:     	mov	w9, #48
2bd64fc48:     	movk	w9, #2048, lsl #16
2bd64fc4c:     	tst	w8, w9
2bd64fc50:     	b.eq	0x2bd64fdbc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x6f0>
2bd64fc54:     	mov	w0, #16
2bd64fc58:     	mov	w1, #5
2bd64fc5c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64fc60:     	cbz	w0, 0x2bd64fda4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x6d8>
2bd64fc64:     	mov	w0, #16
2bd64fc68:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64fc6c:     	mov	x22, x0
2bd64fc70:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fc74:     	mov	x21, x0
2bd64fc78:     	mov	w0, #5
2bd64fc7c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fc80:     	ldr	w8, [x19, #2160]
2bd64fc84:     	cbz	w22, 0x2bd64fd74 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x6a8>
2bd64fc88:     	mov	w22, #3485
2bd64fc8c:     	stp	x22, x8, [sp, #32]
2bd64fc90:     	adrp	x23, #1335296
2bd64fc94:     	add	x23, x23, #2058
2bd64fc98:     	stp	x0, x23, [sp, #16]
2bd64fc9c:     	mov	w26, #16
2bd64fca0:     	stp	x21, x26, [sp]
2bd64fca4:     	adrp	x0, #1425408
2bd64fca8:     	add	x0, x0, #672
2bd64fcac:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64fcb0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fcb4:     	mov	x21, x0
2bd64fcb8:     	mov	w0, #5
2bd64fcbc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fcc0:     	ldr	w8, [x19, #2160]
2bd64fcc4:     	stp	x22, x8, [sp, #32]
2bd64fcc8:     	stp	x0, x23, [sp, #16]
2bd64fccc:     	str	x26, [sp, #8]
2bd64fcd0:     	b	0x2bd64fd90 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x6c4>
2bd64fcd4:     	stp	x9, x10, [sp, #64]
2bd64fcd8:     	stp	x19, x8, [sp, #48]
2bd64fcdc:     	adrp	x8, #1323008
2bd64fce0:     	add	x8, x8, #3586
2bd64fce4:     	mov	w9, #3438
2bd64fce8:     	stp	x9, x8, [sp, #32]
2bd64fcec:     	adrp	x8, #1335296
2bd64fcf0:     	add	x8, x8, #2058
2bd64fcf4:     	stp	x0, x8, [sp, #16]
2bd64fcf8:     	mov	w8, #16
2bd64fcfc:     	adrp	x1, #1335296
2bd64fd00:     	add	x1, x1, #2638
2bd64fd04:     	b	0x2bd64fd40 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x674>
2bd64fd08:     	str	x9, [sp, #96]
2bd64fd0c:     	stp	d2, d3, [sp, #80]
2bd64fd10:     	stp	d0, d1, [sp, #64]
2bd64fd14:     	stp	x19, x8, [sp, #48]
2bd64fd18:     	adrp	x8, #1323008
2bd64fd1c:     	add	x8, x8, #3586
2bd64fd20:     	mov	w9, #3462
2bd64fd24:     	stp	x9, x8, [sp, #32]
2bd64fd28:     	adrp	x8, #1335296
2bd64fd2c:     	add	x8, x8, #2058
2bd64fd30:     	stp	x0, x8, [sp, #16]
2bd64fd34:     	mov	w8, #16
2bd64fd38:     	adrp	x1, #1335296
2bd64fd3c:     	add	x1, x1, #2949
2bd64fd40:     	str	x8, [sp, #8]
2bd64fd44:     	str	x22, [sp]
2bd64fd48:     	mov	w0, #3
2bd64fd4c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd64fd50:     	mov	x0, x21
2bd64fd54:     	ldp	x29, x30, [sp, #224]
2bd64fd58:     	ldp	x20, x19, [sp, #208]
2bd64fd5c:     	ldp	x22, x21, [sp, #192]
2bd64fd60:     	ldp	x24, x23, [sp, #176]
2bd64fd64:     	ldp	x26, x25, [sp, #160]
2bd64fd68:     	ldp	x28, x27, [sp, #144]
2bd64fd6c:     	add	sp, sp, #240
2bd64fd70:     	<unknown>
2bd64fd74:     	mov	w9, #3485
2bd64fd78:     	stp	x9, x8, [sp, #32]
2bd64fd7c:     	adrp	x8, #1335296
2bd64fd80:     	add	x8, x8, #2058
2bd64fd84:     	stp	x0, x8, [sp, #16]
2bd64fd88:     	mov	w8, #16
2bd64fd8c:     	str	x8, [sp, #8]
2bd64fd90:     	str	x21, [sp]
2bd64fd94:     	adrp	x1, #1425408
2bd64fd98:     	add	x1, x1, #778
2bd64fd9c:     	mov	w0, #3
2bd64fda0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd64fda4:     	ldr	w8, [x19, #2036]
2bd64fda8:     	and	w8, w8, #0xffffffbf
2bd64fdac:     	str	w8, [x19, #2036]
2bd64fdb0:     	ldr	w8, [x19, #88]
2bd64fdb4:     	cmp	w8, #16
2bd64fdb8:     	b.lt	0x2bd64fdd0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x704>
2bd64fdbc:     	ldr	w8, [x19, #40]
2bd64fdc0:     	cmp	w8, #2
2bd64fdc4:     	b.eq	0x2bd64fdd0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x704>
2bd64fdc8:     	ldur	x8, [x24, #28]
2bd64fdcc:     	cbz	x8, 0x2bd64fe68 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x79c>
2bd64fdd0:     	ldr	w8, [x19, #732]
2bd64fdd4:     	and	w8, w8, #0xfffffc3f
2bd64fdd8:     	str	w8, [x19, #732]
2bd64fddc:     	strb	wzr, [x19, #2906]
2bd64fde0:     	ldur	x8, [x24, #28]
2bd64fde4:     	cbz	x8, 0x2bd64fe70 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x7a4>
2bd64fde8:     	mov	w0, #16
2bd64fdec:     	mov	w1, #5
2bd64fdf0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64fdf4:     	cbz	w0, 0x2bd64fe70 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x7a4>
2bd64fdf8:     	mov	w0, #16
2bd64fdfc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64fe00:     	mov	x22, x0
2bd64fe04:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fe08:     	mov	x21, x0
2bd64fe0c:     	mov	w0, #5
2bd64fe10:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fe14:     	cbz	w22, 0x2bd64fe48 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x77c>
2bd64fe18:     	mov	w22, #16
2bd64fe1c:     	stp	x22, x0, [sp, #8]
2bd64fe20:     	str	x21, [sp]
2bd64fe24:     	adrp	x0, #1425408
2bd64fe28:     	add	x0, x0, #883
2bd64fe2c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64fe30:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fe34:     	mov	x21, x0
2bd64fe38:     	mov	w0, #5
2bd64fe3c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64fe40:     	stp	x22, x0, [sp, #8]
2bd64fe44:     	b	0x2bd64fe50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x784>
2bd64fe48:     	mov	w8, #16
2bd64fe4c:     	stp	x8, x0, [sp, #8]
2bd64fe50:     	str	x21, [sp]
2bd64fe54:     	adrp	x1, #1425408
2bd64fe58:     	add	x1, x1, #941
2bd64fe5c:     	mov	w0, #3
2bd64fe60:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd64fe64:     	b	0x2bd64fe70 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x7a4>
2bd64fe68:     	ldr	w8, [x24, #1864]
2bd64fe6c:     	cbz	w8, 0x2bd64fdd0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x704>
2bd64fe70:     	ldr	w8, [x25]
2bd64fe74:     	cmp	w8, #1
2bd64fe78:     	b.lt	0x2bd64ff20 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x854>
2bd64fe7c:     	ldr	w8, [x25, #4]
2bd64fe80:     	cmp	w8, #1
2bd64fe84:     	b.lt	0x2bd64ff20 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x854>
2bd64fe88:     	mov	w0, #3
2bd64fe8c:     	mov	w1, #4
2bd64fe90:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd64fe94:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd64fe98:     	mov	w0, #3
2bd64fe9c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd64fea0:     	mov	x20, x0
2bd64fea4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fea8:     	mov	x19, x0
2bd64feac:     	mov	w0, #4
2bd64feb0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64feb4:     	ldp	w8, w9, [x25]
2bd64feb8:     	cbz	w20, 0x2bd6502a4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xbd8>
2bd64febc:     	stp	x8, x9, [sp, #48]
2bd64fec0:     	adrp	x20, #1327104
2bd64fec4:     	add	x20, x20, #1566
2bd64fec8:     	mov	w21, #3524
2bd64fecc:     	stp	x21, x20, [sp, #32]
2bd64fed0:     	adrp	x22, #1335296
2bd64fed4:     	add	x22, x22, #2058
2bd64fed8:     	stp	x0, x22, [sp, #16]
2bd64fedc:     	mov	w23, #3
2bd64fee0:     	adrp	x0, #1425408
2bd64fee4:     	add	x0, x0, #998
2bd64fee8:     	stp	x19, x23, [sp]
2bd64feec:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd64fef0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd64fef4:     	mov	x19, x0
2bd64fef8:     	mov	w0, #4
2bd64fefc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd64ff00:     	ldp	w8, w9, [x25]
2bd64ff04:     	stp	x8, x9, [sp, #48]
2bd64ff08:     	stp	x21, x20, [sp, #32]
2bd64ff0c:     	stp	x0, x22, [sp, #16]
2bd64ff10:     	adrp	x1, #1425408
2bd64ff14:     	add	x1, x1, #1114
2bd64ff18:     	str	x23, [sp, #8]
2bd64ff1c:     	b	0x2bd6502d4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xc08>
2bd64ff20:     	mov	w8, #46093
2bd64ff24:     	mov	w9, #28690
2bd64ff28:     	mov	w10, #21037
2bd64ff2c:     	add	x23, x19, x8
2bd64ff30:     	add	x27, x19, x9
2bd64ff34:     	add	x26, x19, x10
2bd64ff38:     	ldr	w8, [x19, #2036]
2bd64ff3c:     	tbz	w8, #26, 0x2bd64ffec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x920>
2bd64ff40:     	ldr	x9, [x19, #1736]
2bd64ff44:     	and	x9, x9, #0xfffffffdffffffff
2bd64ff48:     	str	x9, [x19, #1736]
2bd64ff4c:     	ldr	x9, [x19, #1704]
2bd64ff50:     	and	x9, x9, #0xfffffffffffffffb
2bd64ff54:     	str	x9, [x19, #1704]
2bd64ff58:     	ldr	d0, [x19, #2056]
2bd64ff5c:     	adrp	x9, #1175552
2bd64ff60:     	ldr	d1, [x9, #3704]
2bd64ff64:     	and.8b	v0, v0, v1
2bd64ff68:     	str	d0, [x19, #2056]
2bd64ff6c:     	mov	w9, #32397
2bd64ff70:     	movk	w9, #63231, lsl #16
2bd64ff74:     	and	w8, w8, w9
2bd64ff78:     	str	w8, [x19, #2036]
2bd64ff7c:     	strb	wzr, [x26]
2bd64ff80:     	strh	wzr, [x23]
2bd64ff84:     	strb	wzr, [x27, #2150]
2bd64ff88:     	strb	wzr, [x23, #665]
2bd64ff8c:     	ldr	w8, [x19, #2048]
2bd64ff90:     	cmn	w8, #13
2bd64ff94:     	b.gt	0x2bd64ffa8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x8dc>
2bd64ff98:     	ldr	w8, [x19, #14596]
2bd64ff9c:     	lsl	w9, w8, #1
2bd64ffa0:     	sub	w8, w9, w8, lsl #3
2bd64ffa4:     	str	w8, [x19, #2048]
2bd64ffa8:     	ldr	w8, [x19, #2052]
2bd64ffac:     	cmn	w8, #13
2bd64ffb0:     	b.gt	0x2bd64ffbc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x8f0>
2bd64ffb4:     	mov	w8, #48
2bd64ffb8:     	str	w8, [x19, #2052]
2bd64ffbc:     	ldr	w8, [x19, #1848]
2bd64ffc0:     	cmn	w8, #13
2bd64ffc4:     	b.gt	0x2bd64ffd8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x90c>
2bd64ffc8:     	ldr	w8, [x19, #14596]
2bd64ffcc:     	lsl	w9, w8, #1
2bd64ffd0:     	sub	w8, w9, w8, lsl #3
2bd64ffd4:     	str	w8, [x19, #1848]
2bd64ffd8:     	ldr	w8, [x19, #1852]
2bd64ffdc:     	cmn	w8, #13
2bd64ffe0:     	b.gt	0x2bd64ffec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x920>
2bd64ffe4:     	mov	w8, #48
2bd64ffe8:     	str	w8, [x19, #1852]
2bd64ffec:     	ldr	w8, [x19, #1748]
2bd64fff0:     	cmp	w8, #4
2bd64fff4:     	b.eq	0x2bd6500a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x9dc>
2bd64fff8:     	cmp	w8, #20
2bd64fffc:     	b.ne	0x2bd650144 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xa78>
2bd650000:     	ldr	w9, [x19, #2540]
2bd650004:     	cmp	w9, #1
2bd650008:     	b.eq	0x2bd650144 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xa78>
2bd65000c:     	mov	w0, #3
2bd650010:     	mov	w1, #4
2bd650014:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650018:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd65001c:     	mov	w0, #3
2bd650020:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650024:     	mov	x21, x0
2bd650028:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65002c:     	mov	x20, x0
2bd650030:     	mov	w0, #4
2bd650034:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650038:     	ldr	w8, [x19, #2540]
2bd65003c:     	ldr	w9, [x19, #1748]
2bd650040:     	cbz	w21, 0x2bd650450 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xd84>
2bd650044:     	stp	x8, x9, [sp, #48]
2bd650048:     	adrp	x21, #1323008
2bd65004c:     	add	x21, x21, #1566
2bd650050:     	mov	w22, #3578
2bd650054:     	stp	x22, x21, [sp, #32]
2bd650058:     	adrp	x23, #1331200
2bd65005c:     	add	x23, x23, #2058
2bd650060:     	stp	x0, x23, [sp, #16]
2bd650064:     	mov	w24, #3
2bd650068:     	adrp	x0, #1421312
2bd65006c:     	add	x0, x0, #1229
2bd650070:     	stp	x20, x24, [sp]
2bd650074:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650078:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65007c:     	mov	x20, x0
2bd650080:     	mov	w0, #4
2bd650084:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650088:     	ldr	w8, [x19, #2540]
2bd65008c:     	ldr	w9, [x19, #1748]
2bd650090:     	stp	x8, x9, [sp, #48]
2bd650094:     	stp	x22, x21, [sp, #32]
2bd650098:     	stp	x0, x23, [sp, #16]
2bd65009c:     	adrp	x1, #1421312
2bd6500a0:     	add	x1, x1, #1315
2bd6500a4:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd6500a8:     	ldur	x9, [x24, #28]
2bd6500ac:     	cbz	x9, 0x2bd650144 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xa78>
2bd6500b0:     	mov	w0, #3
2bd6500b4:     	mov	w1, #4
2bd6500b8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6500bc:     	cbz	w0, 0x2bd6504b8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xdec>
2bd6500c0:     	mov	w0, #3
2bd6500c4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6500c8:     	mov	x21, x0
2bd6500cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6500d0:     	mov	x20, x0
2bd6500d4:     	mov	w0, #4
2bd6500d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6500dc:     	ldr	w8, [x19, #2540]
2bd6500e0:     	cbz	w21, 0x2bd650418 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xd4c>
2bd6500e4:     	adrp	x21, #1323008
2bd6500e8:     	add	x21, x21, #1566
2bd6500ec:     	mov	w22, #3587
2bd6500f0:     	stp	x21, x8, [sp, #40]
2bd6500f4:     	adrp	x23, #1331200
2bd6500f8:     	add	x23, x23, #2058
2bd6500fc:     	stp	x23, x22, [sp, #24]
2bd650100:     	str	x0, [sp, #16]
2bd650104:     	mov	w24, #3
2bd650108:     	adrp	x0, #1331200
2bd65010c:     	add	x0, x0, #3587
2bd650110:     	stp	x20, x24, [sp]
2bd650114:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650118:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65011c:     	mov	x20, x0
2bd650120:     	mov	w0, #4
2bd650124:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650128:     	ldr	w8, [x19, #2540]
2bd65012c:     	stp	x21, x8, [sp, #40]
2bd650130:     	stp	x23, x22, [sp, #24]
2bd650134:     	stp	x24, x0, [sp, #8]
2bd650138:     	adrp	x1, #1331200
2bd65013c:     	add	x1, x1, #3682
2bd650140:     	b	0x2bd650448 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xd7c>
2bd650144:     	ldr	w9, [x24, #4068]
2bd650148:     	tbz	w9, #31, 0x2bd650188 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xabc>
2bd65014c:     	ldr	w9, [x19, #2540]
2bd650150:     	cmp	w9, #38
2bd650154:     	b.hi	0x2bd650188 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xabc>
2bd650158:     	mov	w10, #1
2bd65015c:     	lsl	x9, x10, x9
2bd650160:     	mov	x10, #2
2bd650164:     	movk	x10, #16, lsl #16
2bd650168:     	movk	x10, #64, lsl #32
2bd65016c:     	tst	x9, x10
2bd650170:     	b.eq	0x2bd650188 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xabc>
2bd650174:     	ldr	w9, [x19, #88]
2bd650178:     	cmp	w9, #28
2bd65017c:     	mov	w9, #3
2bd650180:     	csel	w9, w9, wzr, gt
2bd650184:     	str	w9, [x19, #2084]
2bd650188:     	add	x28, x19, #1704
2bd65018c:     	ldr	w9, [x24, #1852]
2bd650190:     	tbz	w9, #31, 0x2bd6501c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xaf4>
2bd650194:     	cmp	w8, #8
2bd650198:     	b.hi	0x2bd6501c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xaf4>
2bd65019c:     	mov	w9, #1
2bd6501a0:     	lsl	w9, w9, w8
2bd6501a4:     	mov	w10, #352
2bd6501a8:     	tst	w9, w10
2bd6501ac:     	b.eq	0x2bd6501c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xaf4>
2bd6501b0:     	ldr	x9, [x19, #1704]
2bd6501b4:     	orr	x9, x9, #0x400
2bd6501b8:     	str	x9, [x19, #1704]
2bd6501bc:     	str	wzr, [x19, #1744]
2bd6501c0:     	ldrb	w9, [x28, #1]
2bd6501c4:     	tbnz	w9, #2, 0x2bd6501d0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xb04>
2bd6501c8:     	ldr	w9, [x19, #1952]
2bd6501cc:     	b	0x2bd650200 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xb34>
2bd6501d0:     	ldr	x9, [x19, #1736]
2bd6501d4:     	orr	x9, x9, #0x4
2bd6501d8:     	str	x9, [x19, #1736]
2bd6501dc:     	ldr	w9, [x19, #1952]
2bd6501e0:     	cmp	w9, #2
2bd6501e4:     	b.ne	0x2bd6501f0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xb24>
2bd6501e8:     	mov	w9, #3
2bd6501ec:     	str	w9, [x19, #1952]
2bd6501f0:     	cmp	w8, #4
2bd6501f4:     	b.ne	0x2bd650200 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xb34>
2bd6501f8:     	ldr	w8, [x20, #796]
2bd6501fc:     	cbz	w8, 0x2bd650338 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xc6c>
2bd650200:     	cmp	w9, #3
2bd650204:     	b.le	0x2bd650314 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xc48>
2bd650208:     	mov	w0, #16
2bd65020c:     	mov	w1, #5
2bd650210:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650214:     	cbz	w0, 0x2bd65030c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xc40>
2bd650218:     	mov	w0, #16
2bd65021c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650220:     	mov	x22, x0
2bd650224:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650228:     	mov	x21, x0
2bd65022c:     	mov	w0, #5
2bd650230:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650234:     	ldr	w8, [x19, #1952]
2bd650238:     	mov	w9, #3
2bd65023c:     	cbz	w22, 0x2bd6502dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xc10>
2bd650240:     	stp	x8, x9, [sp, #40]
2bd650244:     	mov	w9, #3649
2bd650248:     	adrp	x22, #1331200
2bd65024c:     	add	x22, x22, #2058
2bd650250:     	stp	x22, x9, [sp, #24]
2bd650254:     	str	x0, [sp, #16]
2bd650258:     	mov	w8, #16
2bd65025c:     	adrp	x0, #1335296
2bd650260:     	add	x0, x0, #0
2bd650264:     	stp	x21, x8, [sp]
2bd650268:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65026c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650270:     	mov	x21, x0
2bd650274:     	mov	w0, #5
2bd650278:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65027c:     	ldr	w8, [x19, #1952]
2bd650280:     	mov	w9, #3
2bd650284:     	stp	x8, x9, [sp, #40]
2bd650288:     	mov	w8, #3649
2bd65028c:     	stp	x22, x8, [sp, #24]
2bd650290:     	str	x0, [sp, #16]
2bd650294:     	adrp	x1, #1335296
2bd650298:     	add	x1, x1, #105
2bd65029c:     	mov	w8, #16
2bd6502a0:     	b	0x2bd650300 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xc34>
2bd6502a4:     	stp	x8, x9, [sp, #48]
2bd6502a8:     	adrp	x8, #1323008
2bd6502ac:     	add	x8, x8, #1566
2bd6502b0:     	mov	w9, #3524
2bd6502b4:     	stp	x9, x8, [sp, #32]
2bd6502b8:     	adrp	x8, #1331200
2bd6502bc:     	add	x8, x8, #2058
2bd6502c0:     	stp	x0, x8, [sp, #16]
2bd6502c4:     	mov	w8, #3
2bd6502c8:     	adrp	x1, #1421312
2bd6502cc:     	add	x1, x1, #1114
2bd6502d0:     	str	x8, [sp, #8]
2bd6502d4:     	str	x19, [sp]
2bd6502d8:     	b	0x2bd651620 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f54>
2bd6502dc:     	stp	x8, x9, [sp, #40]
2bd6502e0:     	mov	w9, #3649
2bd6502e4:     	adrp	x8, #1331200
2bd6502e8:     	add	x8, x8, #2058
2bd6502ec:     	stp	x8, x9, [sp, #24]
2bd6502f0:     	str	x0, [sp, #16]
2bd6502f4:     	mov	w8, #16
2bd6502f8:     	adrp	x1, #1335296
2bd6502fc:     	add	x1, x1, #105
2bd650300:     	stp	x21, x8, [sp]
2bd650304:     	mov	w0, #3
2bd650308:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65030c:     	mov	w9, #3
2bd650310:     	str	w9, [x19, #1952]
2bd650314:     	ldr	w10, [x19, #88]
2bd650318:     	ldr	w8, [x19, #1936]
2bd65031c:     	cmp	w10, #3
2bd650320:     	b.lt	0x2bd6504e0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xe14>
2bd650324:     	tbz	w8, #10, 0x2bd6504e8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xe1c>
2bd650328:     	cbz	w9, 0x2bd6503b8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xcec>
2bd65032c:     	mov	w8, #1
2bd650330:     	strb	w8, [x19, #2216]
2bd650334:     	b	0x2bd6504e8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xe1c>
2bd650338:     	mov	w0, #3
2bd65033c:     	mov	w1, #4
2bd650340:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650344:     	cbz	w0, 0x2bd6504b8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xdec>
2bd650348:     	mov	w0, #3
2bd65034c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650350:     	mov	x20, x0
2bd650354:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650358:     	mov	x19, x0
2bd65035c:     	mov	w0, #4
2bd650360:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650364:     	cbz	w20, 0x2bd650480 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xdb4>
2bd650368:     	adrp	x20, #1323008
2bd65036c:     	add	x20, x20, #1566
2bd650370:     	mov	w21, #3635
2bd650374:     	stp	x21, x20, [sp, #32]
2bd650378:     	adrp	x22, #1331200
2bd65037c:     	add	x22, x22, #2058
2bd650380:     	stp	x0, x22, [sp, #16]
2bd650384:     	mov	w23, #3
2bd650388:     	stp	x19, x23, [sp]
2bd65038c:     	adrp	x0, #1331200
2bd650390:     	add	x0, x0, #3776
2bd650394:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650398:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65039c:     	mov	x19, x0
2bd6503a0:     	mov	w0, #4
2bd6503a4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6503a8:     	stp	x21, x20, [sp, #32]
2bd6503ac:     	stp	x0, x22, [sp, #16]
2bd6503b0:     	str	x23, [sp, #8]
2bd6503b4:     	b	0x2bd6504a4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xdd8>
2bd6503b8:     	mov	w0, #16
2bd6503bc:     	mov	w1, #5
2bd6503c0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6503c4:     	cbz	w0, 0x2bd6504dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xe10>
2bd6503c8:     	mov	w0, #16
2bd6503cc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6503d0:     	mov	x22, x0
2bd6503d4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6503d8:     	mov	x21, x0
2bd6503dc:     	mov	w0, #5
2bd6503e0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6503e4:     	cbz	w22, 0x2bd6504c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xdf4>
2bd6503e8:     	mov	w22, #16
2bd6503ec:     	stp	x22, x0, [sp, #8]
2bd6503f0:     	str	x21, [sp]
2bd6503f4:     	adrp	x0, #1335296
2bd6503f8:     	add	x0, x0, #209
2bd6503fc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650400:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650404:     	mov	x21, x0
2bd650408:     	mov	w0, #5
2bd65040c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650410:     	stp	x22, x0, [sp, #8]
2bd650414:     	b	0x2bd6504c8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xdfc>
2bd650418:     	str	x8, [sp, #48]
2bd65041c:     	adrp	x8, #1323008
2bd650420:     	add	x8, x8, #1566
2bd650424:     	mov	w9, #3587
2bd650428:     	stp	x9, x8, [sp, #32]
2bd65042c:     	adrp	x8, #1331200
2bd650430:     	add	x8, x8, #2058
2bd650434:     	stp	x0, x8, [sp, #16]
2bd650438:     	mov	w8, #3
2bd65043c:     	adrp	x1, #1331200
2bd650440:     	add	x1, x1, #3682
2bd650444:     	str	x8, [sp, #8]
2bd650448:     	str	x20, [sp]
2bd65044c:     	b	0x2bd6504b0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xde4>
2bd650450:     	stp	x8, x9, [sp, #48]
2bd650454:     	adrp	x8, #1323008
2bd650458:     	add	x8, x8, #1566
2bd65045c:     	mov	w9, #3578
2bd650460:     	stp	x9, x8, [sp, #32]
2bd650464:     	adrp	x8, #1331200
2bd650468:     	add	x8, x8, #2058
2bd65046c:     	stp	x0, x8, [sp, #16]
2bd650470:     	mov	w8, #3
2bd650474:     	adrp	x1, #1421312
2bd650478:     	add	x1, x1, #1315
2bd65047c:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd650480:     	adrp	x8, #1323008
2bd650484:     	add	x8, x8, #1566
2bd650488:     	mov	w9, #3635
2bd65048c:     	stp	x9, x8, [sp, #32]
2bd650490:     	adrp	x8, #1331200
2bd650494:     	add	x8, x8, #2058
2bd650498:     	stp	x0, x8, [sp, #16]
2bd65049c:     	mov	w8, #3
2bd6504a0:     	str	x8, [sp, #8]
2bd6504a4:     	str	x19, [sp]
2bd6504a8:     	adrp	x1, #1331200
2bd6504ac:     	add	x1, x1, #3848
2bd6504b0:     	mov	w0, #3
2bd6504b4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6504b8:     	mov	w21, #-1000
2bd6504bc:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd6504c0:     	mov	w8, #16
2bd6504c4:     	stp	x8, x0, [sp, #8]
2bd6504c8:     	str	x21, [sp]
2bd6504cc:     	adrp	x1, #1335296
2bd6504d0:     	add	x1, x1, #299
2bd6504d4:     	mov	w0, #3
2bd6504d8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6504dc:     	ldr	w8, [x19, #1936]
2bd6504e0:     	and	w8, w8, #0xfffffbff
2bd6504e4:     	str	w8, [x19, #1936]
2bd6504e8:     	ldr	w8, [x19, #856]
2bd6504ec:     	cmp	w8, #33
2bd6504f0:     	b.ge	0x2bd6505b0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xee4>
2bd6504f4:     	cbz	w8, 0x2bd650674 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xfa8>
2bd6504f8:     	ldr	w8, [x24]
2bd6504fc:     	cmp	w8, #9
2bd650500:     	b.hi	0x2bd65064c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xf80>
2bd650504:     	mov	w9, #1
2bd650508:     	lsl	w8, w9, w8
2bd65050c:     	mov	w9, #586
2bd650510:     	tst	w8, w9
2bd650514:     	b.eq	0x2bd65064c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xf80>
2bd650518:     	ldrb	w8, [x19, #2445]
2bd65051c:     	cmp	w8, #1
2bd650520:     	b.ne	0x2bd65064c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xf80>
2bd650524:     	ldr	w8, [x19, #14596]
2bd650528:     	cmp	w8, #2
2bd65052c:     	b.lo	0x2bd65064c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xf80>
2bd650530:     	mov	w0, #16
2bd650534:     	mov	w1, #4
2bd650538:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65053c:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd650540:     	mov	w0, #16
2bd650544:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650548:     	mov	x20, x0
2bd65054c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650550:     	mov	x19, x0
2bd650554:     	mov	w0, #4
2bd650558:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65055c:     	cbz	w20, 0x2bd65097c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x12b0>
2bd650560:     	adrp	x20, #1323008
2bd650564:     	add	x20, x20, #1566
2bd650568:     	mov	w21, #3702
2bd65056c:     	stp	x21, x20, [sp, #32]
2bd650570:     	adrp	x22, #1331200
2bd650574:     	add	x22, x22, #2058
2bd650578:     	stp	x0, x22, [sp, #16]
2bd65057c:     	mov	w23, #16
2bd650580:     	stp	x19, x23, [sp]
2bd650584:     	adrp	x0, #1421312
2bd650588:     	add	x0, x0, #1400
2bd65058c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650590:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650594:     	mov	x19, x0
2bd650598:     	mov	w0, #4
2bd65059c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6505a0:     	stp	x21, x20, [sp, #32]
2bd6505a4:     	stp	x0, x22, [sp, #16]
2bd6505a8:     	str	x23, [sp, #8]
2bd6505ac:     	b	0x2bd6509a0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x12d4>
2bd6505b0:     	mov	w0, #3
2bd6505b4:     	mov	w1, #4
2bd6505b8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6505bc:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd6505c0:     	mov	w0, #3
2bd6505c4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6505c8:     	mov	x21, x0
2bd6505cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6505d0:     	mov	x20, x0
2bd6505d4:     	mov	w0, #4
2bd6505d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6505dc:     	ldr	w8, [x19, #856]
2bd6505e0:     	cbz	w21, 0x2bd650708 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x103c>
2bd6505e4:     	mov	w21, #32
2bd6505e8:     	stp	x8, x21, [sp, #48]
2bd6505ec:     	adrp	x22, #1335296
2bd6505f0:     	add	x22, x22, #721
2bd6505f4:     	mov	w23, #3690
2bd6505f8:     	stp	x23, x22, [sp, #32]
2bd6505fc:     	adrp	x24, #1331200
2bd650600:     	add	x24, x24, #2058
2bd650604:     	stp	x0, x24, [sp, #16]
2bd650608:     	mov	w25, #3
2bd65060c:     	adrp	x0, #1335296
2bd650610:     	add	x0, x0, #632
2bd650614:     	stp	x20, x25, [sp]
2bd650618:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65061c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650620:     	mov	x20, x0
2bd650624:     	mov	w0, #4
2bd650628:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65062c:     	ldr	w8, [x19, #856]
2bd650630:     	stp	x8, x21, [sp, #48]
2bd650634:     	stp	x23, x22, [sp, #32]
2bd650638:     	stp	x0, x24, [sp, #16]
2bd65063c:     	adrp	x1, #1335296
2bd650640:     	add	x1, x1, #792
2bd650644:     	str	x25, [sp, #8]
2bd650648:     	b	0x2bd65161c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f50>
2bd65064c:     	ldr	w8, [x19, #14128]
2bd650650:     	cmp	w8, #1
2bd650654:     	b.hi	0x2bd650b54 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1488>
2bd650658:     	stur	x26, [x29, #-104]
2bd65065c:     	ldrb	w8, [x19, #2445]
2bd650660:     	cmp	w8, #1
2bd650664:     	b.ne	0x2bd65073c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1070>
2bd650668:     	ldr	w8, [x19, #14596]
2bd65066c:     	add	w26, w8, #8
2bd650670:     	b	0x2bd650740 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1074>
2bd650674:     	mov	w0, #3
2bd650678:     	mov	w1, #4
2bd65067c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650680:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd650684:     	mov	w0, #3
2bd650688:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd65068c:     	mov	x21, x0
2bd650690:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650694:     	mov	x20, x0
2bd650698:     	mov	w0, #4
2bd65069c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6506a0:     	ldr	w8, [x19, #856]
2bd6506a4:     	cbz	w21, 0x2bd6507f8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x112c>
2bd6506a8:     	adrp	x21, #1335296
2bd6506ac:     	add	x21, x21, #935
2bd6506b0:     	mov	w22, #3691
2bd6506b4:     	stp	x21, x8, [sp, #40]
2bd6506b8:     	adrp	x23, #1331200
2bd6506bc:     	add	x23, x23, #2058
2bd6506c0:     	stp	x23, x22, [sp, #24]
2bd6506c4:     	str	x0, [sp, #16]
2bd6506c8:     	mov	w24, #3
2bd6506cc:     	adrp	x0, #1335296
2bd6506d0:     	add	x0, x0, #880
2bd6506d4:     	stp	x20, x24, [sp]
2bd6506d8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6506dc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6506e0:     	mov	x20, x0
2bd6506e4:     	mov	w0, #4
2bd6506e8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6506ec:     	ldr	w8, [x19, #856]
2bd6506f0:     	stp	x21, x8, [sp, #40]
2bd6506f4:     	stp	x23, x22, [sp, #24]
2bd6506f8:     	str	x0, [sp, #16]
2bd6506fc:     	adrp	x1, #1335296
2bd650700:     	add	x1, x1, #978
2bd650704:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd650708:     	mov	w9, #32
2bd65070c:     	stp	x8, x9, [sp, #48]
2bd650710:     	adrp	x8, #1335296
2bd650714:     	add	x8, x8, #721
2bd650718:     	mov	w9, #3690
2bd65071c:     	stp	x9, x8, [sp, #32]
2bd650720:     	adrp	x8, #1331200
2bd650724:     	add	x8, x8, #2058
2bd650728:     	stp	x0, x8, [sp, #16]
2bd65072c:     	mov	w8, #3
2bd650730:     	adrp	x1, #1335296
2bd650734:     	add	x1, x1, #792
2bd650738:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd65073c:     	ldr	w26, [x19, #2172]
2bd650740:     	ldr	w8, [x19, #14552]
2bd650744:     	cbz	w8, 0x2bd6508c4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x11f8>
2bd650748:     	cmp	w8, #3
2bd65074c:     	b.eq	0x2bd650828 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x115c>
2bd650750:     	cmp	w8, #2
2bd650754:     	b.ne	0x2bd650a44 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1378>
2bd650758:     	mov	w0, #16
2bd65075c:     	mov	w1, #6
2bd650760:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650764:     	ldur	x26, [x29, #-104]
2bd650768:     	cbz	w0, 0x2bd650b48 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x147c>
2bd65076c:     	mov	w0, #16
2bd650770:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650774:     	mov	x22, x0
2bd650778:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65077c:     	mov	x21, x0
2bd650780:     	mov	w0, #6
2bd650784:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650788:     	ldr	w8, [x19, #3168]
2bd65078c:     	mov	w9, #8
2bd650790:     	cbz	w22, 0x2bd650b18 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x144c>
2bd650794:     	stp	x8, x9, [sp, #40]
2bd650798:     	mov	w9, #3726
2bd65079c:     	adrp	x26, #1331200
2bd6507a0:     	add	x26, x26, #2058
2bd6507a4:     	stp	x26, x9, [sp, #24]
2bd6507a8:     	str	x0, [sp, #16]
2bd6507ac:     	mov	w22, #16
2bd6507b0:     	adrp	x0, #1335296
2bd6507b4:     	add	x0, x0, #1770
2bd6507b8:     	stp	x21, x22, [sp]
2bd6507bc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6507c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6507c4:     	mov	x21, x0
2bd6507c8:     	mov	w0, #6
2bd6507cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6507d0:     	ldr	w8, [x19, #3168]
2bd6507d4:     	mov	w9, #8
2bd6507d8:     	stp	x8, x9, [sp, #40]
2bd6507dc:     	mov	w8, #3726
2bd6507e0:     	stp	x26, x8, [sp, #24]
2bd6507e4:     	ldur	x26, [x29, #-104]
2bd6507e8:     	stp	x22, x0, [sp, #8]
2bd6507ec:     	adrp	x1, #1335296
2bd6507f0:     	add	x1, x1, #1810
2bd6507f4:     	b	0x2bd650b3c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1470>
2bd6507f8:     	str	x8, [sp, #48]
2bd6507fc:     	adrp	x8, #1335296
2bd650800:     	add	x8, x8, #935
2bd650804:     	mov	w9, #3691
2bd650808:     	stp	x9, x8, [sp, #32]
2bd65080c:     	adrp	x8, #1331200
2bd650810:     	add	x8, x8, #2058
2bd650814:     	stp	x0, x8, [sp, #16]
2bd650818:     	mov	w8, #3
2bd65081c:     	adrp	x1, #1335296
2bd650820:     	add	x1, x1, #978
2bd650824:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd650828:     	mov	w0, #16
2bd65082c:     	mov	w1, #6
2bd650830:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650834:     	cbz	w0, 0x2bd6509e0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1314>
2bd650838:     	mov	w0, #16
2bd65083c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650840:     	mov	x22, x0
2bd650844:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650848:     	mov	x21, x0
2bd65084c:     	mov	w0, #6
2bd650850:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650854:     	ldr	w8, [x19, #3168]
2bd650858:     	mov	w9, #9
2bd65085c:     	cbz	w22, 0x2bd6509b0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x12e4>
2bd650860:     	stp	x8, x9, [sp, #40]
2bd650864:     	mov	w9, #3733
2bd650868:     	adrp	x22, #1331200
2bd65086c:     	add	x22, x22, #2058
2bd650870:     	stp	x22, x9, [sp, #24]
2bd650874:     	str	x0, [sp, #16]
2bd650878:     	mov	w8, #16
2bd65087c:     	adrp	x0, #1335296
2bd650880:     	add	x0, x0, #1770
2bd650884:     	stp	x21, x8, [sp]
2bd650888:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65088c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650890:     	mov	x21, x0
2bd650894:     	mov	w0, #6
2bd650898:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65089c:     	ldr	w8, [x19, #3168]
2bd6508a0:     	mov	w9, #9
2bd6508a4:     	stp	x8, x9, [sp, #40]
2bd6508a8:     	mov	w8, #3733
2bd6508ac:     	stp	x22, x8, [sp, #24]
2bd6508b0:     	str	x0, [sp, #16]
2bd6508b4:     	adrp	x1, #1335296
2bd6508b8:     	add	x1, x1, #1810
2bd6508bc:     	mov	w8, #16
2bd6508c0:     	b	0x2bd6509d4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1308>
2bd6508c4:     	mov	w21, #6
2bd6508c8:     	mov	w0, #16
2bd6508cc:     	mov	w1, #6
2bd6508d0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6508d4:     	cbz	w0, 0x2bd650a34 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1368>
2bd6508d8:     	mov	w0, #16
2bd6508dc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6508e0:     	mov	x22, x0
2bd6508e4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6508e8:     	str	x0, [sp, #104]
2bd6508ec:     	mov	w0, #6
2bd6508f0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6508f4:     	ldr	w8, [x19, #3168]
2bd6508f8:     	cmp	w26, #10
2bd6508fc:     	mov	w9, #6
2bd650900:     	cinc	w21, w9, eq
2bd650904:     	cbz	w22, 0x2bd6509fc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1330>
2bd650908:     	stp	x8, x21, [sp, #40]
2bd65090c:     	mov	w9, #3742
2bd650910:     	adrp	x8, #1331200
2bd650914:     	add	x8, x8, #2058
2bd650918:     	stp	x8, x9, [sp, #24]
2bd65091c:     	str	x0, [sp, #16]
2bd650920:     	mov	w8, #16
2bd650924:     	adrp	x0, #1335296
2bd650928:     	add	x0, x0, #1770
2bd65092c:     	str	x8, [sp, #8]
2bd650930:     	ldr	x8, [sp, #104]
2bd650934:     	str	x8, [sp]
2bd650938:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65093c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650940:     	mov	x22, x0
2bd650944:     	mov	w0, #6
2bd650948:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65094c:     	ldr	w8, [x19, #3168]
2bd650950:     	stp	x8, x21, [sp, #40]
2bd650954:     	mov	w8, #3742
2bd650958:     	str	x8, [sp, #32]
2bd65095c:     	adrp	x8, #1331200
2bd650960:     	add	x8, x8, #2058
2bd650964:     	stp	x0, x8, [sp, #16]
2bd650968:     	adrp	x1, #1335296
2bd65096c:     	add	x1, x1, #1810
2bd650970:     	mov	w8, #16
2bd650974:     	stp	x22, x8, [sp]
2bd650978:     	b	0x2bd650a28 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x135c>
2bd65097c:     	adrp	x8, #1323008
2bd650980:     	add	x8, x8, #1566
2bd650984:     	mov	w9, #3702
2bd650988:     	stp	x9, x8, [sp, #32]
2bd65098c:     	adrp	x8, #1331200
2bd650990:     	add	x8, x8, #2058
2bd650994:     	stp	x0, x8, [sp, #16]
2bd650998:     	mov	w8, #16
2bd65099c:     	str	x8, [sp, #8]
2bd6509a0:     	str	x19, [sp]
2bd6509a4:     	adrp	x1, #1421312
2bd6509a8:     	add	x1, x1, #1501
2bd6509ac:     	b	0x2bd651620 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f54>
2bd6509b0:     	stp	x8, x9, [sp, #40]
2bd6509b4:     	mov	w9, #3733
2bd6509b8:     	adrp	x8, #1331200
2bd6509bc:     	add	x8, x8, #2058
2bd6509c0:     	stp	x8, x9, [sp, #24]
2bd6509c4:     	str	x0, [sp, #16]
2bd6509c8:     	mov	w8, #16
2bd6509cc:     	adrp	x1, #1335296
2bd6509d0:     	add	x1, x1, #1810
2bd6509d4:     	stp	x21, x8, [sp]
2bd6509d8:     	mov	w0, #3
2bd6509dc:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6509e0:     	cmp	w26, #10
2bd6509e4:     	mov	w8, #9
2bd6509e8:     	cinc	w8, w8, eq
2bd6509ec:     	str	w8, [x19, #14128]
2bd6509f0:     	str	w8, [x19, #3168]
2bd6509f4:     	ldur	x26, [x29, #-104]
2bd6509f8:     	b	0x2bd650b54 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1488>
2bd6509fc:     	stp	x8, x21, [sp, #40]
2bd650a00:     	mov	w9, #3742
2bd650a04:     	adrp	x8, #1331200
2bd650a08:     	add	x8, x8, #2058
2bd650a0c:     	stp	x8, x9, [sp, #24]
2bd650a10:     	mov	w8, #16
2bd650a14:     	adrp	x1, #1335296
2bd650a18:     	add	x1, x1, #1810
2bd650a1c:     	stp	x8, x0, [sp, #8]
2bd650a20:     	ldr	x8, [sp, #104]
2bd650a24:     	str	x8, [sp]
2bd650a28:     	mov	w0, #3
2bd650a2c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd650a30:     	mov	w21, #6
2bd650a34:     	cmp	w26, #10
2bd650a38:     	cinc	w8, w21, eq
2bd650a3c:     	str	w8, [x19, #14128]
2bd650a40:     	str	w8, [x19, #3168]
2bd650a44:     	mov	w0, #16
2bd650a48:     	mov	w1, #6
2bd650a4c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650a50:     	ldur	x26, [x29, #-104]
2bd650a54:     	cbz	w0, 0x2bd650b54 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1488>
2bd650a58:     	mov	w0, #16
2bd650a5c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650a60:     	mov	x22, x0
2bd650a64:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650a68:     	mov	x21, x0
2bd650a6c:     	mov	w0, #6
2bd650a70:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650a74:     	ldr	w8, [x19, #14552]
2bd650a78:     	ldr	w9, [x19, #3168]
2bd650a7c:     	cbz	w22, 0x2bd650ae4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1418>
2bd650a80:     	stp	x8, x9, [sp, #40]
2bd650a84:     	mov	w9, #3749
2bd650a88:     	adrp	x22, #1331200
2bd650a8c:     	add	x22, x22, #2058
2bd650a90:     	stp	x22, x9, [sp, #24]
2bd650a94:     	str	x0, [sp, #16]
2bd650a98:     	mov	w26, #16
2bd650a9c:     	adrp	x0, #1335296
2bd650aa0:     	add	x0, x0, #1849
2bd650aa4:     	stp	x21, x26, [sp]
2bd650aa8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650aac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650ab0:     	mov	x21, x0
2bd650ab4:     	mov	w0, #6
2bd650ab8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650abc:     	ldr	w8, [x19, #14552]
2bd650ac0:     	ldr	w9, [x19, #3168]
2bd650ac4:     	stp	x8, x9, [sp, #40]
2bd650ac8:     	mov	w8, #3749
2bd650acc:     	stp	x22, x8, [sp, #24]
2bd650ad0:     	stp	x26, x0, [sp, #8]
2bd650ad4:     	adrp	x1, #1335296
2bd650ad8:     	add	x1, x1, #1904
2bd650adc:     	ldur	x26, [x29, #-104]
2bd650ae0:     	b	0x2bd650b08 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x143c>
2bd650ae4:     	stp	x8, x9, [sp, #40]
2bd650ae8:     	mov	w9, #3749
2bd650aec:     	adrp	x8, #1331200
2bd650af0:     	add	x8, x8, #2058
2bd650af4:     	stp	x8, x9, [sp, #24]
2bd650af8:     	mov	w8, #16
2bd650afc:     	adrp	x1, #1335296
2bd650b00:     	add	x1, x1, #1904
2bd650b04:     	stp	x8, x0, [sp, #8]
2bd650b08:     	str	x21, [sp]
2bd650b0c:     	mov	w0, #3
2bd650b10:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd650b14:     	b	0x2bd650b54 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1488>
2bd650b18:     	stp	x8, x9, [sp, #40]
2bd650b1c:     	mov	w9, #3726
2bd650b20:     	adrp	x8, #1331200
2bd650b24:     	add	x8, x8, #2058
2bd650b28:     	stp	x8, x9, [sp, #24]
2bd650b2c:     	mov	w8, #16
2bd650b30:     	adrp	x1, #1335296
2bd650b34:     	add	x1, x1, #1810
2bd650b38:     	stp	x8, x0, [sp, #8]
2bd650b3c:     	str	x21, [sp]
2bd650b40:     	mov	w0, #3
2bd650b44:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd650b48:     	mov	w8, #8
2bd650b4c:     	str	w8, [x19, #14128]
2bd650b50:     	str	w8, [x19, #3168]
2bd650b54:     	ldr	w8, [x19, #2004]
2bd650b58:     	cmp	w8, #1
2bd650b5c:     	b.le	0x2bd650c30 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1564>
2bd650b60:     	ldr	w8, [x19, #2540]
2bd650b64:     	cbz	w8, 0x2bd650b7c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x14b0>
2bd650b68:     	cmp	w8, #37
2bd650b6c:     	b.eq	0x2bd650b90 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x14c4>
2bd650b70:     	cmp	w8, #20
2bd650b74:     	b.eq	0x2bd650b90 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x14c4>
2bd650b78:     	b	0x2bd650c30 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1564>
2bd650b7c:     	ldr	w8, [x19, #1748]
2bd650b80:     	cmp	w8, #4
2bd650b84:     	b.eq	0x2bd650b90 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x14c4>
2bd650b88:     	cmp	w8, #2
2bd650b8c:     	b.ne	0x2bd650c30 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1564>
2bd650b90:     	mov	w0, #16
2bd650b94:     	mov	w1, #5
2bd650b98:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650b9c:     	cbz	w0, 0x2bd650c28 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x155c>
2bd650ba0:     	mov	w0, #16
2bd650ba4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650ba8:     	mov	x22, x0
2bd650bac:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650bb0:     	mov	x21, x0
2bd650bb4:     	mov	w0, #5
2bd650bb8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650bbc:     	ldr	w8, [x19, #2540]
2bd650bc0:     	ldr	w9, [x19, #2004]
2bd650bc4:     	cbz	w22, 0x2bd650c08 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x153c>
2bd650bc8:     	stp	x8, x9, [sp, #24]
2bd650bcc:     	mov	w22, #16
2bd650bd0:     	stp	x22, x0, [sp, #8]
2bd650bd4:     	str	x21, [sp]
2bd650bd8:     	adrp	x0, #1421312
2bd650bdc:     	add	x0, x0, #1601
2bd650be0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650be4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650be8:     	mov	x21, x0
2bd650bec:     	mov	w0, #5
2bd650bf0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650bf4:     	ldr	w8, [x19, #2540]
2bd650bf8:     	ldr	w9, [x19, #2004]
2bd650bfc:     	stp	x8, x9, [sp, #24]
2bd650c00:     	stp	x22, x0, [sp, #8]
2bd650c04:     	b	0x2bd650c14 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1548>
2bd650c08:     	stp	x8, x9, [sp, #24]
2bd650c0c:     	mov	w8, #16
2bd650c10:     	stp	x8, x0, [sp, #8]
2bd650c14:     	str	x21, [sp]
2bd650c18:     	adrp	x1, #1421312
2bd650c1c:     	add	x1, x1, #1672
2bd650c20:     	mov	w0, #3
2bd650c24:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd650c28:     	mov	w8, #1
2bd650c2c:     	str	w8, [x19, #2004]
2bd650c30:     	ldr	w8, [x24, #1936]
2bd650c34:     	cmp	w8, #1
2bd650c38:     	b.lt	0x2bd650c48 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x157c>
2bd650c3c:     	ldr	w8, [x19, #1936]
2bd650c40:     	and	w8, w8, #0xfffffbff
2bd650c44:     	str	w8, [x19, #1936]
2bd650c48:     	ldrb	w8, [x19, #689]
2bd650c4c:     	tbz	w8, #1, 0x2bd651214 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1b48>
2bd650c50:     	ldr	w8, [x19, #2540]
2bd650c54:     	cmp	w8, #19
2bd650c58:     	b.gt	0x2bd650c6c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x15a0>
2bd650c5c:     	cbz	w8, 0x2bd650d0c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1640>
2bd650c60:     	cmp	w8, #1
2bd650c64:     	b.eq	0x2bd650c7c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x15b0>
2bd650c68:     	b	0x2bd650dd8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x170c>
2bd650c6c:     	cmp	w8, #37
2bd650c70:     	b.eq	0x2bd650c7c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x15b0>
2bd650c74:     	cmp	w8, #20
2bd650c78:     	b.ne	0x2bd650dd8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x170c>
2bd650c7c:     	mov	w0, #16
2bd650c80:     	mov	w1, #5
2bd650c84:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650c88:     	cbz	w0, 0x2bd650dc8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x16fc>
2bd650c8c:     	mov	w0, #16
2bd650c90:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650c94:     	mov	x22, x0
2bd650c98:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650c9c:     	mov	x21, x0
2bd650ca0:     	mov	w0, #5
2bd650ca4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650ca8:     	ldr	w8, [x19, #2540]
2bd650cac:     	mov	w9, #3807
2bd650cb0:     	cbz	w22, 0x2bd650d9c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x16d0>
2bd650cb4:     	stp	x9, x8, [sp, #32]
2bd650cb8:     	adrp	x8, #1331200
2bd650cbc:     	add	x8, x8, #2058
2bd650cc0:     	stp	x0, x8, [sp, #16]
2bd650cc4:     	mov	w22, #16
2bd650cc8:     	stp	x21, x22, [sp]
2bd650ccc:     	adrp	x0, #1335296
2bd650cd0:     	add	x0, x0, #2099
2bd650cd4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650cd8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650cdc:     	mov	x21, x0
2bd650ce0:     	mov	w0, #5
2bd650ce4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650ce8:     	ldr	w8, [x19, #2540]
2bd650cec:     	str	x8, [sp, #40]
2bd650cf0:     	mov	w8, #3807
2bd650cf4:     	str	x8, [sp, #32]
2bd650cf8:     	adrp	x8, #1331200
2bd650cfc:     	add	x8, x8, #2058
2bd650d00:     	stp	x0, x8, [sp, #16]
2bd650d04:     	str	x22, [sp, #8]
2bd650d08:     	b	0x2bd650db4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x16e8>
2bd650d0c:     	ldr	w8, [x19, #1748]
2bd650d10:     	cmp	w8, #4
2bd650d14:     	b.eq	0x2bd650d20 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1654>
2bd650d18:     	cmp	w8, #2
2bd650d1c:     	b.ne	0x2bd650ddc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1710>
2bd650d20:     	mov	w0, #16
2bd650d24:     	mov	w1, #5
2bd650d28:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650d2c:     	cbz	w0, 0x2bd650dc8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x16fc>
2bd650d30:     	mov	w0, #16
2bd650d34:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650d38:     	mov	x22, x0
2bd650d3c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650d40:     	mov	x21, x0
2bd650d44:     	mov	w0, #5
2bd650d48:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650d4c:     	ldr	w8, [x19, #2540]
2bd650d50:     	mov	w9, #3821
2bd650d54:     	cbz	w22, 0x2bd650d9c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x16d0>
2bd650d58:     	stp	x9, x8, [sp, #32]
2bd650d5c:     	adrp	x8, #1331200
2bd650d60:     	add	x8, x8, #2058
2bd650d64:     	stp	x0, x8, [sp, #16]
2bd650d68:     	mov	w22, #16
2bd650d6c:     	stp	x21, x22, [sp]
2bd650d70:     	adrp	x0, #1335296
2bd650d74:     	add	x0, x0, #2099
2bd650d78:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650d7c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650d80:     	mov	x21, x0
2bd650d84:     	mov	w0, #5
2bd650d88:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650d8c:     	ldr	w8, [x19, #2540]
2bd650d90:     	str	x8, [sp, #40]
2bd650d94:     	mov	w8, #3821
2bd650d98:     	b	0x2bd650cf4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1628>
2bd650d9c:     	stp	x9, x8, [sp, #32]
2bd650da0:     	adrp	x8, #1331200
2bd650da4:     	add	x8, x8, #2058
2bd650da8:     	stp	x0, x8, [sp, #16]
2bd650dac:     	mov	w8, #16
2bd650db0:     	str	x8, [sp, #8]
2bd650db4:     	str	x21, [sp]
2bd650db8:     	adrp	x1, #1335296
2bd650dbc:     	add	x1, x1, #2182
2bd650dc0:     	mov	w0, #3
2bd650dc4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd650dc8:     	ldr	x8, [x19, #688]
2bd650dcc:     	and	x8, x8, #0xfffffffffffffdff
2bd650dd0:     	str	x8, [x19, #688]
2bd650dd4:     	strb	wzr, [x27, #81]
2bd650dd8:     	ldr	w8, [x19, #1748]
2bd650ddc:     	cmp	w8, #3
2bd650de0:     	b.eq	0x2bd650ea8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x17dc>
2bd650de4:     	mov	w0, #16
2bd650de8:     	mov	w1, #5
2bd650dec:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650df0:     	cbz	w0, 0x2bd650ea0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x17d4>
2bd650df4:     	mov	w0, #16
2bd650df8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650dfc:     	mov	x22, x0
2bd650e00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650e04:     	mov	x21, x0
2bd650e08:     	mov	w0, #5
2bd650e0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650e10:     	ldr	w8, [x19, #1748]
2bd650e14:     	mov	w9, #3837
2bd650e18:     	cbz	w22, 0x2bd650e74 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x17a8>
2bd650e1c:     	stp	x9, x8, [sp, #32]
2bd650e20:     	adrp	x8, #1331200
2bd650e24:     	add	x8, x8, #2058
2bd650e28:     	stp	x0, x8, [sp, #16]
2bd650e2c:     	mov	w22, #16
2bd650e30:     	stp	x21, x22, [sp]
2bd650e34:     	adrp	x0, #1335296
2bd650e38:     	add	x0, x0, #2435
2bd650e3c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650e40:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650e44:     	mov	x21, x0
2bd650e48:     	mov	w0, #5
2bd650e4c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650e50:     	ldr	w8, [x19, #1748]
2bd650e54:     	str	x8, [sp, #40]
2bd650e58:     	mov	w8, #3837
2bd650e5c:     	str	x8, [sp, #32]
2bd650e60:     	adrp	x8, #1331200
2bd650e64:     	add	x8, x8, #2058
2bd650e68:     	stp	x0, x8, [sp, #16]
2bd650e6c:     	str	x22, [sp, #8]
2bd650e70:     	b	0x2bd650e8c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x17c0>
2bd650e74:     	stp	x9, x8, [sp, #32]
2bd650e78:     	adrp	x8, #1331200
2bd650e7c:     	add	x8, x8, #2058
2bd650e80:     	stp	x0, x8, [sp, #16]
2bd650e84:     	mov	w8, #16
2bd650e88:     	str	x8, [sp, #8]
2bd650e8c:     	str	x21, [sp]
2bd650e90:     	adrp	x1, #1335296
2bd650e94:     	add	x1, x1, #2528
2bd650e98:     	mov	w0, #3
2bd650e9c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd650ea0:     	mov	w8, #3
2bd650ea4:     	str	w8, [x19, #1748]
2bd650ea8:     	ldr	w8, [x19, #2036]
2bd650eac:     	cbz	w8, 0x2bd650f74 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x18a8>
2bd650eb0:     	mov	w0, #16
2bd650eb4:     	mov	w1, #5
2bd650eb8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650ebc:     	cbz	w0, 0x2bd650f6c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x18a0>
2bd650ec0:     	mov	w0, #16
2bd650ec4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650ec8:     	mov	x22, x0
2bd650ecc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650ed0:     	mov	x21, x0
2bd650ed4:     	mov	w0, #5
2bd650ed8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650edc:     	ldr	w8, [x19, #2036]
2bd650ee0:     	mov	w9, #3846
2bd650ee4:     	cbz	w22, 0x2bd650f40 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1874>
2bd650ee8:     	stp	x9, x8, [sp, #32]
2bd650eec:     	adrp	x8, #1331200
2bd650ef0:     	add	x8, x8, #2058
2bd650ef4:     	stp	x0, x8, [sp, #16]
2bd650ef8:     	mov	w22, #16
2bd650efc:     	stp	x21, x22, [sp]
2bd650f00:     	adrp	x0, #1421312
2bd650f04:     	add	x0, x0, #1742
2bd650f08:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650f0c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650f10:     	mov	x21, x0
2bd650f14:     	mov	w0, #5
2bd650f18:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650f1c:     	ldr	w8, [x19, #2036]
2bd650f20:     	str	x8, [sp, #40]
2bd650f24:     	mov	w8, #3846
2bd650f28:     	str	x8, [sp, #32]
2bd650f2c:     	adrp	x8, #1331200
2bd650f30:     	add	x8, x8, #2058
2bd650f34:     	stp	x0, x8, [sp, #16]
2bd650f38:     	str	x22, [sp, #8]
2bd650f3c:     	b	0x2bd650f58 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x188c>
2bd650f40:     	stp	x9, x8, [sp, #32]
2bd650f44:     	adrp	x8, #1331200
2bd650f48:     	add	x8, x8, #2058
2bd650f4c:     	stp	x0, x8, [sp, #16]
2bd650f50:     	mov	w8, #16
2bd650f54:     	str	x8, [sp, #8]
2bd650f58:     	str	x21, [sp]
2bd650f5c:     	adrp	x1, #1421312
2bd650f60:     	add	x1, x1, #1901
2bd650f64:     	mov	w0, #3
2bd650f68:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd650f6c:     	str	wzr, [x19, #2036]
2bd650f70:     	strb	wzr, [x27, #8]
2bd650f74:     	ldrb	w8, [x19, #2056]
2bd650f78:     	tst	w8, #0x1e
2bd650f7c:     	b.eq	0x2bd651040 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1974>
2bd650f80:     	mov	w0, #16
2bd650f84:     	mov	w1, #5
2bd650f88:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd650f8c:     	cbz	w0, 0x2bd65103c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1970>
2bd650f90:     	mov	w0, #16
2bd650f94:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd650f98:     	mov	x22, x0
2bd650f9c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650fa0:     	mov	x21, x0
2bd650fa4:     	mov	w0, #5
2bd650fa8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650fac:     	ldr	w8, [x19, #2056]
2bd650fb0:     	mov	w9, #3856
2bd650fb4:     	cbz	w22, 0x2bd651010 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1944>
2bd650fb8:     	stp	x9, x8, [sp, #32]
2bd650fbc:     	adrp	x8, #1331200
2bd650fc0:     	add	x8, x8, #2058
2bd650fc4:     	stp	x0, x8, [sp, #16]
2bd650fc8:     	mov	w22, #16
2bd650fcc:     	stp	x21, x22, [sp]
2bd650fd0:     	adrp	x0, #1335296
2bd650fd4:     	add	x0, x0, #2857
2bd650fd8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd650fdc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd650fe0:     	mov	x21, x0
2bd650fe4:     	mov	w0, #5
2bd650fe8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd650fec:     	ldr	w8, [x19, #2056]
2bd650ff0:     	str	x8, [sp, #40]
2bd650ff4:     	mov	w8, #3856
2bd650ff8:     	str	x8, [sp, #32]
2bd650ffc:     	adrp	x8, #1331200
2bd651000:     	add	x8, x8, #2058
2bd651004:     	stp	x0, x8, [sp, #16]
2bd651008:     	str	x22, [sp, #8]
2bd65100c:     	b	0x2bd651028 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x195c>
2bd651010:     	stp	x9, x8, [sp, #32]
2bd651014:     	adrp	x8, #1327104
2bd651018:     	add	x8, x8, #2058
2bd65101c:     	stp	x0, x8, [sp, #16]
2bd651020:     	mov	w8, #16
2bd651024:     	str	x8, [sp, #8]
2bd651028:     	str	x21, [sp]
2bd65102c:     	adrp	x1, #1331200
2bd651030:     	add	x1, x1, #3000
2bd651034:     	mov	w0, #3
2bd651038:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65103c:     	str	wzr, [x19, #2056]
2bd651040:     	ldr	w8, [x19, #14596]
2bd651044:     	lsl	w9, w8, #1
2bd651048:     	sub	w8, w9, w8, lsl #3
2bd65104c:     	str	w8, [x19, #2052]
2bd651050:     	str	w8, [x19, #2048]
2bd651054:     	str	w8, [x19, #1768]
2bd651058:     	str	w8, [x19, #1764]
2bd65105c:     	str	w8, [x19, #1760]
2bd651060:     	ldr	x8, [x19, #2048]
2bd651064:     	str	x8, [x19, #1848]
2bd651068:     	ldr	w8, [x19, #2160]
2bd65106c:     	cbz	w8, 0x2bd651130 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1a64>
2bd651070:     	mov	w0, #16
2bd651074:     	mov	w1, #5
2bd651078:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65107c:     	cbz	w0, 0x2bd65112c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1a60>
2bd651080:     	mov	w0, #16
2bd651084:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651088:     	mov	x22, x0
2bd65108c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651090:     	mov	x21, x0
2bd651094:     	mov	w0, #5
2bd651098:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65109c:     	ldr	w8, [x19, #2160]
2bd6510a0:     	mov	w9, #3875
2bd6510a4:     	cbz	w22, 0x2bd651100 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1a34>
2bd6510a8:     	stp	x9, x8, [sp, #32]
2bd6510ac:     	adrp	x8, #1327104
2bd6510b0:     	add	x8, x8, #2058
2bd6510b4:     	stp	x0, x8, [sp, #16]
2bd6510b8:     	mov	w22, #16
2bd6510bc:     	stp	x21, x22, [sp]
2bd6510c0:     	adrp	x0, #1331200
2bd6510c4:     	add	x0, x0, #3353
2bd6510c8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6510cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6510d0:     	mov	x21, x0
2bd6510d4:     	mov	w0, #5
2bd6510d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6510dc:     	ldr	w8, [x19, #2160]
2bd6510e0:     	str	x8, [sp, #40]
2bd6510e4:     	mov	w8, #3875
2bd6510e8:     	str	x8, [sp, #32]
2bd6510ec:     	adrp	x8, #1327104
2bd6510f0:     	add	x8, x8, #2058
2bd6510f4:     	stp	x0, x8, [sp, #16]
2bd6510f8:     	str	x22, [sp, #8]
2bd6510fc:     	b	0x2bd651118 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1a4c>
2bd651100:     	stp	x9, x8, [sp, #32]
2bd651104:     	adrp	x8, #1327104
2bd651108:     	add	x8, x8, #2058
2bd65110c:     	stp	x0, x8, [sp, #16]
2bd651110:     	mov	w8, #16
2bd651114:     	str	x8, [sp, #8]
2bd651118:     	str	x21, [sp]
2bd65111c:     	adrp	x1, #1331200
2bd651120:     	add	x1, x1, #3486
2bd651124:     	mov	w0, #3
2bd651128:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65112c:     	str	wzr, [x19, #2160]
2bd651130:     	ldrb	w8, [x19, #2036]
2bd651134:     	tbz	w8, #6, 0x2bd651200 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1b34>
2bd651138:     	mov	w0, #16
2bd65113c:     	mov	w1, #5
2bd651140:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651144:     	cbz	w0, 0x2bd6511f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1b28>
2bd651148:     	mov	w0, #16
2bd65114c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651150:     	mov	x22, x0
2bd651154:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651158:     	mov	x21, x0
2bd65115c:     	mov	w0, #5
2bd651160:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651164:     	ldr	w8, [x19, #2036]
2bd651168:     	mov	w9, #3884
2bd65116c:     	cbz	w22, 0x2bd6511c8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1afc>
2bd651170:     	stp	x9, x8, [sp, #32]
2bd651174:     	adrp	x8, #1327104
2bd651178:     	add	x8, x8, #2058
2bd65117c:     	stp	x0, x8, [sp, #16]
2bd651180:     	mov	w22, #16
2bd651184:     	stp	x21, x22, [sp]
2bd651188:     	adrp	x0, #1331200
2bd65118c:     	add	x0, x0, #3618
2bd651190:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651194:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651198:     	mov	x21, x0
2bd65119c:     	mov	w0, #5
2bd6511a0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6511a4:     	ldr	w8, [x19, #2036]
2bd6511a8:     	str	x8, [sp, #40]
2bd6511ac:     	mov	w8, #3884
2bd6511b0:     	str	x8, [sp, #32]
2bd6511b4:     	adrp	x8, #1327104
2bd6511b8:     	add	x8, x8, #2058
2bd6511bc:     	stp	x0, x8, [sp, #16]
2bd6511c0:     	str	x22, [sp, #8]
2bd6511c4:     	b	0x2bd6511e0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1b14>
2bd6511c8:     	stp	x9, x8, [sp, #32]
2bd6511cc:     	adrp	x8, #1327104
2bd6511d0:     	add	x8, x8, #2058
2bd6511d4:     	stp	x0, x8, [sp, #16]
2bd6511d8:     	mov	w8, #16
2bd6511dc:     	str	x8, [sp, #8]
2bd6511e0:     	str	x21, [sp]
2bd6511e4:     	adrp	x1, #1331200
2bd6511e8:     	add	x1, x1, #3741
2bd6511ec:     	mov	w0, #3
2bd6511f0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6511f4:     	ldr	w8, [x19, #2036]
2bd6511f8:     	and	w8, w8, #0xffffffbf
2bd6511fc:     	str	w8, [x19, #2036]
2bd651200:     	mov	w8, #1
2bd651204:     	strb	w8, [x27, #2150]
2bd651208:     	strb	w8, [x23, #665]
2bd65120c:     	strb	wzr, [x26]
2bd651210:     	strh	wzr, [x23]
2bd651214:     	ldr	w8, [x19, #1952]
2bd651218:     	cbz	w8, 0x2bd65130c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c40>
2bd65121c:     	ldr	w9, [x24, #1924]
2bd651220:     	ldr	w8, [x19, #2588]
2bd651224:     	cmp	w9, #0
2bd651228:     	b.le	0x2bd651244 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1b78>
2bd65122c:     	cmp	w8, #1
2bd651230:     	b.lt	0x2bd65130c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c40>
2bd651234:     	ldr	w9, [x19, #1728]
2bd651238:     	cmp	w8, w9
2bd65123c:     	b.ge	0x2bd65124c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1b80>
2bd651240:     	b	0x2bd65130c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c40>
2bd651244:     	cmp	w8, #1
2bd651248:     	b.lt	0x2bd65130c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c40>
2bd65124c:     	mov	w0, #16
2bd651250:     	mov	w1, #5
2bd651254:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651258:     	cbz	w0, 0x2bd651308 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c3c>
2bd65125c:     	mov	w0, #16
2bd651260:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651264:     	mov	x22, x0
2bd651268:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65126c:     	mov	x21, x0
2bd651270:     	mov	w0, #5
2bd651274:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651278:     	ldr	w8, [x19, #1952]
2bd65127c:     	mov	w9, #3916
2bd651280:     	cbz	w22, 0x2bd6512dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c10>
2bd651284:     	stp	x9, x8, [sp, #32]
2bd651288:     	adrp	x8, #1327104
2bd65128c:     	add	x8, x8, #2058
2bd651290:     	stp	x0, x8, [sp, #16]
2bd651294:     	mov	w22, #16
2bd651298:     	stp	x21, x22, [sp]
2bd65129c:     	adrp	x0, #1417216
2bd6512a0:     	add	x0, x0, #2059
2bd6512a4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6512a8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6512ac:     	mov	x21, x0
2bd6512b0:     	mov	w0, #5
2bd6512b4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6512b8:     	ldr	w8, [x19, #1952]
2bd6512bc:     	str	x8, [sp, #40]
2bd6512c0:     	mov	w8, #3916
2bd6512c4:     	str	x8, [sp, #32]
2bd6512c8:     	adrp	x8, #1327104
2bd6512cc:     	add	x8, x8, #2058
2bd6512d0:     	stp	x0, x8, [sp, #16]
2bd6512d4:     	str	x22, [sp, #8]
2bd6512d8:     	b	0x2bd6512f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c28>
2bd6512dc:     	stp	x9, x8, [sp, #32]
2bd6512e0:     	adrp	x8, #1327104
2bd6512e4:     	add	x8, x8, #2058
2bd6512e8:     	stp	x0, x8, [sp, #16]
2bd6512ec:     	mov	w8, #16
2bd6512f0:     	str	x8, [sp, #8]
2bd6512f4:     	str	x21, [sp]
2bd6512f8:     	adrp	x1, #1417216
2bd6512fc:     	add	x1, x1, #2185
2bd651300:     	mov	w0, #3
2bd651304:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd651308:     	str	wzr, [x19, #2588]
2bd65130c:     	ldr	w8, [x19, #2036]
2bd651310:     	cbnz	w8, 0x2bd651318 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c4c>
2bd651314:     	strb	wzr, [x27, #8]
2bd651318:     	ldr	w8, [x19, #1848]
2bd65131c:     	cmn	w8, #13
2bd651320:     	b.gt	0x2bd651334 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c68>
2bd651324:     	ldr	w8, [x19, #14596]
2bd651328:     	lsl	w9, w8, #1
2bd65132c:     	sub	w8, w9, w8, lsl #3
2bd651330:     	str	w8, [x19, #1848]
2bd651334:     	ldr	w8, [x19, #1852]
2bd651338:     	cmn	w8, #13
2bd65133c:     	b.gt	0x2bd651358 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1c8c>
2bd651340:     	ldr	w8, [x19, #1748]
2bd651344:     	cmp	w8, #20
2bd651348:     	mov	w8, #48
2bd65134c:     	mov	w9, #51
2bd651350:     	csel	w8, w9, w8, eq
2bd651354:     	str	w8, [x19, #1852]
2bd651358:     	ldr	w8, [x19, #2048]
2bd65135c:     	cmn	w8, #13
2bd651360:     	b.gt	0x2bd651374 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1ca8>
2bd651364:     	ldr	w8, [x19, #14596]
2bd651368:     	lsl	w9, w8, #1
2bd65136c:     	sub	w8, w9, w8, lsl #3
2bd651370:     	str	w8, [x19, #2048]
2bd651374:     	ldr	w8, [x19, #2052]
2bd651378:     	cmn	w8, #13
2bd65137c:     	b.gt	0x2bd651398 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1ccc>
2bd651380:     	ldr	w8, [x19, #1748]
2bd651384:     	cmp	w8, #20
2bd651388:     	mov	w8, #48
2bd65138c:     	mov	w9, #51
2bd651390:     	csel	w8, w9, w8, eq
2bd651394:     	str	w8, [x19, #2052]
2bd651398:     	ldr	w8, [x19, #14596]
2bd65139c:     	add	x0, x19, #2048
2bd6513a0:     	add	w1, w8, #8
2bd6513a4:     	bl	0x2bd61d4cc <__Z16AVE_CheckQPRangeP12_S_AVE_Rangei>
2bd6513a8:     	cbz	w0, 0x2bd651448 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1d7c>
2bd6513ac:     	mov	w0, #3
2bd6513b0:     	mov	w1, #4
2bd6513b4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6513b8:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd6513bc:     	mov	w0, #3
2bd6513c0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6513c4:     	mov	x21, x0
2bd6513c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6513cc:     	mov	x20, x0
2bd6513d0:     	mov	w0, #4
2bd6513d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6513d8:     	ldr	w8, [x19, #2048]
2bd6513dc:     	ldr	w9, [x19, #2052]
2bd6513e0:     	cbz	w21, 0x2bd6514fc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e30>
2bd6513e4:     	stp	x8, x9, [sp, #48]
2bd6513e8:     	adrp	x21, #1318912
2bd6513ec:     	add	x21, x21, #1566
2bd6513f0:     	mov	w22, #3956
2bd6513f4:     	stp	x22, x21, [sp, #32]
2bd6513f8:     	adrp	x23, #1327104
2bd6513fc:     	add	x23, x23, #2058
2bd651400:     	stp	x0, x23, [sp, #16]
2bd651404:     	mov	w24, #3
2bd651408:     	adrp	x0, #1331200
2bd65140c:     	add	x0, x0, #388
2bd651410:     	stp	x20, x24, [sp]
2bd651414:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651418:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65141c:     	mov	x20, x0
2bd651420:     	mov	w0, #4
2bd651424:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651428:     	ldr	w8, [x19, #2048]
2bd65142c:     	ldr	w9, [x19, #2052]
2bd651430:     	stp	x8, x9, [sp, #48]
2bd651434:     	stp	x22, x21, [sp, #32]
2bd651438:     	stp	x0, x23, [sp, #16]
2bd65143c:     	adrp	x1, #1331200
2bd651440:     	add	x1, x1, #450
2bd651444:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd651448:     	ldr	w8, [x19, #14596]
2bd65144c:     	add	x0, x19, #1848
2bd651450:     	add	w1, w8, #8
2bd651454:     	bl	0x2bd61d4cc <__Z16AVE_CheckQPRangeP12_S_AVE_Rangei>
2bd651458:     	cbz	w0, 0x2bd65152c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e60>
2bd65145c:     	mov	w0, #3
2bd651460:     	mov	w1, #4
2bd651464:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651468:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd65146c:     	mov	w0, #3
2bd651470:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651474:     	mov	x21, x0
2bd651478:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65147c:     	mov	x20, x0
2bd651480:     	mov	w0, #4
2bd651484:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651488:     	ldr	w8, [x19, #1848]
2bd65148c:     	ldr	w9, [x19, #1852]
2bd651490:     	cbz	w21, 0x2bd6515ec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f20>
2bd651494:     	stp	x8, x9, [sp, #48]
2bd651498:     	adrp	x21, #1318912
2bd65149c:     	add	x21, x21, #1566
2bd6514a0:     	mov	w22, #3964
2bd6514a4:     	stp	x22, x21, [sp, #32]
2bd6514a8:     	adrp	x23, #1327104
2bd6514ac:     	add	x23, x23, #2058
2bd6514b0:     	stp	x0, x23, [sp, #16]
2bd6514b4:     	mov	w24, #3
2bd6514b8:     	adrp	x0, #1331200
2bd6514bc:     	add	x0, x0, #511
2bd6514c0:     	stp	x20, x24, [sp]
2bd6514c4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6514c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6514cc:     	mov	x20, x0
2bd6514d0:     	mov	w0, #4
2bd6514d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6514d8:     	ldr	w8, [x19, #1848]
2bd6514dc:     	ldr	w9, [x19, #1852]
2bd6514e0:     	stp	x8, x9, [sp, #48]
2bd6514e4:     	stp	x22, x21, [sp, #32]
2bd6514e8:     	stp	x0, x23, [sp, #16]
2bd6514ec:     	adrp	x1, #1331200
2bd6514f0:     	add	x1, x1, #572
2bd6514f4:     	str	x24, [sp, #8]
2bd6514f8:     	b	0x2bd65161c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f50>
2bd6514fc:     	stp	x8, x9, [sp, #48]
2bd651500:     	adrp	x8, #1318912
2bd651504:     	add	x8, x8, #1566
2bd651508:     	mov	w9, #3956
2bd65150c:     	stp	x9, x8, [sp, #32]
2bd651510:     	adrp	x8, #1327104
2bd651514:     	add	x8, x8, #2058
2bd651518:     	stp	x0, x8, [sp, #16]
2bd65151c:     	mov	w8, #3
2bd651520:     	adrp	x1, #1331200
2bd651524:     	add	x1, x1, #450
2bd651528:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd65152c:     	add	x8, x19, #2048
2bd651530:     	add	x9, x19, #2052
2bd651534:     	ldr	d0, [x19, #1848]
2bd651538:     	ld1r.2s	{ v1 }, [x8]
2bd65153c:     	smax.2s	v0, v0, v1
2bd651540:     	ld1r.2s	{ v1 }, [x9]
2bd651544:     	smin.2s	v0, v0, v1
2bd651548:     	str	d0, [x19, #1848]
2bd65154c:     	ldr	w8, [x19, #1952]
2bd651550:     	cbz	w8, 0x2bd651668 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f9c>
2bd651554:     	ldrb	w8, [x19, #1736]
2bd651558:     	tbz	w8, #6, 0x2bd651668 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f9c>
2bd65155c:     	mov	w0, #16
2bd651560:     	mov	w1, #5
2bd651564:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651568:     	cbz	w0, 0x2bd65165c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f90>
2bd65156c:     	mov	w0, #16
2bd651570:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651574:     	mov	x22, x0
2bd651578:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65157c:     	mov	x21, x0
2bd651580:     	mov	w0, #5
2bd651584:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651588:     	ldr	w8, [x19, #1952]
2bd65158c:     	mov	w9, #3990
2bd651590:     	cbz	w22, 0x2bd651630 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f64>
2bd651594:     	stp	x9, x8, [sp, #32]
2bd651598:     	adrp	x8, #1327104
2bd65159c:     	add	x8, x8, #2058
2bd6515a0:     	stp	x0, x8, [sp, #16]
2bd6515a4:     	mov	w22, #16
2bd6515a8:     	stp	x21, x22, [sp]
2bd6515ac:     	adrp	x0, #1417216
2bd6515b0:     	add	x0, x0, #2310
2bd6515b4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6515b8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6515bc:     	mov	x21, x0
2bd6515c0:     	mov	w0, #5
2bd6515c4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6515c8:     	ldr	w8, [x19, #1952]
2bd6515cc:     	str	x8, [sp, #40]
2bd6515d0:     	mov	w8, #3990
2bd6515d4:     	str	x8, [sp, #32]
2bd6515d8:     	adrp	x8, #1327104
2bd6515dc:     	add	x8, x8, #2058
2bd6515e0:     	stp	x0, x8, [sp, #16]
2bd6515e4:     	str	x22, [sp, #8]
2bd6515e8:     	b	0x2bd651648 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f7c>
2bd6515ec:     	stp	x8, x9, [sp, #48]
2bd6515f0:     	adrp	x8, #1318912
2bd6515f4:     	add	x8, x8, #1566
2bd6515f8:     	mov	w9, #3964
2bd6515fc:     	stp	x9, x8, [sp, #32]
2bd651600:     	adrp	x8, #1327104
2bd651604:     	add	x8, x8, #2058
2bd651608:     	stp	x0, x8, [sp, #16]
2bd65160c:     	mov	w8, #3
2bd651610:     	adrp	x1, #1331200
2bd651614:     	add	x1, x1, #572
2bd651618:     	str	x8, [sp, #8]
2bd65161c:     	str	x20, [sp]
2bd651620:     	mov	w0, #3
2bd651624:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd651628:     	mov	w21, #-1001
2bd65162c:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd651630:     	stp	x9, x8, [sp, #32]
2bd651634:     	adrp	x8, #1327104
2bd651638:     	add	x8, x8, #2058
2bd65163c:     	stp	x0, x8, [sp, #16]
2bd651640:     	mov	w8, #16
2bd651644:     	str	x8, [sp, #8]
2bd651648:     	str	x21, [sp]
2bd65164c:     	adrp	x1, #1417216
2bd651650:     	add	x1, x1, #2400
2bd651654:     	mov	w0, #3
2bd651658:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65165c:     	ldr	x8, [x19, #1736]
2bd651660:     	and	x8, x8, #0xffffffffffffffbf
2bd651664:     	str	x8, [x19, #1736]
2bd651668:     	ldr	w8, [x19, #2172]
2bd65166c:     	cmp	w8, #8
2bd651670:     	b.eq	0x2bd651690 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1fc4>
2bd651674:     	cmp	w8, #10
2bd651678:     	b.ne	0x2bd6516bc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1ff0>
2bd65167c:     	ldr	x8, [x19, #1704]
2bd651680:     	ldrb	w9, [x19, #1738]
2bd651684:     	tbnz	w9, #4, 0x2bd651694 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1fc8>
2bd651688:     	and	x8, x8, #0xfffffffffffffffe
2bd65168c:     	b	0x2bd651698 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1fcc>
2bd651690:     	ldr	x8, [x28]
2bd651694:     	orr	x8, x8, #0x1
2bd651698:     	str	x8, [x19, #1704]
2bd65169c:     	ldr	w0, [x19, #80]
2bd6516a0:     	ldr	w3, [x19, #2084]
2bd6516a4:     	mov	w1, #1
2bd6516a8:     	mov	w2, #2
2bd6516ac:     	bl	0x2bd61c448 <__Z30AVE_DevCap_FindSearchRangeMode12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncTypei>
2bd6516b0:     	cbz	x0, 0x2bd651750 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2084>
2bd6516b4:     	ldr	w8, [x19, #88]
2bd6516b8:     	b	0x2bd651820 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2154>
2bd6516bc:     	mov	w0, #3
2bd6516c0:     	mov	w1, #4
2bd6516c4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6516c8:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd6516cc:     	mov	w0, #3
2bd6516d0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6516d4:     	mov	x21, x0
2bd6516d8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6516dc:     	mov	x20, x0
2bd6516e0:     	mov	w0, #4
2bd6516e4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6516e8:     	ldr	w8, [x19, #2172]
2bd6516ec:     	cbz	w21, 0x2bd6517bc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x20f0>
2bd6516f0:     	adrp	x21, #1417216
2bd6516f4:     	add	x21, x21, #2565
2bd6516f8:     	mov	w22, #4005
2bd6516fc:     	stp	x21, x8, [sp, #40]
2bd651700:     	adrp	x23, #1327104
2bd651704:     	add	x23, x23, #2058
2bd651708:     	stp	x23, x22, [sp, #24]
2bd65170c:     	str	x0, [sp, #16]
2bd651710:     	mov	w24, #3
2bd651714:     	adrp	x0, #1417216
2bd651718:     	add	x0, x0, #2489
2bd65171c:     	stp	x20, x24, [sp]
2bd651720:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651724:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651728:     	mov	x20, x0
2bd65172c:     	mov	w0, #4
2bd651730:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651734:     	ldr	w8, [x19, #2172]
2bd651738:     	stp	x21, x8, [sp, #40]
2bd65173c:     	stp	x23, x22, [sp, #24]
2bd651740:     	str	x0, [sp, #16]
2bd651744:     	adrp	x1, #1417216
2bd651748:     	add	x1, x1, #2649
2bd65174c:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd651750:     	mov	w0, #16
2bd651754:     	mov	w1, #5
2bd651758:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65175c:     	cbz	w0, 0x2bd65180c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2140>
2bd651760:     	mov	w0, #16
2bd651764:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651768:     	mov	x22, x0
2bd65176c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651770:     	mov	x21, x0
2bd651774:     	mov	w0, #5
2bd651778:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65177c:     	ldr	w8, [x19, #2084]
2bd651780:     	cbz	w22, 0x2bd6517ec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2120>
2bd651784:     	stp	x0, x8, [sp, #16]
2bd651788:     	mov	w22, #16
2bd65178c:     	stp	x21, x22, [sp]
2bd651790:     	adrp	x0, #1417216
2bd651794:     	add	x0, x0, #2724
2bd651798:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65179c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6517a0:     	mov	x21, x0
2bd6517a4:     	mov	w0, #5
2bd6517a8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6517ac:     	ldr	w8, [x19, #2084]
2bd6517b0:     	stp	x0, x8, [sp, #16]
2bd6517b4:     	str	x22, [sp, #8]
2bd6517b8:     	b	0x2bd6517f8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x212c>
2bd6517bc:     	str	x8, [sp, #48]
2bd6517c0:     	adrp	x8, #1417216
2bd6517c4:     	add	x8, x8, #2565
2bd6517c8:     	mov	w9, #4005
2bd6517cc:     	stp	x9, x8, [sp, #32]
2bd6517d0:     	adrp	x8, #1327104
2bd6517d4:     	add	x8, x8, #2058
2bd6517d8:     	stp	x0, x8, [sp, #16]
2bd6517dc:     	mov	w8, #3
2bd6517e0:     	adrp	x1, #1417216
2bd6517e4:     	add	x1, x1, #2649
2bd6517e8:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd6517ec:     	stp	x0, x8, [sp, #16]
2bd6517f0:     	mov	w8, #16
2bd6517f4:     	str	x8, [sp, #8]
2bd6517f8:     	str	x21, [sp]
2bd6517fc:     	adrp	x1, #1417216
2bd651800:     	add	x1, x1, #2793
2bd651804:     	mov	w0, #3
2bd651808:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65180c:     	ldr	w8, [x19, #88]
2bd651810:     	cmp	w8, #28
2bd651814:     	mov	w9, #3
2bd651818:     	csel	w9, w9, wzr, gt
2bd65181c:     	str	w9, [x19, #2084]
2bd651820:     	cmp	w8, #7
2bd651824:     	b.gt	0x2bd651854 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2188>
2bd651828:     	ldr	w9, [x19, #2084]
2bd65182c:     	and	w9, w9, #0xfffffffe
2bd651830:     	cmp	w9, #4
2bd651834:     	b.ne	0x2bd651854 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2188>
2bd651838:     	ldr	w9, [x19, #2004]
2bd65183c:     	cmp	w9, #1
2bd651840:     	b.gt	0x2bd651850 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2184>
2bd651844:     	ldr	w9, [x19, #792]
2bd651848:     	cmp	w9, #2
2bd65184c:     	b.lt	0x2bd651854 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2188>
2bd651850:     	str	wzr, [x19, #2084]
2bd651854:     	ldr	w9, [x19, #748]
2bd651858:     	ldr	w10, [x19, #752]
2bd65185c:     	mul	w9, w10, w9
2bd651860:     	cmp	w9, #2025, lsl #12
2bd651864:     	b.lt	0x2bd651884 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x21b8>
2bd651868:     	ldr	w9, [x19, #1728]
2bd65186c:     	cmp	w9, #100
2bd651870:     	b.lt	0x2bd651884 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x21b8>
2bd651874:     	ldr	w9, [x20, #1044]
2bd651878:     	tbz	w9, #31, 0x2bd651884 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x21b8>
2bd65187c:     	ldr	w9, [x24, #4068]
2bd651880:     	tbnz	w9, #31, 0x2bd651c10 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2544>
2bd651884:     	ldr	w8, [x19, #2084]
2bd651888:     	cmp	w8, #7
2bd65188c:     	b.eq	0x2bd6518a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x21dc>
2bd651890:     	ldr	w8, [x19, #32]
2bd651894:     	cmp	w8, #2
2bd651898:     	b.eq	0x2bd6518a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x21dc>
2bd65189c:     	ldr	w8, [x19, #2076]
2bd6518a0:     	cmp	w8, #1
2bd6518a4:     	b.lt	0x2bd651938 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x226c>
2bd6518a8:     	ldrb	w8, [x19, #696]
2bd6518ac:     	tbz	w8, #1, 0x2bd651938 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x226c>
2bd6518b0:     	mov	w0, #16
2bd6518b4:     	mov	w1, #5
2bd6518b8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6518bc:     	cbz	w0, 0x2bd65192c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2260>
2bd6518c0:     	mov	w0, #16
2bd6518c4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6518c8:     	mov	x22, x0
2bd6518cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6518d0:     	mov	x21, x0
2bd6518d4:     	mov	w0, #5
2bd6518d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6518dc:     	cbz	w22, 0x2bd651910 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2244>
2bd6518e0:     	mov	w22, #16
2bd6518e4:     	stp	x22, x0, [sp, #8]
2bd6518e8:     	str	x21, [sp]
2bd6518ec:     	adrp	x0, #1417216
2bd6518f0:     	add	x0, x0, #2861
2bd6518f4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6518f8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6518fc:     	mov	x21, x0
2bd651900:     	mov	w0, #5
2bd651904:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651908:     	stp	x22, x0, [sp, #8]
2bd65190c:     	b	0x2bd651918 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x224c>
2bd651910:     	mov	w8, #16
2bd651914:     	stp	x8, x0, [sp, #8]
2bd651918:     	str	x21, [sp]
2bd65191c:     	adrp	x1, #1417216
2bd651920:     	add	x1, x1, #2963
2bd651924:     	mov	w0, #3
2bd651928:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65192c:     	ldr	x8, [x19, #696]
2bd651930:     	and	x8, x8, #0xfffffffffffffffd
2bd651934:     	str	x8, [x19, #696]
2bd651938:     	ldrb	w8, [x19, #2505]
2bd65193c:     	cmp	w8, #1
2bd651940:     	b.ne	0x2bd651988 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x22bc>
2bd651944:     	ldrb	w8, [x19, #2039]
2bd651948:     	tbnz	w8, #2, 0x2bd6519dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2310>
2bd65194c:     	ldrb	w8, [x19, #2446]
2bd651950:     	tbnz	w8, #0, 0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd651954:     	ldr	w8, [x19, #1748]
2bd651958:     	cmp	w8, #4
2bd65195c:     	b.eq	0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd651960:     	ldrb	w8, [x19, #2506]
2bd651964:     	tbnz	w8, #0, 0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd651968:     	ldrb	w8, [x19, #2552]
2bd65196c:     	cmp	w8, #1
2bd651970:     	b.ne	0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd651974:     	str	wzr, [x19, #2160]
2bd651978:     	strb	wzr, [x27, #8]
2bd65197c:     	str	wzr, [x19, #2056]
2bd651980:     	str	wzr, [x19, #2036]
2bd651984:     	b	0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd651988:     	ldrb	w8, [x19, #2552]
2bd65198c:     	cmp	w8, #1
2bd651990:     	b.ne	0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd651994:     	ldrb	w8, [x19, #2446]
2bd651998:     	tbnz	w8, #0, 0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd65199c:     	ldr	w8, [x19, #1748]
2bd6519a0:     	cmp	w8, #4
2bd6519a4:     	b.eq	0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd6519a8:     	ldrb	w8, [x19, #2506]
2bd6519ac:     	tbnz	w8, #0, 0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd6519b0:     	str	wzr, [x19, #2160]
2bd6519b4:     	strb	wzr, [x27, #8]
2bd6519b8:     	str	wzr, [x19, #2056]
2bd6519bc:     	str	wzr, [x19, #2036]
2bd6519c0:     	mov	w8, #3
2bd6519c4:     	str	w8, [x19, #1748]
2bd6519c8:     	movi.2s	v0, #30
2bd6519cc:     	str	d0, [x19, #1760]
2bd6519d0:     	mov	w8, #30
2bd6519d4:     	str	w8, [x19, #1768]
2bd6519d8:     	b	0x2bd651a24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2358>
2bd6519dc:     	ldr	w8, [x19, #14596]
2bd6519e0:     	lsl	w9, w8, #1
2bd6519e4:     	sub	w8, w9, w8, lsl #3
2bd6519e8:     	ldr	w9, [x19, #1760]
2bd6519ec:     	add	w9, w9, #4
2bd6519f0:     	cmp	w9, w8
2bd6519f4:     	csel	w9, w9, w8, gt
2bd6519f8:     	cmp	w9, #51
2bd6519fc:     	mov	w10, #51
2bd651a00:     	csel	w9, w9, w10, lt
2bd651a04:     	str	w9, [x19, #1764]
2bd651a08:     	cmp	w8, #51
2bd651a0c:     	csinc	w8, w8, w9, gt
2bd651a10:     	cmp	w8, #51
2bd651a14:     	csel	w8, w8, w10, lt
2bd651a18:     	str	w8, [x19, #1768]
2bd651a1c:     	mov	w8, #3
2bd651a20:     	str	w8, [x19, #1748]
2bd651a24:     	ldrb	w8, [x19, #2552]
2bd651a28:     	tbnz	w8, #0, 0x2bd651a40 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2374>
2bd651a2c:     	ldrh	w8, [x19, #732]
2bd651a30:     	tst	w8, #0x3c0
2bd651a34:     	b.ne	0x2bd651a40 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2374>
2bd651a38:     	ldur	x8, [x24, #28]
2bd651a3c:     	cbz	x8, 0x2bd651a50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2384>
2bd651a40:     	str	wzr, [x19, #1744]
2bd651a44:     	ldr	x8, [x19, #1704]
2bd651a48:     	and	x8, x8, #0xfffffffffffffbff
2bd651a4c:     	str	x8, [x19, #1704]
2bd651a50:     	ldr	w8, [x19, #1748]
2bd651a54:     	cmp	w8, #3
2bd651a58:     	b.ne	0x2bd651aa4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x23d8>
2bd651a5c:     	ldr	x8, [x19, #688]
2bd651a60:     	orr	x8, x8, #0x1000
2bd651a64:     	str	x8, [x19, #688]
2bd651a68:     	str	wzr, [x19, #2160]
2bd651a6c:     	ldr	w8, [x19, #40]
2bd651a70:     	cmp	w8, #2
2bd651a74:     	b.ne	0x2bd651a90 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x23c4>
2bd651a78:     	ldr	w8, [x19, #2036]
2bd651a7c:     	ldr	w10, [x19, #2056]
2bd651a80:     	mov	w9, #-32881
2bd651a84:     	and	w9, w8, w9
2bd651a88:     	and	w8, w10, #0x1e
2bd651a8c:     	b	0x2bd651a9c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x23d0>
2bd651a90:     	mov	w8, #0
2bd651a94:     	mov	w9, #0
2bd651a98:     	strb	wzr, [x27, #8]
2bd651a9c:     	str	w9, [x19, #2036]
2bd651aa0:     	str	w8, [x19, #2056]
2bd651aa4:     	ldrb	w8, [x28, #1]
2bd651aa8:     	tbz	w8, #2, 0x2bd651acc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2400>
2bd651aac:     	str	wzr, [x19, #2588]
2bd651ab0:     	mov	w8, #1
2bd651ab4:     	strb	w8, [x19, #2576]
2bd651ab8:     	ldr	q0, [x19, #1712]
2bd651abc:     	adrp	x8, #1167360
2bd651ac0:     	ldr	q1, [x8, #3984]
2bd651ac4:     	orr.16b	v0, v0, v1
2bd651ac8:     	str	q0, [x19, #1712]
2bd651acc:     	ldr	w8, [x19, #2036]
2bd651ad0:     	cbz	w8, 0x2bd651ba0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x24d4>
2bd651ad4:     	ldrb	w8, [x27, #8]
2bd651ad8:     	tbnz	w8, #0, 0x2bd651ba0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x24d4>
2bd651adc:     	mov	w0, #16
2bd651ae0:     	mov	w1, #5
2bd651ae4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651ae8:     	cbz	w0, 0x2bd651b98 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x24cc>
2bd651aec:     	mov	w0, #16
2bd651af0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651af4:     	mov	x22, x0
2bd651af8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651afc:     	mov	x21, x0
2bd651b00:     	mov	w0, #5
2bd651b04:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651b08:     	ldr	w8, [x19, #2036]
2bd651b0c:     	mov	w9, #4186
2bd651b10:     	cbz	w22, 0x2bd651b6c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x24a0>
2bd651b14:     	stp	x9, x8, [sp, #32]
2bd651b18:     	adrp	x8, #1327104
2bd651b1c:     	add	x8, x8, #2058
2bd651b20:     	stp	x0, x8, [sp, #16]
2bd651b24:     	mov	w22, #16
2bd651b28:     	stp	x21, x22, [sp]
2bd651b2c:     	adrp	x0, #1417216
2bd651b30:     	add	x0, x0, #3064
2bd651b34:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651b38:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651b3c:     	mov	x21, x0
2bd651b40:     	mov	w0, #5
2bd651b44:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651b48:     	ldr	w8, [x19, #2036]
2bd651b4c:     	str	x8, [sp, #40]
2bd651b50:     	mov	w8, #4186
2bd651b54:     	str	x8, [sp, #32]
2bd651b58:     	adrp	x8, #1327104
2bd651b5c:     	add	x8, x8, #2058
2bd651b60:     	stp	x0, x8, [sp, #16]
2bd651b64:     	str	x22, [sp, #8]
2bd651b68:     	b	0x2bd651b84 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x24b8>
2bd651b6c:     	stp	x9, x8, [sp, #32]
2bd651b70:     	adrp	x8, #1327104
2bd651b74:     	add	x8, x8, #2058
2bd651b78:     	stp	x0, x8, [sp, #16]
2bd651b7c:     	mov	w8, #16
2bd651b80:     	str	x8, [sp, #8]
2bd651b84:     	str	x21, [sp]
2bd651b88:     	adrp	x1, #1417216
2bd651b8c:     	add	x1, x1, #3207
2bd651b90:     	mov	w0, #3
2bd651b94:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd651b98:     	mov	w8, #1
2bd651b9c:     	strb	w8, [x27, #8]
2bd651ba0:     	ldr	w8, [x19, #2172]
2bd651ba4:     	cmp	w8, #10
2bd651ba8:     	b.ne	0x2bd651c84 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x25b8>
2bd651bac:     	ldr	w8, [x19, #40]
2bd651bb0:     	cmp	w8, #2
2bd651bb4:     	b.eq	0x2bd651c84 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x25b8>
2bd651bb8:     	ldur	w8, [x26, #195]
2bd651bbc:     	cmp	w8, #16
2bd651bc0:     	b.eq	0x2bd651bec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2520>
2bd651bc4:     	cmp	w8, #18
2bd651bc8:     	b.ne	0x2bd651be4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2518>
2bd651bcc:     	ldr	w9, [x19, #14552]
2bd651bd0:     	cmp	w9, #1
2bd651bd4:     	b.ne	0x2bd651be4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2518>
2bd651bd8:     	mvni.2s	v0, #11
2bd651bdc:     	str	d0, [x19, #28736]
2bd651be0:     	b	0x2bd651c34 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2568>
2bd651be4:     	mov	w9, #1
2bd651be8:     	b	0x2bd651c34 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2568>
2bd651bec:     	ldr	w9, [x19, #14552]
2bd651bf0:     	cmp	w9, #1
2bd651bf4:     	b.ne	0x2bd651c08 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x253c>
2bd651bf8:     	mvni.2s	v0, #5
2bd651bfc:     	str	d0, [x19, #28736]
2bd651c00:     	ldrb	w9, [x19, #1705]
2bd651c04:     	tbnz	w9, #2, 0x2bd651c24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2558>
2bd651c08:     	mov	w9, #0
2bd651c0c:     	b	0x2bd651c34 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2568>
2bd651c10:     	cmp	w8, #28
2bd651c14:     	mov	w8, #3
2bd651c18:     	csel	w8, w8, wzr, gt
2bd651c1c:     	str	w8, [x19, #2084]
2bd651c20:     	b	0x2bd651890 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x21c4>
2bd651c24:     	mov	w9, #0
2bd651c28:     	ldr	w10, [x19, #2036]
2bd651c2c:     	orr	w10, w10, #0x8000000
2bd651c30:     	str	w10, [x19, #2036]
2bd651c34:     	ldr	w10, [x19, #88]
2bd651c38:     	cmp	w10, #22
2bd651c3c:     	b.lt	0x2bd651c84 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x25b8>
2bd651c40:     	ldr	w11, [x19, #14552]
2bd651c44:     	cmp	w11, #1
2bd651c48:     	csinc	w9, w9, wzr, eq
2bd651c4c:     	tbnz	w9, #0, 0x2bd651c60 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2594>
2bd651c50:     	ldrb	w9, [x28, #1]
2bd651c54:     	tbz	w9, #2, 0x2bd651c60 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2594>
2bd651c58:     	mov	w9, #1
2bd651c5c:     	strb	w9, [x27, #78]
2bd651c60:     	cmp	w10, #29
2bd651c64:     	b.lo	0x2bd651c84 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x25b8>
2bd651c68:     	cmp	w11, #1
2bd651c6c:     	b.ne	0x2bd651c84 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x25b8>
2bd651c70:     	orr	w8, w8, #0x2
2bd651c74:     	cmp	w8, #18
2bd651c78:     	b.ne	0x2bd651c84 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x25b8>
2bd651c7c:     	mov	w8, #1
2bd651c80:     	strb	w8, [x27, #78]
2bd651c84:     	str	x28, [sp, #112]
2bd651c88:     	ldr	w8, [x19, #2036]
2bd651c8c:     	tbz	w8, #6, 0x2bd651dbc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x26f0>
2bd651c90:     	ldr	w9, [x19, #748]
2bd651c94:     	add	w9, w9, #15
2bd651c98:     	asr	w9, w9, #4
2bd651c9c:     	ldr	w10, [x19, #752]
2bd651ca0:     	add	w10, w10, #15
2bd651ca4:     	asr	w28, w10, #4
2bd651ca8:     	add	w10, w9, #31
2bd651cac:     	and	w26, w10, #0xffffffe0
2bd651cb0:     	cmp	w9, #120
2bd651cb4:     	b.gt	0x2bd651ccc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2600>
2bd651cb8:     	cmp	w28, #69
2bd651cbc:     	b.ge	0x2bd651ccc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2600>
2bd651cc0:     	asr	w9, w10, #5
2bd651cc4:     	mul	w9, w9, w28
2bd651cc8:     	b	0x2bd651ce8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x261c>
2bd651ccc:     	add	w9, w9, #1
2bd651cd0:     	asr	w9, w9, #1
2bd651cd4:     	add	w9, w9, #31
2bd651cd8:     	asr	w9, w9, #5
2bd651cdc:     	add	w10, w28, #1
2bd651ce0:     	asr	w10, w10, #1
2bd651ce4:     	mul	w9, w9, w10
2bd651ce8:     	cmp	w26, #256
2bd651cec:     	b.gt	0x2bd651d00 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2634>
2bd651cf0:     	cmp	w28, #192
2bd651cf4:     	b.gt	0x2bd651d00 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2634>
2bd651cf8:     	cmp	w9, #289
2bd651cfc:     	b.lt	0x2bd651dbc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x26f0>
2bd651d00:     	mov	w0, #16
2bd651d04:     	mov	w1, #5
2bd651d08:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651d0c:     	cbz	w0, 0x2bd651db0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x26e4>
2bd651d10:     	mov	w0, #16
2bd651d14:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651d18:     	mov	x22, x0
2bd651d1c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651d20:     	mov	x21, x0
2bd651d24:     	mov	w0, #5
2bd651d28:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651d2c:     	mov	w8, #192
2bd651d30:     	cbz	w22, 0x2bd651d88 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x26bc>
2bd651d34:     	stp	x28, x8, [sp, #40]
2bd651d38:     	mov	w8, #256
2bd651d3c:     	stp	x26, x8, [sp, #24]
2bd651d40:     	str	x0, [sp, #16]
2bd651d44:     	mov	w22, #16
2bd651d48:     	adrp	x0, #1417216
2bd651d4c:     	add	x0, x0, #3349
2bd651d50:     	stp	x21, x22, [sp]
2bd651d54:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651d58:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651d5c:     	mov	x21, x0
2bd651d60:     	mov	w0, #5
2bd651d64:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651d68:     	mov	w8, #192
2bd651d6c:     	stp	x28, x8, [sp, #40]
2bd651d70:     	mov	w8, #256
2bd651d74:     	stp	x26, x8, [sp, #24]
2bd651d78:     	stp	x22, x0, [sp, #8]
2bd651d7c:     	adrp	x1, #1417216
2bd651d80:     	add	x1, x1, #3503
2bd651d84:     	b	0x2bd651da4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x26d8>
2bd651d88:     	stp	x28, x8, [sp, #40]
2bd651d8c:     	mov	w8, #256
2bd651d90:     	stp	x26, x8, [sp, #24]
2bd651d94:     	mov	w8, #16
2bd651d98:     	adrp	x1, #1417216
2bd651d9c:     	add	x1, x1, #3503
2bd651da0:     	stp	x8, x0, [sp, #8]
2bd651da4:     	str	x21, [sp]
2bd651da8:     	mov	w0, #3
2bd651dac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd651db0:     	ldr	w8, [x19, #2036]
2bd651db4:     	and	w8, w8, #0xffffffbf
2bd651db8:     	str	w8, [x19, #2036]
2bd651dbc:     	tbnz	w8, #4, 0x2bd651dc8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x26fc>
2bd651dc0:     	ldr	x28, [sp, #112]
2bd651dc4:     	b	0x2bd651f74 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x28a8>
2bd651dc8:     	ldr	w9, [x19, #1748]
2bd651dcc:     	cmp	w9, #20
2bd651dd0:     	b.hi	0x2bd652340 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2c74>
2bd651dd4:     	mov	w10, #1
2bd651dd8:     	lsl	w10, w10, w9
2bd651ddc:     	mov	w11, #9
2bd651de0:     	movk	w11, #16, lsl #16
2bd651de4:     	tst	w10, w11
2bd651de8:     	ldr	x28, [sp, #112]
2bd651dec:     	b.eq	0x2bd651ec8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x27fc>
2bd651df0:     	mov	w0, #16
2bd651df4:     	mov	w1, #5
2bd651df8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651dfc:     	cbz	w0, 0x2bd651eb8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x27ec>
2bd651e00:     	mov	w0, #16
2bd651e04:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651e08:     	mov	x22, x0
2bd651e0c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651e10:     	mov	x21, x0
2bd651e14:     	mov	w0, #5
2bd651e18:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651e1c:     	ldr	w8, [x19, #1748]
2bd651e20:     	ldr	w9, [x19, #2036]
2bd651e24:     	cbz	w22, 0x2bd651e88 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x27bc>
2bd651e28:     	stp	x8, x9, [sp, #40]
2bd651e2c:     	mov	w9, #4295
2bd651e30:     	adrp	x22, #1327104
2bd651e34:     	add	x22, x22, #2058
2bd651e38:     	stp	x22, x9, [sp, #24]
2bd651e3c:     	str	x0, [sp, #16]
2bd651e40:     	mov	w26, #16
2bd651e44:     	adrp	x0, #1417216
2bd651e48:     	add	x0, x0, #3656
2bd651e4c:     	stp	x21, x26, [sp]
2bd651e50:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651e54:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651e58:     	mov	x21, x0
2bd651e5c:     	mov	w0, #5
2bd651e60:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651e64:     	ldr	w8, [x19, #1748]
2bd651e68:     	ldr	w9, [x19, #2036]
2bd651e6c:     	stp	x8, x9, [sp, #40]
2bd651e70:     	mov	w8, #4295
2bd651e74:     	stp	x22, x8, [sp, #24]
2bd651e78:     	stp	x26, x0, [sp, #8]
2bd651e7c:     	adrp	x1, #1417216
2bd651e80:     	add	x1, x1, #3772
2bd651e84:     	b	0x2bd651eac <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x27e0>
2bd651e88:     	stp	x8, x9, [sp, #40]
2bd651e8c:     	mov	w9, #4295
2bd651e90:     	adrp	x8, #1327104
2bd651e94:     	add	x8, x8, #2058
2bd651e98:     	stp	x8, x9, [sp, #24]
2bd651e9c:     	mov	w8, #16
2bd651ea0:     	adrp	x1, #1417216
2bd651ea4:     	add	x1, x1, #3772
2bd651ea8:     	stp	x8, x0, [sp, #8]
2bd651eac:     	str	x21, [sp]
2bd651eb0:     	mov	w0, #3
2bd651eb4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd651eb8:     	ldr	w8, [x19, #2036]
2bd651ebc:     	and	w8, w8, #0xffffffef
2bd651ec0:     	str	w8, [x19, #2036]
2bd651ec4:     	ldr	w9, [x19, #1748]
2bd651ec8:     	cmp	w9, #100
2bd651ecc:     	b.ne	0x2bd651f74 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x28a8>
2bd651ed0:     	mov	w0, #3
2bd651ed4:     	mov	w1, #4
2bd651ed8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651edc:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd651ee0:     	mov	w0, #3
2bd651ee4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651ee8:     	mov	x21, x0
2bd651eec:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651ef0:     	mov	x20, x0
2bd651ef4:     	mov	w0, #4
2bd651ef8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651efc:     	ldr	w8, [x19, #1748]
2bd651f00:     	ldr	w9, [x19, #2036]
2bd651f04:     	cbz	w21, 0x2bd652348 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2c7c>
2bd651f08:     	stp	x8, x9, [sp, #64]
2bd651f0c:     	mov	w21, #4302
2bd651f10:     	adrp	x22, #1327104
2bd651f14:     	add	x22, x22, #2058
2bd651f18:     	stp	x22, x21, [sp, #48]
2bd651f1c:     	adrp	x23, #1335296
2bd651f20:     	add	x23, x23, #406
2bd651f24:     	stp	x21, x23, [sp, #32]
2bd651f28:     	stp	x0, x22, [sp, #16]
2bd651f2c:     	mov	w24, #3
2bd651f30:     	adrp	x0, #1335296
2bd651f34:     	add	x0, x0, #285
2bd651f38:     	stp	x20, x24, [sp]
2bd651f3c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651f40:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651f44:     	mov	x20, x0
2bd651f48:     	mov	w0, #4
2bd651f4c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651f50:     	ldr	w8, [x19, #1748]
2bd651f54:     	ldr	w9, [x19, #2036]
2bd651f58:     	stp	x8, x9, [sp, #64]
2bd651f5c:     	stp	x22, x21, [sp, #48]
2bd651f60:     	stp	x21, x23, [sp, #32]
2bd651f64:     	stp	x0, x22, [sp, #16]
2bd651f68:     	adrp	x1, #1335296
2bd651f6c:     	add	x1, x1, #469
2bd651f70:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd651f74:     	mov	w9, #32784
2bd651f78:     	and	w9, w8, w9
2bd651f7c:     	cmp	w9, #8, lsl #12
2bd651f80:     	b.ne	0x2bd652024 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2958>
2bd651f84:     	mov	w0, #16
2bd651f88:     	mov	w1, #5
2bd651f8c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd651f90:     	cbz	w0, 0x2bd652018 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x294c>
2bd651f94:     	mov	w0, #16
2bd651f98:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd651f9c:     	mov	x22, x0
2bd651fa0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651fa4:     	mov	x21, x0
2bd651fa8:     	mov	w0, #5
2bd651fac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651fb0:     	ldr	w8, [x19, #2036]
2bd651fb4:     	and	w8, w8, #0x10
2bd651fb8:     	cbz	w22, 0x2bd651ff8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x292c>
2bd651fbc:     	stp	x0, x8, [sp, #16]
2bd651fc0:     	mov	w22, #16
2bd651fc4:     	stp	x21, x22, [sp]
2bd651fc8:     	adrp	x0, #1417216
2bd651fcc:     	add	x0, x0, #3887
2bd651fd0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd651fd4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd651fd8:     	mov	x21, x0
2bd651fdc:     	mov	w0, #5
2bd651fe0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd651fe4:     	ldr	w8, [x19, #2036]
2bd651fe8:     	and	w8, w8, #0x10
2bd651fec:     	stp	x0, x8, [sp, #16]
2bd651ff0:     	str	x22, [sp, #8]
2bd651ff4:     	b	0x2bd652004 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2938>
2bd651ff8:     	stp	x0, x8, [sp, #16]
2bd651ffc:     	mov	w8, #16
2bd652000:     	str	x8, [sp, #8]
2bd652004:     	str	x21, [sp]
2bd652008:     	adrp	x1, #1413120
2bd65200c:     	add	x1, x1, #3998
2bd652010:     	mov	w0, #3
2bd652014:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652018:     	ldr	w8, [x19, #2036]
2bd65201c:     	and	w8, w8, #0xffff7fff
2bd652020:     	str	w8, [x19, #2036]
2bd652024:     	mov	w26, #14116
2bd652028:     	and	w9, w8, #0x30
2bd65202c:     	cmp	w9, #32
2bd652030:     	b.ne	0x2bd6520d4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2a08>
2bd652034:     	mov	w0, #16
2bd652038:     	mov	w1, #5
2bd65203c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652040:     	cbz	w0, 0x2bd6520c8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x29fc>
2bd652044:     	mov	w0, #16
2bd652048:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd65204c:     	mov	x22, x0
2bd652050:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652054:     	mov	x21, x0
2bd652058:     	mov	w0, #5
2bd65205c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652060:     	ldr	w8, [x19, #2036]
2bd652064:     	and	w8, w8, #0x10
2bd652068:     	cbz	w22, 0x2bd6520a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x29dc>
2bd65206c:     	stp	x0, x8, [sp, #16]
2bd652070:     	mov	w22, #16
2bd652074:     	stp	x21, x22, [sp]
2bd652078:     	adrp	x0, #1417216
2bd65207c:     	add	x0, x0, #12
2bd652080:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652084:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652088:     	mov	x21, x0
2bd65208c:     	mov	w0, #5
2bd652090:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652094:     	ldr	w8, [x19, #2036]
2bd652098:     	and	w8, w8, #0x10
2bd65209c:     	stp	x0, x8, [sp, #16]
2bd6520a0:     	str	x22, [sp, #8]
2bd6520a4:     	b	0x2bd6520b4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x29e8>
2bd6520a8:     	stp	x0, x8, [sp, #16]
2bd6520ac:     	mov	w8, #16
2bd6520b0:     	str	x8, [sp, #8]
2bd6520b4:     	str	x21, [sp]
2bd6520b8:     	adrp	x1, #1417216
2bd6520bc:     	add	x1, x1, #130
2bd6520c0:     	mov	w0, #3
2bd6520c4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6520c8:     	ldr	w8, [x19, #2036]
2bd6520cc:     	and	w8, w8, #0xffffffdf
2bd6520d0:     	str	w8, [x19, #2036]
2bd6520d4:     	tbz	w8, #2, 0x2bd6521a4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2ad8>
2bd6520d8:     	mov	w9, #18
2bd6520dc:     	and	w9, w8, w9
2bd6520e0:     	cmp	w9, #18
2bd6520e4:     	b.eq	0x2bd6521a4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2ad8>
2bd6520e8:     	mov	w0, #16
2bd6520ec:     	mov	w1, #5
2bd6520f0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6520f4:     	cbz	w0, 0x2bd652198 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2acc>
2bd6520f8:     	mov	w0, #16
2bd6520fc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652100:     	mov	x22, x0
2bd652104:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652108:     	mov	x21, x0
2bd65210c:     	mov	w0, #5
2bd652110:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652114:     	ldr	w10, [x19, #2036]
2bd652118:     	and	w8, w10, #0x4
2bd65211c:     	and	w9, w10, #0x2
2bd652120:     	and	w10, w10, #0x10
2bd652124:     	cbz	w22, 0x2bd652174 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2aa8>
2bd652128:     	stp	x9, x10, [sp, #32]
2bd65212c:     	stp	x0, x8, [sp, #16]
2bd652130:     	mov	w22, #16
2bd652134:     	stp	x21, x22, [sp]
2bd652138:     	adrp	x0, #1417216
2bd65213c:     	add	x0, x0, #247
2bd652140:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652144:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652148:     	mov	x21, x0
2bd65214c:     	mov	w0, #5
2bd652150:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652154:     	ldr	w8, [x19, #2036]
2bd652158:     	and	w9, w8, #0x4
2bd65215c:     	and	w10, w8, #0x2
2bd652160:     	and	w8, w8, #0x10
2bd652164:     	stp	x10, x8, [sp, #32]
2bd652168:     	stp	x0, x9, [sp, #16]
2bd65216c:     	str	x22, [sp, #8]
2bd652170:     	b	0x2bd652184 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2ab8>
2bd652174:     	stp	x9, x10, [sp, #32]
2bd652178:     	stp	x0, x8, [sp, #16]
2bd65217c:     	mov	w8, #16
2bd652180:     	str	x8, [sp, #8]
2bd652184:     	str	x21, [sp]
2bd652188:     	adrp	x1, #1417216
2bd65218c:     	add	x1, x1, #433
2bd652190:     	mov	w0, #3
2bd652194:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652198:     	ldr	w8, [x19, #2036]
2bd65219c:     	and	w8, w8, #0xfffffffb
2bd6521a0:     	str	w8, [x19, #2036]
2bd6521a4:     	add	x9, x19, x26
2bd6521a8:     	stur	x9, [x29, #-104]
2bd6521ac:     	ldrb	w9, [x28, #1]
2bd6521b0:     	tbz	w9, #2, 0x2bd6522a0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2bd4>
2bd6521b4:     	ldr	w9, [x19, #1744]
2bd6521b8:     	cmp	w9, #1
2bd6521bc:     	b.lt	0x2bd6521cc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2b00>
2bd6521c0:     	ldr	w9, [x19, #1936]
2bd6521c4:     	orr	w9, w9, #0x30000
2bd6521c8:     	str	w9, [x19, #1936]
2bd6521cc:     	mov	w9, #-81
2bd6521d0:     	and	w8, w8, w9
2bd6521d4:     	ldr	w9, [x19, #1748]
2bd6521d8:     	cmp	w9, #8
2bd6521dc:     	b.eq	0x2bd6521e8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2b1c>
2bd6521e0:     	cmp	w9, #6
2bd6521e4:     	b.ne	0x2bd6521ec <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2b20>
2bd6521e8:     	orr	w8, w8, #0x30
2bd6521ec:     	ldr	w9, [x20, #968]
2bd6521f0:     	orr	w8, w8, w9
2bd6521f4:     	ldr	w9, [x20, #972]
2bd6521f8:     	bic	w8, w8, w9
2bd6521fc:     	str	w8, [x19, #2036]
2bd652200:     	ldr	w8, [x20, #980]
2bd652204:     	cbz	w8, 0x2bd65220c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2b40>
2bd652208:     	str	w8, [x19, #2044]
2bd65220c:     	ldr	w8, [x20, #888]
2bd652210:     	ldr	w9, [x19, #1936]
2bd652214:     	orr	w8, w9, w8
2bd652218:     	ldr	w9, [x20, #892]
2bd65221c:     	bic	w8, w8, w9
2bd652220:     	str	w8, [x19, #1936]
2bd652224:     	mov	w0, #16
2bd652228:     	mov	w1, #6
2bd65222c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652230:     	cbz	w0, 0x2bd6522a0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2bd4>
2bd652234:     	mov	w0, #16
2bd652238:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd65223c:     	mov	x22, x0
2bd652240:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652244:     	mov	x21, x0
2bd652248:     	mov	w0, #6
2bd65224c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652250:     	cbz	w22, 0x2bd652284 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2bb8>
2bd652254:     	mov	w22, #16
2bd652258:     	stp	x22, x0, [sp, #8]
2bd65225c:     	str	x21, [sp]
2bd652260:     	adrp	x0, #1331200
2bd652264:     	add	x0, x0, #589
2bd652268:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65226c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652270:     	mov	x21, x0
2bd652274:     	mov	w0, #6
2bd652278:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65227c:     	stp	x22, x0, [sp, #8]
2bd652280:     	b	0x2bd65228c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2bc0>
2bd652284:     	mov	w8, #16
2bd652288:     	stp	x8, x0, [sp, #8]
2bd65228c:     	str	x21, [sp]
2bd652290:     	adrp	x1, #1331200
2bd652294:     	add	x1, x1, #669
2bd652298:     	mov	w0, #3
2bd65229c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6522a0:     	ldr	w8, [x19, #2208]
2bd6522a4:     	cmp	w8, #2
2bd6522a8:     	b.lt	0x2bd6523e8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2d1c>
2bd6522ac:     	ldr	w9, [x19, #1748]
2bd6522b0:     	cbz	w9, 0x2bd6523a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2cdc>
2bd6522b4:     	cmp	w9, #20
2bd6522b8:     	b.eq	0x2bd6523a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2cdc>
2bd6522bc:     	ldur	x9, [x29, #-104]
2bd6522c0:     	ldrb	w9, [x9, #604]
2bd6522c4:     	tbnz	w9, #0, 0x2bd6523a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2cdc>
2bd6522c8:     	mov	w0, #16
2bd6522cc:     	mov	w1, #5
2bd6522d0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6522d4:     	cbz	w0, 0x2bd65239c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2cd0>
2bd6522d8:     	mov	w0, #16
2bd6522dc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6522e0:     	mov	x22, x0
2bd6522e4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6522e8:     	mov	x21, x0
2bd6522ec:     	mov	w0, #5
2bd6522f0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6522f4:     	ldr	w8, [x19, #2208]
2bd6522f8:     	ldr	w9, [x19, #1748]
2bd6522fc:     	cbz	w22, 0x2bd65237c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2cb0>
2bd652300:     	stp	x8, x9, [sp, #24]
2bd652304:     	mov	w22, #16
2bd652308:     	stp	x22, x0, [sp, #8]
2bd65230c:     	str	x21, [sp]
2bd652310:     	adrp	x0, #1417216
2bd652314:     	add	x0, x0, #618
2bd652318:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65231c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652320:     	mov	x21, x0
2bd652324:     	mov	w0, #5
2bd652328:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65232c:     	ldr	w8, [x19, #2208]
2bd652330:     	ldr	w9, [x19, #1748]
2bd652334:     	stp	x8, x9, [sp, #24]
2bd652338:     	stp	x22, x0, [sp, #8]
2bd65233c:     	b	0x2bd652388 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2cbc>
2bd652340:     	ldr	x28, [sp, #112]
2bd652344:     	b	0x2bd651ec8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x27fc>
2bd652348:     	stp	x8, x9, [sp, #64]
2bd65234c:     	mov	w8, #4302
2bd652350:     	adrp	x9, #1323008
2bd652354:     	add	x9, x9, #2058
2bd652358:     	adrp	x10, #1331200
2bd65235c:     	add	x10, x10, #406
2bd652360:     	stp	x9, x8, [sp, #48]
2bd652364:     	stp	x8, x10, [sp, #32]
2bd652368:     	stp	x0, x9, [sp, #16]
2bd65236c:     	mov	w8, #3
2bd652370:     	adrp	x1, #1331200
2bd652374:     	add	x1, x1, #469
2bd652378:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd65237c:     	stp	x8, x9, [sp, #24]
2bd652380:     	mov	w8, #16
2bd652384:     	stp	x8, x0, [sp, #8]
2bd652388:     	str	x21, [sp]
2bd65238c:     	adrp	x1, #1417216
2bd652390:     	add	x1, x1, #751
2bd652394:     	mov	w0, #3
2bd652398:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65239c:     	mov	w8, #1
2bd6523a0:     	str	w8, [x19, #2208]
2bd6523a4:     	ldr	x28, [sp, #112]
2bd6523a8:     	ldr	w9, [x19, #2540]
2bd6523ac:     	cmp	w9, #1
2bd6523b0:     	b.ne	0x2bd6523e8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2d1c>
2bd6523b4:     	ldr	q0, [x19, #28704]
2bd6523b8:     	mvni.4s	v1, #12
2bd6523bc:     	cmeq.4s	v0, v0, v1
2bd6523c0:     	movi.4s	v2, #1
2bd6523c4:     	bic.16b	v0, v2, v0
2bd6523c8:     	ldr	q2, [x19, #28720]
2bd6523cc:     	cmeq.4s	v1, v2, v1
2bd6523d0:     	mvn.16b	v1, v1
2bd6523d4:     	sub.4s	v0, v0, v1
2bd6523d8:     	addv.4s	s0, v0
2bd6523dc:     	fmov	w22, s0
2bd6523e0:     	cmp	w8, w22
2bd6523e4:     	b.ne	0x2bd65245c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2d90>
2bd6523e8:     	ldr	w8, [x19, #2004]
2bd6523ec:     	cmp	w8, #2
2bd6523f0:     	b.lt	0x2bd652514 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2e48>
2bd6523f4:     	ldrb	w8, [x19, #1992]
2bd6523f8:     	tbz	w8, #0, 0x2bd652514 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2e48>
2bd6523fc:     	mov	w0, #16
2bd652400:     	mov	w1, #5
2bd652404:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652408:     	cbz	w0, 0x2bd65250c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2e40>
2bd65240c:     	mov	w0, #16
2bd652410:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652414:     	mov	x22, x0
2bd652418:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65241c:     	mov	x21, x0
2bd652420:     	mov	w0, #5
2bd652424:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652428:     	cbz	w22, 0x2bd6524f0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2e24>
2bd65242c:     	mov	w22, #16
2bd652430:     	stp	x22, x0, [sp, #8]
2bd652434:     	str	x21, [sp]
2bd652438:     	adrp	x0, #1417216
2bd65243c:     	add	x0, x0, #883
2bd652440:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652444:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652448:     	mov	x21, x0
2bd65244c:     	mov	w0, #5
2bd652450:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652454:     	stp	x22, x0, [sp, #8]
2bd652458:     	b	0x2bd6524f8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2e2c>
2bd65245c:     	mov	w0, #3
2bd652460:     	mov	w1, #4
2bd652464:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652468:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd65246c:     	mov	w0, #3
2bd652470:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652474:     	mov	x21, x0
2bd652478:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65247c:     	mov	x20, x0
2bd652480:     	mov	w0, #4
2bd652484:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652488:     	ldr	w8, [x19, #2208]
2bd65248c:     	cbz	w21, 0x2bd652970 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x32a4>
2bd652490:     	stp	x8, x22, [sp, #48]
2bd652494:     	adrp	x21, #1331200
2bd652498:     	add	x21, x21, #1047
2bd65249c:     	mov	w23, #4405
2bd6524a0:     	stp	x23, x21, [sp, #32]
2bd6524a4:     	adrp	x24, #1323008
2bd6524a8:     	add	x24, x24, #2058
2bd6524ac:     	stp	x0, x24, [sp, #16]
2bd6524b0:     	mov	w25, #3
2bd6524b4:     	adrp	x0, #1331200
2bd6524b8:     	add	x0, x0, #939
2bd6524bc:     	stp	x20, x25, [sp]
2bd6524c0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6524c4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6524c8:     	mov	x20, x0
2bd6524cc:     	mov	w0, #4
2bd6524d0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6524d4:     	ldr	w8, [x19, #2208]
2bd6524d8:     	stp	x8, x22, [sp, #48]
2bd6524dc:     	stp	x23, x21, [sp, #32]
2bd6524e0:     	stp	x0, x24, [sp, #16]
2bd6524e4:     	adrp	x1, #1331200
2bd6524e8:     	add	x1, x1, #1104
2bd6524ec:     	b	0x2bd650644 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0xf78>
2bd6524f0:     	mov	w8, #16
2bd6524f4:     	stp	x8, x0, [sp, #8]
2bd6524f8:     	str	x21, [sp]
2bd6524fc:     	adrp	x1, #1417216
2bd652500:     	add	x1, x1, #960
2bd652504:     	mov	w0, #3
2bd652508:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65250c:     	mov	w8, #1
2bd652510:     	str	w8, [x19, #2004]
2bd652514:     	ldr	w9, [x19, #1960]
2bd652518:     	ldr	w8, [x19, #1936]
2bd65251c:     	cmp	w9, #1
2bd652520:     	b.ne	0x2bd652544 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2e78>
2bd652524:     	str	wzr, [x19, #1964]
2bd652528:     	fmov.2d	v0, #-1.00000000
2bd65252c:     	str	q0, [x19, #1968]
2bd652530:     	stp	wzr, wzr, [x28, #244]
2bd652534:     	and	w8, w8, #0xfffffbff
2bd652538:     	str	w8, [x19, #1936]
2bd65253c:     	str	w9, [x19, #1956]
2bd652540:     	str	w9, [x19, #1984]
2bd652544:     	tbz	w8, #8, 0x2bd6525d8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2f0c>
2bd652548:     	ldr	w9, [x19, #1952]
2bd65254c:     	cbnz	w9, 0x2bd6525d8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2f0c>
2bd652550:     	and	w8, w8, #0xfffffeff
2bd652554:     	str	w8, [x19, #1936]
2bd652558:     	mov	w0, #16
2bd65255c:     	mov	w1, #5
2bd652560:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652564:     	cbz	w0, 0x2bd6525d8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2f0c>
2bd652568:     	mov	w0, #16
2bd65256c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652570:     	mov	x22, x0
2bd652574:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652578:     	mov	x21, x0
2bd65257c:     	mov	w0, #5
2bd652580:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652584:     	cbz	w22, 0x2bd6525b8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2eec>
2bd652588:     	mov	w22, #16
2bd65258c:     	stp	x22, x0, [sp, #8]
2bd652590:     	str	x21, [sp]
2bd652594:     	adrp	x0, #1417216
2bd652598:     	add	x0, x0, #1036
2bd65259c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6525a0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6525a4:     	mov	x21, x0
2bd6525a8:     	mov	w0, #5
2bd6525ac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6525b0:     	stp	x22, x0, [sp, #8]
2bd6525b4:     	b	0x2bd6525c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2ef4>
2bd6525b8:     	mov	w8, #16
2bd6525bc:     	stp	x8, x0, [sp, #8]
2bd6525c0:     	str	x21, [sp]
2bd6525c4:     	adrp	x1, #1417216
2bd6525c8:     	add	x1, x1, #1121
2bd6525cc:     	mov	w0, #3
2bd6525d0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6525d4:     	ldr	x28, [sp, #112]
2bd6525d8:     	ldr	w8, [x19, #792]
2bd6525dc:     	cmp	w8, #1
2bd6525e0:     	b.le	0x2bd652e14 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3748>
2bd6525e4:     	ldr	w8, [x19, #1728]
2bd6525e8:     	cmp	w8, #0
2bd6525ec:     	b.gt	0x2bd652670 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2fa4>
2bd6525f0:     	mov	w0, #16
2bd6525f4:     	mov	w1, #5
2bd6525f8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6525fc:     	cbz	w0, 0x2bd652670 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2fa4>
2bd652600:     	mov	w0, #16
2bd652604:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652608:     	mov	x22, x0
2bd65260c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652610:     	mov	x21, x0
2bd652614:     	mov	w0, #5
2bd652618:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65261c:     	cbz	w22, 0x2bd652650 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2f84>
2bd652620:     	mov	w22, #16
2bd652624:     	stp	x22, x0, [sp, #8]
2bd652628:     	str	x21, [sp]
2bd65262c:     	adrp	x0, #1417216
2bd652630:     	add	x0, x0, #1205
2bd652634:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652638:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65263c:     	mov	x21, x0
2bd652640:     	mov	w0, #5
2bd652644:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652648:     	stp	x22, x0, [sp, #8]
2bd65264c:     	b	0x2bd652658 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x2f8c>
2bd652650:     	mov	w8, #16
2bd652654:     	stp	x8, x0, [sp, #8]
2bd652658:     	str	x21, [sp]
2bd65265c:     	adrp	x1, #1417216
2bd652660:     	add	x1, x1, #1290
2bd652664:     	mov	w0, #3
2bd652668:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65266c:     	ldr	x28, [sp, #112]
2bd652670:     	ldr	x8, [x28]
2bd652674:     	tbz	w8, #1, 0x2bd652700 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3034>
2bd652678:     	mov	w0, #16
2bd65267c:     	mov	w1, #5
2bd652680:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652684:     	cbz	w0, 0x2bd6526f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3028>
2bd652688:     	mov	w0, #16
2bd65268c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652690:     	mov	x22, x0
2bd652694:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652698:     	mov	x21, x0
2bd65269c:     	mov	w0, #5
2bd6526a0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6526a4:     	cbz	w22, 0x2bd6526d8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x300c>
2bd6526a8:     	mov	w22, #16
2bd6526ac:     	stp	x22, x0, [sp, #8]
2bd6526b0:     	str	x21, [sp]
2bd6526b4:     	adrp	x0, #1417216
2bd6526b8:     	add	x0, x0, #1374
2bd6526bc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6526c0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6526c4:     	mov	x21, x0
2bd6526c8:     	mov	w0, #5
2bd6526cc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6526d0:     	stp	x22, x0, [sp, #8]
2bd6526d4:     	b	0x2bd6526e0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3014>
2bd6526d8:     	mov	w8, #16
2bd6526dc:     	stp	x8, x0, [sp, #8]
2bd6526e0:     	str	x21, [sp]
2bd6526e4:     	adrp	x1, #1417216
2bd6526e8:     	add	x1, x1, #1431
2bd6526ec:     	mov	w0, #3
2bd6526f0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6526f4:     	ldr	x8, [x28]
2bd6526f8:     	and	x8, x8, #0xfffffffffffffffd
2bd6526fc:     	str	x8, [x28]
2bd652700:     	ldur	x9, [x24, #28]
2bd652704:     	cbz	x9, 0x2bd652788 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x30bc>
2bd652708:     	mov	w0, #3
2bd65270c:     	mov	w1, #4
2bd652710:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652714:     	cbz	w0, 0x2bd652c2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3560>
2bd652718:     	mov	w0, #3
2bd65271c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652720:     	mov	x20, x0
2bd652724:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652728:     	mov	x19, x0
2bd65272c:     	mov	w0, #4
2bd652730:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652734:     	cbz	w20, 0x2bd6528b0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x31e4>
2bd652738:     	adrp	x20, #1314816
2bd65273c:     	add	x20, x20, #1566
2bd652740:     	mov	w21, #4457
2bd652744:     	stp	x21, x20, [sp, #32]
2bd652748:     	adrp	x22, #1323008
2bd65274c:     	add	x22, x22, #2058
2bd652750:     	stp	x0, x22, [sp, #16]
2bd652754:     	mov	w23, #3
2bd652758:     	stp	x19, x23, [sp]
2bd65275c:     	adrp	x0, #1417216
2bd652760:     	add	x0, x0, #1487
2bd652764:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652768:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65276c:     	mov	x19, x0
2bd652770:     	mov	w0, #4
2bd652774:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652778:     	stp	x21, x20, [sp, #32]
2bd65277c:     	stp	x0, x22, [sp, #16]
2bd652780:     	str	x23, [sp, #8]
2bd652784:     	b	0x2bd6528d4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3208>
2bd652788:     	ldr	w9, [x19, #2900]
2bd65278c:     	cmp	w9, #1
2bd652790:     	b.ne	0x2bd652814 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3148>
2bd652794:     	mov	w0, #3
2bd652798:     	mov	w1, #4
2bd65279c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6527a0:     	cbz	w0, 0x2bd652c2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3560>
2bd6527a4:     	mov	w0, #3
2bd6527a8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6527ac:     	mov	x20, x0
2bd6527b0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6527b4:     	mov	x19, x0
2bd6527b8:     	mov	w0, #4
2bd6527bc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6527c0:     	cbz	w20, 0x2bd6529a0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x32d4>
2bd6527c4:     	adrp	x20, #1314816
2bd6527c8:     	add	x20, x20, #1566
2bd6527cc:     	mov	w21, #4463
2bd6527d0:     	stp	x21, x20, [sp, #32]
2bd6527d4:     	adrp	x22, #1323008
2bd6527d8:     	add	x22, x22, #2058
2bd6527dc:     	stp	x0, x22, [sp, #16]
2bd6527e0:     	mov	w23, #3
2bd6527e4:     	stp	x19, x23, [sp]
2bd6527e8:     	adrp	x0, #1417216
2bd6527ec:     	add	x0, x0, #1622
2bd6527f0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6527f4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6527f8:     	mov	x19, x0
2bd6527fc:     	mov	w0, #4
2bd652800:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652804:     	stp	x21, x20, [sp, #32]
2bd652808:     	stp	x0, x22, [sp, #16]
2bd65280c:     	str	x23, [sp, #8]
2bd652810:     	b	0x2bd6529c4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x32f8>
2bd652814:     	ldr	w9, [x19, #1748]
2bd652818:     	cmp	w9, #4
2bd65281c:     	b.eq	0x2bd652830 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3164>
2bd652820:     	mov	x21, x27
2bd652824:     	cmp	w9, #2
2bd652828:     	b.ne	0x2bd6528e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3218>
2bd65282c:     	tbnz	w8, #10, 0x2bd6528e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3218>
2bd652830:     	mov	w0, #3
2bd652834:     	mov	w1, #4
2bd652838:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65283c:     	cbz	w0, 0x2bd652c2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3560>
2bd652840:     	mov	w0, #3
2bd652844:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652848:     	mov	x20, x0
2bd65284c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652850:     	mov	x19, x0
2bd652854:     	mov	w0, #4
2bd652858:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65285c:     	cbz	w20, 0x2bd652a98 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x33cc>
2bd652860:     	adrp	x20, #1314816
2bd652864:     	add	x20, x20, #1566
2bd652868:     	mov	w21, #4471
2bd65286c:     	stp	x21, x20, [sp, #32]
2bd652870:     	adrp	x22, #1323008
2bd652874:     	add	x22, x22, #2058
2bd652878:     	stp	x0, x22, [sp, #16]
2bd65287c:     	mov	w23, #3
2bd652880:     	stp	x19, x23, [sp]
2bd652884:     	adrp	x0, #1417216
2bd652888:     	add	x0, x0, #1769
2bd65288c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652890:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652894:     	mov	x19, x0
2bd652898:     	mov	w0, #4
2bd65289c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6528a0:     	stp	x21, x20, [sp, #32]
2bd6528a4:     	stp	x0, x22, [sp, #16]
2bd6528a8:     	str	x23, [sp, #8]
2bd6528ac:     	b	0x2bd652abc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x33f0>
2bd6528b0:     	adrp	x8, #1314816
2bd6528b4:     	add	x8, x8, #1566
2bd6528b8:     	mov	w9, #4457
2bd6528bc:     	stp	x9, x8, [sp, #32]
2bd6528c0:     	adrp	x8, #1323008
2bd6528c4:     	add	x8, x8, #2058
2bd6528c8:     	stp	x0, x8, [sp, #16]
2bd6528cc:     	mov	w8, #3
2bd6528d0:     	str	x8, [sp, #8]
2bd6528d4:     	str	x19, [sp]
2bd6528d8:     	adrp	x1, #1417216
2bd6528dc:     	add	x1, x1, #1555
2bd6528e0:     	b	0x2bd652c24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3558>
2bd6528e4:     	ldr	w8, [x19, #2588]
2bd6528e8:     	cmp	w8, #1
2bd6528ec:     	b.lt	0x2bd6529d4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3308>
2bd6528f0:     	mov	w0, #3
2bd6528f4:     	mov	w1, #4
2bd6528f8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6528fc:     	cbz	w0, 0x2bd652c2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3560>
2bd652900:     	mov	w0, #3
2bd652904:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652908:     	mov	x20, x0
2bd65290c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652910:     	mov	x19, x0
2bd652914:     	mov	w0, #4
2bd652918:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65291c:     	cbz	w20, 0x2bd652b4c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3480>
2bd652920:     	adrp	x20, #1314816
2bd652924:     	add	x20, x20, #1566
2bd652928:     	mov	w21, #4477
2bd65292c:     	stp	x21, x20, [sp, #32]
2bd652930:     	adrp	x22, #1323008
2bd652934:     	add	x22, x22, #2058
2bd652938:     	stp	x0, x22, [sp, #16]
2bd65293c:     	mov	w23, #3
2bd652940:     	stp	x19, x23, [sp]
2bd652944:     	adrp	x0, #1417216
2bd652948:     	add	x0, x0, #1900
2bd65294c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652950:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652954:     	mov	x19, x0
2bd652958:     	mov	w0, #4
2bd65295c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652960:     	stp	x21, x20, [sp, #32]
2bd652964:     	stp	x0, x22, [sp, #16]
2bd652968:     	str	x23, [sp, #8]
2bd65296c:     	b	0x2bd652b70 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x34a4>
2bd652970:     	stp	x8, x22, [sp, #48]
2bd652974:     	adrp	x8, #1331200
2bd652978:     	add	x8, x8, #1047
2bd65297c:     	mov	w9, #4405
2bd652980:     	stp	x9, x8, [sp, #32]
2bd652984:     	adrp	x8, #1323008
2bd652988:     	add	x8, x8, #2058
2bd65298c:     	stp	x0, x8, [sp, #16]
2bd652990:     	mov	w8, #3
2bd652994:     	adrp	x1, #1331200
2bd652998:     	add	x1, x1, #1104
2bd65299c:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd6529a0:     	adrp	x8, #1314816
2bd6529a4:     	add	x8, x8, #1566
2bd6529a8:     	mov	w9, #4463
2bd6529ac:     	stp	x9, x8, [sp, #32]
2bd6529b0:     	adrp	x8, #1323008
2bd6529b4:     	add	x8, x8, #2058
2bd6529b8:     	stp	x0, x8, [sp, #16]
2bd6529bc:     	mov	w8, #3
2bd6529c0:     	str	x8, [sp, #8]
2bd6529c4:     	str	x19, [sp]
2bd6529c8:     	adrp	x1, #1417216
2bd6529cc:     	add	x1, x1, #1696
2bd6529d0:     	b	0x2bd652c24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3558>
2bd6529d4:     	ldr	w8, [x19, #14552]
2bd6529d8:     	cmp	w8, #1
2bd6529dc:     	b.ne	0x2bd652acc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3400>
2bd6529e0:     	mov	w8, #9283
2bd6529e4:     	add	x26, x19, x8
2bd6529e8:     	ldr	w8, [x19, #1936]
2bd6529ec:     	and	w8, w8, #0xfffffbff
2bd6529f0:     	str	w8, [x19, #1936]
2bd6529f4:     	mov	w8, #1
2bd6529f8:     	strb	w8, [x19, #2216]
2bd6529fc:     	ldrb	w8, [x26]
2bd652a00:     	cbz	w8, 0x2bd652b80 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x34b4>
2bd652a04:     	mov	w0, #30
2bd652a08:     	mov	w1, #4
2bd652a0c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652a10:     	cbz	w0, 0x2bd652d0c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3640>
2bd652a14:     	mov	w0, #30
2bd652a18:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652a1c:     	mov	x20, x0
2bd652a20:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652a24:     	mov	x19, x0
2bd652a28:     	mov	w0, #4
2bd652a2c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652a30:     	ldrb	w8, [x26]
2bd652a34:     	cbz	w20, 0x2bd652cd0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3604>
2bd652a38:     	adrp	x20, #1417216
2bd652a3c:     	add	x20, x20, #2325
2bd652a40:     	mov	w21, #4494
2bd652a44:     	stp	x20, x8, [sp, #40]
2bd652a48:     	adrp	x22, #1323008
2bd652a4c:     	add	x22, x22, #2058
2bd652a50:     	stp	x22, x21, [sp, #24]
2bd652a54:     	str	x0, [sp, #16]
2bd652a58:     	mov	w23, #30
2bd652a5c:     	adrp	x0, #1417216
2bd652a60:     	add	x0, x0, #2262
2bd652a64:     	stp	x19, x23, [sp]
2bd652a68:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652a6c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652a70:     	mov	x19, x0
2bd652a74:     	mov	w0, #4
2bd652a78:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652a7c:     	ldrb	w8, [x26]
2bd652a80:     	stp	x20, x8, [sp, #40]
2bd652a84:     	stp	x22, x21, [sp, #24]
2bd652a88:     	stp	x23, x0, [sp, #8]
2bd652a8c:     	adrp	x1, #1417216
2bd652a90:     	add	x1, x1, #2365
2bd652a94:     	b	0x2bd652d00 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3634>
2bd652a98:     	adrp	x8, #1314816
2bd652a9c:     	add	x8, x8, #1566
2bd652aa0:     	mov	w9, #4471
2bd652aa4:     	stp	x9, x8, [sp, #32]
2bd652aa8:     	adrp	x8, #1323008
2bd652aac:     	add	x8, x8, #2058
2bd652ab0:     	stp	x0, x8, [sp, #16]
2bd652ab4:     	mov	w8, #3
2bd652ab8:     	str	x8, [sp, #8]
2bd652abc:     	str	x19, [sp]
2bd652ac0:     	adrp	x1, #1417216
2bd652ac4:     	add	x1, x1, #1835
2bd652ac8:     	b	0x2bd652c24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3558>
2bd652acc:     	mov	w0, #3
2bd652ad0:     	mov	w1, #4
2bd652ad4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652ad8:     	cbz	w0, 0x2bd652c2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3560>
2bd652adc:     	mov	w0, #3
2bd652ae0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652ae4:     	mov	x20, x0
2bd652ae8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652aec:     	mov	x19, x0
2bd652af0:     	mov	w0, #4
2bd652af4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652af8:     	cbz	w20, 0x2bd652bf4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3528>
2bd652afc:     	adrp	x20, #1314816
2bd652b00:     	add	x20, x20, #1566
2bd652b04:     	mov	w21, #4484
2bd652b08:     	stp	x21, x20, [sp, #32]
2bd652b0c:     	adrp	x22, #1323008
2bd652b10:     	add	x22, x22, #2058
2bd652b14:     	stp	x0, x22, [sp, #16]
2bd652b18:     	mov	w23, #3
2bd652b1c:     	stp	x19, x23, [sp]
2bd652b20:     	adrp	x0, #1417216
2bd652b24:     	add	x0, x0, #2053
2bd652b28:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652b2c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652b30:     	mov	x19, x0
2bd652b34:     	mov	w0, #4
2bd652b38:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652b3c:     	stp	x21, x20, [sp, #32]
2bd652b40:     	stp	x0, x22, [sp, #16]
2bd652b44:     	str	x23, [sp, #8]
2bd652b48:     	b	0x2bd652c18 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x354c>
2bd652b4c:     	adrp	x8, #1314816
2bd652b50:     	add	x8, x8, #1566
2bd652b54:     	mov	w9, #4477
2bd652b58:     	stp	x9, x8, [sp, #32]
2bd652b5c:     	adrp	x8, #1323008
2bd652b60:     	add	x8, x8, #2058
2bd652b64:     	stp	x0, x8, [sp, #16]
2bd652b68:     	mov	w8, #3
2bd652b6c:     	str	x8, [sp, #8]
2bd652b70:     	str	x19, [sp]
2bd652b74:     	adrp	x1, #1417216
2bd652b78:     	add	x1, x1, #1977
2bd652b7c:     	b	0x2bd652c24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3558>
2bd652b80:     	ldr	w8, [x19, #792]
2bd652b84:     	cmp	w8, #3
2bd652b88:     	b.ge	0x2bd652c34 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3568>
2bd652b8c:     	ldrb	w8, [x26, #64]
2bd652b90:     	cbnz	w8, 0x2bd652dc0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x36f4>
2bd652b94:     	mov	w0, #16
2bd652b98:     	mov	w1, #5
2bd652b9c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652ba0:     	cbz	w0, 0x2bd652d78 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x36ac>
2bd652ba4:     	mov	w0, #16
2bd652ba8:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652bac:     	mov	x22, x0
2bd652bb0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652bb4:     	mov	x27, x0
2bd652bb8:     	mov	w0, #5
2bd652bbc:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652bc0:     	cbz	w22, 0x2bd652d5c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3690>
2bd652bc4:     	mov	w22, #16
2bd652bc8:     	stp	x22, x0, [sp, #8]
2bd652bcc:     	str	x27, [sp]
2bd652bd0:     	adrp	x0, #1417216
2bd652bd4:     	add	x0, x0, #2644
2bd652bd8:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652bdc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652be0:     	mov	x27, x0
2bd652be4:     	mov	w0, #5
2bd652be8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652bec:     	stp	x22, x0, [sp, #8]
2bd652bf0:     	b	0x2bd652d64 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3698>
2bd652bf4:     	adrp	x8, #1314816
2bd652bf8:     	add	x8, x8, #1566
2bd652bfc:     	mov	w9, #4484
2bd652c00:     	stp	x9, x8, [sp, #32]
2bd652c04:     	adrp	x8, #1323008
2bd652c08:     	add	x8, x8, #2058
2bd652c0c:     	stp	x0, x8, [sp, #16]
2bd652c10:     	mov	w8, #3
2bd652c14:     	str	x8, [sp, #8]
2bd652c18:     	str	x19, [sp]
2bd652c1c:     	adrp	x1, #1417216
2bd652c20:     	add	x1, x1, #2158
2bd652c24:     	mov	w0, #3
2bd652c28:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652c2c:     	mov	w21, #-2002
2bd652c30:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd652c34:     	mov	w0, #30
2bd652c38:     	mov	w1, #4
2bd652c3c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652c40:     	cbz	w0, 0x2bd652d54 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3688>
2bd652c44:     	mov	w0, #30
2bd652c48:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652c4c:     	mov	x21, x0
2bd652c50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652c54:     	mov	x20, x0
2bd652c58:     	mov	w0, #4
2bd652c5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652c60:     	ldr	w8, [x19, #792]
2bd652c64:     	cbz	w21, 0x2bd652d14 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3648>
2bd652c68:     	mov	w21, #2
2bd652c6c:     	stp	x8, x21, [sp, #48]
2bd652c70:     	adrp	x22, #1417216
2bd652c74:     	add	x22, x22, #2499
2bd652c78:     	mov	w23, #4499
2bd652c7c:     	stp	x23, x22, [sp, #32]
2bd652c80:     	adrp	x24, #1323008
2bd652c84:     	add	x24, x24, #2058
2bd652c88:     	stp	x0, x24, [sp, #16]
2bd652c8c:     	mov	w25, #30
2bd652c90:     	adrp	x0, #1417216
2bd652c94:     	add	x0, x0, #2427
2bd652c98:     	stp	x20, x25, [sp]
2bd652c9c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652ca0:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652ca4:     	mov	x20, x0
2bd652ca8:     	mov	w0, #4
2bd652cac:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652cb0:     	ldr	w8, [x19, #792]
2bd652cb4:     	stp	x8, x21, [sp, #48]
2bd652cb8:     	stp	x23, x22, [sp, #32]
2bd652cbc:     	stp	x0, x24, [sp, #16]
2bd652cc0:     	adrp	x1, #1417216
2bd652cc4:     	add	x1, x1, #2573
2bd652cc8:     	str	x25, [sp, #8]
2bd652ccc:     	b	0x2bd652d48 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x367c>
2bd652cd0:     	str	x8, [sp, #48]
2bd652cd4:     	adrp	x8, #1417216
2bd652cd8:     	add	x8, x8, #2325
2bd652cdc:     	mov	w9, #4494
2bd652ce0:     	stp	x9, x8, [sp, #32]
2bd652ce4:     	adrp	x8, #1323008
2bd652ce8:     	add	x8, x8, #2058
2bd652cec:     	stp	x0, x8, [sp, #16]
2bd652cf0:     	mov	w8, #30
2bd652cf4:     	adrp	x1, #1417216
2bd652cf8:     	add	x1, x1, #2365
2bd652cfc:     	str	x8, [sp, #8]
2bd652d00:     	str	x19, [sp]
2bd652d04:     	mov	w0, #3
2bd652d08:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652d0c:     	mov	w21, #-2006
2bd652d10:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd652d14:     	mov	w9, #2
2bd652d18:     	stp	x8, x9, [sp, #48]
2bd652d1c:     	adrp	x8, #1417216
2bd652d20:     	add	x8, x8, #2499
2bd652d24:     	mov	w9, #4499
2bd652d28:     	stp	x9, x8, [sp, #32]
2bd652d2c:     	adrp	x8, #1323008
2bd652d30:     	add	x8, x8, #2058
2bd652d34:     	stp	x0, x8, [sp, #16]
2bd652d38:     	mov	w8, #30
2bd652d3c:     	adrp	x1, #1417216
2bd652d40:     	add	x1, x1, #2573
2bd652d44:     	str	x8, [sp, #8]
2bd652d48:     	str	x20, [sp]
2bd652d4c:     	mov	w0, #3
2bd652d50:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652d54:     	mov	w21, #-2005
2bd652d58:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd652d5c:     	mov	w8, #16
2bd652d60:     	stp	x8, x0, [sp, #8]
2bd652d64:     	str	x27, [sp]
2bd652d68:     	adrp	x1, #1417216
2bd652d6c:     	add	x1, x1, #2740
2bd652d70:     	mov	w0, #3
2bd652d74:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652d78:     	mov	w8, #1
2bd652d7c:     	strb	w8, [x26, #64]
2bd652d80:     	ldr	w9, [x19, #792]
2bd652d84:     	str	w9, [x19, #788]
2bd652d88:     	cmp	w9, #1
2bd652d8c:     	b.lt	0x2bd652dc0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x36f4>
2bd652d90:     	mov	w8, #0
2bd652d94:     	mov	w10, #9348
2bd652d98:     	add	x10, x19, x10
2bd652d9c:     	add	x11, x19, #2904
2bd652da0:     	add	x12, x10, w8, uxtb
2bd652da4:     	strb	w8, [x12]
2bd652da8:     	add	x12, x11, w8, uxtb
2bd652dac:     	strb	w8, [x12]
2bd652db0:     	add	w8, w8, #1
2bd652db4:     	cmp	w9, w8, uxtb
2bd652db8:     	b.hi	0x2bd652da0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x36d4>
2bd652dbc:     	mov	w8, #1
2bd652dc0:     	mov	x22, #0
2bd652dc4:     	add	x26, x19, #2904
2bd652dc8:     	mov	w9, #9348
2bd652dcc:     	add	x9, x19, x9
2bd652dd0:     	mov	w12, #1
2bd652dd4:     	ldr	x28, [sp, #112]
2bd652dd8:     	mov	w11, #0
2bd652ddc:     	mov	x10, x12
2bd652de0:     	ldrb	w12, [x26, x22]
2bd652de4:     	add	x13, x9, w11, uxtb
2bd652de8:     	ldrb	w13, [x13]
2bd652dec:     	cmp	w12, w13
2bd652df0:     	b.eq	0x2bd652e04 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3738>
2bd652df4:     	add	w11, w11, #1
2bd652df8:     	cmp	w8, w11, uxtb
2bd652dfc:     	b.lo	0x2bd6540b0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x49e4>
2bd652e00:     	b	0x2bd652de4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3718>
2bd652e04:     	mov	w12, #0
2bd652e08:     	mov	w22, #1
2bd652e0c:     	mov	x27, x21
2bd652e10:     	tbnz	w10, #0, 0x2bd652dd8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x370c>
2bd652e14:     	ldr	w8, [x24, #1924]
2bd652e18:     	cmp	w8, #1
2bd652e1c:     	b.lt	0x2bd652e38 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x376c>
2bd652e20:     	ldr	w8, [x19, #2588]
2bd652e24:     	cmp	w8, #1
2bd652e28:     	b.lt	0x2bd652e38 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x376c>
2bd652e2c:     	ldr	w9, [x19, #1728]
2bd652e30:     	cmp	w8, w9
2bd652e34:     	b.lt	0x2bd652e60 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3794>
2bd652e38:     	ldr	w8, [x19, #1956]
2bd652e3c:     	cmp	w8, #2
2bd652e40:     	mov	x21, x23
2bd652e44:     	b.le	0x2bd6531e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3b18>
2bd652e48:     	ldr	w8, [x19, #1952]
2bd652e4c:     	cmp	w8, #3
2bd652e50:     	b.lt	0x2bd6531e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3b18>
2bd652e54:     	ldr	w8, [x19, #2588]
2bd652e58:     	cmp	w8, #1
2bd652e5c:     	b.lt	0x2bd652f10 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3844>
2bd652e60:     	ldr	w9, [x19, #1728]
2bd652e64:     	mov	w26, #-1
2bd652e68:     	add	w10, w26, #2
2bd652e6c:     	asr	w10, w9, w10
2bd652e70:     	add	w26, w26, #1
2bd652e74:     	cmp	w10, w8
2bd652e78:     	b.ge	0x2bd652e68 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x379c>
2bd652e7c:     	lsl	w10, w8, w26
2bd652e80:     	add	w28, w26, #1
2bd652e84:     	cmp	w10, w9
2bd652e88:     	b.eq	0x2bd652f48 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x387c>
2bd652e8c:     	mov	w0, #16
2bd652e90:     	mov	w1, #5
2bd652e94:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652e98:     	cbz	w0, 0x2bd652f3c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3870>
2bd652e9c:     	mov	w0, #16
2bd652ea0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652ea4:     	mov	x22, x0
2bd652ea8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652eac:     	mov	x21, x0
2bd652eb0:     	mov	w0, #5
2bd652eb4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652eb8:     	ldr	x8, [x19, #16]
2bd652ebc:     	ldr	w9, [x19, #1728]
2bd652ec0:     	ldr	w10, [x19, #2588]
2bd652ec4:     	cbz	w22, 0x2bd652f18 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x384c>
2bd652ec8:     	stp	x9, x10, [sp, #32]
2bd652ecc:     	stp	x0, x8, [sp, #16]
2bd652ed0:     	mov	w22, #16
2bd652ed4:     	stp	x21, x22, [sp]
2bd652ed8:     	adrp	x0, #1417216
2bd652edc:     	add	x0, x0, #2987
2bd652ee0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652ee4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652ee8:     	mov	x21, x0
2bd652eec:     	mov	w0, #5
2bd652ef0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652ef4:     	ldr	x8, [x19, #16]
2bd652ef8:     	ldr	w9, [x19, #1728]
2bd652efc:     	ldr	w10, [x19, #2588]
2bd652f00:     	stp	x9, x10, [sp, #32]
2bd652f04:     	stp	x0, x8, [sp, #16]
2bd652f08:     	str	x22, [sp, #8]
2bd652f0c:     	b	0x2bd652f28 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x385c>
2bd652f10:     	mov	w28, #1
2bd652f14:     	b	0x2bd652f48 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x387c>
2bd652f18:     	stp	x9, x10, [sp, #32]
2bd652f1c:     	stp	x0, x8, [sp, #16]
2bd652f20:     	mov	w8, #16
2bd652f24:     	str	x8, [sp, #8]
2bd652f28:     	str	x21, [sp]
2bd652f2c:     	adrp	x1, #1417216
2bd652f30:     	add	x1, x1, #3075
2bd652f34:     	mov	w0, #3
2bd652f38:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652f3c:     	ldr	w8, [x19, #1728]
2bd652f40:     	asr	w8, w8, w26
2bd652f44:     	str	w8, [x19, #2588]
2bd652f48:     	ldr	w9, [x19, #1984]
2bd652f4c:     	cmp	w9, #1
2bd652f50:     	b.le	0x2bd65308c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x39c0>
2bd652f54:     	cmp	w8, #0
2bd652f58:     	b.gt	0x2bd652ff0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3924>
2bd652f5c:     	mov	w0, #16
2bd652f60:     	mov	w1, #5
2bd652f64:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd652f68:     	cbz	w0, 0x2bd652fe8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x391c>
2bd652f6c:     	mov	w0, #16
2bd652f70:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd652f74:     	mov	x22, x0
2bd652f78:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652f7c:     	mov	x21, x0
2bd652f80:     	mov	w0, #5
2bd652f84:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652f88:     	ldr	w8, [x19, #1984]
2bd652f8c:     	cbz	w22, 0x2bd652fc8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x38fc>
2bd652f90:     	stp	x0, x8, [sp, #16]
2bd652f94:     	mov	w22, #16
2bd652f98:     	stp	x21, x22, [sp]
2bd652f9c:     	adrp	x0, #1417216
2bd652fa0:     	add	x0, x0, #3162
2bd652fa4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd652fa8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd652fac:     	mov	x21, x0
2bd652fb0:     	mov	w0, #5
2bd652fb4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd652fb8:     	ldr	w8, [x19, #1984]
2bd652fbc:     	stp	x0, x8, [sp, #16]
2bd652fc0:     	str	x22, [sp, #8]
2bd652fc4:     	b	0x2bd652fd4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3908>
2bd652fc8:     	stp	x0, x8, [sp, #16]
2bd652fcc:     	mov	w8, #16
2bd652fd0:     	str	x8, [sp, #8]
2bd652fd4:     	str	x21, [sp]
2bd652fd8:     	adrp	x1, #1417216
2bd652fdc:     	add	x1, x1, #3293
2bd652fe0:     	mov	w0, #3
2bd652fe4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd652fe8:     	mov	w9, #1
2bd652fec:     	str	w9, [x19, #1984]
2bd652ff0:     	cmp	w9, w28
2bd652ff4:     	mov	x9, x28
2bd652ff8:     	b.eq	0x2bd65308c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x39c0>
2bd652ffc:     	mov	w0, #16
2bd653000:     	mov	w1, #5
2bd653004:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653008:     	mov	x9, x28
2bd65300c:     	cbz	w0, 0x2bd65308c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x39c0>
2bd653010:     	mov	w0, #16
2bd653014:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653018:     	mov	x22, x0
2bd65301c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653020:     	mov	x21, x0
2bd653024:     	mov	w0, #5
2bd653028:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65302c:     	cbz	w22, 0x2bd653064 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3998>
2bd653030:     	stp	x0, x28, [sp, #16]
2bd653034:     	mov	w22, #16
2bd653038:     	stp	x21, x22, [sp]
2bd65303c:     	adrp	x0, #1413120
2bd653040:     	add	x0, x0, #3423
2bd653044:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653048:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65304c:     	mov	x21, x0
2bd653050:     	mov	w0, #5
2bd653054:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653058:     	stp	x0, x28, [sp, #16]
2bd65305c:     	str	x22, [sp, #8]
2bd653060:     	b	0x2bd653074 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x39a8>
2bd653064:     	mov	x8, x28
2bd653068:     	stp	x0, x8, [sp, #16]
2bd65306c:     	mov	w8, #16
2bd653070:     	str	x8, [sp, #8]
2bd653074:     	str	x21, [sp]
2bd653078:     	adrp	x1, #1413120
2bd65307c:     	add	x1, x1, #3552
2bd653080:     	mov	w0, #3
2bd653084:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd653088:     	mov	x9, x28
2bd65308c:     	cmp	w9, w28
2bd653090:     	csel	w8, w9, w28, hi
2bd653094:     	str	w8, [x19, #1984]
2bd653098:     	ldr	w9, [x19, #792]
2bd65309c:     	cmp	w9, #2
2bd6530a0:     	b.lt	0x2bd65313c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a70>
2bd6530a4:     	cmp	w8, #2
2bd6530a8:     	b.lt	0x2bd65313c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a70>
2bd6530ac:     	mov	w0, #16
2bd6530b0:     	mov	w1, #5
2bd6530b4:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6530b8:     	cbz	w0, 0x2bd653138 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a6c>
2bd6530bc:     	mov	w0, #16
2bd6530c0:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6530c4:     	mov	x22, x0
2bd6530c8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6530cc:     	mov	x21, x0
2bd6530d0:     	mov	w0, #5
2bd6530d4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6530d8:     	ldr	w8, [x19, #1984]
2bd6530dc:     	cbz	w22, 0x2bd653118 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a4c>
2bd6530e0:     	stp	x0, x8, [sp, #16]
2bd6530e4:     	mov	w22, #16
2bd6530e8:     	stp	x21, x22, [sp]
2bd6530ec:     	adrp	x0, #1413120
2bd6530f0:     	add	x0, x0, #3680
2bd6530f4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6530f8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6530fc:     	mov	x21, x0
2bd653100:     	mov	w0, #5
2bd653104:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653108:     	ldr	w8, [x19, #1984]
2bd65310c:     	stp	x0, x8, [sp, #16]
2bd653110:     	str	x22, [sp, #8]
2bd653114:     	b	0x2bd653124 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a58>
2bd653118:     	stp	x0, x8, [sp, #16]
2bd65311c:     	mov	w8, #16
2bd653120:     	str	x8, [sp, #8]
2bd653124:     	str	x21, [sp]
2bd653128:     	adrp	x1, #1413120
2bd65312c:     	add	x1, x1, #3799
2bd653130:     	mov	w0, #3
2bd653134:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd653138:     	mov	w8, #1
2bd65313c:     	ldr	w9, [x25, #912]
2bd653140:     	ldr	w10, [x25, #916]
2bd653144:     	orr	w9, w10, w9
2bd653148:     	tbnz	w9, #10, 0x2bd653164 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a98>
2bd65314c:     	ldr	w9, [x19, #1936]
2bd653150:     	tbz	w9, #10, 0x2bd653164 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a98>
2bd653154:     	cmp	w8, #3
2bd653158:     	b.lt	0x2bd653164 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3a98>
2bd65315c:     	and	w9, w9, #0xfffffbff
2bd653160:     	str	w9, [x19, #1936]
2bd653164:     	cmp	w8, #4
2bd653168:     	mov	w9, #4
2bd65316c:     	csel	w8, w8, w9, lt
2bd653170:     	str	w8, [x19, #1984]
2bd653174:     	mov	w8, #1
2bd653178:     	strb	w8, [x27]
2bd65317c:     	mov	x21, x23
2bd653180:     	add	x8, x23, #571
2bd653184:     	str	wzr, [x8]
2bd653188:     	ldr	w9, [x19, #1952]
2bd65318c:     	ldr	x28, [sp, #112]
2bd653190:     	cbnz	w9, 0x2bd6531e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3b18>
2bd653194:     	ldr	w9, [x19, #1936]
2bd653198:     	and	w9, w9, #0xfffffbff
2bd65319c:     	str	w9, [x19, #1936]
2bd6531a0:     	ldr	w9, [x19, #88]
2bd6531a4:     	cmp	w9, #2
2bd6531a8:     	b.gt	0x2bd6531c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3af4>
2bd6531ac:     	ldr	w9, [x19, #708]
2bd6531b0:     	cmp	w9, #1
2bd6531b4:     	b.ne	0x2bd6531c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3af4>
2bd6531b8:     	mov	w9, #3
2bd6531bc:     	str	w9, [x8]
2bd6531c0:     	ldr	w8, [x19, #1728]
2bd6531c4:     	ldr	w9, [x19, #2588]
2bd6531c8:     	cmp	w8, w9
2bd6531cc:     	ldr	x28, [sp, #112]
2bd6531d0:     	mov	x21, x23
2bd6531d4:     	b.ne	0x2bd6531e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3b18>
2bd6531d8:     	mov	w8, #1
2bd6531dc:     	str	w8, [x19, #1984]
2bd6531e0:     	str	wzr, [x19, #2588]
2bd6531e4:     	ldr	w8, [x19, #1984]
2bd6531e8:     	cmp	w8, #2
2bd6531ec:     	b.ge	0x2bd6531fc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3b30>
2bd6531f0:     	ldr	w8, [x24, #1940]
2bd6531f4:     	cmp	w8, #2
2bd6531f8:     	b.lt	0x2bd653208 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3b3c>
2bd6531fc:     	sub	w8, w8, #1
2bd653200:     	str	w8, [x19, #14112]
2bd653204:     	str	w8, [x19, #3152]
2bd653208:     	ldr	w0, [x20, #1048]
2bd65320c:     	ldr	w1, [x24, #4072]
2bd653210:     	ldr	w2, [x19, #80]
2bd653214:     	ldr	w3, [x19, #32]
2bd653218:     	ldr	w5, [x19, #14552]
2bd65321c:     	ldr	w6, [x24, #1568]
2bd653220:     	ldr	w7, [x19, #2540]
2bd653224:     	ldr	w8, [x19, #708]
2bd653228:     	ldrsw	x9, [x19, #748]
2bd65322c:     	ldr	w10, [x19, #752]
2bd653230:     	add	w11, w10, #15
2bd653234:     	sbfx	x11, x11, #4, #28
2bd653238:     	ldrsw	x12, [x19, #1728]
2bd65323c:     	lsl	x13, x9, #4
2bd653240:     	add	x13, x13, #240
2bd653244:     	and	x13, x13, #0xffffffffffffff00
2bd653248:     	mul	x12, x13, x12
2bd65324c:     	mul	x11, x12, x11
2bd653250:     	stp	w9, w10, [sp, #16]
2bd653254:     	str	w8, [sp]
2bd653258:     	str	x11, [sp, #8]
2bd65325c:     	mov	w4, #2
2bd653260:     	bl	0x2bd61d1f4 <__Z28AVE_Enc_DecideThroughputModeii12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncType12_E_ChromaFmtiiixii>
2bd653264:     	str	w0, [x19, #2080]
2bd653268:     	ldr	w8, [x19, #88]
2bd65326c:     	cmp	w8, #29
2bd653270:     	b.lt	0x2bd653298 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3bcc>
2bd653274:     	mov	w9, #3
2bd653278:     	str	w9, [x19, #14700]
2bd65327c:     	ldr	w9, [x19, #708]
2bd653280:     	cbz	w9, 0x2bd653584 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3eb8>
2bd653284:     	and	w9, w0, #0xfffffffe
2bd653288:     	cmp	w9, #2
2bd65328c:     	b.ne	0x2bd653298 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3bcc>
2bd653290:     	mov	w9, #1
2bd653294:     	strb	w9, [x27, #7]
2bd653298:     	ldr	w9, [x19, #1960]
2bd65329c:     	cmp	w9, #0
2bd6532a0:     	b.gt	0x2bd6532d0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c04>
2bd6532a4:     	ldr	w9, [x19, #1964]
2bd6532a8:     	cmp	w9, #0
2bd6532ac:     	b.gt	0x2bd6532d0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c04>
2bd6532b0:     	ldr	d0, [x19, #1968]
2bd6532b4:     	fcmp	d0, #0.0
2bd6532b8:     	b.hi	0x2bd6532d0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c04>
2bd6532bc:     	ldr	d0, [x19, #1976]
2bd6532c0:     	fcmp	d0, #0.0
2bd6532c4:     	b.hi	0x2bd6532d0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c04>
2bd6532c8:     	mov	w9, #30
2bd6532cc:     	str	w9, [x19, #1960]
2bd6532d0:     	ldr	w9, [x19, #1984]
2bd6532d4:     	cmp	w9, #1
2bd6532d8:     	b.ne	0x2bd6532e8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c1c>
2bd6532dc:     	strb	w9, [x19, #3156]
2bd6532e0:     	ldur	x10, [x29, #-104]
2bd6532e4:     	strb	w9, [x10]
2bd6532e8:     	ldr	w9, [x19, #1952]
2bd6532ec:     	cbnz	w9, 0x2bd6532fc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c30>
2bd6532f0:     	ldr	w9, [x19, #1936]
2bd6532f4:     	and	w9, w9, #0xfffffbff
2bd6532f8:     	str	w9, [x19, #1936]
2bd6532fc:     	ldr	w9, [x25, #912]
2bd653300:     	ldr	w10, [x25, #916]
2bd653304:     	orr	w9, w10, w9
2bd653308:     	tbnz	w9, #10, 0x2bd653324 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c58>
2bd65330c:     	ldr	w9, [x19, #1936]
2bd653310:     	tbz	w9, #10, 0x2bd653324 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c58>
2bd653314:     	ldrb	w10, [x28, #1]
2bd653318:     	tbz	w10, #2, 0x2bd653324 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c58>
2bd65331c:     	and	w9, w9, #0xfffffbff
2bd653320:     	str	w9, [x19, #1936]
2bd653324:     	ldr	w9, [x20, #1052]
2bd653328:     	cmp	w9, #5
2bd65332c:     	b.hi	0x2bd653340 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c74>
2bd653330:     	mov	w10, #5
2bd653334:     	sub	w9, w10, w9
2bd653338:     	add	x10, x21, #571
2bd65333c:     	str	w9, [x10]
2bd653340:     	cmp	w8, #2
2bd653344:     	b.le	0x2bd653354 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c88>
2bd653348:     	mov	w9, #1
2bd65334c:     	strb	w9, [x19, #2185]
2bd653350:     	b	0x2bd653368 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c9c>
2bd653354:     	ldrb	w9, [x19, #2185]
2bd653358:     	cmp	w9, #1
2bd65335c:     	b.ne	0x2bd653364 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3c98>
2bd653360:     	strb	wzr, [x19, #2185]
2bd653364:     	strb	wzr, [x19, #2184]
2bd653368:     	ldr	w9, [x19, #708]
2bd65336c:     	cmp	w9, #1
2bd653370:     	b.ne	0x2bd653380 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3cb4>
2bd653374:     	ldr	w10, [x19, #704]
2bd653378:     	and	w10, w10, #0xfffffffd
2bd65337c:     	str	w10, [x19, #704]
2bd653380:     	ldr	w11, [x19, #2460]
2bd653384:     	ldr	x10, [x19, #1736]
2bd653388:     	cmp	w11, #1
2bd65338c:     	b.ne	0x2bd65339c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3cd0>
2bd653390:     	tbz	w10, #19, 0x2bd65339c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3cd0>
2bd653394:     	and	x10, x10, #0xfffffffffff7ffff
2bd653398:     	str	x10, [x19, #1736]
2bd65339c:     	tbz	w10, #4, 0x2bd6533b4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3ce8>
2bd6533a0:     	ldr	w11, [x24, #1856]
2bd6533a4:     	str	w11, [x19, #1728]
2bd6533a8:     	ldr	w11, [x19, #1936]
2bd6533ac:     	and	w11, w11, #0xfffffbff
2bd6533b0:     	str	w11, [x19, #1936]
2bd6533b4:     	ldrh	w11, [x19, #732]
2bd6533b8:     	tst	w11, #0x3c0
2bd6533bc:     	b.eq	0x2bd6538a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x41dc>
2bd6533c0:     	ldr	x12, [sp, #112]
2bd6533c4:     	ldr	q0, [x12]
2bd6533c8:     	adrp	x11, #1159168
2bd6533cc:     	ldr	q1, [x11, #4000]
2bd6533d0:     	orr.16b	v0, v0, v1
2bd6533d4:     	str	q0, [x12]
2bd6533d8:     	ldr	w11, [x19, #2076]
2bd6533dc:     	cbnz	w11, 0x2bd6533e8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3d1c>
2bd6533e0:     	mov	w11, #3
2bd6533e4:     	str	w11, [x19, #2076]
2bd6533e8:     	strb	wzr, [x27, #2150]
2bd6533ec:     	strb	wzr, [x21, #665]
2bd6533f0:     	ldr	x11, [x19, #696]
2bd6533f4:     	and	x12, x11, #0xfffffffffffffffd
2bd6533f8:     	str	x12, [x19, #696]
2bd6533fc:     	ldr	w12, [x19, #2236]
2bd653400:     	cmp	w12, #1
2bd653404:     	b.ne	0x2bd653428 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3d5c>
2bd653408:     	adrp	x12, #1150976
2bd65340c:     	ldr	d0, [x12, #3640]
2bd653410:     	str	d0, [x19, #1952]
2bd653414:     	mov	w12, #1
2bd653418:     	str	w12, [x19, #1984]
2bd65341c:     	ldr	w12, [x19, #1936]
2bd653420:     	and	w12, w12, #0xfffffbff
2bd653424:     	str	w12, [x19, #1936]
2bd653428:     	cmp	w8, #28
2bd65342c:     	b.gt	0x2bd6534c4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3df8>
2bd653430:     	cmp	w8, #27
2bd653434:     	b.eq	0x2bd6534c4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3df8>
2bd653438:     	ldr	w12, [x19, #792]
2bd65343c:     	cmp	w12, #2
2bd653440:     	b.lt	0x2bd6534c4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3df8>
2bd653444:     	mov	w0, #3
2bd653448:     	mov	w1, #4
2bd65344c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653450:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd653454:     	mov	w0, #3
2bd653458:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd65345c:     	mov	x20, x0
2bd653460:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653464:     	mov	x19, x0
2bd653468:     	mov	w0, #4
2bd65346c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653470:     	cbz	w20, 0x2bd653704 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4038>
2bd653474:     	adrp	x20, #1310720
2bd653478:     	add	x20, x20, #1566
2bd65347c:     	mov	w21, #4840
2bd653480:     	stp	x21, x20, [sp, #32]
2bd653484:     	adrp	x22, #1318912
2bd653488:     	add	x22, x22, #2058
2bd65348c:     	stp	x0, x22, [sp, #16]
2bd653490:     	mov	w23, #3
2bd653494:     	stp	x19, x23, [sp]
2bd653498:     	adrp	x0, #1413120
2bd65349c:     	add	x0, x0, #3917
2bd6534a0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd6534a4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6534a8:     	mov	x19, x0
2bd6534ac:     	mov	w0, #4
2bd6534b0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6534b4:     	stp	x21, x20, [sp, #32]
2bd6534b8:     	stp	x0, x22, [sp, #16]
2bd6534bc:     	str	x23, [sp, #8]
2bd6534c0:     	b	0x2bd653728 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x405c>
2bd6534c4:     	cmp	w8, #16
2bd6534c8:     	b.lt	0x2bd6534f0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3e24>
2bd6534cc:     	ldr	w12, [x19, #14552]
2bd6534d0:     	cbz	w12, 0x2bd6534f0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3e24>
2bd6534d4:     	mov	x28, x27
2bd6534d8:     	sub	w13, w8, #31
2bd6534dc:     	cmp	w13, #1
2bd6534e0:     	ccmp	w8, #29, #0, hi
2bd6534e4:     	b.hi	0x2bd6535c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3ef4>
2bd6534e8:     	cmp	w12, #2
2bd6534ec:     	b.lt	0x2bd6535c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3ef4>
2bd6534f0:     	mov	w0, #3
2bd6534f4:     	mov	w1, #4
2bd6534f8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6534fc:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd653500:     	mov	w0, #3
2bd653504:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653508:     	mov	x21, x0
2bd65350c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653510:     	mov	x20, x0
2bd653514:     	mov	w0, #4
2bd653518:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65351c:     	ldr	w8, [x19, #14552]
2bd653520:     	cbz	w21, 0x2bd6536ac <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3fe0>
2bd653524:     	adrp	x21, #1310720
2bd653528:     	add	x21, x21, #1566
2bd65352c:     	mov	w22, #4853
2bd653530:     	stp	x21, x8, [sp, #40]
2bd653534:     	adrp	x23, #1318912
2bd653538:     	add	x23, x23, #2058
2bd65353c:     	stp	x23, x22, [sp, #24]
2bd653540:     	str	x0, [sp, #16]
2bd653544:     	mov	w24, #3
2bd653548:     	adrp	x0, #1327104
2bd65354c:     	add	x0, x0, #1211
2bd653550:     	stp	x20, x24, [sp]
2bd653554:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653558:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65355c:     	mov	x20, x0
2bd653560:     	mov	w0, #4
2bd653564:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653568:     	ldr	w8, [x19, #14552]
2bd65356c:     	stp	x21, x8, [sp, #40]
2bd653570:     	stp	x23, x22, [sp, #24]
2bd653574:     	str	x0, [sp, #16]
2bd653578:     	adrp	x1, #1327104
2bd65357c:     	add	x1, x1, #1336
2bd653580:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd653584:     	ldr	w9, [x24, #1568]
2bd653588:     	cmp	w9, #1
2bd65358c:     	b.lt	0x2bd653284 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3bb8>
2bd653590:     	ldr	w9, [x24, #1884]
2bd653594:     	cmp	w9, #0
2bd653598:     	b.gt	0x2bd653284 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3bb8>
2bd65359c:     	ldr	x9, [x19, #1704]
2bd6535a0:     	orr	x9, x9, #0x10
2bd6535a4:     	str	x9, [x19, #1704]
2bd6535a8:     	str	wzr, [x19, #1952]
2bd6535ac:     	ldr	w9, [x19, #1936]
2bd6535b0:     	mov	w10, #-1281
2bd6535b4:     	and	w9, w9, w10
2bd6535b8:     	str	w9, [x19, #1936]
2bd6535bc:     	b	0x2bd653284 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x3bb8>
2bd6535c0:     	cmp	w8, #29
2bd6535c4:     	b.lt	0x2bd6536dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4010>
2bd6535c8:     	cmp	w9, #1
2bd6535cc:     	b.lt	0x2bd653780 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40b4>
2bd6535d0:     	tbnz	w10, #4, 0x2bd653780 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40b4>
2bd6535d4:     	ldrsw	x8, [x19, #748]
2bd6535d8:     	ldr	w9, [x19, #752]
2bd6535dc:     	add	w9, w9, #15
2bd6535e0:     	sbfx	x9, x9, #4, #28
2bd6535e4:     	ldrsw	x10, [x19, #1728]
2bd6535e8:     	lsl	x8, x8, #4
2bd6535ec:     	add	x8, x8, #240
2bd6535f0:     	and	x8, x8, #0xffffffffffffff00
2bd6535f4:     	mul	x8, x8, x10
2bd6535f8:     	mul	x8, x8, x9
2bd6535fc:     	mov	w9, #45057
2bd653600:     	movk	w9, #4429, lsl #16
2bd653604:     	cmp	x8, x9
2bd653608:     	b.lt	0x2bd653780 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40b4>
2bd65360c:     	mov	w0, #16
2bd653610:     	mov	w1, #5
2bd653614:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653618:     	cbz	w0, 0x2bd65376c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40a0>
2bd65361c:     	mov	w0, #16
2bd653620:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653624:     	mov	x22, x0
2bd653628:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65362c:     	mov	x21, x0
2bd653630:     	mov	w0, #5
2bd653634:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653638:     	ldr	w8, [x19, #748]
2bd65363c:     	ldr	w9, [x19, #752]
2bd653640:     	ldr	w10, [x19, #1728]
2bd653644:     	cbz	w22, 0x2bd653738 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x406c>
2bd653648:     	stp	x9, x10, [sp, #48]
2bd65364c:     	mov	w22, #4870
2bd653650:     	stp	x22, x8, [sp, #32]
2bd653654:     	adrp	x23, #1318912
2bd653658:     	add	x23, x23, #2058
2bd65365c:     	stp	x0, x23, [sp, #16]
2bd653660:     	mov	w26, #16
2bd653664:     	adrp	x0, #1413120
2bd653668:     	add	x0, x0, #4052
2bd65366c:     	stp	x21, x26, [sp]
2bd653670:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653674:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653678:     	mov	x21, x0
2bd65367c:     	mov	w0, #5
2bd653680:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653684:     	ldr	w8, [x19, #748]
2bd653688:     	ldr	w9, [x19, #752]
2bd65368c:     	ldr	w10, [x19, #1728]
2bd653690:     	stp	x9, x10, [sp, #48]
2bd653694:     	stp	x22, x8, [sp, #32]
2bd653698:     	stp	x0, x23, [sp, #16]
2bd65369c:     	adrp	x1, #1417216
2bd6536a0:     	add	x1, x1, #74
2bd6536a4:     	str	x26, [sp, #8]
2bd6536a8:     	b	0x2bd653760 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4094>
2bd6536ac:     	str	x8, [sp, #48]
2bd6536b0:     	adrp	x8, #1310720
2bd6536b4:     	add	x8, x8, #1566
2bd6536b8:     	mov	w9, #4853
2bd6536bc:     	stp	x9, x8, [sp, #32]
2bd6536c0:     	adrp	x8, #1318912
2bd6536c4:     	add	x8, x8, #2058
2bd6536c8:     	stp	x0, x8, [sp, #16]
2bd6536cc:     	mov	w8, #3
2bd6536d0:     	adrp	x1, #1327104
2bd6536d4:     	add	x1, x1, #1336
2bd6536d8:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd6536dc:     	ldr	w9, [x19, #2908]
2bd6536e0:     	cmn	w9, #1
2bd6536e4:     	csinc	w9, w9, wzr, gt
2bd6536e8:     	str	w9, [x19, #2112]
2bd6536ec:     	cmp	w8, #27
2bd6536f0:     	b.eq	0x2bd6537dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4110>
2bd6536f4:     	mov	x8, #-67
2bd6536f8:     	and	x8, x11, x8
2bd6536fc:     	str	x8, [x19, #696]
2bd653700:     	b	0x2bd6537dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4110>
2bd653704:     	adrp	x8, #1310720
2bd653708:     	add	x8, x8, #1566
2bd65370c:     	mov	w9, #4840
2bd653710:     	stp	x9, x8, [sp, #32]
2bd653714:     	adrp	x8, #1318912
2bd653718:     	add	x8, x8, #2058
2bd65371c:     	stp	x0, x8, [sp, #16]
2bd653720:     	mov	w8, #3
2bd653724:     	str	x8, [sp, #8]
2bd653728:     	str	x19, [sp]
2bd65372c:     	adrp	x1, #1413120
2bd653730:     	add	x1, x1, #3985
2bd653734:     	b	0x2bd651620 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f54>
2bd653738:     	stp	x9, x10, [sp, #48]
2bd65373c:     	mov	w9, #4870
2bd653740:     	stp	x9, x8, [sp, #32]
2bd653744:     	adrp	x8, #1318912
2bd653748:     	add	x8, x8, #2058
2bd65374c:     	stp	x0, x8, [sp, #16]
2bd653750:     	mov	w8, #16
2bd653754:     	adrp	x1, #1417216
2bd653758:     	add	x1, x1, #74
2bd65375c:     	str	x8, [sp, #8]
2bd653760:     	str	x21, [sp]
2bd653764:     	mov	w0, #3
2bd653768:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65376c:     	str	wzr, [x19, #1952]
2bd653770:     	ldr	w8, [x19, #1936]
2bd653774:     	mov	w9, #-1281
2bd653778:     	and	w8, w8, w9
2bd65377c:     	str	w8, [x19, #1936]
2bd653780:     	ldr	w9, [x19, #2908]
2bd653784:     	tbz	w9, #31, 0x2bd6537ac <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40e0>
2bd653788:     	ldr	w8, [x19, #2460]
2bd65378c:     	cmp	w8, #2
2bd653790:     	b.ne	0x2bd6537a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40dc>
2bd653794:     	ldr	w8, [x19, #708]
2bd653798:     	cmp	w8, #0
2bd65379c:     	b.le	0x2bd6537a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40dc>
2bd6537a0:     	mov	w9, #0
2bd6537a4:     	b	0x2bd6537ac <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x40e0>
2bd6537a8:     	mov	w9, #1
2bd6537ac:     	str	w9, [x19, #2112]
2bd6537b0:     	ldr	w8, [x19, #2116]
2bd6537b4:     	cmn	w8, #1
2bd6537b8:     	b.ne	0x2bd6537dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4110>
2bd6537bc:     	ldr	w8, [x19, #2460]
2bd6537c0:     	cmp	w8, #2
2bd6537c4:     	b.ne	0x2bd6537dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4110>
2bd6537c8:     	ldr	w8, [x19, #708]
2bd6537cc:     	cmp	w8, #1
2bd6537d0:     	b.lt	0x2bd6537dc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4110>
2bd6537d4:     	mov	w8, #5
2bd6537d8:     	str	w8, [x19, #2116]
2bd6537dc:     	ldr	w8, [x19, #2116]
2bd6537e0:     	cmp	w8, #1
2bd6537e4:     	mov	x27, x28
2bd6537e8:     	b.lt	0x2bd6538a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x41dc>
2bd6537ec:     	cmp	w9, #1
2bd6537f0:     	b.ne	0x2bd6538a8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x41dc>
2bd6537f4:     	mov	w0, #16
2bd6537f8:     	mov	w1, #5
2bd6537fc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653800:     	cbz	w0, 0x2bd65389c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x41d0>
2bd653804:     	mov	w0, #16
2bd653808:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd65380c:     	mov	x22, x0
2bd653810:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653814:     	mov	x21, x0
2bd653818:     	mov	w0, #5
2bd65381c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653820:     	ldr	x8, [x19, #16]
2bd653824:     	ldr	w9, [x19, #2112]
2bd653828:     	ldr	w10, [x19, #2116]
2bd65382c:     	cbz	w22, 0x2bd653878 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x41ac>
2bd653830:     	stp	x9, x10, [sp, #32]
2bd653834:     	stp	x0, x8, [sp, #16]
2bd653838:     	mov	w22, #16
2bd65383c:     	stp	x21, x22, [sp]
2bd653840:     	adrp	x0, #1327104
2bd653844:     	add	x0, x0, #1413
2bd653848:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65384c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653850:     	mov	x21, x0
2bd653854:     	mov	w0, #5
2bd653858:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65385c:     	ldr	x8, [x19, #16]
2bd653860:     	ldr	w9, [x19, #2112]
2bd653864:     	ldr	w10, [x19, #2116]
2bd653868:     	stp	x9, x10, [sp, #32]
2bd65386c:     	stp	x0, x8, [sp, #16]
2bd653870:     	str	x22, [sp, #8]
2bd653874:     	b	0x2bd653888 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x41bc>
2bd653878:     	stp	x9, x10, [sp, #32]
2bd65387c:     	stp	x0, x8, [sp, #16]
2bd653880:     	mov	w8, #16
2bd653884:     	str	x8, [sp, #8]
2bd653888:     	str	x21, [sp]
2bd65388c:     	adrp	x1, #1327104
2bd653890:     	add	x1, x1, #1499
2bd653894:     	mov	w0, #3
2bd653898:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd65389c:     	mov	w8, #-1
2bd6538a0:     	str	w8, [x19, #2116]
2bd6538a4:     	mov	x27, x28
2bd6538a8:     	ldr	x23, [sp, #112]
2bd6538ac:     	ldrb	w8, [x23, #1]
2bd6538b0:     	tbz	w8, #2, 0x2bd6538cc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4200>
2bd6538b4:     	ldr	w8, [x19, #88]
2bd6538b8:     	cmp	w8, #8
2bd6538bc:     	b.lt	0x2bd6538cc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4200>
2bd6538c0:     	ldr	x8, [x19, #696]
2bd6538c4:     	and	x8, x8, #0xfffffffffffffffd
2bd6538c8:     	str	x8, [x19, #696]
2bd6538cc:     	ldr	w0, [x25, #1088]
2bd6538d0:     	ldr	w1, [x19, #80]
2bd6538d4:     	ldr	w2, [x19, #32]
2bd6538d8:     	ldr	w4, [x19, #2168]
2bd6538dc:     	ldr	w8, [x19, #732]
2bd6538e0:     	tst	w8, #0x3c0
2bd6538e4:     	cset	w5, ne
2bd6538e8:     	ldr	w8, [x19, #2112]
2bd6538ec:     	ldrsw	x9, [x19, #748]
2bd6538f0:     	ldr	w10, [x19, #752]
2bd6538f4:     	add	w10, w10, #15
2bd6538f8:     	sbfx	x10, x10, #4, #28
2bd6538fc:     	ldrsw	x11, [x19, #1728]
2bd653900:     	lsl	x9, x9, #4
2bd653904:     	add	x9, x9, #240
2bd653908:     	and	x9, x9, #0xffffffffffffff00
2bd65390c:     	mul	x9, x9, x11
2bd653910:     	mul	x9, x9, x10
2bd653914:     	str	x9, [sp]
2bd653918:     	add	w7, w8, #1
2bd65391c:     	mov	w3, #2
2bd653920:     	mov	x6, x4
2bd653924:     	bl	0x2bd74e65c <__Z28AVE_Enc_DecideConcurrentModei12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncType12_E_ChromaFmtiS2_ix>
2bd653928:     	str	w0, [x19, #2088]
2bd65392c:     	cmp	w0, #1
2bd653930:     	b.ne	0x2bd6539e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4318>
2bd653934:     	ldr	w8, [x19, #1952]
2bd653938:     	cmp	w8, #1
2bd65393c:     	b.lt	0x2bd6539e4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4318>
2bd653940:     	mov	w0, #16
2bd653944:     	mov	w1, #5
2bd653948:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd65394c:     	cbz	w0, 0x2bd6539cc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4300>
2bd653950:     	mov	w0, #16
2bd653954:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653958:     	mov	x22, x0
2bd65395c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653960:     	mov	x21, x0
2bd653964:     	mov	w0, #5
2bd653968:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65396c:     	ldr	w8, [x19, #1952]
2bd653970:     	cbz	w22, 0x2bd6539ac <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x42e0>
2bd653974:     	stp	x0, x8, [sp, #16]
2bd653978:     	mov	w22, #16
2bd65397c:     	stp	x21, x22, [sp]
2bd653980:     	adrp	x0, #1417216
2bd653984:     	add	x0, x0, #191
2bd653988:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd65398c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653990:     	mov	x21, x0
2bd653994:     	mov	w0, #5
2bd653998:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd65399c:     	ldr	w8, [x19, #1952]
2bd6539a0:     	stp	x0, x8, [sp, #16]
2bd6539a4:     	str	x22, [sp, #8]
2bd6539a8:     	b	0x2bd6539b8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x42ec>
2bd6539ac:     	stp	x0, x8, [sp, #16]
2bd6539b0:     	mov	w8, #16
2bd6539b4:     	str	x8, [sp, #8]
2bd6539b8:     	str	x21, [sp]
2bd6539bc:     	adrp	x1, #1417216
2bd6539c0:     	add	x1, x1, #273
2bd6539c4:     	mov	w0, #3
2bd6539c8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6539cc:     	str	wzr, [x19, #1952]
2bd6539d0:     	ldr	w8, [x19, #1936]
2bd6539d4:     	mov	w9, #-1281
2bd6539d8:     	and	w8, w8, w9
2bd6539dc:     	str	w8, [x19, #1936]
2bd6539e0:     	ldr	x23, [sp, #112]
2bd6539e4:     	ldrh	w8, [x19, #732]
2bd6539e8:     	tst	w8, #0x3c0
2bd6539ec:     	b.eq	0x2bd653ac0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x43f4>
2bd6539f0:     	ldr	w8, [x19, #1728]
2bd6539f4:     	cmp	w8, #1
2bd6539f8:     	mov	w9, #30
2bd6539fc:     	csel	w21, w9, w8, lt
2bd653a00:     	ldrsw	x22, [x19, #752]
2bd653a04:     	ldr	w26, [x19, #748]
2bd653a08:     	ldr	w8, [x19, #2088]
2bd653a0c:     	cbz	w8, 0x2bd653a58 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x438c>
2bd653a10:     	cmp	w8, #2
2bd653a14:     	b.eq	0x2bd653a30 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4364>
2bd653a18:     	cmp	w8, #1
2bd653a1c:     	b.ne	0x2bd653a7c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x43b0>
2bd653a20:     	str	w8, [x19, #2068]
2bd653a24:     	mov	w8, #20480
2bd653a28:     	movk	w8, #15820, lsl #16
2bd653a2c:     	b	0x2bd653a80 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x43b4>
2bd653a30:     	ldr	w0, [x25, #1088]
2bd653a34:     	ldr	w1, [x19, #80]
2bd653a38:     	ldr	w2, [x19, #2168]
2bd653a3c:     	ldr	w8, [x19, #2112]
2bd653a40:     	add	w3, w8, #1
2bd653a44:     	bl	0x2bd7682b4 <__Z29AVE_MCTF_DecideConcurrentModei12_E_AVE_DevID12_E_ChromaFmti>
2bd653a48:     	str	w0, [x19, #2068]
2bd653a4c:     	mov	w8, #40960
2bd653a50:     	movk	w8, #11390, lsl #16
2bd653a54:     	b	0x2bd653a80 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x43b4>
2bd653a58:     	ldr	w8, [x19, #88]
2bd653a5c:     	str	wzr, [x19, #2068]
2bd653a60:     	cmp	w8, #28
2bd653a64:     	mov	w8, #49152
2bd653a68:     	movk	w8, #7593, lsl #16
2bd653a6c:     	mov	w9, #36864
2bd653a70:     	movk	w9, #8226, lsl #16
2bd653a74:     	csel	x8, x9, x8, gt
2bd653a78:     	b	0x2bd653a80 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x43b4>
2bd653a7c:     	mov	x8, #0
2bd653a80:     	ldrb	w9, [x19, #1736]
2bd653a84:     	ldr	x23, [sp, #112]
2bd653a88:     	tbnz	w9, #4, 0x2bd653ac4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x43f8>
2bd653a8c:     	add	x9, x22, #15
2bd653a90:     	add	w10, w26, #15
2bd653a94:     	lsr	x9, x9, #4
2bd653a98:     	sbfx	x10, x10, #4, #28
2bd653a9c:     	mul	x9, x21, x9
2bd653aa0:     	mul	x9, x9, x10
2bd653aa4:     	lsl	x9, x9, #8
2bd653aa8:     	cmp	x9, x8
2bd653aac:     	b.lt	0x2bd653ac4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x43f8>
2bd653ab0:     	ldr	w8, [x19, #732]
2bd653ab4:     	and	w8, w8, #0xfffffc3f
2bd653ab8:     	str	w8, [x19, #732]
2bd653abc:     	strb	wzr, [x19, #2906]
2bd653ac0:     	str	wzr, [x19, #2068]
2bd653ac4:     	ldr	x8, [x19, #696]
2bd653ac8:     	ldr	w9, [x19, #1936]
2bd653acc:     	and	w9, w9, #0xfffeffff
2bd653ad0:     	tst	x8, #0x2
2bd653ad4:     	mov	w10, #65536
2bd653ad8:     	csel	w10, wzr, w10, ne
2bd653adc:     	orr	w9, w9, w10
2bd653ae0:     	str	w9, [x19, #1936]
2bd653ae4:     	ldrb	w9, [x19, #1992]
2bd653ae8:     	tbz	w9, #0, 0x2bd653bc0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x44f4>
2bd653aec:     	tbnz	w8, #1, 0x2bd653b24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4458>
2bd653af0:     	ldr	w8, [x19, #2604]
2bd653af4:     	cmp	w8, #0
2bd653af8:     	b.gt	0x2bd653b24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4458>
2bd653afc:     	ldr	w8, [x19, #792]
2bd653b00:     	cmp	w8, #1
2bd653b04:     	b.gt	0x2bd653b24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4458>
2bd653b08:     	ldrb	w8, [x23, #1]
2bd653b0c:     	tbnz	w8, #2, 0x2bd653b24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4458>
2bd653b10:     	ldur	x8, [x24, #28]
2bd653b14:     	cbnz	x8, 0x2bd653b24 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4458>
2bd653b18:     	ldr	w8, [x19, #2080]
2bd653b1c:     	cmp	w8, #5
2bd653b20:     	b.lt	0x2bd653bc0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x44f4>
2bd653b24:     	mov	w8, #37156
2bd653b28:     	add	x26, x19, x8
2bd653b2c:     	mov	w0, #16
2bd653b30:     	mov	w1, #5
2bd653b34:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653b38:     	cbz	w0, 0x2bd653ba8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x44dc>
2bd653b3c:     	mov	w0, #16
2bd653b40:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653b44:     	mov	x22, x0
2bd653b48:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653b4c:     	mov	x21, x0
2bd653b50:     	mov	w0, #5
2bd653b54:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653b58:     	cbz	w22, 0x2bd653b8c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x44c0>
2bd653b5c:     	mov	w22, #16
2bd653b60:     	stp	x22, x0, [sp, #8]
2bd653b64:     	str	x21, [sp]
2bd653b68:     	adrp	x0, #1417216
2bd653b6c:     	add	x0, x0, #354
2bd653b70:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653b74:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653b78:     	mov	x21, x0
2bd653b7c:     	mov	w0, #5
2bd653b80:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653b84:     	stp	x22, x0, [sp, #8]
2bd653b88:     	b	0x2bd653b94 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x44c8>
2bd653b8c:     	mov	w8, #16
2bd653b90:     	stp	x8, x0, [sp, #8]
2bd653b94:     	str	x21, [sp]
2bd653b98:     	adrp	x1, #1417216
2bd653b9c:     	add	x1, x1, #413
2bd653ba0:     	mov	w0, #3
2bd653ba4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd653ba8:     	str	wzr, [x19, #2180]
2bd653bac:     	ldr	w8, [x19, #1992]
2bd653bb0:     	and	w8, w8, #0xfffffffe
2bd653bb4:     	str	w8, [x19, #1992]
2bd653bb8:     	sturh	wzr, [x27, #79]
2bd653bbc:     	strb	wzr, [x26]
2bd653bc0:     	ldr	w9, [x19, #88]
2bd653bc4:     	cmp	w9, #8
2bd653bc8:     	b.ge	0x2bd653bd4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4508>
2bd653bcc:     	mov	w8, #5
2bd653bd0:     	b	0x2bd653c0c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4540>
2bd653bd4:     	mov	w8, #2
2bd653bd8:     	cmp	w9, #31
2bd653bdc:     	b.hi	0x2bd653c0c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4540>
2bd653be0:     	mov	w10, #1
2bd653be4:     	lsl	w9, w10, w9
2bd653be8:     	mov	w10, #2048
2bd653bec:     	movk	w10, #42049, lsl #16
2bd653bf0:     	tst	w9, w10
2bd653bf4:     	b.eq	0x2bd653c0c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4540>
2bd653bf8:     	ldr	w8, [x19, #2540]
2bd653bfc:     	cmp	w8, #0
2bd653c00:     	mov	w8, #2
2bd653c04:     	mov	w9, #5
2bd653c08:     	csel	w8, w9, w8, eq
2bd653c0c:     	strb	w8, [x19, #2240]
2bd653c10:     	ldr	w8, [x19, #2036]
2bd653c14:     	cbz	w8, 0x2bd653c30 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4564>
2bd653c18:     	ldrb	w9, [x19, #2506]
2bd653c1c:     	mvn	w9, w9
2bd653c20:     	orr	w8, w9, w8, lsr #16
2bd653c24:     	and	w8, w8, #0x1
2bd653c28:     	strb	w8, [x27, #8]
2bd653c2c:     	b	0x2bd653c34 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4568>
2bd653c30:     	strb	wzr, [x27, #8]
2bd653c34:     	ldr	w8, [x19, #2080]
2bd653c38:     	cmp	w8, #2
2bd653c3c:     	b.ne	0x2bd653c48 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x457c>
2bd653c40:     	mov	w8, #1
2bd653c44:     	strb	w8, [x27, #8]
2bd653c48:     	ldr	w8, [x19, #732]
2bd653c4c:     	orr	w8, w8, #0x3e
2bd653c50:     	str	w8, [x19, #732]
2bd653c54:     	ldr	w9, [x19, #2076]
2bd653c58:     	cbnz	w9, 0x2bd653c64 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4598>
2bd653c5c:     	and	w8, w8, #0xfffffff7
2bd653c60:     	str	w8, [x19, #732]
2bd653c64:     	ldr	x8, [x25, #1008]
2bd653c68:     	ldr	x9, [x19, #1712]
2bd653c6c:     	bic	x8, x9, x8
2bd653c70:     	ldr	x9, [x20, #1008]
2bd653c74:     	orr	x8, x9, x8
2bd653c78:     	ldr	x9, [x20, #1016]
2bd653c7c:     	bic	x8, x8, x9
2bd653c80:     	str	x8, [x19, #1712]
2bd653c84:     	ldr	w0, [x19, #1760]
2bd653c88:     	ldr	w8, [x19, #14596]
2bd653c8c:     	add	w1, w8, #8
2bd653c90:     	bl	0x2bd61d544 <__Z11AVE_CheckQPii>
2bd653c94:     	cbz	w0, 0x2bd653d2c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4660>
2bd653c98:     	mov	w0, #3
2bd653c9c:     	mov	w1, #4
2bd653ca0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653ca4:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd653ca8:     	mov	w0, #3
2bd653cac:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653cb0:     	mov	x21, x0
2bd653cb4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653cb8:     	mov	x20, x0
2bd653cbc:     	mov	w0, #4
2bd653cc0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653cc4:     	ldr	w8, [x19, #1760]
2bd653cc8:     	cbz	w21, 0x2bd653dd4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4708>
2bd653ccc:     	adrp	x21, #1310720
2bd653cd0:     	add	x21, x21, #1566
2bd653cd4:     	mov	w22, #5093
2bd653cd8:     	stp	x21, x8, [sp, #40]
2bd653cdc:     	adrp	x23, #1318912
2bd653ce0:     	add	x23, x23, #2058
2bd653ce4:     	stp	x23, x22, [sp, #24]
2bd653ce8:     	str	x0, [sp, #16]
2bd653cec:     	mov	w24, #3
2bd653cf0:     	adrp	x0, #1327104
2bd653cf4:     	add	x0, x0, #1721
2bd653cf8:     	stp	x20, x24, [sp]
2bd653cfc:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653d00:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653d04:     	mov	x20, x0
2bd653d08:     	mov	w0, #4
2bd653d0c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653d10:     	ldr	w8, [x19, #1760]
2bd653d14:     	stp	x21, x8, [sp, #40]
2bd653d18:     	stp	x23, x22, [sp, #24]
2bd653d1c:     	str	x0, [sp, #16]
2bd653d20:     	adrp	x1, #1327104
2bd653d24:     	add	x1, x1, #1776
2bd653d28:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd653d2c:     	ldr	w0, [x19, #1764]
2bd653d30:     	ldr	w8, [x19, #14596]
2bd653d34:     	add	w1, w8, #8
2bd653d38:     	bl	0x2bd61d544 <__Z11AVE_CheckQPii>
2bd653d3c:     	cbz	w0, 0x2bd653e04 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4738>
2bd653d40:     	mov	w0, #3
2bd653d44:     	mov	w1, #4
2bd653d48:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653d4c:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd653d50:     	mov	w0, #3
2bd653d54:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653d58:     	mov	x21, x0
2bd653d5c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653d60:     	mov	x20, x0
2bd653d64:     	mov	w0, #4
2bd653d68:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653d6c:     	ldr	w8, [x19, #1764]
2bd653d70:     	cbz	w21, 0x2bd653eac <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x47e0>
2bd653d74:     	adrp	x21, #1310720
2bd653d78:     	add	x21, x21, #1566
2bd653d7c:     	mov	w22, #5098
2bd653d80:     	stp	x21, x8, [sp, #40]
2bd653d84:     	adrp	x23, #1318912
2bd653d88:     	add	x23, x23, #2058
2bd653d8c:     	stp	x23, x22, [sp, #24]
2bd653d90:     	str	x0, [sp, #16]
2bd653d94:     	mov	w24, #3
2bd653d98:     	adrp	x0, #1327104
2bd653d9c:     	add	x0, x0, #1830
2bd653da0:     	stp	x20, x24, [sp]
2bd653da4:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653da8:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653dac:     	mov	x20, x0
2bd653db0:     	mov	w0, #4
2bd653db4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653db8:     	ldr	w8, [x19, #1764]
2bd653dbc:     	stp	x21, x8, [sp, #40]
2bd653dc0:     	stp	x23, x22, [sp, #24]
2bd653dc4:     	str	x0, [sp, #16]
2bd653dc8:     	adrp	x1, #1327104
2bd653dcc:     	add	x1, x1, #1885
2bd653dd0:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd653dd4:     	str	x8, [sp, #48]
2bd653dd8:     	adrp	x8, #1310720
2bd653ddc:     	add	x8, x8, #1566
2bd653de0:     	mov	w9, #5093
2bd653de4:     	stp	x9, x8, [sp, #32]
2bd653de8:     	adrp	x8, #1318912
2bd653dec:     	add	x8, x8, #2058
2bd653df0:     	stp	x0, x8, [sp, #16]
2bd653df4:     	mov	w8, #3
2bd653df8:     	adrp	x1, #1327104
2bd653dfc:     	add	x1, x1, #1776
2bd653e00:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd653e04:     	ldr	w0, [x19, #1768]
2bd653e08:     	ldr	w8, [x19, #14596]
2bd653e0c:     	add	w1, w8, #8
2bd653e10:     	bl	0x2bd61d544 <__Z11AVE_CheckQPii>
2bd653e14:     	cbz	w0, 0x2bd653edc <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4810>
2bd653e18:     	mov	w0, #3
2bd653e1c:     	mov	w1, #4
2bd653e20:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653e24:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd653e28:     	mov	w0, #3
2bd653e2c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653e30:     	mov	x21, x0
2bd653e34:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653e38:     	mov	x20, x0
2bd653e3c:     	mov	w0, #4
2bd653e40:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653e44:     	ldr	w8, [x19, #1768]
2bd653e48:     	cbz	w21, 0x2bd653fc4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x48f8>
2bd653e4c:     	adrp	x21, #1310720
2bd653e50:     	add	x21, x21, #1566
2bd653e54:     	mov	w22, #5103
2bd653e58:     	stp	x21, x8, [sp, #40]
2bd653e5c:     	adrp	x23, #1318912
2bd653e60:     	add	x23, x23, #2058
2bd653e64:     	stp	x23, x22, [sp, #24]
2bd653e68:     	str	x0, [sp, #16]
2bd653e6c:     	mov	w24, #3
2bd653e70:     	adrp	x0, #1327104
2bd653e74:     	add	x0, x0, #1939
2bd653e78:     	stp	x20, x24, [sp]
2bd653e7c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653e80:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653e84:     	mov	x20, x0
2bd653e88:     	mov	w0, #4
2bd653e8c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653e90:     	ldr	w8, [x19, #1768]
2bd653e94:     	stp	x21, x8, [sp, #40]
2bd653e98:     	stp	x23, x22, [sp, #24]
2bd653e9c:     	str	x0, [sp, #16]
2bd653ea0:     	adrp	x1, #1327104
2bd653ea4:     	add	x1, x1, #1994
2bd653ea8:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd653eac:     	str	x8, [sp, #48]
2bd653eb0:     	adrp	x8, #1310720
2bd653eb4:     	add	x8, x8, #1566
2bd653eb8:     	mov	w9, #5098
2bd653ebc:     	stp	x9, x8, [sp, #32]
2bd653ec0:     	adrp	x8, #1318912
2bd653ec4:     	add	x8, x8, #2058
2bd653ec8:     	stp	x0, x8, [sp, #16]
2bd653ecc:     	mov	w8, #3
2bd653ed0:     	adrp	x1, #1327104
2bd653ed4:     	add	x1, x1, #1885
2bd653ed8:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd653edc:     	ldr	w0, [x19, #80]
2bd653ee0:     	ldr	w3, [x19, #748]
2bd653ee4:     	ldr	w4, [x19, #752]
2bd653ee8:     	ldr	w8, [x19, #1960]
2bd653eec:     	cmp	w8, #1
2bd653ef0:     	b.ne	0x2bd653f04 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4838>
2bd653ef4:     	ldr	w8, [x19, #788]
2bd653ef8:     	cmp	w8, #1
2bd653efc:     	cset	w5, ne
2bd653f00:     	b	0x2bd653f08 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x483c>
2bd653f04:     	mov	w5, #1
2bd653f08:     	mov	w1, #1
2bd653f0c:     	mov	w2, #2
2bd653f10:     	bl	0x2bd61d5d8 <__Z23AVE_Enc_CheckResolution12_E_AVE_DevID17_E_AVE_ClientType14_E_AVE_EncTypeiii>
2bd653f14:     	cbz	w0, 0x2bd653ff4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4928>
2bd653f18:     	mov	w0, #3
2bd653f1c:     	mov	w1, #4
2bd653f20:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd653f24:     	cbz	w0, 0x2bd651628 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f5c>
2bd653f28:     	mov	w0, #3
2bd653f2c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd653f30:     	mov	x21, x0
2bd653f34:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653f38:     	mov	x20, x0
2bd653f3c:     	mov	w0, #4
2bd653f40:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653f44:     	ldr	w8, [x19, #748]
2bd653f48:     	ldr	w9, [x19, #752]
2bd653f4c:     	ldr	w10, [x19, #1960]
2bd653f50:     	cbz	w21, 0x2bd65407c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x49b0>
2bd653f54:     	stp	x9, x10, [sp, #56]
2bd653f58:     	adrp	x21, #1310720
2bd653f5c:     	add	x21, x21, #1566
2bd653f60:     	mov	w22, #5116
2bd653f64:     	stp	x21, x8, [sp, #40]
2bd653f68:     	adrp	x23, #1318912
2bd653f6c:     	add	x23, x23, #2058
2bd653f70:     	stp	x23, x22, [sp, #24]
2bd653f74:     	str	x0, [sp, #16]
2bd653f78:     	mov	w24, #3
2bd653f7c:     	adrp	x0, #1327104
2bd653f80:     	add	x0, x0, #2048
2bd653f84:     	stp	x20, x24, [sp]
2bd653f88:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd653f8c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd653f90:     	mov	x20, x0
2bd653f94:     	mov	w0, #4
2bd653f98:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd653f9c:     	ldr	w8, [x19, #748]
2bd653fa0:     	ldr	w9, [x19, #752]
2bd653fa4:     	ldr	w10, [x19, #1960]
2bd653fa8:     	stp	x9, x10, [sp, #56]
2bd653fac:     	stp	x21, x8, [sp, #40]
2bd653fb0:     	stp	x23, x22, [sp, #24]
2bd653fb4:     	str	x0, [sp, #16]
2bd653fb8:     	adrp	x1, #1327104
2bd653fbc:     	add	x1, x1, #2118
2bd653fc0:     	b	0x2bd6514f4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1e28>
2bd653fc4:     	str	x8, [sp, #48]
2bd653fc8:     	adrp	x8, #1310720
2bd653fcc:     	add	x8, x8, #1566
2bd653fd0:     	mov	w9, #5103
2bd653fd4:     	stp	x9, x8, [sp, #32]
2bd653fd8:     	adrp	x8, #1318912
2bd653fdc:     	add	x8, x8, #2058
2bd653fe0:     	stp	x0, x8, [sp, #16]
2bd653fe4:     	mov	w8, #3
2bd653fe8:     	adrp	x1, #1327104
2bd653fec:     	add	x1, x1, #1994
2bd653ff0:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd653ff4:     	ldrb	w8, [x27, #83]
2bd653ff8:     	tbnz	w8, #0, 0x2bd6541c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4af4>
2bd653ffc:     	ldr	w8, [x19, #88]
2bd654000:     	cmp	w8, #28
2bd654004:     	b.gt	0x2bd6541c0 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4af4>
2bd654008:     	mov	w0, #16
2bd65400c:     	mov	w1, #5
2bd654010:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd654014:     	cbz	w0, 0x2bd6541b8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4aec>
2bd654018:     	mov	w0, #16
2bd65401c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd654020:     	mov	x21, x0
2bd654024:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd654028:     	mov	x20, x0
2bd65402c:     	mov	w0, #5
2bd654030:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd654034:     	cbz	w21, 0x2bd654188 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4abc>
2bd654038:     	mov	w21, #5125
2bd65403c:     	adrp	x22, #1314816
2bd654040:     	add	x22, x22, #2058
2bd654044:     	stp	x22, x21, [sp, #24]
2bd654048:     	mov	w23, #16
2bd65404c:     	stp	x23, x0, [sp, #8]
2bd654050:     	str	x20, [sp]
2bd654054:     	adrp	x0, #1413120
2bd654058:     	add	x0, x0, #471
2bd65405c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd654060:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd654064:     	mov	x20, x0
2bd654068:     	mov	w0, #5
2bd65406c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd654070:     	stp	x22, x21, [sp, #24]
2bd654074:     	stp	x23, x0, [sp, #8]
2bd654078:     	b	0x2bd6541a4 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4ad8>
2bd65407c:     	stp	x9, x10, [sp, #56]
2bd654080:     	str	x8, [sp, #48]
2bd654084:     	adrp	x8, #1306624
2bd654088:     	add	x8, x8, #1566
2bd65408c:     	mov	w9, #5116
2bd654090:     	stp	x9, x8, [sp, #32]
2bd654094:     	adrp	x8, #1314816
2bd654098:     	add	x8, x8, #2058
2bd65409c:     	stp	x0, x8, [sp, #16]
2bd6540a0:     	mov	w8, #3
2bd6540a4:     	adrp	x1, #1323008
2bd6540a8:     	add	x1, x1, #2118
2bd6540ac:     	b	0x2bd651618 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x1f4c>
2bd6540b0:     	mov	w0, #3
2bd6540b4:     	mov	w1, #4
2bd6540b8:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6540bc:     	cbz	w0, 0x2bd654180 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4ab4>
2bd6540c0:     	mov	w0, #3
2bd6540c4:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6540c8:     	mov	x20, x0
2bd6540cc:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6540d0:     	mov	x19, x0
2bd6540d4:     	mov	w0, #4
2bd6540d8:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6540dc:     	ldrb	w8, [x26, x22]
2bd6540e0:     	cbz	w20, 0x2bd654144 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4a78>
2bd6540e4:     	adrp	x20, #1409024
2bd6540e8:     	add	x20, x20, #2908
2bd6540ec:     	mov	w23, #4529
2bd6540f0:     	stp	x20, x8, [sp, #40]
2bd6540f4:     	adrp	x24, #1314816
2bd6540f8:     	add	x24, x24, #2058
2bd6540fc:     	stp	x24, x23, [sp, #24]
2bd654100:     	str	x0, [sp, #16]
2bd654104:     	mov	w25, #3
2bd654108:     	adrp	x0, #1409024
2bd65410c:     	add	x0, x0, #2835
2bd654110:     	stp	x19, x25, [sp]
2bd654114:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd654118:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd65411c:     	mov	x19, x0
2bd654120:     	mov	w0, #4
2bd654124:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd654128:     	ldrb	w8, [x26, x22]
2bd65412c:     	stp	x20, x8, [sp, #40]
2bd654130:     	stp	x24, x23, [sp, #24]
2bd654134:     	stp	x25, x0, [sp, #8]
2bd654138:     	adrp	x1, #1409024
2bd65413c:     	add	x1, x1, #2915
2bd654140:     	b	0x2bd654174 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4aa8>
2bd654144:     	str	x8, [sp, #48]
2bd654148:     	adrp	x8, #1409024
2bd65414c:     	add	x8, x8, #2908
2bd654150:     	mov	w9, #4529
2bd654154:     	stp	x9, x8, [sp, #32]
2bd654158:     	adrp	x8, #1314816
2bd65415c:     	add	x8, x8, #2058
2bd654160:     	stp	x0, x8, [sp, #16]
2bd654164:     	mov	w8, #3
2bd654168:     	adrp	x1, #1409024
2bd65416c:     	add	x1, x1, #2915
2bd654170:     	str	x8, [sp, #8]
2bd654174:     	str	x19, [sp]
2bd654178:     	mov	w0, #3
2bd65417c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd654180:     	mov	w21, #-2007
2bd654184:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd654188:     	mov	w8, #5125
2bd65418c:     	str	x8, [sp, #32]
2bd654190:     	adrp	x8, #1314816
2bd654194:     	add	x8, x8, #2058
2bd654198:     	stp	x0, x8, [sp, #16]
2bd65419c:     	mov	w8, #16
2bd6541a0:     	str	x8, [sp, #8]
2bd6541a4:     	str	x20, [sp]
2bd6541a8:     	adrp	x1, #1413120
2bd6541ac:     	add	x1, x1, #546
2bd6541b0:     	mov	w0, #3
2bd6541b4:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6541b8:     	mov	w8, #1
2bd6541bc:     	strb	w8, [x27, #83]
2bd6541c0:     	ldr	w8, [x24, #1920]
2bd6541c4:     	cmp	w8, #0
2bd6541c8:     	b.gt	0x2bd6541d8 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4b0c>
2bd6541cc:     	ldr	w8, [x24, #1932]
2bd6541d0:     	cmp	w8, #1
2bd6541d4:     	b.lt	0x2bd654210 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4b44>
2bd6541d8:     	ldr	w8, [x19, #2588]
2bd6541dc:     	cmp	w8, #1
2bd6541e0:     	b.lt	0x2bd654210 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4b44>
2bd6541e4:     	ldr	w9, [x19, #1728]
2bd6541e8:     	cmp	w8, w9
2bd6541ec:     	b.gt	0x2bd654210 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4b44>
2bd6541f0:     	str	wzr, [x19, #1944]
2bd6541f4:     	udiv	w8, w9, w8
2bd6541f8:     	str	w8, [x19, #1948]
2bd6541fc:     	adrp	x8, #1146880
2bd654200:     	ldr	d0, [x8, #3648]
2bd654204:     	str	d0, [x19, #1952]
2bd654208:     	mov	w8, #1
2bd65420c:     	str	w8, [x19, #1984]
2bd654210:     	ldr	w8, [x19, #2540]
2bd654214:     	cmp	w8, #1
2bd654218:     	b.ne	0x2bd65422c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4b60>
2bd65421c:     	ldr	x9, [sp, #112]
2bd654220:     	ldr	x8, [x9]
2bd654224:     	and	x8, x8, #0xffffffffffffffbf
2bd654228:     	str	x8, [x9]
2bd65422c:     	ldr	x8, [x19, #1736]
2bd654230:     	tbnz	x8, #34, 0x2bd65423c <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x4b70>
2bd654234:     	mov	w21, #0
2bd654238:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>
2bd65423c:     	mov	w21, #0
2bd654240:     	and	x8, x8, #0xfffffffffffffff7
2bd654244:     	str	x8, [x19, #1736]
2bd654248:     	b	0x2bd64fd50 <__ZL29AVE_ValidateEncoderParametersP19_S_AVE_Session_HEVC+0x684>

