| Made by make.py from sources with this stamp: 2eae59c23b9f42c3e6bbff41c8bbe2cb785a0ad3946ad7f7c6348aecc4b9e989
	.text
	.section	.text.f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press, @function
f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l 16(%sp),%a0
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
	move.b (%a2),6(%sp)
	lsl.l #2,%d1
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES,%d1
	move.l %d1,%a2
	move.l (%a2),%d1
	addq.b #1,%d0
	and.b #15,%d0
	move.b %d0,(%a1)
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	move.l %d0,%a1
	cmp.b #1,6(%sp)
	jeq .L6
	cmp.b #2,6(%sp)
	jeq .L7
	move.b %d1,11(%sp)
	moveq #2,%d0
.L5:
	lsl.w #8,%d0
	move.b 11(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
.L4:
.L1:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L6:
	clr.b %d0
	lsl.w #8,%d0
	move.b 11(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
	jra .L1
.L10:
	st (%a0)
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L7:
	moveq #1,%d0
	lsl.w #8,%d0
	move.b 11(%sp),%d0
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
	moveq #3,%d0
.L15:
	lsl.w #8,%d0
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
.L24:
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
.L14:
	move.l 28(%sp),%a0
	move.b (%a0),%d0
	move.b 1(%a0),15(%sp)
	lsl.w #8,%d0
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
	jra .L24
.L18:
	clr.b %d0
	move.b #29,15(%sp)
	lsl.w #8,%d0
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
	jra .L24
.L17:
	moveq #1,%d0
	move.b #28,15(%sp)
	lsl.w #8,%d0
	move.b 15(%sp),%d0
	move.w %d0,28(%a5)
	jra .L24
.L19:
	st %d0
	lsl.w #8,%d0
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
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L36:
	move.w 18(%sp),%a1
	sub.w 26(%sp),%a1
	move.w 22(%sp),%a0
	sub.w 30(%sp),%a0
	move.l %a0,%d2
	lea __mulsi3,%a2
	move.l %a1,-(%sp)
	move.l %a1,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,8(%sp)
	move.l %d2,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l 8(%sp),%d1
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
	moveq #0,%d0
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
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far, .-f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	.section	.text.f__RNvNtCs1svuU70v26n_9ami_rules4walk4near,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1svuU70v26n_9ami_rules4walk4near, @function
f__RNvNtCs1svuU70v26n_9ami_rules4walk4near:
	lea (-24,%sp),%sp
	movem.l #56,-(%sp)
	move.w 46(%sp),%d1
	move.w 54(%sp),%a1
	move.w 62(%sp),12(%sp)
.L49:
	move.w 58(%sp),%a2
	move.w 50(%sp),%a3
	move.w 42(%sp),%a0
	move.l %a2,%d0
	cmp.l %a2,%a3
	jge .L51
	move.l %a3,%d0
.L51:
	subq.l #3,%d0
	cmp.l %d0,%a0
	jlt .L62
	move.l %a2,%d0
	cmp.l %a2,%a3
	jgt .L65
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L62
.L71:
	move.w 12(%sp),%a4
	move.l %a4,12(%sp)
	move.w %a1,%a1
	move.l %a1,16(%sp)
	move.w %d1,%a4
	move.l %a4,20(%sp)
	move.l 12(%sp),%d0
	cmp.l %d0,%a1
	jlt .L66
.L53:
	subq.l #3,%d0
	cmp.l 20(%sp),%d0
	jgt .L62
	move.l 12(%sp),%d0
	cmp.l 16(%sp),%d0
	jlt .L67
	addq.l #3,%d0
	cmp.l 20(%sp),%d0
	jlt .L62
.L72:
	move.l %a2,%d0
	sub.l %a3,%d0
	move.l %d0,28(%sp)
	move.l 12(%sp),%a4
	sub.l 16(%sp),%a4
	move.l %a4,24(%sp)
	move.l %a4,-(%sp)
	sub.l %a3,%a0
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,32(%sp)
	move.l 28(%sp),-(%sp)
	move.l 20(%sp),%d0
	sub.l 24(%sp),%d0
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l 32(%sp),%d0
	jmi .L68
	tst.l 28(%sp)
	jlt .L69
.L56:
	tst.l 24(%sp)
	jlt .L70
.L57:
	move.l 28(%sp),%d1
	cmp.l 24(%sp),%d1
	jcc .L58
	move.l 24(%sp),%d1
.L58:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%d1
	cmp.l %d0,%d1
	sge %d0
	neg.b %d0
	movem.l (%sp)+,#7168
	lea (24,%sp),%sp
	rts
.L62:
	clr.b %d0
.L50:
	movem.l (%sp)+,#7168
	lea (24,%sp),%sp
	rts
.L65:
	move.l %a3,%d0
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L62
	jra .L71
.L66:
	move.l %a1,%d0
	jra .L53
.L67:
	move.l 16(%sp),%d0
	addq.l #3,%d0
	cmp.l 20(%sp),%d0
	jlt .L62
	jra .L72
.L70:
	move.l 16(%sp),%a4
	sub.l 12(%sp),%a4
	move.l %a4,24(%sp)
	jra .L57
.L69:
	sub.l %a2,%a3
	move.l %a3,28(%sp)
	tst.l 24(%sp)
	jge .L57
	jra .L70
.L68:
	neg.l %d0
	tst.l 28(%sp)
	jge .L56
	jra .L69
	.size	f__RNvNtCs1svuU70v26n_9ami_rules4walk4near, .-f__RNvNtCs1svuU70v26n_9ami_rules4walk4near
	.section	.text.f__RNvNtCs1svuU70v26n_9ami_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1svuU70v26n_9ami_rules4walk5along, @function
f__RNvNtCs1svuU70v26n_9ami_rules4walk5along:
	subq.l #4,%sp
	movem.l #14392,-(%sp)
	move.w 34(%sp),24(%sp)
	move.w 38(%sp),26(%sp)
.L74:
	move.w 42(%sp),%a4
	move.w 50(%sp),%a0
	move.l %a0,%d4
	sub.l %a4,%d4
	move.w 46(%sp),%a3
	move.w 54(%sp),%a0
	move.l %a0,%d3
	sub.l %a3,%d3
	lea __mulsi3,%a2
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,%d2
	move.l %d4,-(%sp)
	move.l %d4,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	add.l %d0,%d2
	jmi .L75
	move.w 24(%sp),%a0
	move.l %d4,-(%sp)
	sub.l %a4,%a0
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,%d4
	move.w 26(%sp),%a0
	move.l %d3,-(%sp)
	sub.l %a3,%a0
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	add.l %d4,%d0
	jmi .L92
	move.l %d2,%d1
	cmp.l %d2,%d0
	jcs .L93
.L76:
	cmp.l #65535,%d2
	jhi .L79
.L80:
	tst.l %d2
	jne .L82
.L81:
	move.l %d2,%d0
	movem.l (%sp)+,#7196
	addq.l #4,%sp
	rts
.L79:
	lsr.l #1,%d1
	move.l %d2,%d0
	lsr.l #1,%d2
	cmp.l #131071,%d0
	jhi .L79
.L82:
	moveq #14,%d0
	lsl.l %d0,%d1
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d2
	move.l %d2,%d0
	movem.l (%sp)+,#7196
	addq.l #4,%sp
	rts
.L93:
	move.l %d0,%d1
	jra .L76
.L92:
	moveq #0,%d1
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
	cmp.w #0,%a5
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
	st %d1
.L97:
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
.L102:
	move.b %d1,(%a2)
	move.b %d0,1(%a2)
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
	moveq #3,%d1
	st %d0
	move.b %d1,(%a2)
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L111:
	clr.b %d1
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	jra .L102
.L107:
	st %d1
	st %d0
	move.b %d1,(%a2)
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L105:
	clr.b %d1
.L101:
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
.L112:
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	jra .L102
.L104:
	moveq #1,%d1
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	jra .L112
.L106:
	moveq #3,%d1
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	jra .L112
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	.section	.text.f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait, @function
f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait:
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
	.size	f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait, .-f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	.section	.text.unlikely.f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero:
.L124:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_13_llvm_112534956897851664
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw, @function
f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw:
	lea (-36,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 82(%sp),%d6
	move.w 86(%sp),%d7
.L126:
	move.l 76(%sp),%a2
	move.l 8(%a2),%d4
	move.w %d6,%d0
	asr.w #4,%d0
	and.w #15,%d6
	move.w %d0,%d5
	add.w %d4,%d5
	cmp.w #-1,%d0
	jlt .L142
	clr.w 46(%sp)
	move.w #-1,%a1
.L127:
	move.l 72(%sp),%a0
	move.l 16(%a0),%d2
	tst.w %d6
	sne %d3
	ext.w %d3
	move.w %d3,34(%sp)
	move.w %d2,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d2,%d1
	asr.w #1,%d1
	move.w %d5,%a0
	sub.w 34(%sp),%a0
	cmp.w %a0,%d1
	jge .L128
	move.w %d1,%a0
.L128:
	subq.w #1,%d0
	move.w %d0,%d3
	sub.w %a1,%d3
	cmp.w %a0,%d3
	jge .L125
	move.w %d7,%d1
	neg.w %d1
	move.w %d1,38(%sp)
	jmi .L143
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jlt .L144
.L131:
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L125
.L145:
	moveq #12,%d1
	lsl.w %d1,%d6
	cmp.w %a0,%d5
	jge .L136
	move.l #-65536,60(%sp)
.L133:
	sub.w %d0,%a0
	move.w %a0,%d0
	add.w %a1,%d0
	move.w %d0,54(%sp)
	move.l 72(%sp),%a0
	move.l (%a0),64(%sp)
	move.l 12(%a0),34(%sp)
	move.l %d4,%d7
	add.l %d4,%d7
	move.w %d0,%d5
	add.l %d5,%d5
	move.l 34(%sp),-(%sp)
	move.l %d2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,56(%sp)
	sub.l %d5,%d0
	move.l %d0,48(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w %d6,%d0
	or.w #4042,%d0
	move.w %d0,14676032
	move.w %d6,14676034
	move.l 60(%sp),14676036
	move.l %d7,%d0
	sub.l %d5,%d0
	move.w %d0,14676068
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	sub.l %d5,%d0
	move.w %d0,14676066
	move.w 50(%sp),14676064
	move.w 50(%sp),14676070
	tst.l 34(%sp)
	jeq .L125
	move.w 46(%sp),%d4
	add.w %d4,%d4
	and.l #65535,%d4
	move.l %d7,-(%sp)
	move.w 42(%sp),%a2
	move.l %a2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	move.l 76(%sp),%a3
	add.l 4(%a3),%d1
	add.l %d4,%d1
	move.l %d1,38(%sp)
	move.w 42(%sp),%d1
	sub.w 44(%sp),%d1
	lsl.w #6,%d1
	move.w 54(%sp),%d6
	or.w %d1,%d6
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l (%a3),%d1
	add.l %d1,%d4
	move.l 56(%sp),-(%sp)
	move.w 48(%sp),%a0
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l 64(%sp),%d0
	ext.l %d3
	add.l %d3,%d3
	add.l %d0,%d3
	moveq #0,%d5
.L134:
	addq.l #1,%d5
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l %d3,14676040
	move.l %d4,14676044
	move.l 38(%sp),14676048
	move.l %d3,14676052
	move.w %d6,14676056
	add.l %d7,%d4
	add.l %d2,%d3
	cmp.l 34(%sp),%d5
	jne .L134
.L125:
	movem.l (%sp)+,#3324
	lea (36,%sp),%sp
	rts
.L144:
	move.w %d1,42(%sp)
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L125
	jra .L145
.L143:
	clr.w 38(%sp)
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jge .L131
	jra .L144
.L142:
	move.w %d0,%d3
	not.w %d3
	move.w %d3,46(%sp)
	move.w %d0,%a1
	jra .L127
.L136:
	moveq #-1,%d1
	move.l %d1,60(%sp)
	jra .L133
	.size	f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw, .-f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw
	.section	.text.f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip, @function
f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip:
	lea (-36,%sp),%sp
	movem.l #16160,-(%sp)
	move.w 90(%sp),%d2
	move.w 94(%sp),%d7
	move.b 99(%sp),29(%sp)
.L147:
	move.w %d2,%d4
	asr.w #4,%d4
	and.w #15,%d2
	move.w %d4,%d6
	add.w 82(%sp),%d6
	cmp.w #-1,%d4
	jlt .L165
	clr.w 42(%sp)
	move.w #-1,%a1
.L148:
	move.l 68(%sp),%a0
	move.l 16(%a0),%d3
	tst.w %d2
	sne %d0
	ext.w %d0
	move.w %d0,%a0
	move.w %d3,%d0
	moveq #15,%d1
	lsr.w %d1,%d0
	add.w %d3,%d0
	asr.w #1,%d0
	move.w %d6,%d1
	sub.w %a0,%d1
	cmp.w %d1,%d0
	jge .L149
	move.w %d0,%d1
.L149:
	move.w %d4,%d0
	subq.w #1,%d0
	move.w %d0,%d4
	sub.w %a1,%d4
	cmp.w %d1,%d4
	jge .L146
	move.w %d7,%d5
	neg.w %d5
	move.w %d5,34(%sp)
	jmi .L166
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jgt .L167
.L152:
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L146
.L168:
	cmp.w %d1,%d6
	jge .L158
	move.l #-65536,56(%sp)
.L154:
	sub.w %d0,%d1
	add.w %a1,%d1
	move.w %d1,50(%sp)
	move.l 68(%sp),%a0
	move.l (%a0),60(%sp)
	move.l 12(%a0),30(%sp)
	move.l 30(%sp),-(%sp)
	move.l %d3,-(%sp)
	lea __mulsi3,%a2
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,52(%sp)
	move.w 50(%sp),%d6
	add.l %d6,%d6
	sub.l %d6,%d0
	move.l %d0,44(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.l 56(%sp),14676036
	move.l 76(%sp),%d0
	sub.l %d6,%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	tst.l 30(%sp)
	jeq .L146
	move.l 76(%sp),-(%sp)
	move.w 38(%sp),%a0
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	add.l 72(%sp),%d0
	move.w 42(%sp),%d1
	add.w %d1,%d1
	and.l #65535,%d1
	add.l %d1,%d0
	move.l %d0,34(%sp)
	moveq #12,%d0
	lsl.w %d0,%d2
	or.w #2816,%d2
	move.w %d2,38(%sp)
	move.l 52(%sp),-(%sp)
	move.w %d7,%a0
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	add.l 60(%sp),%d0
	ext.l %d4
	add.l %d4,%d4
	add.l %d0,%d4
	move.w 40(%sp),%d0
	sub.w %d7,%d0
	move.w %d0,%d7
	lsl.w #6,%d7
	or.w 50(%sp),%d7
	moveq #0,%d6
	move.w %d7,%d5
	move.b 29(%sp),%d7
.L155:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L159
	moveq #10,%d0
	or.w 38(%sp),%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l 34(%sp),14676048
	move.l %d4,14676052
	move.w %d5,14676056
	add.l %d3,%d4
	addq.l #1,%d6
	cmp.l 30(%sp),%d6
	jne .L155
.L146:
	movem.l (%sp)+,#1276
	lea (36,%sp),%sp
	rts
.L167:
	move.w %a0,40(%sp)
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L146
	jra .L168
.L166:
	clr.w 34(%sp)
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jle .L152
	jra .L167
.L165:
	move.w %d4,%d5
	not.w %d5
	move.w %d5,42(%sp)
	move.w %d4,%a1
	jra .L148
.L158:
	moveq #-1,%d5
	move.l %d5,56(%sp)
	jra .L154
.L159:
	move.w #250,%d0
	or.w 38(%sp),%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l 34(%sp),14676048
	move.l %d4,14676052
	move.w %d5,14676056
	add.l %d3,%d4
	addq.l #1,%d6
	cmp.l 30(%sp),%d6
	jne .L155
	jra .L146
	.size	f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip, .-f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	.section	.text.f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L170:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L205
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L172
	clr.l 12(%a2)
	move.l %d1,%d0
	moveq #0,%d2
.L172:
	move.l (%a2),%a0
	cmp.l 20(%a0),%d0
	jls .L173
	cmp.l 24(%a0),%d2
	jcc .L173
	clr.l 16(%a0)
.L173:
	cmp.l 56(%a0),%d0
	jls .L174
	cmp.l 60(%a0),%d2
	jcc .L174
	clr.l 52(%a0)
.L174:
	cmp.l 92(%a0),%d0
	jls .L175
	cmp.l 96(%a0),%d2
	jcc .L175
	clr.l 88(%a0)
.L175:
	cmp.l 128(%a0),%d0
	jls .L176
	cmp.l 132(%a0),%d2
	jcc .L176
	clr.l 124(%a0)
.L176:
	cmp.l 164(%a0),%d0
	jls .L177
	cmp.l 168(%a0),%d2
	jcc .L177
	clr.l 160(%a0)
.L177:
	cmp.l 200(%a0),%d0
	jls .L178
	cmp.l 204(%a0),%d2
	jcc .L178
	clr.l 196(%a0)
.L178:
	cmp.l 236(%a0),%d0
	jls .L179
	cmp.l 240(%a0),%d2
	jcc .L179
	clr.l 232(%a0)
.L179:
	cmp.l 272(%a0),%d0
	jls .L180
	cmp.l 276(%a0),%d2
	jcc .L180
	clr.l 268(%a0)
.L180:
	cmp.l 308(%a0),%d0
	jls .L181
	cmp.l 312(%a0),%d2
	jcc .L181
	clr.l 304(%a0)
.L181:
	cmp.l 344(%a0),%d0
	jls .L182
	cmp.l 348(%a0),%d2
	jcc .L182
	clr.l 340(%a0)
.L182:
	cmp.l 380(%a0),%d0
	jls .L183
	cmp.l 384(%a0),%d2
	jcc .L183
	clr.l 376(%a0)
.L183:
	cmp.l 416(%a0),%d0
	jls .L184
	cmp.l 420(%a0),%d2
	jcc .L184
	clr.l 412(%a0)
.L184:
	cmp.l 452(%a0),%d0
	jls .L185
	cmp.l 456(%a0),%d2
	jcc .L185
	clr.l 448(%a0)
.L185:
	cmp.l 488(%a0),%d0
	jls .L186
	cmp.l 492(%a0),%d2
	jcc .L186
	clr.l 484(%a0)
.L186:
	cmp.l 524(%a0),%d0
	jls .L187
	cmp.l 528(%a0),%d2
	jcc .L187
	clr.l 520(%a0)
.L187:
	cmp.l 560(%a0),%d0
	jls .L188
	cmp.l 564(%a0),%d2
	jcc .L188
	clr.l 556(%a0)
.L188:
	cmp.l 596(%a0),%d0
	jls .L189
	cmp.l 600(%a0),%d2
	jcc .L189
	clr.l 592(%a0)
.L189:
	cmp.l 632(%a0),%d0
	jls .L190
	cmp.l 636(%a0),%d2
	jcc .L190
	clr.l 628(%a0)
.L190:
	cmp.l 668(%a0),%d0
	jls .L191
	cmp.l 672(%a0),%d2
	jcc .L191
	clr.l 664(%a0)
.L191:
	cmp.l 704(%a0),%d0
	jls .L192
	cmp.l 708(%a0),%d2
	jcc .L192
	clr.l 700(%a0)
.L192:
	cmp.l 740(%a0),%d0
	jls .L193
	cmp.l 744(%a0),%d2
	jcc .L193
	clr.l 736(%a0)
.L193:
	cmp.l 776(%a0),%d0
	jls .L194
	cmp.l 780(%a0),%d2
	jcc .L194
	clr.l 772(%a0)
.L194:
	cmp.l 812(%a0),%d0
	jls .L195
	cmp.l 816(%a0),%d2
	jcc .L195
	clr.l 808(%a0)
.L195:
	cmp.l 848(%a0),%d0
	jls .L196
	cmp.l 852(%a0),%d2
	jcc .L196
	clr.l 844(%a0)
.L196:
	cmp.l 884(%a0),%d0
	jls .L197
	cmp.l 888(%a0),%d2
	jcc .L197
	clr.l 880(%a0)
.L197:
	cmp.l 920(%a0),%d0
	jls .L198
	cmp.l 924(%a0),%d2
	jcc .L198
	clr.l 916(%a0)
.L198:
	cmp.l 956(%a0),%d0
	jls .L199
	cmp.l 960(%a0),%d2
	jcc .L199
	clr.l 952(%a0)
.L199:
	cmp.l 992(%a0),%d0
	jls .L200
	cmp.l 996(%a0),%d2
	jcc .L200
	clr.l 988(%a0)
.L200:
	cmp.l 1028(%a0),%d0
	jls .L201
	cmp.l 1032(%a0),%d2
	jcc .L201
	clr.l 1024(%a0)
.L201:
	cmp.l 1064(%a0),%d0
	jls .L202
	cmp.l 1068(%a0),%d2
	jcc .L202
	clr.l 1060(%a0)
.L202:
	cmp.l 1100(%a0),%d0
	jls .L203
	cmp.l 1104(%a0),%d2
	jcc .L203
	clr.l 1096(%a0)
.L203:
	cmp.l 1136(%a0),%d0
	jls .L204
	cmp.l 1140(%a0),%d2
	jcc .L204
	clr.l 1132(%a0)
.L204:
	move.l 16(%a2),%d1
	addq.l #1,%d1
	and.l #31,%d1
	move.l %d1,16(%a2)
	muls.w #36,%d1
	move.l %d2,20(%a0,%d1.l)
	move.l %d0,24(%a0,%d1.l)
	move.l %d0,12(%a2)
	addq.l #1,24(%a2)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L171:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L205:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place
	.section	.text.f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow, @function
f__RNvNtCs6XUskwsJvyj_9ami_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d2
.L209:
	move.w %d2,%d3
	lsl.w #8,%d3
	move.b 31(%sp),%d3
	moveq #4,%d1
	move.l %d1,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w %d3,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202
	tst.b %d2
	jne .L210
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38
.L210:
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
.L214:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L215
	cmp.l %d2,%d1
	jcc .L217
	move.b (%a1,%d1.l),%d0
.L219:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L220:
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
.L215:
	cmp.l %d2,%d1
	jcs .L218
.L217:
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
.L218:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L220
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L224:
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
	jne .L225
.L226:
	cmp.l %a5,%d0
	jcc .L242
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L233
.L231:
	move.b %d1,14(%a0)
	move.l %d0,10(%a0)
	clr.w %d0
	move.b 26(%sp),%d0
	lsl.w #8,%d0
	move.b 27(%sp),%d0
	move.w %d0,(%a1)
	movem.l (%sp)+,#11276
	addq.l #8,%sp
	rts
.L243:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L231
.L232:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L225:
	cmp.l %a5,%d0
	jcc .L243
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L232
	move.b %d1,14(%a0)
	move.l %d0,10(%a0)
	clr.w %d0
	move.b 26(%sp),%d0
	lsl.w #8,%d0
	move.b 27(%sp),%d0
	move.w %d0,(%a1)
	movem.l (%sp)+,#11276
	addq.l #8,%sp
	rts
.L242:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L231
.L233:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L226
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L245:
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
	jne .L246
.L247:
	cmp.l %d1,%a0
	jcc .L262
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L247
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L263:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L255
	clr.b %d2
.L246:
	cmp.l %d1,%a0
	jcc .L263
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L246
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L262:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L255
	clr.b %d2
	jra .L247
.L255:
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
.L265:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L266
	cmp.l %d0,%d1
	jcc .L268
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L270:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L271:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L264
	clr.b (%a1)
	clr.b 14(%a0)
.L272:
.L264:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L266:
	cmp.l %d0,%d1
	jcs .L269
.L268:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L271
.L269:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L271
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner:
.L276:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCs7j3vM9u0MWZ_10ami_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCs7j3vM9u0MWZ_10ami_screen14vertical_blank, @function
f__RNvCs7j3vM9u0MWZ_10ami_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L278:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%a0
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%d1
	move.b g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_0_llvm_13529381690675716953,%d0
	move.b g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_1_llvm_13529381690675716953,%d2
	move.w %d2,%a1
	move.b g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953,%d2
	tst.b %d2
	jeq .L281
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
.L279:
	move.l g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer6SPRITE_0_llvm_13529381690675716953,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664,%d0
	tst.l %d0
	jeq .L277
	move.l %d0,14676096
	move.w #0,14676104
	moveq #0,%d0
	move.l %d0,g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664
.L280:
.L277:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L281:
	clr.w %d0
	clr.w %d2
	jra .L279
	.size	f__RNvCs7j3vM9u0MWZ_10ami_screen14vertical_blank, .-f__RNvCs7j3vM9u0MWZ_10ami_screen14vertical_blank
	.section	.text.f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen5clear,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen5clear, @function
f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen5clear:
	movem.l #14394,-(%sp)
	move.l 32(%sp),%a3
.L288:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a4
	move.l (%a4),%a6
	jsr -456(%a6)
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait,%a2
	jsr (%a2)
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l 28(%a3),%d4
	move.l 24(%a3),%d3
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L289
	move.l 12(%a3),%a6
	moveq #0,%d2
.L290:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a6,14676040
	move.l %a6,14676052
	move.w #4628,14676056
	add.l %d4,%a6
	cmp.l %d3,%d2
	jne .L290
.L289:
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
	.size	f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen5clear, .-f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen5clear
	.section	.text.f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen4icon,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen4icon, @function
f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen4icon:
	link.w %a5,#-24
	movem.l #15418,-(%sp)
	move.w 18(%a5),-20(%a5)
	move.w 22(%a5),-18(%a5)
.L298:
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait,%a2
	jsr (%a2)
	move.l 8(%a5),%a0
	move.l 32(%a0),-24(%a5)
	pea 400.w
	move.l 12(%a5),-(%sp)
	move.l -24(%a5),-(%sp)
	jsr memcpy
	move.l -24(%a5),%d2
	add.l #400,%d2
	move.l -24(%a5),-16(%a5)
	move.l %d2,-12(%a5)
	moveq #2,%d0
	move.l %d0,-8(%a5)
	moveq #20,%d1
	move.l %d1,-4(%a5)
	jsr (%a2)
	move.w #4094,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #16,14676068
	move.w #16,14676066
	move.l #14676064,%a0
	move.w #16,(%a0)
	move.w #0,14676070
	move.l -24(%a5),%a3
	addq.l #8,%a3
	move.l -24(%a5),%a4
	addq.l #4,%a4
	jsr (%a2)
	move.l #14676048,%a1
	move.l -24(%a5),(%a1)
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
	add.l -24(%a5),%a0
	move.l #14676048,%a1
	move.l %a0,(%a1)
	move.w #16,%a0
	add.l -24(%a5),%a0
	move.l #14676044,%a1
	move.l %a0,(%a1)
	move.l #14676064,%a0
	move.w #0,(%a0)
	move.l %d2,(%a6)
	move.l %d2,(%a4)
	move.w #1282,(%a3)
	move.w -18(%a5),-(%sp)
	clr.w -(%sp)
	move.w -20(%a5),-(%sp)
	clr.w -(%sp)
	pea -16(%a5)
	move.l 8(%a5),%a1
	pea 12(%a1)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw
	lea (28,%sp),%sp
	movem.l -56(%a5),#23612
	unlk %a5
	rts
	.size	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen4icon, .-f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen4icon
	.section	.text.f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem, @function
f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem:
	lea (-28,%sp),%sp
	movem.l #16176,-(%sp)
	move.l 64(%sp),%a2
	move.l 68(%sp),%d2
	move.l 72(%sp),%d3
	move.l 76(%sp),%d4
	move.l 80(%sp),%d5
.L301:
	move.l %d2,%d7
	moveq #0,%d6
	move.l %d7,40(%sp)
	move.l %d5,%a3
	move.l %d4,%a1
	sub.l %a0,%a0
	tst.l %d5
	jeq .L302
	cmp.w #0,%a0
	jne .L302
	cmp.w #0,%a1
	jne .L302
	move.l %d3,44(%sp)
	move.l %d6,%d0
	or.l %d7,%d0
	jne .L344
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,40(%sp)
	moveq #0,%d6
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,%d3
	moveq #0,%d2
.L305:
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L302:
	move.l %d6,%d1
	or.l %d7,%d1
	jeq .L324
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcs .L324
	cmp.w #0,%a0
	jne .L352
	cmp.w #0,%a1
	jeq .L325
.L352:
	lea __clzsi2,%a3
	move.l %a1,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.l %d0,%d6
	move.l 40(%sp),-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.l %d6,%d1
	sub.l %d0,%d1
	moveq #63,%d0
	and.l %d1,%d0
	move.w #-32,%a0
	add.l %d0,%a0
	cmp.w #0,%a0
	jlt .L307
.L351:
	move.l %d5,%d6
	move.l %a0,%d0
	lsl.l %d0,%d6
	moveq #0,%d7
	moveq #31,%d0
	and.l %d1,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	move.l %d1,%a0
	sub.l %a1,%a1
.L309:
	move.l %d2,%d0
	move.l %d3,%d1
	sub.l %d7,%d1
	subx.l %d6,%d0
	jmi .L312
	move.l %a1,%d2
	move.l %a0,%d3
	or.l %d3,%d2
	move.l %d2,%a1
	move.l %d4,%d2
	move.l %d5,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L345
	move.l %d0,%d2
	move.l %d1,%d3
.L312:
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %a0,%d0
	lsr.l #1,%d0
	move.l %d0,%a0
	jra .L309
.L344:
	cmp.l 40(%sp),%d5
	jls .L346
	move.l %d7,-(%sp)
	jsr __clzsi2
	move.l %d0,%d7
	move.l %d5,(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	cmp.l %d0,%d7
	jeq .L347
	move.w #32,%a0
	add.l %d0,%a0
	move.l %a0,%d6
	sub.l %d7,%d6
	moveq #31,%d0
	and.l %d6,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	move.l %d1,%a0
	move.w #-32,%a1
	add.l %d6,%a1
	cmp.w #0,%a1
	jlt .L318
	move.l %d5,%d0
	move.l %a1,%d6
	lsl.l %d6,%d0
	moveq #0,%d1
	clr.l 40(%sp)
.L320:
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	move.l %d6,%d4
	move.l %d7,%d5
	tst.l %d4
	jlt .L323
	move.l %a0,%d6
	or.l %d6,40(%sp)
	clr.l %d6
	moveq #-1,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L348
	move.l %d4,%d2
	move.l %d5,%d3
.L323:
	lsr.l #1,%d0
	roxr.l #1,%d1
	move.l %a0,%d7
	lsr.l #1,%d7
	move.l %d7,%a0
	jra .L320
.L324:
	moveq #0,%d6
	clr.l 40(%sp)
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L346:
	cmp.l 40(%sp),%d5
	jeq .L349
	move.l %d5,-(%sp)
	move.l %d7,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,48(%sp)
	move.l %d5,-(%sp)
	move.l %d7,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d6
	clr.l 40(%sp)
	cmp.l #65535,%d5
	jls .L316
	move.l 48(%sp),%d2
	move.l 44(%sp),%d3
	move.l %d4,%d0
	move.l %d5,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L305
	move.l %d5,%d1
	lsr.l #1,%d1
	clr.l 32(%sp)
	clr.l 36(%sp)
	move.l %d4,%d7
	moveq #31,%d0
	lsl.l %d0,%d7
	move.l %d7,32(%sp)
	add.l %d1,32(%sp)
	move.l %d5,%d1
	lsl.l %d0,%d1
	move.l %d1,36(%sp)
	move.l #-2147483648,%a0
	clr.l 40(%sp)
.L321:
	move.l %d2,%d4
	move.l %d3,%d5
	move.l 32(%sp),%d7
	sub.l 36(%sp),%d5
	subx.l %d7,%d4
	move.l %d4,52(%sp)
	move.l %d5,56(%sp)
	tst.l %d4
	jlt .L322
	move.l %a0,%d0
	or.l %d0,40(%sp)
	clr.l %d0
	moveq #-1,%d1
	sub.l %d1,%d5
	subx.l %d0,%d4
	jls .L350
	move.l 52(%sp),%d2
	move.l 56(%sp),%d3
.L322:
	move.l 32(%sp),%d4
	move.l 36(%sp),%d5
	lsr.l #1,%d4
	roxr.l #1,%d5
	move.l %d4,32(%sp)
	move.l %d5,36(%sp)
	move.l %a0,%d5
	lsr.l #1,%d5
	move.l %d5,%a0
	jra .L321
.L325:
	moveq #32,%d6
	lea __clzsi2,%a3
	move.l 40(%sp),-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.l %d6,%d1
	sub.l %d0,%d1
	moveq #63,%d0
	and.l %d1,%d0
	move.w #-32,%a0
	add.l %d0,%a0
	cmp.w #0,%a0
	jge .L351
.L307:
	move.l %d5,%d6
	lsr.l #1,%d6
	moveq #31,%d7
	sub.l %d0,%d7
	lsr.l %d7,%d6
	move.l %d6,%a0
	move.l %d4,%d6
	lsl.l %d0,%d6
	add.l %a0,%d6
	move.l %d5,%d7
	lsl.l %d0,%d7
	moveq #31,%d0
	and.l %d1,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	move.l %d1,%a0
	sub.l %a1,%a1
	jra .L309
.L347:
	move.l #-2147483648,%a0
	moveq #31,%d6
.L318:
	move.l %d5,%d7
	lsr.l #1,%d7
	moveq #31,%d0
	sub.l %d6,%d0
	lsr.l %d0,%d7
	move.l %d4,%d0
	lsl.l %d6,%d0
	add.l %d7,%d0
	move.l %d5,%d1
	lsl.l %d6,%d1
	clr.l 40(%sp)
	jra .L320
.L345:
	move.l %a1,40(%sp)
	moveq #0,%d6
	move.l %d0,%d2
	move.l %d1,%d3
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L348:
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	or.l 40(%sp),%d0
	move.l %d0,40(%sp)
	moveq #0,%d6
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,%d3
	moveq #0,%d2
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L316:
	move.l 48(%sp),%d4
	swap %d4
	clr.w %d4
	move.l 44(%sp),%d0
	clr.w %d0
	swap %d0
	or.l %d0,%d4
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	swap %d0
	clr.w %d0
	move.l %d0,%d7
	or.w 46(%sp),%d7
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,56(%sp)
	clr.l 52(%sp)
	move.l 52(%sp),%d0
	move.l 56(%sp),%d1
	swap %d0
	swap %d1
	move.w %d1,%d0
	clr.w %d1
	or.l %d0,%d6
	move.l %d1,%d4
	move.l %d5,-(%sp)
	move.l %d7,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	or.l %d0,%d4
	move.l %d4,40(%sp)
	move.l %d5,-(%sp)
	move.l %d7,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,%d3
	moveq #0,%d2
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L349:
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	moveq #1,%d6
	move.l %d0,40(%sp)
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,%d3
	moveq #0,%d2
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L350:
	move.l %a3,-(%sp)
	move.l 60(%sp),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	or.l 40(%sp),%d0
	move.l %d0,40(%sp)
	move.l %a3,-(%sp)
	move.l 60(%sp),-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,%d3
	moveq #0,%d2
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
	.size	f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem, .-f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L354:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L355:
	tst.l (%a0)
	jeq .L362
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L355
	tst.b 2342(%a1)
	jne .L356
	move.b #2,2342(%a1)
.L356:
	moveq #0,%d0
.L358:
	addq.l #4,%sp
	rts
.L362:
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
	pea g_anon_dbeca07917354ccd1ee811540194eea6_49_llvm_10549939267945909006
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
.L368:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L410
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	moveq #0,%d0
.L373:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L374
	move.l %a4,%d4
.L374:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L385
	cmp.l %d7,%a5
	jcs .L385
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L376
	cmp.l %d6,%d2
	jhi .L376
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
	jeq .L380
	cmp.l %d6,%d2
	jeq .L411
	cmp.l %d5,%a4
	jcs .L396
.L384:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L385
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L412
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L385
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L385
.L389:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L391:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L391
	move.l %d7,%d1
	add.l %d3,%d1
.L390:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L392:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L398
	tst.b 47(%sp)
	jeq .L396
.L398:
	cmp.l %d6,%d2
	jcc .L385
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L378
	and.l #255,%d5
	jra .L373
.L412:
	cmp.l %d6,%d2
	jcc .L385
	moveq #15,%d3
.L387:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	moveq #0,%d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L388
	cmp.l %d6,%d2
	jcs .L387
.L385:
	clr.w %d0
.L370:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L380:
	cmp.l %d5,%a4
	jcs .L396
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L396
.L383:
	cmp.l %d6,%d2
	jcs .L384
	clr.w %d0
	jra .L370
.L378:
	cmp.l %d6,%d0
	jeq .L385
	moveq #15,%d5
.L379:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	moveq #0,%d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L373
	cmp.l %d6,%d0
	jne .L379
	clr.w %d0
	jra .L370
.L388:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L385
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L385
	move.l %d7,%d1
	tst.l %d3
	jne .L389
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L392
.L410:
	moveq #0,%d2
	jra .L392
.L396:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L411:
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
.L376:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report:
.L414:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006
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
.L416:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L417
	tst.b %d1
	jeq .L418
	and.l #255,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (%a1,%d1.l),%a0
	moveq #0,%d0
.L420:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L421
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L420
.L418:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L421:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L417:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
	move.b 31(%sp),%d2
.L429:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L430
	cmp.b 514(%a0),%d2
	jeq .L428
.L430:
	move.l %d0,510(%a0)
	move.b %d1,514(%a0)
	move.l 538(%a0),%a1
	move.l 36(%a1),%a0
	move.l 40(%a1),%d1
	mulu.w #68,%d0
	addq.l #4,%d0
	add.l 44(%a1),%d0
	cmp.l %d1,%d0
	jhi .L432
	sub.l %d0,%d1
	moveq #67,%d3
	cmp.l %d1,%d3
	jcc .L432
	add.l %d0,%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_0_llvm_13529381690675716953
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_1_llvm_13529381690675716953
	move.l g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer6SPRITE_0_llvm_13529381690675716953,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L436
.L434:
	move.l %a0,%a2
	addq.l #4,%a0
	moveq #0,%d0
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
	jne .L434
.L428:
	movem.l (%sp)+,#3084
	rts
.L436:
	move.l %a0,%a2
	addq.l #4,%a0
	clr.w %d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a0),%d0
	or.w %d0,%d1
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.w %d1,(%a1)
	lea (2,%a1),%a2
	move.w %d0,(%a2)
	addq.l #4,%a1
	cmp.l %a0,%a3
	jeq .L428
	move.l %a0,%a2
	addq.l #4,%a0
	clr.w %d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a0),%d0
	or.w %d0,%d1
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.w %d1,(%a1)
	lea (2,%a1),%a2
	move.w %d0,(%a2)
	addq.l #4,%a1
	cmp.l %a0,%a3
	jne .L436
	jra .L428
.L432:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	move.l %d2,-(%sp)
.L441:
	move.w 30(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	move.l 24(%sp),%a1
	add.l %d0,%a1
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L442
	tst.b %d1
	jeq .L440
	moveq #0,%d0
	move.b %d1,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	lea (%a1,%a0.l),%a0
.L445:
	subq.l #1,%d0
	cmp.b #1,-1(%a0)
	jeq .L460
	subq.l #4,%a0
	cmp.l %a1,%a0
	jne .L445
.L444:
.L440:
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L460:
	cmp.b %d1,%d0
	jcc .L440
	move.b %d0,107(%a1)
	move.l 24(%sp),%a0
	move.l 2252(%a0),%d1
	move.l 2256(%a0),%d2
	move.l %d1,12(%sp)
	move.l %d2,16(%sp)
	and.l #65536,%d1
	move.l %d1,4(%sp)
	clr.l 8(%sp)
	move.l 4(%sp),%d1
	or.l 8(%sp),%d1
	jeq .L440
	move.l 12(%sp),%d1
	move.l 16(%sp),%d2
	move.w %d1,%d2
	clr.w %d1
	swap %d2
	swap %d1
	move.l %d1,4(%sp)
	move.l %d2,8(%sp)
	move.l 96(%a1),%a1
	cmp.l %a1,%d2
	jne .L440
	move.l 16(%sp),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l %d0,%d1
	jcs .L440
	clr.w 2252(%a0)
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L442:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds:
	movem.l #15872,-(%sp)
	move.b 31(%sp),%d5
.L462:
	move.l 24(%sp),%a0
	move.b 2248(%a0),%d0
	moveq #0,%d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L463
	cmp.b #7,%d0
	jhi .L485
	tst.b %d0
	jne .L486
	movem.l (%sp)+,#124
	rts
.L485:
	move.l %d4,%d6
	subq.l #8,%d6
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,%d3
	lsl.l #8,%d3
	add.l %d0,%d3
	move.l %d3,%d0
	swap %d0
	clr.w %d0
	add.l %d0,%d3
	move.l 24(%sp),%a0
	lea (1744,%a0),%a0
	sub.l %a1,%a1
.L468:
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
	jne .L469
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L468
.L469:
	cmp.l %a1,%d4
	jeq .L476
	sub.l %a1,%d4
	sub.l %a0,%a0
	lea (1744,%a1),%a1
	add.l 24(%sp),%a1
.L470:
	cmp.b (%a1,%a0.l),%d5
	jeq .L477
	addq.l #1,%a0
	cmp.l %d4,%a0
	jne .L470
.L476:
	clr.b %d0
	movem.l (%sp)+,#124
	rts
.L486:
	move.l 24(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 24(%sp),%d1
.L471:
	cmp.b (%a0),%d5
	jeq .L477
.L487:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L476
	cmp.b (%a0),%d5
	jne .L487
.L477:
	moveq #1,%d0
.L466:
.L472:
	movem.l (%sp)+,#124
	rts
.L463:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L489:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L490
	tst.b %d0
	jeq .L488
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a0,%d1
	add.l %d0,%d1
.L493:
	move.b 2(%a0),%d0
	and.b #6,%d0
	jne .L496
	cmp.b #1,3(%a0)
	jeq .L496
	addq.l #4,%a0
	cmp.l %d1,%a0
	jne .L493
.L488:
	rts
.L496:
	moveq #1,%d0
.L491:
	rts
.L490:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L502:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d0
.L503:
	tst.l (%a0)
	jeq .L504
	cmp.b #6,9(%a0)
	jeq .L505
.L504:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L503
.L510:
	clr.w %d0
.L506:
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L505:
	move.w %d0,%d1
	muls.w #110,%d1
	add.l #800,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	move.b 107(%a0),%d2
	cmp.b #24,%d2
	jhi .L507
	moveq #0,%d1
	move.b %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l %d1,%a0
	tst.b %d2
	jeq .L510
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L510
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L507:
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
.L515:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L527
	move.b 9(%a1),%d2
	jeq .L523
	moveq #-16,%d1
	and.l 28(%sp),%d1
	moveq #16,%d0
	cmp.l %d1,%d0
	jne .L528
.L523:
	clr.w %d0
	moveq #0,%d1
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L528:
	moveq #-32,%d0
	add.l %d0,%d1
	move.l %d1,%d0
	lsr.l #4,%d0
	and.l #255,%d2
	move.l %d2,%a0
	subq.l #1,%a0
	moveq #0,%d1
.L518:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jeq .L529
.L519:
	cmp.l %d1,%a0
	jeq .L523
	cmp.l %d1,%d0
	jeq .L523
	addq.l #1,%d1
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jne .L519
.L529:
	cmp.b (%a1),%d4
	jne .L519
	move.b 19(%sp),%d2
	cmp.b 2(%a1),%d2
	jne .L519
	moveq #1,%d0
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L527:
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
.L531:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L533
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L533
	add.l 32(%sp),%a0
	move.b 1(%a0),%d7
	move.b 2(%a0),%d6
	move.b 3(%a0),%d5
	moveq #0,%d2
	move.b 4(%a0),%d2
	lsl.l #8,%d2
	or.b 5(%a0),%d2
	tst.b 6(%a0)
	sne %d4
	moveq #0,%d1
	move.b 8(%a0),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b 9(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	moveq #0,%d1
	move.b 10(%a0),%d1
	lsl.l #8,%d1
	or.l %d0,%d1
	or.b 11(%a0),%d1
	moveq #0,%d0
	move.b 12(%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d3
	move.b 13(%a0),%d3
	swap %d3
	clr.w %d3
	or.l %d0,%d3
	moveq #0,%d0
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
.L533:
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
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0:
	lea (-12,%sp),%sp
	movem.l #12348,-(%sp)
	move.l 40(%sp),%a2
	move.l 44(%sp),%d0
	lea (26,%sp),%a4
	clr.l (%a4)
	clr.l 30(%sp)
	clr.w 34(%sp)
	moveq #36,%d3
	add.l %sp,%d3
	lea (36,%sp),%a5
	lea __udivsi3,%a3
.L538:
	move.l %d0,%d2
	pea 10.w
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%a5
	move.l %d0,%d1
	lsl.l #5,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	add.l %d2,%d1
	or.b #48,%d1
	move.b %d1,(%a5)
	moveq #9,%d1
	cmp.l %d2,%d1
	jcc .L548
	cmp.l %a4,%a5
	jne .L538
	pea g_anon_dbeca07917354ccd1ee811540194eea6_37_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L548:
	move.l 80(%a2),%d0
	move.l %a5,%a0
.L540:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L542
	move.b (%a0),(%a2,%d0.l)
	move.l 80(%a2),%d0
	addq.l #1,%d0
	move.l %d0,80(%a2)
.L542:
	addq.l #1,%a0
	cmp.l %a0,%d3
	jne .L540
	movem.l (%sp)+,#15372
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L550:
	move.b 2250(%a3),%d3
	jeq .L551
	moveq #0,%d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a4
.L552:
	tst.w (%a2)
	jeq .L554
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L556
	pea 16.w
	pea -10(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	add.l #672,%d0
	pea (%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L554:
	cmp.l %d4,%d2
	jeq .L551
.L553:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L552
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L551:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L556:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L566:
	move.w 42(%sp),%d0
	muls.w #110,%d0
	move.l %d0,%d1
	add.l #800,%d1
	lea (%a3,%d1.l),%a0
	tst.b 107(%a0)
	jeq .L568
	clr.b 107(%a0)
	move.l 2252(%a3),%d4
	move.l 2256(%a3),%d5
	move.l %d4,%d2
	and.l #65536,%d2
	moveq #0,%d3
	move.l %d2,%d1
	or.l %d3,%d1
	jne .L590
.L568:
	lea (%a3,%d0.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L570
	moveq #0,%d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a5
.L571:
	cmp.l (%a2),%d4
	jeq .L573
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L574
	pea 16.w
	pea -4(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	add.l #672,%d0
	pea (%a3,%d0.l)
	jsr (%a5)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L573:
	cmp.l %d5,%d2
	jeq .L570
.L572:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L571
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L570:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L575:
	cmp.b #2,(%a0)
	jeq .L576
	cmp.l -9(%a0),%d4
	jeq .L591
.L576:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L575
.L594:
	cmp.l 2228(%a3),%d4
	jne .L577
	tst.w 2240(%a3)
	jeq .L577
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L577:
	cmp.l 2224(%a3),%d4
	jeq .L592
.L578:
	cmp.b #2,908(%a4)
	jeq .L593
.L579:
.L565:
	movem.l (%sp)+,#15420
	rts
.L591:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L575
	jra .L594
.L593:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L592:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L565
	jra .L593
.L590:
	move.w %d4,%d5
	swap %d5
	cmp.l 96(%a0),%d5
	jne .L568
	clr.w 2252(%a3)
	jra .L568
.L574:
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
.L596:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L595
	move.w 2(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	lea (%a0,%d0.l),%a1
	move.b 107(%a1),%d0
	cmp.b #23,%d0
	jls .L598
	tst.b 2342(%a0)
	jne .L599
	move.b #2,2342(%a0)
.L599:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
.L598:
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d1,(%a1,%d0.l)
	addq.b #1,107(%a1)
.L597:
.L595:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen7buttons:
	lea (-96,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 144(%sp),%a5
	move.b 155(%sp),%d0
	move.w %d0,%a6
	move.b 159(%sp),69(%sp)
.L606:
	move.w 150(%sp),94(%sp)
	cmp.b #4,%d0
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a5),%d3
	jeq .L707
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
.L607:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L607
	lsr.l #8,%d2
	and.l #511,%d2
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%d2
	cmp.l 160(%sp),%d2
	jhi .L707
	move.l %d3,168(%a5)
	move.w %a6,%d1
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait,%a2
	cmp.b #4,%d1
	jeq .L713
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a5),%d3
	move.l 24(%a5),%d2
	move.l #__mulsi3,52(%sp)
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l 60(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,%a4
	move.w %d0,48(%sp)
	subq.w #4,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d2
	jne .L714
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.w #-2,14676064
	move.w #-2,14676070
.L615:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d4
	move.l %d4,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l %d4,14676036
	move.w #-2,14676064
	move.w #-2,14676070
.L608:
	move.l #g_anon_f8358fb878d5507128674642a2c9fb1a_8,104(%sp)
	moveq #1,%d0
	move.l %d0,108(%sp)
	move.l #19595306,112(%sp)
	move.l #1310734,116(%sp)
	move.b #5,120(%sp)
	move.l #g_anon_f8358fb878d5507128674642a2c9fb1a_9,122(%sp)
	moveq #2,%d1
	move.l %d1,126(%sp)
	move.l #19595321,130(%sp)
	move.l #1310734,134(%sp)
	move.b #6,138(%sp)
	move.l 28(%a5),64(%sp)
	move.l 24(%a5),%a2
	move.l %a2,-(%sp)
	move.l 68(%sp),-(%sp)
	move.l 60(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,70(%sp)
	move.l 12(%a5),90(%sp)
	move.l 32(%a5),78(%sp)
	move.l (%a5),82(%sp)
	move.l 4(%a5),48(%sp)
	move.l 48(%sp),%d4
	subq.l #4,%d4
	move.l %d4,86(%sp)
	move.w #2,%a4
	move.l #19595306,%d2
	move.l #1310734,%d3
	moveq #1,%d0
	move.l #g_anon_f8358fb878d5507128674642a2c9fb1a_8,60(%sp)
	moveq #0,%d4
	move.l %a2,74(%sp)
	move.w %a6,%d5
.L624:
	move.l %d4,%d1
	lsl.l #3,%d1
	add.l %d4,%d1
	add.l %d1,%d1
	lea 104(%sp,%d1.l),%a0
	move.l %d2,%d6
	clr.w %d6
	swap %d6
	move.l %d6,44(%sp)
	move.l %d2,56(%sp)
	move.l %d2,%d6
	move.l %d3,%d7
	move.w %d6,%d7
	clr.w %d6
	swap %d7
	swap %d6
	move.l %d6,%a2
	move.l %d7,%a3
	move.l %d0,%d1
	subq.l #1,%d1
	moveq #1,%d7
	cmp.l %d1,%d7
	jcs .L625
	move.b 94(%sp,%d1.l),%d1
	and.b #1,%d1
	cmp.b 16(%a0),%d5
	jeq .L626
	clr.b %d4
.L627:
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l #168,%d0
	lea (%a5,%d0.l),%a6
	move.l (%a6),%d0
	tst.b %d1
	jeq .L630
	move.l #-2147483646,%d7
	or.b %d4,%d7
	cmp.l %d7,%d0
	jne .L715
.L632:
	moveq #1,%d0
	cmp.l %a4,%d0
	jeq .L605
	move.l 122(%sp),60(%sp)
	move.l 126(%sp),%d0
	move.l 130(%sp),%d2
	move.l 134(%sp),%d3
	move.w #1,%a4
	moveq #1,%d4
	jra .L624
.L707:
	move.l #__mulsi3,52(%sp)
	move.l #g_anon_f8358fb878d5507128674642a2c9fb1a_8,104(%sp)
	moveq #1,%d0
	move.l %d0,108(%sp)
	move.l #19595306,112(%sp)
	move.l #1310734,116(%sp)
	move.b #5,120(%sp)
	move.l #g_anon_f8358fb878d5507128674642a2c9fb1a_9,122(%sp)
	moveq #2,%d1
	move.l %d1,126(%sp)
	move.l #19595321,130(%sp)
	move.l #1310734,134(%sp)
	move.b #6,138(%sp)
	move.l 28(%a5),64(%sp)
	move.l 24(%a5),%a2
	move.l %a2,-(%sp)
	move.l 68(%sp),-(%sp)
	move.l 60(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,70(%sp)
	move.l 12(%a5),90(%sp)
	move.l 32(%a5),78(%sp)
	move.l (%a5),82(%sp)
	move.l 4(%a5),48(%sp)
	move.l 48(%sp),%d4
	subq.l #4,%d4
	move.l %d4,86(%sp)
	move.w #2,%a4
	move.l #19595306,%d2
	move.l #1310734,%d3
	moveq #1,%d0
	move.l #g_anon_f8358fb878d5507128674642a2c9fb1a_8,60(%sp)
	moveq #0,%d4
	move.l %a2,74(%sp)
	move.w %a6,%d5
	jra .L624
.L630:
	cmp.l #-2147483648,%d0
	jeq .L632
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l 44(%sp),%d6
.L634:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L634
	move.l %d6,44(%sp)
	move.l %d4,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	move.l %a0,%d4
	add.l %a0,%d4
	add.l %d0,%d4
	lsl.l #3,%d4
	sub.l %d0,%d4
	lsl.l #3,%d4
	add.l %d4,%d0
	add.l %d0,%d1
	cmp.l 160(%sp),%d1
	jhi .L632
	move.l #-2147483648,(%a6)
	move.w %d6,%a0
	move.l %a0,%d0
	lsr.l #4,%d0
	move.l %d0,%a6
	lea -1(%a0,%a3.w),%a1
	move.l %a1,%d7
	moveq #1,%d0
	sub.l %a6,%d0
	move.l %a1,%d4
	lsr.l #4,%d4
	add.l %d0,%d4
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #15,%d6
	and.l 44(%sp),%d6
	moveq #0,%d0
	not.w %d0
	lsr.l %d6,%d0
	swap %d0
	clr.w %d0
	moveq #15,%d1
	and.l %d7,%d1
	move.l #-32768,%d6
	asr.l %d1,%d6
	or.w %d6,%d0
	move.l %d0,14676036
	move.l %d4,%d1
	add.l %d4,%d1
	move.l 70(%sp),%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l 74(%sp)
	jeq .L632
	move.l 70(%sp),-(%sp)
	move.w 62(%sp),%a0
	move.l %a0,-(%sp)
	move.l 60(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l 90(%sp),%d2
	add.l %d0,%d2
	add.l %a6,%a6
	add.l %a6,%d2
	move.l %d3,%d0
	lsl.l #6,%d0
	or.w %d0,%d4
	moveq #0,%d3
	move.l 64(%sp),%d6
	move.l 74(%sp),%d7
.L638:
	addq.l #1,%d3
	jsr (%a2)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d4,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jeq .L632
	addq.l #1,%d3
	jsr (%a2)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d4,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jne .L638
	jra .L632
.L605:
	movem.l (%sp)+,#31996
	lea (96,%sp),%sp
	rts
.L626:
	move.b 17(%a0),%d4
	cmp.b #2,%d5
	jeq .L629
	cmp.b #3,%d5
	jeq .L629
	cmp.b #1,%d5
	sne %d7
	neg.b %d7
	cmp.b 69(%sp),%d4
	seq %d4
	neg.b %d4
	or.b %d7,%d4
	jra .L627
.L715:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l 44(%sp),%d6
.L631:
	move.l (%a0),%d0
	move.l 14675972,%a1
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L631
	move.l %d6,44(%sp)
	move.l %a1,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %d0,%a0
	move.l %a0,%d6
	lsl.l #3,%d6
	move.l %d6,%a0
	sub.l %d0,%a0
	move.l %a0,%d6
	lsl.l #3,%d6
	add.l %d6,%d0
	add.l %d0,%d1
	cmp.l 160(%sp),%d1
	jhi .L632
	move.l %d7,(%a6)
	move.l %d2,%d0
	move.l %d3,%d1
	swap %d0
	ext.l %d0
	move.l %d0,%d1
	smi %d0
	ext.w %d0
	move.l %d1,%d0
	move.l %d1,%d7
	lsr.l #4,%d7
	move.l %d1,%a1
	lea -1(%a1,%a3.w),%a0
	move.l %a0,%d1
	move.w #1,%a0
	sub.l %d7,%a0
	move.l %d1,%d6
	lsr.l #4,%d6
	lea (%a0,%d6.l),%a6
	moveq #15,%d6
	and.l %d0,%d6
	moveq #0,%d0
	not.w %d0
	lsr.l %d6,%d0
	swap %d0
	clr.w %d0
	and.l #15,%d1
	move.l #-32768,%d6
	asr.l %d1,%d6
	or.w %d6,%d0
	move.l %d0,%a3
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l %a3,14676036
	move.l %a6,%d1
	add.l %a6,%d1
	move.l 70(%sp),%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.b %d4
	jeq .L716
	tst.l 74(%sp)
	jne .L717
	moveq #5,%d3
.L639:
	move.w 46(%sp),%a0
	move.l %a0,%d6
	addq.l #8,%d6
	jsr (%a2)
	pea 528.w
	clr.l -(%sp)
	move.l 86(%sp),-(%sp)
	jsr memset
	moveq #15,%d2
	and.l %d6,%d2
	moveq #-16,%d0
	and.l %d6,%d0
	move.w #320,%a1
	sub.l %d0,%a1
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 48(%sp),%d0
	jcc .L640
	move.l 82(%sp),%a2
	move.b 1(%a2),%d0
	moveq #0,%d1
	move.b %d0,%d1
	moveq #3,%d4
	cmp.l 48(%sp),%d4
	jcc .L718
	cmp.l 86(%sp),%d1
	jhi .L644
	move.w %d1,%d4
	mulu.w #13,%d4
	cmp.l 86(%sp),%d4
	jhi .L644
	tst.b %d0
	jeq .L719
	move.l 60(%sp),%a2
	move.b (%a2),%d7
	add.b #-32,%d7
	cmp.b %d0,%d7
	jcc .L646
	moveq #0,%d0
	move.b %d7,%d0
	move.l 82(%sp),%a2
	moveq #0,%d4
	move.b 4(%a2,%d0.l),%d4
	move.l %d2,%a2
	add.l %d4,%a2
	cmp.l %a1,%a2
	jhi .L672
	tst.b %d7
	jeq .L649
	move.l %d2,-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	move.l %d0,%d7
	add.l %d7,%d7
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d1
	move.l 94(%sp),%a0
	pea 4(%a0,%d1.l)
	jsr letter
	lea (16,%sp),%sp
.L649:
	move.l %d4,%a1
	lea 1(%a1,%d2.l),%a1
	move.l %a1,%d2
	moveq #15,%d0
	and.l %d2,%d0
.L647:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.w 62(%sp),%d1
	addq.w #2,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	and.l #65520,%d6
	move.l %d6,-(%sp)
	pea 12.w
	lsr.l #4,%d2
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %d2,%a2
	sub.w %d0,%a2
	move.l %a2,-(%sp)
	pea 44.w
	move.l 102(%sp),-(%sp)
	pea 12(%a5)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L632
.L629:
	cmp.b 69(%sp),%d4
	seq %d4
	neg.b %d4
	jra .L627
.L714:
	moveq #1,%d7
	moveq #36,%d4
	add.l 12(%a5),%d4
	lea (%a4,%a4.l),%a3
	move.l %a3,%d0
	add.l %a4,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d4
	moveq #0,%d5
.L612:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L667
	move.w #778,%d0
.L613:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #1858,14676056
	add.l %d3,%d4
	addq.l #1,%d5
	cmp.l %d5,%d2
	jne .L612
.L614:
	move.w 48(%sp),%d4
	subq.w #2,%d4
	move.w %d4,48(%sp)
	move.l %a3,%d4
	add.l %a3,%d4
	add.l %a4,%d4
	add.l %d4,%d4
	add.l %d4,%d4
	move.w %a6,%d6
	cmp.b #4,%d6
	jeq .L616
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d7
	move.l %d7,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	moveq #38,%d0
	add.l 12(%a5),%d0
	add.l %d0,%d4
	move.l %d4,%d7
	moveq #0,%d6
.L617:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L720
	move.w #778,%d0
.L660:
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d7,14676052
	move.w #129,14676056
	add.l %d3,%d7
	cmp.l %d6,%d2
	jne .L617
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d6
	move.l %d6,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	move.l %a3,%d7
	add.l %a3,%d7
	add.l %a4,%d7
	add.l %d7,%d4
	move.l %d4,%a3
	moveq #0,%d6
.L661:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L721
	move.w #778,%d0
.L662:
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #129,14676056
	add.l %d3,%a3
	cmp.l %d6,%d2
	jne .L661
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d6
	move.l %d6,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	add.l %d7,%d4
	moveq #0,%d6
.L663:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L722
.L677:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	cmp.l %d6,%d2
	jeq .L608
.L711:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jne .L677
.L722:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	cmp.l %d6,%d2
	jne .L711
	jra .L608
.L646:
	move.l 82(%sp),%a2
	moveq #0,%d4
	move.b 4(%a2),%d4
	move.l %d2,%d0
	add.l %d4,%d0
	cmp.l %a1,%d0
	jls .L649
.L672:
	move.l %d2,%d0
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.w 62(%sp),%d1
	addq.w #2,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	and.l #65520,%d6
	move.l %d6,-(%sp)
	pea 12.w
	lsr.l #4,%d2
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %d2,%a2
	sub.w %d0,%a2
	move.l %a2,-(%sp)
	pea 44.w
	move.l 102(%sp),-(%sp)
	pea 12(%a5)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L632
.L667:
	move.w #1018,%d0
	jra .L613
.L720:
	move.w #1018,%d0
	jra .L660
.L721:
	move.w #1018,%d0
	jra .L662
.L713:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a5),%d3
	move.l 24(%a5),%d2
	move.l #__mulsi3,52(%sp)
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l 60(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,%a4
	move.w %d0,48(%sp)
	subq.w #4,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d2
	jeq .L611
	moveq #2,%d7
	moveq #36,%d4
	add.l 12(%a5),%d4
	lea (%a4,%a4.l),%a3
	move.l %a3,%d0
	add.l %a4,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d4
	moveq #0,%d5
	jra .L612
.L716:
	tst.l 74(%sp)
	jne .L654
	moveq #4,%d3
	jra .L639
.L616:
	moveq #38,%d7
	add.l 12(%a5),%d7
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d6
	move.l %d6,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	add.l %d4,%d7
	move.l %d7,%d5
	moveq #0,%d4
.L618:
	jsr (%a2)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L668
	move.w #778,%d0
.L619:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %d3,%d5
	addq.l #1,%d4
	cmp.l %d4,%d2
	jne .L618
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	add.l %a3,%a3
	add.l %a4,%a3
	move.l %d7,%d4
	add.l %a3,%d4
	move.l %d4,%d6
	moveq #0,%d5
.L620:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L669
	move.w #778,%d0
.L621:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w #129,14676056
	add.l %d3,%d6
	addq.l #1,%d5
	cmp.l %d5,%d2
	jne .L620
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	add.l %a3,%d4
	moveq #0,%d5
.L622:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L670
.L723:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	addq.l #1,%d5
	cmp.l %d5,%d2
	jeq .L608
.L712:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L723
.L670:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	addq.l #1,%d5
	cmp.l %d5,%d2
	jne .L712
	jra .L608
.L669:
	move.w #1018,%d0
	jra .L621
.L668:
	move.w #1018,%d0
	jra .L619
.L611:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d4
	move.l %d4,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l %d4,14676036
	move.w #-2,14676064
	move.w #-2,14676070
	jra .L608
.L654:
	move.l 70(%sp),-(%sp)
	move.w 62(%sp),%a0
	move.l %a0,-(%sp)
	move.l 60(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l 90(%sp),%d4
	add.l %d0,%d4
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d4
	move.l %d3,%d0
	lsl.l #6,%d0
	move.w %a6,%d1
	or.w %d0,%d1
	move.w %d1,%a6
	moveq #0,%d3
	move.l 64(%sp),%d7
	move.l 74(%sp),%a3
	move.l 44(%sp),%d6
.L655:
	move.l %d3,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d3
	tst.l %d2
	jne .L673
	move.w #1018,%d0
.L656:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %a6,14676056
	add.l %d7,%d4
	cmp.l %a3,%d3
	jne .L655
	move.l %d6,44(%sp)
	moveq #4,%d3
	jra .L639
.L717:
	move.l 70(%sp),-(%sp)
	move.w 62(%sp),%a0
	move.l %a0,-(%sp)
	move.l 60(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l 90(%sp),%d4
	add.l %d0,%d4
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d4
	move.l %d3,%d0
	lsl.l #6,%d0
	move.w %a6,%d1
	or.w %d0,%d1
	move.w %d1,%a6
	moveq #0,%d3
	move.l 64(%sp),%d7
	move.l 74(%sp),%a3
	move.l 44(%sp),%d6
.L658:
	move.l %d3,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L724
	move.w #778,%d0
.L659:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %a6,14676056
	add.l %d7,%d4
	cmp.l %a3,%d3
	jne .L658
	move.l %d6,44(%sp)
	moveq #5,%d3
	jra .L639
.L673:
	move.w #778,%d0
	jra .L656
.L724:
	move.w #1018,%d0
	jra .L659
.L625:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L719:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_10_llvm_13529381690675716953
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L644:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L718:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L640:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours, @function
f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours:
	lea (-24,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 64(%sp),%a3
	move.l 72(%sp),%a2
	move.b 71(%sp),%d7
.L726:
	moveq #0,%d2
	move.b %d7,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	move.l 8(%a0),%d3
	move.l 12(%a0),%d4
	move.b 16(%a0),%d6
	move.l (%a0),%d0
	move.l 4(%a0),%d1
	move.l %d0,42(%sp)
	move.l %d1,46(%sp)
	move.b 17(%a0),%d5
	pea 18.w
	move.l %a2,-(%sp)
	move.l %a0,-(%sp)
	jsr memcpy
	move.l 8(%a2),%a0
	move.b 16(%a2),%d1
	move.b 17(%a2),%d0
	move.l 12(%a2),%a1
	lea (12,%sp),%sp
	cmp.l %d3,%a0
	jne .L727
	cmp.b %d6,%d1
	jne .L727
	cmp.b %d5,%d0
	jne .L727
	cmp.l %d4,%a1
	jne .L727
	move.l 42(%sp),%d3
	move.l 46(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L725
.L727:
	move.l %a1,%d5
	add.l %a1,%d5
	cmp.b #63,%d1
	jhi .L751
	moveq #64,%d6
	sub.b %d1,%d6
	clr.w %d3
	move.b %d6,%d3
.L729:
	move.l %d5,%d1
	and.l #2147483646,%d1
	jeq .L725
	add.l %d2,%d2
	add.l %d2,%d2
	move.l 48(%a3,%d2.l),%d5
	move.w %d3,%a1
	add.w %d3,%a1
	move.w %a1,%d2
	add.w %a1,%d2
	move.w %d2,54(%sp)
	move.l 40(%a3),%d2
	move.l 36(%a3),%a1
	tst.b %d7
	jeq .L730
	cmp.b #64,%d6
	jeq .L770
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,%a3
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a2
	lsr.l #1,%d1
	move.w #-17,%a1
	add.l %d1,%a1
	moveq #-17,%d1
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
	move.l %d4,50(%sp)
.L737:
	move.b 1(%a0),%d6
	move.b (%a0),%d5
	and.b #15,%d5
	and.w #255,%d5
	move.w %d6,%d4
	and.w #15,%d4
	moveq #2,%d7
	cmp.l %d1,%d7
	scc %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	move.l %a3,%d7
	and.l %d7,%d0
	jeq .L738
	move.w %d5,%d0
	lsl.w #8,%d0
	and.w #240,%d6
	or.w %d6,%d0
.L739:
	move.l 50(%sp),%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L736
	or.w %d4,%d0
	move.w %d0,(%a2)
	addq.l #2,%a0
	addq.l #1,%d1
	addq.l #4,%a2
	cmp.l %d1,%a1
	jne .L737
.L725:
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L751:
	clr.w %d3
	clr.b %d6
	jra .L729
.L730:
	cmp.b #64,%d6
	jeq .L771
	move.l %d5,%d4
	add.l %d5,%d4
	lea 2(%a1,%d4.l),%a3
	lsr.l #1,%d1
	move.l %d1,38(%sp)
	moveq #0,%d6
	moveq #1,%d4
	sub.l %a0,%d4
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	add.l %d5,%d4
	move.l %d4,50(%sp)
.L744:
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jeq .L753
.L772:
	moveq #21,%d1
	cmp.l %a1,%d1
	jne .L746
	lea (4,%a2),%a1
.L745:
	move.l (%a1),%d4
	move.l %d4,%d7
	moveq #12,%d0
	lsr.l %d0,%d7
	and.l #3840,%d7
	move.l %d7,%d5
	lsr.l #8,%d5
	move.l %d4,%d1
	lsr.l #8,%d1
	and.l #240,%d1
	move.l %d1,%d0
	or.l %d7,%d0
	lsr.l #4,%d4
	and.l #15,%d4
	or.w %d4,%d0
.L749:
	lsl.w #8,%d5
	move.w %d0,%d4
	and.w #240,%d4
	or.w %d4,%d5
	and.w #15,%d0
.L750:
	move.l 50(%sp),%a1
	add.l %a0,%a1
	cmp.l %d2,%a1
	jcc .L736
	or.w %d5,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l 38(%sp),%d6
	jeq .L725
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jne .L772
.L753:
	move.l %a2,%a1
	move.l (%a1),%d4
	move.l %d4,%d7
	moveq #12,%d0
	lsr.l %d0,%d7
	and.l #3840,%d7
	move.l %d7,%d5
	lsr.l #8,%d5
	move.l %d4,%d1
	lsr.l #8,%d1
	and.l #240,%d1
	move.l %d1,%d0
	or.l %d7,%d0
	lsr.l #4,%d4
	and.l #15,%d4
	or.w %d4,%d0
	jra .L749
.L738:
	clr.w %d0
	move.b %d6,%d0
	lsr.w #4,%d0
	muls.w %d3,%d0
	lsr.w #2,%d0
	and.w #496,%d0
	muls.w 54(%sp),%d5
	and.w #7936,%d5
	or.w %d5,%d0
	muls.w %d3,%d4
	lsr.w #6,%d4
	jra .L739
.L746:
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.b (%a0),%d5
	and.b #15,%d5
	lea (-17,%a1),%a1
	moveq #2,%d7
	cmp.l %a1,%d7
	scc %d4
	ext.w %d4
	ext.l %d4
	neg.l %d4
	and.l 56(%sp),%d4
	jne .L749
	move.w %d0,%d4
	lsr.w #4,%d4
	and.w #15,%d4
	muls.w %d3,%d4
	lsr.w #2,%d4
	and.w #496,%d4
	and.w #255,%d5
	muls.w 54(%sp),%d5
	and.w #7936,%d5
	or.w %d4,%d5
	and.w #15,%d0
	muls.w %d3,%d0
	lsr.w #6,%d0
	jra .L750
.L770:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a2
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
	add.l %a0,%d1
.L735:
	move.l %a0,%d0
	add.l %d4,%d0
	cmp.l %d2,%d0
	jcc .L736
	clr.w %d0
	move.b 1(%a0),%d0
	move.b (%a0),%d3
	and.b #15,%d3
	lsl.w #8,%d3
	addq.l #2,%a0
	or.w %d3,%d0
	move.w %d0,(%a2)
	addq.l #4,%a2
	cmp.l %a0,%d1
	jne .L735
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L771:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a3
	lsr.l #1,%d1
	sub.l %a1,%a1
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
.L740:
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L752
.L773:
	moveq #21,%d5
	cmp.l %d0,%d5
	jne .L742
	move.l %a2,%d0
	addq.l #4,%d0
.L741:
	move.l %d0,%a4
	move.l (%a4),%d5
	move.l %d5,%d0
	moveq #12,%d3
	lsr.l %d3,%d0
	and.l #3840,%d0
	move.l %d5,%d3
	lsr.l #8,%d3
	and.l #240,%d3
	or.l %d0,%d3
	lsr.l #4,%d5
	and.l #15,%d5
	or.l %d5,%d3
	lsr.l #8,%d0
.L743:
	move.l %d4,%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L736
	lsl.w #8,%d0
	and.w #255,%d3
	or.w %d3,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l %a1,%d1
	jeq .L725
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jne .L773
.L752:
	move.l %a2,%d0
	move.l %d0,%a4
	move.l (%a4),%d5
	move.l %d5,%d0
	moveq #12,%d3
	lsr.l %d3,%d0
	and.l #3840,%d0
	move.l %d5,%d3
	lsr.l #8,%d3
	and.l #240,%d3
	or.l %d0,%d3
	lsr.l #4,%d5
	and.l #15,%d5
	or.l %d5,%d3
	lsr.l #8,%d0
	jra .L743
.L742:
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 1(%a0),%d3
	move.b (%a0),%d0
	and.b #15,%d0
	jra .L743
.L736:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours, .-f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours
	.section	.text.f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List3new,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List3new, @function
f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List3new:
	subq.l #4,%sp
	movem.l #15920,-(%sp)
	move.l 36(%sp),%a3
	move.l 40(%sp),%a0
	move.l 52(%sp),%d0
.L775:
	move.l 8(%a0),%d1
	move.l 4(%a0),%a1
	sub.l %d1,%a1
	cmp.w #519,%a1
	jls .L776
	move.l (%a0),%a1
	move.l %d1,%d2
	add.l #520,%d2
	move.l %d2,8(%a0)
	cmp.w #0,%a1
	jeq .L776
	lea (%a1,%d1.l),%a2
	move.w #142,(%a2)
	move.w #11393,2(%a2)
	move.w #144,4(%a2)
	move.w #11457,6(%a2)
	move.w #260,8(%a2)
	move.w #36,10(%a2)
	move.w #256,12(%a2)
	move.w #512,14(%a2)
	move.l 48(%sp),%d1
	clr.w %d1
	swap %d1
	move.w #288,16(%a2)
	move.w %d1,18(%a2)
	move.w #290,20(%a2)
	move.w 50(%sp),22(%a2)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w #292,24(%a2)
	move.w %d1,26(%a2)
	move.w #294,28(%a2)
	move.w %d0,30(%a2)
	move.w #296,32(%a2)
	move.w %d1,34(%a2)
	move.w #298,36(%a2)
	move.w %d0,38(%a2)
	move.w #300,40(%a2)
	move.w %d1,42(%a2)
	move.w #302,44(%a2)
	move.w %d0,46(%a2)
	move.w #304,48(%a2)
	move.w %d1,50(%a2)
	move.w #306,52(%a2)
	move.w %d0,54(%a2)
	move.w #308,56(%a2)
	move.w %d1,58(%a2)
	move.w #310,60(%a2)
	move.w %d0,62(%a2)
	move.w #312,64(%a2)
	move.w %d1,66(%a2)
	move.w #314,68(%a2)
	move.w %d0,70(%a2)
	move.w #316,72(%a2)
	move.w %d1,74(%a2)
	move.w #318,76(%a2)
	move.w %d0,78(%a2)
	move.w #384,80(%a2)
	move.w #0,82(%a2)
	move.w #386,84(%a2)
	move.w #0,86(%a2)
	move.w #388,88(%a2)
	move.w #0,90(%a2)
	move.w #390,92(%a2)
	move.w #0,94(%a2)
	move.w #392,96(%a2)
	move.w #0,98(%a2)
	move.w #394,100(%a2)
	move.w #0,102(%a2)
	move.w #396,104(%a2)
	move.w #0,106(%a2)
	move.w #398,108(%a2)
	move.w #0,110(%a2)
	move.w #400,112(%a2)
	move.w #0,114(%a2)
	move.w #402,116(%a2)
	move.w #0,118(%a2)
	move.w #404,120(%a2)
	move.w #0,122(%a2)
	move.w #406,124(%a2)
	move.w #0,126(%a2)
	move.w #408,128(%a2)
	move.w #0,130(%a2)
	move.w #410,132(%a2)
	move.w #0,134(%a2)
	move.w #412,136(%a2)
	move.w #0,138(%a2)
	move.w #414,140(%a2)
	move.w #0,142(%a2)
	move.w #416,144(%a2)
	move.w #0,146(%a2)
	move.w #418,148(%a2)
	move.w #0,150(%a2)
	move.w #420,152(%a2)
	move.w #0,154(%a2)
	move.w #422,156(%a2)
	move.w #0,158(%a2)
	move.w #424,160(%a2)
	move.w #0,162(%a2)
	move.w #426,164(%a2)
	move.w #0,166(%a2)
	move.w #428,168(%a2)
	move.w #0,170(%a2)
	move.w #430,172(%a2)
	move.w #0,174(%a2)
	move.w #432,176(%a2)
	move.w #0,178(%a2)
	move.w #434,180(%a2)
	move.w #0,182(%a2)
	move.w #436,184(%a2)
	move.w #0,186(%a2)
	move.w #438,188(%a2)
	move.w #0,190(%a2)
	move.w #440,192(%a2)
	move.w #0,194(%a2)
	move.w #442,196(%a2)
	move.w #0,198(%a2)
	move.w #444,200(%a2)
	move.w #0,202(%a2)
	move.w #446,204(%a2)
	move.w #0,206(%a2)
	move.w #258,208(%a2)
	move.w #0,210(%a2)
	move.w #146,212(%a2)
	move.w #56,214(%a2)
	move.w #148,216(%a2)
	move.w #208,218(%a2)
	move.w #264,220(%a2)
	move.w #0,222(%a2)
	move.w #266,224(%a2)
	move.w #0,226(%a2)
	move.w #224,228(%a2)
	move.w #0,230(%a2)
	move.w #226,232(%a2)
	move.w #0,234(%a2)
	move.w #228,236(%a2)
	move.w #0,238(%a2)
	move.w #230,240(%a2)
	move.w #0,242(%a2)
	move.w #232,244(%a2)
	move.w #0,246(%a2)
	move.w #234,248(%a2)
	move.w #0,250(%a2)
	move.w #236,252(%a2)
	move.w #0,254(%a2)
	move.w #238,256(%a2)
	move.w #0,258(%a2)
	move.w #240,260(%a2)
	move.w #0,262(%a2)
	move.w #242,264(%a2)
	move.w #0,266(%a2)
	move.w #256,268(%a2)
	move.w #512,270(%a2)
	move.w #-8191,272(%a2)
	move.w #-256,274(%a2)
	move.w #256,276(%a2)
	move.w #512,278(%a2)
	move.w #-8143,280(%a2)
	move.w #-2,282(%a2)
	move.w #272,284(%a2)
	move.w #0,286(%a2)
	move.w #258,288(%a2)
	move.w #0,290(%a2)
	move.w #146,292(%a2)
	move.w #56,294(%a2)
	move.w #148,296(%a2)
	move.w #208,298(%a2)
	move.l 44(%sp),%a0
	move.l 16(%a0),%d4
	move.l 12(%a0),%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w #264,300(%a2)
	move.w %d0,302(%a2)
	move.w #266,304(%a2)
	move.w %d0,306(%a2)
	tst.l %d2
	jne .L797
	move.w #-7887,308(%a2)
	move.w #-2,310(%a2)
	move.w #154,%a1
	move.w #156,%a0
	move.l %a2,%d1
	add.l #308,%d1
.L780:
	move.w %a0,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	move.w #272,(%a0)
	move.l %d1,%a0
	move.w #0,6(%a0)
	lea (4,%a1),%a0
	move.l %a0,28(%sp)
	move.l #257,%d4
	sub.l %a1,%d4
	lsr.l #1,%d4
	moveq #0,%d0
	move.w %a1,%d0
	move.l %d0,%a1
	add.l %a1,%a1
	lea 8(%a2,%a1.l),%a0
	move.l 28(%sp),%d0
	moveq #0,%d1
	move.w #384,%d5
	sub.w 30(%sp),%d5
.L781:
	move.w %d5,%a1
	add.w %d0,%a1
	move.w %a1,(%a0)
	lea (2,%a0),%a1
	move.w #0,(%a1)
	move.l %d0,%d3
	addq.l #2,%d0
	moveq #31,%d6
	cmp.l %d1,%d6
	jeq .L798
.L782:
	addq.l #1,%d1
	addq.l #4,%a0
	cmp.l %d4,%d1
	jne .L781
.L783:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L776:
	move.b #2,17(%a3)
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L779:
.L797:
	move.l 44(%sp),%a0
	move.l (%a0),%d1
	lea (308,%a2),%a0
	moveq #0,%d3
	moveq #101,%d0
	not.b %d0
.L784:
	move.w %d0,%a1
	lea (70,%a1),%a1
	move.w %a1,(%a0)
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	move.w %d5,2(%a0)
	cmp.l #258,%d0
	jeq .L783
	addq.l #1,%d3
	move.w %d0,%a1
	lea (72,%a1),%a1
	move.w %a1,4(%a0)
	move.w %d1,6(%a0)
	move.l %d0,%a1
	addq.l #4,%a1
	add.l %d4,%d1
	addq.l #8,%a0
	cmp.l %d2,%d3
	jeq .L799
	move.l %a1,%d0
	jra .L784
.L798:
	cmp.l #257,%d3
	jhi .L783
	ext.l %d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	move.w #-7631,(%a0)
	lea 2(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #255,%d3
	jhi .L783
	lea 4(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 6(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #253,%d3
	jhi .L783
	lea 8(%a2,%d0.l),%a0
	move.w #-7375,(%a0)
	lea 10(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #251,%d3
	jhi .L783
	lea 12(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 14(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #249,%d3
	jhi .L783
	lea 16(%a2,%d0.l),%a0
	move.w #-7167,(%a0)
	lea 18(%a2,%d0.l),%a0
	move.w #-256,(%a0)
	move.w %d2,%d1
	moveq #12,%d4
	lsl.w %d4,%d1
	and.w #28672,%d1
	add.w %d2,%d2
	and.w #-528,%d2
	or.w %d2,%d1
	or.w #512,%d1
	cmp.l #247,%d3
	jhi .L783
	lea 20(%a2,%d0.l),%a0
	move.w #256,(%a0)
	lea 22(%a2,%d0.l),%a0
	move.w %d1,(%a0)
	cmp.l #245,%d3
	jhi .L783
	lea 24(%a2,%d0.l),%a0
	move.w #-1,(%a0)
	lea 26(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	clr.l (%a3)
	clr.l 4(%a3)
	moveq #1,%d0
	move.l %d0,8(%a3)
	pea 14.w
	clr.l -(%sp)
	pea 12(%a3)
	jsr memset
	moveq #1,%d1
	move.l %d1,26(%a3)
	clr.l 30(%a3)
	clr.w 34(%a3)
	move.l %a2,36(%a3)
	move.l #260,40(%a3)
	moveq #16,%d6
	add.l %d3,%d6
	move.l %d6,44(%a3)
	moveq #40,%d2
	move.l %d2,48(%a3)
	move.l 40(%sp),52(%a3)
	moveq #104,%d3
	move.l %d3,56(%a3)
	lea (12,%sp),%sp
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L799:
	cmp.l #255,%d0
	jhi .L783
	move.w %a1,%a0
	add.l %a0,%a0
	move.l %a2,%d1
	add.l %a0,%d1
	move.l %d1,%a0
	move.w #-7887,(%a0)
	move.w #-2,2(%a0)
	move.l %d0,%a0
	addq.l #6,%a0
	cmp.l #253,%d0
	jhi .L783
	move.w %a0,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	move.w #272,(%a0)
	move.l %d1,%a0
	move.w #0,6(%a0)
	lea (4,%a1),%a0
	move.l %a0,28(%sp)
	move.l #257,%d4
	sub.l %a1,%d4
	lsr.l #1,%d4
	moveq #0,%d0
	move.w %a1,%d0
	move.l %d0,%a1
	add.l %a1,%a1
	lea 8(%a2,%a1.l),%a0
	move.l 28(%sp),%d0
	moveq #0,%d1
	move.w #384,%d5
	sub.w 30(%sp),%d5
	jra .L781
	.size	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List3new, .-f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List3new
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L801:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L802
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L802
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L805
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L805
	add.l %d0,%a0
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	moveq #0,%d0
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
.L802:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L805:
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
.L809:
	tst.w 20(%a5)
	jne .L808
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
.L812:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L829
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L830
	moveq #1,%d2
.L814:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L817
	move.l %a0,%d1
	clr.w %d1
	swap %d1
	lsr.w #6,%d1
	and.l #1020,%d1
	moveq #0,%d2
	move.b 4(%a2),%d2
	lsl.l #8,%d2
	or.b 5(%a2),%d2
	add.l %d2,%d1
	cmp.l %d3,%d1
	jhi .L831
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L817
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L817
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L819
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L817
	moveq #0,%d4
	move.b 2(%a0),%d4
	moveq #9,%d2
	lsl.l %d2,%d4
	move.l %d4,48(%sp)
	moveq #0,%d4
	move.b 3(%a0),%d4
	move.l %d4,%a0
	add.l %a0,%a0
	move.l %a0,%d2
	or.l 48(%sp),%d2
	cmp.l %a6,%d2
	jhi .L819
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L824
	sub.l %a0,%a0
.L820:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L821
	moveq #1,%d0
.L821:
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
	moveq #0,%d6
	swap %d7
	move.w %d7,20(%a5)
	move.w %d0,%a0
	lea (20,%sp),%sp
	move.l %d6,%d4
	or.l %d7,%d4
	jeq .L812
.L811:
.L808:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L824:
	move.w %d1,%a0
	jra .L820
.L830:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L814
.L829:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L819:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_27
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L831:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L817:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-48,%sp),%sp
	movem.l #16190,-(%sp)
.L833:
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER,%a2
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L977
	cmp.w #1,%d0
	jls .L978
	subq.w #1,%d0
.L840:
	move.w %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44
	clr.w %d2
.L836:
	cmp.w #0,%a2
	jeq .L842
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4,%d3
	moveq #3,%d6
	cmp.l %d3,%d6
	jcc .L843
	move.b 3(%a2),%d7
	moveq #0,%d0
	move.b %d7,%d0
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46,%d1
	jne .L979
	moveq #0,%d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L846
	subq.l #1,%d0
	move.l %d0,46(%sp)
	moveq #3,%d7
	cmp.l %d0,%d7
	jcc .L859
	moveq #3,%d0
	move.l %d0,46(%sp)
.L859:
	moveq #0,%d7
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50,%a5
	lea (52,%sp),%a6
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,%a4
.L860:
	move.l %d7,%a3
	addq.l #1,%d7
	clr.l 16(%a5)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l 72(%sp),%d0
	move.l %d0,(%a5)
	move.l 76(%sp),4(%a5)
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	moveq #0,%d4
	move.w %d5,%d1
	move.w %d5,20(%a5)
	move.b 32(%a5),%d0
	lea (20,%sp),%sp
	jne .L861
	move.b 33(%a5),%d0
	jeq .L863
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L866
	move.b %d6,34(%a5)
.L863:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L980
.L869:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L860
.L972:
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46,%d1
.L846:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
.L842:
	move.l #3,76(%sp)
	move.l #2,80(%sp)
	clr.l 84(%sp)
	clr.l 88(%sp)
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+16,%a1
	clr.w %d5
	clr.w 50(%sp)
	moveq #0,%d3
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50,%a5
.L870:
	lea (14,%a1),%a0
	move.w 12(%a1),%d4
	jne .L873
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%a0
	jeq .L872
	subq.l #1,%d3
	jeq .L872
	move.w 26(%a1),%d4
	jeq .L872
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d3
.L874:
	move.l 76(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d6
	lsl.l %d0,%d6
	move.w 8(%a0),%d0
	cmp.w %d4,%d0
	jcc .L909
.L987:
	tst.w %d0
	jeq .L909
	cmp.w #1,%d0
	jeq .L981
	cmp.w 10(%a0),%d0
	jeq .L982
.L900:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d6,%d5
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%a1
	jeq .L872
.L871:
	moveq #2,%d4
	cmp.l %d3,%d4
	jne .L870
.L872:
	tst.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	jeq .L875
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50,%a0
	moveq #0,%d0
.L876:
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%a4
.L878:
	move.l %a0,%a1
	lea (38,%a0),%a0
	move.l %d0,%d4
	addq.l #1,%d0
	move.w %d0,%d1
	subq.w #1,%d1
	and.l #15,%d1
	moveq #1,%d3
	lsl.l %d1,%d3
	move.w %d5,%d1
	and.w %d3,%d1
	jne .L879
	move.l -26(%a0),%a2
	cmp.w #0,%a2
	jeq .L879
	btst #0,-3(%a0)
	jeq .L880
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L983
	or.w %d3,%d2
.L879:
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202,%a0
	jne .L878
.L875:
	tst.w %d2
	jeq .L877
	move.w %d2,14676118
.L877:
	tst.w 50(%sp)
	jeq .L891
	move.w 50(%sp),%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L891:
	not.w %d2
	and.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%d2
	or.w 50(%sp),%d2
	move.w %d2,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (48,%sp),%sp
	rts
.L978:
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28.l
	jne .L984
	tst.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42.l
	jne .L985
.L841:
	move.l %d1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L836
.L982:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L973
	moveq #0,%d4
	move.b 2(%a2),%d4
	moveq #9,%d0
	lsl.l %d0,%d4
	move.l %d4,%d0
	moveq #0,%d4
	move.b 3(%a2),%d4
	move.l %d4,%a4
	add.l %a4,%a4
	move.l %a4,%d4
	or.l %d4,%d0
	move.l %d0,%a4
	addq.l #8,%a4
	cmp.l %a3,%a4
	jhi .L907
	tst.l %d0
	jeq .L986
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a4
	add.l #14676128,%a4
	move.l %a2,(%a4)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L900
.L873:
	lea (12,%a1),%a2
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l %a1,%d1
	move.l %a0,%a1
	move.l %d1,%a0
	addq.l #1,%d3
	move.l 76(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d6
	lsl.l %d0,%d6
	move.w 8(%a0),%d0
	cmp.w %d4,%d0
	jcs .L987
.L909:
	or.w %d6,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L988
	muls.w #38,%d1
	move.b #1,35(%a5,%d1.l)
	move.w 8(%a0),%d0
	jeq .L900
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L900
.L981:
	move.l (%a0),%a4
	lea (4,%a0),%a2
	move.l (%a2),%a6
	moveq #3,%d4
	cmp.l %a6,%d4
	jcc .L973
	moveq #0,%d0
	move.b 2(%a4),%d0
	moveq #9,%d4
	lsl.l %d4,%d0
	moveq #0,%d4
	move.b 3(%a4),%d4
	add.l %d4,%d4
	or.l %d4,%d0
	move.l %d0,%d4
	addq.l #8,%d4
	cmp.l %a6,%d4
	jhi .L907
	lsl.l #4,%d1
	move.l %a4,%d4
	addq.l #8,%d4
	move.l %d1,%a4
	add.l #14676128,%a4
	move.l %d4,(%a4)
	lsr.l #1,%d0
	addq.l #4,%a4
	move.w %d0,(%a4)
	moveq #1,%d0
	cmp.l (%a2),%d0
	jcc .L973
	move.l (%a0),%a4
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	move.l %d1,%a4
	add.l #14676134,%a4
	move.w %d0,(%a4)
	moveq #4,%d4
	cmp.l (%a2),%d4
	jcc .L989
	move.l (%a0),%a2
	clr.w %d0
	move.b 4(%a2),%d0
	add.l #14676136,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	or.w %d6,50(%sp)
	move.w 8(%a0),%d0
	jra .L900
.L979:
	tst.b %d7
	jeq .L846
	move.l %d0,%d5
	moveq #4,%d7
	cmp.l %d5,%d7
	jcc .L848
	moveq #4,%d5
.L848:
	lea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+70,%a3
	moveq #0,%d4
	lea f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes,%a4
.L849:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L850
.L991:
	move.b 13(%a3),%d0
	jeq .L852
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L855
	move.b %d6,14(%a3)
.L852:
	move.w (%a3),%d0
	jeq .L990
.L858:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L972
.L976:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L991
.L850:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,12(%a3)
	cmp.b #1,%d0
	jne .L853
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L992:
	move.w (%a3),%d0
	jne .L858
	jra .L990
.L977:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L840
	moveq #64,%d0
	move.w %d0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44
	clr.w %d2
	jra .L836
.L985:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	move.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L836
.L984:
	and.w #-9,%d2
	tst.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42.l
	jeq .L841
	jra .L985
.L990:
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
	jne .L976
	jra .L972
.L980:
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs6XUskwsJvyj_9ami_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L860
	jra .L972
.L853:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L992
.L861:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L864
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L993:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L869
	jra .L980
.L855:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L857
	move.w #256,%d0
.L857:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L992
.L864:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L993
.L880:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L994
	lea (36,%a1),%a4
.L885:
	lsl.l #4,%d4
	move.l %d4,%a5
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
	jeq .L886
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L886:
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
.L889:
	btst #0,(%a3)
	jeq .L890
	clr.b (%a3)
	or.w %d3,50(%sp)
.L890:
	cmp.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202,%a0
	jeq .L875
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+48,%a4
	jra .L878
.L983:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L885
.L994:
.L884:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+203
	jne .L995
.L888:
	cmp.w %d1,%d7
	jeq .L889
.L998:
	lsl.l #4,%d4
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
	jra .L889
.L866:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L996
	add.w #-256,%d0
.L997:
	move.w %d0,24(%a5)
	jra .L993
.L996:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L997
.L995:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L889
	jra .L998
.L988:
	pea g_anon_175a8439a8140154cd201e42090946ef_5
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L989:
	pea g_anon_175a8439a8140154cd201e42090946ef_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L843:
	pea g_anon_175a8439a8140154cd201e42090946ef_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L986:
	pea g_anon_175a8439a8140154cd201e42090946ef_4
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L973:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L907:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1000:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1001
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L999
	btst #0,184(%a0)
	jeq .L1007
.L1002:
.L999:
	move.l (%sp)+,%d2
	rts
.L1007:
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
.L1001:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1009:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1010
	move.l (%a0),%a1
	moveq #0,%d1
	move.b 1(%a1),%d1
	mulu.w #68,%d1
	add.l 8(%a0),%d1
	moveq #0,%d2
	move.b (%a1),%d2
	mulu.w #400,%d2
	move.l %d1,%a2
	lea 4(%a2,%d2.l),%a0
	tst.l %d3
	jeq .L1011
	moveq #0,%d1
.L1012:
	cmp.l %a0,%d0
	jls .L1016
	addq.l #1,%d1
	moveq #0,%d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1012
.L1011:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1017
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1026
	moveq #0,%d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1017
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1010:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1026:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1017:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1016:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_25
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5count, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5count:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
.L1028:
	moveq #9,%d0
	cmp.l 88(%a2),%d0
	jcc .L1029
	move.l 84(%a2),%a0
	move.b 9(%a0),%d0
	jne .L1043
	sub.l %a2,%a2
	sub.l %a3,%a3
.L1030:
	move.l %a3,%d0
	move.l %a2,%d1
	movem.l (%sp)+,#3084
	rts
.L1043:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L1044
	lea (424,%a2),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	sub.l %a3,%a3
	move.l #-425,%d3
	sub.l %a2,%d3
.L1033:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	lea (%a0,%d3.l),%a2
	cmp.l %d1,%a2
	jeq .L1045
.L1034:
	cmp.l %a0,%d2
	jne .L1033
.L1046:
	sub.l %a2,%a2
.L1035:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jeq .L1030
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jne .L1035
	jra .L1030
.L1045:
	cmp.b #1,-64(%a0)
	seq %d1
	ext.w %d1
	sub.w %d1,%a3
	cmp.l %a0,%d2
	jne .L1033
	jra .L1046
.L1029:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1044:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_20_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5count, .-f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5count
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find:
	subq.l #8,%sp
	movem.l #14368,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a2
	move.b 43(%sp),%d2
	move.b 47(%sp),%d4
.L1048:
	move.b (%a0),%d0
	jeq .L1054
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	moveq #0,%d0
.L1050:
	cmp.l %a2,%d1
	jhi .L1052
	cmp.l %d0,%d3
	jeq .L1052
	cmp.b (%a0),%d2
	jeq .L1058
.L1053:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1050
.L1054:
	clr.w %d0
.L1049:
	move.l 28(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1052
	addq.l #8,%sp
	rts
.L1058:
	cmp.b 1(%a0),%d4
	jne .L1053
	and.l #255,%d4
	move.l %d4,20(%sp)
	clr.l 16(%sp)
	move.l 16(%sp),%d3
	move.l 20(%sp),%d4
	swap %d3
	swap %d4
	move.w %d4,%d3
	clr.w %d4
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	or.l %d4,%d2
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	moveq #0,%d0
	move.b 4(%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d4
	move.b 5(%a0),%d4
	swap %d4
	clr.w %d4
	or.l %d0,%d4
	moveq #0,%d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.l %d4,%d0
	or.b 7(%a0),%d0
	or.l %d3,%d0
	move.l 28(%sp),%a0
	move.l %d0,2(%a0)
	or.w %d1,%d2
	move.l %d2,6(%a0)
	moveq #1,%d0
	move.l 28(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1052
	addq.l #8,%sp
	rts
.L1052:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person:
	lea (-36,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 80(%sp),%a0
	move.l 84(%sp),%d1
.L1060:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1061
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	lea 44(%a0,%d0.l),%a1
	move.l (%a1),%a5
	move.l (%a0),%a2
	move.b 70(%a2),%d2
	moveq #0,%d3
	move.b %d2,%d3
	cmp.b #4,%d2
	jhi .L1101
	cmp.l %d1,%d3
	jls .L1061
	cmp.w #0,%a5
	jeq .L1059
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a1),%d2
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1102
	cmp.w #16,%d3
	jhi .L1103
.L1068:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1104
	move.w 4(%a2),%d4
	move.w %d4,%d1
	add.w #-16,%d1
	move.w 6(%a2),58(%sp)
	move.w 108(%a0),46(%sp)
	move.w 46(%sp),%d6
	add.w #320,%d6
	move.w %d6,52(%sp)
	move.w %d1,%d0
	and.w #-16,%d0
	cmp.w %d0,%d6
	jle .L1070
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w 46(%sp),%d7
	jle .L1070
	move.l 76(%sp),%a1
	move.l 3608(%a1),%a0
	moveq #39,%d6
	cmp.l %a0,%d6
	jcs .L1070
	move.b 4(%a5),%d7
	move.w %d7,%a1
	cmp.b #30,%d7
	jls .L1071
	move.w #30,%a1
.L1071:
	move.w %a1,%d6
	and.w #255,%d6
	muls.w %d3,%d6
	lsr.w #4,%d6
	muls.w #27,%d6
	lsr.w #5,%d6
	move.w %d6,%a1
	move.w %a0,%a0
	move.l %a0,54(%sp)
	move.l %a0,%d7
	lsl.l #4,%d7
	move.l %d7,%a0
	sub.l 54(%sp),%a0
	add.l %a0,%a0
	lea (2408,%a0),%a0
	add.l 76(%sp),%a0
	move.w %d1,%d6
	asr.w #4,%d6
	move.w %d6,(%a0)
	move.w 58(%sp),%d7
	subq.w #2,%d7
	move.w %d7,2(%a0)
	move.w %d0,4(%a0)
	move.w 58(%sp),%a3
	addq.w #3,%a3
	move.w %a3,6(%a0)
	clr.l 8(%a0)
	move.w %a1,12(%a0)
	clr.w 14(%a0)
	move.w %d1,16(%a0)
	move.w %d7,18(%a0)
	move.b #3,20(%a0)
	move.l #1048576,22(%a0)
	clr.l 26(%a0)
	move.l 76(%sp),%a0
	addq.l #1,3608(%a0)
.L1070:
	tst.b (%a5)
	jne .L1105
.L1066:
.L1059:
	movem.l (%sp)+,#11516
	lea (36,%sp),%sp
	rts
.L1103:
	moveq #16,%d3
	jra .L1068
.L1102:
	moveq #8,%d3
	jra .L1068
.L1105:
	move.b 14(%a2),54(%sp)
	move.b 54(%sp),%d0
	lsl.b #3,%d0
	and.l #255,%d0
	move.l #33685760,%d1
	lsr.l %d0,%d1
	move.l %d1,48(%sp)
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	moveq #0,%d0
	move.b 13(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jeq .L1106
.L1073:
	move.l 64(%sp),%d0
	move.l 68(%sp),%d1
	move.l %d0,%d7
	clr.w %d7
	swap %d7
	move.l %d7,48(%sp)
	move.l %d1,%d6
	clr.w %d6
	swap %d6
	lsr.w #8,%d6
	move.l %d6,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d0,%d7
	lsr.l #8,%d6
	ror.l #8,%d7
	move.l %d6,38(%sp)
	move.l %d7,42(%sp)
	move.b %d7,60(%sp)
	move.b %d1,38(%sp)
	and.l #65535,%d0
.L1076:
	move.w %a0,%d1
	cmp.b #1,%d1
	jeq .L1107
.L1077:
	moveq #0,%d1
	move.w 10(%a2),%d1
	move.w #16,%a2
.L1078:
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %a2,%d6
	lsr.l %d6,%d0
	move.b 60(%sp),%d1
	jne .L1079
	moveq #1,%d1
.L1079:
	tst.b 38(%sp)
	jne .L1080
	and.l #255,%d1
	subq.l #1,%d1
	cmp.l %d1,%d0
	jcc .L1082
	move.l %d0,%d1
.L1082:
	move.l %d2,%d0
	subq.l #6,%d0
	moveq #1,%d7
	cmp.l %d0,%d7
	jcc .L1086
	moveq #0,%d0
	move.b 6(%a5),%d0
	lsl.l #8,%d0
	or.b 7(%a5),%d0
	add.l 48(%sp),%d0
	add.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L1084
	move.b (%a5,%d1.l),%d1
	and.l #255,%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1086
	moveq #0,%d0
	move.b 8(%a5),%d0
	lsl.l #8,%d0
	or.b 9(%a5),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1088
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d7
	cmp.l %d1,%d7
	jcc .L1088
	moveq #15,%d1
	cmp.l %d2,%d1
	jcc .L1108
	moveq #0,%d1
	move.b 12(%a5),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	move.l %d1,%d6
	moveq #0,%d1
	move.b 13(%a5),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d6
	moveq #0,%d1
	move.b 14(%a5),%d1
	lsl.l #8,%d1
	or.l %d6,%d1
	or.b 15(%a5),%d1
	cmp.l %d2,%d1
	jhi .L1109
	lea (%a5,%d0.l),%a0
	move.l %d2,%a1
	sub.l %d1,%a1
	move.b 6(%a0),38(%sp)
	move.b 7(%a0),%d2
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d7
	move.b 1(%a0),%d7
	swap %d7
	clr.w %d7
	or.l %d0,%d7
	moveq #0,%d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.l %d7,%d0
	or.b 3(%a0),%d0
	move.l %d0,48(%sp)
	cmp.l %a1,%d0
	jhi .L1092
	sub.l 48(%sp),%a1
	moveq #0,%d0
	move.b 38(%sp),%d0
	add.l %d0,%d0
	moveq #0,%d6
	move.b %d2,%d6
	mulu.w %d6,%d0
	move.l %d0,%a2
	add.l %d0,%a2
	add.l %a2,%a2
	add.l %a2,%d0
	cmp.l %a1,%d0
	jhi .L1092
	move.b 5(%a0),%d0
	ext.w %d0
	move.b 4(%a0),%d7
	ext.w %d7
	move.w %d7,%a0
	clr.w %d6
	move.b 38(%sp),%d6
	move.w %d6,38(%sp)
	cmp.b #2,54(%sp)
	jeq .L1110
	move.w %a0,%d7
	muls.w %d3,%d7
	asr.w #4,%d7
	add.w %d7,%d4
	move.w %d3,%d6
	muls.w %d0,%d6
	asr.w #4,%d6
	move.w %d6,%a2
	and.w #255,%d2
	cmp.w #255,%d5
	jhi .L1096
.L1112:
	move.w 38(%sp),%d5
	lsl.w #4,%d5
	subq.w #1,%d5
	add.w %a0,%d5
	muls.w %d3,%d5
	asr.w #4,%d5
	sub.w %d7,%d5
	move.w %d5,%a1
	addq.w #1,%a1
	move.w %d2,%d5
	subq.w #1,%d5
	add.w %d0,%d5
	muls.w %d3,%d5
	asr.w #4,%d5
	sub.w %d6,%d5
	addq.w #1,%d5
	move.w %d5,60(%sp)
	move.w %a1,%d5
	and.w #15,%d5
	sne %d5
	ext.w %d5
	move.w %a1,%a1
	move.l %a1,%d7
	lsr.l #4,%d7
	move.l %d7,%a1
	sub.w %d5,%a1
	moveq #2,%d5
	cmp.l %a1,%d5
	jls .L1094
	move.w #2,%a1
.L1094:
	move.w %d4,%d5
	and.w #-16,%d5
	cmp.w 52(%sp),%d5
	jge .L1059
	move.w %d4,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %d5,%a1
	move.w %a1,%d5
	lsl.w #4,%d5
	cmp.w 46(%sp),%d5
	jle .L1059
	move.l 76(%sp),%a3
	move.l 3608(%a3),%d5
	moveq #39,%d6
	cmp.l %d5,%d6
	jcs .L1059
	add.w 58(%sp),%a2
	move.w %a2,46(%sp)
	move.w %d5,%a2
	move.l %a2,%d5
	lsl.l #4,%d5
	sub.l %a2,%d5
	add.l %d5,%d5
	add.l #2408,%d5
	lea (%a3,%d5.l),%a2
	move.w %d4,%d5
	asr.w #4,%d5
	move.w %d5,(%a2)
	move.w 46(%sp),2(%a2)
	move.w %a1,4(%a2)
	move.w 60(%sp),%d7
	add.w 46(%sp),%d7
	move.w %d7,6(%a2)
	add.l 48(%sp),%d1
	add.l %a5,%d1
	move.l %d1,8(%a2)
	move.w 38(%sp),12(%a2)
	move.w %d2,14(%a2)
	move.w %d4,16(%a2)
	move.w 46(%sp),18(%a2)
	move.b #2,20(%a2)
	cmp.b #2,54(%sp)
	seq %d4
	move.b %d4,%d5
	ext.w %d5
	ext.l %d5
	move.l %d5,%d4
	smi %d4
	neg.l %d5
	negx.l %d4
	rol.l #8,%d4
	rol.l #8,%d5
	move.b %d5,%d4
	clr.b %d5
	swap %d3
	clr.w %d3
	or.l %d4,%d3
	swap %d0
	clr.w %d0
	move.w %a0,%d1
	or.w %d1,%d3
	move.l %d3,22(%a2)
	or.l %d5,%d0
	move.l %d0,26(%a2)
	addq.l #1,3608(%a3)
	movem.l (%sp)+,#11516
	lea (36,%sp),%sp
	rts
.L1107:
	move.l (%a2),%d1
	lsr.l #4,%d1
	move.w #20,%a2
	jra .L1078
.L1106:
	moveq #0,%d1
	not.b %d1
	and.l 48(%sp),%d1
	move.l %d1,-(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1073
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1073
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1073
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1111
	move.b 16(%a5),%d7
	move.w %d7,%a0
	move.b 18(%a5),60(%sp)
	move.b 19(%a5),38(%sp)
	moveq #0,%d0
	move.b 20(%a5),%d0
	lsl.l #8,%d0
	or.b 21(%a5),%d0
	move.l %d0,48(%sp)
	moveq #0,%d0
	move.b 22(%a5),%d0
	lsl.l #8,%d0
	or.b 23(%a5),%d0
	move.w %a0,%d1
	cmp.b #1,%d1
	jne .L1077
	jra .L1107
.L1110:
	neg.w %d6
	lsl.w #4,%d6
	move.w %d6,%a1
	sub.w %d7,%a1
	move.w %a1,%a0
	move.w %a0,%d7
	muls.w %d3,%d7
	asr.w #4,%d7
	add.w %d7,%d4
	move.w %d3,%d6
	muls.w %d0,%d6
	asr.w #4,%d6
	move.w %d6,%a2
	and.w #255,%d2
	cmp.w #255,%d5
	jls .L1112
.L1096:
	move.w 38(%sp),%a1
	move.w %d2,60(%sp)
	jra .L1094
.L1080:
	and.w #255,%d1
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	move.l %d0,%d1
	swap %d1
	and.l #65535,%d1
	jra .L1082
.L1061:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1111:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1092:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1109:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_29
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1104:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1101:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1108:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1088:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1084:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1086:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d2
.L1114:
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1115
	move.b 1(%a2),%d3
	moveq #0,%d4
	move.b %d3,%d4
	muls.w %d3,%d2
	and.l #255,%d2
	mulu.w #13,%d2
	addq.l #4,%d2
	cmp.l %d1,%d2
	jhi .L1133
	sub.l %d2,%d1
	cmp.l %d4,%d1
	jcs .L1119
	mulu.w #13,%d4
	cmp.l %d1,%d4
	jhi .L1119
	tst.l %d0
	jeq .L1120
	tst.b %d3
	jeq .L1134
	move.l 32(%sp),%a0
	move.l %a0,%d4
	add.l %d0,%d4
	sub.l %a1,%a1
.L1123:
	move.b (%a0),%d1
	addq.l #1,%a0
	add.b #-32,%d1
	cmp.b %d3,%d1
	jcc .L1125
	and.l #255,%d1
	add.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1123
.L1136:
	cmp.w #0,%a1
	jeq .L1135
	move.l %a1,%d0
	subq.l #1,%d0
.L1120:
	movem.l (%sp)+,#1052
	rts
.L1125:
	move.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1123
	jra .L1136
.L1135:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1120
.L1134:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1119:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1133:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1115:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board:
	lea (-108,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 156(%sp),%a4
	move.l 160(%sp),%a3
	move.b 167(%sp),63(%sp)
	move.b 171(%sp),%d3
.L1138:
	move.b (%a3),%d2
	cmp.b #1,%d2
	jls .L1316
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1317
	cmp.l %d6,%d1
	jne .L1318
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1139:
	cmp.b #4,%d2
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1140
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d1
	move.l %d1,14676036
	move.l 28(%a4),%a5
	move.l 24(%a4),%d7
	move.l %d7,-(%sp)
	move.l %a5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d7
	jeq .L1143
	move.l 12(%a4),%d4
	moveq #0,%d5
.L1142:
	addq.l #1,%d5
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #4628,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jne .L1142
.L1143:
	move.w %a2,%d4
	move.b %d4,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1140:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
.L1144:
	move.l (%a2),%d0
	move.l 14675972,%d4
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1144
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l #200,%d0
	lsr.l #8,%d4
	and.l #511,%d4
	add.l %d4,%d0
	move.l %d0,72(%sp)
	moveq #2,%d7
	cmp.l %d6,%d7
	jeq .L1145
	moveq #3,%d0
	cmp.l %d6,%d0
	jeq .L1146
	subq.l #1,%d6
	jeq .L1147
	move.l 6(%a3),%a5
	move.l 10(%a3),%d7
	move.b 1(%a3),%d6
	move.l 46(%a3),92(%sp)
	move.l 50(%a3),50(%sp)
	move.b 4(%a3),54(%sp)
	move.b 5(%a3),64(%sp)
	move.l 72(%sp),-(%sp)
	and.l #255,%d3
	move.l %d3,80(%sp)
	move.l %d3,-(%sp)
	moveq #0,%d0
	move.b 71(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a3),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen7buttons
	lea (20,%sp),%sp
	tst.l %d7
	jne .L1476
	move.l #-2147483648,%d0
.L1148:
	cmp.l 180(%a4),%d0
	jeq .L1158
.L1156:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1156
	lsr.l #8,%d3
	and.l #511,%d3
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	move.l %a0,%d4
	add.l %d1,%d4
	lsl.l #3,%d4
	sub.l %d1,%d4
	lsl.l #3,%d4
	add.l %d4,%d1
	add.l %d1,%d3
	cmp.l 72(%sp),%d3
	jls .L1477
.L1158:
	lea (12,%a4),%a0
	move.l %a0,96(%sp)
.L1157:
	and.b #1,%d2
	move.b %d2,80(%sp)
	move.l 14(%a3),116(%sp)
	move.l 18(%a3),120(%sp)
	move.l 22(%a3),124(%sp)
	move.l 26(%a3),128(%sp)
	move.l 30(%a3),132(%sp)
	move.l 34(%a3),136(%sp)
	move.l 38(%a3),140(%sp)
	move.l 42(%a3),144(%sp)
	clr.l 148(%sp)
	cmp.b #1,63(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,84(%sp)
	and.l #255,%d6
	move.l %d6,88(%sp)
	lea (116,%sp),%a5
	lea (184,%a4),%a6
	moveq #12,%d1
	move.l %d1,58(%sp)
	moveq #0,%d7
	move.l %a4,68(%sp)
.L1176:
	move.l (%a5),%a3
	move.l 4(%a5),%d2
	cmp.l 76(%sp),%d7
	seq %d3
	neg.b %d3
	tst.b 80(%sp)
	jne .L1177
	and.b 84(%sp),%d3
	tst.l %d2
	jne .L1478
	moveq #0,%d0
	clr.b %d4
	moveq #0,%d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a6),%d1
	jne .L1182
.L1183:
	addq.l #1,%d7
	addq.l #8,%a5
	moveq #15,%d0
	add.l %d0,58(%sp)
	addq.l #4,%a6
	moveq #4,%d1
	cmp.l %d7,%d1
	jne .L1176
	move.l 68(%sp),%a4
	move.b 54(%sp),%d7
	and.b #1,%d7
	move.b %d7,54(%sp)
	lea (200,%a4),%a3
	moveq #0,%d2
	move.l 92(%sp),%a6
	move.l %a4,%a5
.L1187:
	cmp.l 50(%sp),%d2
	jcc .L1325
	move.b (%a6,%d2.l),%d3
	cmp.b 64(%sp),%d3
	seq %d0
	neg.b %d0
	and.b 54(%sp),%d0
	move.w %d0,%a0
	and.l #255,%d3
	cmp.b #2,63(%sp)
	jeq .L1479
	move.w %a0,%d4
	tst.b %d4
	jeq .L1326
	move.l #768,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d5
.L1188:
	cmp.l (%a3),%d4
	jne .L1197
.L1214:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d6
	cmp.l %d2,%d6
	jne .L1187
.L1146:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (108,%sp),%sp
	rts
.L1316:
	moveq #0,%d6
	move.w #1,%a2
	jra .L1139
.L1145:
	move.l 2(%a3),%a5
	move.l 6(%a3),%d2
	move.l 10(%a3),54(%sp)
	moveq #5,%d6
	cmp.l 54(%sp),%d6
	jcs .L1480
	cmp.b #3,63(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,63(%sp)
	and.l #255,%d3
	move.l %d3,76(%sp)
	tst.l %d2
	jne .L1481
.L1320:
	move.l #-2147483648,%d1
.L1153:
	moveq #3,%d0
	move.l %d0,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d0
	not.b %d0
	clr.b %d7
.L1281:
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1284
.L1291:
	cmp.l 54(%sp),%a6
	jeq .L1146
	move.l %a6,%d3
	addq.l #1,%d3
	moveq #11,%d0
	add.l %d0,50(%sp)
	cmp.l 76(%sp),%d3
	seq %d7
	neg.b %d7
	and.b 63(%sp),%d7
	move.l %a6,-(%sp)
	pea 36(%a4)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,%d2
	jne .L1482
	moveq #0,%d4
.L1278:
	move.l %d7,%d1
	moveq #29,%d0
	lsl.l %d0,%d1
	eor.l %d4,%d1
	bset #31,%d1
	moveq #0,%d0
	move.w %d3,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l #180,%d0
	move.l %d3,%a6
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jeq .L1291
	jra .L1284
.L1481:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d1
.L1280:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a1,%a0
	jne .L1280
	bset #31,%d1
	moveq #3,%d0
	move.l %d0,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d0
	not.b %d0
	clr.b %d7
	jra .L1281
.L1284:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1284
	lsr.l #8,%d3
	and.l #511,%d3
	move.l %d0,%a0
	add.l %d0,%a0
	move.l %a0,%d4
	add.l %a0,%d4
	add.l %d0,%d4
	lsl.l #3,%d4
	sub.l %d0,%d4
	lsl.l #3,%d4
	add.l %d0,%d4
	add.l %d4,%d3
	cmp.l 72(%sp),%d3
	jhi .L1291
	move.l %d1,(%a1)
	tst.b %d7
	jeq .L1285
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a4),%a3
	move.l 24(%a4),%d6
	move.l #__mulsi3,64(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l 72(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.w %d0,%d1
	add.w #-38,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jne .L1286
.L1289:
	cmp.w #0,%a6
	jeq .L1483
	move.l 40(%a4),%d1
	jeq .L1484
	moveq #2,%d4
	cmp.l %d1,%d4
	jcc .L1298
	move.l 36(%a4),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	move.l %d0,%a1
	subq.l #1,%a1
	move.b 2(%a0),%d0
	sub.l %d0,%a1
	add.l %a6,%a1
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %a1,%d0
	lsl.l #3,%d0
	add.l %a1,%d0
	lsl.l #4,%d0
	moveq #0,%d3
	move.b 1(%a0),%d3
	mulu.w #68,%d3
	move.l 44(%a4),%a1
	addq.l #4,%a1
	add.l %a1,%d3
	add.l %d3,%d0
	cmp.l %d1,%d0
	jhi .L1212
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1212
	move.w 52(%sp),%d1
	subq.w #5,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	pea 6.w
	pea (%a0,%d0.l)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen4icon
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l 32(%a4),%d5
	pea 528.w
	clr.l -(%sp)
	move.l %d5,-(%sp)
	jsr memset
	move.l (%a4),%d3
	move.l 4(%a4),%d0
	lea (28,%sp),%sp
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1164
	move.l %d3,%a0
	move.b 1(%a0),%d4
	moveq #0,%d6
	move.b %d4,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1165
	subq.l #4,%d0
	cmp.l %d6,%d0
	jcs .L1168
	move.w %d6,%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1168
	tst.l %d2
	jne .L1485
	move.w #1,%a0
.L1300:
	addq.b #4,%d7
	and.l #255,%d7
	move.l %d7,-(%sp)
	move.l 54(%sp),-(%sp)
	pea 16.w
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d5,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1291
.L1147:
	move.l 4(%a3),%a5
	move.l 8(%a3),%d6
	move.l 72(%sp),-(%sp)
	moveq #0,%d4
	move.b %d3,%d4
	move.l %d4,80(%sp)
	move.l %d4,-(%sp)
	moveq #0,%d0
	move.b 71(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a3),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen7buttons
	move.l %d6,78(%sp)
	lea (20,%sp),%sp
	moveq #6,%d7
	cmp.l %d6,%d7
	jcs .L1486
	addq.b #1,%d3
	move.b %d3,80(%sp)
	lea (10,%a5),%a3
	moveq #3,%d7
	move.w #3,%a6
	clr.b 57(%sp)
	move.l %d6,50(%sp)
	move.l %a4,%d6
.L1151:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 50(%sp),%a0
	jcc .L1334
.L1487:
	move.l %d7,%d1
	subq.l #2,%d1
	move.l -10(%a3),%a4
	move.l -6(%a3),%d2
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d2
	jne .L1238
	tst.b %d0
	jne .L1239
	move.l #-2147483648,%d0
	moveq #3,%d5
	clr.b 57(%sp)
.L1237:
	move.w %d7,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l (%a1),%d0
	jne .L1250
.L1266:
	lea (11,%a6),%a6
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d7,%d0
	jeq .L1146
.L1467:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 50(%sp),%a0
	jcs .L1487
.L1334:
	move.l #-2147483648,%d0
	moveq #3,%d5
	moveq #0,%d2
	move.w #1,%a4
	clr.b 57(%sp)
	move.w %d7,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l (%a1),%d0
	jeq .L1266
.L1250:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1250
	lsr.l #8,%d3
	and.l #511,%d3
	move.l %d1,%a0
	add.l %d1,%a0
	move.l %a0,%d4
	add.l %a0,%d4
	add.l %d1,%d4
	lsl.l #3,%d4
	sub.l %d1,%d4
	lsl.l #3,%d4
	add.l %d1,%d4
	add.l %d4,%d3
	cmp.l 72(%sp),%d3
	jhi .L1266
	move.l %d0,(%a1)
	tst.b 57(%sp)
	jeq .L1488
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l %d6,%a0
	move.l 28(%a0),64(%sp)
	move.l 24(%a0),%a5
	move.l %a5,-(%sp)
	move.l 68(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	add.w #-38,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	cmp.w #0,%a5
	jne .L1489
	moveq #5,%d5
.L1269:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l %d6,%a0
	move.l 32(%a0),64(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 72(%sp),-(%sp)
	jsr memset
	move.l %d6,%a1
	move.l (%a1),80(%sp)
	move.l 4(%a1),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1164
	move.l 68(%sp),%a0
	move.b 1(%a0),%d3
	moveq #0,%d4
	move.b %d3,%d4
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1165
	subq.l #4,%d0
	cmp.l %d4,%d0
	jcs .L1168
	move.w %d4,%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1168
	tst.l %d2
	jne .L1490
	move.w #1,%a0
.L1272:
	moveq #7,%d0
	and.l %d5,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l 88(%sp),-(%sp)
	move.l %d6,%a0
	pea 12(%a0)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1505:
	lea (11,%a6),%a6
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d7,%d0
	jne .L1467
	jra .L1146
.L1238:
	cmp.b #32,(%a4)
	jeq .L1240
	tst.b %d0
	jeq .L1491
	cmp.b #3,63(%sp)
	jeq .L1492
	cmp.l 58(%sp),%d1
	jcs .L1255
	moveq #0,%d0
	clr.b 57(%sp)
.L1246:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d4
.L1248:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1248
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1247:
	moveq #4,%d5
.L1494:
	move.w %d7,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l (%a1),%d0
	jeq .L1266
	jra .L1250
.L1239:
	cmp.b #3,63(%sp)
	jeq .L1493
	cmp.l 58(%sp),%d1
	jcs .L1255
	move.l #-1073741824,%d0
	clr.b 57(%sp)
	moveq #4,%d5
	jra .L1494
.L1318:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1139
.L1317:
	move.w #3,%a2
	jra .L1139
.L1488:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l %d6,%a0
	move.l 28(%a0),64(%sp)
	move.l 24(%a0),%a5
	move.l %a5,-(%sp)
	move.l 68(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	add.w #-38,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	cmp.w #0,%a5
	jeq .L1269
	move.l %a6,-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d6,%a1
	move.l 12(%a1),%d3
	add.l %d0,%d3
	moveq #0,%d4
	move.l %a4,68(%sp)
	move.l 64(%sp),%a4
.L1268:
	addq.l #1,%d4
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %a5,%d4
	jne .L1268
	move.l 68(%sp),%a4
	jra .L1269
.L1285:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a4),%d6
	move.l 24(%a4),%d5
	move.l #__mulsi3,64(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l 72(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.w %d0,%d1
	add.w #-38,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L1289
	move.l 50(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l 72(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l 12(%a4),%d3
	add.l %d0,%d3
	moveq #0,%d4
.L1293:
	addq.l #1,%d4
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jeq .L1289
	addq.l #1,%d4
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jne .L1293
	jra .L1289
.L1480:
	moveq #5,%d4
	move.l %d4,54(%sp)
	cmp.b #3,63(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,63(%sp)
	and.l #255,%d3
	move.l %d3,76(%sp)
	tst.l %d2
	jeq .L1320
	jra .L1481
.L1486:
	moveq #6,%d5
	move.l %d5,58(%sp)
	addq.b #1,%d3
	move.b %d3,80(%sp)
	lea (10,%a5),%a3
	moveq #3,%d7
	move.w #3,%a6
	clr.b 57(%sp)
	move.l %d6,50(%sp)
	move.l %a4,%d6
	jra .L1151
.L1476:
	move.l %a5,%a0
	lea (%a5,%d7.l),%a1
	move.l %d7,%d0
.L1155:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1155
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1156
	jra .L1158
.L1182:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1182
	lsr.l #8,%d5
	and.l #511,%d5
	move.l %d0,%a0
	add.l %d0,%a0
	move.l %a0,%d6
	add.l %a0,%d6
	add.l %d0,%d6
	lsl.l #3,%d6
	sub.l %d0,%d6
	lsl.l #3,%d6
	add.l %d0,%d6
	add.l %d6,%d5
	cmp.l 72(%sp),%d5
	jhi .L1183
	move.l %d1,(%a6)
	tst.b %d4
	jne .L1495
	tst.b %d3
	jeq .L1496
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 68(%sp),%a0
	move.l 28(%a0),%a4
	move.l 24(%a0),%d6
	move.l %d6,-(%sp)
	move.l %a4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jne .L1228
.L1229:
	move.b #4,100(%sp)
.L1219:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l 68(%sp),%a0
	move.l 32(%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	move.l 80(%sp),%a1
	move.l (%a1),%a0
	move.l 4(%a1),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1164
	move.b 1(%a0),%d5
	moveq #0,%d6
	move.b %d5,%d6
	move.w %d6,%d3
	mulu.w #13,%d3
	move.l %d3,%d1
	addq.l #4,%d1
	cmp.l %d0,%d1
	jhi .L1165
	sub.l %d1,%d0
	cmp.l %d6,%d0
	jcs .L1168
	cmp.l %d3,%d0
	jcs .L1168
	tst.l %d2
	jne .L1497
	move.w #1,%a0
.L1220:
	moveq #0,%d0
	move.b 100(%sp),%d0
	move.l %d0,-(%sp)
	move.l 62(%sp),%a1
	pea 2(%a1)
	clr.l -(%sp)
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	move.l 124(%sp),-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1183
.L1197:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1197
	move.l %d6,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a1
	add.l %d0,%a1
	move.l %a1,%d6
	add.l %a1,%d6
	add.l %d0,%d6
	lsl.l #3,%d6
	sub.l %d0,%d6
	lsl.l #3,%d6
	add.l %d0,%d6
	add.l %d6,%d1
	cmp.l 72(%sp),%d1
	jhi .L1214
	move.l %d4,(%a3)
	move.w %d2,%d1
	and.w #7,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	sub.w %d1,%d0
	add.w %d0,%d0
	move.w %d0,58(%sp)
	move.w %d0,%d1
	add.w #57,%d1
	move.l %d2,%d0
	lsr.l #3,%d0
	neg.w %d0
	and.w #30,%d0
	move.w %d0,68(%sp)
	add.w #12,%d0
	move.w %d0,84(%sp)
	moveq #0,%d0
	move.w %d1,%d0
	move.l %d0,%d6
	lsr.l #4,%d6
	moveq #28,%d7
	add.l %d7,%d0
	move.l %d0,%d4
	lsr.l #4,%d4
	sub.l %d6,%d4
	addq.l #1,%d4
	and.l #15,%d1
	moveq #0,%d7
	not.w %d7
	lsr.l %d1,%d7
	swap %d7
	clr.w %d7
	and.l #15,%d0
	move.l #-32768,%d1
	asr.l %d0,%d1
	or.w %d1,%d7
	move.l %d4,%d0
	add.l %d4,%d0
	move.l %d0,80(%sp)
	move.w %a0,%d1
	tst.b %d1
	jeq .L1198
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l %d7,14676036
	move.l 28(%a5),%a4
	move.l 24(%a5),%d7
	move.l %d7,-(%sp)
	move.l %a4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	sub.l 80(%sp),%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d7
	jne .L1199
	move.w 58(%sp),%d4
	add.w #58,%d4
	moveq #0,%d5
	move.w %d4,%d5
	move.l %d5,%d6
	lsr.l #4,%d6
	moveq #26,%d7
	add.l %d7,%d5
	move.l %d5,%d7
	lsr.l #4,%d7
	sub.l %d6,%d7
	addq.l #1,%d7
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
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
	move.l 28(%a5),%d4
	move.l 24(%a5),%a4
	move.l %a4,-(%sp)
	move.l %d4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d7,%a0
	add.l %d7,%a0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	cmp.w #0,%a4
	jne .L1498
.L1200:
	cmp.l 50(%sp),%d2
	jcc .L1214
	move.l 36(%a5),%a0
	move.l 40(%a5),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1211
	moveq #0,%d1
	move.b 1(%a0),%d1
	mulu.w #68,%d1
	add.l 44(%a5),%d1
	mulu.w #400,%d3
	moveq #4,%d4
	or.l %d4,%d3
	add.l %d1,%d3
	cmp.l %d0,%d3
	jhi .L1212
	sub.l %d3,%d0
	cmp.l #399,%d0
	jls .L1212
	move.w 68(%sp),%d0
	add.w #16,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w 62(%sp),%d0
	add.w #61,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	pea (%a0,%d3.l)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen4icon
	lea (16,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d6
	cmp.l %d2,%d6
	jne .L1187
	jra .L1146
.L1498:
	move.l %d0,-(%sp)
	move.w 72(%sp),%d0
	add.w #13,%d0
	moveq #63,%d1
	and.l %d0,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 12(%a5),%d5
	add.l %d0,%d5
	add.l %d6,%d6
	add.l %d6,%d5
	or.w #1728,%d7
	moveq #0,%d6
	move.l %d2,80(%sp)
.L1209:
	move.l %d6,%d2
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	and.l #7,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L1329
	move.w #1018,%d0
.L1210:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d7,14676056
	add.l %d4,%d5
	cmp.l %a4,%d6
	jne .L1209
	move.l 80(%sp),%d2
	jra .L1200
.L1199:
	move.l %d0,-(%sp)
	move.w 88(%sp),-(%sp)
	clr.w -(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 12(%a5),%d5
	add.l %d0,%d5
	move.l %d6,%d0
	add.l %d6,%d0
	add.l %d0,%d5
	or.w #1856,%d4
	move.w %d4,80(%sp)
	moveq #0,%d6
	move.l %d2,84(%sp)
	move.w 80(%sp),%d2
.L1206:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1328
	move.w #778,%d0
.L1207:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a4,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1206
	move.l 84(%sp),%d2
	move.w 58(%sp),%d4
	add.w #58,%d4
	moveq #0,%d5
	move.w %d4,%d5
	move.l %d5,%d6
	lsr.l #4,%d6
	moveq #26,%d7
	add.l %d7,%d5
	move.l %d5,%d7
	lsr.l #4,%d7
	sub.l %d6,%d7
	addq.l #1,%d7
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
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
	move.l 28(%a5),%d4
	move.l 24(%a5),%a4
	move.l %a4,-(%sp)
	move.l %d4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d7,%a0
	add.l %d7,%a0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	cmp.w #0,%a4
	jeq .L1200
	jra .L1498
.L1492:
	cmp.l 76(%sp),%a0
	jeq .L1499
.L1254:
	move.l 58(%sp),%d3
	cmp.l %d3,%d1
	jls .L1257
	move.l %d1,%d3
.L1257:
	move.l %a3,%a1
	move.l 50(%sp),%d4
	move.b 80(%sp),%d5
.L1258:
	cmp.l %d1,%d3
	jeq .L1460
	cmp.l %d1,%d4
	jeq .L1260
	move.l 4(%a1),%d0
	jeq .L1459
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1460
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d5,%d1
	jne .L1258
	move.l #536870912,%d0
	move.b #1,57(%sp)
.L1245:
	tst.l %d2
	jne .L1246
	or.l #-1073741824,%d0
	moveq #4,%d5
	jra .L1494
.L1493:
	cmp.l 76(%sp),%a0
	jne .L1254
	move.l #-536870912,%d0
	move.b #1,57(%sp)
	moveq #4,%d5
	jra .L1494
.L1477:
	move.l %d0,180(%a4)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l 28(%a4),%a6
	move.l 24(%a4),%d5
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1159
.L1163:
	move.l %d7,-(%sp)
	move.l %a5,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1500
	move.l #320,%d1
	sub.l %d0,%d1
	lsr.l #1,%d1
	moveq #15,%d0
	and.l %d1,%d0
	move.l %d0,%a6
	moveq #15,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d4,84(%sp)
	move.l #320,%d3
	sub.l %d4,%d3
.L1161:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l 32(%a4),58(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 66(%sp),-(%sp)
	jsr memset
	move.l (%a4),92(%sp)
	move.l 4(%a4),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1164
	move.l 80(%sp),%a0
	move.b 1(%a0),%d5
	moveq #0,%d4
	move.b %d5,%d4
	move.l %d4,68(%sp)
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1165
	subq.l #4,%d0
	cmp.l 68(%sp),%d0
	jcs .L1168
	move.w 70(%sp),%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1168
	tst.l %d7
	jeq .L1321
	move.l 80(%sp),%a0
	addq.l #4,%a0
	move.l %a0,100(%sp)
	move.l %a5,%d4
	add.l %d7,%d4
	tst.b %d5
	jeq .L1221
	move.b %d2,88(%sp)
	move.l %a4,96(%sp)
	move.l 80(%sp),%a4
	move.l %a3,80(%sp)
	move.l 100(%sp),%a3
.L1171:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1172
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a3,%d1.l),%d2
	lea (%a6,%d2.l),%a0
	cmp.l %a0,%d3
	jcs .L1457
	tst.b %d0
	jne .L1501
.L1174:
	addq.l #1,%a5
	lea 1(%a6,%d2.l),%a6
	cmp.l %d4,%a5
	jne .L1171
.L1457:
	move.b 88(%sp),%d2
	move.l 96(%sp),%a4
	move.l 80(%sp),%a3
	move.l %a6,%d0
	and.l #15,%d0
.L1169:
	lea (12,%a4),%a0
	move.l %a0,96(%sp)
	pea 5.w
	clr.l -(%sp)
	move.l 92(%sp),-(%sp)
	pea 12.w
	move.l %a6,%d1
	lsr.l #4,%d1
	move.l %d1,%a6
	tst.l %d0
	sne %d0
	ext.w %d0
	sub.w %d0,%a6
	move.l %a6,-(%sp)
	pea 44.w
	move.l 82(%sp),-(%sp)
	move.l %a0,-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1520:
	and.b #1,%d2
	move.b %d2,80(%sp)
	move.l 14(%a3),116(%sp)
	move.l 18(%a3),120(%sp)
	move.l 22(%a3),124(%sp)
	move.l 26(%a3),128(%sp)
	move.l 30(%a3),132(%sp)
	move.l 34(%a3),136(%sp)
	move.l 38(%a3),140(%sp)
	move.l 42(%a3),144(%sp)
	clr.l 148(%sp)
	cmp.b #1,63(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,84(%sp)
	and.l #255,%d6
	move.l %d6,88(%sp)
	lea (116,%sp),%a5
	lea (184,%a4),%a6
	moveq #12,%d1
	move.l %d1,58(%sp)
	moveq #0,%d7
	move.l %a4,68(%sp)
	jra .L1176
.L1325:
	move.l #-2147483648,%d4
	moveq #0,%d3
	moveq #1,%d5
	sub.l %a0,%a0
	cmp.l (%a3),%d4
	jeq .L1214
	jra .L1197
.L1479:
	cmp.l 76(%sp),%d2
	seq %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L1502
	move.l %d3,%d4
	tst.b %d0
	jne .L1193
	or.l #-2147482880,%d4
	moveq #1,%d5
	cmp.l (%a3),%d4
	jeq .L1214
	jra .L1197
.L1326:
	move.l #256,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d5
	jra .L1188
.L1329:
	move.w #778,%d0
	jra .L1210
.L1328:
	move.w #1018,%d0
	jra .L1207
.L1177:
	cmp.l 88(%sp),%d7
	seq %d4
	neg.b %d4
	and.b 84(%sp),%d3
	tst.l %d2
	jne .L1179
	moveq #0,%d0
.L1180:
	tst.b %d4
	jeq .L1324
	move.l #1073741824,%d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a6),%d1
	jeq .L1183
	jra .L1182
.L1502:
	move.l %d3,%d4
	tst.b %d0
	jeq .L1194
	or.w #256,%d4
.L1195:
	or.l #-2147482624,%d4
	moveq #2,%d5
.L1503:
	cmp.l (%a3),%d4
	jeq .L1214
	jra .L1197
.L1198:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l %d7,14676036
	move.l 28(%a5),88(%sp)
	move.l 24(%a5),%a4
	move.l %a4,-(%sp)
	move.l 92(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	sub.l 80(%sp),%d1
	move.w %d1,14676064
	move.w %d1,14676070
	cmp.w #0,%a4
	jeq .L1200
	move.l %d0,-(%sp)
	move.w 88(%sp),-(%sp)
	clr.w -(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 12(%a5),%d1
	add.l %d0,%d1
	move.l %d6,%d0
	add.l %d6,%d0
	move.l %d1,%d6
	add.l %d0,%d6
	or.w #1856,%d4
	move.w %d4,80(%sp)
	moveq #0,%d7
	move.l %d2,84(%sp)
	move.l %d3,92(%sp)
	move.l 88(%sp),%d2
	move.w 80(%sp),%d3
.L1204:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d7,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d5,%d0
	jne .L1327
	move.w #778,%d0
.L1205:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d3,14676056
	add.l %d2,%d6
	addq.l #1,%d7
	cmp.l %a4,%d7
	jne .L1204
	move.l 84(%sp),%d2
	move.l 92(%sp),%d3
	jra .L1200
.L1327:
	move.w #1018,%d0
	jra .L1205
.L1478:
	clr.b %d4
.L1179:
	move.l %a3,%a0
	lea (%a3,%d2.l),%a1
	move.l %d2,%d0
.L1181:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1180
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1181
	jra .L1180
.L1324:
	moveq #0,%d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a6),%d1
	jeq .L1183
	jra .L1182
.L1194:
	or.l #-2147483392,%d4
	moveq #1,%d5
	cmp.l (%a3),%d4
	jeq .L1214
	jra .L1197
.L1193:
	or.w #768,%d4
	or.l #-2147482624,%d4
	moveq #2,%d5
	jra .L1503
.L1460:
	moveq #0,%d0
.L1459:
	clr.b 57(%sp)
	jra .L1245
.L1482:
	move.l %a5,%a0
	lea (%a5,%d1.l),%a1
	move.l %d1,%d4
.L1282:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jeq .L1278
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jne .L1282
	jra .L1278
.L1255:
	move.l %d7,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 50(%sp),%d4
	move.l 58(%sp),%d3
.L1259:
	move.l 4(%a0),%d0
	jeq .L1459
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1460
	cmp.l %d1,%d3
	jeq .L1460
	lea (10,%a0),%a0
	cmp.l %d1,%d4
	jeq .L1260
	addq.l #1,%d1
	jra .L1259
.L1491:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d0
.L1242:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a1,%a0
	jne .L1242
	bset #31,%d0
	moveq #3,%d5
	clr.b 57(%sp)
	move.w %d7,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l (%a1),%d0
	jeq .L1266
	jra .L1250
.L1490:
	addq.l #4,%a0
	move.l %a0,84(%sp)
	add.l %a4,%d2
	tst.b %d3
	jeq .L1221
	move.w #6,%a5
	move.l %a3,88(%sp)
	move.l %a0,%a3
	move.l %d7,84(%sp)
	move.l %d2,%d7
	move.l %a6,92(%sp)
	move.l 68(%sp),%a6
	move.l %d6,68(%sp)
.L1273:
	move.b (%a4),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1274
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a3,%d1.l),%d2
	lea (%a5,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1461
	tst.b %d0
	jne .L1504
.L1276:
	addq.l #1,%a4
	lea 1(%a5,%d2.l),%a5
	cmp.l %d7,%a4
	jne .L1273
.L1506:
	move.l 88(%sp),%a3
	move.l 84(%sp),%d7
	move.l 92(%sp),%a6
	move.l 68(%sp),%d6
	move.l %a5,%d0
	and.l #15,%d0
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %a5,%d4
	lsr.l #4,%d4
	move.l %d4,%a0
	sub.w %d0,%a0
	moveq #7,%d0
	and.l %d5,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l 88(%sp),-(%sp)
	move.l %d6,%a0
	pea 12(%a0)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1505
.L1504:
	move.l %a5,%d6
	and.l #15,%d6
	move.l %d6,-(%sp)
	pea 44.w
	move.l %a5,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 72(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	pea (%a3,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a4
	lea 1(%a5,%d2.l),%a5
	cmp.l %d7,%a4
	jne .L1273
	jra .L1506
.L1274:
	moveq #0,%d2
	move.b 4(%a6),%d2
	move.l %a5,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jls .L1276
.L1461:
	move.l 88(%sp),%a3
	move.l 84(%sp),%d7
	move.l 92(%sp),%a6
	move.l 68(%sp),%d6
	move.l %a5,%d0
	and.l #15,%d0
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %a5,%d1
	lsr.l #4,%d1
	move.l %d1,%a0
	sub.w %d0,%a0
	moveq #7,%d0
	and.l %d5,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l 88(%sp),-(%sp)
	move.l %d6,%a0
	pea 12(%a0)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1505
.L1240:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d4
.L1243:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1243
	move.b 57(%sp),%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1507
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d5
	jra .L1494
.L1496:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 68(%sp),%a0
	move.l 28(%a0),%a4
	move.l 24(%a0),%d6
	move.l %d6,-(%sp)
	move.l %a4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L1229
	move.l 58(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 68(%sp),%a1
	move.l 12(%a1),%d4
	add.l %d0,%d4
	moveq #0,%d5
.L1233:
	move.l %d5,%d3
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1332
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1233
.L1517:
	move.b #4,100(%sp)
	jra .L1219
.L1495:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 68(%sp),%a0
	move.l 28(%a0),%a4
	move.l 24(%a0),%d6
	move.l %d6,-(%sp)
	move.l %a4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jne .L1508
	move.b #1,100(%sp)
	jra .L1219
.L1483:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l 32(%a4),58(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 66(%sp),-(%sp)
	jsr memset
	move.l (%a4),%d4
	move.l 4(%a4),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1164
	move.l %d4,%a0
	move.b 1(%a0),%d3
	moveq #0,%d6
	move.b %d3,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1165
	subq.l #4,%d0
	cmp.l %d6,%d0
	jcs .L1168
	move.w %d6,%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1168
	tst.l %d2
	jne .L1509
	moveq #1,%d0
.L1306:
	move.l 28(%a4),%d3
	move.w %d3,%d2
	moveq #15,%d1
	lsr.w %d1,%d2
	add.w %d3,%d2
	asr.w #1,%d2
	cmp.w %d2,%d0
	jge .L1312
	move.w %d0,%d2
.L1312:
	move.l 20(%a4),%d4
	move.w %d4,%d0
	cmp.w #14,%d4
	jle .L1313
	moveq #15,%d4
.L1313:
	tst.w %d2
	jle .L1291
	cmp.w #3,%d0
	jle .L1291
	move.l 12(%a4),%a5
	move.l 24(%a4),%d6
	move.l %d6,-(%sp)
	move.l %d3,-(%sp)
	move.l 72(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,%d5
	move.w %d2,%d7
	add.w %d2,%d7
	move.w %d0,%a3
	sub.w %d7,%a3
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %d7,%d0
	move.w %d0,14676068
	move.w %a3,14676064
	move.w %a3,14676070
	tst.l %d6
	jeq .L1291
	move.l %d5,%d0
	add.l %d5,%d0
	add.l %d0,%d5
	add.l %a5,%d5
	move.w %d4,%d0
	lsl.w #6,%d0
	add.w #-192,%d0
	move.w %d0,%d7
	or.w %d2,%d7
	moveq #0,%d4
	move.l 58(%sp),%a3
.L1314:
	move.l %d4,%d2
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	and.l #6,%d2
	addq.l #1,%d4
	tst.l %d2
	jne .L1349
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %a3,14676048
	move.l %d5,14676052
	move.w %d7,14676056
	add.l %d3,%d5
	cmp.l %d6,%d4
	jne .L1314
	jra .L1291
.L1485:
	addq.l #4,%a0
	move.l %a0,64(%sp)
	add.l %a5,%d2
	tst.b %d4
	jeq .L1221
	move.l %a5,%a3
	move.w #12,%a5
	move.l %d6,80(%sp)
	move.l %a6,58(%sp)
	move.l %d3,%a6
	move.l %a4,68(%sp)
	move.l %a0,%a4
.L1301:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L1302
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d3
	move.b (%a4,%d1.l),%d3
	lea (%a5,%d3.l),%a0
	cmp.w #304,%a0
	jhi .L1510
	tst.b %d0
	jne .L1511
.L1304:
	addq.l #1,%a3
	lea 1(%a5,%d3.l),%a5
	cmp.l %d2,%a3
	jne .L1301
.L1462:
	move.l 58(%sp),%a6
	move.l 68(%sp),%a4
	move.l %a5,%d0
	and.l #15,%d0
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %a5,%d4
	lsr.l #4,%d4
	move.l %d4,%a0
	sub.w %d0,%a0
	addq.b #4,%d7
	and.l #255,%d7
	move.l %d7,-(%sp)
	move.l 54(%sp),-(%sp)
	pea 16.w
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d5,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1291
.L1511:
	move.l %a5,%d6
	and.l #15,%d6
	move.l %d6,-(%sp)
	pea 44.w
	move.l %a5,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l %d5,%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l 92(%sp),%d0
	pea (%a4,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a3
	lea 1(%a5,%d3.l),%a5
	cmp.l %d2,%a3
	jne .L1301
	jra .L1462
.L1302:
	moveq #0,%d3
	move.b 4(%a6),%d3
	move.l %a5,%d0
	add.l %d3,%d0
	cmp.l #304,%d0
	jhi .L1462
	addq.l #1,%a3
	lea 1(%a5,%d3.l),%a5
	cmp.l %d2,%a3
	jne .L1301
	jra .L1462
.L1497:
	move.l %a0,%d3
	add.l %d1,%d3
	add.l %a3,%d2
	tst.b %d5
	jeq .L1221
	move.w #6,%a4
	move.l %d7,104(%sp)
	move.l %a5,46(%sp)
	move.l %d3,%a5
.L1222:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1223
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d3
	move.b (%a5,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.w #320,%a0
	jhi .L1458
	tst.b %d0
	jne .L1512
.L1225:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d2,%a3
	jne .L1222
.L1513:
	move.l 46(%sp),%a5
	move.l 104(%sp),%d7
	move.l %a4,%d0
	and.l #15,%d0
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %a4,%d6
	lsr.l #4,%d6
	move.l %d6,%a0
	sub.w %d0,%a0
	moveq #0,%d0
	move.b 100(%sp),%d0
	move.l %d0,-(%sp)
	move.l 62(%sp),%a1
	pea 2(%a1)
	clr.l -(%sp)
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	move.l 124(%sp),-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1183
.L1512:
	move.l %a4,%d7
	and.l #15,%d7
	move.l %d7,-(%sp)
	pea 44.w
	move.l %a4,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l %d4,%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	pea (%a5,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d2,%a3
	jne .L1222
	jra .L1513
.L1223:
	moveq #0,%d3
	move.b (%a5),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l #320,%d0
	jls .L1225
.L1458:
	move.l 46(%sp),%a5
	move.l 104(%sp),%d7
	move.l %a4,%d0
	and.l #15,%d0
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %a4,%d1
	lsr.l #4,%d1
	move.l %d1,%a0
	sub.w %d0,%a0
	moveq #0,%d0
	move.b 100(%sp),%d0
	move.l %d0,-(%sp)
	move.l 62(%sp),%a1
	pea 2(%a1)
	clr.l -(%sp)
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	move.l 124(%sp),-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1183
.L1499:
	move.l #536870912,%d0
	move.b #1,57(%sp)
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d4
	jra .L1248
.L1489:
	move.l %a6,-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d6,%a1
	move.l 12(%a1),%d4
	add.l %d0,%d4
	moveq #0,%d5
	move.l %a4,68(%sp)
	move.l 64(%sp),%a4
.L1270:
	move.l %d5,%d3
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1343
	move.w #1018,%d0
.L1271:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #723,14676056
	add.l %a4,%d4
	cmp.l %a5,%d5
	jne .L1270
	move.l 68(%sp),%a4
	moveq #5,%d5
	jra .L1269
.L1286:
	move.l 50(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l 72(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l 12(%a4),%d4
	add.l %d0,%d4
	moveq #0,%d5
.L1294:
	move.l %d5,%d3
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1346
.L1514:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #723,14676056
	add.l %a3,%d4
	cmp.l %d6,%d5
	jeq .L1289
.L1472:
	move.l %d5,%d3
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jeq .L1514
.L1346:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #723,14676056
	add.l %a3,%d4
	cmp.l %d6,%d5
	jne .L1472
	jra .L1289
.L1507:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d5
	move.w %d7,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l (%a1),%d0
	jeq .L1266
	jra .L1250
.L1159:
	move.l 12(%a4),%d3
	moveq #0,%d4
.L1162:
	addq.l #1,%d4
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %a6,%d3
	cmp.l %d5,%d4
	jeq .L1163
	addq.l #1,%d4
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %a6,%d3
	cmp.l %d5,%d4
	jne .L1162
	jra .L1163
.L1500:
	move.l #320,%d3
	clr.l 84(%sp)
	sub.l %a6,%a6
	jra .L1161
.L1501:
	move.l %a6,%d7
	and.l #15,%d7
	move.l %d7,-(%sp)
	pea 44.w
	move.l %a6,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 66(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l 80(%sp),%d0
	pea (%a3,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a5
	lea 1(%a6,%d2.l),%a6
	cmp.l %d4,%a5
	jne .L1171
	jra .L1457
.L1509:
	move.l %d4,%d7
	addq.l #4,%d7
	move.l %a5,%d5
	add.l %d2,%d5
	tst.b %d3
	jeq .L1221
	move.w #6,%a3
	move.l %d6,68(%sp)
	move.l %a6,%d0
	move.l %d4,%a6
	move.l %a4,%d1
	move.l %d7,%a4
	move.l %d1,%d7
	move.l %d0,%d4
.L1307:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1308
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1464
	tst.b %d0
	jne .L1515
.L1310:
	addq.l #1,%a5
	lea 1(%a3,%d2.l),%a3
	cmp.l %d5,%a5
	jne .L1307
.L1464:
	move.l %d4,%a6
	move.l %d7,%a4
	move.l %a3,%d1
	and.l #15,%d1
	tst.l %d1
	sne %d1
	ext.w %d1
	move.l %a3,%d0
	lsr.l #4,%d0
	sub.w %d1,%d0
	jra .L1306
.L1515:
	move.l %a3,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 66(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l 80(%sp),%d0
	pea (%a4,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a5
	lea 1(%a3,%d2.l),%a3
	cmp.l %d5,%a5
	jne .L1307
	jra .L1464
.L1508:
	move.l 58(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 68(%sp),%a1
	move.l 12(%a1),%d3
	add.l %d0,%d3
	moveq #0,%d4
.L1231:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1331
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %a4,%d3
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L1231
.L1518:
	move.b #1,100(%sp)
	jra .L1219
.L1228:
	move.l 58(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 68(%sp),%a1
	move.l 12(%a1),%d4
	add.l %d0,%d4
	moveq #0,%d5
.L1235:
	move.l %d5,%d3
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	subq.l #1,%d3
	jeq .L1516
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1235
.L1519:
	move.b #4,100(%sp)
	jra .L1219
.L1343:
	move.w #778,%d0
	jra .L1271
.L1172:
	moveq #0,%d2
	move.b 4(%a4),%d2
	move.l %a6,%d0
	add.l %d2,%d0
	cmp.l %d0,%d3
	jcs .L1457
	addq.l #1,%a5
	lea 1(%a6,%d2.l),%a6
	cmp.l %d4,%a5
	jne .L1171
	jra .L1457
.L1308:
	moveq #0,%d2
	move.b 4(%a6),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jhi .L1464
	addq.l #1,%a5
	lea 1(%a3,%d2.l),%a3
	cmp.l %d5,%a5
	jne .L1307
	jra .L1464
.L1332:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1233
	jra .L1517
.L1331:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %a4,%d3
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L1231
	jra .L1518
.L1516:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1235
	jra .L1519
.L1349:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %a3,14676048
	move.l %d5,14676052
	move.w %d7,14676056
	add.l %d3,%d5
	cmp.l %d6,%d4
	jne .L1314
	jra .L1291
.L1321:
	move.l %a6,%d0
	lea (12,%a4),%a0
	move.l %a0,96(%sp)
	pea 5.w
	clr.l -(%sp)
	move.l 92(%sp),-(%sp)
	pea 12.w
	move.l %a6,%d1
	lsr.l #4,%d1
	move.l %d1,%a6
	tst.l %d0
	sne %d0
	ext.w %d0
	sub.w %d0,%a6
	move.l %a6,-(%sp)
	pea 44.w
	move.l 82(%sp),-(%sp)
	move.l %a0,-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1520
.L1510:
	move.l 58(%sp),%a6
	move.l 68(%sp),%a4
	move.l %a5,%d0
	and.l #15,%d0
	tst.l %d0
	sne %d0
	ext.w %d0
	move.l %a5,%d6
	lsr.l #4,%d6
	move.l %d6,%a0
	sub.w %d0,%a0
	addq.b #4,%d7
	and.l #255,%d7
	move.l %d7,-(%sp)
	move.l 54(%sp),-(%sp)
	pea 16.w
	pea 12.w
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d5,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1291
.L1221:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_10_llvm_13529381690675716953
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1212:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1298:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1484:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1168:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1260:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1211:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1165:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1164:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List4dark, @function
f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List4dark:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1522:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1523
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	move.w #0,(%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1523
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1523
	lea 8(%a3,%d0.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1523
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1523
	lea 16(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (13,%a2),%a5
	move.l %d3,%d1
	clr.w %d1
	swap %d1
	move.w %d1,%a0
	move.w %d3,%a1
	lea (11,%a2),%a6
	cmp.l %d2,%a6
	jcc .L1523
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1523
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1523
	lea 28(%a3,%d0.l),%a5
	move.w %d1,(%a5)
	lea (17,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1523
	lea 32(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (19,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1523
	lea 36(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (21,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1523
	lea 40(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (23,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1523
	lea 44(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (25,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1523
	lea 48(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (27,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1523
	lea 52(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (29,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1523
	lea 56(%a3,%d0.l),%a0
	move.w %a1,(%a0)
	lea (31,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1523
	lea 60(%a3,%d0.l),%a0
	move.w #20992,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1523:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List4dark, .-f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List4dark
	.section	.text.f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen4dark, @function
f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664,%a0
.L1531:
.L1532:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1532
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List4dark,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1535
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1535
	move.l 36(%a5),%d1
	addq.l #4,%d1
	move.l %d1,26(%sp)
	lsr.l #1,%d0
	move.l %d0,30(%sp)
	clr.l 18(%sp)
	clr.l 22(%sp)
	move.w #16385,34(%sp)
	lea (18,%sp),%a3
	move.l %a3,-(%sp)
	clr.l -(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours,%a2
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
	jhi .L1535
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1535
	move.l 36(%a5),%d1
	addq.l #4,%d1
	move.l %d1,26(%sp)
	lsr.l #1,%d0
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
.L1535:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen4dark, .-f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen4dark
	.section	.text.f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsdngp4PdYy3V_8ami_game4playNtB11_4Play4show0EB13_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsdngp4PdYy3V_8ami_game4playNtB11_4Play4show0EB13_, @function
f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsdngp4PdYy3V_8ami_game4playNtB11_4Play4show0EB13_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1540:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1541
	move.b 2(%a1),%d0
	jeq .L1539
	moveq #0,%d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	moveq #0,%d0
.L1544:
	cmp.l %a3,%a0
	jhi .L1566
	jeq .L1546
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1548
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1546
	cmp.b #63,%d1
	jhi .L1551
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1551
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1548
	cmp.b %d3,%d1
	jeq .L1548
.L1551:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1544
	clr.b %d0
.L1542:
.L1539:
	movem.l (%sp)+,#7180
	rts
.L1548:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1539
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1546:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_2_llvm_13529381690675716953
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1566:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_4_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1541:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_1_llvm_13529381690675716953
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsdngp4PdYy3V_8ami_game4playNtB11_4Play4show0EB13_, .-f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsdngp4PdYy3V_8ami_game4playNtB11_4Play4show0EB13_
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L1568:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L1569
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L1569
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L1574
	moveq #0,%d0
	move.b 12(%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 13(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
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
.L1569:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1574:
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
.L1576:
	move.w g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+16
	clr.w %d2
	move.b %d4,%d2
	move.w %d2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN
	move.l 2(%a0),%d3
	move.l 6(%a0),-100(%a5)
	tst.l %d3
	jne .L1579
	tst.l -100(%a5)
	jeq .L1579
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
	jne .L1579
	move.l -100(%a5),%a3
	move.l 32(%a3),-96(%a5)
	move.w -94(%a5),%d0
.L1578:
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+2
	move.b 72(%a2),%d0
	cmp.b #2,%d0
	jeq .L1610
.L1582:
	move.l 74(%a2),%d1
	move.w #2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	cmp.l -96(%a5),%d1
	jne .L1583
	cmp.b #1,%d0
	jne .L1589
	move.b 73(%a2),%d0
	cmp.b %d4,%d0
	jeq .L1611
.L1589:
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
.L1581:
	move.w %d2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+14
	movem.l -132(%a5),#19580
	unlk %a5
	rts
.L1579:
	clr.w %d0
	clr.l -96(%a5)
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+2
	move.b 72(%a2),%d0
	cmp.b #2,%d0
	jne .L1582
.L1610:
	move.w #2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
.L1583:
	tst.l %d3
	jeq .L1586
	move.w #1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	clr.w %d0
.L1587:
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
	jne .L1589
.L1613:
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 22.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-66,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-66(%a5)
	jne .L1589
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 33.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-64,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-64(%a5)
	jne .L1589
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 44.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-62,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-62(%a5)
	jne .L1589
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 55.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-60,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-60(%a5)
	jne .L1589
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 66.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-58,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-58(%a5)
	jne .L1589
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 77.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-56,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-56(%a5)
	jne .L1589
	pea 512.w
	move.l -92(%a5),-(%sp)
	pea 88.w
	move.l -100(%a5),-(%sp)
	move.l %d3,-(%sp)
	lea (-54,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-54(%a5)
	jne .L1589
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
	jeq .L1601
	cmp.b #-1,%d0
	jeq .L1594
	tst.b %d0
	jeq .L1602
	moveq #3,%d0
.L1593:
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
.L1614:
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1581
.L1586:
	tst.l -100(%a5)
	jeq .L1612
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
	jne .L1590
	move.l 32(%a3),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	tst.l %d1
	jne .L1592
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
	jne .L1589
	jra .L1613
.L1611:
	move.b %d4,94(%a2)
	moveq #1,%d0
	move.w %d2,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+14
	movem.l -132(%a5),#19580
	unlk %a5
	rts
.L1612:
	move.w #0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1581
.L1590:
	move.w #0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+4
.L1592:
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
	jra .L1581
.L1601:
	moveq #2,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	jra .L1614
.L1602:
	moveq #1,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	jra .L1614
.L1594:
	move.w #0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.l -92(%a5),%a3
	moveq #0,%d0
	move.b (%a3),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 1(%a3),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a3),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a3),%d0
	cmp.l #1195462228,%d0
	jeq .L1615
.L1595:
	move.b -3(%a5),%d0
	clr.w %d1
	moveq #-1,%d3
.L1600:
	move.w %d3,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+8
	tst.w %d1
	jeq .L1596
	move.l -8(%a5),%d1
	move.w %d1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+10
	move.w -86(%a5),g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+12
	cmp.l -88(%a5),%d1
	jeq .L1616
	clr.w 72(%a2)
	move.l -96(%a5),74(%a2)
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1581
.L1615:
	moveq #0,%d0
	move.b 4(%a3),%d0
	lsl.l #8,%d0
	or.b 5(%a3),%d0
	cmp.w #3,%d0
	jne .L1595
	moveq #0,%d0
	move.b 8(%a3),%d0
	move.l %d0,-80(%a5)
	clr.l -84(%a5)
	move.l -84(%a5),%d0
	move.l -80(%a5),%d1
	rol.l #8,%d0
	rol.l #8,%d1
	move.b %d1,%d0
	clr.b %d1
	moveq #0,%d3
	move.b 7(%a3),%d3
	move.l %d3,-72(%a5)
	clr.l -76(%a5)
	move.l -76(%a5),%d5
	move.l -72(%a5),%d6
	swap %d5
	swap %d6
	move.w %d6,%d5
	clr.w %d6
	move.l %d5,%a0
	move.l %d6,%a1
	or.l %d6,%d1
	move.b 6(%a3),%d3
	lsl.w #8,%d3
	swap %d3
	clr.w %d3
	move.l %a0,%d6
	or.l %d0,%d6
	or.l %d3,%d1
	moveq #0,%d3
	move.b 12(%a3),%d3
	lsl.w #8,%d3
	swap %d3
	clr.w %d3
	moveq #0,%d0
	move.b 13(%a3),%d0
	swap %d0
	clr.w %d0
	or.l %d3,%d0
	moveq #0,%d3
	move.b 14(%a3),%d3
	lsl.l #8,%d3
	or.l %d0,%d3
	or.b 15(%a3),%d3
	or.l %d3,%d6
	move.l %d6,-8(%a5)
	move.l %d1,-4(%a5)
	move.l %d1,%d3
	lsr.l #8,%d3
	ror.w #8,%d3
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	moveq #1,%d1
	jra .L1600
.L1596:
	move.w #-1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+10
	move.w -86(%a5),g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+12
	clr.w 72(%a2)
	move.l -96(%a5),74(%a2)
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L1581
.L1616:
	clr.w %d1
	move.b %d0,%d1
	or.w #256,%d1
	move.w %d1,72(%a2)
	move.l -96(%a5),74(%a2)
	cmp.b %d4,%d0
	jne .L1589
	jra .L1611
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	.section	.text.f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCs1tRIiwyFqYU_11ami_machine5partsNtB5_4Load3ask:
	lea (-12,%sp),%sp
	movem.l #15398,-(%sp)
	move.l 44(%sp),%a2
.L1618:
	move.l 42(%a2),%d4
	move.l 50(%a2),%d2
	move.l %d2,%d0
	and.l #511,%d0
	sne %d0
	ext.w %d0
	move.l %d2,%d1
	moveq #9,%d3
	lsr.l %d3,%d1
	move.l %d1,%a5
	sub.w %d0,%a5
	pea 11.w
	move.l %d4,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	moveq #11,%d1
	sub.l %d0,%d1
	cmp.l %a5,%d1
	jcc .L1619
	move.l %d1,%a5
.L1619:
	move.l %a5,46(%a2)
	move.l %a5,%d5
	moveq #9,%d0
	lsl.l %d0,%d5
	move.l %d2,%d0
	cmp.l %d2,%d5
	jcc .L1620
	move.l %d5,%d0
.L1620:
	move.l %d0,54(%a2)
	sub.l %d0,%d2
	move.l %d2,50(%a2)
	cmp.w #0,%a5
	jeq .L1621
	move.l 58(%a2),%d1
	moveq #1,%d0
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d1,%d2
	jcs .L1622
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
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
	jne .L1635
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
.L1621:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1635:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1627
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	move.l 32(%sp),%d2
	move.l %d5,%d3
	jsr -42(%a6)
	cmp.l %d5,%d0
	jeq .L1636
.L1627:
	moveq #3,%d0
.L1626:
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
.L1637:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1636:
	st %d0
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1637
.L1622:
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
.L1639:
	move.l 78(%a2),%a1
	move.l 82(%a2),%d1
	move.l 44(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %d1,%a0
	jhi .L1641
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L1641
	lea (%a1,%a0.l),%a0
	move.b (%a0),28(%sp)
	move.b 1(%a0),29(%sp)
	move.b 2(%a0),30(%sp)
	move.b 3(%a0),%d4
	moveq #0,%d3
	move.b 4(%a0),%d3
	lsl.l #8,%d3
	or.b 5(%a0),%d3
	move.b 6(%a0),23(%sp)
	moveq #0,%d1
	move.b 8(%a0),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b 9(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	moveq #0,%d2
	move.b 10(%a0),%d2
	lsl.l #8,%d2
	or.l %d0,%d2
	or.b 11(%a0),%d2
	moveq #0,%d0
	move.b 12(%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 13(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 15(%a0),%d0
	move.l %d0,24(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	move.l 44(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1644
	tst.b 23(%sp)
	sne %d0
	neg.b %d0
	move.b 31(%sp),%d1
	eor.b #1,%d1
	and.b %d0,%d1
	move.b %d1,23(%sp)
	jeq .L1645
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
.L1642:
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1644:
	moveq #2,%d0
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1645:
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
	jra .L1642
.L1641:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5begin_llvm_10549939267945909006,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5begin_llvm_10549939267945909006, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5begin_llvm_10549939267945909006:
	link.w %a5,#-24
	movem.l #12346,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L1649:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a4
	move.l 88(%a4),-(%sp)
	move.l 84(%a4),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%a0
	move.b -6(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #5,%d1
	jeq .L1650
	cmp.b #10,%d1
	jeq .L1650
	sub.l %a1,%a1
.L1651:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L1652
	move.w %d2,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a4
	lea 104(%a4,%d0.l),%a3
	tst.l (%a3)
	jeq .L1695
.L1654:
	move.l 8(%a5),%a6
	move.b #1,360(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1659
.L1696:
	move.b -17(%a5),-23(%a5)
.L1660:
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L1650:
	move.b -2(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a1
	jeq .L1651
	move.l -16(%a5),%a0
	jra .L1651
.L1695:
	move.l %a0,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	cmp.b #8,%d1
	jeq .L1656
	cmp.b #9,%d1
	jeq .L1656
	move.l 12(%a5),%a4
	move.l 30(%a4),%a0
	move.l 26(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L1657
	move.l 12(%a5),%a6
	move.l 22(%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,30(%a6)
	tst.l %d1
	jeq .L1657
.L1692:
	move.l %d1,%d0
	add.l %a0,%d0
.L1661:
	move.l %d0,(%a3)
.L1697:
	move.l 8(%a5),%a6
	move.b #1,360(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L1696
.L1659:
	move.l 8(%a5),%a4
	move.w #1,(%a4)
	move.l %d2,2(%a4)
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L1656:
	move.l 12(%a5),%a6
	move.l 18(%a6),%a0
	move.l 14(%a6),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L1662
	move.l 12(%a5),%a6
	move.l 10(%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,18(%a6)
	tst.l %d1
	jne .L1692
.L1662:
	move.l 12(%a5),%a6
	move.l 22(%a6),%d1
	cmp.l #2097151,%d1
	jhi .L1664
	move.l 30(%a6),%a0
	move.l 26(%a6),%d3
	sub.l %a0,%d3
	cmp.l %d0,%d3
	jcs .L1664
	add.l %a0,%d0
	move.l %d0,30(%a6)
	tst.l %d1
	jne .L1692
.L1664:
	add.l 8(%a5),%d2
	move.l %d2,%a0
	move.b #2,361(%a0)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L1657:
	move.l 12(%a5),%a4
	move.l 18(%a4),%a0
	move.l 14(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L1664
	move.l 12(%a5),%a4
	move.l 10(%a4),%d1
	add.l %a0,%d0
	move.l %d0,18(%a4)
	tst.l %d1
	jeq .L1664
	move.l %d1,%d0
	add.l %a0,%d0
	move.l %d0,(%a3)
	jra .L1697
.L1652:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5begin_llvm_10549939267945909006, .-f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5begin_llvm_10549939267945909006
	.section	.text.f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step, @function
f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step:
	lea (-56,%sp),%sp
	movem.l #14374,-(%sp)
	move.l 84(%sp),%a5
.L1699:
	cmp.w #2,(%a5)
	jeq .L1729
	lea (86,%a5),%a2
	move.l %a2,36(%sp)
	move.l 66(%a5),28(%sp)
	move.l 62(%a5),%d3
	move.l 28(%sp),%d2
	sub.l %d3,%d2
	move.l 46(%a5),%d4
	seq %d0
	neg.b %d0
	move.b %d0,32(%sp)
	cmp.l #511,%d2
	jhi .L1701
	tst.b %d0
	jne .L1701
	move.b 70(%a5),%d1
	and.b #1,%d1
	cmp.l 28(%sp),%d3
	sne %d0
	ext.w %d0
	ext.l %d0
	and.l %d1,%d0
	btst #0,%d0
	jne .L1701
	move.b 28(%a5),%d1
	tst.b 99(%sp)
	jne .L1707
	cmp.b #-2,%d1
	jeq .L1757
	move.l 58(%a5),24(%sp)
	moveq #1,%d0
	sub.l 24(%sp),%d0
	move.l %d0,52(%sp)
	moveq #1,%d0
	cmp.l 24(%sp),%d0
	jcs .L1711
	move.w 54(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),56(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1713:
	cmp.b #-1,%d1
	jeq .L1716
	move.l 88(%sp),%a2
	move.l 2(%a2),32(%sp)
	move.l 6(%a2),40(%sp)
.L1717:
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
.L1718:
	move.l %a5,-(%sp)
	move.l 48(%sp),-(%sp)
	move.l 56(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	move.l 48(%sp),-(%sp)
	lea (80,%sp),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	move.b 80(%sp),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1752
	subq.l #1,%d4
	jne .L1718
	move.l %a6,%a5
	tst.b %d0
	jeq .L1719
.L1753:
	move.l 46(%a5),%d4
	move.w #768,%d2
.L1720:
	tst.l %d4
	jeq .L1725
	cmp.b #-2,28(%a5)
	jeq .L1758
.L1725:
	move.w #2,(%a5)
.L1698:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1701:
	move.l 58(%a5),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L1703
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),%d0
	add.l %d3,%d0
	move.l %d0,28(%sp)
	move.l %d2,%a6
	cmp.l 92(%sp),%d2
	jhi .L1759
	move.l 30(%a5),%a0
	move.l 34(%a5),%a1
	cmp.l 92(%sp),%d2
	sls %d1
	neg.b %d1
	move.b 32(%sp),%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jeq .L1760
.L1705:
	move.l 38(%a5),%d0
	lea (%a6,%d0.l),%a2
	move.l %a2,24(%sp)
	cmp.l %d0,%a2
	jcs .L1730
	cmp.l %a1,%a2
	jls .L1761
.L1730:
	move.w #768,%d2
	jra .L1720
.L1759:
	move.l 92(%sp),%a6
	move.l 30(%a5),%a0
	move.l 34(%a5),%a1
	cmp.l 92(%sp),%d2
	sls %d1
	neg.b %d1
	move.b 32(%sp),%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jne .L1705
	jra .L1760
.L1729:
	move.w #-255,%d2
.L1700:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1760:
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a1,-(%sp)
	move.l %a0,-(%sp)
	move.l %a6,-(%sp)
	move.l 44(%sp),-(%sp)
	move.l %a5,-(%sp)
	lea (98,%sp),%a0
	jsr f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,75(%sp)
	jeq .L1753
	move.l 76(%sp),%a6
	move.l 62(%a5),%d3
.L1723:
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jeq .L1714
	move.l 46(%a5),%d4
	move.w #-255,%d2
	jra .L1720
.L1758:
	move.l 88(%sp),%a0
	tst.l 2(%a0)
	jne .L1725
	move.l 88(%sp),%a2
	move.l 6(%a2),%a1
	moveq #4,%d0
	move.l %d0,62(%sp)
	lea (62,%sp),%a0
	move.l 62(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.w #2,(%a5)
	jra .L1698
.L1761:
	move.l %a6,-(%sp)
	move.l 32(%sp),-(%sp)
	pea (%a0,%d0.l)
	jsr memcpy
	move.l 36(%sp),38(%a5)
	lea (12,%sp),%sp
	jra .L1723
.L1752:
	move.l %d3,%d0
	move.l %d2,%d3
	move.l %a6,%a5
	move.l %d0,%d2
.L1716:
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 28(%sp),%d4
	move.w 26(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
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
.L1714:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1707:
	move.l 58(%a5),24(%sp)
	moveq #1,%d0
	sub.l 24(%sp),%d0
	move.l %d0,52(%sp)
	moveq #1,%d0
	cmp.l 24(%sp),%d0
	jcs .L1711
	move.w 54(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),56(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d1
	jne .L1713
	move.l 88(%sp),%a0
	move.l 2(%a0),32(%sp)
	jne .L1715
.L1762:
	move.l 6(%a0),40(%sp)
	moveq #4,%d1
	move.l %d1,66(%sp)
	lea (66,%sp),%a0
	move.l 40(%sp),%a1
	move.l 66(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L1716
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
	jra .L1718
.L1719:
	clr.w %d2
	move.b 25(%a6),%d2
	or.w #512,%d2
	move.l 46(%a6),%d4
	jra .L1720
.L1715:
	move.l 88(%sp),%a0
	move.b (%a0),%d1
	jra .L1713
.L1757:
	move.l 88(%sp),%a0
	tst.l 2(%a0)
	jne .L1710
	move.l 88(%sp),%a0
	move.l 6(%a0),%a1
	moveq #4,%d0
	move.l %d0,70(%sp)
	lea (70,%sp),%a0
	move.l 70(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1714
.L1710:
	move.l 58(%a5),24(%sp)
	moveq #1,%d0
	sub.l 24(%sp),%d0
	move.l %d0,52(%sp)
	moveq #1,%d1
	cmp.l 24(%sp),%d1
	jcs .L1711
	move.w 54(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),56(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 88(%sp),%a0
	move.l 2(%a0),32(%sp)
	jne .L1715
	jra .L1762
.L1703:
	pea g_anon_149a0bed34b81c0ce3f735da8130afe4_5
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1711:
	pea g_anon_149a0bed34b81c0ce3f735da8130afe4_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1764:
	moveq #0,%d0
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
	jeq .L1774
	move.b %d0,7(%sp)
.L1768:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1766:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1774:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1770
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1769
	add.l %d0,%a0
	move.b #1,361(%a0)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1766
.L1770:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1769:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_46_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006, .-f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-56(%a5)
.L1776:
	tst.w (%a2)
	jne .L1777
	move.l 84(%a2),-52(%a5)
	move.l 88(%a2),-48(%a5)
	moveq #9,%d0
	cmp.l -48(%a5),%d0
	jcc .L1778
	move.l -52(%a5),%a0
	move.b 9(%a0),%d0
	jne .L1828
.L1779:
	move.b 360(%a2),%d0
	and.b #1,%d0
	clr.b 360(%a2)
	tst.b %d0
	jeq .L1775
	move.l -56(%a5),%a0
	tst.l 2(%a0)
	jne .L1775
	move.l 6(%a0),%d0
	jeq .L1775
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
.L1777:
	clr.l -(%sp)
	pea 1024.w
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L1775
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L1800:
.L1775:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L1828:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	lea (424,%a2),%a0
	move.l %a0,-60(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	clr.l -64(%a5)
.L1781:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L1829
.L1783:
	cmp.l %d2,%d1
	jeq .L1779
.L1782:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L1781
.L1788:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_20_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1829:
	tst.b -64(%a0)
	jne .L1783
	move.l %d2,-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1801
	cmp.b #9,%d0
	jne .L1830
	btst #0,102(%a2)
	jeq .L1802
	move.b -5(%a5),%d0
	cmp.b 103(%a2),%d0
	jeq .L1803
.L1802:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L1784:
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jls .L1786
	move.b 102(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 103(%a2),-35(%a5)
	move.l -60(%a5),%a0
	add.l -64(%a5),%a0
	move.l %a0,-60(%a5)
.L1787:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L1788
	move.l -60(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-60(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L1831
.L1789:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1787
.L1786:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 356(%a2),%d0
	jcs .L1775
	move.l %d2,-(%sp)
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5begin_llvm_10549939267945909006
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L1775
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L1798
	lea (%a2,%d2.l),%a0
	tst.b 361(%a0)
	jne .L1775
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L1795:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L1830:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L1784
.L1831:
	move.l -60(%a5),%a0
	tst.b -64(%a0)
	jne .L1789
	move.l -64(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1804
	cmp.b #9,%d0
	jne .L1805
	tst.b -36(%a5)
	jeq .L1807
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L1832
.L1807:
	moveq #3,%d0
.L1792:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L1789
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1787
	jra .L1786
.L1803:
	clr.l -40(%a5)
	jra .L1784
.L1832:
	moveq #0,%d0
.L1790:
	cmp.l -40(%a5),%d0
	jge .L1792
	move.l -64(%a5),%d2
	jra .L1792
.L1801:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L1784
.L1805:
	moveq #2,%d0
	jra .L1790
.L1804:
	moveq #1,%d0
	jra .L1790
.L1798:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_44
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1778:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle, .-f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle
	.section	.text.f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open,"ax",@progbits
	.align	2
	.type	f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open, @function
f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open:
	lea (-12,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 28(%sp),%a2
.L1834:
	moveq #3,%d0
	cmp.l 32(%sp),%d0
	jcc .L1835
	moveq #0,%d0
	move.b (%a2),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 1(%a2),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a2),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a2),%d0
	cmp.l #1396790853,%d0
	jeq .L1849
.L1844:
	move.l 24(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (12,%sp),%sp
	rts
.L1839:
.L1849:
	move.l 32(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1850
.L1837:
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L1844
	moveq #11,%d0
	cmp.l 32(%sp),%d0
	jcc .L1851
	moveq #0,%d0
	move.b 8(%a2),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 9(%a2),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 10(%a2),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 11(%a2),%d0
	cmp.l 36(%sp),%d0
	jne .L1844
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.l %d0,12(%sp)
	move.w #32,%a0
	add.l %d0,%a0
	cmp.l 32(%sp),%a0
	jhi .L1844
	tst.l 12(%sp)
	jeq .L1845
	lea (32,%a2),%a1
	move.l %a1,8(%sp)
	move.l 12(%sp),%d2
	add.l %a1,%d2
	move.l %d2,16(%sp)
	move.l #-2128831035,%d0
.L1843:
	move.l 8(%sp),%a0
	move.b (%a0),%d1
	addq.l #1,8(%sp)
	and.l #255,%d1
	move.l #16777619,-(%sp)
	eor.l %d0,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 8(%sp),%a1
	cmp.l 16(%sp),%a1
	jne .L1843
.L1842:
	moveq #0,%d1
	move.b 16(%a2),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	move.l %d1,%d2
	moveq #0,%d1
	move.b 17(%a2),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d2
	moveq #0,%d1
	move.b 18(%a2),%d1
	lsl.l #8,%d1
	or.l %d2,%d1
	or.b 19(%a2),%d1
	cmp.l %d0,%d1
	jne .L1844
	moveq #0,%d0
	move.b 12(%a2),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 13(%a2),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 14(%a2),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 15(%a2),%d0
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	lea (32,%a2),%a1
	move.l %a1,4(%a0)
	move.l 12(%sp),8(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (12,%sp),%sp
	rts
.L1845:
	move.l #-2128831035,%d0
	jra .L1842
.L1851:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1835:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_35
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1850:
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
.L1853:
	tst.l 16(%a5)
	jne .L1854
	tst.l 20(%a5)
	jeq .L1854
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
.L1854:
	move.l (%a2),%a6
	move.l 4(%a2),-52(%a5)
	move.l 8(%a2),-48(%a5)
	cmp.l #511,-52(%a5)
	jls .L1855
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
	jeq .L1868
	cmp.b #-1,%d0
	jeq .L1857
	tst.b %d0
	jeq .L1869
	move.w #3,%a0
.L1856:
	move.b -37(%a5),%d1
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.b %d0,2(%a3)
	move.b %d1,3(%a3)
	move.w #2,(%a3)
.L1863:
.L1852:
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L1857:
	move.w #0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.w -46(%a5),%a0
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 1(%a6),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a6),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a6),%d0
	cmp.l #1195462228,%d0
	jeq .L1886
.L1858:
	move.w #-1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+8
	move.w #-1,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+10
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+12
.L1859:
	move.b #2,2(%a3)
	move.w #2,(%a3)
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L1869:
	move.w #1,%a0
	move.b -37(%a5),%d1
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.b %d0,2(%a3)
	move.b %d1,3(%a3)
	move.w #2,(%a3)
	jra .L1852
.L1868:
	move.w #2,%a0
	move.b -37(%a5),%d1
	move.w %a0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+6
	move.b %d0,2(%a3)
	move.b %d1,3(%a3)
	move.w #2,(%a3)
	jra .L1852
.L1886:
	moveq #0,%d0
	move.b 4(%a6),%d0
	lsl.l #8,%d0
	or.b 5(%a6),%d0
	cmp.w #3,%d0
	jne .L1858
	move.b 7(%a6),%d1
	moveq #0,%d0
	move.b %d1,%d0
	lsl.l #8,%d0
	or.b 8(%a6),%d0
	ror.w #8,%d0
	move.w %d0,%a0
	moveq #0,%d0
	move.b 12(%a6),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	move.l %d0,%d2
	moveq #0,%d0
	move.b 13(%a6),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	moveq #0,%d0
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
	jeq .L1859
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
	jeq .L1883
	cmp.b #-1,%d0
	jeq .L1861
	move.b -35(%a5),%d1
.L1864:
	lsl.w #8,%d0
	move.b %d1,%d0
	move.w %d0,2(%a3)
	move.w #2,(%a3)
.L1888:
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L1871:
	clr.l -42(%a5)
.L1883:
	clr.b -43(%a5)
.L1860:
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
	jeq .L1865
	cmp.b #-1,%d0
	jne .L1866
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l %a6,-(%sp)
	pea -24(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -20(%a5)
	jeq .L1865
	move.l -24(%a5),%d0
	cmp.b #1,-43(%a5)
	jne .L1872
	cmp.l -42(%a5),%d0
	jhi .L1872
.L1865:
	clr.w %d0
	move.b -43(%a5),%d0
	moveq #0,%d1
	move.w %d0,(%a3)
	move.l %d1,2(%a3)
	move.l -42(%a5),6(%a3)
.L1887:
	movem.l -68(%a5),#19460
	unlk %a5
	rts
.L1872:
	move.l %d0,-42(%a5)
	moveq #1,%d0
	moveq #1,%d1
	move.w %d0,(%a3)
	move.l %d1,2(%a3)
	move.l -42(%a5),6(%a3)
	jra .L1887
.L1861:
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l %a6,-(%sp)
	pea -12(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -8(%a5)
	jeq .L1871
	move.l -12(%a5),-42(%a5)
	jra .L1860
.L1866:
	move.b -33(%a5),%d1
	lsl.w #8,%d0
	move.b %d1,%d0
	move.w %d0,2(%a3)
	move.w #2,(%a3)
	jra .L1888
.L1855:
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
.L1890:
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
	jeq .L1891
	btst #0,%d3
	jeq .L1925
	or.b %d4,%d2
	and.w #255,%d2
	or.w -30(%a5),%d2
	tst.w %d2
	jeq .L1926
.L1897:
	cmp.w #1,%d3
	seq %d0
	neg.b %d0
	cmp.w #0,%a6
	jne .L1900
	tst.l 20(%a5)
	jeq .L1900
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
.L1902:
	cmp.b #-1,%d4
	jeq .L1927
.L1901:
	move.b %d4,1(%a2)
	move.b %d2,2(%a2)
	moveq #1,%d0
.L1904:
	move.b %d0,(%a2)
	movem.l -72(%a5),#17436
	unlk %a5
	rts
.L1925:
	cmp.w #0,%a6
	jne .L1895
	tst.l 20(%a5)
	jeq .L1895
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
	jra .L1902
.L1927:
	move.b %d2,%d0
	and.b #1,%d0
.L1900:
	tst.b %d0
	jeq .L1895
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L1905
	move.l -4(%a5),-52(%a5)
.L1894:
	move.l %d0,2(%a2)
	move.l -52(%a5),6(%a2)
	clr.b %d0
.L1928:
	move.b %d0,(%a2)
	movem.l -72(%a5),#17436
	unlk %a5
	rts
.L1895:
	moveq #0,%d0
	move.l %d0,2(%a2)
	move.l -52(%a5),6(%a2)
	clr.b %d0
	jra .L1928
.L1891:
	cmp.w #0,%a6
	jne .L1902
	tst.l 20(%a5)
	jeq .L1902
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
	jra .L1902
.L1926:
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
	jeq .L1897
	cmp.b #-1,%d4
	jeq .L1898
	move.b -43(%a5),%d2
	cmp.w #0,%a6
	jne .L1901
	tst.l 20(%a5)
	jeq .L1901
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
	jra .L1902
.L1898:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea -24(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	jra .L1897
.L1905:
	clr.l -52(%a5)
	move.l %d0,2(%a2)
	move.l -52(%a5),6(%a2)
	clr.b %d0
	jra .L1928
	.size	f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load, .-f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L1930:
	move.w 18(%sp),%d1
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jeq .L1932
.L1935:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1941:
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jne .L1935
.L1932:
	add.l 12(%sp),%d1
	move.l %d1,%a0
	move.l 900(%a0),%a1
	cmp.l 20(%sp),%a1
	jeq .L1936
	cmp.w #0,%a1
	sne %d2
	neg.b %d2
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1933:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b %d2,%d0
	jne .L1941
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d3
	cmp.l %d1,%d3
	jne .L1933
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1936:
	moveq #1,%d0
.L1931:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred:
	subq.l #4,%sp
	movem.l #14384,-(%sp)
	move.l 32(%sp),%d4
.L1943:
	move.w %d4,%d0
	muls.w #110,%d0
	move.l 28(%sp),%a0
	add.l %d0,%a0
	move.l 896(%a0),20(%sp)
	move.l 28(%sp),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a3
.L1944:
	cmp.l %d2,%d4
	jeq .L1947
	tst.l (%a2)
	jne .L1955
.L1947:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1944
.L1956:
	clr.b %d3
.L1946:
.L1942:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L1955:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L1947
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1942
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1944
	jra .L1956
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
.L1958:
	move.w %d4,%d0
	muls.w #110,%d0
	lea (%a3,%d0.l),%a0
	move.l 896(%a0),%d5
	move.b 2250(%a3),%d0
	cmp.b #8,%d0
	jhi .L1959
	tst.b %d0
	jeq .L1960
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1962:
	cmp.b 12(%a0),%d3
	jeq .L1963
.L1964:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L1962
.L1960:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	moveq #0,%d2
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a5
.L1966:
	cmp.l %d2,%d4
	jeq .L1968
	tst.l (%a2)
	jeq .L1968
	cmp.b #1,12(%a2)
	jeq .L1969
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L1968
.L1969:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L1968
	cmp.b 35(%sp),%d3
	jeq .L1989
.L1970:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L1957
.L1968:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1966
	clr.b %d0
.L1957:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1963:
	cmp.l 4(%a0),%d5
	jeq .L1964
	moveq #1,%d0
.L1965:
.L1990:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1989:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L1970
	cmp.b #7,%d0
	jeq .L1970
	moveq #1,%d0
	jra .L1990
.L1959:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready:
	subq.l #8,%sp
	move.l %a2,-(%sp)
.L1992:
	move.w 22(%sp),%d0
	muls.w #110,%d0
	move.l 16(%sp),%a0
	add.l %d0,%a0
	move.b 904(%a0),%d0
	move.l 900(%a0),%a1
	moveq #7,%d1
	and.l %d0,%d1
	muls.w #74,%d1
	move.l 16(%sp),%a2
	lea 16(%a2,%d1.l),%a2
	move.l %a2,8(%sp)
	moveq #0,%d1
	move.b 905(%a0),%d1
	add.l %d1,%d1
	move.w .L1995(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&10
.L1995:
	.word .L2023-.L1995
	.word .L2003-.L1995
	.word .L2002-.L1995
	.word .L2001-.L1995
	.word .L2000-.L1995
	.word .L1999-.L1995
	.word .L2021-.L1995
	.word .L1997-.L1995
	.word .L1996-.L1995
	.word .L1994-.L1995
.L2015:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L1997:
	cmp.w #0,%a1
	sne %d0
	neg.b %d0
	move.b %d0,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L2011:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b 8(%sp),%d0
	move.b %d0,7(%sp)
	jne .L2037
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2011
.L2023:
	moveq #1,%d0
.L2004:
.L1991:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2021:
	clr.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1996:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1999:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1994:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2003:
	cmp.w #0,%a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2002:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2038
	tst.b %d0
	jeq .L2023
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2010:
	cmp.l (%a0),%a1
	jeq .L2021
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2010
	moveq #1,%d0
	jra .L1991
.L2001:
	move.l 8(%sp),%a0
	cmp.w #2,(%a0)
	jeq .L2023
	move.l 8(%sp),%a0
	cmp.l 20(%a0),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2000:
	move.l 8(%sp),%a2
	cmp.b #2,59(%a2)
	jeq .L2023
	move.l 8(%sp),%a0
	move.w 56(%a0),%d1
	cmp.w 54(%a0),%d1
	sls %d0
	neg.b %d0
	cmp.l 46(%a0),%a1
	sne %d1
	neg.b %d1
	or.b %d1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2037:
	muls.w #110,%d1
	add.l #800,%d1
	add.l 16(%sp),%d1
	move.l %d1,8(%sp)
	move.l %d1,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2039
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2015
	jhi .L2016
	cmp.b #2,%d1
	jeq .L1991
.L2013:
	move.b 7(%sp),%d0
.L2040:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2016:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2013
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2039:
	clr.b 7(%sp)
	move.b 7(%sp),%d0
	jra .L2040
.L2038:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action:
	subq.l #4,%sp
	movem.l #8244,-(%sp)
	move.l 24(%sp),%a5
.L2042:
	lea (800,%a5),%a3
	move.w 30(%sp),%d0
	muls.w #110,%d0
	move.l 96(%a3,%d0.l),%d1
	lea (896,%a5),%a2
	move.l %a2,%a0
	moveq #0,%d2
.L2043:
	move.l (%a0),%d0
	jeq .L2044
	cmp.l %d1,%d0
	jeq .L2044
	cmp.b #1,12(%a0)
	jeq .L2064
.L2044:
	addq.l #1,%d2
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2043
.L2054:
	moveq #0,%d2
.L2045:
	move.b 2245(%a5),%d0
	cmp.b #7,%d0
	jhi .L2048
	and.l #255,%d0
	muls.w #74,%d0
	lea 16(%a5,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2056
	move.l 24(%a0),%d0
	cmp.l %d2,%d0
	jeq .L2049
	tst.l %d0
	jeq .L2049
.L2056:
	lea (18,%sp),%a0
.L2049:
	move.w #2,(%a0)
	movem.l (%sp)+,#11268
	addq.l #4,%sp
	rts
.L2064:
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2054
	muls.w #110,%d2
	move.l 96(%a3,%d2.l),%d2
	jeq .L2045
	sub.l %a3,%a3
.L2047:
	cmp.l 28(%sp),%a3
	jeq .L2051
	cmp.l (%a2),%d2
	jeq .L2052
.L2051:
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2047
	jra .L2045
.L2052:
	move.l %a3,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2047
	jra .L2045
.L2048:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_32
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
.L2066:
	moveq #23,%d0
	cmp.l %a1,%d0
	jcc .L2072
	moveq #0,%d0
	move.b 22(%a0),%d0
	lsl.l #8,%d0
	or.b 23(%a0),%d0
	moveq #0,%d1
	move.b 15(%sp),%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L2069
	sub.l %d0,%a1
	moveq #3,%d1
	cmp.l %a1,%d1
	jcc .L2069
	add.l %d0,%a0
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	rts
.L2072:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2069:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a1
	move.l 12(%sp),%a0
.L2074:
	moveq #17,%d0
	cmp.l 16(%sp),%d0
	jcc .L2080
	moveq #0,%d0
	move.b 16(%a0),%d0
	lsl.l #8,%d0
	or.b 17(%a0),%d0
	moveq #0,%d1
	move.b 23(%sp),%d1
	move.l %d1,%d2
	add.l %d1,%d2
	add.l %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l 16(%sp),%d0
	jhi .L2077
	move.l 16(%sp),%d2
	sub.l %d0,%d2
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L2077
	add.l %d0,%a0
	moveq #0,%d2
	move.b (%a0),%d2
	lsl.l #8,%d2
	or.b 1(%a0),%d2
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	moveq #0,%d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	move.w %d2,(%a1)
	move.w %d1,2(%a1)
	move.w %d0,4(%a1)
	move.l (%sp)+,%d2
	rts
.L2080:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2077:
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
.L2082:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2083
	move.b 1(%a5),%d3
	jne .L2093
	clr.b %d0
.L2084:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2093:
	moveq #0,%d6
	move.b %d3,%d6
	moveq #0,%d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,%a2
.L2086:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2088
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2086
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2088:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2083:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2095:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2096
	move.b 501(%a0),%d3
	moveq #0,%d0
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
	jeq .L2103
	move.b -8(%a5),%d0
.L2099:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2096:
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
.L2103:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2099
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2105:
	moveq #0,%d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2106
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2107:
	cmp.l %d0,%a1
	jeq .L2118
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2119
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2112
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2112
	cmp.b %d2,%d4
	jeq .L2120
.L2113:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2107
.L2106:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_5
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2120:
	moveq #0,%d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2113
	moveq #0,%d1
	move.b 4(%a0),%d1
	lsl.l #8,%d1
	or.b 5(%a0),%d1
	moveq #1,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2119:
	clr.w %d0
	clr.w %d1
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2112:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2118:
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
.L2122:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2128
	moveq #0,%d1
	move.b 30(%a0),%d1
	lsl.l #8,%d1
	or.b 31(%a0),%d1
	moveq #0,%d2
	move.b 19(%sp),%d2
	move.l %d2,%a1
	add.l %a1,%a1
	add.l %a1,%d1
	cmp.l %d0,%d1
	jhi .L2125
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2125
	moveq #0,%d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2128:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2125:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2130:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2131
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2131
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2131:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2136:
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
	jhi .L2137
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2138:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2139
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2140:
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2139:
	move.w %d0,%d1
	lsl.w #4,%d1
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2137:
	lsl.w #4,%d2
	jra .L2138
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.w 18(%sp),6(%sp)
.L2144:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2152
	move.b %d0,%d2
	addq.b #1,%d2
.L2148:
	add.b %d1,%d0
	and.l #31,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 6(%sp),2260(%a1)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L2152:
	cmp.b #31,%d1
	jhi .L2153
	addq.b #1,%d1
	and.b #31,%d1
	move.b %d1,2340(%a0)
	moveq #32,%d2
	moveq #31,%d0
	add.b %d1,%d0
	and.l #31,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 6(%sp),2260(%a1)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L2153:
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
	move.l 52(%sp),%d1
.L2155:
	moveq #27,%d0
	cmp.l %d1,%d0
	jcc .L2161
	moveq #0,%d0
	move.b 26(%a0),%d0
	lsl.l #8,%d0
	or.b 27(%a0),%d0
	moveq #0,%d2
	move.b 59(%sp),%d2
	mulu.w #26,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2158
	sub.l %d0,%d1
	moveq #25,%d2
	cmp.l %d1,%d2
	jcc .L2158
	add.l %d0,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.l %d0,28(%sp)
	moveq #0,%d7
	move.b 2(%a0),%d7
	lsl.l #8,%d7
	or.b 3(%a0),%d7
	moveq #0,%d6
	move.b 4(%a0),%d6
	lsl.l #8,%d6
	or.b 5(%a0),%d6
	moveq #0,%d5
	move.b 6(%a0),%d5
	lsl.l #8,%d5
	or.b 7(%a0),%d5
	moveq #0,%d4
	move.b 8(%a0),%d4
	lsl.l #8,%d4
	or.b 9(%a0),%d4
	moveq #0,%d3
	move.b 10(%a0),%d3
	lsl.l #8,%d3
	or.b 11(%a0),%d3
	moveq #0,%d2
	move.b 12(%a0),%d2
	lsl.l #8,%d2
	or.b 13(%a0),%d2
	move.b 14(%a0),24(%sp)
	move.b 15(%a0),25(%sp)
	move.b 16(%a0),26(%sp)
	move.b 17(%a0),27(%sp)
	moveq #0,%d0
	move.b 18(%a0),%d0
	lsl.l #8,%d0
	or.b 19(%a0),%d0
	move.l %d0,32(%sp)
	moveq #0,%d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	move.l %d0,36(%sp)
	moveq #0,%d1
	move.b 22(%a0),%d1
	lsl.l #8,%d1
	or.b 23(%a0),%d1
	moveq #0,%d0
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
.L2161:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2158:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
.L2163:
	moveq #29,%d0
	cmp.l 12(%sp),%d0
	jcc .L2169
	moveq #0,%d1
	move.b 28(%a0),%d1
	lsl.l #8,%d1
	or.b 29(%a0),%d1
	moveq #0,%d0
	move.b 19(%sp),%d0
	move.l %d0,%a1
	add.l %d0,%a1
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %d0,%d1
	cmp.l 12(%sp),%d1
	jhi .L2166
	move.l 12(%sp),%a1
	sub.l %d1,%a1
	moveq #5,%d2
	cmp.l %a1,%d2
	jcc .L2166
	moveq #0,%d0
	move.b (%a0,%d1.l),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	move.l %d0,%d2
	moveq #0,%d0
	move.b 1(%a0,%d1.l),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	moveq #0,%d0
	move.b 2(%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 3(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2169:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2166:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
	move.b 15(%sp),%d0
.L2171:
	cmp.b #7,%d0
	jhi .L2172
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2170
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2170
	cmp.b #3,%d1
	jeq .L2179
.L2174:
.L2170:
	moveq #1,%d0
	rts
.L2179:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
.L2172:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_42
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2181:
	move.b 2250(%a2),%d4
	moveq #0,%d2
	move.b %d4,%d2
	jeq .L2182
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard,%a4
.L2185:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	moveq #0,%d0
.L2186:
	cmp.l (%a0),%d1
	jne .L2198
	tst.b %d6
	jne .L2222
.L2198:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2186
.L2199:
	cmp.l %d2,%d3
	jeq .L2182
.L2219:
.L2184:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2185
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_22
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2222:
	moveq #0,%d1
	move.b 8(%a3),%d1
	move.l %d1,-(%sp)
	muls.w #110,%d0
	add.l #800,%d0
	pea (%a2,%d0.l)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.b %d0,10(%a3)
	cmp.l %d2,%d3
	jne .L2219
.L2182:
	moveq #3,%d5
	cmp.l 2328(%a2),%d5
	jcc .L2187
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2180
	and.l #255,%d3
	lea (672,%a2),%a1
	lsl.l #4,%d2
	add.l %a1,%d2
	lea (16,%a2),%a2
	moveq #0,%d0
.L2190:
	tst.b %d4
	jne .L2223
	clr.b %d1
.L2191:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2224
	cmp.w #2,(%a2)
	jeq .L2225
	moveq #1,%d1
.L2196:
	cmp.b 72(%a2),%d1
	jeq .L2197
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2197:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2190
.L2180:
	movem.l (%sp)+,#7420
	rts
.L2223:
	move.l %a1,%a0
.L2192:
	btst #0,14(%a0)
	jeq .L2194
	moveq #0,%d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2226
.L2194:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2192
	clr.b %d1
	jra .L2191
.L2225:
	cmp.b #2,59(%a2)
	jeq .L2196
	move.b 58(%a2),%d1
	jra .L2196
.L2226:
	moveq #2,%d1
	jra .L2191
.L2224:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2187:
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
	move.l 16(%sp),%a0
	move.l 20(%sp),%d1
.L2228:
	cmp.l %d1,%a0
	jls .L2229
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a0,%d2
	jcc .L2229
	move.b (%a1,%d1.l),%d0
	move.b (%a1,%d2.l),%d2
	move.l %d1,%d3
	addq.l #2,%d3
	cmp.l %a0,%d3
	jcc .L2229
	addq.l #3,%d1
	cmp.l %a0,%d1
	jcc .L2229
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d3,%d1
	lsl.w #8,%d0
	and.w #255,%d2
	or.w %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L2229:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on:
	lea (-36,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 90(%sp),76(%sp)
	move.w 94(%sp),78(%sp)
.L2234:
	move.l 84(%sp),%a0
	move.b 32(%a0),75(%sp)
	move.l 4(%a0),%a6
	jne .L2235
	cmp.w #0,%a6
	jeq .L2263
	move.l 84(%sp),%a0
	move.l (%a0),%a5
.L2247:
	move.l 84(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2249
.L2252:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2248:
.L2235:
	move.l 84(%sp),%a1
	move.l (%a1),%a5
	move.w 76(%sp),%a0
	move.l %a0,66(%sp)
	move.w 94(%sp),%a4
	move.w 78(%sp),%a1
	move.l %a1,70(%sp)
	clr.b 74(%sp)
	move.w #4,%a0
	sub.l %a2,%a2
.L2238:
	move.b 74(%sp),%d4
	addq.b #1,74(%sp)
	cmp.l %a0,%a6
	jls .L2239
	move.b (%a5,%a0.l),%d2
	moveq #0,%d7
	move.b %d2,%d7
	lea (2,%a0),%a1
	move.l %a1,58(%sp)
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	move.l %d0,50(%sp)
	pea -2(%a0,%d0.l)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	tst.b %d2
	jne .L2264
.L2240:
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2238
.L2265:
.L2246:
	move.b (%a5),%d0
	and.b #31,%d0
	and.l #255,%d0
	moveq #-1,%d1
	lsl.l %d0,%d1
	move.l %d1,%d0
	not.l %d0
	move.l %a2,%d2
	and.l %d2,%d0
	sne %d0
	neg.b %d0
	and.l %d2,%d1
	seq %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L2247
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2264:
	move.w %d0,%d2
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	moveq #31,%d0
	and.l %d4,%d0
	move.l %d0,62(%sp)
	move.l 58(%sp),%d6
	moveq #0,%d5
	move.l %d7,54(%sp)
	move.l %a2,%d7
.L2242:
	addq.l #1,%d5
	move.l %d6,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	move.w %d3,%a3
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d2,%a2
	move.w %d0,%d2
	move.w %a2,%d1
	cmp.w %a4,%d1
	sgt %d0
	cmp.w %a4,%d2
	sgt %d1
	cmp.b %d1,%d0
	jeq .L2243
	move.w %a3,%a3
	move.w %a2,%a2
	move.w %d2,%a0
	move.l %a0,%d4
	sub.l %a2,%d4
	move.l %d4,-(%sp)
	move.l 70(%sp),%d0
	sub.l %a3,%d0
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,46(%sp)
	move.w %d3,%a0
	move.l 70(%sp),%a1
	sub.l %a2,%a1
	move.l %a1,-(%sp)
	sub.l %a3,%a0
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d4
	jle .L2244
	cmp.l 46(%sp),%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2243:
	addq.l #4,%d6
	cmp.l 54(%sp),%d5
	jne .L2242
	move.l %d7,%a2
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2238
	jra .L2265
.L2244:
	cmp.l 46(%sp),%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2243
.L2249:
	move.l 84(%sp),%a1
	move.l 24(%a1),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a3
	lea f__RNvNtCs1svuU70v26n_9ami_rules4walk4near,%a4
	move.w 76(%sp),%d6
	move.w 78(%sp),%d7
.L2250:
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	move.l %d0,%d3
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	pea 4(%a2)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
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
	move.w %d7,-(%sp)
	clr.w -(%sp)
	move.w %d6,-(%sp)
	clr.w -(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2266
.L2251:
	addq.l #1,%d2
	addq.l #8,%a2
	cmp.l %d5,%d2
	jeq .L2252
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	move.l %d0,%d3
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	pea 4(%a2)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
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
	move.w %d7,-(%sp)
	clr.w -(%sp)
	move.w %d6,-(%sp)
	clr.w -(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	tst.b %d0
	jeq .L2251
.L2266:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2239:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2263:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_16
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 92(%sp),%a0
	move.l 104(%sp),%a1
	move.w 98(%sp),56(%sp)
	move.w 102(%sp),58(%sp)
.L2268:
	move.l 28(%a0),46(%sp)
	jeq .L2277
	move.l 24(%a0),%a3
	move.w 56(%sp),%a2
	move.l %a2,60(%sp)
	move.w 58(%sp),%a2
	move.l %a2,64(%sp)
	move.b 1(%a1),55(%sp)
	and.b #1,55(%sp)
	move.l 2(%a1),68(%sp)
	move.l 6(%a1),80(%sp)
	move.l 88(%sp),%a2
	move.l 2(%a2),50(%sp)
	move.l 6(%a2),72(%sp)
	move.w 10(%a2),78(%sp)
	move.w 12(%a2),76(%sp)
	move.l (%a0),%a5
	move.l 4(%a0),%a6
	moveq #0,%d6
	clr.w 44(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a4
	lea __mulsi3,%a2
.L2270:
	move.l %a3,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.l %d0,%d3
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	pea 4(%a3)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	move.l %d0,%d2
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.w 74(%sp),-(%sp)
	clr.w -(%sp)
	move.w 76(%sp),-(%sp)
	clr.w -(%sp)
	jsr f__RNvNtCs1svuU70v26n_9ami_rules4walk5along
	lea (24,%sp),%sp
	move.l %d0,%d7
	move.w %d4,%a0
	move.l %d0,-(%sp)
	sub.w %d5,%a0
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,%d4
	add.l #8192,%d4
	moveq #14,%d0
	lsr.l %d0,%d4
	add.w %d5,%d4
	move.w %d2,%a0
	move.l %d7,-(%sp)
	sub.w %d3,%a0
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,%d2
	add.l #8192,%d2
	moveq #14,%d0
	lsr.l %d0,%d2
	add.w %d3,%d2
	move.w %d4,%a0
	move.l %a0,%d3
	sub.l 60(%sp),%d3
	move.w %d2,%a0
	move.l %a0,%d0
	sub.l 64(%sp),%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,%d5
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	add.l %d0,%d5
	tst.b 55(%sp)
	jeq .L2271
	cmp.l 68(%sp),%d5
	jeq .L2292
	jls .L2276
.L2271:
	tst.w 44(%sp)
	jeq .L2280
	cmp.l 50(%sp),%d5
	jeq .L2293
	jcc .L2276
.L2280:
	move.l %d5,50(%sp)
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
.L2274:
.L2276:
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2270
.L2294:
	move.l 88(%sp),%a2
	move.l 50(%sp),2(%a2)
	move.l 72(%sp),6(%a2)
	move.w 78(%sp),10(%a2)
	move.w 76(%sp),12(%a2)
.L2269:
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L2292:
	cmp.l 80(%sp),%d6
	jhi .L2271
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2270
	jra .L2294
.L2293:
	cmp.l 72(%sp),%d6
	jcc .L2276
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
	jra .L2276
.L2277:
	clr.w 44(%sp)
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map7nearest
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4free:
	lea (-216,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 270(%sp),78(%sp)
	move.w 274(%sp),80(%sp)
	move.w 278(%sp),82(%sp)
	move.w 282(%sp),84(%sp)
.L2296:
	move.w 278(%sp),%d3
	move.w %d3,%a1
	move.w 270(%sp),%d5
	move.w %d5,%a2
	move.l %a2,70(%sp)
	move.l %a1,%d0
	sub.l %a2,%d0
	move.l %d0,54(%sp)
	move.w 282(%sp),%d2
	move.w %d2,%a0
	move.w 274(%sp),%d4
	move.w %d4,%a2
	move.l %a2,74(%sp)
	move.l %a0,%d0
	sub.l %a2,%d0
	move.l %d0,66(%sp)
	tst.l 54(%sp)
	jlt .L2364
	move.l 54(%sp),%d1
.L2297:
	tst.l 66(%sp)
	jlt .L2365
	move.l 66(%sp),%d0
.L2298:
	move.l %d1,58(%sp)
	cmp.l %d1,%d0
	jls .L2299
	move.l %d0,58(%sp)
.L2299:
	moveq #3,%d1
	cmp.l 58(%sp),%d1
	jcs .L2300
.L2327:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2300:
	lea (132,%sp),%a4
	pea 128.w
	clr.l -(%sp)
	move.l %a4,-(%sp)
	jsr memset
	move.l #16384,148(%sp)
	move.l 276(%sp),%a0
	move.b 32(%a0),99(%sp)
	lea (12,%sp),%sp
	tst.b 87(%sp)
	jeq .L2341
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2303
	move.w %d5,%d0
.L2303:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,50(%sp)
	cmp.w %d3,%d5
	jle .L2304
	move.w %d5,%d3
.L2304:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,88(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2305
	move.w %d4,%d0
.L2305:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,96(%sp)
	cmp.w %d2,%d4
	jle .L2306
	move.w %d4,%d2
.L2306:
	move.w %d2,%a0
	addq.l #3,%a0
	move.l %a0,124(%sp)
	move.l 264(%sp),%a2
	move.l 4(%a2),%d7
	move.l (%a2),%a6
	clr.b 86(%sp)
	move.w #4,%a0
	moveq #2,%d1
	move.l %d1,92(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a3
	move.l %d7,%a2
	move.l %a6,%a5
.L2307:
	addq.b #1,86(%sp)
	cmp.l %a0,%a2
	jls .L2308
	move.b (%a5,%a0.l),%d2
	moveq #0,%d7
	move.b %d2,%d7
	lea (2,%a0),%a1
	move.l %a1,62(%sp)
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	move.l %d0,46(%sp)
	pea -2(%a0,%d0.l)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	tst.b %d2
	jne .L2366
.L2309:
	move.l 62(%sp),%a0
	add.l 46(%sp),%a0
	move.b 87(%sp),%d0
	cmp.b 86(%sp),%d0
	jne .L2307
	moveq #32,%d1
	cmp.l 92(%sp),%d1
	jcs .L2332
	moveq #1,%d0
	cmp.l 92(%sp),%d0
	jcc .L2327
.L2302:
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
.L2328:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2329:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2335
.L2301:
.L2333:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2335
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2333
.L2335:
	cmp.l %d3,%d1
	jne .L2328
	move.l 132(%sp),%d3
	moveq #0,%d0
	move.w 94(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a4,%d4
	add.l %d0,%d4
	lea __mulsi3,%a3
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,%a4
	move.l 66(%sp),%d6
	move.l 58(%sp),%d5
	move.l 264(%sp),%d7
	move.w 78(%sp),%a5
	move.w 80(%sp),%a6
.L2330:
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jgt .L2367
.L2331:
	addq.l #4,%a2
	cmp.l %d4,%a2
	jeq .L2327
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jle .L2331
	jra .L2367
.L2365:
	move.l 74(%sp),%d0
	sub.l %a0,%d0
	jra .L2298
.L2364:
	move.l 70(%sp),%d1
	sub.l %a1,%d1
	jra .L2297
.L2341:
	moveq #2,%d0
	move.l %d0,92(%sp)
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
	jra .L2328
.L2366:
	move.w %d0,%d5
	clr.w %d0
	swap %d0
	move.l %d0,%a6
	move.l 62(%sp),%d6
	moveq #0,%d2
.L2311:
	addq.l #1,%d2
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	move.w %a6,%d3
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w %d1,%a6
	move.w %d5,%d4
	move.w %d0,%d5
	move.w %d1,%d0
	cmp.w %d1,%d3
	jle .L2313
	move.w %d3,%d0
.L2313:
	move.w %d0,%a0
	cmp.l 50(%sp),%a0
	jlt .L2312
	move.w %d1,%d0
	cmp.w %d1,%d3
	jge .L2314
	move.w %d3,%d0
.L2314:
	move.w %d0,%a0
	cmp.l 88(%sp),%a0
	jgt .L2312
	move.w %d5,%d0
	cmp.w %d5,%d4
	jle .L2315
	move.w %d4,%d0
.L2315:
	move.w %d0,%a0
	cmp.l 96(%sp),%a0
	jlt .L2312
	move.w %d5,%d0
	cmp.w %d5,%d4
	jge .L2316
	move.w %d4,%d0
.L2316:
	move.w %d0,%a0
	cmp.l 124(%sp),%a0
	jgt .L2312
	move.w %d3,%a0
	move.l %a0,104(%sp)
	move.w %d1,%a0
	sub.l 104(%sp),%a0
	move.l %a0,108(%sp)
	move.w %d4,%a1
	move.l %a1,100(%sp)
	move.w %d5,%a0
	sub.l %a1,%a0
	move.l %a0,112(%sp)
	move.l %a0,-(%sp)
	move.l 58(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,116(%sp)
	move.l 108(%sp),-(%sp)
	move.l 70(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,120(%sp)
	move.l 116(%sp),%d1
	cmp.l %d1,%d0
	jeq .L2317
	sub.l %d0,%d1
	move.l %d1,128(%sp)
	move.l 100(%sp),%a0
	sub.l 74(%sp),%a0
	move.l %a0,100(%sp)
	move.l 104(%sp),%a1
	sub.l 70(%sp),%a1
	move.l %a1,104(%sp)
	move.l %a1,-(%sp)
	move.l 116(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,112(%sp)
	move.l 100(%sp),-(%sp)
	move.l 112(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l 128(%sp)
	jlt .L2368
	move.l 112(%sp),%d1
	sub.l %d0,%d1
	move.l %d1,108(%sp)
	jmi .L2317
	cmp.l 128(%sp),%d1
	jgt .L2317
	move.l 104(%sp),-(%sp)
	move.l 70(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,104(%sp)
	move.l 100(%sp),-(%sp)
	move.l 58(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 104(%sp),%d1
	sub.l %d0,%d1
.L2336:
	tst.l %d1
	jlt .L2317
	cmp.l 128(%sp),%d1
	jhi .L2317
	cmp.l #65535,128(%sp)
	jhi .L2369
.L2323:
	moveq #31,%d0
	cmp.l 92(%sp),%d0
	jcs .L2325
	move.w 94(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,100(%sp)
	move.l 108(%sp),%d0
	moveq #14,%d1
	lsl.l %d1,%d0
	move.l 128(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	lea (132,%sp),%a0
	move.l 100(%sp),%a1
	move.l %d0,(%a0,%a1.l)
.L2325:
	addq.l #1,92(%sp)
.L2317:
	move.w 84(%sp),-(%sp)
	clr.w -(%sp)
	move.w 86(%sp),-(%sp)
	clr.w -(%sp)
	move.w 88(%sp),-(%sp)
	clr.w -(%sp)
	move.w 90(%sp),-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	jsr f__RNvNtCs1svuU70v26n_9ami_rules4walk4near
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2370
.L2312:
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2311
	jra .L2309
.L2370:
	move.w 84(%sp),-(%sp)
	clr.w -(%sp)
	move.w 86(%sp),-(%sp)
	clr.w -(%sp)
	move.w 88(%sp),-(%sp)
	clr.w -(%sp)
	move.w 90(%sp),-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	jsr f__RNvNtCs1svuU70v26n_9ami_rules4walk5along
	lea (24,%sp),%sp
	moveq #31,%d1
	cmp.l 92(%sp),%d1
	jcs .L2322
	move.w 94(%sp),%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (132,%sp),%a0
	move.l %d0,(%a0,%d1.l)
.L2322:
	addq.l #1,92(%sp)
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2311
	jra .L2309
.L2367:
	add.l %d3,%d2
	move.l %d2,%d2
	jpl .L2371
	addq.l #1,%d2
.L2371:
	asr.l #1,%d2
	move.l %d2,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	add.l #8192,%d0
	moveq #14,%d1
	lsr.l %d1,%d0
	add.w %a6,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	add.l #8192,%d0
	moveq #14,%d1
	lsr.l %d1,%d0
	add.w %a5,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l %d7,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2331
.L2332:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2368:
	sub.l 112(%sp),%d0
	move.l %d0,108(%sp)
	move.l 120(%sp),%d0
	sub.l 116(%sp),%d0
	move.l %d0,128(%sp)
	tst.l 108(%sp)
	jlt .L2317
	cmp.l 108(%sp),%d0
	jlt .L2317
	move.l 100(%sp),-(%sp)
	move.l 58(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,100(%sp)
	move.l 104(%sp),-(%sp)
	move.l 70(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 100(%sp),%d1
	sub.l %d0,%d1
	jra .L2336
.L2369:
	move.l 128(%sp),%d0
	move.l 108(%sp),%d1
.L2324:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L2324
	move.l %d0,128(%sp)
	move.l %d1,108(%sp)
	jra .L2323
.L2308:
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
	move.l 20(%sp),%a3
	move.l 24(%sp),%a2
.L2373:
	move.l (%a2),(%a3)
	move.w 4(%a2),4(%a3)
	clr.w (%a2)
	move.w (%a3),%d0
	btst #0,%d0
	jne .L2372
	move.b 18(%a2),%d0
	cmp.b #-1,%d0
	jeq .L2387
	move.b 19(%a2),15(%sp)
	moveq #0,%d1
	move.b %d0,%d1
	move.l %d1,10(%sp)
	cmp.b 15(%sp),%d0
	jne .L2388
	st %d0
.L2378:
	move.b %d0,18(%a2)
	move.l 10(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 28(%sp),%a0
	add.l 8(%a0),%d0
	move.l %d0,-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w %d1,2(%a3)
	move.w %d0,4(%a3)
	move.w #1,(%a3)
.L2380:
.L2374:
.L2372:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2387:
	move.w 6(%a2),%d0
	move.l 8(%a2),%d1
	clr.w 6(%a2)
	btst #0,%d0
	jeq .L2389
	move.w #1,(%a3)
	move.l %d1,2(%a3)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2388:
	move.l 28(%sp),%a0
	move.l 12(%a0),-(%sp)
	move.l 14(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	moveq #0,%d1
	move.b 15(%sp),%d1
	move.l 28(%sp),%a1
	add.l 16(%a1),%d1
	add.l %d1,%d0
	cmp.l 4(%a1),%d0
	jcc .L2381
	move.l (%a1),%a0
	move.b (%a0,%d0.l),%d0
	move.b %d0,18(%a2)
	move.l 10(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 28(%sp),%a0
	add.l 8(%a0),%d0
	move.l %d0,-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w %d1,2(%a3)
	move.w %d0,4(%a3)
	move.w #1,(%a3)
	jra .L2372
.L2389:
	move.l 12(%a2),(%a3)
	move.w 16(%a2),4(%a3)
	clr.w 12(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2381:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_14_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new:
	movem.l #15920,-(%sp)
	move.l 32(%sp),%a3
	move.l 36(%sp),%a2
	move.l 40(%sp),%d2
.L2391:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2398
	move.b (%a2),%d3
	add.b 1(%a2),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2398
	tst.b %d3
	jeq .L2397
	clr.b %d1
	move.w #4,%a1
.L2395:
	cmp.l %a1,%d2
	jls .L2396
	addq.b #1,%d1
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea 2(%a1,%a0.l),%a1
	cmp.b %d3,%d1
	jne .L2395
.L2394:
	moveq #0,%d5
	move.b 3(%a2),%d5
	moveq #0,%d6
	move.b 2(%a2),%d6
	move.l %d6,%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	move.l %d0,%d4
	add.l %a1,%d4
	move.w %a0,%d1
	mulu.w %d6,%d1
	move.l %d1,%d0
	addq.l #1,%d0
	and.w #65534,%d0
	add.l %d4,%d0
	move.l %a2,(%a3)
	move.l %d2,4(%a3)
	move.b %d3,32(%a3)
	move.l %a1,8(%a3)
	move.l %a0,12(%a3)
	move.l %d4,16(%a3)
	move.l %d0,20(%a3)
	add.l %d1,%d1
	add.l %d0,%d1
	move.l %d1,24(%a3)
	move.l %d5,28(%a3)
	movem.l (%sp)+,#3196
	rts
.L2397:
	move.w #4,%a1
	moveq #0,%d5
	move.b 3(%a2),%d5
	moveq #0,%d6
	move.b 2(%a2),%d6
	move.l %d6,%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	move.l %d0,%d4
	add.l %a1,%d4
	move.w %a0,%d1
	mulu.w %d6,%d1
	move.l %d1,%d0
	addq.l #1,%d0
	and.w #65534,%d0
	add.l %d4,%d0
	move.l %a2,(%a3)
	move.l %d2,4(%a3)
	move.b %d3,32(%a3)
	move.l %a1,8(%a3)
	move.l %a0,12(%a3)
	move.l %d4,16(%a3)
	move.l %d0,20(%a3)
	add.l %d1,%d1
	add.l %d0,%d1
	move.l %d1,24(%a3)
	move.l %d5,28(%a3)
	movem.l (%sp)+,#3196
	rts
.L2398:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2396:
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
.L2402:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2408
	moveq #0,%d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	moveq #0,%d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2405
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2405
	add.l %d0,%a0
	moveq #0,%d5
	move.b (%a0),%d5
	lsl.l #8,%d5
	or.b 1(%a0),%d5
	moveq #0,%d4
	move.b 2(%a0),%d4
	lsl.l #8,%d4
	or.b 3(%a0),%d4
	moveq #0,%d0
	move.b 4(%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 5(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 7(%a0),%d0
	moveq #0,%d3
	move.b 8(%a0),%d3
	lsl.l #8,%d3
	or.b 9(%a0),%d3
	move.b 10(%a0),%d6
	moveq #0,%d2
	move.b 12(%a0),%d2
	lsl.l #8,%d2
	or.b 13(%a0),%d2
	moveq #0,%d1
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
.L2408:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2405:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
.L2410:
	moveq #0,%d0
	move.b 18(%a5),%d0
	moveq #0,%d1
	move.b 19(%a5),%d1
	tst.b %d0
	jeq .L2411
	cmp.b #2,%d0
	jeq .L2412
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item
	lea (12,%sp),%sp
	st %d1
.L2414:
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
.L2412:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.w -34(%a5),%d0
	move.b -30(%a5),%d1
	lea (16,%sp),%sp
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
.L2411:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -8(%a5),%d0
	move.b -3(%a5),%d1
	lea (16,%sp),%sp
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 16(%sp),%a2
	move.l 20(%sp),%a0
	move.l 24(%sp),%a1
.L2419:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2427
	moveq #0,%d0
	move.b 28(%a0),%d0
	lsl.l #8,%d0
	or.b 29(%a0),%d0
	moveq #0,%d1
	move.b 31(%sp),%d1
	move.l %d1,%d2
	add.l %d1,%d2
	add.l %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L2422
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2422
	moveq #0,%d1
	move.b 4(%a0,%d0.l),%d1
	lsl.l #8,%d1
	or.b 5(%a0,%d0.l),%d1
	move.l %d1,%d0
	moveq #0,%d1
	move.b 35(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L2424
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2424
	add.l %d0,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.l %d0,%a1
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #8,%d1
	or.b 3(%a0),%d1
	moveq #0,%d0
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
	addq.l #4,%sp
	rts
.L2427:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2424:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_18
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2422:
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
	move.l 32(%sp),%d2
.L2429:
	moveq #25,%d0
	cmp.l %d2,%d0
	jcc .L2435
	moveq #0,%d0
	move.b 24(%a0),%d0
	lsl.l #8,%d0
	or.b 25(%a0),%d0
	moveq #0,%d3
	move.b 39(%sp),%d3
	move.l %d3,%d1
	lsl.l #3,%d1
	sub.l %d3,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2432
	sub.l %d0,%d2
	moveq #13,%d1
	cmp.l %d2,%d1
	jcc .L2432
	add.l %d0,%a0
	moveq #0,%d6
	move.b (%a0),%d6
	lsl.l #8,%d6
	or.b 1(%a0),%d6
	moveq #0,%d5
	move.b 2(%a0),%d5
	lsl.l #8,%d5
	or.b 3(%a0),%d5
	moveq #0,%d4
	move.b 4(%a0),%d4
	lsl.l #8,%d4
	or.b 5(%a0),%d4
	moveq #0,%d3
	move.b 6(%a0),%d3
	lsl.l #8,%d3
	or.b 7(%a0),%d3
	moveq #0,%d2
	move.b 8(%a0),%d2
	lsl.l #8,%d2
	or.b 9(%a0),%d2
	moveq #0,%d1
	move.b 10(%a0),%d1
	lsl.l #8,%d1
	or.b 11(%a0),%d1
	moveq #0,%d0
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
.L2435:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2432:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at:
	link.w %a5,#-20
	movem.l #14368,-(%sp)
	move.l 12(%a5),%d2
	move.l 20(%a5),%a2
.L2437:
	moveq #0,%d0
	move.b 19(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -4(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %d2,%d0
	jcc .L2438
	move.l 8(%a5),%a0
	move.b (%a0,%d0.l),%d4
	jeq .L2456
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a0
	sub.l %d0,%a0
	move.l 8(%a5),%a1
	add.l %d0,%a1
	moveq #0,%d1
	clr.l -18(%a5)
	move.w %a2,%a2
.L2443:
	cmp.l %a0,%d1
	jcc .L2442
	moveq #1,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2442
	clr.w %d2
	move.b (%a1,%d0.l),%d2
	clr.w %d0
	move.b (%a1,%d1.l),%d0
	lsl.w #8,%d0
	or.w %d0,%d2
	ext.l %d2
	lsl.l #4,%d2
	moveq #2,%d3
	or.l %d1,%d3
	cmp.l %a0,%d3
	jcc .L2442
	moveq #3,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2442
	cmp.l %d2,%a2
	jle .L2445
	addq.l #1,-18(%a5)
	addq.l #4,%d1
	cmp.l -18(%a5),%d4
	jne .L2443
	add.l %d4,%d4
	move.l %d4,%a2
	lea -2(%a2,%d4.l),%a2
	move.l %a2,%d0
	cmp.l %a0,%a2
	jcc .L2442
	moveq #1,%d1
	or.l %d0,%d1
	cmp.l %a0,%d1
	jcc .L2442
	move.b (%a1,%a2.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2436:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2456:
	move.l #256,%d0
.L2439:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2445:
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l -18(%a5)
	jeq .L2436
	move.l %d1,%d3
	subq.l #4,%d3
	cmp.l %a0,%d3
	jcc .L2442
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a0,%d4
	jcc .L2442
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d4.l),%d4
	and.w #255,%d4
	or.w %d4,%d3
	ext.l %d3
	lsl.l #4,%d3
	subq.l #2,%d1
	cmp.l %a0,%d1
	jcc .L2442
	moveq #1,%d4
	or.l %d1,%d4
	cmp.l %a0,%d4
	jcc .L2442
	cmp.l %d2,%d3
	jge .L2436
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	lsl.w #8,%d1
	move.b (%a1,%d4.l),%d4
	and.w #255,%d4
	or.w %d4,%d1
	move.w %d1,%a0
	move.l %a0,-18(%a5)
	sub.l %d3,%a2
	move.l %a2,-(%sp)
	sub.l %a0,%d0
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	sub.l %d3,%d2
	move.l %d2,-(%sp)
	move.l %d0,-(%sp)
	jsr __divsi3
	addq.l #8,%sp
	add.l -18(%a5),%d0
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2442:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2438:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_17
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers:
	link.w %a5,#-48
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-46(%a5)
	move.l 8(%a5),%a0
	move.b 15(%a5),%d1
	move.w 18(%a5),-34(%a5)
	move.w 22(%a5),-30(%a5)
.L2458:
	cmp.b #7,%d1
	jhi .L2469
	and.l #255,%d1
	move.w %d1,%d2
	muls.w #74,%d2
	lea 16(%a0,%d2.l),%a1
	move.l %a1,-42(%a5)
	move.b 70(%a1),-38(%a5)
	move.b -38(%a5),%d2
	cmp.b 2246(%a0),%d2
	jeq .L2475
.L2469:
	clr.w -42(%a5)
.L2459:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2475:
	move.l 2324(%a0),-26(%a5)
	move.l 2328(%a0),-22(%a5)
	move.l %d1,-(%sp)
	move.l -22(%a5),-(%sp)
	move.l -26(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -42(%a5),%a2
	move.w 62(%a2),-18(%a5)
	move.w -18(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -22(%a5),-(%sp)
	move.l -26(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,-26(%a5)
	moveq #0,%d0
	move.b -3(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	lea (24,%sp),%sp
	tst.l %d0
	jlt .L2476
	asr.l #4,%d0
	move.l %d0,-38(%a5)
	moveq #0,%d0
	move.b -2(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d0
	jlt .L2477
.L2461:
	asr.l #4,%d0
	move.l -42(%a5),%a2
	move.w 60(%a2),%a1
	move.w -18(%a5),%a0
	move.w -34(%a5),%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2462
	tst.w -34(%a5)
	jlt .L2470
	cmp.w #-2047,-30(%a5)
	jge .L2464
	move.l #-32768,%d1
	sub.l %a0,%d1
	move.l %d1,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	move.l #-32768,-42(%a5)
.L2465:
	move.l %d1,%a1
	add.l %d1,%a1
	cmp.l -38(%a5),%a1
	jgt .L2472
	sub.l -42(%a5),%a0
	cmp.l %d0,%a0
	sle %d1
	neg.b %d1
	tst.l -30(%a5)
	sle %d2
	neg.b %d2
	and.b %d2,%d1
	and.w #255,%d1
	move.w %d1,-42(%a5)
	move.l -38(%a5),%d1
	asr.l #4,%d1
	asr.l #4,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
.L2479:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2462:
	move.w -34(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-34(%a5)
.L2463:
	cmp.w #-2047,-30(%a5)
	jlt .L2471
.L2478:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
.L2466:
	move.l -42(%a5),%a2
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l -34(%a5),%d1
	sub.l %a1,%d1
	jpl .L2465
	move.l %a1,%d1
	sub.l -34(%a5),%d1
	jra .L2465
.L2477:
	moveq #15,%d2
	add.l %d2,%d0
	jra .L2461
.L2476:
	moveq #15,%d1
	add.l %d1,%d0
	asr.l #4,%d0
	move.l %d0,-38(%a5)
	moveq #0,%d0
	move.b -2(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d0
	jge .L2461
	jra .L2477
.L2471:
	move.l #-32768,-42(%a5)
	jra .L2466
.L2470:
	move.l #-32768,-34(%a5)
	cmp.w #-2047,-30(%a5)
	jlt .L2471
	jra .L2478
.L2472:
	clr.w -42(%a5)
	move.l -38(%a5),%d1
	asr.l #4,%d1
	asr.l #4,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	jra .L2479
.L2464:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	jra .L2465
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene:
	link.w %a5,#-56
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2481:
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
	moveq #0,%d4
	move.b %d3,%d4
	move.l %a4,-36(%a5)
	move.l %d4,%a4
.L2482:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2548
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2487:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2525
	cmp.b #-1,%d0
	jeq .L2525
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2551
.L2485:
.L2525:
.L2486:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2487
.L2548:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2552
.L2488:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2553
	tst.b %d1
	jeq .L2499
	lea (1744,%a4),%a1
	and.l #255,%d1
	add.l %a1,%d1
	clr.b %d0
.L2497:
	addq.l #1,%a1
	cmp.b #31,%d0
	jhi .L2498
	and.l #255,%d0
	lea (%a3,%d0.l),%a0
	move.b -1(%a1),188(%a0)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2498:
	cmp.l %d1,%a1
	jne .L2497
.L2499:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2554
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2500:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2501:
	cmp.l %a0,%a1
	jeq .L2555
.L2505:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2556
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2505
.L2555:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2557
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2558
	tst.b %d3
	jne .L2559
.L2510:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2524
	move.w 2234(%a4),%d2
	asr.w #4,%d2
	move.w 2236(%a4),%d1
	asr.w #4,%d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -96(%a5),#23804
	unlk %a5
	rts
.L2556:
	and.l #255,%d2
	add.l %d2,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a2
	moveq #0,%d0
	move.b 12(%a0),%d0
	lsl.l #8,%d0
	moveq #0,%d1
	move.w 8(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d0
	or.b 13(%a0),%d0
	move.l %d0,136(%a2)
	move.b 148(%a3),%d2
	addq.b #1,%d2
	move.b %d2,148(%a3)
	lea (16,%a0),%a0
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
	jra .L2501
.L2524:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -96(%a5),#23804
	unlk %a5
	rts
.L2557:
	move.b -41(%a5),%d2
	btst #0,%d2
	jeq .L2560
.L2522:
	move.b #1,-41(%a5)
	jra .L2510
.L2552:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2488
	moveq #0,%d0
	move.b -2(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	add.l %d0,%a1
	lea 72(%a3,%d0.l),%a0
	move.l %d0,%d1
	moveq #64,%d2
	cmp.l %d0,%d2
	jhi .L2561
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
.L2492:
	addq.l #1,%d0
	cmp.l -40(%a5),%a0
	jeq .L2562
	btst #0,(%a2,%d0.l)
	jeq .L2563
	st %d1
.L2503:
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2492
.L2567:
	move.l %d2,%a3
	jra .L2488
.L2551:
	move.l %d0,-56(%a5)
	move.l -48(%a5),%a0
	move.b 9(%a0),%d1
	lsl.w #8,%d4
	move.b 10(%a0),%d4
	move.w 2(%a0),-32(%a5)
	move.l 4(%a0),-52(%a5)
	addq.w #8,%d5
	asr.w #4,%d5
	move.w -2(%a0),%a1
	addq.w #8,%a1
	move.w %a1,%d0
	asr.w #4,%d0
	move.w %d0,%a1
	cmp.b #3,%d1
	jhi .L2564
	and.l #255,%d6
	lsl.l #4,%d6
	move.l -52(%a5),6(%a3,%d6.l)
	move.w %a1,10(%a3,%d6.l)
	move.w %d5,12(%a3,%d6.l)
	move.w -54(%a5),14(%a3,%d6.l)
	move.w -32(%a5),16(%a3,%d6.l)
	move.w %d4,18(%a3,%d6.l)
	move.b %d1,20(%a3,%d6.l)
	move.b 70(%a3),%d6
	addq.b #1,%d6
	jra .L2482
.L2560:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2515:
	tst.l (%a2)
	jne .L2565
.L2516:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2515
.L2566:
	clr.b -41(%a5)
	jra .L2510
.L2565:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2522
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2515
	jra .L2566
.L2559:
	lea (2196,%a4),%a2
	moveq #0,%d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2513:
	addq.l #1,%a2
	moveq #0,%d0
	move.b -1(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	cmp.b #15,%d2
	jhi .L2514
	and.l #255,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a0
	move.w -30(%a5),150(%a0)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2514:
	cmp.l %a2,%d3
	jne .L2513
	jra .L2510
.L2563:
	move.b (%a3,%d0.l),%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2492
	jra .L2567
.L2564:
	clr.b %d1
	and.l #255,%d6
	lsl.l #4,%d6
	move.l -52(%a5),6(%a3,%d6.l)
	move.w %a1,10(%a3,%d6.l)
	move.w %d5,12(%a3,%d6.l)
	move.w -54(%a5),14(%a3,%d6.l)
	move.w -32(%a5),16(%a3,%d6.l)
	move.w %d4,18(%a3,%d6.l)
	move.b %d1,20(%a3,%d6.l)
	move.b 70(%a3),%d6
	addq.b #1,%d6
	jra .L2482
.L2561:
	moveq #64,%d1
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
	jra .L2492
.L2553:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2562:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2558:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2554:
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
.L2569:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2570
	cmp.w #2,%d0
	jeq .L2571
	tst.w %d0
	jne .L2572
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2586
.L2572:
	clr.b %d0
.L2579:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2571:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2572
	cmp.b #-1,%d0
	jeq .L2572
	and.w #7,%d2
	muls.w #74,%d2
	move.l -18(%a5),%a0
	cmp.b 86(%a0,%d2.l),%d0
	seq %d0
	neg.b %d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2570:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
.L2586:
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
	jhi .L2572
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2572
	moveq #0,%d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2587
	add.l -18(%a5),%d0
	move.l %d0,%a0
	move.b 608(%a0),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2587:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2589:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2590
	tst.b %d0
	jne .L2786
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2595
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2592:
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
	jhi .L2687
.L2788:
	tst.b %d1
	jeq .L2687
	move.l #67174399,%d0
.L2588:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2590:
	cmp.w #179,-84(%a5)
	jgt .L2684
	tst.b %d0
	jne .L2684
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2595
	tst.b -118(%a5)
	jne .L2684
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2684
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2787
	move.w #-1,-100(%a5)
.L2626:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2649
	btst #0,502(%a2)
	jeq .L2783
.L2649:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l -110(%a5),%a2
	moveq #0,%d0
	move.b 2245(%a2),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	lea (-72,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	btst #0,-71(%a5)
	jeq .L2783
	move.w -100(%a5),%d0
	lsr.w #8,%d0
	tst.b %d0
	jeq .L2651
	cmp.b #2,%d0
	jhi .L2652
.L2783:
	moveq #0,%d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2786:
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
	jls .L2788
.L2687:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2688
	tst.b %d0
	jeq .L2688
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2684:
	moveq #0,%d0
	not.w %d0
.L2593:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2688:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2689
	tst.b %d0
	jeq .L2689
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2689:
	tst.b -116(%a5)
	jeq .L2600
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2684
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2661
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2789
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2600:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2602
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2790
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2787:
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
	jls .L2686
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%a0
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2628
	moveq #64,%d1
.L2628:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (607,%a2),%a2
	move.l %a2,-92(%a5)
.L2629:
	and.l #255,%d1
	move.l %d1,%a1
.L2630:
	cmp.l %d0,%a1
	jeq .L2791
	move.l %d0,%d1
	addq.l #1,%d1
	move.l -92(%a5),%a2
	btst #0,(%a2,%d1.l)
	jeq .L2792
	cmp.l %a0,%d1
	jeq .L2627
	move.l %d1,%d0
	jra .L2630
.L2651:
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
	jlt .L2783
.L2652:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2686:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2627:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2634
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2626
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2636:
.L2637:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2638
	cmp.b -118(%a5),%d0
	jne .L2637
	jra .L2626
.L2602:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2606
	tst.b %d0
	jeq .L2606
	moveq #0,%d1
.L2604:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2595
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2653
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2638:
	cmp.b #7,-116(%a5)
	jhi .L2639
	moveq #0,%d0
	move.b -116(%a5),%d0
	move.w %d0,%d1
	muls.w #74,%d1
	move.l -110(%a5),%a2
	move.w 78(%a2,%d1.l),-98(%a5)
	move.w -94(%a5),%d2
	cmp.w -98(%a5),%d2
	jle .L2793
.L2643:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2644
	move.b -118(%a5),%d0
.L2644:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2637
	jra .L2626
.L2793:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	move.l -110(%a5),-(%sp)
	lea (-78,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	tst.w -78(%a5)
	jeq .L2643
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2643
.L2792:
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
	jge .L2645
	cmp.w %d2,%d0
	jgt .L2645
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2645
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2645
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2645
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2645:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2647
	move.b -119(%a5),%d0
.L2647:
	and.l #255,%d0
	move.l %d0,%a0
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2648
	moveq #64,%d1
.L2648:
	cmp.l -122(%a5),%a0
	jeq .L2627
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	jra .L2630
.L2653:
	add.l 8(%a5),%a0
	move.l #256,%d0
	or.b 188(%a0),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2606:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2690
	tst.b %d0
	jeq .L2690
	moveq #1,%d1
	jra .L2604
.L2790:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2794
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2795:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2661:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2794:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2588
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2795
.L2789:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2664
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2665
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2666
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2667
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2690:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2691
	tst.b %d0
	jeq .L2691
	moveq #2,%d1
	jra .L2604
.L2664:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2691:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2692
	tst.b %d0
	jeq .L2692
	moveq #3,%d1
	jra .L2604
.L2665:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2692:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2693
	tst.b %d0
	jeq .L2693
	moveq #4,%d1
	jra .L2604
.L2666:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2693:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2694
	tst.b %d0
	jeq .L2694
	moveq #5,%d1
	jra .L2604
.L2667:
	move.l #393215,%d0
.L2596:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2694:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2695
	tst.b %d0
	jeq .L2695
	moveq #6,%d1
	jra .L2604
.L2695:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2696
	tst.b %d0
	jeq .L2696
	moveq #7,%d1
	jra .L2604
.L2696:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2697
	tst.b %d0
	jeq .L2697
	moveq #8,%d1
	jra .L2604
.L2697:
	tst.b -106(%a5)
	jeq .L2698
	tst.b %d0
	jeq .L2698
	moveq #9,%d1
	jra .L2604
.L2698:
	tst.b -118(%a5)
	jeq .L2699
	tst.b %d0
	jeq .L2699
	moveq #10,%d1
	jra .L2604
.L2699:
	tst.b -116(%a5)
	jeq .L2700
	tst.b %d0
	jeq .L2700
	moveq #11,%d1
	jra .L2604
.L2700:
	tst.b -114(%a5)
	jeq .L2701
	tst.b %d0
	jeq .L2701
	moveq #12,%d1
	jra .L2604
.L2701:
	tst.b -102(%a5)
	jeq .L2702
	tst.b %d0
	jeq .L2702
	moveq #13,%d1
	jra .L2604
.L2702:
	tst.b -96(%a5)
	jeq .L2703
	tst.b %d0
	jeq .L2703
	moveq #14,%d1
	jra .L2604
.L2703:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2704
	tst.b %d0
	jeq .L2704
	moveq #15,%d1
	jra .L2604
.L2704:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2634:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2595:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2639:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2791:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d4
.L2797:
	tst.l 68(%sp)
	jeq .L2796
	move.l 2240(%a1),%d3
	move.l 68(%sp),%d2
	add.l %a0,%d2
	move.l %d3,%d1
.L2805:
	addq.l #1,%a0
	cmp.l #1999,%d1
	jhi .L2806
	move.b -1(%a0),%d0
	cmp.b #32,%d0
	jcc .L2807
	moveq #32,%d0
.L2807:
	move.b %d0,(%a1,%d1.l)
	move.l 2240(%a1),%d1
	addq.l #1,%d1
	move.l %d1,2240(%a1)
.L2806:
	cmp.l %d2,%a0
	jne .L2805
	cmp.l %d1,%d3
	jcc .L2796
	move.l 2244(%a1),%d0
	moveq #39,%d2
	cmp.l %d0,%d2
	jcs .L2796
	move.l 60(%sp),%d6
	subq.l #4,%d6
	cmp.l #2000,%d1
	jhi .L2809
	move.l %d1,%a3
	sub.l %d3,%a3
	lea (%a1,%d3.l),%a0
	moveq #1,%d2
	cmp.l 60(%sp),%d2
	jcc .L2801
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	moveq #3,%d2
	cmp.l 60(%sp),%d2
	jcc .L2802
	cmp.l %d6,%d5
	jhi .L2810
.L2804:
	mulu.w #13,%d5
	cmp.l %d6,%d5
	jhi .L2810
	tst.b %d7
	jne .L2811
	cmp.w #0,%a3
	jne .L2835
.L2824:
	move.w #1,%a3
.L2812:
	move.l %a3,%d2
	add.l %d3,%d2
	move.w %d0,%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l #2000,%d0
	move.w %d3,(%a1,%d0.l)
	move.w %d2,2(%a1,%d0.l)
	move.b %d4,4(%a1,%d0.l)
	move.l 2244(%a1),%d0
	addq.l #1,%d0
	move.l %d0,2244(%a1)
	move.l 2240(%a1),%d1
	cmp.l %d2,%d1
	jls .L2796
	moveq #39,%d3
	cmp.l %d0,%d3
	jcs .L2796
.L2808:
	cmp.l #2000,%d1
	jhi .L2809
	move.l %d1,%a3
	sub.l %d2,%a3
	lea (%a1,%d2.l),%a0
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	cmp.l %d6,%d5
	jhi .L2810
	move.l %d2,%d3
	jra .L2804
.L2796:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L2811:
	cmp.w #0,%a3
	jeq .L2824
	add.l %a1,%d1
	move.l %d1,40(%sp)
	moveq #0,%d2
	clr.l 44(%sp)
	sub.l %a4,%a4
.L2815:
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jhi .L2816
.L2837:
	lea (4,%a2),%a5
.L2817:
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jhi .L2836
.L2818:
	addq.l #1,%a0
	addq.l #1,%a4
	cmp.l 40(%sp),%a0
	jeq .L2812
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jls .L2837
.L2816:
	and.l #255,%d1
	lea 4(%a2,%d1.l),%a5
	cmp.b #32,%d5
	jne .L2817
	move.l %a4,44(%sp)
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jls .L2818
.L2836:
	tst.l 44(%sp)
	jne .L2819
	move.l %a4,44(%sp)
.L2819:
	move.l 44(%sp),%a3
	cmp.w #0,%a3
	jne .L2812
	move.w #1,%a3
	jra .L2812
.L2809:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2835:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2810:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2802:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2801:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCsdngp4PdYy3V_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCsdngp4PdYy3V_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, @function
f__RINvNtCsdngp4PdYy3V_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 31(%sp),18(%sp)
	move.b 35(%sp),19(%sp)
.L2839:
	moveq #0,%d0
	move.b 27(%sp),%d0
	add.l %d0,%d0
	move.w .L2842(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L2842:
	.word .L2838-.L2842
	.word .L2848-.L2842
	.word .L2847-.L2842
	.word .L2846-.L2842
	.word .L2845-.L2842
	.word .L2844-.L2842
	.word .L2838-.L2842
	.word .L2843-.L2842
	.word .L2838-.L2842
.L2841:
.L2838:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L2844:
	pea 201.w
	pea 45.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_30_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_31_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_32_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_33_llvm_10549939267945909006,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
.L2843:
	pea 200.w
	pea 11.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_34_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_14_llvm_10549939267945909006,36(%sp)
.L2860:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
.L2848:
	pea 255.w
	pea 29.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_8_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 255.w
	pea 37.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_9_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	tst.b 18(%sp)
	jeq .L2859
	pea 203.w
	pea 20.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_11_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_12_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L2852:
	pea 206.w
	pea 11.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L2861:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_14_llvm_10549939267945909006,36(%sp)
	jra .L2860
.L2847:
	pea 201.w
	pea 16.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_15_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_16_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_17_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L2853
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_19_llvm_10549939267945909006,%d0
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
	pea g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_12_llvm_10549939267945909006,36(%sp)
.L2862:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
.L2846:
	pea 255.w
	pea 39.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_21_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_22_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_23_llvm_10549939267945909006,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
.L2845:
	pea 201.w
	pea 43.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_24_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_25_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_26_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_27_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_28_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_29_llvm_10549939267945909006,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add
.L2859:
	pea 200.w
	pea 5.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_10_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L2861
.L2853:
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_18_llvm_10549939267945909006,%d0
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
	pea g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_dbeca07917354ccd1ee811540194eea6_12_llvm_10549939267945909006,36(%sp)
	jra .L2862
	.size	f__RINvNtCsdngp4PdYy3V_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, .-f__RINvNtCsdngp4PdYy3V_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open:
	link.w %a5,#-540
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L2864:
	move.l 8(%a5),%a0
	move.b %d2,838(%a0)
	clr.b 500(%a0)
	clr.b 502(%a0)
	clr.l 524(%a0)
	clr.l 818(%a0)
	move.l 574(%a0),-516(%a5)
	move.l -516(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	move.l 8(%a5),%a0
	clr.b 632(%a0)
	tst.b %d2
	jne .L2977
.L2866:
	movem.l -580(%a5),#23804
	unlk %a5
	rts
.L2977:
	move.l 538(%a0),%a4
	lea (4,%a4),%a0
	move.l %a0,-512(%a5)
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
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
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	jsr f__RINvNtCsdngp4PdYy3V_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L2867
	cmp.b #8,%d2
	jne .L2866
	pea 255.w
	pea 18.w
	pea g_anon_14cc5f2060b043df272b8e751c3fefbe_21
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	lea (24,%sp),%sp
	moveq #2,%d0
	cmp.l 40(%a4),%d0
	jcc .L2868
	move.l 36(%a4),%a0
	move.b 2(%a0),%d4
	jeq .L2866
	and.l #255,%d4
	moveq #0,%d2
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,%a2
.L2871:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	pea 36(%a4)
	jsr (%a2)
	addq.l #8,%sp
	move.b %d2,%d3
	add.b #-77,%d3
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	lea (24,%sp),%sp
	cmp.l %d4,%d2
	jeq .L2866
	move.l %d2,-(%sp)
	addq.l #1,%d2
	pea 36(%a4)
	jsr (%a2)
	addq.l #8,%sp
	move.b %d2,%d3
	add.b #-77,%d3
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	lea (24,%sp),%sp
	cmp.l %d4,%d2
	jne .L2871
	jra .L2866
.L2867:
	lea g__RNvNtCsdngp4PdYy3V_8ami_game5check5RIGHT,%a2
	sub.l %a6,%a6
	clr.l -504(%a5)
.L2872:
	pea 14.w
	move.l %a6,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game5check5ASKED,%a0
	move.l (%a0),%d3
	move.w %a6,%d1
	clr.w %d0
	move.b %d1,%d0
	move.w %d0,%d2
	lsr.w #1,%d2
	mulu.w #18725,%d2
	clr.w %d2
	swap %d2
	lsr.w #1,%d2
	move.w %d2,%d1
	lsl.w #3,%d1
	sub.w %d2,%d1
	add.w %d1,%d1
	sub.w %d1,%d0
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game5check5ASKED,%a0
	move.l (%a0),%d2
	tst.l %d2
	jeq .L2940
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d4
	lsl.l #5,%d4
	sub.l %d0,%d4
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	add.l %d4,%d0
	move.l %d0,%d4
	lsl.l #5,%d4
	sub.l %d0,%d4
	cmp.l #-2147483648,%d3
	jne .L2874
	moveq #-1,%d5
	cmp.l %d2,%d5
	jne .L2874
	move.l %d4,%d0
	add.l %d3,%d0
	lsl.l #5,%d4
	sub.l %d0,%d4
	moveq #1,%d0
	move.l %d0,-540(%a5)
	clr.l -536(%a5)
.L2875:
	move.l %d3,-(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	lsl.l #8,%d0
	move.l %d0,-508(%a5)
	move.l %d3,%d1
	lsr.l #1,%d1
	and.l #1431655765,%d1
	move.l %d3,%d0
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
	and.l %d2,%d0
	move.l %d0,%a3
	move.l %d3,-528(%a5)
	clr.l -532(%a5)
	move.l %d2,-520(%a5)
	clr.l -524(%a5)
	move.l %d3,%d1
	moveq #12,%d5
	lsr.l %d5,%d1
	move.l %d1,-492(%a5)
	move.l %d3,%d0
	lsl.w #4,%d0
	swap %d0
	clr.w %d0
	or.l %d2,%d0
	move.l %d0,-488(%a5)
	moveq #1,%d6
	move.l %d6,-484(%a5)
	moveq #1,%d1
	or.l %d2,%d1
	move.l %d1,-480(%a5)
	move.l -480(%a5),-(%sp)
	move.l -484(%a5),-(%sp)
	move.l -488(%a5),-(%sp)
	move.l -492(%a5),-(%sp)
	jsr __muldi3
	lea (16,%sp),%sp
	move.l %d0,%d6
	move.l %d1,%d7
	move.l (%a2),-500(%a5)
	move.l -532(%a5),%d0
	move.l -528(%a5),%d1
	clr.l %d5
	addq.l #5,%d1
	addx.l %d5,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __udivdi3
	lea (16,%sp),%sp
	move.l %d1,%a1
	moveq #63,%d0
	and.l %d3,%d0
	move.l %d0,%a0
	moveq #-32,%d0
	add.l %a0,%d0
	jmi .L2880
.L2986:
	move.l %d6,%d1
	lsr.l %d0,%d1
	move.l %a1,%d5
	eor.l %d1,%d5
	move.l %d5,-496(%a5)
	move.l -524(%a5),%d0
	move.l -520(%a5),%d1
	clr.l %d5
	add.l #9,%d1
	addx.l %d5,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.l -496(%a5),%d6
	eor.l %d1,%d6
	move.l %d3,-(%sp)
	smi %d0
	ext.w %d0
	ext.l %d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	smi %d1
	ext.w %d1
	ext.l %d1
	move.l %d1,-(%sp)
	jsr __muldi3
	lea (16,%sp),%sp
	lea (-32,%a3),%a0
	cmp.w #0,%a0
	jlt .L2882
.L2987:
	move.l %a0,%d3
	asr.l %d3,%d0
	eor.l %d6,%d0
	eor.l %d4,%d0
	move.l -476(%a5),%d2
	and.l #252645135,%d2
	move.l %d2,%d1
	lsl.l #8,%d1
	add.l %d2,%d1
	move.l %d1,%d2
	swap %d2
	clr.w %d2
	add.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	swap %d1
	clr.w %d1
	move.l -536(%a5),%d2
	or.l -508(%a5),%d2
	or.l %d2,%d1
	eor.l %d1,%d0
	move.l %a3,%d1
	rol.l %d1,%d0
	move.l -540(%a5),%d5
	move.l -500(%a5),%d3
	eor.l %d3,%d5
	eor.l %d5,%d0
	moveq #1,%d4
	cmp.l %d0,%d4
	sne %d0
	ext.w %d0
	move.l -504(%a5),%a0
	sub.w %d0,%a0
	move.l %a0,-504(%a5)
	addq.l #1,%a6
	addq.l #4,%a2
	cmp.w #196,%a6
	jne .L2872
.L2988:
	moveq #0,%d3
	clr.l -536(%a5)
	move.l #memset,%d4
	lea (-160,%a5),%a0
	move.l %a0,-532(%a5)
	move.l %a4,-508(%a5)
.L2884:
	clr.l -248(%a5)
	moveq #80,%d2
	move.l %d2,-244(%a5)
	moveq #1,%d5
	move.l %d5,-240(%a5)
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
	moveq #82,%d5
	move.l %d5,-212(%a5)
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
	moveq #8,%d5
	move.l %d5,-188(%a5)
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
	moveq #28,%d5
	move.l %d5,-164(%a5)
	lea (-248,%a5),%a4
	moveq #95,%d5
	not.b %d5
	sub.l %d3,%d5
	move.l %d5,-524(%a5)
.L2885:
	move.l (%a4),%d6
	move.l 4(%a4),%d2
	pea 160.w
	clr.l -(%sp)
	pea -160(%a5)
	move.l %d4,%a0
	jsr (%a0)
	lea (-160,%a5),%a2
	lea (12,%sp),%sp
	move.l %a2,%a0
	clr.b %d0
.L2886:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L2886
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l #160,%d0
	jhi .L2888
	cmp.l %d6,%d0
	jcs .L2888
	cmp.l -524(%a5),%d2
	jhi .L2978
	lea (-160,%a5),%a3
	add.l %d2,%a3
	move.l %d3,-(%sp)
	lea (-160,%a5),%a0
	pea (%a0,%d6.l)
	move.l %a3,-(%sp)
	jsr memmove
	move.l %d3,%a6
	add.l %d2,%a6
	sub.l %d2,%d6
	lea (12,%sp),%sp
	moveq #0,%d1
.L2891:
	move.b (%a2),%d5
	cmp.l %d1,%d2
	sls %d0
	neg.b %d0
	cmp.l %d1,%a6
	shi %d7
	neg.b %d7
	and.b %d7,%d0
	and.l #255,%d0
	neg.l %d0
	and.l %d6,%d0
	add.l %d1,%d0
	eor.b %d0,%d5
	cmp.b #90,%d5
	jne .L2892
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L2891
.L2893:
	cmp.w #160,%a6
	jhi .L2979
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L2980
.L2895:
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L2885
.L2990:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L2884
	move.l -508(%a5),%a4
	move.l -536(%a5),%d0
	add.l -504(%a5),%d0
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+220
	lea stack,%a0
	moveq #0,%d0
.L2887:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L2981
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L2887
	move.w #10240,%d0
.L2900:
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a2
	move.l 14(%a2),%d0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_25,%a0
	moveq #0,%d1
.L2901:
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jne .L2902
.L2907:
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2982
.L2903:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2916
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	move.l 26(%a2),%d0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 30(%a2),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_27,%a0
	moveq #0,%d1
.L2909:
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L2910
.L2915:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2983
.L2911:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2916
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.l 8(%a5),%a0
	move.b 186(%a0),%d0
	and.b #7,%d0
	and.l #7,%d0
	add.l %d0,%d0
	move.l %d0,%a2
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a2
	move.w 168(%a2),%d3
	move.w 152(%a2),%d1
	clr.l -260(%a5)
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_28,%a1
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_28+38,%d4
	lea (24,%sp),%sp
	moveq #0,%d0
.L2917:
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L2918
	lea (%a5,%d0.l),%a0
	move.b (%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2918:
	addq.l #1,%a1
	cmp.l %d4,%a1
	jne .L2917
	tst.w %d1
	jne .L2919
	moveq #1,%d1
.L2919:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	mulu.w #50,%d3
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L2916
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w 184(%a2),%d1
	move.w g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+226,%d0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_29,%a0
	moveq #0,%d1
.L2920:
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L2921
.L2926:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2984
.L2922:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2916
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.l 8(%a5),%a0
	move.l 534(%a0),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5count
	move.w g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+222,%a0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_33,-352(%a5)
	moveq #14,%d7
	move.l %d7,-348(%a5)
	moveq #0,%d0
	move.w %a0,%d0
	move.l %d0,-344(%a5)
	clr.l -260(%a5)
	lea (-376,%a5),%a2
	lea (36,%a2),%a6
	lea (28,%sp),%sp
.L2927:
	move.l 4(%a2),%d0
	jne .L2928
.L2932:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	lea (12,%a2),%a2
	addq.l #8,%sp
	cmp.l %a2,%a6
	jne .L2927
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L2916
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+220,%d1
	move.w g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+224,%d0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_34,%a0
	moveq #0,%d1
.L2933:
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L2934
.L2939:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2985
.L2935:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2916
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	lea (24,%sp),%sp
	movem.l -580(%a5),#23804
	unlk %a5
	rts
.L2940:
	clr.l -540(%a5)
	moveq #0,%d4
	moveq #32,%d7
	move.l %d7,-536(%a5)
.L2873:
	tst.l %d3
	jne .L2875
	move.l #8192,-508(%a5)
	move.l %d3,%d1
	lsr.l #1,%d1
	and.l #1431655765,%d1
	move.l %d3,%d0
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
	and.l %d2,%d0
	move.l %d0,%a3
	move.l %d3,-528(%a5)
	clr.l -532(%a5)
	move.l %d2,-520(%a5)
	clr.l -524(%a5)
	move.l %d3,%d1
	moveq #12,%d5
	lsr.l %d5,%d1
	move.l %d1,-492(%a5)
	move.l %d3,%d0
	lsl.w #4,%d0
	swap %d0
	clr.w %d0
	or.l %d2,%d0
	move.l %d0,-488(%a5)
	moveq #1,%d6
	move.l %d6,-484(%a5)
	moveq #1,%d1
	or.l %d2,%d1
	move.l %d1,-480(%a5)
	move.l -480(%a5),-(%sp)
	move.l -484(%a5),-(%sp)
	move.l -488(%a5),-(%sp)
	move.l -492(%a5),-(%sp)
	jsr __muldi3
	lea (16,%sp),%sp
	move.l %d0,%d6
	move.l %d1,%d7
	move.l (%a2),-500(%a5)
	move.l -532(%a5),%d0
	move.l -528(%a5),%d1
	clr.l %d5
	addq.l #5,%d1
	addx.l %d5,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __udivdi3
	lea (16,%sp),%sp
	move.l %d1,%a1
	moveq #63,%d0
	and.l %d3,%d0
	move.l %d0,%a0
	moveq #-32,%d0
	add.l %a0,%d0
	jpl .L2986
.L2880:
	moveq #31,%d1
	sub.l %a0,%d1
	move.l %d6,%d0
	add.l %d0,%d0
	lsl.l %d1,%d0
	move.l %d7,%d1
	move.l %a0,%d5
	lsr.l %d5,%d1
	add.l %d0,%d1
	move.l %a1,%d5
	eor.l %d1,%d5
	move.l %d5,-496(%a5)
	move.l -524(%a5),%d0
	move.l -520(%a5),%d1
	clr.l %d5
	add.l #9,%d1
	addx.l %d5,%d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.l -496(%a5),%d6
	eor.l %d1,%d6
	move.l %d3,-(%sp)
	smi %d0
	ext.w %d0
	ext.l %d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	smi %d1
	ext.w %d1
	ext.l %d1
	move.l %d1,-(%sp)
	jsr __muldi3
	lea (16,%sp),%sp
	lea (-32,%a3),%a0
	cmp.w #0,%a0
	jge .L2987
.L2882:
	add.l %d0,%d0
	moveq #31,%d3
	sub.l %a3,%d3
	move.l %d0,%d2
	lsl.l %d3,%d2
	move.l %d1,%d0
	move.l %a3,%d5
	lsr.l %d5,%d0
	add.l %d2,%d0
	eor.l %d6,%d0
	eor.l %d4,%d0
	move.l -476(%a5),%d2
	and.l #252645135,%d2
	move.l %d2,%d1
	lsl.l #8,%d1
	add.l %d2,%d1
	move.l %d1,%d2
	swap %d2
	clr.w %d2
	add.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	swap %d1
	clr.w %d1
	move.l -536(%a5),%d2
	or.l -508(%a5),%d2
	or.l %d2,%d1
	eor.l %d1,%d0
	move.l %a3,%d1
	rol.l %d1,%d0
	move.l -540(%a5),%d5
	move.l -500(%a5),%d3
	eor.l %d3,%d5
	eor.l %d5,%d0
	moveq #1,%d4
	cmp.l %d0,%d4
	sne %d0
	ext.w %d0
	move.l -504(%a5),%a0
	sub.w %d0,%a0
	move.l %a0,-504(%a5)
	addq.l #1,%a6
	addq.l #4,%a2
	cmp.w #196,%a6
	jne .L2872
	jra .L2988
.L2874:
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	jsr __divsi3
	addq.l #8,%sp
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,%d4
	lsl.l #5,%d4
	sub.l %d1,%d4
	move.w %d3,%d5
	moveq #-1,%d1
	cmp.l %d2,%d1
	jeq .L2876
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d3,%d1
	sub.l %d0,%d1
	add.l %d1,%d4
	move.w %d2,%d0
	or.w #1,%d0
	and.l #0xFFFF,%d5
	divu.w %d0,%d5
	and.l #65535,%d5
	cmp.w #-1,%d0
	jeq .L2877
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w %d3,%a0
	move.l %a0,-(%sp)
	jsr __modsi3
	addq.l #8,%sp
	add.l %d0,%d5
.L2877:
	eor.l %d5,%d4
	move.l %d2,%d5
	lsr.l #5,%d5
	moveq #1,%d0
	and.l %d5,%d0
	move.l %d0,-540(%a5)
	move.l %d2,%d0
	neg.l %d0
	and.l %d2,%d0
	move.l %d0,-(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	moveq #31,%d5
	sub.l %d0,%d5
	move.l %d5,-536(%a5)
	jra .L2873
.L2876:
	cmp.w #-1,%d3
	seq %d5
	ext.w %d5
	ext.l %d5
	neg.l %d5
	eor.l %d5,%d4
	move.l %d2,%d5
	lsr.l #5,%d5
	moveq #1,%d0
	and.l %d5,%d0
	move.l %d0,-540(%a5)
	move.l %d2,%d0
	neg.l %d0
	and.l %d2,%d0
	move.l %d0,-(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	moveq #31,%d5
	sub.l %d0,%d5
	move.l %d5,-536(%a5)
	jra .L2873
.L2980:
	move.l %a3,%d1
	add.l %d3,%d1
.L2896:
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jne .L2989
.L2897:
	addq.l #1,%a3
	cmp.l %d1,%a3
	jeq .L2895
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jeq .L2897
.L2989:
	addq.l #1,-536(%a5)
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L2885
	jra .L2990
.L2892:
	addq.l #1,-536(%a5)
	jra .L2893
.L2981:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a2
	move.l 14(%a2),%d0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_25,%a0
	moveq #0,%d1
	jra .L2901
.L2902:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2905:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L2906
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2906:
	cmp.l %d1,%a0
	jne .L2905
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2903
.L2982:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jeq .L2907
	jra .L2902
.L2910:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2913:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L2914
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2914:
	cmp.l %d1,%a0
	jne .L2913
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2911
.L2983:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L2915
	jra .L2910
.L2921:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2924:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L2925
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2925:
	cmp.l %d1,%a0
	jne .L2924
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2922
.L2984:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L2926
	jra .L2921
.L2928:
	move.l (%a2),%a1
	move.l %a1,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2930:
	addq.l #1,%a1
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L2931
	lea (%a5,%d0.l),%a0
	move.b -1(%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2931:
	cmp.l %d1,%a1
	jne .L2930
	jra .L2932
.L2934:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2937:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L2938
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2938:
	cmp.l %d1,%a0
	jne .L2937
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2935
.L2985:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L2939
	jra .L2934
.L2979:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_52
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2978:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L2888:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report
.L2868:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2916:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	.section	.text.f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, @function
f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2992:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2994
	moveq #0,%d0
	move.b 1(%a2),%d0
	moveq #0,%d1
	move.b (%a2),%d1
	move.l %d1,%a0
	move.w 42(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%a1
	addq.l #4,%a1
	cmp.l %d2,%a1
	jcc .L2994
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2994
	move.l %a0,%d4
	moveq #9,%d5
	lsl.l %d5,%d4
	add.l %d0,%d0
	or.l %d4,%d0
	move.l %d0,%a0
	addq.l #6,%a0
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	lsl.l #8,%d0
	or.b (%a2,%d3.l),%d0
	move.l %d0,%a1
	lea (%a0,%d0.l),%a3
	move.l %a3,24(%sp)
	move.l %d1,%d3
	addq.l #6,%d3
	cmp.l %d2,%d3
	jcc .L2994
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2994
	moveq #0,%d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2998
	cmp.l %a1,%d1
	jcs .L2998
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2994:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2998:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, .-f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L3002:
	move.l 24(%sp),%d0
	lsl.l #4,%d0
	add.l #672,%d0
	lea (%a0,%d0.l),%a2
	move.b 13(%a2),%d2
	addq.b #1,%d2
	moveq #0,%d0
	move.w 8(%a2),%d0
	move.l %d0,-(%sp)
	move.l 2336(%a0),-(%sp)
	move.l 2332(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,%d3
	tst.b %d2
	jeq .L3003
	moveq #0,%d4
	move.b %d2,%d4
.L3007:
	tst.l %d1
	jne .L3042
.L3009:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L3019:
.L3042:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L3005:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L3043
.L3006:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L3009
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L3006
.L3043:
	sub.l %a1,%d1
	add.l %a1,%d3
	subq.l #1,%d4
	jne .L3007
.L3008:
.L3003:
	tst.l %d1
	jne .L3044
	tst.l %d3
	jeq .L3009
	move.w #60,10(%a2)
.L3015:
	move.b %d2,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L3044:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L3012:
	cmp.b #12,(%a0)
	jeq .L3017
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d0,%a0
	jne .L3012
	move.l %d1,%a1
.L3013:
.L3017:
	tst.l %d3
	jeq .L3009
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	sub.l %a1,%a0
	moveq #123,%d0
	add.l %a0,%d0
	lsr.l #2,%d0
	moveq #60,%d1
	cmp.l %d0,%d1
	jls .L3020
	moveq #60,%d0
.L3020:
	move.w %d0,10(%a2)
	jne .L3015
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5label, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L3046:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3047
	cmp.w #2,%d0
	jeq .L3048
	tst.w %d0
	jne .L3051
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L3050:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L3049:
	unlk %a5
	rts
.L3048:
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
	jra .L3049
.L3051:
	moveq #1,%d0
	moveq #0,%d1
	unlk %a5
	rts
.L3047:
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
	jra .L3049
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5label, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5order, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L3055:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L3056
	tst.b -154(%a5)
	jne .L3151
.L3056:
	btst #0,500(%a2)
	jne .L3152
	cmp.w #-1,%d3
	jeq .L3070
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3084
	cmp.w #2,%d0
	jeq .L3085
	tst.w %d0
	jne .L3086
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3153
.L3087:
	cmp.b #-1,%d2
	jeq .L3094
	and.l #255,%d2
.L3090:
	move.l %d2,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -150(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -150(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L3105
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3092:
	moveq #0,%d1
.L3096:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3097
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3097:
	cmp.l %d0,%a0
	jne .L3096
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3098
	lea -84(%a5,%d1.l),%a0
.L3095:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3098:
	tst.l -178(%a5)
	jeq .L3070
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3100:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3101
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3101:
	cmp.l -190(%a5),%d0
	jne .L3100
.L3070:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3152:
	moveq #0,%d0
	move.b 501(%a2),%d0
	move.l %d0,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -144(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -144(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3154
	lea (-84,%a5),%a0
.L3060:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3080:
	tst.l -178(%a5)
	jeq .L3070
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3082:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3083
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3083:
	cmp.l -190(%a5),%d0
	jne .L3082
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3151:
	clr.w %d0
	move.b -182(%a5),%d0
	or.w #256,%d0
	move.w %d0,-180(%a5)
	move.l 558(%a2),-170(%a5)
	move.l 562(%a2),-166(%a5)
	moveq #0,%d2
	move.b -153(%a5),%d2
	move.l %d2,-174(%a5)
	move.l %d2,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	move.l 566(%a2),-162(%a5)
	move.l 570(%a2),-158(%a5)
	moveq #0,%d0
	move.w -138(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3155
	lea (-84,%a5),%a0
.L3057:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3065:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L3066
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3068:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3069
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3069:
	cmp.l %d0,%a0
	jne .L3068
.L3066:
	cmp.w -180(%a5),%d3
	jeq .L3070
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3071
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3148
.L3072:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3075
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3075:
	tst.l -178(%a5)
	jeq .L3070
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3076:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3077
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3077:
	cmp.l -190(%a5),%d0
	jne .L3076
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3154:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d1
.L3078:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3079
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3079:
	cmp.l %d0,%a0
	jne .L3078
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3080
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3080
.L3085:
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
	jra .L3087
.L3071:
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L3075
.L3148:
	move.l %d0,%a0
	add.l %d1,%d0
.L3073:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3074
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3074:
	cmp.l %a0,%d0
	jne .L3073
	jra .L3072
.L3105:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3098
.L3084:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L3094
	move.b -151(%a5),%d2
	jra .L3087
.L3094:
	moveq #0,%d2
	jra .L3090
.L3153:
	cmp.b #-1,%d2
	jeq .L3086
	and.l #255,%d2
	move.l #65535,-(%sp)
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.w -92(%a5),%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L3090
.L3086:
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_24,%a0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_24+5,%d0
	moveq #0,%d1
	jra .L3096
.L3155:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d2
.L3063:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3064
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3064:
	cmp.l %d0,%a0
	jne .L3063
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3065
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L3065
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5order, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a3
	move.b 63(%sp),%d5
	move.w 66(%sp),%a6
.L3157:
	move.w 58(%sp),%d6
	muls.w #110,%d6
	move.l %d6,%d0
	add.l #800,%d0
	lea (%a3,%d0.l),%a5
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard
	lea (12,%sp),%sp
	move.b %d0,47(%sp)
	move.l 2212(%a3),%d7
	move.l %d7,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a3)
	move.b 2250(%a3),%d3
	jeq .L3158
	and.l #255,%d3
	lea (684,%a3),%a2
	moveq #1,%d2
	moveq #0,%d4
	lea memmove,%a4
.L3159:
	cmp.b (%a2),%d5
	jeq .L3161
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3162
	pea 16.w
	pea -12(%a2)
	move.w %d4,%d0
	ext.l %d0
	lsl.l #4,%d0
	add.l #672,%d0
	pea (%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d4
	lea (12,%sp),%sp
.L3161:
	cmp.l %d3,%d2
	jeq .L3179
.L3160:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3159
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3158:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3176
	moveq #60,%d0
	move.l #672,%d3
.L3167:
	move.l 96(%a5),%d1
	move.l %d7,(%a3,%d3.l)
	move.l %d1,4(%a3,%d3.l)
	move.w %a6,8(%a3,%d3.l)
	move.w %d0,10(%a3,%d3.l)
	lsl.w #8,%d5
	move.w %d5,12(%a3,%d3.l)
	move.b 47(%sp),14(%a3,%d3.l)
	addq.b #1,2250(%a3)
	add.l %d6,%a3
	move.l %d7,900(%a3)
	move.w #2,904(%a3)
	movem.l (%sp)+,#31996
	addq.l #4,%sp
	rts
.L3179:
	move.b %d4,%d3
	move.b %d4,2250(%a3)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%a1
	tst.l %d1
	jeq .L3163
.L3176:
	move.l %d0,%d2
	add.l %d1,%d2
	move.l %d0,%a0
	sub.l %a1,%a1
.L3164:
	cmp.b #12,(%a0)
	jeq .L3163
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d2,%a0
	jne .L3164
	move.l %d1,%a1
.L3163:
	cmp.b #7,%d3
	jhi .L3165
	and.l #255,%d3
	lsl.l #4,%d3
	add.l #672,%d3
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	sub.l %a1,%a0
	moveq #123,%d0
	add.l %a0,%d0
	lsr.l #2,%d0
	moveq #60,%d1
	cmp.l %d0,%d1
	jls .L3167
	moveq #60,%d0
	move.l 96(%a5),%d1
	move.l %d7,(%a3,%d3.l)
	move.l %d1,4(%a3,%d3.l)
	move.w %a6,8(%a3,%d3.l)
	move.w %d0,10(%a3,%d3.l)
	lsl.w #8,%d5
	move.w %d5,12(%a3,%d3.l)
	move.b 47(%sp),14(%a3,%d3.l)
	addq.b #1,2250(%a3)
	add.l %d6,%a3
	move.l %d7,900(%a3)
	move.w #2,904(%a3)
	movem.l (%sp)+,#31996
	addq.l #4,%sp
	rts
.L3165:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_34
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3162:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7picture, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7picture:
	link.w %a5,#-1204
	movem.l #16186,-(%sp)
.L3181:
	lea (-336,%a5),%a4
	move.l %a5,-1196(%a5)
	move.l %a4,%a0
.L3182:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1196(%a5),%a0
	jne .L3182
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L3183
	btst #0,834(%a2)
	jne .L3861
	moveq #15,%d0
	move.l 8(%a5),%a2
	cmp.l 562(%a2),%d0
	jcc .L3191
	move.l 8(%a5),%a2
	move.l 558(%a2),%a0
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #1,%d7
	lea (-336,%a5),%a0
	move.w #46,%a1
.L3540:
	move.l 8(%a5),%a2
	move.w 598(%a2),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a2)
	jeq .L3587
	move.b 839(%a2),%d0
.L3216:
	move.l 8(%a5),%a2
	move.b %d0,221(%a2)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a2),%d1
	cmp.b #4,%d1
	jhi .L3187
	tst.b %d1
	jeq .L3223
	move.w #18,%a1
	add.l 8(%a5),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
	move.l 8(%a5),%d2
.L3221:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3546
	and.l #255,%d0
	lsl.l #4,%d0
	add.l #368,%d0
	move.l %d2,%a2
	add.l %d0,%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1020(%a5)
	move.l 8(%a2),-1016(%a5)
	move.l 12(%a2),-1012(%a5)
.L3222:
	move.l %d0,(%a0)
	move.l -1020(%a5),4(%a0)
	move.l -1016(%a5),8(%a0)
	move.l -1012(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3221
.L3223:
	moveq #24,%d0
	cmp.l %d7,%d0
	jcs .L3862
	move.l 8(%a5),%a2
	move.w 598(%a2),%d2
	move.l 570(%a2),%d3
	move.l 566(%a2),%d4
	move.l 562(%a2),%d5
	move.l 558(%a2),%d6
	move.l %a2,-770(%a5)
	lea (352,%a2),%a0
	move.l (%a0),-766(%a5)
	move.l 4(%a0),-762(%a5)
	move.l 8(%a0),-758(%a5)
	move.l 12(%a0),-754(%a5)
	pea 64.w
	pea -834(%a5)
	pea -726(%a5)
	jsr memcpy
	move.l %d6,-750(%a5)
	move.l %d5,-746(%a5)
	move.l %d4,-742(%a5)
	move.l %d3,-738(%a5)
	move.w %d2,-662(%a5)
	lea (-336,%a5),%a4
	move.l %a4,-734(%a5)
	move.l %d7,-730(%a5)
	move.l 538(%a2),-1128(%a5)
	lea (12,%sp),%sp
.L3224:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3224
	move.l %d0,-1092(%a5)
	move.l %a0,-1062(%a5)
	move.l 8(%a5),%a2
	move.l 274(%a2),-1160(%a5)
	move.l -1160(%a5),%a4
	move.l 4252(%a4),%d2
	jne .L3225
	move.l -762(%a5),%a4
	moveq #4,%d0
	cmp.l %a4,%d0
	jcc .L3226
	move.l -766(%a5),%a3
	move.b 4(%a3),%d0
	jne .L3863
.L3225:
	move.l -1160(%a5),%a2
	clr.l 3608(%a2)
	move.l -770(%a5),%a4
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),-1140(%a5)
	clr.l -930(%a5)
	moveq #1,%d5
	move.l %d5,-926(%a5)
	moveq #2,%d6
	move.l %d6,-922(%a5)
	moveq #3,%d7
	move.l %d7,-918(%a5)
	move.b 70(%a4),%d0
	moveq #0,%d7
	move.b %d0,%d7
	cmp.b #4,%d0
	jhi .L3187
	cmp.b #1,%d0
	jls .L3864
	move.l %a5,%d6
	add.l #-930,%d6
	move.l %d6,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3240:
	move.l %d5,%a0
	move.l %d4,%d3
.L3241:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3242
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3242
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3245
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3241
.L3245:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3240
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	move.l %d0,-1124(%a5)
	move.l -1160(%a5),%a2
	move.l 4252(%a2),-1172(%a5)
	jne .L3247
.L3547:
	move.l %d6,%a6
	lea (4,%a6),%a3
.L3246:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l -1160(%a5),-(%sp)
	lea f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1124(%a5),%a3
	jeq .L3251
	move.l -1160(%a5),%d2
	move.l -1124(%a5),%d3
.L3252:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l %d3,%a3
	jne .L3252
.L3251:
	move.l 8(%a5),%a2
	lea (244,%a2),%a2
	move.l %a2,-1140(%a5)
	move.b 70(%a4),-1176(%a5)
	cmp.b #4,-1176(%a5)
	jhi .L3187
.L3249:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3187
	tst.b %d0
	jeq .L3256
	move.l -1160(%a5),%a2
	move.l 3608(%a2),-1156(%a5)
	lea (136,%a4),%a2
	move.l %a2,-1196(%a5)
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	move.l %d0,-1148(%a5)
	moveq #0,%d0
	move.b -1176(%a5),%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a2
	move.l %a2,-1084(%a5)
	move.w -662(%a5),-1136(%a5)
	move.w -1136(%a5),%d2
	add.w #160,%d2
	move.w %d2,-1116(%a5)
	move.l -1160(%a5),%a2
	lea (2408,%a2),%a2
	move.l %a2,-1124(%a5)
	move.l -1156(%a5),%d0
	lsl.l #4,%d0
	sub.l -1156(%a5),%d0
	add.l %d0,%d0
	add.l %a2,%d0
	move.l %d0,-1104(%a5)
	move.l 8(%a5),%a2
	move.l 340(%a2),-1184(%a5)
	move.w -1136(%a5),%d2
	addq.w #2,%d2
	move.w %d2,-1168(%a5)
	move.l -726(%a5),-1112(%a5)
	move.l -722(%a5),-1096(%a5)
	move.l -710(%a5),-1108(%a5)
	move.l -706(%a5),-1080(%a5)
	move.l -694(%a5),-1088(%a5)
	move.l -690(%a5),-1072(%a5)
	move.l -678(%a5),-1076(%a5)
	move.l -674(%a5),-1068(%a5)
	move.w -1136(%a5),%d3
	add.w #320,%d3
	move.w %d3,-1120(%a5)
	move.w -1136(%a5),%d4
	add.w #316,%d4
	move.w %d4,-1100(%a5)
	move.l -742(%a5),-1144(%a5)
	move.l -738(%a5),-1132(%a5)
	move.l -1128(%a5),%a2
	move.l (%a2),%a6
	move.l 4(%a2),%a2
	lea (-4,%a2),%a1
	move.l %a4,-1172(%a5)
	move.l %a1,-1058(%a5)
.L3257:
	move.l -1196(%a5),%a4
	move.b 3(%a4),%d2
	moveq #0,%d0
	move.w (%a4),%d0
	move.l %d0,-(%sp)
	move.l -1132(%a5),-(%sp)
	move.l -1144(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1188(%a5)
	move.l %d1,%a3
	tst.b %d2
	jeq .L3258
	and.l #255,%d2
	move.l %d0,%a1
.L3262:
	cmp.w #0,%a3
	jne .L3865
.L3259:
.L3316:
.L3317:
	addq.l #4,-1196(%a5)
	move.l -1148(%a5),%d2
	cmp.l -1196(%a5),%d2
	jne .L3257
.L3907:
	move.l -1172(%a5),%a4
.L3256:
	move.l -730(%a5),%d0
	jeq .L3365
	move.l -734(%a5),-1192(%a5)
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	add.l -1192(%a5),%d1
	move.l %d1,-1172(%a5)
	move.w -662(%a5),-1168(%a5)
	move.w -1168(%a5),%d0
	add.w #320,%d0
	move.w %d0,-1156(%a5)
	move.l -1128(%a5),%a0
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	move.l %a4,-1148(%a5)
.L3333:
	move.l -1192(%a5),%a1
	move.b 12(%a1),-1193(%a5)
	move.l (%a1),-1176(%a5)
	move.l 4(%a1),-1184(%a5)
	jeq .L3561
	move.l -1184(%a5),%d4
	move.l -1176(%a5),%d5
	clr.w -1144(%a5)
	clr.l -1188(%a5)
.L3345:
	move.l %d5,%a1
	add.l %d4,%a1
	move.l %d5,%a0
	moveq #0,%d1
.L3335:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3866
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %a1,%a0
	jne .L3335
	move.l %d5,%a0
	move.l %d4,%d0
.L3334:
	moveq #1,%d1
	cmp.l %a3,%d1
	jcc .L3268
	move.b 1(%a2),%d3
	moveq #0,%d6
	move.b %d3,%d6
	move.l %d6,%a4
	move.b -1193(%a5),%d1
	muls.w %d3,%d1
	and.l #255,%d1
	mulu.w #13,%d1
	addq.l #4,%d1
	move.l %a3,%d7
	sub.l %d1,%d7
	mulu.w #13,%d6
	move.l %d6,%a6
.L3344:
	cmp.l %a3,%d1
	jhi .L3269
	cmp.l %a4,%d7
	jcs .L3272
	cmp.l %d7,%a6
	jhi .L3272
	tst.l %d0
	jne .L3867
.L3337:
	tst.b %d2
	jne .L3343
	addq.w #1,-1144(%a5)
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3345
	move.l %d5,%a0
	jra .L3344
.L3861:
	btst #0,836(%a2)
	jne .L3868
	move.l 8(%a5),%a2
	cmp.w #2,222(%a2)
	jeq .L3587
	moveq #0,%d7
.L3189:
	move.l 8(%a5),%a4
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3216
	move.b %d1,%d0
	jra .L3216
.L3864:
	move.l %a5,%d6
	add.l #-930,%d6
	move.l %d7,%d1
	add.l %d7,%d1
	add.l %d1,%d1
	add.l %d6,%d1
	move.l %d1,-1124(%a5)
	move.l -1160(%a5),%a2
	move.l 4252(%a2),-1172(%a5)
	jeq .L3869
.L3247:
	move.w -662(%a5),-1136(%a5)
	move.w -1136(%a5),%d2
	add.w #320,%d2
	move.w %d2,-1132(%a5)
	move.l -766(%a5),-1196(%a5)
	move.l -762(%a5),-1156(%a5)
	move.l -1160(%a5),%a2
	lea (3612,%a2),%a2
	move.l %a2,-1192(%a5)
	move.l %d6,%a3
	clr.b %d0
	sub.l %a6,%a6
	sub.l %a2,%a2
	move.l -1192(%a5),-1120(%a5)
	move.l %a4,-1144(%a5)
	move.l -1160(%a5),%a4
	move.l -1124(%a5),%d4
.L3250:
	move.l -1120(%a5),%a0
	move.l (%a0),-1184(%a5)
	move.w 4(%a0),%d5
	move.w 6(%a0),-1176(%a5)
	move.w 8(%a0),%d2
	move.b 10(%a0),%d3
	move.b 11(%a0),-1168(%a5)
	move.b 12(%a0),-1192(%a5)
	move.b 13(%a0),-1148(%a5)
	move.b 14(%a0),%d6
	move.b 15(%a0),-1188(%a5)
	cmp.w #0,%a6
	jeq .L3870
	tst.b %d0
	jne .L3350
	cmp.l %d4,%a3
	jeq .L3842
	move.l %a3,%a6
	addq.l #4,%a3
.L3350:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3351
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1144(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d2
	jgt .L3871
.L3348:
	cmp.b #-1,%d3
	jeq .L3355
.L3873:
	cmp.b #63,%d3
	jhi .L3356
	and.l #255,%d3
	move.l -1144(%a5),%a0
	move.b 72(%a0,%d3.l),%d0
	cmp.b #-1,%d0
	jeq .L3356
	cmp.b #-1,-1168(%a5)
	jeq .L3355
	cmp.b -1168(%a5),%d0
	jeq .L3355
.L3356:
	addq.l #1,%a2
	cmp.l -1172(%a5),%a2
	jeq .L3872
.L3360:
	moveq #16,%d0
	add.l %d0,-1120(%a5)
	moveq #1,%d0
	cmp.l 4252(%a4),%a2
	jcs .L3250
	pea g_anon_59670448bd87f115ecd16558fbb4e849_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3871:
	move.l -1144(%a5),%a6
.L3354:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d4,%a3
	jeq .L3568
	move.l %a3,%a0
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3351
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	cmp.w 12(%a6,%d1.l),%d2
	jgt .L3354
.L3567:
	move.l %a0,%a6
	cmp.b #-1,%d3
	jne .L3873
.L3355:
	cmp.b #1,-1192(%a5)
	jls .L3569
	move.b -1148(%a5),%d0
	jne .L3359
	moveq #1,%d0
.L3359:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -1140(%a5),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	moveq #0,%d1
	move.b -1192(%a5),%d1
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
.L3358:
	moveq #15,%d0
	cmp.l -1156(%a5),%d0
	jcc .L3874
	move.l -1196(%a5),%a0
	moveq #0,%d0
	move.b 12(%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d2
	move.b 13(%a0),%d2
	swap %d2
	clr.w %d2
	or.l %d0,%d2
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 15(%a0),%d0
	move.l %d0,-1192(%a5)
	cmp.l -1156(%a5),%d0
	jhi .L3875
	moveq #0,%d0
	move.b %d6,%d0
	moveq #0,%d3
	move.b -1188(%a5),%d3
	move.w %d0,%d2
	mulu.w %d3,%d2
	mulu.w %d1,%d2
	move.l -1184(%a5),%a1
	add.l %d2,%a1
	move.l -1156(%a5),%d1
	sub.l -1192(%a5),%d1
	cmp.l %a1,%d1
	jcs .L3364
	move.l %d1,%a0
	sub.l %a1,%a0
	add.l %d0,%d0
	mulu.w %d3,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L3364
	clr.w %d1
	move.b %d6,%d1
	move.w %d5,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d1,%d0
	move.w %d5,%d2
	and.w #-16,%d2
	cmp.w -1132(%a5),%d2
	jge .L3356
	move.w %d0,%d2
	lsl.w #4,%d2
	cmp.w -1136(%a5),%d2
	jle .L3356
	move.l 3608(%a4),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3356
	clr.w %d3
	move.b -1188(%a5),%d3
	move.w %a0,%d6
	ext.l %d6
	move.l %d6,%d2
	lsl.l #4,%d2
	move.l %d2,%a0
	sub.l %d6,%a0
	add.l %a0,%a0
	lea (2408,%a0),%a0
	move.w %d5,%d2
	asr.w #4,%d2
	move.w %d2,(%a4,%a0.l)
	move.w -1176(%a5),2(%a4,%a0.l)
	move.w %d0,4(%a4,%a0.l)
	move.w -1176(%a5),%d6
	add.w %d3,%d6
	move.w %d6,6(%a4,%a0.l)
	move.l -1192(%a5),%d6
	add.l %a1,%d6
	add.l -1196(%a5),%d6
	move.l %d6,8(%a4,%a0.l)
	move.w %d1,12(%a4,%a0.l)
	move.w %d3,14(%a4,%a0.l)
	move.w %d5,16(%a4,%a0.l)
	move.w -1176(%a5),18(%a4,%a0.l)
	move.b #2,20(%a4,%a0.l)
	move.l #1048576,22(%a4,%a0.l)
	clr.l 26(%a4,%a0.l)
	addq.l #1,3608(%a4)
	addq.l #1,%a2
	cmp.l -1172(%a5),%a2
	jne .L3360
.L3872:
	move.l -1144(%a5),%a4
	cmp.w #0,%a6
	jne .L3246
	move.l 8(%a5),%a2
	lea (244,%a2),%a2
	move.l %a2,-1140(%a5)
	move.b 70(%a4),-1176(%a5)
	cmp.b #4,-1176(%a5)
	jls .L3249
	jra .L3187
.L3865:
	move.l %a1,%d1
	add.l %a3,%d1
	move.l %a1,%a0
	moveq #0,%d0
.L3260:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3876
.L3261:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jeq .L3317
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3261
.L3876:
	sub.l %d0,%a3
	add.l %d0,%a1
	subq.l #1,%d2
	jne .L3262
	move.l %a1,-1188(%a5)
.L3258:
	cmp.w #0,%a3
	jne .L3877
.L3549:
	clr.l -1192(%a5)
	move.l -1188(%a5),%a0
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	clr.w %d1
	moveq #1,%d2
.L3265:
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L3268
	move.b 1(%a6),%d3
	moveq #0,%d7
	move.b %d3,%d7
	move.w %d7,%d6
	mulu.w #13,%d6
	move.l %d6,%a4
.L3280:
	moveq #3,%d6
	cmp.l %a2,%d6
	jcc .L3269
	cmp.l -1058(%a5),%d7
	jhi .L3272
	cmp.l -1058(%a5),%a4
	jhi .L3272
	tst.l %d0
	jne .L3878
.L3273:
	tst.b %d2
	jne .L3279
.L3901:
	addq.w #1,%d1
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jeq .L3879
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
.L3266:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3880
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3266
	move.l %d5,%a0
	move.l %d4,%d0
	jra .L3265
.L3343:
	moveq #14,%d7
	add.l %d7,-1192(%a5)
	move.l -1188(%a5),%d1
	addq.l #2,%d1
	moveq #15,%d0
	and.l %d1,%d0
	sne %d0
	ext.w %d0
	lsr.l #4,%d1
	move.l %d1,%a0
	sub.w %d0,%a0
	move.b -1193(%a5),%d0
	btst #0,%d0
	jeq .L3564
	moveq #9,%d0
.L3346:
	move.w -1186(%a5),%d1
	addq.w #2,%d1
	move.w %d1,%d2
	moveq #15,%d3
	lsr.w %d3,%d2
	add.w %d2,%d1
	asr.w #1,%d1
	move.l -1192(%a5),%a1
	move.w -6(%a1),%d2
	sub.w %d1,%d2
	move.w %d2,%d1
	add.w #15,%d1
	asr.w #4,%d1
	add.w %a0,%d1
	move.w %d2,%d3
	and.w #-16,%d3
	cmp.w -1156(%a5),%d3
	jge .L3347
	move.w %d1,%d3
	lsl.w #4,%d3
	cmp.w -1168(%a5),%d3
	jle .L3347
	move.l -1160(%a5),%a4
	move.l 3608(%a4),%d3
	moveq #39,%d4
	cmp.l %d3,%d4
	jcs .L3347
	muls.w -1144(%a5),%d0
	add.w #14,%d0
	move.w %d0,%d4
	moveq #15,%d5
	lsr.w %d5,%d4
	add.w %d0,%d4
	asr.w #1,%d4
	move.w -4(%a1),%a1
	sub.w %d4,%a1
	ext.l %d3
	move.l %d3,%d4
	lsl.l #4,%d4
	move.l %d4,%a0
	sub.l %d3,%a0
	add.l %a0,%a0
	lea (2408,%a0),%a0
	move.w %d2,%d3
	asr.w #4,%d3
	move.w %d3,(%a0,%a4.l)
	move.w %a1,2(%a0,%a4.l)
	move.w %d1,4(%a0,%a4.l)
	add.w %a1,%d0
	move.w %d0,6(%a0,%a4.l)
	move.l -1176(%a5),8(%a0,%a4.l)
	move.w -1182(%a5),12(%a0,%a4.l)
	clr.w 14(%a0,%a4.l)
	move.w %d2,16(%a0,%a4.l)
	move.w %a1,18(%a0,%a4.l)
	move.b -1193(%a5),20(%a0,%a4.l)
	move.b #18,21(%a0,%a4.l)
	move.l #1048576,22(%a0,%a4.l)
	clr.l 26(%a0,%a4.l)
	addq.l #1,3608(%a4)
.L3347:
	move.l -1172(%a5),%a1
	cmp.l -1192(%a5),%a1
	jne .L3333
	move.l -1148(%a5),%a4
.L3365:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3365
	move.l %d0,-1058(%a5)
	move.l %a0,-1054(%a5)
.L3366:
	lea g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664,%a2
	move.l (%a2),%d0
	tst.l %d0
	jne .L3366
	move.l %d0,-1042(%a5)
	move.l -1128(%a5),%a2
	move.l 8(%a2),%d5
.L3367:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3367
	move.l %d0,-1050(%a5)
	move.l %a0,-1046(%a5)
	move.l -766(%a5),%a3
	move.l -762(%a5),%a1
	moveq #2,%d0
	cmp.l %a1,%d0
	jcc .L3368
	move.b 2(%a3),%d2
	jeq .L3570
	and.l #255,%d2
	lea (16,%a3),%a0
	lea (-16,%a1),%a2
	moveq #0,%d1
	moveq #16,%d0
.L3371:
	cmp.l %a1,%d0
	jhi .L3881
	jeq .L3375
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3374
	moveq #1,%d4
	cmp.l %a2,%d4
	jcc .L3375
	cmp.b #63,%d3
	jhi .L3377
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3377
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3374
	cmp.b %d4,%d3
	jeq .L3374
.L3377:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	cmp.l %d2,%d1
	jne .L3371
.L3570:
	moveq #0,%d1
.L3369:
	moveq #7,%d7
	cmp.l %a1,%d7
	jcc .L3191
	moveq #0,%d0
	move.b 6(%a3),%d0
	lsl.l #8,%d0
	or.b 7(%a3),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L3380
	sub.l %d0,%a1
	moveq #63,%d1
	cmp.l %a1,%d1
	jcc .L3380
	add.l %d0,%a3
	move.b 221(%a4),%d3
	move.l 8(%a5),%a2
	move.w 338(%a2),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3571
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -746(%a5),-(%sp)
	move.l -750(%a5),-(%sp)
	pea -962(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -962(%a5),%d4
	moveq #0,%d0
	lea (16,%sp),%sp
.L3381:
	cmp.b #-1,%d2
	jeq .L3382
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,-(%sp)
	move.l -746(%a5),-(%sp)
	move.l -750(%a5),-(%sp)
	pea -962(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -962(%a5),%d0
	lea (16,%sp),%sp
.L3382:
	move.l %a3,-870(%a5)
	moveq #32,%d7
	move.l %d7,-866(%a5)
	move.b %d3,-862(%a5)
	move.l %d4,-878(%a5)
	move.l %d0,-874(%a5)
	clr.b -861(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3378
	move.w #48,%a2
	add.l -1128(%a5),%a2
	move.l %a2,-1076(%a5)
	pea -878(%a5)
	clr.l -(%sp)
	move.w %d5,%d0
	muls.w #60,%d0
	pea (%a2,%d0.l)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a4
	move.l (%a4),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l 8(%a5),%a2
	lea (278,%a2),%a2
	move.l %a2,-1072(%a5)
	move.w %d5,%d0
	muls.w #20,%d0
	add.l %a2,%d0
	move.l %d0,-1132(%a5)
	move.l 8(%a5),%a4
	move.l 274(%a4),-1156(%a5)
	move.w %d5,%d0
	muls.w #1204,%d0
	add.l -1156(%a5),%d0
	move.l %d0,-1160(%a5)
	clr.l -340(%a5)
	move.l -1140(%a5),%a0
	move.b (%a0,%d5.l),%d0
	and.b #1,%d0
	clr.b (%a0,%d5.l)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L3383
	move.l -1132(%a5),%a2
	move.l 4(%a2),%d3
	move.l 330(%a4),%d2
	jeq .L3384
	lsr.l #4,%d3
	move.l %d2,-(%sp)
	pea 1024.w
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d4
	move.l 8(%a5),%a2
	move.l 334(%a2),%d0
	move.l %d3,%d1
	add.l %d3,%d1
	move.w %d0,%d6
	sub.w %d1,%d6
	move.l -1132(%a5),%a4
	move.l 16(%a4),%a2
	move.w %a2,%d7
	sub.w %d1,%d7
	move.l 8(%a5),%a0
	move.l 318(%a0),%a4
	lea __mulsi3,%a3
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,%d5
	move.l -1132(%a5),%a1
	move.l (%a1),-1192(%a5)
	move.l 12(%a1),-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,%a6
	lsl.l #6,%d2
	move.l %d2,%a2
	moveq #63,%d2
	and.l %d3,%d2
	move.l %d2,-1196(%a5)
	moveq #0,%d2
.L3388:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l %d3,%d4
	jcc .L3389
	move.l %d4,%d3
.L3389:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #2544,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d6,14676068
	move.w %d7,14676070
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	add.l %a4,%d0
	move.l %d0,14676048
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	add.l -1192(%a5),%d0
	move.l %d0,14676052
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	or.l -1196(%a5),%d0
	move.w %d0,14676056
	add.l %d3,%d2
	cmp.l #179,%d2
	jls .L3388
	move.l -1160(%a5),%a2
	clr.l 1200(%a2)
	move.l -1156(%a5),%a4
	lea (2408,%a4),%a4
	move.l %a4,-1088(%a5)
	clr.l -1196(%a5)
.L3386:
	move.l 8(%a5),%a2
	clr.l 344(%a2)
	move.l -1156(%a5),%a4
	move.l 3608(%a4),%d0
	jeq .L3405
	move.l %d0,%d1
	lsl.l #4,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	add.l -1088(%a5),%d1
	move.l %d1,-1112(%a5)
	lea (246,%a2),%a2
	move.l %a2,-1108(%a5)
	move.l -1160(%a5),-1192(%a5)
	move.l -1088(%a5),%a6
	clr.l -1188(%a5)
.L3406:
	move.l -1196(%a5),%d0
	lsl.l #3,%d0
	lea (-660,%a5),%a3
	add.l %d0,%a3
	tst.l -1196(%a5)
	jne .L3882
.L3415:
	move.l -1160(%a5),%a2
	move.l 1200(%a2),%d2
	cmp.l -1188(%a5),%d2
	jls .L3422
.L3887:
	move.l -1192(%a5),%a4
	move.w 16(%a4),%d0
	move.w 16(%a6),%d1
	cmp.w %d0,%d1
	jne .L3883
	move.w 18(%a6),%d1
	move.l -1192(%a5),%a2
	cmp.w 18(%a2),%d1
	jne .L3843
	move.l -1192(%a5),%a4
	move.l 8(%a4),%a4
	cmp.l 8(%a6),%a4
	jne .L3843
	move.w 12(%a6),%d1
	move.l -1192(%a5),%a2
	cmp.w 12(%a2),%d1
	jne .L3843
	move.w 14(%a6),%d1
	move.l -1192(%a5),%a2
	cmp.w 14(%a2),%d1
	jne .L3843
	move.l -1192(%a5),%a4
	move.b 20(%a4),%d1
	move.b 20(%a6),%d4
	cmp.b #1,%d1
	jls .L3884
	cmp.b #1,%d4
	jls .L3424
	cmp.b %d1,%d4
	jne .L3424
	cmp.b #4,%d1
	jeq .L3427
.L3428:
	move.l -1192(%a5),%a2
	move.b 28(%a2),%d1
	cmp.b 28(%a6),%d1
	jne .L3424
	move.w 22(%a6),%d1
	cmp.w 22(%a2),%d1
	jne .L3424
	move.w 24(%a6),%d3
	cmp.w 24(%a2),%d3
	jne .L3424
	move.w 26(%a6),%d5
	cmp.w 26(%a2),%d5
	jne .L3424
	move.w (%a6),%d6
	cmp.w (%a2),%d6
	jne .L3424
	move.w 2(%a6),%d7
	cmp.w 2(%a2),%d7
	jne .L3424
	move.w 4(%a6),%d1
	cmp.w 4(%a2),%d1
	jne .L3424
	move.w 6(%a6),%d3
	cmp.w 6(%a2),%d3
	jne .L3424
.L3429:
	lea (30,%a6),%a6
	addq.l #1,-1188(%a5)
	moveq #30,%d5
	add.l %d5,-1192(%a5)
	cmp.l -1112(%a5),%a6
	jne .L3406
.L3405:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1160(%a5),%a2
	move.l -1156(%a5),%a4
	move.l 3608(%a4),1200(%a2)
	move.l 3608(%a4),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3419
	move.l %d1,%d0
	lsl.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,%a0
	pea (%a0,%d0.l)
	move.l -1088(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr memcpy
	move.w -662(%a5),%d4
	move.l -1128(%a5),%a2
	move.l 8(%a2),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L3885
	move.l -1128(%a5),%a4
	btst #0,265(%a4)
	jeq .L3583
	move.w #40,%a6
.L3517:
	move.w %d0,%d1
	muls.w #60,%d1
	move.l -1076(%a5),%a4
	add.l %d1,%a4
	muls.w #20,%d0
	move.l -1072(%a5),%a2
	add.l %d0,%a2
	cmp.l #320,4(%a2)
	shi %d1
	neg.b %d1
	cmp.w #-16,%d4
	sne %d0
	neg.b %d0
	move.b %d1,%d7
	and.b %d0,%d7
	jeq .L3886
	move.l 16(%a2),%d5
	move.l 12(%a2),%d2
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d6
	add.w #-42,%d6
	move.l 56(%a4),%a1
	lea (1,%a1),%a0
	move.l 40(%a4),%d3
	move.l 36(%a4),%a3
	cmp.l %d3,%a0
	jcc .L3525
	move.w %d4,%d1
	neg.w %d1
	and.w #15,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	add.w %d1,%d0
	move.w #48,-1196(%a5)
.L3530:
	move.l %a0,%d1
	add.l %a0,%d1
	lea (%a3,%d1.l),%a0
	move.w %d0,(%a0)
	move.l %a1,%d0
	addq.l #3,%d0
	cmp.l %d0,%d3
	jls .L3525
	lea 4(%a3,%d1.l),%a0
	move.w -1196(%a5),(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3525
	lea 8(%a3,%d1.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3525
	lea 12(%a3,%d1.l),%a0
	move.w %d6,(%a0)
	lea (9,%a1),%a0
	cmp.l %a0,%d3
	jls .L3525
	lea 16(%a3,%d1.l),%a0
	move.w %d6,(%a0)
	lea (11,%a1),%a1
	move.l %a1,-1196(%a5)
	tst.l %d2
	jeq .L3524
	move.l (%a2),%d0
	tst.b %d7
	jeq .L3527
	move.w %d4,%a0
	moveq #15,%d4
	add.l %a0,%d4
	lsr.l #3,%d4
	and.l #536870910,%d4
	move.l %d0,%a0
	lea -2(%a0,%d4.l),%a0
	move.l %a0,%d0
.L3527:
	lea 24(%a3,%d1.l),%a0
	move.l -1196(%a5),%d1
	move.l -1042(%a5),%d4
.L3520:
	addq.l #1,%d4
	cmp.l %d1,%d3
	jls .L3525
	lea (-4,%a0),%a2
	move.l %d0,%d6
	clr.w %d6
	swap %d6
	move.w %d6,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %a1,%d3
	jls .L3525
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d5,%d0
	cmp.l %d4,%d2
	jne .L3520
.L3524:
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	move.l %d0,%d1
	add.l -1196(%a5),%d1
	cmp.l %d1,%d3
	jls .L3525
	move.w %d2,%d0
	add.w %d2,%d0
	and.w #-528,%d0
	moveq #12,%d3
	lsl.w %d3,%d2
	and.w #28672,%d2
	or.w %d2,%d0
	or.w #512,%d0
	add.l %d1,%d1
	add.l %d1,%a3
	move.w %d0,(%a3)
	move.l -1128(%a5),%a2
	move.l 44(%a2),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l 40(%a2),%d1
	jhi .L3522
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3522
	move.l -1128(%a5),%a2
	move.l 36(%a2),%d7
	addq.l #4,%d7
	move.l %d7,-906(%a5)
	lsr.l #1,%d0
	move.l %d0,-902(%a5)
	move.w %a6,%d0
	move.b %d0,-898(%a5)
	clr.l -914(%a5)
	clr.l -910(%a5)
	move.b #1,-897(%a5)
	pea -914(%a5)
	pea 1.w
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours
	move.l 36(%a4),%d0
	lea g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a2)
	lea (12,%sp),%sp
.L3528:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3528
	move.l -1054(%a5),%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d1,%a0
	lsr.l #8,%d2
	and.l #511,%d2
	add.l %d2,%a0
	move.l -1092(%a5),%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l -1092(%a5),%d1
	lsl.l #3,%d1
	sub.l -1092(%a5),%d1
	lsl.l #3,%d1
	add.l -1092(%a5),%d1
	sub.l %d1,%a0
	add.l -1058(%a5),%d0
	sub.l -1050(%a5),%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %a0,%d0
	move.l -1046(%a5),%d1
	lsr.l #8,%d1
	and.l #511,%d1
	sub.l %d1,%d0
	move.l -1062(%a5),%d1
	lsr.l #8,%d1
	and.l #511,%d1
	sub.l %d1,%d0
	move.l 8(%a5),%a2
	move.l %d0,348(%a2)
.L3529:
.L3587:
	movem.l -1244(%a5),#23804
	unlk %a5
	rts
.L3867:
	tst.b %d3
	jeq .L3338
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3340:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3562
	and.l #255,%d0
	add.l %d1,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3340
.L3900:
	cmp.w #0,%a1
	jeq .L3337
	subq.l #1,%a1
	cmp.l -1188(%a5),%a1
	jls .L3337
	move.l %a1,-1188(%a5)
	jra .L3337
.L3882:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3416:
	cmp.w (%a0),%d0
	jle .L3417
	cmp.w 4(%a0),%d1
	jge .L3417
	cmp.w 2(%a0),%d2
	jle .L3417
	cmp.w 6(%a0),%d3
	jlt .L3844
.L3417:
	addq.l #8,%a0
	cmp.l %a0,%a3
	jne .L3416
	move.l -1160(%a5),%a2
	move.l 1200(%a2),%d2
	cmp.l -1188(%a5),%d2
	jhi .L3887
.L3422:
	tst.l %d2
	jeq .L3844
	move.w 16(%a6),%d0
.L3843:
	move.b 20(%a6),%d4
.L3424:
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l -1160(%a5),%d1
	move.l -1160(%a5),%a0
.L3430:
	cmp.w 16(%a0),%d0
	jeq .L3888
.L3431:
	lea (30,%a0),%a0
	cmp.l %a0,%d1
	jne .L3430
.L3418:
	move.w 12(%a6),%d3
	moveq #0,%d2
	move.w %d3,%d2
	move.l %d2,-1176(%a5)
	cmp.b #1,%d4
	jls .L3435
.L3896:
	cmp.b #3,%d4
	jeq .L3436
	cmp.b #4,%d4
	jeq .L3435
	move.l 8(%a6),%d2
	move.l 22(%a6),%d4
	move.l 26(%a6),%d5
	move.l %d4,-1184(%a5)
	move.l %d5,-1180(%a5)
	move.l %d4,%d5
	clr.w %d5
	moveq #0,%d4
	swap %d5
	move.l %d4,-1168(%a5)
	move.l %d5,-1164(%a5)
	move.w %d5,-1084(%a5)
	move.w -1182(%a5),-1172(%a5)
	move.l -1180(%a5),%d4
	clr.w %d4
	swap %d4
	move.l -1184(%a5),%d6
	move.l -1180(%a5),%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d1
	move.l %d2,%a2
	move.l 8(%a5),%a4
	move.l 246(%a4),%a1
	lea (16,%a1),%a0
	move.l %a1,%d0
	add.l #1168,%d0
	move.w %d3,%a1
.L3437:
	cmp.l (%a0),%d2
	jeq .L3889
.L3440:
	lea (36,%a0),%a0
	cmp.l %d0,%a0
	jne .L3437
	move.w %a1,%d3
	move.w %d5,-1084(%a5)
	move.w 14(%a6),-1116(%a5)
	moveq #0,%d5
	move.w -1116(%a5),%d5
	move.b %d7,%d0
	and.b #1,%d0
	move.b %d0,-1100(%a5)
	move.l -1168(%a5),%d6
	move.l -1164(%a5),%d7
	clr.l %d0
	moveq #16,%d1
	sub.l %d1,%d7
	subx.l %d0,%d6
	jeq .L3442
	move.w %a1,%d6
	lsl.w #4,%d6
	move.w %d6,-1144(%a5)
	move.w %d6,%d0
	subq.w #1,%d0
	add.w -1172(%a5),%d0
	muls.w -1084(%a5),%d0
	asr.w #4,%d0
	move.w -1084(%a5),%d7
	muls.w -1172(%a5),%d7
	move.w %d7,-1140(%a5)
	move.w %d7,%d1
	asr.w #4,%d1
	sub.w %d1,%d0
	addq.w #1,%d0
	move.w %d0,%d1
	and.w #15,%d1
	sne %d1
	ext.w %d1
	ext.l %d0
	lsr.l #4,%d0
	move.l %d0,%a2
	sub.w %d1,%a2
	move.l %a2,-1168(%a5)
	moveq #2,%d0
	cmp.l %a2,%d0
	jls .L3443
	moveq #2,%d6
	move.l %d6,-1168(%a5)
.L3443:
	move.w -1116(%a5),%d0
	subq.w #1,%d0
	add.w %d4,%d0
	muls.w -1084(%a5),%d0
	asr.w #4,%d0
	move.w -1084(%a5),%d1
	muls.w %d4,%d1
	asr.w #4,%d1
	sub.w %d1,%d0
	addq.w #1,%d0
	move.w %d0,-1136(%a5)
	move.l -1168(%a5),%a4
	add.l %a4,%a4
	move.l #__mulsi3,-1124(%a5)
	move.l %a4,-(%sp)
	move.w %d0,%a0
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	move.l %d1,-1148(%a5)
	move.l %d1,%a2
	pea (%a2,%d0.l)
	move.l -1108(%a5),-(%sp)
	lea (-1038,%a5),%a0
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1037(%a5)
	jne .L3890
.L3445:
	clr.w -896(%a5)
.L3478:
	moveq #39,%d2
	cmp.l -1196(%a5),%d2
	jcs .L3516
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a3)
	move.l %d4,4(%a3)
	move.l -340(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-1196(%a5)
	move.l %d4,-340(%a5)
.L3516:
	move.l 8(%a5),%a2
	addq.l #1,344(%a2)
	lea (30,%a6),%a6
	addq.l #1,-1188(%a5)
	moveq #30,%d5
	add.l %d5,-1192(%a5)
	cmp.l -1112(%a5),%a6
	jne .L3406
	jra .L3405
.L3888:
	move.w 18(%a6),%d5
	cmp.w 18(%a0),%d5
	jne .L3431
	move.l 8(%a0),%d6
	cmp.l 8(%a6),%d6
	jne .L3431
	move.w 12(%a6),%d7
	cmp.w 12(%a0),%d7
	jne .L3431
	move.w 14(%a6),%d2
	cmp.w 14(%a0),%d2
	jne .L3431
	move.b 20(%a0),%d2
	cmp.b #1,%d2
	jls .L3891
	cmp.b #1,%d4
	jls .L3431
	cmp.b %d2,%d4
	jne .L3431
	cmp.b #4,%d4
	jeq .L3433
.L3434:
	move.b 28(%a0),%d5
	cmp.b 28(%a6),%d5
	jne .L3431
	move.w 22(%a6),%d6
	cmp.w 22(%a0),%d6
	jne .L3431
	move.w 24(%a6),%d7
	cmp.w 24(%a0),%d7
	jne .L3431
	move.w 26(%a6),%d2
	cmp.w 26(%a0),%d2
	jne .L3431
	move.w (%a6),%d3
	cmp.w (%a0),%d3
	jne .L3431
	move.w 2(%a6),%d5
	cmp.w 2(%a0),%d5
	jne .L3431
	move.w 4(%a6),%d6
	cmp.w 4(%a0),%d6
	jne .L3431
	move.w 6(%a6),%d7
	cmp.w 6(%a0),%d7
	jeq .L3429
	lea (30,%a0),%a0
	cmp.l %a0,%d1
	jne .L3430
	jra .L3418
.L3889:
	cmp.b 18(%a0),%d1
	jne .L3440
	cmp.w 12(%a0),%d5
	jne .L3440
	move.w -1172(%a5),%d3
	cmp.w 14(%a0),%d3
	jne .L3440
	cmp.w 16(%a0),%d4
	jne .L3440
	lea (-896,%a5),%a2
	pea 16.w
	pea -16(%a0)
	pea 2(%a2)
	jsr memcpy
	lea (12,%sp),%sp
.L3441:
	move.w #1,-896(%a5)
	moveq #0,%d0
	move.w 18(%a6),%d0
	move.l %d0,-(%sp)
	move.w 16(%a6),%d0
	move.l %d0,-(%sp)
	pea 2(%a2)
	move.l -1132(%a5),-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3478
.L3890:
	cmp.w #6,%d3
	jhi .L3445
	cmp.w #72,-1116(%a5)
	jhi .L3445
	move.l -1036(%a5),%a2
	move.l -1148(%a5),-(%sp)
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l 8(%a5),%a0
	move.l 266(%a0),-1120(%a5)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l -1176(%a5),%d3
	add.l %d3,%d3
	move.l %d3,-1104(%a5)
	moveq #0,%d0
	move.w -1174(%a5),%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.l %d0,-1176(%a5)
	lea (12,%sp),%sp
	tst.b -1100(%a5)
	jeq .L3892
	tst.w -1116(%a5)
	jne .L3893
.L3574:
	moveq #0,%d7
.L3457:
	tst.w -1144(%a5)
	jne .L3894
	move.w -1136(%a5),%d5
	ext.l %d5
	move.l -1168(%a5),-1176(%a5)
	move.l -1176(%a5),%d3
	add.l %d3,%d3
.L3456:
	move.l %a2,%d0
.L3449:
	move.l -1148(%a5),%d6
	add.l %d0,%d6
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w -1174(%a5),%d0
	lsl.w #3,%d0
	move.w %d0,14676068
	move.w %d0,14676066
	move.w %d0,14676064
	move.w #0,14676070
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %a2,%d0
	move.l %d0,-1172(%a5)
	move.l %d5,%d7
	lsl.l #6,%d7
	or.w -1174(%a5),%d7
	moveq #0,%d4
	moveq #2,%d3
.L3450:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l %a4,-(%sp)
	move.l %d4,-(%sp)
	move.l -1124(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %a2,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %a4,%d0
	add.l %a2,%d0
	move.l %d0,14676044
	subq.l #1,%d3
	jeq .L3451
.L3895:
	move.l -1172(%a5),14676040
	move.l %d6,14676052
	move.w %d7,14676056
	moveq #1,%d3
	moveq #3,%d4
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l %a4,-(%sp)
	move.l %d4,-(%sp)
	move.l -1124(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %a2,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %a4,%d0
	add.l %a2,%d0
	move.l %d0,14676044
	subq.l #1,%d3
	jne .L3895
.L3451:
	move.w #0,14676064
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d7,14676056
	move.l 8(%a5),%a4
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3452
	muls.w #36,%d0
	move.l 246(%a4),%a0
	move.l %d2,16(%a0,%d0.l)
	move.l -1184(%a5),%d2
	move.l -1180(%a5),%d3
	move.l %d2,28(%a0,%d0.l)
	move.l %d3,32(%a0,%d0.l)
	move.l %a2,(%a0,%d0.l)
	move.l %d6,4(%a0,%d0.l)
	move.l -1176(%a5),8(%a0,%d0.l)
	move.l %d5,12(%a0,%d0.l)
	move.l %a2,-894(%a5)
	move.l %d6,-890(%a5)
	move.l -1176(%a5),-886(%a5)
	move.l %d5,-882(%a5)
	lea (-896,%a5),%a2
	move.w #1,-896(%a5)
	moveq #0,%d0
	move.w 18(%a6),%d0
	move.l %d0,-(%sp)
	move.w 16(%a6),%d0
	move.l %d0,-(%sp)
	pea 2(%a2)
	move.l -1132(%a5),-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3478
.L3844:
	move.b 20(%a6),%d4
	move.w 12(%a6),%d3
	moveq #0,%d2
	move.w %d3,%d2
	move.l %d2,-1176(%a5)
	cmp.b #1,%d4
	jhi .L3896
.L3435:
	move.b 21(%a6),-1063(%a5)
	move.l 8(%a6),%d2
	move.b %d4,%d5
	addq.b #1,%d5
	move.b %d5,-1104(%a5)
	clr.w %d1
	move.b %d5,%d1
	move.l %d2,%a1
	move.l 8(%a5),%a4
	move.l 246(%a4),%a2
	lea (16,%a2),%a0
	move.l %a2,%d0
	add.l #1168,%d0
.L3439:
	cmp.l (%a0),%d2
	jeq .L3897
.L3482:
	lea (36,%a0),%a0
	cmp.l %a0,%d0
	jne .L3439
	move.l -1128(%a5),%a2
	move.l (%a2),-1148(%a5)
	move.l 4(%a2),-1184(%a5)
	tst.w %d3
	jne .L3484
	moveq #1,%d0
	cmp.l -1184(%a5),%d0
	jcc .L3268
	move.l -1148(%a5),%a2
	move.b 1(%a2),%d0
	moveq #0,%d1
	move.b %d0,%d1
	muls.w %d4,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l -1184(%a5),%d0
	jhi .L3269
	move.l -1184(%a5),%a0
	sub.l %d0,%a0
	cmp.l %d1,%a0
	jcs .L3272
	mulu.w #13,%d1
	cmp.l %a0,%d1
	jhi .L3272
	moveq #0,%d1
	moveq #0,%d7
	moveq #2,%d0
	move.l %d0,-1144(%a5)
	moveq #1,%d3
	move.l %d3,-1124(%a5)
.L3485:
	btst #0,%d4
	jeq .L3579
	moveq #9,%d3
	move.l %d3,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1096(%a5)
	move.w #16,%a2
	add.l %d0,%a2
	move.l %a2,-1100(%a5)
	move.l -1144(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1140(%a5)
	add.l %d0,%d0
	moveq #2,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -1108(%a5),-(%sp)
	lea (-1026,%a5),%a0
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place
	move.b -1025(%a5),%d5
	and.b #1,%d5
	move.b %d5,-1120(%a5)
	addq.l #8,%sp
	jeq .L3478
.L3912:
	move.l -1024(%a5),-1084(%a5)
	move.l -1140(%a5),-(%sp)
	clr.l -(%sp)
	move.l -1084(%a5),-(%sp)
	jsr memset
	move.l -1144(%a5),-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	move.l %d0,-1068(%a5)
	move.l -1144(%a5),%d6
	add.l %d6,%d6
	move.l %d6,-1136(%a5)
	lea (20,%sp),%sp
	tst.l -1176(%a5)
	jeq .L3580
	move.l -1176(%a5),-1172(%a5)
	move.l %d2,-1168(%a5)
	move.l -1168(%a5),%a1
	add.l -1172(%a5),%a1
	move.l -1168(%a5),%a0
	moveq #0,%d1
.L3501:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3898
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3501
	move.l -1168(%a5),%a1
	move.b -1120(%a5),-1116(%a5)
	move.l -1172(%a5),%d0
.L3500:
	moveq #1,%d1
	cmp.l -1184(%a5),%d1
	jcc .L3268
	move.l %a6,-1080(%a5)
	move.w %d4,%a6
.L3505:
	move.l -1148(%a5),%a2
	move.b 1(%a2),%d5
	moveq #0,%d4
	move.b %d5,%d4
	move.w %a6,%d1
	muls.w %d5,%d1
	and.l #255,%d1
	mulu.w #13,%d1
	addq.l #4,%d1
	cmp.l -1184(%a5),%d1
	jhi .L3269
	move.l -1184(%a5),%a0
	sub.l %d1,%a0
	cmp.l %d4,%a0
	jcs .L3272
	move.w %d4,%d3
	mulu.w #13,%d3
	cmp.l %a0,%d3
	jhi .L3272
	tst.l %d0
	jne .L3503
	tst.b -1116(%a5)
	jne .L3504
.L3936:
	move.l -1068(%a5),%d3
	add.l %d3,-1136(%a5)
	move.l -1172(%a5),%d0
	jeq .L3899
	move.w %a6,%d4
	move.l -1080(%a5),%a6
	move.l -1168(%a5),%a1
	add.l -1172(%a5),%a1
	move.l -1168(%a5),%a0
	moveq #0,%d1
	jra .L3501
.L3562:
	move.l %d1,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3340
	jra .L3900
.L3866:
	sub.l %d1,%d4
	move.l %d5,%a0
	add.l %d1,%d5
	clr.b %d2
	jra .L3334
.L3879:
	move.l %d5,%a0
	jra .L3280
.L3878:
	tst.b %d3
	jeq .L3338
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3276:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3550
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3276
.L3908:
	cmp.w #0,%a1
	jeq .L3273
	subq.l #1,%a1
	cmp.l -1192(%a5),%a1
	jls .L3273
	move.l %a1,-1192(%a5)
	tst.b %d2
	jeq .L3901
.L3279:
	tst.b -1176(%a5)
	jne .L3902
	move.w -1190(%a5),%d2
	addq.w #2,%d2
	move.w %d2,%d0
	moveq #15,%d6
	lsr.w %d6,%d0
	add.w %d0,%d2
	asr.w #1,%d2
	move.w -1116(%a5),%d0
	sub.w %d2,%d0
	cmp.w -1168(%a5),%d0
	jge .L3903
	muls.w #11,%d1
	move.w %d1,%d6
	add.w #14,%d6
	moveq #46,%d3
	sub.w %d1,%d3
	move.w -1168(%a5),%d2
.L3295:
	move.l -1192(%a5),%d1
	addq.l #2,%d1
	moveq #15,%d0
	and.l %d1,%d0
	sne %d0
	ext.w %d0
	lsr.l #4,%d1
	move.l %d1,%a4
	sub.w %d0,%a4
	move.l -1160(%a5),%a0
	move.l 3608(%a0),%d0
	cmp.l -1156(%a5),%d0
	jcs .L3904
	move.l %d0,%d1
	lsl.l #4,%d1
	move.l %d1,%a1
	sub.l %d0,%a1
	add.l %a1,%a1
	add.l -1124(%a5),%a1
	cmp.l -1156(%a5),%d0
	jne .L3905
.L3302:
	move.l -1196(%a5),%a0
	move.b 2(%a0),%d1
	move.l 8(%a5),%a0
	cmp.b 338(%a0),%d1
	jeq .L3555
.L3909:
	cmp.b 339(%a0),%d1
	jeq .L3556
	moveq #1,%d4
	cmp.l -1184(%a5),%d4
	jcs .L3311
	moveq #95,%d5
	sub.l -1184(%a5),%d5
	moveq #1,%d7
	sub.l -1184(%a5),%d7
	move.l %d7,-1184(%a5)
.L3310:
	move.l -1140(%a5),%a0
	move.b %d1,(%a0,%d5.l)
	move.l 8(%a5),%a0
	move.l -1184(%a5),340(%a0)
	move.w %d2,%d4
	add.w #15,%d4
	asr.w #4,%d4
	add.w %a4,%d4
	move.w %d2,%d1
	and.w #-16,%d1
	cmp.w -1120(%a5),%d1
	slt %d1
	neg.b %d1
	moveq #39,%d5
	cmp.l %d0,%d5
	scc %d0
	neg.b %d0
	and.b %d0,%d1
	jeq .L3317
	move.w %d4,%d0
	lsl.w #4,%d0
	cmp.w -1136(%a5),%d0
	jle .L3317
	tst.w %d3
	jle .L3906
	lea g_anon_59670448bd87f115ecd16558fbb4e849_12,%a0
	move.l -1184(%a5),%a4
	move.b (%a0,%a4.l),21(%a1)
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,(%a1)
	move.w %d3,2(%a1)
	move.w %d4,4(%a1)
	add.w %d3,%d6
	move.w %d6,6(%a1)
	move.l -1188(%a5),8(%a1)
	move.w %a3,12(%a1)
	clr.w 14(%a1)
	move.w %d2,16(%a1)
	move.w %d3,18(%a1)
	clr.b 20(%a1)
	move.l #1048576,22(%a1)
	clr.l 26(%a1)
	move.l -1160(%a5),%a4
	addq.l #1,3608(%a4)
.L3910:
	addq.l #4,-1196(%a5)
	move.l -1148(%a5),%d2
	cmp.l -1196(%a5),%d2
	jne .L3257
	jra .L3907
.L3877:
	move.l -1188(%a5),%d1
	add.l %a3,%d1
	move.l -1188(%a5),%a0
	moveq #0,%d0
.L3264:
	cmp.b #12,(%a0)
	jeq .L3548
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %d1,%a0
	jne .L3264
.L3263:
	cmp.w #0,%a3
	jeq .L3549
	move.l %a3,%d4
	move.l -1188(%a5),%d5
	clr.w %d1
	clr.l -1192(%a5)
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
	jra .L3266
.L3550:
	moveq #4,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3276
	jra .L3908
.L3880:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d2
	jra .L3265
.L3905:
	move.w %d2,%d4
	asr.w #4,%d4
	move.w %d2,%d1
	add.w #15,%d1
	asr.w #4,%d1
	add.w %a4,%d1
	move.l -1104(%a5),%a0
.L3307:
	cmp.w (%a0),%d1
	jle .L3308
	cmp.w 4(%a0),%d4
	jge .L3308
	move.w %d3,%d5
	add.w %d6,%d5
	cmp.w 2(%a0),%d5
	jle .L3308
	cmp.w 6(%a0),%d3
	jge .L3308
	move.w 18(%a0),%d3
	sub.w %d6,%d3
.L3308:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L3307
	move.l -1196(%a5),%a0
	move.b 2(%a0),%d1
	move.l 8(%a5),%a0
	cmp.b 338(%a0),%d1
	jne .L3909
.L3555:
	moveq #94,%d5
	clr.l -1184(%a5)
	jra .L3310
.L3906:
	moveq #1,%d3
	lea g_anon_59670448bd87f115ecd16558fbb4e849_12,%a0
	move.l -1184(%a5),%a4
	move.b (%a0,%a4.l),21(%a1)
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,(%a1)
	move.w %d3,2(%a1)
	move.w %d4,4(%a1)
	add.w %d3,%d6
	move.w %d6,6(%a1)
	move.l -1188(%a5),8(%a1)
	move.w %a3,12(%a1)
	clr.w 14(%a1)
	move.w %d2,16(%a1)
	move.w %d3,18(%a1)
	clr.b 20(%a1)
	move.l #1048576,22(%a1)
	clr.l 26(%a1)
	move.l -1160(%a5),%a4
	addq.l #1,3608(%a4)
	jra .L3910
.L3564:
	moveq #11,%d0
	jra .L3346
.L3546:
	moveq #0,%d0
	move.l %d0,(%a0)
	move.l -1020(%a5),4(%a0)
	move.l -1016(%a5),8(%a0)
	move.l -1012(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3221
	jra .L3223
.L3897:
	tst.b 18(%a0)
	jne .L3482
	cmp.w #16,12(%a0)
	jne .L3482
	cmp.w 14(%a0),%d1
	jne .L3482
	cmp.w 16(%a0),%d3
	jne .L3482
	move.l -16(%a0),%d4
	move.l -12(%a0),%d3
	move.l -8(%a0),-1124(%a5)
	move.l -4(%a0),%a2
	move.l -1124(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1144(%a5)
.L3483:
	move.w 16(%a6),%d5
	moveq #0,%d2
	move.w 18(%a6),%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	move.l -1124(%a5),-(%sp)
	move.l -1144(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1132(%a5),-(%sp)
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip,%a4
	jsr (%a4)
	lea (32,%sp),%sp
	moveq #0,%d0
	move.b -1063(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	addq.w #1,%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	move.l -1124(%a5),-(%sp)
	move.l -1144(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1132(%a5),-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	jra .L3478
.L3561:
	clr.l -1188(%a5)
	move.l -1176(%a5),%a0
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	clr.w -1144(%a5)
	moveq #1,%d2
	jra .L3334
.L3870:
	tst.b %d0
	jne .L3348
	cmp.l %a3,%d4
	jeq .L3348
.L3353:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3351
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1144(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d2
	jle .L3567
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs7j3vM9u0MWZ_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d4,%a3
	jne .L3353
	jra .L3348
.L3436:
	move.l 8(%a5),%a2
	move.l 246(%a2),%a0
	lea (16,%a0),%a1
	move.l %a0,%d0
	add.l #1168,%d0
.L3438:
	cmp.l #g_anon_134274bcb441d35a67d50a89cf2e6a23_8,(%a1)
	jeq .L3911
.L3479:
	lea (36,%a1),%a1
	cmp.l %d0,%a1
	jne .L3438
	pea 20.w
	move.l -1108(%a5),-(%sp)
	lea (-1032,%a5),%a0
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1031(%a5)
	jeq .L3478
	move.l -1030(%a5),%a0
	moveq #0,%d1
	move.w -1174(%a5),%d1
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsr.l #4,%d0
	move.l %d0,%a1
	moveq #15,%d4
	add.l %d0,%d4
	and.l #31,%d4
	moveq #-1,%d0
	move.l %d0,%d2
	lsr.l %d4,%d2
	not.l %d2
	moveq #16,%d4
	sub.l %a1,%d4
	and.l #31,%d4
	move.l %d0,%d5
	lsr.l %d4,%d5
	and.l %d2,%d5
	and.l #1431655764,%d5
	move.l %d5,(%a0)
	move.l %d1,%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l %d1,%a1
	move.l %a1,%d1
	add.l %a1,%d1
	lsr.l #5,%d1
	move.l %d1,%a1
	moveq #15,%d2
	add.l %d1,%d2
	moveq #31,%d6
	and.l %d6,%d2
	move.l %d0,%d1
	lsr.l %d2,%d1
	not.l %d1
	moveq #16,%d2
	sub.l %a1,%d2
	and.l %d6,%d2
	move.l %d0,%d4
	lsr.l %d2,%d4
	and.l %d1,%d4
	and.l #-1431655766,%d4
	move.l %d4,4(%a0)
	move.l -1176(%a5),%d7
	lsr.l #1,%d7
	moveq #15,%d2
	add.l %d7,%d2
	and.l %d6,%d2
	move.l %d0,%d1
	lsr.l %d2,%d1
	not.l %d1
	moveq #16,%d2
	sub.l %d7,%d2
	and.l %d6,%d2
	lsr.l %d2,%d0
	and.l %d0,%d1
	and.l #1431655764,%d1
	move.l %d1,8(%a0)
	move.l %d4,12(%a0)
	move.l %d5,16(%a0)
	move.l 8(%a5),%a2
	move.l 262(%a2),%d0
	cmp.l %d0,%d6
	jcs .L3452
	muls.w #36,%d0
	move.l 246(%a2),%a1
	add.l %d0,%a1
	move.l #g_anon_134274bcb441d35a67d50a89cf2e6a23_8,16(%a1)
	moveq #16,%d0
	swap %d0
	or.w %d3,%d0
	move.l %d0,28(%a1)
	clr.l 32(%a1)
	move.l %a0,(%a1)
	move.l %a0,4(%a1)
	moveq #2,%d4
	move.l %d4,8(%a1)
	moveq #5,%d5
	move.l %d5,12(%a1)
	moveq #4,%d1
	move.w #5,%a1
	moveq #2,%d0
.L3480:
	pea 17.w
	moveq #0,%d2
	move.w 18(%a6),%d2
	move.l %d2,-(%sp)
	move.w 16(%a6),%d2
	move.l %d2,-(%sp)
	move.l %a1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a0,-(%sp)
	move.l -1132(%a5),-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3478
.L3911:
	tst.b 18(%a1)
	jne .L3479
	cmp.w #16,12(%a1)
	jne .L3479
	cmp.w 14(%a1),%d3
	jne .L3479
	tst.w 16(%a1)
	jne .L3479
	move.l -16(%a1),%a0
	move.l -8(%a1),%d0
	move.l -4(%a1),%a1
	move.l %d0,%d1
	add.l %d0,%d1
	pea 17.w
	moveq #0,%d2
	move.w 18(%a6),%d2
	move.l %d2,-(%sp)
	move.w 16(%a6),%d2
	move.l %d2,-(%sp)
	move.l %a1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a0,-(%sp)
	move.l -1132(%a5),-(%sp)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3478
.L3883:
	move.w %d1,%d0
	move.b 20(%a6),%d4
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l -1160(%a5),%d1
	move.l -1160(%a5),%a0
	jra .L3430
.L3903:
	move.w -1100(%a5),%d2
	sub.w -1190(%a5),%d2
	cmp.w -1168(%a5),%d2
	jge .L3293
	move.w -1168(%a5),%d2
.L3293:
	cmp.w %d2,%d0
	jge .L3294
	move.w %d0,%d2
.L3294:
	muls.w #11,%d1
	move.w %d1,%d6
	add.w #14,%d6
	moveq #46,%d3
	sub.w %d1,%d3
	jra .L3295
.L3568:
	move.l %d4,%a3
.L3842:
	sub.l %a6,%a6
	jra .L3348
.L3579:
	moveq #11,%d3
	move.l %d3,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1096(%a5)
	move.w #16,%a2
	add.l %d0,%a2
	move.l %a2,-1100(%a5)
	move.l -1144(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1140(%a5)
	add.l %d0,%d0
	moveq #2,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -1108(%a5),-(%sp)
	lea (-1026,%a5),%a0
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place
	move.b -1025(%a5),%d5
	and.b #1,%d5
	move.b %d5,-1120(%a5)
	addq.l #8,%sp
	jeq .L3478
	jra .L3912
.L3569:
	moveq #0,%d1
	jra .L3358
.L3902:
	move.l -1196(%a5),%a4
	move.b 2(%a4),%d2
	move.l -1172(%a5),%a0
	addq.l #6,%a0
	moveq #0,%d0
	move.l -1084(%a5),%a1
.L3283:
	cmp.b 12(%a0),%d2
	jeq .L3913
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3283
	move.w -1116(%a5),%d3
	move.w #60,%a1
	move.w -1190(%a5),%d0
	addq.w #2,%d0
	move.w %d0,%d2
	moveq #15,%d4
	lsr.w %d4,%d2
	add.w %d0,%d2
	asr.w #1,%d2
	move.w %d3,%a0
	sub.w %d2,%a0
	move.w -1168(%a5),%d5
	cmp.w %a0,%d5
	jle .L3914
.L3536:
	move.w %d1,%d4
	muls.w #11,%d4
	move.w %d4,%d6
	add.w #14,%d6
	move.w %a1,%d3
	sub.w %d6,%d3
	move.w -1168(%a5),%d2
.L3292:
	tst.l -1112(%a5)
	jeq .L3554
	moveq #5,%d5
	cmp.l -1096(%a5),%d5
	jcc .L3304
	move.l -1112(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3296:
	move.w %d0,%a0
	add.w %d2,%a0
	move.l -1172(%a5),%a4
	move.w 10(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3305
	add.w #-9,%d0
	cmp.w %a0,%d0
	jge .L3305
	move.l -1172(%a5),%a4
	move.w 14(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jls .L3915
	cmp.w #16,%d0
	jhi .L3916
.L3319:
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 12(%a4),%d1
	sub.w %d0,%d1
	moveq #-17,%d0
	sub.w %d4,%d0
	move.w %d0,%d5
	add.w %d1,%d5
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3305
	cmp.w %a1,%d1
	jge .L3305
	move.w %d5,%d3
.L3305:
	cmp.b #1,-1176(%a5)
	jeq .L3295
	tst.l -1108(%a5)
	jeq .L3558
	moveq #5,%d0
	cmp.l -1080(%a5),%d0
	jcc .L3304
	move.l -1108(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3321:
	move.l -1172(%a5),%a4
	move.w 26(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3322
	add.w #-9,%d0
	cmp.w %a0,%d0
	jlt .L3917
.L3322:
	cmp.b #2,-1176(%a5)
	jeq .L3295
	tst.l -1088(%a5)
	jeq .L3559
	moveq #5,%d0
	cmp.l -1072(%a5),%d0
	jcc .L3304
	move.l -1088(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3325:
	move.l -1172(%a5),%a4
	move.w 42(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3326
.L3946:
	add.w #-9,%d0
	cmp.w %a0,%d0
	jge .L3326
	move.w 46(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jls .L3918
	cmp.w #16,%d0
	jhi .L3919
.L3328:
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 44(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3326
	move.w %d3,%d0
	add.w %d6,%d0
	cmp.w %d1,%d0
	jle .L3326
	moveq #-17,%d3
	sub.w %d4,%d3
	add.w %d1,%d3
.L3326:
	cmp.b #3,-1176(%a5)
	jeq .L3295
	tst.l -1076(%a5)
	jeq .L3560
	moveq #5,%d0
	cmp.l -1068(%a5),%d0
	jcc .L3304
	move.l -1076(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3329:
	move.l -1172(%a5),%a4
	move.w 58(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3295
	add.w #-9,%d0
	cmp.w %a0,%d0
	jge .L3295
	move.w 62(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jls .L3920
	cmp.w #16,%d0
	jhi .L3921
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 60(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3295
.L3949:
	move.w %d3,%d0
	add.w %d6,%d0
	cmp.w %d1,%d0
	jle .L3295
	moveq #-17,%d3
	sub.w %d4,%d3
	add.w %d1,%d3
	jra .L3295
.L3183:
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_36,-336(%a5)
	moveq #7,%d0
	move.l %d0,-332(%a5)
	move.l 8(%a5),%a2
	move.w 598(%a2),%a4
	lea (160,%a4),%a4
	move.w %a4,-328(%a5)
	move.w #10,-326(%a5)
	clr.b -324(%a5)
	move.l 558(%a2),%a0
	moveq #15,%d0
	cmp.l 562(%a2),%d0
	jcc .L3191
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 8(%a5),%a4
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #2,%d7
	lea (-322,%a5),%a0
	move.w #23,%a1
	jra .L3540
.L3556:
	moveq #95,%d5
	moveq #1,%d4
	move.l %d4,-1184(%a5)
	jra .L3310
.L3571:
	moveq #0,%d4
	moveq #0,%d0
	jra .L3381
.L3484:
	move.l -1176(%a5),%d3
	add.l %d2,%d3
	moveq #0,%d0
.L3486:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3922
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3486
	move.l -1176(%a5),-(%sp)
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	move.l -1184(%a5),-(%sp)
	move.l -1148(%a5),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,%d7
.L3490:
	moveq #0,%d1
	move.l %d2,%d5
	move.l -1176(%a5),%d6
.L3495:
	move.l %d5,%a0
	moveq #0,%d0
.L3496:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3923
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3496
.L3845:
	move.l %d7,%d3
	addq.l #2,%d3
	moveq #15,%d0
	and.l %d3,%d0
	sne %d0
	ext.w %d0
	lsr.l #4,%d3
	move.l %d3,%a2
	sub.w %d0,%a2
	move.l %a2,-1124(%a5)
	move.l %a2,%d3
	add.l %a2,%d3
	move.l %d3,-1144(%a5)
	jra .L3485
.L3383:
	move.l -1160(%a5),%a4
	move.l 1200(%a4),-1196(%a5)
	move.l -1156(%a5),%a2
	lea (2408,%a2),%a2
	move.l %a2,-1088(%a5)
	tst.l -1196(%a5)
	jeq .L3386
	move.l -1196(%a5),%d0
	lsl.l #4,%d0
	sub.l -1196(%a5),%d0
	add.l %d0,%d0
	add.l %a4,%d0
	move.l %d0,-1168(%a5)
	move.l 8(%a5),%a4
	move.l 330(%a4),-1148(%a5)
	move.l 334(%a4),-1140(%a5)
	move.l 318(%a4),-1108(%a5)
	lea __mulsi3,%a3
	move.l -1140(%a5),-(%sp)
	move.l -1148(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,-1176(%a5)
	move.l -1148(%a5),%d2
	lsl.l #6,%d2
	move.l %d2,-1184(%a5)
	move.l %a2,%a6
	clr.l -1192(%a5)
	move.l -1160(%a5),-1188(%a5)
	clr.l -1196(%a5)
	move.l -1188(%a5),-1104(%a5)
.L3387:
	move.l -1156(%a5),%a2
	move.l 3608(%a2),%d2
	cmp.l -1192(%a5),%d2
	jls .L3390
.L3926:
	move.w 16(%a6),%d0
	move.l -1104(%a5),%a4
	move.w 16(%a4),%d1
	cmp.w %d0,%d1
	jne .L3924
	move.l -1104(%a5),%a2
	move.w 18(%a2),%d1
	cmp.w 18(%a6),%d1
	jne .L3392
	move.l 8(%a6),%a4
	cmp.l 8(%a2),%a4
	jne .L3392
	move.w 12(%a2),%d1
	cmp.w 12(%a6),%d1
	jne .L3392
	move.w 14(%a2),%d3
	cmp.w 14(%a6),%d3
	jne .L3392
	move.b 20(%a6),%d3
	move.b 20(%a2),%d1
	cmp.b #1,%d3
	jls .L3925
	cmp.b #1,%d1
	jls .L3392
	cmp.b %d3,%d1
	jne .L3392
	cmp.b #4,%d3
	jeq .L3396
.L3397:
	move.b 28(%a6),%d1
	move.l -1104(%a5),%a2
	cmp.b 28(%a2),%d1
	jne .L3392
	move.w 22(%a2),%d1
	cmp.w 22(%a6),%d1
	jne .L3392
	move.w 24(%a2),%d3
	cmp.w 24(%a6),%d3
	jne .L3392
	move.w 26(%a2),%d4
	cmp.w 26(%a6),%d4
	jne .L3392
	move.w (%a2),%d5
	cmp.w (%a6),%d5
	jne .L3392
	move.w 2(%a2),%d6
	cmp.w 2(%a6),%d6
	jne .L3392
	move.w 4(%a2),%d7
	cmp.w 4(%a6),%d7
	jne .L3392
	move.w 6(%a2),%d1
	cmp.w 6(%a6),%d1
	jne .L3392
.L3404:
	moveq #30,%d3
	add.l %d3,-1104(%a5)
	addq.l #1,-1192(%a5)
	lea (30,%a6),%a6
	move.l -1168(%a5),%d4
	cmp.l -1104(%a5),%d4
	jeq .L3386
.L3850:
	move.l -1156(%a5),%a2
	move.l 3608(%a2),%d2
	cmp.l -1192(%a5),%d2
	jhi .L3926
.L3390:
	tst.l %d2
	jeq .L3393
	move.l -1104(%a5),%a2
	move.w 16(%a2),%d0
.L3392:
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l #2408,%d1
	add.l -1156(%a5),%d1
	move.l -1088(%a5),%a0
.L3399:
	cmp.w 16(%a0),%d0
	jeq .L3927
.L3400:
	lea (30,%a0),%a0
	cmp.l %d1,%a0
	jne .L3399
.L3393:
	move.l -1104(%a5),%a2
	move.w (%a2),-1188(%a5)
	move.w 2(%a2),%d7
	move.w 4(%a2),-1172(%a5)
	move.w 6(%a2),%d5
	move.w -1188(%a5),%d2
	jmi .L3928
	move.l -1132(%a5),%a4
	move.w 6(%a4),%d0
	jmi .L3929
.L3408:
	asr.w #4,%d0
	cmp.w -1172(%a5),%d0
	jle .L3409
	move.w -1172(%a5),%d0
.L3409:
	move.w %d7,%d3
	jmi .L3930
	move.w %d5,%d1
	cmp.w #179,%d5
	jgt .L3572
.L3944:
	move.w %d5,%d6
.L3411:
	cmp.w %d2,%d0
	jle .L3404
	cmp.w %d3,%d1
	jle .L3404
	tst.l -1148(%a5)
	jeq .L3384
	sub.w %d2,%d0
	move.w %d0,-1142(%a5)
	move.w %d3,%a2
	move.l -1148(%a5),-(%sp)
	pea 1024.w
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d4
	sub.w %d3,%d6
	moveq #0,%d3
	move.w %d6,%d3
	add.l %a2,%d3
	move.w -1142(%a5),%d1
	add.l %d1,%d1
	move.w -1138(%a5),%d6
	sub.w %d1,%d6
	move.w %d6,-1136(%a5)
	move.l -1132(%a5),%a4
	move.l 16(%a4),%d0
	move.w %d0,%a4
	sub.w %d1,%a4
	add.w %d2,%d2
	and.l #65535,%d2
	move.l -1108(%a5),%d6
	add.l %d2,%d6
	move.l %d6,-1124(%a5)
	move.l -1132(%a5),%a0
	move.l 12(%a0),-(%sp)
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	move.l -1132(%a5),%a1
	add.l (%a1),%d2
	move.w -1142(%a5),%d6
	and.w #63,%d6
	move.l -1104(%a5),-1144(%a5)
	move.w %d7,-1116(%a5)
	move.w %d5,-1112(%a5)
	move.w -1136(%a5),%d5
	move.l -1124(%a5),%d7
	move.l %d2,-1124(%a5)
	move.l %a6,-1136(%a5)
	move.l %d0,%a6
.L3413:
	move.l %d3,%d2
	sub.l %a2,%d2
	cmp.l %d2,%d4
	jcc .L3414
	move.l %d4,%d2
.L3414:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #2544,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d5,14676068
	move.w %a4,14676070
	move.l %a2,-(%sp)
	move.l -1176(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	add.l %d7,%d0
	move.l %d0,14676048
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	add.l -1124(%a5),%d0
	move.l %d0,14676052
	move.l %d2,-(%sp)
	move.l -1184(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	or.l %d6,%d0
	move.w %d0,14676056
	add.l %d2,%a2
	cmp.l %d3,%a2
	jcs .L3413
	move.l -1144(%a5),-1104(%a5)
	move.w -1116(%a5),%d7
	move.w -1112(%a5),%d5
	move.l -1136(%a5),%a6
	moveq #39,%d1
	cmp.l -1196(%a5),%d1
	jcs .L3404
	move.w -1194(%a5),%d0
	ext.l %d0
	lsl.l #3,%d0
	lea (-660,%a5),%a0
	move.w -1188(%a5),(%a0,%d0.l)
	move.w %d7,2(%a0,%d0.l)
	move.w -1172(%a5),4(%a0,%d0.l)
	move.w %d5,6(%a0,%d0.l)
	move.l -340(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-1196(%a5)
	move.l %d2,-340(%a5)
	moveq #30,%d3
	add.l %d3,-1104(%a5)
	addq.l #1,-1192(%a5)
	lea (30,%a6),%a6
	move.l -1168(%a5),%d4
	cmp.l -1104(%a5),%d4
	jne .L3850
	jra .L3386
.L3886:
	move.l 16(%a2),%d5
	move.l 12(%a2),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d6
	add.w #-40,%d6
	move.l 56(%a4),%a1
	lea (1,%a1),%a0
	move.l 40(%a4),%d3
	move.l 36(%a4),%a3
	cmp.l %d3,%a0
	jcc .L3525
	move.w #56,-1196(%a5)
	clr.w %d0
	jra .L3530
.L3583:
	sub.l %a6,%a6
	jra .L3517
.L3442:
	move.l -1176(%a5),%d3
	add.l %d3,%d3
	move.l %d3,%a4
	move.l #__mulsi3,-1124(%a5)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%a0
	tst.b -1100(%a5)
	jne .L3585
	cmp.l #2097151,%d2
	jhi .L3585
	move.l %d0,-(%sp)
	move.l -1108(%a5),-(%sp)
	lea (-1038,%a5),%a0
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1037(%a5)
	jeq .L3445
	move.l -1036(%a5),%d0
	clr.l -1148(%a5)
	move.l -1148(%a5),%d6
	add.l %d0,%d6
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w -1174(%a5),%d0
	lsl.w #3,%d0
	move.w %d0,14676068
	move.w %d0,14676066
	move.w %d0,14676064
	move.w #0,14676070
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %a2,%d0
	move.l %d0,-1172(%a5)
	move.l %d5,%d7
	lsl.l #6,%d7
	or.w -1174(%a5),%d7
	moveq #0,%d4
	moveq #2,%d3
	jra .L3450
.L3554:
	moveq #50,%d5
	jra .L3296
.L3548:
	move.l %d0,%a3
	jra .L3263
.L3913:
	lsl.l #4,%d0
	lea (-726,%a5),%a0
	lea (%a0,%d0.l),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L3931
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3304
	clr.w %d4
	move.b 5(%a0),%d4
.L3285:
	move.l -1172(%a5),%a4
	lea 6(%a4,%d0.l),%a0
	move.w 4(%a0),%d3
	move.w 6(%a0),%a1
	subq.w #3,%a1
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jhi .L3299
.L3937:
	moveq #8,%d0
.L3300:
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3938:
	move.w -1190(%a5),%d0
	addq.w #2,%d0
	move.w %d0,%d2
	moveq #15,%d4
	lsr.w %d4,%d2
	add.w %d0,%d2
	asr.w #1,%d2
	move.w %d3,%a0
	sub.w %d2,%a0
	move.w -1168(%a5),%d5
	cmp.w %a0,%d5
	jgt .L3536
.L3914:
	move.w -1100(%a5),%d2
	sub.w -1190(%a5),%d2
	cmp.w -1168(%a5),%d2
	jlt .L3932
	cmp.w %a0,%d2
	jgt .L3933
.L3291:
	move.w %d1,%d4
	muls.w #11,%d4
	move.w %d4,%d6
	add.w #14,%d6
	move.w %a1,%d3
	sub.w %d6,%d3
	jra .L3292
.L3863:
	and.l #255,%d0
	move.l %d0,-1196(%a5)
	moveq #9,%d3
	cmp.l %a4,%d3
	jcc .L3191
	moveq #0,%d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	cmp.l %a4,%d0
	jhi .L3235
	move.w #16,%a2
	move.w #1,%a6
	move.l %a4,%d5
	move.l -1160(%a5),%a4
	move.l -1196(%a5),-1184(%a5)
	move.l %d2,%a1
.L3233:
	move.l %d5,%d1
	sub.l %d0,%d1
	moveq #15,%d4
	cmp.l %d1,%d4
	jcc .L3235
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L3236
	lea (%a3,%d0.l),%a0
	moveq #0,%d1
	move.b 12(%a0),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b 13(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	moveq #0,%d4
	move.b 14(%a0),%d4
	lsl.l #8,%d4
	or.l %d0,%d4
	moveq #0,%d0
	move.b 10(%a0),%d0
	lsl.l #8,%d0
	or.b 11(%a0),%d0
	move.l %d0,-1192(%a5)
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	move.l %d0,-1188(%a5)
	moveq #0,%d1
	move.b 6(%a0),%d1
	lsl.l #8,%d1
	or.b 7(%a0),%d1
	moveq #0,%d3
	move.b 4(%a0),%d3
	lsl.l #8,%d3
	or.b 5(%a0),%d3
	move.b 3(%a0),-1196(%a5)
	move.b 2(%a0),%d6
	move.b 1(%a0),%d7
	move.b (%a0),%d2
	move.w %a1,%d0
	ext.l %d0
	lsl.l #4,%d0
	add.l #3612,%d0
	or.b 15(%a0),%d4
	move.l %d4,(%a4,%d0.l)
	move.w %d3,4(%a4,%d0.l)
	move.w %d1,6(%a4,%d0.l)
	move.w -1186(%a5),8(%a4,%d0.l)
	move.b %d2,10(%a4,%d0.l)
	move.b %d7,11(%a4,%d0.l)
	move.b %d6,12(%a4,%d0.l)
	move.b -1196(%a5),13(%a4,%d0.l)
	move.w -1190(%a5),14(%a4,%d0.l)
	move.l 4252(%a4),%a1
	addq.l #1,%a1
	move.l %a1,4252(%a4)
.L3236:
	cmp.l -1184(%a5),%a6
	jeq .L3934
.L3234:
	addq.l #1,%a6
	moveq #0,%d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	add.l %a2,%d0
	lea (16,%a2),%a2
	cmp.l %d5,%d0
	jls .L3233
.L3235:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3869:
	tst.b %d0
	jne .L3547
	move.l 8(%a5),%a2
	lea (244,%a2),%a2
	move.l %a2,-1140(%a5)
	clr.b -1176(%a5)
	jra .L3249
.L3917:
	move.w 30(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jhi .L3323
	moveq #8,%d0
.L3324:
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 28(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3322
	move.w %d3,%d0
	add.w %d6,%d0
	cmp.w %d1,%d0
	jle .L3322
	moveq #-17,%d3
	sub.w %d4,%d3
	add.w %d1,%d3
	jra .L3322
.L3503:
	add.l -1148(%a5),%d1
	move.l %d1,-1200(%a5)
	tst.b %d5
	jeq .L3338
	move.l %a1,%a2
	move.l %a1,%d6
	add.l %d0,%d6
	sub.l %a4,%a4
.L3508:
	move.b (%a1),%d0
	addq.l #1,%a1
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L3582
	and.l #255,%d0
	move.l -1200(%a5),%a0
	add.l %d0,%a0
.L3507:
	moveq #0,%d0
	move.b (%a0),%d0
	lea 1(%a4,%d0.l),%a4
	cmp.l %d6,%a1
	jne .L3508
	move.l %d7,%d1
	addq.l #1,%d1
	move.l %a4,%d0
	jne .L3509
	moveq #1,%d0
.L3509:
	sub.l %d0,%d1
	lsr.l #1,%d1
	move.l %d1,%a4
	move.l %d2,-1204(%a5)
.L3510:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L3511
	moveq #0,%d1
	move.b %d0,%d1
	move.l -1200(%a5),%a0
	moveq #0,%d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d7,%a0
	jhi .L3846
	tst.b %d0
	jne .L3935
.L3514:
	addq.l #1,%a2
	lea 1(%a4,%d3.l),%a4
	cmp.l %d6,%a2
	jne .L3510
.L3846:
	move.l -1204(%a5),%d2
	tst.b -1116(%a5)
	jeq .L3936
.L3504:
	move.l -1080(%a5),%a6
	move.l -1140(%a5),%d3
	add.l -1084(%a5),%d3
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #0,14676068
	move.w #0,14676066
	move.w #0,14676064
	move.w #0,14676070
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l #14676048,%a2
	move.l -1084(%a5),(%a2)
	move.l #14676044,%a4
	move.l -1084(%a5),(%a4)
	move.l #14676040,%a0
	move.l -1084(%a5),(%a0)
	move.l #14676052,%a1
	move.l %d3,(%a1)
	move.l -1100(%a5),%d5
	lsl.l #6,%d5
	move.l -1124(%a5),%d0
	or.l %d5,%d0
	move.l #14676056,%a0
	move.w %d0,(%a0)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.l %d3,(%a2)
	move.l -1144(%a5),%d0
	add.l %d3,%d0
	move.l %d0,(%a4)
	move.l -1124(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	move.l #14676040,%a1
	move.l %d0,(%a1)
	move.l #14676052,%a2
	move.l %d3,(%a2)
	move.l %d5,%d0
	add.l #65408,%d0
	or.l -1124(%a5),%d0
	move.l #14676056,%a4
	move.w %d0,(%a4)
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	move.l 8(%a5),%a2
	move.l 262(%a2),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3452
	move.w #14,%a2
	add.l -1096(%a5),%a2
	move.l -1144(%a5),%d4
	add.l -1084(%a5),%d4
	muls.w #36,%d0
	move.l 8(%a5),%a4
	move.l 246(%a4),%a0
	add.l %d0,%a0
	move.l %d2,16(%a0)
	move.l -1176(%a5),%d0
	swap %d0
	clr.w %d0
	moveq #16,%d1
	swap %d1
	or.b -1104(%a5),%d1
	move.l %d1,28(%a0)
	move.l %d0,32(%a0)
	move.l %d4,(%a0)
	move.l %d3,4(%a0)
	move.l -1124(%a5),8(%a0)
	move.l %a2,12(%a0)
	move.w 16(%a6),%d5
	moveq #0,%d2
	move.w 18(%a6),%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	move.l -1124(%a5),-(%sp)
	move.l -1144(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1132(%a5),-(%sp)
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit5strip,%a4
	jsr (%a4)
	lea (32,%sp),%sp
	moveq #0,%d0
	move.b -1063(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	addq.w #1,%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	move.l -1124(%a5),-(%sp)
	move.l -1144(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1132(%a5),-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	jra .L3478
.L3935:
	move.l %a4,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	move.l -1144(%a5),-(%sp)
	move.l %a4,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	add.l -1136(%a5),%d0
	move.l -1084(%a5),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	move.l -1200(%a5),%a1
	pea (%a1,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a2
	lea 1(%a4,%d3.l),%a4
	cmp.l %d6,%a2
	jne .L3510
	jra .L3846
.L3933:
	move.w %a0,%d2
	move.w %d1,%d4
	muls.w #11,%d4
	move.w %d4,%d6
	add.w #14,%d6
	move.w %a1,%d3
	sub.w %d6,%d3
	jra .L3292
.L3932:
	move.w -1168(%a5),%d2
	cmp.w %a0,%d2
	jle .L3291
	jra .L3933
.L3916:
	moveq #16,%d0
	jra .L3319
.L3915:
	moveq #8,%d0
	jra .L3319
.L3931:
	moveq #50,%d4
	move.l -1172(%a5),%a4
	lea 6(%a4,%d0.l),%a0
	move.w 4(%a0),%d3
	move.w 6(%a0),%a1
	subq.w #3,%a1
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jls .L3937
.L3299:
	cmp.w #16,%d0
	jls .L3300
	moveq #16,%d0
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3938
.L3868:
	move.l 558(%a2),-1192(%a5)
	move.l 562(%a2),-1188(%a5)
	moveq #0,%d0
	move.b 186(%a2),%d0
	move.l %d0,-(%sp)
	move.l -1188(%a5),-(%sp)
	move.l -1192(%a5),-(%sp)
	pea -1008(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -996(%a5),-1196(%a5)
	move.b -1196(%a5),%d2
	add.b -995(%a5),%d2
	move.b %d2,-1128(%a5)
	move.b 70(%a2),%d0
	lea (16,%sp),%sp
	cmp.b #4,%d0
	jhi .L3187
	move.l 8(%a5),%a6
	addq.l #6,%a6
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a6,%d0
	move.l %d0,-1160(%a5)
	move.l 8(%a5),%a2
	move.w 598(%a2),-1184(%a5)
	move.w -1184(%a5),%d2
	add.w #320,%d2
	move.w %d2,-1176(%a5)
	move.b 187(%a2),%d6
	move.l 538(%a2),-1172(%a5)
	move.w -1184(%a5),%d3
	addq.w #2,%d3
	move.w %d3,-1132(%a5)
	move.w -1184(%a5),%d4
	add.w #318,%d4
	move.w %d4,-1140(%a5)
	move.l %a2,%a3
	moveq #0,%d7
	moveq #0,%d5
	move.b -1128(%a5),%d5
	move.l %d5,-1124(%a5)
	move.w -1184(%a5),-1120(%a5)
.L3192:
	moveq #24,%d0
	cmp.l %d7,%d0
	sne %d5
	neg.b %d5
	move.b -1196(%a5),%d2
	move.l -1124(%a5),%d3
.L3193:
.L3739:
	cmp.w #0,%a3
	jeq .L3828
	cmp.b -1128(%a5),%d2
	jcc .L3828
	moveq #0,%d0
	move.b %d2,%d0
	lea 72(%a3,%d0.l),%a0
	cmp.b #64,%d2
	jcs .L3939
	and.l #255,%d2
	lea 72(%a3,%d2.l),%a1
.L3198:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3940
	cmp.b #-1,(%a0)
	jne .L3200
	addq.l #1,%a0
	cmp.l %d3,%d0
	jne .L3198
	move.b -1128(%a5),-1196(%a5)
.L3194:
	move.l %d7,-1184(%a5)
	move.l -1160(%a5),%d7
.L3543:
	move.l %a6,%a2
.L3204:
	cmp.l %a6,%d7
	jeq .L3941
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d6,%d2
	jeq .L3543
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -1188(%a5),-(%sp)
	move.l -1192(%a5),-(%sp)
	pea -978(%a5)
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor,%a0
	jsr (%a0)
	move.b -964(%a5),%d3
	move.w 8(%a2),%a3
	move.l %d2,-(%sp)
	move.l -1188(%a5),-(%sp)
	move.l -1192(%a5),-(%sp)
	pea -994(%a5)
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor,%a1
	jsr (%a1)
	move.w 4(%a2),%d4
	lea (32,%sp),%sp
	cmp.w -1120(%a5),%d4
	sgt %d0
	neg.b %d0
	cmp.w -1176(%a5),%d4
	slt %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L3543
	tst.b %d5
	jeq .L3543
	move.l %d7,-1160(%a5)
	move.l -1184(%a5),%d7
	move.w -990(%a5),%d1
	moveq #0,%d0
	move.b %d3,%d0
	move.w %a3,%d2
	mulu.w %d2,%d0
	moveq #9,%d3
	lsr.l %d3,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	sub.l %a3,%a3
.L3203:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a2
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1168(%a5)
	move.l %d1,-1148(%a5)
	move.l -1172(%a5),%a2
	move.l (%a2),%d5
	move.l 4(%a2),-1184(%a5)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea 1.w
	move.l -1184(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l #f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width,-1144(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	move.w -1132(%a5),%d3
	add.w %d0,%d3
	cmp.w %d3,%d4
	jlt .L3206
	move.w -1140(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3207
	move.w %d3,%d1
.L3207:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3206
	move.w %d4,%d3
.L3206:
	cmp.w #171,%d2
	jgt .L3544
	cmp.w #8,%d2
	jge .L3210
	moveq #8,%d2
.L3210:
	tst.l %d7
	jne .L3942
.L3209:
	move.l -1168(%a5),(%a4)
	move.l -1148(%a5),4(%a4)
	move.w %d3,8(%a4)
	move.w %d2,10(%a4)
	move.b #1,12(%a4)
	addq.l #1,%d7
	lea (14,%a4),%a4
.L3954:
	moveq #24,%d0
	cmp.l %d7,%d0
	sne %d5
	neg.b %d5
	move.b -1196(%a5),%d2
	move.l -1124(%a5),%d3
	jra .L3739
.L3560:
	moveq #50,%d5
	jra .L3329
.L3374:
	moveq #2,%d6
	cmp.l %a2,%d6
	jcc .L3378
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #6,%d1
	jra .L3369
.L3511:
	move.l -1200(%a5),%a1
	moveq #0,%d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d7,%d0
	jhi .L3846
	addq.l #1,%a2
	lea 1(%a4,%d3.l),%a4
	cmp.l %d6,%a2
	jne .L3510
	jra .L3846
.L3582:
	move.l -1200(%a5),%a0
	jra .L3507
.L3927:
	move.l -1104(%a5),%a1
	move.w 18(%a1),%d2
	cmp.w 18(%a0),%d2
	jne .L3400
	move.l 8(%a0),%a2
	cmp.l 8(%a1),%a2
	jne .L3400
	move.w 12(%a1),%d2
	cmp.w 12(%a0),%d2
	jne .L3400
	move.w 14(%a1),%d3
	cmp.w 14(%a0),%d3
	jne .L3400
	move.b 20(%a0),%d3
	move.b 20(%a1),%d2
	cmp.b #1,%d3
	jls .L3943
	cmp.b #1,%d2
	jls .L3400
	cmp.b %d3,%d2
	jne .L3400
	cmp.b #4,%d3
	jeq .L3402
.L3403:
	move.b 28(%a0),%d2
	move.l -1104(%a5),%a1
	cmp.b 28(%a1),%d2
	jne .L3400
	move.w 22(%a1),%d2
	cmp.w 22(%a0),%d2
	jne .L3400
	move.w 24(%a1),%d3
	cmp.w 24(%a0),%d3
	jne .L3400
	move.w 26(%a1),%d4
	cmp.w 26(%a0),%d4
	jne .L3400
	move.w (%a1),%d5
	cmp.w (%a0),%d5
	jne .L3400
	move.w 2(%a1),%d6
	cmp.w 2(%a0),%d6
	jne .L3400
	move.w 4(%a1),%d7
	cmp.w 4(%a0),%d7
	jne .L3400
	move.w 6(%a1),%d2
	cmp.w 6(%a0),%d2
	jeq .L3404
	lea (30,%a0),%a0
	cmp.l %d1,%a0
	jne .L3399
	jra .L3393
.L3928:
	clr.w %d2
	move.l -1132(%a5),%a4
	move.w 6(%a4),%d0
	jpl .L3408
.L3929:
	add.w #15,%d0
	jra .L3408
.L3930:
	clr.w %d3
	move.w %d5,%d1
	cmp.w #179,%d5
	jle .L3944
.L3572:
	move.w #180,%d1
	move.w %d1,%d6
	jra .L3411
.L3898:
	sub.l %d1,-1172(%a5)
	move.l -1168(%a5),%a1
	add.l %d1,-1168(%a5)
	clr.b -1116(%a5)
	jra .L3500
.L3899:
	move.b -1120(%a5),-1116(%a5)
	move.l -1168(%a5),%a1
	jra .L3505
.L3923:
	move.l %d6,%a1
	sub.l %d0,%a1
	move.l %d5,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d5,%d3
	add.l %d6,%d3
	cmp.l %d6,%d0
	jeq .L3845
	move.l %a0,%d5
	move.l %a1,%d6
	move.l %d5,%a0
	moveq #0,%d0
	jra .L3496
.L3924:
	move.w %d1,%d0
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l #2408,%d1
	add.l -1156(%a5),%d1
	move.l -1088(%a5),%a0
	jra .L3399
.L3922:
	move.l -1176(%a5),%d6
	sub.l %d0,%d6
	move.l %d6,-1172(%a5)
	move.l %d2,%d6
	add.l %d0,%d6
	moveq #0,%d7
	move.b %d4,%d7
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %d7,-(%sp)
	move.l -1184(%a5),-(%sp)
	move.l -1148(%a5),-(%sp)
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width,%a2
	jsr (%a2)
	lea (20,%sp),%sp
	move.l %d0,%a4
	tst.l -1172(%a5)
	jne .L3945
.L3488:
	move.l -1172(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	move.l -1184(%a5),-(%sp)
	move.l -1148(%a5),-(%sp)
	jsr (%a2)
	lea (20,%sp),%sp
	move.l %d0,%d7
	cmp.l %d0,%a4
	jls .L3490
	move.l %a4,%d7
	moveq #0,%d1
	move.l %d2,%d5
	move.l -1176(%a5),%d6
	jra .L3495
.L3934:
	move.l %a1,%d2
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3225
	move.l -1160(%a5),%a3
	lea (3612,%a3),%a3
	moveq #1,%d5
	move.l %a5,%d4
	add.l #-946,%d4
.L3228:
	move.l %d5,%d3
	addq.l #1,%d5
	move.l %a3,%a2
.L3229:
	move.w 24(%a2),%d1
	cmp.w 8(%a2),%d1
	jge .L3231
	subq.l #1,%d3
	pea 16.w
	move.l %a2,-(%sp)
	move.l %d4,-(%sp)
	jsr memcpy
	pea 16.w
	pea 16(%a2)
	move.l %a2,-(%sp)
	jsr memcpy
	pea 16.w
	move.l %d4,-(%sp)
	pea 16(%a2)
	jsr memcpy
	lea (-16,%a2),%a2
	lea (36,%sp),%sp
	tst.l %d3
	jne .L3229
.L3231:
	lea (16,%a3),%a3
	cmp.l %d5,%d2
	jeq .L3225
	move.l %d5,%d3
	addq.l #1,%d5
	move.l %a3,%a2
	jra .L3229
.L3558:
	moveq #50,%d5
	jra .L3321
.L3323:
	cmp.w #16,%d0
	jls .L3324
	moveq #16,%d0
	jra .L3324
.L3559:
	moveq #50,%d5
	move.l -1172(%a5),%a4
	move.w 42(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3326
	jra .L3946
.L3828:
	move.b %d2,-1196(%a5)
	move.l %d7,-1184(%a5)
	move.l -1160(%a5),%d7
	jra .L3543
.L3941:
	move.l -1184(%a5),%d7
	move.l 8(%a5),%a2
	cmp.w #2,222(%a2)
	jne .L3189
	movem.l -1244(%a5),#23804
	unlk %a5
	rts
.L3891:
	cmp.b #1,%d4
	jhi .L3431
.L3433:
	move.b 21(%a0),%d3
	cmp.b 21(%a6),%d3
	jne .L3431
	cmp.b %d2,%d4
	jeq .L3434
	lea (30,%a0),%a0
	cmp.l %a0,%d1
	jne .L3430
	jra .L3418
.L3580:
	move.l %d2,%a1
	move.b -1120(%a5),-1116(%a5)
	moveq #0,%d0
	move.l %d2,-1168(%a5)
	clr.l -1172(%a5)
	jra .L3500
.L3585:
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l %a0,%d0
	move.l %d0,-1148(%a5)
	pea (%a0,%d0.l)
	move.l -1108(%a5),-(%sp)
	lea (-1038,%a5),%a0
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1037(%a5)
	jeq .L3445
	move.l -1036(%a5),%a2
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	tst.b -1100(%a5)
	jeq .L3947
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr mirror
	lea (16,%sp),%sp
	move.l %a2,%d0
	jra .L3449
.L3945:
	move.l %d3,%d1
	move.l -1172(%a5),-1168(%a5)
.L3489:
	move.l %d6,%a0
	moveq #0,%d0
.L3491:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3948
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3491
	move.l -1168(%a5),-1172(%a5)
	jra .L3488
.L3918:
	moveq #8,%d0
	jra .L3328
.L3919:
	moveq #16,%d0
	jra .L3328
.L3943:
	cmp.b #1,%d2
	jhi .L3400
.L3402:
	move.b 21(%a0),%d4
	move.l -1104(%a5),%a1
	cmp.b 21(%a1),%d4
	jne .L3400
	cmp.b %d3,%d2
	jeq .L3403
	lea (30,%a0),%a0
	cmp.l %d1,%a0
	jne .L3399
	jra .L3393
.L3920:
	moveq #8,%d0
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 60(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jlt .L3949
	jra .L3295
.L3921:
	moveq #16,%d0
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 60(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jlt .L3949
	jra .L3295
.L3939:
	moveq #64,%d2
	and.l #255,%d2
	lea 72(%a3,%d2.l),%a1
	jra .L3198
.L3894:
	move.w -1140(%a5),%d4
	asr.w #4,%d4
	move.w %d4,-1140(%a5)
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %d7,%d0
	lsl.l #6,%d0
	move.l %d0,-1100(%a5)
	clr.w %d7
	move.w -1172(%a5),%d5
	addq.w #1,%d5
	move.w %d5,-1096(%a5)
	move.w -1084(%a5),%d5
	move.l %d2,-1084(%a5)
.L3468:
	move.w -1172(%a5),%d2
	add.w %d7,%d2
	muls.w %d5,%d2
	asr.w #4,%d2
	move.w -1096(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d2,%d1
	move.w %d7,%d3
.L3471:
	move.w %d3,%d4
	addq.w #1,%d3
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	move.w %d3,%d6
	and.w #15,%d6
	jeq .L3586
	cmp.w %a0,%d1
	jne .L3471
.L3586:
	move.w %d7,%a0
	move.l %a0,-1116(%a5)
	moveq #15,%d0
	and.l %d7,%d0
	move.w %d2,%a0
	sub.w -1140(%a5),%a0
	move.w %a0,%a0
	sub.l %d0,%a0
	move.l %a0,-1176(%a5)
	moveq #0,%d1
	not.w %d1
	lsr.l %d0,%d1
	move.w %d3,%d0
	sub.w %d7,%d0
	and.l #31,%d0
	move.l %d1,%d6
	lsr.l %d0,%d6
	not.l %d6
	and.l %d1,%d6
	move.w %a0,%d7
	and.w #15,%d7
	move.l %d6,%d2
	swap %d2
	clr.w %d2
	tst.w %d7
	jeq .L3473
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w %d7,%d0
	moveq #12,%d6
	lsl.w %d6,%d0
	or.w #3066,%d0
	move.w %d0,14676032
	move.w #0,14676034
	moveq #4,%d0
	moveq #2,%d1
	move.l %d2,14676036
	move.l -1104(%a5),%a0
	sub.l %d0,%a0
	move.w %a0,14676068
	move.l %a4,%a0
	sub.l %d0,%a0
	move.w %a0,14676064
	move.w %a0,14676070
	move.l -1176(%a5),%d0
	asr.l #3,%d0
	and.w #65534,%d0
	add.l %a2,%d0
	move.l -1116(%a5),%d2
	lsr.l #3,%d2
	and.l #536870910,%d2
	move.l -1120(%a5),%a0
	add.l %d2,%a0
	move.l %a0,14676048
	move.l %d0,14676040
	move.l %d0,14676052
	or.l -1100(%a5),%d1
	move.w %d1,14676056
	cmp.w -1144(%a5),%d3
	jlt .L3950
.L3838:
	move.l -1084(%a5),%d2
.L3951:
	move.w -1136(%a5),%d5
	ext.l %d5
	move.l -1168(%a5),-1176(%a5)
	move.l -1176(%a5),%d3
	add.l %d3,%d3
	jra .L3456
.L3950:
	move.w -1172(%a5),%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.w %d3,%d7
.L3475:
	move.w %d0,%d1
	add.w %d5,%d0
	eor.w %d0,%d1
	cmp.w #15,%d1
	jhi .L3476
	addq.w #1,%d7
	cmp.w -1144(%a5),%d7
	jne .L3475
	move.l -1084(%a5),%d2
	jra .L3951
.L3925:
	cmp.b #1,%d1
	jhi .L3392
.L3396:
	move.b 21(%a6),%d4
	move.l -1104(%a5),%a2
	cmp.b 21(%a2),%d4
	jne .L3392
	cmp.b %d3,%d1
	jeq .L3397
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l #2408,%d1
	add.l -1156(%a5),%d1
	move.l -1088(%a5),%a0
	jra .L3399
.L3947:
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l -1124(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	move.l %a2,%d0
	jra .L3449
.L3476:
	cmp.w -1144(%a5),%d7
	jge .L3838
	move.w -1172(%a5),%d2
	add.w %d7,%d2
	muls.w %d5,%d2
	asr.w #4,%d2
	move.w -1096(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d2,%d1
	move.w %d7,%d3
	jra .L3471
.L3473:
	jsr f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait
	move.w #3066,14676032
	move.w #0,14676034
	or.l %d6,%d2
	moveq #2,%d0
	moveq #1,%d1
	move.l %d2,14676036
	move.l -1104(%a5),%a0
	sub.l %d0,%a0
	move.w %a0,14676068
	move.l %a4,%a0
	sub.l %d0,%a0
	move.w %a0,14676064
	move.w %a0,14676070
	move.l -1176(%a5),%d0
	asr.l #3,%d0
	and.w #65534,%d0
	add.l %a2,%d0
	move.l -1116(%a5),%d2
	lsr.l #3,%d2
	and.l #536870910,%d2
	move.l -1120(%a5),%a0
	add.l %d2,%a0
	move.l %a0,14676048
	move.l %d0,14676040
	move.l %d0,14676052
	or.l -1100(%a5),%d1
	move.w %d1,14676056
	cmp.w -1144(%a5),%d3
	jge .L3838
	jra .L3950
.L3948:
	move.l -1168(%a5),%d5
	sub.l %d0,%d5
	add.l %d6,%d0
	move.l %d0,-1172(%a5)
	move.l %a1,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	move.l -1184(%a5),-(%sp)
	move.l -1148(%a5),-(%sp)
	jsr (%a2)
	lea (20,%sp),%sp
	cmp.l %a4,%d0
	jls .L3493
	move.l %d0,%a4
.L3493:
	move.l -1168(%a5),%d1
	add.l %d6,%d1
	tst.l %d5
	jeq .L3577
	move.l %d5,-1168(%a5)
	move.l -1172(%a5),%d6
	move.l %d6,%a0
	moveq #0,%d0
	jra .L3491
.L3200:
	move.b %d0,%d2
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d4,-(%sp)
	move.l -1188(%a5),-(%sp)
	move.l -1192(%a5),-(%sp)
	pea -860(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -850(%a5),%d0
	move.w -1120(%a5),%d1
	lea (16,%sp),%sp
	cmp.w %d1,%d0
	jle .L3201
	move.w %d0,%d1
.L3201:
	add.w -846(%a5),%d0
	cmp.w -1176(%a5),%d0
	jle .L3202
	move.w -1176(%a5),%d0
.L3202:
	cmp.w %d1,%d0
	jle .L3739
	tst.b %d5
	jeq .L3739
	move.b %d2,-1196(%a5)
	move.w -844(%a5),%d3
	move.w %d3,%d2
	moveq #15,%d5
	lsr.w %d5,%d2
	add.w %d3,%d2
	asr.w #1,%d2
	add.w -848(%a5),%d2
	sub.w %d1,%d0
	move.w %d0,%d3
	lsr.w %d5,%d3
	add.w %d3,%d0
	asr.w #1,%d0
	add.w %d0,%d1
	and.l #65535,%d1
	move.l %d1,-1152(%a5)
	clr.l -1156(%a5)
	move.l -1156(%a5),%d0
	move.l -1152(%a5),%d1
	swap %d0
	swap %d1
	move.w %d1,%d0
	clr.w %d1
	or.w -852(%a5),%d0
	move.l %d1,%d4
	move.w %d0,%d1
	clr.w %d4
	swap %d4
	jra .L3203
.L3884:
	cmp.b #1,%d4
	jhi .L3424
.L3427:
	move.l -1192(%a5),%a2
	move.b 21(%a2),%d3
	cmp.b 21(%a6),%d3
	jne .L3424
	cmp.b %d1,%d4
	jeq .L3428
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l -1160(%a5),%d1
	move.l -1160(%a5),%a0
	jra .L3430
.L3892:
	tst.w -1116(%a5)
	jeq .L3574
	move.l -1120(%a5),-1116(%a5)
	moveq #0,%d6
	moveq #0,%d7
	move.l %d5,%d1
	subq.w #1,%d4
.L3465:
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
.L3466:
	tst.l %d6
	jeq .L3576
	move.l %d6,%d3
	addq.l #1,%d3
	move.w -1084(%a5),%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3952
	cmp.l %d3,%a1
	jeq .L3457
	move.w %a0,%d0
	move.l %d3,%d6
	jra .L3466
.L3893:
	move.l -1120(%a5),-1116(%a5)
	moveq #0,%d6
	moveq #0,%d7
	move.l %d5,%d1
	subq.w #1,%d4
.L3460:
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
.L3461:
	tst.l %d6
	jeq .L3575
	move.l %d6,%d3
	addq.l #1,%d3
	move.w -1084(%a5),%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3953
	cmp.l %d3,%a1
	jeq .L3457
	move.w %a0,%d0
	move.l %d3,%d6
	jra .L3461
.L3952:
	move.l %d6,-(%sp)
	move.l -1176(%a5),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d6
.L3469:
	move.l -1176(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1116(%a5),-(%sp)
	jsr memcpy
	addq.l #1,%d7
	move.l %d5,%d1
	lea (12,%sp),%sp
	cmp.l %d5,%d6
	jls .L3477
	move.l %d6,%d1
.L3477:
	move.l -1176(%a5),%d3
	add.l %d3,-1116(%a5)
	cmp.l %d5,%d6
	jcc .L3457
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
	jra .L3466
.L3576:
	move.l %d2,%d0
	moveq #1,%d6
	jra .L3469
.L3953:
	move.l %d6,-(%sp)
	move.l -1176(%a5),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d6
.L3462:
	pea 5.w
	move.l -1104(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1116(%a5),-(%sp)
	jsr mirror
	addq.l #1,%d7
	move.l %d5,%d1
	lea (16,%sp),%sp
	cmp.l %d5,%d6
	jls .L3464
	move.l %d6,%d1
.L3464:
	move.l -1176(%a5),%d3
	add.l %d3,-1116(%a5)
	cmp.l %d5,%d6
	jcc .L3457
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
	jra .L3461
.L3575:
	move.l %d2,%d0
	moveq #1,%d6
	jra .L3462
.L3577:
	move.l -1172(%a5),%d6
	clr.l -1172(%a5)
	jra .L3488
.L3544:
	move.w #172,%d2
	move.l -1168(%a5),(%a4)
	move.l -1148(%a5),4(%a4)
	move.w %d3,8(%a4)
	move.w %d2,10(%a4)
	move.b #1,12(%a4)
	addq.l #1,%d7
	lea (14,%a4),%a4
	jra .L3954
.L3942:
	addq.w #4,%d0
	move.w %d0,-1136(%a5)
.L3211:
	lea (-336,%a5),%a2
	move.l %d5,-1116(%a5)
.L3212:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3955
.L3213:
	move.l 4(%a2),-(%sp)
	move.l (%a2),-(%sp)
	pea 1.w
	move.l -1184(%a5),-(%sp)
	move.l -1116(%a5),-(%sp)
	move.l -1144(%a5),%a0
	jsr (%a0)
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	add.w -1136(%a5),%d0
	cmp.w %d0,%d4
	jge .L3214
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3956
.L3215:
	cmp.w #9,%d0
	jgt .L3214
	move.l -1116(%a5),%d5
	cmp.w #168,%d2
	jhi .L3957
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1116(%a5)
	jra .L3212
.L3214:
	lea (14,%a2),%a2
	cmp.l %a2,%a4
	jeq .L3209
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3213
.L3955:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3213
.L3956:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3215
.L3957:
	addq.w #3,%d2
	move.l -1168(%a5),(%a4)
	move.l -1148(%a5),4(%a4)
	move.w %d3,8(%a4)
	move.w %d2,10(%a4)
	move.b #1,12(%a4)
	addq.l #1,%d7
	lea (14,%a4),%a4
	jra .L3954
.L3940:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3904:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3311:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3298:
.L3304:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3452:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3364:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3380:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3378:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3384:
	jsr f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
.L3191:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3187:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3862:
	pea g_anon_14cc5f2060b043df272b8e751c3fefbe_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3226:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3351:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3268:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3269:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3419:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3375:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_2_llvm_13529381690675716953
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3242:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_2
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3522:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3272:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3338:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3368:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_1_llvm_13529381690675716953
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3881:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_4_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3874:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3875:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3885:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3525:
	pea g_anon_f8358fb878d5507128674642a2c9fb1a_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7picture, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L3959:
	move.l 8(%a5),%a0
	move.l 84(%a0),%a2
	move.l 88(%a0),%d2
	moveq #0,%d0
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
	jne .L3972
	clr.w %d0
.L3960:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3972:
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
	jeq .L3964
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L3962
	moveq #0,%d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L3963
.L3964:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L3967
	move.l 8(%a5),%a0
	add.l -44(%a5),%a0
	moveq #0,%d0
	move.b 424(%a0),%d0
	move.l %d0,%a4
	moveq #1,%d0
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3965:
	cmp.b -21(%a5),%d5
	jne .L3966
	cmp.b -20(%a5),%d4
	jne .L3966
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L3973
.L3966:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L3964
.L3963:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L3965
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L3963
	jra .L3964
.L3973:
	move.l -52(%a5),-44(%a5)
	jra .L3964
.L3967:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3962:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006, .-f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L3975:
	move.l 12(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L3976
	cmp.b #10,%d0
	jeq .L3976
.L3977:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L3978
	move.l 12(%a5),%a0
	add.l %a2,%a0
	cmp.b #1,361(%a0)
	jeq .L3979
	moveq #0,%d0
.L3980:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3976:
	btst #0,-2(%a5)
	jeq .L3977
	move.l -16(%a5),%d1
	jra .L3977
.L3979:
	move.w 14(%a5),%a0
	add.l %a0,%a0
	add.l %a0,%a0
	move.l 104(%a2,%a0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3978:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006, .-f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L3990:
	moveq #0,%d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L3991
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4013
	move.l %a5,%d0
	add.l #361,%d0
	add.l 28(%sp),%d0
	move.l %d0,6(%sp)
.L3995:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L3996
	cmp.b #2,%d0
	jeq .L3997
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4014
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5begin_llvm_10549939267945909006
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L3995
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	moveq #0,%d0
.L4005:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3991:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	moveq #0,%d0
	jra .L4005
.L3996:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006
	addq.l #8,%sp
	tst.l %d0
	jeq .L4015
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3997:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	moveq #0,%d0
	jra .L4005
.L4014:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L3995
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	moveq #0,%d0
	jra .L4005
.L4015:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	moveq #0,%d0
	jra .L4005
.L4013:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_45_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need, .-f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4017:
	move.l 760(%sp),%a0
	move.w #-1,18(%a0)
	move.w #1,6(%a0)
	move.w 60(%sp),8(%a0)
	move.w 64(%sp),10(%a0)
	moveq #0,%d0
	move.w 750(%sp),%d0
	move.l %d0,70(%sp)
	moveq #0,%d1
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
	jeq .L4051
.L4016:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4051:
	move.l 12(%a6),50(%sp)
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
	tst.l 50(%sp)
	jeq .L4016
	move.l 50(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 50(%sp),%d0
	jcc .L4019
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4019:
	move.l 8(%a6),84(%sp)
	move.l (%a6),%a4
	move.l 4(%a6),%d4
	move.l %d2,74(%sp)
	lea (224,%sp),%a3
	move.l %d2,%a2
	moveq #0,%d6
	move.l 84(%sp),%d7
	sub.l %d2,%d7
	lea f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far,%a5
	move.l %a6,66(%sp)
	move.l %d7,%a6
	move.l 70(%sp),%d7
.L4020:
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
	jne .L4020
	move.l 66(%sp),%a6
	move.l 20(%a6),66(%sp)
	move.l 50(%sp),%d0
	add.l %d0,%d0
	move.l %d0,88(%sp)
	move.l 78(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	moveq #31,%d1
	not.b %d1
	add.l %sp,%d1
	add.l %d0,%d1
	move.l %d1,50(%sp)
	moveq #0,%d5
	moveq #-1,%d7
	moveq #-4,%d0
	sub.l 46(%sp),%d0
	add.l 84(%sp),%d0
	move.l %d0,92(%sp)
	move.l 74(%sp),%a5
.L4021:
	move.b %d5,83(%sp)
	moveq #0,%d0
	move.w %d5,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l 84(%sp),%d0
	move.l %d0,74(%sp)
	lea (160,%sp),%a3
	lea (224,%sp),%a2
	move.l 66(%sp),%d3
	moveq #0,%d6
.L4018:
.L4022:
	cmp.l %d3,%d4
	jls .L4023
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4023
	move.l (%a2),%d0
	addq.l #4,%a2
	moveq #0,%d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4028
	cmp.l %d5,%d6
	jeq .L4026
	move.l 12(%a6),-(%sp)
	move.l %d5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	add.l 16(%a6),%d1
	moveq #0,%d0
	not.b %d0
	and.l %d6,%d0
	add.l %d1,%d0
	cmp.l 4(%a6),%d0
	jcc .L4027
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4028
.L4026:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4052
	cmp.b #1,%d0
	jeq .L4032
.L4028:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4022
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 88(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4021
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4052:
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
	jeq .L4031
	move.b #1,96(%sp,%d5.l)
.L4032:
	move.b (%a3),%d0
	jeq .L4053
	cmp.b #1,%d0
	jne .L4028
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4028
.L4031:
	move.b #2,96(%sp,%d5.l)
	jra .L4028
.L4053:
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
	jeq .L4054
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4028
.L4054:
	move.b #2,(%a3)
	jra .L4028
.L4023:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4027:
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
.L4056:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4076
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4058
.L4061:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4059:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4058:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4077
	clr.w -84(%a5)
.L4060:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4078
.L4068:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4062:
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
	jeq .L4065
	moveq #0,%d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4066:
	move.l -46(%a5),%d4
	move.l -42(%a5),%d3
	moveq #0,%d1
	move.w -36(%a5),%d1
	moveq #0,%d0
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
	jne .L4059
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
	jne .L4066
.L4065:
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
.L4078:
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
	jne .L4059
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4062
.L4077:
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
	jeq .L4061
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
	jeq .L4068
	jra .L4078
.L4076:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4080:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4081
	move.l %d5,%d0
.L4081:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4079
	cmp.l %d0,%d4
	jcc .L4079
.L4084:
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a2,%d1
	add.l #2000,%d1
	add.l %d1,%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4085
.L4089:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	moveq #0,%d2
	move.w %a1,%d2
	moveq #0,%d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4086
	cmp.w #2000,%d1
	jhi .L4086
	cmp.l %d2,%d3
	jeq .L4101
	cmp.b #32,(%a2,%d2.l)
	jne .L4079
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4079
	cmp.l %d4,%d0
	jhi .L4089
.L4079:
	movem.l (%sp)+,#1084
	rts
.L4085:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4101:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_39_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4086:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_41_llvm_10549939267945909006
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear:
	lea (-28,%sp),%sp
	movem.l #8230,-(%sp)
.L4103:
	clr.l -(%sp)
	moveq #0,%d0
	move.b 59(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 60(%sp),-(%sp)
	lea (54,%sp),%a5
	move.l %a5,%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006
	lea (16,%sp),%sp
	btst #0,39(%sp)
	jne .L4125
.L4105:
.L4102:
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4125:
	move.l 40(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006
	addq.l #8,%sp
	move.l %d0,%a2
	move.l %d1,18(%sp)
	cmp.w #0,%a2
	jeq .L4102
	moveq #4,%d1
	move.l %d1,38(%sp)
	move.l 38(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+202
	jeq .L4106
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4126
	moveq #0,%d0
	move.b 2(%a2),%d0
	moveq #9,%d2
	lsl.l %d2,%d0
	moveq #0,%d1
	move.b 3(%a2),%d1
	add.l %d1,%d1
	or.l %d1,%d0
	move.l %d0,%d1
	addq.l #8,%d1
	cmp.l 18(%sp),%d1
	jhi .L4127
	moveq #0,%d1
	move.b (%a2),%d1
	lsl.l #8,%d1
	or.b 1(%a2),%d1
	lea __mulsi3,%a6
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	lsr.l #4,%d0
	move.l %d0,22(%sp)
	move.b 5(%a2),%d0
	moveq #0,%d2
	move.b %d0,%d2
	move.l %d2,26(%sp)
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28,%d1
	jeq .L4114
	move.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4115
	sub.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24,%d1
	sub.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38,%a0
	cmp.w %a0,%d1
	jhi .L4128
	sub.l %a5,%a5
	lea (16,%a5),%a5
.L4109:
.L4112:
	tst.b %d0
	jeq .L4116
.L4129:
	move.l 26(%sp),-(%sp)
	move.l 26(%sp),-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l #__udivsi3,30(%sp)
	pea 4433.w
	move.l %d0,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	addq.w #3,%d0
.L4113:
	add.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER,%a5
	move.l %a2,(%a5)
	move.l 18(%sp),4(%a5)
	clr.w 8(%a5)
	move.w %d0,10(%a5)
	move.l 22(%sp),-(%sp)
	move.l 30(%sp),%a0
	pea 1(%a0)
	jsr (%a6)
	addq.l #8,%sp
	pea 4433.w
	move.l %d0,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	addq.w #3,%d0
	move.w %d0,12(%a5)
.L4106:
	moveq #4,%d0
	move.l %d0,34(%sp)
	lea (34,%sp),%a0
	move.l 34(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4114:
	move.w #16,%a5
	tst.b %d0
	jne .L4129
.L4116:
	moveq #2,%d0
	move.l #__udivsi3,30(%sp)
	add.l #g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER,%a5
	move.l %a2,(%a5)
	move.l 18(%sp),4(%a5)
	clr.w 8(%a5)
	move.w %d0,10(%a5)
	move.l 22(%sp),-(%sp)
	move.l 30(%sp),%a0
	pea 1(%a0)
	jsr (%a6)
	addq.l #8,%sp
	pea 4433.w
	move.l %d0,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	addq.w #3,%d0
	move.w %d0,12(%a5)
	jra .L4106
.L4115:
	move.w #30,%a5
	jra .L4112
.L4128:
	move.w #14,%a5
	lea (16,%a5),%a5
	jra .L4112
.L4126:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4127:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4131:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4132
	cmp.l %a1,%d0
	jcc .L4134
	move.b (%a0,%d0.l),%d3
.L4136:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4137:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4138
.L4143:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4139:
.L4132:
	cmp.l %a1,%d0
	jcs .L4135
.L4134:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4143
.L4138:
	btst #0,%d1
	jeq .L4144
.L4140:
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
.L4145:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4135:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4137
.L4144:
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
	jra .L4145
	.size	f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, .-f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to:
	lea (-84,%sp),%sp
	movem.l #15422,-(%sp)
	move.l %a0,%d4
	move.l 124(%sp),%a0
	move.w 134(%sp),%a2
	move.w 138(%sp),%a3
	move.b 143(%sp),39(%sp)
	move.b 147(%sp),%d0
	move.w %d0,%a4
.L4147:
	move.l 2212(%a0),%d5
	move.l %d5,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a0)
	moveq #0,%d0
	move.b 131(%sp),%d0
	muls.w #74,%d0
	lea 16(%a0,%d0.l),%a6
	move.b 70(%a6),%d0
	cmp.b #-1,%d0
	jne .L4148
.L4162:
	clr.w %d0
.L4149:
	move.l %d4,%a0
	move.w %d0,(%a0)
	move.l %d5,2(%a0)
	move.l %d4,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4148:
	move.l 2324(%a0),%d2
	move.l 2328(%a0),%d3
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	lea (98,%sp),%a5
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w 110(%sp),%d0
	lea (16,%sp),%sp
	cmp.l %d3,%d0
	jhi .L4173
	sub.l %d0,%d3
	move.l %d3,-(%sp)
	move.l %d2,%a0
	pea (%a0,%d0.l)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	move.w 60(%a6),%d2
	move.w 62(%a6),%d3
	move.w %a3,-(%sp)
	clr.w -(%sp)
	move.w %a2,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l %a5,-(%sp)
	pea 98(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	lea (36,%sp),%sp
	move.w %a4,%d0
	tst.b %d0
	jeq .L4151
	btst #0,79(%sp)
	jne .L4152
	btst #0,73(%sp)
	jne .L4174
	tst.w 66(%sp)
	jeq .L4161
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4160:
	cmp.w %a2,%d0
	jne .L4161
	cmp.w %a3,%d1
	jeq .L4151
.L4161:
	move.w #1,78(%sp)
	move.w %a2,80(%sp)
	move.w %a3,82(%sp)
.L4151:
	lea (46,%sp),%a2
	move.l 66(%sp),(%a2)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	lea (40,%sp),%a4
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next,%a3
.L4154:
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4155
	cmp.w 42(%sp),%d2
	jne .L4156
	cmp.w 44(%sp),%d3
	jeq .L4154
.L4156:
	move.b #2,59(%a6)
	pea 20.w
	pea 70(%sp)
	move.l %a6,-(%sp)
	jsr memcpy
	move.l %d5,20(%a6)
	move.l 160(%sp),24(%a6)
	pea 16.w
	clr.l -(%sp)
	pea 28(%a6)
	jsr memset
	move.b 63(%sp),44(%a6)
	lea (24,%sp),%sp
	moveq #1,%d0
	move.l %d4,%a0
	move.w %d0,(%a0)
	move.l %d5,2(%a0)
	move.l %d4,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4155:
	move.w #2,(%a6)
	cmp.b #-1,39(%sp)
	jeq .L4162
	move.b 39(%sp),71(%a6)
	clr.w %d0
	jra .L4149
.L4152:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4160
.L4174:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4160
.L4173:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #15932,-(%sp)
	move.l 188(%sp),%a4
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4176:
	cmp.b #2,%d5
	jeq .L4207
	move.l 538(%a4),%d2
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_16,46(%sp)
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
	lea f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board,%a2
.L4179:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4179
	moveq #46,%d3
	add.l %sp,%d3
.L4180:
	move.l 530(%a4),%a3
	tst.l 2(%a3)
	jne .L4186
	move.l 6(%a3),%d0
	jeq .L4186
	move.l %d0,-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L4186:
	move.l 534(%a4),%d6
	addq.l #6,%d6
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look,%a4
.L4187:
	move.w #50,%a0
.L4189:
	move.l (%a5),%d1
.L4188:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4188
	subq.l #1,%a0
	cmp.w #0,%a0
	jne .L4189
	cmp.b #2,%d5
	jne .L4190
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN,%a0
	lea g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a1
	lea (12,%sp),%sp
.L4191:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5parts4SEEN+24,%a0
	jne .L4191
	tst.b %d0
	jeq .L4187
.L4190:
	move.w #0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+254
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_17,36(%sp)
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
.L4192:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4192
	movem.l (%sp)+,#15484
	lea (148,%sp),%sp
	rts
.L4207:
	lea (100,%sp),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_14,%a0
	lea (12,%sp),%sp
	moveq #0,%d0
.L4178:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4181
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4181:
	addq.l #1,%a0
	cmp.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_14+12,%a0
	jne .L4178
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a3,-(%sp)
	jsr (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_15,%a0
	addq.l #8,%sp
.L4182:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4183
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4183:
	addq.l #1,%a0
	cmp.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_15+16,%a0
	jne .L4182
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4208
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
	lea f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4185:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4185
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+254
	jra .L4180
.L4208:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d2,-(%sp)
	move.b 19(%a5),%d0
	move.w 22(%a5),-168(%a5)
.L4210:
	cmp.b #7,%d0
	jhi .L4216
	move.w #16,%a0
	add.l 12(%a5),%a0
	moveq #0,%d1
	move.b %d0,%d1
	muls.w #74,%d1
	add.l %a0,%d1
	move.l %d1,-146(%a5)
	move.l %d1,%a1
	move.b 70(%a1),%d1
	cmp.b #-1,%d1
	jeq .L4216
	move.w -168(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,-163(%a5)
	jeq .L4212
	cmp.b #2,%d2
	jne .L4216
	cmp.b #7,-167(%a5)
	jhi .L4216
	move.w -168(%a5),%d2
	and.w #255,%d2
	mulu.w #74,%d2
	add.l %d2,%a0
	move.l %a0,-162(%a5)
	cmp.b 70(%a0),%d1
	jeq .L4283
.L4214:
.L4215:
.L4216:
	moveq #2,%d0
.L4217:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4212:
	move.l 12(%a5),%a0
	move.l 2324(%a0),-166(%a5)
	move.l 2328(%a0),-174(%a5)
	and.l #255,%d1
	move.l %d1,-(%sp)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	pea -114(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -102(%a5),%d0
	lea (16,%sp),%sp
	cmp.b -167(%a5),%d0
	jhi .L4216
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4216
	move.w -168(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	pea -60(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -60(%a5),%d1
	move.w -58(%a5),%d0
	move.w %d1,%a0
	lea (-2048,%a0),%a0
	lea (16,%sp),%sp
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4284
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4224:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4225
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4226:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4286:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4283:
	cmp.b -167(%a5),%d0
	jne .L4285
	move.l -146(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4290:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4225:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4286
.L4284:
	lsl.w #4,%d1
	jra .L4224
.L4285:
	move.l -162(%a5),%a1
	move.w 62(%a1),-170(%a5)
	move.l 12(%a5),%a0
	move.l 2324(%a0),-150(%a5)
	move.l 2328(%a0),-158(%a5)
	and.l #255,%d1
	move.l %d1,-154(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -150(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,%d1
	lsl.l #3,%d1
	add.l %d0,%d1
	lsl.l #6,%d1
	move.l %d1,-142(%a5)
	move.l %d1,%d0
	jmi .L4287
.L4228:
	asr.l #8,%d0
	move.l %d0,-174(%a5)
	move.l %d0,-138(%a5)
	move.l -146(%a5),%a1
	move.w 60(%a1),-134(%a5)
	move.w 62(%a1),-132(%a5)
	move.l -162(%a5),%a0
	move.w 60(%a0),-162(%a5)
	move.w -134(%a5),%a0
	move.w -162(%a5),%a1
	move.l %a1,-130(%a5)
	move.l %a0,%d2
	sub.l %a1,%d2
	move.l %d2,-146(%a5)
	move.w -170(%a5),%a1
	move.l %a1,-126(%a5)
	tst.l %d2
	jlt .L4288
	move.l -146(%a5),%d1
.L4229:
	move.l %d1,%a1
	add.l %d1,%a1
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l -174(%a5),%d1
	lsl.l #3,%d1
	sub.l -174(%a5),%d1
	cmp.l %d0,%d1
	jgt .L4230
	move.l -174(%a5),%d1
	add.l %d1,%d1
	move.l -174(%a5),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jle .L4230
	move.w -132(%a5),%a1
	move.l %a1,-118(%a5)
	sub.l -126(%a5),%a1
	move.l %a1,-122(%a5)
	jmi .L4289
	move.l -122(%a5),%a1
.L4231:
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %a1,%d0
	cmp.l %d0,%d1
	jle .L4230
	move.w -162(%a5),%d2
	cmp.w -134(%a5),%d2
	jne .L4266
	move.w -132(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4266
	st -163(%a5)
.L4232:
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4298:
	clr.b %d0
	jra .L4290
.L4287:
	add.l #255,%d0
	jra .L4228
.L4230:
	move.l -154(%a5),-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -150(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -158(%a5),%d0
	jhi .L4291
	move.l -158(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -150(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -146(%a5)
	jlt .L4292
.L4240:
	move.w -136(%a5),-138(%a5)
	move.w -162(%a5),%d2
	add.w -138(%a5),%d2
	move.w %d2,-154(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -154(%a5),-(%sp)
	clr.w -(%sp)
	move.l -150(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea -34(%a5)
	pea -80(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-67(%a5)
	jeq .L4241
	move.w -66(%a5),-174(%a5)
	move.w -64(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
.L4244:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -154(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-154(%a5)
	move.l -142(%a5),%d0
	jmi .L4293
.L4245:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jlt .L4294
.L4251:
	move.w -162(%a5),%d2
	cmp.w -174(%a5),%d2
	jne .L4267
	move.w -170(%a5),%d2
	cmp.w -158(%a5),%d2
	jne .L4267
	st -163(%a5)
.L4252:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4296:
	clr.b %d0
	jra .L4290
.L4293:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jge .L4251
	jra .L4294
.L4292:
	move.l -174(%a5),%d2
	neg.l %d2
	move.l %d2,-138(%a5)
	jra .L4240
.L4294:
	move.w -162(%a5),%d2
	sub.w -138(%a5),%d2
	move.w %d2,-122(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l -150(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	pea -34(%a5)
	pea -100(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-87(%a5)
	jeq .L4247
	move.w -86(%a5),-134(%a5)
	move.w -84(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
.L4250:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -122(%a5),-(%sp)
	clr.w -(%sp)
	move.l -150(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	add.l -142(%a5),%d0
	cmp.l -154(%a5),%d0
	jge .L4251
	move.w -132(%a5),-158(%a5)
	move.w -134(%a5),-174(%a5)
	jra .L4251
.L4241:
	btst #0,-73(%a5)
	jeq .L4243
	move.w -72(%a5),-174(%a5)
	move.w -70(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4244
.L4267:
	move.w -174(%a5),%a1
	move.l -130(%a5),%d1
	sub.l %a1,%d1
	move.w -158(%a5),%a0
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4295
	tst.l %d0
	jlt .L4258
	cmp.l %d1,%d0
	jls .L4265
.L4256:
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
.L4297:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4296
.L4258:
	sub.l -126(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4256
.L4265:
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4296
.L4243:
	btst #0,-79(%a5)
	jeq .L4262
	move.w -78(%a5),-174(%a5)
	move.w -76(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4244
.L4288:
	move.l -130(%a5),%d1
	sub.l %a0,%d1
	jra .L4229
.L4262:
	move.l -146(%a5),%d0
	move.l -150(%a5),%d1
	move.w -132(%a5),-158(%a5)
	move.w -134(%a5),-174(%a5)
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -154(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-154(%a5)
	move.l -142(%a5),%d0
	jpl .L4245
	jra .L4293
.L4295:
	sub.l -130(%a5),%a1
	tst.l %d0
	jlt .L4255
	cmp.l %d0,%a1
	jcc .L4252
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4297
.L4247:
	btst #0,-93(%a5)
	jeq .L4249
	move.w -92(%a5),-134(%a5)
	move.w -90(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4250
.L4249:
	btst #0,-99(%a5)
	jeq .L4250
	move.w -98(%a5),-134(%a5)
	move.w -96(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4250
.L4289:
	move.l -126(%a5),%a1
	sub.l -118(%a5),%a1
	jra .L4231
.L4255:
	sub.l -126(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4252
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4297
.L4266:
	move.l -130(%a5),%d0
	sub.l %a0,%d0
	move.l -126(%a5),%d1
	sub.l -118(%a5),%d1
	tst.l %d0
	jlt .L4234
	move.l %d0,-146(%a5)
.L4234:
	tst.l %d1
	jlt .L4235
	move.l %d1,-122(%a5)
.L4235:
	move.l -146(%a5),%d2
	cmp.l -122(%a5),%d2
	jcc .L4236
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4298
.L4236:
	tst.l %d0
	jlt .L4232
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4298
.L4291:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval:
	lea (-44,%sp),%sp
	movem.l #14398,-(%sp)
	move.l 80(%sp),%a6
	move.l 88(%sp),%a2
.L4300:
	clr.l 44(%sp)
	clr.l 48(%sp)
	clr.l 52(%sp)
	clr.l 56(%sp)
	clr.l 60(%sp)
	clr.l 64(%sp)
	clr.l 68(%sp)
	clr.l 72(%sp)
	move.l 2192(%a6),34(%sp)
	move.b 2247(%a6),38(%sp)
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
	jls .L4314
	move.l (%a2),%a3
	sub.l %a5,%a5
	move.l #.L4306,%a4
.L4346:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4303
	cmp.b #8,%d0
	jhi .L4304
	and.l #255,%d0
	add.l %d0,%d0
	move.w (%a4,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4306:
	.word .L4303-.L4306
	.word .L4313-.L4306
	.word .L4312-.L4306
	.word .L4311-.L4306
	.word .L4310-.L4306
	.word .L4309-.L4306
	.word .L4308-.L4306
	.word .L4307-.L4306
	.word .L4305-.L4306
.L4303:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#31772
	lea (44,%sp),%sp
	rts
.L4307:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4314
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4363
.L4315:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4337
	move.w %a5,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea 44(%sp,%d1.l),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4336:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
.L4314:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4308:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4314
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4364
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a6,%d0.l),%d0
	addq.l #3,%d3
	move.l %d3,8(%a2)
	cmp.l %d1,%d2
	jls .L4314
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	jra .L4315
.L4312:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d3
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d1
	swap %d3
	clr.w %d3
	move.l %d3,%d0
	or.w %d1,%d0
	addq.l #8,%sp
	jra .L4315
.L4313:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4314
	move.b (%a3,%a0.l),%d0
	ext.w %d0
	ext.l %d0
	jra .L4315
.L4305:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d4
	cmp.l %d0,%d4
	jcs .L4365
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea 44(%sp,%d0.l),%a0
	tst.l (%a0)
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
	jra .L4314
.L4310:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4314
	moveq #0,%d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4315
.L4309:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4314
	move.b (%a3,%a0.l),%d1
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L4366
	lea (%a6,%d0.l),%a0
	moveq #0,%d0
	move.b 1680(%a0),%d0
	jra .L4315
.L4311:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4314
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4367
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea (%a6,%d0.l),%a0
	move.l 1776(%a0),%d0
	jra .L4315
.L4304:
	lea (-2,%a5),%a0
	moveq #7,%d3
	cmp.l %a0,%d3
	jcs .L4358
	move.w %a0,%a0
	add.l %a0,%a0
	add.l %a0,%a0
	moveq #44,%d4
	add.l %sp,%d4
	add.l %d4,%a0
	move.l (%a0),%d3
	move.w %a5,%a1
	add.l %a1,%a1
	add.l %a1,%a1
	move.l 40(%sp,%a1.l),%a1
	add.b #-9,%d0
	cmp.b #6,%d0
	jhi .L4327
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4329(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4329:
	.word .L4335-.L4329
	.word .L4334-.L4329
	.word .L4333-.L4329
	.word .L4332-.L4329
	.word .L4331-.L4329
	.word .L4330-.L4329
	.word .L4328-.L4329
.L4363:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	moveq #0,%d0
	move.b %d1,%d0
	jra .L4315
.L4330:
	cmp.l %d3,%a1
	slt %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
	jra .L4314
.L4328:
	move.l %d3,%d0
	add.l %a1,%d0
	move.l %a1,%d4
	eor.l %d3,%d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	eor.l %d0,%d4
	move.l %d4,%a1
	move.l 40(%sp),%d4
	not.l %d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	and.l 40(%sp),%d4
	jmi .L4360
.L4341:
	subq.l #1,%a5
.L4368:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
	jra .L4314
.L4335:
	tst.l %d3
	sne %d0
	neg.b %d0
	cmp.w #0,%a1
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
	jhi .L4346
	jra .L4314
.L4334:
	move.l %a1,%d4
	or.l %d4,%d3
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
	jra .L4314
.L4333:
	cmp.l %d3,%a1
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
	jra .L4314
.L4332:
	cmp.l %d3,%a1
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
	jra .L4314
.L4331:
	cmp.l %d3,%a1
	sgt %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	subq.l #1,%a5
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4346
	jra .L4314
.L4327:
	move.l %d3,%d0
	sub.l %a1,%d0
	move.l %a1,%d4
	eor.l %d3,%d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	eor.l %d0,%d4
	not.l %d4
	and.l 40(%sp),%d4
	jpl .L4341
.L4360:
	move.l %d3,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4368
.L4358:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4337:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4367:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4366:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_35
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4365:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_37
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4364:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news:
	link.w %a5,#-936
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4370:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4459
	lea (2341,%a0),%a1
	clr.b -905(%a5)
	clr.b -906(%a5)
	clr.b %d5
	move.l #-552,%d4
	add.l %a5,%d4
	move.l %d4,-894(%a5)
.L4372:
	move.b 2340(%a0),%d1
	cmp.b #31,%d1
	jhi .L4373
	moveq #0,%d0
	move.b %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w 2260(%a2),%d2
	moveq #0,%d0
	move.b 2260(%a2),%d0
	addq.b #1,%d1
	and.b #31,%d1
	move.b %d1,2340(%a0)
	subq.b #1,%d3
	move.b %d3,(%a1)
	cmp.b #-1,%d0
	jeq .L4374
	cmp.b #1,%d0
	jls .L4376
	move.b %d2,%d7
	subq.b #2,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4379(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4379:
	.word .L4383-.L4379
	.word .L4382-.L4379
	.word .L4376-.L4379
	.word .L4381-.L4379
	.word .L4380-.L4379
	.word .L4378-.L4379
.L4376:
	move.w %d2,504(%a6)
.L4389:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4372
.L4374:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -906(%a5)
	jeq .L4369
	tst.b -905(%a5)
	jeq .L4523
.L4371:
.L4369:
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4380:
	btst #0,502(%a6)
	jeq .L4389
	cmp.b 503(%a6),%d2
	jne .L4389
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4372
	jra .L4374
.L4381:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4391
	tst.b %d0
	jne .L4524
.L4473:
	moveq #0,%d0
.L4456:
	move.l %d0,642(%a6)
	move.b #1,-906(%a5)
.L4540:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4372
	jra .L4374
.L4382:
	move.l 534(%a6),%d2
	moveq #0,%d3
	move.b %d7,%d3
	cmp.b #-1,%d7
	jne .L4525
	move.b #1,-905(%a5)
.L4387:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4537:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4372
	jra .L4374
.L4383:
	cmp.w #2,222(%a6)
	jeq .L4396
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4526
.L4396:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4386
	cmp.b 498(%a6),%d7
	jne .L4386
.L4397:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4391
	tst.b %d0
	jne .L4527
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4451
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4453
.L4472:
	moveq #0,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4542:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4372
	jra .L4374
.L4378:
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
	jne .L4372
	jra .L4374
.L4386:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),-890(%a5)
	move.w %d7,%d0
	lsl.w #8,%d0
	or.w #255,%d0
	move.w %d0,-908(%a5)
	moveq #0,%d4
	move.b %d7,%d4
	move.l %d4,-916(%a5)
	lea (16,%sp),%sp
	move.b %d7,-895(%a5)
.L4398:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -916(%a5),-(%sp)
	pea 6.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -828(%a5)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -828(%a5),-932(%a5)
	lea (24,%sp),%sp
	jeq .L4528
	move.l -824(%a5),-920(%a5)
	moveq #1,%d0
	cmp.l -920(%a5),%d0
	jcc .L4451
	move.l 582(%a6),%d1
	move.l 586(%a6),%a1
	move.l %d1,%d0
	sub.l %a1,%d0
	cmp.l #4255,%d0
	jls .L4403
	move.l -932(%a5),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.l 578(%a6),%a4
	lea (4256,%a1),%a0
	move.l %a0,586(%a6)
	cmp.w #0,%a4
	jeq .L4403
	and.l #65535,%d0
	move.l %d0,-928(%a5)
	lea (%a4,%a1.l),%a3
	clr.l 1200(%a3)
	clr.l 2404(%a3)
	clr.l 3608(%a3)
	clr.l 4252(%a3)
	moveq #15,%d3
	add.l %d0,%d3
	lsr.l #4,%d3
	move.w %d3,%d0
	mulu.w #1800,%d0
	move.l %d1,%a1
	sub.l %a0,%a1
	cmp.l %d0,%a1
	jcs .L4403
	move.l %a0,%d4
	add.l %d0,%d4
	add.l #1808,%d0
	move.l %d1,%a1
	sub.l %d4,%a1
	cmp.l %d0,%a1
	jcs .L4529
	move.l %d4,%d6
	add.l %d0,%d6
	move.l %d1,%a1
	sub.l %d6,%a1
	cmp.l %d0,%a1
	jcs .L4530
	add.l %d6,%d0
	move.l %d0,586(%a6)
	move.l %d1,%a1
	sub.l %d0,%a1
	cmp.w #4319,%a1
	jls .L4403
	move.l 578(%a6),%d2
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %d1,%a1
	sub.l %a2,%a1
	cmp.w #1151,%a1
	jls .L4474
	tst.l %d2
	jeq .L4474
	move.l %d0,%d5
	add.l #5472,%d5
	sub.l %d5,%d1
	cmp.l #28671,%d1
	jhi .L4461
	cmp.l #24575,%d1
	jhi .L4462
	cmp.l #20479,%d1
	jhi .L4463
	cmp.l #16383,%d1
	jhi .L4464
	cmp.l #12287,%d1
	jhi .L4465
	cmp.l #8191,%d1
	jls .L4531
	move.l #8192,%d7
	move.w #13664,%a1
.L4412:
	add.l %d3,%d3
	move.l %d3,-912(%a5)
	add.l %a4,%a0
	move.l %a0,-900(%a5)
	addq.l #2,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-936(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr memset
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr memset
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr memset
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr memset
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr memset
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr memset
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr memset
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr memset
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr memset
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr memset
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr memset
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr memset
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr memset
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr memset
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr memset
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr memset
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr memset
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr memset
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr memset
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr memset
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr memset
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr memset
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr memset
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr memset
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr memset
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d6.l),%a1
	lea 8(%a4,%d4.l),%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%d4
.L4413:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %d4,%a0
	jne .L4413
	move.b -895(%a5),-2(%a5)
	move.l -932(%a5),-148(%a5)
	move.l -920(%a5),-144(%a5)
	moveq #1,%d4
	move.l %d4,-140(%a5)
	clr.l -136(%a5)
	move.w #257,-256(%a5)
	move.b %d1,-254(%a5)
	clr.w %d0
	swap %d0
	move.b %d0,-253(%a5)
	move.w %a2,-252(%a5)
	move.l %d2,-250(%a5)
	move.l %d7,-246(%a5)
	clr.l -242(%a5)
	clr.l -238(%a5)
	move.l -936(%a5),-234(%a5)
	clr.l -230(%a5)
	move.l %a3,-226(%a5)
	move.l %a4,-222(%a5)
	move.l -928(%a5),-218(%a5)
	move.l #180,-214(%a5)
	moveq #5,%d5
	move.l %d5,-210(%a5)
	move.l %d3,-206(%a5)
	move.l %a1,-202(%a5)
	move.l -928(%a5),-198(%a5)
	move.l #180,-194(%a5)
	moveq #5,%d6
	move.l %d6,-190(%a5)
	move.l %d3,-186(%a5)
	move.l -900(%a5),-182(%a5)
	move.l -928(%a5),-178(%a5)
	move.l #180,-174(%a5)
	moveq #5,%d7
	move.l %d7,-170(%a5)
	move.l -912(%a5),-166(%a5)
	move.w #-1,-162(%a5)
	clr.l -160(%a5)
	clr.l -156(%a5)
	clr.l -152(%a5)
	pea 128.w
	pea -680(%a5)
	pea -132(%a5)
	jsr memcpy
	move.w #-1,-4(%a5)
	clr.w -278(%a5)
	lea (12,%sp),%sp
	moveq #3,%d1
	cmp.l 562(%a6),%d1
	jcc .L4414
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4532
	moveq #84,%d6
	add.l %d2,%d6
	moveq #88,%d7
	add.l %d2,%d7
	move.l #f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find,-936(%a5)
.L4420:
	pea 1.w
	move.l -916(%a5),-(%sp)
	pea 5.w
	move.l %d7,%a0
	move.l (%a0),-(%sp)
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	lea (-880,%a5),%a0
	move.l -936(%a5),%a1
	jsr (%a1)
	move.w -880(%a5),%d6
	lea (20,%sp),%sp
	jeq .L4421
	move.l -178(%a5),%d3
	move.l -174(%a5),%d5
	move.l -170(%a5),%d4
	moveq #15,%d0
	and.l %d3,%d0
	sne %d0
	ext.w %d0
	move.l %d3,%d2
	lsr.l #4,%d2
	move.l %d2,%a0
	sub.w %d0,%a0
	move.l %a0,%d2
	add.l %a0,%d2
	lea __mulsi3,%a2
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	move.l %d2,(%sp)
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,%d1
	addq.l #6,%d1
	and.w #65528,%d1
	move.l 586(%a6),%a0
	move.l 582(%a6),%d0
	sub.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L4403
	move.l 578(%a6),%d0
	add.l %a0,%d1
	move.l %d1,586(%a6)
	tst.l %d0
	jeq .L4403
	add.l %a0,%d0
	move.l %d0,%d1
	and.l #16777215,%d1
	clr.w %d1
	swap %d1
	move.b %d1,-275(%a5)
	move.w %d0,-274(%a5)
	move.l %d3,-272(%a5)
	move.l %d5,-268(%a5)
	move.l %d4,-264(%a5)
	move.l %d2,-260(%a5)
	move.w #1,-278(%a5)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,-276(%a5)
	moveq #1,%d6
.L4421:
	move.l %a6,-(%sp)
	move.l -920(%a5),-(%sp)
	move.l -932(%a5),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsdngp4PdYy3V_8ami_game4playNtB11_4Play4show0EB13_
	lea (12,%sp),%sp
	move.b %d0,-932(%a5)
	move.l -900(%a5),-770(%a5)
	move.l -928(%a5),-766(%a5)
	move.l #180,-762(%a5)
	moveq #5,%d1
	move.l %d1,-758(%a5)
	move.l -912(%a5),-754(%a5)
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
	seq %d4
	move.b %d4,-912(%a5)
	moveq #0,%d1
	moveq #1,%d3
	move.w #1,%a4
	moveq #0,%d0
	cmp.w #2,%d3
	jeq .L4424
.L4536:
	muls.w #22,%d0
	lea (-772,%a5),%a1
	lea (%a1,%d0.l),%a0
	move.l 2(%a0),-920(%a5)
	move.l 10(%a0),%d5
	move.l 14(%a0),-924(%a5)
	move.l 18(%a0),%d4
	move.l %d1,%d7
	addq.l #1,%d7
	move.l %d7,-684(%a5)
	move.l 534(%a6),%a2
	move.l 530(%a6),%d2
	tst.l %d1
	jeq .L4425
	move.b -912(%a5),%d0
	neg.b %d0
	move.b %d0,-936(%a5)
.L4426:
	moveq #0,%d3
	move.b -936(%a5),%d3
	move.l %d3,-(%sp)
	move.l -916(%a5),-(%sp)
	pea 5.w
	move.l %a2,-(%sp)
	lea (-874,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006
	lea (16,%sp),%sp
	btst #0,-873(%a5)
	jeq .L4467
	move.l -872(%a5),-928(%a5)
	lea __mulsi3,%a3
	move.l -924(%a5),-(%sp)
	move.l %d5,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.l %d4,(%sp)
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,%d5
	move.l -928(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -798(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -794(%a5),%d4
	lea (16,%sp),%sp
	cmp.l %d5,%d4
	jhi .L4468
	move.l %d3,-(%sp)
	move.l -916(%a5),-(%sp)
	pea 5.w
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -844(%a5)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -844(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4533
	move.l -840(%a5),%d1
	btst #0,-784(%a5)
	jne .L4534
	cmp.l %d4,%d1
	jne .L4435
	move.l %d4,-(%sp)
	move.l %d0,-(%sp)
	move.l -920(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4436:
	moveq #3,%d1
	cmp.l %d7,%d1
	jeq .L4535
	move.b -936(%a5),-5(%a5,%d7.l)
	moveq #2,%d4
	cmp.l %a4,%d4
	jeq .L4424
	move.w -750(%a5),%d3
	moveq #1,%d0
	move.w #2,%a4
	tst.w %d3
	jeq .L4424
	move.l %d7,%d1
	cmp.w #2,%d3
	jne .L4536
.L4424:
	move.b -895(%a5),%d7
	move.w -276(%a5),%d3
	move.l %a5,%d2
	add.l #-552,%d2
	pea 274.w
	pea -274(%a5)
	move.l %d2,-(%sp)
	jsr memcpy
	move.w %d6,222(%a6)
	move.w %d3,224(%a6)
	pea 274.w
	move.l %d2,-(%sp)
	pea 226(%a6)
	jsr memcpy
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	sub.l -890(%a5),%d1
	moveq #7,%d0
	and.l %d7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a0
	move.w %d1,184(%a0)
	lea (24,%sp),%sp
	jra .L4397
.L4525:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-856,%a5),%a0
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-855(%a5)
	jeq .L4387
	move.l -854(%a5),%d4
	clr.l -(%sp)
	pea 255.w
	pea 8.w
	move.l %d2,-(%sp)
	lea (-850,%a5),%a0
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.l -848(%a5),%d4
	seq %d4
	and.b -849(%a5),%d4
	and.b #1,%d4
	or.b %d4,-905(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4537
.L4528:
	move.b -824(%a5),%d0
	move.b -823(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4401:
	cmp.b #2,%d1
	jne .L4538
.L4434:
	moveq #0,%d1
	move.b %d0,%d1
.L4427:
	moveq #0,%d0
	move.b -896(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4398
.L4459:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4524:
	and.l #255,%d0
	add.l #188,%d0
	add.l %a6,%d0
	lea (188,%a6),%a0
.L4457:
	cmp.b (%a0),%d7
	jeq .L4539
.L4458:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4473
	cmp.b (%a0),%d7
	jne .L4458
.L4539:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-906(%a5)
	jra .L4540
.L4526:
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7picture,%a2
.L4395:
	cmp.b #56,%d0
	jls .L4399
	moveq #56,%d0
.L4399:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4396
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4395
	jra .L4396
.L4527:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4448:
	cmp.b 12(%a0),%d0
	jeq .L4541
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4448
	clr.w %d1
.L4450:
	move.l 352(%a6),%a0
	moveq #1,%d4
	cmp.l 356(%a6),%d4
	jcc .L4451
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4453
	cmp.w #159,%d1
	jle .L4472
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4455
	move.l %d1,%d0
.L4455:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4542
.L4461:
	move.l #28672,%d7
	move.l #34144,%a1
	add.l %d3,%d3
	move.l %d3,-912(%a5)
	add.l %a4,%a0
	move.l %a0,-900(%a5)
	addq.l #2,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-936(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr memset
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr memset
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr memset
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr memset
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr memset
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr memset
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr memset
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr memset
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr memset
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr memset
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr memset
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr memset
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr memset
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr memset
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr memset
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr memset
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr memset
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr memset
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr memset
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr memset
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr memset
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr memset
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr memset
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr memset
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr memset
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d6.l),%a1
	lea 8(%a4,%d4.l),%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%d4
	jra .L4413
.L4523:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4464:
	move.l #16384,%d7
	move.w #21856,%a1
	add.l %d3,%d3
	move.l %d3,-912(%a5)
	add.l %a4,%a0
	move.l %a0,-900(%a5)
	addq.l #2,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-936(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr memset
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr memset
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr memset
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr memset
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr memset
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr memset
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr memset
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr memset
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr memset
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr memset
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr memset
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr memset
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr memset
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr memset
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr memset
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr memset
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr memset
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr memset
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr memset
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr memset
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr memset
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr memset
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr memset
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr memset
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr memset
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d6.l),%a1
	lea 8(%a4,%d4.l),%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%d4
	jra .L4413
.L4425:
	move.b -932(%a5),-936(%a5)
	jra .L4426
.L4541:
	move.w 4(%a0),%d1
	jra .L4450
.L4532:
	cmp.b #8,%d0
	jls .L4417
	moveq #8,%d0
.L4417:
	and.l #255,%d0
	move.l %d0,-904(%a5)
	lea (-132,%a5),%a4
	moveq #0,%d3
	move.w #84,%a3
	add.l %d2,%a3
	move.w #88,%a2
	add.l %d2,%a2
	move.l #f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find,-936(%a5)
	move.l %a6,-924(%a5)
	move.l %d2,%a6
.L4418:
	move.w -908(%a5),-812(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	moveq #0,%d0
.L4419:
	move.l %a3,%d6
	move.l %a2,%d7
	lea (%a5,%d0.l),%a0
	moveq #0,%d2
	move.b -812(%a0),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l (%a2),-(%sp)
	move.l (%a3),-(%sp)
	lea (-862,%a5),%a0
	move.l -936(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -862(%a5)
	jne .L4543
.L4444:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4469
.L4545:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -904(%a5),%d3
	jne .L4418
	move.l -924(%a5),%a6
	jra .L4420
.L4543:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l -924(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -836(%a5)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -836(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4544
	move.l -832(%a5),4(%a4)
	move.l %d0,(%a4)
	moveq #1,%d0
	move.l %d0,8(%a4)
	clr.l 12(%a4)
	move.l -924(%a5),%a0
	move.l 534(%a0),%a6
	lea (84,%a6),%a3
	move.l %a3,%d6
	lea (88,%a6),%a2
	move.l %a2,%d7
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4545
.L4469:
	moveq #1,%d4
	move.l %a3,%d6
	move.l %a2,%d7
	lea (%a5,%d0.l),%a0
	moveq #0,%d2
	move.b -812(%a0),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l (%a2),-(%sp)
	move.l (%a3),-(%sp)
	lea (-862,%a5),%a0
	move.l -936(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -862(%a5)
	jeq .L4444
	jra .L4543
.L4534:
	clr.l -804(%a5)
	clr.b -800(%a5)
	clr.w -810(%a5)
	pea 1.w
	move.l %d4,-(%sp)
	move.l -920(%a5),-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea -810(%a5)
	lea (-868,%a5),%a0
	jsr f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	cmp.w #1,-868(%a5)
	jeq .L4436
	move.b -885(%a5),-886(%a5)
	move.b -885(%a5),-896(%a5)
	moveq #3,%d0
	moveq #0,%d1
	move.b %d0,%d1
	jra .L4427
.L4462:
	move.l #24576,%d7
	move.w #30048,%a1
	add.l %d3,%d3
	move.l %d3,-912(%a5)
	add.l %a4,%a0
	move.l %a0,-900(%a5)
	addq.l #2,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-936(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr memset
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr memset
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr memset
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr memset
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr memset
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr memset
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr memset
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr memset
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr memset
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr memset
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr memset
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr memset
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr memset
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr memset
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr memset
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr memset
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr memset
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr memset
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr memset
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr memset
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr memset
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr memset
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr memset
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr memset
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr memset
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d6.l),%a1
	lea 8(%a4,%d4.l),%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%d4
	jra .L4413
.L4463:
	move.l #20480,%d7
	move.w #25952,%a1
	add.l %d3,%d3
	move.l %d3,-912(%a5)
	add.l %a4,%a0
	move.l %a0,-900(%a5)
	addq.l #2,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-936(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr memset
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr memset
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr memset
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr memset
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr memset
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr memset
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr memset
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr memset
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr memset
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr memset
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr memset
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr memset
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr memset
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr memset
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr memset
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr memset
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr memset
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr memset
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr memset
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr memset
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr memset
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr memset
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr memset
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr memset
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr memset
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d6.l),%a1
	lea 8(%a4,%d4.l),%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%d4
	jra .L4413
.L4465:
	move.l #12288,%d7
	move.w #17760,%a1
	add.l %d3,%d3
	move.l %d3,-912(%a5)
	add.l %a4,%a0
	move.l %a0,-900(%a5)
	addq.l #2,%d3
	move.l %d2,%d1
	add.l %d0,%d1
	move.l %d1,-936(%a5)
	add.l %d2,%a2
	add.l %a1,%d0
	move.l %d0,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr memset
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr memset
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr memset
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr memset
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr memset
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr memset
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr memset
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr memset
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr memset
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr memset
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr memset
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr memset
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr memset
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr memset
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr memset
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr memset
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr memset
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr memset
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr memset
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr memset
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr memset
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr memset
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr memset
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr memset
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr memset
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr memset
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr memset
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr memset
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr memset
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr memset
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr memset
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d5,%d2
	lea 8(%a4,%d6.l),%a1
	lea 8(%a4,%d4.l),%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%d4
	jra .L4413
.L4544:
	move.l -924(%a5),%a6
	move.b -832(%a5),%d0
	move.b -831(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4434
	jra .L4538
.L4403:
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4533:
	move.b -840(%a5),%d0
	jne .L4513
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4step_llvm_10549939267945909006,%a3
.L4429:
	tst.w (%a2)
	jeq .L4546
	pea 1.w
	pea 11264.w
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea (-884,%a5),%a0
	jsr (%a3)
	move.b -884(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4429
	move.b -883(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -896(%a5),-886(%a5)
	move.b -896(%a5),-885(%a5)
	cmp.b #2,%d1
	jeq .L4434
.L4538:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -896(%a5),%d2
	or.w %d0,%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4546:
	move.b #1,360(%a2)
	clr.l -(%sp)
	move.l -920(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea 6(%a2)
	lea (-882,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5begin
	move.b -882(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4515
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4step,%a3
.L4438:
	pea 1.w
	pea 11264.w
	move.l %d2,-(%sp)
	pea 6(%a2)
	jsr (%a3)
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4441
	btst #0,%d0
	jeq .L4438
	jra .L4436
.L4441:
	move.b %d0,-896(%a5)
	and.l #65535,%d1
	move.b %d0,-886(%a5)
	move.b %d0,-885(%a5)
	moveq #0,%d0
	move.b -896(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4398
.L4530:
	move.l %d6,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4529:
	move.l %d4,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4474:
	move.l %a2,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4468:
	move.b -886(%a5),-896(%a5)
	moveq #3,%d1
	moveq #0,%d0
	move.b -896(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4398
.L4467:
	move.w #256,%d2
.L4405:
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4531:
	move.l %d5,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4515:
	move.b -881(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -896(%a5),-886(%a5)
	move.b -896(%a5),-885(%a5)
	cmp.b #2,%d1
	jeq .L4434
	jra .L4538
.L4513:
	move.b -839(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -896(%a5),-886(%a5)
	move.b -896(%a5),-885(%a5)
	cmp.b #2,%d1
	jeq .L4434
	jra .L4538
.L4535:
	pea g_anon_14cc5f2060b043df272b8e751c3fefbe_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4373:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4451:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4435:
	jsr (f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
.L4414:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4391:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4453:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_5
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news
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
	jeq .L4548
	cmp.l %d1,%d0
	jcc .L4860
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4550:
	cmp.l %d1,%a0
	jcs .L4553
.L4869:
	clr.b %d2
.L4554:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4562
.L4561:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4563:
	move.b (%a2,%a1.l),(%a0)
.L4560:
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
	jcc .L4564
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L4861
	tst.b %d0
	jeq .L4624
	and.l #255,%d0
	mulu.w #74,%d0
	lea 16(%a3,%d0.l),%a2
	move.l %a2,-28(%a5)
	move.w #16,%a2
	add.l %d6,%a2
	move.l %a5,%d3
	subq.l #4,%d3
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a4
	move.l %a5,%d7
	subq.l #8,%d7
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,%a3
	move.l %d6,-20(%a5)
	move.l 12(%a5),-32(%a5)
.L4570:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4571
	cmp.l %a0,%d0
	jcc .L4862
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
.L4834:
	cmp.l %a0,%d1
	jcc .L4578
.L4576:
	move.b (%a1,%d1.l),71(%a2)
.L4577:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	move.w 60(%a2),-4(%a5)
	move.w 62(%a2),-8(%a5)
	move.l %d3,-(%sp)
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
	move.w (%a6),%d2
	lea (16,%sp),%sp
	btst #0,%d2
	jeq .L4582
.L4871:
	cmp.l %d1,%d0
	jcc .L4835
	move.b (%a0,%d0.l),72(%a2)
.L4586:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4584:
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
	move.w (%a2),%d2
	lea (16,%sp),%sp
	cmp.w #2,%d2
	sne %d1
	neg.b %d1
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.w (%a6),%d4
	btst #0,%d4
	jeq .L4587
	cmp.l %a0,%d0
	jcc .L4836
	move.b (%a1,%d0.l),%d1
.L4591:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4589:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4592
	move.w #2,(%a2)
.L4593:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4611
	cmp.l %a0,%d0
	jcc .L4837
	move.b (%a1,%d0.l),%d1
.L4615:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4613:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4616
	move.b #2,59(%a2)
.L4617:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4570
.L4888:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4624:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L4863
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4625
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d3
	add.l #1744,%d3
	and.l #255,%d0
	add.l #1679,%d0
	move.l %d0,%d2
	add.l %d6,%d2
	move.l 12(%a5),-32(%a5)
.L4628:
	move.l -32(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%d1
	move.l 10(%a3),%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4864
	cmp.l %d1,%d0
	jcc .L4851
	move.b (%a0,%d0.l),(%a2)
.L4753:
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
.L4751:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jeq .L4865
.L4827:
.L4627:
	addq.l #1,%a2
	cmp.l %a2,%d3
	jne .L4628
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4548:
	cmp.l %d1,%d0
	jcc .L4866
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4550
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L4867
.L4555:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L4868
	cmp.l %a0,%a1
	jcs .L4561
.L4562:
	clr.b %d2
	jra .L4560
.L4866:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4555
.L4867:
	cmp.l %a1,%d1
	jls .L4562
	clr.b %d2
.L4559:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4560
.L4860:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L4869
.L4553:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4561
	jra .L4562
.L4571:
	cmp.l %a0,%d0
	jcc .L4870
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L4834
	cmp.l %a0,%d1
	jcs .L4581
.L4578:
	clr.b %d2
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	move.w 60(%a2),-4(%a5)
	move.w 62(%a2),-8(%a5)
	move.l %d3,-(%sp)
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
	move.w (%a6),%d2
	lea (16,%sp),%sp
	btst #0,%d2
	jne .L4871
.L4582:
	cmp.l %d1,%d0
	jcc .L4835
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4584
.L4851:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jne .L4827
.L4865:
	move.l %a6,12(%a5)
.L4625:
	pea 32.w
	move.l %d6,%a6
	pea 2248(%a6)
	move.l 12(%a5),-(%sp)
	move.l #f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count,%d2
	move.l %d2,%a0
	jsr (%a0)
	move.b 2248(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #32,%d0
	jhi .L4872
	tst.b %d0
	jeq .L4632
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4873
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4633:
	cmp.l %a0,%d1
	jls .L4874
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4633
.L4839:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
.L4632:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d0
	cmp.b #64,%d0
	jhi .L4643
	tst.b %d0
	jeq .L4648
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a2,%d4
	add.l %d0,%d4
	move.l %a5,%d3
	subq.l #4,%d3
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4647:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d3,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4647
	move.l -32(%a5),12(%a5)
.L4648:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L4875
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L4876
	tst.b %d0
	jeq .L4651
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4877
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4652:
	cmp.l %a0,%d1
	jls .L4878
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4652
.L4840:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4651:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L4879
	move.l 16(%a5),%a2
	moveq #0,%d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4663
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4880
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4664:
	cmp.l %a0,%d1
	jls .L4881
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4664
.L4841:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4663:
	move.l %d6,%a0
	pea 2192(%a0)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,%a3
	jsr (%a3)
	move.l %d6,%a2
	lea (896,%a2),%a2
	move.l %d6,%d7
	add.l #1776,%d7
	addq.l #8,%sp
	move.l %d6,-32(%a5)
	move.l 12(%a5),-20(%a5)
	move.l %a3,%d4
.L4674:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a1
	jsr (%a1)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4675
.L4740:
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4674
.L4896:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L4882
	cmp.l %a0,%d0
	jcc .L4842
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4682:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4680:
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
	move.w (%a2),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jeq .L4683
.L4901:
	cmp.l %a0,%d0
	jcc .L4883
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L4843
.L4688:
	move.b (%a1,%d1.l),%d3
.L4689:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jne .L4693
.L4898:
	move.l %d6,%a0
	clr.w (%a0)
.L4694:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L4884
	tst.b %d0
	jeq .L4698
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4885
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4699:
	cmp.l %a0,%d1
	jls .L4886
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4699
.L4845:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4698:
	pea 8.w
	move.l %d6,%a0
	pea 2250(%a0)
	move.l 12(%a5),-(%sp)
	move.l %d2,%a1
	jsr (%a1)
	move.l %d6,%a2
	move.b 2250(%a2),%d3
	lea (12,%sp),%sp
	cmp.b #8,%d3
	jhi .L4709
	tst.b %d3
	jeq .L4724
	lea (672,%a2),%a2
	and.l #255,%d3
	lsl.l #4,%d3
	add.l %a2,%d3
	move.l %d6,%d2
	add.l #684,%d2
	move.l %d6,%a6
	lea (685,%a6),%a6
	move.l 12(%a5),-32(%a5)
	move.l %a3,%d0
	move.l %d2,%a3
	move.l %d0,%d2
.L4713:
	move.l %a2,-(%sp)
	lea (16,%a2),%a2
	move.l -32(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	pea -12(%a2)
	move.l -32(%a5),-(%sp)
	move.l %d2,%a1
	jsr (%a1)
	move.l -32(%a5),%a1
	move.l 2(%a1),%a0
	move.l 6(%a1),%d1
	move.l 10(%a1),%d0
	move.w (%a1),%d4
	lea (16,%sp),%sp
	btst #0,%d4
	jeq .L4714
	cmp.l %d1,%d0
	jcc .L4846
	move.b (%a0,%d0.l),(%a3)
.L4718:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4716:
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
	jeq .L4719
	cmp.l %d1,%d0
	jcc .L4847
	move.b (%a0,%d0.l),(%a6)
.L4723:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4721:
	move.l -32(%a5),%a1
	move.b %d1,14(%a1)
	addq.l #1,%d0
	move.l %d0,10(%a1)
	pea -8(%a2)
	move.l %a1,-(%sp)
	jsr (%a4)
	pea -6(%a2)
	move.l -32(%a5),-(%sp)
	jsr (%a4)
	lea (16,%a3),%a3
	lea (16,%a6),%a6
	lea (16,%sp),%sp
	cmp.l %a2,%d3
	jne .L4713
.L4900:
	move.l -32(%a5),12(%a5)
	move.l %d2,%a3
.L4724:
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
	jeq .L4887
	cmp.l %a0,%d1
	jcs .L4725
	clr.b %d0
	clr.b %d2
.L4726:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4864:
	cmp.l %d1,%d0
	jcc .L4851
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
	jra .L4751
.L4870:
	cmp.l %a0,%d1
	jcc .L4578
	clr.b %d2
.L4581:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4577
.L4616:
	lea (46,%a2),%a0
	moveq #59,%d2
	add.l %a2,%d2
	cmp.b #2,%d4
	jeq .L4803
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4618:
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
	jeq .L4619
	cmp.l %d1,%d0
	jcc .L4838
	move.b (%a0,%d0.l),58(%a2)
.L4623:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4621:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
.L4893:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4570
	jra .L4888
.L4837:
	clr.b %d2
	jra .L4613
.L4611:
	cmp.l %a0,%d0
	jcc .L4837
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	jra .L4613
.L4592:
	cmp.w #2,%d2
	jeq .L4889
.L4594:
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
	move.w (%a6),%d2
	lea (16,%sp),%sp
	btst #0,%d2
	jeq .L4595
.L4891:
	cmp.l %d1,%d0
	jcc .L4890
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4601
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4602:
	move.b (%a0,%a1.l),18(%a2)
.L4606:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4610
	move.b (%a0,%a1.l),19(%a2)
.L4609:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	move.l %d3,-(%sp)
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
	move.l %d3,-(%sp)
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
	jra .L4593
.L4889:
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
	move.w (%a6),%d2
	lea (16,%sp),%sp
	btst #0,%d2
	jne .L4891
.L4595:
	cmp.l %d1,%d0
	jcc .L4892
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4604
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4605:
	move.b 18(%a2),(%a0,%a1.l)
.L4607:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4610
	move.b 19(%a2),(%a0,%a1.l)
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	move.l %d3,-(%sp)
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
	move.l %d3,-(%sp)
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
	jra .L4593
.L4836:
	clr.b %d4
	jra .L4589
.L4587:
	cmp.l %a0,%d0
	jcc .L4836
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4589
.L4835:
	clr.b %d1
	jra .L4584
.L4610:
	clr.b %d2
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	move.l %d3,-(%sp)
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
	move.l %d3,-(%sp)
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
	jra .L4593
.L4838:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	jra .L4893
.L4619:
	cmp.l %d1,%d0
	jcc .L4838
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4621
.L4862:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4578
	clr.b %d2
	move.b (%a1,%d1.l),71(%a2)
	jra .L4577
.L4675:
	move.l %a2,%d5
	addq.l #4,%d5
	move.b 12(%a2),-13(%a5)
	move.b 9(%a2),-14(%a5)
	pea 3.w
	pea -13(%a5)
	move.l -20(%a5),-(%sp)
	move.l %d2,%a3
	jsr (%a3)
	pea 9.w
	pea -14(%a5)
	move.l -20(%a5),-(%sp)
	jsr (%a3)
	move.b -13(%a5),12(%a2)
	move.b -14(%a5),9(%a2)
	move.l -20(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d3
	lea (24,%sp),%sp
	btst #0,%d3
	jeq .L4894
	cmp.l %a0,%d0
	jcc .L4895
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
.L4849:
	cmp.l %a0,%d1
	jcc .L4735
.L4733:
	move.b (%a1,%d1.l),8(%a2)
.L4734:
	move.l -20(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	pea 24.w
	pea 11(%a2)
	move.l %a6,-(%sp)
	move.l %d2,%a1
	jsr (%a1)
	move.b 11(%a2),%d0
	lea (20,%sp),%sp
	cmp.b #24,%d0
	jhi .L4739
	tst.b %d0
	jeq .L4740
	lea (-96,%a2),%a4
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a4,%d6
	add.l %d0,%d6
	lea (-94,%a2),%a3
	lea (-93,%a2),%a6
	moveq #-15,%d5
	add.l %a5,%d5
	move.l %d7,-28(%a5)
	move.l %a2,%d7
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,%a2
	move.l %d4,-24(%a5)
.L4742:
	move.l %a4,%d3
	addq.l #4,%a4
	move.b (%a6),-15(%a5)
	pea 5.w
	move.l %d5,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.b -15(%a5),(%a6)
	move.l -20(%a5),%a0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d1
	move.l 10(%a0),%d0
	move.w (%a0),%d4
	lea (12,%sp),%sp
	btst #0,%d4
	jeq .L4743
	cmp.l %d1,%d0
	jcc .L4850
	move.b (%a1,%d0.l),(%a3)
.L4747:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4745:
	move.l -20(%a5),%a0
	move.b %d1,14(%a0)
	addq.l #1,%d0
	move.l %d0,10(%a0)
	move.l %d3,-(%sp)
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #4,%a3
	addq.l #4,%a6
	addq.l #8,%sp
	cmp.l %a4,%d6
	jne .L4742
.L4899:
	move.l %d7,%a2
	move.l -28(%a5),%d7
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4674
	jra .L4896
.L4894:
	cmp.l %a0,%d0
	jcc .L4897
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L4849
	cmp.l %a0,%d1
	jcs .L4738
.L4735:
	clr.b %d3
	jra .L4734
.L4883:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4765
.L4843:
	move.b %d4,%d3
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jeq .L4898
.L4693:
	btst #0,%d4
	jeq .L4695
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4696:
	move.w %d1,-8(%a5)
	move.w %d0,-12(%a5)
	move.l %a5,%d3
	subq.l #8,%d3
	move.l %d3,-(%sp)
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
	move.l %d3,-(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea -12(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	move.l %d6,%a2
	move.w -8(%a5),6(%a2)
	move.w -12(%a5),8(%a2)
	lea (32,%sp),%sp
	jra .L4694
.L4850:
	clr.b %d1
	move.l -20(%a5),%a0
	move.b %d1,14(%a0)
	addq.l #1,%d0
	move.l %d0,10(%a0)
	move.l %d3,-(%sp)
	move.l %a0,-(%sp)
	jsr (%a2)
	addq.l #4,%a3
	addq.l #4,%a6
	addq.l #8,%sp
	cmp.l %a4,%d6
	jne .L4742
	jra .L4899
.L4743:
	cmp.l %d1,%d0
	jcc .L4850
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4745
.L4847:
	clr.b %d1
	move.l -32(%a5),%a1
	move.b %d1,14(%a1)
	addq.l #1,%d0
	move.l %d0,10(%a1)
	pea -8(%a2)
	move.l %a1,-(%sp)
	jsr (%a4)
	pea -6(%a2)
	move.l -32(%a5),-(%sp)
	jsr (%a4)
	lea (16,%a3),%a3
	lea (16,%a6),%a6
	lea (16,%sp),%sp
	cmp.l %a2,%d3
	jne .L4713
	jra .L4900
.L4719:
	cmp.l %d1,%d0
	jcc .L4847
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4721
.L4846:
	clr.b %d1
	jra .L4716
.L4714:
	cmp.l %d1,%d0
	jcc .L4846
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4716
.L4897:
	cmp.l %a0,%d1
	jcc .L4735
	clr.b %d3
.L4738:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4734
.L4881:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4830
	clr.b %d3
	jra .L4664
.L4874:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4828
	clr.b %d3
	jra .L4633
.L4878:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4829
	clr.b %d3
	jra .L4652
.L4886:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4831
	clr.b %d3
	jra .L4699
.L4895:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4735
	clr.b %d3
	move.b (%a1,%d1.l),8(%a2)
	jra .L4734
.L4604:
	clr.b %d2
	jra .L4607
.L4892:
	cmp.l %d1,%a1
	jcc .L4604
	clr.b %d2
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4607
.L4890:
	cmp.l %d1,%a1
	jcc .L4601
	clr.b %d2
	move.b (%a0,%a1.l),18(%a2)
	jra .L4606
.L4601:
	clr.b %d2
	jra .L4606
.L4842:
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
	move.w (%a2),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jne .L4901
.L4683:
	cmp.l %a0,%d0
	jcc .L4902
	move.b 15(%a6),(%a1,%d0.l)
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.w (%a2),%d7
	move.b 14(%a2),%d5
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	move.b %d4,%d3
	btst #0,%d7
	jeq .L4903
	cmp.l %a0,%d1
	jcs .L4688
.L4844:
	clr.b %d5
	jra .L4689
.L4882:
	cmp.l %a0,%d0
	jcc .L4842
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4680
.L4887:
	cmp.l %a0,%d1
	jcs .L4727
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4803:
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
	move.l %d2,%a6
	clr.b (%a6)
	jra .L4618
.L4725:
	move.b (%a1,%d1.l),2251(%a6)
.L4728:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L4904:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4829:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4651
.L4727:
	move.b 2251(%a6),(%a1,%d1.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L4904
.L4695:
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
	move.l %a5,%d3
	subq.l #8,%d3
	move.l %d3,-(%sp)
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
	move.l %d3,-(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	pea -12(%a5)
	move.l 12(%a5),-(%sp)
	jsr (%a4)
	move.l %d6,%a2
	move.w -8(%a5),6(%a2)
	move.w -12(%a5),8(%a2)
	lea (32,%sp),%sp
	jra .L4694
.L4830:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4663
.L4828:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
	jra .L4632
.L4831:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4698
.L4902:
	move.w (%a6),%d4
	move.b %d4,%d3
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4689
.L4692:
	move.b %d3,(%a1,%d1.l)
	jra .L4689
.L4765:
	clr.b %d5
	move.b (%a1,%d1.l),%d3
	jra .L4689
.L4903:
	cmp.l %a0,%d1
	jcc .L4844
	move.b %d3,(%a1,%d1.l)
	jra .L4689
.L4868:
	cmp.l %a0,%a1
	jcc .L4562
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4560
.L4885:
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4700:
	cmp.l %a0,%d1
	jls .L4905
.L4703:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4845
	cmp.l %a0,%d1
	jhi .L4703
.L4905:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4831
	clr.b %d3
	jra .L4700
.L4873:
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4634:
	cmp.l %a0,%d1
	jls .L4906
.L4637:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4839
	cmp.l %a0,%d1
	jhi .L4637
.L4906:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4828
	clr.b %d3
	jra .L4634
.L4880:
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4665:
	cmp.l %a0,%d1
	jls .L4907
.L4668:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4841
	cmp.l %a0,%d1
	jhi .L4668
.L4907:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4830
	clr.b %d3
	jra .L4665
.L4877:
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4653:
	cmp.l %a0,%d1
	jls .L4908
.L4656:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4840
	cmp.l %a0,%d1
	jhi .L4656
.L4908:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4829
	clr.b %d3
	jra .L4653
.L4709:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4739:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4884:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4564:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4861:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4643:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4875:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4876:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4879:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4863:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4872:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save:
	link.w %a5,#-100
	movem.l #14370,-(%sp)
.L4910:
	move.l 8(%a5),%a0
	btst #0,834(%a0)
	jeq .L4911
	btst #0,185(%a0)
	jeq .L4912
.L4911:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #11,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_10,%a0
	moveq #2,%d2
	moveq #0,%d0
	add.l %a0,%d1
.L4917:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L4918
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4918:
	cmp.l %d1,%a0
	jne .L4917
.L4919:
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_11,%a0
	moveq #18,%d1
	subq.l #1,%d2
	jeq .L4909
	moveq #1,%d2
	add.l %a0,%d1
	jra .L4917
.L4912:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953
	move.l 8(%a5),%a1
	move.l 534(%a1),%a6
	move.l 530(%a1),%a2
	move.l %a2,-(%sp)
	pea 6(%a6)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,360(%a6)
	clr.l -(%sp)
	move.l 8(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L4995
.L4914:
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	move.l 2(%a2),-94(%a5)
	move.l 6(%a2),-98(%a5)
	move.l -98(%a5),-(%sp)
	move.l -94(%a5),-(%sp)
	pea 542(%a0)
	pea -38(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest
	move.w -38(%a5),%d3
	lea (16,%sp),%sp
	cmp.w #2,%d3
	jeq .L4996
.L4992:
	move.l -36(%a5),%a2
	move.l -32(%a5),-90(%a5)
	tst.l -94(%a5)
	jne .L4924
	tst.l -98(%a5)
	jeq .L4924
	move.l -98(%a5),%a0
	move.w #15,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d4
	move.l %d4,-42(%a5)
	lea (-42,%a5),%a0
	move.l -98(%a5),%a1
	move.l -42(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-46(%a5)
	lea (-46,%a5),%a0
	move.l -98(%a5),%a1
	move.l -46(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L4997
.L4924:
	btst #0,%d3
	jeq .L4956
	move.l -90(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-86(%a5)
	moveq #1,%d1
	sub.l %a2,%d1
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l %d1,%d0
	add.l #1738,%d0
	move.l %d0,-76(%a5)
.L4926:
	move.l 8(%a5),%a0
	move.l 546(%a0),-82(%a5)
	moveq #31,%d0
	cmp.l -82(%a5),%d0
	jcc .L4998
	move.l 8(%a5),%a0
	move.l 542(%a0),%a2
	clr.l -6(%a5)
	move.b #1,-2(%a5)
	clr.w -16(%a5)
	lea (32,%a2),%a1
	move.l %a1,-14(%a5)
	moveq #-32,%d0
	add.l -82(%a5),%d0
	move.l %d0,-10(%a5)
	move.l %d2,%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	pea -16(%a5)
	move.l %d2,-(%sp)
	jsr (f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L4958
	move.l -6(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L4999
.L4929:
	lea (32,%a0),%a1
	cmp.l -82(%a5),%a1
	jhi .L5000
	tst.l %d0
	jeq .L4958
	move.w %a0,-78(%a5)
	lea (32,%a2),%a6
	move.l %a1,%d2
	add.l %a2,%d2
	move.l #-2128831035,%d0
.L4931:
	move.b (%a6),%d1
	addq.l #1,%a6
	and.l #255,%d1
	move.l #16777619,-(%sp)
	eor.l %d0,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	cmp.l %a6,%d2
	jne .L4931
.L4928:
	move.l 8(%a5),%a0
	move.l 550(%a0),-90(%a5)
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
	move.w -78(%a5),%d1
	lsr.w #8,%d1
	move.b %d1,6(%a2)
	move.b -77(%a5),7(%a2)
	move.l -90(%a5),%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,8(%a2)
	move.l -90(%a5),%d1
	clr.w %d1
	swap %d1
	move.b %d1,9(%a2)
	move.l -90(%a5),%d1
	lsr.l #8,%d1
	move.b %d1,10(%a2)
	move.b -87(%a5),11(%a2)
	move.l -86(%a5),%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,12(%a2)
	move.l -86(%a5),%d1
	clr.w %d1
	swap %d1
	move.b %d1,13(%a2)
	move.l -86(%a5),%d1
	lsr.l #8,%d1
	move.b %d1,14(%a2)
	move.b -83(%a5),15(%a2)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,16(%a2)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,17(%a2)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,18(%a2)
	move.b %d0,19(%a2)
	tst.l -94(%a5)
	jeq .L4932
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a1
	move.l (%a1),%a6
	move.l -94(%a5),%d1
	move.l -76(%a5),%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L4934
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -94(%a5),%d1
	move.l %a2,%d2
	move.l -82(%a5),%d3
	jsr -48(%a6)
	cmp.l -82(%a5),%d0
	jne .L4934
.L4920:
	move.l -82(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l -76(%a5),-(%sp)
	move.l -98(%a5),-(%sp)
	move.l -94(%a5),-(%sp)
	lea (-72,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	move.b -72(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L5001
	move.l -90(%a5),-(%sp)
	move.l -82(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -28(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -24(%a5)
	jeq .L4934
	move.l -86(%a5),%d4
	cmp.l -28(%a5),%d4
	jeq .L4944
.L4934:
	move.w #23,%a2
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_50,%d3
.L4923:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_10,%a0
	moveq #0,%d0
.L4946:
	tst.l %d1
	jne .L5002
.L4947:
	subq.l #1,%d2
	jeq .L4952
	moveq #1,%d2
	move.l %a2,%d1
	move.l %d3,%a0
	jeq .L4947
	jra .L5002
.L4996:
	move.b -36(%a5),%d2
	tst.l -94(%a5)
	jne .L4921
	tst.l -98(%a5)
	jeq .L4921
	move.l -98(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L4921:
	cmp.b #-1,%d2
	jne .L5003
.L4944:
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_9,%a0
	moveq #0,%d0
.L4950:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4951
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4951:
	addq.l #1,%a0
	cmp.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_9+6,%a0
	jne .L4950
.L4952:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
.L4909:
	movem.l -120(%a5),#17436
	unlk %a5
	rts
.L4995:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	move.l 2(%a2),-94(%a5)
	move.l 6(%a2),-98(%a5)
	move.l -98(%a5),-(%sp)
	move.l -94(%a5),-(%sp)
	pea 542(%a0)
	pea -38(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves6newest
	move.w -38(%a5),%d3
	lea (16,%sp),%sp
	cmp.w #2,%d3
	jne .L4992
	jra .L4996
.L5002:
	add.l %a0,%d1
.L4948:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L4949
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4949:
	cmp.l %d1,%a0
	jne .L4948
	jra .L4947
.L4958:
	clr.w -78(%a5)
	move.l #-2128831035,%d0
	jra .L4928
.L4956:
	moveq #1,%d3
	move.l %d3,-86(%a5)
	move.l #1738,-76(%a5)
	jra .L4926
.L4932:
	tst.l -98(%a5)
	jeq .L4959
	move.l -98(%a5),%a0
	move.w #3,28(%a0)
	clr.b 30(%a0)
	move.l -76(%a5),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	move.l %d0,44(%a0)
	move.l %a2,40(%a0)
	move.l -82(%a5),36(%a0)
	moveq #4,%d1
	move.l %d1,-50(%a5)
	lea (-50,%a5),%a0
	move.l -98(%a5),%a1
	move.l -50(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d2
	move.l %d2,-54(%a5)
	lea (-54,%a5),%a0
	move.l -98(%a5),%a1
	move.l -54(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4945
	moveq #29,%d0
	cmp.l %d1,%d0
	jeq .L4961
	tst.l %d1
	jne .L4938
	move.l -98(%a5),%a0
	move.w #4,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d4
	move.l %d4,-58(%a5)
	lea (-58,%a5),%a0
	move.l -98(%a5),%a1
	move.l -58(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-62(%a5)
	lea (-62,%a5),%a0
	move.l -98(%a5),%a1
	move.l -62(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4945
	moveq #29,%d3
	cmp.l %d1,%d3
	jeq .L4961
	tst.l %d1
	jne .L4938
	move.l -98(%a5),%a1
	move.w #5,28(%a1)
	clr.b 30(%a1)
	clr.l 44(%a1)
	clr.l 40(%a1)
	clr.l 36(%a1)
	moveq #4,%d2
	move.l %d2,-66(%a5)
	lea (-66,%a5),%a0
	move.l -98(%a5),%a1
	move.l -66(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-70(%a5)
	lea (-70,%a5),%a0
	move.l -98(%a5),%a1
	move.l -70(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.l -82(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l -76(%a5),-(%sp)
	move.l -98(%a5),-(%sp)
	clr.l -(%sp)
	lea (-72,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read
	move.b -72(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4942
	and.l #255,%d0
	lsl.l #3,%d0
	move.l %d0,%a2
	add.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_51,%a2
	move.l -98(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
.L5004:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_10,%a0
	moveq #0,%d0
	jra .L4946
.L5003:
	and.l #255,%d2
	lsl.l #3,%d2
	move.l %d2,%a0
	add.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_51,%a0
	move.l (%a0),%d3
	move.l 4(%a0),%a2
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_10,%a0
	moveq #0,%d0
	jra .L4946
.L4997:
	move.l -98(%a5),%a0
	tst.l 32(%a0)
	jeq .L4924
.L4945:
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_51+8,%a2
	move.l -98(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
	jra .L5004
.L4999:
	move.w #5600,%a0
	jra .L4929
.L4959:
	move.w #30,%a2
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_47,%d3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_10,%a0
	moveq #0,%d0
	jra .L4946
.L4938:
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_51+24,%a2
	move.l -98(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
	jra .L5004
.L4961:
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_51,%a2
	move.l -98(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
	jra .L5004
.L5001:
	and.l #255,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_51,%a0
	move.l (%a0),%d3
	move.l 4(%a0),%a2
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_10,%a0
	moveq #0,%d0
	jra .L4946
.L4942:
	move.l -90(%a5),-(%sp)
	move.l -82(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -28(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	lea (16,%sp),%sp
	tst.l -24(%a5)
	jeq .L4938
	move.l -86(%a5),%d4
	cmp.l -28(%a5),%d4
	jne .L4938
	move.l -98(%a5),-(%sp)
	jsr (f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_9,%a0
	moveq #0,%d0
	jra .L4950
.L4998:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5000:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show:
	link.w %a5,#-776
	movem.l #16186,-(%sp)
.L5006:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5145
.L5007:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%d2
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%d3
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d4
	move.l 8(%a5),%a6
	cmp.w 518(%a6),%d2
	jne .L5009
	cmp.w 520(%a6),%d3
	jeq .L5146
.L5009:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d5,%a3
	move.l 8(%a5),%a6
	move.b 838(%a6),%d5
	subq.b #4,%d5
	cmp.b #2,%d5
	jhi .L5016
	moveq #3,%d5
	cmp.l %d1,%d5
	jne .L5016
	moveq #0,%d1
.L5016:
	move.l 8(%a5),%a6
	move.b %d1,516(%a6)
	move.w %a3,%d1
	move.b %d1,517(%a6)
	move.w %d2,518(%a6)
	move.w %d3,520(%a6)
	move.w 598(%a6),522(%a6)
	moveq #10,%d2
	add.l %d4,%d2
	move.l %d2,524(%a6)
	move.w %d0,528(%a6)
.L5010:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5012
	tst.b %d0
	jeq .L5095
	move.l 8(%a5),%a6
	tst.b 838(%a6)
	jne .L5095
	move.b 632(%a6),%d2
	cmp.b #16,%d2
	jhi .L5012
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5014
.L5095:
	moveq #1,%d2
.L5014:
	move.l 8(%a5),%a6
	moveq #0,%d0
	move.b 516(%a6),%d0
	add.l %d0,%d0
	move.w .L5019(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5019:
	.word .L5022-.L5019
	.word .L5020-.L5019
	.word .L5022-.L5019
	.word .L5021-.L5019
	.word .L5020-.L5019
	.word .L5018-.L5019
	.word .L5018-.L5019
.L5145:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsdngp4PdYy3V_8ami_game4playNtB11_4Play4show0EB13_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5007
	btst #0,%d2
	jeq .L5007
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-768(%a5)
.L5011:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5011
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5007
.L5020:
	move.l 8(%a5),%a6
	move.b 185(%a6),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5023:
.L5025:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d5
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d5
	jeq .L5098
.L5154:
	tst.b %d1
	jne .L5098
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5012
	tst.b %d0
	sne %d0
	neg.b %d0
.L5026:
	move.b %d0,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d4
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d4,%d0
	jeq .L5147
.L5027:
	tst.b %d1
	jeq .L5028
.L5151:
	cmp.b #8,%d1
	jne .L5029
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5148
	move.l 36(%a0),%a1
	moveq #0,%d0
	move.b 2(%a1),%d0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_21,-420(%a5)
	moveq #18,%d4
	move.l %d4,-416(%a5)
	move.l %d0,-412(%a5)
	move.b #3,-422(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -422(%a5)
	move.l %a0,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5035:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7picture
	move.w g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d5
	addq.l #4,%sp
	cmp.b #3,%d5
	jhi .L5012
	move.b 186(%a2),%d3
	move.w 598(%a2),-764(%a5)
	move.w 518(%a2),-760(%a5)
	move.w 520(%a2),%a3
	move.b 184(%a2),-773(%a5)
	move.b -773(%a5),%d4
	add.b %d4,%d4
	tst.b %d5
	sne %d5
	neg.b %d5
	move.l 554(%a2),%a4
	btst #0,2244(%a4)
	jeq .L5065
.L5067:
	clr.w %d2
.L5066:
	move.l 8(%a5),%a6
	tst.b 839(%a6)
	jne .L5102
.L5152:
	tst.b 221(%a6)
	sne %d1
	ext.w %d1
	neg.w %d1
	lsl.w #3,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-774(%a5)
	move.b -774(%a5),%d0
	lsl.b #4,%d0
	or.b %d4,%d0
	or.b %d5,%d0
	and.w #255,%d0
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d5
	move.b 632(%a2),%d2
	tst.b %d5
	jne .L5071
.L5153:
	cmp.b #16,%d2
	jhi .L5012
	tst.b %d2
	jeq .L5103
	or.w #32,%d0
	clr.w -768(%a5)
.L5073:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),%a4
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,-752(%a5)
	btst #0,500(%a2)
	jeq .L5104
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a0
	addq.w #1,%a0
.L5074:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5105
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5075:
	move.l 8(%a5),%a6
	move.b 220(%a6),%d1
	cmp.b #32,%d1
	jhi .L5012
	move.b 70(%a6),%d4
	move.w %d4,%a1
	cmp.b #4,%d4
	jhi .L5012
	moveq #9,%d4
	move.l %d4,-240(%a5)
	move.w %d3,-236(%a5)
	moveq #10,%d6
	move.l %d6,-234(%a5)
	move.w -764(%a5),-230(%a5)
	moveq #11,%d7
	move.l %d7,-228(%a5)
	move.w -760(%a5),-224(%a5)
	moveq #12,%d3
	move.l %d3,-222(%a5)
	move.w %a3,-218(%a5)
	moveq #13,%d4
	move.l %d4,-216(%a5)
	move.w %d0,-212(%a5)
	moveq #14,%d6
	move.l %d6,-210(%a5)
	move.w %a4,-206(%a5)
	moveq #15,%d7
	move.l %d7,-204(%a5)
	move.w -768(%a5),-200(%a5)
	moveq #49,%d0
	move.l %d0,-198(%a5)
	move.w -752(%a5),-194(%a5)
	moveq #56,%d3
	move.l %d3,-192(%a5)
	move.w %a0,-188(%a5)
	moveq #57,%d4
	move.l %d4,-186(%a5)
	move.w %a2,-182(%a5)
	moveq #16,%d6
	move.l %d6,-180(%a5)
	clr.w %d0
	move.b %d1,%d0
	move.w %d0,-176(%a5)
	moveq #58,%d7
	move.l %d7,-174(%a5)
	move.w %a1,%d3
	clr.w %d0
	move.b %d3,%d0
	move.w %d0,-170(%a5)
	lea (-240,%a5),%a2
	lea (-168,%a5),%a3
	move.l %a6,-768(%a5)
.L5076:
	move.w 4(%a2),%a1
	move.l (%a2),%d0
	moveq #127,%d3
	cmp.l %d0,%d3
	jcc .L5077
	moveq #127,%d0
.L5077:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a0
	move.w %a1,(%a0)
	addq.l #6,%a2
	cmp.l %a3,%a2
	jne .L5076
	move.l -768(%a5),8(%a5)
	tst.b %d1
	jeq .L5081
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-768(%a5)
.L5080:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5080
	move.l -768(%a5),8(%a5)
.L5081:
	or.b %d2,%d5
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a2
	moveq #0,%d2
.L5079:
	tst.b %d5
	jne .L5149
	move.l 8(%a5),-768(%a5)
.L5082:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5082
.L5141:
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d4
	cmp.b #4,%d4
	jhi .L5012
	tst.b %d4
	jeq .L5086
	addq.l #6,%a2
	and.l #255,%d4
	lsl.l #4,%d4
	add.l %a2,%d4
	move.l #g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-768(%a5)
.L5087:
	moveq #0,%d7
	move.w 6(%a2),%d7
	moveq #0,%d6
	move.l %d6,%d2
	move.l %d7,%d3
	swap %d2
	swap %d3
	move.w %d3,%d2
	clr.w %d3
	or.w 4(%a2),%d2
	moveq #0,%d0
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
.L5088:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5088
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d4
	jne .L5087
	move.l -768(%a5),8(%a5)
.L5086:
	move.w g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+16,%d0
	and.w #31,%d0
	jne .L5089
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	moveq #10,%d1
	add.l %d0,%d1
	move.l %d1,-734(%a5)
	moveq #22,%d2
	add.l %d0,%d2
	move.l %d2,-730(%a5)
	moveq #100,%d1
	moveq #0,%d0
	move.l %a2,-768(%a5)
.L5090:
	move.l %d0,%d4
	addq.l #4,%d4
	lea (%a5,%d0.l),%a0
	move.l -734(%a0),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d3
	sub.l 8(%a0),%d3
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5091:
	move.l %d3,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d0
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d1,%a0
	moveq #127,%d6
	cmp.l %d1,%d6
	jcc .L5092
	move.w #127,%a0
.L5092:
	move.w %a0,%a0
	add.l %a0,%a0
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a0
	move.w %d5,(%a0)
	move.w %d0,%d5
	move.l %d1,%d0
	addq.l #1,%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5093
	moveq #127,%d0
.L5093:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a0
	move.w %d5,(%a0)
	addq.l #2,%d1
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5150
	moveq #2,%d2
	jra .L5091
.L5147:
	move.l (%a2),%a1
	lea (100,%a1),%a0
	move.l %a0,818(%a6)
	tst.b %d1
	jne .L5151
.L5028:
	move.l 8(%a5),%a6
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5012
	tst.b %d0
	jne .L5029
	or.b 185(%a6),%d5
	btst #0,%d5
	jeq .L5034
	cmp.l %a3,%d4
	jhi .L5034
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea g_anon_14cc5f2060b043df272b8e751c3fefbe_18
	move.l 8(%a5),%a2
	move.l 538(%a2),-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5035
.L5065:
	move.l %a4,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5067
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
	move.l 8(%a5),-768(%a5)
.L5068:
	tst.l (%a2)
	jeq .L5069
	cmp.b #1,12(%a2)
	jeq .L5101
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5101
.L5069:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L5068
	move.l -768(%a5),8(%a5)
	move.b 2245(%a4),%d0
	cmp.b #7,%d0
	jhi .L5067
	and.l #255,%d0
	muls.w #74,%d0
	cmp.w #2,16(%a4,%d0.l)
	sne %d2
	ext.w %d2
	neg.w %d2
	add.w %d2,%d2
	add.w %d2,%d2
	move.l 8(%a5),%a6
	tst.b 839(%a6)
	jeq .L5152
.L5102:
	moveq #8,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-774(%a5)
	move.b -774(%a5),%d0
	lsl.b #4,%d0
	or.b %d4,%d0
	or.b %d5,%d0
	and.w #255,%d0
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d5
	move.b 632(%a2),%d2
	tst.b %d5
	jeq .L5153
.L5071:
	or.w #32,%d0
	clr.w %d1
	move.b %d5,%d1
	move.w %d1,-768(%a5)
	cmp.b #16,%d2
	jls .L5073
.L5012:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5022:
	move.l 8(%a5),%a6
	cmp.w #-1,528(%a6)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d5
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d5
	jne .L5154
.L5098:
	moveq #1,%d0
	move.b %d0,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d4
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d4,%d0
	jne .L5027
	jra .L5147
.L5018:
	moveq #0,%d0
	move.b %d2,%d0
	jra .L5025
.L5150:
	moveq #4,%d0
	subq.l #8,%d4
	jne .L5090
	move.l -768(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+216
	move.w %d1,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+218
.L5089:
	movem.l -816(%a5),#23804
	unlk %a5
	rts
.L5029:
	cmp.l %a3,%d4
	jhi .L5037
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-768(%a5)
.L5038:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5038
	move.l -768(%a5),8(%a5)
	move.l 2248(%a3),%d5
	move.l %d5,-(%sp)
	move.l %a3,-(%sp)
	move.l #f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006,%d4
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,%d1
	sub.l %d5,%d1
	move.l %d1,-768(%a5)
	cmp.l %d5,%d0
	jls .L5064
	moveq #39,%d1
	cmp.l %d5,%d1
	jcs .L5099
	move.w #40,%a4
	sub.l %d5,%a4
.L5057:
	move.l -768(%a5),%d1
	moveq #6,%d0
	cmp.l %d1,%d0
	jcc .L5058
	moveq #6,%d1
.L5058:
	move.l %d5,%d0
	add.l %d5,%d0
	add.l %d5,%d0
	add.l %d0,%d0
	lea (2000,%a3),%a0
	add.l %d0,%a0
	moveq #0,%d0
	move.l 8(%a5),-764(%a5)
	move.l %d5,-772(%a5)
	move.l %d6,-760(%a5)
	move.l %d7,-756(%a5)
	move.b %d3,%d6
	move.l %d1,%d3
	move.l %d4,-752(%a5)
	move.b %d2,%d4
.L5059:
	move.l -772(%a5),%d1
	add.l %d0,%d1
	moveq #39,%d2
	cmp.l %d1,%d2
	jcs .L5060
	move.w (%a0),%a1
	move.w 2(%a0),%d2
	moveq #0,%d1
	move.w %a1,%d1
	moveq #0,%d5
	move.w %d2,%d5
	cmp.w %a1,%d2
	jcs .L5061
	cmp.w #2000,%d2
	jhi .L5061
	sub.l %d1,%d5
	add.l %a3,%d1
	cmp.l %a4,%d0
	jeq .L5155
	addq.l #1,%d0
	cmp.b #-1,4(%a0)
	sne %d2
	move.l %d1,(%a2)
	move.l %d5,4(%a2)
	neg.b %d2
	move.b %d2,8(%a2)
	addq.l #6,%a0
	lea (10,%a2),%a2
	cmp.l %d3,%d0
	jne .L5059
	move.b %d4,%d2
	move.b %d6,%d3
	move.l -764(%a5),8(%a5)
	move.l -752(%a5),%d4
.L5064:
	lea (-308,%a5),%a2
	pea 60.w
	pea -368(%a5)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l 8(%a5),%a6
	move.l 538(%a6),%a4
	lea (12,%sp),%sp
	moveq #6,%d0
	cmp.l -768(%a5),%d0
	jcs .L5156
	move.l 2248(%a3),%d5
	move.l %d5,-(%sp)
	move.l %a3,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	cmp.l 2244(%a3),%d0
	scs %d1
	ext.w %d1
	neg.w %d1
	tst.l %d5
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #8,%d0
	move.l %a2,-526(%a5)
	move.l -768(%a5),-522(%a5)
	or.w %d0,%d1
	move.w %d1,-528(%a5)
	move.b #2,-530(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -530(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5035
.L5105:
	sub.l %a2,%a2
	jra .L5075
.L5104:
	sub.l %a0,%a0
	jra .L5074
.L5149:
	move.l 8(%a5),-768(%a5)
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006,%a4
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5106
.L5157:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5024
	ext.l %d3
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d3
	add.l %d3,%d3
	lea (%a3,%d3.l),%a0
	clr.w %d0
	move.b 2004(%a0),%d0
.L5083:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5141
.L5144:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5157
.L5106:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5144
	jra .L5141
.L5037:
	move.l 8(%a5),%a6
	move.l 538(%a6),%d1
	move.l 814(%a6),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L5039
	move.l %a4,-726(%a5)
	move.l %d0,-722(%a5)
	clr.b -718(%a5)
	lea (-726,%a5),%a1
	move.l %a1,-472(%a5)
	moveq #1,%d0
	move.l %d0,-468(%a5)
	clr.w -474(%a5)
	move.b #2,-476(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -476(%a5)
	move.l %d1,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5035
.L5103:
	clr.w -768(%a5)
	jra .L5073
.L5146:
	move.w 522(%a6),%d0
	cmp.w 598(%a6),%d0
	jne .L5009
	cmp.l 524(%a6),%d4
	jcs .L5010
	jra .L5009
.L5021:
	move.l 8(%a5),%a6
	move.l 574(%a6),%a3
	move.l 2248(%a3),%d0
	moveq #0,%d3
	move.b 517(%a6),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5096
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5024
	ext.l %d3
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d3
	add.l %d3,%d3
	add.l %d3,%a3
	cmp.b #-1,2004(%a3)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	jra .L5025
.L5034:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5012
	tst.b %d0
	jne .L5041
	move.l 8(%a5),%a6
	moveq #0,%d0
	move.w 528(%a6),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	moveq #-84,%d5
	add.l %a5,%d5
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5042:
	cmp.l %a3,%d4
	jhi .L5043
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5039
	tst.l %d0
	jne .L5046
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5046
	lea (646,%a2),%a4
.L5043:
	pea 84.w
	move.l %a4,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a6
	move.l 558(%a6),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a6),%d0
	jcc .L5047
	lea (-696,%a5),%a2
	moveq #0,%d4
	move.l %a6,-768(%a5)
.L5048:
	moveq #0,%d0
	move.b 1(%a3),%d0
	cmp.l %d4,%d0
	jhi .L5049
	moveq #1,%d0
	moveq #0,%d1
.L5050:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d4
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d4,%d0
	jne .L5048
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
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #32,%d0
	jhi .L5012
	move.l %d1,%d0
	jne .L5051
	moveq #1,%d0
.L5051:
	subq.l #1,%d0
	move.l 8(%a5),%a6
	move.l 642(%a6),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5052
	move.l %a0,%d0
.L5052:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5158
	move.l 8(%a5),%a6
	move.l 538(%a6),%a1
	move.l -88(%a5),%a0
	moveq #80,%d4
	cmp.l %a0,%d4
	jcs .L5039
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
	move.l %d0,%a0
	lea (188,%a0),%a0
	add.l %a6,%a0
	move.l %a0,-538(%a5)
	move.l %d1,%d4
	sub.l %d0,%d4
	move.l %d4,-534(%a5)
	tst.l %d0
	sne %d4
	neg.b %d4
	move.b %d4,-582(%a5)
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %d1,%a0
	scs %d1
	neg.b %d1
	move.b %d1,-581(%a5)
	move.w 502(%a6),-580(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -584(%a5)
	move.l %a1,-(%sp)
	jsr f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5035
.L5049:
	move.l %d4,-(%sp)
	move.l -768(%a5),%a6
	move.l 562(%a6),-(%sp)
	move.l 558(%a6),-(%sp)
	pea -748(%a5)
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,%a0
	jsr (%a0)
	moveq #0,%d0
	move.w -748(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a6),-(%sp)
	move.l 566(%a6),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (28,%sp),%sp
	jra .L5050
.L5099:
	sub.l %a4,%a4
	jra .L5057
.L5041:
	moveq #-84,%d5
	add.l %a5,%d5
	pea 84.w
	clr.l -(%sp)
	move.l %d5,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5042
.L5096:
	moveq #0,%d0
	jra .L5025
.L5046:
	move.l %d5,%a4
	jra .L5043
.L5101:
	move.l -768(%a5),8(%a5)
	moveq #4,%d2
	jra .L5066
.L5061:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_41_llvm_10549939267945909006
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5060:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5155:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_43_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5039:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5148:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5024:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5156:
	pea g_anon_14cc5f2060b043df272b8e751c3fefbe_20
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5158:
	pea g_anon_14cc5f2060b043df272b8e751c3fefbe_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5047:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run:
	link.w %a5,#-516
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5160:
	lea (608,%a2),%a4
	move.l %a4,-494(%a5)
	lea (2032,%a2),%a4
	move.l %a4,-490(%a5)
	lea (1744,%a2),%a4
	move.l %a4,-498(%a5)
	move.w #20000,%a4
	clr.b %d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready,%a3
	moveq #0,%d7
	move.l %a2,-486(%a5)
.L5162:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
.L5163:
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jls .L5164
	tst.w %d5
	jne .L5169
.L5165:
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5164
.L5174:
	move.l %d4,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %d4,%d2
	jeq .L5482
	move.l 110(%a2),%d0
	cmp.l %d7,%d0
	jls .L5722
	lea (110,%a2),%a2
	move.l %d4,%d6
	move.l %d1,%d4
.L5169:
	moveq #7,%d1
	cmp.l %d6,%d1
	jcs .L5166
	move.w %d6,%d1
	muls.w #110,%d1
	move.l -486(%a5),%a0
	add.l %d1,%a0
.L5171:
	cmp.l 896(%a0),%d0
	jcc .L5723
	moveq #1,%d5
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5174
.L5164:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5163
.L5725:
	move.l %d6,%d4
	tst.w %d5
	jne .L5172
	moveq #0,%d7
	tst.b %d3
	jne .L5724
.L5693:
	move.l -486(%a5),%a2
.L5177:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5722:
	move.l %d4,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %d4,%d6
	jeq .L5485
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %d4,%d6
	move.l %d1,%d4
	cmp.l %d7,%d0
	jhi .L5169
	moveq #1,%d5
.L5726:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5163
	jra .L5725
.L5723:
	addq.l #1,%d4
	moveq #8,%d5
	cmp.l %d4,%d5
	jeq .L5484
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jhi .L5171
	moveq #1,%d5
	jra .L5726
.L5724:
	clr.b %d3
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5163
.L5482:
	moveq #7,%d4
	moveq #1,%d5
.L5175:
	move.w %d4,%d0
	muls.w #110,%d0
	move.l %d0,%d1
	add.l #800,%d1
	move.l -486(%a5),%a6
	add.l %d1,%a6
	move.l 96(%a6),%d7
	add.l -486(%a5),%d0
	move.l %d0,-478(%a5)
	move.l %d0,%a2
	clr.l 900(%a2)
	clr.w 904(%a2)
	move.b 107(%a6),%d2
	move.l -486(%a5),%a2
	move.b 2244(%a2),%d0
	tst.b %d2
	jne .L5727
	btst #0,%d0
	jne .L5693
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5728
.L5474:
	clr.l 96(%a6)
.L5187:
	clr.w %d0
	cmp.w %a4,%d0
	jeq .L5693
	moveq #1,%d3
.L5161:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5163
.L5485:
	move.l %d4,%d6
	moveq #1,%d5
.L5172:
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5175
.L5729:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_33
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5484:
	move.l %d6,%d4
	moveq #1,%d5
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5175
	jra .L5729
.L5728:
	move.l -486(%a5),%a2
	st 2247(%a2)
	clr.l 96(%a6)
	jra .L5187
.L5727:
	move.b %d0,%d3
	and.b #1,%d3
	lea (1776,%a2),%a2
	move.l %a2,-220(%a5)
	move.l %d7,-216(%a5)
	move.w %a4,%d7
	move.w %d5,-418(%a5)
	move.l %d6,-212(%a5)
	move.l %d4,-458(%a5)
	move.l -486(%a5),-502(%a5)
.L5179:
	move.b 105(%a6),%d6
	move.b %d3,%d4
	tst.b %d6
	jne .L5690
	tst.b %d3
	jne .L5691
	tst.w %d7
	jeq .L5730
	moveq #0,%d1
	move.b %d2,%d1
	move.l %d1,%d5
	subq.l #1,%d5
	move.l %d5,-474(%a5)
	cmp.b #24,%d2
	jhi .L5731
	move.w -472(%a5),%d0
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a4
	add.l %d0,%a4
	lea (%a6,%a4.l),%a2
	move.w (%a2),%d5
	move.b 2(%a2),-459(%a5)
	move.b 3(%a2),-483(%a5)
	moveq #0,%d0
	move.b -483(%a5),%d0
	add.l %d0,%d0
	move.w .L5195(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5195:
	.word .L5200-.L5195
	.word .L5199-.L5195
	.word .L5198-.L5195
	.word .L5197-.L5195
	.word .L5196-.L5195
	.word .L5194-.L5195
.L5196:
	moveq #0,%d0
	not.b %d0
	and.l %d5,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -54(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	lsr.w #8,%d5
	move.b %d5,-486(%a5)
	move.b -30(%a5),%d6
	move.w -50(%a5),%d1
	move.w -48(%a5),%d0
	move.w %d1,%d3
	add.w #-2048,%d3
	lea (16,%sp),%sp
	cmp.w #-4097,%d3
	jhi .L5732
	not.w %d1
	moveq #15,%d5
	asr.w %d5,%d1
	add.w #-32768,%d1
	move.w %d1,-464(%a5)
.L5224:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5225
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
	move.w %d0,-482(%a5)
.L5226:
	move.b -29(%a5),%d5
.L5223:
	cmp.b #7,-486(%a5)
	jhi .L5212
	moveq #0,%d0
	move.b -486(%a5),%d0
	muls.w #74,%d0
	move.l -502(%a5),%a0
	lea 16(%a0,%d0.l),%a2
	lea (70,%a2),%a1
	move.l %a1,-454(%a5)
	move.b -486(%a5),%d3
	cmp.b 2245(%a0),%d3
	sne %d0
	neg.b %d0
	cmp.b #-1,%d6
	seq %d1
	neg.b %d1
	or.b %d1,%d0
	jeq .L5733
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5241
	move.w -464(%a5),60(%a2)
	move.w -482(%a5),62(%a2)
	move.w %d6,%d0
	lsl.w #8,%d0
	move.b %d5,%d0
	move.w %d0,70(%a2)
	move.w #2,(%a2)
	move.b #2,59(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d4
	and.b #1,%d4
	move.b %d4,%d3
	move.b %d5,-430(%a5)
	move.b %d6,-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
.L5216:
.L5213:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
.L5690:
	move.w %d7,%a4
	move.l -216(%a5),%d7
	move.l -212(%a5),%d6
	move.l -502(%a5),-486(%a5)
.L5180:
	tst.b %d4
	jne .L5693
	tst.b 107(%a6)
	jne .L5187
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jne .L5474
	jra .L5728
.L5197:
	and.l #65535,%d5
	move.l -502(%a5),%a2
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d5,%a1
	addq.l #1,%a1
	cmp.l %d0,%d5
	jcc .L5208
	move.b (%a0,%d5.l),-486(%a5)
	move.l %d5,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5208
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d5
	move.l %d5,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5208
	move.b (%a0,%d1.l),%d5
	pea -136(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d3,-464(%a5)
	move.w %d0,-482(%a5)
	addq.l #4,%sp
	jra .L5223
.L5198:
	move.l -502(%a5),%a2
	move.w 10(%a2),%d5
	moveq #0,%d6
	move.w %d5,%d6
	move.l %d6,-482(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5734
	move.l -502(%a5),%a4
	move.w 12(%a4),-466(%a5)
	cmp.w #-1,-466(%a5)
	jeq .L5220
	move.w -466(%a5),-(%sp)
	clr.w -(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5220
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5506
	move.b %d0,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-228(%a5)
	clr.l -224(%a5)
	move.l -228(%a5),%d4
	or.l -224(%a5),%d4
	jeq .L5706
.L5438:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5702
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5702
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5199:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	and.l #255,%d5
	move.l %d5,-(%sp)
	move.l %a4,-(%sp)
	move.l %d3,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	move.b -459(%a5),%d4
	btst #2,%d4
	jeq .L5735
	tst.b %d0
	jne .L5736
.L5217:
	move.b %d2,%d5
	subq.b #1,%d5
	move.b 107(%a6),%d2
	cmp.b %d5,%d2
	jls .L5701
	move.b %d5,107(%a6)
	move.l -502(%a5),%a4
	move.l 2252(%a4),%d2
	move.l 2256(%a4),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-308(%a5)
	clr.l -304(%a5)
	move.l -308(%a5),%d1
	or.l -304(%a5),%d1
	jne .L5395
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5200:
	tst.w %d5
	jne .L5737
	subq.b #1,%d2
	move.b %d2,107(%a6)
	move.l -502(%a5),%a4
	move.l 2252(%a4),%d5
	move.l 2256(%a4),%d6
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.l %d5,%d0
	and.l #65536,%d0
	move.l %d0,-412(%a5)
	clr.l -408(%a5)
	move.l -412(%a5),%d1
	or.l -408(%a5),%d1
	jeq .L5213
	move.l %d5,%d0
	move.l %d6,%d1
	move.w %d5,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5213
	move.l %d6,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5213
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
.L5774:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5194:
	move.b %d5,-486(%a5)
	move.w %d5,%d0
	and.w #255,%d0
	cmp.b #7,%d5
	jhi .L5212
	mulu.w #74,%d0
	move.l -502(%a5),%a0
	lea 16(%a0,%d0.l),%a2
	lea (70,%a2),%a1
	move.l %a1,-454(%a5)
	move.b 70(%a2),%d6
	cmp.b #-1,%d6
	jeq .L5738
	move.l -502(%a5),%a1
	cmp.b 2246(%a1),%d6
	jne .L5489
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5739
	move.b %d2,107(%a6)
	move.l -502(%a5),%a4
	move.l 2252(%a4),%d1
	move.l 2256(%a4),%d2
	move.l %d1,-514(%a5)
	move.l %d2,-510(%a5)
	and.l #65536,%d1
	move.l %d1,-380(%a5)
	clr.l -376(%a5)
	move.l -380(%a5),%d0
	or.l -376(%a5),%d0
	jne .L5492
	move.b %d5,2245(%a4)
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
.L5704:
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5745:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5736:
	move.l %d0,%d4
	lsr.l #8,%d4
	move.l %d4,-482(%a5)
	cmp.b #2,108(%a6)
	seq %d1
	neg.b %d1
	move.b %d0,-486(%a5)
	cmp.b #16,%d0
	jls .L5218
	move.b #16,-486(%a5)
.L5218:
	moveq #0,%d4
	lea (-156,%a5),%a2
	and.l #255,%d1
	move.l %d1,-466(%a5)
.L5219:
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a4,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	btst #0,-150(%a5)
	jeq .L5392
	move.b %d6,%d1
	add.b -479(%a5),%d1
	move.b %d1,%d0
	lsr.b #3,%d0
	and.l #255,%d0
	move.l -502(%a5),%a0
	add.l %d0,%a0
	and.l #7,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 2160(%a0),%d0
	jeq .L5392
.L5399:
	addq.b #1,%d6
	cmp.b -486(%a5),%d6
	jeq .L5400
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	jra .L5219
.L5392:
	move.w -154(%a5),%d0
	jne .L5740
.L5398:
	moveq #15,%d0
	cmp.l %d4,%d0
	jcs .L5402
	move.l -502(%a5),%a0
	add.l %d4,%a0
	move.b %d6,2196(%a0)
	addq.l #1,%d4
	jra .L5399
.L5740:
	move.l %d3,-124(%a5)
	move.l %a4,-120(%a5)
	and.l #65535,%d0
	move.l %d0,-116(%a5)
	pea -124(%a5)
	move.l -466(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	lea (12,%sp),%sp
	tst.l %d0
	jne .L5398
	jra .L5399
.L5734:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d2,%d0
	jcc .L5506
	move.b %d0,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-260(%a5)
	clr.l -256(%a5)
	move.l -260(%a5),%d4
	or.l -256(%a5),%d4
	jne .L5438
.L5706:
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
.L5747:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5490:
	move.b %d6,-449(%a5)
.L5247:
	move.l -514(%a5),%d1
	move.l -510(%a5),%d2
	move.w %d1,%d2
	clr.w %d1
	swap %d2
	swap %d1
	move.l %d1,%a0
	move.l %d2,%a1
	cmp.l 96(%a6),%a1
	jne .L5252
	move.l -510(%a5),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l -474(%a5),%d1
	jcs .L5252
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5252:
	tst.b %d0
	jne .L5250
	move.l -502(%a5),%a4
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
.L5254:
	tst.b %d4
	jeq .L5704
.L5255:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
.L5256:
	cmp.l %d3,%d2
	jeq .L5257
	tst.l (%a2)
	jeq .L5257
	cmp.b #2,12(%a2)
	jeq .L5741
.L5257:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5256
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5742
.L5260:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	move.l -502(%a5),%a2
	move.l 2192(%a2),%d1
	moveq #31,%d2
	and.l %d6,%d2
	moveq #1,%d0
	lsl.l %d2,%d0
	move.l %d1,%d2
	and.l %d0,%d2
	addq.l #8,%sp
	jne .L5495
	move.b %d6,%d2
	move.l -502(%a5),%a4
	move.b %d2,2247(%a4)
	or.l %d0,%d1
	move.l %d1,2192(%a4)
	move.b %d6,2246(%a4)
	clr.w 2232(%a4)
	move.l #512,%d0
	or.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a4),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a4)
	lea (24,%sp),%sp
	lea (896,%a4),%a0
	move.l -220(%a5),%a1
.L5262:
	tst.l (%a0)
	jeq .L5743
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5262
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5263
	move.b #2,2342(%a2)
.L5263:
	moveq #0,%d0
.L5265:
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #7,904(%a4)
.L5702:
	move.b 107(%a6),%d2
.L5701:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5733:
	move.l -502(%a5),%a0
	cmp.b 2246(%a0),%d6
	jne .L5488
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5696
	move.b %d2,107(%a6)
	move.l -502(%a5),%a4
	move.l 2252(%a4),%d1
	move.l 2256(%a4),%d2
	move.l %d1,-514(%a5)
	move.l %d2,-510(%a5)
	and.l #65536,%d1
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d0
	or.l -384(%a5),%d0
	jeq .L5696
	clr.b %d4
	move.b %d6,-449(%a5)
	move.b %d5,-443(%a5)
	move.b %d6,-444(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d0
	jra .L5247
.L5741:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5257
.L5742:
	move.l -478(%a5),%a4
	move.b #3,908(%a4)
	jra .L5260
.L5488:
	move.b %d6,-444(%a5)
	moveq #1,%d4
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5236
.L5237:
	move.b -459(%a5),%d3
	btst #2,%d3
	jne .L5239
	move.l -478(%a5),%a0
	add.l %a4,%a0
	or.b #4,802(%a0)
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5239
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -84(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -78(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d4
	and.b #1,%d4
	move.b %d4,%d3
	lea (28,%sp),%sp
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5236:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5237
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.w #8,904(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d4
	and.b #1,%d4
	move.b %d4,%d3
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5239:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5242
	tst.b %d4
	jne .L5744
	move.l -502(%a5),%a2
	move.b -486(%a5),2245(%a2)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
.L5750:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
	jra .L5256
.L5241:
	move.b %d2,107(%a6)
	move.l -502(%a5),%a4
	move.l 2252(%a4),%d1
	move.l 2256(%a4),%d2
	move.l %d1,-514(%a5)
	move.l %d2,-510(%a5)
	and.l #65536,%d1
	move.l %d1,-404(%a5)
	clr.l -400(%a5)
	move.l -404(%a5),%d1
	or.l -400(%a5),%d1
	jne .L5490
	move.b %d6,70(%a2)
	move.w -464(%a5),60(%a2)
	move.w -482(%a5),62(%a2)
	move.b %d5,71(%a2)
	move.w #2,(%a2)
	move.b #2,59(%a2)
	move.b %d5,-430(%a5)
	move.b %d6,-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5732:
	lsl.w #4,%d1
	move.w %d1,-464(%a5)
	jra .L5224
.L5225:
	lsl.w #4,%d0
	move.w %d0,-482(%a5)
	move.b -29(%a5),%d5
	jra .L5223
.L5737:
	move.l -502(%a5),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-482(%a5)
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,-506(%a5)
	move.l %a4,-148(%a5)
	move.l -482(%a5),-144(%a5)
	cmp.l -482(%a5),%d0
	jcc .L5208
	move.l -506(%a5),%d0
	move.b (%a4,%d0.l),-462(%a5)
	cmp.b #31,-462(%a5)
	jls .L5267
	subq.b #1,%d2
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d4
	move.l 2256(%a2),%d5
	move.l %d4,%d0
	and.l #65536,%d0
	move.l %d0,-364(%a5)
	clr.l -360(%a5)
	move.l -364(%a5),%d1
	or.l -360(%a5),%d1
	jeq .L5701
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5701
	move.l %d5,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5701
.L5396:
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5712:
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5495:
	st %d2
	move.l -502(%a5),%a4
	move.b %d2,2247(%a4)
	or.l %d0,%d1
	move.l %d1,2192(%a4)
	move.b %d6,2246(%a4)
	clr.w 2232(%a4)
	move.l #512,%d0
	or.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a4),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a4)
	lea (24,%sp),%sp
	lea (896,%a4),%a0
	move.l -220(%a5),%a1
	jra .L5262
.L5220:
	move.l -502(%a5),%a2
	move.b 14(%a2),%d6
	move.w %d5,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5404
	move.b 2245(%a2),-462(%a5)
	cmp.b #7,-462(%a5)
	jhi .L5405
	move.w %d5,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5406
	clr.w -432(%a5)
	clr.w -438(%a5)
.L5407:
	moveq #0,%d0
	move.b -462(%a5),%d0
	move.l %d0,-454(%a5)
	move.w -452(%a5),%d0
	muls.w #74,%d0
	move.l -502(%a5),%a4
	lea 16(%a4,%d0.l),%a2
	move.w (%a4),%d0
	btst #0,%d0
	jeq .L5409
	move.w 60(%a2),%d0
	move.b 15(%a4),%d1
	move.w %d1,%a0
	cmp.w 2(%a4),%d0
	jne .L5410
	move.w 62(%a2),%d1
	cmp.w 4(%a4),%d1
	jeq .L5746
.L5410:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5415
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5213
	move.b %d0,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-244(%a5)
	clr.l -240(%a5)
	move.l -244(%a5),%d4
	or.l -240(%a5),%d4
	jne .L5438
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
	jra .L5747
.L5746:
	move.w -432(%a5),%d3
	cmp.w 6(%a4),%d3
	jne .L5413
	move.w -438(%a5),%d4
	cmp.w 8(%a4),%d4
	jne .L5413
.L5411:
	move.w #512,%d4
	cmp.w %a1,%d4
	jeq .L5748
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5437
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-268(%a5)
	clr.l -264(%a5)
	move.l -268(%a5),%d1
	or.l -264(%a5),%d1
	jne .L5432
.L5437:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jne .L5440
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.w #255,%d5
	jhi .L5453
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5453
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d5,%d0
	jhi .L5453
	move.b %d5,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5453
	cmp.w #63,%d5
	jhi .L5448
	move.l -494(%a5),%a4
	move.l -482(%a5),%d0
	btst #0,(%a4,%d0.l)
	jeq .L5749
.L5453:
	cmp.b #-1,%d6
	jeq .L5687
.L5699:
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
.L5452:
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5700:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
.L5467:
	btst #0,%d1
	jne .L5508
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5702
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5208
	cmp.l %d0,%d2
	jls .L5208
	move.b (%a2,%d0.l),%d0
	jeq .L5704
	move.b (%a2,%d3.l),%d1
	moveq #0,%d4
	move.b %d1,%d4
	move.l %d4,%a0
	jmi .L5471
	add.l -490(%a5),%a0
	clr.w %d1
	move.b (%a0),%d1
	and.w #255,%d0
	and.l #0xFFFF,%d1
	divu.w %d0,%d1
	move.l %d1,%d0
	swap %d0
	move.b %d0,%d5
	addq.b #1,%d5
	move.b %d5,(%a0)
	and.l #255,%d0
	add.l %d0,%d0
	move.l %d3,%a1
	lea 2(%a1,%d0.l),%a0
	cmp.l %a0,%d2
	jls .L5337
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5337
	clr.w %d0
	move.b (%a2,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a2,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5455:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5703:
	move.l %d0,-(%sp)
.L5710:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
.L5779:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5696:
	move.b %d6,70(%a2)
	move.w -464(%a5),60(%a2)
	move.w -482(%a5),62(%a2)
	move.b %d5,71(%a2)
	move.w #2,(%a2)
	move.b #2,59(%a2)
	move.b %d5,-430(%a5)
	move.b %d6,-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.b %d6,-444(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5735:
	move.b -459(%a5),%d2
	or.b #4,%d2
	move.b %d2,2(%a2)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5710
.L5489:
	move.b -443(%a5),%d5
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5237
	jra .L5236
.L5738:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5246
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5506:
	clr.b %d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5739:
	move.l -502(%a5),%a4
	move.b %d5,2245(%a4)
	move.b 107(%a6),%d2
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5267:
	move.l -506(%a5),%d6
	addq.l #1,%d6
	move.l 96(%a6),-466(%a5)
	move.b 108(%a6),-438(%a5)
	cmp.b #2,-438(%a5)
	seq %d0
	neg.b %d0
	move.b %d0,-454(%a5)
	moveq #0,%d0
	move.b -462(%a5),%d0
	add.l %d0,%d0
	move.w .L5272(%pc,%d0.l),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5272:
	.word .L5270-.L5272
	.word .L5299-.L5272
	.word .L5298-.L5272
	.word .L5298-.L5272
	.word .L5297-.L5272
	.word .L5296-.L5272
	.word .L5295-.L5272
	.word .L5294-.L5272
	.word .L5293-.L5272
	.word .L5292-.L5272
	.word .L5291-.L5272
	.word .L5290-.L5272
	.word .L5290-.L5272
	.word .L5289-.L5272
	.word .L5288-.L5272
	.word .L5287-.L5272
	.word .L5286-.L5272
	.word .L5285-.L5272
	.word .L5285-.L5272
	.word .L5284-.L5272
	.word .L5283-.L5272
	.word .L5282-.L5272
	.word .L5281-.L5272
	.word .L5280-.L5272
	.word .L5279-.L5272
	.word .L5278-.L5272
	.word .L5277-.L5272
	.word .L5276-.L5272
	.word .L5275-.L5272
	.word .L5274-.L5272
	.word .L5273-.L5272
	.word .L5271-.L5272
.L5242:
	move.b %d2,107(%a6)
	move.l -502(%a5),%a4
	move.l 2252(%a4),%d1
	move.l 2256(%a4),%d2
	move.l %d1,-514(%a5)
	move.l %d2,-510(%a5)
	and.l #65536,%d1
	move.l %d1,-372(%a5)
	clr.l -368(%a5)
	move.l -372(%a5),%d0
	or.l -368(%a5),%d0
	jne .L5493
	tst.b %d4
	jne .L5494
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	jra .L5750
.L5743:
	move.l %d0,(%a0)
	clr.l 4(%a0)
	clr.w 8(%a0)
	move.w #-255,10(%a0)
	move.b #2,12(%a0)
	swap %d1
	clr.w %d1
	or.w #256,%d1
	move.l %d1,-96(%a0)
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #7,904(%a4)
	jra .L5702
.L5730:
	move.l -458(%a5),%d4
	move.l %a6,%a4
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5189
	move.b #1,2342(%a2)
.L5189:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5177
	tst.b 107(%a4)
	jne .L5177
	move.l -478(%a5),%a0
	cmp.b #2,908(%a0)
	jeq .L5473
	clr.l 96(%a4)
.L5751:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5473:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5751
.L5400:
	tst.l %d4
	jeq .L5217
	move.l -502(%a5),%a2
	move.b %d4,2249(%a2)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #6,904(%a4)
.L5708:
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5691:
	move.l -502(%a5),%a2
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5246:
	move.b %d2,107(%a6)
	move.l -502(%a5),%a4
	move.l 2252(%a4),%d2
	move.l 2256(%a4),%d3
	move.l %d2,-514(%a5)
	move.l %d3,-510(%a5)
	and.l #65536,%d2
	move.l %d2,-396(%a5)
	clr.l -392(%a5)
	move.l -396(%a5),%d0
	or.l -392(%a5),%d0
	jeq .L5248
	move.b -430(%a5),%d5
	move.w -440(%a5),-482(%a5)
	move.w -442(%a5),-464(%a5)
	clr.b %d0
	jra .L5247
.L5409:
	move.l -482(%a5),-(%sp)
	move.l -454(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5416
	move.l -478(%a5),%a4
	move.l 896(%a4),-(%sp)
	moveq #1,%d1
	and.l %d0,%d1
	move.l %d1,-(%sp)
	moveq #0,%d0
	move.b -182(%a5),%d0
	move.l %d0,-(%sp)
	move.w -184(%a5),%d0
	move.l %d0,-(%sp)
	move.w -186(%a5),%d0
	move.l %d0,-(%sp)
	move.l -454(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	lea (-168,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	btst #0,-167(%a5)
	jeq .L5752
	move.l -166(%a5),%a0
	move.w (%a2),%d0
	cmp.w #2,%d0
	jeq .L5504
	btst #0,13(%a2)
	jne .L5753
	btst #0,7(%a2)
	jeq .L5436
	move.w 8(%a2),%d0
	move.w 10(%a2),%d1
.L5435:
	moveq #0,%d2
	move.w -432(%a5),%d2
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
	or.w -438(%a5),%d4
	move.l %d4,-204(%a5)
	move.w -418(%a5),%d0
.L5433:
	move.l -502(%a5),%a2
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -478(%a5),%a4
	move.l %a0,900(%a4)
	move.b -462(%a5),904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5759:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5395:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5509
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcc .L5396
.L5509:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5494:
	move.b -444(%a5),-449(%a5)
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
.L5250:
	move.l -454(%a5),%a4
	move.b -449(%a5),(%a4)
	move.w -464(%a5),60(%a2)
	move.w -482(%a5),62(%a2)
	move.b %d5,71(%a2)
	move.w #2,(%a2)
	move.b #2,59(%a2)
	move.b %d5,-430(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	tst.b %d4
	jne .L5255
	jra .L5704
.L5404:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5439
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-236(%a5)
	clr.l -232(%a5)
	move.l -236(%a5),%d1
	or.l -232(%a5),%d1
	jeq .L5439
.L5432:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5437
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5437
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
	jra .L5437
.L5748:
	cmp.b -462(%a5),%d5
	jeq .L5423
	move.w %d5,%d3
	and.w #255,%d3
	cmp.b #7,%d5
	jhi .L5424
	mulu.w #74,%d3
	move.l -502(%a5),%a4
	move.w 78(%a4,%d3.l),%a0
	move.w 76(%a4,%d3.l),%a1
	cmp.w %a1,%d0
	jne .L5425
	cmp.w %a0,%d1
	jne .L5425
	move.b 71(%a2),-483(%a5)
.L5430:
	move.b -483(%a5),71(%a2)
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5439
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-300(%a5)
	clr.l -296(%a5)
	move.l -300(%a5),%d1
	or.l -296(%a5),%d1
	jne .L5432
.L5439:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jeq .L5754
.L5440:
	cmp.b #-1,%d6
	jeq .L5755
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	moveq #0,%d3
	move.b %d6,%d3
	move.l %d3,-474(%a5)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
.L5462:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5468
.L5508:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5703
.L5468:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l -482(%a5),(%sp)
	move.l -474(%a5),-(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	jra .L5700
.L5754:
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.b #-1,%d6
	jne .L5699
.L5687:
	cmp.b #-1,%d4
	jeq .L5756
	move.b %d4,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	jra .L5452
.L5493:
	move.b -444(%a5),-449(%a5)
	move.b %d4,%d0
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d4
	jra .L5247
.L5744:
	move.l -454(%a5),%a4
	move.b -444(%a5),(%a4)
	move.w -464(%a5),60(%a2)
	move.w -482(%a5),62(%a2)
	move.b %d5,71(%a2)
	move.w #2,(%a2)
	move.b #2,59(%a2)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	jra .L5750
.L5492:
	move.b -443(%a5),%d5
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	clr.b %d0
	jra .L5247
.L5406:
	move.w %d5,%d0
	and.w #255,%d0
	move.w %d5,%d1
	and.w #248,%d1
	jne .L5408
	mulu.w #74,%d0
	move.l -502(%a5),%a2
	move.w 76(%a2,%d0.l),-432(%a5)
	move.w 78(%a2,%d0.l),-438(%a5)
	jra .L5407
.L5413:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5411
.L5415:
	move.w (%a2),%d3
	move.l 20(%a2),-486(%a5)
	move.l 46(%a2),-506(%a5)
	move.w 54(%a2),%a1
	move.w 56(%a2),%d4
	move.b 59(%a2),%d1
	move.w %a0,%d0
	addq.b #1,%d0
	move.l -502(%a5),%a4
	move.b %d0,15(%a4)
	cmp.w #2,%d3
	jeq .L5757
	move.l -478(%a5),%a2
	move.l -486(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #3,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5416:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5437
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-276(%a5)
	clr.l -272(%a5)
	move.l -276(%a5),%d1
	or.l -272(%a5),%d1
	jeq .L5437
	jra .L5432
.L5248:
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5755:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5758
	move.b 1(%a2),%d6
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	tst.b %d6
	jne .L5688
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	clr.b %d6
	clr.l -474(%a5)
.L5762:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5508
	jra .L5468
.L5752:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5437
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-284(%a5)
	clr.l -280(%a5)
	move.l -284(%a5),%d1
	or.l -280(%a5),%d1
	jeq .L5437
	jra .L5432
.L5757:
	cmp.b #2,%d1
	jeq .L5409
	cmp.w %a1,%d4
	jls .L5409
	move.l -478(%a5),%a2
	move.l -506(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5753:
	move.w 14(%a2),%d0
	move.w 16(%a2),%d1
	moveq #0,%d2
	move.w -432(%a5),%d2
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
	or.w -438(%a5),%d4
	move.l %d4,-204(%a5)
	move.w -418(%a5),%d0
	jra .L5433
.L5504:
	clr.w %d0
	move.l -502(%a5),%a2
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -478(%a5),%a4
	move.l %a0,900(%a4)
	move.b -462(%a5),904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5759
.L5749:
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5453
	cmp.b #1,%d6
	jeq .L5450
	cmp.b #-1,%d6
	jne .L5699
	cmp.b #-1,%d4
	jeq .L5456
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jeq .L5456
	move.b %d4,%d6
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5700
.L5436:
	btst #0,%d0
	jeq .L5504
	move.w 2(%a2),%d0
	move.w 4(%a2),%d1
	moveq #0,%d2
	move.w -432(%a5),%d2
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
	or.w -438(%a5),%d4
	move.l %d4,-204(%a5)
	move.w -418(%a5),%d0
	jra .L5433
.L5450:
	move.l #65535,-(%sp)
	pea 1.w
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5452
.L5456:
	move.l -502(%a5),%a2
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d5,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5703
.L5271:
	clr.b 107(%a6)
	move.l -502(%a5),%d0
	add.l #1776,%d0
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5326:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5326
	move.l -502(%a5),%a2
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5378:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -494(%a5),%a0
	jne .L5378
	move.l -502(%a5),%a4
	move.w 2238(%a4),2240(%a4)
	move.b #1,2244(%a4)
	clr.w 2252(%a4)
	pea 1792.w
	move.l %a4,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5423:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5439
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-252(%a5)
	clr.l -248(%a5)
	move.l -252(%a5),%d1
	or.l -248(%a5),%d1
	jne .L5432
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jne .L5440
	jra .L5754
.L5425:
	move.w %a1,%d3
	ext.l %d3
	move.w %d0,%a1
	move.l %d3,%d0
	sub.l %a1,%d0
	move.w %a0,%d4
	ext.l %d4
	move.w %d1,%a0
	move.l %d4,%d1
	sub.l %a0,%d1
	move.l %d0,%a4
	tst.l %d0
	jlt .L5760
.L5427:
	tst.l %d1
	jlt .L5761
	move.l %d1,%a0
.L5428:
	cmp.l %d0,%a0
	jls .L5429
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-483(%a5)
	jra .L5430
.L5760:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5427
.L5761:
	sub.l %d4,%a0
	jra .L5428
.L5429:
	cmp.w #0,%a4
	jlt .L5430
	move.b #3,-483(%a5)
	jra .L5430
.L5688:
	and.l #255,%d6
	moveq #0,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
.L5459:
	move.l %d3,-474(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5460
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5463
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l -482(%a5),(%sp)
	move.l %d3,-(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5463
.L5460:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5459
	moveq #0,%d3
.L5464:
.L5465:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5466
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5464
	clr.b %d6
	clr.l -474(%a5)
	jra .L5762
.L5463:
	move.b %d3,%d6
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea (-200,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	addq.l #8,%sp
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5508
	jra .L5468
.L5466:
	move.b %d3,%d6
	move.l %d3,-474(%a5)
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5508
	jra .L5468
.L5756:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5700
.L5273:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	lea (%a6,%a0.l),%a1
	move.l -474(%a5),%d0
.L5325:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5375
	tst.b -1(%a1)
	jeq .L5376
.L5375:
	subq.l #4,%a1
	cmp.l %a6,%a1
	jeq .L5499
	subq.l #1,%d0
	jra .L5325
.L5376:
	move.l %d0,-474(%a5)
	cmp.b %d2,%d0
	jcs .L5500
	move.b 107(%a6),%d2
.L5763:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5499:
	move.b -483(%a5),%d2
	moveq #0,%d1
.L5377:
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d3
	move.l 2256(%a2),%d4
	move.l %d3,-474(%a5)
	move.l %d4,-470(%a5)
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.l -474(%a5),%d0
	and.l #65536,%d0
	move.l %d0,-348(%a5)
	clr.l -344(%a5)
	move.l -348(%a5),%d5
	or.l -344(%a5),%d5
	jeq .L5213
	move.l -470(%a5),%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l %d6,%d1
	jhi .L5213
	move.l -474(%a5),%d0
	move.l -470(%a5),%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5213
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5763
.L5500:
	move.b %d0,%d2
	jra .L5377
.L5274:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.b %d2
	jne .L5371
	move.l -502(%a5),%a4
	clr.w 2240(%a4)
	move.l -466(%a5),2228(%a4)
	tst.w %d0
	jeq .L5698
	move.l -502(%a5),%a4
	tst.w 2238(%a4)
	jne .L5374
	move.w #16384,2238(%a4)
.L5374:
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
.L5372:
	move.l -502(%a5),%a2
	move.w %d0,(%a2,%d1.l)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #5,904(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5765:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5275:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	lea f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,%a4
	jsr (%a4)
	move.w %d0,%d2
	move.l %d3,-(%sp)
	jsr (%a4)
	move.w -138(%a5),(%a2)
	addq.l #8,%sp
	cmp.w #-32768,%d2
	jeq .L5764
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5368
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-416(%a5)
.L5369:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5370
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-414(%a5)
	move.w -418(%a5),%d0
.L5322:
	swap %d0
	clr.w %d0
	move.w -416(%a5),%d0
	move.l -502(%a5),%a2
	move.l %d0,2232(%a2)
	move.w -414(%a5),2236(%a2)
	move.l -466(%a5),2224(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5766:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5276:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d1
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	cmp.b 2251(%a4),%d1
	jeq .L5712
	move.l -502(%a5),%a2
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
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
.L5775:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5371:
	move.l -502(%a5),%a2
	move.w #16384,2240(%a2)
	move.l -466(%a5),2228(%a2)
	tst.w %d0
	jne .L5374
	move.w #16384,%d0
.L5698:
	move.l #2238,%d1
	move.l -502(%a5),%a2
	move.w %d0,(%a2,%d1.l)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #5,904(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5765
.L5368:
	lsl.w #4,%d2
	move.w %d2,-416(%a5)
	jra .L5369
.L5764:
	clr.w %d0
	swap %d0
	clr.w %d0
	move.w -416(%a5),%d0
	move.l -502(%a5),%a2
	move.l %d0,2232(%a2)
	move.w -414(%a5),2236(%a2)
	move.l -466(%a5),2224(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5766
.L5370:
	lsl.w #4,%d0
	move.w %d0,-414(%a5)
	move.w -418(%a5),%d0
	swap %d0
	clr.w %d0
	move.w -416(%a5),%d0
	move.l -502(%a5),%a2
	move.l %d0,2232(%a2)
	move.w -414(%a5),2236(%a2)
	move.l -466(%a5),2224(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5766
.L5277:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	tst.w 2252(%a4)
	jne .L5712
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5278:
	addq.w #1,%d5
	move.w %d5,(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
.L5769:
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5279:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5767
.L5364:
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	moveq #0,%d0
	move.b %d2,%d0
	swap %d0
	clr.w %d0
	moveq #1,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (28,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5280:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5767:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5364
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.w #8,904(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5281:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d3
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
.L5360:
	cmp.l -458(%a5),%d2
	jeq .L5361
	tst.l (%a2)
	jeq .L5361
	cmp.b 10(%a2),%d3
	jeq .L5768
.L5361:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5360
	cmp.b 106(%a6),%d3
	jne .L5702
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5769
.L5768:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5361
.L5282:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%d1
	add.l #1776,%d1
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5358:
	tst.l (%a0)
	jeq .L5359
	cmp.b 10(%a0),%d2
	jeq .L5702
.L5359:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5358
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -502(%a5),%a4
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	pea 3.w
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (16,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5283:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5770
.L5314:
	move.w -138(%a5),(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	swap %d2
	clr.w %d2
	or.w #512,%d2
	move.l %d2,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (20,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5284:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.w %d0
	jne .L5313
	moveq #1,%d0
.L5313:
	and.l #65535,%d0
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #1,904(%a4)
	move.b 107(%a6),%d2
	jra .L5701
.L5770:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5314
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #8,904(%a4)
	move.b 107(%a6),%d2
	jra .L5701
.L5285:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5356
	cmp.b #18,-462(%a5)
	seq %d1
	neg.b %d1
	move.l -494(%a5),%a2
	move.b %d1,(%a2,%d2.l)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5286:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5208
	cmp.l -482(%a5),%d0
	jcc .L5208
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5355
	move.l -502(%a5),%a0
	add.l %d0,%a0
	move.b %d2,1680(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5293:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	moveq #0,%d0
	move.b -454(%a5),%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	move.w -138(%a5),(%a2)
	lea (12,%sp),%sp
	cmp.b #63,%d2
	jhi .L5350
	and.l #255,%d2
	add.l %d2,%d2
	add.l %d2,%d2
	move.l -502(%a5),%a0
	add.l %d2,%a0
	move.l %d0,1776(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5289:
	addq.w #8,%d5
	move.w %d5,(%a2)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5710
.L5297:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5208
	cmp.l -482(%a5),%d0
	jcc .L5208
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d1
	jhi .L5334
	moveq #0,%d0
	move.b %d1,%d0
	muls.w #74,%d0
	move.l -502(%a5),%a2
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5771
	move.b %d2,44(%a0)
	move.b 107(%a6),%d2
	jra .L5701
.L5298:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%a0
	jcc .L5208
	move.b (%a4,%a0.l),%d3
	cmp.b #2,-462(%a5)
	jeq .L5772
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.l -140(%a5),%d4
	move.w -434(%a5),-180(%a5)
	move.w -428(%a5),-178(%a5)
	move.b -429(%a5),-176(%a5)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	pea -180(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	move.w -180(%a5),-434(%a5)
	move.w -178(%a5),-428(%a5)
	move.b -176(%a5),-429(%a5)
	move.w %d4,(%a2)
	move.b -175(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #2,%d0
	jeq .L5333
.L5332:
	cmp.b #7,%d2
	jhi .L5379
	moveq #0,%d1
	move.b %d2,%d1
	move.w %d1,%d4
	muls.w #74,%d4
	move.l -502(%a5),%a4
	cmp.b #-1,86(%a4,%d4.l)
	jeq .L5333
	move.l -466(%a5),-(%sp)
	moveq #1,%d4
	and.l %d0,%d4
	move.l %d4,-(%sp)
	moveq #0,%d0
	move.b -429(%a5),%d0
	move.l %d0,-(%sp)
	move.w -428(%a5),-(%sp)
	clr.w -(%sp)
	move.w -434(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l -502(%a5),-(%sp)
	lea (-174,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	move.w -174(%a5),%d0
	and.w #1,%d0
	and.l %d0,%d3
	lea (28,%sp),%sp
	btst #0,%d3
	jeq .L5702
	move.l -478(%a5),%a4
	move.l -172(%a5),900(%a4)
	move.b %d2,904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	jra .L5701
.L5771:
	move.b %d2,71(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5299:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d4
	moveq #0,%d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-438(%a5)
	jeq .L5329
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5773
.L5329:
	move.w -138(%a5),(%a2)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (16,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5270:
	subq.b #1,%d2
	move.b %d2,107(%a6)
	move.l -502(%a5),%a2
	move.l 2252(%a2),%d0
	move.l 2256(%a2),%d1
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.l %d0,%d5
	and.l #65536,%d5
	move.l %d5,-356(%a5)
	clr.l -352(%a5)
	move.l -356(%a5),%d6
	or.l -352(%a5),%d6
	jeq .L5213
	move.l %d1,%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l -474(%a5),%d6
	jcs .L5213
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5213
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5774
.L5773:
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5329
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.b %d2,904(%a2)
	move.b #9,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5333:
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5708
	move.l -502(%a5),%a4
	move.b #3,2342(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5772:
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d4,-434(%a5)
	move.w %d0,-428(%a5)
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	st -429(%a5)
	moveq #1,%d0
	jra .L5332
.L5295:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jne .L5704
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5708
	moveq #0,%d1
	move.b %d0,%d1
	move.l -498(%a5),%a4
	move.b %d2,(%a4,%d1.l)
	addq.b #1,%d0
	move.l -502(%a5),%a2
	move.b %d0,2248(%a2)
	move.l #1280,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5775
.L5296:
	move.l -506(%a5),%d1
	addq.l #2,%d1
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d4
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%d1
	jcc .L5208
	move.b (%a4,%d1.l),%d3
	cmp.l -482(%a5),%d0
	jcc .L5208
	move.b (%a4,%d0.l),%d6
	addq.w #4,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	move.l 2212(%a2),%d2
	move.l %d2,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a2)
	moveq #0,%d5
	move.b %d4,%d5
	move.l %d5,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -70(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	moveq #0,%d0
	move.w -60(%a5),%d0
	moveq #0,%d1
	move.b %d3,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	lea (16,%sp),%sp
	cmp.l -482(%a5),%d0
	jcc .L5337
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l -482(%a5),%d1
	jcc .L5337
	move.b (%a4,%d0.l),%d0
	move.b (%a4,%d1.l),%d1
	cmp.b #7,%d4
	jhi .L5339
	lsl.w #8,%d0
	and.w #255,%d1
	or.w %d1,%d0
	muls.w #74,%d5
	move.l -502(%a5),%a2
	move.w #2,16(%a2,%d5.l)
	clr.w 80(%a2,%d5.l)
	tst.b %d3
	jeq .L5776
	move.l %d2,62(%a2,%d5.l)
	move.l -466(%a5),66(%a2,%d5.l)
	clr.w 70(%a2,%d5.l)
	move.w %d0,72(%a2,%d5.l)
	move.b %d3,74(%a2,%d5.l)
	move.b %d6,%d0
	lsr.b #1,%d0
	and.b #1,%d0
	move.b %d0,75(%a2,%d5.l)
	btst #0,%d6
	jeq .L5704
	move.l -478(%a5),%a2
	move.l %d2,900(%a2)
	move.b %d4,904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5294:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5777
	tst.b %d0
	jeq .L5704
	and.l #255,%d0
	move.l -498(%a5),%d3
	add.l %d0,%d3
	move.l -498(%a5),%a0
	moveq #0,%d1
.L5346:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5778
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L5346
	move.b 107(%a6),%d2
	jra .L5701
.L5287:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	and.l #255,%d0
	swap %d0
	clr.w %d0
	moveq #5,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5779
.L5776:
	move.l %d2,62(%a2,%d5.l)
	move.l -466(%a5),66(%a2,%d5.l)
	clr.w 70(%a2,%d5.l)
	move.w %d0,72(%a2,%d5.l)
	move.w #2,74(%a2,%d5.l)
	move.b 107(%a6),%d2
	jra .L5701
.L5291:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %d3,-(%sp)
	moveq #0,%d0
	move.b -454(%a5),%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	lea (16,%sp),%sp
	tst.l %d0
	jne .L5780
	move.w -138(%a5),(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5745
.L5292:
	move.l %d6,-140(%a5)
	move.l %a5,%d2
	add.l #-148,%d2
	move.l %d2,-(%sp)
	lea f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,%a4
	jsr (%a4)
	move.w %d0,%d3
	move.l %d2,-(%sp)
	jsr (%a4)
	move.w %d0,%d4
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.b -454(%a5),%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	move.w -138(%a5),(%a2)
	lea (20,%sp),%sp
	tst.l %d0
	jne .L5307
	move.w %d4,%d3
.L5307:
	swap %d3
	clr.w %d3
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5779
.L5288:
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d0
	jhi .L5354
	and.l #255,%d0
	muls.w #74,%d0
	move.l -502(%a5),%a2
	st 86(%a2,%d0.l)
	move.w #2,16(%a2,%d0.l)
	move.b #2,75(%a2,%d0.l)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5290:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5208
	move.b (%a4,%d6.l),%d2
	moveq #0,%d3
	move.b %d2,%d3
	move.l -506(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-474(%a5)
	cmp.l -482(%a5),%a0
	jcc .L5208
	move.b (%a4,%a0.l),%d4
	moveq #0,%d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -472(%a5),%d0
	move.w %d0,(%a2)
	tst.b %d2
	jlt .L5351
	move.l -490(%a5),%a2
	add.l %d3,%a2
	move.b (%a2),%d5
	cmp.b #11,-462(%a5)
	jeq .L5781
	subq.b #1,%d5
	move.b %d5,-466(%a5)
	move.l -502(%a5),%a0
	move.l 2216(%a0),%d2
	move.l 2220(%a0),%d3
	move.l #-1640531527,%d1
	add.l #2135587861,%d3
	addx.l %d1,%d2
	move.l %d2,%d5
	lsl.l #2,%d5
	move.l %d3,%d0
	moveq #30,%d1
	lsr.l %d1,%d0
	add.l %d5,%d0
	move.l %d2,%d1
	moveq #30,%d5
	lsr.l %d5,%d1
	eor.l %d2,%d1
	move.l %d1,-340(%a5)
	eor.l %d3,%d0
	move.l %d0,-336(%a5)
	move.l #484763065,-(%sp)
	move.l #-1084733587,-(%sp)
	move.l -336(%a5),-(%sp)
	move.l -340(%a5),-(%sp)
	jsr __muldi3
	lea (16,%sp),%sp
	move.l %d0,%d6
	lsl.l #5,%d6
	move.l %d6,%a1
	move.l %d1,%d5
	moveq #27,%d6
	lsr.l %d6,%d5
	lea (%a1,%d5.l),%a0
	move.l %d0,%d5
	lsr.l %d6,%d5
	eor.l %d0,%d5
	move.l %d5,-332(%a5)
	move.l %a0,%d6
	eor.l %d1,%d6
	move.l %d6,-328(%a5)
	move.l #321982955,-(%sp)
	move.l #-1798288965,-(%sp)
	move.l -328(%a5),-(%sp)
	move.l -332(%a5),-(%sp)
	jsr __muldi3
	lea (16,%sp),%sp
	move.l %d0,%d5
	add.l %d5,%d5
	move.l %d1,%d6
	add.l %d6,%d6
	subx.l %d6,%d6
	neg.l %d6
	move.l %d6,%a0
	lea (%a0,%d5.l),%a0
	move.l %d0,%d5
	add.l %d5,%d5
	subx.l %d5,%d5
	neg.l %d5
	eor.l %d0,%d5
	move.l %d5,-426(%a5)
	move.l %a0,%d6
	eor.l %d1,%d6
	move.l %d6,-422(%a5)
	cmp.b -466(%a5),%d4
	jls .L5386
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5387
	moveq #1,%d0
.L5387:
	and.l #255,%d0
	move.l %d0,-320(%a5)
	clr.l -324(%a5)
	move.l -320(%a5),-(%sp)
	move.l -324(%a5),-(%sp)
	move.l -422(%a5),-(%sp)
	move.l -426(%a5),-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.b %d1,%d0
	cmp.b #1,%d4
	jeq .L5389
	cmp.b -466(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-483(%a5)
.L5389:
	move.l -502(%a5),%a0
	move.l %d2,2216(%a0)
	move.l %d3,2220(%a0)
	add.b -483(%a5),%d0
.L5385:
	move.b %d0,%d1
	addq.b #1,%d1
	move.b %d1,(%a2)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -474(%a5),%d0
	cmp.l -482(%a5),%d0
	jcc .L5337
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -482(%a5),%a0
	jcc .L5337
	moveq #0,%d1
	move.b (%a4,%d0.l),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b (%a4,%a0.l),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5779
.L5778:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5782
	move.l %a0,-(%sp)
	move.l -498(%a5),%a2
	pea (%a2,%d1.l)
	pea (%a2,%a1.l)
	jsr memmove
	move.l -502(%a5),%a4
	subq.b #1,2248(%a4)
	move.l #1536,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (20,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5179
	jra .L5690
.L5780:
	swap %d2
	clr.w %d2
	move.l %d2,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5779
.L5386:
	tst.b %d4
	jne .L5390
	moveq #1,%d4
.L5390:
	and.l #255,%d4
	move.l %d4,-312(%a5)
	clr.l -316(%a5)
	move.l -312(%a5),-(%sp)
	move.l -316(%a5),-(%sp)
	move.l -422(%a5),-(%sp)
	move.l -426(%a5),-(%sp)
	jsr __umoddi3
	lea (16,%sp),%sp
	move.b %d1,%d0
	move.l -502(%a5),%a0
	move.l %d2,2216(%a0)
	move.l %d3,2220(%a0)
	add.b -483(%a5),%d0
	jra .L5385
.L5781:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5385
	move.b %d5,%d0
	jra .L5385
.L5351:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5424:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_47
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5356:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_59
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5782:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_54
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L5339:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_52
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5350:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_55
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5354:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_57
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5212:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_43
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5758:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5405:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_48
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5408:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_49
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5208:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5448:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5166:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5777:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_53
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5355:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_58
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5334:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_51
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5379:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_50
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5731:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_40
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5402:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_41
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5337:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5471:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin:
	lea (-28,%sp),%sp
	movem.l #15422,-(%sp)
	move.l 68(%sp),%a2
	move.l 72(%sp),%a5
	move.l 76(%sp),%d3
	move.l 88(%sp),%d4
	move.l 92(%sp),%d5
.L5784:
	move.l %a5,2324(%a2)
	move.l %d3,2328(%a2)
	move.l 80(%sp),2332(%a2)
	move.l 84(%sp),2336(%a2)
	pea 2252.w
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	lea (12,%sp),%sp
	tst.l %d3
	jeq .L5817
	move.b (%a5),2245(%a2)
	move.l %d4,2216(%a2)
	move.l %d5,2220(%a2)
	moveq #2,%d0
	cmp.l %d3,%d0
	jcc .L5786
	move.b 2(%a5),%d1
	jne .L5818
	moveq #6,%d2
	cmp.l %d3,%d2
	jcc .L5819
	move.b 6(%a5),%d4
	jne .L5803
	moveq #13,%d2
	cmp.l %d3,%d2
	jcc .L5792
.L5802:
	moveq #0,%d0
	move.b 12(%a5),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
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
	move.l %a2,68(%sp)
	movem.l (%sp)+,#31804
	lea (28,%sp),%sp
	jra f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
.L5822:
	move.b 6(%a5),%d4
	jeq .L5802
.L5803:
	and.l #255,%d4
	moveq #0,%d2
	moveq #38,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object,%a6
	lea (1679,%a2),%a4
	lea (607,%a2),%a3
.L5800:
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d2,%d0
	jeq .L5820
	addq.l #1,%d2
	move.b 59(%sp),(%a4,%d2.l)
	move.b 60(%sp),%d0
	and.b #1,%d0
	move.b %d0,(%a3,%d2.l)
	cmp.l %d4,%d2
	jne .L5800
	moveq #13,%d2
	cmp.l %d3,%d2
	jcs .L5802
	jra .L5792
.L5818:
	and.l #255,%d1
	subq.l #1,%d1
	moveq #63,%d0
	cmp.l %d1,%d0
	jcs .L5821
.L5791:
	moveq #19,%d2
	cmp.l %d3,%d2
	jcc .L5792
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	cmp.l %d3,%d0
	jhi .L5797
	lea (1776,%a2),%a0
	and.l #65535,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (1780,%a2),%a1
	add.l %d1,%a1
.L5796:
	move.l %d3,%d1
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L5797
	moveq #0,%d1
	move.b (%a5,%d0.l),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d2
	move.b 1(%a5,%d0.l),%d2
	swap %d2
	clr.w %d2
	or.l %d1,%d2
	moveq #0,%d1
	move.b 2(%a5,%d0.l),%d1
	lsl.l #8,%d1
	or.l %d2,%d1
	or.b 3(%a5,%d0.l),%d1
	move.l %d1,(%a0)
	addq.l #4,%a0
	cmp.l %a1,%a0
	jeq .L5822
.L5795:
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	add.l #-1776,%d0
	sub.l %a2,%d0
	add.l %a0,%d0
	cmp.l %d3,%d0
	jls .L5796
.L5797:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5821:
	moveq #63,%d1
	jra .L5791
.L5820:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5792:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5819:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5786:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5817:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5824:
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
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4load, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #8240,-(%sp)
.L5827:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953
	move.l 8(%a5),%a0
	move.l 534(%a0),%a3
	move.l 530(%a0),%a2
	move.l %a2,-(%sp)
	pea 6(%a3)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,360(%a3)
	clr.l -(%sp)
	move.l 8(%a5),%a1
	move.l 530(%a1),-(%sp)
	move.l 534(%a1),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L5877
.L5828:
	move.l 6(%a2),-(%sp)
	move.l 2(%a2),-(%sp)
	move.l 8(%a5),%a0
	pea 542(%a0)
	pea -26(%a5)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load
	lea (16,%sp),%sp
	btst #0,-26(%a5)
	jeq .L5829
	moveq #0,%d0
	move.b -25(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_51,%a0
	move.l (%a0),-46(%a5)
	move.l 4(%a0),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d2
	move.l %d2,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #12,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_5,%a0
	moveq #0,%d0
.L5830:
	tst.l %d1
	jne .L5878
.L5833:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L5836
	move.w #1,%a2
	move.l %a3,%d1
	move.l -46(%a5),%a0
	jeq .L5833
	jra .L5878
.L5829:
	move.l -24(%a5),%a3
	cmp.w #0,%a3
	jeq .L5879
	move.l -20(%a5),-30(%a5)
	move.l 8(%a5),%a1
	move.b #1,834(%a1)
	clr.b 504(%a1)
	move.l 554(%a1),%a2
	move.l 558(%a1),-46(%a5)
	move.l 562(%a1),-42(%a5)
	move.l 566(%a1),-38(%a5)
	move.l 570(%a1),-34(%a5)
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
	jne .L5880
.L5838:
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
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L5836:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#3076
	unlk %a5
	rts
.L5877:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L5828
.L5878:
	add.l %a0,%d1
.L5834:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5835
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5835:
	cmp.l %d1,%a0
	jne .L5834
	jra .L5833
.L5879:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #12,%d1
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_5,%a0
	move.w #2,%a2
	moveq #0,%d0
	add.l %a0,%d1
.L5846:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5847
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5847:
	cmp.l %d1,%a0
	jne .L5846
.L5848:
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a2,%d2
	jeq .L5836
	move.w #1,%a2
	add.l %a0,%d1
	jra .L5846
.L5880:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L5838
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L5839
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a0
	cmp.b 3(%a0),%d1
	jcc .L5838
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L5841
	move.l -46(%a5),%a0
	cmp.b 5(%a0),%d0
	jcs .L5843
	cmp.b #-1,%d0
	jne .L5838
.L5843:
	move.b 2251(%a2),%d1
	move.w %d1,%a3
	cmp.b #-1,%d0
	jeq .L5844
	move.l #512,%d2
	or.b %d0,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5844:
	move.w %a3,%d0
	cmp.b #-1,%d0
	jeq .L5845
	move.l #256,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5845:
	move.l 8(%a5),%a1
	clr.b 838(%a1)
	clr.b 500(%a1)
	clr.b 502(%a1)
	clr.l 524(%a1)
	move.l 574(%a1),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b 632(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_8,%a0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_8+7,%d1
	moveq #0,%d0
.L5850:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5851
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5851:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L5850
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#3076
	unlk %a5
	rts
.L5841:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_29
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5839:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4load, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5882:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L5885(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L5885:
	.word .L5893-.L5885
	.word .L5892-.L5885
	.word .L5891-.L5885
	.word .L5890-.L5885
	.word .L5889-.L5885
	.word .L5888-.L5885
	.word .L5887-.L5885
	.word .L5886-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
	.word .L5881-.L5885
.L5892:
	btst #0,185(%a2)
	jeq .L5904
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L5884:
.L5881:
	move.l (%sp)+,%a2
	rts
.L5886:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
.L5893:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin
.L5891:
	btst #0,185(%a2)
	jeq .L5905
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save
.L5890:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4load
.L5889:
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
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
.L5888:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
.L5887:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
.L5904:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L5881
.L5905:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass:
	link.w %a5,#-220
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
	move.w 14(%a5),-190(%a5)
.L5907:
	moveq #3,%d0
	cmp.l 2328(%a6),%d0
	jcc .L5908
	move.l 2324(%a6),%a0
	move.b 3(%a0),%d0
	jeq .L5909
	and.l #255,%d0
	subq.l #1,%d0
	move.l %d0,-180(%a5)
	clr.l -194(%a5)
	move.w -190(%a5),%d1
	not.w %d1
	move.w %d1,-176(%a5)
	move.l %a6,-174(%a5)
	lea (16,%a6),%a6
.L5911:
	move.w -190(%a5),%d1
	add.w %d1,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L5914
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -176(%a5),%d1
	jls .L5937
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L5914
	move.b #2,59(%a6)
.L5914:
	cmp.w #2,(%a6)
	jeq .L5941
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6012
.L5941:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jeq .L6013
.L6005:
.L5912:
	addq.l #1,-194(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -194(%a5),%d0
	jne .L5911
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6012:
	move.l -174(%a5),%a0
	move.l 2324(%a0),-210(%a5)
	move.l 2328(%a0),%a4
	move.l -194(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -124(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.w -118(%a5),%d2
	lea (16,%sp),%sp
	jne .L6014
	move.l #3840,-166(%a5)
	move.l #15360,%d2
.L5943:
	and.l #255,%d3
	move.l %d3,-188(%a5)
	moveq #0,%d0
	move.w -12(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	moveq #26,%d1
	cmp.l %d0,%d1
	jle .L5944
	moveq #26,%d0
.L5944:
	move.l %d2,-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	pea 800.w
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.w -190(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-220(%a5)
	move.w -38(%a5),%d4
	jeq .L5974
	move.w -32(%a5),%d1
	move.l -36(%a5),%d0
	add.l %d0,-220(%a5)
	move.w -46(%a5),%d3
	move.w -44(%a5),%d5
	move.w -42(%a5),%d7
	move.w -40(%a5),-212(%a5)
.L5949:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jhi .L6015
.L5972:
	sub.l %d0,-220(%a5)
	add.w %d7,%d3
	move.w %d3,-14(%a5)
	add.w -212(%a5),%d5
	move.w %d5,-12(%a5)
	clr.w -38(%a5)
.L5974:
	move.l -188(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a4,%d0
	jhi .L5965
	move.l %a4,%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -210(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	move.w -182(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next
	move.w -158(%a5),-182(%a5)
	lea (24,%sp),%sp
	move.w -182(%a5),%d0
	btst #0,%d0
	jeq .L5948
	move.w -14(%a5),%d4
	move.w -12(%a5),%d6
	move.l %a4,-216(%a5)
	move.w -182(%a5),%d2
	move.l %a6,-170(%a5)
.L5950:
	move.w %d4,%d3
	move.w -156(%a5),%d4
	move.w %d6,%d5
	move.w -154(%a5),%d6
	move.w %d4,%a6
	move.w %d3,%a0
	move.l %a0,-206(%a5)
	move.l %a6,%a3
	sub.l %a0,%a3
	move.w %d6,%a4
	move.w %d5,%a1
	move.l %a1,-202(%a5)
	move.l %a4,%a2
	sub.l %a1,%a2
	cmp.w %d4,%d3
	jne .L5978
	cmp.w %d6,%d5
	jne .L5978
	move.b -3(%a5),-195(%a5)
	move.b -195(%a5),-3(%a5)
	move.l %a2,-(%sp)
	move.l %a2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	lsr.l #2,%d7
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d7,%d0
	lsl.l #3,%d0
	add.l %d0,%d7
	move.l %a3,-(%sp)
	move.l %a3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d7,%d0
	move.l #1073741824,%d7
.L5958:
	move.l %d7,%d1
	lsr.l #2,%d7
	cmp.l %d1,%d0
	jcs .L5958
	move.w %a3,%a1
	move.w %a2,-212(%a5)
	tst.l %d1
	jne .L6016
	clr.w -38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a3,-42(%a5)
	move.w %a2,-40(%a5)
.L5963:
	move.w %d4,-14(%a5)
	move.w %d6,-12(%a5)
	move.l -188(%a5),-(%sp)
	move.l -216(%a5),-(%sp)
	move.l -210(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -130(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -216(%a5),%d0
	jhi .L5965
	move.l -216(%a5),%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -210(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	move.w %d2,-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next
	move.w -158(%a5),%d2
	lea (24,%sp),%sp
	btst #0,%d2
	jne .L5950
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
.L5948:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L5968
	move.b %d0,-3(%a5)
.L5968:
	move.w #2,-74(%a5)
.L5973:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6028:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jne .L6005
.L6013:
	move.l -174(%a5),%a6
.L5909:
	move.b 2250(%a6),%d5
	jeq .L5915
	and.l #255,%d5
	lea (682,%a6),%a2
	moveq #0,%d3
	lea f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,%a3
	move.w -190(%a5),%d6
.L5916:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6017
	move.w %d6,%d1
.L5917:
	move.w (%a2),%d0
	jeq .L5933
.L6019:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L5934
	move.w %d0,%a0
.L5934:
	move.w %d0,%a1
	sub.w %a0,%a1
	move.w %a1,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6018
.L5935:
	tst.w %d2
	jeq .L5933
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6019
.L5933:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L5916
.L5915:
	move.l %a6,-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	moveq #0,%d2
	move.w -190(%a5),%d2
	lea (900,%a6),%a0
	move.l %a6,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L5918:
	cmp.b #1,5(%a0)
	jeq .L6020
.L5919:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5918
.L6022:
	move.w 2238(%a6),%d1
	move.w 2240(%a6),%a0
	cmp.w %a0,%d1
	jeq .L5928
	moveq #0,%d0
	move.w 2242(%a6),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6021
	cmp.w %a0,%d1
	jcc .L5923
.L6024:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6006
.L5925:
	move.w %a0,2238(%a6)
.L5928:
	btst #0,2244(%a6)
	jeq .L5929
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L5930:
.L5937:
	add.w -190(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L5914
	cmp.w 56(%a6),%d1
	jcs .L5914
	move.b #2,59(%a6)
	jra .L5914
.L6018:
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L5935
.L6020:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L5920
	moveq #0,%d0
	move.l %d0,(%a0)
.L6023:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5918
	jra .L6022
.L5920:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6023
.L5929:
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L6014:
	and.l #65535,%d2
	move.l %d2,%d0
	lsr.l #2,%d0
	move.l %d0,-166(%a5)
	jra .L5943
.L5923:
	cmp.w %d1,%d0
	jcc .L5925
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L5925
.L6006:
	move.w %d1,%a0
	move.w %a0,2238(%a6)
	jra .L5928
.L6021:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L5923
	jra .L6024
.L5978:
	cmp.w #0,%a3
	jlt .L5953
	cmp.w #0,%a2
	jlt .L6025
	cmp.l %a3,%a2
	jls .L6007
.L5955:
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
.L6030:
	move.b -195(%a5),-3(%a5)
	move.l %a2,-(%sp)
	move.l %a2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	lsr.l #2,%d7
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d7,%d0
	lsl.l #3,%d0
	add.l %d0,%d7
	move.l %a3,-(%sp)
	move.l %a3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d7,%d0
	move.l #1073741824,%d7
	jra .L5958
.L6025:
	move.l -202(%a5),%d0
	sub.l %a4,%d0
	cmp.l %a3,%d0
	jhi .L5955
.L6007:
	move.b #3,-195(%a5)
	move.b -195(%a5),-3(%a5)
	move.l %a2,-(%sp)
	move.l %a2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	lsr.l #2,%d7
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d7,%d0
	lsl.l #3,%d0
	add.l %d0,%d7
	move.l %a3,-(%sp)
	move.l %a3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d7,%d0
	move.l #1073741824,%d7
	jra .L5958
.L6016:
	moveq #0,%d7
.L5962:
	move.l %d1,%a0
	add.l %d7,%a0
	lsr.l #1,%d7
	cmp.l %a0,%d0
	jcs .L5960
	add.l %d1,%d7
	sub.l %a0,%d0
.L5960:
	lsr.l #2,%d1
	jne .L5962
.L5961:
	move.w %d7,-38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a1,-42(%a5)
	move.w -212(%a5),-40(%a5)
	tst.w %d7
	jeq .L5963
	move.w %d7,%d4
	move.l %a6,%d6
	move.l %a4,-162(%a5)
	move.l -216(%a5),%a4
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
	move.l %d7,%d2
	move.w %a1,%d7
	cmp.b #1,-195(%a5)
	jls .L6026
	cmp.w #0,%a3
	jlt .L6027
.L5970:
	move.l -166(%a5),-(%sp)
	move.l %a3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	lsl.l #2,%d0
	pea 50.w
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.w %d0,%d1
	move.w %d0,-32(%a5)
.L6032:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jls .L5972
.L6015:
	move.l -220(%a5),-36(%a5)
	move.l -220(%a5),%d4
	lsr.l #8,%d4
	move.l %d4,-(%sp)
	move.w %d7,%a1
	move.l %a1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	lea __divsi3,%a2
	move.l %d2,-(%sp)
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	add.w %d0,%d3
	move.w %d3,-14(%a5)
	move.l %d4,-(%sp)
	move.w -212(%a5),%a0
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #4,%sp
	move.l %d2,(%sp)
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	add.w %d0,%d5
	move.w %d5,-12(%a5)
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	jra .L6028
.L5953:
	move.l -206(%a5),%d0
	sub.l %a6,%d0
	cmp.w #0,%a2
	jlt .L6029
	cmp.l %a2,%d0
	jcs .L5955
.L5977:
	move.b #2,-195(%a5)
	move.b -195(%a5),-3(%a5)
	move.l %a2,-(%sp)
	move.l %a2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	lsr.l #2,%d7
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d7,%d0
	lsl.l #3,%d0
	add.l %d0,%d7
	move.l %a3,-(%sp)
	move.l %a3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d7,%d0
	move.l #1073741824,%d7
	jra .L5958
.L6029:
	move.l -202(%a5),%d1
	sub.l %a4,%d1
	cmp.l %d0,%d1
	jls .L5977
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
	jra .L6030
.L6026:
	cmp.w #0,%a2
	jlt .L6031
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
.L6033:
	move.l -166(%a5),-(%sp)
	move.l %a3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	lsl.l #2,%d0
	pea 50.w
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.w %d0,%d1
	move.w %d0,-32(%a5)
	jra .L6032
.L6027:
	move.l -206(%a5),%a3
	sub.l %d6,%a3
	move.l -166(%a5),-(%sp)
	move.l %a3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	lsl.l #2,%d0
	pea 50.w
	move.l %d0,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.w %d0,%d1
	move.w %d0,-32(%a5)
	jra .L6032
.L6031:
	move.l -202(%a5),%a2
	sub.l -162(%a5),%a2
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
	jra .L6033
.L5965:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6017:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_19
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5908:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, @function
f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6035:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6037
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6038
	subq.w #2,%d0
	and.l #65535,%d0
	add.l %d0,%d0
	move.w .L6041(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6041:
	.word .L6045-.L6041
	.word .L6044-.L6041
	.word .L6043-.L6041
	.word .L6042-.L6041
	.word .L6040-.L6041
.L6040:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut,%d3
.L6071:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6248
.L6072:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6071
.L6037:
	clr.b %d0
.L6145:
.L6034:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6038:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6249
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6054:
	tst.l (%a2)
	jne .L6250
.L6055:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6054
	cmp.w #-1,-66(%a5)
	jeq .L6251
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6252
.L6088:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6091
.L6092:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6037
.L6090:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6037
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6037
.L6087:
	move.l %a3,%a2
	moveq #0,%d4
.L6093:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6094
	cmp.b #1,12(%a2)
	jeq .L6253
.L6094:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6093
	cmp.b #7,%d2
	jhi .L6254
	and.l #255,%d2
	muls.w #74,%d2
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d2.l)
	tst.b -52(%a5)
	jne .L6097
	st -60(%a5)
.L6097:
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
.L6098:
	tst.l (%a3)
	jeq .L6255
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6098
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6037
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6034
.L6250:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6055
	clr.b %d0
	jra .L6034
.L6042:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6051
	tst.b %d0
	jeq .L6256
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
.L6062:
	move.l 4(%a2),%a1
	cmp.w #0,%a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	moveq #0,%d0
.L6063:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6257
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6063
.L6067:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6062
	clr.b %d2
.L6065:
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6068:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6069
	tst.b %d2
	jne .L6106
.L6107:
	btst #0,10(%a3)
	jne .L6153
	cmp.l -68(%a5),%a2
	jeq .L6113
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6069
	addq.l #1,%a2
	jra .L6107
.L6043:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6037
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6258
	cmp.b %d3,%d0
	jls .L6037
	move.l -6(%a5),%d4
	and.l #255,%d3
	move.l 8(%a5),%a0
	add.l %d3,%a0
	move.b 2196(%a0),%d3
	move.l 8(%a5),%a4
	move.l 2324(%a4),%a3
	move.l 2328(%a4),%a2
	moveq #0,%d5
	move.b -2(%a5),%d5
	move.l %d5,-64(%a5)
	moveq #0,%d0
	move.b %d3,%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6choice
	move.b -10(%a5),-65(%a5)
	lea (20,%sp),%sp
	move.b -65(%a5),%d5
	btst #0,%d5
	jne .L6259
.L6102:
	moveq #7,%d3
	cmp.l %d4,%d3
	jcs .L6103
	move.w %d4,%d0
	muls.w #110,%d0
	move.l 8(%a5),%a0
	add.l %d0,%a0
	clr.l 900(%a0)
	clr.w 904(%a0)
	moveq #0,%d0
	move.w -12(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	lea (12,%sp),%sp
	move.b -65(%a5),%d5
	btst #1,%d5
	jne .L6105
	moveq #0,%d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6105:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6264:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6044:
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
	jra .L6054
.L6045:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6046:
	tst.l (%a2)
	jne .L6260
.L6052:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6046
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	moveq #0,%d3
.L6082:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6081
	cmp.b #1,12(%a3)
	jeq .L6261
.L6081:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6082
	cmp.b #7,%d2
	jhi .L6262
	and.l #255,%d2
	move.w %d2,%d0
	muls.w #74,%d0
	move.l 8(%a5),%a4
	lea 16(%a4,%d0.l),%a3
	move.w #2,(%a3)
	move.w %d4,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6263
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6142:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6143
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
.L6144:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 255.w
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-42,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jeq .L6037
.L6241:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6264
.L6260:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6052
	clr.b %d0
	jra .L6034
.L6248:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6072
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6073
	move.w #1570,%d0
	sub.w %d2,%d0
	moveq #110,%d2
	ext.l %d0
	divs.w %d2,%d0
	and.l #65535,%d0
	move.l %d0,-68(%a5)
	move.l 8(%a5),%a4
	lea 96(%a4,%a2.l),%a2
	moveq #0,%d2
.L6075:
	move.l (%a2),%a3
	cmp.w #0,%a3
	jne .L6265
.L6078:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6075
.L6073:
	moveq #0,%d0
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
.L6115:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6119
	cmp.w #-20537,%d3
	jhi .L6119
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6121:
	cmp.w #2,(%a0)
	jeq .L6122
	cmp.w #5,%d4
	jls .L6122
	moveq #5,%d4
.L6122:
	cmp.b #2,59(%a0)
	jeq .L6124
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6124
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6124
	move.w %d1,%d4
.L6124:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6121
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6051
	tst.b %d1
	jne .L6266
	move.w #800,%a1
.L6134:
	lea (%a2,%a1.l),%a0
.L6129:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6130
	cmp.b #1,9(%a0)
	jeq .L6267
.L6130:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6129
.L6133:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6135
	move.w 2242(%a4),%d1
	jeq .L6135
	cmp.w %a1,%d0
	jls .L6136
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6137:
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
	jls .L6135
	move.w %a0,%d4
.L6135:
	tst.w %d4
	jne .L6141
	moveq #1,%d4
.L6141:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6115
.L6119:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6105
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6105
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6105
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6264
.L6261:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6081
.L6263:
	lsl.w #4,%d4
	jra .L6142
.L6108:
	cmp.l (%a0),%d1
	jne .L6111
	move.w %a1,%d5
	tst.b %d5
	jne .L6268
.L6111:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6108
	cmp.l -68(%a5),%a2
	jeq .L6113
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6069
.L6114:
	move.l %a2,%d4
	move.l %d0,%a2
.L6106:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	moveq #0,%d0
	jra .L6108
.L6268:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6153
	pea (%a0,%d0.l)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6153
	cmp.l -68(%a5),%a2
	jeq .L6113
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6114
.L6069:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6252:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6088
.L6089:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6037
	cmp.w #-1,-44(%a5)
	jne .L6269
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6093
.L6091:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6092
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6037
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6090
.L6256:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6034
.L6253:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6094
.L6265:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6078
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6270
	jcc .L6078
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6271:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6075
	jra .L6073
.L6267:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6131
	moveq #50,%d1
.L6131:
	cmp.w %d4,%d1
	jcc .L6132
	move.w %d1,%d4
.L6132:
	cmp.w #1680,%a1
	jeq .L6133
	lea (%a2,%a1.l),%a0
	jra .L6129
.L6266:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6127:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6128
	move.w %a1,%d4
.L6128:
	cmp.l %a0,%d1
	jne .L6127
	move.w #800,%a1
	jra .L6134
.L6259:
	move.l -64(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	lsr.l #8,%d0
	add.b %d0,%d3
	move.b %d3,%d0
	lsr.b #3,%d0
	and.l #255,%d0
	add.l #2160,%d0
	and.l #7,%d3
	moveq #1,%d1
	lsl.l %d3,%d1
	or.b %d1,(%a4,%d0.l)
	jra .L6102
.L6257:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6065
	pea (%a0,%d0.l)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6067
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6068
.L6113:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6037
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6264
.L6153:
	move.l %d4,%d0
	move.l %a2,%d4
.L6109:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6068
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6264
.L6251:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6037
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6093
.L6143:
	move.w %a2,%d0
	lsl.w #4,%d0
	clr.l -(%sp)
	clr.l -(%sp)
	pea 255.w
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-42,%a5),%a0
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jne .L6241
	jra .L6037
.L6249:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6054
.L6255:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6037
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6264
.L6136:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6137
.L6270:
	cmp.b -64(%a5),%d0
	jcc .L6078
	move.b %d0,-64(%a5)
	jra .L6271
.L6269:
	move.w -44(%a5),-66(%a5)
	jra .L6090
.L6254:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6258:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6103:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_27
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6051:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6262:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, .-f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play9next_line, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6273:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6274
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6279
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6279:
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
.L6276:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6274:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play9next_line, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6281:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5order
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
	jeq .L6282
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6282:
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
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5press, @function
f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6287:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6495
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6496
.L6293:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6305
	cmp.b #2,%d1
	jne .L6497
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6498
	tst.b %d0
	jeq .L6327
	cmp.b #1,%d0
	jne .L6499
	cmp.b #68,%d1
	jhi .L6331
	cmp.b #66,%d1
	jhi .L6314
	cmp.b #55,%d1
	jeq .L6333
	cmp.b #64,%d1
	jne .L6286
.L6314:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6419
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row
.L6496:
	tst.b %d0
	jne .L6295
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6304
	tst.b %d1
	jeq .L6293
.L6295:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6286:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6495:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6286
	cmp.b #2,%d0
	jne .L6500
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6501
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6286
.L6297:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6302
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6286
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6497:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	tst.l %d0
	jne .L6309
	cmp.w #179,-38(%a5)
	jgt .L6309
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6314
	cmp.b #7,%d0
	jeq .L6315
	tst.b %d0
	jne .L6465
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6286
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6286
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6304
	tst.b %d0
	jne .L6391
	btst #0,184(%a2)
	jne .L6502
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6503
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6504
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6404:
	move.l -42(%a5),%a2
	moveq #0,%d2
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
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6519:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6500:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6286
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),%d1
	clr.w %d0
	swap %d0
	and.l #255,%d0
	add.l %d1,%d0
	move.l %d0,-34(%a5)
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6411
	moveq #39,%d3
	cmp.l -34(%a5),%d3
	jcs .L6300
	move.w -32(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
	add.b #76,%d0
	jra .L6297
.L6305:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6465
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6323
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6323
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6408
	cmp.w #-1,%d0
	jeq .L6408
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6323:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6292:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6465:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6468
.L6412:
	moveq #7,%d0
.L6325:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6507:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6309:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6318
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6319
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6320
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6505
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6506
	tst.b %d0
	jeq .L6354
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6408
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6304
	tst.b %d0
	jeq .L6286
.L6408:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play9next_line
.L6506:
	tst.b %d0
	jne .L6412
.L6468:
	move.l -42(%a5),%a2
.L6485:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6507
.L6499:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6286
	and.l #255,%d1
	add.l %d1,%d1
	move.w .L6335(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6335:
	.word .L6333-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6334-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6334-.L6335
	.word .L6334-.L6335
	.word .L6336-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6286-.L6335
	.word .L6334-.L6335
.L6319:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6366
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6304
	tst.b %d0
	jne .L6366
	btst #0,184(%a2)
	jne .L6408
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	moveq #0,%d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6304
	cmp.l %d0,%d1
	jls .L6286
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6315:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5begin
.L6331:
	cmp.b #95,%d1
	jne .L6286
.L6332:
.L6334:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6485
.L6490:
	moveq #7,%d0
	jra .L6325
.L6333:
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
.L6336:
	cmp.b #7,%d0
	jeq .L6286
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6490
	jra .L6485
.L6501:
	clr.b %d0
	jra .L6297
.L6327:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6286
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6337
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L6339(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6339:
	.word .L6345-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6344-.L6339
	.word .L6337-.L6339
	.word .L6408-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6408-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6342-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6341-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6340-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6337-.L6339
	.word .L6338-.L6339
.L6337:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6286
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6304
	tst.b %d0
	jne .L6355
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play11choose_verb
.L6338:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
.L6340:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4load
.L6341:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4save
.L6342:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6508
.L6347:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6353
	btst #0,500(%a2)
	jeq .L6354
.L6353:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6343:
.L6350:
.L6508:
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
	jeq .L6347
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6354:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6344:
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
	jeq .L6413
	lea g_anon_dbeca07917354ccd1ee811540194eea6_18_llvm_10549939267945909006,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
.L6351:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6352
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6352:
	cmp.l %d1,%a0
	jne .L6351
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6345:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6498:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
.L6419:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row
.L6505:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6408
	tst.b 838(%a2)
	jne .L6408
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6304
	tst.b %d2
	jne .L6408
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6509
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play11choose_verb
.L6320:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6416
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6300
	move.w -26(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
.L6358:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6510
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6369
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6511
.L6376:
	cmp.w #3,%d1
	jgt .L6369
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6512
.L6377:
	cmp.w #3,%d1
	jgt .L6369
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6511:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6376
.L6512:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6377
.L6318:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6364
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6304
	tst.b %d0
	jne .L6364
	btst #0,184(%a2)
	jne .L6408
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6379
	moveq #16,%d0
.L6379:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6364:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6418
	moveq #0,%d0
.L6381:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6381
.L6380:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6513:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6366:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3end_llvm_10549939267945909006
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6286
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6513
.L6411:
	moveq #75,%d0
.L6299:
	jra .L6297
.L6510:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6370:
	cmp.b (%a0),%d0
	jeq .L6514
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6370
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6418:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6513
.L6369:
	cmp.b #-1,%d0
	jeq .L6286
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6481:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6520:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6416:
	st %d0
	jra .L6358
.L6391:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6286
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6286
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6515
.L6394:
	cmp.w #3,%d0
	jgt .L6286
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6516
.L6395:
	cmp.w #3,%d0
	jgt .L6286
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
.L6515:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6394
.L6516:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6395
.L6514:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6509:
	subq.l #2,%d0
	jne .L6286
	cmp.w #-1,-32(%a5)
	jeq .L6286
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6517
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6518
.L6385:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6518:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6386
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6385
.L6386:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6413:
	lea g_anon_dbeca07917354ccd1ee811540194eea6_19_llvm_10549939267945909006,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
	jra .L6351
.L6502:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6286
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6397:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6398
.L6401:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6286
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6401
.L6398:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6401
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_14cc5f2060b043df272b8e751c3fefbe_22,%a0
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_22+19,%d1
	moveq #0,%d0
.L6405:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6406
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6406:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6405
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6504:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining
	move.b -16(%a5),%d0
	move.b -15(%a5),%d1
	addq.l #4,%sp
	move.l -42(%a5),%a2
	moveq #0,%d2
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
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6519
.L6355:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6481
.L6503:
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
	jra .L6520
.L6517:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play7joining
	moveq #0,%d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	move.b -38(%a5),%d2
	cmp.b -31(%a5),%d2
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	move.l %d0,-(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b -15(%a5),%d0
	move.l %d0,-(%sp)
	move.b -16(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6304:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6302:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6300:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5press, .-f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5press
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
.L6522:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6523:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6523
	lea g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a0
	moveq #0,%d1
.L6524:
	move.w %d1,-4214(%a5)
	move.w -4214(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6524
	moveq #4,%d7
	move.l %d7,-4146(%a5)
	move.l %a5,%d0
	add.l #-4146,%d0
	lea g_anon_149a0bed34b81c0ce3f735da8130afe4_6,%a1
	moveq #0,%d0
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
	cmp.w #0,%a0
	jeq .L6525
.L6526:
	cmp.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE,20(%a1)
	jhi .L6527
	cmp.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine6memory4HERE,24(%a1)
	jhi .L6525
.L6527:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6525
	move.l %d0,%a0
	jra .L6526
.L6525:
	move.l %d4,%d5
	lsr.l #1,%d5
	and.l #2147483640,%d5
	btst #1,15(%a1)
	jne .L6528
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6529
.L6530:
	cmp.w #0,%a1
	jne .L6533
	move.l %a0,%a1
.L6531:
.L6532:
	move.l (%a0),%a0
	cmp.w #0,%a0
	jeq .L6529
.L6533:
	move.l 4(%a0),%d0
	cmp.l 4(%a1),%d0
	jls .L6532
	move.l %a0,%a1
	jra .L6532
.L6529:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L6824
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
	jeq .L6528
.L6535:
	and.w #65528,%d4
	tst.l %d2
	jeq .L6536
	move.l %d4,%d5
	add.l #-12288,%d5
.L6536:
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
	jne .L6537
	moveq #4,%d1
	move.l %d1,-4170(%a5)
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
	jcs .L6825
	add.l #-12288,%d2
	moveq #4,%d0
	move.l %d0,-4174(%a5)
	move.l %a5,%d0
	add.l #-4174,%d0
	move.l %d2,%d0
	moveq #0,%d1
	move.l -4174(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%d6
.L6537:
	moveq #4,%d0
	move.l %d0,-4178(%a5)
	move.l %a5,%d0
	add.l #-4178,%d0
	moveq #5,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time6SERVER,%a1
	move.l -4178(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0
	moveq #4,%d1
	move.l %d1,-4186(%a5)
	move.l %a5,%d0
	add.l #-4186,%d0
	moveq #-1,%d0
	move.l -4186(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4PORT+15
	moveq #4,%d3
	move.l %d3,-4190(%a5)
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
	moveq #4,%d7
	move.l %d7,-4194(%a5)
	move.l %a5,%d0
	add.l #-4194,%d0
	lea g_anon_149a0bed34b81c0ce3f735da8130afe4_10,%a0
	moveq #0,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST,%a1
	moveq #0,%d1
	move.l -4194(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6539
	move.w #9,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST+28
	move.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7HANDLER,g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST+40
	moveq #4,%d7
	move.l %d7,-4182(%a5)
	move.l %a5,%d0
	add.l #-4182,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7REQUEST,%a1
	move.l -4182(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6539:
	tst.l %d4
	jne .L6540
	moveq #0,%d5
.L6540:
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
.L6541:
	moveq #4,%d5
	move.l %d5,-4198(%a5)
	lea g_anon_149a0bed34b81c0ce3f735da8130afe4_7,%a1
	moveq #33,%d0
	move.l -4198(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	move.l %d0,(%a3)
	tst.l %d0
	jne .L6543
	move.l (%a2),%d1
.L6544:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6544
	subq.l #1,%d2
	jne .L6541
	move.w #0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+228
.L6542:
	move.l -3914(%a5),-4238(%a5)
	move.l -3902(%a5),-4230(%a5)
	move.l -3910(%a5),%d1
	move.l -4238(%a5),%d0
	sub.l %d1,%d0
	cmp.l #6143,%d0
	jls .L6690
	move.l -3918(%a5),%d4
	move.l %d4,%d2
	add.l %d1,%d2
	move.l %d2,-4242(%a5)
	move.l %d1,%d5
	add.l #6144,%d5
	move.l -4238(%a5),%d0
	sub.l %d5,%d0
	cmp.l #6143,%d0
	sls %d0
	neg.b %d0
	tst.l %d4
	seq %d2
	neg.b %d2
	or.b %d2,%d0
	jne .L6690
	add.l #12288,%d1
	move.l %d1,-3910(%a5)
	move.l -3926(%a5),%d2
	move.l -3922(%a5),%a2
	moveq #3,%d3
	lea f__RNvMNtCs1tRIiwyFqYU_11ami_machine4diskNtB2_4Disk4read,%a3
	move.l -4242(%a5),%d6
.L6548:
	pea 1024.w
	move.l %d6,-(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	lea (-4208,%a5),%a0
	jsr (%a3)
	lea (20,%sp),%sp
	cmp.b #-1,-4208(%a5)
	jeq .L6549
	subq.l #1,%d3
	jne .L6548
.L6547:
.L6687:
.L6688:
.L6689:
.L6690:
	jsr f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
.L6528:
	moveq #0,%d2
	moveq #0,%d6
	jra .L6536
.L6543:
	move.l (%a3),%a6
	move.l #g_anon_149a0bed34b81c0ce3f735da8130afe4_1,%d1
	move.l #1005,%d2
	jsr -30(%a6)
	move.l %d0,%d2
	move.l %d0,-3926(%a5)
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+228
	tst.l %d2
	jeq .L6542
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
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+230
	move.w -1352(%a5),g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+232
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
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+234
	move.w -1352(%a5),g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+236
	move.w -1350(%a5),g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+238
	jra .L6542
.L6549:
	add.l %d5,%d4
	move.l %d4,-4226(%a5)
	move.l -3898(%a5),%d0
	move.l -4230(%a5),%d1
	sub.l %d0,%d1
	cmp.l #1023,%d1
	jls .L6690
	move.l -3906(%a5),%d1
	move.l %d0,%d3
	add.l #1024,%d3
	move.l %d3,-3898(%a5)
	tst.l %d1
	jeq .L6690
	add.l %d0,%d1
	move.l %d1,-4246(%a5)
	pea 1024.w
	move.l -4242(%a5),-(%sp)
	move.l %d1,-(%sp)
	jsr memcpy
	move.l -4246(%a5),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 1(%a0),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a0),%d0
	lea (12,%sp),%sp
	cmp.l #1195462228,%d0
	jne .L6690
	moveq #0,%d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L6690
	cmp.b #63,9(%a0)
	jhi .L6690
	move.b 7(%a0),-4234(%a5)
	tst.l %d2
	jne .L6552
	cmp.w #0,%a2
	jeq .L6552
	move.w #13,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d2
	move.l %d2,-4202(%a5)
	move.l %a5,%d0
	add.l #-4202,%d0
	move.l %a2,%a1
	move.l -4202(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-4206(%a5)
	move.l %a5,%d0
	add.l #-4206,%d0
	move.l %a2,%a1
	move.l -4206(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L6552
	move.l 32(%a2),-4222(%a5)
.L6551:
	lea (-3659,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-4030,%a5),%a4
	move.l %a5,%d7
	add.l #-4046,%d7
.L6553:
	move.l -4246(%a5),%a0
	moveq #0,%d3
	move.b 9(%a0),%d3
	cmp.l %d3,%a6
	jcc .L6554
	move.l %a6,%d3
.L6554:
	tst.l %d3
	jne .L6826
	move.l %a6,%d2
.L6557:
	move.b %d2,(%a3)
	addq.l #1,%a3
	addq.l #1,%a6
	moveq #63,%d0
	cmp.l %a6,%d0
	jne .L6553
	move.w #2,-2322(%a5)
	move.b #1,-2250(%a5)
	move.b -4234(%a5),-2249(%a5)
	move.l -4222(%a5),-2248(%a5)
	move.l -4246(%a5),-2244(%a5)
	move.l #1024,-2240(%a5)
	move.l -4242(%a5),-2236(%a5)
	move.l -4226(%a5),-2232(%a5)
	move.b -4234(%a5),-2228(%a5)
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
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -4096(%a5),%d5
	lea (24,%sp),%sp
	jeq .L6690
	move.l -4092(%a5),-4234(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	move.l %a3,-(%sp)
	pea -2328(%a5)
	pea -4104(%a5)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -4104(%a5),%a4
	lea (24,%sp),%sp
	cmp.w #0,%a4
	jeq .L6690
	move.l -4100(%a5),%d6
	move.l -3914(%a5),%d3
	move.l -3910(%a5),%d2
	move.l %d3,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6690
	move.l -3918(%a5),%a2
	move.l %d2,%d0
	add.l #14400,%d0
	cmp.w #0,%a2
	jeq .L6690
	move.l %a2,%d7
	add.l %d2,%d7
	move.l %d7,-3948(%a5)
	move.l #320,-3944(%a5)
	moveq #72,%d1
	move.l %d1,-3940(%a5)
	moveq #5,%d4
	move.l %d4,-3936(%a5)
	moveq #40,%d1
	move.l %d1,-3932(%a5)
	move.l %d3,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6690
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
	jcc .L6690
	add.l #15064,%d2
	move.l %d2,-3910(%a5)
	add.l %d4,%a2
	pea 80.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	lea g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer6SPRITE_0_llvm_13529381690675716953,%a1
	move.l %a2,(%a1)
	lea (12,%sp),%sp
	cmp.l #135,%d6
	jls .L6827
	lea (68,%a4),%a0
	move.b 68(%a4),%d0
	move.b %d0,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_0_llvm_13529381690675716953
	move.b 69(%a4),%d0
	move.b %d0,g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_1_llvm_13529381690675716953
	move.l (%a1),%a1
	addq.l #4,%a1
	move.l %a4,%d2
	add.l #132,%d2
.L6560:
	move.l %a0,%a6
	addq.l #4,%a0
	clr.w %d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a0),%d0
	or.w %d0,%d1
	moveq #0,%d0
	move.b 6(%a6),%d0
	lsl.l #8,%d0
	or.b 7(%a6),%d0
	move.w %d1,(%a1)
	lea (2,%a1),%a6
	move.w %d0,(%a6)
	addq.l #4,%a1
	cmp.l %a0,%d2
	jne .L6560
	pea 72(%a2)
	move.l %a2,-(%sp)
	move.l %a5,%d3
	add.l #-3948,%d3
	move.l %d3,-(%sp)
	pea 10(%a3)
	move.l %a5,%d4
	add.l #-3720,%d4
	move.l %d4,-(%sp)
	lea f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List3new,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #2,-3703(%a5)
	jeq .L6690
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
	jeq .L6690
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
	moveq #1,%d0
	move.l %d0,-3336(%a5)
	move.l %d7,-3332(%a5)
	move.l #320,-3328(%a5)
	moveq #72,%d1
	move.l %d1,-3324(%a5)
	moveq #5,%d2
	move.l %d2,-3320(%a5)
	moveq #40,%d3
	move.l %d3,-3316(%a5)
	move.l %d5,-3344(%a5)
	move.l -4234(%a5),-3340(%a5)
	move.l %a4,-3308(%a5)
	move.l %d6,-3304(%a5)
	moveq #64,%d4
	move.l %d4,-3300(%a5)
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
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	move.l %a2,-(%sp)
	jsr f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen5clear
	addq.l #4,%a4
	move.l %a4,-3958(%a5)
	moveq #32,%d5
	move.l %d5,-3954(%a5)
	clr.l -3966(%a5)
	clr.l -3962(%a5)
	move.w #1,-3950(%a5)
	move.l %a5,%d2
	add.l #-3966,%d2
	move.l %d2,-(%sp)
	pea 1.w
	pea 48(%a2)
	lea f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen6copperNtB4_4List7colours,%a6
	jsr (%a6)
	move.l %a4,-3958(%a5)
	moveq #32,%d6
	move.l %d6,-3954(%a5)
	clr.l -3966(%a5)
	clr.l -3962(%a5)
	move.w #1,-3950(%a5)
	move.l %d2,-(%sp)
	pea 1.w
	pea 108(%a2)
	jsr (%a6)
	lea (36,%sp),%sp
	move.l %a2,(%sp)
	jsr f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen4dark
	move.l -3260(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCs7j3vM9u0MWZ_10ami_screen14vertical_blank,g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0
	move.w -3344(%a5),%d4
	move.b -3079(%a5),%d2
	addq.l #4,%sp
	cmp.b #2,%d2
	jeq .L6690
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
	jeq .L6690
	pea 484.w
	move.l %d6,-(%sp)
	pea -1836(%a5)
	jsr memcpy
	pea 263.w
	pea 2(%a2)
	pea -3076(%a5)
	jsr memcpy
	move.w %d3,-1840(%a5)
	move.w %d5,-1838(%a5)
	move.w %d4,-3078(%a5)
	move.b %d2,-2813(%a5)
	move.w #255,14676126
	moveq #4,%d0
	move.l %d0,-3532(%a5)
	lea (-3532,%a5),%a0
	move.l %a0,-4222(%a5)
	move.l -3532(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
	clr.l -840(%a5)
	clr.l -836(%a5)
	moveq #1,%d1
	move.l %d1,-832(%a5)
	clr.l -828(%a5)
	clr.l -824(%a5)
	clr.l -820(%a5)
	clr.l -816(%a5)
	clr.l -812(%a5)
	clr.l -808(%a5)
	clr.w -804(%a5)
	clr.l -802(%a5)
	clr.l -798(%a5)
	moveq #1,%d2
	move.l %d2,-794(%a5)
	clr.l -790(%a5)
	clr.l -786(%a5)
	clr.l -782(%a5)
	clr.l -778(%a5)
	clr.l -774(%a5)
	clr.l -770(%a5)
	clr.w -766(%a5)
	clr.l -764(%a5)
	clr.l -760(%a5)
	moveq #1,%d3
	move.l %d3,-756(%a5)
	clr.l -752(%a5)
	clr.l -748(%a5)
	clr.l -744(%a5)
	clr.l -740(%a5)
	clr.l -736(%a5)
	clr.l -732(%a5)
	clr.w -728(%a5)
	clr.l -726(%a5)
	clr.l -722(%a5)
	moveq #1,%d4
	move.l %d4,-718(%a5)
	clr.l -714(%a5)
	clr.l -710(%a5)
	clr.l -706(%a5)
	clr.l -702(%a5)
	clr.l -698(%a5)
	clr.l -694(%a5)
	clr.w -690(%a5)
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8
	moveq #1,%d5
	move.l %d5,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28
	moveq #1,%d6
	move.l %d6,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d7
	move.l %d7,-3596(%a5)
	lea (-3596,%a5),%a0
	move.l %a0,-4226(%a5)
	move.l -3596(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1
	move.l -1756(%a5),%a4
	move.l -1752(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d0
	cmp.l %d4,%d0
	jcc .L6561
	move.b 9(%a4),%d5
	move.l -3914(%a5),-4234(%a5)
	move.l -3910(%a5),-4242(%a5)
	tst.b %d5
	jne .L6828
	moveq #0,%d0
	moveq #0,%d7
.L6562:
	move.l -3918(%a5),%d3
	move.l -4242(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3910(%a5)
	tst.l %d3
	jeq .L6569
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	pea -4088(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	move.l -4234(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jhi .L6829
.L6569:
	clr.b %d2
.L6582:
	moveq #4,%d0
	move.l %d0,-3532(%a5)
	move.l -4222(%a5),%d3
	move.l -3532(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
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
	moveq #1,%d6
	move.l %d6,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+28
	moveq #1,%d7
	move.l %d7,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d0
	move.l %d0,-3596(%a5)
	move.l -4226(%a5),%d3
	move.l -3596(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	and.l #255,%d2
	lea g_switch_table_amiga_main_1,%a0
	moveq #0,%d1
	move.b (%a0,%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6650
	lsl.l #2,%d2
	lea g_switch_table_amiga_main,%a0
	move.l (%a0,%d2.l),%a0
	add.l %a0,%d1
	moveq #0,%d0
.L6653:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6654
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6654:
	cmp.l %d1,%a0
	jne .L6653
.L6650:
	move.l -760(%a5),%d0
	lea g_anon_dbeca07917354ccd1ee811540194eea6_64,%a0
.L6655:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L6656
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6656:
	cmp.l #g_anon_dbeca07917354ccd1ee811540194eea6_64+6,%a0
	jne .L6655
	move.l -4238(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (f__RNvMNtCsdngp4PdYy3V_8ami_game4lineNtB2_4Line6number.isra.0),%a3
	jsr (%a3)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_dbeca07917354ccd1ee811540194eea6_65,%a0
.L6657:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6658
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6658:
	cmp.l #g_anon_dbeca07917354ccd1ee811540194eea6_65+8,%a0
	jne .L6657
	move.l -4230(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.l -760(%a5),%d2
	addq.l #8,%sp
	moveq #80,%d0
	cmp.l %d2,%d0
	jcs .L6830
	pea -3078(%a5)
	jsr f__RNvMs_Cs7j3vM9u0MWZ_10ami_screenNtB4_6Screen5clear
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCs7j3vM9u0MWZ_10ami_screen4blit4wait,%a4
	jsr (%a4)
	move.l -3078(%a5),-4234(%a5)
	move.l -3074(%a5),%d6
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	clr.l -(%sp)
	move.l %d6,-(%sp)
	move.l -4234(%a5),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (24,%sp),%sp
	tst.l %d0
	jeq .L6705
	cmp.l #316,%d0
	jhi .L6831
	move.l %d0,%d3
	addq.l #3,%d3
.L6660:
	move.l %d3,%d7
	lsr.l #4,%d7
	addq.l #1,%d7
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	and.l #15,%d3
	move.l #-32768,%d0
	asr.l %d3,%d0
	and.l #268435455,%d0
	move.l %d0,14676036
	move.l -3050(%a5),%d3
	move.l -3054(%a5),%d4
	move.l #__mulsi3,-4230(%a5)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-4242(%a5)
	move.l %d7,%d1
	add.l %d7,%d1
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6666
	move.l -4242(%a5),%d5
	add.l %d5,%d5
	add.l -3066(%a5),%d5
	or.w #768,%d7
	move.w %d7,%a3
	moveq #0,%d7
.L6665:
	addq.l #1,%d7
	jsr (%a4)
	move.w #778,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %a3,14676056
	add.l %d3,%d5
	cmp.l %d4,%d7
	jne .L6665
.L6666:
	jsr (%a4)
	move.l -3046(%a5),-4238(%a5)
	pea 528.w
	clr.l -(%sp)
	move.l -4238(%a5),-(%sp)
	jsr memset
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L6832
	move.l -4234(%a5),%a0
	move.b 1(%a0),%d5
	moveq #0,%d7
	move.b %d5,%d7
	moveq #3,%d0
	cmp.l %d6,%d0
	jcc .L6833
	subq.l #4,%d6
	cmp.l %d7,%d6
	jcs .L6670
	move.w %d7,%d0
	mulu.w #13,%d0
	cmp.l %d6,%d0
	jhi .L6670
	tst.l %d2
	jeq .L6706
	move.l -4234(%a5),%a6
	addq.l #4,%a6
	move.l %a2,%d6
	add.l %d2,%d6
	tst.b %d5
	jeq .L6834
	move.w #4,%a3
	move.l %d3,-4226(%a5)
.L6673:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L6674
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a6,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L6814
	tst.b %d0
	jne .L6835
.L6676:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6673
.L6814:
	move.l -4226(%a5),%d3
.L6671:
	move.l %a3,%d1
	and.l #15,%d1
	tst.l %d1
	sne %d1
	ext.w %d1
	move.l %a3,%d2
	lsr.l #4,%d2
	move.w %d3,%d0
	moveq #15,%d5
	lsr.w %d5,%d0
	add.w %d3,%d0
	asr.w #1,%d0
	sub.w %d1,%d2
	cmp.w %d2,%d0
	jge .L6678
	move.w %d0,%d2
.L6678:
	move.l -3058(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6679
	moveq #14,%d0
.L6679:
	move.w %d0,%d5
	tst.w %d2
	jle .L6683
	cmp.w #2,%d1
	jgt .L6680
.L6683:
	jsr (%a4)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a3
.L6682:
	move.l (%a3),%d1
.L6686:
	move.l (%a3),%d0
	cmp.l %d1,%d0
	jeq .L6686
	move.l (%a3),%d1
	jra .L6686
.L6552:
	clr.l -4222(%a5)
	lea (-3659,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-4030,%a5),%a4
	move.l %a5,%d7
	add.l #-4046,%d7
	jra .L6553
.L6826:
	moveq #0,%d2
.L6556:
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
	jne .L6709
	cmp.b %d6,%d5
	jeq .L6557
.L6709:
	addq.l #1,%d2
	cmp.l %d3,%d2
	jne .L6556
	move.l %a6,%d2
	jra .L6557
.L6835:
	move.l %a3,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l -4238(%a5),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d7,%d0
	pea (%a6,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6673
	jra .L6814
.L6674:
	move.l -4234(%a5),%a0
	moveq #0,%d2
	move.b 4(%a0),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jhi .L6814
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6673
	jra .L6814
.L6706:
	move.w #4,%a3
	jra .L6671
.L6705:
	moveq #4,%d3
	jra .L6660
.L6828:
	and.l #255,%d5
	moveq #0,%d2
	moveq #0,%d7
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a6
	move.l %a5,%d6
	add.l #-3982,%d6
.L6564:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	cmp.b #5,-3972(%a5)
	jne .L6565
	tst.b -3970(%a5)
	jeq .L6836
.L6565:
	cmp.l %d5,%d2
	jne .L6564
.L6838:
.L6568:
	move.l %d7,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -4234(%a5),%d1
	sub.l -4242(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6562
	clr.b %d2
	jra .L6582
.L6836:
	pea 900.w
	move.l -3978(%a5),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d3
	lsl.l #3,%d3
	pea 1.w
	moveq #0,%d0
	move.b -3971(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	lea (-4116,%a5),%a0
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts4find
	move.l %d3,%d0
	addq.l #8,%d0
	lsr.l #4,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	move.l %d1,%d3
	lsl.l #4,%d3
	sub.l %d1,%d3
	move.l %d3,%d1
	lsl.l #4,%d1
	sub.l %d3,%d1
	lsl.l #3,%d1
	move.l %d1,%a1
	add.l #42080,%a1
	lea (20,%sp),%sp
	tst.w -4116(%a5)
	jne .L6837
	moveq #0,%d0
.L6566:
	add.l %a1,%d0
	cmp.l %d7,%d0
	jls .L6565
	move.l %d0,%d7
	cmp.l %d5,%d2
	jne .L6564
	jra .L6838
.L6837:
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	move.l %d3,%d1
	lsl.l #8,%d1
	add.l %d1,%d3
	add.l %d3,%d0
	jra .L6566
.L6680:
	move.l -3066(%a5),%d6
	move.w %d2,%a2
	add.w %d2,%a2
	move.w -4240(%a5),%a3
	sub.w %a2,%a3
	jsr (%a4)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %a2,%d0
	move.w %d0,14676068
	move.w %a3,14676064
	move.w %a3,14676070
	tst.l %d4
	jeq .L6683
	move.l %d4,-(%sp)
	move.l %d3,%a0
	pea (%a0,%d3.l)
	move.l -4230(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d0,%d6
	move.w %d5,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	or.w %d2,%d0
	move.w %d0,%a2
	moveq #0,%d5
	move.l -4238(%a5),%d7
.L6684:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L6839
.L6707:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d7,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jeq .L6683
.L6820:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jne .L6707
.L6839:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d7,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jne .L6820
	jra .L6683
.L6824:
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
	jne .L6535
	jra .L6528
.L6825:
	move.l #12288,%d2
	add.l #-12288,%d2
	moveq #4,%d0
	move.l %d0,-4174(%a5)
	move.l %a5,%d0
	add.l #-4174,%d0
	move.l %d2,%d0
	moveq #0,%d1
	move.l -4174(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%d6
	jra .L6537
.L6831:
	move.l #316,%d0
	move.l %d0,%d3
	addq.l #3,%d3
	jra .L6660
.L6829:
	move.l -4242(%a5),%d4
	add.l %d3,%d4
	move.l %d4,%d6
	clr.w %d6
	swap %d6
	lsr.w #8,%d6
	move.l %d4,%d5
	and.l #16777215,%d5
	move.l -4088(%a5),%a6
	move.l %d2,%d0
	add.l #5632,%d0
	move.l %d0,-3910(%a5)
	add.l %d2,%d3
	lea (-3596,%a5),%a4
	moveq #0,%d2
.L6570:
	pea 16.w
	pea .LC0
	move.l %a4,-(%sp)
	jsr memcpy
	addq.l #1,%d2
	lea (16,%a4),%a4
	lea (12,%sp),%sp
	moveq #4,%d1
	cmp.l %d2,%d1
	jne .L6570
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
	lea (-1840,%a5),%a0
	move.l %a0,-306(%a5)
	lea (-3078,%a5),%a0
	move.l %a0,-302(%a5)
	move.l %d3,-298(%a5)
	clr.w -294(%a5)
	move.w #5632,-292(%a5)
	move.l %a6,-290(%a5)
	move.b %d6,-262(%a5)
	clr.w %d5
	swap %d5
	move.b %d5,-261(%a5)
	move.w %d4,-260(%a5)
	move.l %d7,-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCsdngp4PdYy3V_8ami_game4play4GAME,-286(%a5)
	moveq #1,%d3
	move.l %d3,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d4
	move.l %d4,-274(%a5)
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
	move.l #g__RNvNtCsdngp4PdYy3V_8ami_game4play4ROWS,-266(%a5)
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
	moveq #1,%d5
	move.l %d5,-330(%a5)
	clr.b -326(%a5)
	clr.b -332(%a5)
	move.l #g_anon_14cc5f2060b043df272b8e751c3fefbe_17,-4056(%a5)
	moveq #35,%d6
	move.l %d6,-4052(%a5)
	clr.b -4048(%a5)
	lea (-4056,%a5),%a0
	move.l %a0,-3890(%a5)
	moveq #1,%d7
	move.l %d7,-3886(%a5)
	clr.w -3892(%a5)
	move.b #2,-3894(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d5
	add.l #-3894,%d5
	lea f__RNvMs_NtCs7j3vM9u0MWZ_10ami_screen5boardNtB6_6Screen5board,%a4
.L6571:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d5,-(%sp)
	pea -3078(%a5)
	jsr (%a4)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6571
	move.l %a5,%d3
	add.l #-1840,%d3
	move.l %a5,%d4
	add.l #-4056,%d4
	move.l %a5,%d6
	add.l #-4064,%d6
	move.l %a5,%d7
	add.l #-4080,%d7
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait,%a6
.L6572:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -4056(%a5),%a4
	lea (24,%sp),%sp
	cmp.w #0,%a4
	jeq .L6840
.L6573:
	move.l -4052(%a5),%d2
	move.l %a4,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %d6,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -4064(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6841
	move.l %d0,-274(%a5)
	move.l -4060(%a5),-270(%a5)
	tst.l %d2
	jeq .L6842
	moveq #0,%d2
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
	jeq .L6580
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	lea (24,%sp),%sp
	tst.l -4080(%a5)
	jeq .L6843
.L6580:
	moveq #2,%d0
	cmp.l -3038(%a5),%d0
	jcc .L6844
	move.l -3042(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L6845
.L6584:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6582
.L6861:
	move.l -306(%a5),%a3
	move.l -310(%a5),-(%sp)
	pea 6(%a3)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,360(%a3)
	move.l -310(%a5),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	pea -298(%a5)
	move.l %d5,-(%sp)
	jsr f__RNvMNtCs1tRIiwyFqYU_11ami_machine5savesNtB2_5Saves4load
	lea (24,%sp),%sp
	tst.l -3892(%a5)
	sne %d0
	neg.b %d0
	move.b -3894(%a5),%d1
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
	jsr f__RINvNtCsdngp4PdYy3V_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a3
	move.l (%a3),%d0
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press,-4242(%a5)
	lea (150,%a2),%a0
	move.l %a0,-4234(%a5)
	lea (-4138,%a5),%a0
	move.l %a0,-4246(%a5)
	lea (-4142,%a5),%a0
	move.l %a0,-4250(%a5)
.L6595:
	pea -4128(%a5)
	move.l -4242(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-4128(%a5)
	jne .L6596
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	addq.l #4,%sp
	cmp.w #255,%d2
	jne .L6582
	move.l (%a3),%d5
	move.l -18(%a5),%d6
	move.l %d5,%d4
	sub.l %d6,%d4
	moveq #10,%d0
	cmp.l %d4,%d0
	jcc .L6600
	moveq #10,%d4
.L6600:
	move.l %d5,-18(%a5)
	cmp.l %d5,%d6
	jne .L6698
.L6609:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6602
	and.b #1,%d0
.L6603:
	jeq .L6614
.L6756:
	move.b -2(%a5),%d0
.L6613:
	tst.b %d0
	jne .L6614
	move.l %d5,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L6846
.L6614:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6615
	and.w #255,%d0
	move.w %d0,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+224
.L6615:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6616
	tst.b %d0
	jne .L6847
.L6617:
	move.w -840(%a5),%d7
	move.b %d7,%d3
	and.b #1,%d3
	btst #0,%d7
	jeq .L6623
	move.w -838(%a5),%d1
	sub.l %a4,%a4
.L6622:
	cmp.w #2,-618(%a5)
	jeq .L6701
	move.l -488(%a5),%a0
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L6848
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L6849
.L6624:
	cmp.w #159,%d1
	jle .L6702
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L6627
	move.l %d1,%d0
.L6627:
	move.l %d0,%d2
	lsl.l #8,%d2
	move.l -246(%a5),-4254(%a5)
	cmp.l %d5,%d6
	jne .L6850
.L6628:
	move.l -4254(%a5),%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d3
	jne .L6631
	cmp.b #1,13(%a4)
	jne .L6631
	tst.b -2(%a5)
	jne .L6631
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,%a0
	move.w 152(%a0),%d0
	add.w %d4,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6631:
	move.l -306(%a5),%a0
	move.w -336(%a5),102(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6632
	or.b %d3,%d0
	jne .L6633
.L6634:
	btst #0,-656(%a5)
	jne .L6638
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6616
	tst.b %d2
	jne .L6851
	move.b -2(%a5),%d2
	jne .L6647
	moveq #0,%d3
.L6691:
	move.b -208(%a5),%d1
	cmp.b #16,%d1
	jhi .L6616
	add.l %d3,%d3
	cmp.b %d2,%d1
	jeq .L6852
.L6643:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -4234(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6646
.L6649:
	move.l (%a3),%a0
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%d1
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6598:
.L6647:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6595
.L6843:
	moveq #0,%d2
	move.b -4076(%a5),%d2
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	moveq #0,%d0
	move.b -4075(%a5),%d0
	swap %d0
	clr.w %d0
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	clr.w %d0
	swap %d0
.L6574:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6581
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
	move.l %d4,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -4056(%a5),%a4
	lea (24,%sp),%sp
	cmp.w #0,%a4
	jne .L6573
.L6840:
	move.b -4052(%a5),%d2
	move.b -4051(%a5),%d0
	jra .L6574
.L6841:
	move.b -4060(%a5),%d2
	move.b -4059(%a5),%d0
	jra .L6574
.L6581:
	cmp.b #-1,%d2
	jne .L6582
	jra .L6580
.L6845:
	pea 8.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-4134,%d2
	move.l #f__RNvNtCs1tRIiwyFqYU_11ami_machine5input5press,-4242(%a5)
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5press,%a3
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show,%a4
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle,%a6
.L6585:
	move.l %d2,-(%sp)
	move.l -4242(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-4134(%a5)
	jne .L6586
.L6854:
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L6853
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
	jeq .L6854
.L6586:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6585
.L6698:
	moveq #0,%d3
	move.b -655(%a5),%d2
	and.b #1,%d2
.L6601:
	addq.l #1,%d3
	move.b -1(%a5),%d0
	tst.b %d2
	jeq .L6699
.L6856:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6700
.L6857:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L6855
.L6606:
	cmp.l %d4,%d3
	jcc .L6609
	addq.l #1,%d3
	move.b -1(%a5),%d0
	tst.b %d2
	jne .L6856
.L6699:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L6857
.L6700:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6606
.L6855:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (12,%sp),%sp
	cmp.w #255,%d2
	jne .L6582
	btst #0,%d0
	jne .L6609
	cmp.l %d4,%d3
	jcc .L6609
	move.b -655(%a5),%d2
	and.b #1,%d2
	jra .L6601
.L6850:
	tst.w %d7
	jne .L6703
	moveq #22,%d6
	moveq #0,%d5
.L6630:
	addq.l #1,%d5
	move.l %d6,-(%sp)
	move.l %d2,%d1
	sub.l -4254(%a5),%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	asr.l #8,%d0
	add.l %d0,-4254(%a5)
	cmp.l %d4,%d5
	jne .L6630
	move.l -4254(%a5),-246(%a5)
	jra .L6628
.L6632:
	move.b -335(%a5),%d5
	cmp.b -333(%a5),%d5
	jeq .L6634
.L6633:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L6858
	moveq #0,%d2
	clr.b %d3
.L6636:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-4138(%a5)
	move.l -4246(%a5),%d3
	move.l -4138(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8
	move.l -4218(%a5),g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-4142(%a5)
	move.l -4250(%a5),%d2
	move.l -4142(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6634
.L6852:
	tst.l %d3
	jeq .L6647
	lea (150,%a2),%a0
	moveq #0,%d0
.L6644:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6643
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6644
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6595
.L6646:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a4
	clr.b %d4
	move.l #f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,-4254(%a5)
.L6648:
	addq.l #2,%a4
	move.l -302(%a5),%a6
	moveq #0,%d0
	move.w -2(%a4),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #0,%d2
	move.b %d4,%d2
	addq.b #1,%d4
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l 4(%a6),-(%sp)
	move.l (%a6),-(%sp)
	move.l -266(%a5),-(%sp)
	move.l -4254(%a5),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jeq .L6649
	addq.l #2,%a4
	move.l -302(%a5),%a6
	moveq #0,%d0
	move.w -2(%a4),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #0,%d2
	move.b %d4,%d2
	addq.b #1,%d4
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l 4(%a6),-(%sp)
	move.l (%a6),-(%sp)
	move.l -266(%a5),-(%sp)
	move.l -4254(%a5),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jne .L6648
	jra .L6649
.L6847:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a2,%d0.l),%a0
	move.b -653(%a5),%d0
	lea (6,%a2),%a4
.L6619:
	cmp.b 12(%a4),%d0
	jeq .L6859
	lea (16,%a4),%a4
	cmp.l %a0,%a4
	jne .L6619
	jra .L6617
.L6846:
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
	move.l %a6,%d2
	addq.l #4,%d2
	pea 200.w
	pea 11.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_34_llvm_10549939267945909006
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l #f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,-4254(%a5)
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 207.w
	pea 15.w
	pea g_anon_dbeca07917354ccd1ee811540194eea6_14_llvm_10549939267945909006
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l -4254(%a5),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	jra .L6614
.L6702:
	moveq #0,%d2
	move.l -246(%a5),-4254(%a5)
	cmp.l %d5,%d6
	jeq .L6628
	jra .L6850
.L6701:
	move.l #320,%d0
	jra .L6624
.L6623:
	move.w -242(%a5),%d1
	add.w #160,%d1
	sub.l %a4,%a4
	moveq #1,%d3
	jra .L6622
.L6638:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6647
	move.b -658(%a5),%d2
	moveq #0,%d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6691
.L6616:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6596:
	pea -4128(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6595
.L6602:
	move.b %d0,%d2
	and.b #1,%d2
	move.l %a2,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6614
	tst.b %d2
	jne .L6756
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6613
.L6853:
	move.l -306(%a5),%d6
	move.l -310(%a5),%d4
	moveq #0,%d2
	move.b %d3,%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %a5,%d7
	add.l #-4072,%d7
	move.l %d7,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -4072(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6860
.L6591:
	move.l %d0,-274(%a5)
	move.l -4068(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+252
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
.L6863:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6582
	jra .L6861
.L6860:
	lea f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4wait,%a3
.L6590:
	move.b -4068(%a5),%d0
	cmp.b #1,%d0
	jls .L6862
	moveq #0,%d1
	move.b -4067(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4need
	move.l -4072(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6590
	move.l %d0,-274(%a5)
	move.l -4068(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006+252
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
	jra .L6863
.L6851:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6647
	moveq #0,%d3
	move.b %d2,%d3
	jra .L6691
.L6859:
	move.w -840(%a5),%d7
	move.b %d7,%d3
	and.b #1,%d3
	btst #0,%d7
	jne .L6621
	move.w 4(%a4),%d1
	jra .L6622
.L6858:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-4110,%a5),%a0
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store4find_llvm_10549939267945909006
	lea (16,%sp),%sp
	btst #0,-4109(%a5)
	jeq .L6634
	move.l -4108(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game5storeNtB2_5Store5bytes_llvm_10549939267945909006
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6634
	move.l %d1,-4218(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-4138(%a5)
	move.l -4246(%a5),%d3
	move.l -4138(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+8
	move.l -4218(%a5),g__RNvNtCs6XUskwsJvyj_9ami_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-4142(%a5)
	move.l -4250(%a5),%d2
	move.l -4142(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6634
.L6703:
	moveq #11,%d6
	moveq #0,%d5
	jra .L6630
.L6621:
	move.w -838(%a5),%d1
	clr.b %d3
	jra .L6622
.L6862:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6582
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsdngp4PdYy3V_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6582
	jra .L6861
.L6842:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6561:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6844:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6833:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6848:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6849:
	pea g_anon_59670448bd87f115ecd16558fbb4e849_5
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L6834:
	pea g_anon_134274bcb441d35a67d50a89cf2e6a23_10_llvm_13529381690675716953
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6670:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6827:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6830:
	pea g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6832:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	amiga_main, .-amiga_main
	.section	.text.input_events,"ax",@progbits
	.align	2
	.globl	input_events
	.type	input_events, @function
input_events:
	subq.l #8,%sp
	movem.l #12326,-(%sp)
	move.l 32(%sp),%a5
.L6865:
	cmp.w #0,%a5
	jeq .L6864
.L6867:
	cmp.b #1,4(%a5)
	jeq .L6876
.L6868:
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6867
.L6864:
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L6876:
	tst.b 7(%a5)
	jmi .L6868
	btst #1,8(%a5)
	jne .L6868
	moveq #4,%d1
	move.l %d1,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6869
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d0
	move.l %d0,%a6
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,%a6
	move.b #3,(%a6)
	lsl.l #2,%d0
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES,%d0
	move.l %d0,%a2
	move.l %d2,(%a2)
	move.b %d1,(%a1)
.L6869:
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6867
	jra .L6864
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12344,-(%sp)
.L6878:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1X_0,%a2
	move.l (%a2),%a0
	move.l %d0,%d2
	sub.l %d1,%d2
	ext.w %d2
	lea (%a0,%d2.w),%a0
	cmp.w #0,%a0
	jlt .L6896
	cmp.w #319,%a0
	jls .L6880
	move.w #319,%a0
.L6880:
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	ext.w %d0
	move.l %d2,%a4
	lea (%a4,%d0.w),%a3
	move.l %a3,%d2
	jmi .L6897
	cmp.w #255,%a3
	jls .L6882
	moveq #0,%d2
	not.b %d2
.L6882:
	move.l %a0,(%a2)
	move.l %d2,(%a1)
	move.b 12574721,%d0
	move.w 14675990,%d1
	moveq #10,%d3
	lsr.w %d3,%d1
	and.b #1,%d1
	eor.b #1,%d1
	add.b %d1,%d1
	lsr.b #6,%d0
	and.b #1,%d0
	or.b %d1,%d0
	eor.b #1,%d0
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input7BUTTONS_0,%a2
	move.b (%a2),%d3
	not.b %d3
	move.w %d3,%a1
	move.b %d0,(%a2)
	move.l %a0,%d3
	swap %d3
	clr.w %d3
	or.l %d2,%d3
	move.l %d3,%a0
	move.w %a1,%d2
	and.b %d2,%d0
	btst #0,%d0
	jeq .L6884
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,%a2
	move.b (%a2),%d0
	move.b %d0,%d2
	addq.b #1,%d2
	and.b #15,%d2
	move.b g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,20(%sp)
	cmp.b 20(%sp),%d2
	jeq .L6884
	and.l #255,%d0
	move.l %d0,%a3
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,%a3
	move.b #1,(%a3)
	lsl.l #2,%d0
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES,%d0
	move.l %d0,%a4
	move.l %d3,(%a4)
	move.b %d2,(%a2)
.L6884:
	move.w %a1,%d0
	and.b %d0,%d1
	jeq .L6887
	lea g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCs1tRIiwyFqYU_11ami_machine5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6887
	and.l #255,%d0
	move.l %d0,%a2
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input5KINDS,%a2
	move.b #2,(%a2)
	lsl.l #2,%d0
	add.l #g__RNvNtCs1tRIiwyFqYU_11ami_machine5input6PLACES,%d0
	move.l %d0,%a2
	move.l %a0,(%a2)
	move.b %d1,(%a1)
.L6887:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L6889
	jsr f__RNvCs7j3vM9u0MWZ_10ami_screen14vertical_blank
.L6889:
	move.l g__RNvNtCs1tRIiwyFqYU_11ami_machine4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L6877
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	jra f__RNvYNCNvNtCs6XUskwsJvyj_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
.L6890:
.L6877:
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	rts
.L6897:
	moveq #0,%d2
	jra .L6882
.L6896:
	sub.l %a0,%a0
	jra .L6880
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
.L6899:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L6905
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L6906
.L6901:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L6907
.L6898:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6907:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6906:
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
	jge .L6898
	jra .L6907
.L6905:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L6901
	jra .L6906
	.size	__moddi3, .-__moddi3
	.section	.text.__muldi3,"ax",@progbits
	.align	2
	.weak	__muldi3
	.type	__muldi3, @function
__muldi3:
	lea (-16,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 60(%sp),%d5
	move.l 68(%sp),%d4
.L6909:
	move.l %d4,%d0
	clr.w %d0
	swap %d0
	move.l %d0,36(%sp)
	move.l %d5,%d0
	clr.w %d0
	swap %d0
	move.l %d0,40(%sp)
	lea __mulsi3,%a4
	move.l 64(%sp),-(%sp)
	move.l %d5,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%a3
	sub.l %a2,%a2
	move.l 56(%sp),-(%sp)
	move.l %d4,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%d7
	moveq #0,%d6
	move.l %a2,%d0
	add.l %a3,%d7
	addx.l %d0,%d6
	move.w %d5,%d0
	mulu.w 38(%sp),%d0
	move.l %d0,%d3
	moveq #0,%d2
	move.w %d4,%d0
	mulu.w 42(%sp),%d0
	move.l %d0,48(%sp)
	clr.l 44(%sp)
	move.l 44(%sp),%d0
	add.l 48(%sp),%d3
	addx.l %d0,%d2
	swap %d2
	swap %d3
	move.w %d3,%d2
	clr.w %d3
	add.l %d7,%d2
	move.w 38(%sp),%d1
	mulu.w 42(%sp),%d1
	move.l %d1,%d6
	move.w %d5,%d7
	mulu.w %d4,%d7
	move.l %d2,%d0
	move.l %d3,%d1
	add.l %d7,%d1
	addx.l %d6,%d0
	movem.l (%sp)+,#7420
	lea (16,%sp),%sp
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
.L6912:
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
.L6915:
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
.L6918:
	btst #5,%d0
	jne .L6919
	tst.l %d0
	jne .L6926
	move.l %d1,%d0
	move.l %a0,%d1
.L6920:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6919:
	and.l #31,%d0
	lsr.l %d0,%d1
	moveq #0,%d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6926:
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
.L6928:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L6934
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jlt .L6935
.L6930:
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
	jmi .L6936
.L6927:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6936:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6935:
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
	jpl .L6927
	jra .L6936
.L6934:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jge .L6930
	jra .L6935
	.size	__divdi3, .-__divdi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L6938:
	btst #5,%d1
	jne .L6939
	tst.l %d1
	jne .L6946
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L6940:
	move.l (%sp)+,%d2
	rts
.L6939:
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
.L6946:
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
.L6948:
	btst #5,%d0
	jne .L6949
	tst.l %d0
	jne .L6956
	move.l %d1,%d0
	move.l %a0,%d1
.L6950:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6949:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	moveq #0,%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6956:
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
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953, 16
g_anon_134274bcb441d35a67d50a89cf2e6a23_6_llvm_13529381690675716953:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_f8358fb878d5507128674642a2c9fb1a_13_llvm_112534956897851664,"a"
	.align	2
	.type	g_anon_f8358fb878d5507128674642a2c9fb1a_13_llvm_112534956897851664, @object
	.size	g_anon_f8358fb878d5507128674642a2c9fb1a_13_llvm_112534956897851664, 16
g_anon_f8358fb878d5507128674642a2c9fb1a_13_llvm_112534956897851664:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664,"aw",@nobits
	.align	4
	.type	g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664, @object
	.size	g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664, 4
g__RNvCs7j3vM9u0MWZ_10ami_screen4NEXT_0_llvm_112534956897851664:
	.zero	4
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_15,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_15, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_15, 16
g_anon_59670448bd87f115ecd16558fbb4e849_15:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_13,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_13, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_13, 16
g_anon_59670448bd87f115ecd16558fbb4e849_13:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_12,"a"
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_12, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_12, 2
g_anon_59670448bd87f115ecd16558fbb4e849_12:
	.ascii	"\024\025"
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_11,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_11, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_11, 16
g_anon_59670448bd87f115ecd16558fbb4e849_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_10,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_10, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_10, 16
g_anon_59670448bd87f115ecd16558fbb4e849_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_9,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_9, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_9, 16
g_anon_59670448bd87f115ecd16558fbb4e849_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_7,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_7, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_7, 16
g_anon_59670448bd87f115ecd16558fbb4e849_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_5,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_5, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_5, 16
g_anon_59670448bd87f115ecd16558fbb4e849_5:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_59670448bd87f115ecd16558fbb4e849_2,"a"
	.align	2
	.type	g_anon_59670448bd87f115ecd16558fbb4e849_2, @object
	.size	g_anon_59670448bd87f115ecd16558fbb4e849_2, 16
g_anon_59670448bd87f115ecd16558fbb4e849_2:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_12,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_12, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_12, 16
g_anon_134274bcb441d35a67d50a89cf2e6a23_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_10_llvm_13529381690675716953,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_10_llvm_13529381690675716953, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_10_llvm_13529381690675716953, 16
g_anon_134274bcb441d35a67d50a89cf2e6a23_10_llvm_13529381690675716953:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_8,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_8, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_8, 20
g_anon_134274bcb441d35a67d50a89cf2e6a23_8:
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
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_7,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_7, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_7, 16
g_anon_134274bcb441d35a67d50a89cf2e6a23_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\204"
	.zero	3
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_4_llvm_13529381690675716953,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_4_llvm_13529381690675716953, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_4_llvm_13529381690675716953, 16
g_anon_134274bcb441d35a67d50a89cf2e6a23_4_llvm_13529381690675716953:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"n"
	.zero	3
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_2_llvm_13529381690675716953,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_2_llvm_13529381690675716953, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_2_llvm_13529381690675716953, 16
g_anon_134274bcb441d35a67d50a89cf2e6a23_2_llvm_13529381690675716953:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"o"
	.zero	3
	.section	.rodata.g_anon_134274bcb441d35a67d50a89cf2e6a23_1_llvm_13529381690675716953,"a"
	.align	2
	.type	g_anon_134274bcb441d35a67d50a89cf2e6a23_1_llvm_13529381690675716953, @object
	.size	g_anon_134274bcb441d35a67d50a89cf2e6a23_1_llvm_13529381690675716953, 16
g_anon_134274bcb441d35a67d50a89cf2e6a23_1_llvm_13529381690675716953:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"m"
	.zero	3
	.section	.bss.g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer6SPRITE_0_llvm_13529381690675716953,"aw",@nobits
	.align	4
	.type	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer6SPRITE_0_llvm_13529381690675716953, @object
	.size	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer6SPRITE_0_llvm_13529381690675716953, 4
g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer6SPRITE_0_llvm_13529381690675716953:
	.zero	4
	.section	.data.g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953,"aw"
	.type	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953, @object
	.size	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953, 1
g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer5SHOWN_0_llvm_13529381690675716953:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_1_llvm_13529381690675716953,"aw",@nobits
	.type	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_1_llvm_13529381690675716953, @object
	.size	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_1_llvm_13529381690675716953, 1
g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_1_llvm_13529381690675716953:
	.zero	1
	.section	.bss.g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_0_llvm_13529381690675716953,"aw",@nobits
	.type	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_0_llvm_13529381690675716953, @object
	.size	g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_0_llvm_13529381690675716953, 1
g__RNvNtCs7j3vM9u0MWZ_10ami_screen7pointer3HOT_0_llvm_13529381690675716953:
	.zero	1
	.section	.rodata.g_anon_f8358fb878d5507128674642a2c9fb1a_12,"a"
	.align	2
	.type	g_anon_f8358fb878d5507128674642a2c9fb1a_12, @object
	.size	g_anon_f8358fb878d5507128674642a2c9fb1a_12, 16
g_anon_f8358fb878d5507128674642a2c9fb1a_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\237"
	.zero	3
	.section	.rodata.g_anon_f8358fb878d5507128674642a2c9fb1a_11,"a"
	.align	2
	.type	g_anon_f8358fb878d5507128674642a2c9fb1a_11, @object
	.size	g_anon_f8358fb878d5507128674642a2c9fb1a_11, 16
g_anon_f8358fb878d5507128674642a2c9fb1a_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\200"
	.zero	3
	.section	.rodata.g_anon_f8358fb878d5507128674642a2c9fb1a_10,"a"
	.align	2
	.type	g_anon_f8358fb878d5507128674642a2c9fb1a_10, @object
	.size	g_anon_f8358fb878d5507128674642a2c9fb1a_10, 16
g_anon_f8358fb878d5507128674642a2c9fb1a_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\252"
	.zero	3
	.section	.rodata.g_anon_f8358fb878d5507128674642a2c9fb1a_9,"a"
	.type	g_anon_f8358fb878d5507128674642a2c9fb1a_9, @object
	.size	g_anon_f8358fb878d5507128674642a2c9fb1a_9, 1
g_anon_f8358fb878d5507128674642a2c9fb1a_9:
	.ascii	">"
	.section	.rodata.g_anon_f8358fb878d5507128674642a2c9fb1a_8,"a"
	.type	g_anon_f8358fb878d5507128674642a2c9fb1a_8, @object
	.size	g_anon_f8358fb878d5507128674642a2c9fb1a_8, 1
g_anon_f8358fb878d5507128674642a2c9fb1a_8:
	.ascii	"<"
	.section	.rodata.g_anon_f8358fb878d5507128674642a2c9fb1a_1,"a"
	.align	2
	.type	g_anon_f8358fb878d5507128674642a2c9fb1a_1, @object
	.size	g_anon_f8358fb878d5507128674642a2c9fb1a_1, 16
g_anon_f8358fb878d5507128674642a2c9fb1a_1:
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
	.section	.rodata.g_switch_table_amiga_main_1,"a"
	.align	4
	.type	g_switch_table_amiga_main_1, @object
	.size	g_switch_table_amiga_main_1, 4
g_switch_table_amiga_main_1:
	.ascii	"\022\"\033\031"
	.section	.rodata.g_switch_table_amiga_main,"a"
	.align	4
	.type	g_switch_table_amiga_main, @object
	.size	g_switch_table_amiga_main, 16
g_switch_table_amiga_main:
	.long	g_anon_dbeca07917354ccd1ee811540194eea6_60
	.long	g_anon_dbeca07917354ccd1ee811540194eea6_61
	.long	g_anon_dbeca07917354ccd1ee811540194eea6_62
	.long	g_anon_dbeca07917354ccd1ee811540194eea6_63
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_65,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_65, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_65, 8
g_anon_dbeca07917354ccd1ee811540194eea6_65:
	.ascii	", other "
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_64,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_64, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_64, 6
g_anon_dbeca07917354ccd1ee811540194eea6_64:
	.ascii	" Chip "
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_63,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_63, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_63, 25
g_anon_dbeca07917354ccd1ee811540194eea6_63:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_62,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_62, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_62, 27
g_anon_dbeca07917354ccd1ee811540194eea6_62:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_61,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_61, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_61, 34
g_anon_dbeca07917354ccd1ee811540194eea6_61:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_60,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_60, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_60, 18
g_anon_dbeca07917354ccd1ee811540194eea6_60:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_52,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_52, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_52, 16
g_anon_dbeca07917354ccd1ee811540194eea6_52:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_50_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\202"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_49_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_49_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_49_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_49_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\260"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_46_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_46_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_46_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_46_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"}"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_45_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_45_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_45_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_45_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\213"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_44,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_44, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_44, 16
g_anon_dbeca07917354ccd1ee811540194eea6_44:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\307"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_43_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_43_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_43_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_43_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_41_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_41_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_41_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_41_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_40_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_39_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_39_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_39_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_39_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_37_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_37_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_37_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_37_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_36_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_34_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_34_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_34_llvm_10549939267945909006, 11
g_anon_dbeca07917354ccd1ee811540194eea6_34_llvm_10549939267945909006:
	.ascii	"Begin again"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_33_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_33_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_33_llvm_10549939267945909006, 20
g_anon_dbeca07917354ccd1ee811540194eea6_33_llvm_10549939267945909006:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_32_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_32_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_32_llvm_10549939267945909006, 41
g_anon_dbeca07917354ccd1ee811540194eea6_32_llvm_10549939267945909006:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_31_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_31_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_31_llvm_10549939267945909006, 39
g_anon_dbeca07917354ccd1ee811540194eea6_31_llvm_10549939267945909006:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_30_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_30_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_30_llvm_10549939267945909006, 45
g_anon_dbeca07917354ccd1ee811540194eea6_30_llvm_10549939267945909006:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_29_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_29_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_29_llvm_10549939267945909006, 48
g_anon_dbeca07917354ccd1ee811540194eea6_29_llvm_10549939267945909006:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_28_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_28_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_28_llvm_10549939267945909006, 38
g_anon_dbeca07917354ccd1ee811540194eea6_28_llvm_10549939267945909006:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_27_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_27_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_27_llvm_10549939267945909006, 47
g_anon_dbeca07917354ccd1ee811540194eea6_27_llvm_10549939267945909006:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_26_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_26_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_26_llvm_10549939267945909006, 48
g_anon_dbeca07917354ccd1ee811540194eea6_26_llvm_10549939267945909006:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_25_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_25_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_25_llvm_10549939267945909006, 45
g_anon_dbeca07917354ccd1ee811540194eea6_25_llvm_10549939267945909006:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_24_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_24_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_24_llvm_10549939267945909006, 43
g_anon_dbeca07917354ccd1ee811540194eea6_24_llvm_10549939267945909006:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_23_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_23_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_23_llvm_10549939267945909006, 15
g_anon_dbeca07917354ccd1ee811540194eea6_23_llvm_10549939267945909006:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_22_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_22_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_22_llvm_10549939267945909006, 9
g_anon_dbeca07917354ccd1ee811540194eea6_22_llvm_10549939267945909006:
	.ascii	"No, go on"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_21_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_21_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_21_llvm_10549939267945909006, 39
g_anon_dbeca07917354ccd1ee811540194eea6_21_llvm_10549939267945909006:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_20_llvm_10549939267945909006,"a"
	.align	2
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_20_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_20_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_20_llvm_10549939267945909006:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"L"
	.zero	3
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_19_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_19_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_19_llvm_10549939267945909006, 8
g_anon_dbeca07917354ccd1ee811540194eea6_19_llvm_10549939267945909006:
	.ascii	"Sound on"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_18_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_18_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_18_llvm_10549939267945909006, 9
g_anon_dbeca07917354ccd1ee811540194eea6_18_llvm_10549939267945909006:
	.ascii	"Sound off"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_17_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_17_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_17_llvm_10549939267945909006, 4
g_anon_dbeca07917354ccd1ee811540194eea6_17_llvm_10549939267945909006:
	.ascii	"Load"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_16_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_16_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_16_llvm_10549939267945909006, 4
g_anon_dbeca07917354ccd1ee811540194eea6_16_llvm_10549939267945909006:
	.ascii	"Save"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_15_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_15_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_15_llvm_10549939267945909006, 16
g_anon_dbeca07917354ccd1ee811540194eea6_15_llvm_10549939267945909006:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_14_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_14_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_14_llvm_10549939267945909006, 15
g_anon_dbeca07917354ccd1ee811540194eea6_14_llvm_10549939267945909006:
	.ascii	"About this game"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006, 11
g_anon_dbeca07917354ccd1ee811540194eea6_13_llvm_10549939267945909006:
	.ascii	"How to play"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_12_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_12_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_12_llvm_10549939267945909006, 10
g_anon_dbeca07917354ccd1ee811540194eea6_12_llvm_10549939267945909006:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_11_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_11_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_11_llvm_10549939267945909006, 20
g_anon_dbeca07917354ccd1ee811540194eea6_11_llvm_10549939267945909006:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_10_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_10_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_10_llvm_10549939267945909006, 5
g_anon_dbeca07917354ccd1ee811540194eea6_10_llvm_10549939267945909006:
	.ascii	"Begin"
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_9_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_9_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_9_llvm_10549939267945909006, 37
g_anon_dbeca07917354ccd1ee811540194eea6_9_llvm_10549939267945909006:
	.ascii	"and the keeper says it is not broken."
	.section	.rodata.g_anon_dbeca07917354ccd1ee811540194eea6_8_llvm_10549939267945909006,"a"
	.type	g_anon_dbeca07917354ccd1ee811540194eea6_8_llvm_10549939267945909006, @object
	.size	g_anon_dbeca07917354ccd1ee811540194eea6_8_llvm_10549939267945909006, 29
g_anon_dbeca07917354ccd1ee811540194eea6_8_llvm_10549939267945909006:
	.ascii	"The lighthouse has gone dark,"
	.section	.rodata.g__RNvNtCsdngp4PdYy3V_8ami_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCsdngp4PdYy3V_8ami_game5check5RIGHT, @object
	.size	g__RNvNtCsdngp4PdYy3V_8ami_game5check5RIGHT, 784
g__RNvNtCsdngp4PdYy3V_8ami_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCsdngp4PdYy3V_8ami_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCsdngp4PdYy3V_8ami_game5check5ASKED, @object
	.size	g__RNvNtCsdngp4PdYy3V_8ami_game5check5ASKED, 56
g__RNvNtCsdngp4PdYy3V_8ami_game5check5ASKED:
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
	.section	.bss.g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006,"aw",@nobits
	.align	2
	.type	g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006, @object
	.size	g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006, 256
g__RNvNtCsdngp4PdYy3V_8ami_game4told4TOLD_llvm_10549939267945909006:
	.zero	256
	.section	.data.g__RNvNtCsdngp4PdYy3V_8ami_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCsdngp4PdYy3V_8ami_game4play4GAME, @object
	.size	g__RNvNtCsdngp4PdYy3V_8ami_game4play4GAME, 2344
g__RNvNtCsdngp4PdYy3V_8ami_game4play4GAME:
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
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_51,"a"
	.align	2
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_51, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_51, 32
g_anon_14cc5f2060b043df272b8e751c3fefbe_51:
	.long	g_anon_14cc5f2060b043df272b8e751c3fefbe_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_14cc5f2060b043df272b8e751c3fefbe_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_14cc5f2060b043df272b8e751c3fefbe_49
	.zero	3
	.ascii	"!"
	.long	g_anon_14cc5f2060b043df272b8e751c3fefbe_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_50,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_50, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_50, 23
g_anon_14cc5f2060b043df272b8e751c3fefbe_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_49,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_49, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_49, 33
g_anon_14cc5f2060b043df272b8e751c3fefbe_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_48,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_48, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_48, 22
g_anon_14cc5f2060b043df272b8e751c3fefbe_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_47,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_47, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_47, 30
g_anon_14cc5f2060b043df272b8e751c3fefbe_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_39,"a"
	.align	2
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_39, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_39, 16
g_anon_14cc5f2060b043df272b8e751c3fefbe_39:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_37,"a"
	.align	2
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_37, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_37, 16
g_anon_14cc5f2060b043df272b8e751c3fefbe_37:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_36,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_36, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_36, 7
g_anon_14cc5f2060b043df272b8e751c3fefbe_36:
	.ascii	"The End"
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_35,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_35, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_35, 22
g_anon_14cc5f2060b043df272b8e751c3fefbe_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_34,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_34, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_34, 12
g_anon_14cc5f2060b043df272b8e751c3fefbe_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_33,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_33, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_33, 14
g_anon_14cc5f2060b043df272b8e751c3fefbe_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_32,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_32, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_32, 4
g_anon_14cc5f2060b043df272b8e751c3fefbe_32:
	.ascii	" of "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_31,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_31, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_31, 17
g_anon_14cc5f2060b043df272b8e751c3fefbe_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_30,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_30, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_30, 12
g_anon_14cc5f2060b043df272b8e751c3fefbe_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_29,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_29, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_29, 25
g_anon_14cc5f2060b043df272b8e751c3fefbe_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_28,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_28, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_28, 38
g_anon_14cc5f2060b043df272b8e751c3fefbe_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_27,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_27, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_27, 14
g_anon_14cc5f2060b043df272b8e751c3fefbe_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_26,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_26, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_26, 9
g_anon_14cc5f2060b043df272b8e751c3fefbe_26:
	.ascii	" free of "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_25,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_25, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_25, 13
g_anon_14cc5f2060b043df272b8e751c3fefbe_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_24,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_24, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_24, 5
g_anon_14cc5f2060b043df272b8e751c3fefbe_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_22,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_22, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_22, 19
g_anon_14cc5f2060b043df272b8e751c3fefbe_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_21,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_21, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_21, 18
g_anon_14cc5f2060b043df272b8e751c3fefbe_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_20,"a"
	.align	2
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_20, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_20, 16
g_anon_14cc5f2060b043df272b8e751c3fefbe_20:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_19,"a"
	.align	2
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_19, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_19, 16
g_anon_14cc5f2060b043df272b8e751c3fefbe_19:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_18,"a"
	.align	2
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_18, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_18, 54
g_anon_14cc5f2060b043df272b8e751c3fefbe_18:
	.string	"\004"
	.zero	52
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_17,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_17, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_17, 35
g_anon_14cc5f2060b043df272b8e751c3fefbe_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_16,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_16, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_16, 46
g_anon_14cc5f2060b043df272b8e751c3fefbe_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_15,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_15, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_15, 16
g_anon_14cc5f2060b043df272b8e751c3fefbe_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_14,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_14, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_14, 12
g_anon_14cc5f2060b043df272b8e751c3fefbe_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_11,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_11, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_11, 18
g_anon_14cc5f2060b043df272b8e751c3fefbe_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_10,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_10, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_10, 11
g_anon_14cc5f2060b043df272b8e751c3fefbe_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_9,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_9, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_9, 6
g_anon_14cc5f2060b043df272b8e751c3fefbe_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_8,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_8, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_8, 7
g_anon_14cc5f2060b043df272b8e751c3fefbe_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_6,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_6, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_6, 23
g_anon_14cc5f2060b043df272b8e751c3fefbe_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_14cc5f2060b043df272b8e751c3fefbe_5,"a"
	.type	g_anon_14cc5f2060b043df272b8e751c3fefbe_5, @object
	.size	g_anon_14cc5f2060b043df272b8e751c3fefbe_5, 12
g_anon_14cc5f2060b043df272b8e751c3fefbe_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCsdngp4PdYy3V_8ami_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCsdngp4PdYy3V_8ami_game4play4ROWS, @object
	.size	g__RNvNtCsdngp4PdYy3V_8ami_game4play4ROWS, 2252
g__RNvNtCsdngp4PdYy3V_8ami_game4play4ROWS:
	.zero	2252
	.globl	__umoddi3
	.globl	__udivdi3
	.globl	__muldi3
	.globl	__modsi3
	.globl	__divsi3
	.globl	__umodsi3
	.globl	__clzsi2
	.globl	__udivsi3
	.globl	__mulsi3
