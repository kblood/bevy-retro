| Made by make.py from sources with this stamp: 2eae59c23b9f42c3e6bbff41c8bbe2cb785a0ad3946ad7f7c6348aecc4b9e989
	.text
	.section	.text.f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press, @function
f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a0
.L2:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,%a1
	move.b (%a1),%d0
	move.b g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,%d1
	cmp.b %d0,%d1
	jeq .L10
	moveq #15,%d1
	and.l %d0,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,%a2
	move.b (%a2),10(%sp)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES(%d1.l*4),%a2
	move.l (%a2),%d1
	addq.b #1,%d0
	and.b #15,%d0
	move.b %d0,(%a1)
	bfextu %d1{#0:#16},%d0
	move.l %d0,%a1
	cmp.b #1,10(%sp)
	jeq .L6
	cmp.b #2,10(%sp)
	jeq .L7
	move.b %d1,15(%sp)
	move.b #2,13(%sp)
.L5:
	clr.w %d0
	move.b 13(%sp),%d2
	bfins %d2,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
.L4:
.L1:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L6:
	clr.b 13(%sp)
	clr.w %d0
	move.b 13(%sp),%d2
	bfins %d2,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
	jra .L1
.L10:
	st (%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L7:
	move.b #1,13(%sp)
	clr.w %d0
	move.b 13(%sp),%d2
	bfins %d2,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
	jra .L1
	.size	f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press, .-f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause:
	subq.l #8,%sp
	movem.l #8198,-(%sp)
	move.l 24(%sp),%a5
.L12:
	cmp.w #2,(%a5)
	jeq .L11
	tst.l 46(%a5)
	jeq .L11
	cmp.b #-2,28(%a5)
	jeq .L23
.L13:
.L11:
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
.L23:
	move.l 28(%sp),%a0
	tst.l 2(%a0)
	jne .L14
	move.l 6(%a0),%a1
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	not.b %d1
	and.l %d0,%d1
	cmp.b #28,%d0
	jeq .L17
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L18
	tst.l %d1
	jeq .L19
	move.b %d0,15(%sp)
	moveq #3,%d1
.L15:
	clr.w %d0
	bfins %d1,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
.L24:
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
.L14:
	move.l 28(%sp),%a0
	move.b (%a0),%d1
	move.b 1(%a0),15(%sp)
	clr.w %d0
	bfins %d1,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
	jra .L24
.L18:
	clr.b %d1
	move.b #29,15(%sp)
	clr.w %d0
	bfins %d1,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
	jra .L24
.L17:
	moveq #1,%d1
	move.b #28,15(%sp)
	clr.w %d0
	bfins %d1,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
	jra .L24
.L19:
	st %d1
	clr.w %d0
	bfins %d1,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
	jra .L24
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause
	.section	.text.unlikely.f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt,"ax",@progbits
	.align	2
	.type	f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt, @function
f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt:
	subq.l #4,%sp
.L26:
	move.l 8(%sp),%a0
	move.l 8(%a0),(%sp)
.L27:
	moveq #12,%d0
.L28:
	subq.l #1,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.l (%sp),%d1
	jne .L31
	move.w #15,%a0
	jra .L29
.L31:
	move.w #3840,%a0
.L29:
	move.l #60000,%d1
.L30:
	move.w %a0,14676352
	subq.l #1,%d1
	jne .L30
	tst.l %d0
	jne .L28
	jra .L27
	.size	f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt, .-f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far:
	move.l %d2,-(%sp)
.L36:
	move.w 10(%sp),%a0
	sub.w 18(%sp),%a0
	move.l %a0,%d1
	move.w 14(%sp),%a0
	sub.w 22(%sp),%a0
	move.l %a0,%d0
	muls.l %d1,%d1
	muls.l %d0,%d0
	add.l %d0,%d1
	move.l #1073741824,%d2
.L37:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L37
	tst.l %d0
	jeq .L35
	move.l %d0,%d2
	clr.l %d0
.L40:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d0
	cmp.l %d1,%a0
	jhi .L39
	add.l %d2,%d0
	sub.l %a0,%d1
.L39:
	lsr.l #2,%d2
	jne .L40
.L38:
.L35:
	move.l (%sp)+,%d2
	rts
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far, .-f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	.section	.text.f__RNvNtCs1svuU70v26n_9ami_rules4walk4near,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1svuU70v26n_9ami_rules4walk4near, @function
f__RNvNtCs1svuU70v26n_9ami_rules4walk4near:
	lea (-20,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 38(%sp),16(%sp)
	move.w 46(%sp),12(%sp)
	move.w 54(%sp),8(%sp)
.L49:
	move.w 50(%sp),%a1
	move.w 42(%sp),%d1
	ext.l %d1
	move.w 34(%sp),%a0
	move.l %a1,%d0
	cmp.l %a1,%d1
	jge .L51
	move.l %d1,%d0
.L51:
	subq.l #3,%d0
	cmp.l %d0,%a0
	jlt .L62
	move.l %a1,%d0
	cmp.l %a1,%d1
	jgt .L65
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L62
.L71:
	move.w 8(%sp),%a2
	move.l %a2,8(%sp)
	move.w 12(%sp),%a2
	move.l %a2,12(%sp)
	move.w 16(%sp),%a2
	move.l %a2,16(%sp)
	move.l 8(%sp),%d0
	cmp.l 12(%sp),%d0
	jgt .L66
.L53:
	subq.l #3,%d0
	cmp.l 16(%sp),%d0
	jgt .L62
	move.l 8(%sp),%d0
	cmp.l 12(%sp),%d0
	jlt .L67
	addq.l #3,%d0
	cmp.l 16(%sp),%d0
	jlt .L62
.L72:
	move.l %a1,%a2
	sub.l %d1,%a2
	move.l %a2,24(%sp)
	move.l 8(%sp),%a2
	sub.l 12(%sp),%a2
	move.l %a2,20(%sp)
	sub.l %d1,%a0
	move.l %a0,%d0
	muls.l 20(%sp),%d0
	move.l 12(%sp),%a0
	sub.l 16(%sp),%a0
	move.l %a0,%d2
	muls.l 24(%sp),%d2
	add.l %d2,%d0
	jmi .L68
	tst.l 24(%sp)
	jlt .L69
.L56:
	tst.l 20(%sp)
	jlt .L70
.L57:
	move.l 24(%sp),%d1
	cmp.l 20(%sp),%d1
	jcc .L58
	move.l 20(%sp),%d1
.L58:
	move.l %d1,%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	sge %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (20,%sp),%sp
	rts
.L62:
	clr.b %d0
.L50:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (20,%sp),%sp
	rts
.L65:
	move.l %d1,%d0
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L62
	jra .L71
.L66:
	move.l 12(%sp),%d0
	jra .L53
.L67:
	move.l 12(%sp),%d0
	addq.l #3,%d0
	cmp.l 16(%sp),%d0
	jlt .L62
	jra .L72
.L70:
	move.l 12(%sp),%a0
	sub.l 8(%sp),%a0
	move.l %a0,20(%sp)
	jra .L57
.L69:
	sub.l %a1,%d1
	move.l %d1,24(%sp)
	tst.l 20(%sp)
	jge .L57
	jra .L70
.L68:
	neg.l %d0
	tst.l 24(%sp)
	jge .L56
	jra .L69
	.size	f__RNvNtCs1svuU70v26n_9ami_rules4walk4near, .-f__RNvNtCs1svuU70v26n_9ami_rules4walk4near
	.section	.text.f__RNvNtCs1svuU70v26n_9ami_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1svuU70v26n_9ami_rules4walk5along, @function
f__RNvNtCs1svuU70v26n_9ami_rules4walk5along:
	movem.l #12336,-(%sp)
.L74:
	move.w 30(%sp),%a3
	move.w 38(%sp),%a0
	move.l %a0,%d1
	sub.l %a3,%d1
	move.w 34(%sp),%a2
	move.w 42(%sp),%a0
	sub.l %a2,%a0
	move.l %a0,%d0
	move.l %a0,%d2
	muls.l %d0,%d0
	move.l %d0,%a1
	move.l %d1,%d0
	muls.l %d1,%d0
	add.l %a1,%d0
	jmi .L75
	move.w 22(%sp),%a1
	sub.l %a3,%a1
	move.l %a1,%d3
	muls.l %d3,%d1
	move.w 26(%sp),%a1
	sub.l %a2,%a1
	move.l %a1,%d3
	muls.l %d2,%d3
	move.l %d3,%a0
	add.l %d1,%a0
	tst.l %a0
	jlt .L92
	move.l %d0,%d1
	cmp.l %d0,%a0
	jcs .L93
.L76:
	cmp.l #65535,%d0
	jhi .L79
.L80:
	tst.l %d0
	jne .L82
.L81:
	movem.l (%sp)+,#3084
	rts
.L79:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L79
.L82:
	moveq #14,%d2
	lsl.l %d2,%d1
	move.l %d1,%d3
	divu.l %d0,%d3
	move.l %d3,%d0
	movem.l (%sp)+,#3084
	rts
.L93:
	move.l %a0,%d1
	jra .L76
.L92:
	clr.l %d1
	jra .L76
.L75:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_35
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtCs1svuU70v26n_9ami_rules4walk5along, .-f__RNvNtCs1svuU70v26n_9ami_rules4walk5along
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read:
	subq.l #8,%sp
	movem.l #12326,-(%sp)
	move.l %a0,%a2
	move.l 36(%sp),%a5
.L95:
	tst.l 32(%sp)
	jne .L96
	tst.l %a5
	jeq .L111
	move.w #2,28(%a5)
	clr.b 30(%a5)
	move.l 40(%sp),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	move.l %d0,44(%a5)
	move.l 44(%sp),40(%a5)
	move.l 48(%sp),36(%a5)
	moveq #4,%d0
	move.l %d0,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l %a5,%a1
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l %a5,%a1
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	not.b %d1
	and.l %d0,%d1
	cmp.b #28,%d0
	jeq .L104
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L105
	tst.l %d1
	jne .L106
	move.l 32(%a5),%d0
	st %d2
.L97:
	bfextu %d0{#0:#8},%d1
.L102:
	move.b %d2,(%a2)
	move.b %d1,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L96:
	move.l 40(%sp),%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a5
	move.l (%a5),%a6
	move.l 32(%sp),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L100
	move.l (%a5),%a6
	move.l 32(%sp),%d1
	move.l 44(%sp),%d2
	move.l 48(%sp),%d3
	jsr -42(%a6)
	cmp.l %d3,%d0
	jeq .L107
.L100:
	moveq #3,%d2
	st %d1
	move.b %d2,(%a2)
	move.b %d1,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L111:
	clr.b %d2
	bfextu %d0{#0:#8},%d1
	jra .L102
.L107:
	st %d2
	st %d1
	move.b %d2,(%a2)
	move.b %d1,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L105:
	clr.b %d2
.L101:
	moveq #24,%d1
	lsl.l %d1,%d0
.L112:
	bfextu %d0{#0:#8},%d1
	jra .L102
.L104:
	moveq #1,%d2
	moveq #24,%d1
	lsl.l %d1,%d0
	jra .L112
.L106:
	moveq #3,%d2
	moveq #24,%d1
	lsl.l %d1,%d0
	jra .L112
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	.section	.text.f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait, @function
f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait:
.L114:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L113
	move.w #-31744,14676118
.L116:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L116
	move.w #1024,14676118
.L115:
.L113:
	rts
	.size	f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait, .-f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	.section	.text.unlikely.f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero:
.L124:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_12_llvm_15676578449835103992
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw, @function
f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw:
	lea (-44,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 90(%sp),%d5
	move.w 94(%sp),%d6
.L126:
	move.l 84(%sp),%a3
	move.l 12(%a3),%d3
	move.w %d5,%d0
	asr.w #4,%d0
	and.w #15,%d5
	move.w %d0,%d4
	add.w %d3,%d4
	cmp.w #-1,%d0
	jlt .L161
	clr.w 48(%sp)
	move.w #-1,%a1
.L127:
	move.l 80(%sp),%a0
	move.l 16(%a0),%d2
	tst.w %d5
	sne %d1
	ext.w %d1
	move.w %d1,%a2
	move.w %d2,%d1
	moveq #15,%d7
	lsr.w %d7,%d1
	add.w %d2,%d1
	asr.w #1,%d1
	move.w %d4,%a0
	sub.w %a2,%a0
	cmp.w %a0,%d1
	jge .L128
	move.w %d1,%a0
.L128:
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	move.w %a2,%d1
	cmp.w %a0,%d1
	jge .L125
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,40(%sp)
	jmi .L162
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jlt .L163
.L131:
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L125
.L165:
	moveq #12,%d1
	lsl.w %d1,%d5
	cmp.w %a0,%d4
	jge .L136
	move.l #-65536,68(%sp)
.L133:
	sub.w %d0,%a0
	move.w %a0,%d7
	add.w %a1,%d7
	move.w %d7,58(%sp)
	move.l 80(%sp),%a0
	move.l (%a0),72(%sp)
	move.l 12(%a0),32(%sp)
	move.l %d3,%d7
	add.l %d7,%d7
	move.l %d7,60(%sp)
	move.w 58(%sp),%d4
	add.l %d4,%d4
	move.l 32(%sp),%d7
	muls.l %d2,%d7
	move.l %d7,64(%sp)
	sub.l %d4,%d7
	move.l %d7,52(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w %d5,%d0
	or.w #4042,%d0
	move.w %d0,14676032
	move.w %d5,14676034
	move.l 68(%sp),14676036
	move.l 60(%sp),%d0
	sub.l %d4,%d0
	move.w %d0,14676068
	move.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	sub.l %d4,%d0
	move.l #14676066,%a0
	move.w %d0,(%a0)
	move.w %d7,14676064
	move.w 54(%sp),14676070
	tst.l 32(%sp)
	jeq .L125
	move.w 48(%sp),%d0
	lsl.w #1,%d0
	and.l #65535,%d0
	move.l %d0,48(%sp)
	move.w 40(%sp),%d0
	ext.l %d0
	muls.l 60(%sp),%d0
	move.l %d0,40(%sp)
	move.l 84(%sp),%a3
	add.l 8(%a3),%d0
	move.l 48(%sp),%d5
	add.l %d0,%d5
	move.w 44(%sp),%d0
	sub.w %d6,%d0
	lsl.w #6,%d0
	or.w 58(%sp),%d0
	move.w %d0,56(%sp)
	move.l (%a3),44(%sp)
	move.l 4(%a3),52(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w %d6,%d0
	ext.l %d0
	muls.l 64(%sp),%d0
	move.l 72(%sp),%a0
	add.l %d0,%a0
	lea (%a0,%a2.w*2),%a2
	move.l 40(%sp),%d0
	lsl.l #2,%d0
	add.l 40(%sp),%d0
	add.l 44(%sp),%d0
	add.l 48(%sp),%d0
	move.l #14676040,%a0
	move.l %a2,(%a0)
	move.l #14676044,%a3
	move.l %d0,(%a3)
	move.l #14676048,%a0
	move.l %d5,(%a0)
	move.l #14676052,%a3
	move.l %a2,(%a3)
	move.l #14676056,%a0
	move.w 56(%sp),(%a0)
	moveq #1,%d1
	cmp.l 32(%sp),%d1
	jne .L164
.L125:
	movem.l (%sp)+,#3324
	lea (44,%sp),%sp
	rts
.L163:
	move.w %d1,44(%sp)
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L125
	jra .L165
.L162:
	clr.w 40(%sp)
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jge .L131
	jra .L163
.L161:
	move.w %d0,%d7
	not.w %d7
	move.w %d7,48(%sp)
	move.w %d0,%a1
	jra .L127
.L136:
	moveq #-1,%d1
	move.l %d1,68(%sp)
	jra .L133
.L164:
	add.l %d2,%a2
	add.l 60(%sp),%d0
	move.l %d0,36(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l #14676040,%a0
	move.l %a2,(%a0)
	move.l #14676044,%a3
	move.l 36(%sp),(%a3)
	move.l #14676048,%a0
	move.l %d5,(%a0)
	move.l #14676052,%a3
	move.l %a2,(%a3)
	move.l #14676056,%a0
	move.w 56(%sp),(%a0)
	moveq #2,%d0
	cmp.l 32(%sp),%d0
	jeq .L125
	add.l %d2,%a2
	move.l 60(%sp),%d7
	add.l 36(%sp),%d7
	move.l %d7,36(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l #14676040,%a0
	move.l %a2,(%a0)
	move.l #14676044,%a3
	move.l %d7,(%a3)
	move.l #14676048,%a0
	move.l %d5,(%a0)
	move.l #14676052,%a3
	move.l %a2,(%a3)
	move.l #14676056,%a0
	move.w 56(%sp),(%a0)
	moveq #3,%d0
	cmp.l 32(%sp),%d0
	jeq .L125
	add.l %d2,%a2
	move.l 60(%sp),%d1
	add.l %d7,%d1
	move.l %d1,36(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l #14676040,%a0
	move.l %a2,(%a0)
	move.l #14676044,%a3
	move.l 36(%sp),(%a3)
	move.l #14676048,%a0
	move.l %d5,(%a0)
	move.l #14676052,%a3
	move.l %a2,(%a3)
	move.l #14676056,%a0
	move.w 56(%sp),(%a0)
	moveq #4,%d0
	cmp.l 32(%sp),%d0
	jeq .L125
	add.l %d2,%a2
	move.l %a2,44(%sp)
	move.l 36(%sp),%a2
	add.l 60(%sp),%a2
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l #14676040,%a0
	move.l 44(%sp),(%a0)
	move.l #14676044,%a3
	move.l %a2,(%a3)
	move.l #14676048,%a0
	move.l %d5,(%a0)
	move.l #14676052,%a3
	move.l 44(%sp),(%a3)
	move.l #14676056,%a0
	move.w 56(%sp),(%a0)
	moveq #5,%d0
	cmp.l 32(%sp),%d0
	jeq .L125
	move.l 40(%sp),%d0
	add.l %d0,%d0
	add.l 40(%sp),%d0
	add.l 52(%sp),%d0
	move.l %d0,%a2
	add.l 48(%sp),%a2
	add.l 60(%sp),%d3
	add.l %d3,%d3
	sub.l %d4,%d3
	move.l %d3,36(%sp)
	move.l 44(%sp),%d3
	add.l %d2,%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l #14676066,%a0
	move.w 38(%sp),(%a0)
	move.l #14676040,%a3
	move.l %d3,(%a3)
	move.l #14676044,%a0
	move.l %a2,(%a0)
	move.l #14676048,%a3
	move.l %d5,(%a3)
	move.l #14676052,%a0
	move.l %d3,(%a0)
	move.l #14676056,%a3
	move.w 56(%sp),(%a3)
	moveq #6,%d0
	cmp.l 32(%sp),%d0
	jeq .L125
	moveq #6,%d4
	move.l 32(%sp),%d6
.L134:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jeq .L125
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jne .L134
	jra .L125
	.size	f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw, .-f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw
	.section	.text.f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip, @function
f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip:
	lea (-28,%sp),%sp
	movem.l #16160,-(%sp)
	move.l 60(%sp),%a0
	move.w 82(%sp),%d2
	move.w 86(%sp),%d6
	move.b 91(%sp),%d4
.L167:
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,%a2
	and.w #15,%d2
	move.w %d0,%d5
	add.w 74(%sp),%d5
	moveq #-1,%d1
	cmp.w %d0,%d1
	jgt .L185
	clr.w 38(%sp)
	move.w #-1,%a1
.L168:
	move.l 16(%a0),%d3
	tst.w %d2
	sne %d7
	ext.w %d7
	move.w %d3,%d0
	moveq #15,%d1
	lsr.w %d1,%d0
	add.w %d3,%d0
	asr.w #1,%d0
	move.w %d5,%d1
	sub.w %d7,%d1
	cmp.w %d1,%d0
	jge .L169
	move.w %d0,%d1
.L169:
	move.w %a2,%d0
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	cmp.w %a2,%d1
	jle .L166
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,28(%sp)
	jmi .L186
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jlt .L187
.L172:
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L166
.L188:
	cmp.w %d1,%d5
	jge .L178
	move.l #-65536,48(%sp)
.L174:
	sub.w %d0,%d1
	add.w %a1,%d1
	move.w %d1,46(%sp)
	move.l (%a0),52(%sp)
	move.l 12(%a0),32(%sp)
	move.l 32(%sp),%d6
	muls.l %d3,%d6
	move.w %d1,%d5
	add.l %d5,%d5
	move.l %d6,%d0
	sub.l %d5,%d0
	move.l %d0,40(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.l 48(%sp),14676036
	move.l 68(%sp),%d0
	sub.l %d5,%d0
	move.w %d0,14676068
	move.w 42(%sp),14676064
	move.w 42(%sp),14676070
	tst.l 32(%sp)
	jeq .L166
	move.w 28(%sp),%d0
	ext.l %d0
	muls.l 68(%sp),%d0
	add.l 64(%sp),%d0
	move.w 38(%sp),%d1
	lsl.w #1,%d1
	and.l #65535,%d1
	add.l %d1,%d0
	move.l %d0,28(%sp)
	moveq #12,%d1
	lsl.w %d1,%d2
	or.w #2816,%d2
	move.w %d7,%d0
	ext.l %d0
	muls.l %d6,%d0
	move.l 52(%sp),%a0
	add.l %d0,%a0
	lea (%a0,%a2.w*2),%a2
	move.w 36(%sp),%d6
	sub.w %d7,%d6
	lsl.w #6,%d6
	or.w 46(%sp),%d6
	clr.l %d5
	move.w %d6,%d0
	move.w %d2,%d6
	move.w %d0,%d2
.L175:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L179
	moveq #10,%d0
	or.w %d6,%d0
	move.w %d0,14676032
	move.l %a2,14676040
	move.l 28(%sp),14676048
	move.l %a2,14676052
	move.w %d2,14676056
	add.l %d3,%a2
	addq.l #1,%d5
	cmp.l 32(%sp),%d5
	jne .L175
.L166:
	movem.l (%sp)+,#1276
	lea (28,%sp),%sp
	rts
.L187:
	move.w %d7,36(%sp)
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L166
	jra .L188
.L186:
	clr.w 28(%sp)
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jge .L172
	jra .L187
.L185:
	not.w %d0
	move.w %d0,38(%sp)
	move.w %a2,%a1
	jra .L168
.L178:
	moveq #-1,%d5
	move.l %d5,48(%sp)
	jra .L174
.L179:
	move.w #250,%d0
	or.w %d6,%d0
	move.w %d0,14676032
	move.l %a2,14676040
	move.l 28(%sp),14676048
	move.l %a2,14676052
	move.w %d2,14676056
	add.l %d3,%a2
	addq.l #1,%d5
	cmp.l 32(%sp),%d5
	jne .L175
	jra .L166
	.size	f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip, .-f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L190:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L225
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L192
	clr.l 12(%a2)
	move.l %d1,%d0
	clr.l %d2
.L192:
	move.l (%a2),%a0
	cmp.l 4(%a0),%d0
	jls .L193
	cmp.l 8(%a0),%d2
	jcc .L193
	clr.l (%a0)
.L193:
	cmp.l 44(%a0),%d0
	jls .L194
	cmp.l 48(%a0),%d2
	jcc .L194
	clr.l 40(%a0)
.L194:
	cmp.l 84(%a0),%d0
	jls .L195
	cmp.l 88(%a0),%d2
	jcc .L195
	clr.l 80(%a0)
.L195:
	cmp.l 124(%a0),%d0
	jls .L196
	cmp.l 128(%a0),%d2
	jcc .L196
	clr.l 120(%a0)
.L196:
	cmp.l 164(%a0),%d0
	jls .L197
	cmp.l 168(%a0),%d2
	jcc .L197
	clr.l 160(%a0)
.L197:
	cmp.l 204(%a0),%d0
	jls .L198
	cmp.l 208(%a0),%d2
	jcc .L198
	clr.l 200(%a0)
.L198:
	cmp.l 244(%a0),%d0
	jls .L199
	cmp.l 248(%a0),%d2
	jcc .L199
	clr.l 240(%a0)
.L199:
	cmp.l 284(%a0),%d0
	jls .L200
	cmp.l 288(%a0),%d2
	jcc .L200
	clr.l 280(%a0)
.L200:
	cmp.l 324(%a0),%d0
	jls .L201
	cmp.l 328(%a0),%d2
	jcc .L201
	clr.l 320(%a0)
.L201:
	cmp.l 364(%a0),%d0
	jls .L202
	cmp.l 368(%a0),%d2
	jcc .L202
	clr.l 360(%a0)
.L202:
	cmp.l 404(%a0),%d0
	jls .L203
	cmp.l 408(%a0),%d2
	jcc .L203
	clr.l 400(%a0)
.L203:
	cmp.l 444(%a0),%d0
	jls .L204
	cmp.l 448(%a0),%d2
	jcc .L204
	clr.l 440(%a0)
.L204:
	cmp.l 484(%a0),%d0
	jls .L205
	cmp.l 488(%a0),%d2
	jcc .L205
	clr.l 480(%a0)
.L205:
	cmp.l 524(%a0),%d0
	jls .L206
	cmp.l 528(%a0),%d2
	jcc .L206
	clr.l 520(%a0)
.L206:
	cmp.l 564(%a0),%d0
	jls .L207
	cmp.l 568(%a0),%d2
	jcc .L207
	clr.l 560(%a0)
.L207:
	cmp.l 604(%a0),%d0
	jls .L208
	cmp.l 608(%a0),%d2
	jcc .L208
	clr.l 600(%a0)
.L208:
	cmp.l 644(%a0),%d0
	jls .L209
	cmp.l 648(%a0),%d2
	jcc .L209
	clr.l 640(%a0)
.L209:
	cmp.l 684(%a0),%d0
	jls .L210
	cmp.l 688(%a0),%d2
	jcc .L210
	clr.l 680(%a0)
.L210:
	cmp.l 724(%a0),%d0
	jls .L211
	cmp.l 728(%a0),%d2
	jcc .L211
	clr.l 720(%a0)
.L211:
	cmp.l 764(%a0),%d0
	jls .L212
	cmp.l 768(%a0),%d2
	jcc .L212
	clr.l 760(%a0)
.L212:
	cmp.l 804(%a0),%d0
	jls .L213
	cmp.l 808(%a0),%d2
	jcc .L213
	clr.l 800(%a0)
.L213:
	cmp.l 844(%a0),%d0
	jls .L214
	cmp.l 848(%a0),%d2
	jcc .L214
	clr.l 840(%a0)
.L214:
	cmp.l 884(%a0),%d0
	jls .L215
	cmp.l 888(%a0),%d2
	jcc .L215
	clr.l 880(%a0)
.L215:
	cmp.l 924(%a0),%d0
	jls .L216
	cmp.l 928(%a0),%d2
	jcc .L216
	clr.l 920(%a0)
.L216:
	cmp.l 964(%a0),%d0
	jls .L217
	cmp.l 968(%a0),%d2
	jcc .L217
	clr.l 960(%a0)
.L217:
	cmp.l 1004(%a0),%d0
	jls .L218
	cmp.l 1008(%a0),%d2
	jcc .L218
	clr.l 1000(%a0)
.L218:
	cmp.l 1044(%a0),%d0
	jls .L219
	cmp.l 1048(%a0),%d2
	jcc .L219
	clr.l 1040(%a0)
.L219:
	cmp.l 1084(%a0),%d0
	jls .L220
	cmp.l 1088(%a0),%d2
	jcc .L220
	clr.l 1080(%a0)
.L220:
	cmp.l 1124(%a0),%d0
	jls .L221
	cmp.l 1128(%a0),%d2
	jcc .L221
	clr.l 1120(%a0)
.L221:
	cmp.l 1164(%a0),%d0
	jls .L222
	cmp.l 1168(%a0),%d2
	jcc .L222
	clr.l 1160(%a0)
.L222:
	cmp.l 1204(%a0),%d0
	jls .L223
	cmp.l 1208(%a0),%d2
	jcc .L223
	clr.l 1200(%a0)
.L223:
	cmp.l 1244(%a0),%d0
	jls .L224
	cmp.l 1248(%a0),%d2
	jcc .L224
	clr.l 1240(%a0)
.L224:
	move.l 16(%a2),%d1
	addq.l #1,%d1
	moveq #31,%d3
	and.l %d1,%d3
	move.l %d3,16(%a2)
	move.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	lsl.l #3,%d1
	move.l %d2,4(%a0,%d1.l)
	move.l %d0,8(%a0,%d1.l)
	move.l %d0,12(%a2)
	addq.l #1,24(%a2)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L191:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L225:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place
	.section	.text.f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow, @function
f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d3
.L229:
	clr.w %d2
	bfins %d3,%d2{#16:#8}
	move.b 31(%sp),%d2
	moveq #4,%d1
	move.l %d1,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w %d2,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202
	tst.b %d3
	jne .L230
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38
.L230:
	moveq #4,%d0
	move.l %d0,12(%sp)
	moveq #12,%d0
	add.l %sp,%d0
	move.l 12(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#16396
	addq.l #8,%sp
	rts
	.size	f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow, .-f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
.L234:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L235
	cmp.l %d2,%d1
	jcc .L237
	move.b (%a1,%d1.l),%d0
.L239:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L240:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	tst.b %d0
	sne %d0
	neg.b %d0
	move.l 20(%sp),%a0
	move.b %d0,(%a0)
	movem.l (%sp)+,#1036
	rts
.L235:
	cmp.l %d2,%d1
	jcs .L238
.L237:
	lea (14,%a0),%a2
	clr.b %d2
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	tst.b %d0
	sne %d0
	neg.b %d0
	move.l 20(%sp),%a0
	move.b %d0,(%a0)
	movem.l (%sp)+,#1036
	rts
.L238:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L240
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L244:
	move.b (%a1),26(%sp)
	move.b 1(%a1),27(%sp)
	move.l 2(%a0),%a2
	move.l 6(%a0),%a5
	move.l 10(%a0),%d0
	move.b 14(%a0),%d1
	move.l %d0,%d2
	addq.l #2,%d2
	move.w (%a0),%d3
	lea (26,%sp),%a3
	move.l %a3,22(%sp)
	btst #0,%d3
	jne .L245
.L246:
	cmp.l %a5,%d0
	jcc .L262
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L253
.L251:
	move.b %d1,14(%a0)
	move.l %d0,10(%a0)
	clr.w %d0
	move.b 26(%sp),%d1
	bfins %d1,%d0{#16:#8}
	move.b 27(%sp),%d0
	move.w %d0,(%a1)
	movem.l (%sp)+,#11276
	addq.l #8,%sp
	rts
.L263:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L251
.L252:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L245:
	cmp.l %a5,%d0
	jcc .L263
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L252
	move.b %d1,14(%a0)
	move.l %d0,10(%a0)
	clr.w %d0
	move.b 26(%sp),%d1
	bfins %d1,%d0{#16:#8}
	move.b 27(%sp),%d0
	move.w %d0,(%a1)
	movem.l (%sp)+,#11276
	addq.l #8,%sp
	rts
.L262:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L251
.L253:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L246
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L265:
	move.l 32(%sp),%a0
	move.l (%a0),20(%sp)
	move.l 2(%a1),%a2
	move.l 6(%a1),%d1
	move.l 10(%a1),%a0
	move.b 14(%a1),%d2
	move.l %a0,%d0
	addq.l #4,%d0
	move.w (%a1),%d3
	lea (20,%sp),%a5
	sub.l %a0,%a5
	btst #0,%d3
	jne .L266
.L267:
	cmp.l %d1,%a0
	jcc .L282
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L267
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L283:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L275
	clr.b %d2
.L266:
	cmp.l %d1,%a0
	jcc .L283
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L266
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L282:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L275
	clr.b %d2
	jra .L267
.L275:
	clr.b %d2
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.l 16(%sp),%a1
.L285:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L286
	cmp.l %d0,%d1
	jcc .L288
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L290:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L291:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L284
	clr.b (%a1)
	clr.b 14(%a0)
.L292:
.L284:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L286:
	cmp.l %d0,%d1
	jcs .L289
.L288:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L291
.L289:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L291
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner:
.L296:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCs3dlSpZns4vv_10ami_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCs3dlSpZns4vv_10ami_screen14vertical_blank, @function
f__RNvCs3dlSpZns4vv_10ami_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L298:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%a0
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%d1
	move.b g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_0_llvm_5696630087993398746,%d0
	move.b g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_1_llvm_5696630087993398746,%d2
	move.w %d2,%a1
	move.b g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746,%d2
	tst.b %d2
	jeq .L301
	add.w #44,%d1
	move.w %a1,%d3
	clr.w %d2
	move.b %d3,%d2
	sub.w %d2,%d1
	move.w %d1,%a1
	lea (16,%a1),%a1
	lea (128,%a0),%a0
	and.w #255,%d0
	sub.w %d0,%a0
	move.w %d1,%d0
	lsl.w #8,%d0
	move.w %a0,%d2
	lsr.w #1,%d2
	or.w %d0,%d2
	move.w %d1,%d0
	lsr.w #6,%d0
	and.w #1020,%d0
	move.w %a1,%d1
	lsl.w #8,%d1
	or.w %d1,%d0
	move.w %a0,%d1
	and.w #1,%d1
	or.w %d1,%d0
	move.w %a1,%d1
	lsr.w #7,%d1
	and.w #510,%d1
	or.w %d1,%d0
.L299:
	move.l g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer6SPRITE_0_llvm_5696630087993398746,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992,%d0
	tst.l %d0
	jeq .L297
	move.l %d0,14676096
	clr.w 14676104
	clr.l g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992
.L300:
.L297:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L301:
	clr.w %d0
	clr.w %d2
	jra .L299
	.size	f__RNvCs3dlSpZns4vv_10ami_screen14vertical_blank, .-f__RNvCs3dlSpZns4vv_10ami_screen14vertical_blank
	.section	.text.f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen5clear,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen5clear, @function
f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen5clear:
	movem.l #14394,-(%sp)
	move.l 32(%sp),%a3
.L308:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a4
	move.l (%a4),%a6
	jsr -456(%a6)
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,%a2
	jsr (%a2)
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l 28(%a3),%d4
	move.l 24(%a3),%d3
	move.l %d4,%d0
	muls.l %d3,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L309
	move.l 12(%a3),%a6
	clr.l %d2
.L310:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a6,14676040
	move.l %a6,14676052
	move.w #4628,14676056
	add.l %d4,%a6
	cmp.l %d3,%d2
	jne .L310
.L309:
	jsr (%a2)
	move.l (%a4),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	pea 168(%a3)
	jsr memset
	lea (12,%sp),%sp
	movem.l (%sp)+,#23580
	rts
	.size	f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen5clear, .-f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen5clear
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen4icon,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen4icon, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen4icon:
	link.w %a5,#-28
	movem.l #15418,-(%sp)
	move.w 18(%a5),-24(%a5)
	move.w 22(%a5),-22(%a5)
.L318:
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,%a2
	jsr (%a2)
	move.l 8(%a5),%a0
	move.l 32(%a0),-28(%a5)
	pea 400.w
	move.l 12(%a5),-(%sp)
	move.l -28(%a5),-(%sp)
	jsr memcpy
	move.l -28(%a5),%d2
	add.l #400,%d2
	move.l -28(%a5),-20(%a5)
	clr.l -16(%a5)
	move.l %d2,-12(%a5)
	moveq #2,%d0
	move.l %d0,-8(%a5)
	moveq #20,%d1
	move.l %d1,-4(%a5)
	jsr (%a2)
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #16,14676068
	move.w #16,14676066
	move.l #14676064,%a0
	move.w #16,(%a0)
	clr.w 14676070
	move.l -28(%a5),%a3
	addq.l #8,%a3
	move.l -28(%a5),%a4
	addq.l #4,%a4
	jsr (%a2)
	move.l #14676048,%a1
	move.l -28(%a5),(%a1)
	move.l #14676044,%a0
	move.l %a4,(%a0)
	move.l #14676040,%a6
	move.l %a3,(%a6)
	move.l #14676052,%a4
	move.l %d2,(%a4)
	move.l #14676056,%a3
	move.w #1282,(%a3)
	jsr (%a2)
	move.w #12,%a0
	add.l -28(%a5),%a0
	move.l #14676048,%a1
	move.l %a0,(%a1)
	move.w #16,%a0
	add.l -28(%a5),%a0
	move.l #14676044,%a1
	move.l %a0,(%a1)
	move.l #14676064,%a0
	clr.w (%a0)
	move.l %d2,(%a6)
	move.l %d2,(%a4)
	move.w #1282,(%a3)
	move.w -22(%a5),-(%sp)
	clr.w -(%sp)
	move.w -24(%a5),-(%sp)
	clr.w -(%sp)
	pea -20(%a5)
	move.l 8(%a5),%a1
	pea 12(%a1)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw
	lea (28,%sp),%sp
	movem.l -60(%a5),#23612
	unlk %a5
	rts
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen4icon, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen4icon
	.section	.text.f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem, @function
f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem:
	lea (-12,%sp),%sp
	movem.l #16172,-(%sp)
	move.l 52(%sp),%a2
	move.l 56(%sp),%d0
	move.l 60(%sp),%d1
	move.l 64(%sp),%a0
	move.l 68(%sp),%a1
.L321:
	move.l %d0,%d3
	clr.l %d2
	move.l %d3,%a5
	move.l %a1,%d6
	move.l %a0,%d5
	clr.l %d4
	tst.l %a1
	jeq .L322
	move.l %d4,%d7
	or.l %d5,%d7
	jne .L322
	move.l %d2,%d4
	or.l %d3,%d4
	jne .L364
	move.l %d1,%d7
	divul.l %d6,%d6:%d7
	sub.l %a4,%a4
	move.l %d6,%d1
	clr.l %d0
.L325:
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L322:
	move.l %d2,%d6
	or.l %d3,%d6
	jeq .L344
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L344
	bfffo %d5{#0:#0},%d2
	move.l %a5,%d4
	bfffo %d4{#0:#0},%d3
	sub.l %d3,%d2
	moveq #63,%d3
	and.l %d2,%d3
	moveq #-32,%d6
	add.l %d3,%d6
	jmi .L327
	move.l %a1,%d4
	lsl.l %d6,%d4
	clr.l %d5
	and.l #31,%d2
	moveq #1,%d6
	lsl.l %d2,%d6
	clr.l %d7
.L329:
	move.l %d0,%d2
	move.l %d1,%d3
	sub.l %d5,%d3
	subx.l %d4,%d2
	jmi .L332
	or.l %d6,%d7
	move.l %a0,%d0
	move.l %a1,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L365
	move.l %d2,%d0
	move.l %d3,%d1
.L332:
	lsr.l #1,%d4
	roxr.l #1,%d5
	lsr.l #1,%d6
	jra .L329
.L364:
	cmp.l %d3,%a1
	jls .L366
	bfffo %d3{#0:#0},%d2
	bfffo %d6{#0:#0},%d3
	cmp.l %d3,%d2
	jeq .L367
	moveq #32,%d4
	add.l %d4,%d3
	sub.l %d2,%d3
	moveq #31,%d2
	and.l %d3,%d2
	moveq #1,%d7
	lsl.l %d2,%d7
	moveq #-32,%d2
	add.l %d3,%d2
	jmi .L338
	move.l %a1,%d5
	lsl.l %d2,%d5
	move.l %d5,%a4
	sub.l %a5,%a5
	clr.l 36(%sp)
.L340:
	move.l %d0,%d4
	move.l %d1,%d5
	move.l %a4,%d2
	sub.l %a5,%d5
	subx.l %d2,%d4
	move.l %d4,%d2
	move.l %d5,%d3
	tst.l %d2
	jlt .L343
	or.l %d7,36(%sp)
	clr.l %d4
	moveq #-1,%d5
	sub.l %d3,%d5
	subx.l %d2,%d4
	jcc .L368
	move.l %d2,%d0
	move.l %d3,%d1
.L343:
	move.l %a4,%d2
	move.l %a5,%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,%a4
	move.l %d3,%a5
	lsr.l #1,%d7
	jra .L340
.L344:
	sub.l %a4,%a4
	clr.l %d7
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L366:
	cmp.l %d3,%a1
	jeq .L369
	move.l %d3,%d7
	divul.l %d6,%d2:%d7
	move.l %d7,%a4
	clr.l %d7
	cmp.l #65535,%a1
	jls .L336
	move.l %d2,%d0
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L325
	move.l %a1,%d5
	lsr.l #1,%d5
	clr.l 40(%sp)
	clr.l 44(%sp)
	move.l %a0,%d3
	moveq #31,%d4
	lsl.l %d4,%d3
	move.l %d3,40(%sp)
	add.l %d5,40(%sp)
	move.l %a1,%d5
	lsl.l %d4,%d5
	move.l %d5,44(%sp)
	move.l #-2147483648,%a5
	clr.l %d7
.L341:
	move.l %d0,%d2
	move.l %d1,%d3
	move.l 40(%sp),%d4
	sub.l 44(%sp),%d3
	subx.l %d4,%d2
	move.l %d2,%a0
	move.l %d3,%a1
	tst.l %d2
	jlt .L342
	move.l %a5,%d5
	or.l %d5,%d7
	clr.l %d4
	moveq #-1,%d5
	sub.l %d5,%d3
	subx.l %d4,%d2
	jls .L370
	move.l %a0,%d0
	move.l %a1,%d1
.L342:
	move.l 40(%sp),%d2
	move.l 44(%sp),%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,40(%sp)
	move.l %d3,44(%sp)
	move.l %a5,%d3
	lsr.l #1,%d3
	move.l %d3,%a5
	jra .L341
.L327:
	move.l %a1,%d6
	lsr.l #1,%d6
	moveq #31,%d4
	sub.l %d3,%d4
	lsr.l %d4,%d6
	move.l %a0,%d4
	lsl.l %d3,%d4
	add.l %d6,%d4
	move.l %a1,%d5
	lsl.l %d3,%d5
	and.l #31,%d2
	moveq #1,%d6
	lsl.l %d2,%d6
	clr.l %d7
	jra .L329
.L367:
	move.l #-2147483648,%d7
	moveq #31,%d3
.L338:
	move.l %a1,%d2
	lsr.l #1,%d2
	moveq #31,%d4
	sub.l %d3,%d4
	lsr.l %d4,%d2
	move.l %a0,%d4
	lsl.l %d3,%d4
	move.l %d4,%a4
	add.l %d2,%a4
	move.l %a1,%d5
	lsl.l %d3,%d5
	move.l %d5,%a5
	clr.l 36(%sp)
	jra .L340
.L365:
	sub.l %a4,%a4
	move.l %d2,%d0
	move.l %d3,%d1
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L368:
	move.l %d3,%d7
	divul.l %d6,%d6:%d7
	or.l 36(%sp),%d7
	sub.l %a4,%a4
	move.l %d6,%d1
	clr.l %d0
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L336:
	swap %d2
	clr.w %d2
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	or.l %d3,%d2
	divul.l %d6,%d7:%d2
	swap %d7
	clr.w %d7
	or.w %d1,%d7
	divul.l %d6,%d6:%d7
	move.l %d2,44(%sp)
	clr.l 40(%sp)
	move.l 40(%sp),%d2
	move.l 44(%sp),%d3
	swap %d2
	swap %d3
	move.w %d3,%d2
	clr.w %d3
	move.l %a4,%d0
	or.l %d2,%d0
	move.l %d0,%a4
	or.l %d3,%d7
	move.l %d6,%d1
	clr.l %d0
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L369:
	move.w #1,%a4
	move.l %d1,%d7
	divul.l %d3,%d2:%d7
	move.l %d2,%d1
	clr.l %d0
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L370:
	move.l %a1,%d2
	divul.l %d6,%d6:%d2
	or.l %d2,%d7
	move.l %d6,%d1
	clr.l %d0
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
	.size	f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem, .-f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready7smaller,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready7smaller, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready7smaller:
	lea (-16,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 80(%sp),%d4
	move.l 84(%sp),%a3
.L372:
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,%a6
	jsr (%a6)
	move.l 76(%sp),%d6
	add.l %d6,%d6
	move.l %d6,56(%sp)
	move.w 4(%a3),%d6
	move.w (%a3),%d5
	move.l 56(%sp),%d7
	muls.l 72(%sp),%d7
	move.b 6(%a3),%d0
	btst #0,%d0
	jeq .L373
	tst.l %d4
	jne .L419
.L374:
	move.w 78(%sp),%d0
	lsl.w #4,%d0
	move.w %d0,%a2
	clr.w %d1
	cmp.w %d0,%d1
	jge .L371
	move.w 2(%a3),%a5
	move.w %a5,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w %d0,50(%sp)
	muls.l 72(%sp),%d4
	lsl.l #6,%d4
	move.l %d4,52(%sp)
	clr.w %d7
	move.w %a5,%a3
	addq.w #1,%a3
.L385:
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
.L388:
	move.w %d2,%d4
	addq.w #1,%d2
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	bftst %d2{#28:#4}
	jeq .L399
	cmp.w %a0,%d1
	jne .L388
.L399:
	move.w %d7,%a0
	move.l %a0,46(%sp)
	moveq #15,%d0
	and.l %d7,%d0
	sub.w 50(%sp),%d3
	ext.l %d3
	sub.l %d0,%d3
	moveq #0,%d1
	not.w %d1
	lsr.l %d0,%d1
	move.w %d2,%d0
	sub.w %d7,%d0
	and.l #31,%d0
	move.l %d1,%d7
	lsr.l %d0,%d7
	not.l %d7
	and.l %d1,%d7
	move.w %d3,%d6
	and.w #15,%d6
	move.l %d7,%d0
	swap %d0
	clr.w %d0
	move.l %d0,%a4
	bftst %d3{#28:#4}
	jne .L390
	jsr (%a6)
	move.w #3066,14676032
	clr.w 14676034
	move.l %a4,%d1
	or.l %d7,%d1
	move.l %d1,%a4
	move.w #2,%a0
	moveq #1,%d0
	move.l %a4,14676036
	move.l 56(%sp),%d1
	sub.l %a0,%d1
	move.w %d1,14676068
	move.l 92(%sp),%d1
	sub.l %a0,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	asr.l #3,%d3
	and.w #65534,%d3
	add.l 88(%sp),%d3
	move.l 46(%sp),%d6
	lsr.l #3,%d6
	and.l #536870910,%d6
	add.l 64(%sp),%d6
	move.l %d6,14676048
	move.l %d3,14676040
	move.l %d3,14676052
	or.l 52(%sp),%d0
	move.w %d0,14676056
	cmp.w %a2,%d2
	jlt .L420
.L371:
	movem.l (%sp)+,#31996
	lea (16,%sp),%sp
	rts
.L420:
	add.w %a5,%d4
	muls.w %d5,%d4
	move.w %d2,%d7
.L392:
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jhi .L393
.L421:
	addq.w #1,%d7
	cmp.w %a2,%d7
	jge .L371
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jls .L421
.L393:
	cmp.w %a2,%d7
	jge .L371
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
	jra .L388
.L390:
	jsr (%a6)
	move.w %d6,%d0
	moveq #12,%d1
	lsl.w %d1,%d0
	or.w #3066,%d0
	move.w %d0,14676032
	clr.w 14676034
	move.w #4,%a0
	moveq #2,%d0
	move.l %a4,14676036
	move.l 56(%sp),%d1
	sub.l %a0,%d1
	move.w %d1,14676068
	move.l 92(%sp),%d1
	sub.l %a0,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	asr.l #3,%d3
	and.w #65534,%d3
	add.l 88(%sp),%d3
	move.l 46(%sp),%d6
	lsr.l #3,%d6
	and.l #536870910,%d6
	add.l 64(%sp),%d6
	move.l %d6,14676048
	move.l %d3,14676040
	move.l %d3,14676052
	or.l 52(%sp),%d0
	move.w %d0,14676056
	cmp.w %a2,%d2
	jge .L371
	jra .L420
.L373:
	tst.l %d4
	jeq .L374
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea memcpy,%a5
.L382:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L383:
	tst.l %d2
	jeq .L397
.L423:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L422
	cmp.l %a1,%d1
	jeq .L398
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L423
.L397:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L386:
	move.l %d7,-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (12,%sp),%sp
	cmp.l %d2,%d4
	jls .L394
	move.l %d4,%a1
.L394:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jhi .L382
.L398:
	move.l %a4,%d4
	jra .L374
.L419:
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea mirror,%a5
.L377:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L378:
	tst.l %d2
	jeq .L395
.L425:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L424
	cmp.l %a1,%d1
	jeq .L398
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L425
.L395:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L379:
	move.l 72(%sp),-(%sp)
	move.l 60(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (16,%sp),%sp
	cmp.l %d2,%d4
	jls .L381
	move.l %d4,%a1
.L381:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jls .L398
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	jra .L378
.L424:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L379
.L422:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L386
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready7smaller, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready7smaller
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L427:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L428:
	tst.l (%a0)
	jeq .L435
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L428
	tst.b 2342(%a1)
	jne .L429
	move.b #2,2342(%a1)
.L429:
	clr.l %d0
.L431:
	addq.l #4,%sp
	rts
.L435:
	move.l %d0,(%a0)
	move.b 2(%sp),12(%a0)
	move.b 3(%sp),10(%a0)
	move.b #1,11(%a0)
	clr.l 4(%a0)
	clr.w 8(%a0)
	move.l 20(%sp),-96(%a0)
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn
	.section	.text.f__RNvXsj_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0,"ax",@progbits
	.align	2
	.type	f__RNvXsj_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0, @function
f__RNvXsj_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%a0
	move.w 16(%a0),%d0
	cmp.w 16(%a1),%d0
	jeq .L458
.L451:
	clr.b %d0
.L437:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L458:
	move.w 18(%a0),%d1
	cmp.w 18(%a1),%d1
	jne .L451
	move.b 24(%a1),%d1
	move.b 24(%a0),%d0
	cmp.b #1,%d1
	jls .L459
	cmp.b #1,%d0
	jls .L451
	cmp.b %d1,%d0
	jne .L451
	cmp.b #4,%d1
	jeq .L439
.L440:
	move.b 32(%a1),%d0
	cmp.b 32(%a0),%d0
	jne .L451
	move.w 26(%a0),%d1
	cmp.w 26(%a1),%d1
	jne .L451
	move.w 28(%a0),%d2
	cmp.w 28(%a1),%d2
	jne .L451
	move.w 30(%a0),%d0
	cmp.w 30(%a1),%d0
	jne .L451
	move.w (%a0),%d1
	cmp.w (%a1),%d1
	jne .L451
	move.w 2(%a0),%d2
	cmp.w 2(%a1),%d2
	jne .L451
	move.w 4(%a0),%d0
	cmp.w 4(%a1),%d0
	jne .L451
	move.w 6(%a0),%d1
	cmp.w 6(%a1),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L459:
	cmp.b #1,%d0
	jhi .L451
.L439:
	move.b 25(%a1),%d2
	cmp.b 25(%a0),%d2
	seq %d2
	neg.b %d2
	cmp.b %d1,%d0
	seq %d1
	neg.b %d1
	move.b %d2,%d0
	and.b %d1,%d0
	jne .L440
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
	.size	f__RNvXsj_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0, .-f__RNvXsj_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a5
	move.w #9,28(%a5)
	clr.b 30(%a5)
	clr.l 44(%a5)
	clr.l 40(%a5)
	clr.l 36(%a5)
	moveq #4,%d0
	move.l %d0,12(%sp)
	moveq #12,%d0
	add.l %sp,%d0
	move.l %a5,%a1
	move.l 12(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,8(%sp)
	move.l %sp,%d0
	addq.l #8,%d0
	move.l %a5,%a1
	move.l 8(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0
	.section	.text.unlikely.f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_c2200355701d8af05c661b0f719531d3_11
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, .-f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0
	.section	.text.unlikely.f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0, @function
f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0:
	move.l 4(%sp),-(%sp)
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0, .-f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0
	.section	.text.f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed, @function
f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed:
	subq.l #8,%sp
	movem.l #16190,-(%sp)
	move.l %a0,48(%sp)
	move.l 56(%sp),%a2
	move.l 60(%sp),%a3
	move.l 64(%sp),%d6
	move.l 68(%sp),%a6
	move.l 72(%sp),%a5
	move.b 79(%sp),47(%sp)
.L465:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L507
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	clr.l %d0
.L470:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L471
	move.l %a4,%d4
.L471:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L482
	cmp.l %d7,%a5
	jcs .L482
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L473
	cmp.l %d6,%d2
	jhi .L473
	move.l %d4,-(%sp)
	pea (%a3,%d0.l)
	pea (%a6,%d1.l)
	jsr memcpy
	move.l %d7,6(%a2)
	move.w #1,(%a2)
	move.l %d5,%d0
	sub.l %d4,%d0
	move.l %d0,2(%a2)
	lea (12,%sp),%sp
	tst.b 47(%sp)
	jeq .L477
	cmp.l %d6,%d2
	jeq .L508
	cmp.l %d5,%a4
	jcs .L493
.L481:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L482
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L509
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L482
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L482
.L486:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L488:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L488
	move.l %d7,%d1
	add.l %d3,%d1
.L487:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L489:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L495
	tst.b 47(%sp)
	jeq .L493
.L495:
	cmp.l %d6,%d2
	jcc .L482
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L475
	and.l #255,%d5
	jra .L470
.L509:
	cmp.l %d6,%d2
	jcc .L482
	moveq #15,%d3
.L484:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	clr.l %d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L485
	cmp.l %d6,%d2
	jcs .L484
.L482:
	clr.w %d0
.L467:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L477:
	cmp.l %d5,%a4
	jcs .L493
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L493
.L480:
	cmp.l %d6,%d2
	jcs .L481
	clr.w %d0
	jra .L467
.L475:
	cmp.l %d6,%d0
	jeq .L482
	moveq #15,%d5
.L476:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	clr.l %d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L470
	cmp.l %d6,%d0
	jne .L476
	clr.w %d0
	jra .L467
.L485:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L482
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L482
	move.l %d7,%d1
	tst.l %d3
	jne .L486
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L489
.L507:
	clr.l %d2
	jra .L489
.L493:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L508:
	cmp.l %d5,%a4
	scc %d0
	neg.b %d0
	cmp.l %d7,%a5
	seq %d7
	neg.b %d7
	and.b %d7,%d0
	and.w #255,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L473:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report:
.L511:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report, .-f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
	move.l 12(%sp),%a1
.L513:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L514
	tst.b %d1
	jeq .L515
	and.l #255,%d1
	lsl.l #2,%d1
	lea (%a1,%d1.l),%a0
	clr.l %d0
.L517:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L518
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L517
.L515:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L518:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L514:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point:
	movem.l #8240,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d0
	move.b 27(%sp),%d2
.L526:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L527
	cmp.b 514(%a0),%d2
	jeq .L525
.L527:
	move.l %d0,510(%a0)
	move.b %d1,514(%a0)
	move.l 538(%a0),%a2
	move.l 36(%a2),%a0
	move.l 40(%a2),%a1
	clr.l %d1
	move.w %d0,%d1
	move.l %d1,%d0
	lsl.l #4,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	addq.l #4,%d0
	add.l 44(%a2),%d0
	cmp.l %a1,%d0
	jhi .L529
	sub.l %d0,%a1
	moveq #67,%d1
	cmp.l %a1,%d1
	jcc .L529
	add.l %d0,%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_0_llvm_5696630087993398746
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_1_llvm_5696630087993398746
	move.l g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer6SPRITE_0_llvm_5696630087993398746,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L533
.L531:
	move.l %a0,%a2
	addq.l #4,%a0
	clr.l %d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	clr.w %d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	clr.w %d2
	move.b 1(%a0),%d2
	or.w %d0,%d2
	or.w %d2,%d1
	move.w %d1,(%a1)
	lea (2,%a1),%a2
	move.w %d0,(%a2)
	addq.l #4,%a1
	cmp.l %a3,%a0
	jne .L531
.L525:
	movem.l (%sp)+,#3076
	rts
.L533:
	move.l %a0,%a2
	addq.l #4,%a0
	clr.w %d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a0),%d0
	or.w %d0,%d1
	clr.l %d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.w %d1,(%a1)
	lea (2,%a1),%a2
	move.w %d0,(%a2)
	addq.l #4,%a1
	cmp.l %a0,%a3
	jeq .L525
	move.l %a0,%a2
	addq.l #4,%a0
	clr.w %d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a0),%d0
	or.w %d0,%d1
	clr.l %d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.w %d1,(%a1)
	lea (2,%a1),%a2
	move.w %d0,(%a2)
	addq.l #4,%a1
	cmp.l %a0,%a3
	jne .L533
	jra .L525
.L529:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	movem.l #12320,-(%sp)
.L538:
	move.w 38(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 32(%sp),%a0
	lea 800(%a0,%d0.l),%a2
	move.b 107(%a2),%d2
	cmp.b #24,%d2
	jhi .L539
	tst.b %d2
	jeq .L537
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d0
	lsl.l #2,%d0
	lea (%a2,%d0.l),%a0
.L542:
	subq.l #1,%d1
	cmp.b #1,-1(%a0)
	jeq .L557
	subq.l #4,%a0
	cmp.l %a2,%a0
	jne .L542
.L541:
.L537:
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L557:
	cmp.b %d2,%d1
	jcc .L537
	move.b %d1,107(%a2)
	move.l 32(%sp),%a0
	move.l 2252(%a0),%d2
	move.l 2256(%a0),%d3
	move.l %d2,12(%sp)
	move.l %d3,16(%sp)
	and.l #65536,%d2
	move.l %d2,%a0
	sub.l %a1,%a1
	tst.l %a0
	jne .L558
	tst.l %a1
	jeq .L537
.L558:
	move.l 12(%sp),%d2
	move.l 16(%sp),%d3
	move.w %d2,%d3
	clr.w %d2
	swap %d3
	swap %d2
	move.l %d2,20(%sp)
	move.l %d3,24(%sp)
	move.l 96(%a2),%a2
	cmp.l %a2,%d3
	jne .L537
	move.l 16(%sp),%d3
	bfextu %d3{#16:#8},%d0
	cmp.l %d1,%d0
	jcs .L537
	move.l 32(%sp),%a0
	clr.w 2252(%a0)
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L539:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds:
	movem.l #15904,-(%sp)
	move.b 35(%sp),%d5
.L560:
	move.l 28(%sp),%a0
	move.b 2248(%a0),%d0
	clr.l %d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L561
	cmp.b #7,%d0
	jhi .L583
	tst.b %d0
	jne .L584
	movem.l (%sp)+,#1148
	rts
.L583:
	move.l %d4,%d6
	subq.l #8,%d6
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,%d3
	lsl.l #8,%d3
	add.l %d0,%d3
	move.l %d3,%d0
	swap %d0
	clr.w %d0
	add.l %d0,%d3
	move.l 28(%sp),%a0
	lea (1744,%a0),%a0
	sub.l %a1,%a1
.L566:
	move.l (%a0),%d1
	eor.l %d3,%d1
	move.l 4(%a0),%d2
	eor.l %d3,%d2
	move.l #16843008,%d0
	sub.l %d1,%d0
	or.l %d1,%d0
	move.l #16843008,%d1
	sub.l %d2,%d1
	or.l %d2,%d1
	and.l %d1,%d0
	and.l #-2139062144,%d0
	cmp.l #-2139062144,%d0
	jne .L567
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L566
.L567:
	cmp.l %a1,%d4
	jeq .L574
	sub.l %a1,%d4
	move.l 28(%sp),%a2
	lea 1744(%a2,%a1.l),%a0
	move.l #-1744,%d1
	sub.l %a2,%d1
	sub.l %a1,%d1
.L568:
	cmp.b (%a0),%d5
	jeq .L575
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jne .L568
.L574:
	clr.b %d0
	movem.l (%sp)+,#1148
	rts
.L584:
	move.l 28(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 28(%sp),%d1
.L569:
	cmp.b (%a0),%d5
	jeq .L575
.L585:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L574
	cmp.b (%a0),%d5
	jne .L585
.L575:
	moveq #1,%d0
.L564:
.L570:
	movem.l (%sp)+,#1148
	rts
.L561:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L587:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L588
	tst.b %d0
	jeq .L586
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
.L591:
	move.b 2(%a0),%d1
	and.b #6,%d1
	jne .L594
	cmp.b #1,3(%a0)
	jeq .L594
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L591
	clr.b %d0
.L586:
	rts
.L594:
	moveq #1,%d0
.L589:
	rts
.L588:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L600:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d0
.L601:
	tst.l (%a0)
	jeq .L602
	cmp.b #6,9(%a0)
	jeq .L603
.L602:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L601
.L608:
	clr.w %d0
.L604:
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L603:
	move.w %d0,%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	add.l %d1,%d1
	move.l 12(%sp),%a1
	lea 800(%a1,%d1.l),%a0
	move.b 107(%a0),%d1
	cmp.b #24,%d1
	jhi .L605
	clr.l %d2
	move.b %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%a0
	tst.b %d1
	jeq .L608
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L608
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L605:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find:
	subq.l #4,%sp
	movem.l #14368,-(%sp)
	move.l %a0,%a2
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d3
	move.b 43(%sp),19(%sp)
.L613:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L625
	move.b 9(%a1),%d2
	jeq .L621
	moveq #-16,%d1
	and.l 28(%sp),%d1
	moveq #16,%d0
	cmp.l %d1,%d0
	jne .L626
.L621:
	clr.w %d0
	clr.l %d1
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L626:
	moveq #-32,%d0
	add.l %d0,%d1
	move.l %d1,%d0
	lsr.l #4,%d0
	and.l #255,%d2
	move.l %d2,%a0
	subq.l #1,%a0
	clr.l %d1
.L616:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jeq .L627
.L617:
	cmp.l %d1,%a0
	jeq .L621
	cmp.l %d1,%d0
	jeq .L621
	addq.l #1,%d1
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jne .L617
.L627:
	cmp.b (%a1),%d4
	jne .L617
	move.b 19(%sp),%d2
	cmp.b 2(%a1),%d2
	jne .L617
	moveq #1,%d0
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L625:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_1
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L629:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L631
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L631
	add.l 32(%sp),%a0
	move.b 1(%a0),%d7
	move.b 2(%a0),%d6
	move.b 3(%a0),%d5
	clr.l %d2
	move.b 4(%a0),%d2
	lsl.l #8,%d2
	or.b 5(%a0),%d2
	tst.b 6(%a0)
	sne %d4
	clr.l %d1
	move.b 8(%a0),%d1
	moveq #24,%d3
	lsl.l %d3,%d1
	clr.l %d0
	move.b 9(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	clr.l %d1
	move.b 10(%a0),%d1
	lsl.l #8,%d1
	or.l %d0,%d1
	or.b 11(%a0),%d1
	clr.l %d0
	move.b 12(%a0),%d0
	lsl.l %d3,%d0
	clr.l %d3
	move.b 13(%a0),%d3
	swap %d3
	clr.w %d3
	or.l %d0,%d3
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.l %d3,%d0
	or.b 15(%a0),%d0
	move.b (%a0),10(%a1)
	move.b %d7,11(%a1)
	move.b %d6,12(%a1)
	move.b %d5,13(%a1)
	move.w %d2,8(%a1)
	neg.b %d4
	move.b %d4,14(%a1)
	move.l %d1,(%a1)
	move.l %d0,4(%a1)
	movem.l (%sp)+,#252
	rts
.L631:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	.section	.text.unlikely.f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0, @function
f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0:
	move.l 4(%sp),-(%sp)
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0, .-f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0:
	lea (-12,%sp),%sp
	movem.l #12324,-(%sp)
	move.l 32(%sp),%a5
	move.l 36(%sp),%d1
	lea (18,%sp),%a2
	clr.l (%a2)
	clr.l 22(%sp)
	clr.w 26(%sp)
	moveq #28,%d3
	add.l %sp,%d3
	lea (28,%sp),%a0
.L636:
	move.l %d1,%d2
	move.l %d1,%d0
	mulu.l #3435973837,%d1:%d0
	lsr.l #3,%d1
	subq.l #1,%a0
	move.l %d1,%d0
	lsl.l #5,%d0
	sub.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	or.b #48,%d0
	move.b %d0,(%a0)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L646
	cmp.l %a2,%a0
	jne .L636
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_35_llvm_4213846149566464127
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L646:
	move.l 80(%a5),%d0
	move.l %a0,%a1
.L638:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L640
	move.b (%a1),(%a5,%d0.l)
	move.l 80(%a5),%d0
	addq.l #1,%d0
	move.l %d0,80(%a5)
.L640:
	addq.l #1,%a1
	cmp.l %a1,%d3
	jne .L638
	movem.l (%sp)+,#9228
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L648:
	move.b 2250(%a3),%d3
	jeq .L649
	clr.l %d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a4
.L650:
	tst.w (%a2)
	jeq .L652
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L654
	pea 16.w
	pea -10(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L652:
	cmp.l %d4,%d2
	jeq .L649
.L651:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L650
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L649:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L654:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L664:
	move.w 42(%sp),%d0
	ext.l %d0
	move.l %d0,%d1
	lsl.l #3,%d1
	move.l %d1,%a4
	sub.l %d0,%a4
	move.l %a4,%d1
	lsl.l #3,%d1
	move.l %d1,%a4
	sub.l %d0,%a4
	move.l %a4,%d4
	add.l %d4,%d4
	move.l %d4,%a4
	tst.b 907(%a3,%d4.l)
	jeq .L666
	clr.b 907(%a3,%d4.l)
	move.l 2252(%a3),%d2
	move.l 2256(%a3),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	clr.l %d1
	move.l %d0,%d4
	or.l %d1,%d4
	jne .L688
.L666:
	lea (%a3,%a4.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L668
	clr.l %d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a5
.L669:
	cmp.l (%a2),%d4
	jeq .L671
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L672
	pea 16.w
	pea -4(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a5)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L671:
	cmp.l %d5,%d2
	jeq .L668
.L670:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L669
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L668:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L673:
	cmp.b #2,(%a0)
	jeq .L674
	cmp.l -9(%a0),%d4
	jeq .L689
.L674:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L673
.L692:
	cmp.l 2228(%a3),%d4
	jne .L675
	tst.w 2240(%a3)
	jeq .L675
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L675:
	cmp.l 2224(%a3),%d4
	jeq .L690
.L676:
	cmp.b #2,908(%a4)
	jeq .L691
.L677:
.L663:
	movem.l (%sp)+,#15420
	rts
.L689:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L673
	jra .L692
.L691:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L690:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L663
	jra .L691
.L688:
	move.w %d2,%d3
	swap %d3
	cmp.l 896(%a3,%a4.l),%d3
	jne .L666
	clr.w 2252(%a3)
	jra .L666
.L672:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push:
	subq.l #4,%sp
	move.l 8(%sp),%a0
	move.l 12(%sp),(%sp)
	move.l 16(%sp),%d1
.L694:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L693
	move.w 2(%sp),%a1
	move.l %a1,%d0
	lsl.l #3,%d0
	sub.l %a1,%d0
	lsl.l #3,%d0
	sub.l %a1,%d0
	add.l %d0,%d0
	lea 800(%a0,%d0.l),%a1
	move.b 107(%a1),%d0
	cmp.b #23,%d0
	jls .L696
	tst.b 2342(%a0)
	jne .L697
	move.b #2,2342(%a0)
.L697:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
.L696:
	and.l #255,%d0
	move.l %d1,(%a1,%d0.l*4)
	addq.b #1,107(%a1)
.L695:
.L693:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen7buttons:
	lea (-92,%sp),%sp
	movem.l #16188,-(%sp)
	move.l 136(%sp),%a5
	move.b 147(%sp),%d4
	move.b 151(%sp),65(%sp)
.L704:
	move.w 142(%sp),86(%sp)
	cmp.b #4,%d4
	seq %d3
	extb.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a5),%d3
	jeq .L706
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
.L705:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L705
	bfextu %d2{#15:#9},%d2
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%d2
	cmp.l 152(%sp),%d2
	jhi .L706
	move.l %d3,168(%a5)
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,%a2
	cmp.b #4,%d4
	jeq .L808
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a5),%d5
	move.l 24(%a5),%d3
	move.l %d5,%d1
	muls.l %d3,%d1
	move.l %d1,%a3
	move.w %d1,40(%sp)
	move.w %d1,%d0
	subq.w #4,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jne .L809
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w #-2,14676064
	move.w #-2,14676070
.L713:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d5
	move.l %d5,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l %d5,14676036
	move.w #-2,14676064
	move.w #-2,14676070
.L706:
	move.l #g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_7,96(%sp)
	moveq #1,%d0
	move.l %d0,100(%sp)
	move.l #19595306,104(%sp)
	move.l #1310734,108(%sp)
	move.b #5,112(%sp)
	move.l #g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_8,114(%sp)
	moveq #2,%d1
	move.l %d1,118(%sp)
	move.l #19595321,122(%sp)
	move.l #1310734,126(%sp)
	move.b #6,130(%sp)
	move.l 28(%a5),60(%sp)
	move.l 24(%a5),44(%sp)
	move.l 60(%sp),%d5
	muls.l 44(%sp),%d5
	move.l %d5,66(%sp)
	move.l 12(%a5),82(%sp)
	move.l 32(%a5),70(%sp)
	move.l (%a5),74(%sp)
	move.l 4(%a5),52(%sp)
	move.l 52(%sp),%d5
	subq.l #4,%d5
	move.l %d5,78(%sp)
	move.w #2,%a3
	move.l #19595306,%d2
	move.l #1310734,%d3
	move.l #g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_7,56(%sp)
	clr.l %d1
.L722:
	move.l %d1,%d5
	lsl.l #3,%d5
	add.l %d5,%d1
	add.l %d1,%d1
	lea 96(%sp,%d1.l),%a0
	move.l %d2,%d5
	clr.w %d5
	swap %d5
	move.l %d5,40(%sp)
	move.l %d2,%a2
	move.l %d2,%d6
	move.l %d3,%d7
	move.w %d6,%d7
	swap %d7
	move.l %d0,%d1
	subq.l #1,%d1
	moveq #1,%d5
	cmp.l %d1,%d5
	jcs .L723
	move.b 86(%sp,%d1.l),%d1
	and.b #1,%d1
	move.w %d1,%a4
	cmp.b 16(%a0),%d4
	jeq .L724
	clr.b 64(%sp)
.L725:
	lea 168(%a5,%d0.w*4),%a1
	move.l (%a1),%d0
	move.w %a4,%d5
	tst.b %d5
	jeq .L728
	move.l #-2147483646,%d1
	or.b 64(%sp),%d1
	move.l %d1,48(%sp)
	cmp.l %d1,%d0
	jne .L810
.L730:
	moveq #1,%d0
	cmp.l %a3,%d0
	jeq .L703
	move.l 114(%sp),56(%sp)
	move.l 118(%sp),%d0
	move.l 122(%sp),%d2
	move.l 126(%sp),%d3
	move.w #1,%a3
	moveq #1,%d1
	jra .L722
.L728:
	cmp.l #-2147483648,%d0
	jeq .L730
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
.L732:
	move.l (%a0),%d0
	move.l 14675972,%d5
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L732
	bfextu %d5{#15:#9},%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	move.l %d5,%a0
	add.l %d0,%a0
	move.l %a0,%d5
	lsl.l #3,%d5
	move.l %d5,%a0
	sub.l %d0,%a0
	move.l %a0,%d5
	lsl.l #3,%d5
	add.l %d5,%d0
	add.l %d0,%d1
	cmp.l 152(%sp),%d1
	jhi .L730
	move.l #-2147483648,(%a1)
	move.w 42(%sp),%a0
	move.l %a0,%d6
	lsr.l #4,%d6
	lea -1(%a0,%d7.w),%a1
	move.l %a1,%d5
	moveq #1,%d0
	sub.l %d6,%d0
	move.l %a1,%d7
	lsr.l #4,%d7
	add.l %d0,%d7
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,%a4
	jsr (%a4)
	clr.w 14676034
	move.w #-1,14676084
	moveq #15,%d1
	and.l 40(%sp),%d1
	moveq #0,%d0
	not.w %d0
	lsr.l %d1,%d0
	swap %d0
	clr.w %d0
	moveq #15,%d1
	and.l %d5,%d1
	move.l #-32768,%d5
	asr.l %d1,%d5
	or.w %d5,%d0
	move.l %d0,14676036
	move.l %d7,%d1
	add.l %d1,%d1
	move.l 66(%sp),%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l 44(%sp)
	jeq .L730
	move.w %a2,%a2
	move.l %a2,%d0
	muls.l 66(%sp),%d0
	add.l 82(%sp),%d0
	move.l %d6,%d2
	add.l %d2,%d2
	add.l %d0,%d2
	move.l %d3,%d5
	lsl.l #6,%d5
	or.w %d7,%d5
	clr.l %d3
	move.l 60(%sp),%d6
	move.l 44(%sp),%d7
.L736:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d5,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jeq .L730
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d5,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jne .L736
	jra .L730
.L703:
	movem.l (%sp)+,#15612
	lea (92,%sp),%sp
	rts
.L724:
	move.b 17(%a0),%d1
	move.w %d1,%a0
	cmp.b #2,%d4
	jeq .L727
	cmp.b #3,%d4
	jeq .L727
	cmp.b #1,%d4
	sne %d5
	neg.b %d5
	cmp.b 65(%sp),%d1
	seq %d1
	neg.b %d1
	or.b %d5,%d1
	move.b %d1,64(%sp)
	jra .L725
.L810:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.b 64(%sp),%d5
.L729:
	move.l (%a0),%d0
	move.l 14675972,%a4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L729
	move.b %d5,64(%sp)
	move.l %a4,%d5
	bfextu %d5{#15:#9},%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	move.l %d5,%a0
	add.l %d0,%a0
	move.l %a0,%d5
	lsl.l #3,%d5
	move.l %d5,%a0
	sub.l %d0,%a0
	move.l %a0,%d5
	lsl.l #3,%d5
	add.l %d5,%d0
	add.l %d0,%d1
	cmp.l 152(%sp),%d1
	jhi .L730
	move.l 48(%sp),(%a1)
	move.l %d2,%d0
	move.l %d3,%d1
	swap %d0
	ext.l %d0
	move.l %d0,%d1
	smi %d0
	ext.w %d0
	move.l %d1,%d0
	move.l %d1,%d6
	lsr.l #4,%d6
	move.l %d1,%a1
	lea -1(%a1,%d7.w),%a0
	move.l %a0,%d1
	move.w #1,%a0
	sub.l %d6,%a0
	move.l %d1,%d7
	lsr.l #4,%d7
	add.l %a0,%d7
	move.l %d7,48(%sp)
	and.l #15,%d0
	moveq #0,%d7
	not.w %d7
	lsr.l %d0,%d7
	swap %d7
	clr.w %d7
	and.l #15,%d1
	move.l #-32768,%d0
	asr.l %d1,%d0
	or.w %d0,%d7
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,%a4
	jsr (%a4)
	clr.w 14676034
	move.w #-1,14676084
	move.l %d7,14676036
	move.l 48(%sp),%d1
	add.l %d1,%d1
	move.l 66(%sp),%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.b 64(%sp)
	jeq .L811
	tst.l 44(%sp)
	jne .L812
	moveq #5,%d2
.L737:
	move.w 42(%sp),%a0
	move.l %a0,%d5
	addq.l #8,%d5
	jsr (%a4)
	pea 528.w
	clr.l -(%sp)
	move.l 78(%sp),-(%sp)
	jsr memset
	moveq #15,%d3
	and.l %d5,%d3
	moveq #-16,%d0
	and.l %d5,%d0
	move.w #320,%a0
	sub.l %d0,%a0
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 52(%sp),%d0
	jcc .L738
	move.l 74(%sp),%a1
	move.b 1(%a1),%d6
	clr.l %d1
	move.b %d6,%d1
	moveq #3,%d0
	cmp.l 52(%sp),%d0
	jcc .L813
	cmp.l 78(%sp),%d1
	jhi .L742
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	cmp.l 78(%sp),%d0
	jhi .L742
	tst.b %d6
	jeq .L814
	move.l 56(%sp),%a1
	move.b (%a1),%d0
	add.b #-32,%d0
	cmp.b %d6,%d0
	jcc .L744
	clr.l %d7
	move.b %d0,%d7
	move.l 74(%sp),%a1
	clr.l %d6
	move.b 4(%a1,%d7.l),%d6
	move.l %d3,%a1
	add.l %d6,%a1
	cmp.l %a0,%a1
	jhi .L770
	tst.b %d0
	jeq .L747
	move.l %d3,-(%sp)
	pea 44.w
	move.l 78(%sp),-(%sp)
	move.l %d7,%d0
	add.l %d0,%d0
	add.l %d7,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	move.l 86(%sp),%a0
	pea 4(%a0,%d0.l)
	jsr letter
	lea (16,%sp),%sp
.L747:
	move.l %d6,%a1
	lea 1(%a1,%d3.l),%a1
	move.l %a1,%d3
	moveq #15,%d1
	and.l %d3,%d1
.L745:
	and.l #255,%d2
	move.l %d2,-(%sp)
	addq.w #2,%a2
	move.w %a2,-(%sp)
	clr.w -(%sp)
	and.l #65520,%d5
	move.l %d5,-(%sp)
	pea 12.w
	lsr.l #4,%d3
	tst.l %d1
	sne %d1
	extb.l %d1
	sub.l %d1,%d3
	move.l %d3,-(%sp)
	pea 44.w
	move.l 94(%sp),-(%sp)
	pea 12(%a5)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L730
.L727:
	move.w %a0,%d1
	cmp.b 65(%sp),%d1
	seq %d5
	neg.b %d5
	move.b %d5,64(%sp)
	jra .L725
.L809:
	move.b #1,44(%sp)
	moveq #36,%d0
	add.l 12(%a5),%d0
	move.l %a3,%d2
	add.l %d2,%d2
	add.l %a3,%d2
	lsl.l #2,%d2
	add.l %d0,%d2
	clr.l %d6
	move.w %d4,%a4
	move.b 44(%sp),%d4
.L710:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L765
	move.w #778,%d0
.L711:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #1858,14676056
	add.l %d5,%d2
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L710
	move.w %a4,%d4
.L712:
	move.w 40(%sp),%a4
	subq.w #2,%a4
	move.l %a3,%d2
	lsl.l #2,%d2
	add.l %a3,%d2
	move.l %d2,%d6
	lsl.l #2,%d6
	cmp.b #4,%d4
	jeq .L714
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	moveq #38,%d0
	add.l 12(%a5),%d0
	add.l %d6,%d0
	move.l %d0,40(%sp)
	move.l %d0,%a3
	clr.l %d7
.L715:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jeq .L815
	move.w #778,%d0
.L758:
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #129,14676056
	add.l %d5,%a3
	cmp.l %d7,%d3
	jne .L715
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	move.l 40(%sp),%d0
	add.l %d2,%d0
	move.l %d0,40(%sp)
	move.l %d0,%a3
	clr.l %d7
.L759:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jeq .L816
	move.w #778,%d0
.L760:
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #129,14676056
	add.l %d5,%a3
	cmp.l %d7,%d3
	jne .L759
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	add.l 40(%sp),%d2
	clr.l %d7
.L761:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jeq .L817
.L775:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	cmp.l %d7,%d3
	jeq .L706
.L806:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jne .L775
.L817:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	cmp.l %d7,%d3
	jne .L806
	jra .L706
.L744:
	move.l 74(%sp),%a1
	clr.l %d6
	move.b 4(%a1),%d6
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l %a0,%d0
	jls .L747
.L770:
	move.l %d3,%d1
	and.l #255,%d2
	move.l %d2,-(%sp)
	addq.w #2,%a2
	move.w %a2,-(%sp)
	clr.w -(%sp)
	and.l #65520,%d5
	move.l %d5,-(%sp)
	pea 12.w
	lsr.l #4,%d3
	tst.l %d1
	sne %d1
	extb.l %d1
	sub.l %d1,%d3
	move.l %d3,-(%sp)
	pea 44.w
	move.l 94(%sp),-(%sp)
	pea 12(%a5)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L730
.L765:
	move.w #1018,%d0
	jra .L711
.L815:
	move.w #1018,%d0
	jra .L758
.L816:
	move.w #1018,%d0
	jra .L760
.L808:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a5),%d5
	move.l 24(%a5),%d3
	move.l %d5,%d0
	muls.l %d3,%d0
	move.l %d0,%a3
	move.w %d0,40(%sp)
	subq.w #4,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L709
	move.b #2,44(%sp)
	moveq #36,%d0
	add.l 12(%a5),%d0
	move.l %a3,%d2
	add.l %d2,%d2
	add.l %a3,%d2
	lsl.l #2,%d2
	add.l %d0,%d2
	clr.l %d6
	move.w %d4,%a4
	move.b 44(%sp),%d4
	jra .L710
.L811:
	tst.l 44(%sp)
	jne .L752
	moveq #4,%d2
	jra .L737
.L714:
	moveq #38,%d7
	add.l 12(%a5),%d7
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	add.l %d6,%d7
	move.l %d7,40(%sp)
	clr.l %d6
.L716:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L766
	move.w #778,%d0
.L717:
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d7,14676052
	move.w #129,14676056
	add.l %d5,%d7
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L716
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	move.l 40(%sp),%d0
	add.l %d2,%d0
	move.l %d0,40(%sp)
	move.l %d0,%d7
	clr.l %d6
.L718:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L767
	move.w #778,%d0
.L719:
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d7,14676052
	move.w #129,14676056
	add.l %d5,%d7
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L718
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	add.l 40(%sp),%d2
	clr.l %d6
.L720:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L768
.L818:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	addq.l #1,%d6
	cmp.l %d6,%d3
	jeq .L706
.L807:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L818
.L768:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L807
	jra .L706
.L767:
	move.w #1018,%d0
	jra .L719
.L766:
	move.w #1018,%d0
	jra .L717
.L709:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d5
	move.l %d5,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d5
	move.l %d5,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l %d5,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jra .L706
.L752:
	move.w %a2,%d0
	ext.l %d0
	muls.l 66(%sp),%d0
	add.l 82(%sp),%d0
	add.l %d6,%d6
	add.l %d0,%d6
	move.l %d3,%d7
	lsl.l #6,%d7
	or.w 50(%sp),%d7
	clr.l %d2
	move.l 60(%sp),%d3
	move.l 44(%sp),%d5
	move.b %d4,48(%sp)
.L753:
	move.l %d2,%d4
	addq.l #1,%d2
	jsr (%a4)
	bftst %d4{#29:#3}
	jne .L771
	move.w #1018,%d0
.L754:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d5,%d2
	jne .L753
	move.b 48(%sp),%d4
	moveq #4,%d2
	jra .L737
.L812:
	move.w %a2,%d0
	ext.l %d0
	muls.l 66(%sp),%d0
	add.l 82(%sp),%d0
	add.l %d6,%d6
	add.l %d0,%d6
	move.l %d3,%d7
	lsl.l #6,%d7
	or.w 50(%sp),%d7
	clr.l %d3
	move.l 60(%sp),%d5
	move.l %a2,48(%sp)
	move.w %d4,%a2
	move.w %d7,%d4
	move.l 44(%sp),%d7
.L756:
	move.l %d3,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L819
	move.w #778,%d0
.L757:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d4,14676056
	add.l %d5,%d6
	cmp.l %d7,%d3
	jne .L756
	move.w %a2,%d4
	move.l 48(%sp),%a2
	moveq #5,%d2
	jra .L737
.L771:
	move.w #778,%d0
	jra .L754
.L819:
	move.w #1018,%d0
	jra .L757
.L723:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L814:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_10_llvm_5696630087993398746
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L742:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L813:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L738:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a4
	move.l 76(%sp),%a2
	move.b 75(%sp),54(%sp)
.L821:
	clr.l %d2
	move.b 54(%sp),%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l %d2,%a0
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a4,%d0.l),%a0
	move.l 8(%a0),%d3
	move.l 12(%a0),%a5
	move.b 16(%a0),%d1
	move.w %d1,%a3
	move.l (%a0),%d4
	move.l 4(%a0),%d5
	move.l %d4,44(%sp)
	move.l %d5,48(%sp)
	move.b 17(%a0),%d7
	pea 18.w
	move.l %a2,-(%sp)
	move.l %a0,-(%sp)
	jsr memcpy
	move.l 8(%a2),%a0
	move.b 16(%a2),%d5
	move.w %d5,%a1
	move.l 12(%a2),%d1
	move.b 17(%a2),%d0
	lea (12,%sp),%sp
	cmp.l %a0,%d3
	jeq .L848
.L822:
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L835
.L849:
	moveq #64,%d3
	sub.b %d6,%d3
	move.b %d3,55(%sp)
	clr.w %d4
	move.b %d3,%d4
	move.w %d4,52(%sp)
.L824:
	and.l #2147483644,%d1
	jeq .L820
	lsl.l #2,%d2
	move.l 48(%a4,%d2.l),%a5
	addq.l #2,%a5
	move.l 40(%a4),%a3
	move.l 36(%a4),%a4
	tst.b 54(%sp)
	jeq .L836
	move.w #71,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
.L826:
	move.l %a0,%a2
	addq.l #4,%a0
	moveq #20,%d5
	cmp.l %d4,%d5
	jeq .L837
	moveq #21,%d6
	cmp.l %d4,%d6
	jne .L828
	moveq #1,%d0
.L827:
	tst.b 54(%sp)
	jne .L829
.L850:
	lsl.l #2,%d0
	move.l 60(%sp),%a2
	move.l (%a2,%d0.l),%d3
	bfextu %d3{#8:#8},%d2
.L830:
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
.L831:
	move.l %d4,%d5
	lsr.l #5,%d5
	moveq #-32,%d0
	and.l %d4,%d0
	add.l %d5,%d0
	lsl.l #2,%d0
	move.l %d4,%d5
	add.l %d5,%d5
	and.l #62,%d5
	add.l %d5,%d0
	add.l %a5,%d0
	move.l %d0,%d5
	addq.l #1,%d5
	cmp.l %a3,%d5
	jcc .L832
	move.w %d3,%d6
	lsr.w #4,%d6
	move.w %d1,%d7
	and.w #240,%d7
	or.w %d6,%d7
	move.w %d2,%d6
	lsl.w #4,%d6
	and.w #3840,%d6
	or.w %d7,%d6
	add.l %d5,%d5
	lea (%a4,%d5.l),%a2
	move.w %d6,(%a2)
	add.l %a6,%d0
	cmp.l %a3,%d0
	jcc .L832
	lsl.w #8,%d2
	and.w #3840,%d2
	lsl.w #4,%d1
	and.w #255,%d1
	or.w %d2,%d1
	and.w #15,%d3
	or.w %d3,%d1
	add.l %d0,%d0
	lea (%a4,%d0.l),%a2
	move.w %d1,(%a2)
	addq.l #1,%d4
	cmp.l %d4,%a1
	jne .L826
.L820:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L835:
	clr.w 52(%sp)
	clr.b 55(%sp)
	jra .L824
.L848:
	move.w %a3,%d6
	cmp.b %d6,%d5
	jne .L822
	cmp.b %d7,%d0
	jne .L822
	cmp.l %a5,%d1
	jne .L822
	move.l 44(%sp),%d3
	move.l 48(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L820
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L835
	jra .L849
.L836:
	move.w #67,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
	jra .L826
.L837:
	clr.l %d0
	tst.b 54(%sp)
	jeq .L850
.L829:
	move.b -3(%a0),%d5
	clr.l %d0
	move.b 2(%a2),%d0
	lsl.l #8,%d0
	or.b 3(%a2),%d0
	clr.l %d2
	move.b %d5,%d2
	move.l %d2,%d3
	swap %d3
	clr.w %d3
	or.w %d0,%d3
.L834:
	cmp.b #64,55(%sp)
	jeq .L830
	and.w #255,%d5
	muls.w 52(%sp),%d5
	move.w %d5,%d2
	lsr.w #6,%d2
	move.w %d0,%d1
	lsr.w #8,%d1
	muls.w 52(%sp),%d1
	lsr.w #6,%d1
	and.w #255,%d0
	muls.w 52(%sp),%d0
	move.w %d0,%d3
	lsr.w #6,%d3
	jra .L831
.L828:
	move.b -3(%a0),%d5
	clr.l %d0
	move.b 2(%a2),%d0
	lsl.l #8,%d0
	or.b 3(%a2),%d0
	clr.l %d2
	move.b %d5,%d2
	move.l %d2,%d3
	swap %d3
	clr.w %d3
	or.w %d0,%d3
	move.w #-17,%a2
	add.l %d4,%a2
	moveq #2,%d6
	cmp.l %a2,%d6
	scc %d1
	extb.l %d1
	neg.l %d1
	and.l 56(%sp),%d1
	jeq .L834
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
	jra .L831
.L832:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List12colour_moves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List12colour_moves, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List12colour_moves:
	movem.l #8248,-(%sp)
	move.l 20(%sp),%a3
	move.b 31(%sp),%d1
.L852:
	move.l 24(%sp),%d0
	moveq #13,%d2
	lsl.w %d2,%d0
	moveq #9,%d2
	lsl.w %d2,%d1
	or.w %d1,%d0
	or.w #3072,%d0
	move.l 44(%a3),%d1
	move.l 40(%a3),%a1
	cmp.l %d1,%a1
	jls .L853
	move.l 36(%a3),%a2
	move.l %d1,%d2
	add.l %d2,%d2
	lea (%a2,%d2.l),%a0
	move.w #262,(%a0)
	move.l %d1,%a4
	addq.l #1,%a4
	cmp.l %a1,%a4
	jcc .L853
	lea 2(%a2,%d2.l),%a2
	move.w %d0,(%a2)
	addq.l #6,%a0
	move.w #66,%a4
	add.l %d1,%a4
	move.l %d1,%d0
	addq.l #2,%d0
	move.w #382,%d2
	sub.w %d1,%d2
.L855:
	cmp.l %d0,%a1
	jls .L853
	lea (-2,%a0),%a2
	move.w %d2,%d1
	add.w %d0,%d1
	move.w %d1,(%a2)
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l %a1,%d1
	jcc .L853
	clr.w (%a0)
	addq.l #2,%d0
	move.l %d0,44(%a3)
	addq.l #4,%a0
	cmp.l %d0,%a4
	jne .L855
	movem.l (%sp)+,#7172
	rts
.L853:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List12colour_moves, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List12colour_moves
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List3new,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List3new, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List3new:
	link.w %a5,#-68
	movem.l #15408,-(%sp)
	move.l 12(%a5),%a0
	move.l 24(%a5),%d2
.L860:
	move.l 8(%a0),%d0
	move.l 4(%a0),%d1
	sub.l %d0,%d1
	cmp.l #2839,%d1
	jls .L861
	move.l (%a0),%d1
	move.l %d0,%d3
	add.l #2840,%d3
	move.l %d3,8(%a0)
	tst.l %d1
	jeq .L861
	move.l %d1,%a2
	add.l %d0,%a2
	move.l %a2,-24(%a5)
	move.l #1420,-20(%a5)
	clr.l -60(%a5)
	clr.l -56(%a5)
	pea 16.w
	clr.l -(%sp)
	pea -16(%a5)
	lea memset,%a3
	jsr (%a3)
	moveq #1,%d3
	move.l %d3,-52(%a5)
	pea 14.w
	clr.l -(%sp)
	pea -48(%a5)
	jsr (%a3)
	moveq #1,%d4
	move.l %d4,-34(%a5)
	clr.l -30(%a5)
	clr.w -26(%a5)
	move.w #508,(%a2)
	move.w #3,2(%a2)
	move.l -20(%a5),%d0
	lea (24,%sp),%sp
	moveq #2,%d1
	cmp.l %d0,%d1
	jcc .L865
	move.l -24(%a5),%a0
	move.w #268,4(%a0)
	subq.l #3,%d0
	jeq .L865
	move.w #17,6(%a0)
	move.l -20(%a5),%d0
	moveq #4,%d1
	cmp.l %d0,%d1
	jcc .L865
	move.l -24(%a5),%a0
	move.w #142,8(%a0)
	subq.l #5,%d0
	jeq .L865
	move.w #11393,10(%a0)
	move.l -20(%a5),%d0
	moveq #6,%d4
	cmp.l %d0,%d4
	jcc .L865
	move.l -24(%a5),%a0
	move.w #144,12(%a0)
	subq.l #7,%d0
	jeq .L865
	move.w #11457,14(%a0)
	move.l -20(%a5),%d0
	moveq #8,%d3
	cmp.l %d0,%d3
	jcc .L865
	move.l -24(%a5),%a0
	move.w #260,16(%a0)
	moveq #9,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w #36,18(%a0)
	move.l -20(%a5),%d0
	moveq #10,%d1
	cmp.l %d0,%d1
	jcc .L865
	move.l -24(%a5),%a0
	move.w #256,20(%a0)
	moveq #11,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #512,22(%a0)
	move.l -20(%a5),%d0
	move.l -24(%a5),%a0
	move.l 20(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #12,%d4
	cmp.l %d0,%d4
	jcc .L865
	move.w #288,24(%a0)
	moveq #13,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w %d1,26(%a0)
	moveq #14,%d1
	cmp.l %d0,%d1
	jeq .L865
	move.w #290,28(%a0)
	moveq #15,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w 22(%a5),30(%a0)
	move.l %d2,%d3
	clr.w %d3
	swap %d3
	move.w %d3,%d1
	moveq #16,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w #292,32(%a0)
	moveq #17,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %d3,34(%a0)
	moveq #18,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #294,36(%a0)
	moveq #19,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %d2,%a1
	move.w %d2,38(%a0)
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #296,40(%a0)
	moveq #21,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %d1,42(%a0)
	moveq #22,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #298,44(%a0)
	moveq #23,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %d2,46(%a0)
	moveq #24,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #300,48(%a0)
	moveq #25,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %d1,50(%a0)
	moveq #26,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #302,52(%a0)
	moveq #27,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %d2,54(%a0)
	moveq #28,%d2
	cmp.l %d0,%d2
	jeq .L865
	move.w #304,56(%a0)
	moveq #29,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w %d1,58(%a0)
	moveq #30,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w #306,60(%a0)
	moveq #31,%d2
	cmp.l %d0,%d2
	jeq .L865
	move.w %a1,62(%a0)
	moveq #32,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #308,64(%a0)
	moveq #33,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %d1,66(%a0)
	moveq #34,%d2
	cmp.l %d0,%d2
	jeq .L865
	move.w #310,68(%a0)
	moveq #35,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w %a1,70(%a0)
	moveq #36,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w #312,72(%a0)
	moveq #37,%d2
	cmp.l %d0,%d2
	jeq .L865
	move.w %d1,74(%a0)
	moveq #38,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w #314,76(%a0)
	moveq #39,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w %a1,78(%a0)
	moveq #40,%d2
	cmp.l %d0,%d2
	jeq .L865
	move.w #316,80(%a0)
	moveq #41,%d3
	cmp.l %d0,%d3
	jeq .L865
	move.w %d1,82(%a0)
	moveq #42,%d4
	cmp.l %d0,%d4
	jeq .L865
	move.w #318,84(%a0)
	moveq #43,%d1
	cmp.l %d0,%d1
	jeq .L865
	move.w %a1,86(%a0)
	moveq #44,%d0
	move.l %d0,-16(%a5)
	moveq #44,%d1
	move.l %d1,-12(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea -60(%a5)
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List12colour_moves,%a2
	jsr (%a2)
	pea 1.w
	clr.l -(%sp)
	pea -60(%a5)
	jsr (%a2)
	clr.l -(%sp)
	pea 1.w
	pea -60(%a5)
	jsr (%a2)
	lea (36,%sp),%sp
	pea 1.w
	pea 1.w
	pea -60(%a5)
	jsr (%a2)
	clr.l -(%sp)
	pea 2.w
	pea -60(%a5)
	jsr (%a2)
	pea 1.w
	pea 2.w
	pea -60(%a5)
	jsr (%a2)
	lea (32,%sp),%sp
	clr.l (%sp)
	pea 3.w
	pea -60(%a5)
	jsr (%a2)
	pea 1.w
	pea 3.w
	pea -60(%a5)
	jsr (%a2)
	clr.l -(%sp)
	pea 4.w
	pea -60(%a5)
	jsr (%a2)
	lea (36,%sp),%sp
	pea 1.w
	pea 4.w
	pea -60(%a5)
	jsr (%a2)
	clr.l -(%sp)
	pea 5.w
	pea -60(%a5)
	jsr (%a2)
	pea 1.w
	pea 5.w
	pea -60(%a5)
	jsr (%a2)
	lea (32,%sp),%sp
	clr.l (%sp)
	pea 6.w
	pea -60(%a5)
	jsr (%a2)
	pea 1.w
	pea 6.w
	pea -60(%a5)
	jsr (%a2)
	clr.l -(%sp)
	pea 7.w
	pea -60(%a5)
	jsr (%a2)
	lea (36,%sp),%sp
	pea 1.w
	pea 7.w
	pea -60(%a5)
	jsr (%a2)
	move.l -16(%a5),%a0
	move.l %a0,-4(%a5)
	move.l -20(%a5),%d1
	move.l -24(%a5),%a1
	lea (12,%sp),%sp
	cmp.l %a0,%d1
	jls .L865
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #258,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 2(%a1,%d0.l),%a3
	clr.w (%a3)
	move.l %a0,%d2
	addq.l #2,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 4(%a1,%d0.l),%a3
	move.w #146,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 6(%a1,%d0.l),%a3
	move.w #56,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 8(%a1,%d0.l),%a3
	move.w #148,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 10(%a1,%d0.l),%a3
	move.w #184,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 12(%a1,%d0.l),%a3
	move.w #264,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 14(%a1,%d0.l),%a3
	clr.w (%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 16(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (9,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 18(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	move.l -24(%a5),%a1
	lea (10,%a0),%a3
	cmp.l %a3,%d1
	jls .L865
	lea 20(%a1,%d0.l),%a3
	move.w #224,(%a3)
	lea (11,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 22(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (12,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 24(%a1,%d0.l),%a3
	move.w #226,(%a3)
	lea (13,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 26(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (14,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 28(%a1,%d0.l),%a3
	move.w #228,(%a3)
	lea (15,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 30(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (16,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 32(%a1,%d0.l),%a3
	move.w #230,(%a3)
	lea (17,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 34(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (18,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 36(%a1,%d0.l),%a3
	move.w #232,(%a3)
	lea (19,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 38(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (20,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 40(%a1,%d0.l),%a3
	move.w #234,(%a3)
	lea (21,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 42(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (22,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 44(%a1,%d0.l),%a3
	move.w #236,(%a3)
	lea (23,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 46(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (24,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 48(%a1,%d0.l),%a3
	move.w #238,(%a3)
	lea (25,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 50(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (26,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 52(%a1,%d0.l),%a3
	move.w #240,(%a3)
	lea (27,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 54(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (28,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 56(%a1,%d0.l),%a3
	move.w #242,(%a3)
	lea (29,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 58(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (30,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 60(%a1,%d0.l),%a3
	move.w #244,(%a3)
	lea (31,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 62(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (32,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 64(%a1,%d0.l),%a3
	move.w #246,(%a3)
	lea (33,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 66(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (34,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 68(%a1,%d0.l),%a3
	move.w #248,(%a3)
	lea (35,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 70(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (36,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 72(%a1,%d0.l),%a3
	move.w #250,(%a3)
	lea (37,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 74(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (38,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 76(%a1,%d0.l),%a3
	move.w #252,(%a3)
	lea (39,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 78(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (40,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 80(%a1,%d0.l),%a3
	move.w #254,(%a3)
	lea (41,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 82(%a1,%d0.l),%a1
	clr.w (%a1)
	lea (42,%a0),%a1
	move.l %a1,-16(%a5)
	move.l -20(%a5),%d1
	cmp.l %a1,%d1
	jls .L865
	move.l -24(%a5),%a1
	lea 84(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (43,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 86(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (44,%a0),%a1
	cmp.l %a1,%d1
	jls .L865
	move.l -24(%a5),%a1
	lea 88(%a1,%d0.l),%a3
	move.w #-8191,(%a3)
	lea (45,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 90(%a1,%d0.l),%a1
	move.w #-256,(%a1)
	move.l -20(%a5),%d1
	lea (46,%a0),%a1
	cmp.l %a1,%d1
	jls .L865
	move.l -24(%a5),%a1
	lea 92(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (47,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 94(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (48,%a0),%a1
	cmp.l %a1,%d1
	jls .L865
	move.l -24(%a5),%a1
	lea 96(%a1,%d0.l),%a3
	move.w #-8143,(%a3)
	lea (49,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 98(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	lea (50,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 100(%a1,%d0.l),%a3
	move.w #272,(%a3)
	lea (51,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 102(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (52,%a0),%a1
	cmp.l %a1,%d1
	jls .L865
	move.l -24(%a5),%a1
	lea 104(%a1,%d0.l),%a3
	move.w #258,(%a3)
	lea (53,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 106(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (54,%a0),%a1
	cmp.l %a1,%d1
	jls .L865
	move.l -24(%a5),%a1
	lea 108(%a1,%d0.l),%a3
	move.w #146,(%a3)
	lea (55,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 110(%a1,%d0.l),%a1
	move.w #56,(%a1)
	move.l -20(%a5),%d1
	lea (56,%a0),%a1
	cmp.l %a1,%d1
	jls .L865
	move.l -24(%a5),%a1
	lea 112(%a1,%d0.l),%a3
	move.w #148,(%a3)
	lea (57,%a0),%a3
	cmp.l %d1,%a3
	jcc .L865
	lea 114(%a1,%d0.l),%a1
	move.w #184,(%a1)
	move.l 16(%a5),%a1
	move.l 16(%a1),-68(%a5)
	move.l 12(%a1),%d3
	move.l -68(%a5),%d1
	muls.l %d3,%d1
	add.w #-40,%d1
	move.l -20(%a5),%d2
	lea (58,%a0),%a1
	cmp.l %a1,%d2
	jls .L865
	move.l -24(%a5),%a1
	lea 116(%a1,%d0.l),%a3
	move.w #264,(%a3)
	lea (59,%a0),%a3
	cmp.l %d2,%a3
	jcc .L865
	lea 118(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	move.l -20(%a5),%d2
	lea (60,%a0),%a1
	cmp.l %a1,%d2
	jls .L865
	move.l -24(%a5),%a1
	lea 120(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (61,%a0),%a3
	cmp.l %d2,%a3
	jcc .L865
	lea 122(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	tst.l %d3
	jne .L983
	lea (62,%a0),%a0
.L868:
	move.l -20(%a5),%d1
	cmp.l %a0,%d1
	jls .L865
	move.l -24(%a5),%a1
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #-7887,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 2(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 4(%a1,%d0.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L865
	lea 6(%a1,%d0.l),%a1
	clr.w (%a1)
	addq.l #4,%a0
	move.l %a0,-16(%a5)
	move.l %a0,-8(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea -60(%a5)
	jsr (%a2)
	move.l -16(%a5),%d0
	move.l -20(%a5),%a1
	lea (12,%sp),%sp
	cmp.l %d0,%a1
	jls .L865
	move.l -24(%a5),%a0
	move.l %d0,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a3
	move.w #-7631,(%a3)
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 2(%a0,%d1.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 4(%a0,%d1.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 6(%a0,%d1.l),%a0
	clr.w (%a0)
	addq.l #4,%d0
	move.l %d0,-16(%a5)
	pea 1.w
	clr.l -(%sp)
	pea -60(%a5)
	jsr (%a2)
	move.l -16(%a5),%d1
	move.l -20(%a5),%a1
	lea (12,%sp),%sp
	cmp.l %d1,%a1
	jls .L865
	move.l -24(%a5),%a0
	move.l %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w #-7375,(%a2)
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 2(%a0,%d0.l),%a2
	move.w #-2,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 4(%a0,%d0.l),%a2
	move.w #272,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 6(%a0,%d0.l),%a0
	clr.w (%a0)
	move.l -20(%a5),%a1
	move.l %d1,%a0
	addq.l #4,%a0
	cmp.l %a0,%a1
	jls .L865
	move.l -24(%a5),%a0
	lea 8(%a0,%d0.l),%a2
	move.w #-7167,(%a2)
	addq.l #2,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 10(%a0,%d0.l),%a0
	move.w #-256,(%a0)
	move.w %d3,%d2
	moveq #12,%d4
	lsl.w %d4,%d2
	and.w #28672,%d2
	lsl.w #1,%d3
	and.w #-528,%d3
	or.w %d2,%d3
	or.w #512,%d3
	move.l -20(%a5),%a1
	move.l %d1,%a0
	addq.l #6,%a0
	cmp.l %a0,%a1
	jls .L865
	move.l -24(%a5),%a0
	lea 12(%a0,%d0.l),%a2
	move.w #256,(%a2)
	move.l %d1,%d2
	addq.l #7,%d2
	cmp.l %a1,%d2
	jcc .L865
	lea 14(%a0,%d0.l),%a0
	move.w %d3,(%a0)
	addq.l #8,%d1
	move.l %d1,-16(%a5)
	cmp.l -20(%a5),%d1
	jcc .L865
	move.w #16,%a0
	add.l %d0,%a0
	add.l -24(%a5),%a0
	move.w #-1,(%a0)
	move.l -16(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-16(%a5)
	cmp.l -20(%a5),%d0
	jcc .L865
	add.l %d0,%d0
	add.l -24(%a5),%d0
	move.l %d0,%a0
	move.w #-2,(%a0)
	addq.l #1,-16(%a5)
	pea 60.w
	pea -60(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -92(%a5),#3132
	unlk %a5
	rts
.L864:
.L861:
	move.l 8(%a5),%a0
	move.b #2,17(%a0)
	movem.l -92(%a5),#3132
	unlk %a5
	rts
.L983:
	move.l -20(%a5),%d2
	move.l 16(%a5),%a1
	move.l (%a1),%d1
	add.l -24(%a5),%d0
	move.l %d0,%a1
	lea (130,%a1),%a1
	lea (62,%a0),%a0
	clr.l %d4
	move.w #224,%d0
	sub.w %a0,%d0
	move.w %d0,-64(%a5)
	move.w #226,%d0
	sub.w %a0,%d0
	move.w %d0,-62(%a5)
.L869:
	addq.l #1,%d4
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	cmp.l %d2,%a0
	jcc .L865
	lea (-6,%a1),%a3
	move.w -64(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L865
	lea (-4,%a1),%a3
	move.w %d5,(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L865
	lea (-2,%a1),%a3
	move.w -62(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L865
	move.w %d1,(%a1)
	addq.l #4,%a0
	add.l -68(%a5),%d1
	addq.l #8,%a1
	cmp.l %d3,%d4
	jne .L869
	jra .L868
.L865:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List3new, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List3new
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L985:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L986
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L986
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L989
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L989
	add.l %d0,%a0
	clr.l %d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	clr.l %d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.b 3(%a0),%d0
	move.b 4(%a0),%d5
	move.b 5(%a0),%d4
	move.b 6(%a0),%d3
	move.b 7(%a0),%d2
	move.w %d1,(%a1)
	move.w %d0,2(%a1)
	move.b %d5,4(%a1)
	move.b %d4,5(%a1)
	move.b %d3,6(%a1)
	move.b %d2,7(%a1)
	movem.l (%sp)+,#60
	rts
.L986:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L989:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_26
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note
	.section	.text.f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes, @function
f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a5
	move.l 72(%sp),%a2
	move.l 76(%sp),%d3
.L993:
	tst.w 20(%a5)
	jne .L992
	move.l 12(%a5),%d2
	move.b 35(%a5),%d5
	move.l 16(%a5),%d4
	move.w 2(%a5),%a0
	move.l (%a5),%d0
	move.l 4(%a5),%d1
	move.l %d3,%d6
	subq.l #4,%d6
	move.l %d6,52(%sp)
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,%a3
	move.l %d4,44(%sp)
.L996:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1013
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1014
	moveq #1,%d2
.L998:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1001
	move.l %a0,%d1
	moveq #22,%d2
	lsr.l %d2,%d1
	and.l #1020,%d1
	clr.l %d2
	move.b 4(%a2),%d2
	lsl.l #8,%d2
	or.b 5(%a2),%d2
	add.l %d2,%d1
	cmp.l %d3,%d1
	jhi .L1015
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1001
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1001
	clr.l %d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1003
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1001
	clr.l %d4
	move.b 2(%a0),%d4
	moveq #9,%d2
	lsl.l %d2,%d4
	move.l %d4,48(%sp)
	clr.l %d4
	move.b 3(%a0),%d4
	add.l %d4,%d4
	move.l %d4,%d2
	or.l 48(%sp),%d2
	cmp.l %a6,%d2
	jhi .L1003
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1008
	sub.l %a0,%a0
.L1004:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1005
	moveq #1,%d0
.L1005:
	and.w #255,%d0
	and.l #0xFFFF,%d1
	divu.w %d0,%d1
	move.w %d1,28(%a5)
	move.w %a1,%d6
	move.b %d6,33(%a5)
	move.b %d6,34(%a5)
	addq.l #1,44(%sp)
	move.l 44(%sp),16(%a5)
	move.l 44(%sp),-(%sp)
	move.l 84(%sp),-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	pea 72(%sp)
	jsr (%a3)
	move.l 76(%sp),%d0
	move.l 80(%sp),%d1
	move.l %d0,(%a5)
	move.l %d1,4(%a5)
	move.l %d0,%d7
	clr.w %d7
	clr.l %d6
	swap %d7
	move.w %d7,20(%a5)
	move.w %d0,%a0
	lea (20,%sp),%sp
	move.l %d6,%d4
	or.l %d7,%d4
	jeq .L996
.L995:
.L992:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1008:
	move.w %d1,%a0
	jra .L1004
.L1014:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L998
.L1013:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1003:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_27
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1015:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1001:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
.L1017:
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER,%a2
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1161
	cmp.w #1,%d0
	jls .L1162
	subq.w #1,%d0
.L1024:
	move.w %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44
	clr.w %d2
.L1020:
	tst.l %a2
	jeq .L1026
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4,%d3
	moveq #3,%d1
	cmp.l %d3,%d1
	jcc .L1027
	move.b 3(%a2),%d7
	clr.l %d0
	move.b %d7,%d0
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46,%d1
	jne .L1163
	clr.l %d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1030
	move.l %d0,%a3
	subq.l #1,%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1043
	move.w #3,%a3
.L1043:
	sub.l %a6,%a6
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50,%a5
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,%a4
.L1044:
	move.l %a6,%d7
	addq.l #1,%a6
	clr.l 16(%a5)
	clr.l -(%sp)
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	pea 60(%sp)
	jsr (%a4)
	move.l 64(%sp),%d0
	move.l %d0,(%a5)
	move.l 68(%sp),4(%a5)
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	clr.l %d4
	move.w %d5,%d1
	move.w %d5,20(%a5)
	move.b 32(%a5),%d0
	lea (20,%sp),%sp
	jne .L1045
	move.b 33(%a5),%d0
	jeq .L1047
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1050
	move.b %d6,34(%a5)
.L1047:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1164
.L1053:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1044
.L1156:
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46,%d1
.L1030:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
.L1026:
	move.l #3,68(%sp)
	move.l #2,72(%sp)
	clr.l 76(%sp)
	clr.l 80(%sp)
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+16,%a1
	clr.w %d4
	sub.l %a6,%a6
	clr.l %d6
.L1054:
	lea (14,%a1),%a0
	move.w 12(%a1),%d3
	jne .L1057
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%a0
	jeq .L1056
	subq.l #1,%d6
	jeq .L1056
	move.w 26(%a1),%d3
	jeq .L1056
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d6
.L1058:
	move.l 68(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d7
	lsl.l %d0,%d7
	move.w 8(%a0),%d0
	cmp.w %d3,%d0
	jcc .L1093
.L1171:
	tst.w %d0
	jeq .L1093
	cmp.w #1,%d0
	jeq .L1165
	cmp.w 10(%a0),%d0
	jeq .L1166
.L1084:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d7,%d4
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%a1
	jeq .L1056
.L1055:
	moveq #2,%d1
	cmp.l %d6,%d1
	jne .L1054
.L1056:
	tst.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	jeq .L1059
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50,%a0
	clr.l %d0
.L1060:
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%a4
.L1062:
	move.l %a0,%a1
	lea (38,%a0),%a0
	move.l %d0,%d6
	addq.l #1,%d0
	move.w %d0,%d1
	subq.w #1,%d1
	and.l #15,%d1
	moveq #1,%d3
	lsl.l %d1,%d3
	move.w %d4,%d1
	and.w %d3,%d1
	jne .L1063
	move.l -26(%a0),%a2
	tst.l %a2
	jeq .L1063
	btst #0,-3(%a0)
	jeq .L1064
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1167
	or.w %d3,%d2
.L1063:
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202,%a0
	jne .L1062
.L1059:
	tst.w %d2
	jeq .L1061
	move.w %d2,14676118
.L1061:
	clr.w %d3
	cmp.w %a6,%d3
	jeq .L1075
	move.w %a6,%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1075:
	not.w %d2
	and.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%d2
	move.w %a6,%d0
	or.w %d2,%d0
	move.w %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L1162:
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28
	jne .L1168
	tst.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42
	jne .L1169
.L1025:
	move.l %d1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1020
.L1166:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1157
	clr.l %d0
	move.b 2(%a2),%d0
	moveq #9,%d3
	lsl.l %d3,%d0
	clr.l %d3
	move.b 3(%a2),%d3
	add.l %d3,%d3
	or.l %d3,%d0
	move.l %d0,%d3
	addq.l #8,%d3
	cmp.l %a3,%d3
	jhi .L1091
	tst.l %d0
	jeq .L1170
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a3
	add.l #14676128,%a3
	move.l %a2,(%a3)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1084
.L1057:
	lea (12,%a1),%a2
	move.l %d6,%d0
	lsl.l #2,%d0
	move.l %a1,%d1
	move.l %a0,%a1
	move.l %d1,%a0
	addq.l #1,%d6
	move.l 68(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d7
	lsl.l %d0,%d7
	move.w 8(%a0),%d0
	cmp.w %d3,%d0
	jcs .L1171
.L1093:
	or.w %d7,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1172
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.b #1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+85(%d0.l*2)
	move.w 8(%a0),%d0
	jeq .L1084
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1084
.L1165:
	move.l (%a0),%a3
	lea (4,%a0),%a2
	move.l (%a2),%a4
	moveq #3,%d3
	cmp.l %a4,%d3
	jcc .L1157
	clr.l %d0
	move.b 2(%a3),%d0
	moveq #9,%d3
	lsl.l %d3,%d0
	clr.l %d3
	move.b 3(%a3),%d3
	add.l %d3,%d3
	or.l %d3,%d0
	move.l %d0,%d3
	addq.l #8,%d3
	cmp.l %a4,%d3
	jhi .L1091
	lsl.l #4,%d1
	move.l %a3,%d3
	addq.l #8,%d3
	move.l %d1,%a3
	add.l #14676128,%a3
	move.l %d3,(%a3)
	lsr.l #1,%d0
	addq.l #4,%a3
	move.w %d0,(%a3)
	moveq #1,%d0
	cmp.l (%a2),%d0
	jcc .L1157
	move.l (%a0),%a3
	clr.l %d0
	move.b (%a3),%d0
	lsl.l #8,%d0
	or.b 1(%a3),%d0
	move.l %d1,%a3
	add.l #14676134,%a3
	move.w %d0,(%a3)
	moveq #4,%d3
	cmp.l (%a2),%d3
	jcc .L1173
	move.l (%a0),%a2
	clr.w %d0
	move.b 4(%a2),%d0
	add.l #14676136,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	move.w %a6,%d0
	or.w %d7,%d0
	move.w %d0,%a6
	move.w 8(%a0),%d0
	jra .L1084
.L1163:
	tst.b %d7
	jeq .L1030
	move.l %d0,%d5
	moveq #4,%d6
	cmp.l %d5,%d6
	jcc .L1032
	moveq #4,%d5
.L1032:
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+70,%a3
	clr.l %d4
	lea f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes,%a4
.L1033:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1034
.L1175:
	move.b 13(%a3),%d0
	jeq .L1036
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1039
	move.b %d6,14(%a3)
.L1036:
	move.w (%a3),%d0
	jeq .L1174
.L1042:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1156
.L1160:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1175
.L1034:
	move.b %d0,%d7
	subq.b #1,%d7
	move.b %d7,12(%a3)
	cmp.b #1,%d0
	jne .L1037
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1176:
	move.w (%a3),%d0
	jne .L1042
	jra .L1174
.L1161:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1024
	moveq #64,%d0
	move.w %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1020
.L1169:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1020
.L1168:
	and.w #-9,%d2
	tst.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42
	jeq .L1025
	jra .L1169
.L1174:
	move.l %d1,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	pea -20(%a3)
	jsr (%a4)
	move.w (%a3),%d0
	lea (16,%sp),%sp
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jne .L1160
	jra .L1156
.L1164:
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1044
	jra .L1156
.L1037:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1176
.L1045:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1048
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1177:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1053
	jra .L1164
.L1039:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1041
	move.w #256,%d0
.L1041:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1176
.L1048:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1177
.L1064:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1178
	lea (36,%a1),%a4
.L1069:
	lsl.l #4,%d6
	move.l %d6,%a5
	add.l #14676128,%a5
	move.l 8(%a1),(%a5)
	move.l %a2,%d7
	lsr.l #1,%d7
	addq.l #4,%a5
	move.w %d7,(%a5)
	addq.l #2,%a5
	move.w 22(%a1),(%a5)
	clr.b (%a4)
	move.w #-1,30(%a1)
	btst #0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+203
	jeq .L1070
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1070:
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
.L1073:
	btst #0,(%a3)
	jeq .L1074
	clr.b (%a3)
	move.w %a6,%d1
	or.w %d3,%d1
	move.w %d1,%a6
.L1074:
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202,%a0
	jeq .L1059
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%a4
	jra .L1062
.L1167:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1069
.L1178:
.L1068:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+203
	jne .L1179
.L1072:
	cmp.w %d1,%d7
	jeq .L1073
.L1182:
	lsl.l #4,%d6
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
	jra .L1073
.L1050:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1180
	add.w #-256,%d0
.L1181:
	move.w %d0,24(%a5)
	jra .L1177
.L1180:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1181
.L1179:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1073
	jra .L1182
.L1172:
	pea g_anon_175a8439a8140154cd201e42090946ef_5
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1173:
	pea g_anon_175a8439a8140154cd201e42090946ef_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1027:
	pea g_anon_175a8439a8140154cd201e42090946ef_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1170:
	pea g_anon_175a8439a8140154cd201e42090946ef_4
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1157:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1091:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1184:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1185
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1183
	btst #0,184(%a0)
	jeq .L1191
.L1186:
.L1183:
	move.l (%sp)+,%d2
	rts
.L1191:
	clr.b 502(%a0)
	clr.l 524(%a0)
	move.b 500(%a0),%d1
	and.b #1,%d1
	eor.b #1,%d1
	move.b %d1,%d2
	cmp.b 501(%a0),%d0
	sne %d1
	neg.b %d1
	or.b %d1,%d2
	move.b %d2,500(%a0)
	move.b %d0,501(%a0)
	move.l (%sp)+,%d2
	rts
.L1185:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1193:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1194
	move.l (%a0),%a1
	clr.l %d1
	move.b 1(%a1),%d1
	move.l %d1,%d2
	lsl.l #4,%d2
	add.l %d1,%d2
	lsl.l #2,%d2
	add.l 8(%a0),%d2
	move.b (%a1),%d1
	move.l %d1,%a0
	add.l %d1,%d1
	add.l %a0,%d1
	lsl.l #3,%d1
	add.l %a0,%d1
	lsl.l #4,%d1
	move.l %d2,%a2
	lea 4(%a2,%d1.l),%a0
	tst.l %d3
	jeq .L1195
	clr.l %d1
.L1196:
	cmp.l %a0,%d0
	jls .L1200
	addq.l #1,%d1
	clr.l %d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1196
.L1195:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1201
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1210
	clr.l %d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1201
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1194:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1210:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1201:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1200:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_25
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5count, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5count:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%d0
.L1212:
	moveq #9,%d1
	move.l %d0,%a0
	cmp.l 88(%a0),%d1
	jcc .L1213
	move.l %d0,%a1
	move.l 84(%a0),%a0
	move.b 9(%a0),%d1
	jne .L1227
	clr.l %d1
	clr.l %d4
.L1214:
	move.l %d4,%d0
	movem.l (%sp)+,#28
	rts
.L1227:
	clr.l %d2
	move.b %d1,%d2
	cmp.b #63,%d1
	jhi .L1228
	lea (424,%a1),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	clr.l %d4
	move.l #-425,%d3
	sub.l %d0,%d3
.L1217:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	move.l %d3,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jeq .L1229
.L1218:
	cmp.l %a0,%d2
	jne .L1217
.L1230:
	clr.l %d1
.L1219:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jeq .L1214
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jne .L1219
	jra .L1214
.L1229:
	cmp.b #1,-64(%a0)
	seq %d1
	extb.l %d1
	sub.l %d1,%d4
	cmp.l %a0,%d2
	jne .L1217
	jra .L1230
.L1213:
	pea g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1228:
	pea g_anon_c2200355701d8af05c661b0f719531d3_1_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5count, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5count
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find:
	subq.l #8,%sp
	movem.l #15392,-(%sp)
	move.l 36(%sp),%a0
	move.l 40(%sp),%a2
	move.b 47(%sp),%d2
	move.b 51(%sp),%d4
.L1232:
	move.b (%a0),%d0
	jeq .L1238
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	clr.l %d0
.L1234:
	cmp.l %a2,%d1
	jhi .L1236
	cmp.l %d0,%d3
	jeq .L1236
	cmp.b (%a0),%d2
	jeq .L1242
.L1237:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1234
.L1238:
	clr.w %d0
.L1233:
	move.l 32(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1084
	addq.l #8,%sp
	rts
.L1242:
	cmp.b 1(%a0),%d4
	jne .L1237
	and.l #255,%d4
	move.l %d4,24(%sp)
	clr.l 20(%sp)
	move.l 20(%sp),%d3
	move.l 24(%sp),%d4
	swap %d3
	swap %d4
	move.w %d4,%d3
	clr.w %d4
	moveq #24,%d0
	lsl.l %d0,%d2
	or.l %d4,%d2
	clr.l %d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	clr.l %d0
	move.b 4(%a0),%d0
	moveq #24,%d5
	lsl.l %d5,%d0
	clr.l %d4
	move.b 5(%a0),%d4
	swap %d4
	clr.w %d4
	or.l %d0,%d4
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.l %d4,%d0
	or.b 7(%a0),%d0
	or.l %d3,%d0
	move.l 32(%sp),%a0
	move.l %d0,2(%a0)
	or.w %d1,%d2
	move.l %d2,6(%a0)
	moveq #1,%d0
	move.l 32(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1084
	addq.l #8,%sp
	rts
.L1236:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person:
	link.w %a5,#-40
	movem.l #16176,-(%sp)
	move.l 12(%a5),%a1
	move.l 16(%a5),%d1
.L1244:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1245
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	lea 44(%a1,%d0.l),%a0
	move.l (%a0),-40(%a5)
	move.l (%a1),%a2
	move.b 70(%a2),%d2
	clr.l %d3
	move.b %d2,%d3
	cmp.b #4,%d2
	jhi .L1292
	cmp.l %d1,%d3
	jls .L1245
	tst.l -40(%a5)
	jeq .L1243
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a0),%d2
	move.l 8(%a0),-22(%a5)
	move.l 12(%a0),-32(%a5)
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1293
	cmp.w #16,%d3
	jhi .L1294
.L1252:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1295
	move.w 4(%a2),%d4
	move.w %d4,%d1
	add.w #-16,%d1
	move.w 6(%a2),-24(%a5)
	move.w 108(%a1),-28(%a5)
	move.w -28(%a5),%d6
	add.w #320,%d6
	move.w %d6,-26(%a5)
	move.w %d1,%d0
	and.w #-16,%d0
	cmp.w %d0,%d6
	jle .L1254
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1254
	move.l 8(%a5),%a0
	move.l 4088(%a0),-36(%a5)
	moveq #39,%d6
	cmp.l -36(%a5),%d6
	jcs .L1254
	move.l -40(%a5),%a3
	move.b 4(%a3),%d7
	move.w %d7,%a0
	cmp.b #30,%d7
	jls .L1255
	move.w #30,%a0
.L1255:
	move.w %a0,%d6
	and.w #255,%d6
	muls.w %d3,%d6
	lsr.w #4,%d6
	move.w %d6,%a0
	lsl.w #3,%d6
	move.w %d6,%a1
	sub.w %a0,%a1
	move.w %a1,%d7
	lsl.w #2,%d7
	move.w %d7,%a1
	sub.w %a0,%a1
	move.w %a1,%d6
	lsr.w #5,%d6
	move.w %d6,%a1
	move.w -34(%a5),%a0
	move.l %a0,%d7
	lsl.l #4,%d7
	add.l %d7,%a0
	move.l %a0,%d6
	add.l %d6,%d6
	move.l 8(%a5),%a3
	lea 2728(%a3,%d6.l),%a0
	move.w %d1,%d6
	asr.w #4,%d6
	move.w %d6,(%a0)
	move.w -24(%a5),%d7
	subq.w #2,%d7
	move.w %d7,2(%a0)
	move.w %d0,4(%a0)
	move.w -24(%a5),%a3
	addq.w #3,%a3
	move.w %a3,6(%a0)
	clr.l 8(%a0)
	clr.l 12(%a0)
	move.w %a1,16(%a0)
	clr.w 18(%a0)
	move.w %d1,20(%a0)
	move.w %d7,22(%a0)
	move.b #3,24(%a0)
	move.l #1048576,26(%a0)
	clr.l 30(%a0)
	move.l 8(%a5),%a0
	addq.l #1,4088(%a0)
.L1254:
	move.l -40(%a5),%a3
	tst.b (%a3)
	jne .L1296
.L1250:
.L1243:
	movem.l -72(%a5),#3324
	unlk %a5
	rts
.L1294:
	moveq #16,%d3
	jra .L1252
.L1293:
	moveq #8,%d3
	jra .L1252
.L1296:
	move.b 14(%a2),-17(%a5)
	move.b -17(%a5),%d0
	lsl.b #3,%d0
	and.l #255,%d0
	move.l #33685760,%d1
	lsr.l %d0,%d1
	move.l %d1,-36(%a5)
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	clr.l %d0
	move.b 13(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jeq .L1297
.L1257:
	move.l -4(%a5),%d1
	move.l -8(%a5),%d7
	clr.w %d7
	swap %d7
	move.l %d7,%a0
	bfextu %d1{#0:#8},%d0
	move.l %d0,%a1
	bfextu %d1{#16:#8},%d0
	clr.l %d6
	move.w -6(%a5),%d6
	move.l %d6,-36(%a5)
.L1260:
	move.w %a1,%d6
	cmp.b #1,%d6
	jeq .L1298
.L1261:
	clr.l %d6
	move.w 10(%a2),%d6
	move.l %d6,%a1
	move.w #16,%a2
.L1262:
	move.l %a1,%d7
	muls.l -36(%a5),%d7
	move.l %a2,%d6
	lsr.l %d6,%d7
	move.l %d7,%a1
	tst.b %d0
	jne .L1263
	moveq #1,%d0
.L1263:
	tst.b %d1
	jne .L1264
	and.l #255,%d0
	subq.l #1,%d0
	cmp.l %d0,%a1
	jcc .L1266
	move.l %a1,%d0
.L1266:
	move.l %d2,%d1
	subq.l #6,%d1
	moveq #1,%d6
	cmp.l %d1,%d6
	jcc .L1270
	move.l -40(%a5),%a3
	clr.l %d1
	move.b 6(%a3),%d1
	lsl.l #8,%d1
	or.b 7(%a3),%d1
	add.l %a0,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jcc .L1268
	clr.l %d1
	move.b (%a3,%d0.l),%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1270
	move.l -40(%a5),%a3
	clr.l %d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1272
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d6
	cmp.l %d1,%d6
	jcc .L1272
	moveq #15,%d7
	cmp.l %d2,%d7
	jcc .L1299
	move.l -40(%a5),%a3
	clr.l %d1
	move.b 12(%a3),%d1
	moveq #24,%d6
	lsl.l %d6,%d1
	move.l %d1,%d7
	clr.l %d1
	move.b 13(%a3),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d7
	clr.l %d1
	move.b 14(%a3),%d1
	lsl.l #8,%d1
	or.l %d7,%d1
	or.b 15(%a3),%d1
	move.l %d1,-16(%a5)
	cmp.l %d2,%d1
	jhi .L1300
	move.l -40(%a5),%a2
	add.l %d0,%a2
	move.l %d2,%a1
	sub.l -16(%a5),%a1
	move.b 6(%a2),%d2
	move.b 7(%a2),-12(%a5)
	clr.l %d0
	move.b (%a2),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 1(%a2),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a2),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a2),%d0
	clr.l %d1
	move.b %d2,%d1
	add.l %d1,%d1
	clr.l %d6
	move.b -12(%a5),%d6
	mulu.w %d6,%d1
	move.l %d0,%d6
	mulu.l #3435973837,%d7:%d6
	lsr.l #2,%d7
	move.l %d7,%a0
	add.l %d7,%d7
	add.l %d7,%a0
	move.l %a0,-36(%a5)
	cmp.l -32(%a5),%a0
	jhi .L1276
	move.l -32(%a5),%d6
	sub.l -36(%a5),%d6
	move.l %d1,%d7
	add.l %d7,%d7
	move.l %d7,%a0
	add.l %d1,%a0
	cmp.l %d6,%a0
	jhi .L1276
	cmp.l %a1,%d0
	jhi .L1278
	move.l %a1,%a0
	sub.l %d0,%a0
	move.l %d1,%d6
	lsl.l #2,%d6
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l %a0,%a1
	jhi .L1278
	move.b 5(%a2),-11(%a5)
	move.b -11(%a5),%d7
	ext.w %d7
	move.w %d7,%a1
	move.b 4(%a2),%d1
	ext.w %d1
	move.w %d1,%a2
	and.w #255,%d2
	move.w %d2,-32(%a5)
	cmp.b #2,-17(%a5)
	jeq .L1301
	move.w %a2,%d1
	muls.w %d3,%d1
	asr.w #4,%d1
	add.w %d1,%d4
	move.w %a1,%d2
	muls.w %d3,%d2
	asr.w #4,%d2
	clr.w %d6
	move.b -12(%a5),%d6
	move.w %d6,%a0
	cmp.w #255,%d5
	jhi .L1284
.L1303:
	move.w -32(%a5),%d5
	lsl.w #4,%d5
	subq.w #1,%d5
	add.w %a2,%d5
	muls.w %d3,%d5
	asr.w #4,%d5
	sub.w %d1,%d5
	move.w %d5,%d1
	addq.w #1,%d1
	move.w %a0,%d5
	subq.w #1,%d5
	add.w %a1,%d5
	muls.w %d3,%d5
	asr.w #4,%d5
	sub.w %d2,%d5
	addq.w #1,%d5
	bftst %d1{#28:#4}
	sne %d6
	extb.l %d6
	ext.l %d1
	lsr.l #4,%d1
	sub.l %d6,%d1
	moveq #2,%d7
	cmp.l %d1,%d7
	jls .L1282
	moveq #2,%d1
.L1282:
	move.w %d4,%d6
	and.w #-16,%d6
	cmp.w -26(%a5),%d6
	jge .L1243
	move.w %d4,%a1
	lea (15,%a1),%a1
	move.w %a1,%d6
	asr.w #4,%d6
	add.w %d6,%d1
	move.w %d1,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1243
	move.l 8(%a5),%a3
	move.l 4088(%a3),%a1
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L1243
	add.w -24(%a5),%d2
	move.w %d2,-28(%a5)
	move.w %a1,%d2
	ext.l %d2
	move.l %d2,%d7
	lsl.l #4,%d7
	add.l %d7,%d2
	add.l %d2,%d2
	lea 2728(%a3,%d2.l),%a1
	move.w %d4,%d2
	asr.w #4,%d2
	move.w %d2,(%a1)
	move.w -28(%a5),2(%a1)
	move.w %d1,4(%a1)
	add.w -28(%a5),%d5
	move.w %d5,6(%a1)
	add.l -16(%a5),%d0
	add.l -40(%a5),%d0
	move.l %d0,8(%a1)
	move.l -22(%a5),%d2
	add.l -36(%a5),%d2
	move.l %d2,12(%a1)
	move.w -32(%a5),16(%a1)
	move.w %a0,18(%a1)
	move.w %d4,20(%a1)
	move.w -28(%a5),22(%a1)
	move.b #2,24(%a1)
	cmp.b #2,-17(%a5)
	seq %d0
	move.b %d0,%d1
	extb.l %d1
	smi %d0
	extb.l %d0
	neg.l %d1
	negx.l %d0
	rol.l #8,%d0
	rol.l #8,%d1
	move.b %d1,%d0
	clr.b %d1
	swap %d3
	clr.w %d3
	or.l %d0,%d3
	move.b -11(%a5),%d0
	extb.l %d0
	swap %d0
	clr.w %d0
	move.w %a2,%d6
	or.w %d6,%d3
	move.l %d3,26(%a1)
	or.l %d1,%d0
	move.l %d0,30(%a1)
	addq.l #1,4088(%a3)
	movem.l -72(%a5),#3324
	unlk %a5
	rts
.L1298:
	move.l (%a2),%a1
	move.l %a1,%d7
	lsr.l #4,%d7
	move.l %d7,%a1
	move.w #20,%a2
	jra .L1262
.L1297:
	moveq #0,%d1
	not.b %d1
	and.l -36(%a5),%d1
	move.l %d1,-(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1257
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1257
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1257
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1302
	move.l -40(%a5),%a3
	move.b 16(%a3),%d7
	move.w %d7,%a1
	move.b 18(%a3),%d0
	move.b 19(%a3),%d1
	clr.l %d6
	move.b 20(%a3),%d6
	lsl.l #8,%d6
	or.b 21(%a3),%d6
	move.l %d6,%a0
	clr.l %d7
	move.b 22(%a3),%d7
	lsl.l #8,%d7
	or.b 23(%a3),%d7
	move.l %d7,-36(%a5)
	move.w %a1,%d6
	cmp.b #1,%d6
	jne .L1261
	jra .L1298
.L1301:
	move.w %d2,%d1
	neg.w %d1
	lsl.w #4,%d1
	sub.w %a2,%d1
	move.w %d1,%a2
	move.w %a2,%d1
	muls.w %d3,%d1
	asr.w #4,%d1
	add.w %d1,%d4
	move.w %a1,%d2
	muls.w %d3,%d2
	asr.w #4,%d2
	clr.w %d6
	move.b -12(%a5),%d6
	move.w %d6,%a0
	cmp.w #255,%d5
	jls .L1303
.L1284:
	move.w -32(%a5),%d1
	move.w %a0,%d5
	jra .L1282
.L1264:
	and.w #255,%d0
	move.w %a1,%d7
	and.l #0xFFFF,%d7
	divu.w %d0,%d7
	move.l %d7,%d0
	swap %d0
	and.l #65535,%d0
	jra .L1266
.L1276:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_9
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1300:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_29
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1302:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1278:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1245:
	pea g_anon_f1cab60a0f9b7a02b035e3376313199b_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1295:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1292:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1299:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1272:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1268:
	pea g_anon_f1cab60a0f9b7a02b035e3376313199b_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1270:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%a1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d1
	move.w %d1,%a0
.L1305:
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L1306
	move.b 1(%a2),%d1
	clr.l %d2
	move.b %d1,%d2
	move.w %a0,%d3
	muls.w %d1,%d3
	and.l #255,%d3
	move.l %d3,%a0
	add.l %d3,%d3
	add.l %a0,%d3
	lsl.l #2,%d3
	lea 4(%a0,%d3.l),%a3
	cmp.l %a1,%a3
	jhi .L1324
	sub.l %a3,%a1
	cmp.l %d2,%a1
	jcs .L1310
	move.l %d2,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	move.l %a0,%d3
	lsl.l #2,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	cmp.l %a1,%a0
	jhi .L1310
	tst.l %d0
	jeq .L1311
	tst.b %d1
	jeq .L1325
	move.l 32(%sp),%a0
	move.l %a0,%d2
	add.l %d0,%d2
	sub.l %a1,%a1
.L1314:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d1,%d0
	jcc .L1316
	and.l #255,%d0
	add.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1314
.L1327:
	tst.l %a1
	jeq .L1326
	move.l %a1,%d0
	subq.l #1,%d0
.L1311:
	movem.l (%sp)+,#3084
	rts
.L1316:
	move.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1314
	jra .L1327
.L1326:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1311
.L1325:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1310:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1324:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1306:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board:
	lea (-104,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 152(%sp),%a4
	move.l 156(%sp),%a5
	move.b 163(%sp),102(%sp)
	move.b 167(%sp),%d3
.L1329:
	move.b (%a5),%d2
	cmp.b #1,%d2
	jls .L1507
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1508
	cmp.l %d6,%d1
	jne .L1509
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1330:
	cmp.b #4,%d2
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1331
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d1
	move.l %d1,14676036
	move.l 28(%a4),%a3
	move.l 24(%a4),%d7
	move.l %a3,%d0
	muls.l %d7,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d7
	jeq .L1334
	move.l 12(%a4),%d4
	clr.l %d5
.L1333:
	addq.l #1,%d5
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #4628,14676056
	add.l %a3,%d4
	cmp.l %d7,%d5
	jne .L1333
.L1334:
	move.w %a2,%d4
	move.b %d4,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1331:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
.L1335:
	move.l (%a2),%d0
	move.l 14675972,%d4
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1335
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	move.l %d0,%a1
	lea 200(%a1,%d1.l),%a0
	bfextu %d4{#15:#9},%d4
	add.l %a0,%d4
	move.l %d4,70(%sp)
	moveq #2,%d0
	cmp.l %d6,%d0
	jeq .L1336
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1337
	subq.l #1,%d6
	jeq .L1338
	move.l 6(%a5),%a3
	move.l 10(%a5),%d7
	move.b 1(%a5),58(%sp)
	move.l 46(%a5),94(%sp)
	move.l 50(%a5),50(%sp)
	move.b 4(%a5),54(%sp)
	move.b 5(%a5),66(%sp)
	move.l 70(%sp),-(%sp)
	and.l #255,%d3
	move.l %d3,82(%sp)
	move.l %d3,-(%sp)
	clr.l %d0
	move.b 110(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen7buttons
	lea (20,%sp),%sp
	tst.l %d7
	jne .L1663
	move.l #-2147483648,%d0
.L1339:
	cmp.l 180(%a4),%d0
	jeq .L1349
.L1347:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1347
	bfextu %d3{#15:#9},%d3
	move.l %d1,%d4
	lsl.l #2,%d4
	add.l %d1,%d4
	lsl.l #3,%d4
	sub.l %d1,%d4
	lsl.l #3,%d4
	add.l %d4,%d1
	add.l %d1,%d3
	cmp.l 70(%sp),%d3
	jls .L1664
.L1349:
	lea (12,%a4),%a0
	move.l %a0,98(%sp)
.L1348:
	and.b #1,%d2
	move.b %d2,74(%sp)
	move.l 14(%a5),112(%sp)
	move.l 18(%a5),116(%sp)
	move.l 22(%a5),120(%sp)
	move.l 26(%a5),124(%sp)
	move.l 30(%a5),128(%sp)
	move.l 34(%a5),132(%sp)
	move.l 38(%a5),136(%sp)
	move.l 42(%a5),140(%sp)
	clr.l 144(%sp)
	cmp.b #1,102(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,82(%sp)
	clr.l %d3
	move.b 58(%sp),%d3
	move.l %d3,86(%sp)
	lea (112,%sp),%a5
	move.l %a4,%d7
	add.l #184,%d7
	moveq #12,%d2
	move.l %d2,58(%sp)
	sub.l %a6,%a6
	move.l %d7,%a3
	move.l %a4,62(%sp)
.L1367:
	move.l (%a5),%a4
	move.l 4(%a5),%d2
	cmp.l 78(%sp),%a6
	seq %d3
	neg.b %d3
	tst.b 74(%sp)
	jne .L1368
	and.b 82(%sp),%d3
	tst.l %d2
	jne .L1665
	clr.l %d0
	clr.b %d4
	clr.l %d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a3),%d1
	jne .L1373
.L1374:
	addq.l #1,%a6
	addq.l #8,%a5
	moveq #15,%d0
	add.l %d0,58(%sp)
	addq.l #4,%a3
	moveq #4,%d1
	cmp.l %a6,%d1
	jne .L1367
	move.l 62(%sp),%a4
	move.b 54(%sp),%d7
	and.b #1,%d7
	move.b %d7,54(%sp)
	lea (200,%a4),%a3
	clr.l %d2
	move.l 94(%sp),%a6
	move.l %a4,%a5
.L1378:
	cmp.l 50(%sp),%d2
	jcc .L1516
	move.b (%a6,%d2.l),%d3
	cmp.b 66(%sp),%d3
	seq %d0
	neg.b %d0
	and.b 54(%sp),%d0
	move.w %d0,%a0
	and.l #255,%d3
	cmp.b #2,102(%sp)
	jeq .L1666
	move.w %a0,%d4
	tst.b %d4
	jeq .L1517
	move.l #768,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d6
.L1379:
	cmp.l (%a3),%d4
	jne .L1388
.L1405:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d4
	cmp.l %d2,%d4
	jne .L1378
.L1337:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (104,%sp),%sp
	rts
.L1507:
	clr.l %d6
	move.w #1,%a2
	jra .L1330
.L1336:
	move.l 2(%a5),%d4
	move.l 6(%a5),%d2
	move.l 10(%a5),54(%sp)
	moveq #5,%d0
	cmp.l 54(%sp),%d0
	jcs .L1667
	cmp.b #3,102(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,102(%sp)
	and.l #255,%d3
	move.l %d3,78(%sp)
	tst.l %d2
	jne .L1668
.L1511:
	move.l #-2147483648,%d0
.L1344:
	moveq #3,%d1
	move.l %d1,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d1
	not.b %d1
	clr.b %d7
	move.l %d4,%a5
.L1472:
	lea (%a4,%d1.l),%a1
	cmp.l (%a1),%d0
	jne .L1475
.L1482:
	cmp.l 54(%sp),%a6
	jeq .L1337
	move.l %a6,%d3
	addq.l #1,%d3
	moveq #11,%d4
	add.l %d4,50(%sp)
	cmp.l 78(%sp),%d3
	seq %d7
	neg.b %d7
	and.b 102(%sp),%d7
	move.l %a6,-(%sp)
	pea 36(%a4)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,%d2
	jne .L1669
	clr.l %d4
.L1469:
	move.l %d7,%d0
	moveq #29,%d1
	lsl.l %d1,%d0
	eor.l %d4,%d0
	bset #31,%d0
	clr.l %d1
	move.w %d3,%d1
	lsl.l #2,%d1
	add.l #180,%d1
	move.l %d3,%a6
	lea (%a4,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1482
	jra .L1475
.L1668:
	move.l %d4,%a0
	move.l %d2,%a1
	add.l %d4,%a1
	move.l %d2,%d0
.L1471:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a1,%a0
	jne .L1471
	bset #31,%d0
	moveq #3,%d1
	move.l %d1,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d1
	not.b %d1
	clr.b %d7
	move.l %d4,%a5
	jra .L1472
.L1475:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1475
	bfextu %d3{#15:#9},%d3
	move.l %d1,%d4
	lsl.l #2,%d4
	add.l %d1,%d4
	lsl.l #3,%d4
	sub.l %d1,%d4
	lsl.l #3,%d4
	add.l %d1,%d4
	add.l %d4,%d3
	cmp.l 70(%sp),%d3
	jhi .L1482
	move.l %d0,(%a1)
	tst.b %d7
	jeq .L1476
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a4),%a3
	move.l 24(%a4),%d5
	move.l %a3,%d3
	muls.l %d5,%d3
	move.w %d3,%d0
	add.w #-38,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1477
.L1480:
	tst.l %a6
	jeq .L1670
	move.l 40(%a4),%a0
	tst.l %a0
	jeq .L1671
	moveq #2,%d4
	cmp.l %a0,%d4
	jcc .L1489
	move.l 36(%a4),%a1
	clr.l %d1
	move.b (%a1),%d1
	subq.l #1,%d1
	clr.l %d0
	move.b 2(%a1),%d0
	sub.l %d0,%d1
	add.l %a6,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #4,%d0
	clr.l %d3
	move.b 1(%a1),%d3
	move.l %d3,%d1
	lsl.l #4,%d1
	add.l %d3,%d1
	lsl.l #2,%d1
	move.l 44(%a4),%d3
	addq.l #4,%d3
	add.l %d3,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L1403
	sub.l %d0,%a0
	cmp.w #399,%a0
	jls .L1403
	move.w 52(%sp),%d1
	subq.w #5,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	pea 6.w
	pea (%a1,%d0.l)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen4icon
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l 32(%a4),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	move.l (%a4),%d3
	move.l 4(%a4),%d1
	lea (28,%sp),%sp
	moveq #1,%d5
	cmp.l %d1,%d5
	jcc .L1355
	move.l %d3,%a0
	move.b 1(%a0),%d4
	clr.l %d5
	move.b %d4,%d5
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1356
	subq.l #4,%d1
	cmp.l %d5,%d1
	jcs .L1359
	move.l %d5,%d0
	add.l %d0,%d0
	add.l %d5,%d0
	lsl.l #2,%d0
	add.l %d5,%d0
	cmp.l %d1,%d0
	jhi .L1359
	tst.l %d2
	jne .L1672
	move.w #1,%a3
.L1491:
	addq.b #4,%d7
	and.l #255,%d7
	move.l %d7,-(%sp)
	move.l 54(%sp),-(%sp)
	pea 16.w
	pea 12.w
	move.l %a3,-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1482
.L1338:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 70(%sp),-(%sp)
	clr.l %d5
	move.b %d3,%d5
	move.l %d5,82(%sp)
	move.l %d5,-(%sp)
	clr.l %d0
	move.b 110(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen7buttons
	move.l %d6,82(%sp)
	lea (20,%sp),%sp
	moveq #6,%d7
	cmp.l %d6,%d7
	jcs .L1673
	addq.b #1,%d3
	move.b %d3,82(%sp)
	lea (10,%a3),%a3
	moveq #3,%d7
	moveq #3,%d0
	move.l %d0,50(%sp)
	clr.b 69(%sp)
	move.l %d6,54(%sp)
	move.l %a4,%a6
.L1342:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 54(%sp),%a0
	jcc .L1525
.L1674:
	move.l %d7,%d1
	subq.l #2,%d1
	move.l -10(%a3),%a5
	move.l -6(%a3),%d2
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d2
	jne .L1429
	tst.b %d0
	jne .L1430
	move.l #-2147483648,%d0
	moveq #3,%d6
	clr.b 69(%sp)
.L1428:
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jne .L1441
.L1457:
	moveq #11,%d0
	add.l %d0,50(%sp)
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d1
	cmp.l %d7,%d1
	jeq .L1337
.L1654:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 54(%sp),%a0
	jcs .L1674
.L1525:
	move.l #-2147483648,%d0
	moveq #3,%d6
	clr.l %d2
	move.w #1,%a5
	clr.b 69(%sp)
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1457
.L1441:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1441
	bfextu %d3{#15:#9},%d3
	move.l %d1,%d4
	lsl.l #2,%d4
	add.l %d1,%d4
	lsl.l #3,%d4
	sub.l %d1,%d4
	lsl.l #3,%d4
	add.l %d1,%d4
	add.l %d4,%d3
	cmp.l 70(%sp),%d3
	jhi .L1457
	move.l %d0,(%a1)
	tst.b 69(%sp)
	jeq .L1675
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a6),%a4
	move.l 24(%a6),%d5
	move.l %a4,%d3
	muls.l %d5,%d3
	move.w %d3,%d0
	add.w #-38,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1676
.L1453:
	moveq #5,%d6
.L1460:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l 32(%a6),58(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 66(%sp),-(%sp)
	jsr memset
	move.l (%a6),86(%sp)
	move.l 4(%a6),%d1
	lea (12,%sp),%sp
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1355
	move.l 74(%sp),%a0
	move.b 1(%a0),%d3
	clr.l %d4
	move.b %d3,%d4
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1356
	subq.l #4,%d1
	cmp.l %d4,%d1
	jcs .L1359
	move.l %d4,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	cmp.l %d1,%d0
	jhi .L1359
	tst.l %d2
	jne .L1677
	move.w #1,%a5
.L1463:
	moveq #7,%d1
	and.l %d6,%d1
	move.l %d1,-(%sp)
	move.l 54(%sp),-(%sp)
	clr.l -(%sp)
	pea 12.w
	move.l %a5,-(%sp)
	pea 44.w
	move.l 82(%sp),-(%sp)
	pea 12(%a6)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1693:
	moveq #11,%d0
	add.l %d0,50(%sp)
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d1
	cmp.l %d7,%d1
	jne .L1654
	jra .L1337
.L1429:
	cmp.b #32,(%a5)
	jeq .L1431
	tst.b %d0
	jeq .L1678
	cmp.b #3,102(%sp)
	jeq .L1679
	cmp.l 62(%sp),%d1
	jcs .L1446
	clr.l %d0
	clr.b 69(%sp)
.L1437:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d4
.L1439:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1439
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1438:
	moveq #4,%d6
.L1681:
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1457
	jra .L1441
.L1430:
	cmp.b #3,102(%sp)
	jeq .L1680
	cmp.l 62(%sp),%d1
	jcs .L1446
	move.l #-1073741824,%d0
	clr.b 69(%sp)
	moveq #4,%d6
	jra .L1681
.L1509:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1330
.L1508:
	move.w #3,%a2
	jra .L1330
.L1675:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a6),%a4
	move.l 24(%a6),%d5
	move.l %a4,%d3
	muls.l %d5,%d3
	move.w %d3,%d0
	add.w #-38,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jeq .L1460
	muls.l 50(%sp),%d3
	add.l 12(%a6),%d3
	clr.l %d4
.L1459:
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jeq .L1460
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jne .L1459
	jra .L1460
.L1476:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a4),%d6
	move.l 24(%a4),%d5
	move.l %d6,%d3
	muls.l %d5,%d3
	move.w %d3,%d0
	add.w #-38,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jeq .L1480
	muls.l 50(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1484:
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jeq .L1480
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jne .L1484
	jra .L1480
.L1667:
	moveq #5,%d5
	move.l %d5,54(%sp)
	cmp.b #3,102(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,102(%sp)
	and.l #255,%d3
	move.l %d3,78(%sp)
	tst.l %d2
	jeq .L1511
	jra .L1668
.L1673:
	moveq #6,%d1
	move.l %d1,62(%sp)
	addq.b #1,%d3
	move.b %d3,82(%sp)
	lea (10,%a3),%a3
	moveq #3,%d7
	moveq #3,%d0
	move.l %d0,50(%sp)
	clr.b 69(%sp)
	move.l %d6,54(%sp)
	move.l %a4,%a6
	jra .L1342
.L1663:
	move.l %a3,%a0
	lea (%a3,%d7.l),%a1
	move.l %d7,%d0
.L1346:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1346
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1347
	jra .L1349
.L1373:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1373
	bfextu %d5{#15:#9},%d5
	move.l %d0,%d6
	lsl.l #2,%d6
	add.l %d0,%d6
	lsl.l #3,%d6
	sub.l %d0,%d6
	lsl.l #3,%d6
	add.l %d0,%d6
	add.l %d6,%d5
	cmp.l 70(%sp),%d5
	jhi .L1374
	move.l %d1,(%a3)
	tst.b %d4
	jne .L1682
	tst.b %d3
	jeq .L1683
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 62(%sp),%a0
	move.l 28(%a0),%d7
	move.l 24(%a0),%d6
	move.l %d7,%d1
	muls.l %d6,%d1
	move.w %d1,%d0
	subq.w #8,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d6
	jne .L1419
.L1420:
	move.b #4,103(%sp)
.L1410:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l 62(%sp),%a1
	move.l 32(%a1),%d7
	pea 528.w
	clr.l -(%sp)
	move.l %d7,-(%sp)
	jsr memset
	move.l 74(%sp),%a0
	move.l (%a0),%a1
	move.l 4(%a0),%d1
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1355
	move.b 1(%a1),%d5
	clr.l %d3
	move.b %d5,%d3
	move.l %d3,90(%sp)
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	move.l %d0,%a0
	addq.l #4,%a0
	cmp.l %d1,%a0
	jhi .L1356
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L1359
	cmp.l %d0,%d1
	jcs .L1359
	tst.l %d2
	jne .L1684
	moveq #1,%d0
.L1411:
	clr.l %d1
	move.b 103(%sp),%d1
	move.l %d1,-(%sp)
	move.l 62(%sp),%a0
	pea 2(%a0)
	clr.l -(%sp)
	pea 12.w
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d7,-(%sp)
	move.l 126(%sp),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1374
.L1388:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1388
	bfextu %d5{#15:#9},%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 70(%sp),%d1
	jhi .L1405
	move.l %d4,(%a3)
	move.w %d2,%d1
	and.w #7,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	sub.w %d1,%d0
	lsl.w #1,%d0
	move.w %d0,58(%sp)
	move.w %d0,%d1
	add.w #57,%d1
	move.l %d2,%d0
	lsr.l #3,%d0
	neg.w %d0
	and.w #30,%d0
	move.w %d0,62(%sp)
	add.w #12,%d0
	move.w %d0,74(%sp)
	clr.l %d0
	move.w %d1,%d0
	bfextu %d1{#16:#12},%d4
	moveq #28,%d5
	add.l %d5,%d0
	move.l %d0,%d5
	lsr.l #4,%d5
	sub.l %d4,%d5
	addq.l #1,%d5
	and.l #15,%d1
	moveq #0,%d7
	not.w %d7
	lsr.l %d1,%d7
	move.l %d7,%d1
	swap %d1
	clr.w %d1
	and.l #15,%d0
	move.l #-32768,%d7
	asr.l %d0,%d7
	or.w %d7,%d1
	move.l %d1,%a4
	move.l %d5,%d7
	add.l %d7,%d7
	move.w %a0,%d0
	tst.b %d0
	jeq .L1389
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l %a4,14676036
	move.l 28(%a5),%a4
	move.l 24(%a5),%d6
	move.l %a4,%d1
	muls.l %d6,%d1
	move.l %d1,%d0
	sub.l %d7,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d6
	jne .L1390
	move.w 58(%sp),%d4
	add.w #58,%d4
	clr.l %d5
	move.w %d4,%d5
	bfextu %d4{#16:#12},%d1
	move.l %d1,%a4
	moveq #26,%d6
	add.l %d6,%d5
	move.l %d5,%d6
	lsr.l #4,%d6
	sub.l %d1,%d6
	addq.l #1,%d6
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	and.l #14,%d4
	moveq #0,%d0
	not.w %d0
	lsr.l %d4,%d0
	swap %d0
	clr.w %d0
	and.l #14,%d5
	move.l #-32768,%d1
	asr.l %d5,%d1
	and.l #65534,%d1
	or.l %d1,%d0
	move.l %d0,14676036
	move.l 28(%a5),74(%sp)
	move.l 24(%a5),%d7
	move.l 74(%sp),%d1
	muls.l %d7,%d1
	move.l %d6,%d4
	add.l %d4,%d4
	move.l %d1,%d0
	sub.l %d4,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d7
	jne .L1685
.L1391:
	cmp.l 50(%sp),%d2
	jcc .L1405
	move.l 36(%a5),%a0
	move.l 40(%a5),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1402
	clr.l %d4
	move.b 1(%a0),%d4
	move.l %d4,%d0
	lsl.l #4,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	move.l %d0,%a1
	add.l 44(%a5),%a1
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	add.l %d3,%d0
	lsl.l #4,%d0
	moveq #4,%d3
	or.l %d3,%d0
	add.l %a1,%d0
	cmp.l %d1,%d0
	jhi .L1403
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1403
	move.w 62(%sp),%d1
	add.w #16,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.w 62(%sp),%d1
	add.w #61,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	pea (%a0,%d0.l)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen4icon
	lea (16,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d4
	cmp.l %d2,%d4
	jne .L1378
	jra .L1337
.L1685:
	move.w 62(%sp),%d0
	add.w #13,%d0
	and.l #65535,%d0
	muls.l %d1,%d0
	add.l 12(%a5),%d0
	move.l %a4,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	or.w #1728,%d6
	clr.l %d5
	move.l %d2,82(%sp)
	move.l 74(%sp),%a4
.L1400:
	move.l %d5,%d2
	addq.l #1,%d5
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	bftst %d2{#29:#3}
	jne .L1520
	move.w #1018,%d0
.L1401:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a4,%d4
	cmp.l %d7,%d5
	jne .L1400
	move.l 82(%sp),%d2
	jra .L1391
.L1390:
	clr.l %d0
	move.w 74(%sp),%d0
	muls.l %d1,%d0
	add.l 12(%a5),%d0
	add.l %d4,%d4
	add.l %d0,%d4
	or.w #1856,%d5
	move.w %d5,74(%sp)
	clr.l %d7
	move.l %d2,82(%sp)
	move.w 74(%sp),%d2
.L1397:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d7,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1519
	move.w #778,%d0
.L1398:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d2,14676056
	add.l %a4,%d4
	addq.l #1,%d7
	cmp.l %d6,%d7
	jne .L1397
	move.l 82(%sp),%d2
	move.w 58(%sp),%d4
	add.w #58,%d4
	clr.l %d5
	move.w %d4,%d5
	bfextu %d4{#16:#12},%d1
	move.l %d1,%a4
	moveq #26,%d6
	add.l %d6,%d5
	move.l %d5,%d6
	lsr.l #4,%d6
	sub.l %d1,%d6
	addq.l #1,%d6
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	and.l #14,%d4
	moveq #0,%d0
	not.w %d0
	lsr.l %d4,%d0
	swap %d0
	clr.w %d0
	and.l #14,%d5
	move.l #-32768,%d1
	asr.l %d5,%d1
	and.l #65534,%d1
	or.l %d1,%d0
	move.l %d0,14676036
	move.l 28(%a5),74(%sp)
	move.l 24(%a5),%d7
	move.l 74(%sp),%d1
	muls.l %d7,%d1
	move.l %d6,%d4
	add.l %d4,%d4
	move.l %d1,%d0
	sub.l %d4,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d7
	jeq .L1391
	jra .L1685
.L1679:
	cmp.l 78(%sp),%a0
	jeq .L1686
.L1445:
	move.l 62(%sp),%d3
	cmp.l %d3,%d1
	jls .L1448
	move.l %d1,%d3
.L1448:
	move.l %a3,%a1
	move.l 54(%sp),%d4
	move.b 82(%sp),%d5
.L1449:
	cmp.l %d1,%d3
	jeq .L1650
	cmp.l %d1,%d4
	jeq .L1451
	move.l 4(%a1),%d0
	jeq .L1649
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1650
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d5,%d1
	jne .L1449
	move.l #536870912,%d0
	move.b #1,69(%sp)
.L1436:
	tst.l %d2
	jne .L1437
	or.l #-1073741824,%d0
	moveq #4,%d6
	jra .L1681
.L1680:
	cmp.l 78(%sp),%a0
	jne .L1445
	move.l #-536870912,%d0
	move.b #1,69(%sp)
	moveq #4,%d6
	jra .L1681
.L1664:
	move.l %d0,180(%a4)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l 28(%a4),%d6
	move.l 24(%a4),%d5
	move.l %d6,%d0
	muls.l %d5,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1350
.L1354:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1687
	move.l #320,%d1
	sub.l %d0,%d1
	move.l %d1,%d0
	lsr.l #1,%d0
	bfextu %d1{#27:#4},%d1
	move.l %d1,%a6
	moveq #15,%d3
	not.b %d3
	and.l %d0,%d3
	move.l %d3,82(%sp)
	move.l #320,%d6
	sub.l %d3,%d6
.L1352:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l 32(%a4),74(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 82(%sp),-(%sp)
	jsr memset
	move.l (%a4),%d4
	move.l 4(%a4),%d1
	lea (12,%sp),%sp
	moveq #1,%d5
	cmp.l %d1,%d5
	jcc .L1355
	move.l %d4,%a0
	move.b 1(%a0),%d5
	clr.l %d3
	move.b %d5,%d3
	move.l %d3,62(%sp)
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1356
	subq.l #4,%d1
	cmp.l 62(%sp),%d1
	jcs .L1359
	move.l 62(%sp),%d0
	add.l %d0,%d0
	add.l 62(%sp),%d0
	lsl.l #2,%d0
	add.l 62(%sp),%d0
	cmp.l %d1,%d0
	jhi .L1359
	tst.l %d7
	jeq .L1512
	addq.l #4,%a0
	move.l %a0,90(%sp)
	move.l %a3,%d3
	add.l %d7,%d3
	tst.b %d5
	jeq .L1412
	move.l %a4,86(%sp)
	move.l 90(%sp),%a4
	move.l %a5,90(%sp)
	move.l %d4,%a5
.L1362:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1363
	clr.l %d1
	move.b %d0,%d1
	clr.l %d4
	move.b (%a4,%d1.l),%d4
	lea (%a6,%d4.l),%a0
	cmp.l %a0,%d6
	jcs .L1648
	tst.b %d0
	jne .L1688
.L1365:
	addq.l #1,%a3
	lea 1(%a6,%d4.l),%a6
	cmp.l %d3,%a3
	jne .L1362
.L1648:
	move.l 86(%sp),%a4
	move.l 90(%sp),%a5
	move.l %a6,%d1
	and.l #15,%d1
.L1360:
	lea (12,%a4),%a0
	move.l %a0,98(%sp)
	pea 5.w
	clr.l -(%sp)
	move.l 90(%sp),-(%sp)
	pea 12.w
	move.l %a6,%d0
	lsr.l #4,%d0
	tst.l %d1
	sne %d1
	extb.l %d1
	sub.l %d1,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l 98(%sp),-(%sp)
	move.l %a0,-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1712:
	and.b #1,%d2
	move.b %d2,74(%sp)
	move.l 14(%a5),112(%sp)
	move.l 18(%a5),116(%sp)
	move.l 22(%a5),120(%sp)
	move.l 26(%a5),124(%sp)
	move.l 30(%a5),128(%sp)
	move.l 34(%a5),132(%sp)
	move.l 38(%a5),136(%sp)
	move.l 42(%a5),140(%sp)
	clr.l 144(%sp)
	cmp.b #1,102(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,82(%sp)
	clr.l %d3
	move.b 58(%sp),%d3
	move.l %d3,86(%sp)
	lea (112,%sp),%a5
	move.l %a4,%d7
	add.l #184,%d7
	moveq #12,%d2
	move.l %d2,58(%sp)
	sub.l %a6,%a6
	move.l %d7,%a3
	move.l %a4,62(%sp)
	jra .L1367
.L1516:
	move.l #-2147483648,%d4
	clr.l %d3
	moveq #1,%d6
	sub.l %a0,%a0
	cmp.l (%a3),%d4
	jeq .L1405
	jra .L1388
.L1666:
	cmp.l 78(%sp),%d2
	seq %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L1689
	move.l %d3,%d4
	tst.b %d0
	jne .L1384
	or.l #-2147482880,%d4
	moveq #1,%d6
	cmp.l (%a3),%d4
	jeq .L1405
	jra .L1388
.L1517:
	move.l #256,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d6
	jra .L1379
.L1520:
	move.w #778,%d0
	jra .L1401
.L1519:
	move.w #1018,%d0
	jra .L1398
.L1368:
	cmp.l 86(%sp),%a6
	seq %d4
	neg.b %d4
	and.b 82(%sp),%d3
	tst.l %d2
	jne .L1370
	clr.l %d0
.L1371:
	tst.b %d4
	jeq .L1515
	move.l #1073741824,%d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a3),%d1
	jeq .L1374
	jra .L1373
.L1689:
	move.l %d3,%d4
	tst.b %d0
	jeq .L1385
	or.w #256,%d4
.L1386:
	or.l #-2147482624,%d4
	moveq #2,%d6
.L1690:
	cmp.l (%a3),%d4
	jeq .L1405
	jra .L1388
.L1389:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l %a4,14676036
	move.l 28(%a5),82(%sp)
	move.l 24(%a5),%a4
	move.l %a4,%d1
	muls.l 82(%sp),%d1
	move.l %d1,%d0
	sub.l %d7,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %a4
	jeq .L1391
	clr.l %d0
	move.w 74(%sp),%d0
	muls.l %d1,%d0
	add.l 12(%a5),%d0
	add.l %d4,%d4
	add.l %d0,%d4
	or.w #1856,%d5
	move.w %d5,74(%sp)
	clr.l %d7
	move.l %d2,86(%sp)
	move.l %d3,90(%sp)
	move.l 82(%sp),%d2
	move.w 74(%sp),%d3
.L1395:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d7,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d6,%d0
	jne .L1518
	move.w #778,%d0
.L1396:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d2,%d4
	addq.l #1,%d7
	cmp.l %a4,%d7
	jne .L1395
	move.l 86(%sp),%d2
	move.l 90(%sp),%d3
	jra .L1391
.L1518:
	move.w #1018,%d0
	jra .L1396
.L1665:
	clr.b %d4
.L1370:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d0
.L1372:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1371
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1372
	jra .L1371
.L1515:
	clr.l %d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a3),%d1
	jeq .L1374
	jra .L1373
.L1385:
	or.l #-2147483392,%d4
	moveq #1,%d6
	cmp.l (%a3),%d4
	jeq .L1405
	jra .L1388
.L1384:
	or.w #768,%d4
	or.l #-2147482624,%d4
	moveq #2,%d6
	jra .L1690
.L1650:
	clr.l %d0
.L1649:
	clr.b 69(%sp)
	jra .L1436
.L1669:
	move.l %a5,%a0
	lea (%a5,%d1.l),%a1
	move.l %d1,%d4
.L1473:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jeq .L1469
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jne .L1473
	jra .L1469
.L1446:
	move.l %d7,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d4
	move.l 62(%sp),%d3
.L1450:
	move.l 4(%a0),%d0
	jeq .L1649
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1650
	cmp.l %d1,%d3
	jeq .L1650
	lea (10,%a0),%a0
	cmp.l %d1,%d4
	jeq .L1451
	addq.l #1,%d1
	jra .L1450
.L1678:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d0
.L1433:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a1,%a0
	jne .L1433
	bset #31,%d0
	moveq #3,%d6
	clr.b 69(%sp)
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1457
	jra .L1441
.L1677:
	addq.l #4,%a0
	move.l %a0,86(%sp)
	move.l %a5,%d5
	add.l %d2,%d5
	tst.b %d3
	jeq .L1412
	move.l %a5,%a4
	move.w #6,%a5
	move.l %a3,90(%sp)
	move.l %a0,%a3
	move.l %d7,86(%sp)
	move.l %a6,94(%sp)
	move.l 74(%sp),%a6
.L1464:
	move.b (%a4),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1465
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a3,%d1.l),%d2
	lea (%a5,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1691
	tst.b %d0
	jne .L1692
.L1467:
	addq.l #1,%a4
	lea 1(%a5,%d2.l),%a5
	cmp.l %d5,%a4
	jne .L1464
.L1694:
	move.l 90(%sp),%a3
	move.l 94(%sp),%a6
	move.l 86(%sp),%d7
	move.l %a5,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	move.l %d0,%a5
	sub.l %d1,%a5
	moveq #7,%d1
	and.l %d6,%d1
	move.l %d1,-(%sp)
	move.l 54(%sp),-(%sp)
	clr.l -(%sp)
	pea 12.w
	move.l %a5,-(%sp)
	pea 44.w
	move.l 82(%sp),-(%sp)
	pea 12(%a6)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1693
.L1692:
	move.l %a5,%d7
	and.l #15,%d7
	move.l %d7,-(%sp)
	pea 44.w
	move.l %a5,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 66(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	pea (%a3,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a4
	lea 1(%a5,%d2.l),%a5
	cmp.l %d5,%a4
	jne .L1464
	jra .L1694
.L1465:
	clr.l %d2
	move.b 4(%a6),%d2
	move.l %a5,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jls .L1467
	move.l 90(%sp),%a3
	move.l 94(%sp),%a6
	move.l 86(%sp),%d7
	move.l %a5,%d4
	bftst %d4{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a5,%d0
	lsr.l #4,%d0
	move.l %d0,%a5
	sub.l %d1,%a5
.L1713:
	moveq #7,%d1
	and.l %d6,%d1
	move.l %d1,-(%sp)
	move.l 54(%sp),-(%sp)
	clr.l -(%sp)
	pea 12.w
	move.l %a5,-(%sp)
	pea 44.w
	move.l 82(%sp),-(%sp)
	pea 12(%a6)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1693
.L1431:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d4
.L1434:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1434
	move.b 69(%sp),%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	tst.b %d0
	jeq .L1695
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d6
	jra .L1681
.L1683:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 62(%sp),%a1
	move.l 28(%a1),%d7
	move.l 24(%a1),%d5
	move.l %d7,%d1
	muls.l %d5,%d1
	move.w %d1,%d0
	subq.w #8,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jeq .L1420
	muls.l 58(%sp),%d1
	move.l 62(%sp),%a1
	move.l 12(%a1),%d3
	add.l %d1,%d3
	clr.l %d4
.L1424:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jne .L1523
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	cmp.l %d5,%d4
	jne .L1424
.L1709:
	move.b #4,103(%sp)
	jra .L1410
.L1682:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 62(%sp),%a0
	move.l 28(%a0),%d7
	move.l 24(%a0),%d5
	move.l %d7,%d1
	muls.l %d5,%d1
	move.w %d1,%d0
	subq.w #8,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1696
	move.b #1,103(%sp)
	jra .L1410
.L1670:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l 32(%a4),66(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 74(%sp),-(%sp)
	jsr memset
	move.l (%a4),%d5
	move.l 4(%a4),%d1
	lea (12,%sp),%sp
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1355
	move.l %d5,%a0
	move.b 1(%a0),%d3
	clr.l %d4
	move.b %d3,%d4
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1356
	subq.l #4,%d1
	cmp.l %d4,%d1
	jcs .L1359
	move.l %d4,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	cmp.l %d1,%d0
	jhi .L1359
	tst.l %d2
	jne .L1697
	moveq #1,%d0
.L1497:
	move.l 28(%a4),%d4
	move.w %d4,%d2
	moveq #15,%d1
	lsr.w %d1,%d2
	add.w %d4,%d2
	asr.w #1,%d2
	cmp.w %d2,%d0
	jge .L1503
	move.w %d0,%d2
.L1503:
	move.l 20(%a4),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jle .L1504
	moveq #15,%d5
.L1504:
	tst.w %d2
	jle .L1482
	cmp.w #3,%d0
	jle .L1482
	move.l 12(%a4),%a5
	move.l 24(%a4),%d6
	move.l %d4,%d7
	muls.l %d6,%d7
	move.w %d2,%d3
	lsl.w #1,%d3
	move.w %d7,%a3
	sub.w %d3,%a3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %d3,%d0
	move.w %d0,14676068
	move.w %a3,14676064
	move.w %a3,14676070
	tst.l %d6
	jeq .L1482
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d7,%d3
	add.l %a5,%d3
	move.w %d5,%d0
	lsl.w #6,%d0
	add.w #-192,%d0
	move.w %d0,%d7
	or.w %d2,%d7
	clr.l %d5
	move.l 66(%sp),%a3
.L1505:
	move.l %d5,%d2
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	and.l #6,%d2
	addq.l #1,%d5
	tst.l %d2
	jne .L1540
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %a3,14676048
	move.l %d3,14676052
	move.w %d7,14676056
	add.l %d4,%d3
	cmp.l %d6,%d5
	jne .L1505
	jra .L1482
.L1672:
	addq.l #4,%a0
	move.l %a0,66(%sp)
	add.l %a5,%d2
	tst.b %d4
	jeq .L1412
	move.w #12,%a3
	move.l %d5,74(%sp)
	move.l %a6,58(%sp)
	move.l %d3,%a6
	move.l %a4,62(%sp)
	move.l %a0,%a4
.L1492:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L1493
	clr.l %d1
	move.b %d0,%d1
	clr.l %d3
	move.b (%a4,%d1.l),%d3
	lea (%a3,%d3.l),%a0
	cmp.w #304,%a0
	jhi .L1698
	tst.b %d0
	jne .L1699
.L1495:
	addq.l #1,%a5
	lea 1(%a3,%d3.l),%a3
	cmp.l %d2,%a5
	jne .L1492
.L1700:
	move.l 58(%sp),%a6
	move.l 62(%sp),%a4
	move.l %a3,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	move.l %d0,%a3
	sub.l %d1,%a3
	addq.b #4,%d7
	and.l #255,%d7
	move.l %d7,-(%sp)
	move.l 54(%sp),-(%sp)
	pea 16.w
	pea 12.w
	move.l %a3,-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1482
.L1699:
	move.l %a3,%d5
	and.l #15,%d5
	move.l %d5,-(%sp)
	pea 44.w
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l %d6,%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l 86(%sp),%d0
	pea (%a4,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a5
	lea 1(%a3,%d3.l),%a3
	cmp.l %d2,%a5
	jne .L1492
	jra .L1700
.L1493:
	clr.l %d3
	move.b 4(%a6),%d3
	move.l %a3,%d0
	add.l %d3,%d0
	cmp.l #304,%d0
	jls .L1495
	move.l 58(%sp),%a6
	move.l 62(%sp),%a4
	move.l %a3,%d3
	bftst %d3{#28:#4}
	sne %d0
	extb.l %d0
	move.l %a3,%d1
	lsr.l #4,%d1
	move.l %d1,%a3
	sub.l %d0,%a3
	addq.b #4,%d7
	and.l #255,%d7
	move.l %d7,-(%sp)
	move.l 54(%sp),-(%sp)
	pea 16.w
	pea 12.w
	move.l %a3,-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1482
.L1684:
	add.l %a4,%d2
	tst.b %d5
	jeq .L1412
	move.l %a4,%d3
	move.w #6,%a4
	move.l %a5,46(%sp)
	lea (%a1,%a0.l),%a5
	move.l %a3,%d6
	move.l %d3,%a3
.L1413:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1414
	clr.l %d1
	move.b %d0,%d1
	clr.l %d3
	move.b (%a5,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.w #320,%a0
	jhi .L1701
	tst.b %d0
	jne .L1702
.L1416:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d2,%a3
	jne .L1413
.L1703:
	move.l 46(%sp),%a5
	move.l %d6,%a3
	move.l %a4,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	clr.l %d1
	move.b 103(%sp),%d1
	move.l %d1,-(%sp)
	move.l 62(%sp),%a0
	pea 2(%a0)
	clr.l -(%sp)
	pea 12.w
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d7,-(%sp)
	move.l 126(%sp),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1374
.L1702:
	move.l %a4,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %a4,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l %d7,%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l 102(%sp),%d0
	pea (%a5,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d2,%a3
	jne .L1413
	jra .L1703
.L1414:
	clr.l %d3
	move.b (%a5),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l #320,%d0
	jls .L1416
	move.l 46(%sp),%a5
	move.l %d6,%a3
	move.l %a4,%d5
	bftst %d5{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a4,%d0
	lsr.l #4,%d0
	sub.l %d1,%d0
	clr.l %d1
	move.b 103(%sp),%d1
	move.l %d1,-(%sp)
	move.l 62(%sp),%a0
	pea 2(%a0)
	clr.l -(%sp)
	pea 12.w
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d7,-(%sp)
	move.l 126(%sp),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1374
.L1686:
	move.l #536870912,%d0
	move.b #1,69(%sp)
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d4
	jra .L1439
.L1676:
	muls.l 50(%sp),%d3
	add.l 12(%a6),%d3
	clr.l %d4
.L1461:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jne .L1534
.L1704:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jeq .L1453
.L1659:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jeq .L1704
.L1534:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jne .L1659
	jra .L1453
.L1477:
	muls.l 50(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1485:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jne .L1537
.L1705:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jeq .L1480
.L1660:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jeq .L1705
.L1537:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jne .L1660
	jra .L1480
.L1695:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d6
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1457
	jra .L1441
.L1687:
	move.l #320,%d6
	clr.l 82(%sp)
	sub.l %a6,%a6
	jra .L1352
.L1688:
	move.l %a6,%d7
	and.l #15,%d7
	move.l %d7,-(%sp)
	pea 44.w
	move.l %a6,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 82(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l 74(%sp),%d0
	pea (%a4,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a3
	lea 1(%a6,%d4.l),%a6
	cmp.l %d3,%a3
	jne .L1362
	jra .L1648
.L1350:
	move.l 12(%a4),%d3
	clr.l %d4
.L1353:
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jeq .L1354
	addq.l #1,%d4
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jne .L1353
	jra .L1354
.L1697:
	move.l %d5,%d7
	addq.l #4,%d7
	move.l %a5,%d6
	add.l %d2,%d6
	tst.b %d3
	jeq .L1412
	move.w #6,%a3
	move.l %d4,58(%sp)
	move.l %a6,%d0
	move.l %d5,%a6
	move.l %a4,%d1
	move.l %d7,%a4
	move.l %d1,%d7
	move.l %d0,%d5
.L1498:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1499
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1706
	tst.b %d0
	jne .L1707
.L1501:
	addq.l #1,%a5
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a5
	jne .L1498
	move.l %d5,%a6
	move.l %d7,%a4
	move.l %a3,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.w %d1,%d0
	jra .L1497
.L1707:
	move.l %a3,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 74(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l 70(%sp),%d0
	pea (%a4,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	jra .L1501
.L1419:
	muls.l 58(%sp),%d1
	move.l 62(%sp),%a0
	move.l 12(%a0),%d4
	add.l %d1,%d4
	clr.l %d5
.L1426:
	move.l %d5,%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	subq.l #1,%d3
	jeq .L1708
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %d7,%d4
	cmp.l %d6,%d5
	jne .L1426
.L1711:
	move.b #4,103(%sp)
	jra .L1410
.L1696:
	muls.l 58(%sp),%d1
	move.l 62(%sp),%a0
	move.l 12(%a0),%d3
	add.l %d1,%d3
	clr.l %d4
.L1422:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1522
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1422
.L1710:
	move.b #1,103(%sp)
	jra .L1410
.L1363:
	clr.l %d4
	move.b 4(%a5),%d4
	move.l %a6,%d0
	add.l %d4,%d0
	cmp.l %d0,%d6
	jcs .L1648
	addq.l #1,%a3
	lea 1(%a6,%d4.l),%a6
	cmp.l %d3,%a3
	jne .L1362
	jra .L1648
.L1499:
	clr.l %d2
	move.b 4(%a6),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jls .L1501
	move.l %d5,%a6
	move.l %d7,%a4
	move.l %a3,%d4
	bftst %d4{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a3,%d0
	lsr.l #4,%d0
	sub.w %d1,%d0
	jra .L1497
.L1523:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	cmp.l %d5,%d4
	jne .L1424
	jra .L1709
.L1522:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1422
	jra .L1710
.L1708:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %d7,%d4
	cmp.l %d6,%d5
	jne .L1426
	jra .L1711
.L1512:
	move.l %a6,%d1
	lea (12,%a4),%a0
	move.l %a0,98(%sp)
	pea 5.w
	clr.l -(%sp)
	move.l 90(%sp),-(%sp)
	pea 12.w
	move.l %a6,%d0
	lsr.l #4,%d0
	tst.l %d1
	sne %d1
	extb.l %d1
	sub.l %d1,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l 98(%sp),-(%sp)
	move.l %a0,-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1712
.L1540:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %a3,14676048
	move.l %d3,14676052
	move.w %d7,14676056
	add.l %d4,%d3
	cmp.l %d6,%d5
	jne .L1505
	jra .L1482
.L1691:
	move.l 90(%sp),%a3
	move.l 94(%sp),%a6
	move.l 86(%sp),%d7
	move.l %a5,%d3
	bftst %d3{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a5,%d0
	lsr.l #4,%d0
	move.l %d0,%a5
	sub.l %d1,%a5
	jra .L1713
.L1698:
	move.l 58(%sp),%a6
	move.l 62(%sp),%a4
	move.l %a3,%d1
	bftst %d1{#28:#4}
	sne %d0
	extb.l %d0
	lsr.l #4,%d1
	move.l %d1,%a3
	sub.l %d0,%a3
	addq.b #4,%d7
	and.l #255,%d7
	move.l %d7,-(%sp)
	move.l 54(%sp),-(%sp)
	pea 16.w
	pea 12.w
	move.l %a3,-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1482
.L1701:
	move.l 46(%sp),%a5
	move.l %d6,%a3
	move.l %a4,%d4
	bftst %d4{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a4,%d0
	lsr.l #4,%d0
	sub.l %d1,%d0
	clr.l %d1
	move.b 103(%sp),%d1
	move.l %d1,-(%sp)
	move.l 62(%sp),%a0
	pea 2(%a0)
	clr.l -(%sp)
	pea 12.w
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d7,-(%sp)
	move.l 126(%sp),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1374
.L1706:
	move.l %d5,%a6
	move.l %d7,%a4
	move.l %a3,%d3
	bftst %d3{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a3,%d0
	lsr.l #4,%d0
	sub.w %d1,%d0
	jra .L1497
.L1412:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_10_llvm_5696630087993398746
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1359:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1451:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1402:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1671:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1356:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1355:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1403:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1489:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List4dark, @function
f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List4dark:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1715:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1716
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	clr.w (%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1716
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1716
	lea 8(%a3,%d0.l),%a0
	move.w #184,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1716
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1716
	lea 16(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (13,%a2),%a5
	move.l %d3,%d1
	clr.w %d1
	swap %d1
	move.l %d1,%a1
	move.w %d3,%a0
	lea (11,%a2),%a6
	cmp.l %d2,%a6
	jcc .L1716
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1716
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1716
	lea 28(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (17,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 32(%a3,%d0.l),%a1
	move.w %d3,(%a1)
	lea (19,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 36(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (21,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 40(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (23,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 44(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (25,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 48(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (27,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 52(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (29,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 56(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (31,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 60(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (33,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 64(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (35,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 68(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (37,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 72(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (39,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 76(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (41,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1716
	lea 80(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (43,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1716
	lea 84(%a3,%d0.l),%a0
	move.w #528,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1716:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List4dark, .-f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List4dark
	.section	.text.f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen4dark, @function
f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992,%a0
.L1724:
.L1725:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1725
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List4dark,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1728
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1728
	move.l 36(%a5),%d1
	addq.l #4,%d1
	move.l %d1,26(%sp)
	lsr.l #2,%d0
	move.l %d0,30(%sp)
	clr.l 18(%sp)
	clr.l 22(%sp)
	move.w #16385,34(%sp)
	lea (18,%sp),%a3
	move.l %a3,-(%sp)
	clr.l -(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours,%a2
	jsr (%a2)
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 108(%a5)
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	lea (20,%sp),%sp
	cmp.l 40(%a5),%d1
	jhi .L1728
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1728
	move.l 36(%a5),%d1
	addq.l #4,%d1
	move.l %d1,26(%sp)
	lsr.l #2,%d0
	move.l %d0,30(%sp)
	clr.l 18(%sp)
	clr.l 22(%sp)
	move.w #16385,34(%sp)
	move.l %a3,-(%sp)
	clr.l -(%sp)
	pea 108(%a5)
	jsr (%a2)
	lea (12,%sp),%sp
	movem.l (%sp)+,#15360
	lea (20,%sp),%sp
	rts
.L1728:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen4dark, .-f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen4dark
	.section	.text.f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs9lI9VqnuHls_8ami_game4playNtB11_4Play4show0EB13_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs9lI9VqnuHls_8ami_game4playNtB11_4Play4show0EB13_, @function
f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs9lI9VqnuHls_8ami_game4playNtB11_4Play4show0EB13_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1733:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1734
	move.b 2(%a1),%d0
	jeq .L1732
	clr.l %d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	clr.l %d0
.L1737:
	cmp.l %a3,%a0
	jhi .L1759
	jeq .L1739
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1741
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1739
	cmp.b #63,%d1
	jhi .L1744
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1744
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1741
	cmp.b %d3,%d1
	jeq .L1741
.L1744:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1737
	clr.b %d0
.L1735:
.L1732:
	movem.l (%sp)+,#7180
	rts
.L1741:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1732
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1739:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_2_llvm_5696630087993398746
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1759:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_4_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1734:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_1_llvm_5696630087993398746
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs9lI9VqnuHls_8ami_game4playNtB11_4Play4show0EB13_, .-f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs9lI9VqnuHls_8ami_game4playNtB11_4Play4show0EB13_
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L1761:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L1762
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L1762
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L1767
	clr.l %d0
	move.b 12(%a0),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 13(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 15(%a0),%d0
	move.b %d4,4(%a1)
	move.b %d3,5(%a1)
	move.b %d2,6(%a1)
	move.l %d0,(%a1)
	movem.l (%sp)+,#28
	rts
.L1762:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1767:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look:
	link.w %a5,#-100
	movem.l #15922,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),%a0
	move.b 19(%a5),%d4
.L1769:
	move.w g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+16
	clr.w %d2
	move.b %d4,%d2
	move.w %d2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN
	move.l 2(%a0),%d3
	move.l 6(%a0),-100(%a5)
	tst.l %d3
	jne .L1772
	tst.l -100(%a5)
	jeq .L1772
	move.l -100(%a5),%a3
	move.w #13,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d5
	move.l %d5,-22(%a5)
	lea (-22,%a5),%a0
	move.l %a3,%a1
	move.l -22(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d6
	move.l %d6,-26(%a5)
	lea (-26,%a5),%a0
	move.l %a3,%a1
	move.l -26(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1772
	move.l -100(%a5),%a3
	move.l 32(%a3),-96(%a5)
	move.w -94(%a5),%d0
.L1771:
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+2
	move.b 72(%a2),%d0
	cmp.b #2,%d0
	jeq .L1803
.L1775:
	move.l 74(%a2),%d1
	move.w #2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	cmp.l -96(%a5),%d1
	jne .L1776
	cmp.b #1,%d0
	jne .L1782
	move.b 73(%a2),%d0
	cmp.b %d4,%d0
	jeq .L1804
.L1782:
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
.L1774:
	move.w %d2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+14
	movem.l -132(%a5),#19580
	unlk %a5
	rts
.L1772:
	clr.w %d0
	clr.l -96(%a5)
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+2
	move.b 72(%a2),%d0
	cmp.b #2,%d0
	jne .L1775
.L1803:
	move.w #2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
.L1776:
	tst.l %d3
	jeq .L1779
	move.w #1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	clr.w %d0
.L1780:
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+18
	move.l 86(%a2),-92(%a5)
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 11.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-68,%a5),%a0
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-68(%a5)
	jne .L1782
.L1806:
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 22.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-66,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-66(%a5)
	jne .L1782
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 33.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-64,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-64(%a5)
	jne .L1782
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 44.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-62,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-62(%a5)
	jne .L1782
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 55.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-60,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-60(%a5)
	jne .L1782
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 66.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-58,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-58(%a5)
	jne .L1782
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 77.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-56,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-56(%a5)
	jne .L1782
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 88.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-54,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-54(%a5)
	jne .L1782
	move.l 82(%a2),-(%sp)
	move.l 78(%a2),-(%sp)
	pea -18(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	move.l -18(%a5),-88(%a5)
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 2.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-52,%a5),%a0
	jsr (%a6)
	move.b -52(%a5),%d0
	lea (32,%sp),%sp
	cmp.b #1,%d0
	jeq .L1794
	cmp.b #-1,%d0
	jeq .L1787
	tst.b %d0
	jeq .L1795
	moveq #3,%d0
.L1786:
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
.L1807:
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1774
.L1779:
	tst.l -100(%a5)
	jeq .L1805
	move.l -100(%a5),%a3
	move.w #14,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d0
	move.l %d0,-30(%a5)
	lea (-30,%a5),%a0
	move.l %a3,%a1
	move.l -30(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-34(%a5)
	lea (-34,%a5),%a0
	move.l %a3,%a1
	move.l -34(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1783
	move.l 32(%a3),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	tst.l %d1
	jne .L1785
	move.l -100(%a5),%a3
	move.w #5,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d5
	move.l %d5,-46(%a5)
	lea (-46,%a5),%a0
	move.l %a3,%a1
	move.l -46(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d6
	move.l %d6,-50(%a5)
	lea (-50,%a5),%a0
	move.l %a3,%a1
	move.l -50(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+18
	move.l 86(%a2),-92(%a5)
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 11.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-68,%a5),%a0
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-68(%a5)
	jne .L1782
	jra .L1806
.L1804:
	move.b %d4,94(%a2)
	moveq #1,%d0
	move.w %d2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+14
	movem.l -132(%a5),#19580
	unlk %a5
	rts
.L1805:
	clr.w g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1774
.L1783:
	clr.w g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
.L1785:
	move.l -100(%a5),%a3
	move.w #9,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d0
	move.l %d0,-38(%a5)
	lea (-38,%a5),%a0
	move.l %a3,%a1
	move.l -38(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-42(%a5)
	lea (-42,%a5),%a0
	move.l %a3,%a1
	move.l -42(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1774
.L1794:
	moveq #2,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	jra .L1807
.L1795:
	moveq #1,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	jra .L1807
.L1787:
	clr.w g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.l -92(%a5),%a3
	clr.l %d0
	move.b (%a3),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 1(%a3),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a3),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a3),%d0
	cmp.l #1195462228,%d0
	jeq .L1808
.L1788:
	move.b -3(%a5),%d0
	clr.w %d3
	moveq #-1,%d1
.L1793:
	move.w %d1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+8
	tst.w %d3
	jeq .L1789
	move.l -8(%a5),%d1
	move.w %d1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+10
	move.w -86(%a5),g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+12
	cmp.l -88(%a5),%d1
	jeq .L1809
	clr.w 72(%a2)
	move.l -96(%a5),74(%a2)
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1774
.L1808:
	clr.l %d0
	move.b 4(%a3),%d0
	lsl.l #8,%d0
	or.b 5(%a3),%d0
	cmp.w #3,%d0
	jne .L1788
	clr.l %d3
	move.b 8(%a3),%d3
	move.l %d3,-80(%a5)
	clr.l -84(%a5)
	move.l -84(%a5),%d0
	move.l -80(%a5),%d1
	rol.l #8,%d0
	rol.l #8,%d1
	move.b %d1,%d0
	clr.b %d1
	clr.l %d5
	move.b 7(%a3),%d5
	move.l %d5,-72(%a5)
	clr.l -76(%a5)
	move.l -76(%a5),%d5
	move.l -72(%a5),%d6
	swap %d5
	swap %d6
	move.w %d6,%d5
	clr.w %d6
	move.l %d5,%a0
	move.l %d6,%a1
	move.l %a1,%d3
	or.l %d1,%d3
	clr.l %d1
	move.b 6(%a3),%d1
	moveq #24,%d6
	lsl.l %d6,%d1
	move.l %a0,%d5
	or.l %d0,%d5
	or.l %d1,%d3
	clr.l %d1
	move.b 12(%a3),%d1
	lsl.l %d6,%d1
	clr.l %d0
	move.b 13(%a3),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	clr.l %d1
	move.b 14(%a3),%d1
	lsl.l #8,%d1
	or.l %d0,%d1
	or.b 15(%a3),%d1
	or.l %d1,%d5
	move.l %d5,-8(%a5)
	move.l %d3,-4(%a5)
	bfextu %d3{#8:#16},%d1
	ror.w #8,%d1
	bfextu %d3{#8:#8},%d0
	moveq #1,%d3
	jra .L1793
.L1789:
	move.w #-1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+10
	move.w -86(%a5),g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+12
	clr.w 72(%a2)
	move.l -96(%a5),74(%a2)
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1774
.L1809:
	clr.w %d1
	move.b %d0,%d1
	or.w #256,%d1
	move.w %d1,72(%a2)
	move.l -96(%a5),74(%a2)
	cmp.b %d4,%d0
	jne .L1782
	jra .L1804
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	.section	.text.f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask:
	lea (-12,%sp),%sp
	movem.l #15398,-(%sp)
	move.l 44(%sp),%a2
.L1811:
	move.l 42(%a2),%d4
	move.l 50(%a2),%d1
	bftst %d1{#23:#9}
	sne %d3
	extb.l %d3
	move.l %d1,%d5
	moveq #9,%d0
	lsr.l %d0,%d5
	move.l %d4,%d0
	mulu.l #3123612579,%d2:%d0
	lsr.l #3,%d2
	move.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	sub.l %d2,%d0
	move.l %d4,%a0
	sub.l %d0,%a0
	moveq #11,%d0
	sub.l %a0,%d0
	move.l %d5,%a5
	sub.l %d3,%a5
	cmp.l %a5,%d0
	jcc .L1812
	move.l %d0,%a5
.L1812:
	move.l %a5,46(%a2)
	move.l %a5,%d5
	moveq #9,%d2
	lsl.l %d2,%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L1813
	move.l %d5,%d0
.L1813:
	move.l %d0,54(%a2)
	sub.l %d0,%d1
	move.l %d1,50(%a2)
	tst.l %a5
	jeq .L1814
	move.l 58(%a2),%d1
	moveq #1,%d0
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d1,%d2
	jcs .L1815
	ext.l %d0
	lsl.l #2,%d0
	move.l 52(%sp),%a0
	move.l (%a0,%d0.l),%d0
	add.l #512,%d0
	move.l %d0,32(%sp)
	move.l 48(%sp),%a0
	move.l 2(%a0),28(%sp)
	move.l %d4,%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	tst.l 28(%sp)
	jne .L1828
	move.l 48(%sp),%a0
	move.l 6(%a0),%a1
	move.w #2,28(%a1)
	clr.b 30(%a1)
	move.l %d2,44(%a1)
	move.l 32(%sp),40(%a1)
	move.l %d5,36(%a1)
	moveq #4,%d0
	move.l %d0,36(%sp)
	moveq #36,%d0
	add.l %sp,%d0
	move.l 36(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
.L1814:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1828:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1820
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	move.l 32(%sp),%d2
	move.l %d5,%d3
	jsr -42(%a6)
	cmp.l %d5,%d0
	jeq .L1829
.L1820:
	moveq #3,%d0
.L1819:
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
.L1830:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1829:
	st %d0
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1830
.L1815:
	pea g_anon_149a0bed34b81c0ce3f735da8130afe4_2
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask, .-f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin:
	lea (-12,%sp),%sp
	movem.l #14384,-(%sp)
	move.l %a0,%a3
	move.l 36(%sp),%a2
	move.b 55(%sp),31(%sp)
.L1832:
	move.l 78(%a2),%a1
	move.l 82(%a2),%d1
	move.l 44(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %d1,%a0
	jhi .L1834
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L1834
	lea (%a1,%a0.l),%a0
	move.b (%a0),28(%sp)
	move.b 1(%a0),29(%sp)
	move.b 2(%a0),30(%sp)
	move.b 3(%a0),%d4
	clr.l %d3
	move.b 4(%a0),%d3
	lsl.l #8,%d3
	or.b 5(%a0),%d3
	move.b 6(%a0),23(%sp)
	clr.l %d1
	move.b 8(%a0),%d1
	moveq #24,%d0
	lsl.l %d0,%d1
	clr.l %d0
	move.b 9(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	clr.l %d2
	move.b 10(%a0),%d2
	lsl.l #8,%d2
	or.l %d0,%d2
	or.b 11(%a0),%d2
	clr.l %d0
	move.b 12(%a0),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 13(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 15(%a0),%d0
	move.l %d0,24(%sp)
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	move.l 44(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1837
	tst.b 23(%sp)
	sne %d0
	neg.b %d0
	move.b 31(%sp),%d1
	eor.b #1,%d1
	and.b %d0,%d1
	move.b %d1,23(%sp)
	jeq .L1838
	move.l 24(%sp),%d1
	clr.w (%a2)
	clr.l 6(%a2)
	clr.b 10(%a2)
	move.l %d2,12(%a2)
	move.l 24(%sp),16(%a2)
	move.w %d3,20(%a2)
	move.b 28(%sp),22(%a2)
	move.b 29(%sp),23(%a2)
	move.b 30(%sp),24(%a2)
	move.b %d4,25(%a2)
	move.b %d0,26(%a2)
	move.b #-2,28(%a2)
	move.l 48(%sp),30(%a2)
	move.l %d1,34(%a2)
	clr.l 38(%a2)
	and.l #65535,%d3
	move.l %d3,42(%a2)
	clr.l 46(%a2)
	move.l %d2,50(%a2)
	pea 16.w
	clr.l -(%sp)
	pea 54(%a2)
	jsr memset
	move.b 35(%sp),%d0
	eor.b #1,%d0
	move.b %d0,70(%a2)
	pea 86(%a2)
	move.l 56(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	st %d0
.L1835:
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1837:
	moveq #2,%d0
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1838:
	move.l %d2,%d1
	clr.w (%a2)
	clr.l 6(%a2)
	clr.b 10(%a2)
	move.l %d2,12(%a2)
	move.l 24(%sp),16(%a2)
	move.w %d3,20(%a2)
	move.b 28(%sp),22(%a2)
	move.b 29(%sp),23(%a2)
	move.b 30(%sp),24(%a2)
	move.b %d4,25(%a2)
	move.b %d0,26(%a2)
	move.b #-2,28(%a2)
	move.l 48(%sp),30(%a2)
	move.l %d1,34(%a2)
	clr.l 38(%a2)
	and.l #65535,%d3
	move.l %d3,42(%a2)
	clr.l 46(%a2)
	move.l %d2,50(%a2)
	pea 16.w
	clr.l -(%sp)
	pea 54(%a2)
	jsr memset
	move.b 35(%sp),%d0
	eor.b #1,%d0
	move.b %d0,70(%a2)
	pea 86(%a2)
	move.l 56(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	st %d0
	jra .L1835
.L1834:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5begin_llvm_15957685283170675753,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5begin_llvm_15957685283170675753, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5begin_llvm_15957685283170675753:
	link.w %a5,#-28
	movem.l #12336,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L1842:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a3
	move.l 88(%a3),-(%sp)
	move.l 84(%a3),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L1843
	cmp.b #10,%d0
	jeq .L1843
	sub.l %a1,%a1
.L1844:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L1845
	move.w %d2,%d3
	move.l 8(%a5),%a3
	lea 104(%a3,%d3.w*4),%a0
	tst.l (%a0)
	jeq .L1888
.L1847:
	move.l 8(%a5),%a3
	move.b #1,360(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1852
.L1889:
	move.b -17(%a5),-27(%a5)
.L1853:
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L1843:
	move.b -2(%a5),%d3
	and.b #1,%d3
	move.w %d3,%a1
	jeq .L1844
	move.l -16(%a5),%d1
	jra .L1844
.L1888:
	addq.l #7,%d1
	and.w #65528,%d1
	cmp.b #8,%d0
	jeq .L1849
	cmp.b #9,%d0
	jeq .L1849
	move.l 12(%a5),%a3
	move.l 30(%a3),-26(%a5)
	move.l 26(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L1850
	move.l 12(%a5),%a3
	move.l 22(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,30(%a3)
	tst.l %d0
	jeq .L1850
.L1885:
	add.l -26(%a5),%d0
.L1854:
	move.l %d0,(%a0)
.L1890:
	move.l 8(%a5),%a3
	move.b #1,360(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L1889
.L1852:
	move.l 8(%a5),%a3
	move.w #1,(%a3)
	move.l %d2,2(%a3)
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L1849:
	move.l 12(%a5),%a3
	move.l 18(%a3),-26(%a5)
	move.l 14(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L1855
	move.l 12(%a5),%a3
	move.l 10(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,18(%a3)
	tst.l %d0
	jne .L1885
.L1855:
	move.l 12(%a5),%a3
	move.l 22(%a3),%d0
	cmp.l #2097151,%d0
	jhi .L1857
	move.l 30(%a3),-26(%a5)
	move.l 26(%a3),%d3
	sub.l -26(%a5),%d3
	cmp.l %d1,%d3
	jcs .L1857
	add.l -26(%a5),%d1
	move.l %d1,30(%a3)
	tst.l %d0
	jne .L1885
.L1857:
	move.l 8(%a5),%a3
	move.b #2,361(%a3,%d2.l)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L1850:
	move.l 12(%a5),%a3
	move.l 18(%a3),-26(%a5)
	move.l 14(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L1857
	move.l 12(%a5),%a3
	move.l 10(%a3),%d0
	add.l -26(%a5),%d1
	move.l %d1,18(%a3)
	tst.l %d0
	jeq .L1857
	add.l -26(%a5),%d0
	move.l %d0,(%a0)
	jra .L1890
.L1845:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5begin_llvm_15957685283170675753, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5begin_llvm_15957685283170675753
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step:
	lea (-56,%sp),%sp
	movem.l #14374,-(%sp)
	move.l 84(%sp),%a5
.L1892:
	cmp.w #2,(%a5)
	jeq .L1922
	lea (86,%a5),%a2
	move.l %a2,36(%sp)
	move.l 66(%a5),32(%sp)
	move.l 62(%a5),%d3
	move.l 32(%sp),%d2
	sub.l %d3,%d2
	move.l 46(%a5),%d4
	seq %d1
	neg.b %d1
	move.b %d1,28(%sp)
	cmp.l #511,%d2
	jhi .L1894
	tst.b %d1
	jne .L1894
	move.b 70(%a5),%d0
	and.b #1,%d0
	cmp.l 32(%sp),%d3
	sne %d1
	extb.l %d1
	and.l %d0,%d1
	btst #0,%d1
	jne .L1894
	move.b 28(%a5),%d0
	tst.b 99(%sp)
	jne .L1900
	cmp.b #-2,%d0
	jeq .L1950
	move.l 58(%a5),24(%sp)
	moveq #1,%d1
	sub.l 24(%sp),%d1
	move.l %d1,52(%sp)
	moveq #1,%d1
	cmp.l 24(%sp),%d1
	jcs .L1904
	move.w 54(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 36(%sp),%a2
	move.l (%a2,%d1.l),56(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1906:
	cmp.b #-1,%d0
	jeq .L1909
	move.l 88(%sp),%a1
	move.l 2(%a1),28(%sp)
	move.l 6(%a1),40(%sp)
.L1910:
	move.l 56(%sp),%a2
	lea (512,%a2),%a2
	move.l %a2,44(%sp)
	move.l 42(%a5),%d0
	sub.l %d4,%d0
	move.l %d0,48(%sp)
	moveq #9,%d1
	lsl.l %d1,%d4
	move.l %d4,%a6
	moveq #3,%d4
	move.l %d2,%d0
	move.l %d3,%d2
	move.l %a5,%d1
	move.l %a6,%a5
	move.l %d1,%a6
	move.l %d0,%d3
.L1911:
	move.l %a5,-(%sp)
	move.l 48(%sp),-(%sp)
	move.l 56(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	move.l 44(%sp),-(%sp)
	lea (80,%sp),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	move.b 80(%sp),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1945
	subq.l #1,%d4
	jne .L1911
	move.l %a6,%a5
	tst.b %d0
	jeq .L1912
.L1946:
	move.l 46(%a5),%d4
	move.w #768,%d2
.L1913:
	tst.l %d4
	jeq .L1918
	cmp.b #-2,28(%a5)
	jeq .L1951
.L1918:
	move.w #2,(%a5)
.L1891:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1894:
	move.l 58(%a5),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcs .L1896
	ext.l %d1
	lsl.l #2,%d1
	move.l 36(%sp),%a2
	move.l (%a2,%d1.l),%a0
	add.l %d3,%a0
	move.l %d2,%a6
	cmp.l 92(%sp),%d2
	jhi .L1952
	move.l 30(%a5),%a1
	move.l 34(%a5),%d1
	cmp.l 92(%sp),%d2
	sls %d0
	neg.b %d0
	move.b 28(%sp),%d2
	and.b %d0,%d2
	btst #0,70(%a5)
	jeq .L1953
.L1898:
	move.l 38(%a5),%d0
	lea (%a6,%d0.l),%a2
	move.l %a2,24(%sp)
	cmp.l %d0,%a2
	jcs .L1923
	cmp.l %d1,%a2
	jls .L1954
.L1923:
	move.w #768,%d2
	jra .L1913
.L1952:
	move.l 92(%sp),%a6
	move.l 30(%a5),%a1
	move.l 34(%a5),%d1
	cmp.l 92(%sp),%d2
	sls %d0
	neg.b %d0
	move.b 28(%sp),%d2
	and.b %d0,%d2
	btst #0,70(%a5)
	jne .L1898
	jra .L1953
.L1922:
	move.w #-255,%d2
.L1893:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1953:
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a1,-(%sp)
	move.l %a6,-(%sp)
	move.l %a0,-(%sp)
	move.l %a5,-(%sp)
	lea (98,%sp),%a0
	jsr f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,75(%sp)
	jeq .L1946
	move.l 76(%sp),%a6
	move.l 62(%a5),%d3
.L1916:
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jeq .L1907
	move.l 46(%a5),%d4
	move.w #-255,%d2
	jra .L1913
.L1951:
	move.l 88(%sp),%a0
	tst.l 2(%a0)
	jne .L1918
	move.l 88(%sp),%a2
	move.l 6(%a2),%a1
	moveq #4,%d0
	move.l %d0,62(%sp)
	lea (62,%sp),%a0
	move.l 62(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.w #2,(%a5)
	jra .L1891
.L1954:
	move.l %a6,-(%sp)
	move.l %a0,-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l 36(%sp),38(%a5)
	lea (12,%sp),%sp
	jra .L1916
.L1945:
	move.l %d3,%d0
	move.l %d2,%d3
	move.l %a6,%a5
	move.l %d0,%d2
.L1909:
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 32(%sp),%d4
	move.w 26(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 36(%sp),%a2
	add.l (%a2,%d0.l),%d3
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l 64(%sp),%a0
	pea (%a0,%d4.l)
	jsr memcpy
	move.l %d4,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 64(%sp),58(%a5)
	move.l %a2,-(%sp)
	move.l 104(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask
	lea (24,%sp),%sp
.L1907:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1900:
	move.l 58(%a5),24(%sp)
	moveq #1,%d1
	sub.l 24(%sp),%d1
	move.l %d1,52(%sp)
	moveq #1,%d1
	cmp.l 24(%sp),%d1
	jcs .L1904
	move.w 54(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 36(%sp),%a2
	move.l (%a2,%d1.l),56(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d0
	jne .L1906
	move.l 88(%sp),%a0
	move.l 2(%a0),28(%sp)
	jne .L1908
.L1955:
	move.l 6(%a0),40(%sp)
	moveq #4,%d1
	move.l %d1,66(%sp)
	lea (66,%sp),%a0
	move.l 40(%sp),%a1
	move.l 66(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L1909
	move.l 56(%sp),%a2
	lea (512,%a2),%a2
	move.l %a2,44(%sp)
	move.l 42(%a5),%d0
	sub.l %d4,%d0
	move.l %d0,48(%sp)
	moveq #9,%d1
	lsl.l %d1,%d4
	move.l %d4,%a6
	moveq #3,%d4
	move.l %d2,%d0
	move.l %d3,%d2
	move.l %a5,%d1
	move.l %a6,%a5
	move.l %d1,%a6
	move.l %d0,%d3
	jra .L1911
.L1912:
	clr.w %d2
	move.b 25(%a6),%d2
	or.w #512,%d2
	move.l 46(%a6),%d4
	jra .L1913
.L1908:
	move.l 88(%sp),%a0
	move.b (%a0),%d0
	jra .L1906
.L1950:
	move.l 88(%sp),%a0
	tst.l 2(%a0)
	jne .L1903
	move.l 88(%sp),%a0
	move.l 6(%a0),%a1
	moveq #4,%d0
	move.l %d0,70(%sp)
	lea (70,%sp),%a0
	move.l 70(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1907
.L1903:
	move.l 58(%a5),24(%sp)
	moveq #1,%d0
	sub.l 24(%sp),%d0
	move.l %d0,52(%sp)
	moveq #1,%d1
	cmp.l 24(%sp),%d1
	jcs .L1904
	move.w 54(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),56(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 88(%sp),%a0
	move.l 2(%a0),28(%sp)
	jne .L1908
	jra .L1955
.L1896:
	pea g_anon_149a0bed34b81c0ce3f735da8130afe4_5
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1904:
	pea g_anon_149a0bed34b81c0ce3f735da8130afe4_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1957:
	clr.l %d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1967
	move.b %d0,7(%sp)
.L1961:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1959:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1967:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1963
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1962
	move.b #1,361(%a0,%d0.l)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1959
.L1963:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1962:
	pea g_anon_c2200355701d8af05c661b0f719531d3_7_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-60(%a5)
.L1969:
	tst.w (%a2)
	jne .L1970
	move.l 84(%a2),-56(%a5)
	move.l 88(%a2),-52(%a5)
	moveq #9,%d0
	cmp.l -52(%a5),%d0
	jcc .L1971
	move.l -56(%a5),%a0
	move.b 9(%a0),%d0
	jne .L2021
.L1972:
	move.b 360(%a2),%d0
	and.b #1,%d0
	clr.b 360(%a2)
	tst.b %d0
	jeq .L1968
	move.l -60(%a5),%a0
	tst.l 2(%a0)
	jne .L1968
	move.l 6(%a0),%d0
	jeq .L1968
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
.L1970:
	clr.l -(%sp)
	pea 1024.w
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L1968
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L1993:
.L1968:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L2021:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	lea (424,%a2),%a0
	clr.l -64(%a5)
.L1974:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L2022
.L1976:
	cmp.l %d2,%d1
	jeq .L1972
.L1975:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L1974
.L1981:
	pea g_anon_c2200355701d8af05c661b0f719531d3_1_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2022:
	tst.b -64(%a0)
	jne .L1976
	move.l %d2,-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1994
	cmp.b #9,%d0
	jne .L2023
	btst #0,102(%a2)
	jeq .L1995
	move.b -5(%a5),%d0
	cmp.b 103(%a2),%d0
	jeq .L1996
.L1995:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L1977:
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jls .L1979
	move.b 102(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 103(%a2),-35(%a5)
	move.l -64(%a5),%a0
	lea 424(%a2,%a0.l),%a0
	move.l %a0,-48(%a5)
.L1980:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L1981
	move.l -48(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-48(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L2024
.L1982:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1980
.L1979:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 356(%a2),%d0
	jcs .L1968
	move.l %d2,-(%sp)
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5begin_llvm_15957685283170675753
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L1968
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L1991
	tst.b 361(%a2,%d2.l)
	jne .L1968
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L1988:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L2023:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L1977
.L2024:
	move.l -48(%a5),%a0
	tst.b -64(%a0)
	jne .L1982
	move.l -64(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1997
	cmp.b #9,%d0
	jne .L1998
	tst.b -36(%a5)
	jeq .L2000
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L2025
.L2000:
	moveq #3,%d0
.L1985:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L1982
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1980
	jra .L1979
.L1996:
	clr.l -40(%a5)
	jra .L1977
.L2025:
	clr.l %d0
.L1983:
	cmp.l -40(%a5),%d0
	jge .L1985
	move.l -64(%a5),%d2
	jra .L1985
.L1994:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L1977
.L1998:
	moveq #2,%d0
	jra .L1983
.L1997:
	moveq #1,%d0
	jra .L1983
.L1991:
	pea g_anon_c2200355701d8af05c661b0f719531d3_5
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1971:
	pea g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle
	.section	.text.f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open,"ax",@progbits
	.align	2
	.type	f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open, @function
f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a0
.L2027:
	moveq #3,%d0
	cmp.l 28(%sp),%d0
	jcc .L2028
	clr.l %d0
	move.b (%a0),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 1(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a0),%d0
	cmp.l #1396790853,%d0
	jeq .L2042
.L2037:
	move.l 20(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2032:
.L2042:
	move.l 28(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2043
.L2030:
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L2037
	moveq #11,%d0
	cmp.l 28(%sp),%d0
	jcc .L2044
	clr.l %d0
	move.b 8(%a0),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 9(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 10(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 11(%a0),%d0
	cmp.l 32(%sp),%d0
	jne .L2037
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.b 7(%a0),%d0
	move.l %d0,12(%sp)
	move.w #32,%a1
	add.l %d0,%a1
	cmp.l 28(%sp),%a1
	jhi .L2037
	tst.l 12(%sp)
	jeq .L2038
	lea (32,%a0),%a1
	move.l 12(%sp),%d0
	add.l %a1,%d0
	move.l %d0,8(%sp)
	move.l #-2128831035,%d0
.L2036:
	move.b (%a1),%d1
	addq.l #1,%a1
	and.l #255,%d1
	eor.l %d0,%d1
	move.l %d1,%d0
	moveq #15,%d2
	lsl.l %d2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	cmp.l 8(%sp),%a1
	jne .L2036
.L2035:
	clr.l %d1
	move.b 16(%a0),%d1
	moveq #24,%d2
	lsl.l %d2,%d1
	move.l %d1,8(%sp)
	clr.l %d1
	move.b 17(%a0),%d1
	swap %d1
	clr.w %d1
	or.l 8(%sp),%d1
	move.l %d1,8(%sp)
	clr.l %d1
	move.b 18(%a0),%d1
	lsl.l #8,%d1
	or.l 8(%sp),%d1
	or.b 19(%a0),%d1
	cmp.l %d0,%d1
	jne .L2037
	clr.l %d0
	move.b 12(%a0),%d0
	lsl.l %d2,%d0
	clr.l %d1
	move.b 13(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 15(%a0),%d0
	move.l 20(%sp),%a1
	move.l %d0,(%a1)
	lea (32,%a0),%a2
	move.l %a2,4(%a1)
	move.l 12(%sp),8(%a1)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2038:
	move.l #-2128831035,%d0
	jra .L2035
.L2044:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2028:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_35
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2043:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open, .-f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest:
	link.w %a5,#-52
	movem.l #8242,-(%sp)
	move.l 8(%a5),%a3
	move.l 12(%a5),%a2
.L2046:
	tst.l 16(%a5)
	jne .L2047
	tst.l 20(%a5)
	jeq .L2047
	move.l 20(%a5),%a0
	move.w #5,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	lea (-28,%a5),%a0
	move.l 20(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	lea (-32,%a5),%a0
	move.l 20(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
.L2047:
	move.l (%a2),%a6
	move.l 4(%a2),-52(%a5)
	move.l 8(%a2),-48(%a5)
	cmp.l #511,-52(%a5)
	jls .L2048
	pea 512.w
	move.l %a6,-(%sp)
	pea 2.w
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	lea (-38,%a5),%a0
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read,%a2
	jsr (%a2)
	move.b -38(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #1,%d0
	jeq .L2061
	cmp.b #-1,%d0
	jeq .L2050
	tst.b %d0
	jeq .L2062
	move.w #3,%a0
.L2049:
	move.b -37(%a5),%d1
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.b %d0,2(%a3)
	move.b %d1,3(%a3)
	move.w #2,(%a3)
.L2056:
.L2045:
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L2050:
	clr.w g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.w -46(%a5),%a0
	clr.l %d0
	move.b (%a6),%d0
	moveq #24,%d2
	lsl.l %d2,%d0
	clr.l %d1
	move.b 1(%a6),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a6),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a6),%d0
	cmp.l #1195462228,%d0
	jeq .L2079
.L2051:
	move.w #-1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+8
	move.w #-1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+10
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+12
.L2052:
	move.b #2,2(%a3)
	move.w #2,(%a3)
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L2062:
	move.w #1,%a0
	move.b -37(%a5),%d1
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.b %d0,2(%a3)
	move.b %d1,3(%a3)
	move.w #2,(%a3)
	jra .L2045
.L2061:
	move.w #2,%a0
	move.b -37(%a5),%d1
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.b %d0,2(%a3)
	move.b %d1,3(%a3)
	move.w #2,(%a3)
	jra .L2045
.L2079:
	clr.l %d0
	move.b 4(%a6),%d0
	lsl.l #8,%d0
	or.b 5(%a6),%d0
	cmp.w #3,%d0
	jne .L2051
	move.b 7(%a6),%d1
	clr.l %d0
	move.b %d1,%d0
	lsl.l #8,%d0
	or.b 8(%a6),%d0
	ror.w #8,%d0
	move.w %d0,%a0
	clr.l %d0
	move.b 12(%a6),%d0
	lsl.l %d2,%d0
	move.l %d0,%d2
	clr.l %d0
	move.b 13(%a6),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	clr.l %d0
	move.b 14(%a6),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 15(%a6),%d0
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+8
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+10
	move.w -46(%a5),g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+12
	cmp.l -48(%a5),%d0
	seq %d0
	neg.b %d0
	tst.b %d1
	seq %d1
	neg.b %d1
	and.b %d1,%d0
	move.b %d0,-43(%a5)
	jeq .L2052
	move.l -52(%a5),-(%sp)
	move.l %a6,-(%sp)
	pea 1738.w
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	lea (-36,%a5),%a0
	jsr (%a2)
	move.b -36(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #3,%d0
	jeq .L2076
	cmp.b #-1,%d0
	jeq .L2054
	move.b -35(%a5),%d1
	move.w %d1,%a0
.L2057:
	clr.w %d1
	bfins %d0,%d1{#16:#8}
	move.w %a0,%d0
	move.b %d0,%d1
	move.w %d1,2(%a3)
	move.w #2,(%a3)
.L2081:
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L2064:
	clr.l -42(%a5)
.L2076:
	clr.b -43(%a5)
.L2053:
	move.l -52(%a5),-(%sp)
	move.l %a6,-(%sp)
	pea 1749.w
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	lea (-34,%a5),%a0
	jsr (%a2)
	move.b -34(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #3,%d0
	jeq .L2058
	cmp.b #-1,%d0
	jne .L2059
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l %a6,-(%sp)
	pea -24(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -20(%a5)
	jeq .L2058
	move.l -24(%a5),%d0
	cmp.b #1,-43(%a5)
	jne .L2065
	cmp.l -42(%a5),%d0
	jhi .L2065
.L2058:
	clr.w %d0
	move.b -43(%a5),%d0
	clr.l %d1
	move.w %d0,(%a3)
	move.l %d1,2(%a3)
	move.l -42(%a5),6(%a3)
.L2080:
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L2065:
	move.l %d0,-42(%a5)
	moveq #1,%d0
	moveq #1,%d1
	move.w %d0,(%a3)
	move.l %d1,2(%a3)
	move.l -42(%a5),6(%a3)
	jra .L2080
.L2054:
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l %a6,-(%sp)
	pea -12(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -8(%a5)
	jeq .L2064
	move.l -12(%a5),-42(%a5)
	jra .L2053
.L2059:
	move.b -33(%a5),%d2
	move.w %d2,%a0
	clr.w %d1
	bfins %d0,%d1{#16:#8}
	move.w %a0,%d0
	move.b %d0,%d1
	move.w %d1,2(%a3)
	move.w #2,(%a3)
	jra .L2081
.L2048:
	pea g_anon_149a0bed34b81c0ce3f735da8130afe4_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load:
	link.w %a5,#-52
	movem.l #14370,-(%sp)
	move.l 8(%a5),%a2
	move.l 16(%a5),%a6
.L2083:
	move.l 20(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l 12(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest
	move.w -34(%a5),%d3
	move.b -32(%a5),%d4
	move.b -31(%a5),%d2
	lea (16,%sp),%sp
	cmp.w #2,%d3
	jeq .L2084
	btst #0,%d3
	jeq .L2118
	or.b %d4,%d2
	and.w #255,%d2
	or.w -30(%a5),%d2
	tst.w %d2
	jeq .L2119
.L2090:
	cmp.w #1,%d3
	seq %d0
	neg.b %d0
	tst.l %a6
	jne .L2093
	tst.l 20(%a5)
	jeq .L2093
	move.b %d0,%d2
	st %d4
	move.l 20(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-38(%a5)
	lea (-38,%a5),%a0
	move.l 20(%a5),%a1
	move.l -38(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-42(%a5)
	lea (-42,%a5),%a0
	move.l 20(%a5),%a1
	move.l -42(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
.L2095:
	cmp.b #-1,%d4
	jeq .L2120
.L2094:
	move.b %d4,1(%a2)
	move.b %d2,2(%a2)
	moveq #1,%d0
.L2097:
	move.b %d0,(%a2)
	movem.l -72(%a5),#17436
	unlk %a5
	rts
.L2118:
	tst.l %a6
	jne .L2088
	tst.l 20(%a5)
	jeq .L2088
	st %d4
	clr.b %d2
	move.l 20(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-38(%a5)
	lea (-38,%a5),%a0
	move.l 20(%a5),%a1
	move.l -38(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-42(%a5)
	lea (-42,%a5),%a0
	move.l 20(%a5),%a1
	move.l -42(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	jra .L2095
.L2120:
	move.b %d2,%d0
	and.b #1,%d0
.L2093:
	tst.b %d0
	jeq .L2088
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L2098
	move.l -4(%a5),-52(%a5)
.L2087:
	move.l %d0,2(%a2)
	move.l -52(%a5),6(%a2)
	clr.b %d0
.L2121:
	move.b %d0,(%a2)
	movem.l -72(%a5),#17436
	unlk %a5
	rts
.L2088:
	clr.l %d0
	move.l %d0,2(%a2)
	move.l -52(%a5),6(%a2)
	clr.b %d0
	jra .L2121
.L2084:
	tst.l %a6
	jne .L2095
	tst.l 20(%a5)
	jeq .L2095
	move.l 20(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-38(%a5)
	lea (-38,%a5),%a0
	move.l 20(%a5),%a1
	move.l -38(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-42(%a5)
	lea (-42,%a5),%a0
	move.l 20(%a5),%a1
	move.l -42(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	jra .L2095
.L2119:
	move.l 12(%a5),%a0
	move.l (%a0),%d2
	move.l 4(%a0),-48(%a5)
	move.l -48(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea 1738.w
	move.l 20(%a5),-(%sp)
	move.l %a6,-(%sp)
	lea (-44,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	move.b -44(%a5),%d4
	lea (20,%sp),%sp
	cmp.b #3,%d4
	jeq .L2090
	cmp.b #-1,%d4
	jeq .L2091
	move.b -43(%a5),%d2
	tst.l %a6
	jne .L2094
	tst.l 20(%a5)
	jeq .L2094
	move.l 20(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-38(%a5)
	lea (-38,%a5),%a0
	move.l 20(%a5),%a1
	move.l -38(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-42(%a5)
	lea (-42,%a5),%a0
	move.l 20(%a5),%a1
	move.l -42(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	jra .L2095
.L2091:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea -24(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	jra .L2090
.L2098:
	clr.l -52(%a5)
	move.l %d0,2(%a2)
	move.l -52(%a5),6(%a2)
	clr.b %d0
	jra .L2121
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
.L2123:
	move.w 22(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jeq .L2125
.L2128:
	clr.b %d0
	movem.l (%sp)+,#28
	rts
.L2134:
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jne .L2128
.L2125:
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 900(%a1,%d0.l),%d2
	cmp.l 24(%sp),%d2
	jeq .L2129
	tst.l %d2
	sne %d3
	neg.b %d3
	lea (896,%a1),%a0
	clr.l %d1
.L2126:
	cmp.l (%a0),%d2
	seq %d0
	neg.b %d0
	and.b %d3,%d0
	jne .L2134
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d4
	cmp.l %d1,%d4
	jne .L2126
	movem.l (%sp)+,#28
	rts
.L2129:
	moveq #1,%d0
.L2124:
	movem.l (%sp)+,#28
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred:
	subq.l #4,%sp
	movem.l #14384,-(%sp)
	move.l 32(%sp),%d4
.L2136:
	move.w %d4,%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 28(%sp),%a0
	move.l 896(%a0,%d0.l),20(%sp)
	lea (896,%a0),%a2
	clr.l %d2
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a3
.L2137:
	cmp.l %d2,%d4
	jeq .L2140
	tst.l (%a2)
	jne .L2148
.L2140:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2137
.L2149:
	clr.b %d3
.L2139:
.L2135:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L2148:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L2140
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L2135
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2137
	jra .L2149
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed:
	subq.l #4,%sp
	movem.l #15420,-(%sp)
	move.l 40(%sp),%a3
	move.l 44(%sp),%d4
	move.b 51(%sp),%d3
.L2151:
	move.w %d4,%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 896(%a3,%d0.l),%d5
	move.b 2250(%a3),%d0
	cmp.b #8,%d0
	jhi .L2152
	tst.b %d0
	jeq .L2153
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2155:
	cmp.b 12(%a0),%d3
	jeq .L2156
.L2157:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L2155
.L2153:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	clr.l %d2
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a5
.L2159:
	cmp.l %d2,%d4
	jeq .L2161
	tst.l (%a2)
	jeq .L2161
	cmp.b #1,12(%a2)
	jeq .L2162
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2161
.L2162:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2161
	cmp.b 35(%sp),%d3
	jeq .L2182
.L2163:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L2150
.L2161:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2159
	clr.b %d0
.L2150:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2156:
	cmp.l 4(%a0),%d5
	jeq .L2157
	moveq #1,%d0
.L2158:
.L2183:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2182:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2163
	cmp.b #7,%d0
	jeq .L2163
	moveq #1,%d0
	jra .L2183
.L2152:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2185:
	move.w 22(%sp),%d0
	ext.l %d0
	move.l %d0,%d1
	lsl.l #3,%d1
	move.l %d1,%a0
	sub.l %d0,%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	move.l %d1,%a0
	sub.l %d0,%a0
	move.l %a0,%d2
	add.l %d2,%d2
	move.l %d2,%a0
	add.l 16(%sp),%a0
	move.b 904(%a0),%d2
	move.l 900(%a0),%a1
	moveq #7,%d0
	and.l %d2,%d0
	move.l %d0,%d1
	lsl.l #3,%d1
	add.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	move.l 16(%sp),%a2
	lea 16(%a2,%d1.l),%a2
	clr.l %d0
	move.b 905(%a0),%d0
	move.w .L2188(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&10
.L2188:
	.word .L2216-.L2188
	.word .L2196-.L2188
	.word .L2195-.L2188
	.word .L2194-.L2188
	.word .L2193-.L2188
	.word .L2192-.L2188
	.word .L2214-.L2188
	.word .L2190-.L2188
	.word .L2189-.L2188
	.word .L2187-.L2188
.L2208:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2190:
	tst.l %a1
	sne %d2
	neg.b %d2
	move.b %d2,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d1
.L2204:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	move.b 8(%sp),%d2
	and.b %d0,%d2
	jne .L2230
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2204
.L2216:
	moveq #1,%d0
.L2197:
.L2184:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2214:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2189:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2192:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2187:
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2196:
	tst.l %a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2195:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2231
	tst.b %d0
	jeq .L2216
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2203:
	cmp.l (%a0),%a1
	jeq .L2214
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2203
	moveq #1,%d0
	jra .L2184
.L2194:
	cmp.w #2,(%a2)
	jeq .L2216
	cmp.l 20(%a2),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2193:
	cmp.b #2,59(%a2)
	jeq .L2216
	move.w 56(%a2),%d2
	cmp.w 54(%a2),%d2
	sls %d0
	neg.b %d0
	cmp.l 46(%a2),%a1
	sne %d1
	neg.b %d1
	or.b %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2230:
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 16(%sp),%a2
	lea 800(%a2,%d0.l),%a2
	move.l %a2,8(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2232
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2208
	jhi .L2209
	cmp.b #2,%d1
	jeq .L2184
.L2206:
	move.b %d2,%d0
.L2233:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2209:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2206
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2232:
	clr.b %d2
	move.b %d2,%d0
	jra .L2233
.L2231:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action:
	subq.l #8,%sp
	movem.l #52,-(%sp)
	move.l 24(%sp),%a2
.L2235:
	move.w 30(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 896(%a2,%d0.l),%d1
	lea (896,%a2),%a3
	move.l %a3,%a0
	sub.l %a5,%a5
.L2236:
	move.l (%a0),%d0
	jeq .L2237
	cmp.l %d1,%d0
	jeq .L2237
	cmp.b #1,12(%a0)
	jeq .L2257
.L2237:
	addq.l #1,%a5
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %a5,%d0
	jne .L2236
.L2247:
	sub.l %a5,%a5
.L2238:
	move.b 2245(%a2),%d1
	cmp.b #7,%d1
	jhi .L2241
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2249
	move.l 24(%a0),%d0
	cmp.l %a5,%d0
	jeq .L2242
	tst.l %d0
	jeq .L2242
.L2249:
	lea (18,%sp),%a0
.L2242:
	move.w #2,(%a0)
	movem.l (%sp)+,#11264
	addq.l #8,%sp
	rts
.L2257:
	move.l %d1,-(%sp)
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2247
	move.w %a5,%a5
	move.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	add.l %d0,%d0
	move.l 896(%a2,%d0.l),%a5
	tst.l %a5
	jeq .L2238
	clr.l 14(%sp)
.L2240:
	move.l 14(%sp),%d0
	cmp.l 28(%sp),%d0
	jeq .L2244
	cmp.l (%a3),%a5
	jeq .L2245
.L2244:
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2240
	jra .L2238
.L2245:
	move.l 14(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2240
	jra .L2238
.L2241:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_32
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d1
.L2259:
	moveq #23,%d0
	cmp.l %d1,%d0
	jcc .L2265
	clr.l %d0
	move.b 22(%a0),%d0
	lsl.l #8,%d0
	or.b 23(%a0),%d0
	clr.l %d2
	move.b 19(%sp),%d2
	lsl.l #2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2262
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L2262
	add.l %d0,%a0
	clr.l %d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	move.l (%sp)+,%d2
	rts
.L2265:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2262:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a2
	move.l 20(%sp),%a0
	move.l 24(%sp),%d1
.L2267:
	moveq #17,%d0
	cmp.l %d1,%d0
	jcc .L2273
	clr.l %d0
	move.b 16(%a0),%d0
	lsl.l #8,%d0
	or.b 17(%a0),%d0
	clr.l %d2
	move.b 31(%sp),%d2
	move.l %d2,%d3
	add.l %d3,%d3
	add.l %d3,%d2
	add.l %d2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2270
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2270
	add.l %d0,%a0
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	move.l %d0,%d2
	or.b 1(%a0),%d2
	clr.l %d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	move.w %d2,(%a2)
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	movem.l (%sp)+,#1036
	rts
.L2273:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2270:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining:
	subq.l #8,%sp
	movem.l #15924,-(%sp)
	move.l %a0,%a3
	move.l 44(%sp),%a5
	move.l 48(%sp),%d4
.L2275:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2276
	move.b 1(%a5),%d3
	jne .L2286
	clr.b %d0
.L2277:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2286:
	clr.l %d6
	move.b %d3,%d6
	clr.l %d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,%a2
.L2279:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2281
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2279
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2281:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2276:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2288:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2289
	move.b 501(%a0),%d3
	clr.l %d0
	move.b %d3,%d0
	move.l %d0,-(%sp)
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -6(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	move.w -4(%a5),-12(%a5)
	lea (16,%sp),%sp
	cmp.w #-1,-12(%a5)
	sne %d2
	neg.b %d2
	move.l 8(%a5),%a1
	move.l 554(%a1),%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	lea (-8,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	addq.l #8,%sp
	cmp.w #-1,-12(%a5)
	jeq .L2296
	move.b -8(%a5),%d0
.L2292:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2289:
	move.l 8(%a5),%a1
	move.l 554(%a1),%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	lea (-10,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	move.b -9(%a5),%d3
	move.b -10(%a5),%d0
	addq.l #8,%sp
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2296:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2292
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2298:
	clr.l %d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2299
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2300:
	cmp.l %d0,%a1
	jeq .L2311
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2312
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2305
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2305
	cmp.b %d2,%d4
	jeq .L2313
.L2306:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2300
.L2299:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_5
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2313:
	clr.l %d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2306
	clr.l %d1
	move.b 4(%a0),%d1
	lsl.l #8,%d1
	or.b 5(%a0),%d1
	moveq #1,%d2
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2312:
	clr.w %d2
	clr.w %d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2305:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2311:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L2315:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2321
	clr.l %d1
	move.b 30(%a0),%d1
	lsl.l #8,%d1
	or.b 31(%a0),%d1
	clr.l %d2
	move.b 19(%sp),%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	jhi .L2318
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2318
	clr.l %d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2321:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2318:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2323:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2324
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2324
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2324:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2329:
	move.l 12(%sp),-(%sp)
	lea f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,%a2
	jsr (%a2)
	move.w %d0,%d2
	move.l 16(%sp),-(%sp)
	jsr (%a2)
	move.w %d2,%d1
	add.w #-2048,%d1
	addq.l #8,%sp
	cmp.w #-4097,%d1
	jhi .L2330
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2331:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2332
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2333:
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2332:
	move.w %d0,%d1
	lsl.w #4,%d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2330:
	lsl.w #4,%d2
	jra .L2331
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.w 14(%sp),%a1
.L2337:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2345
	move.b %d0,%d2
	addq.b #1,%d2
.L2341:
	add.b %d1,%d0
	and.l #31,%d0
	move.w %a1,2260(%a0,%d0.l*2)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	rts
.L2345:
	cmp.b #31,%d1
	jhi .L2346
	addq.b #1,%d1
	and.b #31,%d1
	move.b %d1,2340(%a0)
	moveq #32,%d2
	moveq #31,%d0
	add.b %d1,%d0
	and.l #31,%d0
	move.w %a1,2260(%a0,%d0.l*2)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	rts
.L2346:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object:
	lea (-16,%sp),%sp
	movem.l #16128,-(%sp)
	move.l 44(%sp),%a1
	move.l 48(%sp),%a0
	move.l 52(%sp),%d2
.L2348:
	moveq #27,%d0
	cmp.l %d2,%d0
	jcc .L2354
	clr.l %d0
	move.b 26(%a0),%d0
	lsl.l #8,%d0
	or.b 27(%a0),%d0
	clr.l %d3
	move.b 59(%sp),%d3
	move.l %d3,%d1
	add.l %d1,%d1
	add.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2351
	sub.l %d0,%d2
	moveq #25,%d1
	cmp.l %d2,%d1
	jcc .L2351
	add.l %d0,%a0
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.l %d0,28(%sp)
	clr.l %d7
	move.b 2(%a0),%d7
	lsl.l #8,%d7
	or.b 3(%a0),%d7
	clr.l %d6
	move.b 4(%a0),%d6
	lsl.l #8,%d6
	or.b 5(%a0),%d6
	clr.l %d5
	move.b 6(%a0),%d5
	lsl.l #8,%d5
	or.b 7(%a0),%d5
	clr.l %d4
	move.b 8(%a0),%d4
	lsl.l #8,%d4
	or.b 9(%a0),%d4
	clr.l %d3
	move.b 10(%a0),%d3
	lsl.l #8,%d3
	or.b 11(%a0),%d3
	clr.l %d2
	move.b 12(%a0),%d2
	lsl.l #8,%d2
	or.b 13(%a0),%d2
	move.b 14(%a0),24(%sp)
	move.b 15(%a0),25(%sp)
	move.b 16(%a0),26(%sp)
	move.b 17(%a0),27(%sp)
	clr.l %d0
	move.b 18(%a0),%d0
	lsl.l #8,%d0
	or.b 19(%a0),%d0
	move.l %d0,32(%sp)
	clr.l %d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	move.l %d0,36(%sp)
	clr.l %d1
	move.b 22(%a0),%d1
	lsl.l #8,%d1
	or.b 23(%a0),%d1
	clr.l %d0
	move.b 24(%a0),%d0
	lsl.l #8,%d0
	or.b 25(%a0),%d0
	move.w 30(%sp),8(%a1)
	move.w %d7,10(%a1)
	move.w %d6,12(%a1)
	move.w %d5,14(%a1)
	move.w %d4,16(%a1)
	move.w %d3,(%a1)
	move.w %d2,2(%a1)
	move.b 24(%sp),20(%a1)
	move.b 25(%sp),21(%a1)
	move.b 26(%sp),22(%a1)
	move.b 27(%sp),23(%a1)
	move.w 34(%sp),18(%a1)
	move.w 38(%sp),24(%a1)
	move.w %d1,4(%a1)
	move.w %d0,6(%a1)
	movem.l (%sp)+,#252
	lea (16,%sp),%sp
	rts
.L2354:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2351:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.l 16(%sp),%d0
.L2356:
	moveq #29,%d1
	cmp.l %d0,%d1
	jcc .L2362
	clr.l %d1
	move.b 28(%a0),%d1
	lsl.l #8,%d1
	or.b 29(%a0),%d1
	clr.l %d2
	move.b 23(%sp),%d2
	move.l %d2,%d3
	add.l %d3,%d3
	add.l %d3,%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	jhi .L2359
	sub.l %d1,%d0
	moveq #5,%d2
	cmp.l %d0,%d2
	jcc .L2359
	clr.l %d2
	move.b (%a0,%d1.l),%d2
	moveq #24,%d3
	lsl.l %d3,%d2
	clr.l %d0
	move.b 1(%a0,%d1.l),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	clr.l %d0
	move.b 2(%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 3(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L2362:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2359:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
	move.b 15(%sp),%d1
.L2364:
	cmp.b #7,%d1
	jhi .L2365
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2363
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2363
	cmp.b #3,%d1
	jeq .L2372
.L2367:
.L2363:
	moveq #1,%d0
	rts
.L2372:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
.L2365:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_42
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2374:
	move.b 2250(%a2),%d4
	clr.l %d2
	move.b %d4,%d2
	jeq .L2375
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard,%a4
.L2378:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	clr.l %d0
.L2379:
	cmp.l (%a0),%d1
	jne .L2391
	tst.b %d6
	jne .L2415
.L2391:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2379
.L2392:
	cmp.l %d2,%d3
	jeq .L2375
.L2412:
.L2377:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2378
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_22
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2415:
	clr.l %d1
	move.b 8(%a3),%d1
	move.l %d1,-(%sp)
	ext.l %d0
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	pea 800(%a2,%d1.l)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.b %d0,10(%a3)
	cmp.l %d2,%d3
	jne .L2412
.L2375:
	moveq #3,%d6
	cmp.l 2328(%a2),%d6
	jcc .L2380
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2373
	and.l #255,%d3
	move.l %a2,%d5
	add.l #672,%d5
	lsl.l #4,%d2
	add.l %d5,%d2
	lea (16,%a2),%a2
	clr.l %d0
.L2383:
	tst.b %d4
	jne .L2416
	clr.b %d1
.L2384:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2417
	cmp.w #2,(%a2)
	jeq .L2418
	moveq #1,%d1
.L2389:
	cmp.b 72(%a2),%d1
	jeq .L2390
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2390:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2383
.L2373:
	movem.l (%sp)+,#7420
	rts
.L2416:
	move.l %d5,%a0
.L2385:
	btst #0,14(%a0)
	jeq .L2387
	clr.l %d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2419
.L2387:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2385
	clr.b %d1
	jra .L2384
.L2418:
	cmp.b #2,59(%a2)
	jeq .L2389
	move.b 58(%a2),%d1
	jra .L2389
.L2419:
	moveq #2,%d1
	jra .L2384
.L2417:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2380:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%d1
	move.l 20(%sp),%d0
.L2421:
	cmp.l %d0,%d1
	jls .L2422
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L2422
	move.b (%a1,%d0.l),%d3
	move.w %d3,%a0
	move.b (%a1,%d2.l),%d2
	move.l %d0,%d3
	addq.l #2,%d3
	cmp.l %d1,%d3
	jcc .L2422
	addq.l #3,%d0
	cmp.l %d1,%d0
	jcc .L2422
	clr.w %d1
	move.b (%a1,%d3.l),%d1
	lsl.w #8,%d1
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	or.w %d0,%d1
	move.w %a0,%d0
	lsl.w #8,%d0
	and.w #255,%d2
	or.w %d2,%d0
	clr.l %d2
	bfins %d0,%d2{#0:#16}
	move.w %d1,%d2
	move.l %d2,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L2422:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on:
	lea (-32,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 86(%sp),72(%sp)
	move.w 90(%sp),74(%sp)
.L2427:
	move.l 80(%sp),%a0
	move.b 32(%a0),67(%sp)
	move.l 4(%a0),%d6
	tst.b 67(%sp)
	jne .L2428
	tst.l %d6
	jeq .L2456
	move.l 80(%sp),%a0
	move.l (%a0),%a2
.L2440:
	move.l 80(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2442
.L2445:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2441:
.L2428:
	move.l 80(%sp),%a1
	move.l (%a1),%a2
	move.w 72(%sp),%a0
	move.l %a0,58(%sp)
	move.w 90(%sp),%a3
	move.w 74(%sp),%a1
	move.l %a1,62(%sp)
	clr.b 66(%sp)
	move.w #4,%a0
	sub.l %a6,%a6
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a5
.L2431:
	move.b 66(%sp),%d3
	addq.b #1,66(%sp)
	cmp.l %a0,%d6
	jls .L2432
	move.b (%a2,%a0.l),%d2
	clr.l %d7
	move.b %d2,%d7
	lea (2,%a0),%a1
	move.l %a1,50(%sp)
	move.l %d7,%d0
	lsl.l #2,%d0
	move.l %d0,%a4
	pea -2(%a0,%d0.l)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	lea (12,%sp),%sp
	tst.b %d2
	jne .L2457
.L2433:
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2431
.L2458:
.L2439:
	move.b (%a2),%d0
	and.b #31,%d0
	and.l #255,%d0
	moveq #-1,%d1
	lsl.l %d0,%d1
	move.l %d1,%d0
	not.l %d0
	move.l %a6,%d2
	and.l %d2,%d0
	sne %d0
	neg.b %d0
	and.l %d2,%d1
	seq %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L2440
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2457:
	move.w %d0,%d2
	bfextu %d0{#0:#16},%d5
	moveq #31,%d1
	and.l %d3,%d1
	move.l %d1,54(%sp)
	move.l 50(%sp),%d4
	clr.l %d3
	move.l %a4,68(%sp)
	move.l %d7,%a4
	move.l %a6,%d7
.L2435:
	addq.l #1,%d3
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	lea (12,%sp),%sp
	move.w %d5,%a1
	bfextu %d0{#0:#16},%d5
	move.w %d2,%a0
	move.w %d0,%d2
	move.w %a0,%d1
	cmp.w %a3,%d1
	sgt %d0
	cmp.w %a3,%d2
	sgt %d1
	cmp.b %d1,%d0
	jeq .L2436
	move.w %a1,%a1
	move.w %a0,%a0
	move.w %d2,%a6
	move.l %a6,%d1
	sub.l %a0,%d1
	move.l 58(%sp),%a6
	sub.l %a1,%a6
	move.l %a6,%d0
	muls.l %d1,%d0
	move.l %d0,%a6
	move.w %d5,%d0
	ext.l %d0
	sub.l %a1,%d0
	move.l %d0,46(%sp)
	move.l 62(%sp),%a1
	sub.l %a0,%a1
	move.l %a1,%d0
	muls.l 46(%sp),%d0
	tst.l %d1
	jle .L2437
	cmp.l %a6,%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2436:
	addq.l #4,%d4
	cmp.l %a4,%d3
	jne .L2435
	move.l %d7,%a6
	move.l 68(%sp),%a4
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2431
	jra .L2458
.L2437:
	cmp.l %a6,%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2436
.L2442:
	move.l 80(%sp),%a1
	move.l 24(%a1),%a3
	clr.l %d2
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a4
	lea f__RNvNtCs1svuU70v26n_9ami_rules4walk4near,%a5
	move.w 72(%sp),%d7
	move.w 74(%sp),%a6
.L2443:
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.l %d0,%d3
	bfextu %d0{#0:#16},%d4
	pea 4(%a3)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.w %d7,-(%sp)
	clr.w -(%sp)
	jsr (%a5)
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2459
.L2444:
	addq.l #1,%d2
	addq.l #8,%a3
	cmp.l %d5,%d2
	jeq .L2445
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.l %d0,%d3
	bfextu %d0{#0:#16},%d4
	pea 4(%a3)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.w %d7,-(%sp)
	clr.w -(%sp)
	jsr (%a5)
	lea (24,%sp),%sp
	tst.b %d0
	jeq .L2444
.L2459:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2432:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2456:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_16
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest:
	lea (-32,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 84(%sp),%a0
	move.l 96(%sp),%a1
	move.w 90(%sp),56(%sp)
	move.w 94(%sp),58(%sp)
.L2461:
	move.l 28(%a0),46(%sp)
	jeq .L2470
	move.l 24(%a0),%a2
	move.w 56(%sp),%a5
	move.w 58(%sp),%a6
	move.b 1(%a1),55(%sp)
	and.b #1,55(%sp)
	move.l 2(%a1),60(%sp)
	move.l 6(%a1),72(%sp)
	move.l 80(%sp),%a1
	move.l 2(%a1),50(%sp)
	move.l 6(%a1),64(%sp)
	move.w 10(%a1),70(%sp)
	move.w 12(%a1),68(%sp)
	move.l (%a0),%a4
	move.l 4(%a0),%d7
	clr.l %d6
	clr.w 44(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a3
.L2463:
	move.l %a2,-(%sp)
	move.l %d7,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	move.l %d0,%d4
	bfextu %d0{#0:#16},%d5
	pea 4(%a2)
	move.l %d7,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	move.l %d0,%d2
	bfextu %d0{#0:#16},%d3
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.w 74(%sp),-(%sp)
	clr.w -(%sp)
	move.w 76(%sp),-(%sp)
	clr.w -(%sp)
	jsr f__RNvNtCs1svuU70v26n_9ami_rules4walk5along
	lea (24,%sp),%sp
	move.w %d3,%a0
	sub.w %d5,%a0
	move.l %a0,%d1
	muls.l %d0,%d1
	add.l #8192,%d1
	moveq #14,%d3
	lsr.l %d3,%d1
	add.w %d5,%d1
	move.w %d2,%a0
	sub.w %d4,%a0
	move.l %a0,%d2
	muls.l %d2,%d0
	add.l #8192,%d0
	lsr.l %d3,%d0
	add.w %d4,%d0
	move.w %d1,%a0
	move.l %a0,%d3
	sub.l %a5,%d3
	move.w %d0,%a0
	move.l %a0,%d2
	sub.l %a6,%d2
	muls.l %d2,%d2
	muls.l %d3,%d3
	add.l %d3,%d2
	tst.b 55(%sp)
	jeq .L2464
	cmp.l 60(%sp),%d2
	jeq .L2485
	jls .L2469
.L2464:
	tst.w 44(%sp)
	jeq .L2473
	cmp.l 50(%sp),%d2
	jeq .L2486
	jcc .L2469
.L2473:
	move.l %d2,50(%sp)
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
.L2467:
.L2469:
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2463
.L2487:
	move.l 80(%sp),%a1
	move.l 50(%sp),2(%a1)
	move.l 64(%sp),6(%a1)
	move.w 70(%sp),10(%a1)
	move.w 68(%sp),12(%a1)
.L2462:
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2485:
	cmp.l 72(%sp),%d6
	jhi .L2464
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2463
	jra .L2487
.L2486:
	cmp.l 64(%sp),%d6
	jcc .L2469
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
	jra .L2469
.L2470:
	clr.w 44(%sp)
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free:
	lea (-212,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 266(%sp),82(%sp)
	move.w 270(%sp),84(%sp)
	move.w 274(%sp),86(%sp)
	move.w 278(%sp),88(%sp)
.L2489:
	move.w 274(%sp),%d3
	move.w %d3,%a1
	move.w 266(%sp),%d5
	move.w %d5,%a2
	move.l %a2,74(%sp)
	move.l %a1,%d4
	sub.l %a2,%d4
	move.l %d4,66(%sp)
	move.w 278(%sp),%d2
	move.w %d2,%a0
	move.w 270(%sp),%d4
	move.w %d4,%a2
	move.l %a2,78(%sp)
	move.l %a0,%d0
	sub.l %a2,%d0
	move.l %d0,70(%sp)
	tst.l 66(%sp)
	jlt .L2557
	move.l 66(%sp),%d1
.L2490:
	tst.l 70(%sp)
	jlt .L2558
	move.l 70(%sp),%d0
.L2491:
	move.l %d1,%d7
	cmp.l %d1,%d0
	jls .L2492
	move.l %d0,%d7
.L2492:
	moveq #3,%d1
	cmp.l %d7,%d1
	jcs .L2493
.L2520:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2493:
	lea (128,%sp),%a4
	pea 128.w
	clr.l -(%sp)
	move.l %a4,-(%sp)
	jsr memset
	move.l #16384,144(%sp)
	move.l 272(%sp),%a0
	move.b 32(%a0),103(%sp)
	lea (12,%sp),%sp
	tst.b 91(%sp)
	jeq .L2534
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2496
	move.w %d5,%d0
.L2496:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,58(%sp)
	cmp.w %d3,%d5
	jle .L2497
	move.w %d5,%d3
.L2497:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,92(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2498
	move.w %d4,%d0
.L2498:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,100(%sp)
	cmp.w %d2,%d4
	jle .L2499
	move.w %d4,%d2
.L2499:
	move.w %d2,%a0
	addq.l #3,%a0
	move.l %a0,116(%sp)
	move.l 260(%sp),%a1
	move.l 4(%a1),%a2
	move.l (%a1),%a6
	clr.b 90(%sp)
	move.w #4,%a0
	moveq #2,%d1
	move.l %d1,96(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a3
	move.l %d7,124(%sp)
	move.l %a6,%a5
	move.l %a2,%a6
.L2500:
	addq.b #1,90(%sp)
	cmp.l %a0,%a6
	jls .L2501
	move.b (%a5,%a0.l),%d2
	clr.l %d7
	move.b %d2,%d7
	lea (2,%a0),%a2
	move.l %a2,62(%sp)
	move.l %d7,%d4
	lsl.l #2,%d4
	move.l %d4,54(%sp)
	pea -2(%a0,%d4.l)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	tst.b %d2
	jne .L2559
.L2502:
	move.l 62(%sp),%a0
	add.l 54(%sp),%a0
	move.b 91(%sp),%d4
	cmp.b 90(%sp),%d4
	jne .L2500
	move.l 124(%sp),%d7
	moveq #32,%d0
	cmp.l 96(%sp),%d0
	jcs .L2525
	moveq #1,%d1
	cmp.l 96(%sp),%d1
	jcc .L2520
.L2495:
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
.L2521:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2522:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2528
.L2494:
.L2526:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2528
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2526
.L2528:
	cmp.l %d3,%d1
	jne .L2521
	move.l 128(%sp),%d2
	clr.l %d3
	move.w 98(%sp),%d3
	lsl.l #2,%d3
	add.l %a4,%d3
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,%a3
	move.l 66(%sp),%a6
	move.l 70(%sp),%d5
	move.l 260(%sp),%d6
	move.w 82(%sp),%a4
	move.w 84(%sp),%a5
.L2523:
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jgt .L2560
.L2524:
	addq.l #4,%a2
	cmp.l %d3,%a2
	jeq .L2520
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jle .L2524
	jra .L2560
.L2558:
	move.l 78(%sp),%d0
	sub.l %a0,%d0
	jra .L2491
.L2557:
	move.l 74(%sp),%d1
	sub.l %a1,%d1
	jra .L2490
.L2534:
	moveq #2,%d0
	move.l %d0,96(%sp)
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
	jra .L2521
.L2559:
	move.w %d0,%d5
	bfextu %d0{#0:#16},%d2
	move.l 62(%sp),%d4
	sub.l %a2,%a2
.L2504:
	addq.l #1,%a2
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	move.w %d2,%d3
	bfextu %d0{#0:#16},%d2
	move.w %d5,%d6
	move.w %d0,%d5
	move.w %d2,%d0
	cmp.w %d2,%d3
	jle .L2506
	move.w %d3,%d0
.L2506:
	move.w %d0,%a0
	cmp.l 58(%sp),%a0
	jlt .L2505
	move.w %d2,%d0
	cmp.w %d2,%d3
	jge .L2507
	move.w %d3,%d0
.L2507:
	move.w %d0,%a0
	cmp.l 92(%sp),%a0
	jgt .L2505
	move.w %d5,%d0
	cmp.w %d5,%d6
	jle .L2508
	move.w %d6,%d0
.L2508:
	move.w %d0,%a0
	cmp.l 100(%sp),%a0
	jlt .L2505
	move.w %d5,%d0
	cmp.w %d5,%d6
	jge .L2509
	move.w %d6,%d0
.L2509:
	move.w %d0,%a0
	cmp.l 116(%sp),%a0
	jgt .L2505
	move.w %d3,%a0
	move.l %a0,104(%sp)
	move.w %d2,%a0
	sub.l 104(%sp),%a0
	move.l %a0,108(%sp)
	move.w %d6,%a1
	move.w %d5,%a0
	sub.l %a1,%a0
	move.l %a0,50(%sp)
	move.l 66(%sp),%d0
	muls.l 50(%sp),%d0
	move.l %d0,112(%sp)
	move.l 70(%sp),%d1
	muls.l 108(%sp),%d1
	move.l %d1,%a0
	cmp.l %d0,%d1
	jeq .L2510
	sub.l %d1,%d0
	move.l %d0,46(%sp)
	sub.l 78(%sp),%a1
	move.l %a1,120(%sp)
	move.l 104(%sp),%d0
	sub.l 74(%sp),%d0
	move.l %d0,104(%sp)
	move.l 50(%sp),%d1
	muls.l %d0,%d1
	move.l 108(%sp),%d0
	muls.l 120(%sp),%d0
	move.l %d0,108(%sp)
	tst.l 46(%sp)
	jlt .L2561
	move.l %d1,%a1
	sub.l 108(%sp),%a1
	tst.l %a1
	jlt .L2510
	cmp.l 46(%sp),%a1
	jgt .L2510
	move.l 70(%sp),%d0
	muls.l 104(%sp),%d0
	move.l 66(%sp),%d1
	muls.l 120(%sp),%d1
	sub.l %d1,%d0
.L2529:
	tst.l %d0
	jlt .L2510
	cmp.l 46(%sp),%d0
	jhi .L2510
	cmp.l #65535,46(%sp)
	jhi .L2562
.L2516:
	moveq #31,%d0
	cmp.l 96(%sp),%d0
	jcs .L2518
	move.l %a1,%d0
	moveq #14,%d1
	lsl.l %d1,%d0
	divu.l 46(%sp),%d0
	move.w 98(%sp),%a1
	move.l %d0,128(%sp,%a1.l*4)
.L2518:
	addq.l #1,96(%sp)
.L2510:
	move.w 88(%sp),-(%sp)
	clr.w -(%sp)
	move.w 90(%sp),-(%sp)
	clr.w -(%sp)
	move.w 92(%sp),-(%sp)
	clr.w -(%sp)
	move.w 94(%sp),-(%sp)
	clr.w -(%sp)
	move.w %d6,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	jsr f__RNvNtCs1svuU70v26n_9ami_rules4walk4near
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2563
.L2505:
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2504
	jra .L2502
.L2563:
	move.w 88(%sp),-(%sp)
	clr.w -(%sp)
	move.w 90(%sp),-(%sp)
	clr.w -(%sp)
	move.w 92(%sp),-(%sp)
	clr.w -(%sp)
	move.w 94(%sp),-(%sp)
	clr.w -(%sp)
	move.w %d6,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	jsr f__RNvNtCs1svuU70v26n_9ami_rules4walk5along
	lea (24,%sp),%sp
	moveq #31,%d1
	cmp.l 96(%sp),%d1
	jcs .L2515
	move.w 98(%sp),%a0
	move.l %d0,128(%sp,%a0.l*4)
.L2515:
	addq.l #1,96(%sp)
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2504
	jra .L2502
.L2560:
	add.l %d2,%d0
	move.l %d0,%d0
	jpl .L2564
	addq.l #1,%d0
.L2564:
	asr.l #1,%d0
	move.l %d5,%d1
	muls.l %d0,%d1
	add.l #8192,%d1
	moveq #14,%d4
	lsr.l %d4,%d1
	add.w %a5,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l %a6,%d1
	muls.l %d1,%d0
	add.l #8192,%d0
	lsr.l %d4,%d0
	add.w %a4,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l %d6,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2524
.L2525:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2561:
	move.l %d0,%a1
	sub.l %d1,%a1
	sub.l 112(%sp),%a0
	move.l %a0,46(%sp)
	tst.l %a1
	jlt .L2510
	cmp.l %a1,%a0
	jlt .L2510
	move.l 66(%sp),%d0
	muls.l 120(%sp),%d0
	move.l 70(%sp),%d1
	muls.l 104(%sp),%d1
	sub.l %d1,%d0
	jra .L2529
.L2562:
	move.l 46(%sp),%d1
	move.l %a1,%d0
.L2517:
	lsr.l #1,%d0
	move.l %d1,%a0
	lsr.l #1,%d1
	cmp.l #131071,%a0
	jhi .L2517
	move.l %d1,46(%sp)
	move.l %d0,%a1
	jra .L2516
.L2501:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next:
	subq.l #8,%sp
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%a0
	move.l 28(%sp),%a1
.L2566:
	move.l (%a0),(%a2)
	move.w 4(%a0),4(%a2)
	clr.w (%a0)
	move.w (%a2),%d0
	btst #0,%d0
	jne .L2565
	move.b 18(%a0),%d0
	cmp.b #-1,%d0
	jeq .L2580
	move.b 19(%a0),11(%sp)
	clr.l %d1
	move.b %d0,%d1
	cmp.b 11(%sp),%d0
	jne .L2581
	st %d0
.L2571:
	move.b %d0,18(%a0)
	lsl.l #2,%d1
	add.l 8(%a1),%d1
	move.l %d1,-(%sp)
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d1
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	move.w #1,(%a2)
.L2573:
.L2567:
.L2565:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2580:
	move.w 6(%a0),%d0
	move.l 8(%a0),%d1
	clr.w 6(%a0)
	btst #0,%d0
	jeq .L2582
	move.w #1,(%a2)
	move.l %d1,2(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2581:
	move.l %d1,%d0
	muls.l 12(%a1),%d0
	move.l %d0,12(%sp)
	clr.l %d0
	move.b 11(%sp),%d0
	add.l 16(%a1),%d0
	add.l 12(%sp),%d0
	cmp.l 4(%a1),%d0
	jcc .L2574
	move.l (%a1),%a3
	move.b (%a3,%d0.l),%d0
	move.b %d0,18(%a0)
	lsl.l #2,%d1
	add.l 8(%a1),%d1
	move.l %d1,-(%sp)
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d1
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	move.w #1,(%a2)
	jra .L2565
.L2582:
	move.l 12(%a0),(%a2)
	move.w 16(%a0),4(%a2)
	clr.w 12(%a0)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2574:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_14_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new:
	movem.l #16160,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%a1
	move.l 40(%sp),%d2
.L2584:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2591
	move.b (%a1),%d3
	add.b 1(%a1),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2591
	tst.b %d3
	jeq .L2590
	clr.b %d1
	move.w #4,%a0
.L2588:
	cmp.l %a0,%d2
	jls .L2589
	addq.b #1,%d1
	clr.l %d0
	move.b (%a1,%a0.l),%d0
	lsl.l #2,%d0
	lea 2(%a0,%d0.l),%a0
	cmp.b %d3,%d1
	jne .L2588
.L2587:
	clr.l %d6
	move.b 3(%a1),%d6
	clr.l %d5
	move.b 2(%a1),%d5
	move.l %d5,%d4
	lsl.l #2,%d4
	add.l %a0,%d4
	move.w %d5,%d1
	mulu.w %d5,%d1
	move.l %d1,%d0
	addq.l #1,%d0
	and.w #65534,%d0
	add.l %d4,%d0
	move.l %a1,(%a2)
	move.l %d2,4(%a2)
	move.b %d3,32(%a2)
	move.l %a0,8(%a2)
	move.l %d5,12(%a2)
	move.l %d4,16(%a2)
	move.l %d0,20(%a2)
	add.l %d1,%d1
	add.l %d0,%d1
	move.l %d1,24(%a2)
	move.l %d6,28(%a2)
	movem.l (%sp)+,#1276
	rts
.L2590:
	move.w #4,%a0
	clr.l %d6
	move.b 3(%a1),%d6
	clr.l %d5
	move.b 2(%a1),%d5
	move.l %d5,%d4
	lsl.l #2,%d4
	add.l %a0,%d4
	move.w %d5,%d1
	mulu.w %d5,%d1
	move.l %d1,%d0
	addq.l #1,%d0
	and.w #65534,%d0
	add.l %d4,%d0
	move.l %a1,(%a2)
	move.l %d2,4(%a2)
	move.b %d3,32(%a2)
	move.l %a0,8(%a2)
	move.l %d5,12(%a2)
	move.l %d4,16(%a2)
	move.l %d0,20(%a2)
	add.l %d1,%d1
	add.l %d0,%d1
	move.l %d1,24(%a2)
	move.l %d6,28(%a2)
	movem.l (%sp)+,#1276
	rts
.L2591:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2589:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor:
	movem.l #15872,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a0
	move.l 32(%sp),%d1
.L2595:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2601
	clr.l %d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	clr.l %d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2598
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2598
	add.l %d0,%a0
	clr.l %d5
	move.b (%a0),%d5
	lsl.l #8,%d5
	or.b 1(%a0),%d5
	clr.l %d4
	move.b 2(%a0),%d4
	lsl.l #8,%d4
	or.b 3(%a0),%d4
	clr.l %d0
	move.b 4(%a0),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 5(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 7(%a0),%d0
	clr.l %d3
	move.b 8(%a0),%d3
	lsl.l #8,%d3
	or.b 9(%a0),%d3
	move.b 10(%a0),%d6
	clr.l %d2
	move.b 12(%a0),%d2
	lsl.l #8,%d2
	or.b 13(%a0),%d2
	clr.l %d1
	move.b 14(%a0),%d1
	lsl.l #8,%d1
	or.b 15(%a0),%d1
	move.w %d5,4(%a1)
	move.w %d4,6(%a1)
	move.l %d0,(%a1)
	move.w %d3,12(%a1)
	move.b %d6,14(%a1)
	move.w %d2,8(%a1)
	move.w %d1,10(%a1)
	movem.l (%sp)+,#124
	rts
.L2601:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2598:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
	move.w 18(%a5),%d0
.L2603:
	bfextu %d0{#16:#8},%d1
	move.l %d1,%a0
	clr.l %d1
	move.b %d0,%d1
	bftst %d0{#16:#8}
	jeq .L2604
	move.w %a0,%d0
	cmp.b #2,%d0
	jeq .L2605
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item
	lea (12,%sp),%sp
	move.w %d0,%d1
	move.w #-1,%a0
.L2607:
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
.L2605:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.w -34(%a5),%d1
	move.b -30(%a5),%d0
	move.w %d0,%a0
	lea (16,%sp),%sp
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
.L2604:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -8(%a5),%d1
	move.b -3(%a5),%d0
	move.w %d0,%a0
	lea (16,%sp),%sp
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a2
	move.l 16(%sp),%a0
	move.l 20(%sp),%a1
.L2612:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2620
	clr.l %d0
	move.b 28(%a0),%d0
	lsl.l #8,%d0
	or.b 29(%a0),%d0
	clr.l %d2
	move.b 27(%sp),%d2
	move.l %d2,%d1
	add.l %d1,%d1
	add.l %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L2615
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2615
	clr.l %d1
	move.b 4(%a0,%d0.l),%d1
	lsl.l #8,%d1
	or.b 5(%a0,%d0.l),%d1
	move.l %d1,%d0
	clr.l %d1
	move.b 31(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L2617
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2617
	add.l %d0,%a0
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.l %d0,%a1
	clr.l %d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	move.b 6(%a0),%d2
	move.w %a1,(%a2)
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	move.b %d2,6(%a2)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2620:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2617:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_18
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2615:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room:
	movem.l #15872,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a0
	move.l 32(%sp),%d1
.L2622:
	moveq #25,%d0
	cmp.l %d1,%d0
	jcc .L2628
	clr.l %d0
	move.b 24(%a0),%d0
	lsl.l #8,%d0
	or.b 25(%a0),%d0
	clr.l %d3
	move.b 39(%sp),%d3
	move.l %d3,%d2
	lsl.l #3,%d2
	sub.l %d3,%d2
	add.l %d2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2625
	sub.l %d0,%d1
	moveq #13,%d2
	cmp.l %d1,%d2
	jcc .L2625
	add.l %d0,%a0
	clr.l %d6
	move.b (%a0),%d6
	lsl.l #8,%d6
	or.b 1(%a0),%d6
	clr.l %d5
	move.b 2(%a0),%d5
	lsl.l #8,%d5
	or.b 3(%a0),%d5
	clr.l %d4
	move.b 4(%a0),%d4
	lsl.l #8,%d4
	or.b 5(%a0),%d4
	clr.l %d3
	move.b 6(%a0),%d3
	lsl.l #8,%d3
	or.b 7(%a0),%d3
	clr.l %d2
	move.b 8(%a0),%d2
	lsl.l #8,%d2
	or.b 9(%a0),%d2
	clr.l %d1
	move.b 10(%a0),%d1
	lsl.l #8,%d1
	or.b 11(%a0),%d1
	clr.l %d0
	move.b 12(%a0),%d0
	lsl.l #8,%d0
	or.b 13(%a0),%d0
	move.w %d6,(%a1)
	move.w %d5,2(%a1)
	move.w %d4,4(%a1)
	move.w %d3,6(%a1)
	move.w %d2,8(%a1)
	move.w %d1,10(%a1)
	move.w %d0,12(%a1)
	movem.l (%sp)+,#124
	rts
.L2628:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2625:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at:
	link.w %a5,#-20
	movem.l #14384,-(%sp)
	move.l 12(%a5),%d2
	move.l 20(%a5),%a2
.L2630:
	clr.l %d0
	move.b 19(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w -4(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %d2,%d0
	jcc .L2631
	move.l 8(%a5),%a3
	move.b (%a3,%d0.l),%d4
	jeq .L2649
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a1
	sub.l %d0,%a1
	add.l 8(%a5),%d0
	move.l %d0,-18(%a5)
	clr.l %d2
	sub.l %a0,%a0
	move.w %a2,%a2
.L2636:
	cmp.l %a1,%d2
	jcc .L2635
	moveq #1,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2635
	move.l -18(%a5),%a3
	clr.w %d1
	move.b (%a3,%d0.l),%d1
	clr.w %d0
	move.b (%a3,%d2.l),%d0
	lsl.w #8,%d0
	or.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	moveq #2,%d3
	or.l %d2,%d3
	cmp.l %a1,%d3
	jcc .L2635
	moveq #3,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2635
	cmp.l %d1,%a2
	jle .L2638
	addq.l #1,%a0
	addq.l #4,%d2
	cmp.l %d4,%a0
	jne .L2636
	lsl.l #2,%d4
	subq.l #2,%d4
	cmp.l %a1,%d4
	jcc .L2635
	moveq #1,%d1
	or.l %d4,%d1
	cmp.l %a1,%d1
	jcc .L2635
	move.l -18(%a5),%a0
	clr.w %d0
	move.b (%a0,%d4.l),%d0
	lsl.w #8,%d0
	move.b (%a0,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2629:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2649:
	move.l #256,%d0
.L2632:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2638:
	move.l -18(%a5),%a3
	move.b (%a3,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a3,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l %a0
	jeq .L2629
	move.l %d2,%d3
	subq.l #4,%d3
	cmp.l %a1,%d3
	jcc .L2635
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a1,%d4
	jcc .L2635
	move.l -18(%a5),%a3
	move.b (%a3,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a3,%d4.l),%d4
	and.w #255,%d4
	or.w %d4,%d3
	ext.l %d3
	lsl.l #4,%d3
	subq.l #2,%d2
	cmp.l %a1,%d2
	jcc .L2635
	moveq #1,%d4
	or.l %d2,%d4
	cmp.l %a1,%d4
	jcc .L2635
	cmp.l %d1,%d3
	jge .L2629
	move.b (%a3,%d2.l),%d2
	and.w #255,%d2
	lsl.w #8,%d2
	move.b (%a3,%d4.l),%d4
	and.w #255,%d4
	or.w %d4,%d2
	move.w %d2,%a0
	sub.l %a0,%d0
	sub.l %d3,%a2
	move.l %a2,%d2
	muls.l %d2,%d0
	sub.l %d3,%d1
	divs.l %d1,%d0
	add.l %a0,%d0
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2635:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2631:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_17
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers:
	link.w %a5,#-44
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-44(%a5)
	move.b 15(%a5),%d1
	move.w 18(%a5),-32(%a5)
	move.w 22(%a5),-28(%a5)
.L2651:
	cmp.b #7,%d1
	jhi .L2662
	clr.l %d0
	move.b %d1,%d0
	move.l %d0,%a0
	lsl.l #3,%d0
	add.l %a0,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a2
	lea 16(%a2,%d0.l),%a2
	move.l %a2,-36(%a5)
	move.b 70(%a2),-23(%a5)
	move.b -23(%a5),%d2
	move.l 8(%a5),%a2
	cmp.b 2246(%a2),%d2
	jeq .L2668
.L2662:
	clr.w %d1
.L2652:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2668:
	move.l 2324(%a2),-22(%a5)
	move.l 2328(%a2),-40(%a5)
	move.l %a0,-(%sp)
	move.l -40(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -36(%a5),%a2
	move.w 62(%a2),-18(%a5)
	move.w -18(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -40(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	clr.l %d1
	move.b -3(%a5),%d1
	muls.l %d0,%d1
	lea (32,%sp),%sp
	tst.l %d1
	jlt .L2669
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jlt .L2670
.L2654:
	asr.l #4,%d0
	move.l %d0,-40(%a5)
	move.l -36(%a5),%a2
	move.w 60(%a2),%a2
	move.l %a2,-36(%a5)
	move.w -18(%a5),%a0
	move.w -32(%a5),%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L2655
	tst.w -32(%a5)
	jlt .L2663
	cmp.w #-2047,-28(%a5)
	jge .L2657
	move.l #-32768,%d0
	sub.l %a0,%d0
	move.l %d0,-28(%a5)
	move.l #32767,%d1
	sub.l %a2,%d1
	move.l #-32768,%d0
.L2658:
	add.l %d1,%d1
	cmp.l %a1,%d1
	jgt .L2665
	sub.l %d0,%a0
	cmp.l -40(%a5),%a0
	sle %d1
	neg.b %d1
	tst.l -28(%a5)
	sle %d0
	neg.b %d0
	and.b %d0,%d1
	and.w #255,%d1
	move.l %a1,%d2
	asr.l #4,%d2
	move.l -40(%a5),%d0
	asr.l #4,%d0
	muls.l %d0,%d2
	move.l %d2,%a1
.L2672:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2655:
	move.w -32(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-32(%a5)
.L2656:
	cmp.w #-2047,-28(%a5)
	jlt .L2664
.L2671:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
.L2659:
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l -32(%a5),%d1
	sub.l -36(%a5),%d1
	jpl .L2658
	move.l -36(%a5),%d1
	sub.l -32(%a5),%d1
	jra .L2658
.L2670:
	moveq #15,%d1
	add.l %d1,%d0
	jra .L2654
.L2669:
	moveq #15,%d2
	add.l %d2,%d1
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jge .L2654
	jra .L2670
.L2664:
	move.l #-32768,%d0
	jra .L2659
.L2663:
	move.l #-32768,-32(%a5)
	cmp.w #-2047,-28(%a5)
	jlt .L2664
	jra .L2671
.L2665:
	clr.w %d1
	move.l %a1,%d2
	asr.l #4,%d2
	move.l -40(%a5),%d0
	asr.l #4,%d0
	muls.l %d0,%d2
	move.l %d2,%a1
	jra .L2672
.L2657:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l #32767,%d1
	sub.l -36(%a5),%d1
	jra .L2658
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene:
	link.w %a5,#-52
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2674:
	move.b 2246(%a4),%d3
	move.b 2245(%a4),%d0
	move.b 2244(%a4),-41(%a5)
	move.b %d3,186(%a3)
	move.b %d0,187(%a3)
	move.b -41(%a5),185(%a3)
	move.l 2324(%a4),%d7
	move.l 2328(%a4),%a6
	clr.b %d2
	move.w #16,%a2
	clr.b %d6
	lea (62,%a4),%a0
	move.l %a0,-40(%a5)
	clr.l %d4
	move.b %d3,%d4
	move.l %a4,-36(%a5)
	move.l %d4,%a4
.L2675:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2741
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2680:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2718
	cmp.b #-1,%d0
	jeq .L2718
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2744
.L2678:
.L2718:
.L2679:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2680
.L2741:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2745
.L2681:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2746
	tst.b %d1
	jeq .L2692
	lea (1744,%a4),%a0
	and.l #255,%d1
	add.l %a0,%d1
	clr.b %d0
.L2690:
	addq.l #1,%a0
	cmp.b #31,%d0
	jhi .L2691
	and.l #255,%d0
	move.b -1(%a0),188(%a3,%d0.l)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2691:
	cmp.l %d1,%a0
	jne .L2690
.L2692:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2747
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2693:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2694:
	cmp.l %a0,%a1
	jeq .L2748
.L2698:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2749
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2698
.L2748:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2750
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2751
	tst.b %d3
	jne .L2752
.L2703:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2717
	move.w 2234(%a4),%d2
	asr.w #4,%d2
	move.w 2236(%a4),%d1
	asr.w #4,%d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -92(%a5),#23804
	unlk %a5
	rts
.L2749:
	and.l #255,%d2
	clr.l %d0
	move.b 12(%a0),%d0
	lsl.l #8,%d0
	clr.l %d1
	move.w 8(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d0
	or.b 13(%a0),%d0
	move.l %d0,136(%a3,%d2.l*4)
	move.b 148(%a3),%d2
	addq.b #1,%d2
	move.b %d2,148(%a3)
	lea (16,%a0),%a0
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
	jra .L2694
.L2717:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -92(%a5),#23804
	unlk %a5
	rts
.L2750:
	move.b -41(%a5),%d0
	btst #0,%d0
	jeq .L2753
.L2715:
	move.b #1,-41(%a5)
	jra .L2703
.L2745:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2681
	clr.l %d2
	move.b -2(%a5),%d2
	and.l #255,%d1
	add.l %d2,%d1
	lea 72(%a3,%d2.l),%a1
	lea 608(%a4,%d2.l),%a0
	moveq #64,%d0
	cmp.l %d2,%d0
	jhi .L2754
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
.L2685:
	cmp.l %a0,%a2
	jeq .L2755
	move.b (%a0),%d0
	addq.l #1,%a0
	btst #0,%d0
	jeq .L2756
	st %d0
.L2696:
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2685
	jra .L2681
.L2744:
	move.l -48(%a5),%a0
	move.b 9(%a0),-31(%a5)
	clr.w %d1
	bfins %d4,%d1{#16:#8}
	move.b 10(%a0),%d1
	move.w 2(%a0),-50(%a5)
	move.l 4(%a0),%a1
	addq.w #8,%d5
	asr.w #4,%d5
	move.w -2(%a0),%d4
	addq.w #8,%d4
	asr.w #4,%d4
	cmp.b #3,-31(%a5)
	jhi .L2757
	and.l #255,%d6
	lsl.l #4,%d6
	move.l %a1,6(%a3,%d6.l)
	move.w %d4,10(%a3,%d6.l)
	move.w %d5,12(%a3,%d6.l)
	move.w %d0,14(%a3,%d6.l)
	move.w -50(%a5),16(%a3,%d6.l)
	move.w %d1,18(%a3,%d6.l)
	move.b -31(%a5),20(%a3,%d6.l)
	move.b 70(%a3),%d6
	addq.b #1,%d6
	jra .L2675
.L2753:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2708:
	tst.l (%a2)
	jne .L2758
.L2709:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2708
.L2759:
	clr.b -41(%a5)
	jra .L2703
.L2758:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2715
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2708
	jra .L2759
.L2752:
	lea (2196,%a4),%a2
	clr.l %d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2706:
	addq.l #1,%a2
	clr.l %d0
	move.b -1(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	cmp.b #15,%d2
	jhi .L2707
	and.l #255,%d2
	move.w -30(%a5),150(%a3,%d2.l*2)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2707:
	cmp.l %a2,%d3
	jne .L2706
	jra .L2703
.L2756:
	move.b 1071(%a0),%d0
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2685
	jra .L2681
.L2757:
	clr.b -31(%a5)
	and.l #255,%d6
	lsl.l #4,%d6
	move.l %a1,6(%a3,%d6.l)
	move.w %d4,10(%a3,%d6.l)
	move.w %d5,12(%a3,%d6.l)
	move.w %d0,14(%a3,%d6.l)
	move.w -50(%a5),16(%a3,%d6.l)
	move.w %d1,18(%a3,%d6.l)
	move.b -31(%a5),20(%a3,%d6.l)
	move.b 70(%a3),%d6
	addq.b #1,%d6
	jra .L2675
.L2754:
	moveq #64,%d2
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
	jra .L2685
.L2746:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2755:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2751:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2747:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find:
	link.w %a5,#-20
	move.l %d2,-(%sp)
	move.l 8(%a5),-18(%a5)
	move.w 14(%a5),%d2
.L2761:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2762
	cmp.w #2,%d0
	jeq .L2763
	tst.w %d0
	jne .L2764
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2778
.L2764:
	clr.b %d0
.L2771:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2763:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2764
	cmp.b #-1,%d0
	jeq .L2764
	and.l #7,%d2
	move.l %d2,%d1
	lsl.l #3,%d1
	add.l %d2,%d1
	lsl.l #2,%d1
	add.l %d2,%d1
	add.l %d1,%d1
	move.l -18(%a5),%a0
	cmp.b 86(%a0,%d1.l),%d0
	seq %d0
	neg.b %d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2762:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
.L2778:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -18(%a5),%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -2(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d2,%d0
	jhi .L2764
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2764
	clr.l %d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2779
	move.l -18(%a5),%a0
	move.b 608(%a0,%d0.l),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2779:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2781:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2782
	tst.b %d0
	jne .L2977
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2787
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2784:
	move.w %a1,%d0
	add.w #-299,%d0
	cmp.w #19,%d0
	sls %d1
	neg.b %d1
	move.b %d1,-118(%a5)
	move.w -84(%a5),%a0
	lea (-196,%a0),%a0
	moveq #28,%d2
	cmp.w %a0,%d2
	scc %d1
	neg.b %d1
	cmp.w #19,%d0
	jhi .L2879
.L2979:
	tst.b %d1
	jeq .L2879
	move.l #67174399,%d0
.L2780:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2782:
	cmp.w #179,-84(%a5)
	jgt .L2876
	tst.b %d0
	jne .L2876
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2787
	tst.b -118(%a5)
	jne .L2876
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2876
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2978
	move.w #-1,-100(%a5)
.L2818:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2841
	btst #0,502(%a2)
	jeq .L2974
.L2841:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l -110(%a5),%a2
	clr.l %d0
	move.b 2245(%a2),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	lea (-72,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	btst #0,-71(%a5)
	jeq .L2974
	move.w -100(%a5),%d2
	bfextu %d2{#16:#8},%d0
	bftst %d2{#16:#8}
	jeq .L2843
	cmp.b #2,%d0
	jhi .L2844
	clr.l %d0
	move.w %d2,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2977:
	move.b #1,-116(%a5)
	move.w %a1,%d0
	add.w #-299,%d0
	cmp.w #19,%d0
	sls %d1
	neg.b %d1
	move.b %d1,-118(%a5)
	move.w -84(%a5),%a0
	lea (-196,%a0),%a0
	moveq #28,%d2
	cmp.w %a0,%d2
	scc %d1
	neg.b %d1
	cmp.w #19,%d0
	jls .L2979
.L2879:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2880
	tst.b %d0
	jeq .L2880
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2876:
	moveq #0,%d0
	not.w %d0
.L2785:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2880:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2881
	tst.b %d0
	jeq .L2881
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2881:
	tst.b -116(%a5)
	jeq .L2792
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2876
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2853
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2980
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2792:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2794
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2981
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2978:
	move.l 2324(%a2),-114(%a5)
	move.l 2328(%a2),-106(%a5)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -106(%a5),-(%sp)
	move.l -114(%a5),-(%sp)
	pea -66(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -54(%a5),%d1
	move.b %d1,%d2
	add.b -53(%a5),%d2
	move.b %d2,-98(%a5)
	lea (16,%sp),%sp
	cmp.b %d1,%d2
	jls .L2878
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%a1
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2820
	moveq #64,%d1
.L2820:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (608,%a2),%a2
	move.l %a2,-92(%a5)
.L2821:
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
.L2822:
	cmp.l -88(%a5),%d0
	jeq .L2982
	move.l %d0,%d1
	addq.l #1,%d1
	btst #0,(%a0)
	jeq .L2983
	addq.l #1,%a0
	cmp.l %a1,%d1
	jeq .L2819
	move.l %d1,%d0
	jra .L2822
.L2843:
	move.l -70(%a5),-114(%a5)
	move.w -100(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -110(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -52(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -38(%a5),%d0
	muls.w -36(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -114(%a5),%d0
	jge .L2844
.L2974:
	clr.l %d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2878:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2819:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2826
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2818
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2828:
.L2829:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2830
	cmp.b -118(%a5),%d0
	jne .L2829
	jra .L2818
.L2794:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2798
	tst.b %d0
	jeq .L2798
	clr.l %d1
.L2796:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	clr.l %d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2787
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2845
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2983:
	move.l %d1,-122(%a5)
	moveq #0,%d2
	not.b %d2
	and.l %d0,%d2
	move.l %d2,-88(%a5)
	move.l %d2,-(%sp)
	move.l -106(%a5),-(%sp)
	move.l -114(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -12(%a5),%d1
	move.w -16(%a5),%d0
	move.w %d1,%a0
	add.w %d0,%a0
	lea (16,%sp),%sp
	move.w -96(%a5),%d2
	cmp.w %a0,%d2
	jge .L2837
	cmp.w %d2,%d0
	jgt .L2837
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2837
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2837
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2837
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2837:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2839
	move.b -119(%a5),%d0
.L2839:
	and.l #255,%d0
	move.l %d0,%a1
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2840
	moveq #64,%d1
.L2840:
	cmp.l -122(%a5),%a1
	jeq .L2819
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
	jra .L2822
.L2830:
	cmp.b #7,-116(%a5)
	jhi .L2831
	clr.l %d0
	move.b -116(%a5),%d0
	move.l %d0,%a0
	lsl.l #3,%d0
	add.l %a0,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	move.l -110(%a5),%a2
	move.w 78(%a2,%d0.l),-98(%a5)
	move.w -94(%a5),%d2
	cmp.w -98(%a5),%d2
	jle .L2984
.L2835:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2836
	move.b -118(%a5),%d0
.L2836:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2829
	jra .L2818
.L2984:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a0,-(%sp)
	move.l -110(%a5),-(%sp)
	lea (-78,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	tst.w -78(%a5)
	jeq .L2835
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2835
.L2844:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2981:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2985
	moveq #24,%d0
	lsl.l %d0,%d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2986:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2853:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2798:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2882
	tst.b %d0
	jeq .L2882
	moveq #1,%d1
	jra .L2796
.L2845:
	move.l #256,%d0
	move.l 8(%a5),%a2
	or.b 188(%a2,%a0.l),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2985:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2780
	moveq #24,%d2
	lsl.l %d2,%d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2986
.L2980:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2856
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2857
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2858
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2859
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2882:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2883
	tst.b %d0
	jeq .L2883
	moveq #2,%d1
	jra .L2796
.L2856:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2883:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2884
	tst.b %d0
	jeq .L2884
	moveq #3,%d1
	jra .L2796
.L2857:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2884:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2885
	tst.b %d0
	jeq .L2885
	moveq #4,%d1
	jra .L2796
.L2858:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2885:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2886
	tst.b %d0
	jeq .L2886
	moveq #5,%d1
	jra .L2796
.L2859:
	move.l #393215,%d0
.L2788:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2886:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2887
	tst.b %d0
	jeq .L2887
	moveq #6,%d1
	jra .L2796
.L2887:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2888
	tst.b %d0
	jeq .L2888
	moveq #7,%d1
	jra .L2796
.L2888:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2889
	tst.b %d0
	jeq .L2889
	moveq #8,%d1
	jra .L2796
.L2889:
	tst.b -106(%a5)
	jeq .L2890
	tst.b %d0
	jeq .L2890
	moveq #9,%d1
	jra .L2796
.L2890:
	tst.b -118(%a5)
	jeq .L2891
	tst.b %d0
	jeq .L2891
	moveq #10,%d1
	jra .L2796
.L2891:
	tst.b -116(%a5)
	jeq .L2892
	tst.b %d0
	jeq .L2892
	moveq #11,%d1
	jra .L2796
.L2892:
	tst.b -114(%a5)
	jeq .L2893
	tst.b %d0
	jeq .L2893
	moveq #12,%d1
	jra .L2796
.L2893:
	tst.b -102(%a5)
	jeq .L2894
	tst.b %d0
	jeq .L2894
	moveq #13,%d1
	jra .L2796
.L2894:
	tst.b -96(%a5)
	jeq .L2895
	tst.b %d0
	jeq .L2895
	moveq #14,%d1
	jra .L2796
.L2895:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2896
	tst.b %d0
	jeq .L2896
	moveq #15,%d1
	jra .L2796
.L2896:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2826:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2982:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2831:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2787:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d3
.L2988:
	tst.l 68(%sp)
	jeq .L2987
	move.l 2240(%a1),%d2
	move.l 68(%sp),%d4
	add.l %a0,%d4
	move.l %d2,%d0
.L2996:
	addq.l #1,%a0
	cmp.l #1999,%d0
	jhi .L2997
	move.b -1(%a0),%d1
	cmp.b #32,%d1
	jcc .L2998
	moveq #32,%d1
.L2998:
	move.b %d1,(%a1,%d0.l)
	move.l 2240(%a1),%d0
	addq.l #1,%d0
	move.l %d0,2240(%a1)
.L2997:
	cmp.l %d4,%a0
	jne .L2996
	cmp.l %d0,%d2
	jcc .L2987
	move.l 2244(%a1),%a0
	moveq #39,%d1
	cmp.l %a0,%d1
	jcs .L2987
	move.l 60(%sp),%d4
	subq.l #4,%d4
	cmp.l #2000,%d0
	jhi .L3000
	move.l %d0,%d6
	sub.l %d2,%d6
	lea (%a1,%d2.l),%a3
	moveq #1,%d1
	cmp.l 60(%sp),%d1
	jcc .L2992
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d1
	cmp.l 60(%sp),%d1
	jcc .L2993
	cmp.l %d4,%d7
	jhi .L3001
.L2995:
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %d4,%d1
	jhi .L3001
	tst.b %d5
	jne .L3002
	tst.l %d6
	jne .L3026
.L3015:
	moveq #1,%d6
.L3003:
	move.l %d6,%d1
	add.l %d2,%d1
	move.w %a0,%a0
	move.l %a0,%d0
	add.l %d0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	move.w %d2,2000(%a1,%d0.l)
	move.w %d1,2002(%a1,%d0.l)
	move.b %d3,2004(%a1,%d0.l)
	move.l 2244(%a1),%a0
	addq.l #1,%a0
	move.l %a0,2244(%a1)
	move.l 2240(%a1),%d0
	cmp.l %d1,%d0
	jls .L2987
	moveq #39,%d2
	cmp.l %a0,%d2
	jcs .L2987
.L2999:
	cmp.l #2000,%d0
	jhi .L3000
	move.l %d0,%d6
	sub.l %d1,%d6
	lea (%a1,%d1.l),%a3
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	cmp.l %d4,%d7
	jhi .L3001
	move.l %d1,%d2
	jra .L2995
.L2987:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3002:
	tst.l %d6
	jeq .L3015
	add.l %a1,%d0
	move.l %d0,40(%sp)
	clr.l %d1
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3006:
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jhi .L3007
.L3028:
	lea (4,%a2),%a5
.L3008:
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jhi .L3027
.L3009:
	addq.l #1,%a3
	addq.l #1,%a4
	cmp.l 40(%sp),%a3
	jeq .L3003
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jls .L3028
.L3007:
	and.l #255,%d0
	lea 4(%a2,%d0.l),%a5
	cmp.b #32,%d7
	jne .L3008
	move.l %a4,44(%sp)
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jls .L3009
.L3027:
	tst.l 44(%sp)
	jne .L3010
	move.l %a4,44(%sp)
.L3010:
	move.l 44(%sp),%d6
	jne .L3003
	moveq #1,%d6
	jra .L3003
.L3000:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3026:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3001:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2993:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2992:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCs9lI9VqnuHls_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCs9lI9VqnuHls_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, @function
f__RINvNtCs9lI9VqnuHls_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 31(%sp),18(%sp)
	move.b 35(%sp),19(%sp)
.L3030:
	clr.l %d0
	move.b 27(%sp),%d0
	move.w .L3033(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3033:
	.word .L3029-.L3033
	.word .L3039-.L3033
	.word .L3038-.L3033
	.word .L3037-.L3033
	.word .L3036-.L3033
	.word .L3035-.L3033
	.word .L3029-.L3033
	.word .L3034-.L3033
	.word .L3029-.L3033
.L3032:
.L3029:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3035:
	pea 201.w
	pea 45.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_29_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_30_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_31_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_32_llvm_4213846149566464127,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
.L3034:
	pea 200.w
	pea 11.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_33_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_14_llvm_4213846149566464127,36(%sp)
.L3051:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
.L3039:
	pea 255.w
	pea 29.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_8_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 255.w
	pea 37.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_9_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	tst.b 18(%sp)
	jeq .L3050
	pea 203.w
	pea 20.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_11_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_12_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3043:
	pea 206.w
	pea 11.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3052:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_14_llvm_4213846149566464127,36(%sp)
	jra .L3051
.L3038:
	pea 201.w
	pea 16.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_15_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_16_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_17_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3044
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_19_llvm_4213846149566464127,%d0
	moveq #8,%d1
	pea 204.w
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 206.w
	pea 11.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_12_llvm_4213846149566464127,36(%sp)
.L3053:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
.L3037:
	pea 255.w
	pea 39.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_20_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_21_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_22_llvm_4213846149566464127,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
.L3036:
	pea 201.w
	pea 43.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_23_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_24_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_25_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_26_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_27_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_28_llvm_4213846149566464127,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add
.L3050:
	pea 200.w
	pea 5.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_10_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3052
.L3044:
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_18_llvm_4213846149566464127,%d0
	moveq #9,%d1
	pea 204.w
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 206.w
	pea 11.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_12_llvm_4213846149566464127,36(%sp)
	jra .L3053
	.size	f__RINvNtCs9lI9VqnuHls_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, .-f__RINvNtCs9lI9VqnuHls_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open:
	link.w %a5,#-524
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3055:
	move.l 8(%a5),%a0
	move.b %d2,838(%a0)
	clr.b 500(%a0)
	clr.b 502(%a0)
	clr.l 524(%a0)
	clr.l 818(%a0)
	move.l 574(%a0),-508(%a5)
	move.l -508(%a5),%a1
	clr.l 2240(%a1)
	clr.l 2244(%a1)
	clr.l 2248(%a1)
	clr.b 632(%a0)
	tst.b %d2
	jne .L3170
.L3057:
	movem.l -564(%a5),#23804
	unlk %a5
	rts
.L3170:
	move.l 538(%a0),-504(%a5)
	move.l -504(%a5),%a0
	addq.l #4,%a0
	move.l %a0,-500(%a5)
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	move.l 8(%a5),%a0
	move.b 837(%a0),%d0
	and.b #1,%d0
	moveq #1,%d1
	and.l %d0,%d1
	move.l %d1,-(%sp)
	move.b 835(%a0),%d0
	and.b #1,%d0
	moveq #1,%d3
	and.l %d0,%d3
	move.l %d3,-(%sp)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	jsr f__RINvNtCs9lI9VqnuHls_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3058
	cmp.b #8,%d2
	jne .L3057
	pea 255.w
	pea 18.w
	pea g_anon_9b40528489e330c6f08ccad11f1a3776_21
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	lea (24,%sp),%sp
	moveq #2,%d0
	move.l -504(%a5),%a0
	cmp.l 40(%a0),%d0
	jcc .L3059
	move.l 36(%a0),%a0
	move.b 2(%a0),%d5
	jeq .L3057
	and.l #255,%d5
	clr.l %d3
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,%a3
	move.l -504(%a5),%a4
.L3062:
	move.l %d3,-(%sp)
	addq.l #1,%d3
	pea 36(%a4)
	jsr (%a3)
	addq.l #8,%sp
	move.b %d3,%d2
	add.b #-77,%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	lea (24,%sp),%sp
	cmp.l %d5,%d3
	jeq .L3057
	move.l %d3,-(%sp)
	addq.l #1,%d3
	pea 36(%a4)
	jsr (%a3)
	addq.l #8,%sp
	move.b %d3,%d2
	add.b #-77,%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	lea (24,%sp),%sp
	cmp.l %d5,%d3
	jne .L3062
	jra .L3057
.L3058:
	lea g__RNvNtCs9lI9VqnuHls_8ami_game5check5RIGHT,%a4
	sub.l %a3,%a3
	clr.l -496(%a5)
.L3063:
	move.l %a3,%d1
	lsr.l #1,%d1
	mulu.l #2454267027,%d0:%d1
	bfexts %d0{#14:#16},%d0
	lea g__RNvNtCs9lI9VqnuHls_8ami_game5check5ASKED(%d0.l*4),%a0
	move.l (%a0),%d2
	move.w %a3,%d1
	clr.w %d0
	move.b %d1,%d0
	move.w %d0,%d1
	lsr.w #1,%d1
	mulu.w #18725,%d1
	bfextu %d1{#0:#15},%d1
	move.w %d1,%d3
	lsl.w #3,%d3
	sub.w %d1,%d3
	lsl.w #1,%d3
	sub.w %d3,%d0
	and.l #255,%d0
	lea g__RNvNtCs9lI9VqnuHls_8ami_game5check5ASKED(%d0.l*4),%a0
	move.l (%a0),%d3
	tst.l %d3
	jeq .L3132
	move.l %d2,%d5
	divul.l %d3,%d1:%d5
	move.l %d5,%d0
	lsl.l #5,%d0
	sub.l %d5,%d0
	add.l %d0,%d1
	move.l %d1,%d0
	lsl.l #5,%d0
	sub.l %d1,%d0
	cmp.l #-2147483648,%d2
	jne .L3065
	moveq #-1,%d4
	cmp.l %d3,%d4
	jne .L3065
	move.l %d0,%d1
	add.l %d2,%d1
	lsl.l #5,%d0
	move.l %d0,%d5
	sub.l %d1,%d5
	moveq #1,%d7
	move.l %d7,-524(%a5)
	clr.l -520(%a5)
.L3066:
	bfffo %d2{#0:#0},%d0
	lsl.l #8,%d0
	move.l %d0,-480(%a5)
	move.l %d2,%d1
	lsr.l #1,%d1
	and.l #1431655765,%d1
	move.l %d2,%d0
	sub.l %d1,%d0
	move.l %d0,%d1
	and.l #858993459,%d1
	lsr.l #2,%d0
	and.l #858993459,%d0
	add.l %d1,%d0
	move.l %d0,%d1
	lsr.l #4,%d1
	add.l %d0,%d1
	move.l %d1,-476(%a5)
	moveq #31,%d0
	and.l %d3,%d0
	move.l %d0,%a2
	move.l %d2,-512(%a5)
	clr.l -516(%a5)
	move.l %d3,-484(%a5)
	clr.l -488(%a5)
	move.l %d2,%d1
	moveq #20,%d4
	lsl.l %d4,%d1
	or.l %d3,%d1
	moveq #1,%d0
	or.l %d3,%d0
	move.l %d0,%a0
	move.l %d2,%d0
	moveq #12,%d4
	lsr.l %d4,%d0
	move.l %a0,%d4
	muls.l %d4,%d0
	add.l %d1,%d0
	move.l %a0,%d7
	mulu.l %d1,%d6:%d7
	add.l %d0,%d6
	move.l (%a4),-492(%a5)
	move.l -516(%a5),%d0
	move.l -512(%a5),%d1
	clr.l %d4
	addq.l #5,%d1
	addx.l %d4,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __udivdi3
	lea (16,%sp),%sp
	move.l %d1,%a6
	moveq #63,%d0
	and.l %d2,%d0
	move.l %d0,%a0
	moveq #-32,%d0
	add.l %a0,%d0
	jmi .L3071
.L3178:
	move.l %d6,%d1
	lsr.l %d0,%d1
	move.l %a6,%d0
	eor.l %d1,%d0
	move.l %d0,%a6
	move.l -488(%a5),%d0
	move.l -484(%a5),%d1
	clr.l %d4
	add.l #9,%d1
	addx.l %d4,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.l %a6,%d0
	eor.l %d0,%d1
	muls.l %d3,%d3:%d2
	moveq #-32,%d0
	add.l %a2,%d0
	jmi .L3073
.L3179:
	move.l %d3,%d2
	asr.l %d0,%d2
	move.l %d1,%d0
	eor.l %d2,%d0
	eor.l %d5,%d0
	move.l -476(%a5),%d2
	and.l #252645135,%d2
	move.l %d2,%d1
	lsl.l #8,%d1
	add.l %d2,%d1
	move.l %d1,%d2
	swap %d2
	clr.w %d2
	add.l %d2,%d1
	moveq #24,%d2
	lsr.l %d2,%d1
	swap %d1
	clr.w %d1
	move.l -520(%a5),%d2
	or.l -480(%a5),%d2
	or.l %d2,%d1
	eor.l %d1,%d0
	move.l %a2,%d3
	rol.l %d3,%d0
	move.l -492(%a5),%d1
	move.l -524(%a5),%d4
	eor.l %d4,%d1
	eor.l %d1,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	sne %d0
	extb.l %d0
	sub.l %d0,-496(%a5)
	addq.l #1,%a3
	addq.l #4,%a4
	cmp.w #196,%a3
	jne .L3063
.L3180:
	clr.l %d3
	clr.l %d5
	lea (-160,%a5),%a3
	lea memset,%a6
	lea (-160,%a5),%a0
	move.l %a0,-520(%a5)
.L3075:
	clr.l -248(%a5)
	moveq #80,%d2
	move.l %d2,-244(%a5)
	moveq #1,%d4
	move.l %d4,-240(%a5)
	moveq #80,%d6
	move.l %d6,-236(%a5)
	clr.l -232(%a5)
	moveq #81,%d7
	move.l %d7,-228(%a5)
	moveq #1,%d0
	move.l %d0,-224(%a5)
	moveq #81,%d1
	move.l %d1,-220(%a5)
	moveq #3,%d2
	move.l %d2,-216(%a5)
	moveq #82,%d4
	move.l %d4,-212(%a5)
	moveq #80,%d6
	move.l %d6,-208(%a5)
	moveq #3,%d7
	move.l %d7,-204(%a5)
	moveq #8,%d0
	move.l %d0,-200(%a5)
	moveq #9,%d1
	move.l %d1,-196(%a5)
	moveq #9,%d2
	move.l %d2,-192(%a5)
	moveq #8,%d4
	move.l %d4,-188(%a5)
	moveq #8,%d6
	move.l %d6,-184(%a5)
	moveq #11,%d7
	move.l %d7,-180(%a5)
	moveq #11,%d0
	move.l %d0,-176(%a5)
	moveq #8,%d1
	move.l %d1,-172(%a5)
	moveq #8,%d2
	move.l %d2,-168(%a5)
	moveq #28,%d4
	move.l %d4,-164(%a5)
	lea (-248,%a5),%a0
	move.l %a0,-492(%a5)
	moveq #95,%d2
	not.b %d2
	sub.l %d3,%d2
	move.l %d2,-516(%a5)
.L3076:
	move.l -492(%a5),%a0
	move.l (%a0),%d4
	move.l 4(%a0),%d2
	pea 160.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	move.l %a3,%a2
	lea (12,%sp),%sp
	move.l %a3,%a0
	clr.b %d0
.L3077:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3077
	move.l %d3,%d0
	add.l %d4,%d0
	cmp.l #160,%d0
	jhi .L3079
	cmp.l %d4,%d0
	jcs .L3079
	cmp.l -516(%a5),%d2
	jhi .L3171
	lea (%a3,%d2.l),%a4
	move.l %d3,-(%sp)
	pea (%a3,%d4.l)
	move.l %a4,-(%sp)
	jsr memmove
	move.l %d3,%a1
	add.l %d2,%a1
	sub.l %d2,%d4
	lea (12,%sp),%sp
	clr.l %d1
.L3082:
	move.b (%a2),%d6
	cmp.l %d1,%d2
	sls %d0
	neg.b %d0
	cmp.l %d1,%a1
	shi %d7
	neg.b %d7
	and.b %d7,%d0
	and.l #255,%d0
	neg.l %d0
	and.l %d4,%d0
	add.l %d1,%d0
	eor.b %d0,%d6
	cmp.b #90,%d6
	jne .L3083
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3082
.L3084:
	cmp.w #160,%a1
	jhi .L3085
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3172
.L3086:
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3076
.L3182:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3075
	move.l -496(%a5),%d0
	add.l %d5,%d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+220
	lea stack,%a0
	clr.l %d0
.L3078:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3173
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3078
	move.w #10240,%d0
.L3092:
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 14(%a4),%d0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_25,%a0
	clr.l %d1
	lea (f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0),%a3
.L3093:
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3094
.L3099:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3174
.L3095:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3108
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	move.l 26(%a4),%d0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 30(%a4),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_27,%a0
	clr.l %d1
.L3101:
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3102
.L3107:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3175
.L3103:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3108
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.l 8(%a5),%a0
	move.b 186(%a0),%d0
	and.b #7,%d0
	and.l #7,%d0
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127(%d0.l*2),%a4
	move.w 168(%a4),%d3
	move.w 152(%a4),%d1
	clr.l -260(%a5)
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_28,%a0
	lea (24,%sp),%sp
	clr.l %d0
.L3109:
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3110
	move.b (%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3110:
	addq.l #1,%a0
	cmp.l #g_anon_9b40528489e330c6f08ccad11f1a3776_28+38,%a0
	jne .L3109
	and.l #65535,%d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	tst.w %d1
	jne .L3111
	moveq #1,%d1
.L3111:
	and.l #65535,%d1
	divu.l %d1,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3108
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.w 184(%a4),%d1
	move.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+226,%d0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_29,%a0
	clr.l %d1
.L3112:
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3113
.L3118:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3176
.L3114:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3108
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.l 8(%a5),%a0
	move.l 534(%a0),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5count
	move.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+222,%a0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_33,-352(%a5)
	moveq #14,%d7
	move.l %d7,-348(%a5)
	clr.l %d0
	move.w %a0,%d0
	move.l %d0,-344(%a5)
	clr.l -260(%a5)
	lea (-376,%a5),%a4
	lea (36,%a4),%a0
	move.l %a0,-520(%a5)
	lea (28,%sp),%sp
.L3119:
	move.l 4(%a4),%d0
	jne .L3120
.L3124:
	move.l 8(%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	lea (12,%a4),%a4
	addq.l #8,%sp
	cmp.l -520(%a5),%a4
	jne .L3119
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3108
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+220,%d1
	move.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+224,%d0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_34,%a0
	clr.l %d1
.L3125:
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3126
.L3131:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3177
.L3127:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3108
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	lea (24,%sp),%sp
	movem.l -564(%a5),#23804
	unlk %a5
	rts
.L3132:
	clr.l -524(%a5)
	clr.l %d5
	moveq #32,%d6
	move.l %d6,-520(%a5)
.L3064:
	tst.l %d2
	jne .L3066
	move.l #8192,-480(%a5)
	move.l %d2,%d1
	lsr.l #1,%d1
	and.l #1431655765,%d1
	move.l %d2,%d0
	sub.l %d1,%d0
	move.l %d0,%d1
	and.l #858993459,%d1
	lsr.l #2,%d0
	and.l #858993459,%d0
	add.l %d1,%d0
	move.l %d0,%d1
	lsr.l #4,%d1
	add.l %d0,%d1
	move.l %d1,-476(%a5)
	moveq #31,%d0
	and.l %d3,%d0
	move.l %d0,%a2
	move.l %d2,-512(%a5)
	clr.l -516(%a5)
	move.l %d3,-484(%a5)
	clr.l -488(%a5)
	move.l %d2,%d1
	moveq #20,%d4
	lsl.l %d4,%d1
	or.l %d3,%d1
	moveq #1,%d0
	or.l %d3,%d0
	move.l %d0,%a0
	move.l %d2,%d0
	moveq #12,%d4
	lsr.l %d4,%d0
	move.l %a0,%d4
	muls.l %d4,%d0
	add.l %d1,%d0
	move.l %a0,%d7
	mulu.l %d1,%d6:%d7
	add.l %d0,%d6
	move.l (%a4),-492(%a5)
	move.l -516(%a5),%d0
	move.l -512(%a5),%d1
	clr.l %d4
	addq.l #5,%d1
	addx.l %d4,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __udivdi3
	lea (16,%sp),%sp
	move.l %d1,%a6
	moveq #63,%d0
	and.l %d2,%d0
	move.l %d0,%a0
	moveq #-32,%d0
	add.l %a0,%d0
	jpl .L3178
.L3071:
	moveq #31,%d1
	sub.l %a0,%d1
	move.l %d6,%d0
	add.l %d0,%d0
	lsl.l %d1,%d0
	move.l %d7,%d1
	move.l %a0,%d4
	lsr.l %d4,%d1
	add.l %d0,%d1
	move.l %a6,%d0
	eor.l %d1,%d0
	move.l %d0,%a6
	move.l -488(%a5),%d0
	move.l -484(%a5),%d1
	clr.l %d4
	add.l #9,%d1
	addx.l %d4,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.l %a6,%d0
	eor.l %d0,%d1
	muls.l %d3,%d3:%d2
	moveq #-32,%d0
	add.l %a2,%d0
	jpl .L3179
.L3073:
	add.l %d3,%d3
	moveq #31,%d0
	sub.l %a2,%d0
	lsl.l %d0,%d3
	move.l %a2,%d4
	lsr.l %d4,%d2
	add.l %d3,%d2
	move.l %d1,%d0
	eor.l %d2,%d0
	eor.l %d5,%d0
	move.l -476(%a5),%d2
	and.l #252645135,%d2
	move.l %d2,%d1
	lsl.l #8,%d1
	add.l %d2,%d1
	move.l %d1,%d2
	swap %d2
	clr.w %d2
	add.l %d2,%d1
	moveq #24,%d2
	lsr.l %d2,%d1
	swap %d1
	clr.w %d1
	move.l -520(%a5),%d2
	or.l -480(%a5),%d2
	or.l %d2,%d1
	eor.l %d1,%d0
	move.l %a2,%d3
	rol.l %d3,%d0
	move.l -492(%a5),%d1
	move.l -524(%a5),%d4
	eor.l %d4,%d1
	eor.l %d1,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	sne %d0
	extb.l %d0
	sub.l %d0,-496(%a5)
	addq.l #1,%a3
	addq.l #4,%a4
	cmp.w #196,%a3
	jne .L3063
	jra .L3180
.L3065:
	move.l %d2,%d1
	divs.l %d3,%d1
	add.l %d1,%d0
	move.l %d0,%d5
	lsl.l #5,%d5
	sub.l %d0,%d5
	move.w %d2,%d0
	moveq #-1,%d4
	cmp.l %d3,%d4
	jeq .L3067
	muls.l %d3,%d1
	move.l %d2,%a0
	sub.l %d1,%a0
	add.l %a0,%d5
	move.w %d3,%d1
	or.w #1,%d1
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	and.l #65535,%d0
	cmp.w #-1,%d1
	jeq .L3068
	move.w %d2,%a0
	ext.l %d1
	move.l %a0,%d4
	divsl.l %d1,%d1:%d4
	add.l %d1,%d0
.L3068:
	eor.l %d0,%d5
	bfextu %d3{#26:#1},%d4
	move.l %d4,-524(%a5)
	move.l %d3,%d0
	neg.l %d0
	and.l %d3,%d0
	bfffo %d0{#0:#0},%d0
	moveq #31,%d4
	sub.l %d0,%d4
	move.l %d4,-520(%a5)
	jra .L3064
.L3067:
	cmp.w #-1,%d2
	seq %d0
	extb.l %d0
	neg.l %d0
	eor.l %d0,%d5
	bfextu %d3{#26:#1},%d4
	move.l %d4,-524(%a5)
	move.l %d3,%d0
	neg.l %d0
	and.l %d3,%d0
	bfffo %d0{#0:#0},%d0
	moveq #31,%d4
	sub.l %d0,%d4
	move.l %d4,-520(%a5)
	jra .L3064
.L3172:
	move.l %a4,%d1
	add.l %d3,%d1
.L3088:
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jne .L3181
.L3089:
	addq.l #1,%a4
	cmp.l %d1,%a4
	jeq .L3086
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jeq .L3089
.L3181:
	addq.l #1,%d5
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3076
	jra .L3182
.L3083:
	addq.l #1,%d5
	jra .L3084
.L3173:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 14(%a4),%d0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_25,%a0
	clr.l %d1
	lea (f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0),%a3
	jra .L3093
.L3094:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3097:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3098
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3098:
	cmp.l %d1,%a0
	jne .L3097
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3095
.L3174:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3099
	jra .L3094
.L3102:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3105:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3106
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3106:
	cmp.l %d1,%a0
	jne .L3105
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3103
.L3175:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3107
	jra .L3102
.L3113:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3116:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3117
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3117:
	cmp.l %d1,%a0
	jne .L3116
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3114
.L3176:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3118
	jra .L3113
.L3120:
	move.l (%a4),%a0
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3122:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3123
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3123:
	cmp.l %d1,%a0
	jne .L3122
	jra .L3124
.L3126:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3129:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3130
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3130:
	cmp.l %d1,%a0
	jne .L3129
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3127
.L3177:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3131
	jra .L3126
.L3085:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_43
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3171:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L3079:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report
.L3059:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3108:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	.section	.text.f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, @function
f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L3184:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L3186
	clr.l %d0
	move.b 1(%a2),%d0
	clr.l %d1
	move.b (%a2),%d1
	move.l %d1,%a0
	move.w 42(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%a1
	addq.l #4,%a1
	cmp.l %d2,%a1
	jcc .L3186
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L3186
	move.l %a0,%d4
	moveq #9,%d5
	lsl.l %d5,%d4
	add.l %d0,%d0
	or.l %d4,%d0
	move.l %d0,%a0
	addq.l #6,%a0
	clr.l %d0
	move.b (%a2,%a1.l),%d0
	lsl.l #8,%d0
	or.b (%a2,%d3.l),%d0
	move.l %d0,%a1
	lea (%a0,%d0.l),%a3
	move.l %a3,24(%sp)
	move.l %d1,%d3
	addq.l #6,%d3
	cmp.l %d2,%d3
	jcc .L3186
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L3186
	clr.l %d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L3190
	cmp.l %a1,%d1
	jcs .L3190
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L3186:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3190:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, .-f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L3194:
	move.l 24(%sp),%d0
	lsl.l #4,%d0
	lea 672(%a0,%d0.l),%a2
	move.b 13(%a2),%d3
	addq.b #1,%d3
	clr.l %d0
	move.w 8(%a2),%d0
	move.l %d0,-(%sp)
	move.l 2336(%a0),-(%sp)
	move.l 2332(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,%d2
	tst.b %d3
	jeq .L3195
	clr.l %d4
	move.b %d3,%d4
.L3199:
	tst.l %d1
	jne .L3234
.L3201:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L3211:
.L3234:
	move.l %d2,%d0
	add.l %d1,%d0
	move.l %d2,%a0
	sub.l %a1,%a1
.L3197:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L3235
.L3198:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L3201
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L3198
.L3235:
	sub.l %a1,%d1
	add.l %a1,%d2
	subq.l #1,%d4
	jne .L3199
.L3200:
.L3195:
	tst.l %d1
	jne .L3236
	tst.l %d2
	jeq .L3201
	move.w #60,10(%a2)
.L3207:
	move.b %d3,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L3236:
	move.l %d2,%a1
	add.l %d1,%a1
	move.l %d2,%a0
	clr.l %d0
.L3204:
	cmp.b #12,(%a0)
	jeq .L3209
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3204
	move.l %d1,%d0
.L3205:
.L3209:
	tst.l %d2
	jeq .L3201
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	lsl.l #2,%d1
	sub.l %d0,%d1
	moveq #123,%d0
	add.l %d1,%d0
	lsr.l #2,%d0
	moveq #60,%d1
	cmp.l %d0,%d1
	jls .L3212
	moveq #60,%d0
.L3212:
	move.w %d0,10(%a2)
	jne .L3207
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5label, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L3238:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3239
	cmp.w #2,%d0
	jeq .L3240
	tst.w %d0
	jne .L3243
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L3242:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L3241:
	unlk %a5
	rts
.L3240:
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.w -38(%a5),%d0
	lea (16,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	jra .L3241
.L3243:
	moveq #1,%d0
	clr.l %d1
	unlk %a5
	rts
.L3239:
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item
	lea (12,%sp),%sp
	clr.w %d0
	swap %d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	jra .L3241
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5label, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5order, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L3247:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L3248
	tst.b -154(%a5)
	jne .L3343
.L3248:
	btst #0,500(%a2)
	jne .L3344
	cmp.w #-1,%d3
	jeq .L3262
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3276
	cmp.w #2,%d0
	jeq .L3277
	tst.w %d0
	jne .L3278
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3345
.L3279:
	cmp.b #-1,%d2
	jeq .L3286
	and.l #255,%d2
.L3282:
	move.l %d2,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -150(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	clr.l %d0
	move.w -150(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L3297
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3284:
	clr.l %d1
.L3288:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3289
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3289:
	cmp.l %d0,%a0
	jne .L3288
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3290
	lea -84(%a5,%d1.l),%a0
.L3287:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3290:
	tst.l -178(%a5)
	jeq .L3262
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3292:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3293
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3293:
	cmp.l -190(%a5),%d0
	jne .L3292
.L3262:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3344:
	clr.l %d0
	move.b 501(%a2),%d0
	move.l %d0,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -144(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	clr.l %d0
	move.w -144(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3346
	lea (-84,%a5),%a0
.L3252:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3272:
	tst.l -178(%a5)
	jeq .L3262
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3274:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3275
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3275:
	cmp.l -190(%a5),%d0
	jne .L3274
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3343:
	clr.w %d0
	move.b -182(%a5),%d0
	or.w #256,%d0
	move.w %d0,-180(%a5)
	move.l 558(%a2),-170(%a5)
	move.l 562(%a2),-166(%a5)
	clr.l %d2
	move.b -153(%a5),%d2
	move.l %d2,-174(%a5)
	move.l %d2,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	move.l 566(%a2),-162(%a5)
	move.l 570(%a2),-158(%a5)
	clr.l %d0
	move.w -138(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3347
	lea (-84,%a5),%a0
.L3249:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3257:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L3258
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3260:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3261
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3261:
	cmp.l %d0,%a0
	jne .L3260
.L3258:
	cmp.w -180(%a5),%d3
	jeq .L3262
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3263
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	clr.l %d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3340
.L3264:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3267
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3267:
	tst.l -178(%a5)
	jeq .L3262
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3268:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3269
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3269:
	cmp.l -190(%a5),%d0
	jne .L3268
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3346:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d1
.L3270:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3271
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3271:
	cmp.l %d0,%a0
	jne .L3270
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3272
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3272
.L3277:
	moveq #0,%d0
	not.b %d0
	and.l %d3,%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -126(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.b -114(%a5),%d2
	lea (16,%sp),%sp
	jra .L3279
.L3263:
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	clr.l %d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L3267
.L3340:
	move.l %d0,%a0
	add.l %d1,%d0
.L3265:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3266
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3266:
	cmp.l %a0,%d0
	jne .L3265
	jra .L3264
.L3297:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3290
.L3276:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L3286
	move.b -151(%a5),%d2
	jra .L3279
.L3286:
	clr.l %d2
	jra .L3282
.L3345:
	cmp.b #-1,%d2
	jeq .L3278
	and.l #255,%d2
	move.l #65535,-(%sp)
	move.l %d2,-(%sp)
	clr.l %d0
	move.w -92(%a5),%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L3282
.L3278:
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_24,%a0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_24+5,%d0
	clr.l %d1
	jra .L3288
.L3347:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d2
.L3255:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3256
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3256:
	cmp.l %d0,%a0
	jne .L3255
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3257
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L3257
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5order, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a2
	move.b 63(%sp),%d6
	move.w 66(%sp),%a6
.L3349:
	move.w 58(%sp),%d0
	ext.l %d0
	move.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	add.l %d5,%d5
	lea 800(%a2,%d5.l),%a5
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard
	lea (12,%sp),%sp
	move.b %d0,47(%sp)
	move.l 2212(%a2),%d7
	move.l %d7,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a2)
	move.b 2250(%a2),%d3
	jeq .L3350
	and.l #255,%d3
	lea (684,%a2),%a3
	moveq #1,%d2
	clr.l %d4
	lea memmove,%a4
.L3351:
	cmp.b (%a3),%d6
	jeq .L3353
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3354
	pea 16.w
	pea -12(%a3)
	move.w %d4,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a2,%d0.l)
	jsr (%a4)
	addq.l #1,%d4
	lea (12,%sp),%sp
.L3353:
	cmp.l %d3,%d2
	jeq .L3371
.L3352:
	addq.l #1,%d2
	lea (16,%a3),%a3
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3351
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3350:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3368
	moveq #60,%d0
	move.l #672,%d3
.L3359:
	move.l 96(%a5),%d1
	move.l %d7,(%a2,%d3.l)
	move.l %d1,4(%a2,%d3.l)
	move.w %a6,8(%a2,%d3.l)
	move.w %d0,10(%a2,%d3.l)
	clr.w %d0
	bfins %d6,%d0{#16:#8}
	move.w %d0,12(%a2,%d3.l)
	move.b 47(%sp),14(%a2,%d3.l)
	addq.b #1,2250(%a2)
	move.l %d7,900(%a2,%d5.l)
	move.w #2,904(%a2,%d5.l)
	movem.l (%sp)+,#31996
	addq.l #4,%sp
	rts
.L3371:
	move.b %d4,%d3
	move.b %d4,2250(%a2)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%d2
	jeq .L3355
.L3368:
	move.l %d0,%a1
	add.l %d1,%a1
	move.l %d0,%a0
	clr.l %d2
.L3356:
	cmp.b #12,(%a0)
	jeq .L3355
	addq.l #1,%a0
	addq.l #1,%d2
	cmp.l %a1,%a0
	jne .L3356
	move.l %d1,%d2
.L3355:
	cmp.b #7,%d3
	jhi .L3357
	and.l #255,%d3
	lsl.l #4,%d3
	add.l #672,%d3
	move.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	sub.l %d2,%d0
	moveq #123,%d1
	add.l %d1,%d0
	lsr.l #2,%d0
	moveq #60,%d1
	cmp.l %d0,%d1
	jls .L3359
	moveq #60,%d0
	move.l 96(%a5),%d1
	move.l %d7,(%a2,%d3.l)
	move.l %d1,4(%a2,%d3.l)
	move.w %a6,8(%a2,%d3.l)
	move.w %d0,10(%a2,%d3.l)
	clr.w %d0
	bfins %d6,%d0{#16:#8}
	move.w %d0,12(%a2,%d3.l)
	move.b 47(%sp),14(%a2,%d3.l)
	addq.b #1,2250(%a2)
	move.l %d7,900(%a2,%d5.l)
	move.w #2,904(%a2,%d5.l)
	movem.l (%sp)+,#31996
	addq.l #4,%sp
	rts
.L3357:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_34
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3354:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L3373:
	move.l 8(%a5),%a0
	move.l 84(%a0),%a2
	move.l 88(%a0),%d2
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	move.b %d5,%d0
	move.l %d0,-(%sp)
	move.b %d3,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea (-38,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L3386
	clr.w %d0
.L3374:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3386:
	move.l -36(%a5),-44(%a5)
	move.l 8(%a5),%a0
	move.b 100(%a0),-39(%a5)
	move.l -44(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -16(%a5)
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a4
	jsr (%a4)
	lea (16,%sp),%sp
	move.b -39(%a5),%d0
	cmp.b -3(%a5),%d0
	jeq .L3378
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L3376
	clr.l %d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L3377
.L3378:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L3381
	move.l 8(%a5),%a0
	move.l -44(%a5),%d0
	move.b 424(%a0,%d0.l),%d0
	and.l #255,%d0
	move.l %d0,%a4
	moveq #1,%d0
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3379:
	cmp.b -21(%a5),%d5
	jne .L3380
	cmp.b -20(%a5),%d4
	jne .L3380
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L3387
.L3380:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L3378
.L3377:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L3379
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L3377
	jra .L3378
.L3387:
	move.l -52(%a5),-44(%a5)
	jra .L3378
.L3381:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3376:
	pea g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L3389:
	move.l 12(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L3390
	cmp.b #10,%d0
	jeq .L3390
.L3391:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L3392
	move.l 12(%a5),%a0
	cmp.b #1,361(%a2,%a0.l)
	jeq .L3393
	clr.l %d0
.L3394:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3390:
	btst #0,-2(%a5)
	jeq .L3391
	move.l -16(%a5),%d1
	jra .L3391
.L3393:
	move.w 14(%a5),%a0
	move.l %a0,%d0
	lsl.l #2,%d0
	move.l 104(%a2,%d0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3392:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L3404:
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L3405
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L3427
	move.l 28(%sp),%a0
	lea 361(%a0,%a5.l),%a0
	move.l %a0,6(%sp)
.L3409:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L3410
	cmp.b #2,%d0
	jeq .L3411
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L3428
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5begin_llvm_15957685283170675753
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L3409
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	clr.l %d0
.L3419:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3405:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	clr.l %d0
	jra .L3419
.L3410:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753
	addq.l #8,%sp
	tst.l %d0
	jeq .L3429
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3411:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	clr.l %d0
	jra .L3419
.L3428:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L3409
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	clr.l %d0
	jra .L3419
.L3429:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	clr.l %d0
	jra .L3419
.L3427:
	pea g_anon_c2200355701d8af05c661b0f719531d3_6_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both:
	link.w %a5,#-20
	movem.l #15392,-(%sp)
	move.w 22(%a5),%d2
.L3431:
	clr.l %d4
	move.b 31(%a5),%d4
	clr.l %d3
	move.b 27(%a5),%d3
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	bfextu %d2{#16:#8},%d0
	move.l %d0,-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -8(%a5)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need,%a2
	jsr (%a2)
	move.l -8(%a5),%d5
	lea (24,%sp),%sp
	jeq .L3437
	move.l -4(%a5),-20(%a5)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -16(%a5)
	jsr (%a2)
	move.l -16(%a5),%d0
	lea (24,%sp),%sp
	move.l 8(%a5),%a0
	jeq .L3438
	move.l %d5,(%a0)
	move.l -20(%a5),4(%a0)
	move.l %d0,8(%a0)
	move.l -12(%a5),12(%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L3433:
.L3437:
	move.l 8(%a5),%a0
	move.w -4(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L3438:
	move.w -12(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store6unpack_llvm_15957685283170675753,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store6unpack_llvm_15957685283170675753, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store6unpack_llvm_15957685283170675753:
	link.w %a5,#-68
	movem.l #14336,-(%sp)
	move.l %a0,-66(%a5)
.L3440:
	clr.l %d4
	move.b 27(%a5),%d4
	clr.l %d3
	move.b 23(%a5),%d3
	clr.l %d2
	move.b 19(%a5),%d2
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-48,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753
	lea (16,%sp),%sp
	btst #0,-47(%a5)
	jne .L3463
	moveq #1,%d1
	clr.b -61(%a5)
.L3441:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3463:
	move.l -46(%a5),-56(%a5)
	move.l -56(%a5),-(%sp)
	move.l 8(%a5),%a0
	move.l 88(%a0),-(%sp)
	move.l 84(%a0),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),-60(%a5)
	lea (16,%sp),%sp
	move.l -60(%a5),%a1
	cmp.l 32(%a5),%a1
	jls .L3464
	moveq #3,%d1
.L3468:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3464:
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -36(%a5)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -36(%a5),%d0
	lea (24,%sp),%sp
	jeq .L3465
	move.l -32(%a5),%d1
	btst #0,-2(%a5)
	jne .L3466
	cmp.l -60(%a5),%d1
	jne .L3448
	move.l -60(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l 28(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L3447:
	st %d1
.L3469:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3465:
	move.b -32(%a5),%d1
	jeq .L3443
	move.b -31(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3443:
	move.l 8(%a5),%a0
	tst.w (%a0)
	jeq .L3467
	pea 1.w
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-52,%a5),%a0
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4step_llvm_15957685283170675753,%a1
	jsr (%a1)
	move.b -52(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #-1,%d1
	jeq .L3443
	move.b -51(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3466:
	clr.l -22(%a5)
	clr.b -18(%a5)
	clr.w -28(%a5)
	pea 1.w
	move.l -60(%a5),-(%sp)
	move.l 28(%a5),-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea -28(%a5)
	lea (-42,%a5),%a0
	jsr f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	cmp.w #1,-42(%a5)
	jeq .L3447
	moveq #3,%d1
	jra .L3468
.L3467:
	move.b #1,360(%a0)
	clr.l -(%sp)
	move.l 28(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a0)
	lea (-50,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	move.b -50(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #-1,%d1
	jeq .L3450
	move.b -49(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3450:
	pea 1.w
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),%a0
	pea 6(%a0)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L3451
	btst #0,%d0
	jeq .L3450
	st %d1
	jra .L3469
.L3451:
	move.b %d0,-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3448:
	jsr (f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store6unpack_llvm_15957685283170675753, .-f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store6unpack_llvm_15957685283170675753
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L3471:
	move.l 760(%sp),%a0
	move.w #-1,18(%a0)
	move.w #1,6(%a0)
	move.w 60(%sp),8(%a0)
	move.w 64(%sp),10(%a0)
	clr.l %d0
	move.w 750(%sp),%d0
	move.l %d0,70(%sp)
	clr.l %d1
	move.w 746(%sp),%d1
	move.l %d1,54(%sp)
	move.w 64(%sp),-(%sp)
	clr.w -(%sp)
	move.w 64(%sp),-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free
	move.b %d0,%d3
	lea (20,%sp),%sp
	jeq .L3505
.L3470:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L3505:
	move.l 12(%a6),82(%sp)
	lea (224,%sp),%a0
	move.l %a0,46(%sp)
	pea 256.w
	clr.l -(%sp)
	pea 232(%sp)
	lea memset,%a2
	jsr (%a2)
	move.l %sp,%d2
	add.l #492,%d2
	pea 256.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	pea 128.w
	clr.l -(%sp)
	pea 128(%sp)
	jsr (%a2)
	lea (36,%sp),%sp
	tst.l 82(%sp)
	jeq .L3470
	move.l 82(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 82(%sp),%d0
	jcc .L3473
	moveq #64,%d0
	move.l %d0,78(%sp)
.L3473:
	move.l 8(%a6),88(%sp)
	move.l (%a6),%a4
	move.l 4(%a6),%d4
	move.l %d2,74(%sp)
	lea (224,%sp),%a3
	move.l %d2,%a2
	clr.l %d6
	move.l 88(%sp),%d7
	sub.l %d2,%d7
	lea f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far,%a5
	move.l %a6,50(%sp)
	move.l %d7,%a6
	move.l 70(%sp),%d7
.L3474:
	addq.l #1,%d6
	pea (%a6,%a2.l)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	move.l %d0,%d2
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	move.l %d7,-(%sp)
	move.l 66(%sp),-(%sp)
	jsr (%a5)
	lea (16,%sp),%sp
	move.l %d0,%d5
	move.w 64(%sp),-(%sp)
	clr.w -(%sp)
	move.w 64(%sp),-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	jsr (%a5)
	lea (16,%sp),%sp
	move.l %d5,(%a2)
	addq.l #4,%a2
	move.l %d0,(%a3)
	addq.l #4,%a3
	cmp.l 78(%sp),%d6
	jne .L3474
	move.l 50(%sp),%a6
	move.l 20(%a6),66(%sp)
	move.l 82(%sp),%d0
	add.l %d0,%d0
	move.l %d0,82(%sp)
	move.l 78(%sp),%d0
	lsl.l #2,%d0
	moveq #31,%d1
	not.b %d1
	add.l %sp,%d1
	add.l %d0,%d1
	move.l %d1,50(%sp)
	clr.l %d5
	moveq #-1,%d7
	moveq #-4,%d0
	sub.l 46(%sp),%d0
	add.l 88(%sp),%d0
	move.l %d0,92(%sp)
	move.l 74(%sp),%a5
.L3475:
	move.b %d5,87(%sp)
	clr.l %d0
	move.w %d5,%d0
	lsl.l #2,%d0
	add.l 88(%sp),%d0
	move.l %d0,74(%sp)
	lea (160,%sp),%a3
	lea (224,%sp),%a2
	move.l 66(%sp),%d3
	clr.l %d6
.L3472:
.L3476:
	cmp.l %d3,%d4
	jls .L3477
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L3477
	move.l (%a2),%d0
	addq.l #4,%a2
	clr.l %d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L3482
	cmp.l %d5,%d6
	jeq .L3480
	move.l %d5,%d1
	muls.l 12(%a6),%d1
	add.l 16(%a6),%d1
	moveq #0,%d0
	not.b %d0
	and.l %d6,%d0
	add.l %d1,%d0
	cmp.l 4(%a6),%d0
	jcc .L3481
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L3482
.L3480:
	move.b 96(%sp,%d5.l),%d0
	jeq .L3506
	cmp.b #1,%d0
	jeq .L3486
.L3482:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L3476
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 82(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L3475
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L3506:
	move.l 74(%sp),-(%sp)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.l 78(%sp),-(%sp)
	move.l 66(%sp),-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free
	lea (20,%sp),%sp
	tst.b %d0
	jeq .L3485
	move.b #1,96(%sp,%d5.l)
.L3486:
	move.b (%a3),%d0
	jeq .L3507
	cmp.b #1,%d0
	jne .L3482
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3482
.L3485:
	move.b #2,96(%sp,%d5.l)
	jra .L3482
.L3507:
	move.l 92(%sp),%a0
	pea (%a0,%a2.l)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	move.w 64(%sp),-(%sp)
	clr.w -(%sp)
	move.w 64(%sp),-(%sp)
	clr.w -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free
	lea (20,%sp),%sp
	tst.b %d0
	jeq .L3508
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3482
.L3508:
	move.b #2,(%a3)
	jra .L3482
.L3477:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3481:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_14_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route:
	link.w %a5,#-96
	movem.l #14368,-(%sp)
	move.w 18(%a5),-92(%a5)
	move.w 22(%a5),-88(%a5)
	move.w 26(%a5),%d3
	move.w 30(%a5),%d4
.L3510:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L3530
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L3512
.L3515:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L3513:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L3512:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L3531
	clr.w -84(%a5)
.L3514:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3532
.L3522:
	st -81(%a5)
	lea (-20,%a5),%a2
.L3516:
	clr.w -68(%a5)
	clr.w -48(%a5)
	pea -68(%a5)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	pea -48(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest
	move.w -48(%a5),%d2
	lea (20,%sp),%sp
	btst #0,%d2
	jeq .L3519
	clr.l %d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L3520:
	move.l -46(%a5),%d4
	move.l -42(%a5),%d3
	clr.l %d1
	move.w -36(%a5),%d1
	clr.l %d0
	move.w -38(%a5),%d0
	move.w -84(%a5),-20(%a5)
	move.w -80(%a5),-18(%a5)
	move.w -78(%a5),-16(%a5)
	clr.w -8(%a5)
	move.l %a2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l -88(%a5),-(%sp)
	move.l -92(%a5),-(%sp)
	move.l -96(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L3513
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	move.l %d4,-66(%a5)
	move.l %d3,-62(%a5)
	move.w #1,-68(%a5)
	move.w %d2,-48(%a5)
	pea -68(%a5)
	move.w -70(%a5),-(%sp)
	clr.w -(%sp)
	move.w -72(%a5),-(%sp)
	clr.w -(%sp)
	move.l -96(%a5),-(%sp)
	pea -48(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest
	move.w -48(%a5),%d2
	lea (20,%sp),%sp
	btst #0,%d2
	jne .L3520
.L3519:
	move.w -84(%a5),-20(%a5)
	move.w -80(%a5),-18(%a5)
	move.w -78(%a5),-16(%a5)
	clr.w -14(%a5)
	move.w -76(%a5),-12(%a5)
	move.w -74(%a5),-10(%a5)
	clr.w -8(%a5)
	st -2(%a5)
	move.b -81(%a5),-1(%a5)
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L3532:
	move.w -84(%a5),-20(%a5)
	move.w -80(%a5),-18(%a5)
	move.w -78(%a5),-16(%a5)
	clr.w -8(%a5)
	lea (-20,%a5),%a2
	move.l %a2,-(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L3513
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L3516
.L3531:
	clr.w -58(%a5)
	pea -58(%a5)
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest
	lea (20,%sp),%sp
	btst #0,-33(%a5)
	jeq .L3515
	move.w -24(%a5),-92(%a5)
	move.w -22(%a5),-88(%a5)
	move.w -88(%a5),-78(%a5)
	move.w -92(%a5),-80(%a5)
	move.w #1,-84(%a5)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L3522
	jra .L3532
.L3530:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7picture, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7picture:
	link.w %a5,#-1248
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3534:
	lea (-336,%a5),%a3
	move.l %a5,-1234(%a5)
	move.l %a3,%a0
.L3535:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1234(%a5),%a0
	jne .L3535
	btst #0,185(%a4)
	jne .L3536
	btst #0,834(%a4)
	jne .L4154
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3544
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #1,%d3
	move.l %d3,-1158(%a5)
	lea (-336,%a5),%a0
	move.w #46,%a1
.L3863:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3907
	move.b 839(%a4),%d0
.L3570:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3540
	tst.b %d1
	jeq .L3577
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3575:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3870
	and.l #255,%d0
	lsl.l #4,%d0
	lea 368(%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1022(%a5)
	move.l 8(%a2),-1018(%a5)
	move.l 12(%a2),-1014(%a5)
.L3576:
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3575
.L3577:
	moveq #24,%d6
	cmp.l -1158(%a5),%d6
	jcs .L4155
	move.w 598(%a4),-1166(%a5)
	move.l 570(%a4),-1194(%a5)
	move.l 566(%a4),-1186(%a5)
	move.l 562(%a4),-1142(%a5)
	move.l 558(%a4),-1138(%a5)
	move.l %a4,-770(%a5)
	lea (352,%a4),%a0
	move.l (%a0),-766(%a5)
	move.l 4(%a0),-762(%a5)
	move.l 8(%a0),-758(%a5)
	move.l 12(%a0),-754(%a5)
	pea 64.w
	pea -834(%a5)
	pea -726(%a5)
	jsr memcpy
	move.l -1138(%a5),-750(%a5)
	move.l -1142(%a5),-746(%a5)
	move.l -1186(%a5),-742(%a5)
	move.l -1194(%a5),-738(%a5)
	move.w -1166(%a5),-662(%a5)
	lea (-336,%a5),%a0
	move.l %a0,-734(%a5)
	move.l -1158(%a5),-730(%a5)
	move.l 538(%a4),-1178(%a5)
	lea (12,%sp),%sp
.L3578:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3578
	move.l %d0,-1126(%a5)
	move.l %a0,-1090(%a5)
	move.l 274(%a4),-1202(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),%d5
	jne .L3579
	move.l -762(%a5),%a6
	moveq #4,%d0
	cmp.l %a6,%d0
	jcc .L3580
	move.l -766(%a5),-1234(%a5)
	move.l -1234(%a5),%a0
	move.b 4(%a0),%d0
	jne .L4156
.L3579:
	move.l -1202(%a5),%a2
	clr.l 4088(%a2)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a3
	move.l (%a3),-1154(%a5)
	clr.l -964(%a5)
	moveq #1,%d7
	move.l %d7,-960(%a5)
	moveq #2,%d0
	move.l %d0,-956(%a5)
	moveq #3,%d1
	move.l %d1,-952(%a5)
	move.b 70(%a4),%d0
	clr.l %d7
	move.b %d0,%d7
	cmp.b #4,%d0
	jhi .L3540
	cmp.b #1,%d0
	jls .L4157
	move.l %a5,%d6
	add.l #-964,%d6
	move.l %d6,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3594:
	move.l %d5,%a0
	move.l %d4,%d3
.L3595:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3596
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3596
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3599
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3595
.L3599:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3594
	move.l %d7,%d0
	lsl.l #2,%d0
	add.l %d6,%d0
	move.l %d0,-1146(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1182(%a5)
	jne .L3601
.L3871:
	move.l %d6,%a6
	lea (4,%a6),%a2
	move.l %a2,-1226(%a5)
.L3600:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l -1202(%a5),-(%sp)
	lea f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	move.l -1226(%a5),%a3
	cmp.l -1146(%a5),%a3
	jeq .L3605
	move.l -1146(%a5),%d2
	move.l -1202(%a5),%d3
.L3606:
	addq.l #4,-1226(%a5)
	move.l -1226(%a5),%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d3,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l %d2,%a3
	jne .L3606
.L3605:
	move.b 70(%a4),-1198(%a5)
	cmp.b #4,-1198(%a5)
	jhi .L3540
.L3603:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3540
	tst.b %d0
	jeq .L3610
	move.l -1202(%a5),%a2
	move.l 4088(%a2),-1182(%a5)
	lea (136,%a4),%a3
	move.l %a3,-1234(%a5)
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	move.l %d0,-1190(%a5)
	clr.l %d0
	move.b -1198(%a5),%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a2
	move.l %a2,-1114(%a5)
	move.w -1166(%a5),%a3
	lea (160,%a3),%a3
	move.w %a3,-1154(%a5)
	move.l -1202(%a5),%a2
	lea (2728,%a2),%a2
	move.l %a2,-1170(%a5)
	move.l -1182(%a5),%d0
	lsl.l #4,%d0
	add.l -1182(%a5),%d0
	add.l %d0,%d0
	add.l %a2,%d0
	move.l %d0,-1134(%a5)
	move.l 340(%a4),-1214(%a5)
	move.w -1166(%a5),%a3
	addq.w #2,%a3
	move.w %a3,-1210(%a5)
	move.l -726(%a5),-1150(%a5)
	move.l -722(%a5),-1122(%a5)
	move.l -710(%a5),-1146(%a5)
	move.l -706(%a5),-1110(%a5)
	move.l -694(%a5),-1118(%a5)
	move.l -690(%a5),-1102(%a5)
	move.l -678(%a5),-1106(%a5)
	move.l -674(%a5),-1098(%a5)
	move.w -1166(%a5),%d2
	add.w #320,%d2
	move.w %d2,-1174(%a5)
	move.w -1166(%a5),%d3
	add.w #316,%d3
	move.w %d3,-1130(%a5)
	move.l %a4,-1226(%a5)
.L3611:
	move.l -1234(%a5),%a2
	move.b 3(%a2),%d2
	clr.l %d0
	move.w (%a2),%d0
	move.l %d0,-(%sp)
	move.l -1194(%a5),-(%sp)
	move.l -1186(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1222(%a5)
	tst.b %d2
	jeq .L3612
	and.l #255,%d2
	move.l %d0,%d3
.L3616:
	tst.l %d1
	jne .L4158
.L3613:
.L3667:
.L3668:
	addq.l #4,-1234(%a5)
	move.l -1190(%a5),%a3
	cmp.l -1234(%a5),%a3
	jne .L3611
.L4197:
	move.l -1226(%a5),%a4
.L3610:
	tst.l -1158(%a5)
	jeq .L3724
	move.l -1158(%a5),%d0
	lsl.l #3,%d0
	sub.l -1158(%a5),%d0
	add.l %d0,%d0
	move.l #-336,%d5
	add.l %a5,%d5
	add.l %d0,%d5
	move.l %d5,-1198(%a5)
	move.w -1166(%a5),%d6
	add.w #320,%d6
	move.w %d6,-1194(%a5)
	move.l -1178(%a5),%a2
	move.l (%a2),%a6
	move.l 4(%a2),-1234(%a5)
	lea (-336,%a5),%a3
	move.l %a3,-1230(%a5)
	move.l -1234(%a5),-1210(%a5)
	move.l %a4,-1186(%a5)
.L3684:
	move.l -1230(%a5),%a0
	move.b 12(%a0),-1231(%a5)
	move.l (%a0),-1214(%a5)
	move.l 4(%a0),-1222(%a5)
	jeq .L3888
	move.l -1222(%a5),%d4
	move.l -1214(%a5),%d5
	sub.l %a3,%a3
	clr.l -1226(%a5)
.L3696:
	move.l %d5,%d2
	add.l %d4,%d2
	move.l %d5,%a0
	sub.l %a1,%a1
.L3686:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L4159
	addq.l #1,%a0
	moveq #1,%d1
	cmp.l %d2,%a0
	jne .L3686
	move.l %d5,%a0
	move.l %d4,%d0
.L3685:
	moveq #1,%d2
	cmp.l -1210(%a5),%d2
	jcc .L3622
	move.b 1(%a6),%d3
	clr.l %d6
	move.b %d3,%d6
	move.l %d6,%a4
	move.b -1231(%a5),%d6
	muls.w %d3,%d6
	and.l #255,%d6
	move.l %d6,%d2
	add.l %d2,%d2
	add.l %d6,%d2
	lsl.l #2,%d2
	move.l %d6,%a1
	lea 4(%a1,%d2.l),%a2
	move.l -1210(%a5),%d7
	sub.l %a2,%d7
	move.l %a4,%d2
	add.l %d2,%d2
	add.l %a4,%d2
	lsl.l #2,%d2
	add.l %a4,%d2
.L3695:
	cmp.l -1210(%a5),%a2
	jhi .L3623
	cmp.l %a4,%d7
	jcs .L3626
	cmp.l %d7,%d2
	jhi .L3626
	tst.l %d0
	jne .L4160
.L3688:
	tst.b %d1
	jne .L3694
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d1
	tst.l %d4
	jne .L3696
	move.l %d5,%a0
	jra .L3695
.L4154:
	btst #0,836(%a4)
	jne .L4161
	cmp.w #2,222(%a4)
	jeq .L3907
	clr.l -1158(%a5)
.L3541:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3570
	move.b %d1,%d0
	jra .L3570
.L4157:
	move.l %a5,%d6
	add.l #-964,%d6
	move.l %d7,%d1
	lsl.l #2,%d1
	add.l %d6,%d1
	move.l %d1,-1146(%a5)
	move.l -1202(%a5),%a3
	move.l 4732(%a3),-1182(%a5)
	jeq .L4162
.L3601:
	move.w -1166(%a5),%a3
	lea (320,%a3),%a3
	move.w %a3,-1150(%a5)
	move.l -758(%a5),-1134(%a5)
	move.l -754(%a5),-1174(%a5)
	move.l -762(%a5),-1230(%a5)
	move.l -766(%a5),-1234(%a5)
	move.l -1202(%a5),%a3
	lea (4092,%a3),%a3
	sub.l %a2,%a2
	clr.b %d0
	sub.l %a6,%a6
	move.l -1146(%a5),%d5
	move.l %d6,-1122(%a5)
	move.l %a4,-1170(%a5)
	move.l -1202(%a5),%a4
.L3604:
	move.l (%a3),-1214(%a5)
	move.w 4(%a3),%d4
	move.w 6(%a3),-1198(%a5)
	move.w 8(%a3),%d2
	move.b 10(%a3),%d3
	move.b 11(%a3),-1210(%a5)
	move.b 12(%a3),-1226(%a5)
	move.b 13(%a3),-1190(%a5)
	move.b 14(%a3),%d6
	move.b 15(%a3),-1222(%a5)
	tst.l %a6
	jeq .L4163
	tst.b %d0
	jne .L3701
	cmp.l -1122(%a5),%d5
	jeq .L4140
	move.l -1122(%a5),%a6
	addq.l #4,-1122(%a5)
.L3701:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3702
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1170(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d2
	jgt .L4164
.L3699:
	cmp.b #-1,%d3
	jeq .L3706
.L4166:
	cmp.b #63,%d3
	jhi .L3707
	and.l #255,%d3
	move.l -1170(%a5),%a0
	move.b 72(%a0,%d3.l),%d0
	cmp.b #-1,%d0
	jeq .L3707
	cmp.b #-1,-1210(%a5)
	jeq .L3706
	cmp.b -1210(%a5),%d0
	jeq .L3706
.L3707:
	addq.l #1,%a2
	cmp.l -1182(%a5),%a2
	jeq .L4165
.L3711:
	lea (16,%a3),%a3
	moveq #1,%d0
	cmp.l 4732(%a4),%a2
	jcs .L3604
	pea g_anon_f1cab60a0f9b7a02b035e3376313199b_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4164:
	move.l -1122(%a5),-1130(%a5)
	move.l -1170(%a5),%a6
.L3705:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l -1130(%a5),%d5
	jeq .L3895
	move.l -1130(%a5),%a0
	move.l (%a0),%d0
	lea (4,%a0),%a1
	move.l %a1,-1130(%a5)
	cmp.l %d7,%d0
	jcc .L3702
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	cmp.w 12(%a6,%d1.l),%d2
	jgt .L3705
	move.l %a0,%a6
	move.l %a1,-1122(%a5)
	cmp.b #-1,%d3
	jne .L4166
.L3706:
	cmp.b #1,-1226(%a5)
	jls .L3896
	move.b -1190(%a5),%d0
	jne .L3710
	moveq #1,%d0
.L3710:
	and.l #255,%d0
	move.l -1154(%a5),%d1
	divu.l %d0,%d1
	clr.l %d0
	move.b -1226(%a5),%d0
	divul.l %d0,%d0:%d1
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d1,%d0
	move.l %d0,%d3
	add.l %d3,%d3
.L3709:
	moveq #3,%d0
	cmp.l -1230(%a5),%d0
	jcc .L3712
	move.l -1234(%a5),%a0
	clr.l %d0
	move.b 3(%a0),%d0
	moveq #10,%d1
	lsl.l %d1,%d0
	move.l %d0,-1226(%a5)
	cmp.l -1174(%a5),%d0
	jhi .L4167
	move.l -1174(%a5),%a0
	sub.l -1226(%a5),%a0
	moveq #15,%d0
	cmp.l -1230(%a5),%d0
	jcc .L4168
	move.l -1234(%a5),%a1
	clr.l %d0
	move.b 12(%a1),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 13(%a1),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 14(%a1),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 15(%a1),%d0
	move.l %d0,-1210(%a5)
	cmp.l -1230(%a5),%d0
	jhi .L4169
	clr.l %d0
	move.b %d6,%d0
	clr.l %d2
	move.b -1222(%a5),%d2
	move.w %d0,%d1
	mulu.w %d2,%d1
	mulu.w %d3,%d1
	add.l -1214(%a5),%d1
	move.l -1230(%a5),%d3
	sub.l -1210(%a5),%d3
	move.l %d3,-1214(%a5)
	add.l %d0,%d0
	mulu.w %d2,%d0
	move.l %d1,%d3
	mulu.l #3435973837,%d2:%d3
	lsr.l #2,%d2
	move.l %d2,%d3
	add.l %d3,%d3
	move.l %d3,%a1
	add.l %d2,%a1
	cmp.l %a0,%a1
	jhi .L3716
	move.l %a0,%d3
	sub.l %a1,%d3
	move.l %d0,%d2
	add.l %d2,%d2
	move.l %d2,%a0
	add.l %d0,%a0
	cmp.l %d3,%a0
	jhi .L3716
	cmp.l -1214(%a5),%d1
	jhi .L3721
	move.l -1214(%a5),%a0
	sub.l %d1,%a0
	move.l %d0,%d2
	lsl.l #2,%d2
	add.l %d0,%d2
	cmp.l %a0,%d2
	jhi .L3721
	clr.w %d2
	move.b %d6,%d2
	move.w %d4,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d2,%d0
	move.w %d4,%d3
	and.w #-16,%d3
	cmp.w -1150(%a5),%d3
	jge .L3707
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1166(%a5),%d3
	jle .L3707
	move.l 4088(%a4),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3707
	clr.w %d6
	move.b -1222(%a5),%d6
	move.w %d6,-1222(%a5)
	move.w %a0,%a0
	move.l %a0,%d3
	lsl.l #4,%d3
	add.l %a0,%d3
	add.l %d3,%d3
	lea 2728(%a4,%d3.l),%a0
	move.w %d4,%d3
	asr.w #4,%d3
	move.w %d3,(%a0)
	move.w -1198(%a5),2(%a0)
	move.w %d0,4(%a0)
	move.w -1198(%a5),%d3
	add.w %d6,%d3
	move.w %d3,6(%a0)
	move.l -1210(%a5),%d6
	add.l %d1,%d6
	add.l -1234(%a5),%d6
	move.l %d6,8(%a0)
	move.l -1226(%a5),%d0
	add.l %a1,%d0
	add.l -1134(%a5),%d0
	move.l %d0,12(%a0)
	move.w %d2,16(%a0)
	move.w -1222(%a5),18(%a0)
	move.w %d4,20(%a0)
	move.w -1198(%a5),22(%a0)
	move.b #2,24(%a0)
	move.l #1048576,26(%a0)
	clr.l 30(%a0)
	addq.l #1,4088(%a4)
	addq.l #1,%a2
	cmp.l -1182(%a5),%a2
	jne .L3711
.L4165:
	move.l -1122(%a5),-1226(%a5)
	move.l -1170(%a5),%a4
	tst.l %a6
	jne .L3600
	move.b 70(%a4),-1198(%a5)
	cmp.b #4,-1198(%a5)
	jls .L3603
	jra .L3540
.L4158:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	clr.l %d0
.L3614:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L4170
.L3615:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3668
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3615
.L4170:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3616
	move.l %d3,-1222(%a5)
.L3612:
	tst.l %d1
	jne .L4171
.L3617:
	move.l -1178(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1094(%a5)
	move.l -1094(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3873
.L4199:
	move.l %d1,%d5
	move.l -1222(%a5),%d6
	sub.l %a3,%a3
	clr.l -1230(%a5)
.L3635:
	move.l %d6,%d3
	add.l %d5,%d3
	move.l %d6,%a0
	sub.l %a1,%a1
.L3620:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L4172
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3620
	move.l %d6,%a0
	move.l %d5,%d0
.L3619:
	moveq #1,%d3
	cmp.l -1094(%a5),%d3
	jcc .L3622
	move.b 1(%a2),%d4
	clr.l %d7
	move.b %d4,%d7
	move.l %d7,%a6
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d7,%d3
	lsl.l #2,%d3
	add.l %d7,%d3
.L3634:
	moveq #3,%d7
	cmp.l -1094(%a5),%d7
	jcc .L3623
	cmp.l %a4,%a6
	jhi .L3626
	cmp.l %a4,%d3
	jhi .L3626
	tst.l %d0
	jne .L4173
.L3627:
	tst.b %d2
	jne .L3633
.L4191:
	addq.w #1,%a3
	move.l %d5,%d0
	moveq #1,%d2
	tst.l %d5
	jne .L3635
	move.l %d6,%a0
	jra .L3634
.L3694:
	moveq #14,%d0
	add.l %d0,-1230(%a5)
	move.l -1226(%a5),%d0
	addq.l #2,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.b -1231(%a5),%d1
	btst #0,%d1
	jeq .L3891
	moveq #9,%d2
.L3697:
	move.w -1224(%a5),%d1
	addq.w #2,%d1
	move.w %d1,%d3
	moveq #15,%d4
	lsr.w %d4,%d3
	add.w %d1,%d3
	asr.w #1,%d3
	move.l -1230(%a5),%a0
	move.w -6(%a0),%d1
	sub.w %d3,%d1
	move.w %d1,%d3
	add.w #15,%d3
	asr.w #4,%d3
	add.w %d3,%d0
	move.w %d1,%d3
	and.w #-16,%d3
	cmp.w -1194(%a5),%d3
	jge .L3698
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1166(%a5),%d3
	jle .L3698
	move.l -1202(%a5),%a2
	move.l 4088(%a2),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3698
	move.w %a3,%d4
	muls.w %d4,%d2
	add.w #14,%d2
	move.w %d2,%d3
	moveq #15,%d5
	lsr.w %d5,%d3
	add.w %d2,%d3
	asr.w #1,%d3
	move.l -1230(%a5),%a2
	move.w -4(%a2),%a1
	sub.w %d3,%a1
	move.w %a0,%a0
	move.l %a0,%d3
	lsl.l #4,%d3
	add.l %a0,%d3
	add.l %d3,%d3
	move.l -1202(%a5),%a3
	lea 2728(%a3,%d3.l),%a0
	move.w %d1,%d3
	asr.w #4,%d3
	move.w %d3,(%a0)
	move.w %a1,2(%a0)
	move.w %d0,4(%a0)
	add.w %a1,%d2
	move.w %d2,6(%a0)
	move.l -1214(%a5),8(%a0)
	clr.l 12(%a0)
	move.w -1220(%a5),16(%a0)
	clr.w 18(%a0)
	move.w %d1,20(%a0)
	move.w %a1,22(%a0)
	move.b -1231(%a5),24(%a0)
	move.b #18,25(%a0)
	move.l #1048576,26(%a0)
	clr.l 30(%a0)
	addq.l #1,4088(%a3)
.L3698:
	move.l -1198(%a5),%d0
	cmp.l -1230(%a5),%d0
	jne .L3684
	move.l -1186(%a5),%a4
.L3724:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3724
	move.l %d0,-1086(%a5)
	move.l %a0,-1082(%a5)
.L3725:
	lea g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992,%a2
	move.l (%a2),%d7
	tst.l %d7
	jne .L3725
	move.l -1178(%a5),%a3
	move.l 8(%a3),%d5
.L3726:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3726
	move.l %d0,-1170(%a5)
	move.l %a0,-1078(%a5)
	move.l -766(%a5),%a0
	move.l -762(%a5),%a2
	moveq #2,%d0
	cmp.l %a2,%d0
	jcc .L3727
	move.b 2(%a0),%d2
	jeq .L3728
	and.l #255,%d2
	lea (16,%a0),%a0
	lea (-16,%a2),%a1
	clr.l %d1
	moveq #16,%d0
.L3730:
	cmp.l %d0,%a2
	jcs .L4174
	jeq .L3734
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3733
	moveq #1,%d4
	cmp.l %a1,%d4
	jcc .L3734
	cmp.b #63,%d3
	jhi .L3736
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3736
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3733
	cmp.b %d4,%d3
	jeq .L3733
.L3736:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a1
	cmp.l %d2,%d1
	jne .L3730
.L3728:
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	clr.l %d6
.L3740:
	cmp.l #1023,%d1
	jls .L3738
	add.l %a0,%d6
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3897
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -996(%a5),%d4
	clr.l %d0
	lea (16,%sp),%sp
.L3741:
	cmp.b #-1,%d2
	jeq .L3742
	moveq #0,%d1
	not.b %d1
	and.l %d2,%d1
	move.l %d1,-(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -996(%a5),%d0
	lea (16,%sp),%sp
.L3742:
	move.l %d6,-890(%a5)
	move.l #256,-886(%a5)
	move.b %d3,-882(%a5)
	move.l %d4,-898(%a5)
	move.l %d0,-894(%a5)
	clr.b -881(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3737
	move.w #48,%a2
	add.l -1178(%a5),%a2
	move.l %a2,-1122(%a5)
	pea -898(%a5)
	clr.l -(%sp)
	move.w %d5,%d2
	ext.l %d2
	move.l %d2,%d0
	lsl.l #4,%d0
	sub.l %d2,%d0
	lsl.l #2,%d0
	pea (%a2,%d0.l)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	lea (278,%a4),%a2
	move.l %a2,-1118(%a5)
	move.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %a2,%d1
	move.l %d1,-1182(%a5)
	move.l 274(%a4),-1198(%a5)
	move.l %d0,%d1
	lsl.l #4,%d1
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l -1198(%a5),%d0
	move.l %d0,-1202(%a5)
	clr.l -340(%a5)
	move.b 244(%a4,%d5.l),%d0
	and.b #1,%d0
	clr.b 244(%a4,%d5.l)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L3743
	move.l -1182(%a5),%a3
	move.l 4(%a3),%d5
	move.l 330(%a4),%d4
	jeq .L3744
	lsr.l #4,%d5
	move.l #1024,%d2
	divu.l %d4,%d2
	move.l %d2,-1226(%a5)
	move.l 334(%a4),%d0
	move.l %d5,%d1
	add.l %d1,%d1
	move.w %d0,%a2
	sub.w %d1,%a2
	move.l -1182(%a5),%a3
	move.l 16(%a3),%d6
	move.w %d6,%a3
	sub.w %d1,%a3
	move.l 318(%a4),-1234(%a5)
	move.l %d4,%d3
	muls.l %d0,%d3
	move.l -1182(%a5),%a0
	move.l (%a0),%a6
	muls.l 12(%a0),%d6
	lsl.l #6,%d4
	and.l #63,%d5
	clr.l %d2
	move.l %d7,-1230(%a5)
	move.l -1234(%a5),%d7
	move.l %a4,-1234(%a5)
	move.l %d5,%a4
	move.l %d4,%d5
	move.l %d3,%d4
.L3748:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l -1226(%a5),%d3
	jls .L3749
	move.l -1226(%a5),%d3
.L3749:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #2544,14676032
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	move.w %a2,14676068
	move.w %a3,14676070
	move.l %d2,%d0
	muls.l %d4,%d0
	add.l %d7,%d0
	move.l %d0,14676048
	move.l %d2,%d0
	muls.l %d6,%d0
	add.l %a6,%d0
	move.l %d0,14676052
	move.l %d5,%d0
	muls.l %d3,%d0
	move.l %a4,%d1
	or.l %d1,%d0
	move.w %d0,14676056
	add.l %d3,%d2
	cmp.l #179,%d2
	jls .L3748
	move.l -1230(%a5),%d7
	move.l -1234(%a5),%a4
	move.l -1202(%a5),%a2
	clr.l 1360(%a2)
	move.l -1198(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1102(%a5)
	clr.l -1214(%a5)
.L3746:
	clr.l 344(%a4)
	move.l -1198(%a5),%a2
	move.l 4088(%a2),%d0
	jeq .L3760
	move.l %d0,%d1
	lsl.l #4,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	add.l -1102(%a5),%d0
	move.l %d0,-1158(%a5)
	lea (246,%a4),%a3
	move.l %a3,-1142(%a5)
	move.l -1202(%a5),%a2
	addq.l #8,%a2
	move.l %a2,-1230(%a5)
	move.l -1102(%a5),%a6
	clr.l -1234(%a5)
	move.l %d7,-1060(%a5)
	move.l -1214(%a5),%d7
	move.l %a4,-1226(%a5)
.L3761:
	move.l %d7,%d0
	lsl.l #3,%d0
	lea -660(%a5,%d0.l),%a2
	tst.l %d7
	jne .L4175
.L3770:
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d3
	cmp.l -1234(%a5),%d3
	jls .L3777
.L4184:
	move.w 20(%a6),%d2
	move.l -1230(%a5),%a3
	cmp.w 12(%a3),%d2
	jeq .L4176
.L3778:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
.L3780:
	cmp.w 20(%a0),%d2
	jeq .L4177
.L3781:
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3780
.L3773:
	move.w 16(%a6),%d3
	clr.l %d5
	move.w %d3,%d5
	move.l %d5,-1214(%a5)
	cmp.b #1,%d6
	jls .L3785
.L4186:
	cmp.b #3,%d6
	jeq .L3786
	cmp.b #4,%d6
	jeq .L3785
	move.l 8(%a6),%d2
	move.l 26(%a6),%d4
	move.l 30(%a6),%d5
	move.l %d4,-1246(%a5)
	move.l %d5,-1242(%a5)
	move.l %d4,%d5
	clr.w %d5
	clr.l %d4
	swap %d5
	move.l %d4,-1222(%a5)
	move.l %d5,-1218(%a5)
	move.w %d5,%a4
	move.w -1244(%a5),-1186(%a5)
	move.l -1242(%a5),%d6
	bfextu %d6{#0:#16},%d5
	move.l %d5,%a1
	move.l -1246(%a5),%d4
	move.l -1242(%a5),%d5
	move.b %d4,%d5
	lsr.l #8,%d4
	ror.l #8,%d5
	move.l %d4,-1210(%a5)
	move.l %d5,-1206(%a5)
	move.b %d5,%d1
	move.l %d2,%d4
	move.l -1226(%a5),%a3
	move.l 246(%a3),%a0
	move.l %a0,%d0
	add.l #1280,%d0
	move.w %d3,%a3
	move.w %a4,%d5
	move.w -1186(%a5),%d6
.L3787:
	cmp.l (%a0),%d2
	jeq .L4178
.L3790:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3787
	move.w %a3,%d3
	move.w %d5,%a4
	move.w %d6,-1186(%a5)
	move.w 18(%a6),%a3
	clr.l %d5
	move.w %a3,%d5
	move.l %d5,-1194(%a5)
	move.l 12(%a6),-1190(%a5)
	move.l -1222(%a5),%d0
	move.l -1218(%a5),%d1
	clr.l %d5
	moveq #16,%d6
	sub.l %d6,%d1
	subx.l %d5,%d0
	jeq .L3792
	move.w %d3,%d0
	lsl.w #4,%d0
	subq.w #1,%d0
	add.w -1186(%a5),%d0
	move.w %a4,%d6
	muls.w %d6,%d0
	asr.w #4,%d0
	muls.w -1186(%a5),%d6
	asr.w #4,%d6
	sub.w %d6,%d0
	addq.w #1,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	ext.l %d0
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,-1210(%a5)
	moveq #2,%d1
	cmp.l %d0,%d1
	jhi .L4179
.L3793:
	move.w %a3,%d0
	subq.w #1,%d0
	add.w %a1,%d0
	move.w %a4,%d5
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w %a1,%d6
	muls.w %d6,%d5
	asr.w #4,%d5
	sub.w %d5,%d0
	addq.w #1,%d0
	move.w %d0,%a0
	move.l %a0,-1154(%a5)
	move.l -1210(%a5),%d6
	add.l %d6,%d6
	move.l %a0,%d5
	muls.l %d6,%d5
	move.l %d5,%d4
	lsl.l #3,%d4
	move.l %d4,-1174(%a5)
	move.l %d4,%a0
	pea (%a0,%d5.l)
	move.l -1142(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3799
	cmp.w #6,%d3
	jhi .L3799
	moveq #72,%d3
	cmp.w %a3,%d3
	jcc .L4180
.L3799:
	moveq #39,%d2
	cmp.l %d7,%d2
	jcs .L3840
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a2)
	move.l %d4,4(%a2)
	move.l -340(%a5),%d7
	addq.l #1,%d7
	move.l %d7,-340(%a5)
.L3840:
	move.l -1226(%a5),%a2
	addq.l #1,344(%a2)
.L3779:
	lea (34,%a6),%a6
	addq.l #1,-1234(%a5)
	moveq #34,%d4
	add.l %d4,-1230(%a5)
	cmp.l -1158(%a5),%a6
	jne .L3761
.L4185:
	move.l -1060(%a5),%d7
	move.l -1226(%a5),%a4
.L3760:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1202(%a5),%a2
	move.l -1198(%a5),%a3
	move.l 4088(%a3),1360(%a2)
	move.l 4088(%a3),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3774
	move.l %d1,%d0
	lsl.l #4,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l -1178(%a5),%a2
	move.l 8(%a2),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L4181
	move.l -1178(%a5),%a3
	btst #0,265(%a3)
	jeq .L3905
	move.b #40,-1230(%a5)
.L3841:
	ext.l %d0
	move.l %d0,%d1
	lsl.l #4,%d1
	sub.l %d0,%d1
	lsl.l #2,%d1
	move.l -1122(%a5),%a6
	add.l %d1,%a6
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d1,%d0
	lsl.l #2,%d0
	move.l -1118(%a5),%a2
	add.l %d0,%a2
	cmp.l #320,4(%a2)
	shi %d1
	neg.b %d1
	cmp.w #-64,-1166(%a5)
	sne %d0
	neg.b %d0
	move.b %d1,%d5
	and.b %d0,%d5
	jeq .L3906
	move.w -1166(%a5),%d0
	neg.w %d0
	move.w %d0,%d1
	lsl.w #6,%d1
	and.w #3072,%d1
	and.w #15,%d0
	or.w %d1,%d0
	move.w %d0,%d6
	lsl.w #4,%d6
	add.w %d0,%d6
	moveq #-8,%d4
	move.l %d4,-1234(%a5)
	move.w #24,-1226(%a5)
.L3842:
	move.l 16(%a2),%d4
	move.l 12(%a2),%d3
	move.l %d4,%d0
	muls.l %d3,%d0
	move.l -1234(%a5),%a1
	lea 65496(%a1,%d0.l),%a1
	move.l %a1,-1222(%a5)
	move.l 56(%a6),%a0
	move.l %a0,%d1
	addq.l #1,%d1
	move.l 40(%a6),%d2
	move.l 36(%a6),%a3
	cmp.l %d1,%d2
	jls .L3843
	add.l %d1,%d1
	lea (%a3,%d1.l),%a1
	move.w %d6,(%a1)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L3843
	lea 4(%a3,%d1.l),%a1
	move.w -1226(%a5),(%a1)
	move.l %a0,%d0
	addq.l #5,%d0
	cmp.l %d2,%d0
	jcc .L3843
	lea 8(%a3,%d1.l),%a1
	move.w #184,(%a1)
	addq.l #2,%d0
	cmp.l %d2,%d0
	jcc .L3843
	lea 12(%a3,%d1.l),%a1
	move.w -1220(%a5),(%a1)
	lea (9,%a0),%a1
	cmp.l %d2,%a1
	jcc .L3843
	lea 16(%a3,%d1.l),%a1
	move.w -1220(%a5),(%a1)
	lea (11,%a0),%a0
	move.l %a0,-1226(%a5)
	tst.l %d3
	jeq .L3849
	tst.b %d5
	jeq .L4182
	move.w -1166(%a5),%a0
	moveq #63,%d0
	add.l %a0,%d0
	lsr.l #3,%d0
	and.l #536870904,%d0
	move.l -1234(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1226(%a5),%d1
.L3845:
	addq.l #1,%d7
	cmp.l %d2,%d1
	jcc .L3843
	lea (-4,%a0),%a2
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.w %d5,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %d2,%a1
	jcc .L3843
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d4,%d0
	cmp.l %d3,%d7
	jne .L3845
.L3849:
	move.l -1126(%a5),%d0
	lsl.l #2,%d0
	add.l -1126(%a5),%d0
	lsl.l #3,%d0
	sub.l -1126(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a2
	add.l -1126(%a5),%a2
	move.l -1090(%a5),%d4
	bfextu %d4{#15:#9},%d5
	move.l -1082(%a5),%d6
	bfextu %d6{#15:#9},%d4
	move.l -1170(%a5),%d0
	lsl.l #2,%d0
	add.l -1170(%a5),%d0
	lsl.l #3,%d0
	sub.l -1170(%a5),%d0
	lsl.l #3,%d0
	move.l -1170(%a5),%d7
	add.l %d0,%d7
	move.l -1078(%a5),%d0
	bfextu %d0{#15:#9},%d6
	move.l %d3,%d0
	lsl.l #2,%d0
	add.l -1226(%a5),%d0
	cmp.l %d2,%d0
	jcc .L3843
	move.w %d3,%d1
	lsl.w #1,%d1
	and.w #-528,%d1
	move.w %d1,%a0
	move.w %d3,%d2
	moveq #12,%d1
	lsl.w %d1,%d2
	and.w #28672,%d2
	move.w %a0,%d1
	or.w %d2,%d1
	or.w #512,%d1
	add.l %d0,%d0
	add.l %d0,%a3
	move.w %d1,(%a3)
	move.l -1178(%a5),%a3
	move.l 44(%a3),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l 40(%a3),%d1
	jhi .L3847
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3847
	move.l -1178(%a5),%a3
	move.l 36(%a3),%d1
	addq.l #4,%d1
	move.l %d1,-908(%a5)
	lsr.l #2,%d0
	move.l %d0,-904(%a5)
	move.b -1230(%a5),-900(%a5)
	clr.l -916(%a5)
	clr.l -912(%a5)
	move.b #1,-899(%a5)
	pea -916(%a5)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours
	move.l 36(%a6),%d0
	lea g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3852:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3852
	add.l -1086(%a5),%d0
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%d4
	bfextu %d2{#15:#9},%d0
	add.l %d4,%d0
	sub.l %a2,%d0
	sub.l %d7,%d0
	sub.l %d5,%d0
	sub.l %d6,%d0
	move.l %d0,348(%a4)
.L3542:
.L3907:
	movem.l -1288(%a5),#23804
	unlk %a5
	rts
.L4160:
	tst.b %d3
	jeq .L3689
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3691:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3889
	and.l #255,%d0
	add.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3691
.L4190:
	tst.l %a1
	jeq .L3688
	subq.l #1,%a1
	cmp.l -1226(%a5),%a1
	jls .L3688
	move.l %a1,-1226(%a5)
	jra .L3688
.L4177:
	move.w 22(%a6),%d5
	cmp.w 22(%a0),%d5
	jne .L3781
	move.l 8(%a0),%a1
	cmp.l 8(%a6),%a1
	jne .L3781
	move.l 12(%a0),%a3
	cmp.l 12(%a6),%a3
	jne .L3781
	move.w 16(%a6),%d1
	cmp.w 16(%a0),%d1
	jne .L3781
	move.w 18(%a6),%d3
	cmp.w 18(%a0),%d3
	jne .L3781
	move.b 24(%a0),%d1
	cmp.b #1,%d1
	jls .L4183
	cmp.b #1,%d6
	jls .L3781
	cmp.b %d1,%d6
	jne .L3781
	cmp.b #4,%d6
	jeq .L3783
.L3784:
	move.b 32(%a0),%d5
	cmp.b 32(%a6),%d5
	jne .L3781
	move.w 26(%a6),%d1
	cmp.w 26(%a0),%d1
	jne .L3781
	move.w 28(%a6),%d3
	cmp.w 28(%a0),%d3
	jne .L3781
	move.w 30(%a6),%d4
	cmp.w 30(%a0),%d4
	jne .L3781
	move.w (%a6),%d5
	cmp.w (%a0),%d5
	jne .L3781
	move.w 2(%a6),%d1
	cmp.w 2(%a0),%d1
	jne .L3781
	move.w 4(%a6),%d3
	cmp.w 4(%a0),%d3
	jne .L3781
	move.w 6(%a6),%d4
	cmp.w 6(%a0),%d4
	jeq .L3779
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3780
	jra .L3773
.L4175:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3771:
	cmp.w (%a0),%d0
	jle .L3772
	cmp.w 4(%a0),%d1
	jge .L3772
	cmp.w 2(%a0),%d2
	jle .L3772
	cmp.w 6(%a0),%d3
	jlt .L4141
.L3772:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3771
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d3
	cmp.l -1234(%a5),%d3
	jhi .L4184
.L3777:
	tst.l %d3
	jeq .L4141
	move.w 20(%a6),%d2
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
	jra .L3780
.L4178:
	cmp.b 38(%a0),%d1
	jne .L3790
	cmp.w 32(%a0),%d5
	jne .L3790
	cmp.w 34(%a0),%d6
	jne .L3790
	move.w 36(%a0),%d3
	cmp.w %a1,%d3
	jne .L3790
	move.l 12(%a0),%d4
	move.l 16(%a0),-1186(%a5)
	move.l 20(%a0),-1222(%a5)
	move.l 24(%a0),-1214(%a5)
	move.l 28(%a0),-1194(%a5)
.L3791:
	move.l %d4,-880(%a5)
	move.l -1186(%a5),-876(%a5)
	move.l -1222(%a5),-872(%a5)
	move.l -1214(%a5),-868(%a5)
	move.l -1194(%a5),-864(%a5)
	clr.l %d0
	move.w 22(%a6),%d0
	move.l %d0,-(%sp)
	move.w 20(%a6),%d0
	move.l %d0,-(%sp)
	pea -880(%a5)
	move.l -1182(%a5),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3799
.L4176:
	move.w 22(%a6),%d0
	cmp.w 14(%a3),%d0
	jne .L3778
	move.l (%a3),%d1
	cmp.l 8(%a6),%d1
	jne .L3778
	move.l 4(%a3),%d4
	cmp.l 12(%a6),%d4
	jne .L3778
	move.l %a6,-(%sp)
	pea -8(%a3)
	jsr (f__RNvXsj_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0)
	addq.l #8,%sp
	tst.b %d0
	jeq .L3778
	lea (34,%a6),%a6
	addq.l #1,-1234(%a5)
	moveq #34,%d4
	add.l %d4,-1230(%a5)
	cmp.l -1158(%a5),%a6
	jne .L3761
	jra .L4185
.L4141:
	move.b 24(%a6),%d6
	move.w 16(%a6),%d3
	clr.l %d5
	move.w %d3,%d5
	move.l %d5,-1214(%a5)
	cmp.b #1,%d6
	jhi .L4186
.L3785:
	move.b 25(%a6),-1069(%a5)
	move.l 8(%a6),%d2
	move.b %d6,%d4
	addq.b #1,%d4
	move.b %d4,-1114(%a5)
	clr.w %d1
	move.b %d4,%d1
	move.l %d2,%a1
	move.l -1226(%a5),%a3
	move.l 246(%a3),%a0
	move.l %a0,%d0
	add.l #1280,%d0
.L3789:
	cmp.l (%a0),%d2
	jeq .L4187
.L3807:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3789
	move.l -1178(%a5),%a3
	move.l (%a3),-1190(%a5)
	move.l 4(%a3),-1222(%a5)
	tst.w %d3
	jne .L3809
	moveq #1,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3622
	move.l -1190(%a5),%a3
	move.b 1(%a3),%d0
	clr.l %d3
	move.b %d0,%d3
	muls.w %d6,%d0
	and.l #255,%d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	lsl.l #2,%d1
	move.l %d0,%a1
	lea 4(%a1,%d1.l),%a0
	cmp.l -1222(%a5),%a0
	jhi .L3623
	move.l -1222(%a5),%d1
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L3626
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	cmp.l %d1,%d0
	jhi .L3626
	clr.l %d1
	clr.l -1146(%a5)
	moveq #2,%d5
	move.l %d5,-1210(%a5)
	moveq #1,%d0
	move.l %d0,-1174(%a5)
.L3810:
	btst #0,%d6
	jeq .L3901
	moveq #9,%d3
	muls.l %d3,%d1
	move.l %d1,-1110(%a5)
	moveq #16,%d4
	add.l %d1,%d4
	move.l %d4,-1106(%a5)
	muls.l -1210(%a5),%d4
	move.l %d4,-1134(%a5)
	move.l %d4,%d0
	add.l %d0,%d0
	moveq #2,%d5
	or.l %d0,%d5
	move.l %d5,-(%sp)
	move.l -1142(%a5),-(%sp)
	lea (-1044,%a5),%a0
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1138(%a5)
	addq.l #8,%sp
	jeq .L3799
.L4212:
	move.l -1042(%a5),-1130(%a5)
	move.l -1134(%a5),-(%sp)
	clr.l -(%sp)
	move.l -1130(%a5),-(%sp)
	jsr memset
	muls.l -1210(%a5),%d3
	move.l %d3,-1074(%a5)
	move.l -1210(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1154(%a5)
	lea (12,%sp),%sp
	tst.l -1214(%a5)
	jeq .L3902
	move.l %d2,-1186(%a5)
	move.l -1214(%a5),-1194(%a5)
	move.l -1186(%a5),%a1
	add.l -1194(%a5),%a1
	move.l -1186(%a5),%a0
	clr.l %d1
.L3825:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L4188
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3825
	move.l -1186(%a5),%a1
	move.b -1138(%a5),-1150(%a5)
	move.l -1194(%a5),%d0
.L3824:
	moveq #1,%d1
	cmp.l -1222(%a5),%d1
	jcc .L3622
	move.l %d7,-1098(%a5)
	move.l %d2,-1094(%a5)
.L3829:
	move.l -1190(%a5),%a3
	move.b 1(%a3),%d4
	clr.l %d7
	move.b %d4,%d7
	move.w %d6,%d3
	muls.w %d4,%d3
	and.l #255,%d3
	move.l %d3,%d1
	add.l %d1,%d1
	add.l %d3,%d1
	lsl.l #2,%d1
	move.l %d3,%a0
	lea 4(%a0,%d1.l),%a0
	move.l %a0,-1238(%a5)
	move.l -1222(%a5),%a3
	cmp.l %a3,%a0
	jhi .L3623
	move.l %a3,%a0
	sub.l -1238(%a5),%a0
	cmp.l %d7,%a0
	jcs .L3626
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %a0,%d1
	jhi .L3626
	tst.l %d0
	jne .L3827
.L3836:
	tst.b -1150(%a5)
	jne .L3828
	move.l -1074(%a5),%d2
	add.l %d2,-1154(%a5)
	move.l -1194(%a5),%d0
	jeq .L4189
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1186(%a5),%a1
	add.l -1194(%a5),%a1
	move.l -1186(%a5),%a0
	clr.l %d1
	jra .L3825
.L3889:
	move.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3691
	jra .L4190
.L4159:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d1
	jra .L3685
.L4173:
	tst.b %d4
	jeq .L3689
	move.l %a0,%d7
	add.l %d0,%d7
	sub.l %a1,%a1
.L3630:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3874
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d7
	jne .L3630
.L4200:
	tst.l %a1
	jeq .L3627
	subq.l #1,%a1
	cmp.l -1230(%a5),%a1
	jls .L3627
	move.l %a1,-1230(%a5)
	tst.b %d2
	jeq .L4191
.L3633:
	tst.b -1198(%a5)
	jne .L4192
	move.w -1228(%a5),%d2
	addq.w #2,%d2
	move.w %d2,%d0
	moveq #15,%d4
	lsr.w %d4,%d0
	add.w %d0,%d2
	asr.w #1,%d2
	move.w -1154(%a5),%d0
	sub.w %d2,%d0
	cmp.w -1210(%a5),%d0
	jge .L4193
	move.w %a3,%d0
	lsl.w #1,%d0
	add.w %a3,%d0
	lsl.w #2,%d0
	sub.w %a3,%d0
	move.w %d0,%d5
	add.w #14,%d5
	moveq #46,%d3
	sub.w %d0,%d3
	move.w -1210(%a5),%d2
.L3646:
	move.l -1230(%a5),%d4
	addq.l #2,%d4
	bftst %d4{#28:#4}
	sne %d0
	extb.l %d0
	lsr.l #4,%d4
	move.l %d4,%a2
	sub.l %d0,%a2
	move.l -1202(%a5),%a3
	move.l 4088(%a3),%d0
	cmp.l -1182(%a5),%d0
	jcs .L4194
	move.l %d0,%d4
	lsl.l #4,%d4
	move.l %d4,%a1
	add.l %d0,%a1
	move.l %a1,%d4
	add.l %d4,%d4
	move.l %d4,%a1
	add.l -1170(%a5),%a1
	cmp.l -1182(%a5),%d0
	jne .L4195
.L3655:
	move.l -1234(%a5),%a3
	move.b 2(%a3),%d4
	move.l -1226(%a5),%a3
	cmp.b 338(%a3),%d4
	jeq .L3879
.L4201:
	cmp.b 339(%a3),%d4
	jeq .L3880
	moveq #1,%d6
	cmp.l -1214(%a5),%d6
	jcs .L3664
	move.w #339,%a0
	sub.l -1214(%a5),%a0
	moveq #1,%d7
	sub.l -1214(%a5),%d7
	move.l %d7,-1214(%a5)
.L3663:
	move.l -1226(%a5),%a3
	move.b %d4,(%a3,%a0.l)
	move.l -1214(%a5),340(%a3)
	move.w %d2,%d4
	add.w #15,%d4
	asr.w #4,%d4
	add.w %d4,%a2
	move.w %d2,%d4
	and.w #-16,%d4
	cmp.w -1174(%a5),%d4
	slt %d4
	neg.b %d4
	moveq #39,%d6
	cmp.l %d0,%d6
	scc %d0
	neg.b %d0
	and.b %d0,%d4
	jeq .L3668
	move.w %a2,%d0
	lsl.w #4,%d0
	cmp.w -1166(%a5),%d0
	jle .L3668
	tst.w %d3
	jle .L4196
	move.l -1214(%a5),%a3
	move.b g_anon_f1cab60a0f9b7a02b035e3376313199b_12(%a3),25(%a1)
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,(%a1)
	move.w %d3,2(%a1)
	move.w %a2,4(%a1)
	add.w %d3,%d5
	move.w %d5,6(%a1)
	move.l -1222(%a5),8(%a1)
	clr.l 12(%a1)
	move.w %d1,16(%a1)
	clr.w 18(%a1)
	move.w %d2,20(%a1)
	move.w %d3,22(%a1)
	clr.b 24(%a1)
	move.l #1048576,26(%a1)
	clr.l 30(%a1)
	move.l -1202(%a5),%a2
	addq.l #1,4088(%a2)
.L4202:
	addq.l #4,-1234(%a5)
	move.l -1190(%a5),%a3
	cmp.l -1234(%a5),%a3
	jne .L3611
	jra .L4197
.L4171:
	move.l -1222(%a5),%a1
	add.l %d1,%a1
	move.l -1222(%a5),%a0
	clr.l %d0
.L3618:
	cmp.b #12,(%a0)
	jeq .L3872
.L4198:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3617
	cmp.b #12,(%a0)
	jne .L4198
.L3872:
	move.l %d0,%d1
	move.l -1178(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1094(%a5)
	move.l -1094(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L4199
.L3873:
	move.l -1222(%a5),%a0
	clr.l -1230(%a5)
	clr.l %d0
	clr.l %d5
	move.l %a0,%d6
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3619
.L3874:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d7
	jne .L3630
	jra .L4200
.L4172:
	sub.l %a1,%d5
	move.l %d6,%a0
	add.l %a1,%d6
	clr.b %d2
	jra .L3619
.L4195:
	move.w %d2,%d6
	asr.w #4,%d6
	move.w %d2,%d4
	add.w #15,%d4
	asr.w #4,%d4
	add.w %a2,%d4
	move.l -1134(%a5),%a0
.L3660:
	cmp.w (%a0),%d4
	jle .L3661
	cmp.w 4(%a0),%d6
	jge .L3661
	move.w %d3,%d7
	add.w %d5,%d7
	cmp.w 2(%a0),%d7
	jle .L3661
	cmp.w 6(%a0),%d3
	jge .L3661
	move.w 22(%a0),%d3
	sub.w %d5,%d3
.L3661:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3660
	move.l -1234(%a5),%a3
	move.b 2(%a3),%d4
	move.l -1226(%a5),%a3
	cmp.b 338(%a3),%d4
	jne .L4201
.L3879:
	move.w #338,%a0
	clr.l -1214(%a5)
	jra .L3663
.L4196:
	moveq #1,%d3
	move.l -1214(%a5),%a3
	move.b g_anon_f1cab60a0f9b7a02b035e3376313199b_12(%a3),25(%a1)
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,(%a1)
	move.w %d3,2(%a1)
	move.w %a2,4(%a1)
	add.w %d3,%d5
	move.w %d5,6(%a1)
	move.l -1222(%a5),8(%a1)
	clr.l 12(%a1)
	move.w %d1,16(%a1)
	clr.w 18(%a1)
	move.w %d2,20(%a1)
	move.w %d3,22(%a1)
	clr.b 24(%a1)
	move.l #1048576,26(%a1)
	clr.l 30(%a1)
	move.l -1202(%a5),%a2
	addq.l #1,4088(%a2)
	jra .L4202
.L3891:
	moveq #11,%d2
	jra .L3697
.L3870:
	clr.l %d0
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3575
	jra .L3577
.L3888:
	move.l -1214(%a5),%a0
	clr.l -1226(%a5)
	clr.l %d0
	clr.l %d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d1
	jra .L3685
.L4163:
	tst.b %d0
	jne .L3699
	cmp.l -1122(%a5),%d5
	jeq .L3699
	move.l %a6,-1130(%a5)
	move.l -1170(%a5),%a6
.L3704:
	move.l -1122(%a5),%a0
	addq.l #4,-1122(%a5)
	move.l -1122(%a5),%a1
	move.l -4(%a1),%d1
	cmp.l %d7,%d1
	jcc .L3702
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	cmp.w 12(%a6,%d0.l),%d2
	jle .L3894
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l -1122(%a5),%d5
	jne .L3704
	move.l -1130(%a5),%a6
	jra .L3699
.L4187:
	tst.b 38(%a0)
	jne .L3807
	cmp.w #16,32(%a0)
	jne .L3807
	cmp.w 34(%a0),%d1
	jne .L3807
	cmp.w 36(%a0),%d3
	jne .L3807
	move.l 12(%a0),%d4
	move.l 20(%a0),%d3
	move.l 24(%a0),-1174(%a5)
	move.l 28(%a0),%a3
	move.l -1174(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1210(%a5)
.L3808:
	move.w 20(%a6),%d5
	clr.l %d2
	move.w 22(%a6),%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1174(%a5),-(%sp)
	move.l -1210(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1182(%a5),-(%sp)
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip,%a4
	jsr (%a4)
	lea (32,%sp),%sp
	clr.l %d0
	move.b -1069(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	addq.w #1,%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1174(%a5),-(%sp)
	move.l -1210(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	jra .L3799
.L4193:
	move.w -1130(%a5),%d2
	sub.w -1228(%a5),%d2
	cmp.w -1210(%a5),%d2
	jge .L3644
	move.w -1210(%a5),%d2
.L3644:
	cmp.w %d2,%d0
	jge .L3645
	move.w %d0,%d2
.L3645:
	move.w %a3,%d0
	lsl.w #1,%d0
	add.w %a3,%d0
	lsl.w #2,%d0
	sub.w %a3,%d0
	move.w %d0,%d5
	add.w #14,%d5
	moveq #46,%d3
	sub.w %d0,%d3
	jra .L3646
.L3895:
	move.l %d5,-1122(%a5)
.L4140:
	sub.l %a6,%a6
	jra .L3699
.L3786:
	move.l -1226(%a5),%a3
	move.l 246(%a3),%a1
	move.l %a1,%d0
	add.l #1280,%d0
.L3788:
	cmp.l #g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_8,(%a1)
	jeq .L4203
.L3805:
	lea (40,%a1),%a1
	cmp.l %d0,%a1
	jne .L3788
	pea 20.w
	move.l -1142(%a5),-(%sp)
	lea (-1050,%a5),%a0
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1049(%a5)
	jeq .L3799
	move.l -1048(%a5),%a0
	clr.l %d1
	move.w -1212(%a5),%d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsr.l #4,%d0
	move.l %d0,%a1
	moveq #15,%d2
	add.l %d0,%d2
	and.l #31,%d2
	moveq #-1,%d0
	move.l %d0,%d5
	lsr.l %d2,%d5
	not.l %d5
	moveq #16,%d2
	sub.l %a1,%d2
	and.l #31,%d2
	move.l %d0,%d4
	lsr.l %d2,%d4
	and.l %d4,%d5
	and.l #1431655764,%d5
	move.l %d5,(%a0)
	move.l %d1,%d2
	lsl.l #3,%d2
	sub.l %d1,%d2
	bfextu %d2{#1:#27},%d2
	moveq #15,%d1
	add.l %d2,%d1
	moveq #31,%d6
	and.l %d6,%d1
	move.l %d0,%d4
	lsr.l %d1,%d4
	not.l %d4
	moveq #16,%d1
	sub.l %d2,%d1
	and.l %d6,%d1
	move.l %d0,%d2
	lsr.l %d1,%d2
	and.l %d2,%d4
	and.l #-1431655766,%d4
	move.l %d4,4(%a0)
	move.l -1214(%a5),%d2
	lsr.l #1,%d2
	move.l %d2,%a1
	moveq #15,%d1
	add.l %d2,%d1
	and.l %d6,%d1
	move.l %d0,%d2
	lsr.l %d1,%d2
	not.l %d2
	moveq #16,%d1
	sub.l %a1,%d1
	and.l %d6,%d1
	lsr.l %d1,%d0
	and.l %d2,%d0
	and.l #1431655764,%d0
	move.l %d0,8(%a0)
	move.l %d4,12(%a0)
	move.l %d5,16(%a0)
	move.l -1226(%a5),%a3
	move.l 262(%a3),%d1
	cmp.l %d1,%d6
	jcs .L3803
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l 246(%a3),%a1
	add.l %d0,%a1
	move.l #g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_8,(%a1)
	moveq #16,%d0
	swap %d0
	or.w %d3,%d0
	move.l %d0,32(%a1)
	clr.l 36(%a1)
	move.l %a0,12(%a1)
	clr.l 16(%a1)
	move.l %a0,20(%a1)
	moveq #2,%d1
	move.l %d1,24(%a1)
	moveq #5,%d2
	move.l %d2,28(%a1)
	moveq #4,%d1
	move.w #5,%a1
	moveq #2,%d0
.L3806:
	pea 17.w
	clr.l %d2
	move.w 22(%a6),%d2
	move.l %d2,-(%sp)
	move.w 20(%a6),%d2
	move.l %d2,-(%sp)
	move.l %a1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a0,-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3799
.L4203:
	tst.b 38(%a1)
	jne .L3805
	cmp.w #16,32(%a1)
	jne .L3805
	cmp.w 34(%a1),%d3
	jne .L3805
	tst.w 36(%a1)
	jne .L3805
	move.l 12(%a1),%a0
	move.l 24(%a1),%d0
	move.l 28(%a1),%a1
	move.l %d0,%d1
	add.l %d1,%d1
	pea 17.w
	clr.l %d2
	move.w 22(%a6),%d2
	move.l %d2,-(%sp)
	move.w 20(%a6),%d2
	move.l %d2,-(%sp)
	move.l %a1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a0,-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3799
.L3896:
	clr.l %d3
	jra .L3709
.L4192:
	move.l -1234(%a5),%a2
	move.b 2(%a2),%d2
	move.l -1226(%a5),%a0
	addq.l #6,%a0
	clr.l %d0
	move.l -1114(%a5),%a1
.L3637:
	cmp.b 12(%a0),%d2
	jeq .L4204
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3637
	move.w -1154(%a5),%a1
	move.w #60,%a2
	move.w -1228(%a5),%d0
	addq.w #2,%d0
	move.w %d0,%d2
	moveq #15,%d5
	lsr.w %d5,%d2
	add.w %d0,%d2
	asr.w #1,%d2
	move.w %a1,%a0
	sub.w %d2,%a0
	move.w -1210(%a5),%d6
	cmp.w %a0,%d6
	jle .L4129
.L4221:
	move.w %a3,%d2
	lsl.w #1,%d2
	add.w %a3,%d2
	lsl.w #2,%d2
	move.w %d2,%d6
	sub.w %a3,%d6
	move.w %d6,%d5
	add.w #14,%d5
	move.w %a2,%d3
	sub.w %d5,%d3
	move.w -1210(%a5),%d2
.L3860:
	tst.l -1150(%a5)
	jeq .L3878
	moveq #5,%d4
	cmp.l -1122(%a5),%d4
	jcc .L3657
	move.l -1150(%a5),%a3
	clr.w %d7
	move.b 5(%a3),%d7
.L3649:
	move.w %d0,%a1
	add.w %d2,%a1
	move.l -1226(%a5),%a3
	move.w 10(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3658
	add.w #-9,%d0
	cmp.w %a1,%d0
	jge .L3658
	move.l -1226(%a5),%a3
	move.w 14(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jls .L4205
	cmp.w #16,%d0
	jhi .L4206
.L3670:
	muls.w %d7,%d0
	lsr.w #4,%d0
	move.l -1226(%a5),%a3
	move.w 12(%a3),%a0
	sub.w %d0,%a0
	moveq #-17,%d0
	sub.w %d6,%d0
	move.w %d0,%d4
	add.w %a0,%d4
	move.w %a0,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3658
	move.w %a2,%d0
	cmp.w %a0,%d0
	jle .L3658
	move.w %d4,%d3
.L3658:
	cmp.b #1,-1198(%a5)
	jeq .L3646
	tst.l -1146(%a5)
	jeq .L3882
	moveq #5,%d4
	cmp.l -1110(%a5),%d4
	jcc .L3657
	move.l -1146(%a5),%a2
	clr.w %d7
	move.b 5(%a2),%d7
.L3672:
	move.l -1226(%a5),%a3
	move.w 26(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3673
	add.w #-9,%d0
	cmp.w %a1,%d0
	jlt .L4207
.L3673:
	cmp.b #2,-1198(%a5)
	jeq .L3646
	tst.l -1118(%a5)
	jeq .L3884
	moveq #5,%d0
	cmp.l -1102(%a5),%d0
	jcc .L3657
	move.l -1118(%a5),%a2
	clr.w %d7
	move.b 5(%a2),%d7
.L3676:
	move.l -1226(%a5),%a3
	move.w 42(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3677
.L4237:
	add.w #-9,%d0
	cmp.w %a1,%d0
	jge .L3677
	move.w 46(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jls .L4208
	cmp.w #16,%d0
	jhi .L4209
.L3679:
	muls.w %d7,%d0
	lsr.w #4,%d0
	move.l -1226(%a5),%a2
	move.w 44(%a2),%a0
	sub.w %d0,%a0
	move.w %d3,%d4
	add.w %d5,%d4
	move.w %a0,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3677
	moveq #-17,%d0
	sub.w %d6,%d0
	add.w %a0,%d0
	cmp.w %a0,%d4
	jle .L3677
	move.w %d0,%d3
.L3677:
	cmp.b #3,-1198(%a5)
	jeq .L3646
	tst.l -1106(%a5)
	jeq .L3886
	moveq #5,%d0
	cmp.l -1098(%a5),%d0
	jcc .L3657
	move.l -1106(%a5),%a2
	clr.w %d7
	move.b 5(%a2),%d7
.L3680:
	move.l -1226(%a5),%a3
	move.w 58(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3646
	add.w #-9,%d0
	cmp.w %a1,%d0
	jge .L3646
	move.w 62(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jls .L4210
	cmp.w #16,%d0
	jhi .L4211
.L3682:
	muls.w %d7,%d0
	lsr.w #4,%d0
	move.l -1226(%a5),%a2
	move.w 60(%a2),%a0
	sub.w %d0,%a0
	move.w %d3,%a1
	add.w %d5,%a1
	move.w %a0,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3646
	moveq #-17,%d0
	sub.w %d6,%d0
	add.w %a0,%d0
	move.w %a1,%d4
	cmp.w %a0,%d4
	jle .L3646
	move.w %d0,%d3
	jra .L3646
.L3536:
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_36,-336(%a5)
	moveq #7,%d2
	move.l %d2,-332(%a5)
	move.w 598(%a4),%d4
	add.w #160,%d4
	move.w %d4,-328(%a5)
	move.w #10,-326(%a5)
	clr.b -324(%a5)
	move.l 558(%a4),%a0
	moveq #15,%d5
	cmp.l 562(%a4),%d5
	jcc .L3544
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #2,%d2
	move.l %d2,-1158(%a5)
	lea (-322,%a5),%a0
	move.w #23,%a1
	jra .L3863
.L3901:
	moveq #11,%d3
	muls.l %d3,%d1
	move.l %d1,-1110(%a5)
	moveq #16,%d4
	add.l %d1,%d4
	move.l %d4,-1106(%a5)
	muls.l -1210(%a5),%d4
	move.l %d4,-1134(%a5)
	move.l %d4,%d0
	add.l %d0,%d0
	moveq #2,%d5
	or.l %d0,%d5
	move.l %d5,-(%sp)
	move.l -1142(%a5),-(%sp)
	lea (-1044,%a5),%a0
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1138(%a5)
	addq.l #8,%sp
	jeq .L3799
	jra .L4212
.L3880:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1214(%a5)
	jra .L3663
.L3897:
	clr.l %d4
	clr.l %d0
	jra .L3741
.L3743:
	move.l -1202(%a5),%a2
	move.l 1360(%a2),-1214(%a5)
	move.l -1198(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1102(%a5)
	tst.l -1214(%a5)
	jeq .L3746
	move.l -1214(%a5),%d0
	lsl.l #4,%d0
	add.l -1214(%a5),%d0
	add.l %d0,%d0
	add.l %a2,%d0
	move.l %d0,-1194(%a5)
	move.l 330(%a4),-1186(%a5)
	move.l 334(%a4),-1210(%a5)
	move.l 318(%a4),-1158(%a5)
	move.l -1186(%a5),%d2
	muls.l -1210(%a5),%d2
	move.l %d2,-1234(%a5)
	move.l -1186(%a5),%d3
	lsl.l #6,%d3
	move.l %d3,-1190(%a5)
	move.l -1198(%a5),%a2
	lea (2736,%a2),%a2
	move.l %a2,-1230(%a5)
	sub.l %a3,%a3
	move.l -1202(%a5),%a2
	clr.l -1214(%a5)
	move.l %d7,-1150(%a5)
	move.l -1230(%a5),-1138(%a5)
	move.l %a4,-1142(%a5)
.L3747:
	move.l -1198(%a5),%a0
	move.l 4088(%a0),%d3
	cmp.l %a3,%d3
	jls .L3750
	move.w 20(%a2),%d2
	move.l -1138(%a5),%a1
	cmp.w 12(%a1),%d2
	jeq .L4213
.L3751:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l -1198(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.l -1102(%a5),%a0
.L3754:
	cmp.w 20(%a0),%d2
	jeq .L4214
.L3755:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3754
.L3753:
	move.w (%a2),%a4
	move.w 2(%a2),%d7
	move.w 4(%a2),-1222(%a5)
	move.w 6(%a2),%d6
	move.w %a4,%d1
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L4215
	move.l -1182(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L4216
.L3763:
	asr.w #4,%d0
	cmp.w -1222(%a5),%d0
	jle .L3764
	move.w -1222(%a5),%d0
.L3764:
	move.w %d7,%a0
	tst.w %d7
	jlt .L4217
	move.w %d6,%a1
	cmp.w #179,%d6
	jgt .L3898
.L4228:
	move.w %d6,%d3
.L3766:
	cmp.w %d1,%d0
	jle .L3759
	move.w %a1,%d2
	cmp.w %a0,%d2
	jgt .L4218
.L3759:
	lea (34,%a2),%a2
	addq.l #1,%a3
	moveq #34,%d6
	add.l %d6,-1138(%a5)
	cmp.l -1194(%a5),%a2
	jne .L3747
	move.l -1150(%a5),%d7
	move.l -1142(%a5),%a4
	jra .L3746
.L3906:
	clr.l -1234(%a5)
	move.w #56,-1226(%a5)
	clr.w %d6
	jra .L3842
.L3905:
	clr.b -1230(%a5)
	jra .L3841
.L3792:
	move.l -1214(%a5),%d6
	add.l %d6,%d6
	move.l -1194(%a5),%d5
	muls.l %d6,%d5
	move.l %d5,%a3
	move.l -1190(%a5),-1186(%a5)
	move.l -1186(%a5),%d0
	or.l %d2,%d0
	cmp.l #2097151,%d0
	jhi .L3798
	move.b -1203(%a5),%d0
	and.b #1,%d0
	jne .L3798
	move.l %d5,-(%sp)
	move.l -1142(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3799
	move.l -1054(%a5),-1222(%a5)
.L3800:
	lsl.w #3,%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1214(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1190(%a5)
	move.l -1194(%a5),%d0
	lsl.l #6,%d0
	or.w -1212(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1246(%a5),%a0
	move.l -1242(%a5),%a1
	move.l %a0,-1210(%a5)
	move.l %a1,-1206(%a5)
	move.l -1190(%a5),%a4
.L3801:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jeq .L3802
.L4219:
	move.l %a4,14676040
	move.l -1222(%a5),14676052
	move.w %a3,14676056
	moveq #1,%d5
	moveq #3,%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jne .L4219
.L3802:
	move.l -1210(%a5),%d5
	move.l -1206(%a5),%d6
	move.l %d5,-1246(%a5)
	move.l %d6,-1242(%a5)
	clr.w 14676064
	move.l -1222(%a5),14676040
	move.l -1222(%a5),14676052
	move.w %a3,14676056
	move.l -1226(%a5),%a3
	move.l 262(%a3),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3803
	move.w %d0,%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l 246(%a3),%a0
	move.l %d2,(%a0,%d0.l)
	move.l %d5,32(%a0,%d0.l)
	move.l %d6,36(%a0,%d0.l)
	move.l %d4,12(%a0,%d0.l)
	move.l -1186(%a5),16(%a0,%d0.l)
	move.l -1222(%a5),20(%a0,%d0.l)
	move.l -1214(%a5),24(%a0,%d0.l)
	move.l -1194(%a5),28(%a0,%d0.l)
	move.l %d4,-880(%a5)
	move.l -1186(%a5),-876(%a5)
	move.l -1222(%a5),-872(%a5)
	move.l -1214(%a5),-868(%a5)
	move.l -1194(%a5),-864(%a5)
	clr.l %d0
	move.w 22(%a6),%d0
	move.l %d0,-(%sp)
	move.w 20(%a6),%d0
	move.l %d0,-(%sp)
	pea -880(%a5)
	move.l -1182(%a5),-(%sp)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3799
.L3878:
	moveq #50,%d7
	jra .L3649
.L4204:
	lsl.l #4,%d0
	lea -726(%a5,%d0.l),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L4220
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3657
	clr.w %d3
	move.b 5(%a0),%d3
.L3639:
	move.l -1226(%a5),%a2
	lea 6(%a2,%d0.l),%a0
	move.w 4(%a0),%a1
	move.w 6(%a0),%d4
	subq.w #3,%d4
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jhi .L3652
.L4231:
	moveq #8,%d0
.L3653:
	muls.w %d3,%d0
	lsr.w #4,%d0
	move.w %d4,%a2
	sub.w %d0,%a2
.L4232:
	move.w -1228(%a5),%d0
	addq.w #2,%d0
	move.w %d0,%d2
	moveq #15,%d5
	lsr.w %d5,%d2
	add.w %d0,%d2
	asr.w #1,%d2
	move.w %a1,%a0
	sub.w %d2,%a0
	move.w -1210(%a5),%d6
	cmp.w %a0,%d6
	jgt .L4221
.L4129:
	move.w -1130(%a5),%d2
	sub.w -1228(%a5),%d2
	cmp.w -1210(%a5),%d2
	jlt .L4222
	cmp.w %a0,%d2
	jgt .L4223
.L3648:
	move.w %a3,%d3
	lsl.w #1,%d3
	add.w %a3,%d3
	lsl.w #2,%d3
	move.w %d3,%d6
	sub.w %a3,%d6
	move.w %d6,%d5
	add.w #14,%d5
	move.w %a2,%d3
	sub.w %d5,%d3
	jra .L3860
.L3809:
	move.l -1214(%a5),%d3
	add.l %d2,%d3
	clr.l %d0
.L3811:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L4224
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3811
	move.l -1214(%a5),-(%sp)
	move.l %d2,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l -1222(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,-1146(%a5)
.L3815:
	clr.l %d1
	move.l %d2,%d4
	move.l -1214(%a5),%d5
.L3820:
	move.l %d4,%a0
	clr.l %d0
.L3821:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L4225
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3821
.L4142:
	move.l -1146(%a5),%d0
	addq.l #2,%d0
	bftst %d0{#28:#4}
	sne %d3
	extb.l %d3
	lsr.l #4,%d0
	sub.l %d3,%d0
	move.l %d0,-1174(%a5)
	add.l %d0,%d0
	move.l %d0,-1210(%a5)
	jra .L3810
.L4179:
	moveq #2,%d4
	move.l %d4,-1210(%a5)
	jra .L3793
.L4182:
	clr.l %d0
	move.l -1234(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1226(%a5),%d1
	jra .L3845
.L4156:
	and.l #255,%d0
	move.l %d0,%a2
	moveq #9,%d1
	cmp.l %a6,%d1
	jcc .L3544
	move.l -1234(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a6,%d0
	jhi .L3589
	moveq #1,%d6
	move.l %d5,%a1
	move.l -1202(%a5),%a3
	move.l %a0,-1222(%a5)
	move.l %a4,-1226(%a5)
.L3587:
	move.l %a6,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3589
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3590
	move.l -1222(%a5),%a0
	add.l %d0,%a0
	clr.l %d1
	move.b 12(%a0),%d1
	moveq #24,%d4
	lsl.l %d4,%d1
	clr.l %d0
	move.b 13(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	clr.l %d4
	move.b 14(%a0),%d4
	lsl.l #8,%d4
	or.l %d0,%d4
	clr.l %d0
	move.b 10(%a0),%d0
	lsl.l #8,%d0
	or.b 11(%a0),%d0
	move.l %d0,%a4
	clr.l %d1
	move.b 8(%a0),%d1
	lsl.l #8,%d1
	or.b 9(%a0),%d1
	clr.l %d2
	move.b 6(%a0),%d2
	lsl.l #8,%d2
	or.b 7(%a0),%d2
	clr.l %d3
	move.b 4(%a0),%d3
	lsl.l #8,%d3
	or.b 5(%a0),%d3
	move.b 3(%a0),-1234(%a5)
	move.b 2(%a0),%d7
	move.b 1(%a0),%d5
	move.b (%a0),-1230(%a5)
	move.w %a1,%d0
	ext.l %d0
	lsl.l #4,%d0
	or.b 15(%a0),%d4
	move.l %d4,4092(%a3,%d0.l)
	move.w %d3,4096(%a3,%d0.l)
	move.w %d2,4098(%a3,%d0.l)
	move.w %d1,4100(%a3,%d0.l)
	move.b -1230(%a5),4102(%a3,%d0.l)
	move.b %d5,4103(%a3,%d0.l)
	move.b %d7,4104(%a3,%d0.l)
	move.b -1234(%a5),4105(%a3,%d0.l)
	move.w %a4,4106(%a3,%d0.l)
	move.l 4732(%a3),%a1
	addq.l #1,%a1
	move.l %a1,4732(%a3)
.L3590:
	cmp.l %a2,%d6
	jeq .L4226
.L3588:
	move.l -1222(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	move.l %d6,%d1
	lsl.l #4,%d1
	add.l %d1,%d0
	addq.l #1,%d6
	cmp.l %a6,%d0
	jls .L3587
.L3589:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4214:
	move.w 22(%a2),%d0
	cmp.w 22(%a0),%d0
	jne .L3755
	move.l 8(%a0),%d1
	cmp.l 8(%a2),%d1
	jne .L3755
	move.l 12(%a0),%d3
	cmp.l 12(%a2),%d3
	jne .L3755
	move.w 16(%a2),%d4
	cmp.w 16(%a0),%d4
	jne .L3755
	move.w 18(%a2),%d5
	cmp.w 18(%a0),%d5
	jne .L3755
	move.b 24(%a0),%d1
	move.b 24(%a2),%d0
	cmp.b #1,%d1
	jls .L4227
	cmp.b #1,%d0
	jls .L3755
	cmp.b %d1,%d0
	jne .L3755
	cmp.b #4,%d1
	jeq .L3757
.L3758:
	move.b 32(%a0),%d7
	cmp.b 32(%a2),%d7
	jne .L3755
	move.w 26(%a2),%d0
	cmp.w 26(%a0),%d0
	jne .L3755
	move.w 28(%a2),%d1
	cmp.w 28(%a0),%d1
	jne .L3755
	move.w 30(%a2),%d3
	cmp.w 30(%a0),%d3
	jne .L3755
	move.w (%a2),%d4
	cmp.w (%a0),%d4
	jne .L3755
	move.w 2(%a2),%d5
	cmp.w 2(%a0),%d5
	jne .L3755
	move.w 4(%a2),%d6
	cmp.w 4(%a0),%d6
	jne .L3755
	move.w 6(%a2),%d7
	cmp.w 6(%a0),%d7
	jeq .L3759
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3754
	jra .L3753
.L4216:
	add.w #15,%d0
	jra .L3763
.L4217:
	sub.l %a0,%a0
	move.w %d6,%a1
	cmp.w #179,%d6
	jle .L4228
.L3898:
	move.w #180,%a1
	move.w %a1,%d3
	jra .L3766
.L4215:
	clr.w %d1
	move.l -1182(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3763
	jra .L4216
.L4218:
	tst.l -1186(%a5)
	jeq .L3744
	move.w %d0,%a1
	sub.w %d1,%a1
	move.w %a0,%d2
	ext.l %d2
	move.l #1024,%d5
	divu.l -1186(%a5),%d5
	move.w %d3,%d4
	sub.w %a0,%d4
	and.l #65535,%d4
	add.l %d2,%d4
	move.l %a1,%d0
	add.l %d0,%d0
	move.w -1208(%a5),%a6
	sub.w %d0,%a6
	move.l -1182(%a5),%a0
	move.l 16(%a0),%d3
	move.w %d3,%a0
	sub.w %d0,%a0
	move.w %a0,-1174(%a5)
	move.w %d1,%d0
	lsl.w #1,%d0
	and.l #65535,%d0
	move.l -1158(%a5),%d1
	add.l %d0,%d1
	move.l -1182(%a5),%a0
	muls.l 12(%a0),%d3
	move.l %d3,-1230(%a5)
	move.l (%a0),%d3
	add.l %d0,%d3
	move.w %a1,%d0
	and.w #63,%d0
	move.w %d0,-1224(%a5)
	move.w %a4,-1146(%a5)
	move.l %a3,%a4
	move.l %a2,%a3
	move.w %d7,-1134(%a5)
	move.w %d6,-1130(%a5)
	move.l -1190(%a5),%d6
	move.w -1174(%a5),%d7
	move.l %d1,%a2
	move.l %d3,-1174(%a5)
.L3768:
	move.l %d4,%d3
	sub.l %d2,%d3
	cmp.l %d3,%d5
	jcc .L3769
	move.l %d5,%d3
.L3769:
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #2544,14676032
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	move.w %a6,14676068
	move.w %d7,14676070
	move.l -1234(%a5),%d0
	muls.l %d2,%d0
	add.l %a2,%d0
	move.l %d0,14676048
	move.l -1230(%a5),%d0
	muls.l %d2,%d0
	add.l -1174(%a5),%d0
	move.l %d0,14676052
	move.l %d6,%d0
	muls.l %d3,%d0
	move.w -1224(%a5),%d1
	or.l %d1,%d0
	move.w %d0,14676056
	add.l %d3,%d2
	cmp.l %d4,%d2
	jcs .L3768
	move.l %a3,%a2
	move.l %a4,%a3
	move.w -1134(%a5),%d7
	move.w -1130(%a5),%d6
	moveq #39,%d2
	cmp.l -1214(%a5),%d2
	jcs .L3759
	move.w -1212(%a5),%d4
	move.w -1146(%a5),-660(%a5,%d4.w*8)
	move.w %d7,-658(%a5,%d4.w*8)
	move.w -1222(%a5),-656(%a5,%d4.w*8)
	move.w %d6,-654(%a5,%d4.w*8)
	move.l -340(%a5),%d5
	addq.l #1,%d5
	move.l %d5,-1214(%a5)
	move.l %d5,-340(%a5)
	jra .L3759
.L4213:
	move.w 22(%a2),%d0
	cmp.w 14(%a1),%d0
	jne .L3751
	move.l (%a1),%d1
	cmp.l 8(%a2),%d1
	jne .L3751
	move.l 4(%a1),%d4
	cmp.l 12(%a2),%d4
	jne .L3751
	move.l %a2,-(%sp)
	pea -8(%a1)
	jsr (f__RNvXsj_NtCs3dlSpZns4vv_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0)
	addq.l #8,%sp
	tst.b %d0
	jne .L3759
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l -1198(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.l -1102(%a5),%a0
	jra .L3754
.L4162:
	tst.b %d0
	jne .L3871
	clr.b -1198(%a5)
	jra .L3603
.L4207:
	move.w 30(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jhi .L3674
	moveq #8,%d0
.L3675:
	muls.w %d7,%d0
	lsr.w #4,%d0
	move.l -1226(%a5),%a2
	move.w 28(%a2),%a0
	sub.w %d0,%a0
	move.w %d3,%d4
	add.w %d5,%d4
	move.w %a0,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3673
	moveq #-17,%d0
	sub.w %d6,%d0
	add.w %a0,%d0
	cmp.w %a0,%d4
	jle .L3673
	move.w %d0,%d3
	jra .L3673
.L4223:
	move.w %a0,%d2
	move.w %a3,%d3
	lsl.w #1,%d3
	add.w %a3,%d3
	lsl.w #2,%d3
	move.w %d3,%d6
	sub.w %a3,%d6
	move.w %d6,%d5
	add.w #14,%d5
	move.w %a2,%d3
	sub.w %d5,%d3
	jra .L3860
.L4222:
	move.w -1210(%a5),%d2
	cmp.w %a0,%d2
	jle .L3648
	jra .L4223
.L4206:
	moveq #16,%d0
	jra .L3670
.L4205:
	moveq #8,%d0
	jra .L3670
.L3827:
	move.l -1238(%a5),%a3
	add.l -1190(%a5),%a3
	move.l %a3,-1238(%a5)
	tst.b %d4
	jeq .L3689
	move.l %a1,%a3
	move.l %a1,%d5
	add.l %d0,%d5
	move.l %a1,%a0
	sub.l %a1,%a1
.L3832:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3904
	and.l #255,%d0
	move.l -1238(%a5),%a4
	add.l %d0,%a4
.L3831:
	clr.l %d0
	move.b (%a4),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d5,%a0
	jne .L3832
	move.l -1146(%a5),%d0
	addq.l #1,%d0
	tst.l %a1
	jne .L3833
	move.w #1,%a1
.L3833:
	sub.l %a1,%d0
	lsr.l #1,%d0
	move.l %d0,%a4
	move.l -1146(%a5),%d2
	move.l %d7,-1246(%a5)
.L3834:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3835
.L4230:
	clr.l %d1
	move.b %d0,%d1
	move.l -1238(%a5),%a0
	clr.l %d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d2,%a0
	jhi .L3836
	tst.b %d0
	jne .L4229
.L3838:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jeq .L3836
.L4148:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcs .L4230
.L3835:
	move.l -1238(%a5),%a1
	clr.l %d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d2,%d0
	jhi .L3836
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L4148
	jra .L3836
.L3828:
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1134(%a5),%d3
	add.l -1130(%a5),%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	clr.w 14676068
	clr.w 14676066
	clr.w 14676064
	clr.w 14676070
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l #14676048,%a3
	move.l -1130(%a5),(%a3)
	move.l #14676044,%a4
	move.l -1130(%a5),(%a4)
	move.l #14676040,%a0
	move.l -1130(%a5),(%a0)
	move.l #14676052,%a1
	move.l %d3,(%a1)
	move.l -1106(%a5),%d5
	lsl.l #6,%d5
	move.l -1174(%a5),%d0
	or.l %d5,%d0
	move.l #14676056,%a0
	move.w %d0,(%a0)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.l %d3,(%a3)
	move.l -1210(%a5),%d0
	add.l %d3,%d0
	move.l %d0,(%a4)
	move.l -1174(%a5),%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	move.l #14676040,%a1
	move.l %d0,(%a1)
	move.l #14676052,%a3
	move.l %d3,(%a3)
	move.l %d5,%d0
	add.l #65408,%d0
	or.l -1174(%a5),%d0
	move.l #14676056,%a0
	move.w %d0,(%a0)
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	move.l -1226(%a5),%a3
	move.l 262(%a3),%d1
	moveq #31,%d0
	cmp.l %d1,%d0
	jcs .L3803
	move.w #14,%a3
	add.l -1110(%a5),%a3
	move.l -1210(%a5),%d4
	add.l -1130(%a5),%d4
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l -1226(%a5),%a1
	move.l 246(%a1),%a0
	add.l %d0,%a0
	move.l %d2,(%a0)
	move.l -1214(%a5),%d0
	swap %d0
	clr.w %d0
	moveq #16,%d1
	swap %d1
	or.b -1114(%a5),%d1
	move.l %d1,32(%a0)
	move.l %d0,36(%a0)
	move.l %d4,12(%a0)
	clr.l 16(%a0)
	move.l %d3,20(%a0)
	move.l -1174(%a5),24(%a0)
	move.l %a3,28(%a0)
	move.w 20(%a6),%d5
	clr.l %d2
	move.w 22(%a6),%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1174(%a5),-(%sp)
	move.l -1210(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1182(%a5),-(%sp)
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit5strip,%a4
	jsr (%a4)
	lea (32,%sp),%sp
	clr.l %d0
	move.b -1069(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	addq.w #1,%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1174(%a5),-(%sp)
	move.l -1210(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	jra .L3799
.L4229:
	move.l %a4,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	move.l -1210(%a5),-(%sp)
	move.l %a4,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	add.l -1154(%a5),%d0
	move.l -1130(%a5),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l -1246(%a5),%d0
	move.l -1238(%a5),%a1
	pea (%a1,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L4148
	jra .L3836
.L3886:
	moveq #50,%d7
	jra .L3680
.L4220:
	moveq #50,%d3
	move.l -1226(%a5),%a2
	lea 6(%a2,%d0.l),%a0
	move.w 4(%a0),%a1
	move.w 6(%a0),%d4
	subq.w #3,%d4
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jls .L4231
.L3652:
	cmp.w #16,%d0
	jls .L3653
	moveq #16,%d0
	muls.w %d3,%d0
	lsr.w #4,%d0
	move.w %d4,%a2
	sub.w %d0,%a2
	jra .L4232
.L4161:
	clr.l %d0
	move.b 186(%a4),%d0
	move.l %d0,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -1010(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -998(%a5),%d6
	move.b %d6,%d2
	add.b -997(%a5),%d2
	move.b %d2,-1230(%a5)
	move.b 70(%a4),%d0
	lea (16,%sp),%sp
	cmp.b #4,%d0
	jhi .L3540
	lea (6,%a4),%a6
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a6,%d0
	move.w 598(%a4),-1234(%a5)
	move.w -1234(%a5),%d7
	add.w #320,%d7
	move.w %d7,-1226(%a5)
	move.b 187(%a4),%d7
	move.l 538(%a4),-1178(%a5)
	move.w -1234(%a5),%a2
	addq.w #2,%a2
	move.w %a2,-1186(%a5)
	move.w -1234(%a5),%d2
	add.w #318,%d2
	move.w %d2,-1182(%a5)
	move.l %a4,-1202(%a5)
	clr.l -1158(%a5)
	clr.l %d3
	move.b -1230(%a5),%d3
	move.l %d3,-1190(%a5)
	move.l %d0,-1174(%a5)
.L3545:
	moveq #24,%d4
	cmp.l -1158(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1190(%a5),%d2
.L3546:
.L4046:
	tst.l %a2
	jeq .L3867
	cmp.b -1230(%a5),%d6
	jcc .L3867
	clr.l %d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L4233
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3551:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L4234
	cmp.b #-1,(%a0)
	jne .L3553
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3551
	move.b -1230(%a5),%d6
.L3547:
.L3867:
	move.l %a6,%a2
.L3557:
	cmp.l -1174(%a5),%a6
	jeq .L4235
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3867
	move.l 558(%a4),%d4
	move.l 562(%a4),%d5
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -932(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.b -918(%a5),-1202(%a5)
	move.w 8(%a2),-1222(%a5)
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -948(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.w 4(%a2),%d4
	lea (32,%sp),%sp
	cmp.w -1234(%a5),%d4
	sgt %d0
	neg.b %d0
	cmp.w -1226(%a5),%d4
	slt %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L3867
	tst.b %d3
	jeq .L3867
	move.w -944(%a5),%d1
	clr.l %d0
	move.b -1202(%a5),%d0
	mulu.w -1222(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1202(%a5)
.L3556:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1214(%a5)
	move.l %d1,-1198(%a5)
	move.l -1178(%a5),%a2
	move.l (%a2),%d5
	move.l 4(%a2),-1222(%a5)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea 1.w
	move.l -1222(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l #f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width,-1194(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	move.w -1186(%a5),%d3
	add.w %d0,%d3
	cmp.w %d3,%d4
	jlt .L3560
	move.w -1182(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3561
	move.w %d3,%d1
.L3561:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3560
	move.w %d4,%d3
.L3560:
	cmp.w #171,%d2
	jgt .L3868
	cmp.w #8,%d2
	jge .L3564
	moveq #8,%d2
.L3564:
	tst.l -1158(%a5)
	jne .L4236
.L3563:
	move.l -1214(%a5),(%a3)
	move.l -1198(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1158(%a5)
	lea (14,%a3),%a3
.L4241:
	moveq #24,%d4
	cmp.l -1158(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1190(%a5),%d2
	jra .L4046
.L3733:
	moveq #2,%d6
	cmp.l %a1,%d6
	jcc .L3737
	clr.l %d6
	move.b 2(%a0),%d6
	moveq #10,%d0
	lsl.l %d0,%d6
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	cmp.l %d6,%d1
	jcs .L3738
	sub.l %d6,%d1
	jra .L3740
.L3904:
	move.l -1238(%a5),%a4
	jra .L3831
.L3750:
	tst.l %d3
	jeq .L3753
	move.w 20(%a2),%d2
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l -1198(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.l -1102(%a5),%a0
	jra .L3754
.L4188:
	sub.l %d1,-1194(%a5)
	move.l -1186(%a5),%a1
	add.l %d1,-1186(%a5)
	clr.b -1150(%a5)
	jra .L3824
.L4189:
	move.b -1138(%a5),-1150(%a5)
	move.l -1186(%a5),%a1
	jra .L3829
.L4225:
	move.l %d5,%a1
	sub.l %d0,%a1
	move.l %d4,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d4,%d3
	add.l %d5,%d3
	cmp.l %d5,%d0
	jeq .L4142
	move.l %a0,%d4
	move.l %a1,%d5
	move.l %d4,%a0
	clr.l %d0
	jra .L3821
.L4226:
	move.l %a1,%d5
	move.l -1226(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3579
	move.l -1202(%a5),%a3
	lea (4092,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-980,%d3
.L3582:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3583:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3585
	subq.l #1,%d2
	pea 16.w
	move.l %a2,-(%sp)
	move.l %d3,-(%sp)
	jsr memcpy
	pea 16.w
	pea 16(%a2)
	move.l %a2,-(%sp)
	jsr memcpy
	pea 16.w
	move.l %d3,-(%sp)
	pea 16(%a2)
	jsr memcpy
	lea (-16,%a2),%a2
	lea (36,%sp),%sp
	tst.l %d2
	jne .L3583
.L3585:
	lea (16,%a3),%a3
	cmp.l %d5,%d4
	jeq .L3579
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3583
.L3882:
	moveq #50,%d7
	jra .L3672
.L3674:
	cmp.w #16,%d0
	jls .L3675
	moveq #16,%d0
	jra .L3675
.L3894:
	move.l %a0,%a6
	jra .L3699
.L3884:
	moveq #50,%d7
	move.l -1226(%a5),%a3
	move.w 42(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3677
	jra .L4237
.L4224:
	move.l -1214(%a5),%d5
	sub.l %d0,%d5
	move.l %d5,-1210(%a5)
	move.l %d2,%d5
	add.l %d0,%d5
	clr.l %d4
	move.b %d6,%d4
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l -1222(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width,%a3
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %d0,%a4
	tst.l -1210(%a5)
	jne .L4238
.L3813:
	move.l -1210(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1222(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %a4,-1146(%a5)
	cmp.l %a4,%d0
	jls .L3815
	move.l %d0,-1146(%a5)
	clr.l %d1
	move.l %d2,%d4
	move.l -1214(%a5),%d5
	jra .L3820
.L4235:
	cmp.w #2,222(%a4)
	jne .L3541
	movem.l -1288(%a5),#23804
	unlk %a5
	rts
.L4209:
	moveq #16,%d0
	jra .L3679
.L4208:
	moveq #8,%d0
	jra .L3679
.L4233:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3551
.L4180:
	move.l -1054(%a5),%d4
	move.l -1174(%a5),%d3
	add.l %d4,%d3
	move.l %d3,-1222(%a5)
	move.l %d5,%d0
	lsl.l #2,%d0
	add.l %d5,%d0
	add.l %d4,%d0
	move.l %d0,-1186(%a5)
	move.l -1174(%a5),-(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	move.l -1246(%a5),%a0
	move.l -1242(%a5),%a1
	move.l %a0,-1030(%a5)
	move.l %a1,-1026(%a5)
	move.l -1226(%a5),%a3
	move.l 266(%a3),%d3
	move.l %d6,-(%sp)
	move.l %d4,-(%sp)
	pea -1030(%a5)
	move.l -1194(%a5),-(%sp)
	move.l -1214(%a5),-(%sp)
	pea 5.w
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready7smaller,%a3
	jsr (%a3)
	move.l -1246(%a5),%d0
	move.l -1242(%a5),%d1
	move.l %d0,-1038(%a5)
	move.l %d1,-1034(%a5)
	lea (40,%sp),%sp
	move.l %d6,(%sp)
	move.l -1186(%a5),-(%sp)
	pea -1038(%a5)
	move.l -1194(%a5),-(%sp)
	move.l -1214(%a5),-(%sp)
	pea 3.w
	move.l -1190(%a5),-(%sp)
	move.l %d3,-(%sp)
	jsr (%a3)
	move.w -1208(%a5),%d3
	lea (32,%sp),%sp
	move.l -1210(%a5),-1214(%a5)
	move.l -1154(%a5),-1194(%a5)
	lsl.w #3,%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1214(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1190(%a5)
	move.l -1194(%a5),%d0
	lsl.l #6,%d0
	or.w -1212(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1246(%a5),%a0
	move.l -1242(%a5),%a1
	move.l %a0,-1210(%a5)
	move.l %a1,-1206(%a5)
	move.l -1190(%a5),%a4
	jra .L3801
.L4210:
	moveq #8,%d0
	jra .L3682
.L4238:
	move.l %d3,%d1
.L3814:
	move.l %d5,%a0
	clr.l %d0
.L3816:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L4239
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3816
	jra .L3813
.L4211:
	moveq #16,%d0
	jra .L3682
.L4239:
	move.l -1210(%a5),%d1
	sub.l %d0,%d1
	move.l %d1,-1194(%a5)
	add.l %d5,%d0
	move.l %d0,-1186(%a5)
	move.l %a1,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1222(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	cmp.l %a4,%d0
	jls .L3818
	move.l %d0,%a4
.L3818:
	move.l -1210(%a5),%d1
	add.l %d5,%d1
	tst.l -1194(%a5)
	jeq .L3899
	move.l -1194(%a5),-1210(%a5)
	move.l -1186(%a5),%d5
	move.l %d5,%a0
	clr.l %d0
	jra .L3816
.L3902:
	move.l %d2,%a1
	move.b -1138(%a5),-1150(%a5)
	clr.l %d0
	move.l %d2,-1186(%a5)
	clr.l -1194(%a5)
	jra .L3824
.L3553:
	move.b %d0,%d6
	moveq #0,%d5
	not.b %d5
	and.l %d1,%d5
	move.l %d5,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -860(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -850(%a5),%d0
	move.w -1234(%a5),%d1
	lea (16,%sp),%sp
	cmp.w %d1,%d0
	jle .L3554
	move.w %d0,%d1
.L3554:
	add.w -846(%a5),%d0
	cmp.w -1226(%a5),%d0
	jle .L3555
	move.w -1226(%a5),%d0
.L3555:
	cmp.w %d1,%d0
	jle .L4046
	tst.b %d3
	jeq .L4046
	move.w -844(%a5),%d3
	move.w %d3,%d2
	moveq #15,%d4
	lsr.w %d4,%d2
	add.w %d3,%d2
	asr.w #1,%d2
	add.w -848(%a5),%d2
	sub.w %d1,%d0
	move.w %d0,%d3
	lsr.w %d4,%d3
	add.w %d3,%d0
	asr.w #1,%d0
	add.w %d0,%d1
	and.l #65535,%d1
	move.l %d1,-1162(%a5)
	clr.l -1166(%a5)
	move.l -1166(%a5),%d0
	move.l -1162(%a5),%d1
	swap %d0
	swap %d1
	move.w %d1,%d0
	clr.w %d1
	move.l %d0,%d3
	or.w -852(%a5),%d3
	bfextu %d1{#0:#16},%d4
	move.w %d3,%d1
	jra .L3556
.L4183:
	cmp.b #1,%d6
	jhi .L3781
.L3783:
	move.b 25(%a0),%d4
	cmp.b 25(%a6),%d4
	jne .L3781
	cmp.b %d1,%d6
	jeq .L3784
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3780
	jra .L3773
.L4227:
	cmp.b #1,%d0
	jhi .L3755
.L3757:
	move.b 25(%a0),%d6
	cmp.b 25(%a2),%d6
	jne .L3755
	cmp.b %d1,%d0
	jeq .L3758
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3754
	jra .L3753
.L3899:
	move.l -1186(%a5),%d5
	clr.l -1210(%a5)
	jra .L3813
.L3798:
	move.l %a3,%d5
	lsl.l #3,%d5
	pea (%a3,%d5.l)
	move.l -1142(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3799
	move.l -1054(%a5),%d4
	add.l %d4,%d5
	move.l %d5,-1222(%a5)
	move.l %a3,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	add.l %d4,%d0
	move.l %d0,-1186(%a5)
	move.l -1246(%a5),%d0
	move.l -1242(%a5),%d1
	move.l %d0,-1030(%a5)
	move.l %d1,-1026(%a5)
	clr.l %d5
	move.w -1192(%a5),%d5
	move.l %d5,%d0
	lsl.l #2,%d0
	add.l %d5,%d0
	clr.l -1068(%a5)
	and.l #256,%d1
	move.l %d1,-1064(%a5)
	move.l -1068(%a5),%d1
	or.l -1064(%a5),%d1
	jne .L4240
	muls.l %d6,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	jsr memcpy
	move.l %a3,%d0
	add.l %d0,%d0
	pea (%a3,%d0.l)
	move.l -1190(%a5),-(%sp)
	move.l -1186(%a5),-(%sp)
	jsr memcpy
	lea (24,%sp),%sp
	lsl.w #3,%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1214(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1190(%a5)
	move.l -1194(%a5),%d0
	lsl.l #6,%d0
	or.w -1212(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1246(%a5),%a0
	move.l -1242(%a5),%a1
	move.l %a0,-1210(%a5)
	move.l %a1,-1206(%a5)
	move.l -1190(%a5),%a4
	jra .L3801
.L4240:
	move.l %d0,-(%sp)
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	lea mirror,%a3
	jsr (%a3)
	move.l %d5,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	pea (%a0,%d5.l)
	move.l %d6,-(%sp)
	move.l -1190(%a5),-(%sp)
	move.l -1186(%a5),-(%sp)
	jsr (%a3)
	lea (32,%sp),%sp
	lsl.w #3,%d3
	jsr f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1214(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1190(%a5)
	move.l -1194(%a5),%d0
	lsl.l #6,%d0
	or.w -1212(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1246(%a5),%a0
	move.l -1242(%a5),%a1
	move.l %a0,-1210(%a5)
	move.l %a1,-1206(%a5)
	move.l -1190(%a5),%a4
	jra .L3801
.L3868:
	move.w #172,%d2
	move.l -1214(%a5),(%a3)
	move.l -1198(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1158(%a5)
	lea (14,%a3),%a3
	jra .L4241
.L4236:
	addq.w #4,%d0
	move.w %d0,-1210(%a5)
.L3565:
	lea (-336,%a5),%a2
	move.l %d5,-1170(%a5)
.L3566:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L4242
.L3567:
	move.l 4(%a2),-(%sp)
	move.l (%a2),-(%sp)
	pea 1.w
	move.l -1222(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	move.l -1194(%a5),%a0
	jsr (%a0)
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	add.w -1210(%a5),%d0
	cmp.w %d0,%d4
	jge .L3568
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L4243
.L3569:
	cmp.w #9,%d0
	jgt .L3568
	move.l -1170(%a5),%d5
	cmp.w #168,%d2
	jhi .L4244
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1170(%a5)
	jra .L3566
.L3568:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3563
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3567
.L4242:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3567
.L4243:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3569
.L4244:
	addq.w #3,%d2
	move.l -1214(%a5),(%a3)
	move.l -1198(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1158(%a5)
	lea (14,%a3),%a3
	jra .L4241
.L3847:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4234:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3596:
	pea g_anon_f1cab60a0f9b7a02b035e3376313199b_2
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3744:
	jsr f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
.L3544:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3540:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4155:
	pea g_anon_9b40528489e330c6f08ccad11f1a3776_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3580:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4168:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4169:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3716:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_9
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3721:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3738:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3737:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3712:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_14
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4167:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3702:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3622:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3623:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3651:
.L3657:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3843:
	pea g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3803:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3734:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_2_llvm_5696630087993398746
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3626:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3689:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3727:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_1_llvm_5696630087993398746
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4174:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_4_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4194:
	pea g_anon_f1cab60a0f9b7a02b035e3376313199b_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3664:
	pea g_anon_f1cab60a0f9b7a02b035e3376313199b_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3774:
	pea g_anon_f1cab60a0f9b7a02b035e3376313199b_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4181:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7picture, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4246:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4247
	move.l %d5,%d0
.L4247:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4245
	cmp.l %d0,%d4
	jcc .L4245
.L4250:
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	lea 2000(%a2,%d1.l),%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4251
.L4255:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	clr.l %d2
	move.w %a1,%d2
	clr.l %d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4252
	cmp.w #2000,%d1
	jhi .L4252
	cmp.l %d2,%d3
	jeq .L4267
	cmp.b #32,(%a2,%d2.l)
	jne .L4245
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4245
	cmp.l %d4,%d0
	jhi .L4255
.L4245:
	movem.l (%sp)+,#1084
	rts
.L4251:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4267:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_37_llvm_4213846149566464127
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4252:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_39_llvm_4213846149566464127
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear:
	lea (-16,%sp),%sp
	movem.l #12294,-(%sp)
.L4269:
	clr.l -(%sp)
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 48(%sp),-(%sp)
	lea (42,%sp),%a6
	move.l %a6,%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753
	lea (16,%sp),%sp
	btst #0,27(%sp)
	jne .L4291
.L4271:
.L4268:
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4291:
	move.l 28(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,18(%sp)
	tst.l %a5
	jeq .L4268
	moveq #4,%d1
	move.l %d1,26(%sp)
	move.l 26(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202
	jeq .L4272
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4292
	clr.l %d1
	move.b 2(%a5),%d1
	moveq #9,%d2
	lsl.l %d2,%d1
	clr.l %d0
	move.b 3(%a5),%d0
	add.l %d0,%d0
	or.l %d0,%d1
	move.l %d1,%d0
	addq.l #8,%d0
	cmp.l 18(%sp),%d0
	jhi .L4293
	clr.l %d0
	move.b (%a5),%d0
	lsl.l #8,%d0
	or.b 1(%a5),%d0
	muls.l %d1,%d0
	lsr.l #4,%d0
	move.b 5(%a5),%d3
	move.w %d3,%a1
	clr.l %d1
	move.b %d3,%d1
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4280
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42,%a6
	cmp.w %a6,%d2
	jeq .L4281
	sub.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24,%a0
	sub.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38,%a6
	move.w %a6,%d3
	cmp.w %a0,%d3
	jcs .L4294
	sub.l %a0,%a0
	lea (16,%a0),%a0
.L4275:
.L4278:
	move.w %a1,%d2
	tst.b %d2
	jeq .L4282
.L4295:
	move.l %d0,%d3
	muls.l %d1,%d3
	mulu.l #3968460647,%d2:%d3
	moveq #12,%d3
	lsr.l %d3,%d2
	move.l %d2,%a1
	addq.w #3,%a1
.L4279:
	move.l %a5,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12(%a0)
.L4272:
	moveq #4,%d0
	move.l %d0,22(%sp)
	lea (22,%sp),%a0
	move.l 22(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4280:
	move.w #16,%a0
	move.w %a1,%d2
	tst.b %d2
	jne .L4295
.L4282:
	move.w #2,%a1
	move.l %a5,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12(%a0)
	jra .L4272
.L4281:
	move.w #30,%a0
	jra .L4278
.L4294:
	move.w #14,%a0
	lea (16,%a0),%a0
	jra .L4278
.L4292:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4293:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4297:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4298
	cmp.l %a1,%d0
	jcc .L4300
	move.b (%a0,%d0.l),%d3
.L4302:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4303:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4304
.L4309:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4305:
.L4298:
	cmp.l %a1,%d0
	jcs .L4301
.L4300:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4309
.L4304:
	btst #0,%d1
	jeq .L4310
.L4306:
	move.w 4(%a2),-8(%a5)
	move.w 2(%a2),-2(%a5)
	pea -2(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a0
	jsr (%a0)
	move.w -2(%a5),-6(%a5)
	move.w -8(%a5),-4(%a5)
	pea -4(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a1
	jsr (%a1)
	move.w -6(%a5),2(%a2)
	move.w -4(%a5),4(%a2)
	lea (16,%sp),%sp
.L4311:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4301:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4303
.L4310:
	move.w #1,(%a2)
	clr.w 2(%a2)
	clr.w 4(%a2)
	move.w 4(%a2),-8(%a5)
	move.w 2(%a2),-2(%a5)
	pea -2(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a0
	jsr (%a0)
	move.w -2(%a5),-6(%a5)
	move.w -8(%a5),-4(%a5)
	pea -4(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a1
	jsr (%a1)
	move.w -6(%a5),2(%a2)
	move.w -4(%a5),4(%a2)
	lea (16,%sp),%sp
	jra .L4311
	.size	f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, .-f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to:
	lea (-84,%sp),%sp
	movem.l #15422,-(%sp)
	move.l %a0,%a5
	move.l 124(%sp),%a0
	move.w 134(%sp),%a6
	move.w 138(%sp),36(%sp)
	move.b 143(%sp),39(%sp)
	move.b 147(%sp),%d5
.L4313:
	move.l 2212(%a0),%d2
	move.l %d2,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a0)
	clr.l %d1
	move.b 131(%sp),%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a0,%d0.l),%a4
	move.b 70(%a4),%d0
	cmp.b #-1,%d0
	jne .L4314
.L4328:
	clr.w %d0
.L4315:
	move.w %d0,(%a5)
	move.l %d2,2(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4314:
	move.l 2324(%a0),%a3
	move.l 2328(%a0),%d3
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	lea (98,%sp),%a2
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w 110(%sp),%d0
	lea (16,%sp),%sp
	cmp.l %d3,%d0
	jhi .L4339
	sub.l %d0,%d3
	move.l %d3,-(%sp)
	pea (%a3,%d0.l)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	move.w 60(%a4),%d3
	move.w 62(%a4),%d4
	move.w 48(%sp),-(%sp)
	clr.w -(%sp)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	pea 98(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	lea (36,%sp),%sp
	tst.b %d5
	jeq .L4317
	btst #0,79(%sp)
	jne .L4318
	btst #0,73(%sp)
	jne .L4340
	tst.w 66(%sp)
	jeq .L4327
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4326:
	cmp.w %a6,%d0
	jne .L4327
	cmp.w 36(%sp),%d1
	jeq .L4317
.L4327:
	move.w #1,78(%sp)
	move.w %a6,80(%sp)
	move.w 36(%sp),82(%sp)
.L4317:
	lea (46,%sp),%a3
	move.l 66(%sp),(%a3)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	moveq #40,%d5
	add.l %sp,%d5
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next,%a6
.L4320:
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4321
	cmp.w 42(%sp),%d3
	jne .L4322
	cmp.w 44(%sp),%d4
	jeq .L4320
.L4322:
	move.b #2,59(%a4)
	pea 20.w
	pea 70(%sp)
	move.l %a4,-(%sp)
	jsr memcpy
	move.l %d2,20(%a4)
	move.l 160(%sp),24(%a4)
	pea 16.w
	clr.l -(%sp)
	pea 28(%a4)
	jsr memset
	move.b 63(%sp),44(%a4)
	lea (24,%sp),%sp
	moveq #1,%d0
	move.w %d0,(%a5)
	move.l %d2,2(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4321:
	move.w #2,(%a4)
	cmp.b #-1,39(%sp)
	jeq .L4328
	move.b 39(%sp),71(%a4)
	clr.w %d0
	jra .L4315
.L4318:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4326
.L4340:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4326
.L4339:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #15932,-(%sp)
	move.l 188(%sp),%a4
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4342:
	cmp.b #2,%d5
	jeq .L4373
	move.l 538(%a4),%d2
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_16,46(%sp)
	moveq #46,%d6
	move.l %d6,50(%sp)
	clr.b 54(%sp)
	moveq #46,%d1
	add.l %sp,%d1
	move.l %d1,104(%sp)
	moveq #1,%d0
	move.l %d0,108(%sp)
	clr.w 102(%sp)
	move.b #2,100(%sp)
	moveq #12,%d3
	lea (100,%sp),%a3
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board,%a2
.L4345:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4345
	moveq #46,%d3
	add.l %sp,%d3
.L4346:
	move.l 530(%a4),%a3
	tst.l 2(%a3)
	jne .L4352
	move.l 6(%a3),%d0
	jeq .L4352
	move.l %d0,-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L4352:
	move.l 534(%a4),%d6
	addq.l #6,%d6
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look,%a4
.L4353:
	move.w #50,%a0
.L4355:
	move.l (%a5),%d1
.L4354:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4354
	subq.l #1,%a0
	tst.l %a0
	jne .L4355
	cmp.b #2,%d5
	jne .L4356
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN,%a0
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127,%a1
	lea (12,%sp),%sp
.L4357:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+24,%a0
	jne .L4357
	tst.b %d0
	jeq .L4353
.L4356:
	clr.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+254
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_17,36(%sp)
	moveq #35,%d0
	move.l %d0,40(%sp)
	clr.b 44(%sp)
	moveq #36,%d1
	add.l %sp,%d1
	move.l %d1,50(%sp)
	moveq #1,%d1
	move.l %d1,54(%sp)
	clr.w 48(%sp)
	move.b #2,46(%sp)
	moveq #12,%d4
.L4358:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4358
	movem.l (%sp)+,#15484
	lea (148,%sp),%sp
	rts
.L4373:
	lea (100,%sp),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_14,%a0
	lea (12,%sp),%sp
	clr.l %d0
.L4344:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4347
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4347:
	addq.l #1,%a0
	cmp.l #g_anon_9b40528489e330c6f08ccad11f1a3776_14+12,%a0
	jne .L4344
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a3,-(%sp)
	jsr (f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_15,%a0
	addq.l #8,%sp
.L4348:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4349
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4349:
	addq.l #1,%a0
	cmp.l #g_anon_9b40528489e330c6f08ccad11f1a3776_15+16,%a0
	jne .L4348
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4374
	move.l 538(%a4),%d2
	lea (100,%sp),%a0
	move.l %a0,36(%sp)
	move.l %d0,40(%sp)
	clr.b 44(%sp)
	moveq #36,%d0
	add.l %sp,%d0
	move.l %d0,50(%sp)
	moveq #1,%d3
	move.l %d3,54(%sp)
	clr.w 48(%sp)
	move.b #2,46(%sp)
	moveq #12,%d6
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4351:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4351
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+254
	jra .L4346
.L4374:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.b 19(%a5),%d1
	move.w 22(%a5),-168(%a5)
.L4376:
	cmp.b #7,%d1
	jhi .L4382
	move.w #16,%a1
	add.l 12(%a5),%a1
	clr.l %d0
	move.b %d1,%d0
	move.l %d0,%a0
	lsl.l #3,%d0
	add.l %a0,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l %a1,%d0
	move.l %d0,-142(%a5)
	move.l %d0,%a0
	move.b 70(%a0),%d0
	cmp.b #-1,%d0
	jeq .L4382
	move.w -168(%a5),%d3
	bfextu %d3{#16:#8},%d2
	move.b %d2,-159(%a5)
	bftst %d3{#16:#8}
	jeq .L4378
	cmp.b #2,%d2
	jne .L4382
	cmp.b #7,-167(%a5)
	jhi .L4382
	clr.l %d3
	move.b -167(%a5),%d3
	move.l %d3,-158(%a5)
	lsl.l #3,%d3
	move.l %d3,%a0
	add.l -158(%a5),%a0
	move.l %a0,%d2
	lsl.l #2,%d2
	move.l %d2,%a0
	add.l -158(%a5),%a0
	move.l %a0,%d3
	add.l %d3,%d3
	add.l %d3,%a1
	move.l %a1,-158(%a5)
	cmp.b 70(%a1),%d0
	jeq .L4449
.L4380:
.L4381:
.L4382:
	moveq #2,%d0
.L4383:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4378:
	move.l 12(%a5),%a0
	move.l 2324(%a0),-162(%a5)
	move.l 2328(%a0),-166(%a5)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	pea -114(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -102(%a5),%d0
	lea (16,%sp),%sp
	cmp.b -167(%a5),%d0
	jhi .L4382
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4382
	move.w -168(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	pea -60(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -60(%a5),%d1
	move.w -58(%a5),%d0
	move.w %d1,%a0
	lea (-2048,%a0),%a0
	lea (16,%sp),%sp
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4450
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4390:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d3
	cmp.w %a0,%d3
	jcs .L4391
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4392:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4452:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4449:
	cmp.b -167(%a5),%d1
	jne .L4451
	move.l -142(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4456:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4391:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4452
.L4450:
	lsl.w #4,%d1
	jra .L4390
.L4451:
	move.l -158(%a5),%a1
	move.w 62(%a1),-170(%a5)
	move.l 12(%a5),%a0
	move.l 2324(%a0),-146(%a5)
	move.l 2328(%a0),-154(%a5)
	and.l #255,%d0
	move.l %d0,-150(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	move.l -154(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,%a1
	lea (%a1,%d0.l*8),%a1
	move.l %a1,%d0
	lsl.l #6,%d0
	move.l %d0,-138(%a5)
	jmi .L4453
.L4394:
	asr.l #8,%d0
	move.l %d0,-166(%a5)
	move.l %d0,-134(%a5)
	move.l -142(%a5),%a0
	move.w 60(%a0),-130(%a5)
	move.w 62(%a0),-128(%a5)
	move.l -158(%a5),%a1
	move.w 60(%a1),-158(%a5)
	move.w -130(%a5),%a0
	move.w -158(%a5),%a1
	move.l %a1,-126(%a5)
	move.l %a0,%d2
	sub.l %a1,%d2
	move.l %d2,-142(%a5)
	move.w -170(%a5),%a1
	move.l %a1,-122(%a5)
	tst.l %d2
	jlt .L4454
	move.l -142(%a5),%d1
.L4395:
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l -166(%a5),%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l -166(%a5),%a1
	cmp.l %d0,%a1
	jgt .L4396
	add.l %d1,%d1
	move.l -166(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l -166(%a5),%a1
	cmp.l %d1,%a1
	jle .L4396
	move.w -128(%a5),%a1
	move.l %a1,%d3
	sub.l -122(%a5),%d3
	move.l %d3,-118(%a5)
	jmi .L4455
	move.l -118(%a5),%d1
.L4397:
	move.l %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%d1
	cmp.l %d1,%d0
	jle .L4396
	move.w -158(%a5),%d3
	cmp.w -130(%a5),%d3
	jne .L4432
	move.w -128(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4432
	st -159(%a5)
.L4398:
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4464:
	clr.b %d0
	jra .L4456
.L4453:
	add.l #255,%d0
	jra .L4394
.L4396:
	move.l -150(%a5),-(%sp)
	move.l -154(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -154(%a5),%d0
	jhi .L4457
	move.l -154(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -146(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -142(%a5)
	jlt .L4458
.L4406:
	move.w -132(%a5),-134(%a5)
	move.w -158(%a5),%d3
	add.w -134(%a5),%d3
	move.w %d3,-150(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -150(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	pea -34(%a5)
	pea -80(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-67(%a5)
	jeq .L4407
	move.w -66(%a5),-166(%a5)
	move.w -64(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
.L4410:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -150(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-150(%a5)
	move.l -138(%a5),%d0
	jmi .L4459
.L4411:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jlt .L4460
.L4417:
	move.w -158(%a5),%d2
	cmp.w -166(%a5),%d2
	jne .L4433
	move.w -170(%a5),%d3
	cmp.w -154(%a5),%d3
	jne .L4433
	st -159(%a5)
.L4418:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4462:
	clr.b %d0
	jra .L4456
.L4459:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jge .L4417
	jra .L4460
.L4458:
	move.l -166(%a5),%d2
	neg.l %d2
	move.l %d2,-134(%a5)
	jra .L4406
.L4460:
	move.w -158(%a5),%d2
	sub.w -134(%a5),%d2
	move.w %d2,-118(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l -146(%a5),-(%sp)
	move.l -142(%a5),-(%sp)
	pea -34(%a5)
	pea -100(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-87(%a5)
	jeq .L4413
	move.w -86(%a5),-130(%a5)
	move.w -84(%a5),-128(%a5)
	clr.l %d3
	move.w -128(%a5),%d3
	move.l %d3,-146(%a5)
	clr.l %d2
	move.w -130(%a5),%d2
	move.l %d2,-142(%a5)
.L4416:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -118(%a5),-(%sp)
	clr.w -(%sp)
	move.l -146(%a5),-(%sp)
	move.l -142(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	add.l -138(%a5),%d0
	cmp.l -150(%a5),%d0
	jge .L4417
	move.w -128(%a5),-154(%a5)
	move.w -130(%a5),-166(%a5)
	jra .L4417
.L4407:
	btst #0,-73(%a5)
	jeq .L4409
	move.w -72(%a5),-166(%a5)
	move.w -70(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4410
.L4433:
	move.w -166(%a5),%a1
	move.l -126(%a5),%d1
	sub.l %a1,%d1
	move.w -154(%a5),%a0
	move.l -122(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4461
	tst.l %d0
	jlt .L4424
	cmp.l %d1,%d0
	jls .L4431
.L4422:
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
.L4463:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4462
.L4424:
	sub.l -122(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4422
.L4431:
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4462
.L4409:
	btst #0,-79(%a5)
	jeq .L4428
	move.w -78(%a5),-166(%a5)
	move.w -76(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4410
.L4454:
	move.l -126(%a5),%d1
	sub.l %a0,%d1
	jra .L4395
.L4428:
	move.l -142(%a5),%d0
	move.l -146(%a5),%d1
	move.w -128(%a5),-154(%a5)
	move.w -130(%a5),-166(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -150(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-150(%a5)
	move.l -138(%a5),%d0
	jpl .L4411
	jra .L4459
.L4461:
	sub.l -126(%a5),%a1
	tst.l %d0
	jlt .L4421
	cmp.l %d0,%a1
	jcc .L4418
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4463
.L4413:
	btst #0,-93(%a5)
	jeq .L4415
	move.w -92(%a5),-130(%a5)
	move.w -90(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4416
.L4415:
	btst #0,-99(%a5)
	jeq .L4416
	move.w -98(%a5),-130(%a5)
	move.w -96(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4416
.L4455:
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	jra .L4397
.L4421:
	sub.l -122(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4418
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4463
.L4432:
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	tst.l %d0
	jlt .L4400
	move.l %d0,-142(%a5)
.L4400:
	tst.l %d1
	jlt .L4401
	move.l %d1,-118(%a5)
.L4401:
	move.l -142(%a5),%d3
	cmp.l -118(%a5),%d3
	jcc .L4402
	bfextu %d1{#0:#1},%d1
	move.b %d1,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4464
.L4402:
	tst.l %d0
	jlt .L4398
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4464
.L4457:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval:
	lea (-48,%sp),%sp
	movem.l #14396,-(%sp)
	move.l 80(%sp),%a4
	move.l 88(%sp),%a2
.L4466:
	clr.l 44(%sp)
	clr.l 48(%sp)
	clr.l 52(%sp)
	clr.l 56(%sp)
	clr.l 60(%sp)
	clr.l 64(%sp)
	clr.l 68(%sp)
	clr.l 72(%sp)
	move.l 2192(%a4),34(%sp)
	move.b 2247(%a4),38(%sp)
	move.b 87(%sp),%d3
	eor.b #1,%d3
	move.b %d3,39(%sp)
	move.l 8(%a2),%d1
	move.l %d1,%d3
	move.l %d1,%a0
	addq.l #1,%a0
	move.l %a0,%d1
	move.l %a0,8(%a2)
	move.l 4(%a2),%d2
	cmp.l %d3,%d2
	jls .L4480
	move.l (%a2),%a3
	sub.l %a5,%a5
.L4512:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4469
	cmp.b #8,%d0
	jhi .L4470
	and.l #255,%d0
	move.w .L4472(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4472:
	.word .L4469-.L4472
	.word .L4479-.L4472
	.word .L4478-.L4472
	.word .L4477-.L4472
	.word .L4476-.L4472
	.word .L4475-.L4472
	.word .L4474-.L4472
	.word .L4473-.L4472
	.word .L4471-.L4472
.L4469:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#15388
	lea (48,%sp),%sp
	rts
.L4473:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4480
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4529
.L4481:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4503
	lea 44(%sp,%a5.w*4),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4502:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
.L4480:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4474:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4480
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4530
	and.l #255,%d0
	move.l %d0,%a0
	lsl.l #3,%d0
	add.l %a0,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	move.b 86(%a4,%d0.l),%d0
	addq.l #3,%d3
	move.l %d3,8(%a2)
	cmp.l %d1,%d2
	jls .L4480
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	jra .L4481
.L4478:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,36(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d3
	move.w 40(%sp),%d0
	swap %d0
	clr.w %d0
	or.w %d3,%d0
	addq.l #8,%sp
	jra .L4481
.L4479:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4480
	move.b (%a3,%a0.l),%d0
	extb.l %d0
	jra .L4481
.L4471:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d3
	cmp.l %d0,%d3
	jcs .L4531
	lea 44(%sp,%d0.w*4),%a0
	tst.l (%a0)
	seq %d0
	extb.l %d0
	neg.l %d0
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4476:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4480
	clr.l %d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4481
.L4475:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4480
	move.b (%a3,%a0.l),%d0
	clr.l %d1
	move.b %d0,%d1
	cmp.b #63,%d0
	jhi .L4532
	clr.l %d0
	move.b 1680(%a4,%d1.l),%d0
	jra .L4481
.L4477:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4480
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4533
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 1776(%a4,%d0.l),%d0
	jra .L4481
.L4470:
	lea (-2,%a5),%a0
	moveq #7,%d4
	cmp.l %a0,%d4
	jcs .L4524
	lea 44(%sp,%a0.w*4),%a0
	move.l (%a0),30(%sp)
	move.w %a5,%d3
	ext.l %d3
	lsl.l #2,%d3
	move.l 40(%sp,%d3.l),%d3
	add.b #-9,%d0
	cmp.b #6,%d0
	jhi .L4493
	and.l #255,%d0
	move.w .L4495(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4495:
	.word .L4501-.L4495
	.word .L4500-.L4495
	.word .L4499-.L4495
	.word .L4498-.L4495
	.word .L4497-.L4495
	.word .L4496-.L4495
	.word .L4494-.L4495
.L4529:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	clr.l %d0
	move.b %d1,%d0
	jra .L4481
.L4496:
	cmp.l 30(%sp),%d3
	slt %d0
	extb.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4494:
	move.l 30(%sp),%d0
	add.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d4
	and.l %d4,%d3
	jmi .L4526
.L4507:
	subq.l #1,%a5
.L4534:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4501:
	tst.l 30(%sp)
	sne %d0
	neg.b %d0
	tst.l %d3
	sne %d3
	neg.b %d3
	and.b %d3,%d0
	and.l #255,%d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4500:
	or.l 30(%sp),%d3
	sne %d0
	extb.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4499:
	cmp.l 30(%sp),%d3
	seq %d0
	extb.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4498:
	cmp.l 30(%sp),%d3
	sne %d0
	extb.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4497:
	cmp.l 30(%sp),%d3
	sgt %d0
	extb.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4512
	jra .L4480
.L4493:
	move.l 30(%sp),%d0
	sub.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d3
	and.l %d4,%d3
	jpl .L4507
.L4526:
	move.l 30(%sp),%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4534
.L4524:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4503:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4533:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4532:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_35
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4531:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_37
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4530:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news:
	link.w %a5,#-932
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4536:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4624
	lea (2341,%a0),%a1
	clr.b -888(%a5)
	clr.b -895(%a5)
	move.l #-552,%d2
	add.l %a5,%d2
	move.l %d2,-886(%a5)
	clr.b %d6
.L4538:
	move.b 2340(%a0),%d0
	cmp.b #31,%d0
	jhi .L4539
	clr.l %d1
	move.b %d0,%d1
	add.l %d1,%d1
	move.w 2260(%a0,%d1.l),%d2
	bfextu %d2{#16:#8},%d5
	addq.b #1,%d0
	and.b #31,%d0
	move.b %d0,2340(%a0)
	subq.b #1,%d3
	move.b %d3,(%a1)
	cmp.b #-1,%d5
	jeq .L4699
	cmp.b #1,%d5
	jls .L4542
	move.b %d2,%d7
	subq.b #2,%d5
	clr.l %d0
	move.b %d5,%d0
	move.w .L4545(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4545:
	.word .L4549-.L4545
	.word .L4548-.L4545
	.word .L4542-.L4545
	.word .L4547-.L4545
	.word .L4546-.L4545
	.word .L4544-.L4545
.L4542:
	move.w %d2,504(%a6)
.L4555:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4538
.L4699:
	move.b %d6,%d5
.L4540:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -895(%a5)
	jeq .L4535
	tst.b -888(%a5)
	jeq .L4703
.L4537:
.L4535:
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4546:
	btst #0,502(%a6)
	jeq .L4555
	cmp.b 503(%a6),%d2
	jne .L4555
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4538
	jra .L4699
.L4547:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4557
	tst.b %d0
	jne .L4704
.L4646:
	clr.l %d0
.L4621:
	move.l %d0,642(%a6)
	move.b #1,-895(%a5)
.L4718:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4538
	jra .L4699
.L4548:
	move.l 534(%a6),%d2
	clr.l %d3
	move.b %d7,%d3
	cmp.b #-1,%d7
	jne .L4705
	move.b #1,-888(%a5)
.L4553:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4716:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4538
	jra .L4699
.L4549:
	cmp.w #2,222(%a6)
	jeq .L4562
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4706
.L4562:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4552
	cmp.b 498(%a6),%d7
	jne .L4552
.L4563:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4557
	tst.b %d0
	jne .L4707
	move.l 352(%a6),%a0
	moveq #1,%d2
	cmp.l 356(%a6),%d2
	jcc .L4616
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4618
.L4645:
	clr.l %d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d6
.L4720:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4538
	jra .L4699
.L4544:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,826(%a6)
	clr.b 838(%a6)
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 524(%a6)
	clr.l 818(%a6)
	move.l 574(%a6),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b 632(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4538
	jra .L4699
.L4552:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),-882(%a5)
	move.w %d7,%d0
	lsl.w #8,%d0
	or.w #255,%d0
	move.w %d0,-894(%a5)
	clr.l %d2
	move.b %d7,%d2
	move.l %d2,-904(%a5)
	lea (16,%sp),%sp
	move.b %d5,-877(%a5)
	move.b %d7,-878(%a5)
.L4564:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -904(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both
	move.l -798(%a5),-928(%a5)
	lea (24,%sp),%sp
	jeq .L4708
.L4566:
	move.l -794(%a5),-912(%a5)
	moveq #1,%d0
	cmp.l -912(%a5),%d0
	jcc .L4616
	move.l 582(%a6),%d1
	move.l 586(%a6),%a1
	move.l %d1,%d0
	sub.l %a1,%d0
	cmp.l #4735,%d0
	jls .L4569
	move.l -790(%a5),%d7
	move.l -786(%a5),-932(%a5)
	move.l -928(%a5),%a0
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.l 578(%a6),%a4
	lea (4736,%a1),%a0
	move.l %a0,586(%a6)
	tst.l %a4
	jeq .L4569
	and.l #65535,%d0
	move.l %d0,-920(%a5)
	lea (%a4,%a1.l),%a3
	clr.l 1360(%a3)
	clr.l 2724(%a3)
	clr.l 4088(%a3)
	clr.l 4732(%a3)
	moveq #63,%d0
	add.l -920(%a5),%d0
	move.l %d0,%d3
	lsr.l #6,%d3
	move.l %d3,%d2
	add.l %d2,%d2
	add.l %d3,%d2
	move.l %d2,%d0
	lsl.l #4,%d0
	sub.l %d2,%d0
	lsl.l #8,%d0
	move.l %d1,%a1
	sub.l %a0,%a1
	cmp.l %d0,%a1
	jcs .L4569
	move.l %a0,%d6
	add.l %d0,%d6
	add.l #11528,%d0
	move.l %d1,%a1
	sub.l %d6,%a1
	cmp.l %d0,%a1
	jcs .L4709
	move.l %d6,%d4
	add.l %d0,%d4
	move.l %d1,%a1
	sub.l %d4,%a1
	cmp.l %d0,%a1
	jcs .L4710
	add.l %d4,%d0
	move.l %d0,586(%a6)
	move.l %d1,%a1
	sub.l %d0,%a1
	cmp.w #4319,%a1
	jls .L4569
	move.l 578(%a6),%d2
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %d1,%a1
	sub.l %a2,%a1
	cmp.w #1279,%a1
	jls .L4647
	tst.l %d2
	jeq .L4647
	move.l %d0,%d5
	add.l #5600,%d5
	sub.l %d5,%d1
	cmp.l #57343,%d1
	jhi .L4626
	cmp.l #53247,%d1
	jhi .L4627
	cmp.l #49151,%d1
	jhi .L4628
	cmp.l #45055,%d1
	jhi .L4629
	cmp.l #40959,%d1
	jhi .L4630
	cmp.l #36863,%d1
	jhi .L4631
	cmp.l #32767,%d1
	jhi .L4632
	cmp.l #28671,%d1
	jhi .L4633
	cmp.l #24575,%d1
	jhi .L4634
	cmp.l #20479,%d1
	jhi .L4635
	cmp.l #16383,%d1
	jhi .L4636
	cmp.l #12287,%d1
	jhi .L4637
	cmp.l #8191,%d1
	jls .L4711
	move.l #8192,-916(%a5)
	move.w #13792,%a1
.L4574:
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
.L4575:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %a0,%d4
	jne .L4575
	move.b -878(%a5),-2(%a5)
	move.l -928(%a5),-148(%a5)
	move.l -912(%a5),-144(%a5)
	move.l %d7,-140(%a5)
	move.l -932(%a5),-136(%a5)
	move.w #257,-256(%a5)
	move.b %d1,-254(%a5)
	clr.w %d0
	swap %d0
	move.b %d0,-253(%a5)
	move.w %a2,-252(%a5)
	move.l %d2,-250(%a5)
	move.l -916(%a5),-246(%a5)
	clr.l -242(%a5)
	clr.l -238(%a5)
	move.l -924(%a5),-234(%a5)
	clr.l -230(%a5)
	move.l %a3,-226(%a5)
	move.l %a4,-222(%a5)
	move.l -920(%a5),-218(%a5)
	move.l #180,-214(%a5)
	moveq #8,%d4
	move.l %d4,-210(%a5)
	move.l %d3,-206(%a5)
	move.l %a1,-202(%a5)
	move.l -920(%a5),-198(%a5)
	move.l #180,-194(%a5)
	moveq #8,%d5
	move.l %d5,-190(%a5)
	move.l %d3,-186(%a5)
	move.l -892(%a5),-182(%a5)
	move.l -920(%a5),-178(%a5)
	move.l #180,-174(%a5)
	moveq #8,%d6
	move.l %d6,-170(%a5)
	move.l -908(%a5),-166(%a5)
	move.w #-1,-162(%a5)
	clr.l -160(%a5)
	clr.l -156(%a5)
	clr.l -152(%a5)
	lea (-132,%a5),%a4
	pea 128.w
	pea -680(%a5)
	move.l %a4,-(%sp)
	jsr memcpy
	move.w #-1,-4(%a5)
	clr.w -278(%a5)
	lea (12,%sp),%sp
	moveq #3,%d2
	cmp.l 562(%a6),%d2
	jcc .L4576
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4712
	moveq #84,%d7
	add.l %d2,%d7
	moveq #88,%d6
	add.l %d2,%d6
	move.l #f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find,-932(%a5)
.L4582:
	pea 1.w
	move.l -904(%a5),-(%sp)
	pea 5.w
	move.l %d6,%a0
	move.l (%a0),-(%sp)
	move.l %d7,%a1
	move.l (%a1),-(%sp)
	lea (-848,%a5),%a0
	move.l -932(%a5),%a1
	jsr (%a1)
	move.w -848(%a5),-932(%a5)
	lea (20,%sp),%sp
	jeq .L4583
	move.l -178(%a5),%d3
	move.l -174(%a5),%d5
	move.l -170(%a5),%d4
	bftst %d3{#26:#6}
	sne %d0
	extb.l %d0
	move.l %d3,%d1
	lsr.l #6,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	move.l %d5,%d2
	muls.l %d4,%d2
	muls.l %d1,%d2
	move.l 586(%a6),%a0
	move.l 582(%a6),%d0
	sub.l %a0,%d0
	cmp.l %d2,%d0
	jcs .L4569
	move.l 578(%a6),%d0
	add.l %a0,%d2
	move.l %d2,586(%a6)
	tst.l %d0
	jeq .L4569
	add.l %a0,%d0
	bfextu %d0{#8:#8},%d2
	move.b %d2,-275(%a5)
	move.w %d0,-274(%a5)
	move.l %d3,-272(%a5)
	move.l %d5,-268(%a5)
	move.l %d4,-264(%a5)
	move.l %d1,-260(%a5)
	move.w #1,-278(%a5)
	moveq #24,%d1
	lsr.l %d1,%d0
	move.b %d0,-276(%a5)
	move.w #1,-932(%a5)
.L4583:
	move.l %a6,-(%sp)
	move.l -912(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs9lI9VqnuHls_8ami_game4playNtB11_4Play4show0EB13_
	lea (12,%sp),%sp
	move.b %d0,-924(%a5)
	move.l -892(%a5),-770(%a5)
	move.l -920(%a5),-766(%a5)
	move.l #180,-762(%a5)
	moveq #8,%d2
	move.l %d2,-758(%a5)
	move.l -908(%a5),-754(%a5)
	move.l -278(%a5),-750(%a5)
	move.l -274(%a5),-746(%a5)
	move.l -270(%a5),-742(%a5)
	move.l -266(%a5),-738(%a5)
	move.l -262(%a5),-734(%a5)
	move.w -258(%a5),-730(%a5)
	move.w #1,-772(%a5)
	move.w #2,-728(%a5)
	move.w #2,-706(%a5)
	clr.l -684(%a5)
	tst.b %d0
	seq %d2
	move.b %d2,-916(%a5)
	move.l -222(%a5),-912(%a5)
	move.l -206(%a5),%d0
	muls.l -210(%a5),%d0
	muls.l -214(%a5),%d0
	move.l %d0,-908(%a5)
	clr.l %d1
	moveq #1,%d0
	moveq #1,%d3
	move.l %d3,-920(%a5)
	clr.l %d2
.L4607:
	cmp.w #2,%d0
	jeq .L4584
	move.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea -772(%a5,%d0.l),%a0
	move.l 2(%a0),-892(%a5)
	move.l 10(%a0),%d0
	move.l 14(%a0),%d2
	move.l 18(%a0),%d3
	move.l %d1,%d5
	addq.l #1,%d5
	move.l %d5,-684(%a5)
	muls.l %d2,%d0
	move.l 534(%a6),%d7
	muls.l %d0,%d3
	move.l %d3,-900(%a5)
	move.l 530(%a6),%a4
	tst.l %d1
	jeq .L4585
	move.b -916(%a5),%d6
	neg.b %d6
.L4586:
	move.l -928(%a5),%a0
	clr.l %d4
	move.b (%a0),%d4
	lsl.l #8,%d4
	or.b 1(%a0),%d4
	moveq #15,%d3
	add.l %d4,%d3
	move.l %d3,%d2
	lsr.l #4,%d2
	move.l %d2,-876(%a5)
	move.l %d2,%d3
	lsl.l #3,%d2
	sub.l %d3,%d2
	lsl.l #5,%d2
	add.l %d3,%d2
	lsl.l #3,%d2
	cmp.l -908(%a5),%d2
	jhi .L4713
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,%a3
	move.l %d2,-(%sp)
	move.l -912(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l -904(%a5),-(%sp)
	pea 5.w
	move.l %a4,-(%sp)
	move.l %d7,-(%sp)
	lea (-852,%a5),%a0
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store6unpack_llvm_15957685283170675753,%a2
	jsr (%a2)
	move.b -852(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4714
	move.b -851(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4567:
	cmp.b #2,%d1
	jne .L4715
.L4591:
	clr.l %d1
	move.b -887(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
.L4729:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -904(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both
	move.l -798(%a5),-928(%a5)
	lea (24,%sp),%sp
	jne .L4566
.L4708:
	move.b -794(%a5),%d0
	move.b -793(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4591
	jra .L4715
.L4705:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-836,%a5),%a0
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-835(%a5)
	jeq .L4553
	move.l -834(%a5),%d4
	clr.l -(%sp)
	pea 255.w
	pea 8.w
	move.l %d2,-(%sp)
	lea (-830,%a5),%a0
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.l -828(%a5),%d4
	seq %d4
	and.b -829(%a5),%d4
	and.b #1,%d4
	or.b %d4,-888(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4716
.L4624:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4704:
	and.l #255,%d0
	lea 188(%a6,%d0.l),%a1
	lea (188,%a6),%a0
.L4622:
	cmp.b (%a0),%d7
	jeq .L4717
.L4623:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L4646
	cmp.b (%a0),%d7
	jne .L4623
.L4717:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-895(%a5)
	jra .L4718
.L4706:
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7picture,%a2
.L4561:
	cmp.b #56,%d0
	jls .L4565
	moveq #56,%d0
.L4565:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4562
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4561
	jra .L4562
.L4707:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4613:
	cmp.b 12(%a0),%d0
	jeq .L4719
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4613
	clr.w %d1
.L4615:
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4616
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4618
	cmp.w #159,%d1
	jle .L4645
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4620
	move.l %d1,%d0
.L4620:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d6
	jra .L4720
.L4626:
	move.l #57344,-916(%a5)
	move.l #62944,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4703:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4629:
	move.l #45056,-916(%a5)
	move.l #50656,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4584:
	move.w -932(%a5),%a3
	move.b -878(%a5),%d7
	move.w -276(%a5),%d3
	move.l %a5,%d2
	add.l #-552,%d2
	pea 274.w
	pea -274(%a5)
	move.l %d2,-(%sp)
	jsr memcpy
	move.w %a3,222(%a6)
	move.w %d3,224(%a6)
	pea 274.w
	move.l %d2,-(%sp)
	pea 226(%a6)
	jsr memcpy
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	sub.l -882(%a5),%d0
	and.l #7,%d7
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127(%d7.l*2),%a0
	move.w %d0,184(%a0)
	lea (24,%sp),%sp
	jra .L4563
.L4585:
	move.b -924(%a5),%d6
	jra .L4586
.L4719:
	move.w 4(%a0),%d1
	jra .L4615
.L4712:
	cmp.b #8,%d0
	jls .L4579
	moveq #8,%d0
.L4579:
	and.l #255,%d0
	move.l %d0,-900(%a5)
	clr.l %d3
	move.w #84,%a3
	add.l %d2,%a3
	move.w #88,%a2
	add.l %d2,%a2
	move.l #f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find,-932(%a5)
	move.l %a6,-924(%a5)
	move.l %d2,%a6
.L4580:
	move.w -894(%a5),-816(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	clr.l %d0
.L4581:
	move.l %a3,%d7
	move.l %a2,%d6
	clr.l %d2
	move.b -816(%a5,%d0.l),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l (%a2),-(%sp)
	move.l (%a3),-(%sp)
	lea (-842,%a5),%a0
	move.l -932(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -842(%a5)
	jne .L4721
.L4608:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4642
.L4723:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -900(%a5),%d3
	jne .L4580
	move.l -924(%a5),%a6
	jra .L4582
.L4721:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 1804.w
	move.l -924(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -814(%a5)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both
	move.l -814(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4722
	move.l -810(%a5),%a0
	move.l -806(%a5),%d1
	move.l -802(%a5),12(%a4)
	move.l %d0,(%a4)
	move.l %a0,4(%a4)
	move.l %d1,8(%a4)
	move.l -924(%a5),%a1
	move.l 534(%a1),%a6
	lea (84,%a6),%a3
	move.l %a3,%d7
	lea (88,%a6),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4723
.L4642:
	moveq #1,%d4
	move.l %a3,%d7
	move.l %a2,%d6
	clr.l %d2
	move.b -816(%a5,%d0.l),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l (%a2),-(%sp)
	move.l (%a3),-(%sp)
	lea (-842,%a5),%a0
	move.l -932(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -842(%a5)
	jeq .L4608
	jra .L4721
.L4627:
	move.l #53248,-916(%a5)
	move.l #58848,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4714:
	move.l -912(%a5),%d1
	add.l %d2,%d1
	move.l %d1,-868(%a5)
	move.l -908(%a5),%d0
	sub.l %d2,%d0
	move.l %d0,-872(%a5)
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a3,-(%sp)
	move.l -904(%a5),-(%sp)
	pea 10.w
	move.l %a4,-(%sp)
	move.l %d7,-(%sp)
	lea (-850,%a5),%a0
	jsr (%a2)
	move.b -850(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4724
	move.b -849(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4591
	jra .L4715
.L4709:
	move.l %d6,586(%a6)
.L4569:
	clr.w %d0
.L4610:
	clr.w %d2
	move.b -887(%a5),%d2
	or.w %d0,%d2
.L4725:
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4628:
	move.l #49152,-916(%a5)
	move.l #54752,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4722:
	move.l -924(%a5),%a6
	move.b -810(%a5),%d0
	move.b -809(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4591
	jra .L4715
.L4633:
	move.l #28672,-916(%a5)
	move.l #34272,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4715:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -887(%a5),%d2
	or.w %d0,%d2
	jra .L4725
.L4630:
	move.l #40960,-916(%a5)
	move.l #46560,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4631:
	move.l #36864,-916(%a5)
	move.l #42464,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4724:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	sub.l %d3,%d0
	lsl.l #3,%d0
	cmp.l -872(%a5),%d0
	jhi .L4640
	moveq #63,%d0
	add.l %d4,%d0
	move.l %d0,%d1
	lsr.l #6,%d1
	move.l %d1,%d2
	add.l %d2,%d2
	add.l %d1,%d2
	move.l %d2,%d0
	lsl.l #4,%d0
	sub.l %d2,%d0
	lsl.l #8,%d0
	cmp.l -900(%a5),%d0
	jhi .L4640
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l %d0,-864(%a5)
	tst.l %d4
	jeq .L4726
	move.l -872(%a5),%d2
	cmp.l -864(%a5),%d2
	jcs .L4598
	move.l -876(%a5),%d2
	add.l %d2,%d2
	move.l %d2,%a3
	lsl.l #3,%d1
	move.l %d1,%a4
	move.l -900(%a5),%d0
	divul.l %d1,%d1:%d0
	move.l -900(%a5),%d0
	sub.l %d1,%d0
	cmp.l %d2,%a4
	scs %d1
	neg.b %d1
	tst.b %d1
	jeq .L4597
	cmp.l %a4,%d0
	jcc .L4727
.L4598:
	moveq #3,%d0
	cmp.l %d5,%d0
	jeq .L4728
	move.b %d6,-5(%a5,%d5.l)
	moveq #2,%d0
	cmp.l -920(%a5),%d0
	jeq .L4584
	move.w -750(%a5),%d0
	moveq #1,%d2
	moveq #2,%d1
	move.l %d1,-920(%a5)
	tst.w %d0
	jeq .L4584
	move.l %d5,%d1
	jra .L4607
.L4632:
	move.l #32768,-916(%a5)
	move.l #38368,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4640:
	move.b -877(%a5),-887(%a5)
	moveq #3,%d0
	clr.l %d1
	move.b -887(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4729
.L4710:
	move.l %d4,586(%a6)
	clr.w %d0
	jra .L4610
.L4634:
	move.l #24576,-916(%a5)
	move.w #30176,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4647:
	move.l %a2,586(%a6)
	clr.w %d0
	jra .L4610
.L4637:
	move.l #12288,-916(%a5)
	move.w #17888,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4635:
	move.l #20480,-916(%a5)
	move.w #26080,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4636:
	move.l #16384,-916(%a5)
	move.w #21984,%a1
	lsl.l #3,%d3
	move.l %d3,-908(%a5)
	add.l %a4,%a0
	move.l %a0,-892(%a5)
	addq.l #8,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-924(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 32.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,32(%a2)
	clr.l 36(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 40(%a2)
	jsr memset
	move.l #1048576,72(%a2)
	clr.l 76(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 80(%a2)
	jsr memset
	move.l #1048576,112(%a2)
	clr.l 116(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 120(%a2)
	jsr memset
	move.l #1048576,152(%a2)
	clr.l 156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 160(%a2)
	jsr memset
	move.l #1048576,192(%a2)
	clr.l 196(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 200(%a2)
	jsr memset
	move.l #1048576,232(%a2)
	clr.l 236(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 240(%a2)
	jsr memset
	move.l #1048576,272(%a2)
	clr.l 276(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 280(%a2)
	jsr memset
	move.l #1048576,312(%a2)
	clr.l 316(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 320(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,392(%a2)
	clr.l 396(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 400(%a2)
	jsr memset
	move.l #1048576,432(%a2)
	clr.l 436(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 440(%a2)
	jsr memset
	move.l #1048576,472(%a2)
	clr.l 476(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 480(%a2)
	jsr memset
	move.l #1048576,512(%a2)
	clr.l 516(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 520(%a2)
	jsr memset
	move.l #1048576,552(%a2)
	clr.l 556(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 560(%a2)
	jsr memset
	move.l #1048576,592(%a2)
	clr.l 596(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 600(%a2)
	jsr memset
	move.l #1048576,632(%a2)
	clr.l 636(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 640(%a2)
	jsr memset
	move.l #1048576,672(%a2)
	clr.l 676(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 680(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,752(%a2)
	clr.l 756(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 760(%a2)
	jsr memset
	move.l #1048576,792(%a2)
	clr.l 796(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 800(%a2)
	jsr memset
	move.l #1048576,832(%a2)
	clr.l 836(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 840(%a2)
	jsr memset
	move.l #1048576,872(%a2)
	clr.l 876(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 880(%a2)
	jsr memset
	move.l #1048576,912(%a2)
	clr.l 916(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 920(%a2)
	jsr memset
	move.l #1048576,952(%a2)
	clr.l 956(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 960(%a2)
	jsr memset
	move.l #1048576,992(%a2)
	clr.l 996(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1000(%a2)
	jsr memset
	move.l #1048576,1032(%a2)
	clr.l 1036(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1040(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1112(%a2)
	clr.l 1116(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1120(%a2)
	jsr memset
	move.l #1048576,1152(%a2)
	clr.l 1156(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1160(%a2)
	jsr memset
	move.l #1048576,1192(%a2)
	clr.l 1196(%a2)
	lea (36,%sp),%sp
	pea 32.w
	clr.l -(%sp)
	pea 1200(%a2)
	jsr memset
	move.l #1048576,1232(%a2)
	clr.l 1236(%a2)
	pea 32.w
	clr.l -(%sp)
	pea 1240(%a2)
	jsr memset
	move.l #1048576,1272(%a2)
	clr.l 1276(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d4.l),%a1
	lea 8(%a4,%d6.l),%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d1
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -886(%a5),%d4
	jra .L4575
.L4597:
	move.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-860(%a5)
	move.l -872(%a5),%d2
	divu.l -864(%a5),%d2
	move.l %d2,-872(%a5)
	cmp.l #180,%d2
	jls .L4599
	move.l #180,-872(%a5)
.L4599:
	move.l %a4,%d2
	sub.l %a3,%d2
	move.l -912(%a5),-876(%a5)
	clr.l -900(%a5)
	move.l -892(%a5),%a0
	move.l %d5,-892(%a5)
	move.l %a6,-856(%a5)
	move.l %d2,%a6
.L4600:
	addq.l #1,-900(%a5)
	move.l -868(%a5),%d4
	move.l -876(%a5),%d2
	move.l %a0,%a2
	move.l -864(%a5),%d3
	move.l -860(%a5),%d5
	move.l %a0,%d7
	add.l %d0,%d7
.L4601:
	move.l %d7,%d0
	sub.l %a2,%d0
	move.l %a2,%a0
	tst.l %d2
	jeq .L4602
	cmp.l %d5,%a3
	jhi .L4602
	sub.l %a3,%d5
	move.l %d2,%d1
	add.l %a3,%d2
.L4606:
	cmp.l %d0,%a4
	jhi .L4604
	move.l %a3,-(%sp)
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l %a6,-(%sp)
	clr.l -(%sp)
	pea (%a2,%a3.l)
	jsr memset
	add.l %a4,%a2
	lea (24,%sp),%sp
	jra .L4601
.L4602:
	cmp.l %d3,%a3
	jhi .L4604
	sub.l %a3,%d3
	move.l %d4,%d1
	add.l %a3,%d4
	clr.l %d2
	jra .L4606
.L4604:
	move.l -860(%a5),%d2
	add.l %d2,-876(%a5)
	move.l -864(%a5),%d2
	add.l %d2,-868(%a5)
	move.l -872(%a5),%d2
	cmp.l -900(%a5),%d2
	jhi .L4600
	move.l -892(%a5),%d5
	move.l -856(%a5),%a6
	jra .L4598
.L4711:
	move.l %d5,586(%a6)
	clr.w %d0
	jra .L4610
.L4576:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4726:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_38
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L4727:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4713:
	pea g_anon_c2200355701d8af05c661b0f719531d3_10_llvm_15957685283170675753
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L4728:
	pea g_anon_9b40528489e330c6f08ccad11f1a3776_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4539:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4557:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4618:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_11
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L4616:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news
	.section	.text.f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0, @function
f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0:
	link.w %a5,#-32
	movem.l #16186,-(%sp)
	move.l 8(%a5),%d6
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.l 10(%a3),%d0
	move.l %d0,%a0
	addq.l #1,%a0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4731
	cmp.l %d1,%d0
	jcc .L5043
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4733:
	cmp.l %d1,%a0
	jcs .L4736
.L5052:
	clr.b %d2
.L4737:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4745
.L4744:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4746:
	move.b (%a2,%a1.l),(%a0)
.L4743:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #3,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a3
	pea 2244(%a3)
	move.l %a2,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	moveq #3,%d0
	cmp.l 20(%a5),%d0
	jcc .L4747
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L5044
	tst.b %d0
	jeq .L4807
	and.l #255,%d0
	move.l %d0,%d1
	lsl.l #3,%d1
	add.l %d0,%d1
	lsl.l #2,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a3,%d0.l),%a2
	move.l %a2,-28(%a5)
	move.w #16,%a2
	add.l %d6,%a2
	move.l %a5,%d2
	subq.l #4,%d2
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a4
	move.l %a5,%d7
	subq.l #8,%d7
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,%a3
	move.l %d6,-20(%a5)
	move.l 12(%a5),-32(%a5)
.L4753:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4754
	cmp.l %a0,%d0
	jcc .L5045
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
.L5025:
	cmp.l %a0,%d1
	jcc .L4761
.L4759:
	move.b (%a1,%d1.l),71(%a2)
.L4760:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	move.w 60(%a2),-4(%a5)
	move.w 62(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d7,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),60(%a2)
	move.w -8(%a5),62(%a2)
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jeq .L4765
.L5054:
	cmp.l %d1,%d0
	jcc .L5026
	move.b (%a0,%d0.l),72(%a2)
.L4769:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4767:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea 64(%a2)
	move.l %a6,-(%sp)
	jsr (%a4)
	pea 66(%a2)
	move.l %a6,-(%sp)
	jsr (%a3)
	move.w (%a2),%d3
	lea (16,%sp),%sp
	cmp.w #2,%d3
	sne %d1
	neg.b %d1
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.w (%a6),%d4
	btst #0,%d4
	jeq .L4770
	cmp.l %a0,%d0
	jcc .L5027
	move.b (%a1,%d0.l),%d1
.L4774:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4772:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4775
	move.w #2,(%a2)
.L4776:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4794
	cmp.l %a0,%d0
	jcc .L5028
	move.b (%a1,%d0.l),%d1
.L4798:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4796:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4799
	move.b #2,59(%a2)
.L4800:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4753
.L5058:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4807:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L5046
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4808
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d2
	add.l #1744,%d2
	and.l #255,%d0
	move.l %d6,%a6
	lea 1679(%a6,%d0.l),%a3
	move.l 12(%a5),-32(%a5)
.L4811:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L5047
	cmp.l %d1,%d0
	jcc .L5038
	move.b (%a0,%d0.l),(%a2)
.L4936:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4934:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jeq .L5048
.L5006:
.L4810:
	addq.l #1,%a2
	cmp.l %d2,%a2
	jne .L4811
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4731:
	cmp.l %d1,%d0
	jcc .L5049
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4733
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L5050
.L4738:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L5051
	cmp.l %a0,%a1
	jcs .L4744
.L4745:
	clr.b %d2
	jra .L4743
.L5049:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4738
.L5050:
	cmp.l %a1,%d1
	jls .L4745
	clr.b %d2
.L4742:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4743
.L5043:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L5052
.L4736:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4744
	jra .L4745
.L4754:
	cmp.l %a0,%d0
	jcc .L5053
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L5025
	cmp.l %a0,%d1
	jcs .L4764
.L4761:
	clr.b %d3
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	move.w 60(%a2),-4(%a5)
	move.w 62(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d7,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),60(%a2)
	move.w -8(%a5),62(%a2)
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jne .L5054
.L4765:
	cmp.l %d1,%d0
	jcc .L5026
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4767
.L5038:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jne .L5006
.L5048:
	move.l %a6,12(%a5)
.L4808:
	pea 32.w
	move.l %d6,%a0
	pea 2248(%a0)
	move.l 12(%a5),-(%sp)
	move.l #f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count,%d3
	move.l %d3,%a1
	jsr (%a1)
	move.l %d6,%a2
	move.b 2248(%a2),%d0
	lea (12,%sp),%sp
	cmp.b #32,%d0
	jhi .L5055
	tst.b %d0
	jeq .L4815
	and.l #255,%d0
	move.l %d6,%a3
	lea 1744(%a2,%d0.l),%a1
	move.l 12(%a5),%a6
	move.l 2(%a6),%a2
	move.l 6(%a6),%d1
	move.l 10(%a6),%d4
	move.b 14(%a6),%d2
	lea (1745,%a3),%a0
	move.w (%a6),%d0
	btst #0,%d0
	jeq .L5056
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4816:
	cmp.l %d1,%d0
	jcc .L5057
.L4818:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5008
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4818
.L5057:
	cmp.l %a1,%a0
	jeq .L5010
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4816
.L5047:
	cmp.l %d1,%d0
	jcc .L5038
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4934
.L5053:
	cmp.l %a0,%d1
	jcc .L4761
	clr.b %d3
.L4764:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4760
.L4799:
	lea (46,%a2),%a0
	moveq #59,%d3
	add.l %a2,%d3
	cmp.b #2,%d4
	jeq .L4982
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4801:
	move.l %a0,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l %d6,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d6
	lea (16,%sp),%sp
	btst #0,%d6
	jeq .L4802
	cmp.l %d1,%d0
	jcc .L5029
	move.b (%a0,%d0.l),58(%a2)
.L4806:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4804:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
.L5063:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4753
	jra .L5058
.L5028:
	clr.b %d3
	jra .L4796
.L4794:
	cmp.l %a0,%d0
	jcc .L5028
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	jra .L4796
.L4775:
	cmp.w #2,%d3
	jeq .L5059
.L4777:
	pea 20(%a2)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	pea 24(%a2)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.l %d0,%a1
	addq.l #1,%a1
	move.w (%a6),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jeq .L4778
.L5061:
	cmp.l %d1,%d0
	jcc .L5060
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4784
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4785:
	move.b (%a0,%a1.l),18(%a2)
.L4789:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4793
	move.b (%a0,%a1.l),19(%a2)
.L4792:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	move.w 28(%a2),-4(%a5)
	move.w 30(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (28,%sp),%sp
	move.l %d7,(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),28(%a2)
	move.w -8(%a5),30(%a2)
	move.w 32(%a2),-4(%a5)
	move.w 34(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d7,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),32(%a2)
	move.w -8(%a5),34(%a2)
	pea 36(%a2)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	pea 38(%a2)
	move.l %a6,-(%sp)
	jsr (%a3)
	pea 42(%a2)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l 10(%a6),%d0
	lea (16,%sp),%sp
	jra .L4776
.L5059:
	clr.w (%a2)
	clr.w 6(%a2)
	clr.w 12(%a2)
	pea 27.w
	clr.l -(%sp)
	pea 18(%a2)
	jsr memset
	lea (12,%sp),%sp
	pea 20(%a2)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	pea 24(%a2)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.l %d0,%a1
	addq.l #1,%a1
	move.w (%a6),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jne .L5061
.L4778:
	cmp.l %d1,%d0
	jcc .L5062
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4787
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4788:
	move.b 18(%a2),(%a0,%a1.l)
.L4790:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4793
	move.b 19(%a2),(%a0,%a1.l)
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	move.w 28(%a2),-4(%a5)
	move.w 30(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (28,%sp),%sp
	move.l %d7,(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),28(%a2)
	move.w -8(%a5),30(%a2)
	move.w 32(%a2),-4(%a5)
	move.w 34(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d7,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),32(%a2)
	move.w -8(%a5),34(%a2)
	pea 36(%a2)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	pea 38(%a2)
	move.l %a6,-(%sp)
	jsr (%a3)
	pea 42(%a2)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l 10(%a6),%d0
	lea (16,%sp),%sp
	jra .L4776
.L5027:
	clr.b %d4
	jra .L4772
.L4770:
	cmp.l %a0,%d0
	jcc .L5027
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4772
.L5026:
	clr.b %d1
	jra .L4767
.L4793:
	clr.b %d3
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	move.w 28(%a2),-4(%a5)
	move.w 30(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (28,%sp),%sp
	move.l %d7,(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),28(%a2)
	move.w -8(%a5),30(%a2)
	move.w 32(%a2),-4(%a5)
	move.w 34(%a2),-8(%a5)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d7,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.w -4(%a5),32(%a2)
	move.w -8(%a5),34(%a2)
	pea 36(%a2)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	pea 38(%a2)
	move.l %a6,-(%sp)
	jsr (%a3)
	pea 42(%a2)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l 10(%a6),%d0
	lea (16,%sp),%sp
	jra .L4776
.L5029:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	jra .L5063
.L4802:
	cmp.l %d1,%d0
	jcc .L5029
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4804
.L5045:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4761
	clr.b %d3
	move.b (%a1,%d1.l),71(%a2)
	jra .L4760
.L5010:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4815:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d4
	cmp.b #64,%d4
	jhi .L4826
	tst.b %d4
	jeq .L4831
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d4
	lsl.l #2,%d4
	add.l %a2,%d4
	move.l %a5,%d2
	subq.l #4,%d2
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4830:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d2,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4830
	move.l -32(%a5),12(%a5)
.L4831:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L5064
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L5065
	tst.b %d0
	jeq .L4834
	and.l #255,%d0
	move.l %d6,%a3
	lea 2032(%a3,%d0.l),%a1
	move.l 12(%a5),%a6
	move.l 2(%a6),%a2
	move.l 6(%a6),%d1
	move.l 10(%a6),%d4
	move.b 14(%a6),%d2
	lea (2033,%a3),%a0
	move.w (%a6),%d0
	btst #0,%d0
	jeq .L5066
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4835:
	cmp.l %d1,%d0
	jcc .L5067
.L4837:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5012
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4837
.L5067:
	cmp.l %a1,%a0
	jeq .L5014
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4835
.L5012:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4834:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L5068
	move.l 16(%a5),%a2
	clr.l %d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4846
	move.l %d6,%a3
	lea 2160(%a3,%d0.l),%a1
	move.l 12(%a5),%a6
	move.l 2(%a6),%a2
	move.l 6(%a6),%d1
	move.l 10(%a6),%d4
	move.b 14(%a6),%d2
	lea (2161,%a3),%a0
	move.w (%a6),%d0
	btst #0,%d0
	jeq .L5069
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4847:
	cmp.l %d1,%d0
	jcc .L5070
.L4849:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5016
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4849
.L5070:
	cmp.l %a1,%a0
	jeq .L5018
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4847
.L5016:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4846:
	move.l %d6,%a6
	pea 2192(%a6)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,%a3
	jsr (%a3)
	lea (896,%a6),%a2
	move.l %d6,%d7
	add.l #1776,%d7
	addq.l #8,%sp
	move.l %d6,-32(%a5)
	move.l 12(%a5),-20(%a5)
	move.l %a3,%d4
.L4857:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4858
.L4923:
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4857
.L5078:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L5071
	cmp.l %a0,%d0
	jcc .L5030
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4865:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4863:
	move.l 12(%a5),%a2
	move.b %d1,14(%a2)
	addq.l #1,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a6
	pea 10(%a6)
	move.l %a2,-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a4
	jsr (%a4)
	pea 12(%a6)
	move.l %a2,-(%sp)
	jsr (%a4)
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a2),%d2
	lea (16,%sp),%sp
	btst #0,%d2
	jeq .L4866
.L5084:
	cmp.l %a0,%d0
	jcc .L5072
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L5031
.L4871:
	move.b (%a1,%d1.l),%d2
.L4872:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jne .L4876
.L5080:
	move.l %d6,%a0
	clr.w (%a0)
.L4877:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d3,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L5073
	tst.b %d0
	jeq .L4881
	and.l #255,%d0
	lea 2196(%a6,%d0.l),%a1
	move.l 12(%a5),%a6
	move.l 2(%a6),%a2
	move.l 6(%a6),%d1
	move.l 10(%a6),%d4
	move.b 14(%a6),%d2
	move.l %d6,%a0
	lea (2197,%a0),%a0
	move.w (%a6),%d0
	btst #0,%d0
	jeq .L5074
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4882:
	cmp.l %d1,%d0
	jcc .L5075
.L4884:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5020
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4884
.L5075:
	cmp.l %a1,%a0
	jeq .L5022
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4882
.L4858:
	move.l %a2,%d5
	addq.l #4,%d5
	move.b 12(%a2),-13(%a5)
	move.b 9(%a2),-14(%a5)
	pea 3.w
	pea -13(%a5)
	move.l -20(%a5),-(%sp)
	move.l %d3,%a1
	jsr (%a1)
	pea 9.w
	pea -14(%a5)
	move.l -20(%a5),-(%sp)
	move.l %d3,%a3
	jsr (%a3)
	move.b -13(%a5),12(%a2)
	move.b -14(%a5),9(%a2)
	move.l -20(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d2
	lea (24,%sp),%sp
	btst #0,%d2
	jeq .L5076
	cmp.l %a0,%d0
	jcc .L5077
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
.L5036:
	cmp.l %a0,%d1
	jcc .L4918
.L4916:
	move.b (%a1,%d1.l),8(%a2)
.L4917:
	move.l -20(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	pea 24.w
	pea 11(%a2)
	move.l %a6,-(%sp)
	move.l %d3,%a1
	jsr (%a1)
	move.b 11(%a2),%d0
	lea (20,%sp),%sp
	cmp.b #24,%d0
	jhi .L4922
	tst.b %d0
	jeq .L4923
	lea (-96,%a2),%a4
	and.l #255,%d0
	lsl.l #2,%d0
	move.l %a4,%d6
	add.l %d0,%d6
	lea (-94,%a2),%a3
	lea (-93,%a2),%a6
	moveq #-15,%d5
	add.l %a5,%d5
	move.l %a2,-28(%a5)
	move.l %d4,-24(%a5)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a2
.L4925:
	move.l %a4,%d2
	addq.l #4,%a4
	move.b (%a6),-15(%a5)
	pea 5.w
	move.l %d5,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d3,%a0
	jsr (%a0)
	move.b -15(%a5),(%a6)
	move.l -20(%a5),%a0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d1
	move.l 10(%a0),%d0
	move.w (%a0),%d4
	lea (12,%sp),%sp
	btst #0,%d4
	jeq .L4926
	cmp.l %d1,%d0
	jcc .L5037
	move.b (%a1,%d0.l),(%a3)
.L4930:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4928:
	move.l -20(%a5),%a0
	move.b %d1,14(%a0)
	addq.l #1,%d0
	move.l %d0,10(%a0)
	move.l %d2,-(%sp)
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #4,%a3
	addq.l #4,%a6
	addq.l #8,%sp
	cmp.l %a4,%d6
	jne .L4925
.L5081:
	move.l -28(%a5),%a2
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4857
	jra .L5078
.L5076:
	cmp.l %a0,%d0
	jcc .L5079
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L5036
	cmp.l %a0,%d1
	jcs .L4921
.L4918:
	clr.b %d2
	jra .L4917
.L5072:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4945
.L5031:
	move.b %d4,%d2
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jeq .L5080
.L4876:
	btst #0,%d4
	jeq .L4878
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4879:
	move.w %d1,-8(%a5)
	move.w %d0,-12(%a5)
	move.l %a5,%d2
	subq.l #8,%d2
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea -12(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	move.l %d6,%a1
	move.w -8(%a5),2(%a1)
	move.w -12(%a5),4(%a1)
	move.w 6(%a1),-8(%a5)
	move.w 8(%a1),-12(%a5)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea -12(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	move.l %d6,%a2
	move.w -8(%a5),6(%a2)
	move.w -12(%a5),8(%a2)
	lea (32,%sp),%sp
	jra .L4877
.L5037:
	clr.b %d1
	move.l -20(%a5),%a0
	move.b %d1,14(%a0)
	addq.l #1,%d0
	move.l %d0,10(%a0)
	move.l %d2,-(%sp)
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #4,%a3
	addq.l #4,%a6
	addq.l #8,%sp
	cmp.l %a4,%d6
	jne .L4925
	jra .L5081
.L4926:
	cmp.l %d1,%d0
	jcc .L5037
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4928
.L5079:
	cmp.l %a0,%d1
	jcc .L4918
	clr.b %d2
.L4921:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4917
.L5020:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
.L4881:
	pea 8.w
	move.l %d6,%a0
	pea 2250(%a0)
	move.l 12(%a5),-(%sp)
	move.l %d3,%a1
	jsr (%a1)
	move.l %d6,%a2
	move.b 2250(%a2),%d3
	lea (12,%sp),%sp
	cmp.b #8,%d3
	jhi .L4892
	tst.b %d3
	jeq .L4907
	lea (672,%a2),%a2
	and.l #255,%d3
	lsl.l #4,%d3
	add.l %a2,%d3
	move.l %d6,%d2
	add.l #684,%d2
	move.l %d6,%a6
	lea (685,%a6),%a6
	move.l 12(%a5),-32(%a5)
	move.l %a4,%d0
	move.l %a3,%a4
	move.l %d2,%a3
	move.l %d0,%d2
.L4896:
	move.l %a2,-(%sp)
	lea (16,%a2),%a2
	move.l -32(%a5),-(%sp)
	jsr (%a4)
	pea -12(%a2)
	move.l -32(%a5),-(%sp)
	jsr (%a4)
	move.l -32(%a5),%a1
	move.l 2(%a1),%a0
	move.l 6(%a1),%d1
	move.l 10(%a1),%d0
	move.w (%a1),%d4
	lea (16,%sp),%sp
	btst #0,%d4
	jeq .L4897
	cmp.l %d1,%d0
	jcc .L5033
	move.b (%a0,%d0.l),(%a3)
.L4901:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4899:
	move.l -32(%a5),%a1
	move.b %d1,14(%a1)
	addq.l #1,%d0
	move.l %d0,10(%a1)
	pea -2(%a2)
	move.l %a1,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	move.l -32(%a5),%a1
	move.l 2(%a1),%a0
	move.l 6(%a1),%d1
	move.l 10(%a1),%d0
	move.w (%a1),%d4
	addq.l #8,%sp
	btst #0,%d4
	jeq .L4902
	cmp.l %d1,%d0
	jcc .L5034
	move.b (%a0,%d0.l),(%a6)
.L4906:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4904:
	move.l -32(%a5),%a1
	move.b %d1,14(%a1)
	addq.l #1,%d0
	move.l %d0,10(%a1)
	pea -8(%a2)
	move.l %a1,-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	pea -6(%a2)
	move.l -32(%a5),-(%sp)
	move.l %d2,%a1
	jsr (%a1)
	lea (16,%a3),%a3
	lea (16,%a6),%a6
	lea (16,%sp),%sp
	cmp.l %a2,%d3
	jne .L4896
.L5083:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4907:
	move.l %d6,%a6
	pea 2212(%a6)
	move.l 12(%a5),-(%sp)
	jsr (%a3)
	move.l 2216(%a6),-8(%a5)
	move.l 2220(%a6),-12(%a5)
	pea -8(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a3)
	pea -12(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a3)
	move.l -8(%a5),2216(%a6)
	move.l -12(%a5),2220(%a6)
	pea 2232(%a6)
	move.l 12(%a5),-(%sp)
	jsr f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	lea (32,%sp),%sp
	pea 2224(%a6)
	move.l 12(%a5),-(%sp)
	jsr (%a3)
	pea 2238(%a6)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea 2240(%a6)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea 2242(%a6)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	pea 2228(%a6)
	move.l 12(%a5),-(%sp)
	jsr (%a3)
	move.l 12(%a5),%a2
	move.w (%a2),%d0
	and.b #1,%d0
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d1
	addq.l #8,%sp
	tst.b %d0
	jeq .L5082
	cmp.l %a0,%d1
	jcs .L4908
	clr.b %d0
	clr.b %d2
.L4909:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5034:
	clr.b %d1
	move.l -32(%a5),%a1
	move.b %d1,14(%a1)
	addq.l #1,%d0
	move.l %d0,10(%a1)
	pea -8(%a2)
	move.l %a1,-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	pea -6(%a2)
	move.l -32(%a5),-(%sp)
	move.l %d2,%a1
	jsr (%a1)
	lea (16,%a3),%a3
	lea (16,%a6),%a6
	lea (16,%sp),%sp
	cmp.l %a2,%d3
	jne .L4896
	jra .L5083
.L4902:
	cmp.l %d1,%d0
	jcc .L5034
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4904
.L5033:
	clr.b %d1
	jra .L4899
.L4897:
	cmp.l %d1,%d0
	jcc .L5033
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4899
.L5077:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4918
	clr.b %d2
	move.b (%a1,%d1.l),8(%a2)
	jra .L4917
.L4787:
	clr.b %d3
	jra .L4790
.L5062:
	cmp.l %d1,%a1
	jcc .L4787
	clr.b %d3
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4790
.L5060:
	cmp.l %d1,%a1
	jcc .L4784
	clr.b %d3
	move.b (%a0,%a1.l),18(%a2)
	jra .L4789
.L4784:
	clr.b %d3
	jra .L4789
.L5082:
	cmp.l %a0,%d1
	jcs .L4910
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5030:
	clr.b %d1
	move.l 12(%a5),%a2
	move.b %d1,14(%a2)
	addq.l #1,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a6
	pea 10(%a6)
	move.l %a2,-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a4
	jsr (%a4)
	pea 12(%a6)
	move.l %a2,-(%sp)
	jsr (%a4)
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a2),%d2
	lea (16,%sp),%sp
	btst #0,%d2
	jne .L5084
.L4866:
	cmp.l %a0,%d0
	jcc .L5085
	move.b 15(%a6),(%a1,%d0.l)
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.w (%a2),%d7
	move.b 14(%a2),%d5
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	move.b %d4,%d2
	btst #0,%d7
	jeq .L5086
	cmp.l %a0,%d1
	jcs .L4871
.L5032:
	clr.b %d5
	jra .L4872
.L5071:
	cmp.l %a0,%d0
	jcc .L5030
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4863
.L4982:
	clr.b (%a0)
	clr.b 47(%a2)
	clr.b 48(%a2)
	clr.b 49(%a2)
	moveq #50,%d6
	add.l %a2,%d6
	move.l %d6,%a1
	clr.b (%a1)
	clr.b 51(%a2)
	clr.b 52(%a2)
	clr.b 53(%a2)
	moveq #54,%d5
	add.l %a2,%d5
	move.l %d5,%a6
	clr.b (%a6)
	clr.b 55(%a2)
	moveq #56,%d4
	add.l %a2,%d4
	move.l %d4,%a1
	clr.b (%a1)
	clr.b 57(%a2)
	clr.b 58(%a2)
	move.l %d3,%a6
	clr.b (%a6)
	jra .L4801
.L5022:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
	jra .L4881
.L4878:
	move.l %d6,%a2
	move.w #1,(%a2)
	clr.l %d0
	clr.l %d1
	move.l %d0,2(%a2)
	move.l %d1,6(%a2)
	clr.w %d0
	clr.w %d1
	move.w %d1,-8(%a5)
	move.w %d0,-12(%a5)
	move.l %a5,%d2
	subq.l #8,%d2
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea -12(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	move.l %d6,%a1
	move.w -8(%a5),2(%a1)
	move.w -12(%a5),4(%a1)
	move.w 6(%a1),-8(%a5)
	move.w 8(%a1),-12(%a5)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea -12(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	move.l %d6,%a2
	move.w -8(%a5),6(%a2)
	move.w -12(%a5),8(%a2)
	lea (32,%sp),%sp
	jra .L4877
.L5018:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4846
.L4910:
	move.b 2251(%a6),(%a1,%d1.l)
.L4911:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L5087:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5008:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4815
.L5014:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4834
.L4908:
	move.b (%a1,%d1.l),2251(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L5087
.L5085:
	move.w (%a6),%d4
	move.b %d4,%d2
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4872
.L4875:
	move.b %d2,(%a1,%d1.l)
	jra .L4872
.L4945:
	clr.b %d5
	move.b (%a1,%d1.l),%d2
	jra .L4872
.L5086:
	cmp.l %a0,%d1
	jcc .L5032
	move.b %d2,(%a1,%d1.l)
	jra .L4872
.L5051:
	cmp.l %a0,%a1
	jcc .L4745
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4743
.L5074:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4883:
	cmp.l %d1,%d0
	jcc .L5088
.L4886:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5020
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4886
.L5088:
	cmp.l %a1,%a0
	jeq .L5022
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4883
.L5056:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4817:
	cmp.l %d1,%d0
	jcc .L5089
.L4820:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5008
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4820
.L5089:
	cmp.l %a1,%a0
	jeq .L5010
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4817
.L5069:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4848:
	cmp.l %d1,%d0
	jcc .L5090
.L4851:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5016
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4851
.L5090:
	cmp.l %a1,%a0
	jeq .L5018
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4848
.L5066:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4836:
	cmp.l %d1,%d0
	jcc .L5091
.L4839:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5012
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4839
.L5091:
	cmp.l %a1,%a0
	jeq .L5014
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4836
.L4892:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4922:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5073:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4747:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5044:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4826:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5064:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5065:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5068:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5046:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5055:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save:
	link.w %a5,#-96
	movem.l #14370,-(%sp)
.L5093:
	move.l 8(%a5),%a2
	btst #0,834(%a2)
	jeq .L5094
	btst #0,185(%a2)
	jeq .L5095
.L5094:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	moveq #11,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_10,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L5100:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5101
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5101:
	cmp.l %d1,%a0
	jne .L5100
.L5102:
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L5092
	move.w #1,%a1
	add.l %a0,%d1
	jra .L5100
.L5095:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746
	move.l 8(%a5),%a2
	move.l 534(%a2),%a6
	move.l 530(%a2),%a2
	move.l %a2,-(%sp)
	pea 6(%a6)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,360(%a6)
	clr.l -(%sp)
	move.l 8(%a5),%a1
	move.l 530(%a1),-(%sp)
	move.l 534(%a1),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L5178
.L5097:
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	move.l 2(%a2),-92(%a5)
	move.l 6(%a2),-96(%a5)
	move.l -96(%a5),-(%sp)
	move.l -92(%a5),-(%sp)
	pea 542(%a0)
	pea -38(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest
	move.w -38(%a5),%d3
	lea (16,%sp),%sp
	cmp.w #2,%d3
	jeq .L5179
.L5175:
	move.l -36(%a5),%a2
	move.l -32(%a5),-88(%a5)
	tst.l -92(%a5)
	jne .L5107
	tst.l -96(%a5)
	jeq .L5107
	move.l -96(%a5),%a0
	move.w #15,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d4
	move.l %d4,-42(%a5)
	lea (-42,%a5),%a0
	move.l -96(%a5),%a1
	move.l -42(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-46(%a5)
	lea (-46,%a5),%a0
	move.l -96(%a5),%a1
	move.l -46(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L5180
.L5107:
	btst #0,%d3
	jeq .L5139
	move.l -88(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-84(%a5)
	moveq #1,%d1
	sub.l %a2,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	add.l #1738,%d0
	move.l %d0,-76(%a5)
.L5109:
	move.l 8(%a5),%a2
	move.l 546(%a2),-80(%a5)
	moveq #31,%d0
	cmp.l -80(%a5),%d0
	jcc .L5181
	move.l 8(%a5),%a0
	move.l 542(%a0),%a2
	clr.l -6(%a5)
	move.b #1,-2(%a5)
	clr.w -16(%a5)
	lea (32,%a2),%a1
	move.l %a1,-14(%a5)
	moveq #-32,%d0
	add.l -80(%a5),%d0
	move.l %d0,-10(%a5)
	move.l %d2,%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	pea -16(%a5)
	move.l %d2,-(%sp)
	jsr (f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5141
	move.l -6(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5182
.L5112:
	lea (32,%a0),%a1
	cmp.l -80(%a5),%a1
	jhi .L5183
	tst.l %d0
	jeq .L5141
	move.w %a0,%d2
	lea (32,%a2),%a0
	add.l %a2,%a1
	move.l #-2128831035,%d0
.L5114:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	eor.l %d0,%d1
	move.l %d1,%d0
	moveq #15,%d3
	lsl.l %d3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	cmp.l %a0,%a1
	jne .L5114
.L5111:
	move.l 8(%a5),%a0
	move.l 550(%a0),-88(%a5)
	clr.b 20(%a2)
	clr.b 21(%a2)
	clr.b 22(%a2)
	clr.b 23(%a2)
	clr.b 24(%a2)
	clr.b 25(%a2)
	clr.b 26(%a2)
	clr.b 27(%a2)
	clr.b 28(%a2)
	clr.b 29(%a2)
	clr.b 30(%a2)
	clr.b 31(%a2)
	move.b #83,(%a2)
	move.b #65,1(%a2)
	move.b #86,2(%a2)
	move.b #69,3(%a2)
	clr.b 4(%a2)
	move.b #3,5(%a2)
	move.w %d2,%d1
	lsr.w #8,%d1
	move.b %d1,6(%a2)
	move.b %d2,7(%a2)
	move.l -88(%a5),%d1
	moveq #24,%d2
	lsr.l %d2,%d1
	move.b %d1,8(%a2)
	move.l -88(%a5),%d4
	bfextu %d4{#8:#8},%d1
	move.b %d1,9(%a2)
	bfextu %d4{#16:#8},%d1
	move.b %d1,10(%a2)
	move.b %d4,11(%a2)
	move.l -84(%a5),%d1
	lsr.l %d2,%d1
	move.b %d1,12(%a2)
	move.l -84(%a5),%d4
	bfextu %d4{#8:#8},%d1
	move.b %d1,13(%a2)
	bfextu %d4{#16:#8},%d1
	move.b %d1,14(%a2)
	move.b %d4,15(%a2)
	move.l %d0,%d1
	lsr.l %d2,%d1
	move.b %d1,16(%a2)
	bfextu %d0{#8:#8},%d1
	move.b %d1,17(%a2)
	bfextu %d0{#16:#8},%d1
	move.b %d1,18(%a2)
	move.b %d0,19(%a2)
	tst.l -92(%a5)
	jeq .L5115
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -92(%a5),%d1
	move.l -76(%a5),%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L5117
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -92(%a5),%d1
	move.l %a2,%d2
	move.l -80(%a5),%d3
	jsr -48(%a6)
	cmp.l -80(%a5),%d0
	jne .L5117
.L5103:
	move.l -80(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l -76(%a5),-(%sp)
	move.l -96(%a5),-(%sp)
	move.l -92(%a5),-(%sp)
	lea (-72,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	move.b -72(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L5184
	move.l -88(%a5),-(%sp)
	move.l -80(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -28(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -24(%a5)
	jeq .L5117
	move.l -84(%a5),%d4
	cmp.l -28(%a5),%d4
	jeq .L5127
.L5117:
	moveq #23,%d3
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_50,%d2
.L5106:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_10,%a0
	clr.l %d0
.L5129:
	tst.l %d1
	jne .L5185
.L5130:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L5135
	move.w #1,%a1
	move.l %d3,%d1
	move.l %d2,%a0
	jeq .L5130
	jra .L5185
.L5179:
	move.b -36(%a5),%d2
	tst.l -92(%a5)
	jne .L5104
	tst.l -96(%a5)
	jeq .L5104
	move.l -96(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L5104:
	cmp.b #-1,%d2
	jne .L5186
.L5127:
	move.l 8(%a5),%a2
	move.b #1,835(%a2)
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_9,%a0
	clr.l %d0
.L5133:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L5134
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5134:
	addq.l #1,%a0
	cmp.l #g_anon_9b40528489e330c6f08ccad11f1a3776_9+6,%a0
	jne .L5133
.L5135:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
.L5092:
	movem.l -116(%a5),#17436
	unlk %a5
	rts
.L5178:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	move.l 2(%a2),-92(%a5)
	move.l 6(%a2),-96(%a5)
	move.l -96(%a5),-(%sp)
	move.l -92(%a5),-(%sp)
	pea 542(%a0)
	pea -38(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest
	move.w -38(%a5),%d3
	lea (16,%sp),%sp
	cmp.w #2,%d3
	jne .L5175
	jra .L5179
.L5185:
	add.l %a0,%d1
.L5131:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L5132
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5132:
	cmp.l %d1,%a0
	jne .L5131
	jra .L5130
.L5141:
	clr.w %d2
	move.l #-2128831035,%d0
	jra .L5111
.L5139:
	moveq #1,%d3
	move.l %d3,-84(%a5)
	move.l #1738,-76(%a5)
	jra .L5109
.L5115:
	tst.l -96(%a5)
	jeq .L5142
	move.l -96(%a5),%a0
	move.w #3,28(%a0)
	clr.b 30(%a0)
	move.l -76(%a5),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	move.l %d0,44(%a0)
	move.l %a2,40(%a0)
	move.l -80(%a5),36(%a0)
	moveq #4,%d1
	move.l %d1,-50(%a5)
	lea (-50,%a5),%a0
	move.l -96(%a5),%a1
	move.l -50(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d2
	move.l %d2,-54(%a5)
	lea (-54,%a5),%a0
	move.l -96(%a5),%a1
	move.l -54(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5128
	moveq #29,%d4
	cmp.l %d1,%d4
	jeq .L5144
	tst.l %d1
	jne .L5121
	move.l -96(%a5),%a0
	move.w #4,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d4
	move.l %d4,-58(%a5)
	lea (-58,%a5),%a0
	move.l -96(%a5),%a1
	move.l -58(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-62(%a5)
	lea (-62,%a5),%a0
	move.l -96(%a5),%a1
	move.l -62(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5128
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L5144
	tst.l %d1
	jne .L5121
	move.l -96(%a5),%a1
	move.w #5,28(%a1)
	clr.b 30(%a1)
	clr.l 44(%a1)
	clr.l 40(%a1)
	clr.l 36(%a1)
	moveq #4,%d2
	move.l %d2,-66(%a5)
	lea (-66,%a5),%a0
	move.l -96(%a5),%a1
	move.l -66(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-70(%a5)
	lea (-70,%a5),%a0
	move.l -96(%a5),%a1
	move.l -70(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.l -80(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l -76(%a5),-(%sp)
	move.l -96(%a5),-(%sp)
	clr.l -(%sp)
	lea (-72,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	move.b -72(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L5125
	and.l #255,%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_51(%d0.l*8),%a2
	move.l -96(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
.L5187:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_10,%a0
	clr.l %d0
	jra .L5129
.L5186:
	and.l #255,%d2
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_51(%d2.l*8),%a0
	move.l (%a0),%d2
	move.l 4(%a0),%d3
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_10,%a0
	clr.l %d0
	jra .L5129
.L5180:
	move.l -96(%a5),%a0
	tst.l 32(%a0)
	jeq .L5107
.L5128:
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_51+8,%a2
	move.l -96(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
	jra .L5187
.L5182:
	move.w #5600,%a0
	jra .L5112
.L5142:
	moveq #30,%d3
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_47,%d2
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_10,%a0
	clr.l %d0
	jra .L5129
.L5121:
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_51+24,%a2
	move.l -96(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
	jra .L5187
.L5144:
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_51,%a2
	move.l -96(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
	jra .L5187
.L5184:
	and.l #255,%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_51(%d0.l*8),%a0
	move.l (%a0),%d2
	move.l 4(%a0),%d3
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_10,%a0
	clr.l %d0
	jra .L5129
.L5125:
	move.l -88(%a5),-(%sp)
	move.l -80(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -28(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -24(%a5)
	jeq .L5121
	move.l -84(%a5),%d4
	cmp.l -28(%a5),%d4
	jne .L5121
	move.l -96(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	move.l 8(%a5),%a2
	move.b #1,835(%a2)
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_9,%a0
	clr.l %d0
	jra .L5133
.L5181:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5183:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show:
	link.w %a5,#-776
	movem.l #16186,-(%sp)
.L5189:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5328
.L5190:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%d2
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%d3
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d6
	move.l 8(%a5),%a6
	cmp.w 518(%a6),%d2
	jne .L5192
	cmp.w 520(%a6),%d3
	jeq .L5329
.L5192:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	moveq #24,%d7
	lsr.l %d7,%d1
	bfextu %d0{#8:#8},%d7
	move.l %d7,%a3
	move.l 8(%a5),%a6
	move.b 838(%a6),%d7
	subq.b #4,%d7
	cmp.b #2,%d7
	jhi .L5199
	moveq #3,%d7
	cmp.l %d1,%d7
	jne .L5199
	clr.l %d1
.L5199:
	move.l 8(%a5),%a6
	move.b %d1,516(%a6)
	move.w %a3,%d1
	move.b %d1,517(%a6)
	move.w %d2,518(%a6)
	move.w %d3,520(%a6)
	move.w 598(%a6),522(%a6)
	moveq #10,%d2
	add.l %d6,%d2
	move.l %d2,524(%a6)
	move.w %d0,528(%a6)
.L5193:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5195
	tst.b %d0
	jeq .L5278
	move.l 8(%a5),%a6
	tst.b 838(%a6)
	jne .L5278
	move.b 632(%a6),%d2
	cmp.b #16,%d2
	jhi .L5195
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5197
.L5278:
	moveq #1,%d2
.L5197:
	move.l 8(%a5),%a6
	clr.l %d0
	move.b 516(%a6),%d0
	move.w .L5202(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5202:
	.word .L5205-.L5202
	.word .L5203-.L5202
	.word .L5205-.L5202
	.word .L5204-.L5202
	.word .L5203-.L5202
	.word .L5201-.L5202
	.word .L5201-.L5202
.L5328:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs9lI9VqnuHls_8ami_game4playNtB11_4Play4show0EB13_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5190
	btst #0,%d2
	jeq .L5190
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-768(%a5)
.L5194:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5194
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5190
.L5203:
	move.l 8(%a5),%a6
	move.b 185(%a6),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5206:
.L5208:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d7
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d7
	jeq .L5281
.L5337:
	tst.b %d1
	jne .L5281
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5195
	tst.b %d0
	sne %d0
	neg.b %d0
.L5209:
	move.b %d0,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d6
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d6,%d0
	jeq .L5330
.L5210:
	tst.b %d1
	jeq .L5211
.L5334:
	cmp.b #8,%d1
	jne .L5212
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5331
	move.l 36(%a0),%a1
	clr.l %d0
	move.b 2(%a1),%d0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_21,-420(%a5)
	moveq #18,%d7
	move.l %d7,-416(%a5)
	move.l %d0,-412(%a5)
	move.b #3,-422(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -422(%a5)
	move.l %a0,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5218:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7picture
	move.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d7
	addq.l #4,%sp
	cmp.b #3,%d7
	jhi .L5195
	move.b 186(%a2),%d3
	move.w 598(%a2),-764(%a5)
	move.w 518(%a2),-760(%a5)
	move.w 520(%a2),-756(%a5)
	move.b 184(%a2),-773(%a5)
	move.b -773(%a5),%d2
	lsl.b #1,%d2
	tst.b %d7
	sne %d7
	neg.b %d7
	move.l 554(%a2),%a3
	btst #0,2244(%a3)
	jeq .L5248
.L5250:
	clr.w %d6
.L5249:
	move.l 8(%a5),%a6
	tst.b 839(%a6)
	jne .L5285
.L5335:
	tst.b 221(%a6)
	sne %d1
	ext.w %d1
	neg.w %d1
	lsl.w #3,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-774(%a5)
	move.b -774(%a5),%d0
	lsl.b #4,%d0
	or.b %d2,%d0
	or.b %d7,%d0
	and.w #255,%d0
	or.w %d6,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d6
	move.b 632(%a2),%d2
	tst.b %d6
	jne .L5254
.L5336:
	cmp.b #16,%d2
	jhi .L5195
	tst.b %d2
	jeq .L5286
	or.w #32,%d0
	sub.l %a1,%a1
.L5256:
	and.w #255,%d3
	move.w %d3,-768(%a5)
	move.l 8(%a5),%a2
	move.w 528(%a2),%a4
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,%a3
	btst #0,500(%a2)
	jeq .L5287
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a0
	addq.w #1,%a0
.L5257:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5288
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5258:
	move.l 8(%a5),%a6
	move.b 220(%a6),%d1
	cmp.b #32,%d1
	jhi .L5195
	move.b 70(%a6),%d7
	cmp.b #4,%d7
	jhi .L5195
	moveq #9,%d3
	move.l %d3,-240(%a5)
	move.w -768(%a5),-236(%a5)
	moveq #10,%d4
	move.l %d4,-234(%a5)
	move.w -764(%a5),-230(%a5)
	moveq #11,%d5
	move.l %d5,-228(%a5)
	move.w -760(%a5),-224(%a5)
	moveq #12,%d3
	move.l %d3,-222(%a5)
	move.w -756(%a5),-218(%a5)
	moveq #13,%d4
	move.l %d4,-216(%a5)
	move.w %d0,-212(%a5)
	moveq #14,%d5
	move.l %d5,-210(%a5)
	move.w %a4,-206(%a5)
	moveq #15,%d0
	move.l %d0,-204(%a5)
	move.w %a1,-200(%a5)
	moveq #49,%d3
	move.l %d3,-198(%a5)
	move.w %a3,-194(%a5)
	moveq #56,%d4
	move.l %d4,-192(%a5)
	move.w %a0,-188(%a5)
	moveq #57,%d5
	move.l %d5,-186(%a5)
	move.w %a2,-182(%a5)
	moveq #16,%d0
	move.l %d0,-180(%a5)
	clr.w %d0
	move.b %d1,%d0
	move.w %d0,-176(%a5)
	moveq #58,%d3
	move.l %d3,-174(%a5)
	clr.w %d0
	move.b %d7,%d0
	move.w %d0,-170(%a5)
	lea (-240,%a5),%a1
	lea (-168,%a5),%a3
	move.l %a6,-768(%a5)
.L5259:
	move.w 4(%a1),%d3
	move.l (%a1),%d0
	moveq #127,%d7
	cmp.l %d0,%d7
	jcc .L5260
	moveq #127,%d0
.L5260:
	ext.l %d0
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127(%d0.l*2),%a0
	move.w %d3,(%a0)
	addq.l #6,%a1
	cmp.l %a3,%a1
	jne .L5259
	move.l -768(%a5),8(%a5)
	tst.b %d1
	jeq .L5264
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-768(%a5)
.L5263:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5263
	move.l -768(%a5),8(%a5)
.L5264:
	or.b %d2,%d6
	move.l 8(%a5),%a2
	move.l 574(%a2),%a4
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127,%a2
	clr.l %d2
.L5262:
	tst.b %d6
	jne .L5332
	move.l 8(%a5),-768(%a5)
.L5265:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5265
.L5324:
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d6
	cmp.b #4,%d6
	jhi .L5195
	tst.b %d6
	jeq .L5269
	addq.l #6,%a2
	and.l #255,%d6
	lsl.l #4,%d6
	add.l %a2,%d6
	move.l #g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-768(%a5)
.L5270:
	clr.l %d5
	move.w 6(%a2),%d5
	clr.l %d4
	move.l %d4,%d2
	move.l %d5,%d3
	swap %d2
	swap %d3
	move.w %d3,%d2
	clr.w %d3
	or.w 4(%a2),%d2
	clr.l %d0
	move.b 12(%a2),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	move.l %d2,-708(%a5)
	move.l %d3,%d0
	or.b 13(%a2),%d0
	move.l %d0,-704(%a5)
	clr.l -700(%a5)
	lea (-708,%a5),%a0
	move.l %d1,%a1
.L5271:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5271
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d6
	jne .L5270
	move.l -768(%a5),8(%a5)
.L5269:
	move.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+16,%d0
	bftst %d0{#27:#5}
	jne .L5272
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	moveq #10,%d1
	add.l %d0,%d1
	move.l %d1,-734(%a5)
	moveq #22,%d2
	add.l %d0,%d2
	move.l %d2,-730(%a5)
	moveq #100,%d0
	clr.l %d1
	move.l %a2,-768(%a5)
.L5273:
	move.l %d1,%d4
	addq.l #4,%d4
	move.l -734(%a5,%d1.l),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d5
	sub.l 8(%a0),%d5
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5274:
	move.l %d5,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d1
	bfextu %d1{#0:#16},%d3
	move.l %d0,%a0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5275
	move.w #127,%a0
.L5275:
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127(%a0.w*2),%a0
	move.w %d3,(%a0)
	move.l %d0,%a0
	addq.l #1,%a0
	moveq #127,%d7
	cmp.l %a0,%d7
	jcc .L5276
	move.w #127,%a0
.L5276:
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127(%a0.w*2),%a0
	move.w %d1,(%a0)
	addq.l #2,%d0
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5333
	moveq #2,%d2
	jra .L5274
.L5330:
	move.l (%a2),%a1
	lea (100,%a1),%a0
	move.l %a0,818(%a6)
	tst.b %d1
	jne .L5334
.L5211:
	move.l 8(%a5),%a6
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5195
	tst.b %d0
	jne .L5212
	or.b 185(%a6),%d7
	btst #0,%d7
	jeq .L5217
	cmp.l %a3,%d6
	jhi .L5217
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea g_anon_9b40528489e330c6f08ccad11f1a3776_18
	move.l 8(%a5),%a2
	move.l 538(%a2),-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5218
.L5248:
	move.l %a3,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5250
	lea (896,%a3),%a2
	move.l %a3,%d6
	add.l #1776,%d6
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a4
	move.l 8(%a5),-768(%a5)
.L5251:
	tst.l (%a2)
	jeq .L5252
	cmp.b #1,12(%a2)
	jeq .L5284
	pea -96(%a2)
	jsr (%a4)
	addq.l #4,%sp
	tst.b %d0
	jne .L5284
.L5252:
	lea (110,%a2),%a2
	cmp.l %d6,%a2
	jne .L5251
	move.l -768(%a5),8(%a5)
	move.b 2245(%a3),%d1
	cmp.b #7,%d1
	jhi .L5250
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	cmp.w #2,16(%a3,%d0.l)
	sne %d6
	ext.w %d6
	neg.w %d6
	lsl.w #2,%d6
	move.l 8(%a5),%a6
	tst.b 839(%a6)
	jeq .L5335
.L5285:
	moveq #8,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-774(%a5)
	move.b -774(%a5),%d0
	lsl.b #4,%d0
	or.b %d2,%d0
	or.b %d7,%d0
	and.w #255,%d0
	or.w %d6,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d6
	move.b 632(%a2),%d2
	tst.b %d6
	jeq .L5336
.L5254:
	or.w #32,%d0
	clr.w %d1
	move.b %d6,%d1
	move.w %d1,%a1
	cmp.b #16,%d2
	jls .L5256
.L5195:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5205:
	move.l 8(%a5),%a6
	cmp.w #-1,528(%a6)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d7
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d7
	jne .L5337
.L5281:
	moveq #1,%d0
	move.b %d0,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d6
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d6,%d0
	jne .L5210
	jra .L5330
.L5201:
	clr.l %d0
	move.b %d2,%d0
	jra .L5208
.L5333:
	moveq #4,%d1
	subq.l #8,%d4
	jne .L5273
	move.l -768(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+216
	move.w %d1,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+218
.L5272:
	movem.l -816(%a5),#23804
	unlk %a5
	rts
.L5212:
	cmp.l %a3,%d6
	jhi .L5220
	move.l 8(%a5),%a2
	move.l 574(%a2),%a4
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-768(%a5)
.L5221:
	moveq #1,%d6
	move.l %d6,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5221
	move.l -768(%a5),8(%a5)
	move.l 2248(%a4),%d6
	move.l %d6,-(%sp)
	move.l %a4,-(%sp)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127,%a3
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,%d7
	sub.l %d6,%d7
	move.l %d7,-764(%a5)
	cmp.l %d6,%d0
	jls .L5247
	moveq #39,%d1
	cmp.l %d6,%d1
	jcs .L5282
	move.w #40,%a1
	sub.l %d6,%a1
.L5240:
	move.l -764(%a5),%d1
	moveq #6,%d7
	cmp.l %d1,%d7
	jcc .L5241
	moveq #6,%d1
.L5241:
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	add.l %d0,%d0
	lea 2000(%a4,%d0.l),%a0
	clr.l %d0
	move.l 8(%a5),-760(%a5)
	move.l %a1,-772(%a5)
	move.l %d4,-756(%a5)
	move.l %d5,-752(%a5)
	move.b %d3,%d4
	move.l %d1,%d3
	move.l %a3,-768(%a5)
	move.w %d2,%a3
	move.l %d6,%d2
.L5242:
	move.l %d0,%d1
	add.l %d2,%d1
	moveq #39,%d5
	cmp.l %d1,%d5
	jcs .L5243
	move.w (%a0),%a1
	move.w 2(%a0),%d6
	clr.l %d1
	move.w %a1,%d1
	clr.l %d7
	move.w %d6,%d7
	cmp.w %a1,%d6
	jcs .L5244
	cmp.w #2000,%d6
	jhi .L5244
	sub.l %d1,%d7
	add.l %a4,%d1
	cmp.l -772(%a5),%d0
	jeq .L5338
	addq.l #1,%d0
	cmp.b #-1,4(%a0)
	sne %d6
	move.l %d1,(%a2)
	move.l %d7,4(%a2)
	neg.b %d6
	move.b %d6,8(%a2)
	addq.l #6,%a0
	lea (10,%a2),%a2
	cmp.l %d3,%d0
	jne .L5242
	move.w %a3,%d2
	move.b %d4,%d3
	move.l -760(%a5),8(%a5)
	move.l -768(%a5),%a3
.L5247:
	move.l %a5,%d7
	add.l #-308,%d7
	pea 60.w
	pea -368(%a5)
	move.l %d7,-(%sp)
	jsr memcpy
	move.l 8(%a5),%a6
	move.l 538(%a6),%a2
	lea (12,%sp),%sp
	moveq #6,%d0
	cmp.l -764(%a5),%d0
	jcs .L5339
	move.l 2248(%a4),%d6
	move.l %d6,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l 2244(%a4),%d0
	scs %d1
	ext.w %d1
	neg.w %d1
	tst.l %d6
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #8,%d0
	move.l %d7,-526(%a5)
	move.l -764(%a5),-522(%a5)
	or.w %d0,%d1
	move.w %d1,-528(%a5)
	move.b #2,-530(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -530(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5218
.L5288:
	sub.l %a2,%a2
	jra .L5258
.L5287:
	sub.l %a0,%a0
	jra .L5257
.L5332:
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127,%a3
	move.l 8(%a5),-768(%a5)
	move.l 2248(%a4),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5289
.L5340:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5207
	ext.l %d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.b 2004(%a4,%d0.l),%d0
	and.w #255,%d0
.L5266:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5324
.L5327:
	move.l 2248(%a4),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5340
.L5289:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5327
	jra .L5324
.L5220:
	move.l 8(%a5),%a6
	move.l 538(%a6),%d1
	move.l 814(%a6),%d0
	moveq #80,%d6
	cmp.l %d0,%d6
	jcs .L5222
	move.l %a4,-726(%a5)
	move.l %d0,-722(%a5)
	clr.b -718(%a5)
	lea (-726,%a5),%a0
	move.l %a0,-472(%a5)
	moveq #1,%d4
	move.l %d4,-468(%a5)
	clr.w -474(%a5)
	move.b #2,-476(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -476(%a5)
	move.l %d1,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5218
.L5286:
	sub.l %a1,%a1
	jra .L5256
.L5329:
	move.w 522(%a6),%d0
	cmp.w 598(%a6),%d0
	jne .L5192
	cmp.l 524(%a6),%d6
	jcs .L5193
	jra .L5192
.L5204:
	move.l 8(%a5),%a6
	move.l 574(%a6),%a3
	move.l 2248(%a3),%d0
	clr.l %d3
	move.b 517(%a6),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5279
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5207
	ext.l %d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	cmp.b #-1,2004(%a3,%d0.l)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	jra .L5208
.L5217:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5195
	tst.b %d0
	jne .L5224
	move.l 8(%a5),%a6
	clr.l %d0
	move.w 528(%a6),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	moveq #-84,%d7
	add.l %a5,%d7
	move.l %d7,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5225:
	cmp.l %a3,%d6
	jhi .L5226
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5222
	tst.l %d0
	jne .L5229
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5229
	lea (646,%a2),%a4
.L5226:
	pea 84.w
	move.l %a4,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a6
	move.l 558(%a6),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a6),%d0
	jcc .L5230
	lea (-696,%a5),%a2
	clr.l %d6
	move.l %a6,-768(%a5)
.L5231:
	clr.l %d0
	move.b 1(%a3),%d0
	cmp.l %d6,%d0
	jhi .L5232
	moveq #1,%d0
	clr.l %d1
.L5233:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d6
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d6,%d0
	jne .L5231
	move.l -768(%a5),8(%a5)
	move.l -696(%a5),-664(%a5)
	move.l -692(%a5),-660(%a5)
	move.l -688(%a5),-656(%a5)
	move.l -684(%a5),-652(%a5)
	move.l -680(%a5),-648(%a5)
	move.l -676(%a5),-644(%a5)
	move.l -672(%a5),-640(%a5)
	move.l -668(%a5),-636(%a5)
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	clr.l %d1
	move.b %d0,%d1
	cmp.b #32,%d0
	jhi .L5195
	move.l %d1,%d0
	jne .L5234
	moveq #1,%d0
.L5234:
	subq.l #1,%d0
	move.l 8(%a5),%a6
	move.l 642(%a6),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5235
	move.l %a0,%d0
.L5235:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5341
	move.l 8(%a5),%a6
	move.l 538(%a6),%a1
	move.l -88(%a5),%a0
	moveq #80,%d6
	cmp.l %a0,%d6
	jcs .L5222
	lea (-168,%a5),%a2
	move.l %a2,-578(%a5)
	move.l %a0,-574(%a5)
	move.l -664(%a5),-570(%a5)
	move.l -660(%a5),-566(%a5)
	move.l -656(%a5),-562(%a5)
	move.l -652(%a5),-558(%a5)
	move.l -648(%a5),-554(%a5)
	move.l -644(%a5),-550(%a5)
	move.l -640(%a5),-546(%a5)
	move.l -636(%a5),-542(%a5)
	move.w 500(%a6),-584(%a5)
	lea 188(%a6,%d0.l),%a6
	move.l %a6,-538(%a5)
	move.l %d1,%d6
	sub.l %d0,%d6
	move.l %d6,-534(%a5)
	tst.l %d0
	sne %d6
	neg.b %d6
	move.b %d6,-582(%a5)
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %d1,%a0
	scs %d1
	neg.b %d1
	move.b %d1,-581(%a5)
	move.l 8(%a5),%a2
	move.w 502(%a2),-580(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -584(%a5)
	move.l %a1,-(%sp)
	jsr f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5218
.L5232:
	move.l %d6,-(%sp)
	move.l -768(%a5),%a6
	move.l 562(%a6),-(%sp)
	move.l 558(%a6),-(%sp)
	pea -748(%a5)
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,%a0
	jsr (%a0)
	clr.l %d0
	move.w -748(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a6),-(%sp)
	move.l 566(%a6),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	jra .L5233
.L5282:
	sub.l %a1,%a1
	jra .L5240
.L5224:
	moveq #-84,%d7
	add.l %a5,%d7
	pea 84.w
	clr.l -(%sp)
	move.l %d7,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5225
.L5279:
	clr.l %d0
	jra .L5208
.L5229:
	move.l %d7,%a4
	jra .L5226
.L5284:
	move.l -768(%a5),8(%a5)
	moveq #4,%d6
	jra .L5249
.L5244:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_39_llvm_4213846149566464127
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5243:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5338:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_41_llvm_4213846149566464127
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5222:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5331:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5207:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5339:
	pea g_anon_9b40528489e330c6f08ccad11f1a3776_20
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5341:
	pea g_anon_9b40528489e330c6f08ccad11f1a3776_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5230:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run:
	link.w %a5,#-484
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5343:
	lea (608,%a2),%a6
	move.l %a6,-476(%a5)
	move.w #20000,%d4
	clr.b %d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready,%a3
	sub.l %a4,%a4
	move.l %d6,-212(%a5)
	move.l %a2,%d7
.L5345:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
.L5346:
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jls .L5347
	tst.w %d6
	jne .L5352
.L5348:
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5347
.L5357:
	move.l %a6,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %a6,%d2
	jeq .L5665
	move.l 110(%a2),%d0
	cmp.l %a4,%d0
	jls .L5912
	lea (110,%a2),%a2
	move.l %a6,-212(%a5)
	move.l %d1,%a6
.L5352:
	moveq #7,%d1
	cmp.l -212(%a5),%d1
	jcs .L5349
	move.w -210(%a5),%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	add.l %d1,%d1
	move.l %d7,%a0
.L5354:
	cmp.l 896(%a0,%d1.l),%d0
	jcc .L5913
	move.l %a0,%d7
	moveq #1,%d6
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5357
.L5347:
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5346
.L5915:
	move.l -212(%a5),%a6
	tst.w %d6
	jne .L5355
	sub.l %a4,%a4
	tst.b %d3
	jne .L5914
.L5876:
	move.l %d7,%a2
.L5360:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5912:
	move.l %a6,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %a6,%d6
	jeq .L5668
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %a6,-212(%a5)
	move.l %d1,%a6
	cmp.l %a4,%d0
	jhi .L5352
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5346
	jra .L5915
.L5913:
	addq.l #1,%a6
	moveq #8,%d5
	cmp.l %a6,%d5
	jeq .L5667
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jhi .L5354
	move.l %a0,%d7
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5346
	jra .L5915
.L5914:
	clr.b %d3
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5346
.L5665:
	move.w #7,%a6
	moveq #1,%d6
.L5358:
	move.w %a6,%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l %d7,%a0
	lea 800(%a0,%d0.l),%a0
	move.l %a0,-444(%a5)
	move.l 96(%a0),%a4
	add.l %d7,%d0
	move.l %d0,-464(%a5)
	move.l %d0,%a1
	clr.l 900(%a1)
	clr.w 904(%a1)
	move.b 107(%a0),%d2
	move.l %d7,%a0
	move.b 2244(%a0),%d0
	tst.b %d2
	jne .L5916
	btst #0,%d0
	jne .L5876
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5917
.L5657:
	move.l -444(%a5),%a6
	clr.l 96(%a6)
.L5370:
	tst.w %d4
	jeq .L5876
	moveq #1,%d3
.L5344:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5346
.L5668:
	move.l %a6,-212(%a5)
	moveq #1,%d6
.L5355:
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5358
.L5918:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_33
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5667:
	move.l %a0,%d7
	move.l -212(%a5),%a6
	moveq #1,%d6
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5358
	jra .L5918
.L5917:
	move.l %d7,%a0
	st 2247(%a0)
	move.l -444(%a5),%a6
	clr.l 96(%a6)
	jra .L5370
.L5916:
	move.b %d0,%d5
	and.b #1,%d5
	move.l %d7,%d3
	add.l #1776,%d3
	move.l %d3,-220(%a5)
	move.l %a4,-216(%a5)
	move.w %d6,-406(%a5)
	move.l %a6,-448(%a5)
	move.l -444(%a5),%a4
	move.l %d7,%a2
	move.w %d4,%d7
.L5362:
	move.b 105(%a4),%d6
	move.b %d5,%d3
	tst.b %d6
	jne .L5873
	tst.b %d5
	jne .L5360
	tst.w %d7
	jeq .L5919
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d4
	subq.l #1,%d4
	move.l %d4,-460(%a5)
	cmp.b #24,%d2
	jhi .L5920
	move.w -458(%a5),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l %d0,%a6
	lea (%a4,%d0.l),%a0
	move.l %a0,-404(%a5)
	move.w (%a0),%d4
	move.b 2(%a0),-449(%a5)
	move.b 3(%a0),-469(%a5)
	clr.l %d0
	move.b -469(%a5),%d0
	move.w .L5378(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5378:
	.word .L5383-.L5378
	.word .L5382-.L5378
	.word .L5381-.L5378
	.word .L5380-.L5378
	.word .L5379-.L5378
	.word .L5377-.L5378
.L5379:
	moveq #0,%d0
	not.b %d0
	and.l %d4,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -54(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	bfextu %d4{#16:#8},%d5
	move.b %d5,-469(%a5)
	move.b -30(%a5),%d6
	move.w -50(%a5),%d1
	move.w -48(%a5),%d0
	move.w %d1,%d4
	add.w #-2048,%d4
	lea (16,%sp),%sp
	cmp.w #-4097,%d4
	jhi .L5921
	not.w %d1
	moveq #15,%d4
	asr.w %d4,%d1
	add.w #-32768,%d1
	move.w %d1,-454(%a5)
.L5407:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5408
	not.w %d0
	moveq #15,%d5
	asr.w %d5,%d0
	add.w #-32768,%d0
	move.w %d0,-468(%a5)
.L5409:
	move.b -29(%a5),%d4
.L5406:
	cmp.b #7,-469(%a5)
	jhi .L5395
	clr.l %d1
	move.b -469(%a5),%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	move.l %a0,-404(%a5)
	lea (70,%a0),%a1
	move.l %a1,-440(%a5)
	move.b -469(%a5),%d5
	cmp.b 2245(%a2),%d5
	sne %d0
	neg.b %d0
	cmp.b #-1,%d6
	seq %d1
	neg.b %d1
	or.b %d1,%d0
	jeq .L5922
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5424
	move.l -404(%a5),%a6
	move.w -454(%a5),60(%a6)
	move.w -468(%a5),62(%a6)
	clr.w %d0
	bfins %d6,%d0{#16:#8}
	move.b %d4,%d0
	move.w %d0,70(%a6)
	move.w #2,(%a6)
	move.b #2,59(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d5
	move.b %d4,-418(%a5)
	move.b %d6,-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
.L5399:
.L5396:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
.L5873:
	move.l -216(%a5),%a4
	move.w %d7,%d4
	move.l %a2,%d7
.L5363:
	tst.b %d3
	jne .L5876
	move.l -444(%a5),%a6
	tst.b 107(%a6)
	jne .L5370
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jne .L5657
	jra .L5917
.L5380:
	and.l #65535,%d4
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d4,%a1
	addq.l #1,%a1
	cmp.l %d0,%d4
	jcc .L5391
	move.b (%a0,%d4.l),-469(%a5)
	move.l %d4,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5391
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d4
	move.l %d4,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5391
	move.b (%a0,%d1.l),%d4
	pea -136(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d5
	move.w %d5,-454(%a5)
	move.w %d0,-468(%a5)
	addq.l #4,%sp
	jra .L5406
.L5381:
	move.w 10(%a2),%d4
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-468(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5923
	move.w 12(%a2),-456(%a5)
	cmp.w #-1,-456(%a5)
	jeq .L5403
	move.w -456(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5403
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5689
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-228(%a5)
	clr.l -224(%a5)
	move.l -228(%a5),%d4
	or.l -224(%a5),%d4
	jeq .L5888
.L5621:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5885
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5885
.L5658:
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5935:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5382:
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	and.l #255,%d4
	move.l %d4,%a6
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	move.b -449(%a5),%d4
	btst #2,%d4
	jeq .L5924
	tst.b %d0
	jne .L5925
.L5400:
	move.b %d2,%d4
	subq.b #1,%d4
	move.b 107(%a4),%d2
	cmp.b %d4,%d2
	jls .L5884
	move.b %d4,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-308(%a5)
	clr.l -304(%a5)
	move.l -308(%a5),%d1
	or.l -304(%a5),%d1
	jeq .L5692
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5692
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcc .L5658
.L5692:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d4,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5377:
	move.b %d4,-469(%a5)
	move.w %d4,%d1
	and.w #255,%d1
	cmp.b #7,%d4
	jhi .L5395
	and.l #65535,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	move.l %a0,-404(%a5)
	lea (70,%a0),%a1
	move.l %a1,-440(%a5)
	move.b 70(%a0),%d6
	cmp.b #-1,%d6
	jeq .L5926
	cmp.b 2246(%a2),%d6
	jne .L5672
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5927
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-364(%a5)
	clr.l -360(%a5)
	move.l -364(%a5),%d1
	or.l -360(%a5),%d1
	jne .L5675
	move.b %d4,2245(%a2)
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
.L5885:
	move.b 107(%a4),%d2
.L5884:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5383:
	tst.w %d4
	jne .L5928
	subq.b #1,%d2
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.l %a0,%d6
	and.l #65536,%d6
	move.l %d6,-396(%a5)
	clr.l -392(%a5)
	move.l -396(%a5),%d0
	or.l -392(%a5),%d0
	jeq .L5396
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %a0,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5396
	move.l %a1,%d1
	bfextu %d1{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5396
	clr.w 2252(%a2)
.L5898:
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5925:
	bfextu %d0{#16:#8},%d4
	move.b %d4,-465(%a5)
	cmp.b #2,108(%a4)
	seq %d1
	neg.b %d1
	move.b %d0,-472(%a5)
	cmp.b #16,%d0
	jls .L5401
	move.b #16,-472(%a5)
.L5401:
	clr.l %d4
	and.l #255,%d1
	move.l %d1,-456(%a5)
.L5402:
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	pea -156(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	btst #0,-150(%a5)
	jeq .L5575
	move.b -465(%a5),%d0
	add.b %d6,%d0
	bfextu %d0{#24:#5},%d1
	move.l %d1,%a0
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.b 2160(%a2,%a0.l),%d1
	jeq .L5575
.L5582:
	addq.b #1,%d6
	cmp.b -472(%a5),%d6
	jeq .L5583
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	jra .L5402
.L5575:
	move.w -154(%a5),%d0
	jne .L5929
.L5581:
	moveq #15,%d3
	cmp.l %d4,%d3
	jcs .L5585
	move.b %d6,2196(%a2,%d4.l)
	addq.l #1,%d4
	jra .L5582
.L5929:
	move.l %d3,-124(%a5)
	move.l %d5,-120(%a5)
	and.l #65535,%d0
	move.l %d0,-116(%a5)
	pea -124(%a5)
	move.l -456(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	lea (12,%sp),%sp
	tst.l %d0
	jne .L5581
	jra .L5582
.L5923:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d2,%d0
	jcc .L5689
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d6
	and.l #65536,%d6
	move.l %d6,-260(%a5)
	clr.l -256(%a5)
	move.l -260(%a5),%d1
	or.l -256(%a5),%d1
	jne .L5621
.L5888:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
.L5937:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5922:
	cmp.b 2246(%a2),%d6
	jne .L5671
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5878
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-372(%a5)
	clr.l -368(%a5)
	move.l -372(%a5),%d3
	or.l -368(%a5),%d3
	jeq .L5878
	clr.b %d3
	move.b %d6,-435(%a5)
	move.b %d4,-429(%a5)
	move.b %d6,-430(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d0
.L5430:
	move.l %a0,%d1
	move.l %a1,%d2
	move.w %a0,%d2
	swap %d2
	cmp.l 96(%a4),%d2
	jne .L5435
	move.l %a1,%d2
	bfextu %d2{#16:#8},%d1
	cmp.l -460(%a5),%d1
	jcs .L5435
	clr.w 2252(%a2)
.L5435:
	tst.b %d0
	jne .L5433
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
.L5437:
	tst.b %d3
	jeq .L5885
.L5438:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
.L5439:
	cmp.l %d3,%d2
	jeq .L5440
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5440
	move.l -472(%a5),%a6
	cmp.b #2,12(%a6)
	jeq .L5930
.L5440:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5439
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5931
.L5443:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	move.l 2192(%a2),%d1
	moveq #31,%d2
	and.l %d6,%d2
	moveq #1,%d0
	lsl.l %d2,%d0
	move.l %d1,%d2
	and.l %d0,%d2
	addq.l #8,%sp
	jne .L5678
	move.b %d6,%d2
	move.b %d2,2247(%a2)
	or.l %d0,%d1
	move.l %d1,2192(%a2)
	move.b %d6,2246(%a2)
	clr.w 2232(%a2)
	move.l #512,%d0
	or.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a2),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a2)
	lea (24,%sp),%sp
	lea (896,%a2),%a0
	move.l -220(%a5),%a1
.L5445:
	tst.l (%a0)
	jeq .L5932
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5445
	tst.b 2342(%a2)
	jne .L5446
	move.b #2,2342(%a2)
.L5446:
	clr.l %d0
.L5448:
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #7,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5940:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5930:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5440
.L5931:
	move.l -464(%a5),%a6
	move.b #3,908(%a6)
	jra .L5443
.L5671:
	move.b %d6,-430(%a5)
	moveq #1,%d3
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5419
.L5420:
	move.b -449(%a5),%d5
	btst #2,%d5
	jne .L5422
	move.l -464(%a5),%a0
	or.b #4,802(%a0,%a6.l)
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5422
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -84(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w -78(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d5
	lea (28,%sp),%sp
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5419:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5420
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d5
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5422:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5425
	tst.b %d3
	jne .L5933
.L5879:
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
.L5934:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
	jra .L5439
.L5933:
	move.l -440(%a5),%a6
	move.b -430(%a5),(%a6)
	move.l -404(%a5),%a6
	move.w -454(%a5),60(%a6)
	move.w -468(%a5),62(%a6)
	move.b %d4,71(%a6)
	move.w #2,(%a6)
	move.b #2,59(%a6)
	move.b %d4,-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
	jra .L5934
.L5408:
	lsl.w #4,%d0
	move.w %d0,-468(%a5)
	move.b -29(%a5),%d4
	jra .L5406
.L5921:
	lsl.w #4,%d1
	move.w %d1,-454(%a5)
	jra .L5407
.L5424:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d1
	and.l #65536,%d1
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d2
	or.l -384(%a5),%d2
	jne .L5673
	move.l -404(%a5),%a6
	move.b %d6,70(%a6)
	move.w -454(%a5),60(%a6)
	move.w -468(%a5),62(%a6)
	move.b %d4,71(%a6)
	move.w #2,(%a6)
	move.b #2,59(%a6)
	move.b %d4,-418(%a5)
	move.b %d6,-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b 107(%a4),%d2
	jra .L5884
.L5928:
	move.l 2324(%a2),%a6
	move.l 2328(%a2),-468(%a5)
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-480(%a5)
	move.l %a6,-148(%a5)
	move.l -468(%a5),-144(%a5)
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.l -480(%a5),%d6
	move.b (%a6,%d6.l),-452(%a5)
	cmp.b #31,-452(%a5)
	jls .L5450
	subq.b #1,%d2
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d4
	move.l 2256(%a2),%d5
	move.l %d4,%d0
	and.l #65536,%d0
	move.l %d0,-348(%a5)
	clr.l -344(%a5)
	move.l -348(%a5),%d1
	or.l -344(%a5),%d1
	jeq .L5884
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5884
	bfextu %d5{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5884
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5935
.L5878:
	move.l -404(%a5),%a6
	move.b %d6,70(%a6)
	move.w -454(%a5),60(%a6)
	move.w -468(%a5),62(%a6)
	move.b %d4,71(%a6)
	move.w #2,(%a6)
	move.b #2,59(%a6)
	move.b %d4,-418(%a5)
	move.b %d6,-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.b %d6,-430(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
	move.b 107(%a4),%d2
	jra .L5884
.L5678:
	st %d2
	move.b %d2,2247(%a2)
	or.l %d0,%d1
	move.l %d1,2192(%a2)
	move.b %d6,2246(%a2)
	clr.w 2232(%a2)
	move.l #512,%d0
	or.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a2),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a2)
	lea (24,%sp),%sp
	lea (896,%a2),%a0
	move.l -220(%a5),%a1
	jra .L5445
.L5403:
	move.b 14(%a2),%d6
	move.w %d4,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5587
	move.b 2245(%a2),-452(%a5)
	cmp.b #7,-452(%a5)
	jhi .L5588
	move.w %d4,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5589
	clr.w -424(%a5)
	clr.w -440(%a5)
.L5590:
	clr.l %d0
	move.b -452(%a5),%d0
	move.l %d0,-404(%a5)
	move.l %d0,%d1
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a6
	move.l %a6,-480(%a5)
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L5592
	move.w 60(%a6),%d0
	move.b 15(%a2),%d1
	move.w %d1,%a0
	cmp.w 2(%a2),%d0
	jne .L5593
	move.w 62(%a6),%d1
	cmp.w 4(%a2),%d1
	jeq .L5936
.L5593:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5598
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5396
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-244(%a5)
	clr.l -240(%a5)
	move.l -244(%a5),%d4
	or.l -240(%a5),%d4
	jne .L5621
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
	jra .L5937
.L5936:
	move.w -424(%a5),%d3
	cmp.w 6(%a2),%d3
	jne .L5596
	move.w -440(%a5),%d5
	cmp.w 8(%a2),%d5
	jne .L5596
.L5594:
	move.w #512,%d5
	cmp.w %a1,%d5
	jeq .L5938
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5620
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-268(%a5)
	clr.l -264(%a5)
	move.l -268(%a5),%d5
	or.l -264(%a5),%d5
	jne .L5615
.L5620:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5623
	bfextu %d0{#16:#8},%d5
	cmp.w #255,%d4
	jhi .L5636
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5636
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d4,%d0
	jhi .L5636
	move.b %d4,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5636
	cmp.w #63,%d4
	jhi .L5631
	move.l -476(%a5),%a6
	move.l -468(%a5),%d0
	btst #0,(%a6,%d0.l)
	jeq .L5939
.L5636:
	cmp.b #-1,%d6
	jeq .L5870
.L5882:
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
.L5635:
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5883:
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	bfextu %d0{#0:#16},%d1
.L5650:
	btst #0,%d1
	jne .L5691
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5885
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5391
	cmp.l %d0,%d2
	jls .L5391
	move.l -452(%a5),%a6
	move.b (%a6,%d0.l),%d0
	jeq .L5885
	move.l -452(%a5),%a6
	move.b (%a6,%d3.l),%d1
	clr.l %d4
	move.b %d1,%d4
	jmi .L5654
	clr.w %d1
	move.b 2032(%a2,%d4.l),%d1
	and.w #255,%d0
	and.l #0xFFFF,%d1
	divu.w %d0,%d1
	move.l %d1,%d0
	swap %d0
	move.b %d0,%d1
	addq.b #1,%d1
	move.b %d1,2032(%a2,%d4.l)
	and.l #255,%d0
	add.l %d0,%d0
	move.l %d3,%a1
	lea 2(%a1,%d0.l),%a0
	cmp.l %a0,%d2
	jls .L5520
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5520
	move.l -452(%a5),%a6
	clr.w %d0
	move.b (%a6,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a6,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5638:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5886:
	move.l %d0,-(%sp)
.L5893:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
.L5958:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5924:
	move.b -449(%a5),%d2
	or.b #4,%d2
	move.l -404(%a5),%a6
	move.b %d2,2(%a6)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5893
.L5672:
	move.b -429(%a5),%d4
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5420
	jra .L5419
.L5926:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5429
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5689:
	clr.b %d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5673:
	move.b %d6,-435(%a5)
	jra .L5430
.L5927:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5450:
	move.l -480(%a5),%d6
	addq.l #1,%d6
	move.l 96(%a4),-456(%a5)
	move.b 108(%a4),-424(%a5)
	cmp.b #2,-424(%a5)
	seq %d0
	neg.b %d0
	move.b %d0,-440(%a5)
	clr.l %d0
	move.b -452(%a5),%d0
	move.l %d0,%a1
	move.w .L5455(%pc,%a1.l*2),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5455:
	.word .L5453-.L5455
	.word .L5482-.L5455
	.word .L5481-.L5455
	.word .L5481-.L5455
	.word .L5480-.L5455
	.word .L5479-.L5455
	.word .L5478-.L5455
	.word .L5477-.L5455
	.word .L5476-.L5455
	.word .L5475-.L5455
	.word .L5474-.L5455
	.word .L5473-.L5455
	.word .L5473-.L5455
	.word .L5472-.L5455
	.word .L5471-.L5455
	.word .L5470-.L5455
	.word .L5469-.L5455
	.word .L5468-.L5455
	.word .L5468-.L5455
	.word .L5467-.L5455
	.word .L5466-.L5455
	.word .L5465-.L5455
	.word .L5464-.L5455
	.word .L5463-.L5455
	.word .L5462-.L5455
	.word .L5461-.L5455
	.word .L5460-.L5455
	.word .L5459-.L5455
	.word .L5458-.L5455
	.word .L5457-.L5455
	.word .L5456-.L5455
	.word .L5454-.L5455
.L5425:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-356(%a5)
	clr.l -352(%a5)
	move.l -356(%a5),%d5
	or.l -352(%a5),%d5
	jne .L5676
	tst.b %d3
	jeq .L5879
	move.b -430(%a5),-435(%a5)
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
.L5433:
	move.l -440(%a5),%a6
	move.b -435(%a5),(%a6)
	move.l -404(%a5),%a6
	move.w -454(%a5),60(%a6)
	move.w -468(%a5),62(%a6)
	move.b %d4,71(%a6)
	move.w #2,(%a6)
	move.b #2,59(%a6)
	move.b %d4,-418(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	tst.b %d3
	jne .L5438
	jra .L5885
.L5932:
	move.l %d0,(%a0)
	clr.l 4(%a0)
	clr.w 8(%a0)
	move.w #-255,10(%a0)
	move.b #2,12(%a0)
	swap %d1
	clr.w %d1
	or.w #256,%d1
	move.l %d1,-96(%a0)
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #7,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5940
.L5919:
	move.l -448(%a5),%d4
	tst.b 2342(%a2)
	jne .L5372
	move.b #1,2342(%a2)
.L5372:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5360
	tst.b 107(%a4)
	jne .L5360
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5656
	clr.l 96(%a4)
.L5941:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5656:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5941
.L5429:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-380(%a5)
	clr.l -376(%a5)
	move.l -380(%a5),%d1
	or.l -376(%a5),%d1
	jeq .L5431
	move.b -418(%a5),%d4
	move.w -426(%a5),-468(%a5)
	move.w -428(%a5),-454(%a5)
	clr.b %d0
	jra .L5430
.L5583:
	tst.l %d4
	jeq .L5400
	move.b %d4,2249(%a2)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #6,904(%a6)
	move.b 107(%a4),%d2
	jra .L5884
.L5592:
	move.l -468(%a5),-(%sp)
	move.l -404(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5599
	move.l -464(%a5),%a6
	move.l 896(%a6),-(%sp)
	moveq #1,%d1
	and.l %d0,%d1
	move.l %d1,-(%sp)
	clr.l %d0
	move.b -182(%a5),%d0
	move.l %d0,-(%sp)
	move.w -184(%a5),%d0
	move.l %d0,-(%sp)
	move.w -186(%a5),%d0
	move.l %d0,-(%sp)
	move.l -404(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-168,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	btst #0,-167(%a5)
	jeq .L5942
	move.l -166(%a5),%a0
	move.l -480(%a5),%a6
	move.w (%a6),%d0
	cmp.w #2,%d0
	jeq .L5687
	btst #0,13(%a6)
	jne .L5943
	move.l -480(%a5),%a6
	btst #0,7(%a6)
	jeq .L5619
	move.w 8(%a6),%d0
	move.w 10(%a6),%d1
.L5618:
	clr.l %d2
	move.w -424(%a5),%d2
	move.l %d2,-288(%a5)
	clr.l -292(%a5)
	move.l -292(%a5),%d2
	move.l -288(%a5),%d3
	swap %d2
	swap %d3
	move.w %d3,%d2
	clr.w %d3
	or.w %d1,%d2
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	move.l %d2,-208(%a5)
	move.l %d3,%d4
	or.w -440(%a5),%d4
	move.l %d4,-204(%a5)
	move.w -406(%a5),%d0
.L5616:
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
.L5891:
	move.b -452(%a5),904(%a6)
.L5896:
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5971:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5587:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5622
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-236(%a5)
	clr.l -232(%a5)
	move.l -236(%a5),%d0
	or.l -232(%a5),%d0
	jeq .L5622
.L5615:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5620
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5620
	clr.w 2252(%a2)
	jra .L5620
.L5622:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a1
	jsr (%a1)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jeq .L5663
.L5623:
	cmp.b #-1,%d6
	jeq .L5944
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	clr.l %d3
	move.b %d6,%d3
	move.l %d3,-460(%a5)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
.L5645:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5651
.L5691:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5886
.L5651:
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l %d5,%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l -468(%a5),(%sp)
	move.l -460(%a5),-(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	jra .L5883
.L5938:
	cmp.b -452(%a5),%d4
	jeq .L5606
	move.w %d4,%d5
	and.w #255,%d5
	cmp.b #7,%d4
	jhi .L5607
	and.l #65535,%d5
	move.l %d5,%d3
	lsl.l #3,%d3
	add.l %d5,%d3
	lsl.l #2,%d3
	add.l %d5,%d3
	add.l %d3,%d3
	move.w 78(%a2,%d3.l),%a0
	move.w 76(%a2,%d3.l),%a1
	cmp.w %a1,%d0
	jne .L5608
	cmp.w %a0,%d1
	jne .L5608
	move.l -480(%a5),%a6
	move.b 71(%a6),-469(%a5)
.L5613:
	move.l -480(%a5),%a6
	move.b -469(%a5),71(%a6)
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5614
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-300(%a5)
	clr.l -296(%a5)
	move.l -300(%a5),%d1
	or.l -296(%a5),%d1
	jne .L5615
.L5614:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5623
.L5663:
	bfextu %d0{#16:#8},%d5
	cmp.b #-1,%d6
	jne .L5882
.L5870:
	cmp.b #-1,%d5
	jeq .L5945
	move.b %d5,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	jra .L5635
.L5676:
	move.b -430(%a5),-435(%a5)
	move.b %d3,%d0
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d3
	jra .L5430
.L5675:
	move.b -429(%a5),%d4
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	clr.b %d0
	jra .L5430
.L5944:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5946
	move.l -452(%a5),%a6
	move.b 1(%a6),%d6
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	tst.b %d6
	jne .L5871
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	clr.b %d6
	clr.l -460(%a5)
.L5948:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5691
	jra .L5651
.L5596:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5594
.L5598:
	move.l -480(%a5),%a6
	move.w (%a6),%d3
	move.l 20(%a6),-472(%a5)
	move.l 46(%a6),-484(%a5)
	move.w 54(%a6),%a1
	move.w 56(%a6),%d5
	move.b 59(%a6),%d1
	move.w %a0,%d0
	addq.b #1,%d0
	move.b %d0,15(%a2)
	cmp.w #2,%d3
	jeq .L5947
	move.l -464(%a5),%a6
	move.l -472(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	jra .L5896
.L5589:
	move.w %d4,%d1
	and.w #255,%d1
	move.w %d4,%d0
	and.w #248,%d0
	jne .L5591
	and.l #65535,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.w 76(%a2,%d0.l),-424(%a5)
	move.w 78(%a2,%d0.l),-440(%a5)
	jra .L5590
.L5431:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	jra .L5884
.L5599:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5620
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-276(%a5)
	clr.l -272(%a5)
	move.l -276(%a5),%d0
	or.l -272(%a5),%d0
	jeq .L5620
	jra .L5615
.L5947:
	cmp.b #2,%d1
	jeq .L5592
	cmp.w %a1,%d5
	jls .L5592
	move.l -464(%a5),%a6
	move.l -484(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5962:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5942:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5620
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-284(%a5)
	clr.l -280(%a5)
	move.l -284(%a5),%d1
	or.l -280(%a5),%d1
	jeq .L5620
	jra .L5615
.L5871:
	and.l #255,%d6
	clr.l %d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
.L5642:
	move.l %d3,-460(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5643
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5646
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l %d5,%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l -468(%a5),(%sp)
	move.l %d3,-(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5646
.L5643:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5642
	clr.l %d3
.L5647:
.L5648:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5649
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5647
	clr.b %d6
	clr.l -460(%a5)
	jra .L5948
.L5646:
	move.b %d3,%d6
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea (-200,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	addq.l #8,%sp
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5691
	jra .L5651
.L5649:
	move.b %d3,%d6
	move.l %d3,-460(%a5)
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5691
	jra .L5651
.L5939:
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5636
	cmp.b #1,%d6
	jeq .L5633
	cmp.b #-1,%d6
	jne .L5882
	cmp.b #-1,%d5
	jeq .L5639
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,-(%sp)
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jeq .L5639
	move.b %d5,%d6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5883
.L5456:
	lsl.l #2,%d1
	lea (%a4,%d1.l),%a1
	move.l -460(%a5),%d0
.L5508:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5558
	tst.b -1(%a1)
	jeq .L5559
.L5558:
	subq.l #4,%a1
	cmp.l %a4,%a1
	jeq .L5682
	subq.l #1,%d0
	jra .L5508
.L5559:
	move.l %d0,-460(%a5)
	cmp.b %d2,%d0
	jcc .L5898
	move.b %d0,%d2
.L5560:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-332(%a5)
	clr.l -328(%a5)
	move.l -332(%a5),%d4
	or.l -328(%a5),%d4
	jeq .L5396
	move.l %a1,%d6
	bfextu %d6{#16:#8},%d4
	cmp.l %d4,%d1
	jhi .L5396
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jne .L5396
.L5965:
	clr.w 2252(%a2)
	jra .L5898
.L5682:
	move.b -469(%a5),%d2
	clr.l %d1
	jra .L5560
.L5457:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.b %d2
	jne .L5554
	clr.w 2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jeq .L5881
	tst.w 2238(%a2)
	jne .L5557
	move.w #16384,2238(%a2)
.L5557:
	move.w #16384,%d2
	and.l #0xFFFF,%d2
	divu.w %d0,%d2
	move.w %d0,%d1
	muls.w %d2,%d1
	cmp.w #16384,%d1
	sne %d1
	ext.w %d1
	move.w %d2,%d0
	sub.w %d1,%d0
	move.l #2242,%d1
.L5555:
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5949:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5554:
	move.w #16384,2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jne .L5557
	move.w #16384,%d0
.L5881:
	move.l #2238,%d1
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5949
.L5460:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	tst.w 2252(%a2)
	jne .L5885
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
.L5890:
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
.L5950:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5461:
	addq.w #1,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L5950
.L5458:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	lea f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,%a6
	jsr (%a6)
	move.w %d0,%d2
	move.l %d3,-(%sp)
	jsr (%a6)
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #8,%sp
	cmp.w #-32768,%d2
	jeq .L5951
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5551
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-400(%a5)
.L5552:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5553
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-398(%a5)
	move.w -406(%a5),%d1
.L5505:
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.w -400(%a5),%d0
	move.l %d0,2232(%a2)
	move.w -398(%a5),2236(%a2)
	move.l -456(%a5),2224(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5952:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5459:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b 2251(%a2),%d1
	jeq .L5885
	move.b %d1,2251(%a2)
	cmp.b #-1,%d1
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #8,%d0
	and.w #255,%d1
	or.w %d1,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	jra .L5890
.L5551:
	lsl.w #4,%d2
	move.w %d2,-400(%a5)
	jra .L5552
.L5951:
	clr.w %d1
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.w -400(%a5),%d0
	move.l %d0,2232(%a2)
	move.w -398(%a5),2236(%a2)
	move.l -456(%a5),2224(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5952
.L5464:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d3
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
.L5543:
	cmp.l -448(%a5),%d2
	jeq .L5544
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5544
	move.l -472(%a5),%a6
	cmp.b 10(%a6),%d3
	jeq .L5953
.L5544:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5543
	cmp.b 106(%a4),%d3
	jne .L5885
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L5950
.L5633:
	move.l #65535,-(%sp)
	pea 1.w
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5635
.L5639:
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d4,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5886
.L5553:
	lsl.w #4,%d0
	move.w %d0,-398(%a5)
	move.w -406(%a5),%d1
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.w -400(%a5),%d0
	move.l %d0,2232(%a2)
	move.w -398(%a5),2236(%a2)
	move.l -456(%a5),2224(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5952
.L5462:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5954
.L5547:
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	clr.l %d0
	move.b %d2,%d0
	swap %d0
	clr.w %d0
	moveq #1,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (28,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5463:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5893
.L5954:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5547
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5956:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5466:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5955
.L5497:
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	swap %d2
	clr.w %d2
	or.w #512,%d2
	move.l %d2,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (20,%sp),%sp
.L5973:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5467:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.w %d0
	jne .L5496
	moveq #1,%d0
.L5496:
	and.l #65535,%d0
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #1,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5465:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l %a2,%d1
	add.l #1776,%d1
	lea (896,%a2),%a0
.L5541:
	tst.l (%a0)
	jeq .L5542
	cmp.b 10(%a0),%d2
	jeq .L5885
.L5542:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5541
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	pea 3.w
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (16,%sp),%sp
.L5964:
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5955:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5497
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5956
.L5953:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5544
.L5468:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5539
	cmp.b #18,-452(%a5)
	seq %d1
	neg.b %d1
	move.l -476(%a5),%a6
	move.b %d1,(%a6,%d2.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5469:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5391
	cmp.l -468(%a5),%d0
	jcc .L5391
	move.b (%a6,%d6.l),%d1
	move.b (%a6,%d0.l),%d2
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5538
	move.b %d2,1680(%a2,%d0.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5454:
	clr.b 107(%a4)
	move.l %a2,%d0
	add.l #1776,%d0
	lea (896,%a2),%a0
.L5509:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5509
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5561:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -476(%a5),%a0
	jne .L5561
	move.w 2238(%a2),2240(%a2)
	move.b #1,2244(%a2)
	clr.w 2252(%a2)
	pea 1792.w
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	jra .L5890
.L5476:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	clr.l %d0
	move.b -440(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	lea (12,%sp),%sp
	cmp.b #63,%d2
	jhi .L5533
	and.l #255,%d2
	move.l %d0,1776(%a2,%d2.l*4)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5472:
	addq.w #8,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5893
.L5473:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	clr.l %d3
	move.b %d2,%d3
	move.l -480(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-456(%a5)
	cmp.l -468(%a5),%a0
	jcc .L5391
	move.b (%a6,%a0.l),%d4
	clr.l %d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -454(%a5),%d0
	move.l -404(%a5),%a0
	move.w %d0,(%a0)
	tst.b %d2
	jlt .L5534
	lea 2032(%a2,%d3.l),%a1
	move.l %a1,-460(%a5)
	move.b (%a1),%d5
	cmp.b #11,-452(%a5)
	jeq .L5957
	subq.b #1,%d5
	move.b %d5,-452(%a5)
	move.l 2216(%a2),%d2
	move.l 2220(%a2),%d3
	move.l #-1640531527,%d1
	add.l #2135587861,%d3
	addx.l %d1,%d2
	move.l %d3,%d1
	moveq #30,%d5
	lsr.l %d5,%d1
	move.l %d1,%a0
	lea (%a0,%d2.l*4),%a0
	move.l %a0,%d1
	move.l %d2,%d0
	lsr.l %d5,%d0
	eor.l %d2,%d0
	eor.l %d3,%d1
	muls.l #484763065,%d0
	move.l %d1,%d5
	muls.l #-1084733587,%d5
	add.l %d5,%d0
	mulu.l #484763065,%d6:%d1
	move.l %d6,%a1
	add.l %d0,%a1
	move.l %a1,%d0
	lsl.l #5,%d0
	move.l %d0,%a0
	move.l %d1,%d0
	moveq #27,%d5
	lsr.l %d5,%d0
	add.l %a0,%d0
	move.l %a1,%d6
	lsr.l %d5,%d6
	move.l %a1,%d5
	eor.l %d5,%d6
	eor.l %d1,%d0
	move.l %d6,%d1
	muls.l #321982955,%d1
	move.l %d0,%d6
	muls.l #-1798288965,%d6
	add.l %d6,%d1
	move.l %d0,%d5
	mulu.l #321982955,%d0:%d5
	add.l %d1,%d0
	move.l %d0,%d6
	add.l %d6,%d6
	move.l %d5,%d1
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	add.l %d6,%d1
	move.l %d5,%d6
	move.l %d0,%d5
	add.l %d5,%d5
	subx.l %d5,%d5
	neg.l %d5
	eor.l %d0,%d5
	move.l %d5,-414(%a5)
	eor.l %d1,%d6
	move.l %d6,-410(%a5)
	cmp.b -452(%a5),%d4
	jls .L5569
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5570
	moveq #1,%d0
.L5570:
	and.l #255,%d0
	move.l %d0,-320(%a5)
	clr.l -324(%a5)
	move.l -320(%a5),-(%sp)
	move.l -324(%a5),-(%sp)
	move.l -410(%a5),-(%sp)
	move.l -414(%a5),-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.b %d1,%d0
	cmp.b #1,%d4
	jeq .L5572
	cmp.b -452(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-469(%a5)
.L5572:
	move.l %d2,2216(%a2)
	move.l %d3,2220(%a2)
	add.b -469(%a5),%d0
.L5568:
	move.b %d0,%d1
	addq.b #1,%d1
	move.l -460(%a5),%a0
	move.b %d1,(%a0)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -456(%a5),%d0
	cmp.l -468(%a5),%d0
	jcc .L5520
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5520
	clr.l %d1
	move.b (%a6,%d0.l),%d1
	moveq #24,%d0
	lsl.l %d0,%d1
	clr.l %d0
	move.b (%a6,%a0.l),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5958
.L5474:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %d3,-(%sp)
	clr.l %d0
	move.b -440(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	lea (16,%sp),%sp
	tst.l %d0
	jne .L5959
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5475:
	move.l %d6,-140(%a5)
	move.l %a5,%d2
	add.l #-148,%d2
	move.l %d2,-(%sp)
	lea f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,%a6
	jsr (%a6)
	move.w %d0,%d3
	move.l %d2,-(%sp)
	jsr (%a6)
	move.w %d0,%d4
	move.l %d2,-(%sp)
	clr.l %d0
	move.b -440(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	lea (20,%sp),%sp
	tst.l %d0
	jne .L5490
	move.w %d4,%d3
.L5490:
	swap %d3
	clr.w %d3
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5958
.L5959:
	swap %d2
	clr.w %d2
	move.l %d2,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5958
.L5569:
	tst.b %d4
	jne .L5573
	moveq #1,%d4
.L5573:
	and.l #255,%d4
	move.l %d4,-312(%a5)
	clr.l -316(%a5)
	move.l -312(%a5),-(%sp)
	move.l -316(%a5),-(%sp)
	move.l -410(%a5),-(%sp)
	move.l -414(%a5),-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.b %d1,%d0
	move.l %d2,2216(%a2)
	move.l %d3,2220(%a2)
	add.b -469(%a5),%d0
	jra .L5568
.L5957:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5568
	move.b %d5,%d0
	jra .L5568
.L5470:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	and.l #255,%d0
	swap %d0
	clr.w %d0
	moveq #5,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5958
.L5471:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d1
	jhi .L5537
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	st 86(%a2,%d0.l)
	move.w #2,16(%a2,%d0.l)
	move.b #2,75(%a2,%d0.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5480:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5391
	cmp.l -468(%a5),%d0
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	move.b (%a6,%d0.l),%d1
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d2
	jhi .L5517
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5960
	move.b %d1,44(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5478:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jne .L5885
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5885
	clr.l %d1
	move.b %d0,%d1
	move.b %d2,1744(%a2,%d1.l)
	addq.b #1,%d0
	move.b %d0,2248(%a2)
	move.l #1280,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	jra .L5890
.L5479:
	move.l -480(%a5),%d1
	addq.l #2,%d1
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d6
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%d1
	jcc .L5391
	move.b (%a6,%d1.l),%d5
	cmp.l -468(%a5),%d0
	jcc .L5391
	move.b (%a6,%d0.l),-457(%a5)
	addq.w #4,%d4
	move.l -404(%a5),%a0
	move.w %d4,(%a0)
	move.l 2212(%a2),%d3
	move.l %d3,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a2)
	clr.l %d2
	move.b %d6,%d2
	move.l %d2,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -70(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	clr.l %d0
	move.w -60(%a5),%d0
	clr.l %d1
	move.b %d5,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	lea (16,%sp),%sp
	cmp.l -468(%a5),%d0
	jcc .L5520
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5520
	move.b (%a6,%d0.l),%d1
	move.b (%a6,%a0.l),%d0
	cmp.b #7,%d6
	jhi .L5522
	lsl.w #8,%d1
	and.w #255,%d0
	or.w %d0,%d1
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	move.w #2,(%a0)
	clr.w 64(%a0)
	tst.b %d5
	jeq .L5961
	move.l %d3,46(%a0)
	move.l -456(%a5),50(%a0)
	clr.w 54(%a0)
	move.w %d1,56(%a0)
	move.b %d5,58(%a0)
	move.b -457(%a5),%d0
	lsr.b #1,%d0
	and.b #1,%d0
	move.b %d0,59(%a0)
	move.b -457(%a5),%d2
	btst #0,%d2
	jeq .L5885
	move.l -464(%a5),%a6
	move.l %d3,900(%a6)
	move.b %d6,904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5962
.L5482:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d4
	clr.l %d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-424(%a5)
	jeq .L5512
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5963
.L5512:
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (16,%sp),%sp
	jra .L5964
.L5453:
	subq.b #1,%d2
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d0
	move.l 2256(%a2),%d1
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.l %d0,%d4
	and.l #65536,%d4
	move.l %d4,-340(%a5)
	clr.l -336(%a5)
	move.l -340(%a5),%d6
	or.l -336(%a5),%d6
	jeq .L5396
	bfextu %d1{#16:#8},%d4
	cmp.l -460(%a5),%d4
	jcs .L5396
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jeq .L5965
	jra .L5396
.L5945:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5883
.L5943:
	move.w 14(%a6),%d0
	move.w 16(%a6),%d1
	clr.l %d2
	move.w -424(%a5),%d2
	move.l %d2,-288(%a5)
	clr.l -292(%a5)
	move.l -292(%a5),%d2
	move.l -288(%a5),%d3
	swap %d2
	swap %d3
	move.w %d3,%d2
	clr.w %d3
	or.w %d1,%d2
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	move.l %d2,-208(%a5)
	move.l %d3,%d4
	or.w -440(%a5),%d4
	move.l %d4,-204(%a5)
	move.w -406(%a5),%d0
	jra .L5616
.L5687:
	clr.w %d0
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
	jra .L5891
.L5619:
	btst #0,%d0
	jeq .L5687
	move.l -480(%a5),%a6
	move.w 2(%a6),%d0
	move.w 4(%a6),%d1
	clr.l %d2
	move.w -424(%a5),%d2
	move.l %d2,-288(%a5)
	clr.l -292(%a5)
	move.l -292(%a5),%d2
	move.l -288(%a5),%d3
	swap %d2
	swap %d3
	move.w %d3,%d2
	clr.w %d3
	or.w %d1,%d2
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	move.l %d2,-208(%a5)
	move.l %d3,%d4
	or.w -440(%a5),%d4
	move.l %d4,-204(%a5)
	move.w -406(%a5),%d0
	jra .L5616
.L5608:
	move.w %a1,%d3
	ext.l %d3
	move.w %d0,%a1
	move.l %d3,%d0
	sub.l %a1,%d0
	move.w %a0,%d5
	ext.l %d5
	move.w %d1,%a0
	move.l %d5,%d1
	sub.l %a0,%d1
	move.l %d0,%a6
	tst.l %d0
	jlt .L5966
.L5610:
	tst.l %d1
	jlt .L5967
	move.l %d1,%a0
.L5611:
	cmp.l %d0,%a0
	jls .L5612
	bfextu %d1{#0:#1},%d1
	move.b %d1,-469(%a5)
	jra .L5613
.L5966:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5610
.L5967:
	sub.l %d5,%a0
	jra .L5611
.L5612:
	tst.l %a6
	jlt .L5613
	move.b #3,-469(%a5)
	jra .L5613
.L5606:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5614
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-252(%a5)
	clr.l -248(%a5)
	move.l -252(%a5),%d0
	or.l -248(%a5),%d0
	jne .L5615
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5623
	jra .L5663
.L5477:
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5968
	tst.b %d0
	jeq .L5885
	and.l #255,%d0
	lea 1744(%a2,%d0.l),%a0
	move.l %a0,-472(%a5)
	lea (1744,%a2),%a0
	clr.l %d1
.L5529:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5969
	addq.l #1,%a0
	cmp.l -472(%a5),%a0
	jne .L5529
	move.b 107(%a4),%d2
	jra .L5884
.L5963:
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5512
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.b %d2,904(%a6)
	move.b #9,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5481:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5391
	move.b (%a6,%d6.l),%d2
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%a0
	jcc .L5391
	move.b (%a6,%a0.l),%d3
	cmp.b #2,-452(%a5)
	jeq .L5970
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.l -140(%a5),%d4
	move.w -420(%a5),-180(%a5)
	move.w -416(%a5),-178(%a5)
	move.b -417(%a5),-176(%a5)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	pea -180(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	move.w -180(%a5),-420(%a5)
	move.w -178(%a5),-416(%a5)
	move.b -176(%a5),-417(%a5)
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b -175(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #2,%d1
	jeq .L5516
.L5515:
	cmp.b #7,%d2
	jhi .L5562
	clr.l %d4
	move.b %d2,%d4
	move.l %d4,%d0
	lsl.l #3,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	cmp.b #-1,86(%a2,%d0.l)
	jeq .L5516
	move.l -456(%a5),-(%sp)
	moveq #1,%d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	clr.l %d0
	move.b -417(%a5),%d0
	move.l %d0,-(%sp)
	move.w -416(%a5),-(%sp)
	clr.w -(%sp)
	move.w -420(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	lea (-174,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	move.w -174(%a5),%d0
	and.w #1,%d0
	and.l %d0,%d3
	lea (28,%sp),%sp
	btst #0,%d3
	jeq .L5885
	move.l -464(%a5),%a6
	move.l -172(%a5),900(%a6)
	move.b %d2,904(%a6)
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5971
.L5961:
	move.l %d3,46(%a0)
	move.l -456(%a5),50(%a0)
	clr.w 54(%a0)
	move.w %d1,56(%a0)
	move.w #2,58(%a0)
	move.b 107(%a4),%d2
	jra .L5884
.L5960:
	move.b %d1,71(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5969:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5972
	move.l %a0,-(%sp)
	pea 1744(%a2,%d1.l)
	pea 1744(%a2,%a1.l)
	jsr memmove
	subq.b #1,2248(%a2)
	move.l #1536,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (20,%sp),%sp
	jra .L5973
.L5516:
	tst.b 2342(%a2)
	jne .L5885
	move.b #3,2342(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5362
	jra .L5873
.L5970:
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d4
	move.w %d4,-420(%a5)
	move.w %d0,-416(%a5)
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	st -417(%a5)
	moveq #1,%d1
	jra .L5515
.L5562:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_50
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5522:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_52
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5972:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_54
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L5517:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_51
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5607:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_47
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5631:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5539:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_59
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5534:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5920:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_40
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5349:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5588:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_48
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5533:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_55
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5585:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_41
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5591:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_49
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5391:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5538:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_58
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5968:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_53
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5537:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_57
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5395:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_43
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5946:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5520:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5654:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin:
	lea (-28,%sp),%sp
	movem.l #14398,-(%sp)
	move.l 64(%sp),%a2
	move.l 68(%sp),%a5
	move.l 72(%sp),%d2
	move.l 84(%sp),%d3
	move.l 88(%sp),%d4
.L5975:
	move.l %a5,2324(%a2)
	move.l %d2,2328(%a2)
	move.l 76(%sp),2332(%a2)
	move.l 80(%sp),2336(%a2)
	pea 2252.w
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	lea (12,%sp),%sp
	tst.l %d2
	jeq .L6008
	move.b (%a5),2245(%a2)
	move.l %d3,2216(%a2)
	move.l %d4,2220(%a2)
	moveq #2,%d0
	cmp.l %d2,%d0
	jcc .L5977
	move.b 2(%a5),%d0
	jne .L6009
	moveq #6,%d1
	cmp.l %d2,%d1
	jcc .L6010
	move.b 6(%a5),%d4
	jne .L5994
	moveq #13,%d0
	cmp.l %d2,%d0
	jcc .L5983
.L5993:
	clr.l %d0
	move.b 12(%a5),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 13(%a5),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	pea 255.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn
	lea (16,%sp),%sp
	move.l %a2,64(%sp)
	movem.l (%sp)+,#31772
	lea (28,%sp),%sp
	jra f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
.L6013:
	move.b 6(%a5),%d4
	jeq .L5993
.L5994:
	and.l #255,%d4
	lea (608,%a2),%a3
	clr.l %d3
	lea (34,%sp),%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object,%a4
.L5991:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d3,%d0
	jeq .L6011
	addq.l #1,%d3
	move.b 55(%sp),1072(%a3)
	move.b 56(%sp),%d1
	and.b #1,%d1
	move.b %d1,(%a3)
	addq.l #1,%a3
	cmp.l %d4,%d3
	jne .L5991
	moveq #13,%d0
	cmp.l %d2,%d0
	jcs .L5993
	jra .L5983
.L6009:
	and.l #255,%d0
	subq.l #1,%d0
	moveq #63,%d1
	cmp.l %d0,%d1
	jcs .L6012
.L5982:
	moveq #19,%d1
	cmp.l %d2,%d1
	jcc .L5983
	clr.l %d1
	move.b 18(%a5),%d1
	lsl.l #8,%d1
	or.b 19(%a5),%d1
	move.l %d1,%a0
	cmp.l %d2,%d1
	jhi .L5988
	lea (1776,%a2),%a1
	and.l #65535,%d0
	lsl.l #2,%d0
	lea 1780(%a2,%d0.l),%a3
.L5987:
	move.l %d2,%d0
	sub.l %a0,%d0
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L5988
	clr.l %d0
	move.b (%a5,%a0.l),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 1(%a5,%a0.l),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a5,%a0.l),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a5,%a0.l),%d0
	move.l %d0,(%a1)
	addq.l #4,%a1
	cmp.l %a3,%a1
	jeq .L6013
.L5986:
	clr.l %d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	move.l %a1,%a0
	sub.l %a2,%a0
	lea -1776(%a0,%d0.l),%a0
	cmp.l %d2,%a0
	jls .L5987
.L5988:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6012:
	moveq #63,%d0
	jra .L5982
.L6011:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5983:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6010:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5977:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6008:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6015:
	move.l 830(%a2),%d0
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d1
	add.l %d1,%d0
	move.l %d0,830(%a2)
	move.b #1,834(%a2)
	clr.b 504(%a2)
	clr.l 642(%a2)
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	move.l 554(%a2),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	clr.b 838(%a2)
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
	clr.l 818(%a2)
	move.l 574(%a2),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b 632(%a2)
	lea (28,%sp),%sp
	move.l (%sp)+,%a2
	rts
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4load, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #8248,-(%sp)
.L6018:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746
	move.l 8(%a5),%a2
	move.l 534(%a2),%a3
	move.l %a2,%a4
	move.l 530(%a2),%a2
	move.l %a2,-(%sp)
	pea 6(%a3)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,360(%a3)
	clr.l -(%sp)
	move.l 530(%a4),-(%sp)
	move.l 534(%a4),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L6068
.L6019:
	move.l 6(%a2),-(%sp)
	move.l 2(%a2),-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load
	lea (16,%sp),%sp
	btst #0,-26(%a5)
	jeq .L6020
	clr.l %d0
	move.b -25(%a5),%d0
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_51(%d0.l*8),%a0
	move.l (%a0),%a3
	move.l 4(%a0),%a2
	move.l 8(%a5),%a4
	moveq #-1,%d2
	move.l %d2,818(%a4)
	clr.l 814(%a4)
	move.w #2,%a1
	moveq #12,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_5,%a0
	clr.l %d0
.L6021:
	tst.l %d1
	jne .L6069
.L6024:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L6027
	move.w #1,%a1
	move.l %a2,%d1
	move.l %a3,%a0
	jeq .L6024
	jra .L6069
.L6020:
	move.l -24(%a5),%a3
	tst.l %a3
	jeq .L6070
	move.l -20(%a5),-30(%a5)
	move.l 8(%a5),%a4
	move.b #1,834(%a4)
	clr.b 504(%a4)
	move.l 554(%a4),%a2
	move.l 558(%a4),-46(%a5)
	move.l 562(%a4),-42(%a5)
	move.l 566(%a4),-38(%a5)
	move.l 570(%a4),-34(%a5)
	move.l -46(%a5),2324(%a2)
	move.l -42(%a5),2328(%a2)
	move.l -38(%a5),2332(%a2)
	move.l -34(%a5),2336(%a2)
	pea 2252.w
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	clr.l -6(%a5)
	move.b #1,-2(%a5)
	move.w #1,-16(%a5)
	move.l %a3,-14(%a5)
	move.l -30(%a5),-10(%a5)
	move.l -42(%a5),-(%sp)
	move.l -46(%a5),-(%sp)
	pea -16(%a5)
	move.l %a2,-(%sp)
	jsr (f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0)
	lea (28,%sp),%sp
	tst.b %d0
	jne .L6071
.L6029:
	move.l -46(%a5),2324(%a2)
	move.l -42(%a5),2328(%a2)
	move.l -38(%a5),2332(%a2)
	move.l -34(%a5),2336(%a2)
	pea 2252.w
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L6027:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#7172
	unlk %a5
	rts
.L6068:
	clr.l -(%sp)
	pea 2.w
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L6019
.L6069:
	add.l %a0,%d1
.L6025:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6026
	move.l 8(%a5),%a4
	move.b -1(%a0),734(%a4,%d0.l)
	move.l 814(%a4),%d0
	addq.l #1,%d0
	move.l %d0,814(%a4)
.L6026:
	cmp.l %d1,%a0
	jne .L6025
	jra .L6024
.L6070:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	moveq #12,%d1
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_5,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L6037:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6038
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6038:
	cmp.l %d1,%a0
	jne .L6037
.L6039:
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L6027
	move.w #1,%a1
	add.l %a0,%d1
	jra .L6037
.L6071:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L6029
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L6030
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a4
	cmp.b 3(%a4),%d1
	jcc .L6029
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L6032
	move.l -46(%a5),%a4
	cmp.b 5(%a4),%d0
	jcs .L6034
	cmp.b #-1,%d0
	jne .L6029
.L6034:
	move.b 2251(%a2),%d1
	move.w %d1,%a3
	cmp.b #-1,%d0
	jeq .L6035
	move.l #512,%d2
	or.b %d0,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6035:
	move.w %a3,%d0
	cmp.b #-1,%d0
	jeq .L6036
	move.l #256,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6036:
	move.l 8(%a5),%a4
	clr.b 838(%a4)
	clr.b 500(%a4)
	clr.b 502(%a4)
	clr.l 524(%a4)
	move.l 574(%a4),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b 632(%a4)
	moveq #-1,%d0
	move.l %d0,818(%a4)
	clr.l 814(%a4)
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_8,%a0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_8+7,%d1
	clr.l %d0
.L6041:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6042
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6042:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6041
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#7172
	unlk %a5
	rts
.L6032:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_29
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6030:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4load, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6073:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	move.w .L6076(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L6076:
	.word .L6084-.L6076
	.word .L6083-.L6076
	.word .L6082-.L6076
	.word .L6081-.L6076
	.word .L6080-.L6076
	.word .L6079-.L6076
	.word .L6078-.L6076
	.word .L6077-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
	.word .L6072-.L6076
.L6083:
	btst #0,185(%a2)
	jeq .L6095
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6075:
.L6072:
	move.l (%sp)+,%a2
	rts
.L6077:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
.L6084:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin
.L6082:
	btst #0,185(%a2)
	jeq .L6096
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save
.L6081:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4load
.L6080:
	move.b 837(%a2),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow
	addq.l #8,%sp
	moveq #2,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
.L6079:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
.L6078:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
.L6095:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6072
.L6096:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass:
	link.w %a5,#-216
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.w 14(%a5),-182(%a5)
.L6098:
	moveq #3,%d0
	cmp.l 2328(%a4),%d0
	jcc .L6099
	move.l 2324(%a4),%a0
	move.b 3(%a0),%d0
	jeq .L6100
	clr.l %d2
	move.w -182(%a5),%d2
	move.l %d2,-180(%a5)
	and.l #255,%d0
	subq.l #1,%d0
	move.l %d0,-176(%a5)
	clr.l -190(%a5)
	move.w -182(%a5),%d2
	not.w %d2
	move.w %d2,-172(%a5)
	move.w %d7,-204(%a5)
	lea (16,%a4),%a6
	move.l %a4,-170(%a5)
.L6102:
	move.w -182(%a5),%d2
	add.w %d2,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L6105
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -172(%a5),%d1
	jls .L6128
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L6105
	move.b #2,59(%a6)
.L6105:
	cmp.w #2,(%a6)
	jeq .L6132
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6203
.L6132:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jeq .L6204
.L6196:
.L6103:
	addq.l #1,-190(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -190(%a5),%d0
	jne .L6102
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6203:
	move.l -170(%a5),%a0
	move.l 2324(%a0),%a2
	move.l 2328(%a0),%a3
	move.l -190(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -124(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.w -118(%a5),%d0
	lea (16,%sp),%sp
	jne .L6205
	move.l #3840,-162(%a5)
	move.l #15360,%d2
.L6134:
	and.l #255,%d3
	move.l %d3,-186(%a5)
	clr.l %d0
	move.w -12(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	moveq #26,%d1
	cmp.l %d0,%d1
	jle .L6135
	moveq #26,%d0
.L6135:
	muls.l %d2,%d0
	mulu.l #1374389535,%d1:%d0
	lsr.l #8,%d1
	muls.l -180(%a5),%d1
	move.l %d1,-210(%a5)
	move.w -38(%a5),%d0
	jeq .L6165
	move.w -32(%a5),%d1
	move.l -36(%a5),%d2
	add.l %d2,-210(%a5)
	move.w -46(%a5),%a1
	move.w -44(%a5),%d6
	move.w -42(%a5),-202(%a5)
	move.w -40(%a5),-200(%a5)
.L6140:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jhi .L6206
.L6163:
	sub.l %d2,-210(%a5)
	add.w -202(%a5),%a1
	move.w %a1,-14(%a5)
	add.w -200(%a5),%d6
	move.w %d6,-12(%a5)
	clr.w -38(%a5)
.L6165:
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6156
	move.l %a3,%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	pea (%a2,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	move.w -204(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next
	move.w -158(%a5),-204(%a5)
	lea (24,%sp),%sp
	move.w -204(%a5),%d2
	btst #0,%d2
	jeq .L6139
	move.w -14(%a5),%d5
	move.w -12(%a5),%d7
	move.l %a2,-198(%a5)
	move.l %a6,-166(%a5)
.L6141:
	move.w %d5,%a1
	move.w -156(%a5),%d5
	move.w %d7,%d6
	move.w -154(%a5),%d7
	move.w %d5,%a4
	move.w %a1,%a6
	move.l %a4,%d3
	sub.l %a6,%d3
	move.w %d7,%a0
	move.l %a0,-214(%a5)
	move.w %d6,%a2
	move.l %a0,%d4
	sub.l %a2,%d4
	cmp.w %a1,%d5
	jne .L6169
	cmp.w %d7,%d6
	jne .L6169
	move.b -3(%a5),-191(%a5)
	move.b -191(%a5),-3(%a5)
	move.l %d4,%d1
	muls.l %d4,%d1
	lsr.l #2,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	move.l %d3,%d1
	muls.l %d3,%d1
	add.l %d0,%d1
	move.l #1073741824,%d2
.L6149:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L6149
	move.w %d3,-202(%a5)
	move.w %d4,-200(%a5)
	tst.l %d0
	jne .L6207
	clr.w -38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w %d3,-42(%a5)
	move.w %d4,-40(%a5)
.L6154:
	move.w %d5,-14(%a5)
	move.w %d7,-12(%a5)
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l -198(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w -130(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6156
	move.l %a3,%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -198(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	move.w -204(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next
	move.w -158(%a5),-204(%a5)
	lea (24,%sp),%sp
	move.w -204(%a5),%d2
	btst #0,%d2
	jne .L6141
	move.l -166(%a5),%a6
.L6139:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6159
	move.b %d0,-3(%a5)
.L6159:
	move.w #2,-74(%a5)
.L6164:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6219:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jne .L6196
.L6204:
	move.l -170(%a5),%a4
.L6100:
	move.b 2250(%a4),%d5
	jeq .L6106
	and.l #255,%d5
	lea (682,%a4),%a2
	clr.l %d3
	lea f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,%a3
	move.w -182(%a5),%d6
.L6107:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6208
	move.w %d6,%d1
.L6108:
	move.w (%a2),%d0
	jeq .L6124
.L6210:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L6125
	move.w %d0,%a0
.L6125:
	move.w %d0,%d2
	sub.w %a0,%d2
	move.w %d2,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6209
.L6126:
	tst.w %d2
	jeq .L6124
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6210
.L6124:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L6107
.L6106:
	move.l %a4,-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	clr.l %d2
	move.w -182(%a5),%d2
	lea (900,%a4),%a0
	move.l %a4,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L6109:
	cmp.b #1,5(%a0)
	jeq .L6211
.L6110:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6109
.L6213:
	move.w 2238(%a4),%d1
	move.w 2240(%a4),%a0
	cmp.w %a0,%d1
	jeq .L6119
	clr.l %d0
	move.w 2242(%a4),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6212
	cmp.w %a0,%d1
	jcc .L6114
.L6215:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6197
.L6116:
	move.w %a0,2238(%a4)
.L6119:
	btst #0,2244(%a4)
	jeq .L6120
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6121:
.L6128:
	add.w -182(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L6105
	cmp.w 56(%a6),%d1
	jcs .L6105
	move.b #2,59(%a6)
	jra .L6105
.L6209:
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6126
.L6211:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L6111
	clr.l %d0
	move.l %d0,(%a0)
.L6214:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6109
	jra .L6213
.L6111:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6214
.L6120:
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6205:
	clr.l %d2
	move.w %d0,%d2
	bfextu %d0{#16:#14},%d0
	move.l %d0,-162(%a5)
	jra .L6134
.L6114:
	cmp.w %d1,%d0
	jcc .L6116
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L6116
.L6197:
	move.w %d1,%a0
	move.w %a0,2238(%a4)
	jra .L6119
.L6212:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L6114
	jra .L6215
.L6169:
	tst.l %d3
	jlt .L6144
	tst.l %d4
	jlt .L6216
	cmp.l %d3,%d4
	jls .L6198
.L6146:
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
.L6221:
	move.b -191(%a5),-3(%a5)
	move.l %d4,%d1
	muls.l %d4,%d1
	lsr.l #2,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	move.l %d3,%d1
	muls.l %d3,%d1
	add.l %d0,%d1
	move.l #1073741824,%d2
	jra .L6149
.L6216:
	move.l %a2,%d0
	sub.l -214(%a5),%d0
	cmp.l %d3,%d0
	jhi .L6146
.L6198:
	move.b #3,-191(%a5)
	move.b -191(%a5),-3(%a5)
	move.l %d4,%d1
	muls.l %d4,%d1
	lsr.l #2,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	move.l %d3,%d1
	muls.l %d3,%d1
	add.l %d0,%d1
	move.l #1073741824,%d2
	jra .L6149
.L6207:
	clr.l %d2
.L6153:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d2
	cmp.l %a0,%d1
	jcs .L6151
	add.l %d0,%d2
	sub.l %a0,%d1
.L6151:
	lsr.l #2,%d0
	jne .L6153
.L6152:
	move.w %d2,%d0
	move.w %d2,-38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w -202(%a5),-42(%a5)
	move.w -200(%a5),-40(%a5)
	tst.w %d2
	jeq .L6154
	move.l %a6,%a0
	move.l %a2,%d1
	move.l -198(%a5),%a2
	move.l -166(%a5),%a6
	cmp.b #1,-191(%a5)
	jls .L6217
	tst.l %d3
	jlt .L6218
.L6161:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
.L6223:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jls .L6163
.L6206:
	move.l -210(%a5),-36(%a5)
	move.l -210(%a5),%d1
	lsr.l #8,%d1
	move.w -202(%a5),%a3
	move.l %a3,%d2
	muls.l %d1,%d2
	divs.l %d0,%d2
	add.w %d2,%a1
	move.w %a1,-14(%a5)
	move.w -200(%a5),%a2
	move.l %a2,%d2
	muls.l %d2,%d1
	divs.l %d0,%d1
	add.w %d1,%d6
	move.w %d6,-12(%a5)
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	jra .L6219
.L6144:
	move.l %a6,%d0
	sub.l %a4,%d0
	tst.l %d4
	jlt .L6220
	cmp.l %d4,%d0
	jcs .L6146
.L6168:
	move.b #2,-191(%a5)
	move.b -191(%a5),-3(%a5)
	move.l %d4,%d1
	muls.l %d4,%d1
	lsr.l #2,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	move.l %d3,%d1
	muls.l %d3,%d1
	add.l %d0,%d1
	move.l #1073741824,%d2
	jra .L6149
.L6220:
	move.l %a2,%d1
	sub.l -214(%a5),%d1
	cmp.l %d0,%d1
	jls .L6168
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
	jra .L6221
.L6217:
	tst.l %d4
	jlt .L6222
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
.L6224:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
	jra .L6223
.L6218:
	move.l %a0,%d3
	sub.l %a4,%d3
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
	jra .L6223
.L6222:
	move.l %d1,%d4
	sub.l -214(%a5),%d4
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
	jra .L6224
.L6156:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6208:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_19
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6099:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, @function
f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6226:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6228
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6229
	subq.w #2,%d0
	and.l #65535,%d0
	move.w .L6232(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6232:
	.word .L6236-.L6232
	.word .L6235-.L6232
	.word .L6234-.L6232
	.word .L6233-.L6232
	.word .L6231-.L6232
.L6231:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut,%d3
.L6262:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6439
.L6263:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6262
.L6228:
	clr.b %d0
.L6336:
.L6225:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6229:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6440
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6245:
	tst.l (%a2)
	jne .L6441
.L6246:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6245
	cmp.w #-1,-66(%a5)
	jeq .L6442
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6443
.L6279:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6282
.L6283:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6228
.L6281:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6228
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6228
.L6278:
	move.l %a3,%a2
	clr.l %d4
.L6284:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6285
	cmp.b #1,12(%a2)
	jeq .L6444
.L6285:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6284
	cmp.b #7,%d2
	jhi .L6445
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d0.l*2)
	tst.b -52(%a5)
	jne .L6288
	st -60(%a5)
.L6288:
	move.l 8(%a5),%a4
	clr.w (%a4)
	move.w -62(%a5),10(%a4)
	move.w -66(%a5),12(%a4)
	move.b -60(%a5),14(%a4)
	clr.b 15(%a4)
	move.l 2212(%a4),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a4)
.L6289:
	tst.l (%a3)
	jeq .L6446
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6289
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6228
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6225
.L6441:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6246
	clr.b %d0
	jra .L6225
.L6233:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6242
	tst.b %d0
	jeq .L6447
	and.l #255,%d0
	move.l %d0,-68(%a5)
	move.l 8(%a5),%a2
	lea (672,%a2),%a2
	move.l %d0,%d4
	lsl.l #4,%d4
	add.l %a2,%d4
	move.l 8(%a5),%a4
	lea (800,%a4),%a4
	move.l %a4,-60(%a5)
	move.l 8(%a5),%a4
	lea (896,%a4),%a4
	move.l %a4,-64(%a5)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a3
.L6253:
	move.l 4(%a2),%a1
	tst.l %a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	clr.l %d0
.L6254:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6448
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6254
.L6258:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6253
	clr.b %d2
.L6256:
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6259:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6260
	tst.b %d2
	jne .L6297
.L6298:
	btst #0,10(%a3)
	jne .L6344
	cmp.l -68(%a5),%a2
	jeq .L6304
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6260
	addq.l #1,%a2
	jra .L6298
.L6234:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6228
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6449
	cmp.b %d3,%d0
	jls .L6228
	move.l -6(%a5),%d4
	and.l #255,%d3
	move.l 8(%a5),%a4
	move.b 2196(%a4,%d3.l),-64(%a5)
	move.l 2324(%a4),%a3
	move.l 2328(%a4),%a2
	clr.l %d3
	move.b -2(%a5),%d3
	move.l %d3,-68(%a5)
	clr.l %d0
	move.b -64(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice
	move.b -10(%a5),%d3
	lea (20,%sp),%sp
	btst #0,%d3
	jne .L6450
.L6293:
	moveq #7,%d5
	cmp.l %d4,%d5
	jcs .L6294
	move.w %d4,%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a0
	clr.l 900(%a0,%d0.l)
	clr.w 904(%a0,%d0.l)
	clr.l %d0
	move.w -12(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	lea (12,%sp),%sp
	btst #1,%d3
	jne .L6296
	clr.l %d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6296:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6455:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6235:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-66(%a5)
	move.w -66(%a5),-44(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6245
.L6236:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6237:
	tst.l (%a2)
	jne .L6451
.L6243:
	lea (110,%a2),%a2
	cmp.l %a2,%d3
	jne .L6237
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	clr.l %d3
.L6273:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6272
	cmp.b #1,12(%a3)
	jeq .L6452
.L6272:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6273
	cmp.b #7,%d2
	jhi .L6453
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a4
	lea 16(%a4,%d0.l),%a3
	move.w #2,(%a3)
	move.w %d4,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6454
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6333:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6334
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L6335:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 255.w
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-42,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jeq .L6228
.L6432:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6455
.L6451:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6243
	clr.b %d0
	jra .L6225
.L6439:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6263
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6264
	move.w #1570,%d0
	sub.w %d2,%d0
	lsr.w #1,%d0
	mulu.w #38131,%d0
	bfextu %d0{#0:#11},%d0
	and.l #65535,%d0
	move.l %d0,-68(%a5)
	move.l 8(%a5),%a4
	lea 96(%a4,%a2.l),%a2
	clr.l %d2
.L6266:
	move.l (%a2),%a3
	tst.l %a3
	jne .L6456
.L6269:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6266
.L6264:
	clr.l %d0
	move.b -64(%a5),%d0
	move.l %d0,-56(%a5)
	clr.l -60(%a5)
	move.l -60(%a5),%d2
	move.l -56(%a5),%d3
	rol.l #8,%d2
	rol.l #8,%d3
	move.b %d3,%d2
	clr.b %d3
	move.l %d4,-48(%a5)
	clr.l -52(%a5)
	move.l -52(%a5),%d0
	move.l -48(%a5),%d1
	swap %d0
	swap %d1
	move.w %d1,%d0
	clr.w %d1
	or.l %d2,%d0
	bset #16,%d0
	move.l 8(%a5),%a4
	move.l %d0,2252(%a4)
	move.l %d3,%d4
	or.l %d1,%d4
	move.l %d4,2256(%a4)
	lea (672,%a4),%a4
	move.l %a4,-64(%a5)
	clr.w %d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing,%a3
	move.l 8(%a5),%d2
	add.l #608,%d2
	move.w #96,%a2
	add.l 8(%a5),%a2
.L6306:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6310
	cmp.w #-20537,%d3
	jhi .L6310
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6312:
	cmp.w #2,(%a0)
	jeq .L6313
	cmp.w #5,%d4
	jls .L6313
	moveq #5,%d4
.L6313:
	cmp.b #2,59(%a0)
	jeq .L6315
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6315
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6315
	move.w %d1,%d4
.L6315:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6312
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6242
	tst.b %d1
	jne .L6457
	move.w #800,%a1
.L6325:
	lea (%a2,%a1.l),%a0
.L6320:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6321
	cmp.b #1,9(%a0)
	jeq .L6458
.L6321:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6320
.L6324:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6326
	move.w 2242(%a4),%d1
	jeq .L6326
	cmp.w %a1,%d0
	jls .L6327
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6328:
	move.w -68(%a5),%d0
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	muls.w %d0,%d1
	cmp.w -68(%a5),%d1
	sne %d1
	ext.w %d1
	move.w %d0,%a0
	sub.w %d1,%a0
	cmp.w %a0,%d4
	jls .L6326
	move.w %a0,%d4
.L6326:
	tst.w %d4
	jne .L6332
	moveq #1,%d4
.L6332:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6306
.L6310:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6296
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6296
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6296
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6455
.L6452:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6272
.L6454:
	lsl.w #4,%d4
	jra .L6333
.L6299:
	cmp.l (%a0),%d1
	jne .L6302
	move.w %a1,%d5
	tst.b %d5
	jne .L6459
.L6302:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6299
	cmp.l -68(%a5),%a2
	jeq .L6304
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6260
.L6305:
	move.l %a2,%d4
	move.l %d0,%a2
.L6297:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	clr.l %d0
	jra .L6299
.L6459:
	ext.l %d0
	move.l %d0,%d1
	lsl.l #3,%d1
	move.l %d1,%a0
	sub.l %d0,%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	move.l %d1,%a0
	sub.l %d0,%a0
	move.l %a0,%d5
	add.l %d5,%d5
	move.l %d5,%a0
	add.l -60(%a5),%a0
	cmp.b #1,108(%a0)
	jeq .L6344
	move.l %a0,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6344
	cmp.l -68(%a5),%a2
	jeq .L6304
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6305
.L6260:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6443:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6279
.L6280:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6228
	cmp.w #-1,-44(%a5)
	jne .L6460
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	clr.l %d4
	jra .L6284
.L6282:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6283
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6228
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6281
.L6447:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6225
.L6444:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6285
.L6456:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6269
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6461
	jcc .L6269
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6462:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6266
	jra .L6264
.L6458:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6322
	moveq #50,%d1
.L6322:
	cmp.w %d4,%d1
	jcc .L6323
	move.w %d1,%d4
.L6323:
	cmp.w #1680,%a1
	jeq .L6324
	lea (%a2,%a1.l),%a0
	jra .L6320
.L6457:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6318:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6319
	move.w %a1,%d4
.L6319:
	cmp.l %a0,%d1
	jne .L6318
	move.w #800,%a1
	jra .L6325
.L6450:
	move.l -68(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	lsr.l #8,%d0
	add.b -64(%a5),%d0
	bfextu %d0{#24:#5},%d5
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	or.b %d1,2160(%a4,%d5.l)
	jra .L6293
.L6448:
	ext.l %d0
	move.l %d0,%d1
	lsl.l #3,%d1
	move.l %d1,%a0
	sub.l %d0,%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	move.l %d1,%a0
	sub.l %d0,%a0
	move.l %a0,%d5
	add.l %d5,%d5
	move.l %d5,%a0
	add.l -60(%a5),%a0
	cmp.b #1,108(%a0)
	jeq .L6256
	move.l %a0,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6258
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6259
.L6304:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6228
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6455
.L6344:
	move.l %d4,%d0
	move.l %a2,%d4
.L6300:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6259
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6455
.L6442:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6228
	move.l %a3,%a2
	clr.l %d4
	jra .L6284
.L6334:
	move.w %a2,%d0
	lsl.w #4,%d0
	clr.l -(%sp)
	clr.l -(%sp)
	pea 255.w
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-42,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jne .L6432
	jra .L6228
.L6440:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6245
.L6446:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6228
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6455
.L6327:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6328
.L6461:
	cmp.b -64(%a5),%d0
	jcc .L6269
	move.b %d0,-64(%a5)
	jra .L6462
.L6460:
	move.w -44(%a5),-66(%a5)
	jra .L6281
.L6445:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6449:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6294:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_27
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6242:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6453:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, .-f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play9next_line, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6464:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6465
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6470
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6470:
	move.w #5,-8(%a5)
	move.l 8(%a5),%a0
	move.l 554(%a0),-12(%a5)
	pea -8(%a5)
	move.l -12(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.l 8(%a5),-(%sp)
	move.l -12(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.l 8(%a5),%a0
	clr.l 524(%a0)
	lea (16,%sp),%sp
.L6467:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6465:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play9next_line, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6472:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5order
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d6
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),%a0
	pea 646(%a0)
	jsr memcpy
	moveq #110,%d0
	add.l %d6,%d0
	move.l 8(%a5),%a0
	move.l %d0,730(%a0)
	clr.w %d1
	move.b %d3,%d1
	lea (24,%sp),%sp
	clr.w %d0
	tst.b %d3
	jeq .L6473
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6473:
	move.b %d5,-88(%a5)
	move.b %d4,-87(%a5)
	move.w %d2,-86(%a5)
	move.w %d1,-92(%a5)
	move.w %d0,-90(%a5)
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	pea -92(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.l 8(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.l 8(%a5),%a0
	clr.l 524(%a0)
	clr.b 500(%a0)
	clr.b 502(%a0)
	lea (16,%sp),%sp
	movem.l -120(%a5),#1148
	unlk %a5
	rts
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5press, @function
f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6478:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6686
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6687
.L6484:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6496
	cmp.b #2,%d1
	jne .L6688
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6689
	tst.b %d0
	jeq .L6518
	cmp.b #1,%d0
	jne .L6690
	cmp.b #68,%d1
	jhi .L6522
	cmp.b #66,%d1
	jhi .L6505
	cmp.b #55,%d1
	jeq .L6524
	cmp.b #64,%d1
	jne .L6477
.L6505:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6610
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row
.L6687:
	tst.b %d0
	jne .L6486
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6495
	tst.b %d1
	jeq .L6484
.L6486:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6477:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6686:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6477
	cmp.b #2,%d0
	jne .L6691
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6692
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6477
.L6488:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6493
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6477
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6688:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	moveq #24,%d1
	lsr.l %d1,%d0
	jne .L6500
	cmp.w #179,-38(%a5)
	jgt .L6500
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6505
	cmp.b #7,%d0
	jeq .L6506
	tst.b %d0
	jne .L6656
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6477
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6477
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6495
	tst.b %d0
	jne .L6582
	btst #0,184(%a2)
	jne .L6693
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6694
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6695
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6595:
	move.l -42(%a5),%a2
	clr.l %d2
	move.b 503(%a2),%d2
	move.l %d2,-(%sp)
	move.b -35(%a5),%d2
	and.l #1,%d2
	move.l %d2,-(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	and.l #255,%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6710:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6691:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6477
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),%a0
	bfextu %d0{#8:#8},%d1
	add.l %a0,%d1
	move.l %d1,-34(%a5)
	move.l %a0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6602
	moveq #39,%d0
	cmp.l -34(%a5),%d0
	jcs .L6491
	move.w -32(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
	add.b #76,%d0
	jra .L6488
.L6496:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6656
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6514
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6514
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6599
	cmp.w #-1,%d0
	jeq .L6599
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6514:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6483:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6656:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6659
.L6603:
	moveq #7,%d0
.L6516:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6698:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6500:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6509
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6510
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6511
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6696
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6697
	tst.b %d0
	jeq .L6545
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6599
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6495
	tst.b %d0
	jeq .L6477
.L6599:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play9next_line
.L6697:
	tst.b %d0
	jne .L6603
.L6659:
	move.l -42(%a5),%a2
.L6676:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6698
.L6690:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6477
	and.l #255,%d1
	move.w .L6526(%pc,%d1.l*2),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6526:
	.word .L6524-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6525-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6525-.L6526
	.word .L6525-.L6526
	.word .L6527-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6477-.L6526
	.word .L6525-.L6526
.L6510:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6557
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6495
	tst.b %d0
	jne .L6557
	btst #0,184(%a2)
	jne .L6599
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	clr.l %d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6495
	cmp.l %d0,%d1
	jls .L6477
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6506:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5begin
.L6522:
	cmp.b #95,%d1
	jne .L6477
.L6523:
.L6525:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6676
.L6681:
	moveq #7,%d0
	jra .L6516
.L6524:
	move.l -42(%a5),%a2
	move.b 837(%a2),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,12(%a5)
	move.l %d0,8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow
.L6527:
	cmp.b #7,%d0
	jeq .L6477
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6681
	jra .L6676
.L6692:
	clr.b %d0
	jra .L6488
.L6518:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6477
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6528
	and.l #255,%d0
	move.w .L6530(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6530:
	.word .L6536-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6535-.L6530
	.word .L6528-.L6530
	.word .L6599-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6599-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6533-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6532-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6531-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6528-.L6530
	.word .L6529-.L6530
.L6528:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6477
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6495
	tst.b %d0
	jne .L6546
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play11choose_verb
.L6529:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
.L6531:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4load
.L6532:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4save
.L6533:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6699
.L6538:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6544
	btst #0,500(%a2)
	jeq .L6545
.L6544:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6534:
.L6541:
.L6699:
	move.w #6,-24(%a5)
	move.l -42(%a5),%a2
	move.l 554(%a2),-38(%a5)
	pea -24(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.b %d0,-34(%a5)
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
	tst.b -34(%a5)
	jeq .L6538
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6545:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6535:
	move.l -42(%a5),%a2
	move.b 837(%a2),%d2
	and.b #1,%d2
	move.b %d2,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow
	addq.l #8,%sp
	tst.b %d2
	jeq .L6604
	lea g_anon_1ef54c655e2ea6358adc13365ee752eb_18_llvm_4213846149566464127,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
.L6542:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6543
	move.l -42(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6543:
	cmp.l %d1,%a0
	jne .L6542
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6536:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6689:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
.L6610:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row
.L6696:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6599
	tst.b 838(%a2)
	jne .L6599
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6495
	tst.b %d2
	jne .L6599
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6700
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play11choose_verb
.L6511:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6607
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6491
	move.w -26(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
.L6549:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6701
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6560
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6702
.L6567:
	cmp.w #3,%d1
	jgt .L6560
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6703
.L6568:
	cmp.w #3,%d1
	jgt .L6560
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6702:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6567
.L6703:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6568
.L6509:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6555
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6495
	tst.b %d0
	jne .L6555
	btst #0,184(%a2)
	jne .L6599
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6570
	moveq #16,%d0
.L6570:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6555:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6609
	clr.l %d0
.L6572:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6572
.L6571:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6704:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6557:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3end_llvm_4213846149566464127
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6477
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6704
.L6602:
	moveq #75,%d0
.L6490:
	jra .L6488
.L6701:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6561:
	cmp.b (%a0),%d0
	jeq .L6705
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6561
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6609:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6704
.L6560:
	cmp.b #-1,%d0
	jeq .L6477
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6672:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6711:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6607:
	st %d0
	jra .L6549
.L6582:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6477
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6477
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6706
.L6585:
	cmp.w #3,%d0
	jgt .L6477
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6707
.L6586:
	cmp.w #3,%d0
	jgt .L6477
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),-38(%a5)
	move.l (%a1),%d1
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l -38(%a5),634(%a2)
	move.w %d1,638(%a2)
	move.w %d0,640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6706:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6585
.L6707:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6586
.L6705:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6700:
	subq.l #2,%d0
	jne .L6477
	cmp.w #-1,-32(%a5)
	jeq .L6477
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6708
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6709
.L6576:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6709:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6577
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6576
.L6577:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6604:
	lea g_anon_1ef54c655e2ea6358adc13365ee752eb_19_llvm_4213846149566464127,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
	jra .L6542
.L6693:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6477
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6588:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6589
.L6592:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6477
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6592
.L6589:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6592
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_9b40528489e330c6f08ccad11f1a3776_22,%a0
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_22+19,%d1
	clr.l %d0
.L6596:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6597
	move.l -42(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6597:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6596
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6695:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining
	move.b -16(%a5),%d0
	move.b -15(%a5),%d1
	addq.l #4,%sp
	move.l -42(%a5),%a2
	clr.l %d2
	move.b 503(%a2),%d2
	move.l %d2,-(%sp)
	move.b -35(%a5),%d2
	and.l #1,%d2
	move.l %d2,-(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	and.l #255,%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6710
.L6546:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6672
.L6694:
	clr.b 500(%a2)
	clr.l 730(%a2)
	move.w -30(%a5),%d2
	add.w -28(%a5),%d2
	move.w %d2,-14(%a5)
	move.w -38(%a5),-12(%a5)
	move.w #2,-16(%a5)
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
	jra .L6711
.L6708:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play7joining
	clr.l %d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	move.b -38(%a5),%d2
	cmp.b -31(%a5),%d2
	sne %d0
	extb.l %d0
	neg.l %d0
	move.l %d0,-(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b -15(%a5),%d0
	move.l %d0,-(%sp)
	move.b -16(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6495:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6493:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6491:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5press, .-f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5press
	.section	.rodata
.LC0:
	.zero	8
	.string	"\001"
	.zero	6
	.section	.text.amiga_main,"ax",@progbits
	.align	2
	.globl	amiga_main
	.type	amiga_main, @function
amiga_main:
	link.w %a5,#-4256
	movem.l #16186,-(%sp)
.L6713:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6714:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6714
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127,%a0
	clr.l %d1
.L6715:
	move.w %d1,-4214(%a5)
	move.w -4214(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6715
	moveq #4,%d7
	move.l %d7,-4146(%a5)
	move.l %a5,%d0
	add.l #-4146,%d0
	lea g_anon_149a0bed34b81c0ce3f735da8130afe4_6,%a1
	clr.l %d0
	move.l -4146(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d0
	move.l %d0,-4150(%a5)
	move.l %a5,%d0
	add.l #-4150,%d0
	lea g_anon_149a0bed34b81c0ce3f735da8130afe4_7,%a1
	moveq #33,%d0
	move.l -4150(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a3
	move.l %d0,(%a3)
	moveq #4,%d1
	move.l %d1,-4154(%a5)
	move.l %a5,%d0
	add.l #-4154,%d0
	move.l #131074,%d1
	move.l -4154(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d4
	moveq #4,%d2
	move.l %d2,-4158(%a5)
	move.l %a5,%d0
	add.l #-4158,%d0
	move.l -4158(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6716
.L6717:
	cmp.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE,20(%a1)
	jhi .L6718
	cmp.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE,24(%a1)
	jhi .L6716
.L6718:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6716
	move.l %d0,%a0
	jra .L6717
.L6716:
	move.l %d4,%d5
	lsr.l #1,%d5
	and.l #2147483640,%d5
	btst #1,15(%a1)
	jne .L6719
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6720
.L6721:
	tst.l %a1
	jne .L6724
	move.l %a0,%a1
.L6722:
.L6723:
	move.l (%a0),%a0
	tst.l %a0
	jeq .L6720
.L6724:
	move.l 4(%a0),%d0
	cmp.l 4(%a1),%d0
	jls .L6723
	move.l %a0,%a1
	jra .L6723
.L6720:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L7015
	move.l %d0,%d2
	add.l #-4096,%d2
	and.w #65528,%d2
	moveq #4,%d6
	move.l %d6,-4162(%a5)
	move.l %a5,%d0
	add.l #-4162,%d0
	move.l %d2,%d0
	move.l -4162(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%d6
	jeq .L6719
.L6726:
	and.w #65528,%d4
	tst.l %d2
	jeq .L6727
	move.l %d4,%d5
	add.l #-12288,%d5
.L6727:
	moveq #4,%d3
	move.l %d3,-4166(%a5)
	move.l %a5,%d0
	add.l #-4166,%d0
	move.l %d5,%d0
	moveq #2,%d1
	move.l -4166(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%d4
	tst.l %d2
	jne .L6728
	moveq #4,%d2
	move.l %d2,-4170(%a5)
	move.l %a5,%d0
	add.l #-4170,%d0
	moveq #2,%d1
	swap %d1
	move.l -4170(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	moveq #-8,%d2
	and.l %d0,%d2
	cmp.l #12288,%d2
	jcs .L7016
	add.l #-12288,%d2
	moveq #4,%d1
	move.l %d1,-4174(%a5)
	move.l %a5,%d0
	add.l #-4174,%d0
	move.l %d2,%d0
	clr.l %d1
	move.l -4174(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%d6
.L6728:
	moveq #4,%d1
	move.l %d1,-4178(%a5)
	move.l %a5,%d0
	add.l #-4178,%d0
	moveq #5,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time6SERVER,%a1
	move.l -4178(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0
	moveq #4,%d3
	move.l %d3,-4186(%a5)
	move.l %a5,%d0
	add.l #-4186,%d0
	moveq #-1,%d0
	move.l -4186(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT+15
	moveq #4,%d7
	move.l %d7,-4190(%a5)
	move.l %a5,%d0
	add.l #-4190,%d0
	sub.l %a1,%a1
	move.l -4190(%a5),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT+16
	move.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT+24,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT+20
	move.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT+20,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT+28
	move.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST+14
	moveq #4,%d0
	move.l %d0,-4194(%a5)
	move.l %a5,%d0
	add.l #-4194,%d0
	lea g_anon_149a0bed34b81c0ce3f735da8130afe4_10,%a0
	clr.l %d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST,%a1
	clr.l %d1
	move.l -4194(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6730
	move.w #9,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST+28
	move.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7HANDLER,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST+40
	moveq #4,%d0
	move.l %d0,-4182(%a5)
	move.l %a5,%d0
	add.l #-4182,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST,%a1
	move.l -4182(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6730:
	tst.l %d4
	jne .L6731
	clr.l %d5
.L6731:
	move.l %d4,-3918(%a5)
	move.l %d5,-3914(%a5)
	clr.l -3910(%a5)
	move.l %d6,-3906(%a5)
	move.l %d2,-3902(%a5)
	clr.l -3898(%a5)
	st -3928(%a5)
	clr.l -3926(%a5)
	move.l 8(%a5),-3922(%a5)
	move.l #3000,%d2
	move.l %a5,%d4
	add.l #-4198,%d4
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
.L6732:
	moveq #4,%d7
	move.l %d7,-4198(%a5)
	lea g_anon_149a0bed34b81c0ce3f735da8130afe4_7,%a1
	moveq #33,%d0
	move.l -4198(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	move.l %d0,(%a3)
	tst.l %d0
	jne .L6734
	move.l (%a2),%d1
.L6735:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6735
	subq.l #1,%d2
	jne .L6732
	clr.w g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+228
.L6733:
	move.l -3914(%a5),-4234(%a5)
	move.l -3902(%a5),-4226(%a5)
	move.l -3910(%a5),%d1
	move.l -4234(%a5),%d0
	sub.l %d1,%d0
	cmp.l #6143,%d0
	jls .L6881
	move.l -3918(%a5),%d4
	move.l %d4,%d2
	add.l %d1,%d2
	move.l %d2,-4242(%a5)
	move.l %d1,%d5
	add.l #6144,%d5
	move.l -4234(%a5),%d0
	sub.l %d5,%d0
	cmp.l #6143,%d0
	sls %d0
	neg.b %d0
	tst.l %d4
	seq %d2
	neg.b %d2
	or.b %d2,%d0
	jne .L6881
	add.l #12288,%d1
	move.l %d1,-3910(%a5)
	move.l -3926(%a5),%d2
	move.l -3922(%a5),%a2
	moveq #3,%d3
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read,%a3
	move.l -4242(%a5),%d6
.L6739:
	pea 1024.w
	move.l %d6,-(%sp)
	pea 4.w
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	lea (-4208,%a5),%a0
	jsr (%a3)
	lea (20,%sp),%sp
	cmp.b #-1,-4208(%a5)
	jeq .L6740
	subq.l #1,%d3
	jne .L6739
.L6738:
.L6878:
.L6879:
.L6880:
.L6881:
	jsr f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
.L6719:
	clr.l %d2
	clr.l %d6
	jra .L6727
.L6734:
	move.l (%a3),%a6
	move.l #g_anon_149a0bed34b81c0ce3f735da8130afe4_1,%d1
	move.l #1005,%d2
	jsr -30(%a6)
	move.l %d0,%d2
	move.l %d0,-3926(%a5)
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+228
	tst.l %d2
	jeq .L6733
	move.l %a5,%d3
	add.l #-1352,%d3
	pea 512.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	move.l -3922(%a5),%d4
	pea 512.w
	move.l %d3,-(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	lea (-4212,%a5),%a0
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read,%a3
	jsr (%a3)
	lea (32,%sp),%sp
	cmp.b #-1,-4212(%a5)
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+230
	move.w -1352(%a5),g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+232
	pea 512.w
	move.l %d3,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	lea (-4210,%a5),%a0
	jsr (%a3)
	lea (20,%sp),%sp
	cmp.b #-1,-4210(%a5)
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+234
	move.w -1352(%a5),g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+236
	move.w -1350(%a5),g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+238
	jra .L6733
.L6740:
	add.l %d5,%d4
	move.l %d4,-4230(%a5)
	move.l -3898(%a5),%d0
	move.l -4226(%a5),%d1
	sub.l %d0,%d1
	cmp.l #1023,%d1
	jls .L6881
	move.l -3906(%a5),%d1
	move.l %d0,%d3
	add.l #1024,%d3
	move.l %d3,-3898(%a5)
	tst.l %d1
	jeq .L6881
	add.l %d0,%d1
	move.l %d1,-4246(%a5)
	pea 1024.w
	move.l -4242(%a5),-(%sp)
	move.l %d1,-(%sp)
	jsr memcpy
	move.l -4246(%a5),%a0
	clr.l %d0
	move.b (%a0),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 1(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a0),%d0
	lea (12,%sp),%sp
	cmp.l #1195462228,%d0
	jne .L6881
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L6881
	cmp.b #63,9(%a0)
	jhi .L6881
	move.b 7(%a0),-4238(%a5)
	tst.l %d2
	jne .L6743
	tst.l %a2
	jeq .L6743
	move.w #13,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d5
	move.l %d5,-4202(%a5)
	move.l %a5,%d0
	add.l #-4202,%d0
	move.l %a2,%a1
	move.l -4202(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d6
	move.l %d6,-4206(%a5)
	move.l %a5,%d0
	add.l #-4206,%d0
	move.l %a2,%a1
	move.l -4206(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L6743
	move.l 32(%a2),-4222(%a5)
.L6742:
	lea (-3659,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-4030,%a5),%a4
	move.l %a5,%d7
	add.l #-4046,%d7
.L6744:
	move.l -4246(%a5),%a0
	clr.l %d3
	move.b 9(%a0),%d3
	cmp.l %d3,%a6
	jcc .L6745
	move.l %a6,%d3
.L6745:
	tst.l %d3
	jne .L7017
	move.l %a6,%d2
.L6748:
	move.b %d2,(%a3)
	addq.l #1,%a3
	addq.l #1,%a6
	moveq #63,%d0
	cmp.l %a6,%d0
	jne .L6744
	move.w #2,-2322(%a5)
	move.b #1,-2250(%a5)
	move.b -4238(%a5),-2249(%a5)
	move.l -4222(%a5),-2248(%a5)
	move.l -4246(%a5),-2244(%a5)
	move.l #1024,-2240(%a5)
	move.l -4242(%a5),-2236(%a5)
	move.l -4230(%a5),-2232(%a5)
	move.b -4238(%a5),-2228(%a5)
	pea 252.w
	clr.l -(%sp)
	pea -2224(%a5)
	jsr memset
	pea 63.w
	clr.l -(%sp)
	pea -1967(%a5)
	jsr memset
	pea 63.w
	pea -3659(%a5)
	pea -1904(%a5)
	jsr memcpy
	clr.w -2328(%a5)
	clr.b -2226(%a5)
	clr.l -1972(%a5)
	move.b #1,-1968(%a5)
	lea (32,%sp),%sp
	clr.l (%sp)
	clr.l -(%sp)
	pea 3.w
	lea (-3928,%a5),%a3
	move.l %a3,-(%sp)
	pea -2328(%a5)
	pea -4096(%a5)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -4096(%a5),%d5
	lea (24,%sp),%sp
	jeq .L6881
	move.l -4092(%a5),-4238(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	move.l %a3,-(%sp)
	pea -2328(%a5)
	pea -4104(%a5)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -4104(%a5),%a4
	lea (24,%sp),%sp
	tst.l %a4
	jeq .L6881
	move.l -4100(%a5),%d6
	move.l -3914(%a5),%d3
	move.l -3910(%a5),%d2
	move.l %d3,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6881
	move.l -3918(%a5),%a2
	move.l %d2,%d0
	add.l #14400,%d0
	tst.l %a2
	jeq .L6881
	move.l %a2,%d7
	add.l %d2,%d7
	move.l %d7,-3948(%a5)
	move.l #320,-3944(%a5)
	moveq #72,%d4
	move.l %d4,-3940(%a5)
	moveq #5,%d1
	move.l %d1,-3936(%a5)
	moveq #40,%d4
	move.l %d4,-3932(%a5)
	move.l %d3,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6881
	add.l %a2,%d0
	move.l %d0,-4242(%a5)
	move.l %d2,%d4
	add.l #14984,%d4
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	sub.l %d4,%d3
	lea (12,%sp),%sp
	moveq #79,%d0
	cmp.l %d3,%d0
	jcc .L6881
	add.l #15064,%d2
	move.l %d2,-3910(%a5)
	add.l %d4,%a2
	pea 80.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	lea g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer6SPRITE_0_llvm_5696630087993398746,%a1
	move.l %a2,(%a1)
	lea (12,%sp),%sp
	cmp.l #199,%d6
	jls .L7018
	lea (132,%a4),%a0
	move.b 132(%a4),%d0
	move.b %d0,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_0_llvm_5696630087993398746
	move.b 133(%a4),%d0
	move.b %d0,g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_1_llvm_5696630087993398746
	move.l (%a1),%a1
	addq.l #4,%a1
	move.l %a4,%d2
	add.l #196,%d2
.L6751:
	move.l %a0,%a6
	addq.l #4,%a0
	clr.w %d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a0),%d0
	or.w %d0,%d1
	clr.l %d0
	move.b 6(%a6),%d0
	lsl.l #8,%d0
	or.b 7(%a6),%d0
	move.w %d1,(%a1)
	lea (2,%a1),%a6
	move.w %d0,(%a6)
	addq.l #4,%a1
	cmp.l %a0,%d2
	jne .L6751
	pea 72(%a2)
	move.l %a2,-(%sp)
	move.l %a5,%d3
	add.l #-3948,%d3
	move.l %d3,-(%sp)
	pea 10(%a3)
	move.l %a5,%d4
	add.l #-3720,%d4
	move.l %d4,-(%sp)
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List3new,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #2,-3703(%a5)
	jeq .L6881
	move.l %a5,%d2
	add.l #-3780,%d2
	pea 60.w
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	jsr memcpy
	pea 72(%a2)
	move.l %a2,-(%sp)
	move.l %d3,-(%sp)
	pea 10(%a3)
	move.l %a5,%d3
	add.l #-3840,%d3
	move.l %d3,-(%sp)
	jsr (%a6)
	lea (32,%sp),%sp
	cmp.b #2,-3823(%a5)
	jeq .L6881
	pea 60.w
	move.l %d3,-(%sp)
	pea -3404(%a5)
	jsr memcpy
	add.l #376,%d3
	pea 60.w
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	jsr memcpy
	pea 120.w
	move.l %d3,-(%sp)
	pea -3296(%a5)
	jsr memcpy
	moveq #1,%d4
	move.l %d4,-3336(%a5)
	move.l %d7,-3332(%a5)
	move.l #320,-3328(%a5)
	moveq #72,%d7
	move.l %d7,-3324(%a5)
	moveq #5,%d0
	move.l %d0,-3320(%a5)
	moveq #40,%d1
	move.l %d1,-3316(%a5)
	move.l %d5,-3344(%a5)
	move.l -4238(%a5),-3340(%a5)
	move.l %a4,-3308(%a5)
	move.l %d6,-3304(%a5)
	move.l #128,-3300(%a5)
	move.l -4242(%a5),-3312(%a5)
	lea (-3344,%a5),%a2
	lea (36,%sp),%sp
	pea 98.w
	clr.l -(%sp)
	pea 168(%a2)
	jsr memset
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	sub.l %a1,%a1
	jsr -222(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -270(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	move.l %a2,-(%sp)
	jsr f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen5clear
	addq.l #4,%a4
	move.l %a4,-3958(%a5)
	moveq #32,%d2
	move.l %d2,-3954(%a5)
	clr.l -3966(%a5)
	clr.l -3962(%a5)
	move.w #1,-3950(%a5)
	move.l %a5,%d2
	add.l #-3966,%d2
	move.l %d2,-(%sp)
	pea 1.w
	pea 48(%a2)
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen6copperNtB4_4List7colours,%a6
	jsr (%a6)
	move.l %a4,-3958(%a5)
	moveq #32,%d3
	move.l %d3,-3954(%a5)
	clr.l -3966(%a5)
	clr.l -3962(%a5)
	move.w #1,-3950(%a5)
	move.l %d2,-(%sp)
	pea 1.w
	pea 108(%a2)
	jsr (%a6)
	lea (36,%sp),%sp
	move.l %a2,(%sp)
	jsr f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen4dark
	move.l -3260(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCs3dlSpZns4vv_10ami_screen14vertical_blank,g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0
	move.w -3344(%a5),%d4
	move.b -3079(%a5),%d2
	addq.l #4,%sp
	cmp.b #2,%d2
	jeq .L6881
	move.w -2328(%a5),%d3
	move.w -2326(%a5),%d5
	move.l %a5,%d6
	add.l #-2812,%d6
	pea 484.w
	pea -2324(%a5)
	move.l %d6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	cmp.w #2,%d3
	jeq .L6881
	pea 484.w
	move.l %d6,-(%sp)
	pea -1836(%a5)
	jsr memcpy
	add.l #-266,%d6
	pea 263.w
	pea 2(%a2)
	move.l %d6,%a0
	pea 2(%a0)
	jsr memcpy
	move.w %d3,-1840(%a5)
	move.w %d5,-1838(%a5)
	move.w %d4,-3078(%a5)
	move.b %d2,-2813(%a5)
	move.w #255,14676126
	moveq #4,%d3
	move.l %d3,-3532(%a5)
	lea (-3532,%a5),%a0
	move.l %a0,-4246(%a5)
	move.l -3532(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	clr.l -840(%a5)
	clr.l -836(%a5)
	moveq #1,%d4
	move.l %d4,-832(%a5)
	clr.l -828(%a5)
	clr.l -824(%a5)
	clr.l -820(%a5)
	clr.l -816(%a5)
	clr.l -812(%a5)
	clr.l -808(%a5)
	clr.w -804(%a5)
	clr.l -802(%a5)
	clr.l -798(%a5)
	moveq #1,%d5
	move.l %d5,-794(%a5)
	clr.l -790(%a5)
	clr.l -786(%a5)
	clr.l -782(%a5)
	clr.l -778(%a5)
	clr.l -774(%a5)
	clr.l -770(%a5)
	clr.w -766(%a5)
	clr.l -764(%a5)
	clr.l -760(%a5)
	moveq #1,%d7
	move.l %d7,-756(%a5)
	clr.l -752(%a5)
	clr.l -748(%a5)
	clr.l -744(%a5)
	clr.l -740(%a5)
	clr.l -736(%a5)
	clr.l -732(%a5)
	clr.w -728(%a5)
	clr.l -726(%a5)
	clr.l -722(%a5)
	moveq #1,%d0
	move.l %d0,-718(%a5)
	clr.l -714(%a5)
	clr.l -710(%a5)
	clr.l -706(%a5)
	clr.l -702(%a5)
	clr.l -698(%a5)
	clr.l -694(%a5)
	clr.w -690(%a5)
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8
	moveq #1,%d1
	move.l %d1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28
	moveq #1,%d2
	move.l %d2,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d3
	move.l %d3,-3596(%a5)
	lea (-3596,%a5),%a0
	move.l %a0,-4222(%a5)
	move.l -3596(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1
	move.l -1756(%a5),%a4
	move.l -1752(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d0
	cmp.l %d4,%d0
	jcc .L6752
	move.b 9(%a4),%d5
	move.l -3914(%a5),-4230(%a5)
	move.l -3910(%a5),-4238(%a5)
	tst.b %d5
	jne .L7019
	clr.l %d0
	clr.l -4242(%a5)
.L6753:
	move.l -3918(%a5),%d3
	move.l -4238(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3910(%a5)
	tst.l %d3
	jeq .L6760
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	pea -4088(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	move.l -4230(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jhi .L7020
.L6760:
	clr.b %d2
.L6773:
	moveq #4,%d0
	move.l %d0,-3532(%a5)
	move.l -4246(%a5),%d3
	move.l -3532(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	clr.l (%a2)
	clr.l 4(%a2)
	moveq #1,%d1
	move.l %d1,8(%a2)
	clr.l 12(%a2)
	clr.l 16(%a2)
	clr.l 20(%a2)
	clr.l 24(%a2)
	clr.l 28(%a2)
	clr.l 32(%a2)
	clr.w 36(%a2)
	clr.l -802(%a5)
	clr.l -798(%a5)
	moveq #1,%d3
	move.l %d3,-794(%a5)
	clr.l -790(%a5)
	clr.l -786(%a5)
	clr.l -782(%a5)
	clr.l -778(%a5)
	clr.l -774(%a5)
	clr.l -770(%a5)
	clr.w -766(%a5)
	clr.l -764(%a5)
	clr.l -760(%a5)
	moveq #1,%d4
	move.l %d4,-756(%a5)
	clr.l -752(%a5)
	clr.l -748(%a5)
	clr.l -744(%a5)
	clr.l -740(%a5)
	clr.l -736(%a5)
	clr.l -732(%a5)
	clr.w -728(%a5)
	clr.l -726(%a5)
	clr.l -722(%a5)
	moveq #1,%d5
	move.l %d5,-718(%a5)
	clr.l -714(%a5)
	clr.l -710(%a5)
	clr.l -706(%a5)
	clr.l -702(%a5)
	clr.l -698(%a5)
	clr.l -694(%a5)
	clr.w -690(%a5)
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8
	moveq #1,%d7
	move.l %d7,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28
	moveq #1,%d0
	move.l %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3596(%a5)
	move.l -4222(%a5),%d3
	move.l -3596(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	and.l #255,%d2
	clr.l %d1
	move.b g_switch_table_amiga_main_5(%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6841
	lsl.l #2,%d2
	move.l g_switch_table_amiga_main(%d2.l),%a0
	add.l %a0,%d1
	clr.l %d0
.L6844:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6845
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6845:
	cmp.l %d1,%a0
	jne .L6844
.L6841:
	move.l -760(%a5),%d0
	lea g_anon_1ef54c655e2ea6358adc13365ee752eb_55,%a0
.L6846:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L6847
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6847:
	cmp.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_55+6,%a0
	jne .L6846
	move.l -4234(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (f__RNvMNtCs9lI9VqnuHls_8ami_game4lineNtB2_4Line6number.isra.0),%a3
	jsr (%a3)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_1ef54c655e2ea6358adc13365ee752eb_56,%a0
.L6848:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6849
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6849:
	cmp.l #g_anon_1ef54c655e2ea6358adc13365ee752eb_56+8,%a0
	jne .L6848
	move.l -4226(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.l -760(%a5),%d2
	addq.l #8,%sp
	moveq #80,%d0
	cmp.l %d2,%d0
	jcs .L7021
	move.l %d6,-(%sp)
	jsr f__RNvMs_Cs3dlSpZns4vv_10ami_screenNtB4_6Screen5clear
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCs3dlSpZns4vv_10ami_screen4blit4wait,%a4
	jsr (%a4)
	move.l -3078(%a5),-4238(%a5)
	move.l -3074(%a5),%d6
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	clr.l -(%sp)
	move.l %d6,-(%sp)
	move.l -4238(%a5),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (24,%sp),%sp
	tst.l %d0
	jeq .L6896
	cmp.l #316,%d0
	jhi .L7022
	move.l %d0,%d3
	addq.l #3,%d3
.L6851:
	move.l %d3,%d7
	lsr.l #4,%d7
	addq.l #1,%d7
	jsr (%a4)
	clr.w 14676034
	move.w #-1,14676084
	and.l #15,%d3
	move.l #-32768,%d0
	asr.l %d3,%d0
	and.l #268435455,%d0
	move.l %d0,14676036
	move.l -3050(%a5),%d3
	move.l -3054(%a5),%d4
	move.l %d3,%d5
	muls.l %d4,%d5
	move.l %d5,-4242(%a5)
	move.l %d7,%d1
	add.l %d1,%d1
	move.l %d5,%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6857
	move.l -4242(%a5),%d5
	add.l %d5,%d5
	add.l -3066(%a5),%d5
	or.w #768,%d7
	move.w %d7,%a3
	clr.l %d7
.L6856:
	addq.l #1,%d7
	jsr (%a4)
	move.w #778,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %a3,14676056
	add.l %d3,%d5
	cmp.l %d4,%d7
	jne .L6856
.L6857:
	jsr (%a4)
	move.l -3046(%a5),-4234(%a5)
	pea 528.w
	clr.l -(%sp)
	move.l -4234(%a5),-(%sp)
	jsr memset
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L7023
	move.l -4238(%a5),%a0
	move.b 1(%a0),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d0
	cmp.l %d6,%d0
	jcc .L7024
	subq.l #4,%d6
	cmp.l %d7,%d6
	jcs .L6861
	move.l %d7,%d0
	add.l %d0,%d0
	add.l %d7,%d0
	lsl.l #2,%d0
	add.l %d7,%d0
	cmp.l %d6,%d0
	jhi .L6861
	tst.l %d2
	jeq .L6897
	move.l -4238(%a5),%a6
	addq.l #4,%a6
	move.l %a2,%d6
	add.l %d2,%d6
	tst.b %d5
	jeq .L7025
	move.w #4,%a3
	move.l %d3,-4230(%a5)
.L6864:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L6865
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a6,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L7005
	tst.b %d0
	jne .L7026
.L6867:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6864
.L7005:
	move.l -4230(%a5),%d3
.L6862:
	move.l %a3,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a3,%d2
	lsr.l #4,%d2
	move.w %d3,%d0
	moveq #15,%d5
	lsr.w %d5,%d0
	add.w %d3,%d0
	asr.w #1,%d0
	sub.w %d1,%d2
	cmp.w %d2,%d0
	jge .L6869
	move.w %d0,%d2
.L6869:
	move.l -3058(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6870
	moveq #14,%d0
.L6870:
	move.w %d0,%d7
	tst.w %d2
	jle .L6874
	cmp.w #2,%d1
	jgt .L6871
.L6874:
	jsr (%a4)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a3
.L6873:
	move.l (%a3),%d1
.L6877:
	move.l (%a3),%d0
	cmp.l %d1,%d0
	jeq .L6877
	move.l (%a3),%d1
	jra .L6877
.L6743:
	clr.l -4222(%a5)
	lea (-3659,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-4030,%a5),%a4
	move.l %a5,%d7
	add.l #-4046,%d7
	jra .L6744
.L7017:
	clr.l %d2
.L6747:
	move.l %d2,-(%sp)
	pea 1024.w
	move.l -4246(%a5),-(%sp)
	pea -3998(%a5)
	jsr (%a2)
	move.b -3985(%a5),%d6
	move.l %d2,-(%sp)
	pea 1024.w
	move.l -4246(%a5),-(%sp)
	pea -4014(%a5)
	jsr (%a2)
	move.w -4006(%a5),%d4
	lea (28,%sp),%sp
	move.l %a6,(%sp)
	pea 1024.w
	move.l -4246(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	move.b -4017(%a5),%d5
	move.l %a6,-(%sp)
	pea 1024.w
	move.l -4246(%a5),-(%sp)
	move.l %d7,-(%sp)
	jsr (%a2)
	lea (32,%sp),%sp
	cmp.w -4038(%a5),%d4
	jne .L6900
	cmp.b %d6,%d5
	jeq .L6748
.L6900:
	addq.l #1,%d2
	cmp.l %d3,%d2
	jne .L6747
	move.l %a6,%d2
	jra .L6748
.L7026:
	move.l %a3,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l -4234(%a5),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d7,%d0
	pea (%a6,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6864
	jra .L7005
.L6865:
	move.l -4238(%a5),%a0
	clr.l %d2
	move.b 4(%a0),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jhi .L7005
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6864
	jra .L7005
.L6897:
	move.w #4,%a3
	jra .L6862
.L6896:
	moveq #4,%d3
	jra .L6851
.L7019:
	and.l #255,%d5
	clr.l %d2
	clr.l -4242(%a5)
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a6
	move.l %a5,%d7
	add.l #-3982,%d7
.L6755:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	cmp.b #5,-3972(%a5)
	jne .L6756
	tst.b -3970(%a5)
	jeq .L7027
.L6756:
	cmp.l %d5,%d2
	jne .L6755
.L7029:
.L6759:
	move.l -4242(%a5),%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -4230(%a5),%d1
	sub.l -4238(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6753
	clr.b %d2
	jra .L6773
.L7027:
	move.l -3978(%a5),%d0
	mulu.l #2443359173,%d3:%d0
	moveq #9,%d1
	lsr.l %d1,%d3
	lsl.l #3,%d3
	pea 1.w
	clr.l %d0
	move.b -3971(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	lea (-4116,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find
	moveq #56,%d0
	add.l %d3,%d0
	lsr.l #6,%d0
	move.l %d0,%d1
	lsl.l #4,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #8,%d1
	lea (20,%sp),%sp
	tst.w -4116(%a5)
	jne .L7028
	clr.l %d0
.L6757:
	move.l %d0,%a1
	lea 90800(%a1,%d1.l),%a0
	cmp.l -4242(%a5),%a0
	jls .L6756
	move.l %a0,-4242(%a5)
	cmp.l %d5,%d2
	jne .L6755
	jra .L7029
.L7028:
	move.l %d0,%d3
	add.l %d3,%d3
	add.l %d0,%d3
	move.l %d3,%d0
	lsl.l #4,%d0
	sub.l %d3,%d0
	lsl.l #8,%d0
	jra .L6757
.L6871:
	move.l -3066(%a5),%a2
	move.w %d2,%d6
	lsl.w #1,%d6
	move.w -4240(%a5),%d5
	sub.w %d6,%d5
	jsr (%a4)
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %d6,%d0
	move.w %d0,14676068
	move.w %d5,14676064
	move.w %d5,14676070
	tst.l %d4
	jeq .L6874
	move.l %d3,%d6
	add.l %d6,%d6
	muls.l %d4,%d6
	add.l %a2,%d6
	lsl.w #6,%d7
	add.w #-128,%d7
	or.w %d2,%d7
	clr.l %d5
	move.l -4234(%a5),%a2
.L6875:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L7030
.L6898:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %a2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jeq .L6874
.L7011:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jne .L6898
.L7030:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %a2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jne .L7011
	jra .L6874
.L7015:
	move.l #4096,%d0
	move.l %d0,%d2
	add.l #-4096,%d2
	and.w #65528,%d2
	moveq #4,%d6
	move.l %d6,-4162(%a5)
	move.l %a5,%d0
	add.l #-4162,%d0
	move.l %d2,%d0
	move.l -4162(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%d6
	jne .L6726
	jra .L6719
.L7016:
	move.l #12288,%d2
	add.l #-12288,%d2
	moveq #4,%d1
	move.l %d1,-4174(%a5)
	move.l %a5,%d0
	add.l #-4174,%d0
	move.l %d2,%d0
	clr.l %d1
	move.l -4174(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%d6
	jra .L6728
.L7022:
	move.l #316,%d0
	move.l %d0,%d3
	addq.l #3,%d3
	jra .L6851
.L7020:
	move.l -4238(%a5),%d4
	add.l %d3,%d4
	bfextu %d4{#0:#8},%d7
	move.l %d4,%d5
	and.l #16777215,%d5
	move.l -4088(%a5),%a6
	move.l %d2,%d0
	add.l #5632,%d0
	move.l %d0,-3910(%a5)
	add.l %d2,%d3
	lea (-3596,%a5),%a4
	clr.l %d2
.L6761:
	pea 16.w
	pea .LC0
	move.l %a4,-(%sp)
	jsr memcpy
	addq.l #1,%d2
	lea (16,%a4),%a4
	lea (12,%sp),%sp
	moveq #4,%d1
	cmp.l %d2,%d1
	jne .L6761
	pea 32.w
	clr.l -(%sp)
	pea 188(%a2)
	jsr memset
	pea 12.w
	clr.l -(%sp)
	pea 136(%a2)
	jsr memset
	pea 64.w
	pea -3596(%a5)
	pea -3528(%a5)
	jsr memcpy
	lea (36,%sp),%sp
	pea 33.w
	clr.l -(%sp)
	pea -240(%a5)
	jsr memset
	pea 84.w
	clr.l -(%sp)
	pea -194(%a5)
	jsr memset
	pea 84.w
	clr.l -(%sp)
	pea -106(%a5)
	jsr memset
	lea (-3928,%a5),%a0
	move.l %a0,-310(%a5)
	lea (-1840,%a5),%a1
	move.l %a1,-306(%a5)
	lea (-3078,%a5),%a0
	move.l %a0,-302(%a5)
	move.l %d3,-298(%a5)
	clr.w -294(%a5)
	move.w #5632,-292(%a5)
	move.l %a6,-290(%a5)
	move.b %d7,-262(%a5)
	clr.w %d5
	swap %d5
	move.b %d5,-261(%a5)
	move.w %d4,-260(%a5)
	move.l -4242(%a5),-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCs9lI9VqnuHls_8ami_game4play4GAME,-286(%a5)
	moveq #1,%d5
	move.l %d5,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d7
	move.l %d7,-274(%a5)
	clr.l -270(%a5)
	clr.w -840(%a5)
	lea (36,%sp),%sp
	pea 68.w
	pea -3532(%a5)
	pea -838(%a5)
	jsr memcpy
	clr.b -770(%a5)
	pea 64.w
	pea 255.w
	pea 72(%a2)
	jsr memset
	clr.b -692(%a5)
	pea 33.w
	clr.l -(%sp)
	pea 150(%a2)
	jsr memset
	clr.l -656(%a5)
	clr.w -620(%a5)
	move.w #2,-618(%a5)
	clr.l -246(%a5)
	clr.w -242(%a5)
	move.w #64,-2(%a5)
	clr.w -6(%a5)
	move.l #g__RNvNtCs9lI9VqnuHls_8ami_game4play4ROWS,-266(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.b -324(%a5)
	lea (36,%sp),%sp
	pea 12.w
	clr.l -(%sp)
	pea -206(%a5)
	jsr memset
	move.w #-1,-322(%a5)
	clr.l -320(%a5)
	clr.l -316(%a5)
	move.w #-1,-312(%a5)
	clr.l -110(%a5)
	clr.l -22(%a5)
	move.w #1,-4(%a5)
	clr.b -336(%a5)
	clr.b -334(%a5)
	clr.l -18(%a5)
	clr.l -14(%a5)
	clr.l -10(%a5)
	moveq #1,%d0
	move.l %d0,-330(%a5)
	clr.b -326(%a5)
	clr.b -332(%a5)
	move.l #g_anon_9b40528489e330c6f08ccad11f1a3776_17,-4056(%a5)
	moveq #35,%d1
	move.l %d1,-4052(%a5)
	clr.b -4048(%a5)
	lea (-4056,%a5),%a0
	move.l %a0,-3890(%a5)
	moveq #1,%d2
	move.l %d2,-3886(%a5)
	clr.w -3892(%a5)
	move.b #2,-3894(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3894,%d4
	lea f__RNvMs_NtCs3dlSpZns4vv_10ami_screen5boardNtB6_6Screen5board,%a4
.L6762:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6762
	move.l %a5,%d3
	add.l #-1840,%d3
	move.l %a5,%d5
	add.l #-4064,%d5
	move.l %a5,%d7
	add.l #-4072,%d7
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait,%a6
.L6763:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -4064(%a5),%a4
	lea (24,%sp),%sp
	tst.l %a4
	jeq .L7031
.L6764:
	move.l -4060(%a5),%d2
	move.l %a4,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -4072(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7032
	move.l %d0,-274(%a5)
	move.l -4068(%a5),-270(%a5)
	tst.l %d2
	jeq .L7033
	clr.l %d2
	move.b (%a4),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1752(%a5),-(%sp)
	move.l -1756(%a5),-(%sp)
	lea (-4122,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find
	lea (20,%sp),%sp
	tst.w -4122(%a5)
	jeq .L6771
	pea 255.w
	move.l %d2,-(%sp)
	pea 1804.w
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4both
	lea (24,%sp),%sp
	tst.l -3894(%a5)
	jne .L6771
	move.b -3890(%a5),%d2
	move.b -3889(%a5),%d0
.L6765:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6772
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -4064(%a5),%a4
	lea (24,%sp),%sp
	tst.l %a4
	jne .L6764
.L7031:
	move.b -4060(%a5),%d2
	move.b -4059(%a5),%d0
	jra .L6765
.L7032:
	move.b -4068(%a5),%d2
	move.b -4067(%a5),%d0
	jra .L6765
.L6772:
	cmp.b #-1,%d2
	jne .L6773
.L6771:
	moveq #2,%d0
	cmp.l -3038(%a5),%d0
	jcc .L7034
	move.l -3042(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L7035
.L6775:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6773
.L7051:
	move.l -306(%a5),%a3
	move.l -310(%a5),-(%sp)
	pea 6(%a3)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,360(%a3)
	move.l -310(%a5),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	pea -298(%a5)
	pea -4056(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load
	lea (24,%sp),%sp
	tst.l -4054(%a5)
	sne %d0
	neg.b %d0
	move.b -4056(%a5),%d1
	and.b #1,%d1
	eor.b #1,%d1
	and.b %d1,%d0
	move.b %d0,-5(%a5)
	move.b #1,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
	move.l -302(%a5),%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	move.l %a0,-(%sp)
	move.b -3(%a5),%d1
	and.b #1,%d1
	moveq #1,%d2
	and.l %d1,%d2
	move.l %d2,-(%sp)
	moveq #1,%d3
	and.l %d0,%d3
	move.l %d3,-(%sp)
	pea 1.w
	jsr f__RINvNtCs9lI9VqnuHls_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a3
	move.l (%a3),%d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press,-4242(%a5)
	lea (150,%a2),%a0
	move.l %a0,-4238(%a5)
	lea (-4138,%a5),%a1
	move.l %a1,-4230(%a5)
	lea (-4142,%a5),%a0
	move.l %a0,-4250(%a5)
.L6786:
	pea -4128(%a5)
	move.l -4242(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-4128(%a5)
	jne .L6787
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6789
	move.l (%a3),%d3
	move.l -18(%a5),%d4
	move.l %d3,%d2
	sub.l %d4,%d2
	moveq #10,%d0
	cmp.l %d2,%d0
	jcc .L6791
	moveq #10,%d2
.L6791:
	move.l %d3,-18(%a5)
	cmp.l %d3,%d4
	jne .L6889
.L6800:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6793
	and.b #1,%d0
.L6794:
	jeq .L6805
.L6947:
	move.b -2(%a5),%d0
.L6804:
	tst.b %d0
	jne .L6805
	move.l %d3,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L7036
.L6805:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6806
	and.w #255,%d0
	move.w %d0,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+224
.L6806:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6807
	tst.b %d0
	jne .L7037
.L6808:
	move.w -840(%a5),%d5
	move.b %d5,%d7
	and.b #1,%d7
	btst #0,%d5
	jeq .L6814
	move.w -838(%a5),%d1
	sub.l %a0,%a0
.L6813:
	cmp.w #2,-618(%a5)
	jeq .L6892
	move.l -488(%a5),%a1
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L7038
	clr.l %d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	cmp.l #319,%d0
	jls .L7039
.L6815:
	cmp.w #159,%d1
	jle .L6893
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L6818
	move.l %d1,%d0
.L6818:
	lsl.l #8,%d0
	move.l -246(%a5),%d1
	cmp.l %d3,%d4
	jne .L7040
.L6819:
	move.l %d1,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d7
	jne .L6822
	cmp.b #1,13(%a0)
	jne .L6822
	tst.b -2(%a5)
	jne .L6822
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	lea g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127(%d0.l*2),%a0
	move.w 152(%a0),%d0
	add.w %d2,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6822:
	move.l -306(%a5),%a0
	move.w -336(%a5),102(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6823
	or.b %d3,%d0
	jne .L6824
.L6825:
	btst #0,-656(%a5)
	jne .L6829
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6807
	tst.b %d2
	jne .L7041
	move.b -2(%a5),%d2
	jne .L6838
	clr.l %d3
.L6882:
	move.b -208(%a5),%d0
	cmp.b #16,%d0
	jhi .L6807
	add.l %d3,%d3
	cmp.b %d2,%d0
	jeq .L7042
.L6834:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -4238(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6837
.L6840:
	move.l (%a3),%a0
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%d1
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6838:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6786
.L7035:
	pea 8.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-4134,%d2
	move.l #f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press,-4242(%a5)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5press,%a3
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show,%a4
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle,%a6
.L6776:
	move.l %d2,-(%sp)
	move.l -4242(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-4134(%a5)
	jne .L6777
.L7044:
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L7043
	move.l %a2,-(%sp)
	jsr (%a4)
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	move.l %d2,-(%sp)
	move.l -4242(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-4134(%a5)
	jeq .L7044
.L6777:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6776
.L6889:
	clr.l %d5
	move.b -655(%a5),%d7
	and.b #1,%d7
.L6792:
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d7
	jeq .L6890
.L7046:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6891
.L7047:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L7045
.L6797:
	cmp.l %d2,%d5
	jcc .L6800
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d7
	jne .L7046
.L6890:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L7047
.L6891:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6797
.L7045:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6789
	btst #0,%d0
	jne .L6800
	cmp.l %d2,%d5
	jcc .L6800
	move.b -655(%a5),%d7
	and.b #1,%d7
	jra .L6792
.L7040:
	tst.w %d5
	jne .L6894
	moveq #22,%d4
	sub.l %a1,%a1
.L6821:
	addq.l #1,%a1
	move.l %d0,%d3
	sub.l %d1,%d3
	muls.l %d4,%d3
	asr.l #8,%d3
	add.l %d3,%d1
	cmp.l %d2,%a1
	jne .L6821
	move.l %d1,-246(%a5)
	jra .L6819
.L6823:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6825
.L6824:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L7048
	clr.l %d2
	clr.b %d3
.L6827:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-4138(%a5)
	move.l -4230(%a5),%d5
	move.l -4138(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8
	move.l -4218(%a5),g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-4142(%a5)
	move.l -4250(%a5),%d2
	move.l -4142(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6825
.L7042:
	tst.l %d3
	jeq .L6838
	lea (150,%a2),%a0
	clr.l %d0
.L6835:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6834
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6835
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6786
.L6837:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a4
	clr.b %d4
	move.l #f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,-4254(%a5)
.L6839:
	addq.l #2,%a4
	move.l -302(%a5),%a6
	clr.l %d0
	move.w -2(%a4),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	clr.l %d2
	move.b %d4,%d2
	addq.b #1,%d4
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l 4(%a6),-(%sp)
	move.l (%a6),-(%sp)
	move.l -266(%a5),-(%sp)
	move.l -4254(%a5),%a1
	jsr (%a1)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jeq .L6840
	addq.l #2,%a4
	move.l -302(%a5),%a6
	clr.l %d0
	move.w -2(%a4),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	clr.l %d2
	move.b %d4,%d2
	addq.b #1,%d4
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l 4(%a6),-(%sp)
	move.l (%a6),-(%sp)
	move.l -266(%a5),-(%sp)
	move.l -4254(%a5),%a1
	jsr (%a1)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jne .L6839
	jra .L6840
.L7037:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a2,%d0.l),%a1
	move.b -653(%a5),%d0
	lea (6,%a2),%a0
.L6810:
	cmp.b 12(%a0),%d0
	jeq .L7049
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L6810
	jra .L6808
.L7036:
	move.b #7,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),%a4
	clr.l 2240(%a4)
	clr.l 2244(%a4)
	clr.l 2248(%a4)
	clr.b -208(%a5)
	move.l -302(%a5),%a6
	move.l %a6,%d5
	addq.l #4,%d5
	pea 200.w
	pea 11.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_33_llvm_4213846149566464127
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l #f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,-4254(%a5)
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4rowsNtB2_4Rows3add,%a1
	jsr (%a1)
	pea 207.w
	pea 15.w
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_14_llvm_4213846149566464127
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l -4254(%a5),%a1
	jsr (%a1)
	lea (48,%sp),%sp
	jra .L6805
.L6787:
	pea -4128(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6786
.L6829:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6838
	move.b -658(%a5),%d2
	clr.l %d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6882
.L6807:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6892:
	move.l #320,%d0
	jra .L6815
.L6814:
	move.w -242(%a5),%d1
	add.w #160,%d1
	sub.l %a0,%a0
	moveq #1,%d7
	jra .L6813
.L6893:
	clr.l %d0
	move.l -246(%a5),%d1
	cmp.l %d3,%d4
	jeq .L6819
	jra .L7040
.L6793:
	move.b %d0,%d5
	and.b #1,%d5
	move.l %a2,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6805
	tst.b %d5
	jne .L6947
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6804
.L7043:
	move.l -306(%a5),%d5
	move.l -310(%a5),%d4
	clr.l %d2
	move.b %d3,%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %a5,%d7
	add.l #-4080,%d7
	move.l %d7,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -4080(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7050
.L6782:
	move.l %d0,-274(%a5)
	move.l -4076(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+252
	clr.b -2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
.L7053:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6773
	jra .L7051
.L7050:
	lea f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4wait,%a3
.L6781:
	move.b -4076(%a5),%d0
	cmp.b #1,%d0
	jls .L7052
	clr.l %d1
	move.b -4075(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4need
	move.l -4080(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6781
	move.l %d0,-274(%a5)
	move.l -4076(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127+252
	clr.b -2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
	jra .L7053
.L6789:
	move.b %d1,%d2
	jra .L6773
.L7041:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6838
	clr.l %d3
	move.b %d2,%d3
	jra .L6882
.L6894:
	moveq #11,%d4
	sub.l %a1,%a1
	jra .L6821
.L7049:
	move.w -840(%a5),%d5
	move.b %d5,%d7
	and.b #1,%d7
	btst #0,%d5
	jne .L6812
	move.w 4(%a0),%d1
	jra .L6813
.L7048:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-4110,%a5),%a0
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store4find_llvm_15957685283170675753
	lea (16,%sp),%sp
	btst #0,-4109(%a5)
	jeq .L6825
	move.l -4108(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game5storeNtB2_5Store5bytes_llvm_15957685283170675753
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6825
	move.l %d1,-4218(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-4138(%a5)
	move.l -4230(%a5),%d5
	move.l -4138(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8
	move.l -4218(%a5),g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-4142(%a5)
	move.l -4250(%a5),%d2
	move.l -4142(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6825
.L7052:
	clr.l %d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6773
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9lI9VqnuHls_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6773
	jra .L7051
.L6812:
	move.w -838(%a5),%d1
	clr.b %d7
	jra .L6813
.L7038:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7018:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L7021:
	pea g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L7023:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7025:
	pea g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_10_llvm_5696630087993398746
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6861:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L7039:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_11
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L7033:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6752:
	pea g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7034:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7024:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	amiga_main, .-amiga_main
	.section	.text.input_events,"ax",@progbits
	.align	2
	.globl	input_events
	.type	input_events, @function
input_events:
	subq.l #8,%sp
	movem.l #12294,-(%sp)
	move.l 28(%sp),%a5
.L7055:
	tst.l %a5
	jeq .L7054
.L7057:
	cmp.b #1,4(%a5)
	jeq .L7066
.L7058:
	move.l (%a5),%a5
	tst.l %a5
	jne .L7057
.L7054:
	movem.l (%sp)+,#24588
	addq.l #8,%sp
	rts
.L7066:
	tst.b 7(%a5)
	jmi .L7058
	btst #1,8(%a5)
	jne .L7058
	moveq #4,%d1
	move.l %d1,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7059
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d1
	move.l %d1,%a6
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,%a6
	move.b #3,(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES(%d1.l*4),%a6
	move.l %d2,(%a6)
	move.b %d0,(%a1)
.L7059:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	tst.l %a5
	jne .L7057
	jra .L7054
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12336,-(%sp)
.L7068:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%a2
	move.l (%a2),%a1
	move.l %d0,%d2
	sub.l %d1,%d2
	extb.l %d2
	lea (%a1,%d2.l),%a0
	tst.l %a0
	jlt .L7086
	cmp.w #319,%a0
	jls .L7070
	move.w #319,%a0
.L7070:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	extb.l %d0
	add.l %d2,%d0
	jmi .L7087
	cmp.l #255,%d0
	jls .L7072
	moveq #0,%d0
	not.b %d0
.L7072:
	move.l %a0,(%a2)
	move.l %d0,(%a1)
	move.b 12574721,%d1
	move.w 14675990,%d2
	bfextu %d2{#21:#1},%d2
	eor.b #1,%d2
	lsl.b #1,%d2
	move.w %d2,%a1
	bfextu %d1{#25:#1},%d1
	or.b %d2,%d1
	eor.b #1,%d1
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7BUTTONS_0,%a2
	move.b (%a2),%d2
	not.b %d2
	move.b %d1,(%a2)
	move.l %a0,%d3
	swap %d3
	clr.w %d3
	or.l %d0,%d3
	move.l %d3,%a0
	and.b %d2,%d1
	btst #0,%d1
	jeq .L7074
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,%a2
	move.b (%a2),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,16(%sp)
	cmp.b 16(%sp),%d0
	jeq .L7074
	and.l #255,%d1
	move.l %d1,%a3
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,%a3
	move.b #1,(%a3)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES(%d1.l*4),%a3
	move.l %d3,(%a3)
	move.b %d0,(%a2)
.L7074:
	move.w %a1,%d0
	and.b %d0,%d2
	jeq .L7077
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7077
	and.l #255,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,%a2
	move.b #2,(%a2)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES(%d1.l*4),%a2
	move.l %a0,(%a2)
	move.b %d0,(%a1)
.L7077:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L7079
	jsr f__RNvCs3dlSpZns4vv_10ami_screen14vertical_blank
.L7079:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L7067
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	jra f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
.L7080:
.L7067:
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	rts
.L7087:
	clr.l %d0
	jra .L7072
.L7086:
	sub.l %a0,%a0
	jra .L7070
	.size	vertical_blank, .-vertical_blank
	.section	.text.__moddi3,"ax",@progbits
	.align	2
	.weak	__moddi3
	.type	__moddi3, @function
__moddi3:
	lea (-20,%sp),%sp
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	lea (13,%sp),%a5
	move.l %a5,%d0
	and.w #65532,%d0
	move.l %d0,%a5
.L7089:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L7095
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L7096
.L7091:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L7097
.L7088:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7097:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7096:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jge .L7088
	jra .L7097
.L7095:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L7091
	jra .L7096
	.size	__moddi3, .-__moddi3
	.section	.text.__muldi3,"ax",@progbits
	.align	2
	.weak	__muldi3
	.type	__muldi3, @function
__muldi3:
	lea (-12,%sp),%sp
	movem.l #16176,-(%sp)
	move.l 52(%sp),%d3
	move.l 60(%sp),%d2
.L7099:
	move.l %d2,%d5
	clr.w %d5
	swap %d5
	move.l %d3,%d4
	clr.w %d4
	swap %d4
	move.l %d3,%d0
	muls.l 56(%sp),%d0
	move.l %d0,%d7
	clr.l %d6
	move.l %d2,%d1
	muls.l 48(%sp),%d1
	move.l %d1,%a1
	sub.l %a0,%a0
	move.l %a0,%d0
	move.l %a1,%d1
	add.l %d7,%d1
	addx.l %d6,%d0
	move.l %d0,32(%sp)
	move.l %d1,36(%sp)
	move.w %d3,%d1
	mulu.w %d5,%d1
	clr.l %d0
	move.w %d2,%d6
	mulu.w %d4,%d6
	move.l %d6,%a3
	sub.l %a2,%a2
	move.l %a2,%d6
	add.l %a3,%d1
	addx.l %d6,%d0
	swap %d0
	swap %d1
	move.w %d1,%d0
	clr.w %d1
	move.l %d0,%a0
	move.l %d1,%a1
	add.l 36(%sp),%a0
	move.w %d5,%d1
	mulu.w %d4,%d1
	move.l %d1,%d4
	move.w %d3,%d5
	mulu.w %d2,%d5
	move.l %a0,%d0
	move.l %a1,%d1
	add.l %d5,%d1
	addx.l %d4,%d0
	movem.l (%sp)+,#3324
	lea (12,%sp),%sp
	rts
	.size	__muldi3, .-__muldi3
	.section	.text.__umoddi3,"ax",@progbits
	.align	2
	.weak	__umoddi3
	.type	__umoddi3, @function
__umoddi3:
	lea (-20,%sp),%sp
	move.l %a5,-(%sp)
	lea (9,%sp),%a5
	move.l %a5,%d0
	and.w #65532,%d0
	move.l %d0,%a5
.L7102:
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	lea (20,%sp),%sp
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
	.size	__umoddi3, .-__umoddi3
	.section	.text.__udivdi3,"ax",@progbits
	.align	2
	.weak	__udivdi3
	.type	__udivdi3, @function
__udivdi3:
	lea (-20,%sp),%sp
	move.l %a5,-(%sp)
	lea (9,%sp),%a5
	move.l %a5,%d0
	and.w #65532,%d0
	move.l %d0,%a5
.L7105:
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	lea (20,%sp),%sp
	move.l (%a5),%d0
	move.l 4(%a5),%d1
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
	.size	__udivdi3, .-__udivdi3
	.section	.text.__lshrdi3,"ax",@progbits
	.align	2
	.weak	__lshrdi3
	.type	__lshrdi3, @function
__lshrdi3:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%d1
	move.l 16(%sp),%a0
	move.l 20(%sp),%d0
.L7108:
	btst #5,%d0
	jne .L7109
	tst.l %d0
	jne .L7116
	move.l %d1,%d0
	move.l %a0,%d1
.L7110:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7109:
	and.l #31,%d0
	lsr.l %d0,%d1
	clr.l %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7116:
	moveq #31,%d2
	and.l %d0,%d2
	move.l %d2,%a1
	neg.l %d0
	and.l #31,%d0
	move.l %d1,%d2
	lsl.l %d0,%d2
	move.l %d2,4(%sp)
	move.l %a0,%d0
	move.l %a1,%d2
	lsr.l %d2,%d0
	move.l %d0,%a0
	move.l %d1,%d0
	lsr.l %d2,%d0
	move.l %a0,%d1
	or.l 4(%sp),%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
	.size	__lshrdi3, .-__lshrdi3
	.section	.text.__divdi3,"ax",@progbits
	.align	2
	.weak	__divdi3
	.type	__divdi3, @function
__divdi3:
	lea (-20,%sp),%sp
	movem.l #12292,-(%sp)
	move.l 36(%sp),%a5
	move.l 40(%sp),%a0
	move.l 44(%sp),%d3
	moveq #17,%d2
	add.l %sp,%d2
	and.w #65532,%d2
.L7118:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L7124
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jlt .L7125
.L7120:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l %d2,%a0
	move.l (%a0),%d0
	move.l 4(%a0),%d1
	move.l %a5,%d2
	eor.l %d2,%d3
	lea (20,%sp),%sp
	jmi .L7126
.L7117:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7126:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7125:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l %d2,%a0
	move.l (%a0),%d0
	move.l 4(%a0),%d1
	move.l %a5,%d2
	eor.l %d2,%d3
	lea (20,%sp),%sp
	jpl .L7117
	jra .L7126
.L7124:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jge .L7120
	jra .L7125
	.size	__divdi3, .-__divdi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L7128:
	btst #5,%d1
	jne .L7129
	tst.l %d1
	jne .L7136
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L7130:
	move.l (%sp)+,%d2
	rts
.L7129:
	moveq #31,%d0
	and.l %d1,%d0
	move.l %d0,%d2
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
	add.l %d1,%d1
	addx.l %d0,%d0
	move.l %d0,%d1
	subx.l %d0,%d0
	move.l 8(%sp),%d1
	asr.l %d2,%d1
	move.l (%sp)+,%d2
	rts
.L7136:
	moveq #31,%d0
	and.l %d1,%d0
	move.l %d0,%a1
	move.l 8(%sp),%d0
	neg.l %d1
	and.l #31,%d1
	move.l %d0,%d2
	lsl.l %d1,%d2
	move.l %d2,%a0
	move.l 12(%sp),%d1
	move.l %a1,%d2
	lsr.l %d2,%d1
	asr.l %d2,%d0
	move.l %a0,%d2
	or.l %d2,%d1
	move.l (%sp)+,%d2
	rts
	.size	__ashrdi3, .-__ashrdi3
	.section	.text.__ashldi3,"ax",@progbits
	.align	2
	.weak	__ashldi3
	.type	__ashldi3, @function
__ashldi3:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%d1
	move.l 16(%sp),%a0
	move.l 20(%sp),%d0
.L7138:
	btst #5,%d0
	jne .L7139
	tst.l %d0
	jne .L7146
	move.l %d1,%d0
	move.l %a0,%d1
.L7140:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7139:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	clr.l %d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7146:
	moveq #31,%d2
	and.l %d0,%d2
	move.l %d2,%a1
	neg.l %d0
	and.l #31,%d0
	move.l %a0,%d2
	lsr.l %d0,%d2
	move.l %d2,4(%sp)
	move.l %d1,%d0
	move.l %a1,%d2
	lsl.l %d2,%d0
	or.l 4(%sp),%d0
	move.l %a0,%d1
	lsl.l %d2,%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
	.size	__ashldi3, .-__ashldi3
	.section	.rodata.g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023,"a"
	.type	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023, @object
	.size	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023, 11
g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023:
	.string	"<redacted>"
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_38,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_38, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_38, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_38:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"2"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_37,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_37, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_37, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_37:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\232"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_35,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_35, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_35, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_35:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\246"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_33,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_33, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_33, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_33:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"-"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_32,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_32, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_32, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_32:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"."
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_31,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_31, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_31, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_31:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	","
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_30,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_30, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_30, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_30:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"9"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_29,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_29, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_29, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_29:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"]"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_28,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_28, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_28, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_28:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"E"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_27,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_27, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_27, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_27:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"F"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_26,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_26, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_26, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_26:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"I"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_25,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_25, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_25, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_25:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\203"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_24,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_24, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_24, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_24:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\205"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_23,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_23, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_23, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_23:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"v"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_22,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_22, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_22, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_22:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"s"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_21,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_21, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_21, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_21:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_20,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_20, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_20, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_20:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"l"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_19,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_19, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_19, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_19:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\236"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_18,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_18, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_18, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_18:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001{"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_17,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_17, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_17, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_17:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\202"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_16,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_16, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_16, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_16:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\001"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_15,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_15, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_15, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_15:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\222"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_14,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_14, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_14, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_14:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\221"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_13,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_13, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_13, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_13:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_12,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_12, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_12, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\177"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_11,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_11, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_11, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_10,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_10, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_10, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"!"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_9,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_9, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_9, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"&"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_8,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_8, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_8, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_8:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"'"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_7,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_7, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_7, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"P"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_6,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_6, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_6, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_6:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"4"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_4,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_4, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_4, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_4:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"`"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_3,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_3, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_3, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_3:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\\"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_2,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_2, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_2, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_2:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"y"
	.zero	3
	.section	.rodata.g_anon_e82f3eed3d5a276de188fd7c7f756038_1,"a"
	.align	2
	.type	g_anon_e82f3eed3d5a276de188fd7c7f756038_1, @object
	.size	g_anon_e82f3eed3d5a276de188fd7c7f756038_1, 16
g_anon_e82f3eed3d5a276de188fd7c7f756038_1:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\215"
	.zero	3
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_12,"a"
	.align	2
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_12, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_12, 16
g_anon_149a0bed34b81c0ce3f735da8130afe4_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0013"
	.zero	3
	.section	.data.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7HANDLER,"aw"
	.align	2
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7HANDLER, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7HANDLER, 22
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7HANDLER:
	.zero	8
	.ascii	"\002d"
	.long	g_anon_149a0bed34b81c0ce3f735da8130afe4_9
	.zero	4
	.long	input_stub
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_10,"a"
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_10, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_10, 13
g_anon_149a0bed34b81c0ce3f735da8130afe4_10:
	.string	"input.device"
	.section	.data.g__RNvNtCs1tRIiwyFqYU_11ami_machine4time6SERVER,"aw"
	.align	2
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time6SERVER, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time6SERVER, 22
g__RNvNtCs1tRIiwyFqYU_11ami_machine4time6SERVER:
	.zero	8
	.ascii	"\002\n"
	.long	g_anon_149a0bed34b81c0ce3f735da8130afe4_9
	.zero	4
	.long	vertical_blank_stub
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_9,"a"
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_9, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_9, 7
g_anon_149a0bed34b81c0ce3f735da8130afe4_9:
	.string	"gannet"
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_7,"a"
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_7, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_7, 12
g_anon_149a0bed34b81c0ce3f735da8130afe4_7:
	.string	"dos.library"
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_6,"a"
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_6, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_6, 17
g_anon_149a0bed34b81c0ce3f735da8130afe4_6:
	.string	"graphics.library"
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_5,"a"
	.align	2
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_5, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_5, 16
g_anon_149a0bed34b81c0ce3f735da8130afe4_5:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\376"
	.zero	3
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_3,"a"
	.align	2
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_3, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_3, 16
g_anon_149a0bed34b81c0ce3f735da8130afe4_3:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\020"
	.zero	3
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_2,"a"
	.align	2
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_2, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_2, 16
g_anon_149a0bed34b81c0ce3f735da8130afe4_2:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\363"
	.zero	3
	.section	.rodata.g_anon_149a0bed34b81c0ce3f735da8130afe4_1,"a"
	.type	g_anon_149a0bed34b81c0ce3f735da8130afe4_1, @object
	.size	g_anon_149a0bed34b81c0ce3f735da8130afe4_1, 15
g_anon_149a0bed34b81c0ce3f735da8130afe4_1:
	.string	"DH0:gannet.adf"
	.section	.rodata.g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE,"a"
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE, 1
g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN,"aw",@nobits
	.align	2
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN, 24
g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN:
	.zero	24
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0,"aw",@nobits
	.align	2
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0, 2
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0:
	.zero	2
	.section	.data.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST,"aw"
	.align	2
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST, 48
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7BUTTONS_0,"aw",@nobits
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7BUTTONS_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7BUTTONS_0, 1
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7BUTTONS_0:
	.zero	1
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES,"aw",@nobits
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES, 64
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES:
	.zero	64
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,"aw",@nobits
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS, 16
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS:
	.zero	16
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,"aw",@nobits
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0, 1
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0:
	.zero	1
	.section	.data.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT,"aw"
	.align	2
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT, 34
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,"aw",@nobits
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0, 1
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0:
	.zero	1
	.section	.data.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,"aw"
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0, 4
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0:
	.zero	3
	.ascii	"d"
	.section	.data.g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,"aw"
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0, 4
g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0:
	.zero	3
	.ascii	"\240"
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0, 4
g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0:
	.zero	4
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1,"aw",@nobits
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1, 4
g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1:
	.zero	4
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0, 4
g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0:
	.zero	4
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0, 4
g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0:
	.zero	4
	.section	.bss.g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0, @object
	.size	g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0, 4
g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0:
	.zero	4
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001("
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0016"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001#"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001c"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001~"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\222"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\220"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001m"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001h"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001g"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001C"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001 "
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001$"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\026"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\r"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\n"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\004"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"|"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001/"
	.zero	3
	.section	.rodata.g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235,"a"
	.align	2
	.type	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235, @object
	.size	g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235, 16
g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001."
	.zero	3
	.section	.rodata.g_anon_ea7ecabcadf471789c22426206d759f6_35,"a"
	.align	2
	.type	g_anon_ea7ecabcadf471789c22426206d759f6_35, @object
	.size	g_anon_ea7ecabcadf471789c22426206d759f6_35, 16
g_anon_ea7ecabcadf471789c22426206d759f6_35:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"W"
	.zero	3
	.section	.rodata.g_anon_ea7ecabcadf471789c22426206d759f6_16,"a"
	.align	2
	.type	g_anon_ea7ecabcadf471789c22426206d759f6_16, @object
	.size	g_anon_ea7ecabcadf471789c22426206d759f6_16, 16
g_anon_ea7ecabcadf471789c22426206d759f6_16:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\304"
	.zero	3
	.section	.rodata.g_anon_ea7ecabcadf471789c22426206d759f6_14_llvm_15261421407149643492,"a"
	.align	2
	.type	g_anon_ea7ecabcadf471789c22426206d759f6_14_llvm_15261421407149643492, @object
	.size	g_anon_ea7ecabcadf471789c22426206d759f6_14_llvm_15261421407149643492, 16
g_anon_ea7ecabcadf471789c22426206d759f6_14_llvm_15261421407149643492:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\242"
	.zero	3
	.section	.rodata.g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492,"a"
	.align	2
	.type	g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492, @object
	.size	g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492, 16
g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\225"
	.zero	3
	.section	.rodata.g_anon_ea7ecabcadf471789c22426206d759f6_1,"a"
	.align	2
	.type	g_anon_ea7ecabcadf471789c22426206d759f6_1, @object
	.size	g_anon_ea7ecabcadf471789c22426206d759f6_1, 16
g_anon_ea7ecabcadf471789c22426206d759f6_1:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\254"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_59,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_59, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_59, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_59:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002j"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_58,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_58, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_58, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_58:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002e"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_57,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_57, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_57, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_57:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002Z"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_56,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_56, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_56, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_56:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002E"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_55,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_55, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_55, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_55:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0021"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_54,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_54, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_54, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_54:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002("
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_53,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_53, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_53, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_53:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002'"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_52,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_52, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_52, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_52:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\021"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_51,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_51, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_51, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_51:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\006"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_50,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_50, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_50, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_50:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\371"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_49,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_49, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_49, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_49:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\270"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_48,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_48, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_48, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_48:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\267"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_47,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_47, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_47, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_47:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\327"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_43,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_43, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_43, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_43:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\212"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_42,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_42, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_42, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_42:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\335"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_41,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_41, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_41, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_41:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001Z"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_40,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_40, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_40, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_40:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001H"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_39,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_39, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_39, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_39:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"g"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_38,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_38, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_38, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_38:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"Z"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_37,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_37, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_37, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_37:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"V"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_36,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_36, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_36, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_36:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"M"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_35,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_35, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_35, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_35:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"J"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_34,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_34, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_34, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_34:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\347"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_33,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_33, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_33, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_33:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\036"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_32,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_32, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_32, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_32:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\306"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_30,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_30, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_30, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_30:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\007"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_29,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_29, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_29, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_29:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\023"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_28,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_28, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_28, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_28:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"H"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_27,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_27, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_27, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_27:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	":"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_24,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_24, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_24, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_24:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\035"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_22,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_22, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_22, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_22:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"t"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_21,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_21, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_21, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_21:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"{"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_20,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_20, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_20, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_20:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"+"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_19,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_19, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_19, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_19:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"7"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_17,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_17, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_17, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_17:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\253"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_15,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_15, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_15, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_15:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\241"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_14,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_14, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_14, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_14:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\231"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_13,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_13, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_13, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_13:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"c"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_12,"a"
	.align	4
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_12, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_12, 2252
g_anon_f1800a97baf54cedf988f33cddf35fd1_12:
	.zero	10
	.string	"\377\377\377\377\377"
	.string	""
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	300
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	322
	.zero	215
	.string	"\001"
	.zero	28
	.string	"\377\377\377"
	.zero	2
	.ascii	"\377"
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_11,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_11, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_11, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\312"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_10,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_10, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_10, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\336"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_9,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_9, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_9, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\350"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_8,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_8, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_8, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_8:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\275"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_7,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_7, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_7, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\003)"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_6,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_6, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_6, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_6:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001>"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_5,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_5, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_5, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_5:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001o"
	.zero	3
	.section	.rodata.g_anon_f1800a97baf54cedf988f33cddf35fd1_3,"a"
	.align	2
	.type	g_anon_f1800a97baf54cedf988f33cddf35fd1_3, @object
	.size	g_anon_f1800a97baf54cedf988f33cddf35fd1_3, 16
g_anon_f1800a97baf54cedf988f33cddf35fd1_3:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001p"
	.zero	3
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746, 16
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_6_llvm_5696630087993398746:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_12_llvm_15676578449835103992,"a"
	.align	2
	.type	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_12_llvm_15676578449835103992, @object
	.size	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_12_llvm_15676578449835103992, 16
g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_12_llvm_15676578449835103992:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992,"aw",@nobits
	.align	4
	.type	g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992, @object
	.size	g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992, 4
g__RNvCs3dlSpZns4vv_10ami_screen4NEXT_0_llvm_15676578449835103992:
	.zero	4
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_15,"a"
	.align	2
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_15, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_15, 16
g_anon_f1cab60a0f9b7a02b035e3376313199b_15:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_13,"a"
	.align	2
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_13, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_13, 16
g_anon_f1cab60a0f9b7a02b035e3376313199b_13:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_12,"a"
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_12, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_12, 2
g_anon_f1cab60a0f9b7a02b035e3376313199b_12:
	.ascii	"\024\025"
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_11,"a"
	.align	2
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_11, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_11, 16
g_anon_f1cab60a0f9b7a02b035e3376313199b_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_10,"a"
	.align	2
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_10, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_10, 16
g_anon_f1cab60a0f9b7a02b035e3376313199b_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_9,"a"
	.align	2
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_9, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_9, 16
g_anon_f1cab60a0f9b7a02b035e3376313199b_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_7,"a"
	.align	2
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_7, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_7, 16
g_anon_f1cab60a0f9b7a02b035e3376313199b_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_f1cab60a0f9b7a02b035e3376313199b_2,"a"
	.align	2
	.type	g_anon_f1cab60a0f9b7a02b035e3376313199b_2, @object
	.size	g_anon_f1cab60a0f9b7a02b035e3376313199b_2, 16
g_anon_f1cab60a0f9b7a02b035e3376313199b_2:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_12,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_12, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_12, 16
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_10_llvm_5696630087993398746,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_10_llvm_5696630087993398746, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_10_llvm_5696630087993398746, 16
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_10_llvm_5696630087993398746:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_8,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_8, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_8, 20
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_8:
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\016"
	.zero	2
	.string	"\020"
	.zero	2
	.string	"\016"
	.zero	2
	.ascii	"\n"
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_7,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_7, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_7, 16
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\204"
	.zero	3
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_4_llvm_5696630087993398746,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_4_llvm_5696630087993398746, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_4_llvm_5696630087993398746, 16
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_4_llvm_5696630087993398746:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"n"
	.zero	3
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_2_llvm_5696630087993398746,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_2_llvm_5696630087993398746, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_2_llvm_5696630087993398746, 16
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_2_llvm_5696630087993398746:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"o"
	.zero	3
	.section	.rodata.g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_1_llvm_5696630087993398746,"a"
	.align	2
	.type	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_1_llvm_5696630087993398746, @object
	.size	g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_1_llvm_5696630087993398746, 16
g_anon_322f83b6b69aef9b8009f2e1d3c2e14c_1_llvm_5696630087993398746:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"m"
	.zero	3
	.section	.bss.g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer6SPRITE_0_llvm_5696630087993398746,"aw",@nobits
	.align	4
	.type	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer6SPRITE_0_llvm_5696630087993398746, @object
	.size	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer6SPRITE_0_llvm_5696630087993398746, 4
g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer6SPRITE_0_llvm_5696630087993398746:
	.zero	4
	.section	.data.g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746,"aw"
	.type	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746, @object
	.size	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746, 1
g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer5SHOWN_0_llvm_5696630087993398746:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_1_llvm_5696630087993398746,"aw",@nobits
	.type	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_1_llvm_5696630087993398746, @object
	.size	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_1_llvm_5696630087993398746, 1
g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_1_llvm_5696630087993398746:
	.zero	1
	.section	.bss.g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_0_llvm_5696630087993398746,"aw",@nobits
	.type	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_0_llvm_5696630087993398746, @object
	.size	g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_0_llvm_5696630087993398746, 1
g__RNvNtCs3dlSpZns4vv_10ami_screen7pointer3HOT_0_llvm_5696630087993398746:
	.zero	1
	.section	.rodata.g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_11,"a"
	.align	2
	.type	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_11, @object
	.size	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_11, 16
g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\237"
	.zero	3
	.section	.rodata.g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_10,"a"
	.align	2
	.type	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_10, @object
	.size	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_10, 16
g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\200"
	.zero	3
	.section	.rodata.g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_9,"a"
	.align	2
	.type	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_9, @object
	.size	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_9, 16
g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\252"
	.zero	3
	.section	.rodata.g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_8,"a"
	.type	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_8, @object
	.size	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_8, 1
g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_8:
	.ascii	">"
	.section	.rodata.g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_7,"a"
	.type	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_7, @object
	.size	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_7, 1
g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_7:
	.ascii	"<"
	.section	.rodata.g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_1,"a"
	.align	2
	.type	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_1, @object
	.size	g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_1, 16
g_anon_11d3342ae59ef8a2c2d68f3bf54b5174_1:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"k"
	.zero	3
	.section	.data.g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER,"aw"
	.align	4
	.type	g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER, @object
	.size	g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER, 204
g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER:
	.zero	19
	.string	"\001"
	.zero	12
	.string	"\001"
	.zero	26
	.string	"\001"
	.zero	36
	.string	"\001"
	.zero	36
	.string	"\001"
	.zero	36
	.string	"\001"
	.zero	25
	.ascii	"\001\001"
	.section	.rodata.g_anon_175a8439a8140154cd201e42090946ef_7,"a"
	.align	2
	.type	g_anon_175a8439a8140154cd201e42090946ef_7, @object
	.size	g_anon_175a8439a8140154cd201e42090946ef_7, 16
g_anon_175a8439a8140154cd201e42090946ef_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"B"
	.zero	3
	.section	.rodata.g_anon_175a8439a8140154cd201e42090946ef_5,"a"
	.align	2
	.type	g_anon_175a8439a8140154cd201e42090946ef_5, @object
	.size	g_anon_175a8439a8140154cd201e42090946ef_5, 16
g_anon_175a8439a8140154cd201e42090946ef_5:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\331"
	.zero	3
	.section	.rodata.g_anon_175a8439a8140154cd201e42090946ef_4,"a"
	.align	2
	.type	g_anon_175a8439a8140154cd201e42090946ef_4, @object
	.size	g_anon_175a8439a8140154cd201e42090946ef_4, 16
g_anon_175a8439a8140154cd201e42090946ef_4:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\345"
	.zero	3
	.section	.rodata.g_anon_175a8439a8140154cd201e42090946ef_3,"a"
	.align	2
	.type	g_anon_175a8439a8140154cd201e42090946ef_3, @object
	.size	g_anon_175a8439a8140154cd201e42090946ef_3, 16
g_anon_175a8439a8140154cd201e42090946ef_3:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\033"
	.zero	3
	.section	.rodata.g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753,"a"
	.align	2
	.type	g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753, @object
	.size	g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753, 16
g_anon_c2200355701d8af05c661b0f719531d3_12_llvm_15957685283170675753:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\202"
	.zero	3
	.section	.rodata.g_anon_c2200355701d8af05c661b0f719531d3_11,"a"
	.align	2
	.type	g_anon_c2200355701d8af05c661b0f719531d3_11, @object
	.size	g_anon_c2200355701d8af05c661b0f719531d3_11, 16
g_anon_c2200355701d8af05c661b0f719531d3_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\260"
	.zero	3
	.section	.rodata.g_anon_c2200355701d8af05c661b0f719531d3_10_llvm_15957685283170675753,"a"
	.align	2
	.type	g_anon_c2200355701d8af05c661b0f719531d3_10_llvm_15957685283170675753, @object
	.size	g_anon_c2200355701d8af05c661b0f719531d3_10_llvm_15957685283170675753, 16
g_anon_c2200355701d8af05c661b0f719531d3_10_llvm_15957685283170675753:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\240"
	.zero	3
	.section	.rodata.g_anon_c2200355701d8af05c661b0f719531d3_7_llvm_15957685283170675753,"a"
	.align	2
	.type	g_anon_c2200355701d8af05c661b0f719531d3_7_llvm_15957685283170675753, @object
	.size	g_anon_c2200355701d8af05c661b0f719531d3_7_llvm_15957685283170675753, 16
g_anon_c2200355701d8af05c661b0f719531d3_7_llvm_15957685283170675753:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"}"
	.zero	3
	.section	.rodata.g_anon_c2200355701d8af05c661b0f719531d3_6_llvm_15957685283170675753,"a"
	.align	2
	.type	g_anon_c2200355701d8af05c661b0f719531d3_6_llvm_15957685283170675753, @object
	.size	g_anon_c2200355701d8af05c661b0f719531d3_6_llvm_15957685283170675753, 16
g_anon_c2200355701d8af05c661b0f719531d3_6_llvm_15957685283170675753:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\213"
	.zero	3
	.section	.rodata.g_anon_c2200355701d8af05c661b0f719531d3_5,"a"
	.align	2
	.type	g_anon_c2200355701d8af05c661b0f719531d3_5, @object
	.size	g_anon_c2200355701d8af05c661b0f719531d3_5, 16
g_anon_c2200355701d8af05c661b0f719531d3_5:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\307"
	.zero	3
	.section	.rodata.g_anon_c2200355701d8af05c661b0f719531d3_1_llvm_15957685283170675753,"a"
	.align	2
	.type	g_anon_c2200355701d8af05c661b0f719531d3_1_llvm_15957685283170675753, @object
	.size	g_anon_c2200355701d8af05c661b0f719531d3_1_llvm_15957685283170675753, 16
g_anon_c2200355701d8af05c661b0f719531d3_1_llvm_15957685283170675753:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"L"
	.zero	3
	.section	.rodata.g_switch_table_amiga_main_5,"a"
	.align	4
	.type	g_switch_table_amiga_main_5, @object
	.size	g_switch_table_amiga_main_5, 4
g_switch_table_amiga_main_5:
	.ascii	"\022\"\033\031"
	.section	.rodata.g_switch_table_amiga_main,"a"
	.align	4
	.type	g_switch_table_amiga_main, @object
	.size	g_switch_table_amiga_main, 16
g_switch_table_amiga_main:
	.long	g_anon_1ef54c655e2ea6358adc13365ee752eb_51
	.long	g_anon_1ef54c655e2ea6358adc13365ee752eb_52
	.long	g_anon_1ef54c655e2ea6358adc13365ee752eb_53
	.long	g_anon_1ef54c655e2ea6358adc13365ee752eb_54
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_56,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_56, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_56, 8
g_anon_1ef54c655e2ea6358adc13365ee752eb_56:
	.ascii	", other "
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_55,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_55, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_55, 6
g_anon_1ef54c655e2ea6358adc13365ee752eb_55:
	.ascii	" Chip "
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_54,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_54, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_54, 25
g_anon_1ef54c655e2ea6358adc13365ee752eb_54:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_53,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_53, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_53, 27
g_anon_1ef54c655e2ea6358adc13365ee752eb_53:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_52,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_52, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_52, 34
g_anon_1ef54c655e2ea6358adc13365ee752eb_52:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_51,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_51, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_51, 18
g_anon_1ef54c655e2ea6358adc13365ee752eb_51:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_43,"a"
	.align	2
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_43, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_43, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_43:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_41_llvm_4213846149566464127,"a"
	.align	2
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_41_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_41_llvm_4213846149566464127, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_41_llvm_4213846149566464127:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_39_llvm_4213846149566464127,"a"
	.align	2
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_39_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_39_llvm_4213846149566464127, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_39_llvm_4213846149566464127:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127,"a"
	.align	2
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_38_llvm_4213846149566464127:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_37_llvm_4213846149566464127,"a"
	.align	2
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_37_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_37_llvm_4213846149566464127, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_37_llvm_4213846149566464127:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_35_llvm_4213846149566464127,"a"
	.align	2
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_35_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_35_llvm_4213846149566464127, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_35_llvm_4213846149566464127:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127,"a"
	.align	2
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_34_llvm_4213846149566464127:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_33_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_33_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_33_llvm_4213846149566464127, 11
g_anon_1ef54c655e2ea6358adc13365ee752eb_33_llvm_4213846149566464127:
	.ascii	"Begin again"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_32_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_32_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_32_llvm_4213846149566464127, 20
g_anon_1ef54c655e2ea6358adc13365ee752eb_32_llvm_4213846149566464127:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_31_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_31_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_31_llvm_4213846149566464127, 41
g_anon_1ef54c655e2ea6358adc13365ee752eb_31_llvm_4213846149566464127:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_30_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_30_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_30_llvm_4213846149566464127, 39
g_anon_1ef54c655e2ea6358adc13365ee752eb_30_llvm_4213846149566464127:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_29_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_29_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_29_llvm_4213846149566464127, 45
g_anon_1ef54c655e2ea6358adc13365ee752eb_29_llvm_4213846149566464127:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_28_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_28_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_28_llvm_4213846149566464127, 48
g_anon_1ef54c655e2ea6358adc13365ee752eb_28_llvm_4213846149566464127:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_27_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_27_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_27_llvm_4213846149566464127, 38
g_anon_1ef54c655e2ea6358adc13365ee752eb_27_llvm_4213846149566464127:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_26_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_26_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_26_llvm_4213846149566464127, 47
g_anon_1ef54c655e2ea6358adc13365ee752eb_26_llvm_4213846149566464127:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_25_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_25_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_25_llvm_4213846149566464127, 48
g_anon_1ef54c655e2ea6358adc13365ee752eb_25_llvm_4213846149566464127:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_24_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_24_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_24_llvm_4213846149566464127, 45
g_anon_1ef54c655e2ea6358adc13365ee752eb_24_llvm_4213846149566464127:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_23_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_23_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_23_llvm_4213846149566464127, 43
g_anon_1ef54c655e2ea6358adc13365ee752eb_23_llvm_4213846149566464127:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_22_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_22_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_22_llvm_4213846149566464127, 15
g_anon_1ef54c655e2ea6358adc13365ee752eb_22_llvm_4213846149566464127:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_21_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_21_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_21_llvm_4213846149566464127, 9
g_anon_1ef54c655e2ea6358adc13365ee752eb_21_llvm_4213846149566464127:
	.ascii	"No, go on"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_20_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_20_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_20_llvm_4213846149566464127, 39
g_anon_1ef54c655e2ea6358adc13365ee752eb_20_llvm_4213846149566464127:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_19_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_19_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_19_llvm_4213846149566464127, 8
g_anon_1ef54c655e2ea6358adc13365ee752eb_19_llvm_4213846149566464127:
	.ascii	"Sound on"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_18_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_18_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_18_llvm_4213846149566464127, 9
g_anon_1ef54c655e2ea6358adc13365ee752eb_18_llvm_4213846149566464127:
	.ascii	"Sound off"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_17_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_17_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_17_llvm_4213846149566464127, 4
g_anon_1ef54c655e2ea6358adc13365ee752eb_17_llvm_4213846149566464127:
	.ascii	"Load"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_16_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_16_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_16_llvm_4213846149566464127, 4
g_anon_1ef54c655e2ea6358adc13365ee752eb_16_llvm_4213846149566464127:
	.ascii	"Save"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_15_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_15_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_15_llvm_4213846149566464127, 16
g_anon_1ef54c655e2ea6358adc13365ee752eb_15_llvm_4213846149566464127:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_14_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_14_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_14_llvm_4213846149566464127, 15
g_anon_1ef54c655e2ea6358adc13365ee752eb_14_llvm_4213846149566464127:
	.ascii	"About this game"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127, 11
g_anon_1ef54c655e2ea6358adc13365ee752eb_13_llvm_4213846149566464127:
	.ascii	"How to play"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_12_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_12_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_12_llvm_4213846149566464127, 10
g_anon_1ef54c655e2ea6358adc13365ee752eb_12_llvm_4213846149566464127:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_11_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_11_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_11_llvm_4213846149566464127, 20
g_anon_1ef54c655e2ea6358adc13365ee752eb_11_llvm_4213846149566464127:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_10_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_10_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_10_llvm_4213846149566464127, 5
g_anon_1ef54c655e2ea6358adc13365ee752eb_10_llvm_4213846149566464127:
	.ascii	"Begin"
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_9_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_9_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_9_llvm_4213846149566464127, 37
g_anon_1ef54c655e2ea6358adc13365ee752eb_9_llvm_4213846149566464127:
	.ascii	"and the keeper says it is not broken."
	.section	.rodata.g_anon_1ef54c655e2ea6358adc13365ee752eb_8_llvm_4213846149566464127,"a"
	.type	g_anon_1ef54c655e2ea6358adc13365ee752eb_8_llvm_4213846149566464127, @object
	.size	g_anon_1ef54c655e2ea6358adc13365ee752eb_8_llvm_4213846149566464127, 29
g_anon_1ef54c655e2ea6358adc13365ee752eb_8_llvm_4213846149566464127:
	.ascii	"The lighthouse has gone dark,"
	.section	.rodata.g__RNvNtCs9lI9VqnuHls_8ami_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCs9lI9VqnuHls_8ami_game5check5RIGHT, @object
	.size	g__RNvNtCs9lI9VqnuHls_8ami_game5check5RIGHT, 784
g__RNvNtCs9lI9VqnuHls_8ami_game5check5RIGHT:
	.zero	2
	.string	" !ff&k\314\315\314\3353# 2"
	.string	"\201\254\001\200"
	.string	"v>\346fT\343\346f\tjfgD\360\374\224\264\276"
	.string	""
	.string	"\020p"
	.string	""
	.string	" \364\207Y\231\221\314\314\334\340\252\244Jv\252\242\326\355U]\263T\250\216i+\256\331\tUUU\333E@\013\r\262\200\005\377-\252\245\310\272EB\\4\325U\333D\2531\034.\222\252\252\355*\252$\327"
	.string	"\002\036'"
	.string	"\006\206\367"
	.string	"\023S\271\001\n\242\001\bU$\001"
	.string	"\001\n\342"
	.string	"\003\337\376\200\001_o"
	.string	"\001\227\034"
	.string	"R\223\t\200\001\n\322\373\"\025\250\241\177\377z\177\376\365\240U]W\216\321i\244\357\233\200'Et\244\275so\310X\3750>\246b\300\211;_\220\005Sk\367Z\373Il\344gY\024\253)~\377\027\347\244\216\364\325\224\210T\327N\252\267avw\001\275\004\351\366\307'\327\333\210\220%\353%\\\305W\255|\230\300\203P \323NV_\312@\035\355P!\316*\224I\353\272\202\021s \211G\371\356\260\r\027\023\310\364i)\201\332\025\267\326^\221\215\372\226\214\324t\270y\2177\r\263\364\t\257\003jKU\367\325M\275\354\243\030\2575\335\214\013\215\272\210\305\246x\b\035i\003w\364 "
	.string	"\016\357Dt^^\221\232\367\303\341\027t\356\005@\342d\025\b\350A\022"
	.string	"H\272\275\200\221}\335~\277\177|\007\324/[\200\260\3129\201Fi>;\200w\207\377O\0135"
	.string	"O\356V\350\033\313\32123%\2109wB\t\377\370l+\b\255$H\3768\217\364\177\346H\275\003\322\022%HP\215U~\027\310\356\202\016\356\n.\3770|\201\330\t\273"
	.string	"\016\360\220\350\336\341S78\274\310i\351\376\211{\311\204-\210M\326K\277\344\365\207\2002VW\377\274\256\303\346dU\263\241\341\247q\274\037\317\202\345\1774:\376,\207\342\232}\265w\227\345\273\037\020t\237\214\217\032\237\317b\0139\177\344\265\t\215\013\373\2209\252\362\002\206\311\207pMnm\266\006%/\231D\237E\221Q.\r\324\232\203.\177\\\377\360\376\324\177\340\352\361\325-\006*\021x\376\020\246\374da;Z\016\276vN\305?\341\350\342@>\021\257\245\247O\265a@G\272:\201/\374jG\003\001\017\177\330~\216"
	.string	"\016\377\326\200\""
	.string	"\n~u\320(\325*\036\246;\005\264\007U)"
	.string	"\0164P\276\270\341\370\360\376:2\346\240\362\200wp\177\267C\206\177~\213b\336\003\006\211\377\327\177\337\377n\003\333\376\324\341\320\251\023\302k\256m\215\354\244t\017\230\221\263\202S\025\367a\304\274WL\001x\207\341e\356\232\346i\300\210\327\317p\036\263\237\362\377\377\235"
	.string	"H\354"
	.string	"\377\337\377\330"
	.string	"A\027\007UT!4iR{\223\2328\367\232\021\366\026\227\025A\223\304:0\036\356\207\300\1779-\307\306\316"
	.ascii	"\230v\261\377Wq\305b@\017\332\377\247\305\352"
	.section	.rodata.g__RNvNtCs9lI9VqnuHls_8ami_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCs9lI9VqnuHls_8ami_game5check5ASKED, @object
	.size	g__RNvNtCs9lI9VqnuHls_8ami_game5check5ASKED, 56
g__RNvNtCs9lI9VqnuHls_8ami_game5check5ASKED:
	.zero	7
	.string	"\001"
	.zero	2
	.string	"\003"
	.zero	2
	.string	"\007"
	.zero	2
	.string	"\n"
	.zero	2
	.string	"\377"
	.string	""
	.string	"\200"
	.zero	2
	.string	"\377\377"
	.string	"\001"
	.zero	2
	.string	"\017BC\177\377\377\377\200"
	.zero	2
	.ascii	"\377\377\377\366\377\377\377\377"
	.section	.bss.g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127,"aw",@nobits
	.align	2
	.type	g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127, @object
	.size	g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127, 256
g__RNvNtCs9lI9VqnuHls_8ami_game4told4TOLD_llvm_4213846149566464127:
	.zero	256
	.section	.data.g__RNvNtCs9lI9VqnuHls_8ami_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCs9lI9VqnuHls_8ami_game4play4GAME, @object
	.size	g__RNvNtCs9lI9VqnuHls_8ami_game4play4GAME, 2344
g__RNvNtCs9lI9VqnuHls_8ami_game4play4GAME:
	.zero	10
	.string	"\377\377\377\377\377"
	.string	""
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	3
	.string	"\002"
	.zero	56
	.string	"\002"
	.zero	9
	.string	"\377"
	.zero	300
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	108
	.string	"\377"
	.zero	322
	.zero	215
	.string	"\001"
	.zero	28
	.string	"\377\377\377"
	.zero	2
	.string	"\377"
	.zero	7
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.string	"\007"
	.zero	3
	.string	"\001"
	.zero	6
	.string	"\001"
	.zero	7
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_51,"a"
	.align	2
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_51, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_51, 32
g_anon_9b40528489e330c6f08ccad11f1a3776_51:
	.long	g_anon_9b40528489e330c6f08ccad11f1a3776_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_9b40528489e330c6f08ccad11f1a3776_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_9b40528489e330c6f08ccad11f1a3776_49
	.zero	3
	.ascii	"!"
	.long	g_anon_9b40528489e330c6f08ccad11f1a3776_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_50,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_50, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_50, 23
g_anon_9b40528489e330c6f08ccad11f1a3776_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_49,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_49, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_49, 33
g_anon_9b40528489e330c6f08ccad11f1a3776_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_48,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_48, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_48, 22
g_anon_9b40528489e330c6f08ccad11f1a3776_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_47,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_47, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_47, 30
g_anon_9b40528489e330c6f08ccad11f1a3776_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_39,"a"
	.align	2
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_39, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_39, 16
g_anon_9b40528489e330c6f08ccad11f1a3776_39:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_37,"a"
	.align	2
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_37, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_37, 16
g_anon_9b40528489e330c6f08ccad11f1a3776_37:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_36,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_36, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_36, 7
g_anon_9b40528489e330c6f08ccad11f1a3776_36:
	.ascii	"The End"
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_35,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_35, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_35, 22
g_anon_9b40528489e330c6f08ccad11f1a3776_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_34,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_34, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_34, 12
g_anon_9b40528489e330c6f08ccad11f1a3776_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_33,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_33, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_33, 14
g_anon_9b40528489e330c6f08ccad11f1a3776_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_32,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_32, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_32, 4
g_anon_9b40528489e330c6f08ccad11f1a3776_32:
	.ascii	" of "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_31,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_31, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_31, 17
g_anon_9b40528489e330c6f08ccad11f1a3776_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_30,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_30, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_30, 12
g_anon_9b40528489e330c6f08ccad11f1a3776_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_29,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_29, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_29, 25
g_anon_9b40528489e330c6f08ccad11f1a3776_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_28,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_28, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_28, 38
g_anon_9b40528489e330c6f08ccad11f1a3776_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_27,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_27, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_27, 14
g_anon_9b40528489e330c6f08ccad11f1a3776_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_26,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_26, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_26, 9
g_anon_9b40528489e330c6f08ccad11f1a3776_26:
	.ascii	" free of "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_25,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_25, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_25, 13
g_anon_9b40528489e330c6f08ccad11f1a3776_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_24,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_24, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_24, 5
g_anon_9b40528489e330c6f08ccad11f1a3776_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_22,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_22, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_22, 19
g_anon_9b40528489e330c6f08ccad11f1a3776_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_21,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_21, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_21, 18
g_anon_9b40528489e330c6f08ccad11f1a3776_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_20,"a"
	.align	2
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_20, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_20, 16
g_anon_9b40528489e330c6f08ccad11f1a3776_20:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_19,"a"
	.align	2
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_19, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_19, 16
g_anon_9b40528489e330c6f08ccad11f1a3776_19:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_18,"a"
	.align	2
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_18, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_18, 54
g_anon_9b40528489e330c6f08ccad11f1a3776_18:
	.string	"\004"
	.zero	52
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_17,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_17, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_17, 35
g_anon_9b40528489e330c6f08ccad11f1a3776_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_16,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_16, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_16, 46
g_anon_9b40528489e330c6f08ccad11f1a3776_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_15,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_15, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_15, 16
g_anon_9b40528489e330c6f08ccad11f1a3776_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_14,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_14, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_14, 12
g_anon_9b40528489e330c6f08ccad11f1a3776_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_11,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_11, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_11, 18
g_anon_9b40528489e330c6f08ccad11f1a3776_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_10,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_10, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_10, 11
g_anon_9b40528489e330c6f08ccad11f1a3776_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_9,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_9, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_9, 6
g_anon_9b40528489e330c6f08ccad11f1a3776_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_8,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_8, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_8, 7
g_anon_9b40528489e330c6f08ccad11f1a3776_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_6,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_6, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_6, 23
g_anon_9b40528489e330c6f08ccad11f1a3776_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_9b40528489e330c6f08ccad11f1a3776_5,"a"
	.type	g_anon_9b40528489e330c6f08ccad11f1a3776_5, @object
	.size	g_anon_9b40528489e330c6f08ccad11f1a3776_5, 12
g_anon_9b40528489e330c6f08ccad11f1a3776_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCs9lI9VqnuHls_8ami_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCs9lI9VqnuHls_8ami_game4play4ROWS, @object
	.size	g__RNvNtCs9lI9VqnuHls_8ami_game4play4ROWS, 2252
g__RNvNtCs9lI9VqnuHls_8ami_game4play4ROWS:
	.zero	2252
	.globl	__umoddi3
	.globl	__udivdi3
