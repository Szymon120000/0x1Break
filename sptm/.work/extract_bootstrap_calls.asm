fffffff0270dbc40: f9007fe9     	str	x9, [sp, #0xf8]
fffffff0270dbc44: 3dc03fe0     	ldr	q0, [sp, #0xf0]
fffffff0270dbc48: 3d800900     	str	q0, [x8, #0x20]
fffffff0270dbc4c: 52800600     	mov	w0, #0x30       ; =48
fffffff0270dbc50: 97ff4259     	bl	0xfffffff0270ac5b4 <__start+0xc22c>
fffffff0270dbc54: f9426a88     	ldr	x8, [x20, #0x4d0]
fffffff0270dbc58: 91401108     	add	x8, x8, #0x4, lsl #12 ; =0x4000
fffffff0270dbc5c: b0000129     	adrp	x9, 0xfffffff027100000
fffffff0270dbc60: f9045d28     	str	x8, [x9, #0x8b8]
fffffff0270dbc64: 52a00208     	mov	w8, #0x100000   ; =1048576
fffffff0270dbc68: f8683348     	ldsetl	x8, x8, [x26]
fffffff0270dbc6c: 37a049e8     	tbnz	w8, #0x14, 0xfffffff0270dc5a8 <__start+0x3c220>
fffffff0270dbc70: f8bfc348     	ldapr	x8, [x26]
fffffff0270dbc74: 37383ec8     	tbnz	w8, #0x7, 0xfffffff0270dc44c <__start+0x3c0c4>
fffffff0270dbc78: f8bfc348     	ldapr	x8, [x26]
fffffff0270dbc7c: 36a83f48     	tbz	w8, #0x15, 0xfffffff0270dc464 <__start+0x3c0dc>
fffffff0270dbc80: 52800020     	mov	w0, #0x1        ; =1
fffffff0270dbc84: 940019ba     	bl	0xfffffff0270e236c <__start+0x41fe4>
fffffff0270dbc88: 52800040     	mov	w0, #0x2        ; =2
fffffff0270dbc8c: 940019b8     	bl	0xfffffff0270e236c <__start+0x41fe4>
fffffff0270dbc90: 52800060     	mov	w0, #0x3        ; =3
fffffff0270dbc94: 940019b6     	bl	0xfffffff0270e236c <__start+0x41fe4>
fffffff0270dbc98: 528000a0     	mov	w0, #0x5        ; =5
fffffff0270dbc9c: 940019b4     	bl	0xfffffff0270e236c <__start+0x41fe4>
fffffff0270dbca0: 528000e0     	mov	w0, #0x7        ; =7
fffffff0270dbca4: 940019b2     	bl	0xfffffff0270e236c <__start+0x41fe4>
fffffff0270dbca8: 52801008     	mov	w8, #0x80       ; =128
fffffff0270dbcac: f8683348     	ldsetl	x8, x8, [x26]
fffffff0270dbcb0: 37384808     	tbnz	w8, #0x7, 0xfffffff0270dc5b0 <__start+0x3c228>
fffffff0270dbcb4: b944c381     	ldr	w1, [x28, #0x4c0]
fffffff0270dbcb8: 7100083f     	cmp	w1, #0x2
fffffff0270dbcbc: 540005e3     	b.lo	0xfffffff0270dbd78 <__start+0x3b9f0>
fffffff0270dbcc0: d0fffdb3     	adrp	x19, 0xfffffff027091000
fffffff0270dbcc4: f9426660     	ldr	x0, [x19, #0x4c8]
fffffff0270dbcc8: 90000030     	adrp	x16, 0xfffffff0270df000 <__start+0x3ec78>
fffffff0270dbccc: 913c5210     	add	x16, x16, #0xf14
fffffff0270dbcd0: d29c9fd1     	mov	x17, #0xe4fe    ; =58622
fffffff0270dbcd4: dac10230     	pacia	x16, x17
fffffff0270dbcd8: aa1003e3     	mov	x3, x16
fffffff0270dbcdc: 52800202     	mov	w2, #0x10       ; =16
fffffff0270dbce0: 97ff2ab8     	bl	0xfffffff0270a67c0 <__start+0x6438>
fffffff0270dbce4: f9426668     	ldr	x8, [x19, #0x4c8]
fffffff0270dbce8: 3940090b     	ldrb	w11, [x8, #0x2]
fffffff0270dbcec: 8b0b0d6a     	add	x10, x11, x11, lsl #3
fffffff0270dbcf0: f0fffda9     	adrp	x9, 0xfffffff027092000
fffffff0270dbcf4: 91080129     	add	x9, x9, #0x200
fffffff0270dbcf8: 8b0a112a     	add	x10, x9, x10, lsl #4
fffffff0270dbcfc: 3940054a     	ldrb	w10, [x10, #0x1]
fffffff0270dbd00: 7100195f     	cmp	w10, #0x6
fffffff0270dbd04: 54005021     	b.ne	0xfffffff0270dc708 <__start+0x3c380>
fffffff0270dbd08: b944c38a     	ldr	w10, [x28, #0x4c0]
fffffff0270dbd0c: 7100095f     	cmp	w10, #0x2
fffffff0270dbd10: 54000343     	b.lo	0xfffffff0270dbd78 <__start+0x3b9f0>
fffffff0270dbd14: 29412d0c     	ldp	w12, w11, [x8, #0x8]
fffffff0270dbd18: 12005d6b     	and	w11, w11, #0xffffff
fffffff0270dbd1c: 0b0c016e     	add	w14, w11, w12
fffffff0270dbd20: 5280002c     	mov	w12, #0x1       ; =1
