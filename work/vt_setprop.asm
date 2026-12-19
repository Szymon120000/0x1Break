
work/vt2701/VideoToolbox:	file format mach-o arm64


Disassembly of section __TEXT,__text:

000000018eda1780 <_VTCompressionSessionSetProperty>:
18eda1780:     	hint	#27
18eda1784:     	sub	sp, sp, #128
18eda1788:     	stp	x28, x27, [sp, #32]
18eda178c:     	stp	x26, x25, [sp, #48]
18eda1790:     	stp	x24, x23, [sp, #64]
18eda1794:     	stp	x22, x21, [sp, #80]
18eda1798:     	stp	x20, x19, [sp, #96]
18eda179c:     	stp	x29, x30, [sp, #112]
18eda17a0:     	add	x29, sp, #112
18eda17a4:     	mov	x22, x30
18eda17a8:     	cbz	x0, 0x18eda1b20 <_VTCompressionSessionSetProperty+0x3a0>
18eda17ac:     	mov	x19, x0
18eda17b0:     	ldr	w8, [x0, #16]
18eda17b4:     	cmp	w8, #2
18eda17b8:     	b.eq	0x18eda1b38 <_VTCompressionSessionSetProperty+0x3b8>
18eda17bc:     	mov	x20, x2
18eda17c0:     	mov	x21, x1
18eda17c4:     	ldr	x0, [x19, #24]
18eda17c8:     	cbz	x0, 0x18eda17f4 <_VTCompressionSessionSetProperty+0x74>
18eda17cc:     	bl	0x18eaad2d4 <_OUTLINED_FUNCTION_21>
18eda17d0:     	ldp	x29, x30, [sp, #112]
18eda17d4:     	mov	x3, x30
18eda17d8:     	bl	0x18eaad2ac <_OUTLINED_FUNCTION_19>
18eda17dc:     	mov	x30, x3
18eda17e0:     	hint	#31
18eda17e4:     	eor	x16, x30, x30, lsl #1
18eda17e8:     	tbz	x16, #62, 0x18eda17f0 <_VTCompressionSessionSetProperty+0x70>
18eda17ec:     	brk	#0xc471
18eda17f0:     	b	0x18eb0eed8 <_VTCompressionSessionRemote_SetProperty>
18eda17f4:     	mov	x0, x21
18eda17f8:     	mov	x1, x20
18eda17fc:     	mov	x2, x19
18eda1800:     	bl	0x18eaa435c <_vtCoreAnalyticsSaveUserConfiguredCompressionProperty>
18eda1804:     	ldrb	w8, [x19, #874]
18eda1808:     	cbz	w8, 0x18eda1844 <_VTCompressionSessionSetProperty+0xc4>
18eda180c:     	bl	0x18eaad2c8 <_OUTLINED_FUNCTION_20>
18eda1810:     	bl	0x18eaa43cc <_vtCompressionSessionIsPropertyHandledByRateControl>
18eda1814:     	cbz	w0, 0x18eda1844 <_VTCompressionSessionSetProperty+0xc4>
18eda1818:     	ldr	x0, [x19, #880]
18eda181c:     	bl	0x18eaad2d4 <_OUTLINED_FUNCTION_21>
18eda1820:     	ldp	x29, x30, [sp, #112]
18eda1824:     	mov	x3, x30
18eda1828:     	bl	0x18eaad2ac <_OUTLINED_FUNCTION_19>
18eda182c:     	mov	x30, x3
18eda1830:     	hint	#31
18eda1834:     	eor	x16, x30, x30, lsl #1
18eda1838:     	tbz	x16, #62, 0x18eda1840 <_VTCompressionSessionSetProperty+0xc0>
18eda183c:     	brk	#0xc471
18eda1840:     	b	0x18ec50a78 <_VTRateControlSessionSetProperty>
18eda1844:     	mov	x0, x21
18eda1848:     	bl	0x18eaa4434 <_vtCompressionSessionIsPropertyHandledByVideoToolbox>
18eda184c:     	adrp	x28, #1371889664
18eda1850:     	add	x28, x28, #488
18eda1854:     	cbz	w0, 0x18eda1908 <_VTCompressionSessionSetProperty+0x188>
18eda1858:     	adrp	x8, #1371885568
18eda185c:     	add	x8, x8, #3896
18eda1860:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1864:     	cbnz	w0, 0x18eda18d8 <_VTCompressionSessionSetProperty+0x158>
18eda1868:     	adrp	x8, #1371885568
18eda186c:     	add	x8, x8, #3904
18eda1870:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1874:     	cbnz	w0, 0x18eda18d8 <_VTCompressionSessionSetProperty+0x158>
18eda1878:     	adrp	x8, #1371889664
18eda187c:     	add	x8, x8, #1120
18eda1880:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1884:     	cbnz	w0, 0x18eda18d8 <_VTCompressionSessionSetProperty+0x158>
18eda1888:     	adrp	x8, #1371889664
18eda188c:     	add	x8, x8, #1112
18eda1890:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1894:     	cbnz	w0, 0x18eda18d8 <_VTCompressionSessionSetProperty+0x158>
18eda1898:     	adrp	x8, #1371885568
18eda189c:     	add	x8, x8, #3888
18eda18a0:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda18a4:     	cbnz	w0, 0x18eda18d8 <_VTCompressionSessionSetProperty+0x158>
18eda18a8:     	adrp	x8, #1371889664
18eda18ac:     	add	x8, x8, #496
18eda18b0:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda18b4:     	cbnz	w0, 0x18eda18d8 <_VTCompressionSessionSetProperty+0x158>
18eda18b8:     	adrp	x8, #1371889664
18eda18bc:     	add	x8, x8, #552
18eda18c0:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda18c4:     	cbnz	w0, 0x18eda18d8 <_VTCompressionSessionSetProperty+0x158>
18eda18c8:     	adrp	x8, #1371889664
18eda18cc:     	add	x8, x8, #544
18eda18d0:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda18d4:     	cbz	w0, 0x18eda1b48 <_VTCompressionSessionSetProperty+0x3c8>
18eda18d8:     	bl	0x18eaad110 <_OUTLINED_FUNCTION_1>
18eda18dc:     	mov	w2, #-12901
18eda18e0:     	mov	w4, #4360
18eda18e4:     	ldp	x29, x30, [sp, #112]
18eda18e8:     	mov	x6, x30
18eda18ec:     	bl	0x18eaad2ac <_OUTLINED_FUNCTION_19>
18eda18f0:     	mov	x30, x6
18eda18f4:     	hint	#31
18eda18f8:     	eor	x16, x30, x30, lsl #1
18eda18fc:     	tbz	x16, #62, 0x18eda1904 <_VTCompressionSessionSetProperty+0x184>
18eda1900:     	brk	#0xc471
18eda1904:     	b	0x1900f9e70 <_xpc_retain+0x1900f9e70>
18eda1908:     	bl	0x18eaad2c8 <_OUTLINED_FUNCTION_20>
18eda190c:     	bl	0x18e8c258c <_vtCompressionSessionIsPropertyHandledByVideoEncoder>
18eda1910:     	cbz	w0, 0x18eda1a84 <_VTCompressionSessionSetProperty+0x304>
18eda1914:     	ldrb	w8, [x19, #874]
18eda1918:     	cbz	w8, 0x18eda1a94 <_VTCompressionSessionSetProperty+0x314>
18eda191c:     	ldr	x22, [x19, #496]
18eda1920:     	mov	x0, x22
18eda1924:     	bl	0x1900f8530 <_xpc_retain+0x1900f8530>
18eda1928:     	ldr	x16, [x0, #8]!
18eda192c:     	mov	x17, x0
18eda1930:     	movk	x17, #47377, lsl #48
18eda1934:     	<unknown>
18eda1938:     	ldr	x9, [x16, #56]!
18eda193c:     	cbz	x9, 0x18eda1984 <_VTCompressionSessionSetProperty+0x204>
18eda1940:     	mov	x8, x16
18eda1944:     	movk	x8, #10020, lsl #48
18eda1948:     	mov	x16, x9
18eda194c:     	mov	x17, x8
18eda1950:     	<unknown>
18eda1954:     	mov	x17, x16
18eda1958:     	<unknown>
18eda195c:     	cmp	x16, x17
18eda1960:     	b.eq	0x18eda1968 <_VTCompressionSessionSetProperty+0x1e8>
18eda1964:     	brk	#0xc470
18eda1968:     	<unknown>
18eda196c:     	cbz	x16, 0x18eda1984 <_VTCompressionSessionSetProperty+0x204>
18eda1970:     	mov	x0, x22
18eda1974:     	bl	0x18eaad2d4 <_OUTLINED_FUNCTION_21>
18eda1978:     	<unknown>
18eda197c:     	mov	x24, x0
18eda1980:     	b	0x18eda1988 <_VTCompressionSessionSetProperty+0x208>
18eda1984:     	mov	w24, #-12782
18eda1988:     	adrp	x8, #1371885568
18eda198c:     	add	x8, x8, #3952
18eda1990:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1994:     	adrp	x22, #1371889664
18eda1998:     	add	x22, x22, #584
18eda199c:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda19a0:     	adrp	x8, #1371885568
18eda19a4:     	add	x8, x8, #3960
18eda19a8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda19ac:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda19b0:     	adrp	x8, #1371885568
18eda19b4:     	add	x8, x8, #3968
18eda19b8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda19bc:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda19c0:     	adrp	x8, #1371885568
18eda19c4:     	add	x8, x8, #3984
18eda19c8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda19cc:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda19d0:     	adrp	x8, #1371885568
18eda19d4:     	add	x8, x8, #4016
18eda19d8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda19dc:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda19e0:     	adrp	x8, #1371885568
18eda19e4:     	add	x8, x8, #4024
18eda19e8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda19ec:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda19f0:     	adrp	x8, #1371885568
18eda19f4:     	add	x8, x8, #4032
18eda19f8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda19fc:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda1a00:     	adrp	x8, #1371889664
18eda1a04:     	add	x8, x8, #576
18eda1a08:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1a0c:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda1a10:     	ldr	x0, [x22]
18eda1a14:     	mov	x1, x21
18eda1a18:     	bl	0x1900caa90 <_xpc_retain+0x1900caa90>
18eda1a1c:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda1a20:     	adrp	x8, #1371889664
18eda1a24:     	add	x8, x8, #600
18eda1a28:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1a2c:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda1a30:     	ldr	x0, [x28]
18eda1a34:     	mov	x1, x21
18eda1a38:     	bl	0x1900caa90 <_xpc_retain+0x1900caa90>
18eda1a3c:     	cbnz	w0, 0x18eda1a48 <_VTCompressionSessionSetProperty+0x2c8>
18eda1a40:     	mov	w8, #1
18eda1a44:     	strb	w8, [x19, #280]
18eda1a48:     	adrp	x8, #1371885568
18eda1a4c:     	add	x8, x8, #4040
18eda1a50:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1a54:     	cbz	w0, 0x18eda1ab8 <_VTCompressionSessionSetProperty+0x338>
18eda1a58:     	ldr	x21, [x19, #624]
18eda1a5c:     	cmp	x21, x20
18eda1a60:     	b.eq	0x18eda1b08 <_VTCompressionSessionSetProperty+0x388>
18eda1a64:     	str	x20, [x19, #624]
18eda1a68:     	cbz	x20, 0x18eda1a74 <_VTCompressionSessionSetProperty+0x2f4>
18eda1a6c:     	mov	x0, x20
18eda1a70:     	bl	0x1900ce110 <_xpc_retain+0x1900ce110>
18eda1a74:     	cbz	x21, 0x18eda1b08 <_VTCompressionSessionSetProperty+0x388>
18eda1a78:     	mov	x0, x21
18eda1a7c:     	bl	0x1900caac0 <_xpc_retain+0x1900caac0>
18eda1a80:     	b	0x18eda1b08 <_VTCompressionSessionSetProperty+0x388>
18eda1a84:     	bl	0x18eaad110 <_OUTLINED_FUNCTION_1>
18eda1a88:     	mov	w2, #-12900
18eda1a8c:     	mov	w4, #5048
18eda1a90:     	b	0x18eda18e4 <_VTCompressionSessionSetProperty+0x164>
18eda1a94:     	ldrb	w8, [x19, #876]
18eda1a98:     	cbz	w8, 0x18eda191c <_VTCompressionSessionSetProperty+0x19c>
18eda1a9c:     	bl	0x18eaad2c8 <_OUTLINED_FUNCTION_20>
18eda1aa0:     	bl	0x18eaa43cc <_vtCompressionSessionIsPropertyHandledByRateControl>
18eda1aa4:     	cbz	w0, 0x18eda191c <_VTCompressionSessionSetProperty+0x19c>
18eda1aa8:     	ldr	x0, [x19, #880]
18eda1aac:     	bl	0x18eaad2d4 <_OUTLINED_FUNCTION_21>
18eda1ab0:     	bl	0x18ec50a78 <_VTRateControlSessionSetProperty>
18eda1ab4:     	b	0x18eda191c <_VTCompressionSessionSetProperty+0x19c>
18eda1ab8:     	ldr	x0, [x22]
18eda1abc:     	mov	x1, x21
18eda1ac0:     	bl	0x1900caa90 <_xpc_retain+0x1900caa90>
18eda1ac4:     	cbz	w0, 0x18eda1adc <_VTCompressionSessionSetProperty+0x35c>
18eda1ac8:     	add	x2, x19, #752
18eda1acc:     	cbz	x20, 0x18eda1b04 <_VTCompressionSessionSetProperty+0x384>
18eda1ad0:     	mov	x0, x20
18eda1ad4:     	mov	w1, #5
18eda1ad8:     	b	0x18eda1afc <_VTCompressionSessionSetProperty+0x37c>
18eda1adc:     	adrp	x8, #1371889664
18eda1ae0:     	add	x8, x8, #440
18eda1ae4:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1ae8:     	cbz	w0, 0x18eda1b08 <_VTCompressionSessionSetProperty+0x388>
18eda1aec:     	add	x2, x19, #632
18eda1af0:     	cbz	x20, 0x18eda1b04 <_VTCompressionSessionSetProperty+0x384>
18eda1af4:     	mov	x0, x20
18eda1af8:     	mov	w1, #3
18eda1afc:     	bl	0x1900ce060 <_xpc_retain+0x1900ce060>
18eda1b00:     	b	0x18eda1b08 <_VTCompressionSessionSetProperty+0x388>
18eda1b04:     	str	wzr, [x2]
18eda1b08:     	mov	x0, x24
18eda1b0c:     	ldp	x29, x30, [sp, #112]
18eda1b10:     	mov	x1, x30
18eda1b14:     	bl	0x18eaad2ac <_OUTLINED_FUNCTION_19>
18eda1b18:     	mov	x30, x1
18eda1b1c:     	<unknown>
18eda1b20:     	adrp	x8, #1433784320
18eda1b24:     	ldr	x1, [x8, #1968]
18eda1b28:     	mov	x5, x22
18eda1b2c:     	bl	0x18eaad0f4 <_OUTLINED_FUNCTION_0>
18eda1b30:     	mov	w4, #4320
18eda1b34:     	b	0x18eda18e4 <_VTCompressionSessionSetProperty+0x164>
18eda1b38:     	bl	0x18eaad110 <_OUTLINED_FUNCTION_1>
18eda1b3c:     	mov	w2, #-12903
18eda1b40:     	mov	w4, #4321
18eda1b44:     	b	0x18eda18e4 <_VTCompressionSessionSetProperty+0x164>
18eda1b48:     	adrp	x8, #1371889664
18eda1b4c:     	add	x8, x8, #712
18eda1b50:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1b54:     	cbz	w0, 0x18eda1ba0 <_VTCompressionSessionSetProperty+0x420>
18eda1b58:     	cbz	x20, 0x18eda1b74 <_VTCompressionSessionSetProperty+0x3f4>
18eda1b5c:     	bl	0x1900cdf30 <_xpc_retain+0x1900cdf30>
18eda1b60:     	mov	x23, x0
18eda1b64:     	mov	x0, x20
18eda1b68:     	bl	0x1900caaa0 <_xpc_retain+0x1900caaa0>
18eda1b6c:     	cmp	x23, x0
18eda1b70:     	b.ne	0x18eda1d54 <_VTCompressionSessionSetProperty+0x5d4>
18eda1b74:     	ldr	x0, [x19, #528]
18eda1b78:     	bl	0x1900f9ea0 <_xpc_retain+0x1900f9ea0>
18eda1b7c:     	ldr	x0, [x19, #584]
18eda1b80:     	cbz	x0, 0x18eda1b88 <_VTCompressionSessionSetProperty+0x408>
18eda1b84:     	bl	0x1900caac0 <_xpc_retain+0x1900caac0>
18eda1b88:     	cbz	x20, 0x18eda1d6c <_VTCompressionSessionSetProperty+0x5ec>
18eda1b8c:     	mov	x0, x19
18eda1b90:     	bl	0x1900cdff0 <_xpc_retain+0x1900cdff0>
18eda1b94:     	mov	x1, x20
18eda1b98:     	bl	0x1900cdee0 <_xpc_retain+0x1900cdee0>
18eda1b9c:     	b	0x18eda1d70 <_VTCompressionSessionSetProperty+0x5f0>
18eda1ba0:     	adrp	x8, #1371889664
18eda1ba4:     	add	x8, x8, #640
18eda1ba8:     	ldr	x23, [x8]
18eda1bac:     	bl	0x18eaad378 <_OUTLINED_FUNCTION_28>
18eda1bb0:     	adrp	x25, #1371889664
18eda1bb4:     	add	x25, x25, #632
18eda1bb8:     	adrp	x26, #1371889664
18eda1bbc:     	add	x26, x26, #648
18eda1bc0:     	adrp	x27, #1371889664
18eda1bc4:     	add	x27, x27, #656
18eda1bc8:     	adrp	x24, #1371889664
18eda1bcc:     	add	x24, x24, #1128
18eda1bd0:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1bd4:     	bl	0x18eaad308 <_OUTLINED_FUNCTION_23>
18eda1bd8:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1bdc:     	bl	0x18eaad32c <_OUTLINED_FUNCTION_25>
18eda1be0:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1be4:     	ldr	x0, [x27]
18eda1be8:     	mov	x1, x21
18eda1bec:     	bl	0x1900caa90 <_xpc_retain+0x1900caa90>
18eda1bf0:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1bf4:     	adrp	x8, #1371889664
18eda1bf8:     	add	x8, x8, #760
18eda1bfc:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c00:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c04:     	bl	0x18eaad234 <_OUTLINED_FUNCTION_13>
18eda1c08:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c0c:     	bl	0x18eaad214 <_OUTLINED_FUNCTION_12>
18eda1c10:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c14:     	adrp	x8, #1371889664
18eda1c18:     	add	x8, x8, #680
18eda1c1c:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c20:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c24:     	bl	0x18eaad1f4 <_OUTLINED_FUNCTION_11>
18eda1c28:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c2c:     	adrp	x8, #1371889664
18eda1c30:     	add	x8, x8, #704
18eda1c34:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c38:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c3c:     	adrp	x8, #1371889664
18eda1c40:     	add	x8, x8, #736
18eda1c44:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c48:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c4c:     	adrp	x8, #1371889664
18eda1c50:     	add	x8, x8, #744
18eda1c54:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c58:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c5c:     	bl	0x18eaad1d4 <_OUTLINED_FUNCTION_10>
18eda1c60:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c64:     	adrp	x8, #1371889664
18eda1c68:     	add	x8, x8, #1264
18eda1c6c:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c70:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c74:     	adrp	x8, #1371889664
18eda1c78:     	add	x8, x8, #1504
18eda1c7c:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c80:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c84:     	adrp	x8, #1371889664
18eda1c88:     	add	x8, x8, #1512
18eda1c8c:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1c90:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1c94:     	adrp	x8, #1371889664
18eda1c98:     	add	x8, x8, #2040
18eda1c9c:     	ldr	x0, [x8]
18eda1ca0:     	str	x0, [sp, #8]
18eda1ca4:     	mov	x1, x21
18eda1ca8:     	bl	0x1900caa90 <_xpc_retain+0x1900caa90>
18eda1cac:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1cb0:     	adrp	x8, #1371889664
18eda1cb4:     	add	x8, x8, #856
18eda1cb8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1cbc:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1cc0:     	adrp	x8, #1371889664
18eda1cc4:     	add	x8, x8, #2384
18eda1cc8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1ccc:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1cd0:     	adrp	x8, #1371889664
18eda1cd4:     	add	x8, x8, #2392
18eda1cd8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1cdc:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1ce0:     	adrp	x8, #1371889664
18eda1ce4:     	add	x8, x8, #2496
18eda1ce8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1cec:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1cf0:     	adrp	x8, #1371889664
18eda1cf4:     	add	x8, x8, #2504
18eda1cf8:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1cfc:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1d00:     	adrp	x8, #1371889664
18eda1d04:     	add	x8, x8, #2336
18eda1d08:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1d0c:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1d10:     	adrp	x8, #1371889664
18eda1d14:     	add	x8, x8, #2424
18eda1d18:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1d1c:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1d20:     	adrp	x8, #1371889664
18eda1d24:     	add	x8, x8, #2472
18eda1d28:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1d2c:     	cbnz	w0, 0x18eda1d40 <_VTCompressionSessionSetProperty+0x5c0>
18eda1d30:     	adrp	x8, #1371889664
18eda1d34:     	add	x8, x8, #2512
18eda1d38:     	bl	0x18eaad264 <_OUTLINED_FUNCTION_5>
18eda1d3c:     	cbz	w0, 0x18eda21b0 <_VTCompressionSessionSetProperty+0xa30>
18eda1d40:     	bl	0x18eaad378 <_OUTLINED_FUNCTION_28>
18eda1d44:     	cbz	w0, 0x18eda1e20 <_VTCompressionSessionSetProperty+0x6a0>
18eda1d48:     	mov	x0, x20
18eda1d4c:     	bl	0x18eaa4498 <_vtCompressionSessionValidatePixelAspectRatio>
18eda1d50:     	b	0x18eda1e7c <_VTCompressionSessionSetProperty+0x6fc>
18eda1d54:     	adrp	x8, #1433784320
18eda1d58:     	ldr	x1, [x8, #1968]
18eda1d5c:     	mov	x5, x22
18eda1d60:     	bl	0x18eaad0f4 <_OUTLINED_FUNCTION_0>
18eda1d64:     	mov	w4, #4368
18eda1d68:     	b	0x18eda18e4 <_VTCompressionSessionSetProperty+0x164>
18eda1d6c:     	mov	x0, #0
18eda1d70:     	str	x0, [x19, #584]
18eda1d74:     	adrp	x8, #1371885568
18eda1d78:     	add	x8, x8, #3176
18eda1d7c:     	ldr	x1, [x8]
18eda1d80:     	add	x2, x19, #873
18eda1d84:     	mov	x0, x20
18eda1d88:     	bl	0x1900f90d0 <_xpc_retain+0x1900f90d0>
18eda1d8c:     	ldr	x0, [x19, #304]
18eda1d90:     	mov	x1, #-1
18eda1d94:     	bl	0x1900cc2a0 <_xpc_retain+0x1900cc2a0>
18eda1d98:     	ldr	x0, [x19, #568]
18eda1d9c:     	cbz	x0, 0x18eda1da8 <_VTCompressionSessionSetProperty+0x628>
18eda1da0:     	bl	0x1900caac0 <_xpc_retain+0x1900caac0>
18eda1da4:     	str	xzr, [x19, #568]
18eda1da8:     	ldr	x0, [x19, #352]
18eda1dac:     	cbz	x0, 0x18eda1db8 <_VTCompressionSessionSetProperty+0x638>
18eda1db0:     	bl	0x1900cfaa0 <_xpc_retain+0x1900cfaa0>
18eda1db4:     	str	xzr, [x19, #352]
18eda1db8:     	str	xzr, [x19, #360]
18eda1dbc:     	ldr	x0, [x19, #432]
18eda1dc0:     	cbz	x0, 0x18eda1dcc <_VTCompressionSessionSetProperty+0x64c>
18eda1dc4:     	bl	0x1900caac0 <_xpc_retain+0x1900caac0>
18eda1dc8:     	str	xzr, [x19, #432]
18eda1dcc:     	ldr	x0, [x19, #392]
18eda1dd0:     	cbz	x0, 0x18eda1ddc <_VTCompressionSessionSetProperty+0x65c>
18eda1dd4:     	bl	0x1900cfaa0 <_xpc_retain+0x1900cfaa0>
18eda1dd8:     	str	xzr, [x19, #392]
18eda1ddc:     	str	xzr, [x19, #400]
18eda1de0:     	ldr	x0, [x19, #528]
18eda1de4:     	bl	0x1900f9eb0 <_xpc_retain+0x1900f9eb0>
18eda1de8:     	bl	0x18eaad2c8 <_OUTLINED_FUNCTION_20>
18eda1dec:     	bl	0x18e8c258c <_vtCompressionSessionIsPropertyHandledByVideoEncoder>
18eda1df0:     	cbz	w0, 0x18eda2c30 <_VTCompressionSessionSetProperty+0x14b0>
18eda1df4:     	ldr	x0, [x19, #496]
18eda1df8:     	bl	0x18eaad2d4 <_OUTLINED_FUNCTION_21>
18eda1dfc:     	ldp	x29, x30, [sp, #112]
18eda1e00:     	mov	x3, x30
18eda1e04:     	bl	0x18eaad2ac <_OUTLINED_FUNCTION_19>
18eda1e08:     	mov	x30, x3
18eda1e0c:     	hint	#31
18eda1e10:     	eor	x16, x30, x30, lsl #1
18eda1e14:     	tbz	x16, #62, 0x18eda1e1c <_VTCompressionSessionSetProperty+0x69c>
18eda1e18:     	brk	#0xc471
18eda1e1c:     	b	0x18eaa2f10 <_VTVideoEncoderSetProperty>
