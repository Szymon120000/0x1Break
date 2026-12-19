
work/plugin2701/ave.videoencoder:	file format mach-o arm64


Disassembly of section __TEXT,__text:

00000002bd611828 <__Z25AVE_Prop_HEVC_SetPropertyP19_S_AVE_Session_HEVCPK10__CFStringPKv>:
2bd611828:     	hint	#27
2bd61182c:     	sub	sp, sp, #208
2bd611830:     	stp	x28, x27, [sp, #112]
2bd611834:     	stp	x26, x25, [sp, #128]
2bd611838:     	stp	x24, x23, [sp, #144]
2bd61183c:     	stp	x22, x21, [sp, #160]
2bd611840:     	stp	x20, x19, [sp, #176]
2bd611844:     	stp	x29, x30, [sp, #192]
2bd611848:     	add	x29, sp, #192
2bd61184c:     	mov	x22, x2
2bd611850:     	mov	x21, x1
2bd611854:     	mov	x19, x0
2bd611858:     	bl	0x2bd5fae80 <__Z10AVE_DW_Getv>
2bd61185c:     	ldr	w8, [x19, #40]
2bd611860:     	cmp	w8, #2
2bd611864:     	mov	w8, #256
2bd611868:     	mov	w9, #512
2bd61186c:     	csel	w8, w9, w8, eq
2bd611870:     	ldr	w10, [x0, #1524]
2bd611874:     	mov	w9, #1
2bd611878:     	cmp	w10, #0
2bd61187c:     	b.gt	0x2bd611894 <__Z25AVE_Prop_HEVC_SetPropertyP19_S_AVE_Session_HEVCPK10__CFStringPKv+0x6c>
2bd611880:     	add	x10, x19, #18, lsl #12
2bd611884:     	add	x10, x10, #672
2bd611888:     	ldr	w10, [x10]
2bd61188c:     	cmp	w10, #1
2bd611890:     	cinc	w9, w9, lt
2bd611894:     	orr	w23, w8, w9
2bd611898:     	ldr	w2, [x19, #80]
2bd61189c:     	ldr	x5, [x19, #64]
2bd6118a0:     	adrp	x0, #355332096
2bd6118a4:     	add	x0, x0, #664
2bd6118a8:     	mov	w1, #190
2bd6118ac:     	mov	x3, x23
2bd6118b0:     	mov	x4, x19
2bd6118b4:     	mov	x6, x21
2bd6118b8:     	mov	x7, x22
2bd6118bc:     	bl	0x2bd5fb96c <__Z20AVE_Prop_SetPropertyPK17_S_AVE_Prop_Entryi12_E_AVE_DevIDjPvyPK10__CFStringPKv>
2bd6118c0:     	mov	x20, x0
2bd6118c4:     	cbz	w0, 0x2bd6119c4 <__Z25AVE_Prop_HEVC_SetPropertyP19_S_AVE_Session_HEVCPK10__CFStringPKv+0x19c>
2bd6118c8:     	mov	w0, #30
2bd6118cc:     	mov	w1, #4
2bd6118d0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd6118d4:     	cbz	w0, 0x2bd6119c4 <__Z25AVE_Prop_HEVC_SetPropertyP19_S_AVE_Session_HEVCPK10__CFStringPKv+0x19c>
2bd6118d8:     	mov	w0, #30
2bd6118dc:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd6118e0:     	mov	x25, x0
2bd6118e4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd6118e8:     	mov	x24, x0
2bd6118ec:     	mov	w0, #4
2bd6118f0:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd6118f4:     	ldr	x8, [x19, #64]
2bd6118f8:     	ldr	w9, [x19, #80]
2bd6118fc:     	cbz	w25, 0x2bd61197c <__Z25AVE_Prop_HEVC_SetPropertyP19_S_AVE_Session_HEVCPK10__CFStringPKv+0x154>
2bd611900:     	stp	x22, x20, [sp, #88]
2bd611904:     	stp	x9, x21, [sp, #72]
2bd611908:     	stp	x8, x23, [sp, #56]
2bd61190c:     	adrp	x25, #1576960
2bd611910:     	add	x25, x25, #3586
2bd611914:     	mov	w26, #21733
2bd611918:     	stp	x25, x19, [sp, #40]
2bd61191c:     	adrp	x27, #1720320
2bd611920:     	add	x27, x27, #3730
2bd611924:     	stp	x27, x26, [sp, #24]
2bd611928:     	str	x0, [sp, #16]
2bd61192c:     	mov	w28, #30
2bd611930:     	adrp	x0, #1650688
2bd611934:     	add	x0, x0, #2947
2bd611938:     	stp	x24, x28, [sp]
2bd61193c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd611940:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd611944:     	mov	x24, x0
2bd611948:     	mov	w0, #4
2bd61194c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd611950:     	ldr	x8, [x19, #64]
2bd611954:     	ldr	w9, [x19, #80]
2bd611958:     	stp	x22, x20, [sp, #88]
2bd61195c:     	stp	x9, x21, [sp, #72]
2bd611960:     	stp	x8, x23, [sp, #56]
2bd611964:     	stp	x25, x19, [sp, #40]
2bd611968:     	stp	x27, x26, [sp, #24]
2bd61196c:     	stp	x28, x0, [sp, #8]
2bd611970:     	adrp	x1, #1650688
2bd611974:     	add	x1, x1, #3046
2bd611978:     	b	0x2bd6119b8 <__Z25AVE_Prop_HEVC_SetPropertyP19_S_AVE_Session_HEVCPK10__CFStringPKv+0x190>
2bd61197c:     	mov	x10, x20
2bd611980:     	stp	x22, x10, [sp, #88]
2bd611984:     	stp	x9, x21, [sp, #72]
2bd611988:     	stp	x8, x23, [sp, #56]
2bd61198c:     	adrp	x8, #1576960
2bd611990:     	add	x8, x8, #3586
2bd611994:     	mov	w9, #21733
2bd611998:     	stp	x8, x19, [sp, #40]
2bd61199c:     	adrp	x8, #1720320
2bd6119a0:     	add	x8, x8, #3730
2bd6119a4:     	stp	x8, x9, [sp, #24]
2bd6119a8:     	mov	w8, #30
2bd6119ac:     	adrp	x1, #1650688
2bd6119b0:     	add	x1, x1, #3046
2bd6119b4:     	stp	x8, x0, [sp, #8]
2bd6119b8:     	str	x24, [sp]
2bd6119bc:     	mov	w0, #3
2bd6119c0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd6119c4:     	mov	x0, x20
2bd6119c8:     	ldp	x29, x30, [sp, #192]
2bd6119cc:     	ldp	x20, x19, [sp, #176]
2bd6119d0:     	ldp	x22, x21, [sp, #160]
2bd6119d4:     	ldp	x24, x23, [sp, #144]
2bd6119d8:     	ldp	x26, x25, [sp, #128]
2bd6119dc:     	ldp	x28, x27, [sp, #112]
2bd6119e0:     	add	sp, sp, #208
2bd6119e4:     	<unknown>
