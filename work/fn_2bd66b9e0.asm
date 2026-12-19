00000002bd66b9e0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process>:
2bd66b9e0:     	hint	#27
2bd66b9e4:     	sub	sp, sp, #192
2bd66b9e8:     	stp	x28, x27, [sp, #96]
2bd66b9ec:     	stp	x26, x25, [sp, #112]
2bd66b9f0:     	stp	x24, x23, [sp, #128]
2bd66b9f4:     	stp	x22, x21, [sp, #144]
2bd66b9f8:     	stp	x20, x19, [sp, #160]
2bd66b9fc:     	stp	x29, x30, [sp, #176]
2bd66ba00:     	add	x29, sp, #176
2bd66ba04:     	mov	x21, x2
2bd66ba08:     	mov	x20, x1
2bd66ba0c:     	mov	x19, x0
2bd66ba10:     	mov	w8, #32
2bd66ba14:     	str	x8, [sp, #88]
2bd66ba18:     	mov	w0, #35
2bd66ba1c:     	mov	w1, #8
2bd66ba20:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66ba24:     	cbz	w0, 0x2bd66bac4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0xe4>
2bd66ba28:     	mov	w0, #35
2bd66ba2c:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66ba30:     	mov	x23, x0
2bd66ba34:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66ba38:     	mov	x22, x0
2bd66ba3c:     	mov	w0, #8
2bd66ba40:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66ba44:     	cbz	w23, 0x2bd66ba98 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0xb8>
2bd66ba48:     	stp	x20, x21, [sp, #40]
2bd66ba4c:     	adrp	x23, #1507328
2bd66ba50:     	add	x23, x23, #3121
2bd66ba54:     	stp	x23, x19, [sp, #24]
2bd66ba58:     	str	x0, [sp, #16]
2bd66ba5c:     	mov	w24, #35
2bd66ba60:     	adrp	x0, #1208320
2bd66ba64:     	add	x0, x0, #2344
2bd66ba68:     	stp	x22, x24, [sp]
2bd66ba6c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66ba70:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66ba74:     	mov	x22, x0
2bd66ba78:     	mov	w0, #8
2bd66ba7c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66ba80:     	stp	x20, x21, [sp, #40]
2bd66ba84:     	stp	x23, x19, [sp, #24]
2bd66ba88:     	stp	x24, x0, [sp, #8]
2bd66ba8c:     	adrp	x1, #1208320
2bd66ba90:     	add	x1, x1, #2407
2bd66ba94:     	b	0x2bd66bab8 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0xd8>
2bd66ba98:     	stp	x20, x21, [sp, #40]
2bd66ba9c:     	adrp	x8, #1507328
2bd66baa0:     	add	x8, x8, #3121
2bd66baa4:     	stp	x8, x19, [sp, #24]
2bd66baa8:     	mov	w8, #35
2bd66baac:     	adrp	x1, #1208320
2bd66bab0:     	add	x1, x1, #2407
2bd66bab4:     	stp	x8, x0, [sp, #8]
2bd66bab8:     	str	x22, [sp]
2bd66babc:     	mov	w0, #3
2bd66bac0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bac4:     	cbz	x19, 0x2bd66bbf0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x210>
2bd66bac8:     	cbz	x20, 0x2bd66bbf0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x210>
2bd66bacc:     	cbz	x21, 0x2bd66bbf0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x210>
2bd66bad0:     	ldp	x2, x3, [x20]
2bd66bad4:     	ldr	x4, [x20, #16]
2bd66bad8:     	mov	w23, #44
2bd66badc:     	movk	w23, #11174, lsl #16
2bd66bae0:     	mov	w0, #44
2bd66bae4:     	movk	w0, #11174, lsl #16
2bd66bae8:     	mov	w1, #9
2bd66baec:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd66baf0:     	add	x5, sp, #88
2bd66baf4:     	mov	x0, x19
2bd66baf8:     	mov	w1, #7
2bd66bafc:     	mov	x2, x20
2bd66bb00:     	mov	w3, #48
2bd66bb04:     	mov	x4, x21
2bd66bb08:     	bl	0x2c0100660 <_vsnprintf+0x2c0100660>
2bd66bb0c:     	mov	x24, x0
2bd66bb10:     	bl	0x2bd5faf78 <__Z20AVE_IOReturn2RetCodei>
2bd66bb14:     	mov	x22, x0
2bd66bb18:     	ldp	x2, x3, [x20]
2bd66bb1c:     	sxtw	x4, w22
2bd66bb20:     	add	w0, w23, #4
2bd66bb24:     	mov	w1, #9
2bd66bb28:     	bl	0x2c00f0ec0 <_vsnprintf+0x2c00f0ec0>
2bd66bb2c:     	cbz	w22, 0x2bd66bc98 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x2b8>
2bd66bb30:     	mov	w23, #4
2bd66bb34:     	mov	w0, #35
2bd66bb38:     	mov	w1, #4
2bd66bb3c:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66bb40:     	cbz	w0, 0x2bd66bcf4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x314>
2bd66bb44:     	mov	w0, #35
2bd66bb48:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66bb4c:     	mov	x25, x0
2bd66bb50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bb54:     	mov	x23, x0
2bd66bb58:     	mov	w0, #4
2bd66bb5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bb60:     	cbz	w25, 0x2bd66be90 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x4b0>
2bd66bb64:     	mov	x26, x22
2bd66bb68:     	stp	x24, x26, [sp, #72]
2bd66bb6c:     	stp	x20, x21, [sp, #56]
2bd66bb70:     	adrp	x8, #1208320
2bd66bb74:     	add	x8, x8, #3586
2bd66bb78:     	mov	w9, #471
2bd66bb7c:     	stp	x8, x19, [sp, #40]
2bd66bb80:     	adrp	x27, #1507328
2bd66bb84:     	add	x27, x27, #3121
2bd66bb88:     	stp	x27, x9, [sp, #24]
2bd66bb8c:     	str	x0, [sp, #16]
2bd66bb90:     	mov	w28, #35
2bd66bb94:     	adrp	x0, #1507328
2bd66bb98:     	add	x0, x0, #3136
2bd66bb9c:     	stp	x23, x28, [sp]
2bd66bba0:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66bba4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bba8:     	mov	x25, x0
2bd66bbac:     	mov	w23, #4
2bd66bbb0:     	mov	w0, #4
2bd66bbb4:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bbb8:     	stp	x24, x26, [sp, #72]
2bd66bbbc:     	stp	x20, x21, [sp, #56]
2bd66bbc0:     	adrp	x8, #1208320
2bd66bbc4:     	add	x8, x8, #3586
2bd66bbc8:     	stp	x8, x19, [sp, #40]
2bd66bbcc:     	mov	w8, #471
2bd66bbd0:     	stp	x27, x8, [sp, #24]
2bd66bbd4:     	stp	x28, x0, [sp, #8]
2bd66bbd8:     	adrp	x1, #1507328
2bd66bbdc:     	add	x1, x1, #3197
2bd66bbe0:     	str	x25, [sp]
2bd66bbe4:     	mov	w0, #3
2bd66bbe8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bbec:     	b	0x2bd66bcf4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x314>
2bd66bbf0:     	mov	w23, #4
2bd66bbf4:     	mov	w0, #35
2bd66bbf8:     	mov	w1, #4
2bd66bbfc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66bc00:     	cbz	w0, 0x2bd66bcf0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x310>
2bd66bc04:     	mov	w0, #35
2bd66bc08:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66bc0c:     	mov	x23, x0
2bd66bc10:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bc14:     	mov	x22, x0
2bd66bc18:     	mov	w0, #4
2bd66bc1c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bc20:     	cbz	w23, 0x2bd66bcb0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x2d0>
2bd66bc24:     	stp	x20, x21, [sp, #56]
2bd66bc28:     	adrp	x24, #1507328
2bd66bc2c:     	add	x24, x24, #1825
2bd66bc30:     	mov	w25, #458
2bd66bc34:     	stp	x24, x19, [sp, #40]
2bd66bc38:     	adrp	x26, #1507328
2bd66bc3c:     	add	x26, x26, #3121
2bd66bc40:     	stp	x26, x25, [sp, #24]
2bd66bc44:     	str	x0, [sp, #16]
2bd66bc48:     	mov	w27, #35
2bd66bc4c:     	adrp	x0, #1208320
2bd66bc50:     	add	x0, x0, #2441
2bd66bc54:     	stp	x22, x27, [sp]
2bd66bc58:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66bc5c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bc60:     	mov	x22, x0
2bd66bc64:     	mov	w23, #4
2bd66bc68:     	mov	w0, #4
2bd66bc6c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bc70:     	stp	x20, x21, [sp, #56]
2bd66bc74:     	stp	x24, x19, [sp, #40]
2bd66bc78:     	stp	x26, x25, [sp, #24]
2bd66bc7c:     	stp	x27, x0, [sp, #8]
2bd66bc80:     	adrp	x1, #1208320
2bd66bc84:     	add	x1, x1, #2527
2bd66bc88:     	str	x22, [sp]
2bd66bc8c:     	mov	w0, #3
2bd66bc90:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bc94:     	b	0x2bd66bcf0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x310>
2bd66bc98:     	ldr	x8, [sp, #88]
2bd66bc9c:     	cmp	x8, #31
2bd66bca0:     	b.ls	0x2bd66bdd4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x3f4>
2bd66bca4:     	mov	w22, #0
2bd66bca8:     	mov	w23, #8
2bd66bcac:     	b	0x2bd66bcf4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x314>
2bd66bcb0:     	stp	x20, x21, [sp, #56]
2bd66bcb4:     	adrp	x8, #1507328
2bd66bcb8:     	add	x8, x8, #1825
2bd66bcbc:     	mov	w9, #458
2bd66bcc0:     	stp	x8, x19, [sp, #40]
2bd66bcc4:     	adrp	x8, #1507328
2bd66bcc8:     	add	x8, x8, #3121
2bd66bccc:     	stp	x8, x9, [sp, #24]
2bd66bcd0:     	mov	w8, #35
2bd66bcd4:     	adrp	x1, #1208320
2bd66bcd8:     	add	x1, x1, #2527
2bd66bcdc:     	stp	x8, x0, [sp, #8]
2bd66bce0:     	str	x22, [sp]
2bd66bce4:     	mov	w0, #3
2bd66bce8:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bcec:     	mov	w23, #4
2bd66bcf0:     	mov	w22, #-1001
2bd66bcf4:     	mov	w0, #35
2bd66bcf8:     	mov	x1, x23
2bd66bcfc:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66bd00:     	cbz	w0, 0x2bd66bdb0 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x3d0>
2bd66bd04:     	mov	w0, #35
2bd66bd08:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66bd0c:     	mov	x25, x0
2bd66bd10:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bd14:     	mov	x24, x0
2bd66bd18:     	mov	x0, x23
2bd66bd1c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bd20:     	cbz	w25, 0x2bd66bd7c <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x39c>
2bd66bd24:     	mov	x25, x22
2bd66bd28:     	stp	x21, x25, [sp, #48]
2bd66bd2c:     	stp	x19, x20, [sp, #32]
2bd66bd30:     	adrp	x26, #1507328
2bd66bd34:     	add	x26, x26, #3121
2bd66bd38:     	stp	x0, x26, [sp, #16]
2bd66bd3c:     	mov	w27, #35
2bd66bd40:     	adrp	x0, #1208320
2bd66bd44:     	add	x0, x0, #2579
2bd66bd48:     	stp	x24, x27, [sp]
2bd66bd4c:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66bd50:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bd54:     	mov	x24, x0
2bd66bd58:     	mov	x0, x23
2bd66bd5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66bd60:     	stp	x21, x25, [sp, #48]
2bd66bd64:     	stp	x19, x20, [sp, #32]
2bd66bd68:     	stp	x0, x26, [sp, #16]
2bd66bd6c:     	adrp	x1, #1208320
2bd66bd70:     	add	x1, x1, #2616
2bd66bd74:     	str	x27, [sp, #8]
2bd66bd78:     	b	0x2bd66bda4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x3c4>
2bd66bd7c:     	mov	x8, x22
2bd66bd80:     	stp	x21, x8, [sp, #48]
2bd66bd84:     	stp	x19, x20, [sp, #32]
2bd66bd88:     	adrp	x8, #1507328
2bd66bd8c:     	add	x8, x8, #3121
2bd66bd90:     	stp	x0, x8, [sp, #16]
2bd66bd94:     	mov	w8, #35
2bd66bd98:     	adrp	x1, #1208320
2bd66bd9c:     	add	x1, x1, #2616
2bd66bda0:     	str	x8, [sp, #8]
2bd66bda4:     	str	x24, [sp]
2bd66bda8:     	mov	w0, #3
2bd66bdac:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bdb0:     	mov	x0, x22
2bd66bdb4:     	ldp	x29, x30, [sp, #176]
2bd66bdb8:     	ldp	x20, x19, [sp, #160]
2bd66bdbc:     	ldp	x22, x21, [sp, #144]
2bd66bdc0:     	ldp	x24, x23, [sp, #128]
2bd66bdc4:     	ldp	x26, x25, [sp, #112]
2bd66bdc8:     	ldp	x28, x27, [sp, #96]
2bd66bdcc:     	add	sp, sp, #192
2bd66bdd0:     	<unknown>
2bd66bdd4:     	mov	w23, #4
2bd66bdd8:     	mov	w0, #35
2bd66bddc:     	mov	w1, #4
2bd66bde0:     	bl	0x2bd5fae3c <__Z18AVE_Log_CheckLevelji>
2bd66bde4:     	cbz	w0, 0x2bd66bf24 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x544>
2bd66bde8:     	mov	w0, #35
2bd66bdec:     	bl	0x2bd5faf44 <__Z20AVE_Log_CheckConsolej>
2bd66bdf0:     	mov	x23, x0
2bd66bdf4:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66bdf8:     	mov	x22, x0
2bd66bdfc:     	mov	w0, #4
2bd66be00:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66be04:     	ldr	w8, [sp, #88]
2bd66be08:     	cbz	w23, 0x2bd66bedc <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x4fc>
2bd66be0c:     	mov	w24, #32
2bd66be10:     	stp	x8, x24, [sp, #72]
2bd66be14:     	stp	x20, x21, [sp, #56]
2bd66be18:     	adrp	x25, #1507328
2bd66be1c:     	add	x25, x25, #3257
2bd66be20:     	mov	w26, #475
2bd66be24:     	stp	x25, x19, [sp, #40]
2bd66be28:     	adrp	x27, #1507328
2bd66be2c:     	add	x27, x27, #3121
2bd66be30:     	stp	x27, x26, [sp, #24]
2bd66be34:     	str	x0, [sp, #16]
2bd66be38:     	mov	w28, #35
2bd66be3c:     	adrp	x0, #1507328
2bd66be40:     	add	x0, x0, #1997
2bd66be44:     	stp	x22, x28, [sp]
2bd66be48:     	bl	0x2c00fd420 <_vsnprintf+0x2c00fd420>
2bd66be4c:     	bl	0x2bd5fae04 <__Z15AVE_GetCurrTimev>
2bd66be50:     	mov	x22, x0
2bd66be54:     	mov	w23, #4
2bd66be58:     	mov	w0, #4
2bd66be5c:     	bl	0x2bd5faf14 <__Z19AVE_Log_GetLevelStri>
2bd66be60:     	ldr	x8, [sp, #88]
2bd66be64:     	stp	x8, x24, [sp, #72]
2bd66be68:     	stp	x20, x21, [sp, #56]
2bd66be6c:     	stp	x25, x19, [sp, #40]
2bd66be70:     	stp	x27, x26, [sp, #24]
2bd66be74:     	stp	x28, x0, [sp, #8]
2bd66be78:     	adrp	x1, #1507328
2bd66be7c:     	add	x1, x1, #2103
2bd66be80:     	str	x22, [sp]
2bd66be84:     	mov	w0, #3
2bd66be88:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66be8c:     	b	0x2bd66bf24 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x544>
2bd66be90:     	mov	x8, x22
2bd66be94:     	stp	x24, x8, [sp, #72]
2bd66be98:     	stp	x20, x21, [sp, #56]
2bd66be9c:     	adrp	x8, #1208320
2bd66bea0:     	add	x8, x8, #3586
2bd66bea4:     	mov	w9, #471
2bd66bea8:     	stp	x8, x19, [sp, #40]
2bd66beac:     	adrp	x8, #1507328
2bd66beb0:     	add	x8, x8, #3121
2bd66beb4:     	stp	x8, x9, [sp, #24]
2bd66beb8:     	mov	w8, #35
2bd66bebc:     	adrp	x1, #1507328
2bd66bec0:     	add	x1, x1, #3197
2bd66bec4:     	stp	x8, x0, [sp, #8]
2bd66bec8:     	str	x23, [sp]
2bd66becc:     	mov	w0, #3
2bd66bed0:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bed4:     	mov	w23, #4
2bd66bed8:     	b	0x2bd66bcf4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x314>
2bd66bedc:     	mov	w9, #32
2bd66bee0:     	stp	x8, x9, [sp, #72]
2bd66bee4:     	stp	x20, x21, [sp, #56]
2bd66bee8:     	adrp	x8, #1507328
2bd66beec:     	add	x8, x8, #3257
2bd66bef0:     	mov	w9, #475
2bd66bef4:     	stp	x8, x19, [sp, #40]
2bd66bef8:     	adrp	x8, #1507328
2bd66befc:     	add	x8, x8, #3121
2bd66bf00:     	stp	x8, x9, [sp, #24]
2bd66bf04:     	mov	w8, #35
2bd66bf08:     	adrp	x1, #1507328
2bd66bf0c:     	add	x1, x1, #2103
2bd66bf10:     	stp	x8, x0, [sp, #8]
2bd66bf14:     	str	x22, [sp]
2bd66bf18:     	mov	w0, #3
2bd66bf1c:     	bl	0x2c00f1330 <_vsnprintf+0x2c00f1330>
2bd66bf20:     	mov	w23, #4
2bd66bf24:     	mov	w22, #-1015
2bd66bf28:     	b	0x2bd66bcf4 <__Z14AVE_UC_ProcessPvP23S_AVE_UCInParam_ProcessP24S_AVE_UCOutParam_Process+0x314>

