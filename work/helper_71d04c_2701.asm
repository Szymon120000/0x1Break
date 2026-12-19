0xfffffff00871d04c: hint	#34
0xfffffff00871d050: cmp	w0, #4                          ; =4
0xfffffff00871d054: mov	w8, #-1002
0xfffffff00871d058: csel	w0, wzr, w8, lo
0xfffffff00871d05c: ret
0xfffffff00871d060: hint	#34
0xfffffff00871d064: mov	w8, #-6
0xfffffff00871d068: mov	w9, #48
0xfffffff00871d06c: madd	w8, w1, w8, w9
0xfffffff00871d070: cmp	w0, w8
0xfffffff00871d074: mov	w8, #51
0xfffffff00871d078: ccmp	w0, w8, #0, ge
0xfffffff00871d07c: mov	w8, #-1018
0xfffffff00871d080: csel	w0, w8, wzr, gt
0xfffffff00871d084: ret
0xfffffff00871d088: hint	#34
0xfffffff00871d08c: mov	w8, #-6
0xfffffff00871d090: mov	w9, #48
0xfffffff00871d094: madd	w8, w1, w8, w9
0xfffffff00871d098: ldp	w9, w10, [x0]
0xfffffff00871d09c: cmp	w9, w8
0xfffffff00871d0a0: mov	w11, #51
0xfffffff00871d0a4: ccmp	w9, w11, #0, ge
0xfffffff00871d0a8: mov	w9, #-1018
0xfffffff00871d0ac: csel	w12, w9, wzr, gt
0xfffffff00871d0b0: cmp	w10, w8
0xfffffff00871d0b4: ccmp	w10, w11, #0, ge
0xfffffff00871d0b8: csel	w8, w9, wzr, gt
0xfffffff00871d0bc: add	w0, w8, w12
0xfffffff00871d0c0: ret
