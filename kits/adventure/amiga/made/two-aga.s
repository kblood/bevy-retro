| Made by make.py from sources with this stamp: 2eae59c23b9f42c3e6bbff41c8bbe2cb785a0ad3946ad7f7c6348aecc4b9e989
	.text
	.section	.text.f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press, @function
f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a0
.L2:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,%a1
	move.b (%a1),%d0
	move.b g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,%d1
	cmp.b %d0,%d1
	jeq .L10
	moveq #15,%d1
	and.l %d0,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,%a2
	move.b (%a2),10(%sp)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES(%d1.l*4),%a2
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
	.size	f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press, .-f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press
	.section	.text.unlikely.f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt,"ax",@progbits
	.align	2
	.type	f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt, @function
f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt:
	subq.l #4,%sp
.L12:
	move.l 8(%sp),%a0
	move.l 8(%a0),(%sp)
.L13:
	moveq #12,%d0
.L14:
	subq.l #1,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.l (%sp),%d1
	jne .L17
	move.w #15,%a0
	jra .L15
.L17:
	move.w #3840,%a0
.L15:
	move.l #60000,%d1
.L16:
	move.w %a0,14676352
	subq.l #1,%d1
	jne .L16
	tst.l %d0
	jne .L14
	jra .L13
	.size	f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt, .-f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4walkNtB2_4Spot3far:
	move.l %d2,-(%sp)
.L22:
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
.L23:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L23
	tst.l %d0
	jeq .L21
	move.l %d0,%d2
	clr.l %d0
.L26:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d0
	cmp.l %d1,%a0
	jhi .L25
	add.l %d2,%d0
	sub.l %a0,%d1
.L25:
	lsr.l #2,%d2
	jne .L26
.L24:
.L21:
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
.L35:
	move.w 50(%sp),%a1
	move.w 42(%sp),%d1
	ext.l %d1
	move.w 34(%sp),%a0
	move.l %a1,%d0
	cmp.l %a1,%d1
	jge .L37
	move.l %d1,%d0
.L37:
	subq.l #3,%d0
	cmp.l %d0,%a0
	jlt .L48
	move.l %a1,%d0
	cmp.l %a1,%d1
	jgt .L51
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L48
.L57:
	move.w 8(%sp),%a2
	move.l %a2,8(%sp)
	move.w 12(%sp),%a2
	move.l %a2,12(%sp)
	move.w 16(%sp),%a2
	move.l %a2,16(%sp)
	move.l 8(%sp),%d0
	cmp.l 12(%sp),%d0
	jgt .L52
.L39:
	subq.l #3,%d0
	cmp.l 16(%sp),%d0
	jgt .L48
	move.l 8(%sp),%d0
	cmp.l 12(%sp),%d0
	jlt .L53
	addq.l #3,%d0
	cmp.l 16(%sp),%d0
	jlt .L48
.L58:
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
	jmi .L54
	tst.l 24(%sp)
	jlt .L55
.L42:
	tst.l 20(%sp)
	jlt .L56
.L43:
	move.l 24(%sp),%d1
	cmp.l 20(%sp),%d1
	jcc .L44
	move.l 20(%sp),%d1
.L44:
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
.L48:
	clr.b %d0
.L36:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (20,%sp),%sp
	rts
.L51:
	move.l %d1,%d0
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L48
	jra .L57
.L52:
	move.l 12(%sp),%d0
	jra .L39
.L53:
	move.l 12(%sp),%d0
	addq.l #3,%d0
	cmp.l 16(%sp),%d0
	jlt .L48
	jra .L58
.L56:
	move.l 12(%sp),%a0
	sub.l 8(%sp),%a0
	move.l %a0,20(%sp)
	jra .L43
.L55:
	sub.l %a1,%d1
	move.l %d1,24(%sp)
	tst.l 20(%sp)
	jge .L43
	jra .L56
.L54:
	neg.l %d0
	tst.l 24(%sp)
	jge .L42
	jra .L55
	.size	f__RNvNtCs1svuU70v26n_9ami_rules4walk4near, .-f__RNvNtCs1svuU70v26n_9ami_rules4walk4near
	.section	.text.f__RNvNtCs1svuU70v26n_9ami_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1svuU70v26n_9ami_rules4walk5along, @function
f__RNvNtCs1svuU70v26n_9ami_rules4walk5along:
	movem.l #12336,-(%sp)
.L60:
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
	jmi .L61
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
	jlt .L78
	move.l %d0,%d1
	cmp.l %d0,%a0
	jcs .L79
.L62:
	cmp.l #65535,%d0
	jhi .L65
.L66:
	tst.l %d0
	jne .L68
.L67:
	movem.l (%sp)+,#3084
	rts
.L65:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L65
.L68:
	moveq #14,%d2
	lsl.l %d2,%d1
	move.l %d1,%d3
	divu.l %d0,%d3
	move.l %d3,%d0
	movem.l (%sp)+,#3084
	rts
.L79:
	move.l %a0,%d1
	jra .L62
.L78:
	clr.l %d1
	jra .L62
.L61:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_35
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtCs1svuU70v26n_9ami_rules4walk5along, .-f__RNvNtCs1svuU70v26n_9ami_rules4walk5along
	.section	.text.f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select, @function
f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select:
	lea (-12,%sp),%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.b 31(%sp),%d0
	move.w %d0,%a5
.L81:
	jeq .L82
	cmp.b #1,%d0
	jeq .L91
.L83:
	clr.b %d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	lea (12,%sp),%sp
	rts
.L91:
	move.l 24(%sp),%a0
	tst.l 4(%a0)
	jeq .L92
.L82:
	move.w %a5,%d0
	move.l 24(%sp),%a0
	move.b %d0,8(%a0)
	moveq #1,%d0
.L85:
.L93:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	lea (12,%sp),%sp
	rts
.L92:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	moveq #-1,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT+15
	moveq #4,%d1
	move.l %d1,12(%sp)
	moveq #12,%d0
	add.l %sp,%d0
	sub.l %a1,%a1
	move.l 12(%sp),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT+16
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT+24,g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT+20
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT+20,g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT+28
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT,g__RNvNtCsa66MD9CLCZT_11ami_machine4disk6DRIVE1+14
	moveq #4,%d0
	move.l %d0,8(%sp)
	lea (8,%sp),%a0
	lea g_anon_27068e5e3ccab825435a32bb7616de13_5,%a0
	moveq #1,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4disk6DRIVE1,%a1
	clr.l %d1
	move.l 8(%sp),%a6
	move.l (%a6),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L83
	move.l 24(%sp),%a0
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine4disk6DRIVE1,4(%a0)
	move.w %a5,%d0
	move.l 24(%sp),%a0
	move.b %d0,8(%a0)
	moveq #1,%d0
	jra .L93
	.size	f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select, .-f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select
	.section	.text.f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well,"ax",@progbits
	.align	2
	.type	f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well, @function
f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well:
	subq.l #8,%sp
	movem.l #15366,-(%sp)
	move.l 36(%sp),%a0
.L95:
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a5
	tst.l %a5
	jeq .L99
	move.l 48(%sp),%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	move.l 40(%sp),%d3
	lsl.l %d0,%d3
	move.w #2,28(%a5)
	clr.b 30(%a5)
	move.l %d3,44(%a5)
	move.l 44(%sp),40(%a5)
	move.l %d2,36(%a5)
	moveq #4,%d4
	move.l %d4,28(%sp)
	moveq #28,%d5
	add.l %sp,%d5
	move.l %a5,%a1
	move.l 28(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,24(%sp)
	moveq #24,%d4
	add.l %sp,%d4
	move.l %a5,%a1
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L98
	move.w #2,28(%a5)
	clr.b 30(%a5)
	move.l %d3,44(%a5)
	move.l 44(%sp),40(%a5)
	move.l %d2,36(%a5)
	moveq #4,%d0
	move.l %d0,28(%sp)
	move.l %a5,%a1
	move.l 28(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,24(%sp)
	move.l %a5,%a1
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L98
	move.w #2,28(%a5)
	clr.b 30(%a5)
	move.l %d3,44(%a5)
	move.l 44(%sp),40(%a5)
	move.l %d2,36(%a5)
	moveq #4,%d0
	move.l %d0,28(%sp)
	move.l %a5,%a1
	move.l 28(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,24(%sp)
	move.l %a5,%a1
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	cmp.b #29,%d0
	jhi .L100
	and.l #31,%d0
	move.b g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well(%d0.l),%d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L98:
	st %d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L99:
	clr.b %d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L100:
	moveq #3,%d0
.L96:
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
	.size	f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well, .-f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well
	.section	.text.f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait, @function
f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait:
.L107:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L106
	move.w #-31744,14676118
.L109:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L109
	move.w #1024,14676118
.L108:
.L106:
	rts
	.size	f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait, .-f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	.section	.text.unlikely.f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero:
.L117:
	pea g_anon_87c472271103e395775038917b300694_12_llvm_11661713293453493068
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw, @function
f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw:
	lea (-44,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 90(%sp),%d5
	move.w 94(%sp),%d6
.L119:
	move.l 84(%sp),%a3
	move.l 12(%a3),%d3
	move.w %d5,%d0
	asr.w #4,%d0
	and.w #15,%d5
	move.w %d0,%d4
	add.w %d3,%d4
	cmp.w #-1,%d0
	jlt .L154
	clr.w 48(%sp)
	move.w #-1,%a1
.L120:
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
	jge .L121
	move.w %d1,%a0
.L121:
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	move.w %a2,%d1
	cmp.w %a0,%d1
	jge .L118
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,40(%sp)
	jmi .L155
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jlt .L156
.L124:
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L118
.L158:
	moveq #12,%d1
	lsl.w %d1,%d5
	cmp.w %a0,%d4
	jge .L129
	move.l #-65536,68(%sp)
.L126:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L118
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L157
.L118:
	movem.l (%sp)+,#3324
	lea (44,%sp),%sp
	rts
.L156:
	move.w %d1,44(%sp)
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L118
	jra .L158
.L155:
	clr.w 40(%sp)
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jge .L124
	jra .L156
.L154:
	move.w %d0,%d7
	not.w %d7
	move.w %d7,48(%sp)
	move.w %d0,%a1
	jra .L120
.L129:
	moveq #-1,%d1
	move.l %d1,68(%sp)
	jra .L126
.L157:
	add.l %d2,%a2
	add.l 60(%sp),%d0
	move.l %d0,36(%sp)
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L118
	add.l %d2,%a2
	move.l 60(%sp),%d7
	add.l 36(%sp),%d7
	move.l %d7,36(%sp)
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L118
	add.l %d2,%a2
	move.l 60(%sp),%d1
	add.l %d7,%d1
	move.l %d1,36(%sp)
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L118
	add.l %d2,%a2
	move.l %a2,44(%sp)
	move.l 36(%sp),%a2
	add.l 60(%sp),%a2
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L118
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L118
	moveq #6,%d4
	move.l 32(%sp),%d6
.L127:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jeq .L118
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jne .L127
	jra .L118
	.size	f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw, .-f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw
	.section	.text.f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip, @function
f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip:
	lea (-28,%sp),%sp
	movem.l #16160,-(%sp)
	move.l 60(%sp),%a0
	move.w 82(%sp),%d2
	move.w 86(%sp),%d6
	move.b 91(%sp),%d4
.L160:
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,%a2
	and.w #15,%d2
	move.w %d0,%d5
	add.w 74(%sp),%d5
	moveq #-1,%d1
	cmp.w %d0,%d1
	jgt .L178
	clr.w 38(%sp)
	move.w #-1,%a1
.L161:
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
	jge .L162
	move.w %d0,%d1
.L162:
	move.w %a2,%d0
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	cmp.w %a2,%d1
	jle .L159
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,28(%sp)
	jmi .L179
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jlt .L180
.L165:
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L159
.L181:
	cmp.w %d1,%d5
	jge .L171
	move.l #-65536,48(%sp)
.L167:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	clr.w 14676034
	move.l 48(%sp),14676036
	move.l 68(%sp),%d0
	sub.l %d5,%d0
	move.w %d0,14676068
	move.w 42(%sp),14676064
	move.w 42(%sp),14676070
	tst.l 32(%sp)
	jeq .L159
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
.L168:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L172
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
	jne .L168
.L159:
	movem.l (%sp)+,#1276
	lea (28,%sp),%sp
	rts
.L180:
	move.w %d7,36(%sp)
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L159
	jra .L181
.L179:
	clr.w 28(%sp)
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jge .L165
	jra .L180
.L178:
	not.w %d0
	move.w %d0,38(%sp)
	move.w %a2,%a1
	jra .L161
.L171:
	moveq #-1,%d5
	move.l %d5,48(%sp)
	jra .L167
.L172:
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
	jne .L168
	jra .L159
	.size	f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip, .-f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L183:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L218
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L185
	clr.l 12(%a2)
	move.l %d1,%d0
	clr.l %d2
.L185:
	move.l (%a2),%a0
	cmp.l 4(%a0),%d0
	jls .L186
	cmp.l 8(%a0),%d2
	jcc .L186
	clr.l (%a0)
.L186:
	cmp.l 44(%a0),%d0
	jls .L187
	cmp.l 48(%a0),%d2
	jcc .L187
	clr.l 40(%a0)
.L187:
	cmp.l 84(%a0),%d0
	jls .L188
	cmp.l 88(%a0),%d2
	jcc .L188
	clr.l 80(%a0)
.L188:
	cmp.l 124(%a0),%d0
	jls .L189
	cmp.l 128(%a0),%d2
	jcc .L189
	clr.l 120(%a0)
.L189:
	cmp.l 164(%a0),%d0
	jls .L190
	cmp.l 168(%a0),%d2
	jcc .L190
	clr.l 160(%a0)
.L190:
	cmp.l 204(%a0),%d0
	jls .L191
	cmp.l 208(%a0),%d2
	jcc .L191
	clr.l 200(%a0)
.L191:
	cmp.l 244(%a0),%d0
	jls .L192
	cmp.l 248(%a0),%d2
	jcc .L192
	clr.l 240(%a0)
.L192:
	cmp.l 284(%a0),%d0
	jls .L193
	cmp.l 288(%a0),%d2
	jcc .L193
	clr.l 280(%a0)
.L193:
	cmp.l 324(%a0),%d0
	jls .L194
	cmp.l 328(%a0),%d2
	jcc .L194
	clr.l 320(%a0)
.L194:
	cmp.l 364(%a0),%d0
	jls .L195
	cmp.l 368(%a0),%d2
	jcc .L195
	clr.l 360(%a0)
.L195:
	cmp.l 404(%a0),%d0
	jls .L196
	cmp.l 408(%a0),%d2
	jcc .L196
	clr.l 400(%a0)
.L196:
	cmp.l 444(%a0),%d0
	jls .L197
	cmp.l 448(%a0),%d2
	jcc .L197
	clr.l 440(%a0)
.L197:
	cmp.l 484(%a0),%d0
	jls .L198
	cmp.l 488(%a0),%d2
	jcc .L198
	clr.l 480(%a0)
.L198:
	cmp.l 524(%a0),%d0
	jls .L199
	cmp.l 528(%a0),%d2
	jcc .L199
	clr.l 520(%a0)
.L199:
	cmp.l 564(%a0),%d0
	jls .L200
	cmp.l 568(%a0),%d2
	jcc .L200
	clr.l 560(%a0)
.L200:
	cmp.l 604(%a0),%d0
	jls .L201
	cmp.l 608(%a0),%d2
	jcc .L201
	clr.l 600(%a0)
.L201:
	cmp.l 644(%a0),%d0
	jls .L202
	cmp.l 648(%a0),%d2
	jcc .L202
	clr.l 640(%a0)
.L202:
	cmp.l 684(%a0),%d0
	jls .L203
	cmp.l 688(%a0),%d2
	jcc .L203
	clr.l 680(%a0)
.L203:
	cmp.l 724(%a0),%d0
	jls .L204
	cmp.l 728(%a0),%d2
	jcc .L204
	clr.l 720(%a0)
.L204:
	cmp.l 764(%a0),%d0
	jls .L205
	cmp.l 768(%a0),%d2
	jcc .L205
	clr.l 760(%a0)
.L205:
	cmp.l 804(%a0),%d0
	jls .L206
	cmp.l 808(%a0),%d2
	jcc .L206
	clr.l 800(%a0)
.L206:
	cmp.l 844(%a0),%d0
	jls .L207
	cmp.l 848(%a0),%d2
	jcc .L207
	clr.l 840(%a0)
.L207:
	cmp.l 884(%a0),%d0
	jls .L208
	cmp.l 888(%a0),%d2
	jcc .L208
	clr.l 880(%a0)
.L208:
	cmp.l 924(%a0),%d0
	jls .L209
	cmp.l 928(%a0),%d2
	jcc .L209
	clr.l 920(%a0)
.L209:
	cmp.l 964(%a0),%d0
	jls .L210
	cmp.l 968(%a0),%d2
	jcc .L210
	clr.l 960(%a0)
.L210:
	cmp.l 1004(%a0),%d0
	jls .L211
	cmp.l 1008(%a0),%d2
	jcc .L211
	clr.l 1000(%a0)
.L211:
	cmp.l 1044(%a0),%d0
	jls .L212
	cmp.l 1048(%a0),%d2
	jcc .L212
	clr.l 1040(%a0)
.L212:
	cmp.l 1084(%a0),%d0
	jls .L213
	cmp.l 1088(%a0),%d2
	jcc .L213
	clr.l 1080(%a0)
.L213:
	cmp.l 1124(%a0),%d0
	jls .L214
	cmp.l 1128(%a0),%d2
	jcc .L214
	clr.l 1120(%a0)
.L214:
	cmp.l 1164(%a0),%d0
	jls .L215
	cmp.l 1168(%a0),%d2
	jcc .L215
	clr.l 1160(%a0)
.L215:
	cmp.l 1204(%a0),%d0
	jls .L216
	cmp.l 1208(%a0),%d2
	jcc .L216
	clr.l 1200(%a0)
.L216:
	cmp.l 1244(%a0),%d0
	jls .L217
	cmp.l 1248(%a0),%d2
	jcc .L217
	clr.l 1240(%a0)
.L217:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L184:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L218:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place
	.section	.text.f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor, @function
f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a0
.L222:
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a5
	tst.l %a5
	jeq .L221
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
.L223:
.L221:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor, .-f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	.section	.text.f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow, @function
f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d3
.L230:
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
	move.w %d2,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202
	tst.b %d3
	jne .L231
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38
.L231:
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
	.size	f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow, .-f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
.L235:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L236
	cmp.l %d2,%d1
	jcc .L238
	move.b (%a1,%d1.l),%d0
.L240:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L241:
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
.L236:
	cmp.l %d2,%d1
	jcs .L239
.L238:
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
.L239:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L241
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L245:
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
	jne .L246
.L247:
	cmp.l %a5,%d0
	jcc .L263
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L254
.L252:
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
.L264:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L252
.L253:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L246:
	cmp.l %a5,%d0
	jcc .L264
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L253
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
	jeq .L252
.L254:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L247
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L266:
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
	jne .L267
.L268:
	cmp.l %d1,%a0
	jcc .L283
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L268
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L284:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L276
	clr.b %d2
.L267:
	cmp.l %d1,%a0
	jcc .L284
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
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
	jeq .L276
	clr.b %d2
	jra .L268
.L276:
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
.L286:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L287
	cmp.l %d0,%d1
	jcc .L289
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L291:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L292:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L285
	clr.b (%a1)
	clr.b 14(%a0)
.L293:
.L285:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L287:
	cmp.l %d0,%d1
	jcs .L290
.L289:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L292
.L290:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L292
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner:
.L297:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCs8A2jCVAIxCX_10ami_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCs8A2jCVAIxCX_10ami_screen14vertical_blank, @function
f__RNvCs8A2jCVAIxCX_10ami_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L299:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%a0
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%d1
	move.b g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_0_llvm_229065295591234419,%d0
	move.b g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_1_llvm_229065295591234419,%d2
	move.w %d2,%a1
	move.b g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419,%d2
	tst.b %d2
	jeq .L302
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
.L300:
	move.l g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer6SPRITE_0_llvm_229065295591234419,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068,%d0
	tst.l %d0
	jeq .L298
	move.l %d0,14676096
	clr.w 14676104
	clr.l g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068
.L301:
.L298:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L302:
	clr.w %d0
	clr.w %d2
	jra .L300
	.size	f__RNvCs8A2jCVAIxCX_10ami_screen14vertical_blank, .-f__RNvCs8A2jCVAIxCX_10ami_screen14vertical_blank
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen4icon,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen4icon, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen4icon:
	link.w %a5,#-28
	movem.l #15418,-(%sp)
	move.w 18(%a5),-24(%a5)
	move.w 22(%a5),-22(%a5)
.L309:
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,%a2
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw
	lea (28,%sp),%sp
	movem.l -60(%a5),#23612
	unlk %a5
	rts
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen4icon, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen4icon
	.section	.text.f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen5clear,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen5clear, @function
f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen5clear:
	movem.l #14394,-(%sp)
	move.l 32(%sp),%a3
.L312:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a4
	move.l (%a4),%a6
	jsr -456(%a6)
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,%a2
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
	jeq .L313
	move.l 12(%a3),%a6
	clr.l %d2
.L314:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a6,14676040
	move.l %a6,14676052
	move.w #4628,14676056
	add.l %d4,%a6
	cmp.l %d3,%d2
	jne .L314
.L313:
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
	.size	f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen5clear, .-f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen5clear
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
.L322:
	move.l %d0,%d3
	clr.l %d2
	move.l %d3,%a5
	move.l %a1,%d6
	move.l %a0,%d5
	clr.l %d4
	tst.l %a1
	jeq .L323
	move.l %d4,%d7
	or.l %d5,%d7
	jne .L323
	move.l %d2,%d4
	or.l %d3,%d4
	jne .L365
	move.l %d1,%d7
	divul.l %d6,%d6:%d7
	sub.l %a4,%a4
	move.l %d6,%d1
	clr.l %d0
.L326:
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L323:
	move.l %d2,%d6
	or.l %d3,%d6
	jeq .L345
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L345
	bfffo %d5{#0:#0},%d2
	move.l %a5,%d4
	bfffo %d4{#0:#0},%d3
	sub.l %d3,%d2
	moveq #63,%d3
	and.l %d2,%d3
	moveq #-32,%d6
	add.l %d3,%d6
	jmi .L328
	move.l %a1,%d4
	lsl.l %d6,%d4
	clr.l %d5
	and.l #31,%d2
	moveq #1,%d6
	lsl.l %d2,%d6
	clr.l %d7
.L330:
	move.l %d0,%d2
	move.l %d1,%d3
	sub.l %d5,%d3
	subx.l %d4,%d2
	jmi .L333
	or.l %d6,%d7
	move.l %a0,%d0
	move.l %a1,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L366
	move.l %d2,%d0
	move.l %d3,%d1
.L333:
	lsr.l #1,%d4
	roxr.l #1,%d5
	lsr.l #1,%d6
	jra .L330
.L365:
	cmp.l %d3,%a1
	jls .L367
	bfffo %d3{#0:#0},%d2
	bfffo %d6{#0:#0},%d3
	cmp.l %d3,%d2
	jeq .L368
	moveq #32,%d4
	add.l %d4,%d3
	sub.l %d2,%d3
	moveq #31,%d2
	and.l %d3,%d2
	moveq #1,%d7
	lsl.l %d2,%d7
	moveq #-32,%d2
	add.l %d3,%d2
	jmi .L339
	move.l %a1,%d5
	lsl.l %d2,%d5
	move.l %d5,%a4
	sub.l %a5,%a5
	clr.l 36(%sp)
.L341:
	move.l %d0,%d4
	move.l %d1,%d5
	move.l %a4,%d2
	sub.l %a5,%d5
	subx.l %d2,%d4
	move.l %d4,%d2
	move.l %d5,%d3
	tst.l %d2
	jlt .L344
	or.l %d7,36(%sp)
	clr.l %d4
	moveq #-1,%d5
	sub.l %d3,%d5
	subx.l %d2,%d4
	jcc .L369
	move.l %d2,%d0
	move.l %d3,%d1
.L344:
	move.l %a4,%d2
	move.l %a5,%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,%a4
	move.l %d3,%a5
	lsr.l #1,%d7
	jra .L341
.L345:
	sub.l %a4,%a4
	clr.l %d7
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L367:
	cmp.l %d3,%a1
	jeq .L370
	move.l %d3,%d7
	divul.l %d6,%d2:%d7
	move.l %d7,%a4
	clr.l %d7
	cmp.l #65535,%a1
	jls .L337
	move.l %d2,%d0
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L326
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
.L342:
	move.l %d0,%d2
	move.l %d1,%d3
	move.l 40(%sp),%d4
	sub.l 44(%sp),%d3
	subx.l %d4,%d2
	move.l %d2,%a0
	move.l %d3,%a1
	tst.l %d2
	jlt .L343
	move.l %a5,%d5
	or.l %d5,%d7
	clr.l %d4
	moveq #-1,%d5
	sub.l %d5,%d3
	subx.l %d4,%d2
	jls .L371
	move.l %a0,%d0
	move.l %a1,%d1
.L343:
	move.l 40(%sp),%d2
	move.l 44(%sp),%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,40(%sp)
	move.l %d3,44(%sp)
	move.l %a5,%d3
	lsr.l #1,%d3
	move.l %d3,%a5
	jra .L342
.L328:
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
	jra .L330
.L368:
	move.l #-2147483648,%d7
	moveq #31,%d3
.L339:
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
	jra .L341
.L366:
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
.L369:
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
.L337:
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
.L370:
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
.L371:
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
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready7smaller,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready7smaller, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready7smaller:
	lea (-16,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 80(%sp),%d4
	move.l 84(%sp),%a3
.L373:
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,%a6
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
	jeq .L374
	tst.l %d4
	jne .L420
.L375:
	move.w 78(%sp),%d0
	lsl.w #4,%d0
	move.w %d0,%a2
	clr.w %d1
	cmp.w %d0,%d1
	jge .L372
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
.L386:
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
.L389:
	move.w %d2,%d4
	addq.w #1,%d2
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	bftst %d2{#28:#4}
	jeq .L400
	cmp.w %a0,%d1
	jne .L389
.L400:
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
	jne .L391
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
	jlt .L421
.L372:
	movem.l (%sp)+,#31996
	lea (16,%sp),%sp
	rts
.L421:
	add.w %a5,%d4
	muls.w %d5,%d4
	move.w %d2,%d7
.L393:
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jhi .L394
.L422:
	addq.w #1,%d7
	cmp.w %a2,%d7
	jge .L372
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jls .L422
.L394:
	cmp.w %a2,%d7
	jge .L372
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
	jra .L389
.L391:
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
	jge .L372
	jra .L421
.L374:
	tst.l %d4
	jeq .L375
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea memcpy,%a5
.L383:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L384:
	tst.l %d2
	jeq .L398
.L424:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L423
	cmp.l %a1,%d1
	jeq .L399
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L424
.L398:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L387:
	move.l %d7,-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (12,%sp),%sp
	cmp.l %d2,%d4
	jls .L395
	move.l %d4,%a1
.L395:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jhi .L383
.L399:
	move.l %a4,%d4
	jra .L375
.L420:
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea mirror,%a5
.L378:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L379:
	tst.l %d2
	jeq .L396
.L426:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L425
	cmp.l %a1,%d1
	jeq .L399
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L426
.L396:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L380:
	move.l 72(%sp),-(%sp)
	move.l 60(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (16,%sp),%sp
	cmp.l %d2,%d4
	jls .L382
	move.l %d4,%a1
.L382:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jls .L399
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	jra .L379
.L425:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L380
.L423:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L387
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready7smaller, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready7smaller
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L428:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L429:
	tst.l (%a0)
	jeq .L436
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L429
	tst.b 2342(%a1)
	jne .L430
	move.b #2,2342(%a1)
.L430:
	clr.l %d0
.L432:
	addq.l #4,%sp
	rts
.L436:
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
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause:
	subq.l #4,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 16(%sp),%a5
	move.l 20(%sp),%a6
.L438:
	clr.l %d0
	move.b 101(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,(%a5)
	jeq .L437
	tst.l 46(%a5)
	jeq .L437
	cmp.b #-2,28(%a5)
	jeq .L444
.L439:
.L437:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L444:
	tst.b 9(%a6)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a6,%d0.l),%a1
	moveq #4,%d0
	move.l %d0,8(%sp)
	move.l %sp,%d0
	addq.l #8,%d0
	move.l 8(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	cmp.b #29,%d0
	jhi .L441
	moveq #31,%d1
	and.l %d0,%d1
	move.b g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well(%d1.l),%d1
.L440:
	move.b %d1,28(%a5)
	move.b %d0,29(%a5)
.L445:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L441:
	moveq #3,%d1
	move.b %d1,28(%a5)
	move.b %d0,29(%a5)
	jra .L445
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause
	.section	.text.f__RNvXsj_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0,"ax",@progbits
	.align	2
	.type	f__RNvXsj_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0, @function
f__RNvXsj_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%a0
	move.w 16(%a0),%d0
	cmp.w 16(%a1),%d0
	jeq .L468
.L461:
	clr.b %d0
.L447:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L468:
	move.w 18(%a0),%d1
	cmp.w 18(%a1),%d1
	jne .L461
	move.b 24(%a1),%d1
	move.b 24(%a0),%d0
	cmp.b #1,%d1
	jls .L469
	cmp.b #1,%d0
	jls .L461
	cmp.b %d1,%d0
	jne .L461
	cmp.b #4,%d1
	jeq .L449
.L450:
	move.b 32(%a1),%d0
	cmp.b 32(%a0),%d0
	jne .L461
	move.w 26(%a0),%d1
	cmp.w 26(%a1),%d1
	jne .L461
	move.w 28(%a0),%d2
	cmp.w 28(%a1),%d2
	jne .L461
	move.w 30(%a0),%d0
	cmp.w 30(%a1),%d0
	jne .L461
	move.w (%a0),%d1
	cmp.w (%a1),%d1
	jne .L461
	move.w 2(%a0),%d2
	cmp.w 2(%a1),%d2
	jne .L461
	move.w 4(%a0),%d0
	cmp.w 4(%a1),%d0
	jne .L461
	move.w 6(%a0),%d1
	cmp.w 6(%a1),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L469:
	cmp.b #1,%d0
	jhi .L461
.L449:
	move.b 25(%a1),%d2
	cmp.b 25(%a0),%d2
	seq %d2
	neg.b %d2
	cmp.b %d1,%d0
	seq %d1
	neg.b %d1
	move.b %d2,%d0
	and.b %d1,%d0
	jne .L450
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
	.size	f__RNvXsj_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0, .-f__RNvXsj_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0
	.section	.text.unlikely.f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_10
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
.L473:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L515
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	clr.l %d0
.L478:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L479
	move.l %a4,%d4
.L479:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L490
	cmp.l %d7,%a5
	jcs .L490
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L481
	cmp.l %d6,%d2
	jhi .L481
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
	jeq .L485
	cmp.l %d6,%d2
	jeq .L516
	cmp.l %d5,%a4
	jcs .L501
.L489:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L490
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L517
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L490
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L490
.L494:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L496:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L496
	move.l %d7,%d1
	add.l %d3,%d1
.L495:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L497:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L503
	tst.b 47(%sp)
	jeq .L501
.L503:
	cmp.l %d6,%d2
	jcc .L490
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L483
	and.l #255,%d5
	jra .L478
.L517:
	cmp.l %d6,%d2
	jcc .L490
	moveq #15,%d3
.L492:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	clr.l %d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L493
	cmp.l %d6,%d2
	jcs .L492
.L490:
	clr.w %d0
.L475:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L485:
	cmp.l %d5,%a4
	jcs .L501
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L501
.L488:
	cmp.l %d6,%d2
	jcs .L489
	clr.w %d0
	jra .L475
.L483:
	cmp.l %d6,%d0
	jeq .L490
	moveq #15,%d5
.L484:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	clr.l %d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L478
	cmp.l %d6,%d0
	jne .L484
	clr.w %d0
	jra .L475
.L493:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L490
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L490
	move.l %d7,%d1
	tst.l %d3
	jne .L494
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L497
.L515:
	clr.l %d2
	jra .L497
.L501:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L516:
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
.L481:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report:
.L519:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629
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
.L521:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L522
	tst.b %d1
	jeq .L523
	and.l #255,%d1
	lsl.l #2,%d1
	lea (%a1,%d1.l),%a0
	clr.l %d0
.L525:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L526
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L525
.L523:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L526:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L522:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point:
	movem.l #8240,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d0
	move.b 27(%sp),%d2
.L534:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L535
	cmp.b 514(%a0),%d2
	jeq .L533
.L535:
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
	jhi .L537
	sub.l %d0,%a1
	moveq #67,%d1
	cmp.l %a1,%d1
	jcc .L537
	add.l %d0,%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_0_llvm_229065295591234419
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_1_llvm_229065295591234419
	move.l g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer6SPRITE_0_llvm_229065295591234419,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L541
.L539:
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
	jne .L539
.L533:
	movem.l (%sp)+,#3076
	rts
.L541:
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
	jeq .L533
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
	jne .L541
	jra .L533
.L537:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point
	.section	.text.f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which,"ax",@progbits
	.align	2
	.type	f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which, @function
f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which:
	subq.l #8,%sp
	movem.l #8230,-(%sp)
	move.l 28(%sp),%a0
.L546:
	cmp.l #511,36(%sp)
	jls .L547
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a5
	tst.l %a5
	jeq .L560
	move.w #2,28(%a5)
	clr.b 30(%a5)
	move.l #1024,44(%a5)
	move.l 32(%sp),40(%a5)
	move.l #512,36(%a5)
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l %a5,%a1
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l %a5,%a1
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L555
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L556
	tst.l %d1
	jeq .L561
	move.l %d1,%d0
	or.l #66304,%d0
	moveq #3,%d1
.L548:
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
.L545:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L560:
	moveq #1,%d0
	swap %d0
	moveq #1,%d1
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	jra .L545
.L561:
	clr.w g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	move.w 42(%sp),%a0
	move.l 32(%sp),%a2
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
	cmp.l #1195462228,%d0
	jeq .L562
.L552:
	move.w #-1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+8
	move.w #-1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+10
	move.w %a0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+12
	clr.l %d0
.L553:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L556:
	move.l #65565,%d0
	moveq #1,%d1
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	jra .L545
.L562:
	move.l 32(%sp),%a2
	clr.l %d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L552
	move.b 7(%a2),%d0
	move.w %d0,%a0
	clr.l %d1
	move.b %d0,%d1
	lsl.l #8,%d1
	or.b 8(%a2),%d1
	ror.w #8,%d1
	clr.l %d0
	move.b 12(%a2),%d0
	moveq #24,%d2
	lsl.l %d2,%d0
	move.l %d0,%d2
	clr.l %d0
	move.b 13(%a2),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	clr.l %d0
	move.b 14(%a2),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 15(%a2),%d0
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+8
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+10
	move.w 42(%sp),g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+12
	cmp.l 40(%sp),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	lsl.l #8,%d0
	move.w %a0,%d1
	or.b %d1,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L555:
	move.l #65820,%d0
	moveq #2,%d1
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	jra .L545
.L547:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which, .-f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	movem.l #12320,-(%sp)
.L564:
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
	jhi .L565
	tst.b %d2
	jeq .L563
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d0
	lsl.l #2,%d0
	lea (%a2,%d0.l),%a0
.L568:
	subq.l #1,%d1
	cmp.b #1,-1(%a0)
	jeq .L583
	subq.l #4,%a0
	cmp.l %a2,%a0
	jne .L568
.L567:
.L563:
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L583:
	cmp.b %d2,%d1
	jcc .L563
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
	jne .L584
	tst.l %a1
	jeq .L563
.L584:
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
	jne .L563
	move.l 16(%sp),%d3
	bfextu %d3{#16:#8},%d0
	cmp.l %d1,%d0
	jcs .L563
	move.l 32(%sp),%a0
	clr.w 2252(%a0)
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L565:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds:
	movem.l #15904,-(%sp)
	move.b 35(%sp),%d5
.L586:
	move.l 28(%sp),%a0
	move.b 2248(%a0),%d0
	clr.l %d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L587
	cmp.b #7,%d0
	jhi .L609
	tst.b %d0
	jne .L610
	movem.l (%sp)+,#1148
	rts
.L609:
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
.L592:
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
	jne .L593
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L592
.L593:
	cmp.l %a1,%d4
	jeq .L600
	sub.l %a1,%d4
	move.l 28(%sp),%a2
	lea 1744(%a2,%a1.l),%a0
	move.l #-1744,%d1
	sub.l %a2,%d1
	sub.l %a1,%d1
.L594:
	cmp.b (%a0),%d5
	jeq .L601
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jne .L594
.L600:
	clr.b %d0
	movem.l (%sp)+,#1148
	rts
.L610:
	move.l 28(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 28(%sp),%d1
.L595:
	cmp.b (%a0),%d5
	jeq .L601
.L611:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L600
	cmp.b (%a0),%d5
	jne .L611
.L601:
	moveq #1,%d0
.L590:
.L596:
	movem.l (%sp)+,#1148
	rts
.L587:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L613:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L614
	tst.b %d0
	jeq .L612
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
.L617:
	move.b 2(%a0),%d1
	and.b #6,%d1
	jne .L620
	cmp.b #1,3(%a0)
	jeq .L620
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L617
	clr.b %d0
.L612:
	rts
.L620:
	moveq #1,%d0
.L615:
	rts
.L614:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L626:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d0
.L627:
	tst.l (%a0)
	jeq .L628
	cmp.b #6,9(%a0)
	jeq .L629
.L628:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L627
.L634:
	clr.w %d0
.L630:
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L629:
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
	jhi .L631
	clr.l %d2
	move.b %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%a0
	tst.b %d1
	jeq .L634
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L634
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L631:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find:
	subq.l #4,%sp
	movem.l #14368,-(%sp)
	move.l %a0,%a2
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d3
	move.b 43(%sp),19(%sp)
.L639:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L651
	move.b 9(%a1),%d2
	jeq .L647
	moveq #-16,%d1
	and.l 28(%sp),%d1
	moveq #16,%d0
	cmp.l %d1,%d0
	jne .L652
.L647:
	clr.w %d0
	clr.l %d1
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L652:
	moveq #-32,%d0
	add.l %d0,%d1
	move.l %d1,%d0
	lsr.l #4,%d0
	and.l #255,%d2
	move.l %d2,%a0
	subq.l #1,%a0
	clr.l %d1
.L642:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jeq .L653
.L643:
	cmp.l %d1,%a0
	jeq .L647
	cmp.l %d1,%d0
	jeq .L647
	addq.l #1,%d1
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jne .L643
.L653:
	cmp.b (%a1),%d4
	jne .L643
	move.b 19(%sp),%d2
	cmp.b 2(%a1),%d2
	jne .L643
	moveq #1,%d0
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L651:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_1
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L655:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L657
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L657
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
.L657:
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
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0:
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
.L662:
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
	jcc .L672
	cmp.l %a2,%a0
	jne .L662
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_35_llvm_10585295122071666629
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L672:
	move.l 80(%a5),%d0
	move.l %a0,%a1
.L664:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L666
	move.b (%a1),(%a5,%d0.l)
	move.l 80(%a5),%d0
	addq.l #1,%d0
	move.l %d0,80(%a5)
.L666:
	addq.l #1,%a1
	cmp.l %a1,%d3
	jne .L664
	movem.l (%sp)+,#9228
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L674:
	move.b 2250(%a3),%d3
	jeq .L675
	clr.l %d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a4
.L676:
	tst.w (%a2)
	jeq .L678
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L680
	pea 16.w
	pea -10(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L678:
	cmp.l %d4,%d2
	jeq .L675
.L677:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L676
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L675:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L680:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L690:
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
	jeq .L692
	clr.b 907(%a3,%d4.l)
	move.l 2252(%a3),%d2
	move.l 2256(%a3),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	clr.l %d1
	move.l %d0,%d4
	or.l %d1,%d4
	jne .L714
.L692:
	lea (%a3,%a4.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L694
	clr.l %d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a5
.L695:
	cmp.l (%a2),%d4
	jeq .L697
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L698
	pea 16.w
	pea -4(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a5)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L697:
	cmp.l %d5,%d2
	jeq .L694
.L696:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L695
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L694:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L699:
	cmp.b #2,(%a0)
	jeq .L700
	cmp.l -9(%a0),%d4
	jeq .L715
.L700:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L699
.L718:
	cmp.l 2228(%a3),%d4
	jne .L701
	tst.w 2240(%a3)
	jeq .L701
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L701:
	cmp.l 2224(%a3),%d4
	jeq .L716
.L702:
	cmp.b #2,908(%a4)
	jeq .L717
.L703:
.L689:
	movem.l (%sp)+,#15420
	rts
.L715:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L699
	jra .L718
.L717:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L716:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L689
	jra .L717
.L714:
	move.w %d2,%d3
	swap %d3
	cmp.l 896(%a3,%a4.l),%d3
	jne .L692
	clr.w 2252(%a3)
	jra .L692
.L698:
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
.L720:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L719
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
	jls .L722
	tst.b 2342(%a0)
	jne .L723
	move.b #2,2342(%a0)
.L723:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
.L722:
	and.l #255,%d0
	move.l %d1,(%a1,%d0.l*4)
	addq.b #1,107(%a1)
.L721:
.L719:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen7buttons:
	lea (-92,%sp),%sp
	movem.l #16188,-(%sp)
	move.l 136(%sp),%a5
	move.b 147(%sp),%d4
	move.b 151(%sp),65(%sp)
.L730:
	move.w 142(%sp),86(%sp)
	cmp.b #4,%d4
	seq %d3
	extb.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a5),%d3
	jeq .L732
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
.L731:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L731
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
	jhi .L732
	move.l %d3,168(%a5)
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,%a2
	cmp.b #4,%d4
	jeq .L834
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
	jne .L835
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w #-2,14676064
	move.w #-2,14676070
.L739:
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
.L732:
	move.l #g_anon_87c472271103e395775038917b300694_7,96(%sp)
	moveq #1,%d0
	move.l %d0,100(%sp)
	move.l #19595306,104(%sp)
	move.l #1310734,108(%sp)
	move.b #5,112(%sp)
	move.l #g_anon_87c472271103e395775038917b300694_8,114(%sp)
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
	move.l #g_anon_87c472271103e395775038917b300694_7,56(%sp)
	clr.l %d1
.L748:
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
	jcs .L749
	move.b 86(%sp,%d1.l),%d1
	and.b #1,%d1
	move.w %d1,%a4
	cmp.b 16(%a0),%d4
	jeq .L750
	clr.b 64(%sp)
.L751:
	lea 168(%a5,%d0.w*4),%a1
	move.l (%a1),%d0
	move.w %a4,%d5
	tst.b %d5
	jeq .L754
	move.l #-2147483646,%d1
	or.b 64(%sp),%d1
	move.l %d1,48(%sp)
	cmp.l %d1,%d0
	jne .L836
.L756:
	moveq #1,%d0
	cmp.l %a3,%d0
	jeq .L729
	move.l 114(%sp),56(%sp)
	move.l 118(%sp),%d0
	move.l 122(%sp),%d2
	move.l 126(%sp),%d3
	move.w #1,%a3
	moveq #1,%d1
	jra .L748
.L754:
	cmp.l #-2147483648,%d0
	jeq .L756
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
.L758:
	move.l (%a0),%d0
	move.l 14675972,%d5
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L758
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
	jhi .L756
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
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,%a4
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
	jeq .L756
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
.L762:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d5,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jeq .L756
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d5,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jne .L762
	jra .L756
.L729:
	movem.l (%sp)+,#15612
	lea (92,%sp),%sp
	rts
.L750:
	move.b 17(%a0),%d1
	move.w %d1,%a0
	cmp.b #2,%d4
	jeq .L753
	cmp.b #3,%d4
	jeq .L753
	cmp.b #1,%d4
	sne %d5
	neg.b %d5
	cmp.b 65(%sp),%d1
	seq %d1
	neg.b %d1
	or.b %d5,%d1
	move.b %d1,64(%sp)
	jra .L751
.L836:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.b 64(%sp),%d5
.L755:
	move.l (%a0),%d0
	move.l 14675972,%a4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L755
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
	jhi .L756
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
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,%a4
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
	jeq .L837
	tst.l 44(%sp)
	jne .L838
	moveq #5,%d2
.L763:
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
	jcc .L764
	move.l 74(%sp),%a1
	move.b 1(%a1),%d6
	clr.l %d1
	move.b %d6,%d1
	moveq #3,%d0
	cmp.l 52(%sp),%d0
	jcc .L839
	cmp.l 78(%sp),%d1
	jhi .L768
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	cmp.l 78(%sp),%d0
	jhi .L768
	tst.b %d6
	jeq .L840
	move.l 56(%sp),%a1
	move.b (%a1),%d0
	add.b #-32,%d0
	cmp.b %d6,%d0
	jcc .L770
	clr.l %d7
	move.b %d0,%d7
	move.l 74(%sp),%a1
	clr.l %d6
	move.b 4(%a1,%d7.l),%d6
	move.l %d3,%a1
	add.l %d6,%a1
	cmp.l %a0,%a1
	jhi .L796
	tst.b %d0
	jeq .L773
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
.L773:
	move.l %d6,%a1
	lea 1(%a1,%d3.l),%a1
	move.l %a1,%d3
	moveq #15,%d1
	and.l %d3,%d1
.L771:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L756
.L753:
	move.w %a0,%d1
	cmp.b 65(%sp),%d1
	seq %d5
	neg.b %d5
	move.b %d5,64(%sp)
	jra .L751
.L835:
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
.L736:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L791
	move.w #778,%d0
.L737:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #1858,14676056
	add.l %d5,%d2
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L736
	move.w %a4,%d4
.L738:
	move.w 40(%sp),%a4
	subq.w #2,%a4
	move.l %a3,%d2
	lsl.l #2,%d2
	add.l %a3,%d2
	move.l %d2,%d6
	lsl.l #2,%d6
	cmp.b #4,%d4
	jeq .L740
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
.L741:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jeq .L841
	move.w #778,%d0
.L784:
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #129,14676056
	add.l %d5,%a3
	cmp.l %d7,%d3
	jne .L741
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
.L785:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jeq .L842
	move.w #778,%d0
.L786:
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #129,14676056
	add.l %d5,%a3
	cmp.l %d7,%d3
	jne .L785
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	add.l 40(%sp),%d2
	clr.l %d7
.L787:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jeq .L843
.L801:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	cmp.l %d7,%d3
	jeq .L732
.L832:
	move.l %d7,%d6
	jsr (%a2)
	and.l #7,%d6
	addq.l #1,%d7
	subq.l #2,%d6
	jne .L801
.L843:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	cmp.l %d7,%d3
	jne .L832
	jra .L732
.L770:
	move.l 74(%sp),%a1
	clr.l %d6
	move.b 4(%a1),%d6
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l %a0,%d0
	jls .L773
.L796:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L756
.L791:
	move.w #1018,%d0
	jra .L737
.L841:
	move.w #1018,%d0
	jra .L784
.L842:
	move.w #1018,%d0
	jra .L786
.L834:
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
	jeq .L735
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
	jra .L736
.L837:
	tst.l 44(%sp)
	jne .L778
	moveq #4,%d2
	jra .L763
.L740:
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
.L742:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L792
	move.w #778,%d0
.L743:
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d7,14676052
	move.w #129,14676056
	add.l %d5,%d7
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L742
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
.L744:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L793
	move.w #778,%d0
.L745:
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d7,14676052
	move.w #129,14676056
	add.l %d5,%d7
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L744
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w %a4,14676064
	move.w %a4,14676070
	add.l 40(%sp),%d2
	clr.l %d6
.L746:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L794
.L844:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	addq.l #1,%d6
	cmp.l %d6,%d3
	jeq .L732
.L833:
	jsr (%a2)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L844
.L794:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d5,%d2
	addq.l #1,%d6
	cmp.l %d6,%d3
	jne .L833
	jra .L732
.L793:
	move.w #1018,%d0
	jra .L745
.L792:
	move.w #1018,%d0
	jra .L743
.L735:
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
	jra .L732
.L778:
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
.L779:
	move.l %d2,%d4
	addq.l #1,%d2
	jsr (%a4)
	bftst %d4{#29:#3}
	jne .L797
	move.w #1018,%d0
.L780:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d5,%d2
	jne .L779
	move.b 48(%sp),%d4
	moveq #4,%d2
	jra .L763
.L838:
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
.L782:
	move.l %d3,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L845
	move.w #778,%d0
.L783:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d4,14676056
	add.l %d5,%d6
	cmp.l %d7,%d3
	jne .L782
	move.w %a2,%d4
	move.l 48(%sp),%a2
	moveq #5,%d2
	jra .L763
.L797:
	move.w #778,%d0
	jra .L780
.L845:
	move.w #1018,%d0
	jra .L783
.L749:
	pea g_anon_87c472271103e395775038917b300694_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L840:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_10_llvm_229065295591234419
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L768:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L839:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L764:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a4
	move.l 76(%sp),%a2
	move.b 75(%sp),54(%sp)
.L847:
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
	jeq .L874
.L848:
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L861
.L875:
	moveq #64,%d3
	sub.b %d6,%d3
	move.b %d3,55(%sp)
	clr.w %d4
	move.b %d3,%d4
	move.w %d4,52(%sp)
.L850:
	and.l #2147483644,%d1
	jeq .L846
	lsl.l #2,%d2
	move.l 48(%a4,%d2.l),%a5
	addq.l #2,%a5
	move.l 40(%a4),%a3
	move.l 36(%a4),%a4
	tst.b 54(%sp)
	jeq .L862
	move.w #71,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
.L852:
	move.l %a0,%a2
	addq.l #4,%a0
	moveq #20,%d5
	cmp.l %d4,%d5
	jeq .L863
	moveq #21,%d6
	cmp.l %d4,%d6
	jne .L854
	moveq #1,%d0
.L853:
	tst.b 54(%sp)
	jne .L855
.L876:
	lsl.l #2,%d0
	move.l 60(%sp),%a2
	move.l (%a2,%d0.l),%d3
	bfextu %d3{#8:#8},%d2
.L856:
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
.L857:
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
	jcc .L858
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
	jcc .L858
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
	jne .L852
.L846:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L861:
	clr.w 52(%sp)
	clr.b 55(%sp)
	jra .L850
.L874:
	move.w %a3,%d6
	cmp.b %d6,%d5
	jne .L848
	cmp.b %d7,%d0
	jne .L848
	cmp.l %a5,%d1
	jne .L848
	move.l 44(%sp),%d3
	move.l 48(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L846
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L861
	jra .L875
.L862:
	move.w #67,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
	jra .L852
.L863:
	clr.l %d0
	tst.b 54(%sp)
	jeq .L876
.L855:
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
.L860:
	cmp.b #64,55(%sp)
	jeq .L856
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
	jra .L857
.L854:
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
	jeq .L860
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
	jra .L857
.L858:
	pea g_anon_87c472271103e395775038917b300694_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List12colour_moves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List12colour_moves, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List12colour_moves:
	movem.l #8248,-(%sp)
	move.l 20(%sp),%a3
	move.b 31(%sp),%d1
.L878:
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
	jls .L879
	move.l 36(%a3),%a2
	move.l %d1,%d2
	add.l %d2,%d2
	lea (%a2,%d2.l),%a0
	move.w #262,(%a0)
	move.l %d1,%a4
	addq.l #1,%a4
	cmp.l %a1,%a4
	jcc .L879
	lea 2(%a2,%d2.l),%a2
	move.w %d0,(%a2)
	addq.l #6,%a0
	move.w #66,%a4
	add.l %d1,%a4
	move.l %d1,%d0
	addq.l #2,%d0
	move.w #382,%d2
	sub.w %d1,%d2
.L881:
	cmp.l %d0,%a1
	jls .L879
	lea (-2,%a0),%a2
	move.w %d2,%d1
	add.w %d0,%d1
	move.w %d1,(%a2)
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l %a1,%d1
	jcc .L879
	clr.w (%a0)
	addq.l #2,%d0
	move.l %d0,44(%a3)
	addq.l #4,%a0
	cmp.l %d0,%a4
	jne .L881
	movem.l (%sp)+,#7172
	rts
.L879:
	pea g_anon_87c472271103e395775038917b300694_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List12colour_moves, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List12colour_moves
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List3new,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List3new, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List3new:
	link.w %a5,#-68
	movem.l #15408,-(%sp)
	move.l 12(%a5),%a0
	move.l 24(%a5),%d2
.L886:
	move.l 8(%a0),%d0
	move.l 4(%a0),%d1
	sub.l %d0,%d1
	cmp.l #2839,%d1
	jls .L887
	move.l (%a0),%d1
	move.l %d0,%d3
	add.l #2840,%d3
	move.l %d3,8(%a0)
	tst.l %d1
	jeq .L887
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
	jcc .L891
	move.l -24(%a5),%a0
	move.w #268,4(%a0)
	subq.l #3,%d0
	jeq .L891
	move.w #17,6(%a0)
	move.l -20(%a5),%d0
	moveq #4,%d1
	cmp.l %d0,%d1
	jcc .L891
	move.l -24(%a5),%a0
	move.w #142,8(%a0)
	subq.l #5,%d0
	jeq .L891
	move.w #11393,10(%a0)
	move.l -20(%a5),%d0
	moveq #6,%d4
	cmp.l %d0,%d4
	jcc .L891
	move.l -24(%a5),%a0
	move.w #144,12(%a0)
	subq.l #7,%d0
	jeq .L891
	move.w #11457,14(%a0)
	move.l -20(%a5),%d0
	moveq #8,%d3
	cmp.l %d0,%d3
	jcc .L891
	move.l -24(%a5),%a0
	move.w #260,16(%a0)
	moveq #9,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w #36,18(%a0)
	move.l -20(%a5),%d0
	moveq #10,%d1
	cmp.l %d0,%d1
	jcc .L891
	move.l -24(%a5),%a0
	move.w #256,20(%a0)
	moveq #11,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #512,22(%a0)
	move.l -20(%a5),%d0
	move.l -24(%a5),%a0
	move.l 20(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #12,%d4
	cmp.l %d0,%d4
	jcc .L891
	move.w #288,24(%a0)
	moveq #13,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w %d1,26(%a0)
	moveq #14,%d1
	cmp.l %d0,%d1
	jeq .L891
	move.w #290,28(%a0)
	moveq #15,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w 22(%a5),30(%a0)
	move.l %d2,%d3
	clr.w %d3
	swap %d3
	move.w %d3,%d1
	moveq #16,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w #292,32(%a0)
	moveq #17,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %d3,34(%a0)
	moveq #18,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #294,36(%a0)
	moveq #19,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %d2,%a1
	move.w %d2,38(%a0)
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #296,40(%a0)
	moveq #21,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %d1,42(%a0)
	moveq #22,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #298,44(%a0)
	moveq #23,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %d2,46(%a0)
	moveq #24,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #300,48(%a0)
	moveq #25,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %d1,50(%a0)
	moveq #26,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #302,52(%a0)
	moveq #27,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %d2,54(%a0)
	moveq #28,%d2
	cmp.l %d0,%d2
	jeq .L891
	move.w #304,56(%a0)
	moveq #29,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w %d1,58(%a0)
	moveq #30,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w #306,60(%a0)
	moveq #31,%d2
	cmp.l %d0,%d2
	jeq .L891
	move.w %a1,62(%a0)
	moveq #32,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #308,64(%a0)
	moveq #33,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %d1,66(%a0)
	moveq #34,%d2
	cmp.l %d0,%d2
	jeq .L891
	move.w #310,68(%a0)
	moveq #35,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w %a1,70(%a0)
	moveq #36,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w #312,72(%a0)
	moveq #37,%d2
	cmp.l %d0,%d2
	jeq .L891
	move.w %d1,74(%a0)
	moveq #38,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w #314,76(%a0)
	moveq #39,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w %a1,78(%a0)
	moveq #40,%d2
	cmp.l %d0,%d2
	jeq .L891
	move.w #316,80(%a0)
	moveq #41,%d3
	cmp.l %d0,%d3
	jeq .L891
	move.w %d1,82(%a0)
	moveq #42,%d4
	cmp.l %d0,%d4
	jeq .L891
	move.w #318,84(%a0)
	moveq #43,%d1
	cmp.l %d0,%d1
	jeq .L891
	move.w %a1,86(%a0)
	moveq #44,%d0
	move.l %d0,-16(%a5)
	moveq #44,%d1
	move.l %d1,-12(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea -60(%a5)
	lea f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List12colour_moves,%a2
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
	jls .L891
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #258,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 2(%a1,%d0.l),%a3
	clr.w (%a3)
	move.l %a0,%d2
	addq.l #2,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 4(%a1,%d0.l),%a3
	move.w #146,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 6(%a1,%d0.l),%a3
	move.w #56,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 8(%a1,%d0.l),%a3
	move.w #148,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 10(%a1,%d0.l),%a3
	move.w #184,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 12(%a1,%d0.l),%a3
	move.w #264,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 14(%a1,%d0.l),%a3
	clr.w (%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 16(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (9,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 18(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	move.l -24(%a5),%a1
	lea (10,%a0),%a3
	cmp.l %a3,%d1
	jls .L891
	lea 20(%a1,%d0.l),%a3
	move.w #224,(%a3)
	lea (11,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 22(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (12,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 24(%a1,%d0.l),%a3
	move.w #226,(%a3)
	lea (13,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 26(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (14,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 28(%a1,%d0.l),%a3
	move.w #228,(%a3)
	lea (15,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 30(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (16,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 32(%a1,%d0.l),%a3
	move.w #230,(%a3)
	lea (17,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 34(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (18,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 36(%a1,%d0.l),%a3
	move.w #232,(%a3)
	lea (19,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 38(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (20,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 40(%a1,%d0.l),%a3
	move.w #234,(%a3)
	lea (21,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 42(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (22,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 44(%a1,%d0.l),%a3
	move.w #236,(%a3)
	lea (23,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 46(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (24,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 48(%a1,%d0.l),%a3
	move.w #238,(%a3)
	lea (25,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 50(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (26,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 52(%a1,%d0.l),%a3
	move.w #240,(%a3)
	lea (27,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 54(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (28,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 56(%a1,%d0.l),%a3
	move.w #242,(%a3)
	lea (29,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 58(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (30,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 60(%a1,%d0.l),%a3
	move.w #244,(%a3)
	lea (31,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 62(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (32,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 64(%a1,%d0.l),%a3
	move.w #246,(%a3)
	lea (33,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 66(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (34,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 68(%a1,%d0.l),%a3
	move.w #248,(%a3)
	lea (35,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 70(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (36,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 72(%a1,%d0.l),%a3
	move.w #250,(%a3)
	lea (37,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 74(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (38,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 76(%a1,%d0.l),%a3
	move.w #252,(%a3)
	lea (39,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 78(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (40,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 80(%a1,%d0.l),%a3
	move.w #254,(%a3)
	lea (41,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 82(%a1,%d0.l),%a1
	clr.w (%a1)
	lea (42,%a0),%a1
	move.l %a1,-16(%a5)
	move.l -20(%a5),%d1
	cmp.l %a1,%d1
	jls .L891
	move.l -24(%a5),%a1
	lea 84(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (43,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 86(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (44,%a0),%a1
	cmp.l %a1,%d1
	jls .L891
	move.l -24(%a5),%a1
	lea 88(%a1,%d0.l),%a3
	move.w #-8191,(%a3)
	lea (45,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 90(%a1,%d0.l),%a1
	move.w #-256,(%a1)
	move.l -20(%a5),%d1
	lea (46,%a0),%a1
	cmp.l %a1,%d1
	jls .L891
	move.l -24(%a5),%a1
	lea 92(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (47,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 94(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (48,%a0),%a1
	cmp.l %a1,%d1
	jls .L891
	move.l -24(%a5),%a1
	lea 96(%a1,%d0.l),%a3
	move.w #-8143,(%a3)
	lea (49,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 98(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	lea (50,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 100(%a1,%d0.l),%a3
	move.w #272,(%a3)
	lea (51,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 102(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (52,%a0),%a1
	cmp.l %a1,%d1
	jls .L891
	move.l -24(%a5),%a1
	lea 104(%a1,%d0.l),%a3
	move.w #258,(%a3)
	lea (53,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 106(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (54,%a0),%a1
	cmp.l %a1,%d1
	jls .L891
	move.l -24(%a5),%a1
	lea 108(%a1,%d0.l),%a3
	move.w #146,(%a3)
	lea (55,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
	lea 110(%a1,%d0.l),%a1
	move.w #56,(%a1)
	move.l -20(%a5),%d1
	lea (56,%a0),%a1
	cmp.l %a1,%d1
	jls .L891
	move.l -24(%a5),%a1
	lea 112(%a1,%d0.l),%a3
	move.w #148,(%a3)
	lea (57,%a0),%a3
	cmp.l %d1,%a3
	jcc .L891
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
	jls .L891
	move.l -24(%a5),%a1
	lea 116(%a1,%d0.l),%a3
	move.w #264,(%a3)
	lea (59,%a0),%a3
	cmp.l %d2,%a3
	jcc .L891
	lea 118(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	move.l -20(%a5),%d2
	lea (60,%a0),%a1
	cmp.l %a1,%d2
	jls .L891
	move.l -24(%a5),%a1
	lea 120(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (61,%a0),%a3
	cmp.l %d2,%a3
	jcc .L891
	lea 122(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	tst.l %d3
	jne .L1009
	lea (62,%a0),%a0
.L894:
	move.l -20(%a5),%d1
	cmp.l %a0,%d1
	jls .L891
	move.l -24(%a5),%a1
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #-7887,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 2(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
	lea 4(%a1,%d0.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L891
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
	jls .L891
	move.l -24(%a5),%a0
	move.l %d0,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a3
	move.w #-7631,(%a3)
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L891
	lea 2(%a0,%d1.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L891
	lea 4(%a0,%d1.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L891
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
	jls .L891
	move.l -24(%a5),%a0
	move.l %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w #-7375,(%a2)
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L891
	lea 2(%a0,%d0.l),%a2
	move.w #-2,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L891
	lea 4(%a0,%d0.l),%a2
	move.w #272,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L891
	lea 6(%a0,%d0.l),%a0
	clr.w (%a0)
	move.l -20(%a5),%a1
	move.l %d1,%a0
	addq.l #4,%a0
	cmp.l %a0,%a1
	jls .L891
	move.l -24(%a5),%a0
	lea 8(%a0,%d0.l),%a2
	move.w #-7167,(%a2)
	addq.l #2,%d2
	cmp.l %a1,%d2
	jcc .L891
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
	jls .L891
	move.l -24(%a5),%a0
	lea 12(%a0,%d0.l),%a2
	move.w #256,(%a2)
	move.l %d1,%d2
	addq.l #7,%d2
	cmp.l %a1,%d2
	jcc .L891
	lea 14(%a0,%d0.l),%a0
	move.w %d3,(%a0)
	addq.l #8,%d1
	move.l %d1,-16(%a5)
	cmp.l -20(%a5),%d1
	jcc .L891
	move.w #16,%a0
	add.l %d0,%a0
	add.l -24(%a5),%a0
	move.w #-1,(%a0)
	move.l -16(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-16(%a5)
	cmp.l -20(%a5),%d0
	jcc .L891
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
.L890:
.L887:
	move.l 8(%a5),%a0
	move.b #2,17(%a0)
	movem.l -92(%a5),#3132
	unlk %a5
	rts
.L1009:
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
.L895:
	addq.l #1,%d4
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	cmp.l %d2,%a0
	jcc .L891
	lea (-6,%a1),%a3
	move.w -64(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L891
	lea (-4,%a1),%a3
	move.w %d5,(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L891
	lea (-2,%a1),%a3
	move.w -62(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L891
	move.w %d1,(%a1)
	addq.l #4,%a0
	add.l -68(%a5),%d1
	addq.l #8,%a1
	cmp.l %d3,%d4
	jne .L895
	jra .L894
.L891:
	pea g_anon_87c472271103e395775038917b300694_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List3new, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List3new
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1011:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1012
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1012
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1015
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1015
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
.L1012:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1015:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_26
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note
	.section	.text.f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes, @function
f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a5
	move.l 72(%sp),%a2
	move.l 76(%sp),%d3
.L1019:
	tst.w 20(%a5)
	jne .L1018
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
.L1022:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1039
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1040
	moveq #1,%d2
.L1024:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1027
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
	jhi .L1041
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1027
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1027
	clr.l %d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1029
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1027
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
	jhi .L1029
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1034
	sub.l %a0,%a0
.L1030:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1031
	moveq #1,%d0
.L1031:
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
	jeq .L1022
.L1021:
.L1018:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1034:
	move.w %d1,%a0
	jra .L1030
.L1040:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1024
.L1039:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1029:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_27
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1041:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1027:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
.L1043:
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER,%a2
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1187
	cmp.w #1,%d0
	jls .L1188
	subq.w #1,%d0
.L1050:
	move.w %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44
	clr.w %d2
.L1046:
	tst.l %a2
	jeq .L1052
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4,%d3
	moveq #3,%d1
	cmp.l %d3,%d1
	jcc .L1053
	move.b 3(%a2),%d7
	clr.l %d0
	move.b %d7,%d0
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46,%d1
	jne .L1189
	clr.l %d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1056
	move.l %d0,%a3
	subq.l #1,%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1069
	move.w #3,%a3
.L1069:
	sub.l %a6,%a6
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50,%a5
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,%a4
.L1070:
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
	jne .L1071
	move.b 33(%a5),%d0
	jeq .L1073
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1076
	move.b %d6,34(%a5)
.L1073:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1190
.L1079:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1070
.L1182:
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46,%d1
.L1056:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
.L1052:
	move.l #3,68(%sp)
	move.l #2,72(%sp)
	clr.l 76(%sp)
	clr.l 80(%sp)
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+16,%a1
	clr.w %d4
	sub.l %a6,%a6
	clr.l %d6
.L1080:
	lea (14,%a1),%a0
	move.w 12(%a1),%d3
	jne .L1083
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%a0
	jeq .L1082
	subq.l #1,%d6
	jeq .L1082
	move.w 26(%a1),%d3
	jeq .L1082
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d6
.L1084:
	move.l 68(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d7
	lsl.l %d0,%d7
	move.w 8(%a0),%d0
	cmp.w %d3,%d0
	jcc .L1119
.L1197:
	tst.w %d0
	jeq .L1119
	cmp.w #1,%d0
	jeq .L1191
	cmp.w 10(%a0),%d0
	jeq .L1192
.L1110:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d7,%d4
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%a1
	jeq .L1082
.L1081:
	moveq #2,%d1
	cmp.l %d6,%d1
	jne .L1080
.L1082:
	tst.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	jeq .L1085
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50,%a0
	clr.l %d0
.L1086:
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%a4
.L1088:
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
	jne .L1089
	move.l -26(%a0),%a2
	tst.l %a2
	jeq .L1089
	btst #0,-3(%a0)
	jeq .L1090
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1193
	or.w %d3,%d2
.L1089:
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202,%a0
	jne .L1088
.L1085:
	tst.w %d2
	jeq .L1087
	move.w %d2,14676118
.L1087:
	clr.w %d3
	cmp.w %a6,%d3
	jeq .L1101
	move.w %a6,%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1101:
	not.w %d2
	and.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%d2
	move.w %a6,%d0
	or.w %d2,%d0
	move.w %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L1188:
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28
	jne .L1194
	tst.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42
	jne .L1195
.L1051:
	move.l %d1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1046
.L1192:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1183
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
	jhi .L1117
	tst.l %d0
	jeq .L1196
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a3
	add.l #14676128,%a3
	move.l %a2,(%a3)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1110
.L1083:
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
	jcs .L1197
.L1119:
	or.w %d7,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1198
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.b #1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+85(%d0.l*2)
	move.w 8(%a0),%d0
	jeq .L1110
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1110
.L1191:
	move.l (%a0),%a3
	lea (4,%a0),%a2
	move.l (%a2),%a4
	moveq #3,%d3
	cmp.l %a4,%d3
	jcc .L1183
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
	jhi .L1117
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
	jcc .L1183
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
	jcc .L1199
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
	jra .L1110
.L1189:
	tst.b %d7
	jeq .L1056
	move.l %d0,%d5
	moveq #4,%d6
	cmp.l %d5,%d6
	jcc .L1058
	moveq #4,%d5
.L1058:
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+70,%a3
	clr.l %d4
	lea f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes,%a4
.L1059:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1060
.L1201:
	move.b 13(%a3),%d0
	jeq .L1062
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1065
	move.b %d6,14(%a3)
.L1062:
	move.w (%a3),%d0
	jeq .L1200
.L1068:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1182
.L1186:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1201
.L1060:
	move.b %d0,%d7
	subq.b #1,%d7
	move.b %d7,12(%a3)
	cmp.b #1,%d0
	jne .L1063
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1202:
	move.w (%a3),%d0
	jne .L1068
	jra .L1200
.L1187:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1050
	moveq #64,%d0
	move.w %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1046
.L1195:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1046
.L1194:
	and.w #-9,%d2
	tst.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42
	jeq .L1051
	jra .L1195
.L1200:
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
	jne .L1186
	jra .L1182
.L1190:
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1070
	jra .L1182
.L1063:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1202
.L1071:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1074
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1203:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1079
	jra .L1190
.L1065:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1067
	move.w #256,%d0
.L1067:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1202
.L1074:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1203
.L1090:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1204
	lea (36,%a1),%a4
.L1095:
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
	btst #0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+203
	jeq .L1096
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1096:
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
.L1099:
	btst #0,(%a3)
	jeq .L1100
	clr.b (%a3)
	move.w %a6,%d1
	or.w %d3,%d1
	move.w %d1,%a6
.L1100:
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202,%a0
	jeq .L1085
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%a4
	jra .L1088
.L1193:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1095
.L1204:
.L1094:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+203
	jne .L1205
.L1098:
	cmp.w %d1,%d7
	jeq .L1099
.L1208:
	lsl.l #4,%d6
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
	jra .L1099
.L1076:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1206
	add.w #-256,%d0
.L1207:
	move.w %d0,24(%a5)
	jra .L1203
.L1206:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1207
.L1205:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1099
	jra .L1208
.L1198:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_5
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1199:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1053:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1196:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_4
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1183:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1117:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1210:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1211
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1209
	btst #0,184(%a0)
	jeq .L1217
.L1212:
.L1209:
	move.l (%sp)+,%d2
	rts
.L1217:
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
.L1211:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1219:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1220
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
	jeq .L1221
	clr.l %d1
.L1222:
	cmp.l %a0,%d0
	jls .L1226
	addq.l #1,%d1
	clr.l %d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1222
.L1221:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1227
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1236
	clr.l %d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1227
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1220:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1236:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1227:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1226:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_25
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5count, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5count:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%d0
.L1238:
	moveq #9,%d1
	move.l %d0,%a0
	cmp.l 94(%a0),%d1
	jcc .L1239
	move.l %d0,%a1
	move.l 90(%a0),%a0
	move.b 9(%a0),%d1
	jne .L1253
	clr.l %d1
	clr.l %d4
.L1240:
	move.l %d4,%d0
	movem.l (%sp)+,#28
	rts
.L1253:
	clr.l %d2
	move.b %d1,%d2
	cmp.b #63,%d1
	jhi .L1254
	lea (430,%a1),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	clr.l %d4
	move.l #-431,%d3
	sub.l %d0,%d3
.L1243:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	move.l %d3,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jeq .L1255
.L1244:
	cmp.l %a0,%d2
	jne .L1243
.L1256:
	clr.l %d1
.L1245:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jeq .L1240
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jne .L1245
	jra .L1240
.L1255:
	cmp.b #1,-64(%a0)
	seq %d1
	extb.l %d1
	sub.l %d1,%d4
	cmp.l %a0,%d2
	jne .L1243
	jra .L1256
.L1239:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1254:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_1_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5count, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5count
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
.L1258:
	move.b (%a0),%d0
	jeq .L1264
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	clr.l %d0
.L1260:
	cmp.l %a2,%d1
	jhi .L1262
	cmp.l %d0,%d3
	jeq .L1262
	cmp.b (%a0),%d2
	jeq .L1268
.L1263:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1260
.L1264:
	clr.w %d0
.L1259:
	move.l 32(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1084
	addq.l #8,%sp
	rts
.L1268:
	cmp.b 1(%a0),%d4
	jne .L1263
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
.L1262:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person:
	link.w %a5,#-40
	movem.l #16176,-(%sp)
	move.l 12(%a5),%a1
	move.l 16(%a5),%d1
.L1270:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1271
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
	jhi .L1318
	cmp.l %d1,%d3
	jls .L1271
	tst.l -40(%a5)
	jeq .L1269
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a0),%d2
	move.l 8(%a0),-22(%a5)
	move.l 12(%a0),-32(%a5)
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1319
	cmp.w #16,%d3
	jhi .L1320
.L1278:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1321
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
	jle .L1280
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1280
	move.l 8(%a5),%a0
	move.l 4088(%a0),-36(%a5)
	moveq #39,%d6
	cmp.l -36(%a5),%d6
	jcs .L1280
	move.l -40(%a5),%a3
	move.b 4(%a3),%d7
	move.w %d7,%a0
	cmp.b #30,%d7
	jls .L1281
	move.w #30,%a0
.L1281:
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
.L1280:
	move.l -40(%a5),%a3
	tst.b (%a3)
	jne .L1322
.L1276:
.L1269:
	movem.l -72(%a5),#3324
	unlk %a5
	rts
.L1320:
	moveq #16,%d3
	jra .L1278
.L1319:
	moveq #8,%d3
	jra .L1278
.L1322:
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
	jeq .L1323
.L1283:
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
.L1286:
	move.w %a1,%d6
	cmp.b #1,%d6
	jeq .L1324
.L1287:
	clr.l %d6
	move.w 10(%a2),%d6
	move.l %d6,%a1
	move.w #16,%a2
.L1288:
	move.l %a1,%d7
	muls.l -36(%a5),%d7
	move.l %a2,%d6
	lsr.l %d6,%d7
	move.l %d7,%a1
	tst.b %d0
	jne .L1289
	moveq #1,%d0
.L1289:
	tst.b %d1
	jne .L1290
	and.l #255,%d0
	subq.l #1,%d0
	cmp.l %d0,%a1
	jcc .L1292
	move.l %a1,%d0
.L1292:
	move.l %d2,%d1
	subq.l #6,%d1
	moveq #1,%d6
	cmp.l %d1,%d6
	jcc .L1296
	move.l -40(%a5),%a3
	clr.l %d1
	move.b 6(%a3),%d1
	lsl.l #8,%d1
	or.b 7(%a3),%d1
	add.l %a0,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jcc .L1294
	clr.l %d1
	move.b (%a3,%d0.l),%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1296
	move.l -40(%a5),%a3
	clr.l %d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1298
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d6
	cmp.l %d1,%d6
	jcc .L1298
	moveq #15,%d7
	cmp.l %d2,%d7
	jcc .L1325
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
	jhi .L1326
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
	jhi .L1302
	move.l -32(%a5),%d6
	sub.l -36(%a5),%d6
	move.l %d1,%d7
	add.l %d7,%d7
	move.l %d7,%a0
	add.l %d1,%a0
	cmp.l %d6,%a0
	jhi .L1302
	cmp.l %a1,%d0
	jhi .L1304
	move.l %a1,%a0
	sub.l %d0,%a0
	move.l %d1,%d6
	lsl.l #2,%d6
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l %a0,%a1
	jhi .L1304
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
	jeq .L1327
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
	jhi .L1310
.L1329:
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
	jls .L1308
	moveq #2,%d1
.L1308:
	move.w %d4,%d6
	and.w #-16,%d6
	cmp.w -26(%a5),%d6
	jge .L1269
	move.w %d4,%a1
	lea (15,%a1),%a1
	move.w %a1,%d6
	asr.w #4,%d6
	add.w %d6,%d1
	move.w %d1,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1269
	move.l 8(%a5),%a3
	move.l 4088(%a3),%a1
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L1269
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
.L1324:
	move.l (%a2),%a1
	move.l %a1,%d7
	lsr.l #4,%d7
	move.l %d7,%a1
	move.w #20,%a2
	jra .L1288
.L1323:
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
	jne .L1283
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1283
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1283
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1328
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
	jne .L1287
	jra .L1324
.L1327:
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
	jls .L1329
.L1310:
	move.w -32(%a5),%d1
	move.w %a0,%d5
	jra .L1308
.L1290:
	and.w #255,%d0
	move.w %a1,%d7
	and.l #0xFFFF,%d7
	divu.w %d0,%d7
	move.l %d7,%d0
	swap %d0
	and.l #65535,%d0
	jra .L1292
.L1302:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_9
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1326:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_29
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1328:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1304:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1271:
	pea g_anon_e573a9a45656327fdadd32a7a4f14b36_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1321:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1318:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1325:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1298:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1294:
	pea g_anon_e573a9a45656327fdadd32a7a4f14b36_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1296:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person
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
.L1331:
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L1332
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
	jhi .L1350
	sub.l %a3,%a1
	cmp.l %d2,%a1
	jcs .L1336
	move.l %d2,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	move.l %a0,%d3
	lsl.l #2,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	cmp.l %a1,%a0
	jhi .L1336
	tst.l %d0
	jeq .L1337
	tst.b %d1
	jeq .L1351
	move.l 32(%sp),%a0
	move.l %a0,%d2
	add.l %d0,%d2
	sub.l %a1,%a1
.L1340:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d1,%d0
	jcc .L1342
	and.l #255,%d0
	add.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1340
.L1353:
	tst.l %a1
	jeq .L1352
	move.l %a1,%d0
	subq.l #1,%d0
.L1337:
	movem.l (%sp)+,#3084
	rts
.L1342:
	move.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1340
	jra .L1353
.L1352:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1337
.L1351:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1336:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1350:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1332:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board:
	lea (-104,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 152(%sp),%a4
	move.l 156(%sp),%a5
	move.b 163(%sp),102(%sp)
	move.b 167(%sp),%d3
.L1355:
	move.b (%a5),%d2
	cmp.b #1,%d2
	jls .L1533
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1534
	cmp.l %d6,%d1
	jne .L1535
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1356:
	cmp.b #4,%d2
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1357
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L1360
	move.l 12(%a4),%d4
	clr.l %d5
.L1359:
	addq.l #1,%d5
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #4628,14676056
	add.l %a3,%d4
	cmp.l %d7,%d5
	jne .L1359
.L1360:
	move.w %a2,%d4
	move.b %d4,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1357:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
.L1361:
	move.l (%a2),%d0
	move.l 14675972,%d4
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1361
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
	jeq .L1362
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1363
	subq.l #1,%d6
	jeq .L1364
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen7buttons
	lea (20,%sp),%sp
	tst.l %d7
	jne .L1689
	move.l #-2147483648,%d0
.L1365:
	cmp.l 180(%a4),%d0
	jeq .L1375
.L1373:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1373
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
	jls .L1690
.L1375:
	lea (12,%a4),%a0
	move.l %a0,98(%sp)
.L1374:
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
.L1393:
	move.l (%a5),%a4
	move.l 4(%a5),%d2
	cmp.l 78(%sp),%a6
	seq %d3
	neg.b %d3
	tst.b 74(%sp)
	jne .L1394
	and.b 82(%sp),%d3
	tst.l %d2
	jne .L1691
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
	jne .L1399
.L1400:
	addq.l #1,%a6
	addq.l #8,%a5
	moveq #15,%d0
	add.l %d0,58(%sp)
	addq.l #4,%a3
	moveq #4,%d1
	cmp.l %a6,%d1
	jne .L1393
	move.l 62(%sp),%a4
	move.b 54(%sp),%d7
	and.b #1,%d7
	move.b %d7,54(%sp)
	lea (200,%a4),%a3
	clr.l %d2
	move.l 94(%sp),%a6
	move.l %a4,%a5
.L1404:
	cmp.l 50(%sp),%d2
	jcc .L1542
	move.b (%a6,%d2.l),%d3
	cmp.b 66(%sp),%d3
	seq %d0
	neg.b %d0
	and.b 54(%sp),%d0
	move.w %d0,%a0
	and.l #255,%d3
	cmp.b #2,102(%sp)
	jeq .L1692
	move.w %a0,%d4
	tst.b %d4
	jeq .L1543
	move.l #768,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d6
.L1405:
	cmp.l (%a3),%d4
	jne .L1414
.L1431:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d4
	cmp.l %d2,%d4
	jne .L1404
.L1363:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (104,%sp),%sp
	rts
.L1533:
	clr.l %d6
	move.w #1,%a2
	jra .L1356
.L1362:
	move.l 2(%a5),%d4
	move.l 6(%a5),%d2
	move.l 10(%a5),54(%sp)
	moveq #5,%d0
	cmp.l 54(%sp),%d0
	jcs .L1693
	cmp.b #3,102(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,102(%sp)
	and.l #255,%d3
	move.l %d3,78(%sp)
	tst.l %d2
	jne .L1694
.L1537:
	move.l #-2147483648,%d0
.L1370:
	moveq #3,%d1
	move.l %d1,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d1
	not.b %d1
	clr.b %d7
	move.l %d4,%a5
.L1498:
	lea (%a4,%d1.l),%a1
	cmp.l (%a1),%d0
	jne .L1501
.L1508:
	cmp.l 54(%sp),%a6
	jeq .L1363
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
	jne .L1695
	clr.l %d4
.L1495:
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
	jeq .L1508
	jra .L1501
.L1694:
	move.l %d4,%a0
	move.l %d2,%a1
	add.l %d4,%a1
	move.l %d2,%d0
.L1497:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a1,%a0
	jne .L1497
	bset #31,%d0
	moveq #3,%d1
	move.l %d1,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d1
	not.b %d1
	clr.b %d7
	move.l %d4,%a5
	jra .L1498
.L1501:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1501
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
	jhi .L1508
	move.l %d0,(%a1)
	tst.b %d7
	jeq .L1502
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L1503
.L1506:
	tst.l %a6
	jeq .L1696
	move.l 40(%a4),%a0
	tst.l %a0
	jeq .L1697
	moveq #2,%d4
	cmp.l %a0,%d4
	jcc .L1515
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
	jhi .L1429
	sub.l %d0,%a0
	cmp.w #399,%a0
	jls .L1429
	move.w 52(%sp),%d1
	subq.w #5,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	pea 6.w
	pea (%a1,%d0.l)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen4icon
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jcc .L1381
	move.l %d3,%a0
	move.b 1(%a0),%d4
	clr.l %d5
	move.b %d4,%d5
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1382
	subq.l #4,%d1
	cmp.l %d5,%d1
	jcs .L1385
	move.l %d5,%d0
	add.l %d0,%d0
	add.l %d5,%d0
	lsl.l #2,%d0
	add.l %d5,%d0
	cmp.l %d1,%d0
	jhi .L1385
	tst.l %d2
	jne .L1698
	move.w #1,%a3
.L1517:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1508
.L1364:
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen7buttons
	move.l %d6,82(%sp)
	lea (20,%sp),%sp
	moveq #6,%d7
	cmp.l %d6,%d7
	jcs .L1699
	addq.b #1,%d3
	move.b %d3,82(%sp)
	lea (10,%a3),%a3
	moveq #3,%d7
	moveq #3,%d0
	move.l %d0,50(%sp)
	clr.b 69(%sp)
	move.l %d6,54(%sp)
	move.l %a4,%a6
.L1368:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 54(%sp),%a0
	jcc .L1551
.L1700:
	move.l %d7,%d1
	subq.l #2,%d1
	move.l -10(%a3),%a5
	move.l -6(%a3),%d2
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d2
	jne .L1455
	tst.b %d0
	jne .L1456
	move.l #-2147483648,%d0
	moveq #3,%d6
	clr.b 69(%sp)
.L1454:
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jne .L1467
.L1483:
	moveq #11,%d0
	add.l %d0,50(%sp)
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d1
	cmp.l %d7,%d1
	jeq .L1363
.L1680:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 54(%sp),%a0
	jcs .L1700
.L1551:
	move.l #-2147483648,%d0
	moveq #3,%d6
	clr.l %d2
	move.w #1,%a5
	clr.b 69(%sp)
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1483
.L1467:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1467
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
	jhi .L1483
	move.l %d0,(%a1)
	tst.b 69(%sp)
	jeq .L1701
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L1702
.L1479:
	moveq #5,%d6
.L1486:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jcc .L1381
	move.l 74(%sp),%a0
	move.b 1(%a0),%d3
	clr.l %d4
	move.b %d3,%d4
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1382
	subq.l #4,%d1
	cmp.l %d4,%d1
	jcs .L1385
	move.l %d4,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	cmp.l %d1,%d0
	jhi .L1385
	tst.l %d2
	jne .L1703
	move.w #1,%a5
.L1489:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1719:
	moveq #11,%d0
	add.l %d0,50(%sp)
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d1
	cmp.l %d7,%d1
	jne .L1680
	jra .L1363
.L1455:
	cmp.b #32,(%a5)
	jeq .L1457
	tst.b %d0
	jeq .L1704
	cmp.b #3,102(%sp)
	jeq .L1705
	cmp.l 62(%sp),%d1
	jcs .L1472
	clr.l %d0
	clr.b 69(%sp)
.L1463:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d4
.L1465:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1465
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1464:
	moveq #4,%d6
.L1707:
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1483
	jra .L1467
.L1456:
	cmp.b #3,102(%sp)
	jeq .L1706
	cmp.l 62(%sp),%d1
	jcs .L1472
	move.l #-1073741824,%d0
	clr.b 69(%sp)
	moveq #4,%d6
	jra .L1707
.L1535:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1356
.L1534:
	move.w #3,%a2
	jra .L1356
.L1701:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L1486
	muls.l 50(%sp),%d3
	add.l 12(%a6),%d3
	clr.l %d4
.L1485:
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jeq .L1486
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jne .L1485
	jra .L1486
.L1502:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L1506
	muls.l 50(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1510:
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jeq .L1506
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jne .L1510
	jra .L1506
.L1693:
	moveq #5,%d5
	move.l %d5,54(%sp)
	cmp.b #3,102(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,102(%sp)
	and.l #255,%d3
	move.l %d3,78(%sp)
	tst.l %d2
	jeq .L1537
	jra .L1694
.L1699:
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
	jra .L1368
.L1689:
	move.l %a3,%a0
	lea (%a3,%d7.l),%a1
	move.l %d7,%d0
.L1372:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1372
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1373
	jra .L1375
.L1399:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1399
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
	jhi .L1400
	move.l %d1,(%a3)
	tst.b %d4
	jne .L1708
	tst.b %d3
	jeq .L1709
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L1445
.L1446:
	move.b #4,103(%sp)
.L1436:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jcc .L1381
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
	jhi .L1382
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L1385
	cmp.l %d0,%d1
	jcs .L1385
	tst.l %d2
	jne .L1710
	moveq #1,%d0
.L1437:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1400
.L1414:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1414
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
	jhi .L1431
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
	jeq .L1415
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L1416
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L1711
.L1417:
	cmp.l 50(%sp),%d2
	jcc .L1431
	move.l 36(%a5),%a0
	move.l 40(%a5),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1428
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
	jhi .L1429
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1429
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen4icon
	lea (16,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d4
	cmp.l %d2,%d4
	jne .L1404
	jra .L1363
.L1711:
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
.L1426:
	move.l %d5,%d2
	addq.l #1,%d5
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	bftst %d2{#29:#3}
	jne .L1546
	move.w #1018,%d0
.L1427:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a4,%d4
	cmp.l %d7,%d5
	jne .L1426
	move.l 82(%sp),%d2
	jra .L1417
.L1416:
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
.L1423:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d7,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1545
	move.w #778,%d0
.L1424:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d2,14676056
	add.l %a4,%d4
	addq.l #1,%d7
	cmp.l %d6,%d7
	jne .L1423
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L1417
	jra .L1711
.L1705:
	cmp.l 78(%sp),%a0
	jeq .L1712
.L1471:
	move.l 62(%sp),%d3
	cmp.l %d3,%d1
	jls .L1474
	move.l %d1,%d3
.L1474:
	move.l %a3,%a1
	move.l 54(%sp),%d4
	move.b 82(%sp),%d5
.L1475:
	cmp.l %d1,%d3
	jeq .L1676
	cmp.l %d1,%d4
	jeq .L1477
	move.l 4(%a1),%d0
	jeq .L1675
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1676
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d5,%d1
	jne .L1475
	move.l #536870912,%d0
	move.b #1,69(%sp)
.L1462:
	tst.l %d2
	jne .L1463
	or.l #-1073741824,%d0
	moveq #4,%d6
	jra .L1707
.L1706:
	cmp.l 78(%sp),%a0
	jne .L1471
	move.l #-536870912,%d0
	move.b #1,69(%sp)
	moveq #4,%d6
	jra .L1707
.L1690:
	move.l %d0,180(%a4)
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L1376
.L1380:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1713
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
.L1378:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jcc .L1381
	move.l %d4,%a0
	move.b 1(%a0),%d5
	clr.l %d3
	move.b %d5,%d3
	move.l %d3,62(%sp)
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1382
	subq.l #4,%d1
	cmp.l 62(%sp),%d1
	jcs .L1385
	move.l 62(%sp),%d0
	add.l %d0,%d0
	add.l 62(%sp),%d0
	lsl.l #2,%d0
	add.l 62(%sp),%d0
	cmp.l %d1,%d0
	jhi .L1385
	tst.l %d7
	jeq .L1538
	addq.l #4,%a0
	move.l %a0,90(%sp)
	move.l %a3,%d3
	add.l %d7,%d3
	tst.b %d5
	jeq .L1438
	move.l %a4,86(%sp)
	move.l 90(%sp),%a4
	move.l %a5,90(%sp)
	move.l %d4,%a5
.L1388:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1389
	clr.l %d1
	move.b %d0,%d1
	clr.l %d4
	move.b (%a4,%d1.l),%d4
	lea (%a6,%d4.l),%a0
	cmp.l %a0,%d6
	jcs .L1674
	tst.b %d0
	jne .L1714
.L1391:
	addq.l #1,%a3
	lea 1(%a6,%d4.l),%a6
	cmp.l %d3,%a3
	jne .L1388
.L1674:
	move.l 86(%sp),%a4
	move.l 90(%sp),%a5
	move.l %a6,%d1
	and.l #15,%d1
.L1386:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1738:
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
	jra .L1393
.L1542:
	move.l #-2147483648,%d4
	clr.l %d3
	moveq #1,%d6
	sub.l %a0,%a0
	cmp.l (%a3),%d4
	jeq .L1431
	jra .L1414
.L1692:
	cmp.l 78(%sp),%d2
	seq %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L1715
	move.l %d3,%d4
	tst.b %d0
	jne .L1410
	or.l #-2147482880,%d4
	moveq #1,%d6
	cmp.l (%a3),%d4
	jeq .L1431
	jra .L1414
.L1543:
	move.l #256,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d6
	jra .L1405
.L1546:
	move.w #778,%d0
	jra .L1427
.L1545:
	move.w #1018,%d0
	jra .L1424
.L1394:
	cmp.l 86(%sp),%a6
	seq %d4
	neg.b %d4
	and.b 82(%sp),%d3
	tst.l %d2
	jne .L1396
	clr.l %d0
.L1397:
	tst.b %d4
	jeq .L1541
	move.l #1073741824,%d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a3),%d1
	jeq .L1400
	jra .L1399
.L1715:
	move.l %d3,%d4
	tst.b %d0
	jeq .L1411
	or.w #256,%d4
.L1412:
	or.l #-2147482624,%d4
	moveq #2,%d6
.L1716:
	cmp.l (%a3),%d4
	jeq .L1431
	jra .L1414
.L1415:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L1417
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
.L1421:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d7,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d6,%d0
	jne .L1544
	move.w #778,%d0
.L1422:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d2,%d4
	addq.l #1,%d7
	cmp.l %a4,%d7
	jne .L1421
	move.l 86(%sp),%d2
	move.l 90(%sp),%d3
	jra .L1417
.L1544:
	move.w #1018,%d0
	jra .L1422
.L1691:
	clr.b %d4
.L1396:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d0
.L1398:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1397
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1398
	jra .L1397
.L1541:
	clr.l %d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a3),%d1
	jeq .L1400
	jra .L1399
.L1411:
	or.l #-2147483392,%d4
	moveq #1,%d6
	cmp.l (%a3),%d4
	jeq .L1431
	jra .L1414
.L1410:
	or.w #768,%d4
	or.l #-2147482624,%d4
	moveq #2,%d6
	jra .L1716
.L1676:
	clr.l %d0
.L1675:
	clr.b 69(%sp)
	jra .L1462
.L1695:
	move.l %a5,%a0
	lea (%a5,%d1.l),%a1
	move.l %d1,%d4
.L1499:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jeq .L1495
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jne .L1499
	jra .L1495
.L1472:
	move.l %d7,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d4
	move.l 62(%sp),%d3
.L1476:
	move.l 4(%a0),%d0
	jeq .L1675
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1676
	cmp.l %d1,%d3
	jeq .L1676
	lea (10,%a0),%a0
	cmp.l %d1,%d4
	jeq .L1477
	addq.l #1,%d1
	jra .L1476
.L1704:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d0
.L1459:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a1,%a0
	jne .L1459
	bset #31,%d0
	moveq #3,%d6
	clr.b 69(%sp)
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1483
	jra .L1467
.L1703:
	addq.l #4,%a0
	move.l %a0,86(%sp)
	move.l %a5,%d5
	add.l %d2,%d5
	tst.b %d3
	jeq .L1438
	move.l %a5,%a4
	move.w #6,%a5
	move.l %a3,90(%sp)
	move.l %a0,%a3
	move.l %d7,86(%sp)
	move.l %a6,94(%sp)
	move.l 74(%sp),%a6
.L1490:
	move.b (%a4),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1491
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a3,%d1.l),%d2
	lea (%a5,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1717
	tst.b %d0
	jne .L1718
.L1493:
	addq.l #1,%a4
	lea 1(%a5,%d2.l),%a5
	cmp.l %d5,%a4
	jne .L1490
.L1720:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1719
.L1718:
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
	jne .L1490
	jra .L1720
.L1491:
	clr.l %d2
	move.b 4(%a6),%d2
	move.l %a5,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jls .L1493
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
.L1739:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1719
.L1457:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d4
.L1460:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1460
	move.b 69(%sp),%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	tst.b %d0
	jeq .L1721
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d6
	jra .L1707
.L1709:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L1446
	muls.l 58(%sp),%d1
	move.l 62(%sp),%a1
	move.l 12(%a1),%d3
	add.l %d1,%d3
	clr.l %d4
.L1450:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jne .L1549
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	cmp.l %d5,%d4
	jne .L1450
.L1735:
	move.b #4,103(%sp)
	jra .L1436
.L1708:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jne .L1722
	move.b #1,103(%sp)
	jra .L1436
.L1696:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jcc .L1381
	move.l %d5,%a0
	move.b 1(%a0),%d3
	clr.l %d4
	move.b %d3,%d4
	moveq #3,%d0
	cmp.l %d1,%d0
	jcc .L1382
	subq.l #4,%d1
	cmp.l %d4,%d1
	jcs .L1385
	move.l %d4,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	cmp.l %d1,%d0
	jhi .L1385
	tst.l %d2
	jne .L1723
	moveq #1,%d0
.L1523:
	move.l 28(%a4),%d4
	move.w %d4,%d2
	moveq #15,%d1
	lsr.w %d1,%d2
	add.w %d4,%d2
	asr.w #1,%d2
	cmp.w %d2,%d0
	jge .L1529
	move.w %d0,%d2
.L1529:
	move.l 20(%a4),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jle .L1530
	moveq #15,%d5
.L1530:
	tst.w %d2
	jle .L1508
	cmp.w #3,%d0
	jle .L1508
	move.l 12(%a4),%a5
	move.l 24(%a4),%d6
	move.l %d4,%d7
	muls.l %d6,%d7
	move.w %d2,%d3
	lsl.w #1,%d3
	move.w %d7,%a3
	sub.w %d3,%a3
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %d3,%d0
	move.w %d0,14676068
	move.w %a3,14676064
	move.w %a3,14676070
	tst.l %d6
	jeq .L1508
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
.L1531:
	move.l %d5,%d2
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	and.l #6,%d2
	addq.l #1,%d5
	tst.l %d2
	jne .L1566
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %a3,14676048
	move.l %d3,14676052
	move.w %d7,14676056
	add.l %d4,%d3
	cmp.l %d6,%d5
	jne .L1531
	jra .L1508
.L1698:
	addq.l #4,%a0
	move.l %a0,66(%sp)
	add.l %a5,%d2
	tst.b %d4
	jeq .L1438
	move.w #12,%a3
	move.l %d5,74(%sp)
	move.l %a6,58(%sp)
	move.l %d3,%a6
	move.l %a4,62(%sp)
	move.l %a0,%a4
.L1518:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L1519
	clr.l %d1
	move.b %d0,%d1
	clr.l %d3
	move.b (%a4,%d1.l),%d3
	lea (%a3,%d3.l),%a0
	cmp.w #304,%a0
	jhi .L1724
	tst.b %d0
	jne .L1725
.L1521:
	addq.l #1,%a5
	lea 1(%a3,%d3.l),%a3
	cmp.l %d2,%a5
	jne .L1518
.L1726:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1508
.L1725:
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
	jne .L1518
	jra .L1726
.L1519:
	clr.l %d3
	move.b 4(%a6),%d3
	move.l %a3,%d0
	add.l %d3,%d0
	cmp.l #304,%d0
	jls .L1521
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1508
.L1710:
	add.l %a4,%d2
	tst.b %d5
	jeq .L1438
	move.l %a4,%d3
	move.w #6,%a4
	move.l %a5,46(%sp)
	lea (%a1,%a0.l),%a5
	move.l %a3,%d6
	move.l %d3,%a3
.L1439:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1440
	clr.l %d1
	move.b %d0,%d1
	clr.l %d3
	move.b (%a5,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.w #320,%a0
	jhi .L1727
	tst.b %d0
	jne .L1728
.L1442:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d2,%a3
	jne .L1439
.L1729:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1400
.L1728:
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
	jne .L1439
	jra .L1729
.L1440:
	clr.l %d3
	move.b (%a5),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l #320,%d0
	jls .L1442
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1400
.L1712:
	move.l #536870912,%d0
	move.b #1,69(%sp)
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d4
	jra .L1465
.L1702:
	muls.l 50(%sp),%d3
	add.l 12(%a6),%d3
	clr.l %d4
.L1487:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jne .L1560
.L1730:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jeq .L1479
.L1685:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jeq .L1730
.L1560:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %d5,%d4
	jne .L1685
	jra .L1479
.L1503:
	muls.l 50(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1511:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jne .L1563
.L1731:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jeq .L1506
.L1686:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	bftst %d6{#29:#3}
	jeq .L1731
.L1563:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jne .L1686
	jra .L1506
.L1721:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d6
	lea 168(%a6,%d7.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1483
	jra .L1467
.L1713:
	move.l #320,%d6
	clr.l 82(%sp)
	sub.l %a6,%a6
	jra .L1378
.L1714:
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
	jne .L1388
	jra .L1674
.L1376:
	move.l 12(%a4),%d3
	clr.l %d4
.L1379:
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jeq .L1380
	addq.l #1,%d4
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jne .L1379
	jra .L1380
.L1723:
	move.l %d5,%d7
	addq.l #4,%d7
	move.l %a5,%d6
	add.l %d2,%d6
	tst.b %d3
	jeq .L1438
	move.w #6,%a3
	move.l %d4,58(%sp)
	move.l %a6,%d0
	move.l %d5,%a6
	move.l %a4,%d1
	move.l %d7,%a4
	move.l %d1,%d7
	move.l %d0,%d5
.L1524:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1525
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1732
	tst.b %d0
	jne .L1733
.L1527:
	addq.l #1,%a5
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a5
	jne .L1524
	move.l %d5,%a6
	move.l %d7,%a4
	move.l %a3,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.w %d1,%d0
	jra .L1523
.L1733:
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
	jra .L1527
.L1445:
	muls.l 58(%sp),%d1
	move.l 62(%sp),%a0
	move.l 12(%a0),%d4
	add.l %d1,%d4
	clr.l %d5
.L1452:
	move.l %d5,%d3
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	subq.l #1,%d3
	jeq .L1734
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %d7,%d4
	cmp.l %d6,%d5
	jne .L1452
.L1737:
	move.b #4,103(%sp)
	jra .L1436
.L1722:
	muls.l 58(%sp),%d1
	move.l 62(%sp),%a0
	move.l 12(%a0),%d3
	add.l %d1,%d3
	clr.l %d4
.L1448:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1548
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1448
.L1736:
	move.b #1,103(%sp)
	jra .L1436
.L1389:
	clr.l %d4
	move.b 4(%a5),%d4
	move.l %a6,%d0
	add.l %d4,%d0
	cmp.l %d0,%d6
	jcs .L1674
	addq.l #1,%a3
	lea 1(%a6,%d4.l),%a6
	cmp.l %d3,%a3
	jne .L1388
	jra .L1674
.L1525:
	clr.l %d2
	move.b 4(%a6),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jls .L1527
	move.l %d5,%a6
	move.l %d7,%a4
	move.l %a3,%d4
	bftst %d4{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a3,%d0
	lsr.l #4,%d0
	sub.w %d1,%d0
	jra .L1523
.L1549:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	cmp.l %d5,%d4
	jne .L1450
	jra .L1735
.L1548:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1448
	jra .L1736
.L1734:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %d7,%d4
	cmp.l %d6,%d5
	jne .L1452
	jra .L1737
.L1538:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1738
.L1566:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %a3,14676048
	move.l %d3,14676052
	move.w %d7,14676056
	add.l %d4,%d3
	cmp.l %d6,%d5
	jne .L1531
	jra .L1508
.L1717:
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
	jra .L1739
.L1724:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1508
.L1727:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1400
.L1732:
	move.l %d5,%a6
	move.l %d7,%a4
	move.l %a3,%d3
	bftst %d3{#28:#4}
	sne %d1
	extb.l %d1
	move.l %a3,%d0
	lsr.l #4,%d0
	sub.w %d1,%d0
	jra .L1523
.L1438:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_10_llvm_229065295591234419
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1385:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1477:
	pea g_anon_87c472271103e395775038917b300694_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1428:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1697:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1382:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1381:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1429:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1515:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List4dark, @function
f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List4dark:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1741:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1742
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	clr.w (%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1742
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1742
	lea 8(%a3,%d0.l),%a0
	move.w #184,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1742
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1742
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
	jcc .L1742
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1742
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1742
	lea 28(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (17,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 32(%a3,%d0.l),%a1
	move.w %d3,(%a1)
	lea (19,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 36(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (21,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 40(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (23,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 44(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (25,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 48(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (27,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 52(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (29,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 56(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (31,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 60(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (33,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 64(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (35,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 68(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (37,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 72(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (39,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 76(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (41,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1742
	lea 80(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (43,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1742
	lea 84(%a3,%d0.l),%a0
	move.w #528,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1742:
	pea g_anon_87c472271103e395775038917b300694_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List4dark, .-f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List4dark
	.section	.text.f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen4dark, @function
f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068,%a0
.L1750:
.L1751:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1751
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List4dark,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1754
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1754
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
	lea f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours,%a2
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
	jhi .L1754
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1754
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
.L1754:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen4dark, .-f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen4dark
	.section	.text.f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs2t2HQCwUxyO_8ami_game4playNtB11_4Play4show0EB13_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs2t2HQCwUxyO_8ami_game4playNtB11_4Play4show0EB13_, @function
f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs2t2HQCwUxyO_8ami_game4playNtB11_4Play4show0EB13_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1759:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1760
	move.b 2(%a1),%d0
	jeq .L1758
	clr.l %d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	clr.l %d0
.L1763:
	cmp.l %a3,%a0
	jhi .L1785
	jeq .L1765
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1767
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1765
	cmp.b #63,%d1
	jhi .L1770
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1770
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1767
	cmp.b %d3,%d1
	jeq .L1767
.L1770:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1763
	clr.b %d0
.L1761:
.L1758:
	movem.l (%sp)+,#7180
	rts
.L1767:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1758
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1765:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_2_llvm_229065295591234419
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1785:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_4_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1760:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_1_llvm_229065295591234419
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs2t2HQCwUxyO_8ami_game4playNtB11_4Play4show0EB13_, .-f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs2t2HQCwUxyO_8ami_game4playNtB11_4Play4show0EB13_
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L1787:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L1788
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L1788
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L1793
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
.L1788:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1793:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look:
	link.w %a5,#-68
	movem.l #15418,-(%sp)
	move.l 12(%a5),%a2
	move.b 19(%a5),%d5
.L1795:
	move.w g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+16
	clr.w %d3
	move.b %d5,%d3
	move.w %d3,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN
	moveq #2,%d4
	sub.l %a4,%a4
	lea f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select,%a3
	move.w %d3,-54(%a5)
.L1796:
	move.l %a4,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.b %d0,%d2
	addq.l #8,%sp
	jeq .L1804
	tst.b 8(%a2)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a2,%d0.l),-66(%a5)
	jeq .L1801
	move.l -66(%a5),%a0
	move.w #13,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d3
	move.l %d3,-12(%a5)
	lea (-12,%a5),%a0
	move.l -66(%a5),%a1
	move.l -12(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-16(%a5)
	lea (-16,%a5),%a0
	move.l -66(%a5),%a1
	move.l -16(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1801
	move.l -66(%a5),%a0
	move.l 32(%a0),%d3
	move.w %d3,%d0
.L1799:
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+2
	move.l %a4,%d0
	add.l %d0,%d0
	add.l %a4,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a0
	lea 72(%a0,%d0.l),%a4
	move.b (%a4),%d1
	cmp.b #2,%d1
	jeq .L1802
	cmp.l 2(%a4),%d3
	jeq .L1821
.L1802:
	move.w #2,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	tst.l -66(%a5)
	jeq .L1822
	move.l -66(%a5),%a0
	move.w #14,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-20(%a5)
	lea (-20,%a5),%a0
	move.l -66(%a5),%a1
	move.l -20(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-24(%a5)
	lea (-24,%a5),%a0
	move.l -66(%a5),%a1
	move.l -24(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1807
	move.l -66(%a5),%a0
	move.l 32(%a0),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	tst.l %d1
	jne .L1809
	move.l -66(%a5),%a0
	move.w #5,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-36(%a5)
	lea (-36,%a5),%a0
	move.l -66(%a5),%a1
	move.l -36(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-40(%a5)
	lea (-40,%a5),%a0
	move.l -66(%a5),%a1
	move.l -40(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+18
	move.l 8(%a5),%a0
	move.l 92(%a0),-52(%a5)
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #5632,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	lea (-44,%a5),%a0
	move.l %a0,-58(%a5)
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	lea (-48,%a5),%a0
	move.l %a0,-62(%a5)
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #11264,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	move.l -58(%a5),%a0
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	move.l -62(%a5),%a0
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #16896,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	move.l -58(%a5),%a0
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	move.l -62(%a5),%a0
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #22528,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	move.l -58(%a5),%a0
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	move.l -62(%a5),%a0
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #28160,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	move.l -58(%a5),%a0
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	move.l -62(%a5),%a0
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #33792,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	move.l -58(%a5),%a0
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	move.l -62(%a5),%a0
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #39424,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	move.l -58(%a5),%a0
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	move.l -62(%a5),%a0
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l -66(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #45056,44(%a0)
	move.l -52(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	move.l -58(%a5),%a0
	move.l -66(%a5),%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	move.l -62(%a5),%a0
	move.l -66(%a5),%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1804
	move.l 8(%a5),%a0
	move.l 88(%a0),-(%sp)
	move.l 84(%a0),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	pea 512.w
	move.l -52(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which
	lea (28,%sp),%sp
	cmp.l #65535,%d0
	jhi .L1804
	bfextu %d0{#16:#8},%d1
	move.w %d0,(%a4)
	move.l %d3,2(%a4)
.L1805:
	cmp.b #1,%d1
	jeq .L1823
.L1804:
	move.w #1,%a4
	subq.l #1,%d4
	jne .L1811
	clr.b 8(%a2)
	move.l 8(%a5),%a0
	clr.w %d3
	move.b 100(%a0),%d3
	clr.b %d2
.L1800:
	move.w %d3,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+14
	move.b %d2,%d0
	movem.l -100(%a5),#23612
	unlk %a5
	rts
.L1801:
	clr.w %d0
	clr.l %d3
	jra .L1799
.L1811:
	moveq #1,%d4
	jra .L1796
.L1807:
	clr.w g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
.L1809:
	move.l -66(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d2
	move.l %d2,-28(%a5)
	lea (-28,%a5),%a0
	move.l -66(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-32(%a5)
	lea (-32,%a5),%a0
	move.l -66(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	jra .L1804
.L1821:
	move.w #2,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	cmp.b #1,%d1
	jne .L1804
	jra .L1823
.L1822:
	clr.w g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	jra .L1804
.L1823:
	cmp.b 1(%a4),%d5
	jne .L1804
	move.w -54(%a5),%d3
	move.l 8(%a5),%a0
	move.b %d5,100(%a0)
	move.w %d3,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+14
	move.b %d2,%d0
	movem.l -100(%a5),#23612
	unlk %a5
	rts
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look
	.section	.text.f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask:
	subq.l #4,%sp
	movem.l #12326,-(%sp)
	move.l 28(%sp),%a2
	move.l 32(%sp),%a1
.L1825:
	move.l 42(%a2),%d2
	move.l 50(%a2),%d1
	bftst %d1{#23:#9}
	sne %d0
	extb.l %d0
	move.l %d0,%a6
	move.l %d1,%d0
	moveq #9,%d3
	lsr.l %d3,%d0
	move.l %d0,%a5
	move.l %d2,%d3
	mulu.l #3123612579,%d0:%d3
	lsr.l #3,%d0
	move.l %d0,%a0
	add.l %d0,%d0
	add.l %a0,%d0
	lsl.l #2,%d0
	sub.l %a0,%d0
	move.l %d2,%a0
	sub.l %d0,%a0
	moveq #11,%d0
	sub.l %a0,%d0
	sub.l %a6,%a5
	cmp.l %a5,%d0
	jcc .L1826
	move.l %d0,%a5
.L1826:
	move.l %a5,46(%a2)
	move.l %a5,%d0
	moveq #9,%d3
	lsl.l %d3,%d0
	move.l %d0,%a0
	move.l %d1,%d0
	cmp.l %d1,%a0
	jcc .L1827
	move.l %a0,%d0
.L1827:
	move.l %d0,54(%a2)
	sub.l %d0,%d1
	move.l %d1,50(%a2)
	tst.l %a5
	jeq .L1828
	move.l 58(%a2),%d1
	moveq #1,%d0
	sub.l %d1,%d0
	moveq #1,%d3
	cmp.l %d1,%d3
	jcs .L1829
	ext.l %d0
	lsl.l #2,%d0
	move.l 36(%sp),%a6
	move.l (%a6,%d0.l),%d1
	add.l #512,%d1
	move.b 8(%a1),%d0
	move.b %d0,9(%a1)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a1,%d0.l),%a1
	move.w #2,28(%a1)
	clr.b 30(%a1)
	move.l %d2,%d0
	moveq #9,%d3
	lsl.l %d3,%d0
	move.l %d0,44(%a1)
	move.l %d1,40(%a1)
	move.l %a0,36(%a1)
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
.L1828:
	add.l %a5,%d2
	move.l %d2,42(%a2)
	movem.l (%sp)+,#25612
	addq.l #4,%sp
	rts
.L1829:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask, .-f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step:
	lea (-40,%sp),%sp
	movem.l #15366,-(%sp)
	move.l 68(%sp),%a5
	move.b 83(%sp),%d0
	move.w %d0,%a6
.L1836:
	clr.l %d0
	move.b 101(%a5),%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),-(%sp)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,(%a5)
	jeq .L1862
	lea (92,%a5),%a0
	move.l %a0,34(%sp)
	move.l 66(%a5),30(%sp)
	move.l 62(%a5),%d2
	move.l 30(%sp),%d4
	sub.l %d2,%d4
	move.l 46(%a5),%d3
	seq %d1
	neg.b %d1
	cmp.l #511,%d4
	jhi .L1838
	tst.b %d1
	jne .L1838
	move.b 70(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a0
	cmp.l 30(%sp),%d2
	sne %d0
	extb.l %d0
	move.l %a0,%d5
	and.l %d5,%d0
	btst #0,%d0
	jne .L1838
	move.b 28(%a5),%d0
	move.w %a6,%d1
	tst.b %d1
	jne .L1844
	cmp.b #-2,%d0
	jeq .L1887
	move.l 58(%a5),26(%sp)
	moveq #1,%d5
	sub.l 26(%sp),%d5
	move.l %d5,38(%sp)
	moveq #1,%d1
	cmp.l 26(%sp),%d1
	jcs .L1848
	move.w 40(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 34(%sp),%a0
	move.l (%a0,%d1.l),42(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1860:
	cmp.b #-1,%d0
	jeq .L1850
.L1851:
	move.l %d3,-(%sp)
	move.l 46(%sp),%a0
	pea 512(%a0)
	move.l 42(%a5),%d0
	sub.l %d3,%d0
	move.l %d0,-(%sp)
	move.l 84(%sp),-(%sp)
	jsr f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L1852
	cmp.b #-1,%d0
	jeq .L1850
.L1884:
	move.l 46(%a5),%d3
	move.w #768,%d2
.L1853:
	tst.l %d3
	jeq .L1858
	cmp.b #-2,28(%a5)
	jeq .L1888
.L1858:
	move.w #2,(%a5)
.L1835:
	move.w %d2,%d0
	movem.l (%sp)+,#24636
	lea (40,%sp),%sp
	rts
.L1838:
	move.l 58(%a5),%d0
	moveq #1,%d5
	cmp.l %d0,%d5
	jcs .L1840
	ext.l %d0
	lsl.l #2,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),%d0
	add.l %d2,%d0
	move.l %d0,30(%sp)
	move.l %d4,%a6
	cmp.l 76(%sp),%d4
	jhi .L1889
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 76(%sp),%d4
	sls %d0
	neg.b %d0
	and.b %d1,%d0
	move.b %d0,26(%sp)
	btst #0,70(%a5)
	jeq .L1890
.L1842:
	move.l 38(%a5),%d0
	move.l %a6,%d4
	add.l %d0,%d4
	cmp.l %d0,%d4
	jcs .L1863
	cmp.l %a0,%d4
	jls .L1891
.L1863:
	move.w #768,%d2
	jra .L1853
.L1889:
	move.l 76(%sp),%a6
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 76(%sp),%d4
	sls %d0
	neg.b %d0
	and.b %d1,%d0
	move.b %d0,26(%sp)
	btst #0,70(%a5)
	jne .L1842
	jra .L1890
.L1862:
	move.w #-255,%d2
.L1837:
	move.w %d2,%d0
	movem.l (%sp)+,#24636
	lea (40,%sp),%sp
	rts
.L1890:
	clr.l %d0
	move.b 26(%sp),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	move.l %a1,-(%sp)
	move.l %a6,-(%sp)
	move.l 46(%sp),-(%sp)
	move.l %a5,-(%sp)
	lea (82,%sp),%a0
	jsr f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,59(%sp)
	jeq .L1884
	move.l 60(%sp),%a6
	move.l 62(%a5),%d2
.L1856:
	add.l %a6,%d2
	move.l %d2,62(%a5)
	tst.b 26(%sp)
	jeq .L1847
	move.l 46(%a5),%d3
	move.w #-255,%d2
	jra .L1853
.L1891:
	move.l %a6,-(%sp)
	move.l 34(%sp),-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l %d4,38(%a5)
	lea (12,%sp),%sp
	jra .L1856
.L1888:
	move.l 72(%sp),%a0
	tst.b 9(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a1
	moveq #4,%d0
	move.l %d0,46(%sp)
	lea (46,%sp),%a0
	move.l 46(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.w #2,(%a5)
	jra .L1835
.L1844:
	move.l 58(%a5),26(%sp)
	moveq #1,%d5
	sub.l 26(%sp),%d5
	move.l %d5,38(%sp)
	moveq #1,%d1
	cmp.l 26(%sp),%d1
	jcs .L1848
	move.w %d5,%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 34(%sp),%a0
	move.l (%a0,%d1.l),42(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d0
	jne .L1860
	move.l 72(%sp),%a0
	tst.b 9(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a1
	moveq #4,%d1
	move.l %d1,50(%sp)
	lea (50,%sp),%a0
	move.l 50(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1851
.L1850:
	move.l %d2,%d3
	add.l #512,%d3
	sub.l 30(%sp),%d3
	move.w 28(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 34(%sp),%a0
	add.l (%a0,%d0.l),%d2
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	move.l 50(%sp),%a0
	pea (%a0,%d3.l)
	jsr memcpy
	move.l %d3,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 50(%sp),58(%a5)
	move.l 46(%sp),-(%sp)
	move.l 88(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask
	lea (24,%sp),%sp
.L1847:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l (%sp)+,#24636
	lea (40,%sp),%sp
	rts
.L1887:
	move.l 72(%sp),%a0
	tst.b 9(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a1
	moveq #4,%d5
	move.l %d5,54(%sp)
	lea (54,%sp),%a0
	move.l 54(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1847
	move.l 58(%a5),26(%sp)
	moveq #1,%d5
	sub.l 26(%sp),%d5
	move.l %d5,38(%sp)
	moveq #1,%d0
	cmp.l 26(%sp),%d0
	jcs .L1848
	move.w 40(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),42(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 72(%sp),%a0
	tst.b 9(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a1
	moveq #4,%d1
	move.l %d1,50(%sp)
	lea (50,%sp),%a0
	move.l 50(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1851
	jra .L1850
.L1852:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d3
	jra .L1853
.L1840:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1848:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_2
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1893:
	clr.l %d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	moveq #24,%d0
	add.l 24(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1903
	move.b %d0,7(%sp)
.L1897:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1895:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1903:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1899
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1898
	move.b #1,367(%a0,%d0.l)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1895
.L1899:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1898:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_6_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin:
	lea (-12,%sp),%sp
	movem.l #14384,-(%sp)
	move.l %a0,%a3
	move.l 36(%sp),%a2
	move.b 55(%sp),31(%sp)
.L1905:
	move.l 84(%a2),%a1
	move.l 88(%a2),%d1
	move.l 44(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %d1,%a0
	jhi .L1907
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L1907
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
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1910
	tst.b 23(%sp)
	sne %d0
	neg.b %d0
	move.b 31(%sp),%d1
	eor.b #1,%d1
	and.b %d0,%d1
	move.b %d1,23(%sp)
	jeq .L1911
	move.l 24(%sp),%d1
	move.l 40(%sp),%a0
	move.b 8(%a0),101(%a2)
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
	pea 92(%a2)
	move.l 56(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	st %d0
.L1908:
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1910:
	moveq #2,%d0
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1911:
	move.l %d2,%d1
	move.l 40(%sp),%a0
	move.b 8(%a0),101(%a2)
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
	pea 92(%a2)
	move.l 56(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	st %d0
	jra .L1908
.L1907:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5begin_llvm_1449804890519636657,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5begin_llvm_1449804890519636657, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5begin_llvm_1449804890519636657:
	link.w %a5,#-28
	movem.l #12336,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L1915:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a3
	move.l 94(%a3),-(%sp)
	move.l 90(%a3),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L1916
	cmp.b #10,%d0
	jeq .L1916
	sub.l %a1,%a1
.L1917:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L1918
	move.w %d2,%d3
	move.l 8(%a5),%a3
	lea 110(%a3,%d3.w*4),%a0
	tst.l (%a0)
	jeq .L1961
.L1920:
	move.l 8(%a5),%a3
	move.b #1,366(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a3
	pea 24(%a3)
	move.l 8(%a5),%a3
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1925
.L1962:
	move.b -17(%a5),-27(%a5)
.L1926:
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L1916:
	move.b -2(%a5),%d3
	and.b #1,%d3
	move.w %d3,%a1
	jeq .L1917
	move.l -16(%a5),%d1
	jra .L1917
.L1961:
	addq.l #7,%d1
	and.w #65528,%d1
	cmp.b #8,%d0
	jeq .L1922
	cmp.b #9,%d0
	jeq .L1922
	move.l 12(%a5),%a3
	move.l 20(%a3),-26(%a5)
	move.l 16(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L1923
	move.l 12(%a5),%a3
	move.l 12(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,20(%a3)
	tst.l %d0
	jeq .L1923
.L1958:
	add.l -26(%a5),%d0
.L1927:
	move.l %d0,(%a0)
.L1963:
	move.l 8(%a5),%a3
	move.b #1,366(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a3
	pea 24(%a3)
	move.l 8(%a5),%a3
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L1962
.L1925:
	move.l 8(%a5),%a3
	move.w #1,(%a3)
	move.l %d2,2(%a3)
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L1922:
	move.l 12(%a5),%a3
	move.l 8(%a3),-26(%a5)
	move.l 4(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L1928
	move.l 12(%a5),%a3
	move.l (%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,8(%a3)
	tst.l %d0
	jne .L1958
.L1928:
	move.l 12(%a5),%a3
	move.l 12(%a3),%d0
	cmp.l #2097151,%d0
	jhi .L1930
	move.l 20(%a3),-26(%a5)
	move.l 16(%a3),%d3
	sub.l -26(%a5),%d3
	cmp.l %d1,%d3
	jcs .L1930
	add.l -26(%a5),%d1
	move.l %d1,20(%a3)
	tst.l %d0
	jne .L1958
.L1930:
	move.l 8(%a5),%a3
	move.b #2,367(%a3,%d2.l)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L1923:
	move.l 12(%a5),%a3
	move.l 8(%a3),-26(%a5)
	move.l 4(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L1930
	move.l 12(%a5),%a3
	move.l (%a3),%d0
	add.l -26(%a5),%d1
	move.l %d1,8(%a3)
	tst.l %d0
	jeq .L1930
	add.l -26(%a5),%d0
	move.l %d0,(%a0)
	jra .L1963
.L1918:
	pea g_anon_87c472271103e395775038917b300694_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5begin_llvm_1449804890519636657, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5begin_llvm_1449804890519636657
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-60(%a5)
.L1965:
	tst.w (%a2)
	jne .L1966
	move.l 90(%a2),-56(%a5)
	move.l 94(%a2),-52(%a5)
	moveq #9,%d0
	cmp.l -52(%a5),%d0
	jcc .L1967
	move.l -56(%a5),%a0
	move.b 9(%a0),%d0
	jne .L2014
.L1968:
	move.b 366(%a2),%d0
	and.b #1,%d0
	clr.b 366(%a2)
	tst.b %d0
	jne .L2015
.L1989:
.L1964:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L2014:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	lea (430,%a2),%a0
	clr.l -64(%a5)
.L1970:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L2016
.L1972:
	cmp.l %d2,%d1
	jeq .L1968
.L1971:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L1970
.L1977:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_1_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2016:
	tst.b -64(%a0)
	jne .L1972
	move.l %d2,-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1990
	cmp.b #9,%d0
	jne .L2017
	btst #0,108(%a2)
	jeq .L1991
	move.b -5(%a5),%d0
	cmp.b 109(%a2),%d0
	jeq .L1992
.L1991:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L1973:
	move.l -64(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L1975
	move.b 108(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 109(%a2),-35(%a5)
	lea 430(%a2,%a0.l),%a0
	move.l %a0,-48(%a5)
.L1976:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L1977
	move.l -48(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-48(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L2018
.L1978:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1976
.L1975:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 362(%a2),%d0
	jcs .L1964
	move.l %d2,-(%sp)
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5begin_llvm_1449804890519636657
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L1964
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L1987
	tst.b 367(%a2,%d2.l)
	jne .L1964
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
.L1984:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L1966:
	clr.l -(%sp)
	pea 1024.w
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L1964
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L2015:
	moveq #24,%d0
	add.l -60(%a5),%d0
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
.L2017:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L1973
.L2018:
	move.l -48(%a5),%a0
	tst.b -64(%a0)
	jne .L1978
	move.l -64(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1993
	cmp.b #9,%d0
	jne .L1994
	tst.b -36(%a5)
	jeq .L1996
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L2019
.L1996:
	moveq #3,%d0
.L1981:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L1978
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1976
	jra .L1975
.L1992:
	clr.l -40(%a5)
	jra .L1973
.L2019:
	clr.l %d0
.L1979:
	cmp.l -40(%a5),%d0
	jge .L1981
	move.l -64(%a5),%d2
	jra .L1981
.L1990:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L1973
.L1994:
	moveq #2,%d0
	jra .L1979
.L1993:
	moveq #1,%d0
	jra .L1979
.L1987:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1967:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle
	.section	.text.f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open,"ax",@progbits
	.align	2
	.type	f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open, @function
f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a0
.L2021:
	moveq #3,%d0
	cmp.l 28(%sp),%d0
	jcc .L2022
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
	jeq .L2036
.L2031:
	move.l 20(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2026:
.L2036:
	move.l 28(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2037
.L2024:
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L2031
	moveq #11,%d0
	cmp.l 28(%sp),%d0
	jcc .L2038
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
	jne .L2031
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.b 7(%a0),%d0
	move.l %d0,12(%sp)
	move.w #32,%a1
	add.l %d0,%a1
	cmp.l 28(%sp),%a1
	jhi .L2031
	tst.l 12(%sp)
	jeq .L2032
	lea (32,%a0),%a1
	move.l 12(%sp),%d0
	add.l %a1,%d0
	move.l %d0,8(%sp)
	move.l #-2128831035,%d0
.L2030:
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
	jne .L2030
.L2029:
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
	jne .L2031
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
.L2032:
	move.l #-2128831035,%d0
	jra .L2029
.L2038:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2022:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_35
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2037:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open, .-f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read:
	link.w %a5,#-28
	move.l %a6,-(%sp)
	move.l %a2,-(%sp)
	move.l 16(%a5),%a0
	move.l 20(%a5),%d1
.L2040:
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a2
	tst.l %a2
	jeq .L2045
	move.l 12(%a5),%a0
	move.l (%a0),-28(%a5)
	move.l 4(%a0),-24(%a5)
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	add.l #889856,%d0
	move.l %d0,44(%a2)
	move.l -28(%a5),40(%a2)
	move.l -24(%a5),36(%a2)
	moveq #4,%d0
	move.l %d0,-16(%a5)
	lea (-16,%a5),%a0
	move.l %a2,%a1
	move.l -16(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-20(%a5)
	lea (-20,%a5),%a0
	move.l %a2,%a1
	move.l -20(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	move.l %d1,%a2
	cmp.b #28,%d0
	jeq .L2046
	moveq #29,%d0
	cmp.l %a2,%d0
	jeq .L2047
	tst.l %a2
	jne .L2042
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -24(%a5),-(%sp)
	move.l -28(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	move.l -8(%a5),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L2043
	move.l -12(%a5),%a2
.L2043:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %a2,2(%a0)
	move.l -36(%a5),%a2
	move.l -32(%a5),%a6
	unlk %a5
	rts
.L2044:
.L2045:
	clr.b %d1
	clr.b %d0
.L2041:
	move.l 8(%a5),%a0
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	move.w #2,(%a0)
.L2053:
	move.l -36(%a5),%a2
	move.l -32(%a5),%a6
	unlk %a5
	rts
.L2042:
	move.l 8(%a5),%a0
	clr.w (%a0)
	move.l -36(%a5),%a2
	move.l -32(%a5),%a6
	unlk %a5
	rts
.L2047:
	clr.b %d1
	moveq #29,%d0
	move.l 8(%a5),%a0
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	move.w #2,(%a0)
	jra .L2053
.L2046:
	moveq #1,%d1
	move.l 8(%a5),%a0
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	move.w #2,(%a0)
	jra .L2053
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest:
	link.w %a5,#-24
	movem.l #8242,-(%sp)
	move.l 16(%a5),%a2
.L2055:
	tst.b 8(%a2)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a2,%d0.l),%a3
	tst.l %a3
	jeq .L2056
	move.w #5,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d0
	move.l %d0,-16(%a5)
	lea (-16,%a5),%a0
	move.l %a3,%a1
	move.l -16(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-20(%a5)
	lea (-20,%a5),%a0
	move.l %a3,%a1
	move.l -20(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
.L2056:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (16,%sp),%sp
	cmp.l #65535,%d0
	jhi .L2063
	tst.b %d0
	seq %d0
	extb.l %d0
	and.l %d1,%d0
	btst #0,%d0
	jne .L2078
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	movem.l -40(%a5),#19460
	unlk %a5
	rts
.L2060:
.L2078:
	clr.l -(%sp)
	move.l %a2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	lea f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read,%a6
	jsr (%a6)
	move.w -6(%a5),%a3
	lea (16,%sp),%sp
	moveq #2,%d0
	cmp.w %a3,%d0
	jne .L2079
	move.w -4(%a5),%d0
.L2063:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L2082:
	movem.l -40(%a5),#19460
	unlk %a5
	rts
.L2079:
	move.l -4(%a5),-24(%a5)
	pea 1.w
	move.l %a2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr (%a6)
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L2080
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.l %a3,%d2
	btst #0,%d2
	jeq .L2065
	tst.b %d1
	jeq .L2075
	cmp.l -24(%a5),%a0
	jhi .L2069
.L2075:
	clr.l %d0
	move.l 8(%a5),%a0
	move.w %a3,(%a0)
	move.l %d0,2(%a0)
	move.l -24(%a5),6(%a0)
.L2081:
	movem.l -40(%a5),#19460
	unlk %a5
	rts
.L2065:
	tst.b %d1
	jne .L2069
	clr.l %d0
	clr.l -24(%a5)
	move.l 8(%a5),%a0
	move.w %a3,(%a0)
	move.l %d0,2(%a0)
	move.l -24(%a5),6(%a0)
	jra .L2081
.L2080:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L2082
.L2069:
	move.w %d0,%a3
	move.l %a0,-24(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w %a3,(%a0)
	move.l %d0,2(%a0)
	move.l -24(%a5),6(%a0)
	jra .L2081
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load:
	link.w %a5,#-44
	movem.l #12322,-(%sp)
	move.l 8(%a5),%a2
.L2084:
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest
	move.w -22(%a5),%a6
	move.b -20(%a5),%d3
	move.b -19(%a5),%d2
	lea (12,%sp),%sp
	moveq #2,%d0
	cmp.w %a6,%d0
	jeq .L2085
	move.l %a6,%d0
	btst #0,%d0
	jeq .L2124
	or.b %d3,%d2
	and.w #255,%d2
	or.w -18(%a5),%d2
	tst.w %d2
	jeq .L2090
.L2094:
	moveq #1,%d0
	cmp.w %a6,%d0
	seq %d2
	neg.b %d2
	move.b %d2,%d0
	move.l 16(%a5),%a0
	tst.b 8(%a0)
	jne .L2125
	move.l 16(%a5),%a0
	move.l (%a0),-44(%a5)
	jeq .L2095
	st %d3
.L2088:
	move.l -44(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-32(%a5)
	lea (-32,%a5),%a0
	move.l -44(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-36(%a5)
	lea (-36,%a5),%a0
	move.l -44(%a5),%a1
	move.l -36(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
.L2096:
	cmp.b #-1,%d3
	jeq .L2126
	move.b %d3,1(%a2)
	move.b %d2,2(%a2)
	moveq #1,%d0
.L2100:
	move.b %d0,(%a2)
	movem.l -60(%a5),#17420
	unlk %a5
	rts
.L2124:
	move.l 16(%a5),%a0
	move.b 8(%a0),%d2
	jeq .L2127
	move.l 16(%a5),%a0
	move.l 4(%a0),-44(%a5)
	jeq .L2089
	st %d3
	clr.b %d2
	move.l -44(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-32(%a5)
	lea (-32,%a5),%a0
	move.l -44(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-36(%a5)
	lea (-36,%a5),%a0
	move.l -44(%a5),%a1
	move.l -36(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	jra .L2096
.L2090:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L2094
	move.b -26(%a5),%d3
	move.b -25(%a5),%d2
.L2085:
	move.l 16(%a5),%a0
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),-44(%a5)
	jeq .L2096
	move.l -44(%a5),%a0
	move.w #9,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-32(%a5)
	lea (-32,%a5),%a0
	move.l -44(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-36(%a5)
	lea (-36,%a5),%a0
	move.l -44(%a5),%a1
	move.l -36(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	jra .L2096
.L2126:
	move.b %d2,%d0
	and.b #1,%d0
.L2095:
	tst.b %d0
	jne .L2128
.L2089:
	clr.l %d0
.L2101:
	move.l %d0,2(%a2)
	move.l -40(%a5),6(%a2)
	clr.b %d0
.L2129:
	move.b %d0,(%a2)
	movem.l -60(%a5),#17420
	unlk %a5
	rts
.L2125:
	move.l 16(%a5),%a0
	move.l 4(%a0),-44(%a5)
	jeq .L2095
	st %d3
	jra .L2088
.L2127:
	move.l (%a0),-44(%a5)
	jeq .L2089
	st %d3
	jra .L2088
.L2128:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L2103
	move.l -4(%a5),-40(%a5)
	move.l %d0,2(%a2)
	move.l -40(%a5),6(%a2)
	clr.b %d0
	jra .L2129
.L2103:
	clr.l -40(%a5)
	move.l %d0,2(%a2)
	move.l -40(%a5),6(%a2)
	clr.b %d0
	jra .L2129
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
.L2131:
	move.w 22(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jeq .L2133
.L2136:
	clr.b %d0
	movem.l (%sp)+,#28
	rts
.L2142:
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jne .L2136
.L2133:
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 900(%a1,%d0.l),%d2
	cmp.l 24(%sp),%d2
	jeq .L2137
	tst.l %d2
	sne %d3
	neg.b %d3
	lea (896,%a1),%a0
	clr.l %d1
.L2134:
	cmp.l (%a0),%d2
	seq %d0
	neg.b %d0
	and.b %d3,%d0
	jne .L2142
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d4
	cmp.l %d1,%d4
	jne .L2134
	movem.l (%sp)+,#28
	rts
.L2137:
	moveq #1,%d0
.L2132:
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
.L2144:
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
.L2145:
	cmp.l %d2,%d4
	jeq .L2148
	tst.l (%a2)
	jne .L2156
.L2148:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2145
.L2157:
	clr.b %d3
.L2147:
.L2143:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L2156:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L2148
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L2143
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2145
	jra .L2157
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
.L2159:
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
	jhi .L2160
	tst.b %d0
	jeq .L2161
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2163:
	cmp.b 12(%a0),%d3
	jeq .L2164
.L2165:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L2163
.L2161:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	clr.l %d2
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a5
.L2167:
	cmp.l %d2,%d4
	jeq .L2169
	tst.l (%a2)
	jeq .L2169
	cmp.b #1,12(%a2)
	jeq .L2170
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2169
.L2170:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2169
	cmp.b 35(%sp),%d3
	jeq .L2190
.L2171:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L2158
.L2169:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2167
	clr.b %d0
.L2158:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2164:
	cmp.l 4(%a0),%d5
	jeq .L2165
	moveq #1,%d0
.L2166:
.L2191:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2190:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2171
	cmp.b #7,%d0
	jeq .L2171
	moveq #1,%d0
	jra .L2191
.L2160:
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
.L2193:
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
	move.w .L2196(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&10
.L2196:
	.word .L2224-.L2196
	.word .L2204-.L2196
	.word .L2203-.L2196
	.word .L2202-.L2196
	.word .L2201-.L2196
	.word .L2200-.L2196
	.word .L2222-.L2196
	.word .L2198-.L2196
	.word .L2197-.L2196
	.word .L2195-.L2196
.L2216:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2198:
	tst.l %a1
	sne %d2
	neg.b %d2
	move.b %d2,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d1
.L2212:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	move.b 8(%sp),%d2
	and.b %d0,%d2
	jne .L2238
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2212
.L2224:
	moveq #1,%d0
.L2205:
.L2192:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2222:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2197:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2200:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2195:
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
.L2204:
	tst.l %a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2203:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2239
	tst.b %d0
	jeq .L2224
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2211:
	cmp.l (%a0),%a1
	jeq .L2222
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2211
	moveq #1,%d0
	jra .L2192
.L2202:
	cmp.w #2,(%a2)
	jeq .L2224
	cmp.l 20(%a2),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2201:
	cmp.b #2,59(%a2)
	jeq .L2224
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
.L2238:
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
	jne .L2240
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2216
	jhi .L2217
	cmp.b #2,%d1
	jeq .L2192
.L2214:
	move.b %d2,%d0
.L2241:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2217:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2214
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2240:
	clr.b %d2
	move.b %d2,%d0
	jra .L2241
.L2239:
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
.L2243:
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
.L2244:
	move.l (%a0),%d0
	jeq .L2245
	cmp.l %d1,%d0
	jeq .L2245
	cmp.b #1,12(%a0)
	jeq .L2265
.L2245:
	addq.l #1,%a5
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %a5,%d0
	jne .L2244
.L2255:
	sub.l %a5,%a5
.L2246:
	move.b 2245(%a2),%d1
	cmp.b #7,%d1
	jhi .L2249
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2257
	move.l 24(%a0),%d0
	cmp.l %a5,%d0
	jeq .L2250
	tst.l %d0
	jeq .L2250
.L2257:
	lea (18,%sp),%a0
.L2250:
	move.w #2,(%a0)
	movem.l (%sp)+,#11264
	addq.l #8,%sp
	rts
.L2265:
	move.l %d1,-(%sp)
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2255
	move.w %a5,%a5
	move.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	add.l %d0,%d0
	move.l 896(%a2,%d0.l),%a5
	tst.l %a5
	jeq .L2246
	clr.l 14(%sp)
.L2248:
	move.l 14(%sp),%d0
	cmp.l 28(%sp),%d0
	jeq .L2252
	cmp.l (%a3),%a5
	jeq .L2253
.L2252:
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2248
	jra .L2246
.L2253:
	move.l 14(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2248
	jra .L2246
.L2249:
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
.L2267:
	moveq #23,%d0
	cmp.l %d1,%d0
	jcc .L2273
	clr.l %d0
	move.b 22(%a0),%d0
	lsl.l #8,%d0
	or.b 23(%a0),%d0
	clr.l %d2
	move.b 19(%sp),%d2
	lsl.l #2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2270
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L2270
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
.L2273:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2270:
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
.L2275:
	moveq #17,%d0
	cmp.l %d1,%d0
	jcc .L2281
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
	jhi .L2278
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2278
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
.L2281:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2278:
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
.L2283:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2284
	move.b 1(%a5),%d3
	jne .L2294
	clr.b %d0
.L2285:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2294:
	clr.l %d6
	move.b %d3,%d6
	clr.l %d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,%a2
.L2287:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2289
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2287
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2289:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2284:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2296:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2297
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
	jeq .L2304
	move.b -8(%a5),%d0
.L2300:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2297:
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
.L2304:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2300
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2306:
	clr.l %d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2307
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2308:
	cmp.l %d0,%a1
	jeq .L2319
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2320
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2313
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2313
	cmp.b %d2,%d4
	jeq .L2321
.L2314:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2308
.L2307:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_5
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2321:
	clr.l %d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2314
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
.L2320:
	clr.w %d2
	clr.w %d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2313:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2319:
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
.L2323:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2329
	clr.l %d1
	move.b 30(%a0),%d1
	lsl.l #8,%d1
	or.b 31(%a0),%d1
	clr.l %d2
	move.b 19(%sp),%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	jhi .L2326
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2326
	clr.l %d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2329:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2326:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2331:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2332
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2332
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2332:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2337:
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
	jhi .L2338
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2339:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2340
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2341:
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2340:
	move.w %d0,%d1
	lsl.w #4,%d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2338:
	lsl.w #4,%d2
	jra .L2339
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.w 14(%sp),%a1
.L2345:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2353
	move.b %d0,%d2
	addq.b #1,%d2
.L2349:
	add.b %d1,%d0
	and.l #31,%d0
	move.w %a1,2260(%a0,%d0.l*2)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	rts
.L2353:
	cmp.b #31,%d1
	jhi .L2354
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
.L2354:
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
.L2356:
	moveq #27,%d0
	cmp.l %d2,%d0
	jcc .L2362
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
	jhi .L2359
	sub.l %d0,%d2
	moveq #25,%d1
	cmp.l %d2,%d1
	jcc .L2359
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
.L2362:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2359:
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
.L2364:
	moveq #29,%d1
	cmp.l %d0,%d1
	jcc .L2370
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
	jhi .L2367
	sub.l %d1,%d0
	moveq #5,%d2
	cmp.l %d0,%d2
	jcc .L2367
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
.L2370:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2367:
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
.L2372:
	cmp.b #7,%d1
	jhi .L2373
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2371
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2371
	cmp.b #3,%d1
	jeq .L2380
.L2375:
.L2371:
	moveq #1,%d0
	rts
.L2380:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
.L2373:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_42
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2382:
	move.b 2250(%a2),%d4
	clr.l %d2
	move.b %d4,%d2
	jeq .L2383
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard,%a4
.L2386:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	clr.l %d0
.L2387:
	cmp.l (%a0),%d1
	jne .L2399
	tst.b %d6
	jne .L2423
.L2399:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2387
.L2400:
	cmp.l %d2,%d3
	jeq .L2383
.L2420:
.L2385:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2386
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_22
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2423:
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
	jne .L2420
.L2383:
	moveq #3,%d6
	cmp.l 2328(%a2),%d6
	jcc .L2388
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2381
	and.l #255,%d3
	move.l %a2,%d5
	add.l #672,%d5
	lsl.l #4,%d2
	add.l %d5,%d2
	lea (16,%a2),%a2
	clr.l %d0
.L2391:
	tst.b %d4
	jne .L2424
	clr.b %d1
.L2392:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2425
	cmp.w #2,(%a2)
	jeq .L2426
	moveq #1,%d1
.L2397:
	cmp.b 72(%a2),%d1
	jeq .L2398
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2398:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2391
.L2381:
	movem.l (%sp)+,#7420
	rts
.L2424:
	move.l %d5,%a0
.L2393:
	btst #0,14(%a0)
	jeq .L2395
	clr.l %d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2427
.L2395:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2393
	clr.b %d1
	jra .L2392
.L2426:
	cmp.b #2,59(%a2)
	jeq .L2397
	move.b 58(%a2),%d1
	jra .L2397
.L2427:
	moveq #2,%d1
	jra .L2392
.L2425:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2388:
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
.L2429:
	cmp.l %d0,%d1
	jls .L2430
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L2430
	move.b (%a1,%d0.l),%d3
	move.w %d3,%a0
	move.b (%a1,%d2.l),%d2
	move.l %d0,%d3
	addq.l #2,%d3
	cmp.l %d1,%d3
	jcc .L2430
	addq.l #3,%d0
	cmp.l %d1,%d0
	jcc .L2430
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
.L2430:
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
.L2435:
	move.l 80(%sp),%a0
	move.b 32(%a0),67(%sp)
	move.l 4(%a0),%d6
	tst.b 67(%sp)
	jne .L2436
	tst.l %d6
	jeq .L2464
	move.l 80(%sp),%a0
	move.l (%a0),%a2
.L2448:
	move.l 80(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2450
.L2453:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2449:
.L2436:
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
.L2439:
	move.b 66(%sp),%d3
	addq.b #1,66(%sp)
	cmp.l %a0,%d6
	jls .L2440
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
	jne .L2465
.L2441:
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2439
.L2466:
.L2447:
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
	jeq .L2448
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2465:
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
.L2443:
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
	jeq .L2444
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
	jle .L2445
	cmp.l %a6,%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2444:
	addq.l #4,%d4
	cmp.l %a4,%d3
	jne .L2443
	move.l %d7,%a6
	move.l 68(%sp),%a4
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2439
	jra .L2466
.L2445:
	cmp.l %a6,%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2444
.L2450:
	move.l 80(%sp),%a1
	move.l 24(%a1),%a3
	clr.l %d2
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a4
	lea f__RNvNtCs1svuU70v26n_9ami_rules4walk4near,%a5
	move.w 72(%sp),%d7
	move.w 74(%sp),%a6
.L2451:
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
	jne .L2467
.L2452:
	addq.l #1,%d2
	addq.l #8,%a3
	cmp.l %d5,%d2
	jeq .L2453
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
	jeq .L2452
.L2467:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2440:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2464:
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
.L2469:
	move.l 28(%a0),46(%sp)
	jeq .L2478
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
.L2471:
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
	jeq .L2472
	cmp.l 60(%sp),%d2
	jeq .L2493
	jls .L2477
.L2472:
	tst.w 44(%sp)
	jeq .L2481
	cmp.l 50(%sp),%d2
	jeq .L2494
	jcc .L2477
.L2481:
	move.l %d2,50(%sp)
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
.L2475:
.L2477:
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2471
.L2495:
	move.l 80(%sp),%a1
	move.l 50(%sp),2(%a1)
	move.l 64(%sp),6(%a1)
	move.w 70(%sp),10(%a1)
	move.w 68(%sp),12(%a1)
.L2470:
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2493:
	cmp.l 72(%sp),%d6
	jhi .L2472
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2471
	jra .L2495
.L2494:
	cmp.l 64(%sp),%d6
	jcc .L2477
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
	jra .L2477
.L2478:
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
.L2497:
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
	jlt .L2565
	move.l 66(%sp),%d1
.L2498:
	tst.l 70(%sp)
	jlt .L2566
	move.l 70(%sp),%d0
.L2499:
	move.l %d1,%d7
	cmp.l %d1,%d0
	jls .L2500
	move.l %d0,%d7
.L2500:
	moveq #3,%d1
	cmp.l %d7,%d1
	jcs .L2501
.L2528:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2501:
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
	jeq .L2542
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2504
	move.w %d5,%d0
.L2504:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,58(%sp)
	cmp.w %d3,%d5
	jle .L2505
	move.w %d5,%d3
.L2505:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,92(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2506
	move.w %d4,%d0
.L2506:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,100(%sp)
	cmp.w %d2,%d4
	jle .L2507
	move.w %d4,%d2
.L2507:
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
.L2508:
	addq.b #1,90(%sp)
	cmp.l %a0,%a6
	jls .L2509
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
	jne .L2567
.L2510:
	move.l 62(%sp),%a0
	add.l 54(%sp),%a0
	move.b 91(%sp),%d4
	cmp.b 90(%sp),%d4
	jne .L2508
	move.l 124(%sp),%d7
	moveq #32,%d0
	cmp.l 96(%sp),%d0
	jcs .L2533
	moveq #1,%d1
	cmp.l 96(%sp),%d1
	jcc .L2528
.L2503:
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
.L2529:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2530:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2536
.L2502:
.L2534:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2536
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2534
.L2536:
	cmp.l %d3,%d1
	jne .L2529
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
.L2531:
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jgt .L2568
.L2532:
	addq.l #4,%a2
	cmp.l %d3,%a2
	jeq .L2528
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jle .L2532
	jra .L2568
.L2566:
	move.l 78(%sp),%d0
	sub.l %a0,%d0
	jra .L2499
.L2565:
	move.l 74(%sp),%d1
	sub.l %a1,%d1
	jra .L2498
.L2542:
	moveq #2,%d0
	move.l %d0,96(%sp)
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
	jra .L2529
.L2567:
	move.w %d0,%d5
	bfextu %d0{#0:#16},%d2
	move.l 62(%sp),%d4
	sub.l %a2,%a2
.L2512:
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
	jle .L2514
	move.w %d3,%d0
.L2514:
	move.w %d0,%a0
	cmp.l 58(%sp),%a0
	jlt .L2513
	move.w %d2,%d0
	cmp.w %d2,%d3
	jge .L2515
	move.w %d3,%d0
.L2515:
	move.w %d0,%a0
	cmp.l 92(%sp),%a0
	jgt .L2513
	move.w %d5,%d0
	cmp.w %d5,%d6
	jle .L2516
	move.w %d6,%d0
.L2516:
	move.w %d0,%a0
	cmp.l 100(%sp),%a0
	jlt .L2513
	move.w %d5,%d0
	cmp.w %d5,%d6
	jge .L2517
	move.w %d6,%d0
.L2517:
	move.w %d0,%a0
	cmp.l 116(%sp),%a0
	jgt .L2513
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
	jeq .L2518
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
	jlt .L2569
	move.l %d1,%a1
	sub.l 108(%sp),%a1
	tst.l %a1
	jlt .L2518
	cmp.l 46(%sp),%a1
	jgt .L2518
	move.l 70(%sp),%d0
	muls.l 104(%sp),%d0
	move.l 66(%sp),%d1
	muls.l 120(%sp),%d1
	sub.l %d1,%d0
.L2537:
	tst.l %d0
	jlt .L2518
	cmp.l 46(%sp),%d0
	jhi .L2518
	cmp.l #65535,46(%sp)
	jhi .L2570
.L2524:
	moveq #31,%d0
	cmp.l 96(%sp),%d0
	jcs .L2526
	move.l %a1,%d0
	moveq #14,%d1
	lsl.l %d1,%d0
	divu.l 46(%sp),%d0
	move.w 98(%sp),%a1
	move.l %d0,128(%sp,%a1.l*4)
.L2526:
	addq.l #1,96(%sp)
.L2518:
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
	jne .L2571
.L2513:
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2512
	jra .L2510
.L2571:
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
	jcs .L2523
	move.w 98(%sp),%a0
	move.l %d0,128(%sp,%a0.l*4)
.L2523:
	addq.l #1,96(%sp)
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2512
	jra .L2510
.L2568:
	add.l %d2,%d0
	move.l %d0,%d0
	jpl .L2572
	addq.l #1,%d0
.L2572:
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
	jne .L2532
.L2533:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2569:
	move.l %d0,%a1
	sub.l %d1,%a1
	sub.l 112(%sp),%a0
	move.l %a0,46(%sp)
	tst.l %a1
	jlt .L2518
	cmp.l %a1,%a0
	jlt .L2518
	move.l 66(%sp),%d0
	muls.l 120(%sp),%d0
	move.l 70(%sp),%d1
	muls.l 104(%sp),%d1
	sub.l %d1,%d0
	jra .L2537
.L2570:
	move.l 46(%sp),%d1
	move.l %a1,%d0
.L2525:
	lsr.l #1,%d0
	move.l %d1,%a0
	lsr.l #1,%d1
	cmp.l #131071,%a0
	jhi .L2525
	move.l %d1,46(%sp)
	move.l %d0,%a1
	jra .L2524
.L2509:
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
.L2574:
	move.l (%a0),(%a2)
	move.w 4(%a0),4(%a2)
	clr.w (%a0)
	move.w (%a2),%d0
	btst #0,%d0
	jne .L2573
	move.b 18(%a0),%d0
	cmp.b #-1,%d0
	jeq .L2588
	move.b 19(%a0),11(%sp)
	clr.l %d1
	move.b %d0,%d1
	cmp.b 11(%sp),%d0
	jne .L2589
	st %d0
.L2579:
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
.L2581:
.L2575:
.L2573:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2588:
	move.w 6(%a0),%d0
	move.l 8(%a0),%d1
	clr.w 6(%a0)
	btst #0,%d0
	jeq .L2590
	move.w #1,(%a2)
	move.l %d1,2(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2589:
	move.l %d1,%d0
	muls.l 12(%a1),%d0
	move.l %d0,12(%sp)
	clr.l %d0
	move.b 11(%sp),%d0
	add.l 16(%a1),%d0
	add.l 12(%sp),%d0
	cmp.l 4(%a1),%d0
	jcc .L2582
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
	jra .L2573
.L2590:
	move.l 12(%a0),(%a2)
	move.w 16(%a0),4(%a2)
	clr.w 12(%a0)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2582:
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
.L2592:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2599
	move.b (%a1),%d3
	add.b 1(%a1),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2599
	tst.b %d3
	jeq .L2598
	clr.b %d1
	move.w #4,%a0
.L2596:
	cmp.l %a0,%d2
	jls .L2597
	addq.b #1,%d1
	clr.l %d0
	move.b (%a1,%a0.l),%d0
	lsl.l #2,%d0
	lea 2(%a0,%d0.l),%a0
	cmp.b %d3,%d1
	jne .L2596
.L2595:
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
.L2598:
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
.L2599:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2597:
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
.L2603:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2609
	clr.l %d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	clr.l %d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2606
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2606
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
.L2609:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2606:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
	move.w 18(%a5),%d0
.L2611:
	bfextu %d0{#16:#8},%d1
	move.l %d1,%a0
	clr.l %d1
	move.b %d0,%d1
	bftst %d0{#16:#8}
	jeq .L2612
	move.w %a0,%d0
	cmp.b #2,%d0
	jeq .L2613
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item
	lea (12,%sp),%sp
	move.w %d0,%d1
	move.w #-1,%a0
.L2615:
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
.L2613:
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
.L2612:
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
.L2620:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2628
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
	jhi .L2623
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2623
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
	jhi .L2625
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2625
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
.L2628:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2625:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_18
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2623:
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
.L2630:
	moveq #25,%d0
	cmp.l %d1,%d0
	jcc .L2636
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
	jhi .L2633
	sub.l %d0,%d1
	moveq #13,%d2
	cmp.l %d1,%d2
	jcc .L2633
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
.L2636:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2633:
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
.L2638:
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
	jcc .L2639
	move.l 8(%a5),%a3
	move.b (%a3,%d0.l),%d4
	jeq .L2657
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a1
	sub.l %d0,%a1
	add.l 8(%a5),%d0
	move.l %d0,-18(%a5)
	clr.l %d2
	sub.l %a0,%a0
	move.w %a2,%a2
.L2644:
	cmp.l %a1,%d2
	jcc .L2643
	moveq #1,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2643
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
	jcc .L2643
	moveq #3,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2643
	cmp.l %d1,%a2
	jle .L2646
	addq.l #1,%a0
	addq.l #4,%d2
	cmp.l %d4,%a0
	jne .L2644
	lsl.l #2,%d4
	subq.l #2,%d4
	cmp.l %a1,%d4
	jcc .L2643
	moveq #1,%d1
	or.l %d4,%d1
	cmp.l %a1,%d1
	jcc .L2643
	move.l -18(%a5),%a0
	clr.w %d0
	move.b (%a0,%d4.l),%d0
	lsl.w #8,%d0
	move.b (%a0,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2637:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2657:
	move.l #256,%d0
.L2640:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2646:
	move.l -18(%a5),%a3
	move.b (%a3,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a3,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l %a0
	jeq .L2637
	move.l %d2,%d3
	subq.l #4,%d3
	cmp.l %a1,%d3
	jcc .L2643
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a1,%d4
	jcc .L2643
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
	jcc .L2643
	moveq #1,%d4
	or.l %d2,%d4
	cmp.l %a1,%d4
	jcc .L2643
	cmp.l %d1,%d3
	jge .L2637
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
.L2643:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2639:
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
.L2659:
	cmp.b #7,%d1
	jhi .L2670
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
	jeq .L2676
.L2670:
	clr.w %d1
.L2660:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2676:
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
	jlt .L2677
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jlt .L2678
.L2662:
	asr.l #4,%d0
	move.l %d0,-40(%a5)
	move.l -36(%a5),%a2
	move.w 60(%a2),%a2
	move.l %a2,-36(%a5)
	move.w -18(%a5),%a0
	move.w -32(%a5),%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L2663
	tst.w -32(%a5)
	jlt .L2671
	cmp.w #-2047,-28(%a5)
	jge .L2665
	move.l #-32768,%d0
	sub.l %a0,%d0
	move.l %d0,-28(%a5)
	move.l #32767,%d1
	sub.l %a2,%d1
	move.l #-32768,%d0
.L2666:
	add.l %d1,%d1
	cmp.l %a1,%d1
	jgt .L2673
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
.L2680:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2663:
	move.w -32(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-32(%a5)
.L2664:
	cmp.w #-2047,-28(%a5)
	jlt .L2672
.L2679:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
.L2667:
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l -32(%a5),%d1
	sub.l -36(%a5),%d1
	jpl .L2666
	move.l -36(%a5),%d1
	sub.l -32(%a5),%d1
	jra .L2666
.L2678:
	moveq #15,%d1
	add.l %d1,%d0
	jra .L2662
.L2677:
	moveq #15,%d2
	add.l %d2,%d1
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jge .L2662
	jra .L2678
.L2672:
	move.l #-32768,%d0
	jra .L2667
.L2671:
	move.l #-32768,-32(%a5)
	cmp.w #-2047,-28(%a5)
	jlt .L2672
	jra .L2679
.L2673:
	clr.w %d1
	move.l %a1,%d2
	asr.l #4,%d2
	move.l -40(%a5),%d0
	asr.l #4,%d0
	muls.l %d0,%d2
	move.l %d2,%a1
	jra .L2680
.L2665:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l #32767,%d1
	sub.l -36(%a5),%d1
	jra .L2666
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene:
	link.w %a5,#-52
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2682:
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
.L2683:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2749
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2688:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2726
	cmp.b #-1,%d0
	jeq .L2726
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2752
.L2686:
.L2726:
.L2687:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2688
.L2749:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2753
.L2689:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2754
	tst.b %d1
	jeq .L2700
	lea (1744,%a4),%a0
	and.l #255,%d1
	add.l %a0,%d1
	clr.b %d0
.L2698:
	addq.l #1,%a0
	cmp.b #31,%d0
	jhi .L2699
	and.l #255,%d0
	move.b -1(%a0),188(%a3,%d0.l)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2699:
	cmp.l %d1,%a0
	jne .L2698
.L2700:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2755
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2701:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2702:
	cmp.l %a0,%a1
	jeq .L2756
.L2706:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2757
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2706
.L2756:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2758
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2759
	tst.b %d3
	jne .L2760
.L2711:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2725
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
.L2757:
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
	jra .L2702
.L2725:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -92(%a5),#23804
	unlk %a5
	rts
.L2758:
	move.b -41(%a5),%d0
	btst #0,%d0
	jeq .L2761
.L2723:
	move.b #1,-41(%a5)
	jra .L2711
.L2753:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2689
	clr.l %d2
	move.b -2(%a5),%d2
	and.l #255,%d1
	add.l %d2,%d1
	lea 72(%a3,%d2.l),%a1
	lea 608(%a4,%d2.l),%a0
	moveq #64,%d0
	cmp.l %d2,%d0
	jhi .L2762
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
.L2693:
	cmp.l %a0,%a2
	jeq .L2763
	move.b (%a0),%d0
	addq.l #1,%a0
	btst #0,%d0
	jeq .L2764
	st %d0
.L2704:
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2693
	jra .L2689
.L2752:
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
	jhi .L2765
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
	jra .L2683
.L2761:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2716:
	tst.l (%a2)
	jne .L2766
.L2717:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2716
.L2767:
	clr.b -41(%a5)
	jra .L2711
.L2766:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2723
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2716
	jra .L2767
.L2760:
	lea (2196,%a4),%a2
	clr.l %d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2714:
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
	jhi .L2715
	and.l #255,%d2
	move.w -30(%a5),150(%a3,%d2.l*2)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2715:
	cmp.l %a2,%d3
	jne .L2714
	jra .L2711
.L2764:
	move.b 1071(%a0),%d0
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2693
	jra .L2689
.L2765:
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
	jra .L2683
.L2762:
	moveq #64,%d2
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
	jra .L2693
.L2754:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2763:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2759:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2755:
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
.L2769:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2770
	cmp.w #2,%d0
	jeq .L2771
	tst.w %d0
	jne .L2772
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2786
.L2772:
	clr.b %d0
.L2779:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2771:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2772
	cmp.b #-1,%d0
	jeq .L2772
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
.L2770:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
.L2786:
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
	jhi .L2772
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2772
	clr.l %d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2787
	move.l -18(%a5),%a0
	move.b 608(%a0,%d0.l),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2787:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2789:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2790
	tst.b %d0
	jne .L2985
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2795
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2792:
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
	jhi .L2887
.L2987:
	tst.b %d1
	jeq .L2887
	move.l #67174399,%d0
.L2788:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2790:
	cmp.w #179,-84(%a5)
	jgt .L2884
	tst.b %d0
	jne .L2884
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2795
	tst.b -118(%a5)
	jne .L2884
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2884
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2986
	move.w #-1,-100(%a5)
.L2826:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2849
	btst #0,502(%a2)
	jeq .L2982
.L2849:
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
	jeq .L2982
	move.w -100(%a5),%d2
	bfextu %d2{#16:#8},%d0
	bftst %d2{#16:#8}
	jeq .L2851
	cmp.b #2,%d0
	jhi .L2852
	clr.l %d0
	move.w %d2,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2985:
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
	jls .L2987
.L2887:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2888
	tst.b %d0
	jeq .L2888
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2884:
	moveq #0,%d0
	not.w %d0
.L2793:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2888:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2889
	tst.b %d0
	jeq .L2889
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2889:
	tst.b -116(%a5)
	jeq .L2800
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2884
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2861
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2988
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2800:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2802
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2989
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2986:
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
	jls .L2886
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%a1
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2828
	moveq #64,%d1
.L2828:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (608,%a2),%a2
	move.l %a2,-92(%a5)
.L2829:
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
.L2830:
	cmp.l -88(%a5),%d0
	jeq .L2990
	move.l %d0,%d1
	addq.l #1,%d1
	btst #0,(%a0)
	jeq .L2991
	addq.l #1,%a0
	cmp.l %a1,%d1
	jeq .L2827
	move.l %d1,%d0
	jra .L2830
.L2851:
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
	jge .L2852
.L2982:
	clr.l %d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2886:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2827:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2834
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2826
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2836:
.L2837:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2838
	cmp.b -118(%a5),%d0
	jne .L2837
	jra .L2826
.L2802:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2806
	tst.b %d0
	jeq .L2806
	clr.l %d1
.L2804:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	clr.l %d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2795
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2853
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2991:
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
	jge .L2845
	cmp.w %d2,%d0
	jgt .L2845
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2845
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2845
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2845
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2845:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2847
	move.b -119(%a5),%d0
.L2847:
	and.l #255,%d0
	move.l %d0,%a1
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2848
	moveq #64,%d1
.L2848:
	cmp.l -122(%a5),%a1
	jeq .L2827
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
	jra .L2830
.L2838:
	cmp.b #7,-116(%a5)
	jhi .L2839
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
	jle .L2992
.L2843:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2844
	move.b -118(%a5),%d0
.L2844:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2837
	jra .L2826
.L2992:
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
	jeq .L2843
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2843
.L2852:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2989:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2993
	moveq #24,%d0
	lsl.l %d0,%d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2994:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2861:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2806:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2890
	tst.b %d0
	jeq .L2890
	moveq #1,%d1
	jra .L2804
.L2853:
	move.l #256,%d0
	move.l 8(%a5),%a2
	or.b 188(%a2,%a0.l),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2993:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2788
	moveq #24,%d2
	lsl.l %d2,%d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2994
.L2988:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2864
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2865
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2866
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2867
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2890:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2891
	tst.b %d0
	jeq .L2891
	moveq #2,%d1
	jra .L2804
.L2864:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2891:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2892
	tst.b %d0
	jeq .L2892
	moveq #3,%d1
	jra .L2804
.L2865:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2892:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2893
	tst.b %d0
	jeq .L2893
	moveq #4,%d1
	jra .L2804
.L2866:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2893:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2894
	tst.b %d0
	jeq .L2894
	moveq #5,%d1
	jra .L2804
.L2867:
	move.l #393215,%d0
.L2796:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2894:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2895
	tst.b %d0
	jeq .L2895
	moveq #6,%d1
	jra .L2804
.L2895:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2896
	tst.b %d0
	jeq .L2896
	moveq #7,%d1
	jra .L2804
.L2896:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2897
	tst.b %d0
	jeq .L2897
	moveq #8,%d1
	jra .L2804
.L2897:
	tst.b -106(%a5)
	jeq .L2898
	tst.b %d0
	jeq .L2898
	moveq #9,%d1
	jra .L2804
.L2898:
	tst.b -118(%a5)
	jeq .L2899
	tst.b %d0
	jeq .L2899
	moveq #10,%d1
	jra .L2804
.L2899:
	tst.b -116(%a5)
	jeq .L2900
	tst.b %d0
	jeq .L2900
	moveq #11,%d1
	jra .L2804
.L2900:
	tst.b -114(%a5)
	jeq .L2901
	tst.b %d0
	jeq .L2901
	moveq #12,%d1
	jra .L2804
.L2901:
	tst.b -102(%a5)
	jeq .L2902
	tst.b %d0
	jeq .L2902
	moveq #13,%d1
	jra .L2804
.L2902:
	tst.b -96(%a5)
	jeq .L2903
	tst.b %d0
	jeq .L2903
	moveq #14,%d1
	jra .L2804
.L2903:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2904
	tst.b %d0
	jeq .L2904
	moveq #15,%d1
	jra .L2804
.L2904:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2834:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2990:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2839:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2795:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d3
.L2996:
	tst.l 68(%sp)
	jeq .L2995
	move.l 2240(%a1),%d2
	move.l 68(%sp),%d4
	add.l %a0,%d4
	move.l %d2,%d0
.L3004:
	addq.l #1,%a0
	cmp.l #1999,%d0
	jhi .L3005
	move.b -1(%a0),%d1
	cmp.b #32,%d1
	jcc .L3006
	moveq #32,%d1
.L3006:
	move.b %d1,(%a1,%d0.l)
	move.l 2240(%a1),%d0
	addq.l #1,%d0
	move.l %d0,2240(%a1)
.L3005:
	cmp.l %d4,%a0
	jne .L3004
	cmp.l %d0,%d2
	jcc .L2995
	move.l 2244(%a1),%a0
	moveq #39,%d1
	cmp.l %a0,%d1
	jcs .L2995
	move.l 60(%sp),%d4
	subq.l #4,%d4
	cmp.l #2000,%d0
	jhi .L3008
	move.l %d0,%d6
	sub.l %d2,%d6
	lea (%a1,%d2.l),%a3
	moveq #1,%d1
	cmp.l 60(%sp),%d1
	jcc .L3000
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d1
	cmp.l 60(%sp),%d1
	jcc .L3001
	cmp.l %d4,%d7
	jhi .L3009
.L3003:
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %d4,%d1
	jhi .L3009
	tst.b %d5
	jne .L3010
	tst.l %d6
	jne .L3034
.L3023:
	moveq #1,%d6
.L3011:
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
	jls .L2995
	moveq #39,%d2
	cmp.l %a0,%d2
	jcs .L2995
.L3007:
	cmp.l #2000,%d0
	jhi .L3008
	move.l %d0,%d6
	sub.l %d1,%d6
	lea (%a1,%d1.l),%a3
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	cmp.l %d4,%d7
	jhi .L3009
	move.l %d1,%d2
	jra .L3003
.L2995:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3010:
	tst.l %d6
	jeq .L3023
	add.l %a1,%d0
	move.l %d0,40(%sp)
	clr.l %d1
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3014:
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jhi .L3015
.L3036:
	lea (4,%a2),%a5
.L3016:
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jhi .L3035
.L3017:
	addq.l #1,%a3
	addq.l #1,%a4
	cmp.l 40(%sp),%a3
	jeq .L3011
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jls .L3036
.L3015:
	and.l #255,%d0
	lea 4(%a2,%d0.l),%a5
	cmp.b #32,%d7
	jne .L3016
	move.l %a4,44(%sp)
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jls .L3017
.L3035:
	tst.l 44(%sp)
	jne .L3018
	move.l %a4,44(%sp)
.L3018:
	move.l 44(%sp),%d6
	jne .L3011
	moveq #1,%d6
	jra .L3011
.L3008:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3034:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3009:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3001:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3000:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCs2t2HQCwUxyO_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCs2t2HQCwUxyO_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, @function
f__RINvNtCs2t2HQCwUxyO_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 31(%sp),18(%sp)
	move.b 35(%sp),19(%sp)
.L3038:
	clr.l %d0
	move.b 27(%sp),%d0
	move.w .L3041(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3041:
	.word .L3037-.L3041
	.word .L3047-.L3041
	.word .L3046-.L3041
	.word .L3045-.L3041
	.word .L3044-.L3041
	.word .L3043-.L3041
	.word .L3037-.L3041
	.word .L3042-.L3041
	.word .L3037-.L3041
.L3040:
.L3037:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3043:
	pea 201.w
	pea 45.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_28_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_29_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_30_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_31_llvm_10585295122071666629,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
.L3042:
	pea 200.w
	pea 11.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_32_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_13_llvm_10585295122071666629,36(%sp)
.L3059:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
.L3047:
	pea 255.w
	pea 29.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_7_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 255.w
	pea 37.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_8_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	tst.b 18(%sp)
	jeq .L3058
	pea 203.w
	pea 20.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_10_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_11_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3051:
	pea 206.w
	pea 11.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3060:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_13_llvm_10585295122071666629,36(%sp)
	jra .L3059
.L3046:
	pea 201.w
	pea 16.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_14_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_15_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_16_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3052
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_18_llvm_10585295122071666629,%d0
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
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_11_llvm_10585295122071666629,36(%sp)
.L3061:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
.L3045:
	pea 255.w
	pea 39.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_19_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_20_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_21_llvm_10585295122071666629,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
.L3044:
	pea 201.w
	pea 43.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_22_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_23_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_24_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_25_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_26_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_27_llvm_10585295122071666629,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add
.L3058:
	pea 200.w
	pea 5.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_9_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3060
.L3052:
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_17_llvm_10585295122071666629,%d0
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
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_11_llvm_10585295122071666629,36(%sp)
	jra .L3061
	.size	f__RINvNtCs2t2HQCwUxyO_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, .-f__RINvNtCs2t2HQCwUxyO_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open:
	link.w %a5,#-524
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3063:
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
	jne .L3178
.L3065:
	movem.l -564(%a5),#23804
	unlk %a5
	rts
.L3178:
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
	jsr f__RINvNtCs2t2HQCwUxyO_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3066
	cmp.b #8,%d2
	jne .L3065
	pea 255.w
	pea 18.w
	pea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_21
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	lea (24,%sp),%sp
	moveq #2,%d0
	move.l -504(%a5),%a0
	cmp.l 40(%a0),%d0
	jcc .L3067
	move.l 36(%a0),%a0
	move.b 2(%a0),%d5
	jeq .L3065
	and.l #255,%d5
	clr.l %d3
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,%a3
	move.l -504(%a5),%a4
.L3070:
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
	jeq .L3065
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
	jne .L3070
	jra .L3065
.L3066:
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game5check5RIGHT,%a4
	sub.l %a3,%a3
	clr.l -496(%a5)
.L3071:
	move.l %a3,%d1
	lsr.l #1,%d1
	mulu.l #2454267027,%d0:%d1
	bfexts %d0{#14:#16},%d0
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game5check5ASKED(%d0.l*4),%a0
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
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game5check5ASKED(%d0.l*4),%a0
	move.l (%a0),%d3
	tst.l %d3
	jeq .L3140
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
	jne .L3073
	moveq #-1,%d4
	cmp.l %d3,%d4
	jne .L3073
	move.l %d0,%d1
	add.l %d2,%d1
	lsl.l #5,%d0
	move.l %d0,%d5
	sub.l %d1,%d5
	moveq #1,%d7
	move.l %d7,-524(%a5)
	clr.l -520(%a5)
.L3074:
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
	jmi .L3079
.L3186:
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
	jmi .L3081
.L3187:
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
	jne .L3071
.L3188:
	clr.l %d3
	clr.l %d5
	lea (-160,%a5),%a3
	lea memset,%a6
	lea (-160,%a5),%a0
	move.l %a0,-520(%a5)
.L3083:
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
.L3084:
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
.L3085:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3085
	move.l %d3,%d0
	add.l %d4,%d0
	cmp.l #160,%d0
	jhi .L3087
	cmp.l %d4,%d0
	jcs .L3087
	cmp.l -516(%a5),%d2
	jhi .L3179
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
.L3090:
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
	jne .L3091
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3090
.L3092:
	cmp.w #160,%a1
	jhi .L3093
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3180
.L3094:
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3084
.L3190:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3083
	move.l -496(%a5),%d0
	add.l %d5,%d0
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+220
	lea stack,%a0
	clr.l %d0
.L3086:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3181
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3086
	move.w #10240,%d0
.L3100:
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 4(%a4),%d0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25,%a0
	clr.l %d1
	lea (f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0),%a3
.L3101:
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3102
.L3107:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3182
.L3103:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3116
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	move.l 16(%a4),%d0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 20(%a4),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_27,%a0
	clr.l %d1
.L3109:
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3110
.L3115:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3183
.L3111:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3116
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
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629(%d0.l*2),%a4
	move.w 168(%a4),%d3
	move.w 152(%a4),%d1
	clr.l -260(%a5)
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_28,%a0
	lea (24,%sp),%sp
	clr.l %d0
.L3117:
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3118
	move.b (%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3118:
	addq.l #1,%a0
	cmp.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_28+38,%a0
	jne .L3117
	and.l #65535,%d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	tst.w %d1
	jne .L3119
	moveq #1,%d1
.L3119:
	and.l #65535,%d1
	divu.l %d1,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3116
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
	move.w g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+226,%d0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_29,%a0
	clr.l %d1
.L3120:
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3121
.L3126:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3184
.L3122:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3116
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
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5count
	move.w g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+222,%a0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_33,-352(%a5)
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
.L3127:
	move.l 4(%a4),%d0
	jne .L3128
.L3132:
	move.l 8(%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	lea (12,%a4),%a4
	addq.l #8,%sp
	cmp.l -520(%a5),%a4
	jne .L3127
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3116
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.w g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+220,%d1
	move.w g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+224,%d0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_34,%a0
	clr.l %d1
.L3133:
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3134
.L3139:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3185
.L3135:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3116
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
.L3140:
	clr.l -524(%a5)
	clr.l %d5
	moveq #32,%d6
	move.l %d6,-520(%a5)
.L3072:
	tst.l %d2
	jne .L3074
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
	jpl .L3186
.L3079:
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
	jpl .L3187
.L3081:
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
	jne .L3071
	jra .L3188
.L3073:
	move.l %d2,%d1
	divs.l %d3,%d1
	add.l %d1,%d0
	move.l %d0,%d5
	lsl.l #5,%d5
	sub.l %d0,%d5
	move.w %d2,%d0
	moveq #-1,%d4
	cmp.l %d3,%d4
	jeq .L3075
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
	jeq .L3076
	move.w %d2,%a0
	ext.l %d1
	move.l %a0,%d4
	divsl.l %d1,%d1:%d4
	add.l %d1,%d0
.L3076:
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
	jra .L3072
.L3075:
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
	jra .L3072
.L3180:
	move.l %a4,%d1
	add.l %d3,%d1
.L3096:
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jne .L3189
.L3097:
	addq.l #1,%a4
	cmp.l %d1,%a4
	jeq .L3094
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jeq .L3097
.L3189:
	addq.l #1,%d5
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3084
	jra .L3190
.L3091:
	addq.l #1,%d5
	jra .L3092
.L3181:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 4(%a4),%d0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25,%a0
	clr.l %d1
	lea (f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0),%a3
	jra .L3101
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
.L3182:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3107
	jra .L3102
.L3110:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3113:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3114
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3114:
	cmp.l %d1,%a0
	jne .L3113
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3111
.L3183:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3115
	jra .L3110
.L3121:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3124:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3125
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3125:
	cmp.l %d1,%a0
	jne .L3124
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3122
.L3184:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3126
	jra .L3121
.L3128:
	move.l (%a4),%a0
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3130:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3131
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3131:
	cmp.l %d1,%a0
	jne .L3130
	jra .L3132
.L3134:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3137:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3138
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3138:
	cmp.l %d1,%a0
	jne .L3137
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3135
.L3185:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3139
	jra .L3134
.L3093:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_43
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3179:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L3087:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report
.L3067:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3116:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	.section	.text.f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, @function
f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L3192:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L3194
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
	jcc .L3194
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L3194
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
	jcc .L3194
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L3194
	clr.l %d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L3198
	cmp.l %a1,%d1
	jcs .L3198
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L3194:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3198:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, .-f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L3202:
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
	jeq .L3203
	clr.l %d4
	move.b %d3,%d4
.L3207:
	tst.l %d1
	jne .L3242
.L3209:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L3219:
.L3242:
	move.l %d2,%d0
	add.l %d1,%d0
	move.l %d2,%a0
	sub.l %a1,%a1
.L3205:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L3243
.L3206:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L3209
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L3206
.L3243:
	sub.l %a1,%d1
	add.l %a1,%d2
	subq.l #1,%d4
	jne .L3207
.L3208:
.L3203:
	tst.l %d1
	jne .L3244
	tst.l %d2
	jeq .L3209
	move.w #60,10(%a2)
.L3215:
	move.b %d3,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L3244:
	move.l %d2,%a1
	add.l %d1,%a1
	move.l %d2,%a0
	clr.l %d0
.L3212:
	cmp.b #12,(%a0)
	jeq .L3217
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3212
	move.l %d1,%d0
.L3213:
.L3217:
	tst.l %d2
	jeq .L3209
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
	jls .L3220
	moveq #60,%d0
.L3220:
	move.w %d0,10(%a2)
	jne .L3215
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5label, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L3246:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3247
	cmp.w #2,%d0
	jeq .L3248
	tst.w %d0
	jne .L3251
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L3250:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L3249:
	unlk %a5
	rts
.L3248:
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
	jra .L3249
.L3251:
	moveq #1,%d0
	clr.l %d1
	unlk %a5
	rts
.L3247:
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
	jra .L3249
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5label, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5order, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L3255:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L3256
	tst.b -154(%a5)
	jne .L3351
.L3256:
	btst #0,500(%a2)
	jne .L3352
	cmp.w #-1,%d3
	jeq .L3270
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3284
	cmp.w #2,%d0
	jeq .L3285
	tst.w %d0
	jne .L3286
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3353
.L3287:
	cmp.b #-1,%d2
	jeq .L3294
	and.l #255,%d2
.L3290:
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
	jeq .L3305
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3292:
	clr.l %d1
.L3296:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3297
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3297:
	cmp.l %d0,%a0
	jne .L3296
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3298
	lea -84(%a5,%d1.l),%a0
.L3295:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3298:
	tst.l -178(%a5)
	jeq .L3270
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3300:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3301
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3301:
	cmp.l -190(%a5),%d0
	jne .L3300
.L3270:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3352:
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
	jne .L3354
	lea (-84,%a5),%a0
.L3260:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3280:
	tst.l -178(%a5)
	jeq .L3270
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3282:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3283
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3283:
	cmp.l -190(%a5),%d0
	jne .L3282
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3351:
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
	jne .L3355
	lea (-84,%a5),%a0
.L3257:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3265:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L3266
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3268:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3269
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3269:
	cmp.l %d0,%a0
	jne .L3268
.L3266:
	cmp.w -180(%a5),%d3
	jeq .L3270
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3271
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
	jne .L3348
.L3272:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3275
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3275:
	tst.l -178(%a5)
	jeq .L3270
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3276:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3277
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3277:
	cmp.l -190(%a5),%d0
	jne .L3276
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3354:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d1
.L3278:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3279
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3279:
	cmp.l %d0,%a0
	jne .L3278
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3280
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3280
.L3285:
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
	jra .L3287
.L3271:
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
	jeq .L3275
.L3348:
	move.l %d0,%a0
	add.l %d1,%d0
.L3273:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3274
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3274:
	cmp.l %a0,%d0
	jne .L3273
	jra .L3272
.L3305:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3298
.L3284:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L3294
	move.b -151(%a5),%d2
	jra .L3287
.L3294:
	clr.l %d2
	jra .L3290
.L3353:
	cmp.b #-1,%d2
	jeq .L3286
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
	jne .L3290
.L3286:
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_24,%a0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_24+5,%d0
	clr.l %d1
	jra .L3296
.L3355:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d2
.L3263:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3264
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3264:
	cmp.l %d0,%a0
	jne .L3263
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3265
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L3265
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5order, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a2
	move.b 63(%sp),%d6
	move.w 66(%sp),%a6
.L3357:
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
	jeq .L3358
	and.l #255,%d3
	lea (684,%a2),%a3
	moveq #1,%d2
	clr.l %d4
	lea memmove,%a4
.L3359:
	cmp.b (%a3),%d6
	jeq .L3361
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3362
	pea 16.w
	pea -12(%a3)
	move.w %d4,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a2,%d0.l)
	jsr (%a4)
	addq.l #1,%d4
	lea (12,%sp),%sp
.L3361:
	cmp.l %d3,%d2
	jeq .L3379
.L3360:
	addq.l #1,%d2
	lea (16,%a3),%a3
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3359
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3358:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3376
	moveq #60,%d0
	move.l #672,%d3
.L3367:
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
.L3379:
	move.b %d4,%d3
	move.b %d4,2250(%a2)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%d2
	jeq .L3363
.L3376:
	move.l %d0,%a1
	add.l %d1,%a1
	move.l %d0,%a0
	clr.l %d2
.L3364:
	cmp.b #12,(%a0)
	jeq .L3363
	addq.l #1,%a0
	addq.l #1,%d2
	cmp.l %a1,%a0
	jne .L3364
	move.l %d1,%d2
.L3363:
	cmp.b #7,%d3
	jhi .L3365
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
	jls .L3367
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
.L3365:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_34
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3362:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L3381:
	move.l 8(%a5),%a0
	move.l 90(%a0),%a2
	move.l 94(%a0),%d2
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
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L3394
	clr.w %d0
.L3382:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3394:
	move.l -36(%a5),-44(%a5)
	move.l 8(%a5),%a0
	move.b 106(%a0),-39(%a5)
	move.l -44(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -16(%a5)
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a4
	jsr (%a4)
	lea (16,%sp),%sp
	move.b -39(%a5),%d0
	cmp.b -3(%a5),%d0
	jeq .L3386
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L3384
	clr.l %d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L3385
.L3386:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L3389
	move.l 8(%a5),%a0
	move.l -44(%a5),%d0
	move.b 430(%a0,%d0.l),%d0
	and.l #255,%d0
	move.l %d0,%a4
	moveq #1,%d0
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3387:
	cmp.b -21(%a5),%d5
	jne .L3388
	cmp.b -20(%a5),%d4
	jne .L3388
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L3395
.L3388:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L3386
.L3385:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L3387
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L3385
	jra .L3386
.L3395:
	move.l -52(%a5),-44(%a5)
	jra .L3386
.L3389:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3384:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L3397:
	move.l 12(%a5),-(%sp)
	move.l 94(%a2),-(%sp)
	move.l 90(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L3398
	cmp.b #10,%d0
	jeq .L3398
.L3399:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L3400
	move.l 12(%a5),%a0
	cmp.b #1,367(%a2,%a0.l)
	jeq .L3401
	clr.l %d0
.L3402:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3398:
	btst #0,-2(%a5)
	jeq .L3399
	move.l -16(%a5),%d1
	jra .L3399
.L3401:
	move.w 14(%a5),%a0
	move.l %a0,%d0
	lsl.l #2,%d0
	move.l 110(%a2,%d0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3400:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L3412:
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L3413
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L3435
	move.l 28(%sp),%a0
	lea 367(%a0,%a5.l),%a0
	move.l %a0,6(%sp)
.L3417:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L3418
	cmp.b #2,%d0
	jeq .L3419
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L3436
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5begin_llvm_1449804890519636657
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L3417
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	clr.l %d0
.L3427:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3413:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	clr.l %d0
	jra .L3427
.L3418:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657
	addq.l #8,%sp
	tst.l %d0
	jeq .L3437
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3419:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	clr.l %d0
	jra .L3427
.L3436:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L3417
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	clr.l %d0
	jra .L3427
.L3437:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	clr.l %d0
	jra .L3427
.L3435:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_5_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both:
	link.w %a5,#-20
	movem.l #15392,-(%sp)
	move.w 22(%a5),%d2
.L3439:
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
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need,%a2
	jsr (%a2)
	move.l -8(%a5),%d5
	lea (24,%sp),%sp
	jeq .L3445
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
	jeq .L3446
	move.l %d5,(%a0)
	move.l -20(%a5),4(%a0)
	move.l %d0,8(%a0)
	move.l -12(%a5),12(%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L3441:
.L3445:
	move.l 8(%a5),%a0
	move.w -4(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L3446:
	move.w -12(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store6unpack_llvm_1449804890519636657,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store6unpack_llvm_1449804890519636657, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store6unpack_llvm_1449804890519636657:
	link.w %a5,#-68
	movem.l #14336,-(%sp)
	move.l %a0,-66(%a5)
.L3448:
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
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657
	lea (16,%sp),%sp
	btst #0,-47(%a5)
	jne .L3471
	moveq #1,%d1
	clr.b -61(%a5)
.L3449:
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3471:
	move.l -46(%a5),-56(%a5)
	move.l -56(%a5),-(%sp)
	move.l 8(%a5),%a0
	move.l 94(%a0),-(%sp)
	move.l 90(%a0),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),-60(%a5)
	lea (16,%sp),%sp
	move.l -60(%a5),%a1
	cmp.l 32(%a5),%a1
	jls .L3472
	moveq #3,%d1
.L3476:
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3472:
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -36(%a5)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need
	move.l -36(%a5),%d0
	lea (24,%sp),%sp
	jeq .L3473
	move.l -32(%a5),%d1
	btst #0,-2(%a5)
	jne .L3474
	cmp.l -60(%a5),%d1
	jne .L3456
	move.l -60(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l 28(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L3455:
	st %d1
.L3477:
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3473:
	move.b -32(%a5),%d1
	jeq .L3451
	move.b -31(%a5),-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3451:
	move.l 8(%a5),%a0
	tst.w (%a0)
	jeq .L3475
	pea 1.w
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-52,%a5),%a0
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4step_llvm_1449804890519636657,%a1
	jsr (%a1)
	move.b -52(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #-1,%d1
	jeq .L3451
	move.b -51(%a5),-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3474:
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
	jeq .L3455
	moveq #3,%d1
	jra .L3476
.L3475:
	move.b #1,366(%a0)
	clr.l -(%sp)
	move.l 28(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	move.l 12(%a5),%a1
	pea 24(%a1)
	pea 6(%a0)
	lea (-50,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	move.b -50(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #-1,%d1
	jeq .L3458
	move.b -49(%a5),-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3458:
	pea 1.w
	pea 11264.w
	move.l 12(%a5),%a0
	pea 24(%a0)
	move.l 8(%a5),%a1
	pea 6(%a1)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L3459
	btst #0,%d0
	jeq .L3458
	st %d1
	jra .L3477
.L3459:
	move.b %d0,-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L3456:
	jsr (f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store6unpack_llvm_1449804890519636657, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store6unpack_llvm_1449804890519636657
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L3479:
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
	jeq .L3513
.L3478:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L3513:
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
	jeq .L3478
	move.l 82(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 82(%sp),%d0
	jcc .L3481
	moveq #64,%d0
	move.l %d0,78(%sp)
.L3481:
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
.L3482:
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
	jne .L3482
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
.L3483:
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
.L3480:
.L3484:
	cmp.l %d3,%d4
	jls .L3485
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L3485
	move.l (%a2),%d0
	addq.l #4,%a2
	clr.l %d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L3490
	cmp.l %d5,%d6
	jeq .L3488
	move.l %d5,%d1
	muls.l 12(%a6),%d1
	add.l 16(%a6),%d1
	moveq #0,%d0
	not.b %d0
	and.l %d6,%d0
	add.l %d1,%d0
	cmp.l 4(%a6),%d0
	jcc .L3489
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L3490
.L3488:
	move.b 96(%sp,%d5.l),%d0
	jeq .L3514
	cmp.b #1,%d0
	jeq .L3494
.L3490:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L3484
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 82(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L3483
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L3514:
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
	jeq .L3493
	move.b #1,96(%sp,%d5.l)
.L3494:
	move.b (%a3),%d0
	jeq .L3515
	cmp.b #1,%d0
	jne .L3490
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3490
.L3493:
	move.b #2,96(%sp,%d5.l)
	jra .L3490
.L3515:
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
	jeq .L3516
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3490
.L3516:
	move.b #2,(%a3)
	jra .L3490
.L3485:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3489:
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
.L3518:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L3538
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L3520
.L3523:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L3521:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L3520:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L3539
	clr.w -84(%a5)
.L3522:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3540
.L3530:
	st -81(%a5)
	lea (-20,%a5),%a2
.L3524:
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
	jeq .L3527
	clr.l %d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L3528:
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
	jne .L3521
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
	jne .L3528
.L3527:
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
.L3540:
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
	jne .L3521
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L3524
.L3539:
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
	jeq .L3523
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
	jeq .L3530
	jra .L3540
.L3538:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7picture, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7picture:
	link.w %a5,#-1248
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3542:
	lea (-336,%a5),%a3
	move.l %a5,-1234(%a5)
	move.l %a3,%a0
.L3543:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1234(%a5),%a0
	jne .L3543
	btst #0,185(%a4)
	jne .L3544
	btst #0,834(%a4)
	jne .L4162
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3552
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
.L3871:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3915
	move.b 839(%a4),%d0
.L3578:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3548
	tst.b %d1
	jeq .L3585
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3583:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3878
	and.l #255,%d0
	lsl.l #4,%d0
	lea 368(%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1022(%a5)
	move.l 8(%a2),-1018(%a5)
	move.l 12(%a2),-1014(%a5)
.L3584:
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3583
.L3585:
	moveq #24,%d6
	cmp.l -1158(%a5),%d6
	jcs .L4163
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
.L3586:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3586
	move.l %d0,-1126(%a5)
	move.l %a0,-1090(%a5)
	move.l 274(%a4),-1202(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),%d5
	jne .L3587
	move.l -762(%a5),%a6
	moveq #4,%d0
	cmp.l %a6,%d0
	jcc .L3588
	move.l -766(%a5),-1234(%a5)
	move.l -1234(%a5),%a0
	move.b 4(%a0),%d0
	jne .L4164
.L3587:
	move.l -1202(%a5),%a2
	clr.l 4088(%a2)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a3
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
	jhi .L3548
	cmp.b #1,%d0
	jls .L4165
	move.l %a5,%d6
	add.l #-964,%d6
	move.l %d6,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3602:
	move.l %d5,%a0
	move.l %d4,%d3
.L3603:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3604
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3604
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3607
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3603
.L3607:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3602
	move.l %d7,%d0
	lsl.l #2,%d0
	add.l %d6,%d0
	move.l %d0,-1146(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1182(%a5)
	jne .L3609
.L3879:
	move.l %d6,%a6
	lea (4,%a6),%a2
	move.l %a2,-1226(%a5)
.L3608:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l -1202(%a5),-(%sp)
	lea f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	move.l -1226(%a5),%a3
	cmp.l -1146(%a5),%a3
	jeq .L3613
	move.l -1146(%a5),%d2
	move.l -1202(%a5),%d3
.L3614:
	addq.l #4,-1226(%a5)
	move.l -1226(%a5),%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d3,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l %d2,%a3
	jne .L3614
.L3613:
	move.b 70(%a4),-1198(%a5)
	cmp.b #4,-1198(%a5)
	jhi .L3548
.L3611:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3548
	tst.b %d0
	jeq .L3618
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
.L3619:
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
	jeq .L3620
	and.l #255,%d2
	move.l %d0,%d3
.L3624:
	tst.l %d1
	jne .L4166
.L3621:
.L3675:
.L3676:
	addq.l #4,-1234(%a5)
	move.l -1190(%a5),%a3
	cmp.l -1234(%a5),%a3
	jne .L3619
.L4205:
	move.l -1226(%a5),%a4
.L3618:
	tst.l -1158(%a5)
	jeq .L3732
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
.L3692:
	move.l -1230(%a5),%a0
	move.b 12(%a0),-1231(%a5)
	move.l (%a0),-1214(%a5)
	move.l 4(%a0),-1222(%a5)
	jeq .L3896
	move.l -1222(%a5),%d4
	move.l -1214(%a5),%d5
	sub.l %a3,%a3
	clr.l -1226(%a5)
.L3704:
	move.l %d5,%d2
	add.l %d4,%d2
	move.l %d5,%a0
	sub.l %a1,%a1
.L3694:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L4167
	addq.l #1,%a0
	moveq #1,%d1
	cmp.l %d2,%a0
	jne .L3694
	move.l %d5,%a0
	move.l %d4,%d0
.L3693:
	moveq #1,%d2
	cmp.l -1210(%a5),%d2
	jcc .L3630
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
.L3703:
	cmp.l -1210(%a5),%a2
	jhi .L3631
	cmp.l %a4,%d7
	jcs .L3634
	cmp.l %d7,%d2
	jhi .L3634
	tst.l %d0
	jne .L4168
.L3696:
	tst.b %d1
	jne .L3702
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d1
	tst.l %d4
	jne .L3704
	move.l %d5,%a0
	jra .L3703
.L4162:
	btst #0,836(%a4)
	jne .L4169
	cmp.w #2,222(%a4)
	jeq .L3915
	clr.l -1158(%a5)
.L3549:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3578
	move.b %d1,%d0
	jra .L3578
.L4165:
	move.l %a5,%d6
	add.l #-964,%d6
	move.l %d7,%d1
	lsl.l #2,%d1
	add.l %d6,%d1
	move.l %d1,-1146(%a5)
	move.l -1202(%a5),%a3
	move.l 4732(%a3),-1182(%a5)
	jeq .L4170
.L3609:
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
.L3612:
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
	jeq .L4171
	tst.b %d0
	jne .L3709
	cmp.l -1122(%a5),%d5
	jeq .L4148
	move.l -1122(%a5),%a6
	addq.l #4,-1122(%a5)
.L3709:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3710
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1170(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d2
	jgt .L4172
.L3707:
	cmp.b #-1,%d3
	jeq .L3714
.L4174:
	cmp.b #63,%d3
	jhi .L3715
	and.l #255,%d3
	move.l -1170(%a5),%a0
	move.b 72(%a0,%d3.l),%d0
	cmp.b #-1,%d0
	jeq .L3715
	cmp.b #-1,-1210(%a5)
	jeq .L3714
	cmp.b -1210(%a5),%d0
	jeq .L3714
.L3715:
	addq.l #1,%a2
	cmp.l -1182(%a5),%a2
	jeq .L4173
.L3719:
	lea (16,%a3),%a3
	moveq #1,%d0
	cmp.l 4732(%a4),%a2
	jcs .L3612
	pea g_anon_e573a9a45656327fdadd32a7a4f14b36_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4172:
	move.l -1122(%a5),-1130(%a5)
	move.l -1170(%a5),%a6
.L3713:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l -1130(%a5),%d5
	jeq .L3903
	move.l -1130(%a5),%a0
	move.l (%a0),%d0
	lea (4,%a0),%a1
	move.l %a1,-1130(%a5)
	cmp.l %d7,%d0
	jcc .L3710
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	cmp.w 12(%a6,%d1.l),%d2
	jgt .L3713
	move.l %a0,%a6
	move.l %a1,-1122(%a5)
	cmp.b #-1,%d3
	jne .L4174
.L3714:
	cmp.b #1,-1226(%a5)
	jls .L3904
	move.b -1190(%a5),%d0
	jne .L3718
	moveq #1,%d0
.L3718:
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
.L3717:
	moveq #3,%d0
	cmp.l -1230(%a5),%d0
	jcc .L3720
	move.l -1234(%a5),%a0
	clr.l %d0
	move.b 3(%a0),%d0
	moveq #10,%d1
	lsl.l %d1,%d0
	move.l %d0,-1226(%a5)
	cmp.l -1174(%a5),%d0
	jhi .L4175
	move.l -1174(%a5),%a0
	sub.l -1226(%a5),%a0
	moveq #15,%d0
	cmp.l -1230(%a5),%d0
	jcc .L4176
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
	jhi .L4177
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
	jhi .L3724
	move.l %a0,%d3
	sub.l %a1,%d3
	move.l %d0,%d2
	add.l %d2,%d2
	move.l %d2,%a0
	add.l %d0,%a0
	cmp.l %d3,%a0
	jhi .L3724
	cmp.l -1214(%a5),%d1
	jhi .L3729
	move.l -1214(%a5),%a0
	sub.l %d1,%a0
	move.l %d0,%d2
	lsl.l #2,%d2
	add.l %d0,%d2
	cmp.l %a0,%d2
	jhi .L3729
	clr.w %d2
	move.b %d6,%d2
	move.w %d4,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d2,%d0
	move.w %d4,%d3
	and.w #-16,%d3
	cmp.w -1150(%a5),%d3
	jge .L3715
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1166(%a5),%d3
	jle .L3715
	move.l 4088(%a4),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3715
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
	jne .L3719
.L4173:
	move.l -1122(%a5),-1226(%a5)
	move.l -1170(%a5),%a4
	tst.l %a6
	jne .L3608
	move.b 70(%a4),-1198(%a5)
	cmp.b #4,-1198(%a5)
	jls .L3611
	jra .L3548
.L4166:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	clr.l %d0
.L3622:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L4178
.L3623:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3676
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3623
.L4178:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3624
	move.l %d3,-1222(%a5)
.L3620:
	tst.l %d1
	jne .L4179
.L3625:
	move.l -1178(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1094(%a5)
	move.l -1094(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3881
.L4207:
	move.l %d1,%d5
	move.l -1222(%a5),%d6
	sub.l %a3,%a3
	clr.l -1230(%a5)
.L3643:
	move.l %d6,%d3
	add.l %d5,%d3
	move.l %d6,%a0
	sub.l %a1,%a1
.L3628:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L4180
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3628
	move.l %d6,%a0
	move.l %d5,%d0
.L3627:
	moveq #1,%d3
	cmp.l -1094(%a5),%d3
	jcc .L3630
	move.b 1(%a2),%d4
	clr.l %d7
	move.b %d4,%d7
	move.l %d7,%a6
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d7,%d3
	lsl.l #2,%d3
	add.l %d7,%d3
.L3642:
	moveq #3,%d7
	cmp.l -1094(%a5),%d7
	jcc .L3631
	cmp.l %a4,%a6
	jhi .L3634
	cmp.l %a4,%d3
	jhi .L3634
	tst.l %d0
	jne .L4181
.L3635:
	tst.b %d2
	jne .L3641
.L4199:
	addq.w #1,%a3
	move.l %d5,%d0
	moveq #1,%d2
	tst.l %d5
	jne .L3643
	move.l %d6,%a0
	jra .L3642
.L3702:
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
	jeq .L3899
	moveq #9,%d2
.L3705:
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
	jge .L3706
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1166(%a5),%d3
	jle .L3706
	move.l -1202(%a5),%a2
	move.l 4088(%a2),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3706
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
.L3706:
	move.l -1198(%a5),%d0
	cmp.l -1230(%a5),%d0
	jne .L3692
	move.l -1186(%a5),%a4
.L3732:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3732
	move.l %d0,-1086(%a5)
	move.l %a0,-1082(%a5)
.L3733:
	lea g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068,%a2
	move.l (%a2),%d7
	tst.l %d7
	jne .L3733
	move.l -1178(%a5),%a3
	move.l 8(%a3),%d5
.L3734:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3734
	move.l %d0,-1170(%a5)
	move.l %a0,-1078(%a5)
	move.l -766(%a5),%a0
	move.l -762(%a5),%a2
	moveq #2,%d0
	cmp.l %a2,%d0
	jcc .L3735
	move.b 2(%a0),%d2
	jeq .L3736
	and.l #255,%d2
	lea (16,%a0),%a0
	lea (-16,%a2),%a1
	clr.l %d1
	moveq #16,%d0
.L3738:
	cmp.l %d0,%a2
	jcs .L4182
	jeq .L3742
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3741
	moveq #1,%d4
	cmp.l %a1,%d4
	jcc .L3742
	cmp.b #63,%d3
	jhi .L3744
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3744
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3741
	cmp.b %d4,%d3
	jeq .L3741
.L3744:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a1
	cmp.l %d2,%d1
	jne .L3738
.L3736:
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	clr.l %d6
.L3748:
	cmp.l #1023,%d1
	jls .L3746
	add.l %a0,%d6
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3905
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -996(%a5),%d4
	clr.l %d0
	lea (16,%sp),%sp
.L3749:
	cmp.b #-1,%d2
	jeq .L3750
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
.L3750:
	move.l %d6,-890(%a5)
	move.l #256,-886(%a5)
	move.b %d3,-882(%a5)
	move.l %d4,-898(%a5)
	move.l %d0,-894(%a5)
	clr.b -881(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3745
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jeq .L3751
	move.l -1182(%a5),%a3
	move.l 4(%a3),%d5
	move.l 330(%a4),%d4
	jeq .L3752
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
.L3756:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l -1226(%a5),%d3
	jls .L3757
	move.l -1226(%a5),%d3
.L3757:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jls .L3756
	move.l -1230(%a5),%d7
	move.l -1234(%a5),%a4
	move.l -1202(%a5),%a2
	clr.l 1360(%a2)
	move.l -1198(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1102(%a5)
	clr.l -1214(%a5)
.L3754:
	clr.l 344(%a4)
	move.l -1198(%a5),%a2
	move.l 4088(%a2),%d0
	jeq .L3768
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
.L3769:
	move.l %d7,%d0
	lsl.l #3,%d0
	lea -660(%a5,%d0.l),%a2
	tst.l %d7
	jne .L4183
.L3778:
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d3
	cmp.l -1234(%a5),%d3
	jls .L3785
.L4192:
	move.w 20(%a6),%d2
	move.l -1230(%a5),%a3
	cmp.w 12(%a3),%d2
	jeq .L4184
.L3786:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
.L3788:
	cmp.w 20(%a0),%d2
	jeq .L4185
.L3789:
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3788
.L3781:
	move.w 16(%a6),%d3
	clr.l %d5
	move.w %d3,%d5
	move.l %d5,-1214(%a5)
	cmp.b #1,%d6
	jls .L3793
.L4194:
	cmp.b #3,%d6
	jeq .L3794
	cmp.b #4,%d6
	jeq .L3793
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
.L3795:
	cmp.l (%a0),%d2
	jeq .L4186
.L3798:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3795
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
	jeq .L3800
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
	jhi .L4187
.L3801:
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3807
	cmp.w #6,%d3
	jhi .L3807
	moveq #72,%d3
	cmp.w %a3,%d3
	jcc .L4188
.L3807:
	moveq #39,%d2
	cmp.l %d7,%d2
	jcs .L3848
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a2)
	move.l %d4,4(%a2)
	move.l -340(%a5),%d7
	addq.l #1,%d7
	move.l %d7,-340(%a5)
.L3848:
	move.l -1226(%a5),%a2
	addq.l #1,344(%a2)
.L3787:
	lea (34,%a6),%a6
	addq.l #1,-1234(%a5)
	moveq #34,%d4
	add.l %d4,-1230(%a5)
	cmp.l -1158(%a5),%a6
	jne .L3769
.L4193:
	move.l -1060(%a5),%d7
	move.l -1226(%a5),%a4
.L3768:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1202(%a5),%a2
	move.l -1198(%a5),%a3
	move.l 4088(%a3),1360(%a2)
	move.l 4088(%a3),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3782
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
	jcs .L4189
	move.l -1178(%a5),%a3
	btst #0,265(%a3)
	jeq .L3913
	move.b #40,-1230(%a5)
.L3849:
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
	jeq .L3914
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
.L3850:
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
	jls .L3851
	add.l %d1,%d1
	lea (%a3,%d1.l),%a1
	move.w %d6,(%a1)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L3851
	lea 4(%a3,%d1.l),%a1
	move.w -1226(%a5),(%a1)
	move.l %a0,%d0
	addq.l #5,%d0
	cmp.l %d2,%d0
	jcc .L3851
	lea 8(%a3,%d1.l),%a1
	move.w #184,(%a1)
	addq.l #2,%d0
	cmp.l %d2,%d0
	jcc .L3851
	lea 12(%a3,%d1.l),%a1
	move.w -1220(%a5),(%a1)
	lea (9,%a0),%a1
	cmp.l %d2,%a1
	jcc .L3851
	lea 16(%a3,%d1.l),%a1
	move.w -1220(%a5),(%a1)
	lea (11,%a0),%a0
	move.l %a0,-1226(%a5)
	tst.l %d3
	jeq .L3857
	tst.b %d5
	jeq .L4190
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
.L3853:
	addq.l #1,%d7
	cmp.l %d2,%d1
	jcc .L3851
	lea (-4,%a0),%a2
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.w %d5,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %d2,%a1
	jcc .L3851
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d4,%d0
	cmp.l %d3,%d7
	jne .L3853
.L3857:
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
	jcc .L3851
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
	jhi .L3855
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3855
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours
	move.l 36(%a6),%d0
	lea g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3860:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3860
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
.L3550:
.L3915:
	movem.l -1288(%a5),#23804
	unlk %a5
	rts
.L4168:
	tst.b %d3
	jeq .L3697
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3699:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3897
	and.l #255,%d0
	add.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3699
.L4198:
	tst.l %a1
	jeq .L3696
	subq.l #1,%a1
	cmp.l -1226(%a5),%a1
	jls .L3696
	move.l %a1,-1226(%a5)
	jra .L3696
.L4185:
	move.w 22(%a6),%d5
	cmp.w 22(%a0),%d5
	jne .L3789
	move.l 8(%a0),%a1
	cmp.l 8(%a6),%a1
	jne .L3789
	move.l 12(%a0),%a3
	cmp.l 12(%a6),%a3
	jne .L3789
	move.w 16(%a6),%d1
	cmp.w 16(%a0),%d1
	jne .L3789
	move.w 18(%a6),%d3
	cmp.w 18(%a0),%d3
	jne .L3789
	move.b 24(%a0),%d1
	cmp.b #1,%d1
	jls .L4191
	cmp.b #1,%d6
	jls .L3789
	cmp.b %d1,%d6
	jne .L3789
	cmp.b #4,%d6
	jeq .L3791
.L3792:
	move.b 32(%a0),%d5
	cmp.b 32(%a6),%d5
	jne .L3789
	move.w 26(%a6),%d1
	cmp.w 26(%a0),%d1
	jne .L3789
	move.w 28(%a6),%d3
	cmp.w 28(%a0),%d3
	jne .L3789
	move.w 30(%a6),%d4
	cmp.w 30(%a0),%d4
	jne .L3789
	move.w (%a6),%d5
	cmp.w (%a0),%d5
	jne .L3789
	move.w 2(%a6),%d1
	cmp.w 2(%a0),%d1
	jne .L3789
	move.w 4(%a6),%d3
	cmp.w 4(%a0),%d3
	jne .L3789
	move.w 6(%a6),%d4
	cmp.w 6(%a0),%d4
	jeq .L3787
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3788
	jra .L3781
.L4183:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3779:
	cmp.w (%a0),%d0
	jle .L3780
	cmp.w 4(%a0),%d1
	jge .L3780
	cmp.w 2(%a0),%d2
	jle .L3780
	cmp.w 6(%a0),%d3
	jlt .L4149
.L3780:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3779
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d3
	cmp.l -1234(%a5),%d3
	jhi .L4192
.L3785:
	tst.l %d3
	jeq .L4149
	move.w 20(%a6),%d2
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
	jra .L3788
.L4186:
	cmp.b 38(%a0),%d1
	jne .L3798
	cmp.w 32(%a0),%d5
	jne .L3798
	cmp.w 34(%a0),%d6
	jne .L3798
	move.w 36(%a0),%d3
	cmp.w %a1,%d3
	jne .L3798
	move.l 12(%a0),%d4
	move.l 16(%a0),-1186(%a5)
	move.l 20(%a0),-1222(%a5)
	move.l 24(%a0),-1214(%a5)
	move.l 28(%a0),-1194(%a5)
.L3799:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3807
.L4184:
	move.w 22(%a6),%d0
	cmp.w 14(%a3),%d0
	jne .L3786
	move.l (%a3),%d1
	cmp.l 8(%a6),%d1
	jne .L3786
	move.l 4(%a3),%d4
	cmp.l 12(%a6),%d4
	jne .L3786
	move.l %a6,-(%sp)
	pea -8(%a3)
	jsr (f__RNvXsj_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0)
	addq.l #8,%sp
	tst.b %d0
	jeq .L3786
	lea (34,%a6),%a6
	addq.l #1,-1234(%a5)
	moveq #34,%d4
	add.l %d4,-1230(%a5)
	cmp.l -1158(%a5),%a6
	jne .L3769
	jra .L4193
.L4149:
	move.b 24(%a6),%d6
	move.w 16(%a6),%d3
	clr.l %d5
	move.w %d3,%d5
	move.l %d5,-1214(%a5)
	cmp.b #1,%d6
	jhi .L4194
.L3793:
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
.L3797:
	cmp.l (%a0),%d2
	jeq .L4195
.L3815:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3797
	move.l -1178(%a5),%a3
	move.l (%a3),-1190(%a5)
	move.l 4(%a3),-1222(%a5)
	tst.w %d3
	jne .L3817
	moveq #1,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3630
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
	jhi .L3631
	move.l -1222(%a5),%d1
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L3634
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	cmp.l %d1,%d0
	jhi .L3634
	clr.l %d1
	clr.l -1146(%a5)
	moveq #2,%d5
	move.l %d5,-1210(%a5)
	moveq #1,%d0
	move.l %d0,-1174(%a5)
.L3818:
	btst #0,%d6
	jeq .L3909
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1138(%a5)
	addq.l #8,%sp
	jeq .L3807
.L4220:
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
	jeq .L3910
	move.l %d2,-1186(%a5)
	move.l -1214(%a5),-1194(%a5)
	move.l -1186(%a5),%a1
	add.l -1194(%a5),%a1
	move.l -1186(%a5),%a0
	clr.l %d1
.L3833:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L4196
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3833
	move.l -1186(%a5),%a1
	move.b -1138(%a5),-1150(%a5)
	move.l -1194(%a5),%d0
.L3832:
	moveq #1,%d1
	cmp.l -1222(%a5),%d1
	jcc .L3630
	move.l %d7,-1098(%a5)
	move.l %d2,-1094(%a5)
.L3837:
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
	jhi .L3631
	move.l %a3,%a0
	sub.l -1238(%a5),%a0
	cmp.l %d7,%a0
	jcs .L3634
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %a0,%d1
	jhi .L3634
	tst.l %d0
	jne .L3835
.L3844:
	tst.b -1150(%a5)
	jne .L3836
	move.l -1074(%a5),%d2
	add.l %d2,-1154(%a5)
	move.l -1194(%a5),%d0
	jeq .L4197
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1186(%a5),%a1
	add.l -1194(%a5),%a1
	move.l -1186(%a5),%a0
	clr.l %d1
	jra .L3833
.L3897:
	move.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3699
	jra .L4198
.L4167:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d1
	jra .L3693
.L4181:
	tst.b %d4
	jeq .L3697
	move.l %a0,%d7
	add.l %d0,%d7
	sub.l %a1,%a1
.L3638:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3882
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d7
	jne .L3638
.L4208:
	tst.l %a1
	jeq .L3635
	subq.l #1,%a1
	cmp.l -1230(%a5),%a1
	jls .L3635
	move.l %a1,-1230(%a5)
	tst.b %d2
	jeq .L4199
.L3641:
	tst.b -1198(%a5)
	jne .L4200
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
	jge .L4201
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
.L3654:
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
	jcs .L4202
	move.l %d0,%d4
	lsl.l #4,%d4
	move.l %d4,%a1
	add.l %d0,%a1
	move.l %a1,%d4
	add.l %d4,%d4
	move.l %d4,%a1
	add.l -1170(%a5),%a1
	cmp.l -1182(%a5),%d0
	jne .L4203
.L3663:
	move.l -1234(%a5),%a3
	move.b 2(%a3),%d4
	move.l -1226(%a5),%a3
	cmp.b 338(%a3),%d4
	jeq .L3887
.L4209:
	cmp.b 339(%a3),%d4
	jeq .L3888
	moveq #1,%d6
	cmp.l -1214(%a5),%d6
	jcs .L3672
	move.w #339,%a0
	sub.l -1214(%a5),%a0
	moveq #1,%d7
	sub.l -1214(%a5),%d7
	move.l %d7,-1214(%a5)
.L3671:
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
	jeq .L3676
	move.w %a2,%d0
	lsl.w #4,%d0
	cmp.w -1166(%a5),%d0
	jle .L3676
	tst.w %d3
	jle .L4204
	move.l -1214(%a5),%a3
	move.b g_anon_e573a9a45656327fdadd32a7a4f14b36_12(%a3),25(%a1)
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
.L4210:
	addq.l #4,-1234(%a5)
	move.l -1190(%a5),%a3
	cmp.l -1234(%a5),%a3
	jne .L3619
	jra .L4205
.L4179:
	move.l -1222(%a5),%a1
	add.l %d1,%a1
	move.l -1222(%a5),%a0
	clr.l %d0
.L3626:
	cmp.b #12,(%a0)
	jeq .L3880
.L4206:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3625
	cmp.b #12,(%a0)
	jne .L4206
.L3880:
	move.l %d0,%d1
	move.l -1178(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1094(%a5)
	move.l -1094(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L4207
.L3881:
	move.l -1222(%a5),%a0
	clr.l -1230(%a5)
	clr.l %d0
	clr.l %d5
	move.l %a0,%d6
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3627
.L3882:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d7
	jne .L3638
	jra .L4208
.L4180:
	sub.l %a1,%d5
	move.l %d6,%a0
	add.l %a1,%d6
	clr.b %d2
	jra .L3627
.L4203:
	move.w %d2,%d6
	asr.w #4,%d6
	move.w %d2,%d4
	add.w #15,%d4
	asr.w #4,%d4
	add.w %a2,%d4
	move.l -1134(%a5),%a0
.L3668:
	cmp.w (%a0),%d4
	jle .L3669
	cmp.w 4(%a0),%d6
	jge .L3669
	move.w %d3,%d7
	add.w %d5,%d7
	cmp.w 2(%a0),%d7
	jle .L3669
	cmp.w 6(%a0),%d3
	jge .L3669
	move.w 22(%a0),%d3
	sub.w %d5,%d3
.L3669:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3668
	move.l -1234(%a5),%a3
	move.b 2(%a3),%d4
	move.l -1226(%a5),%a3
	cmp.b 338(%a3),%d4
	jne .L4209
.L3887:
	move.w #338,%a0
	clr.l -1214(%a5)
	jra .L3671
.L4204:
	moveq #1,%d3
	move.l -1214(%a5),%a3
	move.b g_anon_e573a9a45656327fdadd32a7a4f14b36_12(%a3),25(%a1)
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
	jra .L4210
.L3899:
	moveq #11,%d2
	jra .L3705
.L3878:
	clr.l %d0
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3583
	jra .L3585
.L3896:
	move.l -1214(%a5),%a0
	clr.l -1226(%a5)
	clr.l %d0
	clr.l %d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d1
	jra .L3693
.L4171:
	tst.b %d0
	jne .L3707
	cmp.l -1122(%a5),%d5
	jeq .L3707
	move.l %a6,-1130(%a5)
	move.l -1170(%a5),%a6
.L3712:
	move.l -1122(%a5),%a0
	addq.l #4,-1122(%a5)
	move.l -1122(%a5),%a1
	move.l -4(%a1),%d1
	cmp.l %d7,%d1
	jcc .L3710
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	cmp.w 12(%a6,%d0.l),%d2
	jle .L3902
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l -1122(%a5),%d5
	jne .L3712
	move.l -1130(%a5),%a6
	jra .L3707
.L4195:
	tst.b 38(%a0)
	jne .L3815
	cmp.w #16,32(%a0)
	jne .L3815
	cmp.w 34(%a0),%d1
	jne .L3815
	cmp.w 36(%a0),%d3
	jne .L3815
	move.l 12(%a0),%d4
	move.l 20(%a0),%d3
	move.l 24(%a0),-1174(%a5)
	move.l 28(%a0),%a3
	move.l -1174(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1210(%a5)
.L3816:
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
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip,%a4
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
	jra .L3807
.L4201:
	move.w -1130(%a5),%d2
	sub.w -1228(%a5),%d2
	cmp.w -1210(%a5),%d2
	jge .L3652
	move.w -1210(%a5),%d2
.L3652:
	cmp.w %d2,%d0
	jge .L3653
	move.w %d0,%d2
.L3653:
	move.w %a3,%d0
	lsl.w #1,%d0
	add.w %a3,%d0
	lsl.w #2,%d0
	sub.w %a3,%d0
	move.w %d0,%d5
	add.w #14,%d5
	moveq #46,%d3
	sub.w %d0,%d3
	jra .L3654
.L3903:
	move.l %d5,-1122(%a5)
.L4148:
	sub.l %a6,%a6
	jra .L3707
.L3794:
	move.l -1226(%a5),%a3
	move.l 246(%a3),%a1
	move.l %a1,%d0
	add.l #1280,%d0
.L3796:
	cmp.l #g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_8,(%a1)
	jeq .L4211
.L3813:
	lea (40,%a1),%a1
	cmp.l %d0,%a1
	jne .L3796
	pea 20.w
	move.l -1142(%a5),-(%sp)
	lea (-1050,%a5),%a0
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1049(%a5)
	jeq .L3807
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
	jcs .L3811
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l 246(%a3),%a1
	add.l %d0,%a1
	move.l #g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_8,(%a1)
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
.L3814:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3807
.L4211:
	tst.b 38(%a1)
	jne .L3813
	cmp.w #16,32(%a1)
	jne .L3813
	cmp.w 34(%a1),%d3
	jne .L3813
	tst.w 36(%a1)
	jne .L3813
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3807
.L3904:
	clr.l %d3
	jra .L3717
.L4200:
	move.l -1234(%a5),%a2
	move.b 2(%a2),%d2
	move.l -1226(%a5),%a0
	addq.l #6,%a0
	clr.l %d0
	move.l -1114(%a5),%a1
.L3645:
	cmp.b 12(%a0),%d2
	jeq .L4212
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3645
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
	jle .L4137
.L4229:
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
.L3868:
	tst.l -1150(%a5)
	jeq .L3886
	moveq #5,%d4
	cmp.l -1122(%a5),%d4
	jcc .L3665
	move.l -1150(%a5),%a3
	clr.w %d7
	move.b 5(%a3),%d7
.L3657:
	move.w %d0,%a1
	add.w %d2,%a1
	move.l -1226(%a5),%a3
	move.w 10(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3666
	add.w #-9,%d0
	cmp.w %a1,%d0
	jge .L3666
	move.l -1226(%a5),%a3
	move.w 14(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jls .L4213
	cmp.w #16,%d0
	jhi .L4214
.L3678:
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
	jge .L3666
	move.w %a2,%d0
	cmp.w %a0,%d0
	jle .L3666
	move.w %d4,%d3
.L3666:
	cmp.b #1,-1198(%a5)
	jeq .L3654
	tst.l -1146(%a5)
	jeq .L3890
	moveq #5,%d4
	cmp.l -1110(%a5),%d4
	jcc .L3665
	move.l -1146(%a5),%a2
	clr.w %d7
	move.b 5(%a2),%d7
.L3680:
	move.l -1226(%a5),%a3
	move.w 26(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3681
	add.w #-9,%d0
	cmp.w %a1,%d0
	jlt .L4215
.L3681:
	cmp.b #2,-1198(%a5)
	jeq .L3654
	tst.l -1118(%a5)
	jeq .L3892
	moveq #5,%d0
	cmp.l -1102(%a5),%d0
	jcc .L3665
	move.l -1118(%a5),%a2
	clr.w %d7
	move.b 5(%a2),%d7
.L3684:
	move.l -1226(%a5),%a3
	move.w 42(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3685
.L4245:
	add.w #-9,%d0
	cmp.w %a1,%d0
	jge .L3685
	move.w 46(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jls .L4216
	cmp.w #16,%d0
	jhi .L4217
.L3687:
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
	jge .L3685
	moveq #-17,%d0
	sub.w %d6,%d0
	add.w %a0,%d0
	cmp.w %a0,%d4
	jle .L3685
	move.w %d0,%d3
.L3685:
	cmp.b #3,-1198(%a5)
	jeq .L3654
	tst.l -1106(%a5)
	jeq .L3894
	moveq #5,%d0
	cmp.l -1098(%a5),%d0
	jcc .L3665
	move.l -1106(%a5),%a2
	clr.w %d7
	move.b 5(%a2),%d7
.L3688:
	move.l -1226(%a5),%a3
	move.w 58(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3654
	add.w #-9,%d0
	cmp.w %a1,%d0
	jge .L3654
	move.w 62(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jls .L4218
	cmp.w #16,%d0
	jhi .L4219
.L3690:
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
	jge .L3654
	moveq #-17,%d0
	sub.w %d6,%d0
	add.w %a0,%d0
	move.w %a1,%d4
	cmp.w %a0,%d4
	jle .L3654
	move.w %d0,%d3
	jra .L3654
.L3544:
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_36,-336(%a5)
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
	jcc .L3552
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
	jra .L3871
.L3909:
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1138(%a5)
	addq.l #8,%sp
	jeq .L3807
	jra .L4220
.L3888:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1214(%a5)
	jra .L3671
.L3905:
	clr.l %d4
	clr.l %d0
	jra .L3749
.L3751:
	move.l -1202(%a5),%a2
	move.l 1360(%a2),-1214(%a5)
	move.l -1198(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1102(%a5)
	tst.l -1214(%a5)
	jeq .L3754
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
.L3755:
	move.l -1198(%a5),%a0
	move.l 4088(%a0),%d3
	cmp.l %a3,%d3
	jls .L3758
	move.w 20(%a2),%d2
	move.l -1138(%a5),%a1
	cmp.w 12(%a1),%d2
	jeq .L4221
.L3759:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l -1198(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.l -1102(%a5),%a0
.L3762:
	cmp.w 20(%a0),%d2
	jeq .L4222
.L3763:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3762
.L3761:
	move.w (%a2),%a4
	move.w 2(%a2),%d7
	move.w 4(%a2),-1222(%a5)
	move.w 6(%a2),%d6
	move.w %a4,%d1
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L4223
	move.l -1182(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L4224
.L3771:
	asr.w #4,%d0
	cmp.w -1222(%a5),%d0
	jle .L3772
	move.w -1222(%a5),%d0
.L3772:
	move.w %d7,%a0
	tst.w %d7
	jlt .L4225
	move.w %d6,%a1
	cmp.w #179,%d6
	jgt .L3906
.L4236:
	move.w %d6,%d3
.L3774:
	cmp.w %d1,%d0
	jle .L3767
	move.w %a1,%d2
	cmp.w %a0,%d2
	jgt .L4226
.L3767:
	lea (34,%a2),%a2
	addq.l #1,%a3
	moveq #34,%d6
	add.l %d6,-1138(%a5)
	cmp.l -1194(%a5),%a2
	jne .L3755
	move.l -1150(%a5),%d7
	move.l -1142(%a5),%a4
	jra .L3754
.L3914:
	clr.l -1234(%a5)
	move.w #56,-1226(%a5)
	clr.w %d6
	jra .L3850
.L3913:
	clr.b -1230(%a5)
	jra .L3849
.L3800:
	move.l -1214(%a5),%d6
	add.l %d6,%d6
	move.l -1194(%a5),%d5
	muls.l %d6,%d5
	move.l %d5,%a3
	move.l -1190(%a5),-1186(%a5)
	move.l -1186(%a5),%d0
	or.l %d2,%d0
	cmp.l #2097151,%d0
	jhi .L3806
	move.b -1203(%a5),%d0
	and.b #1,%d0
	jne .L3806
	move.l %d5,-(%sp)
	move.l -1142(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3807
	move.l -1054(%a5),-1222(%a5)
.L3808:
	lsl.w #3,%d3
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
.L3809:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jeq .L3810
.L4227:
	move.l %a4,14676040
	move.l -1222(%a5),14676052
	move.w %a3,14676056
	moveq #1,%d5
	moveq #3,%d3
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jne .L4227
.L3810:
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
	jcs .L3811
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3807
.L3886:
	moveq #50,%d7
	jra .L3657
.L4212:
	lsl.l #4,%d0
	lea -726(%a5,%d0.l),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L4228
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3665
	clr.w %d3
	move.b 5(%a0),%d3
.L3647:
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
	jhi .L3660
.L4239:
	moveq #8,%d0
.L3661:
	muls.w %d3,%d0
	lsr.w #4,%d0
	move.w %d4,%a2
	sub.w %d0,%a2
.L4240:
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
	jgt .L4229
.L4137:
	move.w -1130(%a5),%d2
	sub.w -1228(%a5),%d2
	cmp.w -1210(%a5),%d2
	jlt .L4230
	cmp.w %a0,%d2
	jgt .L4231
.L3656:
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
	jra .L3868
.L3817:
	move.l -1214(%a5),%d3
	add.l %d2,%d3
	clr.l %d0
.L3819:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L4232
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3819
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
.L3823:
	clr.l %d1
	move.l %d2,%d4
	move.l -1214(%a5),%d5
.L3828:
	move.l %d4,%a0
	clr.l %d0
.L3829:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L4233
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3829
.L4150:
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
	jra .L3818
.L4187:
	moveq #2,%d4
	move.l %d4,-1210(%a5)
	jra .L3801
.L4190:
	clr.l %d0
	move.l -1234(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1226(%a5),%d1
	jra .L3853
.L4164:
	and.l #255,%d0
	move.l %d0,%a2
	moveq #9,%d1
	cmp.l %a6,%d1
	jcc .L3552
	move.l -1234(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a6,%d0
	jhi .L3597
	moveq #1,%d6
	move.l %d5,%a1
	move.l -1202(%a5),%a3
	move.l %a0,-1222(%a5)
	move.l %a4,-1226(%a5)
.L3595:
	move.l %a6,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3597
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3598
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
.L3598:
	cmp.l %a2,%d6
	jeq .L4234
.L3596:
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
	jls .L3595
.L3597:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4222:
	move.w 22(%a2),%d0
	cmp.w 22(%a0),%d0
	jne .L3763
	move.l 8(%a0),%d1
	cmp.l 8(%a2),%d1
	jne .L3763
	move.l 12(%a0),%d3
	cmp.l 12(%a2),%d3
	jne .L3763
	move.w 16(%a2),%d4
	cmp.w 16(%a0),%d4
	jne .L3763
	move.w 18(%a2),%d5
	cmp.w 18(%a0),%d5
	jne .L3763
	move.b 24(%a0),%d1
	move.b 24(%a2),%d0
	cmp.b #1,%d1
	jls .L4235
	cmp.b #1,%d0
	jls .L3763
	cmp.b %d1,%d0
	jne .L3763
	cmp.b #4,%d1
	jeq .L3765
.L3766:
	move.b 32(%a0),%d7
	cmp.b 32(%a2),%d7
	jne .L3763
	move.w 26(%a2),%d0
	cmp.w 26(%a0),%d0
	jne .L3763
	move.w 28(%a2),%d1
	cmp.w 28(%a0),%d1
	jne .L3763
	move.w 30(%a2),%d3
	cmp.w 30(%a0),%d3
	jne .L3763
	move.w (%a2),%d4
	cmp.w (%a0),%d4
	jne .L3763
	move.w 2(%a2),%d5
	cmp.w 2(%a0),%d5
	jne .L3763
	move.w 4(%a2),%d6
	cmp.w 4(%a0),%d6
	jne .L3763
	move.w 6(%a2),%d7
	cmp.w 6(%a0),%d7
	jeq .L3767
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3762
	jra .L3761
.L4224:
	add.w #15,%d0
	jra .L3771
.L4225:
	sub.l %a0,%a0
	move.w %d6,%a1
	cmp.w #179,%d6
	jle .L4236
.L3906:
	move.w #180,%a1
	move.w %a1,%d3
	jra .L3774
.L4223:
	clr.w %d1
	move.l -1182(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3771
	jra .L4224
.L4226:
	tst.l -1186(%a5)
	jeq .L3752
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
.L3776:
	move.l %d4,%d3
	sub.l %d2,%d3
	cmp.l %d3,%d5
	jcc .L3777
	move.l %d5,%d3
.L3777:
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jcs .L3776
	move.l %a3,%a2
	move.l %a4,%a3
	move.w -1134(%a5),%d7
	move.w -1130(%a5),%d6
	moveq #39,%d2
	cmp.l -1214(%a5),%d2
	jcs .L3767
	move.w -1212(%a5),%d4
	move.w -1146(%a5),-660(%a5,%d4.w*8)
	move.w %d7,-658(%a5,%d4.w*8)
	move.w -1222(%a5),-656(%a5,%d4.w*8)
	move.w %d6,-654(%a5,%d4.w*8)
	move.l -340(%a5),%d5
	addq.l #1,%d5
	move.l %d5,-1214(%a5)
	move.l %d5,-340(%a5)
	jra .L3767
.L4221:
	move.w 22(%a2),%d0
	cmp.w 14(%a1),%d0
	jne .L3759
	move.l (%a1),%d1
	cmp.l 8(%a2),%d1
	jne .L3759
	move.l 4(%a1),%d4
	cmp.l 12(%a2),%d4
	jne .L3759
	move.l %a2,-(%sp)
	pea -8(%a1)
	jsr (f__RNvXsj_NtCs8A2jCVAIxCX_10ami_screen5stageNtB5_5PieceNtNtCs38epWEE32N0_4core3cmp9PartialEq2eq.part.0)
	addq.l #8,%sp
	tst.b %d0
	jne .L3767
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l -1198(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.l -1102(%a5),%a0
	jra .L3762
.L4170:
	tst.b %d0
	jne .L3879
	clr.b -1198(%a5)
	jra .L3611
.L4215:
	move.w 30(%a3),%d4
	addq.w #8,%d4
	move.w %d4,%d0
	lsr.w #4,%d0
	cmp.w #127,%d4
	jhi .L3682
	moveq #8,%d0
.L3683:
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
	jge .L3681
	moveq #-17,%d0
	sub.w %d6,%d0
	add.w %a0,%d0
	cmp.w %a0,%d4
	jle .L3681
	move.w %d0,%d3
	jra .L3681
.L4231:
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
	jra .L3868
.L4230:
	move.w -1210(%a5),%d2
	cmp.w %a0,%d2
	jle .L3656
	jra .L4231
.L4214:
	moveq #16,%d0
	jra .L3678
.L4213:
	moveq #8,%d0
	jra .L3678
.L3835:
	move.l -1238(%a5),%a3
	add.l -1190(%a5),%a3
	move.l %a3,-1238(%a5)
	tst.b %d4
	jeq .L3697
	move.l %a1,%a3
	move.l %a1,%d5
	add.l %d0,%d5
	move.l %a1,%a0
	sub.l %a1,%a1
.L3840:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3912
	and.l #255,%d0
	move.l -1238(%a5),%a4
	add.l %d0,%a4
.L3839:
	clr.l %d0
	move.b (%a4),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d5,%a0
	jne .L3840
	move.l -1146(%a5),%d0
	addq.l #1,%d0
	tst.l %a1
	jne .L3841
	move.w #1,%a1
.L3841:
	sub.l %a1,%d0
	lsr.l #1,%d0
	move.l %d0,%a4
	move.l -1146(%a5),%d2
	move.l %d7,-1246(%a5)
.L3842:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3843
.L4238:
	clr.l %d1
	move.b %d0,%d1
	move.l -1238(%a5),%a0
	clr.l %d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d2,%a0
	jhi .L3844
	tst.b %d0
	jne .L4237
.L3846:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jeq .L3844
.L4156:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcs .L4238
.L3843:
	move.l -1238(%a5),%a1
	clr.l %d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d2,%d0
	jhi .L3844
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L4156
	jra .L3844
.L3836:
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1134(%a5),%d3
	add.l -1130(%a5),%d3
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	clr.w 14676068
	clr.w 14676066
	clr.w 14676064
	clr.w 14676070
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	move.l -1226(%a5),%a3
	move.l 262(%a3),%d1
	moveq #31,%d0
	cmp.l %d1,%d0
	jcs .L3811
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
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit5strip,%a4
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
	jra .L3807
.L4237:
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
	jne .L4156
	jra .L3844
.L3894:
	moveq #50,%d7
	jra .L3688
.L4228:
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
	jls .L4239
.L3660:
	cmp.w #16,%d0
	jls .L3661
	moveq #16,%d0
	muls.w %d3,%d0
	lsr.w #4,%d0
	move.w %d4,%a2
	sub.w %d0,%a2
	jra .L4240
.L4169:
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
	jhi .L3548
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
.L3553:
	moveq #24,%d4
	cmp.l -1158(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1190(%a5),%d2
.L3554:
.L4054:
	tst.l %a2
	jeq .L3875
	cmp.b -1230(%a5),%d6
	jcc .L3875
	clr.l %d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L4241
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3559:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L4242
	cmp.b #-1,(%a0)
	jne .L3561
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3559
	move.b -1230(%a5),%d6
.L3555:
.L3875:
	move.l %a6,%a2
.L3565:
	cmp.l -1174(%a5),%a6
	jeq .L4243
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3875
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
	jeq .L3875
	tst.b %d3
	jeq .L3875
	move.w -944(%a5),%d1
	clr.l %d0
	move.b -1202(%a5),%d0
	mulu.w -1222(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1202(%a5)
.L3564:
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
	jlt .L3568
	move.w -1182(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3569
	move.w %d3,%d1
.L3569:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3568
	move.w %d4,%d3
.L3568:
	cmp.w #171,%d2
	jgt .L3876
	cmp.w #8,%d2
	jge .L3572
	moveq #8,%d2
.L3572:
	tst.l -1158(%a5)
	jne .L4244
.L3571:
	move.l -1214(%a5),(%a3)
	move.l -1198(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1158(%a5)
	lea (14,%a3),%a3
.L4249:
	moveq #24,%d4
	cmp.l -1158(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1190(%a5),%d2
	jra .L4054
.L3741:
	moveq #2,%d6
	cmp.l %a1,%d6
	jcc .L3745
	clr.l %d6
	move.b 2(%a0),%d6
	moveq #10,%d0
	lsl.l %d0,%d6
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	cmp.l %d6,%d1
	jcs .L3746
	sub.l %d6,%d1
	jra .L3748
.L3912:
	move.l -1238(%a5),%a4
	jra .L3839
.L3758:
	tst.l %d3
	jeq .L3761
	move.w 20(%a2),%d2
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l -1198(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.l -1102(%a5),%a0
	jra .L3762
.L4196:
	sub.l %d1,-1194(%a5)
	move.l -1186(%a5),%a1
	add.l %d1,-1186(%a5)
	clr.b -1150(%a5)
	jra .L3832
.L4197:
	move.b -1138(%a5),-1150(%a5)
	move.l -1186(%a5),%a1
	jra .L3837
.L4233:
	move.l %d5,%a1
	sub.l %d0,%a1
	move.l %d4,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d4,%d3
	add.l %d5,%d3
	cmp.l %d5,%d0
	jeq .L4150
	move.l %a0,%d4
	move.l %a1,%d5
	move.l %d4,%a0
	clr.l %d0
	jra .L3829
.L4234:
	move.l %a1,%d5
	move.l -1226(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3587
	move.l -1202(%a5),%a3
	lea (4092,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-980,%d3
.L3590:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3591:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3593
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
	jne .L3591
.L3593:
	lea (16,%a3),%a3
	cmp.l %d5,%d4
	jeq .L3587
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3591
.L3890:
	moveq #50,%d7
	jra .L3680
.L3682:
	cmp.w #16,%d0
	jls .L3683
	moveq #16,%d0
	jra .L3683
.L3902:
	move.l %a0,%a6
	jra .L3707
.L3892:
	moveq #50,%d7
	move.l -1226(%a5),%a3
	move.w 42(%a3),%d0
	move.w %d0,%a0
	lea (9,%a0),%a0
	cmp.w %a0,%d2
	jge .L3685
	jra .L4245
.L4232:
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
	jne .L4246
.L3821:
	move.l -1210(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1222(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %a4,-1146(%a5)
	cmp.l %a4,%d0
	jls .L3823
	move.l %d0,-1146(%a5)
	clr.l %d1
	move.l %d2,%d4
	move.l -1214(%a5),%d5
	jra .L3828
.L4243:
	cmp.w #2,222(%a4)
	jne .L3549
	movem.l -1288(%a5),#23804
	unlk %a5
	rts
.L4217:
	moveq #16,%d0
	jra .L3687
.L4216:
	moveq #8,%d0
	jra .L3687
.L4241:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3559
.L4188:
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
	lea f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready7smaller,%a3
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jra .L3809
.L4218:
	moveq #8,%d0
	jra .L3690
.L4246:
	move.l %d3,%d1
.L3822:
	move.l %d5,%a0
	clr.l %d0
.L3824:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L4247
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3824
	jra .L3821
.L4219:
	moveq #16,%d0
	jra .L3690
.L4247:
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
	jls .L3826
	move.l %d0,%a4
.L3826:
	move.l -1210(%a5),%d1
	add.l %d5,%d1
	tst.l -1194(%a5)
	jeq .L3907
	move.l -1194(%a5),-1210(%a5)
	move.l -1186(%a5),%d5
	move.l %d5,%a0
	clr.l %d0
	jra .L3824
.L3910:
	move.l %d2,%a1
	move.b -1138(%a5),-1150(%a5)
	clr.l %d0
	move.l %d2,-1186(%a5)
	clr.l -1194(%a5)
	jra .L3832
.L3561:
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
	jle .L3562
	move.w %d0,%d1
.L3562:
	add.w -846(%a5),%d0
	cmp.w -1226(%a5),%d0
	jle .L3563
	move.w -1226(%a5),%d0
.L3563:
	cmp.w %d1,%d0
	jle .L4054
	tst.b %d3
	jeq .L4054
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
	jra .L3564
.L4191:
	cmp.b #1,%d6
	jhi .L3789
.L3791:
	move.b 25(%a0),%d4
	cmp.b 25(%a6),%d4
	jne .L3789
	cmp.b %d1,%d6
	jeq .L3792
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3788
	jra .L3781
.L4235:
	cmp.b #1,%d0
	jhi .L3763
.L3765:
	move.b 25(%a0),%d6
	cmp.b 25(%a2),%d6
	jne .L3763
	cmp.b %d1,%d0
	jeq .L3766
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3762
	jra .L3761
.L3907:
	move.l -1186(%a5),%d5
	clr.l -1210(%a5)
	jra .L3821
.L3806:
	move.l %a3,%d5
	lsl.l #3,%d5
	pea (%a3,%d5.l)
	move.l -1142(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3807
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
	jne .L4248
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jra .L3809
.L4248:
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
	jsr f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait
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
	jra .L3809
.L3876:
	move.w #172,%d2
	move.l -1214(%a5),(%a3)
	move.l -1198(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1158(%a5)
	lea (14,%a3),%a3
	jra .L4249
.L4244:
	addq.w #4,%d0
	move.w %d0,-1210(%a5)
.L3573:
	lea (-336,%a5),%a2
	move.l %d5,-1170(%a5)
.L3574:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L4250
.L3575:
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
	jge .L3576
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L4251
.L3577:
	cmp.w #9,%d0
	jgt .L3576
	move.l -1170(%a5),%d5
	cmp.w #168,%d2
	jhi .L4252
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1170(%a5)
	jra .L3574
.L3576:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3571
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3575
.L4250:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3575
.L4251:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3577
.L4252:
	addq.w #3,%d2
	move.l -1214(%a5),(%a3)
	move.l -1198(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1158(%a5)
	lea (14,%a3),%a3
	jra .L4249
.L3855:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4242:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3604:
	pea g_anon_e573a9a45656327fdadd32a7a4f14b36_2
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3752:
	jsr f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
.L3552:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3548:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4163:
	pea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3588:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4176:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4177:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3724:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_9
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3729:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3746:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3745:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3720:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_14
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4175:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3710:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3630:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3631:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3659:
.L3665:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3851:
	pea g_anon_87c472271103e395775038917b300694_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3811:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3742:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_2_llvm_229065295591234419
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3634:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3697:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3735:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_1_llvm_229065295591234419
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4182:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_4_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4202:
	pea g_anon_e573a9a45656327fdadd32a7a4f14b36_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3672:
	pea g_anon_e573a9a45656327fdadd32a7a4f14b36_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3782:
	pea g_anon_e573a9a45656327fdadd32a7a4f14b36_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4189:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7picture, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4254:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4255
	move.l %d5,%d0
.L4255:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4253
	cmp.l %d0,%d4
	jcc .L4253
.L4258:
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	lea 2000(%a2,%d1.l),%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4259
.L4263:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	clr.l %d2
	move.w %a1,%d2
	clr.l %d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4260
	cmp.w #2000,%d1
	jhi .L4260
	cmp.l %d2,%d3
	jeq .L4275
	cmp.b #32,(%a2,%d2.l)
	jne .L4253
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4253
	cmp.l %d4,%d0
	jhi .L4263
.L4253:
	movem.l (%sp)+,#1084
	rts
.L4259:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4275:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_37_llvm_10585295122071666629
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4260:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_39_llvm_10585295122071666629
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear:
	lea (-16,%sp),%sp
	movem.l #12294,-(%sp)
.L4277:
	clr.l -(%sp)
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 48(%sp),-(%sp)
	lea (42,%sp),%a6
	move.l %a6,%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657
	lea (16,%sp),%sp
	btst #0,27(%sp)
	jne .L4299
.L4279:
.L4276:
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4299:
	move.l 28(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,18(%sp)
	tst.l %a5
	jeq .L4276
	moveq #4,%d1
	move.l %d1,26(%sp)
	move.l 26(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202
	jeq .L4280
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4300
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
	jhi .L4301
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
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4288
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42,%a6
	cmp.w %a6,%d2
	jeq .L4289
	sub.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24,%a0
	sub.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38,%a6
	move.w %a6,%d3
	cmp.w %a0,%d3
	jcs .L4302
	sub.l %a0,%a0
	lea (16,%a0),%a0
.L4283:
.L4286:
	move.w %a1,%d2
	tst.b %d2
	jeq .L4290
.L4303:
	move.l %d0,%d3
	muls.l %d1,%d3
	mulu.l #3968460647,%d2:%d3
	moveq #12,%d3
	lsr.l %d3,%d2
	move.l %d2,%a1
	addq.w #3,%a1
.L4287:
	move.l %a5,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12(%a0)
.L4280:
	moveq #4,%d0
	move.l %d0,22(%sp)
	lea (22,%sp),%a0
	move.l 22(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4288:
	move.w #16,%a0
	move.w %a1,%d2
	tst.b %d2
	jne .L4303
.L4290:
	move.w #2,%a1
	move.l %a5,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12(%a0)
	jra .L4280
.L4289:
	move.w #30,%a0
	jra .L4286
.L4302:
	move.w #14,%a0
	lea (16,%a0),%a0
	jra .L4286
.L4300:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4301:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4305:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4306
	cmp.l %a1,%d0
	jcc .L4308
	move.b (%a0,%d0.l),%d3
.L4310:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4311:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4312
.L4317:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4313:
.L4306:
	cmp.l %a1,%d0
	jcs .L4309
.L4308:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4317
.L4312:
	btst #0,%d1
	jeq .L4318
.L4314:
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
.L4319:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4309:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4311
.L4318:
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
	jra .L4319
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
.L4321:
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
	jne .L4322
.L4336:
	clr.w %d0
.L4323:
	move.w %d0,(%a5)
	move.l %d2,2(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4322:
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
	jhi .L4347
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
	jeq .L4325
	btst #0,79(%sp)
	jne .L4326
	btst #0,73(%sp)
	jne .L4348
	tst.w 66(%sp)
	jeq .L4335
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4334:
	cmp.w %a6,%d0
	jne .L4335
	cmp.w 36(%sp),%d1
	jeq .L4325
.L4335:
	move.w #1,78(%sp)
	move.w %a6,80(%sp)
	move.w 36(%sp),82(%sp)
.L4325:
	lea (46,%sp),%a3
	move.l 66(%sp),(%a3)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	moveq #40,%d5
	add.l %sp,%d5
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next,%a6
.L4328:
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4329
	cmp.w 42(%sp),%d3
	jne .L4330
	cmp.w 44(%sp),%d4
	jeq .L4328
.L4330:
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
.L4329:
	move.w #2,(%a4)
	cmp.b #-1,39(%sp)
	jeq .L4336
	move.b 39(%sp),71(%a4)
	clr.w %d0
	jra .L4323
.L4326:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4334
.L4348:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4334
.L4347:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 188(%sp),%a3
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4350:
	cmp.b #2,%d5
	jeq .L4377
	move.l 538(%a3),%d2
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_16,46(%sp)
	moveq #46,%d6
	move.l %d6,50(%sp)
	clr.b 54(%sp)
	moveq #46,%d1
	add.l %sp,%d1
	move.l %d1,104(%sp)
	moveq #1,%d7
	move.l %d7,108(%sp)
	clr.w 102(%sp)
	move.b #2,100(%sp)
	moveq #12,%d3
	lea (100,%sp),%a5
	lea f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board,%a2
.L4353:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4353
	moveq #46,%d3
	add.l %sp,%d3
.L4354:
	moveq #24,%d6
	add.l 530(%a3),%d6
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	move.l 534(%a3),%d7
	addq.l #6,%d7
	addq.l #4,%sp
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look,%a3
.L4360:
	move.w #50,%a0
.L4362:
	move.l (%a5),%d1
.L4361:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4361
	subq.l #1,%a0
	tst.l %a0
	jne .L4362
	cmp.b #2,%d5
	jne .L4363
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN,%a0
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629,%a1
	lea (12,%sp),%sp
.L4364:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+24,%a0
	jne .L4364
	tst.b %d0
	jeq .L4360
.L4363:
	clr.w g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+254
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_17,36(%sp)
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
.L4365:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4365
	movem.l (%sp)+,#11516
	lea (148,%sp),%sp
	rts
.L4377:
	lea (100,%sp),%a5
	pea 84.w
	clr.l -(%sp)
	move.l %a5,-(%sp)
	jsr memset
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_14,%a0
	lea (12,%sp),%sp
	clr.l %d0
.L4352:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4355
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4355:
	addq.l #1,%a0
	cmp.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_14+12,%a0
	jne .L4352
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a5,-(%sp)
	jsr (f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_15,%a0
	addq.l #8,%sp
.L4356:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4357
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4357:
	addq.l #1,%a0
	cmp.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_15+16,%a0
	jne .L4356
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4378
	move.l 538(%a3),%d2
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
	lea f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4359:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4359
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+254
	moveq #24,%d6
	add.l 530(%a3),%d6
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	move.l 534(%a3),%d7
	addq.l #6,%d7
	addq.l #4,%sp
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look,%a3
	jra .L4360
.L4378:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.b 19(%a5),%d1
	move.w 22(%a5),-168(%a5)
.L4380:
	cmp.b #7,%d1
	jhi .L4386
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
	jeq .L4386
	move.w -168(%a5),%d3
	bfextu %d3{#16:#8},%d2
	move.b %d2,-159(%a5)
	bftst %d3{#16:#8}
	jeq .L4382
	cmp.b #2,%d2
	jne .L4386
	cmp.b #7,-167(%a5)
	jhi .L4386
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
	jeq .L4453
.L4384:
.L4385:
.L4386:
	moveq #2,%d0
.L4387:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4382:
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
	jhi .L4386
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4386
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
	jcs .L4454
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4394:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d3
	cmp.w %a0,%d3
	jcs .L4395
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4396:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4456:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4453:
	cmp.b -167(%a5),%d1
	jne .L4455
	move.l -142(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4460:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4395:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4456
.L4454:
	lsl.w #4,%d1
	jra .L4394
.L4455:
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
	jmi .L4457
.L4398:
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
	jlt .L4458
	move.l -142(%a5),%d1
.L4399:
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l -166(%a5),%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l -166(%a5),%a1
	cmp.l %d0,%a1
	jgt .L4400
	add.l %d1,%d1
	move.l -166(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l -166(%a5),%a1
	cmp.l %d1,%a1
	jle .L4400
	move.w -128(%a5),%a1
	move.l %a1,%d3
	sub.l -122(%a5),%d3
	move.l %d3,-118(%a5)
	jmi .L4459
	move.l -118(%a5),%d1
.L4401:
	move.l %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%d1
	cmp.l %d1,%d0
	jle .L4400
	move.w -158(%a5),%d3
	cmp.w -130(%a5),%d3
	jne .L4436
	move.w -128(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4436
	st -159(%a5)
.L4402:
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4468:
	clr.b %d0
	jra .L4460
.L4457:
	add.l #255,%d0
	jra .L4398
.L4400:
	move.l -150(%a5),-(%sp)
	move.l -154(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -154(%a5),%d0
	jhi .L4461
	move.l -154(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -146(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -142(%a5)
	jlt .L4462
.L4410:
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
	jeq .L4411
	move.w -66(%a5),-166(%a5)
	move.w -64(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
.L4414:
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
	jmi .L4463
.L4415:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jlt .L4464
.L4421:
	move.w -158(%a5),%d2
	cmp.w -166(%a5),%d2
	jne .L4437
	move.w -170(%a5),%d3
	cmp.w -154(%a5),%d3
	jne .L4437
	st -159(%a5)
.L4422:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4466:
	clr.b %d0
	jra .L4460
.L4463:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jge .L4421
	jra .L4464
.L4462:
	move.l -166(%a5),%d2
	neg.l %d2
	move.l %d2,-134(%a5)
	jra .L4410
.L4464:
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
	jeq .L4417
	move.w -86(%a5),-130(%a5)
	move.w -84(%a5),-128(%a5)
	clr.l %d3
	move.w -128(%a5),%d3
	move.l %d3,-146(%a5)
	clr.l %d2
	move.w -130(%a5),%d2
	move.l %d2,-142(%a5)
.L4420:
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
	jge .L4421
	move.w -128(%a5),-154(%a5)
	move.w -130(%a5),-166(%a5)
	jra .L4421
.L4411:
	btst #0,-73(%a5)
	jeq .L4413
	move.w -72(%a5),-166(%a5)
	move.w -70(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4414
.L4437:
	move.w -166(%a5),%a1
	move.l -126(%a5),%d1
	sub.l %a1,%d1
	move.w -154(%a5),%a0
	move.l -122(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4465
	tst.l %d0
	jlt .L4428
	cmp.l %d1,%d0
	jls .L4435
.L4426:
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
.L4467:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4466
.L4428:
	sub.l -122(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4426
.L4435:
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4466
.L4413:
	btst #0,-79(%a5)
	jeq .L4432
	move.w -78(%a5),-166(%a5)
	move.w -76(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4414
.L4458:
	move.l -126(%a5),%d1
	sub.l %a0,%d1
	jra .L4399
.L4432:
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
	jpl .L4415
	jra .L4463
.L4465:
	sub.l -126(%a5),%a1
	tst.l %d0
	jlt .L4425
	cmp.l %d0,%a1
	jcc .L4422
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4467
.L4417:
	btst #0,-93(%a5)
	jeq .L4419
	move.w -92(%a5),-130(%a5)
	move.w -90(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4420
.L4419:
	btst #0,-99(%a5)
	jeq .L4420
	move.w -98(%a5),-130(%a5)
	move.w -96(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4420
.L4459:
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	jra .L4401
.L4425:
	sub.l -122(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4422
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4467
.L4436:
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	tst.l %d0
	jlt .L4404
	move.l %d0,-142(%a5)
.L4404:
	tst.l %d1
	jlt .L4405
	move.l %d1,-118(%a5)
.L4405:
	move.l -142(%a5),%d3
	cmp.l -118(%a5),%d3
	jcc .L4406
	bfextu %d1{#0:#1},%d1
	move.b %d1,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4468
.L4406:
	tst.l %d0
	jlt .L4402
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4468
.L4461:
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
.L4470:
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
	jls .L4484
	move.l (%a2),%a3
	sub.l %a5,%a5
.L4516:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4473
	cmp.b #8,%d0
	jhi .L4474
	and.l #255,%d0
	move.w .L4476(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4476:
	.word .L4473-.L4476
	.word .L4483-.L4476
	.word .L4482-.L4476
	.word .L4481-.L4476
	.word .L4480-.L4476
	.word .L4479-.L4476
	.word .L4478-.L4476
	.word .L4477-.L4476
	.word .L4475-.L4476
.L4473:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#15388
	lea (48,%sp),%sp
	rts
.L4477:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4484
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4533
.L4485:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4507
	lea 44(%sp,%a5.w*4),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4506:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4516
.L4484:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4478:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4484
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4534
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
	jls .L4484
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	jra .L4485
.L4482:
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
	jra .L4485
.L4483:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4484
	move.b (%a3,%a0.l),%d0
	extb.l %d0
	jra .L4485
.L4475:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d3
	cmp.l %d0,%d3
	jcs .L4535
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
	jhi .L4516
	jra .L4484
.L4480:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4484
	clr.l %d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4485
.L4479:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4484
	move.b (%a3,%a0.l),%d0
	clr.l %d1
	move.b %d0,%d1
	cmp.b #63,%d0
	jhi .L4536
	clr.l %d0
	move.b 1680(%a4,%d1.l),%d0
	jra .L4485
.L4481:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4484
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4537
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 1776(%a4,%d0.l),%d0
	jra .L4485
.L4474:
	lea (-2,%a5),%a0
	moveq #7,%d4
	cmp.l %a0,%d4
	jcs .L4528
	lea 44(%sp,%a0.w*4),%a0
	move.l (%a0),30(%sp)
	move.w %a5,%d3
	ext.l %d3
	lsl.l #2,%d3
	move.l 40(%sp,%d3.l),%d3
	add.b #-9,%d0
	cmp.b #6,%d0
	jhi .L4497
	and.l #255,%d0
	move.w .L4499(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4499:
	.word .L4505-.L4499
	.word .L4504-.L4499
	.word .L4503-.L4499
	.word .L4502-.L4499
	.word .L4501-.L4499
	.word .L4500-.L4499
	.word .L4498-.L4499
.L4533:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	clr.l %d0
	move.b %d1,%d0
	jra .L4485
.L4500:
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
	jhi .L4516
	jra .L4484
.L4498:
	move.l 30(%sp),%d0
	add.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d4
	and.l %d4,%d3
	jmi .L4530
.L4511:
	subq.l #1,%a5
.L4538:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4516
	jra .L4484
.L4505:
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
	jhi .L4516
	jra .L4484
.L4504:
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
	jhi .L4516
	jra .L4484
.L4503:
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
	jhi .L4516
	jra .L4484
.L4502:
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
	jhi .L4516
	jra .L4484
.L4501:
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
	jhi .L4516
	jra .L4484
.L4497:
	move.l 30(%sp),%d0
	sub.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d3
	and.l %d4,%d3
	jpl .L4511
.L4530:
	move.l 30(%sp),%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4538
.L4528:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4507:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4537:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4536:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_35
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4535:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_37
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4534:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news:
	link.w %a5,#-932
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4540:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4628
	lea (2341,%a0),%a1
	clr.b -888(%a5)
	clr.b -895(%a5)
	move.l #-552,%d2
	add.l %a5,%d2
	move.l %d2,-886(%a5)
	clr.b %d6
.L4542:
	move.b 2340(%a0),%d0
	cmp.b #31,%d0
	jhi .L4543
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
	jeq .L4703
	cmp.b #1,%d5
	jls .L4546
	move.b %d2,%d7
	subq.b #2,%d5
	clr.l %d0
	move.b %d5,%d0
	move.w .L4549(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4549:
	.word .L4553-.L4549
	.word .L4552-.L4549
	.word .L4546-.L4549
	.word .L4551-.L4549
	.word .L4550-.L4549
	.word .L4548-.L4549
.L4546:
	move.w %d2,504(%a6)
.L4559:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4542
.L4703:
	move.b %d6,%d5
.L4544:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -895(%a5)
	jeq .L4539
	tst.b -888(%a5)
	jeq .L4707
.L4541:
.L4539:
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4550:
	btst #0,502(%a6)
	jeq .L4559
	cmp.b 503(%a6),%d2
	jne .L4559
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4542
	jra .L4703
.L4551:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4561
	tst.b %d0
	jne .L4708
.L4650:
	clr.l %d0
.L4625:
	move.l %d0,642(%a6)
	move.b #1,-895(%a5)
.L4722:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4542
	jra .L4703
.L4552:
	move.l 534(%a6),%d2
	clr.l %d3
	move.b %d7,%d3
	cmp.b #-1,%d7
	jne .L4709
	move.b #1,-888(%a5)
.L4557:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4720:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4542
	jra .L4703
.L4553:
	cmp.w #2,222(%a6)
	jeq .L4566
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4710
.L4566:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4556
	cmp.b 498(%a6),%d7
	jne .L4556
.L4567:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4561
	tst.b %d0
	jne .L4711
	move.l 352(%a6),%a0
	moveq #1,%d2
	cmp.l 356(%a6),%d2
	jcc .L4620
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4622
.L4649:
	clr.l %d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d6
.L4724:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4542
	jra .L4703
.L4548:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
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
	jne .L4542
	jra .L4703
.L4556:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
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
.L4568:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -904(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both
	move.l -798(%a5),-928(%a5)
	lea (24,%sp),%sp
	jeq .L4712
.L4570:
	move.l -794(%a5),-912(%a5)
	moveq #1,%d0
	cmp.l -912(%a5),%d0
	jcc .L4620
	move.l 582(%a6),%d1
	move.l 586(%a6),%a1
	move.l %d1,%d0
	sub.l %a1,%d0
	cmp.l #4735,%d0
	jls .L4573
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
	jeq .L4573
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
	jcs .L4573
	move.l %a0,%d6
	add.l %d0,%d6
	add.l #11528,%d0
	move.l %d1,%a1
	sub.l %d6,%a1
	cmp.l %d0,%a1
	jcs .L4713
	move.l %d6,%d4
	add.l %d0,%d4
	move.l %d1,%a1
	sub.l %d4,%a1
	cmp.l %d0,%a1
	jcs .L4714
	add.l %d4,%d0
	move.l %d0,586(%a6)
	move.l %d1,%a1
	sub.l %d0,%a1
	cmp.w #4319,%a1
	jls .L4573
	move.l 578(%a6),%d2
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %d1,%a1
	sub.l %a2,%a1
	cmp.w #1279,%a1
	jls .L4651
	tst.l %d2
	jeq .L4651
	move.l %d0,%d5
	add.l #5600,%d5
	sub.l %d5,%d1
	cmp.l #57343,%d1
	jhi .L4630
	cmp.l #53247,%d1
	jhi .L4631
	cmp.l #49151,%d1
	jhi .L4632
	cmp.l #45055,%d1
	jhi .L4633
	cmp.l #40959,%d1
	jhi .L4634
	cmp.l #36863,%d1
	jhi .L4635
	cmp.l #32767,%d1
	jhi .L4636
	cmp.l #28671,%d1
	jhi .L4637
	cmp.l #24575,%d1
	jhi .L4638
	cmp.l #20479,%d1
	jhi .L4639
	cmp.l #16383,%d1
	jhi .L4640
	cmp.l #12287,%d1
	jhi .L4641
	cmp.l #8191,%d1
	jls .L4715
	move.l #8192,-916(%a5)
	move.w #13792,%a1
.L4578:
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
.L4579:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %a0,%d4
	jne .L4579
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
	jcc .L4580
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4716
	moveq #90,%d7
	add.l %d2,%d7
	moveq #94,%d6
	add.l %d2,%d6
	move.l #f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find,-932(%a5)
.L4586:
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
	jeq .L4587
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
	jcs .L4573
	move.l 578(%a6),%d0
	add.l %a0,%d2
	move.l %d2,586(%a6)
	tst.l %d0
	jeq .L4573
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
.L4587:
	move.l %a6,-(%sp)
	move.l -912(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs2t2HQCwUxyO_8ami_game4playNtB11_4Play4show0EB13_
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
.L4611:
	cmp.w #2,%d0
	jeq .L4588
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
	jeq .L4589
	move.b -916(%a5),%d6
	neg.b %d6
.L4590:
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
	jhi .L4717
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
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store6unpack_llvm_1449804890519636657,%a2
	jsr (%a2)
	move.b -852(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4718
	move.b -851(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4571:
	cmp.b #2,%d1
	jne .L4719
.L4595:
	clr.l %d1
	move.b -887(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
.L4733:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -904(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both
	move.l -798(%a5),-928(%a5)
	lea (24,%sp),%sp
	jne .L4570
.L4712:
	move.b -794(%a5),%d0
	move.b -793(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4595
	jra .L4719
.L4709:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-836,%a5),%a0
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-835(%a5)
	jeq .L4557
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
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4720
.L4628:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4708:
	and.l #255,%d0
	lea 188(%a6,%d0.l),%a1
	lea (188,%a6),%a0
.L4626:
	cmp.b (%a0),%d7
	jeq .L4721
.L4627:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L4650
	cmp.b (%a0),%d7
	jne .L4627
.L4721:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-895(%a5)
	jra .L4722
.L4710:
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7picture,%a2
.L4565:
	cmp.b #56,%d0
	jls .L4569
	moveq #56,%d0
.L4569:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4566
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4565
	jra .L4566
.L4711:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4617:
	cmp.b 12(%a0),%d0
	jeq .L4723
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4617
	clr.w %d1
.L4619:
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4620
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4622
	cmp.w #159,%d1
	jle .L4649
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4624
	move.l %d1,%d0
.L4624:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d6
	jra .L4724
.L4630:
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
	jra .L4579
.L4707:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4633:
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
	jra .L4579
.L4588:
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
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	sub.l -882(%a5),%d0
	and.l #7,%d7
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629(%d7.l*2),%a0
	move.w %d0,184(%a0)
	lea (24,%sp),%sp
	jra .L4567
.L4589:
	move.b -924(%a5),%d6
	jra .L4590
.L4723:
	move.w 4(%a0),%d1
	jra .L4619
.L4716:
	cmp.b #8,%d0
	jls .L4583
	moveq #8,%d0
.L4583:
	and.l #255,%d0
	move.l %d0,-900(%a5)
	clr.l %d3
	move.w #90,%a3
	add.l %d2,%a3
	move.w #94,%a2
	add.l %d2,%a2
	move.l #f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find,-932(%a5)
	move.l %a6,-924(%a5)
	move.l %d2,%a6
.L4584:
	move.w -894(%a5),-816(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	clr.l %d0
.L4585:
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
	jne .L4725
.L4612:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4646
.L4727:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -900(%a5),%d3
	jne .L4584
	move.l -924(%a5),%a6
	jra .L4586
.L4725:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 1804.w
	move.l -924(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -814(%a5)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both
	move.l -814(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4726
	move.l -810(%a5),%a0
	move.l -806(%a5),%d1
	move.l -802(%a5),12(%a4)
	move.l %d0,(%a4)
	move.l %a0,4(%a4)
	move.l %d1,8(%a4)
	move.l -924(%a5),%a1
	move.l 534(%a1),%a6
	lea (90,%a6),%a3
	move.l %a3,%d7
	lea (94,%a6),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4727
.L4646:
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
	jeq .L4612
	jra .L4725
.L4631:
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
	jra .L4579
.L4718:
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
	jeq .L4728
	move.b -849(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4595
	jra .L4719
.L4713:
	move.l %d6,586(%a6)
.L4573:
	clr.w %d0
.L4614:
	clr.w %d2
	move.b -887(%a5),%d2
	or.w %d0,%d2
.L4729:
	move.w %d2,%d0
	movem.l -972(%a5),#23804
	unlk %a5
	rts
.L4632:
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
	jra .L4579
.L4726:
	move.l -924(%a5),%a6
	move.b -810(%a5),%d0
	move.b -809(%a5),-887(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4595
	jra .L4719
.L4637:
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
	jra .L4579
.L4719:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -887(%a5),%d2
	or.w %d0,%d2
	jra .L4729
.L4634:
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
	jra .L4579
.L4635:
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
	jra .L4579
.L4728:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	sub.l %d3,%d0
	lsl.l #3,%d0
	cmp.l -872(%a5),%d0
	jhi .L4644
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
	jhi .L4644
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l %d0,-864(%a5)
	tst.l %d4
	jeq .L4730
	move.l -872(%a5),%d2
	cmp.l -864(%a5),%d2
	jcs .L4602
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
	jeq .L4601
	cmp.l %a4,%d0
	jcc .L4731
.L4602:
	moveq #3,%d0
	cmp.l %d5,%d0
	jeq .L4732
	move.b %d6,-5(%a5,%d5.l)
	moveq #2,%d0
	cmp.l -920(%a5),%d0
	jeq .L4588
	move.w -750(%a5),%d0
	moveq #1,%d2
	moveq #2,%d1
	move.l %d1,-920(%a5)
	tst.w %d0
	jeq .L4588
	move.l %d5,%d1
	jra .L4611
.L4636:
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
	jra .L4579
.L4644:
	move.b -877(%a5),-887(%a5)
	moveq #3,%d0
	clr.l %d1
	move.b -887(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4733
.L4714:
	move.l %d4,586(%a6)
	clr.w %d0
	jra .L4614
.L4638:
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
	jra .L4579
.L4651:
	move.l %a2,586(%a6)
	clr.w %d0
	jra .L4614
.L4641:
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
	jra .L4579
.L4639:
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
	jra .L4579
.L4640:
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
	jra .L4579
.L4601:
	move.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-860(%a5)
	move.l -872(%a5),%d2
	divu.l -864(%a5),%d2
	move.l %d2,-872(%a5)
	cmp.l #180,%d2
	jls .L4603
	move.l #180,-872(%a5)
.L4603:
	move.l %a4,%d2
	sub.l %a3,%d2
	move.l -912(%a5),-876(%a5)
	clr.l -900(%a5)
	move.l -892(%a5),%a0
	move.l %d5,-892(%a5)
	move.l %a6,-856(%a5)
	move.l %d2,%a6
.L4604:
	addq.l #1,-900(%a5)
	move.l -868(%a5),%d4
	move.l -876(%a5),%d2
	move.l %a0,%a2
	move.l -864(%a5),%d3
	move.l -860(%a5),%d5
	move.l %a0,%d7
	add.l %d0,%d7
.L4605:
	move.l %d7,%d0
	sub.l %a2,%d0
	move.l %a2,%a0
	tst.l %d2
	jeq .L4606
	cmp.l %d5,%a3
	jhi .L4606
	sub.l %a3,%d5
	move.l %d2,%d1
	add.l %a3,%d2
.L4610:
	cmp.l %d0,%a4
	jhi .L4608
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
	jra .L4605
.L4606:
	cmp.l %d3,%a3
	jhi .L4608
	sub.l %a3,%d3
	move.l %d4,%d1
	add.l %a3,%d4
	clr.l %d2
	jra .L4610
.L4608:
	move.l -860(%a5),%d2
	add.l %d2,-876(%a5)
	move.l -864(%a5),%d2
	add.l %d2,-868(%a5)
	move.l -872(%a5),%d2
	cmp.l -900(%a5),%d2
	jhi .L4604
	move.l -892(%a5),%d5
	move.l -856(%a5),%a6
	jra .L4602
.L4715:
	move.l %d5,586(%a6)
	clr.w %d0
	jra .L4614
.L4580:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4730:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_38
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L4731:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4717:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_9_llvm_1449804890519636657
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L4732:
	pea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4543:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4561:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4622:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_11
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L4620:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news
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
	jeq .L4735
	cmp.l %d1,%d0
	jcc .L5047
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4737:
	cmp.l %d1,%a0
	jcs .L4740
.L5056:
	clr.b %d2
.L4741:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4749
.L4748:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4750:
	move.b (%a2,%a1.l),(%a0)
.L4747:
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
	jcc .L4751
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L5048
	tst.b %d0
	jeq .L4811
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
.L4757:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4758
	cmp.l %a0,%d0
	jcc .L5049
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
.L5029:
	cmp.l %a0,%d1
	jcc .L4765
.L4763:
	move.b (%a1,%d1.l),71(%a2)
.L4764:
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
	jeq .L4769
.L5058:
	cmp.l %d1,%d0
	jcc .L5030
	move.b (%a0,%d0.l),72(%a2)
.L4773:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4771:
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
	jeq .L4774
	cmp.l %a0,%d0
	jcc .L5031
	move.b (%a1,%d0.l),%d1
.L4778:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4776:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4779
	move.w #2,(%a2)
.L4780:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4798
	cmp.l %a0,%d0
	jcc .L5032
	move.b (%a1,%d0.l),%d1
.L4802:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4800:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4803
	move.b #2,59(%a2)
.L4804:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4757
.L5062:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4811:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L5050
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4812
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d2
	add.l #1744,%d2
	and.l #255,%d0
	move.l %d6,%a6
	lea 1679(%a6,%d0.l),%a3
	move.l 12(%a5),-32(%a5)
.L4815:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L5051
	cmp.l %d1,%d0
	jcc .L5042
	move.b (%a0,%d0.l),(%a2)
.L4940:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4938:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jeq .L5052
.L5010:
.L4814:
	addq.l #1,%a2
	cmp.l %d2,%a2
	jne .L4815
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4735:
	cmp.l %d1,%d0
	jcc .L5053
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4737
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L5054
.L4742:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L5055
	cmp.l %a0,%a1
	jcs .L4748
.L4749:
	clr.b %d2
	jra .L4747
.L5053:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4742
.L5054:
	cmp.l %a1,%d1
	jls .L4749
	clr.b %d2
.L4746:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4747
.L5047:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L5056
.L4740:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4748
	jra .L4749
.L4758:
	cmp.l %a0,%d0
	jcc .L5057
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L5029
	cmp.l %a0,%d1
	jcs .L4768
.L4765:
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
	jne .L5058
.L4769:
	cmp.l %d1,%d0
	jcc .L5030
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4771
.L5042:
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
	jne .L5010
.L5052:
	move.l %a6,12(%a5)
.L4812:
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
	jhi .L5059
	tst.b %d0
	jeq .L4819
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
	jeq .L5060
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4820:
	cmp.l %d1,%d0
	jcc .L5061
.L4822:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5012
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4822
.L5061:
	cmp.l %a1,%a0
	jeq .L5014
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4820
.L5051:
	cmp.l %d1,%d0
	jcc .L5042
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4938
.L5057:
	cmp.l %a0,%d1
	jcc .L4765
	clr.b %d3
.L4768:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4764
.L4803:
	lea (46,%a2),%a0
	moveq #59,%d3
	add.l %a2,%d3
	cmp.b #2,%d4
	jeq .L4986
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4805:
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
	jeq .L4806
	cmp.l %d1,%d0
	jcc .L5033
	move.b (%a0,%d0.l),58(%a2)
.L4810:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4808:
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
.L5067:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4757
	jra .L5062
.L5032:
	clr.b %d3
	jra .L4800
.L4798:
	cmp.l %a0,%d0
	jcc .L5032
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	jra .L4800
.L4779:
	cmp.w #2,%d3
	jeq .L5063
.L4781:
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
	jeq .L4782
.L5065:
	cmp.l %d1,%d0
	jcc .L5064
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4788
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4789:
	move.b (%a0,%a1.l),18(%a2)
.L4793:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4797
	move.b (%a0,%a1.l),19(%a2)
.L4796:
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
	jra .L4780
.L5063:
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
	jne .L5065
.L4782:
	cmp.l %d1,%d0
	jcc .L5066
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4791
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4792:
	move.b 18(%a2),(%a0,%a1.l)
.L4794:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4797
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
	jra .L4780
.L5031:
	clr.b %d4
	jra .L4776
.L4774:
	cmp.l %a0,%d0
	jcc .L5031
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4776
.L5030:
	clr.b %d1
	jra .L4771
.L4797:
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
	jra .L4780
.L5033:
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
	jra .L5067
.L4806:
	cmp.l %d1,%d0
	jcc .L5033
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4808
.L5049:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4765
	clr.b %d3
	move.b (%a1,%d1.l),71(%a2)
	jra .L4764
.L5014:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4819:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d4
	cmp.b #64,%d4
	jhi .L4830
	tst.b %d4
	jeq .L4835
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d4
	lsl.l #2,%d4
	add.l %a2,%d4
	move.l %a5,%d2
	subq.l #4,%d2
	lea f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4834:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d2,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4834
	move.l -32(%a5),12(%a5)
.L4835:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L5068
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L5069
	tst.b %d0
	jeq .L4838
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
	jeq .L5070
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4839:
	cmp.l %d1,%d0
	jcc .L5071
.L4841:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5016
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4841
.L5071:
	cmp.l %a1,%a0
	jeq .L5018
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4839
.L5016:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4838:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L5072
	move.l 16(%a5),%a2
	clr.l %d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4850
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
	jeq .L5073
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4851:
	cmp.l %d1,%d0
	jcc .L5074
.L4853:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5020
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4853
.L5074:
	cmp.l %a1,%a0
	jeq .L5022
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4851
.L5020:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4850:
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
.L4861:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4862
.L4927:
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4861
.L5082:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L5075
	cmp.l %a0,%d0
	jcc .L5034
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4869:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4867:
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
	jeq .L4870
.L5088:
	cmp.l %a0,%d0
	jcc .L5076
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L5035
.L4875:
	move.b (%a1,%d1.l),%d2
.L4876:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jne .L4880
.L5084:
	move.l %d6,%a0
	clr.w (%a0)
.L4881:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d3,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L5077
	tst.b %d0
	jeq .L4885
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
	jeq .L5078
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4886:
	cmp.l %d1,%d0
	jcc .L5079
.L4888:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5024
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4888
.L5079:
	cmp.l %a1,%a0
	jeq .L5026
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4886
.L4862:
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
	jeq .L5080
	cmp.l %a0,%d0
	jcc .L5081
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
.L5040:
	cmp.l %a0,%d1
	jcc .L4922
.L4920:
	move.b (%a1,%d1.l),8(%a2)
.L4921:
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
	jhi .L4926
	tst.b %d0
	jeq .L4927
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
.L4929:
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
	jeq .L4930
	cmp.l %d1,%d0
	jcc .L5041
	move.b (%a1,%d0.l),(%a3)
.L4934:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4932:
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
	jne .L4929
.L5085:
	move.l -28(%a5),%a2
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4861
	jra .L5082
.L5080:
	cmp.l %a0,%d0
	jcc .L5083
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L5040
	cmp.l %a0,%d1
	jcs .L4925
.L4922:
	clr.b %d2
	jra .L4921
.L5076:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4949
.L5035:
	move.b %d4,%d2
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jeq .L5084
.L4880:
	btst #0,%d4
	jeq .L4882
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4883:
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
	jra .L4881
.L5041:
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
	jne .L4929
	jra .L5085
.L4930:
	cmp.l %d1,%d0
	jcc .L5041
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4932
.L5083:
	cmp.l %a0,%d1
	jcc .L4922
	clr.b %d2
.L4925:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4921
.L5024:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
.L4885:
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
	jhi .L4896
	tst.b %d3
	jeq .L4911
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
.L4900:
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
	jeq .L4901
	cmp.l %d1,%d0
	jcc .L5037
	move.b (%a0,%d0.l),(%a3)
.L4905:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4903:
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
	jeq .L4906
	cmp.l %d1,%d0
	jcc .L5038
	move.b (%a0,%d0.l),(%a6)
.L4910:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4908:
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
	jne .L4900
.L5087:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4911:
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
	jeq .L5086
	cmp.l %a0,%d1
	jcs .L4912
	clr.b %d0
	clr.b %d2
.L4913:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5038:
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
	jne .L4900
	jra .L5087
.L4906:
	cmp.l %d1,%d0
	jcc .L5038
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4908
.L5037:
	clr.b %d1
	jra .L4903
.L4901:
	cmp.l %d1,%d0
	jcc .L5037
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4903
.L5081:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4922
	clr.b %d2
	move.b (%a1,%d1.l),8(%a2)
	jra .L4921
.L4791:
	clr.b %d3
	jra .L4794
.L5066:
	cmp.l %d1,%a1
	jcc .L4791
	clr.b %d3
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4794
.L5064:
	cmp.l %d1,%a1
	jcc .L4788
	clr.b %d3
	move.b (%a0,%a1.l),18(%a2)
	jra .L4793
.L4788:
	clr.b %d3
	jra .L4793
.L5086:
	cmp.l %a0,%d1
	jcs .L4914
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5034:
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
	jne .L5088
.L4870:
	cmp.l %a0,%d0
	jcc .L5089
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
	jeq .L5090
	cmp.l %a0,%d1
	jcs .L4875
.L5036:
	clr.b %d5
	jra .L4876
.L5075:
	cmp.l %a0,%d0
	jcc .L5034
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4867
.L4986:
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
	jra .L4805
.L5026:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
	jra .L4885
.L4882:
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
	jra .L4881
.L5022:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4850
.L4914:
	move.b 2251(%a6),(%a1,%d1.l)
.L4915:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L5091:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5012:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4819
.L5018:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4838
.L4912:
	move.b (%a1,%d1.l),2251(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L5091
.L5089:
	move.w (%a6),%d4
	move.b %d4,%d2
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4876
.L4879:
	move.b %d2,(%a1,%d1.l)
	jra .L4876
.L4949:
	clr.b %d5
	move.b (%a1,%d1.l),%d2
	jra .L4876
.L5090:
	cmp.l %a0,%d1
	jcc .L5036
	move.b %d2,(%a1,%d1.l)
	jra .L4876
.L5055:
	cmp.l %a0,%a1
	jcc .L4749
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4747
.L5078:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4887:
	cmp.l %d1,%d0
	jcc .L5092
.L4890:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5024
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4890
.L5092:
	cmp.l %a1,%a0
	jeq .L5026
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4887
.L5060:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4821:
	cmp.l %d1,%d0
	jcc .L5093
.L4824:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5012
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4824
.L5093:
	cmp.l %a1,%a0
	jeq .L5014
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4821
.L5073:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4852:
	cmp.l %d1,%d0
	jcc .L5094
.L4855:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5020
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4855
.L5094:
	cmp.l %a1,%a0
	jeq .L5022
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4852
.L5070:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4840:
	cmp.l %d1,%d0
	jcc .L5095
.L4843:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5016
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4843
.L5095:
	cmp.l %a1,%a0
	jeq .L5018
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4840
.L4896:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4926:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5077:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4751:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5048:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4830:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5068:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5069:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5072:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5050:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5059:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save:
	link.w %a5,#-88
	movem.l #12338,-(%sp)
.L5097:
	move.l 8(%a5),%a2
	btst #0,834(%a2)
	jeq .L5098
	btst #0,185(%a2)
	jeq .L5099
.L5098:
	move.l 8(%a5),%a2
	moveq #-1,%d3
	move.l %d3,818(%a2)
	clr.l 814(%a2)
	moveq #11,%d1
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_10,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L5104:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5105
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5105:
	cmp.l %d1,%a0
	jne .L5104
.L5106:
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L5096
	move.w #1,%a1
	add.l %a0,%d1
	jra .L5104
.L5099:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419
	move.l 8(%a5),%a3
	move.l 534(%a3),%a2
	move.l 530(%a3),-84(%a5)
	move.l -84(%a5),%a3
	pea 24(%a3)
	pea 6(%a2)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a2
	add.l 530(%a2),%d0
	move.l %d0,-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L5175
.L5101:
	move.l 8(%a5),%a2
	move.l 554(%a2),-80(%a5)
	move.l -84(%a5),%a3
	pea 24(%a3)
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest
	move.w -26(%a5),-86(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-86(%a5)
	jeq .L5176
.L5172:
	move.l -24(%a5),-68(%a5)
	move.l -20(%a5),-76(%a5)
	move.l -84(%a5),%a2
	tst.b 32(%a2)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l 24(%a2,%d0.l),%a2
	tst.l %a2
	jeq .L5113
	move.w #15,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d0
	move.l %d0,-36(%a5)
	lea (-36,%a5),%a0
	move.l %a2,%a1
	move.l -36(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-40(%a5)
	lea (-40,%a5),%a0
	move.l %a2,%a1
	move.l -40(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L5113
	tst.l 32(%a2)
	jne .L5114
.L5113:
	move.w -86(%a5),%d2
	btst #0,%d2
	jne .L5111
	moveq #1,%d2
	move.l %d2,-88(%a5)
	clr.l -72(%a5)
.L5112:
	move.l 8(%a5),%a3
	move.l 546(%a3),-76(%a5)
	moveq #31,%d0
	cmp.l -76(%a5),%d0
	jcc .L5177
	move.l 8(%a5),%a3
	move.l 542(%a3),%a6
	clr.l -6(%a5)
	move.b #1,-2(%a5)
	clr.w -16(%a5)
	lea (32,%a6),%a0
	move.l %a0,-14(%a5)
	moveq #-32,%d0
	add.l -76(%a5),%d0
	move.l %d0,-10(%a5)
	move.l -80(%a5),%a3
	move.l 2328(%a3),-(%sp)
	move.l 2324(%a3),-(%sp)
	pea -16(%a5)
	move.l %a3,-(%sp)
	jsr (f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5137
	move.l -6(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5178
.L5117:
	lea (32,%a0),%a1
	cmp.l -76(%a5),%a1
	jhi .L5179
	tst.l %d0
	jeq .L5137
	move.w %a0,-80(%a5)
	lea (32,%a6),%a0
	add.l %a6,%a1
	move.l #-2128831035,%d0
.L5119:
	move.b (%a0),%d1
	addq.l #1,%a0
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
	cmp.l %a1,%a0
	jne .L5119
.L5116:
	move.l 8(%a5),%a3
	move.l 550(%a3),%d1
	clr.b 20(%a6)
	clr.b 21(%a6)
	clr.b 22(%a6)
	clr.b 23(%a6)
	clr.b 24(%a6)
	clr.b 25(%a6)
	clr.b 26(%a6)
	clr.b 27(%a6)
	clr.b 28(%a6)
	clr.b 29(%a6)
	clr.b 30(%a6)
	clr.b 31(%a6)
	move.b #83,(%a6)
	move.b #65,1(%a6)
	move.b #86,2(%a6)
	move.b #69,3(%a6)
	clr.b 4(%a6)
	move.b #3,5(%a6)
	move.w -80(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,6(%a6)
	move.b -79(%a5),7(%a6)
	move.l %d1,%d3
	moveq #24,%d2
	lsr.l %d2,%d3
	move.b %d3,8(%a6)
	bfextu %d1{#8:#8},%d3
	move.b %d3,9(%a6)
	bfextu %d1{#16:#8},%d2
	move.b %d2,10(%a6)
	move.b %d1,11(%a6)
	move.l -88(%a5),%d1
	moveq #24,%d3
	lsr.l %d3,%d1
	move.b %d1,12(%a6)
	move.l -88(%a5),%d2
	bfextu %d2{#8:#8},%d1
	move.b %d1,13(%a6)
	bfextu %d2{#16:#8},%d1
	move.b %d1,14(%a6)
	move.b %d2,15(%a6)
	move.l %d0,%d1
	lsr.l %d3,%d1
	move.b %d1,16(%a6)
	bfextu %d0{#8:#8},%d1
	move.b %d1,17(%a6)
	bfextu %d0{#16:#8},%d1
	move.b %d1,18(%a6)
	move.b %d0,19(%a6)
	tst.l %a2
	jeq .L5120
	move.w #3,28(%a2)
	clr.b 30(%a2)
	move.l -72(%a5),%d0
	add.l %d0,%d0
	add.l -72(%a5),%d0
	lsl.l #2,%d0
	sub.l -72(%a5),%d0
	moveq #9,%d3
	lsl.l %d3,%d0
	add.l #889856,%d0
	move.l %d0,44(%a2)
	move.l %a6,40(%a2)
	move.l -76(%a5),36(%a2)
	moveq #4,%d2
	move.l %d2,-44(%a5)
	lea (-44,%a5),%a0
	move.l %a2,%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-48(%a5)
	lea (-48,%a5),%a0
	move.l %a2,%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5114
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L5120
	tst.l %d1
	jne .L5126
	move.w #4,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d0
	move.l %d0,-52(%a5)
	lea (-52,%a5),%a0
	move.l %a2,%a1
	move.l -52(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-56(%a5)
	lea (-56,%a5),%a0
	move.l %a2,%a1
	move.l -56(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5114
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L5120
	tst.l %d1
	jne .L5126
	move.w #5,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d2
	move.l %d2,-60(%a5)
	lea (-60,%a5),%a0
	move.l %a2,%a1
	move.l -60(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-64(%a5)
	lea (-64,%a5),%a0
	move.l %a2,%a1
	move.l -64(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.l -72(%a5),-(%sp)
	move.l -84(%a5),%a2
	pea 24(%a2)
	move.l 8(%a5),%a3
	pea 542(%a3)
	pea -32(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read
	move.w -32(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L5180
	btst #0,%d0
	jeq .L5126
	move.l -88(%a5),%d2
	cmp.l -30(%a5),%d2
	jne .L5126
	move.l -84(%a5),%a2
	pea 24(%a2)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L5108:
	move.l 8(%a5),%a3
	move.b #1,835(%a3)
	moveq #-1,%d0
	move.l %d0,818(%a3)
	clr.l 814(%a3)
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_9,%a0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_9+6,%d1
	clr.l %d0
.L5133:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5134
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5134:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L5133
.L5135:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
.L5107:
.L5096:
	movem.l -108(%a5),#19468
	unlk %a5
	rts
.L5175:
	clr.l -(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a2
	move.l 554(%a2),-80(%a5)
	move.l -84(%a5),%a3
	pea 24(%a3)
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest
	move.w -26(%a5),-86(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-86(%a5)
	jne .L5172
	jra .L5176
.L5137:
	clr.w -80(%a5)
	move.l #-2128831035,%d0
	jra .L5116
.L5111:
	moveq #1,%d2
	sub.l -68(%a5),%d2
	move.l %d2,-72(%a5)
	move.l -76(%a5),%d3
	addq.l #1,%d3
	move.l %d3,-88(%a5)
	jra .L5112
.L5176:
	move.b -24(%a5),%d3
	move.l -84(%a5),%a3
	pea 24(%a3)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	cmp.b #-1,%d3
	jeq .L5108
	clr.l %d0
	move.b %d3,%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51(%d0.l*8),%a2
.L5109:
	move.l (%a2),%a6
	move.l 4(%a2),%a2
	move.l 8(%a5),%a3
	moveq #-1,%d1
	move.l %d1,818(%a3)
	clr.l 814(%a3)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_10,%a0
	clr.l %d0
.L5129:
	tst.l %d1
	jne .L5181
.L5130:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L5135
.L5138:
	move.w #1,%a1
	move.l %a2,%d1
	move.l %a6,%a0
	jeq .L5130
	jra .L5181
.L5178:
	move.w #5600,%a0
	jra .L5117
.L5181:
	add.l %a0,%d1
.L5131:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5132
	move.l 8(%a5),%a3
	move.b -1(%a0),734(%a3,%d0.l)
	move.l 814(%a3),%d0
	addq.l #1,%d0
	move.l %d0,814(%a3)
.L5132:
	cmp.l %d1,%a0
	jne .L5131
	moveq #1,%d1
	cmp.l %a1,%d1
	jne .L5138
	jra .L5135
.L5114:
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51+8,%a2
.L5125:
	move.l -84(%a5),%a3
	pea 24(%a3)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L5182:
	move.l (%a2),%a6
	move.l 4(%a2),%a2
	move.l 8(%a5),%a3
	moveq #-1,%d1
	move.l %d1,818(%a3)
	clr.l 814(%a3)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_10,%a0
	clr.l %d0
	jra .L5129
.L5126:
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51+24,%a2
	move.l -84(%a5),%a3
	pea 24(%a3)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5182
.L5120:
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51,%a2
	move.l -84(%a5),%a3
	pea 24(%a3)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5182
.L5180:
	clr.l %d0
	move.b -30(%a5),%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51(%d0.l*8),%a2
	move.l -84(%a5),%a3
	pea 24(%a3)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5182
.L5179:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5177:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show:
	link.w %a5,#-776
	movem.l #16186,-(%sp)
.L5184:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5323
.L5185:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%d2
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%d3
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d6
	move.l 8(%a5),%a6
	cmp.w 518(%a6),%d2
	jne .L5187
	cmp.w 520(%a6),%d3
	jeq .L5324
.L5187:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under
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
	jhi .L5194
	moveq #3,%d7
	cmp.l %d1,%d7
	jne .L5194
	clr.l %d1
.L5194:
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
.L5188:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5190
	tst.b %d0
	jeq .L5273
	move.l 8(%a5),%a6
	tst.b 838(%a6)
	jne .L5273
	move.b 632(%a6),%d2
	cmp.b #16,%d2
	jhi .L5190
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5192
.L5273:
	moveq #1,%d2
.L5192:
	move.l 8(%a5),%a6
	clr.l %d0
	move.b 516(%a6),%d0
	move.w .L5197(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5197:
	.word .L5200-.L5197
	.word .L5198-.L5197
	.word .L5200-.L5197
	.word .L5199-.L5197
	.word .L5198-.L5197
	.word .L5196-.L5197
	.word .L5196-.L5197
.L5323:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCs2t2HQCwUxyO_8ami_game4playNtB11_4Play4show0EB13_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5185
	btst #0,%d2
	jeq .L5185
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-768(%a5)
.L5189:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5189
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5185
.L5198:
	move.l 8(%a5),%a6
	move.b 185(%a6),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5201:
.L5203:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d7
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d7
	jeq .L5276
.L5332:
	tst.b %d1
	jne .L5276
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5190
	tst.b %d0
	sne %d0
	neg.b %d0
.L5204:
	move.b %d0,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d6
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d6,%d0
	jeq .L5325
.L5205:
	tst.b %d1
	jeq .L5206
.L5329:
	cmp.b #8,%d1
	jne .L5207
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5326
	move.l 36(%a0),%a1
	clr.l %d0
	move.b 2(%a1),%d0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_21,-420(%a5)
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5213:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7picture
	move.w g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d7
	addq.l #4,%sp
	cmp.b #3,%d7
	jhi .L5190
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
	jeq .L5243
.L5245:
	clr.w %d6
.L5244:
	move.l 8(%a5),%a6
	tst.b 839(%a6)
	jne .L5280
.L5330:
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
	jne .L5249
.L5331:
	cmp.b #16,%d2
	jhi .L5190
	tst.b %d2
	jeq .L5281
	or.w #32,%d0
	sub.l %a1,%a1
.L5251:
	and.w #255,%d3
	move.w %d3,-768(%a5)
	move.l 8(%a5),%a2
	move.w 528(%a2),%a4
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,%a3
	btst #0,500(%a2)
	jeq .L5282
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a0
	addq.w #1,%a0
.L5252:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5283
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5253:
	move.l 8(%a5),%a6
	move.b 220(%a6),%d1
	cmp.b #32,%d1
	jhi .L5190
	move.b 70(%a6),%d7
	cmp.b #4,%d7
	jhi .L5190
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
.L5254:
	move.w 4(%a1),%d3
	move.l (%a1),%d0
	moveq #127,%d7
	cmp.l %d0,%d7
	jcc .L5255
	moveq #127,%d0
.L5255:
	ext.l %d0
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629(%d0.l*2),%a0
	move.w %d3,(%a0)
	addq.l #6,%a1
	cmp.l %a3,%a1
	jne .L5254
	move.l -768(%a5),8(%a5)
	tst.b %d1
	jeq .L5259
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-768(%a5)
.L5258:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5258
	move.l -768(%a5),8(%a5)
.L5259:
	or.b %d2,%d6
	move.l 8(%a5),%a2
	move.l 574(%a2),%a4
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629,%a2
	clr.l %d2
.L5257:
	tst.b %d6
	jne .L5327
	move.l 8(%a5),-768(%a5)
.L5260:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5260
.L5319:
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d6
	cmp.b #4,%d6
	jhi .L5190
	tst.b %d6
	jeq .L5264
	addq.l #6,%a2
	and.l #255,%d6
	lsl.l #4,%d6
	add.l %a2,%d6
	move.l #g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-768(%a5)
.L5265:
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
.L5266:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5266
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d6
	jne .L5265
	move.l -768(%a5),8(%a5)
.L5264:
	move.w g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+16,%d0
	bftst %d0{#27:#5}
	jne .L5267
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	move.l %d0,-734(%a5)
	moveq #12,%d1
	add.l %d0,%d1
	move.l %d1,-730(%a5)
	moveq #100,%d0
	clr.l %d1
	move.l %a2,-768(%a5)
.L5268:
	move.l %d1,%d4
	addq.l #4,%d4
	move.l -734(%a5,%d1.l),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d5
	sub.l 8(%a0),%d5
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5269:
	move.l %d5,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d1
	bfextu %d1{#0:#16},%d3
	move.l %d0,%a0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5270
	move.w #127,%a0
.L5270:
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629(%a0.w*2),%a0
	move.w %d3,(%a0)
	move.l %d0,%a0
	addq.l #1,%a0
	moveq #127,%d7
	cmp.l %a0,%d7
	jcc .L5271
	move.w #127,%a0
.L5271:
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629(%a0.w*2),%a0
	move.w %d1,(%a0)
	addq.l #2,%d0
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5328
	moveq #2,%d2
	jra .L5269
.L5325:
	move.l (%a2),%a1
	lea (100,%a1),%a0
	move.l %a0,818(%a6)
	tst.b %d1
	jne .L5329
.L5206:
	move.l 8(%a5),%a6
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5190
	tst.b %d0
	jne .L5207
	or.b 185(%a6),%d7
	btst #0,%d7
	jeq .L5212
	cmp.l %a3,%d6
	jhi .L5212
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_18
	move.l 8(%a5),%a2
	move.l 538(%a2),-(%sp)
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5213
.L5243:
	move.l %a3,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5245
	lea (896,%a3),%a2
	move.l %a3,%d6
	add.l #1776,%d6
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a4
	move.l 8(%a5),-768(%a5)
.L5246:
	tst.l (%a2)
	jeq .L5247
	cmp.b #1,12(%a2)
	jeq .L5279
	pea -96(%a2)
	jsr (%a4)
	addq.l #4,%sp
	tst.b %d0
	jne .L5279
.L5247:
	lea (110,%a2),%a2
	cmp.l %d6,%a2
	jne .L5246
	move.l -768(%a5),8(%a5)
	move.b 2245(%a3),%d1
	cmp.b #7,%d1
	jhi .L5245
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
	jeq .L5330
.L5280:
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
	jeq .L5331
.L5249:
	or.w #32,%d0
	clr.w %d1
	move.b %d6,%d1
	move.w %d1,%a1
	cmp.b #16,%d2
	jls .L5251
.L5190:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5200:
	move.l 8(%a5),%a6
	cmp.w #-1,528(%a6)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d7
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d7
	jne .L5332
.L5276:
	moveq #1,%d0
	move.b %d0,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d6
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d6,%d0
	jne .L5205
	jra .L5325
.L5196:
	clr.l %d0
	move.b %d2,%d0
	jra .L5203
.L5328:
	moveq #4,%d1
	subq.l #8,%d4
	jne .L5268
	move.l -768(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+216
	move.w %d1,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+218
.L5267:
	movem.l -816(%a5),#23804
	unlk %a5
	rts
.L5207:
	cmp.l %a3,%d6
	jhi .L5215
	move.l 8(%a5),%a2
	move.l 574(%a2),%a4
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-768(%a5)
.L5216:
	moveq #1,%d6
	move.l %d6,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5216
	move.l -768(%a5),8(%a5)
	move.l 2248(%a4),%d6
	move.l %d6,-(%sp)
	move.l %a4,-(%sp)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629,%a3
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,%d7
	sub.l %d6,%d7
	move.l %d7,-764(%a5)
	cmp.l %d6,%d0
	jls .L5242
	moveq #39,%d1
	cmp.l %d6,%d1
	jcs .L5277
	move.w #40,%a1
	sub.l %d6,%a1
.L5235:
	move.l -764(%a5),%d1
	moveq #6,%d7
	cmp.l %d1,%d7
	jcc .L5236
	moveq #6,%d1
.L5236:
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
.L5237:
	move.l %d0,%d1
	add.l %d2,%d1
	moveq #39,%d5
	cmp.l %d1,%d5
	jcs .L5238
	move.w (%a0),%a1
	move.w 2(%a0),%d6
	clr.l %d1
	move.w %a1,%d1
	clr.l %d7
	move.w %d6,%d7
	cmp.w %a1,%d6
	jcs .L5239
	cmp.w #2000,%d6
	jhi .L5239
	sub.l %d1,%d7
	add.l %a4,%d1
	cmp.l -772(%a5),%d0
	jeq .L5333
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
	jne .L5237
	move.w %a3,%d2
	move.b %d4,%d3
	move.l -760(%a5),8(%a5)
	move.l -768(%a5),%a3
.L5242:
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
	jcs .L5334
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5213
.L5283:
	sub.l %a2,%a2
	jra .L5253
.L5282:
	sub.l %a0,%a0
	jra .L5252
.L5327:
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629,%a3
	move.l 8(%a5),-768(%a5)
	move.l 2248(%a4),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5284
.L5335:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5202
	ext.l %d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.b 2004(%a4,%d0.l),%d0
	and.w #255,%d0
.L5261:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5319
.L5322:
	move.l 2248(%a4),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5335
.L5284:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5322
	jra .L5319
.L5215:
	move.l 8(%a5),%a6
	move.l 538(%a6),%d1
	move.l 814(%a6),%d0
	moveq #80,%d6
	cmp.l %d0,%d6
	jcs .L5217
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5213
.L5281:
	sub.l %a1,%a1
	jra .L5251
.L5324:
	move.w 522(%a6),%d0
	cmp.w 598(%a6),%d0
	jne .L5187
	cmp.l 524(%a6),%d6
	jcs .L5188
	jra .L5187
.L5199:
	move.l 8(%a5),%a6
	move.l 574(%a6),%a3
	move.l 2248(%a3),%d0
	clr.l %d3
	move.b 517(%a6),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5274
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5202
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
	jra .L5203
.L5212:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5190
	tst.b %d0
	jne .L5219
	move.l 8(%a5),%a6
	clr.l %d0
	move.w 528(%a6),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	moveq #-84,%d7
	add.l %a5,%d7
	move.l %d7,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5220:
	cmp.l %a3,%d6
	jhi .L5221
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5217
	tst.l %d0
	jne .L5224
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5224
	lea (646,%a2),%a4
.L5221:
	pea 84.w
	move.l %a4,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a6
	move.l 558(%a6),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a6),%d0
	jcc .L5225
	lea (-696,%a5),%a2
	clr.l %d6
	move.l %a6,-768(%a5)
.L5226:
	clr.l %d0
	move.b 1(%a3),%d0
	cmp.l %d6,%d0
	jhi .L5227
	moveq #1,%d0
	clr.l %d1
.L5228:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d6
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d6,%d0
	jne .L5226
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
	jhi .L5190
	move.l %d1,%d0
	jne .L5229
	moveq #1,%d0
.L5229:
	subq.l #1,%d0
	move.l 8(%a5),%a6
	move.l 642(%a6),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5230
	move.l %a0,%d0
.L5230:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5336
	move.l 8(%a5),%a6
	move.l 538(%a6),%a1
	move.l -88(%a5),%a0
	moveq #80,%d6
	cmp.l %a0,%d6
	jcs .L5217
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
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5213
.L5227:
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
	jra .L5228
.L5277:
	sub.l %a1,%a1
	jra .L5235
.L5219:
	moveq #-84,%d7
	add.l %a5,%d7
	pea 84.w
	clr.l -(%sp)
	move.l %d7,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5220
.L5274:
	clr.l %d0
	jra .L5203
.L5224:
	move.l %d7,%a4
	jra .L5221
.L5279:
	move.l -768(%a5),8(%a5)
	moveq #4,%d6
	jra .L5244
.L5239:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_39_llvm_10585295122071666629
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5238:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5333:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_41_llvm_10585295122071666629
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5217:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5326:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5202:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5334:
	pea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_20
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5336:
	pea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5225:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run:
	link.w %a5,#-484
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5338:
	lea (608,%a2),%a6
	move.l %a6,-476(%a5)
	move.w #20000,%d4
	clr.b %d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready,%a3
	sub.l %a4,%a4
	move.l %d6,-212(%a5)
	move.l %a2,%d7
.L5340:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
.L5341:
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jls .L5342
	tst.w %d6
	jne .L5347
.L5343:
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5342
.L5352:
	move.l %a6,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %a6,%d2
	jeq .L5660
	move.l 110(%a2),%d0
	cmp.l %a4,%d0
	jls .L5907
	lea (110,%a2),%a2
	move.l %a6,-212(%a5)
	move.l %d1,%a6
.L5347:
	moveq #7,%d1
	cmp.l -212(%a5),%d1
	jcs .L5344
	move.w -210(%a5),%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	add.l %d1,%d1
	move.l %d7,%a0
.L5349:
	cmp.l 896(%a0,%d1.l),%d0
	jcc .L5908
	move.l %a0,%d7
	moveq #1,%d6
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5352
.L5342:
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5341
.L5910:
	move.l -212(%a5),%a6
	tst.w %d6
	jne .L5350
	sub.l %a4,%a4
	tst.b %d3
	jne .L5909
.L5871:
	move.l %d7,%a2
.L5355:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5907:
	move.l %a6,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %a6,%d6
	jeq .L5663
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %a6,-212(%a5)
	move.l %d1,%a6
	cmp.l %a4,%d0
	jhi .L5347
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5341
	jra .L5910
.L5908:
	addq.l #1,%a6
	moveq #8,%d5
	cmp.l %a6,%d5
	jeq .L5662
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jhi .L5349
	move.l %a0,%d7
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5341
	jra .L5910
.L5909:
	clr.b %d3
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5341
.L5660:
	move.w #7,%a6
	moveq #1,%d6
.L5353:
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
	jne .L5911
	btst #0,%d0
	jne .L5871
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5912
.L5652:
	move.l -444(%a5),%a6
	clr.l 96(%a6)
.L5365:
	tst.w %d4
	jeq .L5871
	moveq #1,%d3
.L5339:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5341
.L5663:
	move.l %a6,-212(%a5)
	moveq #1,%d6
.L5350:
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5353
.L5913:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_33
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5662:
	move.l %a0,%d7
	move.l -212(%a5),%a6
	moveq #1,%d6
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5353
	jra .L5913
.L5912:
	move.l %d7,%a0
	st 2247(%a0)
	move.l -444(%a5),%a6
	clr.l 96(%a6)
	jra .L5365
.L5911:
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
.L5357:
	move.b 105(%a4),%d6
	move.b %d5,%d3
	tst.b %d6
	jne .L5868
	tst.b %d5
	jne .L5355
	tst.w %d7
	jeq .L5914
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d4
	subq.l #1,%d4
	move.l %d4,-460(%a5)
	cmp.b #24,%d2
	jhi .L5915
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
	move.w .L5373(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5373:
	.word .L5378-.L5373
	.word .L5377-.L5373
	.word .L5376-.L5373
	.word .L5375-.L5373
	.word .L5374-.L5373
	.word .L5372-.L5373
.L5374:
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
	jhi .L5916
	not.w %d1
	moveq #15,%d4
	asr.w %d4,%d1
	add.w #-32768,%d1
	move.w %d1,-454(%a5)
.L5402:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5403
	not.w %d0
	moveq #15,%d5
	asr.w %d5,%d0
	add.w #-32768,%d0
	move.w %d0,-468(%a5)
.L5404:
	move.b -29(%a5),%d4
.L5401:
	cmp.b #7,-469(%a5)
	jhi .L5390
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
	jeq .L5917
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5419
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
.L5394:
.L5391:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
.L5868:
	move.l -216(%a5),%a4
	move.w %d7,%d4
	move.l %a2,%d7
.L5358:
	tst.b %d3
	jne .L5871
	move.l -444(%a5),%a6
	tst.b 107(%a6)
	jne .L5365
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jne .L5652
	jra .L5912
.L5375:
	and.l #65535,%d4
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d4,%a1
	addq.l #1,%a1
	cmp.l %d0,%d4
	jcc .L5386
	move.b (%a0,%d4.l),-469(%a5)
	move.l %d4,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5386
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d4
	move.l %d4,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5386
	move.b (%a0,%d1.l),%d4
	pea -136(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d5
	move.w %d5,-454(%a5)
	move.w %d0,-468(%a5)
	addq.l #4,%sp
	jra .L5401
.L5376:
	move.w 10(%a2),%d4
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-468(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5918
	move.w 12(%a2),-456(%a5)
	cmp.w #-1,-456(%a5)
	jeq .L5398
	move.w -456(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5398
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5684
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-228(%a5)
	clr.l -224(%a5)
	move.l -228(%a5),%d4
	or.l -224(%a5),%d4
	jeq .L5883
.L5616:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5880
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5880
.L5653:
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5930:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5377:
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
	jeq .L5919
	tst.b %d0
	jne .L5920
.L5395:
	move.b %d2,%d4
	subq.b #1,%d4
	move.b 107(%a4),%d2
	cmp.b %d4,%d2
	jls .L5879
	move.b %d4,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-308(%a5)
	clr.l -304(%a5)
	move.l -308(%a5),%d1
	or.l -304(%a5),%d1
	jeq .L5687
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5687
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcc .L5653
.L5687:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d4,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5372:
	move.b %d4,-469(%a5)
	move.w %d4,%d1
	and.w #255,%d1
	cmp.b #7,%d4
	jhi .L5390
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
	jeq .L5921
	cmp.b 2246(%a2),%d6
	jne .L5667
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5922
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-364(%a5)
	clr.l -360(%a5)
	move.l -364(%a5),%d1
	or.l -360(%a5),%d1
	jne .L5670
	move.b %d4,2245(%a2)
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
.L5880:
	move.b 107(%a4),%d2
.L5879:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5378:
	tst.w %d4
	jne .L5923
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
	jeq .L5391
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %a0,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5391
	move.l %a1,%d1
	bfextu %d1{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5391
	clr.w 2252(%a2)
.L5893:
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5920:
	bfextu %d0{#16:#8},%d4
	move.b %d4,-465(%a5)
	cmp.b #2,108(%a4)
	seq %d1
	neg.b %d1
	move.b %d0,-472(%a5)
	cmp.b #16,%d0
	jls .L5396
	move.b #16,-472(%a5)
.L5396:
	clr.l %d4
	and.l #255,%d1
	move.l %d1,-456(%a5)
.L5397:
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
	jeq .L5570
	move.b -465(%a5),%d0
	add.b %d6,%d0
	bfextu %d0{#24:#5},%d1
	move.l %d1,%a0
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.b 2160(%a2,%a0.l),%d1
	jeq .L5570
.L5577:
	addq.b #1,%d6
	cmp.b -472(%a5),%d6
	jeq .L5578
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	jra .L5397
.L5570:
	move.w -154(%a5),%d0
	jne .L5924
.L5576:
	moveq #15,%d3
	cmp.l %d4,%d3
	jcs .L5580
	move.b %d6,2196(%a2,%d4.l)
	addq.l #1,%d4
	jra .L5577
.L5924:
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
	jne .L5576
	jra .L5577
.L5918:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d2,%d0
	jcc .L5684
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d6
	and.l #65536,%d6
	move.l %d6,-260(%a5)
	clr.l -256(%a5)
	move.l -260(%a5),%d1
	or.l -256(%a5),%d1
	jne .L5616
.L5883:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
.L5932:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5917:
	cmp.b 2246(%a2),%d6
	jne .L5666
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5873
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-372(%a5)
	clr.l -368(%a5)
	move.l -372(%a5),%d3
	or.l -368(%a5),%d3
	jeq .L5873
	clr.b %d3
	move.b %d6,-435(%a5)
	move.b %d4,-429(%a5)
	move.b %d6,-430(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d0
.L5425:
	move.l %a0,%d1
	move.l %a1,%d2
	move.w %a0,%d2
	swap %d2
	cmp.l 96(%a4),%d2
	jne .L5430
	move.l %a1,%d2
	bfextu %d2{#16:#8},%d1
	cmp.l -460(%a5),%d1
	jcs .L5430
	clr.w 2252(%a2)
.L5430:
	tst.b %d0
	jne .L5428
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
.L5432:
	tst.b %d3
	jeq .L5880
.L5433:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
.L5434:
	cmp.l %d3,%d2
	jeq .L5435
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5435
	move.l -472(%a5),%a6
	cmp.b #2,12(%a6)
	jeq .L5925
.L5435:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5434
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5926
.L5438:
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
	jne .L5673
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
.L5440:
	tst.l (%a0)
	jeq .L5927
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5440
	tst.b 2342(%a2)
	jne .L5441
	move.b #2,2342(%a2)
.L5441:
	clr.l %d0
.L5443:
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #7,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5935:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5925:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5435
.L5926:
	move.l -464(%a5),%a6
	move.b #3,908(%a6)
	jra .L5438
.L5666:
	move.b %d6,-430(%a5)
	moveq #1,%d3
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5414
.L5415:
	move.b -449(%a5),%d5
	btst #2,%d5
	jne .L5417
	move.l -464(%a5),%a0
	or.b #4,802(%a0,%a6.l)
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5417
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
	jne .L5357
	jra .L5868
.L5414:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5415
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
	jne .L5357
	jra .L5868
.L5417:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5420
	tst.b %d3
	jne .L5928
.L5874:
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
.L5929:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
	jra .L5434
.L5928:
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
	jra .L5929
.L5403:
	lsl.w #4,%d0
	move.w %d0,-468(%a5)
	move.b -29(%a5),%d4
	jra .L5401
.L5916:
	lsl.w #4,%d1
	move.w %d1,-454(%a5)
	jra .L5402
.L5419:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d1
	and.l #65536,%d1
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d2
	or.l -384(%a5),%d2
	jne .L5668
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
	jra .L5879
.L5923:
	move.l 2324(%a2),%a6
	move.l 2328(%a2),-468(%a5)
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-480(%a5)
	move.l %a6,-148(%a5)
	move.l -468(%a5),-144(%a5)
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.l -480(%a5),%d6
	move.b (%a6,%d6.l),-452(%a5)
	cmp.b #31,-452(%a5)
	jls .L5445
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
	jeq .L5879
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5879
	bfextu %d5{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5879
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5930
.L5873:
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
	jra .L5879
.L5673:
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
	jra .L5440
.L5398:
	move.b 14(%a2),%d6
	move.w %d4,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5582
	move.b 2245(%a2),-452(%a5)
	cmp.b #7,-452(%a5)
	jhi .L5583
	move.w %d4,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5584
	clr.w -424(%a5)
	clr.w -440(%a5)
.L5585:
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
	jeq .L5587
	move.w 60(%a6),%d0
	move.b 15(%a2),%d1
	move.w %d1,%a0
	cmp.w 2(%a2),%d0
	jne .L5588
	move.w 62(%a6),%d1
	cmp.w 4(%a2),%d1
	jeq .L5931
.L5588:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5593
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5391
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-244(%a5)
	clr.l -240(%a5)
	move.l -244(%a5),%d4
	or.l -240(%a5),%d4
	jne .L5616
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
	jra .L5932
.L5931:
	move.w -424(%a5),%d3
	cmp.w 6(%a2),%d3
	jne .L5591
	move.w -440(%a5),%d5
	cmp.w 8(%a2),%d5
	jne .L5591
.L5589:
	move.w #512,%d5
	cmp.w %a1,%d5
	jeq .L5933
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5615
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-268(%a5)
	clr.l -264(%a5)
	move.l -268(%a5),%d5
	or.l -264(%a5),%d5
	jne .L5610
.L5615:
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
	jne .L5618
	bfextu %d0{#16:#8},%d5
	cmp.w #255,%d4
	jhi .L5631
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5631
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d4,%d0
	jhi .L5631
	move.b %d4,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5631
	cmp.w #63,%d4
	jhi .L5626
	move.l -476(%a5),%a6
	move.l -468(%a5),%d0
	btst #0,(%a6,%d0.l)
	jeq .L5934
.L5631:
	cmp.b #-1,%d6
	jeq .L5865
.L5877:
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
.L5630:
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5878:
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	bfextu %d0{#0:#16},%d1
.L5645:
	btst #0,%d1
	jne .L5686
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5880
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5386
	cmp.l %d0,%d2
	jls .L5386
	move.l -452(%a5),%a6
	move.b (%a6,%d0.l),%d0
	jeq .L5880
	move.l -452(%a5),%a6
	move.b (%a6,%d3.l),%d1
	clr.l %d4
	move.b %d1,%d4
	jmi .L5649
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
	jls .L5515
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5515
	move.l -452(%a5),%a6
	clr.w %d0
	move.b (%a6,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a6,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5633:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5881:
	move.l %d0,-(%sp)
.L5888:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
.L5953:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5919:
	move.b -449(%a5),%d2
	or.b #4,%d2
	move.l -404(%a5),%a6
	move.b %d2,2(%a6)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5888
.L5667:
	move.b -429(%a5),%d4
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5415
	jra .L5414
.L5921:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5424
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5684:
	clr.b %d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5668:
	move.b %d6,-435(%a5)
	jra .L5425
.L5922:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5445:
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
	move.w .L5450(%pc,%a1.l*2),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5450:
	.word .L5448-.L5450
	.word .L5477-.L5450
	.word .L5476-.L5450
	.word .L5476-.L5450
	.word .L5475-.L5450
	.word .L5474-.L5450
	.word .L5473-.L5450
	.word .L5472-.L5450
	.word .L5471-.L5450
	.word .L5470-.L5450
	.word .L5469-.L5450
	.word .L5468-.L5450
	.word .L5468-.L5450
	.word .L5467-.L5450
	.word .L5466-.L5450
	.word .L5465-.L5450
	.word .L5464-.L5450
	.word .L5463-.L5450
	.word .L5463-.L5450
	.word .L5462-.L5450
	.word .L5461-.L5450
	.word .L5460-.L5450
	.word .L5459-.L5450
	.word .L5458-.L5450
	.word .L5457-.L5450
	.word .L5456-.L5450
	.word .L5455-.L5450
	.word .L5454-.L5450
	.word .L5453-.L5450
	.word .L5452-.L5450
	.word .L5451-.L5450
	.word .L5449-.L5450
.L5420:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-356(%a5)
	clr.l -352(%a5)
	move.l -356(%a5),%d5
	or.l -352(%a5),%d5
	jne .L5671
	tst.b %d3
	jeq .L5874
	move.b -430(%a5),-435(%a5)
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
.L5428:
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
	jne .L5433
	jra .L5880
.L5927:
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
	jra .L5935
.L5914:
	move.l -448(%a5),%d4
	tst.b 2342(%a2)
	jne .L5367
	move.b #1,2342(%a2)
.L5367:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5355
	tst.b 107(%a4)
	jne .L5355
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5651
	clr.l 96(%a4)
.L5936:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5651:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5936
.L5424:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-380(%a5)
	clr.l -376(%a5)
	move.l -380(%a5),%d1
	or.l -376(%a5),%d1
	jeq .L5426
	move.b -418(%a5),%d4
	move.w -426(%a5),-468(%a5)
	move.w -428(%a5),-454(%a5)
	clr.b %d0
	jra .L5425
.L5578:
	tst.l %d4
	jeq .L5395
	move.b %d4,2249(%a2)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #6,904(%a6)
	move.b 107(%a4),%d2
	jra .L5879
.L5587:
	move.l -468(%a5),-(%sp)
	move.l -404(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5594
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
	jeq .L5937
	move.l -166(%a5),%a0
	move.l -480(%a5),%a6
	move.w (%a6),%d0
	cmp.w #2,%d0
	jeq .L5682
	btst #0,13(%a6)
	jne .L5938
	move.l -480(%a5),%a6
	btst #0,7(%a6)
	jeq .L5614
	move.w 8(%a6),%d0
	move.w 10(%a6),%d1
.L5613:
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
.L5611:
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
.L5886:
	move.b -452(%a5),904(%a6)
.L5891:
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5966:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5582:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5617
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-236(%a5)
	clr.l -232(%a5)
	move.l -236(%a5),%d0
	or.l -232(%a5),%d0
	jeq .L5617
.L5610:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5615
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5615
	clr.w 2252(%a2)
	jra .L5615
.L5617:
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
	jeq .L5658
.L5618:
	cmp.b #-1,%d6
	jeq .L5939
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	clr.l %d3
	move.b %d6,%d3
	move.l %d3,-460(%a5)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
.L5640:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5646
.L5686:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5881
.L5646:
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
	jra .L5878
.L5933:
	cmp.b -452(%a5),%d4
	jeq .L5601
	move.w %d4,%d5
	and.w #255,%d5
	cmp.b #7,%d4
	jhi .L5602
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
	jne .L5603
	cmp.w %a0,%d1
	jne .L5603
	move.l -480(%a5),%a6
	move.b 71(%a6),-469(%a5)
.L5608:
	move.l -480(%a5),%a6
	move.b -469(%a5),71(%a6)
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5609
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-300(%a5)
	clr.l -296(%a5)
	move.l -300(%a5),%d1
	or.l -296(%a5),%d1
	jne .L5610
.L5609:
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
	jne .L5618
.L5658:
	bfextu %d0{#16:#8},%d5
	cmp.b #-1,%d6
	jne .L5877
.L5865:
	cmp.b #-1,%d5
	jeq .L5940
	move.b %d5,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	jra .L5630
.L5671:
	move.b -430(%a5),-435(%a5)
	move.b %d3,%d0
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d3
	jra .L5425
.L5670:
	move.b -429(%a5),%d4
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	clr.b %d0
	jra .L5425
.L5939:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5941
	move.l -452(%a5),%a6
	move.b 1(%a6),%d6
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	tst.b %d6
	jne .L5866
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	clr.b %d6
	clr.l -460(%a5)
.L5943:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5686
	jra .L5646
.L5591:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5589
.L5593:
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
	jeq .L5942
	move.l -464(%a5),%a6
	move.l -472(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	jra .L5891
.L5584:
	move.w %d4,%d1
	and.w #255,%d1
	move.w %d4,%d0
	and.w #248,%d0
	jne .L5586
	and.l #65535,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.w 76(%a2,%d0.l),-424(%a5)
	move.w 78(%a2,%d0.l),-440(%a5)
	jra .L5585
.L5426:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	jra .L5879
.L5594:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5615
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-276(%a5)
	clr.l -272(%a5)
	move.l -276(%a5),%d0
	or.l -272(%a5),%d0
	jeq .L5615
	jra .L5610
.L5942:
	cmp.b #2,%d1
	jeq .L5587
	cmp.w %a1,%d5
	jls .L5587
	move.l -464(%a5),%a6
	move.l -484(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5957:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5937:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5615
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-284(%a5)
	clr.l -280(%a5)
	move.l -284(%a5),%d1
	or.l -280(%a5),%d1
	jeq .L5615
	jra .L5610
.L5866:
	and.l #255,%d6
	clr.l %d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
.L5637:
	move.l %d3,-460(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5638
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5641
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
	jne .L5641
.L5638:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5637
	clr.l %d3
.L5642:
.L5643:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5644
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5642
	clr.b %d6
	clr.l -460(%a5)
	jra .L5943
.L5641:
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
	jne .L5686
	jra .L5646
.L5644:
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
	jne .L5686
	jra .L5646
.L5934:
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5631
	cmp.b #1,%d6
	jeq .L5628
	cmp.b #-1,%d6
	jne .L5877
	cmp.b #-1,%d5
	jeq .L5634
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
	jeq .L5634
	move.b %d5,%d6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5878
.L5451:
	lsl.l #2,%d1
	lea (%a4,%d1.l),%a1
	move.l -460(%a5),%d0
.L5503:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5553
	tst.b -1(%a1)
	jeq .L5554
.L5553:
	subq.l #4,%a1
	cmp.l %a4,%a1
	jeq .L5677
	subq.l #1,%d0
	jra .L5503
.L5554:
	move.l %d0,-460(%a5)
	cmp.b %d2,%d0
	jcc .L5893
	move.b %d0,%d2
.L5555:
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
	jeq .L5391
	move.l %a1,%d6
	bfextu %d6{#16:#8},%d4
	cmp.l %d4,%d1
	jhi .L5391
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jne .L5391
.L5960:
	clr.w 2252(%a2)
	jra .L5893
.L5677:
	move.b -469(%a5),%d2
	clr.l %d1
	jra .L5555
.L5452:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.b %d2
	jne .L5549
	clr.w 2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jeq .L5876
	tst.w 2238(%a2)
	jne .L5552
	move.w #16384,2238(%a2)
.L5552:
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
.L5550:
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5944:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5549:
	move.w #16384,2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jne .L5552
	move.w #16384,%d0
.L5876:
	move.l #2238,%d1
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5944
.L5455:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	tst.w 2252(%a2)
	jne .L5880
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
.L5885:
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
.L5945:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5456:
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
	jra .L5945
.L5453:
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
	jeq .L5946
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5546
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-400(%a5)
.L5547:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5548
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-398(%a5)
	move.w -406(%a5),%d1
.L5500:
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
.L5947:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5454:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b 2251(%a2),%d1
	jeq .L5880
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
	jra .L5885
.L5546:
	lsl.w #4,%d2
	move.w %d2,-400(%a5)
	jra .L5547
.L5946:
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
	jra .L5947
.L5459:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d3
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
.L5538:
	cmp.l -448(%a5),%d2
	jeq .L5539
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5539
	move.l -472(%a5),%a6
	cmp.b 10(%a6),%d3
	jeq .L5948
.L5539:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5538
	cmp.b 106(%a4),%d3
	jne .L5880
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L5945
.L5628:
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
	jne .L5630
.L5634:
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d4,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5881
.L5548:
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
	jra .L5947
.L5457:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5949
.L5542:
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
	jne .L5357
	jra .L5868
.L5458:
	cmp.l -468(%a5),%d6
	jcc .L5386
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
	jra .L5888
.L5949:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5542
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5951:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5461:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5950
.L5492:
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
.L5968:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5462:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.w %d0
	jne .L5491
	moveq #1,%d0
.L5491:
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
	jne .L5357
	jra .L5868
.L5460:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l %a2,%d1
	add.l #1776,%d1
	lea (896,%a2),%a0
.L5536:
	tst.l (%a0)
	jeq .L5537
	cmp.b 10(%a0),%d2
	jeq .L5880
.L5537:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5536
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
.L5959:
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5950:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5492
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5951
.L5948:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5539
.L5463:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5534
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
	jne .L5357
	jra .L5868
.L5464:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5386
	cmp.l -468(%a5),%d0
	jcc .L5386
	move.b (%a6,%d6.l),%d1
	move.b (%a6,%d0.l),%d2
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5533
	move.b %d2,1680(%a2,%d0.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5449:
	clr.b 107(%a4)
	move.l %a2,%d0
	add.l #1776,%d0
	lea (896,%a2),%a0
.L5504:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5504
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5556:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -476(%a5),%a0
	jne .L5556
	move.w 2238(%a2),2240(%a2)
	move.b #1,2244(%a2)
	clr.w 2252(%a2)
	pea 1792.w
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	jra .L5885
.L5471:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5386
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
	jhi .L5528
	and.l #255,%d2
	move.l %d0,1776(%a2,%d2.l*4)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5467:
	addq.w #8,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5888
.L5468:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d2
	clr.l %d3
	move.b %d2,%d3
	move.l -480(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-456(%a5)
	cmp.l -468(%a5),%a0
	jcc .L5386
	move.b (%a6,%a0.l),%d4
	clr.l %d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -454(%a5),%d0
	move.l -404(%a5),%a0
	move.w %d0,(%a0)
	tst.b %d2
	jlt .L5529
	lea 2032(%a2,%d3.l),%a1
	move.l %a1,-460(%a5)
	move.b (%a1),%d5
	cmp.b #11,-452(%a5)
	jeq .L5952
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
	jls .L5564
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5565
	moveq #1,%d0
.L5565:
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
	jeq .L5567
	cmp.b -452(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-469(%a5)
.L5567:
	move.l %d2,2216(%a2)
	move.l %d3,2220(%a2)
	add.b -469(%a5),%d0
.L5563:
	move.b %d0,%d1
	addq.b #1,%d1
	move.l -460(%a5),%a0
	move.b %d1,(%a0)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -456(%a5),%d0
	cmp.l -468(%a5),%d0
	jcc .L5515
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5515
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
	jra .L5953
.L5469:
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
	jne .L5954
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5470:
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
	jne .L5485
	move.w %d4,%d3
.L5485:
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
	jra .L5953
.L5954:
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
	jra .L5953
.L5564:
	tst.b %d4
	jne .L5568
	moveq #1,%d4
.L5568:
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
	jra .L5563
.L5952:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5563
	move.b %d5,%d0
	jra .L5563
.L5465:
	cmp.l -468(%a5),%d6
	jcc .L5386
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
	jra .L5953
.L5466:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d1
	jhi .L5532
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
	jne .L5357
	jra .L5868
.L5475:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5386
	cmp.l -468(%a5),%d0
	jcc .L5386
	move.b (%a6,%d6.l),%d2
	move.b (%a6,%d0.l),%d1
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d2
	jhi .L5512
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5955
	move.b %d1,44(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5473:
	cmp.l -468(%a5),%d6
	jcc .L5386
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
	jne .L5880
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5880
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
	jra .L5885
.L5474:
	move.l -480(%a5),%d1
	addq.l #2,%d1
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d6
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%d1
	jcc .L5386
	move.b (%a6,%d1.l),%d5
	cmp.l -468(%a5),%d0
	jcc .L5386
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
	jcc .L5515
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5515
	move.b (%a6,%d0.l),%d1
	move.b (%a6,%a0.l),%d0
	cmp.b #7,%d6
	jhi .L5517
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
	jeq .L5956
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
	jeq .L5880
	move.l -464(%a5),%a6
	move.l %d3,900(%a6)
	move.b %d6,904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5957
.L5477:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d4
	clr.l %d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-424(%a5)
	jeq .L5507
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5958
.L5507:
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
	jra .L5959
.L5448:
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
	jeq .L5391
	bfextu %d1{#16:#8},%d4
	cmp.l -460(%a5),%d4
	jcs .L5391
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jeq .L5960
	jra .L5391
.L5940:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5878
.L5938:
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
	jra .L5611
.L5682:
	clr.w %d0
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
	jra .L5886
.L5614:
	btst #0,%d0
	jeq .L5682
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
	jra .L5611
.L5603:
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
	jlt .L5961
.L5605:
	tst.l %d1
	jlt .L5962
	move.l %d1,%a0
.L5606:
	cmp.l %d0,%a0
	jls .L5607
	bfextu %d1{#0:#1},%d1
	move.b %d1,-469(%a5)
	jra .L5608
.L5961:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5605
.L5962:
	sub.l %d5,%a0
	jra .L5606
.L5607:
	tst.l %a6
	jlt .L5608
	move.b #3,-469(%a5)
	jra .L5608
.L5601:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5609
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-252(%a5)
	clr.l -248(%a5)
	move.l -252(%a5),%d0
	or.l -248(%a5),%d0
	jne .L5610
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
	jne .L5618
	jra .L5658
.L5472:
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5963
	tst.b %d0
	jeq .L5880
	and.l #255,%d0
	lea 1744(%a2,%d0.l),%a0
	move.l %a0,-472(%a5)
	lea (1744,%a2),%a0
	clr.l %d1
.L5524:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5964
	addq.l #1,%a0
	cmp.l -472(%a5),%a0
	jne .L5524
	move.b 107(%a4),%d2
	jra .L5879
.L5958:
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5507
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
	jne .L5357
	jra .L5868
.L5476:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5386
	move.b (%a6,%d6.l),%d2
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%a0
	jcc .L5386
	move.b (%a6,%a0.l),%d3
	cmp.b #2,-452(%a5)
	jeq .L5965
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
	jeq .L5511
.L5510:
	cmp.b #7,%d2
	jhi .L5557
	clr.l %d4
	move.b %d2,%d4
	move.l %d4,%d0
	lsl.l #3,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	cmp.b #-1,86(%a2,%d0.l)
	jeq .L5511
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
	jeq .L5880
	move.l -464(%a5),%a6
	move.l -172(%a5),900(%a6)
	move.b %d2,904(%a6)
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5966
.L5956:
	move.l %d3,46(%a0)
	move.l -456(%a5),50(%a0)
	clr.w 54(%a0)
	move.w %d1,56(%a0)
	move.w #2,58(%a0)
	move.b 107(%a4),%d2
	jra .L5879
.L5955:
	move.b %d1,71(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5964:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5967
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
	jra .L5968
.L5511:
	tst.b 2342(%a2)
	jne .L5880
	move.b #3,2342(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5357
	jra .L5868
.L5965:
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
	jra .L5510
.L5557:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_50
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5517:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_52
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5967:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_54
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L5512:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_51
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5602:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_47
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5626:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5534:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_59
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5529:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5915:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_40
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5344:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5583:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_48
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5528:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_55
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5580:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_41
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5586:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_49
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5386:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5533:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_58
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5963:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_53
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5532:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_57
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5390:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_43
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5941:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5515:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5649:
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
.L5970:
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
	jeq .L6003
	move.b (%a5),2245(%a2)
	move.l %d3,2216(%a2)
	move.l %d4,2220(%a2)
	moveq #2,%d0
	cmp.l %d2,%d0
	jcc .L5972
	move.b 2(%a5),%d0
	jne .L6004
	moveq #6,%d1
	cmp.l %d2,%d1
	jcc .L6005
	move.b 6(%a5),%d4
	jne .L5989
	moveq #13,%d0
	cmp.l %d2,%d0
	jcc .L5978
.L5988:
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
.L6008:
	move.b 6(%a5),%d4
	jeq .L5988
.L5989:
	and.l #255,%d4
	lea (608,%a2),%a3
	clr.l %d3
	lea (34,%sp),%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object,%a4
.L5986:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d3,%d0
	jeq .L6006
	addq.l #1,%d3
	move.b 55(%sp),1072(%a3)
	move.b 56(%sp),%d1
	and.b #1,%d1
	move.b %d1,(%a3)
	addq.l #1,%a3
	cmp.l %d4,%d3
	jne .L5986
	moveq #13,%d0
	cmp.l %d2,%d0
	jcs .L5988
	jra .L5978
.L6004:
	and.l #255,%d0
	subq.l #1,%d0
	moveq #63,%d1
	cmp.l %d0,%d1
	jcs .L6007
.L5977:
	moveq #19,%d1
	cmp.l %d2,%d1
	jcc .L5978
	clr.l %d1
	move.b 18(%a5),%d1
	lsl.l #8,%d1
	or.b 19(%a5),%d1
	move.l %d1,%a0
	cmp.l %d2,%d1
	jhi .L5983
	lea (1776,%a2),%a1
	and.l #65535,%d0
	lsl.l #2,%d0
	lea 1780(%a2,%d0.l),%a3
.L5982:
	move.l %d2,%d0
	sub.l %a0,%d0
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L5983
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
	jeq .L6008
.L5981:
	clr.l %d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	move.l %a1,%a0
	sub.l %a2,%a0
	lea -1776(%a0,%d0.l),%a0
	cmp.l %d2,%a0
	jls .L5982
.L5983:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6007:
	moveq #63,%d0
	jra .L5977
.L6006:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5978:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6005:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5972:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6003:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6010:
	move.l 830(%a2),%d0
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d1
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
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4load, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #8248,-(%sp)
.L6013:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419
	move.l 8(%a5),%a2
	move.l 534(%a2),%a3
	move.w #24,%a2
	move.l 8(%a5),%a4
	add.l 530(%a4),%a2
	move.l %a2,-(%sp)
	pea 6(%a3)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,366(%a3)
	clr.l -(%sp)
	moveq #24,%d0
	add.l 530(%a4),%d0
	move.l %d0,-(%sp)
	move.l 534(%a4),%d1
	addq.l #6,%d1
	move.l %d1,-(%sp)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L6063
.L6014:
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L6015
	clr.l %d0
	move.b -25(%a5),%d0
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51(%d0.l*8),%a0
	move.l (%a0),%a3
	move.l 4(%a0),%a2
	move.l 8(%a5),%a4
	moveq #-1,%d2
	move.l %d2,818(%a4)
	clr.l 814(%a4)
	move.w #2,%a1
	moveq #12,%d1
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_5,%a0
	clr.l %d0
.L6016:
	tst.l %d1
	jne .L6064
.L6019:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L6022
	move.w #1,%a1
	move.l %a2,%d1
	move.l %a3,%a0
	jeq .L6019
	jra .L6064
.L6015:
	move.l -24(%a5),%a3
	tst.l %a3
	jeq .L6065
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
	jne .L6066
.L6024:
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
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L6022:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#7172
	unlk %a5
	rts
.L6063:
	clr.l -(%sp)
	pea 2.w
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L6014
.L6064:
	add.l %a0,%d1
.L6020:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6021
	move.l 8(%a5),%a4
	move.b -1(%a0),734(%a4,%d0.l)
	move.l 814(%a4),%d0
	addq.l #1,%d0
	move.l %d0,814(%a4)
.L6021:
	cmp.l %d1,%a0
	jne .L6020
	jra .L6019
.L6065:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	moveq #12,%d1
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_5,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L6032:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6033
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6033:
	cmp.l %d1,%a0
	jne .L6032
.L6034:
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L6022
	move.w #1,%a1
	add.l %a0,%d1
	jra .L6032
.L6066:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L6024
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L6025
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a4
	cmp.b 3(%a4),%d1
	jcc .L6024
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L6027
	move.l -46(%a5),%a4
	cmp.b 5(%a4),%d0
	jcs .L6029
	cmp.b #-1,%d0
	jne .L6024
.L6029:
	move.b 2251(%a2),%d1
	move.w %d1,%a3
	cmp.b #-1,%d0
	jeq .L6030
	move.l #512,%d2
	or.b %d0,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6030:
	move.w %a3,%d0
	cmp.b #-1,%d0
	jeq .L6031
	move.l #256,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6031:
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
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_8,%a0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_8+7,%d1
	clr.l %d0
.L6036:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6037
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6037:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6036
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#7172
	unlk %a5
	rts
.L6027:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_29
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6025:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4load, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6068:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	move.w .L6071(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L6071:
	.word .L6079-.L6071
	.word .L6078-.L6071
	.word .L6077-.L6071
	.word .L6076-.L6071
	.word .L6075-.L6071
	.word .L6074-.L6071
	.word .L6073-.L6071
	.word .L6072-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
	.word .L6067-.L6071
.L6078:
	btst #0,185(%a2)
	jeq .L6090
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6070:
.L6067:
	move.l (%sp)+,%a2
	rts
.L6072:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
.L6079:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin
.L6077:
	btst #0,185(%a2)
	jeq .L6091
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save
.L6076:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4load
.L6075:
	move.b 837(%a2),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow
	addq.l #8,%sp
	moveq #2,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
.L6074:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
.L6073:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
.L6090:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6067
.L6091:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass:
	link.w %a5,#-216
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.w 14(%a5),-182(%a5)
.L6093:
	moveq #3,%d0
	cmp.l 2328(%a4),%d0
	jcc .L6094
	move.l 2324(%a4),%a0
	move.b 3(%a0),%d0
	jeq .L6095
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
.L6097:
	move.w -182(%a5),%d2
	add.w %d2,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L6100
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -172(%a5),%d1
	jls .L6123
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L6100
	move.b #2,59(%a6)
.L6100:
	cmp.w #2,(%a6)
	jeq .L6127
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6198
.L6127:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jeq .L6199
.L6191:
.L6098:
	addq.l #1,-190(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -190(%a5),%d0
	jne .L6097
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6198:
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
	jne .L6200
	move.l #3840,-162(%a5)
	move.l #15360,%d2
.L6129:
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
	jle .L6130
	moveq #26,%d0
.L6130:
	muls.l %d2,%d0
	mulu.l #1374389535,%d1:%d0
	lsr.l #8,%d1
	muls.l -180(%a5),%d1
	move.l %d1,-210(%a5)
	move.w -38(%a5),%d0
	jeq .L6160
	move.w -32(%a5),%d1
	move.l -36(%a5),%d2
	add.l %d2,-210(%a5)
	move.w -46(%a5),%a1
	move.w -44(%a5),%d6
	move.w -42(%a5),-202(%a5)
	move.w -40(%a5),-200(%a5)
.L6135:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jhi .L6201
.L6158:
	sub.l %d2,-210(%a5)
	add.w -202(%a5),%a1
	move.w %a1,-14(%a5)
	add.w -200(%a5),%d6
	move.w %d6,-12(%a5)
	clr.w -38(%a5)
.L6160:
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	clr.l %d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6151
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
	jeq .L6134
	move.w -14(%a5),%d5
	move.w -12(%a5),%d7
	move.l %a2,-198(%a5)
	move.l %a6,-166(%a5)
.L6136:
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
	jne .L6164
	cmp.w %d7,%d6
	jne .L6164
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
.L6144:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L6144
	move.w %d3,-202(%a5)
	move.w %d4,-200(%a5)
	tst.l %d0
	jne .L6202
	clr.w -38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w %d3,-42(%a5)
	move.w %d4,-40(%a5)
.L6149:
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
	jhi .L6151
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
	jne .L6136
	move.l -166(%a5),%a6
.L6134:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6154
	move.b %d0,-3(%a5)
.L6154:
	move.w #2,-74(%a5)
.L6159:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6214:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jne .L6191
.L6199:
	move.l -170(%a5),%a4
.L6095:
	move.b 2250(%a4),%d5
	jeq .L6101
	and.l #255,%d5
	lea (682,%a4),%a2
	clr.l %d3
	lea f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,%a3
	move.w -182(%a5),%d6
.L6102:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6203
	move.w %d6,%d1
.L6103:
	move.w (%a2),%d0
	jeq .L6119
.L6205:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L6120
	move.w %d0,%a0
.L6120:
	move.w %d0,%d2
	sub.w %a0,%d2
	move.w %d2,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6204
.L6121:
	tst.w %d2
	jeq .L6119
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6205
.L6119:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L6102
.L6101:
	move.l %a4,-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	clr.l %d2
	move.w -182(%a5),%d2
	lea (900,%a4),%a0
	move.l %a4,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L6104:
	cmp.b #1,5(%a0)
	jeq .L6206
.L6105:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6104
.L6208:
	move.w 2238(%a4),%d1
	move.w 2240(%a4),%a0
	cmp.w %a0,%d1
	jeq .L6114
	clr.l %d0
	move.w 2242(%a4),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6207
	cmp.w %a0,%d1
	jcc .L6109
.L6210:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6192
.L6111:
	move.w %a0,2238(%a4)
.L6114:
	btst #0,2244(%a4)
	jeq .L6115
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6116:
.L6123:
	add.w -182(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L6100
	cmp.w 56(%a6),%d1
	jcs .L6100
	move.b #2,59(%a6)
	jra .L6100
.L6204:
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6121
.L6206:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L6106
	clr.l %d0
	move.l %d0,(%a0)
.L6209:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6104
	jra .L6208
.L6106:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6209
.L6115:
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6200:
	clr.l %d2
	move.w %d0,%d2
	bfextu %d0{#16:#14},%d0
	move.l %d0,-162(%a5)
	jra .L6129
.L6109:
	cmp.w %d1,%d0
	jcc .L6111
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L6111
.L6192:
	move.w %d1,%a0
	move.w %a0,2238(%a4)
	jra .L6114
.L6207:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L6109
	jra .L6210
.L6164:
	tst.l %d3
	jlt .L6139
	tst.l %d4
	jlt .L6211
	cmp.l %d3,%d4
	jls .L6193
.L6141:
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
.L6216:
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
	jra .L6144
.L6211:
	move.l %a2,%d0
	sub.l -214(%a5),%d0
	cmp.l %d3,%d0
	jhi .L6141
.L6193:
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
	jra .L6144
.L6202:
	clr.l %d2
.L6148:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d2
	cmp.l %a0,%d1
	jcs .L6146
	add.l %d0,%d2
	sub.l %a0,%d1
.L6146:
	lsr.l #2,%d0
	jne .L6148
.L6147:
	move.w %d2,%d0
	move.w %d2,-38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w -202(%a5),-42(%a5)
	move.w -200(%a5),-40(%a5)
	tst.w %d2
	jeq .L6149
	move.l %a6,%a0
	move.l %a2,%d1
	move.l -198(%a5),%a2
	move.l -166(%a5),%a6
	cmp.b #1,-191(%a5)
	jls .L6212
	tst.l %d3
	jlt .L6213
.L6156:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
.L6218:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jls .L6158
.L6201:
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
	jra .L6214
.L6139:
	move.l %a6,%d0
	sub.l %a4,%d0
	tst.l %d4
	jlt .L6215
	cmp.l %d4,%d0
	jcs .L6141
.L6163:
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
	jra .L6144
.L6215:
	move.l %a2,%d1
	sub.l -214(%a5),%d1
	cmp.l %d0,%d1
	jls .L6163
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
	jra .L6216
.L6212:
	tst.l %d4
	jlt .L6217
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
.L6219:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
	jra .L6218
.L6213:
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
	jra .L6218
.L6217:
	move.l %d1,%d4
	sub.l -214(%a5),%d4
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
	jra .L6219
.L6151:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6203:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_19
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6094:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, @function
f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6221:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6223
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6224
	subq.w #2,%d0
	and.l #65535,%d0
	move.w .L6227(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6227:
	.word .L6231-.L6227
	.word .L6230-.L6227
	.word .L6229-.L6227
	.word .L6228-.L6227
	.word .L6226-.L6227
.L6226:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut,%d3
.L6257:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6434
.L6258:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6257
.L6223:
	clr.b %d0
.L6331:
.L6220:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6224:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6435
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6240:
	tst.l (%a2)
	jne .L6436
.L6241:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6240
	cmp.w #-1,-66(%a5)
	jeq .L6437
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6438
.L6274:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6277
.L6278:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6223
.L6276:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6223
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6223
.L6273:
	move.l %a3,%a2
	clr.l %d4
.L6279:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6280
	cmp.b #1,12(%a2)
	jeq .L6439
.L6280:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6279
	cmp.b #7,%d2
	jhi .L6440
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d0.l*2)
	tst.b -52(%a5)
	jne .L6283
	st -60(%a5)
.L6283:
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
.L6284:
	tst.l (%a3)
	jeq .L6441
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6284
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6223
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6220
.L6436:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6241
	clr.b %d0
	jra .L6220
.L6228:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6237
	tst.b %d0
	jeq .L6442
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
.L6248:
	move.l 4(%a2),%a1
	tst.l %a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	clr.l %d0
.L6249:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6443
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6249
.L6253:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6248
	clr.b %d2
.L6251:
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6254:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6255
	tst.b %d2
	jne .L6292
.L6293:
	btst #0,10(%a3)
	jne .L6339
	cmp.l -68(%a5),%a2
	jeq .L6299
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6255
	addq.l #1,%a2
	jra .L6293
.L6229:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6223
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6444
	cmp.b %d3,%d0
	jls .L6223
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
	jne .L6445
.L6288:
	moveq #7,%d5
	cmp.l %d4,%d5
	jcs .L6289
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
	jne .L6291
	clr.l %d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6291:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6450:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6230:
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
	jra .L6240
.L6231:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6232:
	tst.l (%a2)
	jne .L6446
.L6238:
	lea (110,%a2),%a2
	cmp.l %a2,%d3
	jne .L6232
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	clr.l %d3
.L6268:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6267
	cmp.b #1,12(%a3)
	jeq .L6447
.L6267:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6268
	cmp.b #7,%d2
	jhi .L6448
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
	jhi .L6449
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6328:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6329
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L6330:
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
	jeq .L6223
.L6427:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6450
.L6446:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6238
	clr.b %d0
	jra .L6220
.L6434:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6258
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6259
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
.L6261:
	move.l (%a2),%a3
	tst.l %a3
	jne .L6451
.L6264:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6261
.L6259:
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
.L6301:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6305
	cmp.w #-20537,%d3
	jhi .L6305
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6307:
	cmp.w #2,(%a0)
	jeq .L6308
	cmp.w #5,%d4
	jls .L6308
	moveq #5,%d4
.L6308:
	cmp.b #2,59(%a0)
	jeq .L6310
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6310
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6310
	move.w %d1,%d4
.L6310:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6307
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6237
	tst.b %d1
	jne .L6452
	move.w #800,%a1
.L6320:
	lea (%a2,%a1.l),%a0
.L6315:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6316
	cmp.b #1,9(%a0)
	jeq .L6453
.L6316:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6315
.L6319:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6321
	move.w 2242(%a4),%d1
	jeq .L6321
	cmp.w %a1,%d0
	jls .L6322
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6323:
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
	jls .L6321
	move.w %a0,%d4
.L6321:
	tst.w %d4
	jne .L6327
	moveq #1,%d4
.L6327:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6301
.L6305:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6291
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6291
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6291
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6450
.L6447:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6267
.L6449:
	lsl.w #4,%d4
	jra .L6328
.L6294:
	cmp.l (%a0),%d1
	jne .L6297
	move.w %a1,%d5
	tst.b %d5
	jne .L6454
.L6297:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6294
	cmp.l -68(%a5),%a2
	jeq .L6299
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6255
.L6300:
	move.l %a2,%d4
	move.l %d0,%a2
.L6292:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	clr.l %d0
	jra .L6294
.L6454:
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
	jeq .L6339
	move.l %a0,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6339
	cmp.l -68(%a5),%a2
	jeq .L6299
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6300
.L6255:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6438:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6274
.L6275:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6223
	cmp.w #-1,-44(%a5)
	jne .L6455
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	clr.l %d4
	jra .L6279
.L6277:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6278
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6223
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6276
.L6442:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6220
.L6439:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6280
.L6451:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6264
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6456
	jcc .L6264
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6457:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6261
	jra .L6259
.L6453:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6317
	moveq #50,%d1
.L6317:
	cmp.w %d4,%d1
	jcc .L6318
	move.w %d1,%d4
.L6318:
	cmp.w #1680,%a1
	jeq .L6319
	lea (%a2,%a1.l),%a0
	jra .L6315
.L6452:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6313:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6314
	move.w %a1,%d4
.L6314:
	cmp.l %a0,%d1
	jne .L6313
	move.w #800,%a1
	jra .L6320
.L6445:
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
	jra .L6288
.L6443:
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
	jeq .L6251
	move.l %a0,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6253
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6254
.L6299:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6223
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6450
.L6339:
	move.l %d4,%d0
	move.l %a2,%d4
.L6295:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6254
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6450
.L6437:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6223
	move.l %a3,%a2
	clr.l %d4
	jra .L6279
.L6329:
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
	jne .L6427
	jra .L6223
.L6435:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6240
.L6441:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6223
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6450
.L6322:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6323
.L6456:
	cmp.b -64(%a5),%d0
	jcc .L6264
	move.b %d0,-64(%a5)
	jra .L6457
.L6455:
	move.w -44(%a5),-66(%a5)
	jra .L6276
.L6440:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6444:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6289:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_27
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6237:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6448:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, .-f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play9next_line, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6459:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6460
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6465
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6465:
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
.L6462:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6460:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play9next_line, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6467:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5order
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d6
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
	jeq .L6468
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6468:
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
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5press, @function
f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6473:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6681
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6682
.L6479:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6491
	cmp.b #2,%d1
	jne .L6683
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6684
	tst.b %d0
	jeq .L6513
	cmp.b #1,%d0
	jne .L6685
	cmp.b #68,%d1
	jhi .L6517
	cmp.b #66,%d1
	jhi .L6500
	cmp.b #55,%d1
	jeq .L6519
	cmp.b #64,%d1
	jne .L6472
.L6500:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6605
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row
.L6682:
	tst.b %d0
	jne .L6481
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6490
	tst.b %d1
	jeq .L6479
.L6481:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6472:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6681:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6472
	cmp.b #2,%d0
	jne .L6686
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6687
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6472
.L6483:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6488
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6472
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6683:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	moveq #24,%d1
	lsr.l %d1,%d0
	jne .L6495
	cmp.w #179,-38(%a5)
	jgt .L6495
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6500
	cmp.b #7,%d0
	jeq .L6501
	tst.b %d0
	jne .L6651
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6472
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6472
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6490
	tst.b %d0
	jne .L6577
	btst #0,184(%a2)
	jne .L6688
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6689
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6690
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6590:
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
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6705:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6686:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6472
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),%a0
	bfextu %d0{#8:#8},%d1
	add.l %a0,%d1
	move.l %d1,-34(%a5)
	move.l %a0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6597
	moveq #39,%d0
	cmp.l -34(%a5),%d0
	jcs .L6486
	move.w -32(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
	add.b #76,%d0
	jra .L6483
.L6491:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6651
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6509
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6509
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6594
	cmp.w #-1,%d0
	jeq .L6594
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6509:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6478:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6651:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6654
.L6598:
	moveq #7,%d0
.L6511:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6693:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6495:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6504
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6505
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6506
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6691
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6692
	tst.b %d0
	jeq .L6540
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6594
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6490
	tst.b %d0
	jeq .L6472
.L6594:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play9next_line
.L6692:
	tst.b %d0
	jne .L6598
.L6654:
	move.l -42(%a5),%a2
.L6671:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6693
.L6685:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6472
	and.l #255,%d1
	move.w .L6521(%pc,%d1.l*2),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6521:
	.word .L6519-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6520-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6520-.L6521
	.word .L6520-.L6521
	.word .L6522-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6472-.L6521
	.word .L6520-.L6521
.L6505:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6552
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6490
	tst.b %d0
	jne .L6552
	btst #0,184(%a2)
	jne .L6594
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	clr.l %d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6490
	cmp.l %d0,%d1
	jls .L6472
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6501:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5begin
.L6517:
	cmp.b #95,%d1
	jne .L6472
.L6518:
.L6520:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6671
.L6676:
	moveq #7,%d0
	jra .L6511
.L6519:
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
	jra f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow
.L6522:
	cmp.b #7,%d0
	jeq .L6472
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6676
	jra .L6671
.L6687:
	clr.b %d0
	jra .L6483
.L6513:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6472
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6523
	and.l #255,%d0
	move.w .L6525(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6525:
	.word .L6531-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6530-.L6525
	.word .L6523-.L6525
	.word .L6594-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6594-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6528-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6527-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6526-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6523-.L6525
	.word .L6524-.L6525
.L6523:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6472
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6490
	tst.b %d0
	jne .L6541
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play11choose_verb
.L6524:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
.L6526:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4load
.L6527:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4save
.L6528:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6694
.L6533:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6539
	btst #0,500(%a2)
	jeq .L6540
.L6539:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6529:
.L6536:
.L6694:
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
	jeq .L6533
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6540:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6530:
	move.l -42(%a5),%a2
	move.b 837(%a2),%d2
	and.b #1,%d2
	move.b %d2,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCsk8YahAgfmt8_9ami_sound7machine5allow
	addq.l #8,%sp
	tst.b %d2
	jeq .L6599
	lea g_anon_e2b376a0dd0bebb4741d126754fdca0c_17_llvm_10585295122071666629,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
.L6537:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6538
	move.l -42(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6538:
	cmp.l %d1,%a0
	jne .L6537
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6531:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6684:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
.L6605:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row
.L6691:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6594
	tst.b 838(%a2)
	jne .L6594
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6490
	tst.b %d2
	jne .L6594
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6695
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play11choose_verb
.L6506:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6602
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6486
	move.w -26(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
.L6544:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6696
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6555
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6697
.L6562:
	cmp.w #3,%d1
	jgt .L6555
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6698
.L6563:
	cmp.w #3,%d1
	jgt .L6555
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6697:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6562
.L6698:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6563
.L6504:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6550
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6490
	tst.b %d0
	jne .L6550
	btst #0,184(%a2)
	jne .L6594
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6565
	moveq #16,%d0
.L6565:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6550:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6604
	clr.l %d0
.L6567:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6567
.L6566:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6699:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6552:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3end_llvm_10585295122071666629
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6472
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6699
.L6597:
	moveq #75,%d0
.L6485:
	jra .L6483
.L6696:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6556:
	cmp.b (%a0),%d0
	jeq .L6700
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6556
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6604:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6699
.L6555:
	cmp.b #-1,%d0
	jeq .L6472
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6667:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6706:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6602:
	st %d0
	jra .L6544
.L6577:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6472
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6472
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6701
.L6580:
	cmp.w #3,%d0
	jgt .L6472
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6702
.L6581:
	cmp.w #3,%d0
	jgt .L6472
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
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
.L6701:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6580
.L6702:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6581
.L6700:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6695:
	subq.l #2,%d0
	jne .L6472
	cmp.w #-1,-32(%a5)
	jeq .L6472
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6703
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6704
.L6571:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6704:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6572
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6571
.L6572:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6599:
	lea g_anon_e2b376a0dd0bebb4741d126754fdca0c_18_llvm_10585295122071666629,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
	jra .L6537
.L6688:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6472
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6583:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6584
.L6587:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6472
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6587
.L6584:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6587
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_22,%a0
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_22+19,%d1
	clr.l %d0
.L6591:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6592
	move.l -42(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6592:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6591
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6690:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6705
.L6541:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6667
.L6689:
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
	jra .L6706
.L6703:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6490:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6488:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6486:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5press, .-f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5press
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
	link.w %a5,#-3744
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L6708:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6709:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6709
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629,%a0
	clr.l %d1
.L6710:
	move.w %d1,-3706(%a5)
	move.w -3706(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6710
	moveq #4,%d0
	move.l %d0,-3652(%a5)
	move.l %a5,%d0
	add.l #-3652,%d0
	lea g_anon_27068e5e3ccab825435a32bb7616de13_6,%a1
	clr.l %d0
	move.l -3652(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d1
	move.l %d1,-3656(%a5)
	move.l %a5,%d0
	add.l #-3656,%d0
	move.l #131074,%d1
	move.l -3656(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d2
	moveq #4,%d3
	move.l %d3,-3660(%a5)
	move.l %a5,%d0
	add.l #-3660,%d0
	move.l -3660(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6711
.L6712:
	cmp.l #g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE,20(%a1)
	jhi .L6713
	cmp.l #g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE,24(%a1)
	jhi .L6711
.L6713:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6711
	move.l %d0,%a0
	jra .L6712
.L6711:
	move.l %d2,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3726(%a5)
	btst #1,15(%a1)
	jne .L6714
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6715
.L6716:
	tst.l %a1
	jne .L6719
	move.l %a0,%a1
.L6717:
.L6718:
	move.l (%a0),%a0
	tst.l %a0
	jeq .L6715
.L6719:
	move.l 4(%a0),%d3
	cmp.l 4(%a1),%d3
	jls .L6718
	move.l %a0,%a1
	jra .L6718
.L6715:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L6998
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3730(%a5)
	moveq #4,%d7
	move.l %d7,-3664(%a5)
	move.l %a5,%d0
	add.l #-3664,%d0
	move.l %d5,%d0
	move.l -3664(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,-3738(%a5)
	jeq .L6714
.L6721:
	and.w #65528,%d2
	tst.l -3730(%a5)
	jeq .L6722
	add.l #-12288,%d2
	move.l %d2,-3726(%a5)
.L6722:
	moveq #4,%d6
	move.l %d6,-3668(%a5)
	move.l %a5,%d0
	add.l #-3668,%d0
	move.l -3726(%a5),%d0
	moveq #2,%d1
	move.l -3668(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3734(%a5)
	tst.l -3730(%a5)
	jne .L6723
	moveq #4,%d5
	move.l %d5,-3672(%a5)
	move.l %a5,%d0
	add.l #-3672,%d0
	moveq #2,%d1
	swap %d1
	move.l -3672(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	and.w #65528,%d0
	cmp.l #12288,%d0
	jcs .L6999
	add.l #-12288,%d0
	move.l %d0,-3730(%a5)
	moveq #4,%d4
	move.l %d4,-3676(%a5)
	move.l %a5,%d0
	add.l #-3676,%d0
	move.l -3730(%a5),%d0
	clr.l %d1
	move.l -3676(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3738(%a5)
.L6723:
	moveq #4,%d0
	move.l %d0,-3680(%a5)
	move.l %a5,%d0
	add.l #-3680,%d0
	moveq #5,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time6SERVER,%a1
	move.l -3680(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0
	moveq #4,%d1
	move.l %d1,-3688(%a5)
	move.l %a5,%d0
	add.l #-3688,%d0
	moveq #-1,%d0
	move.l -3688(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT+15
	moveq #4,%d2
	move.l %d2,-3692(%a5)
	move.l %a5,%d0
	add.l #-3692,%d0
	sub.l %a1,%a1
	move.l -3692(%a5),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT+16
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT+24,g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT+20
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT+20,g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT+28
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT,g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST+14
	moveq #4,%d3
	move.l %d3,-3696(%a5)
	move.l %a5,%d0
	add.l #-3696,%d0
	lea g_anon_27068e5e3ccab825435a32bb7616de13_9,%a0
	clr.l %d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST,%a1
	clr.l %d1
	move.l -3696(%a5),%a3
	move.l (%a3),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6725
	move.w #9,g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST+28
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input7HANDLER,g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST+40
	moveq #4,%d7
	move.l %d7,-3684(%a5)
	move.l %a5,%d0
	add.l #-3684,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST,%a1
	move.l -3684(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6725:
	tst.l -3734(%a5)
	jeq .L6867
	move.l -3734(%a5),-3434(%a5)
	move.l -3726(%a5),-3430(%a5)
	move.l -3738(%a5),-3422(%a5)
	move.l -3730(%a5),-3418(%a5)
	clr.l -3414(%a5)
	move.l %a2,-3410(%a5)
	clr.l -3406(%a5)
	clr.w -3402(%a5)
	cmp.l #12287,-3726(%a5)
	jls .L6867
	move.l -3734(%a5),%d2
	add.l #6144,%d2
	move.l %d2,-3714(%a5)
	move.l #12288,-3426(%a5)
	pea 2.w
	move.l -3734(%a5),-(%sp)
	pea 4.w
	pea -3410(%a5)
	jsr f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jne .L6867
	cmp.l #1023,-3730(%a5)
	jls .L6867
	move.l #1024,-3414(%a5)
	tst.l -3738(%a5)
	jeq .L6867
	pea 1024.w
	move.l -3734(%a5),-(%sp)
	move.l -3738(%a5),-(%sp)
	jsr memcpy
	move.l -3738(%a5),%a0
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
	jne .L6867
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L6867
	cmp.b #63,9(%a0)
	jhi .L6867
	move.b 7(%a0),-3722(%a5)
	tst.l %a2
	jeq .L6729
	move.w #13,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d5
	move.l %d5,-3700(%a5)
	move.l %a5,%d0
	add.l #-3700,%d0
	move.l %a2,%a1
	move.l -3700(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d6
	move.l %d6,-3704(%a5)
	move.l %a5,%d0
	add.l #-3704,%d0
	move.l %a2,%a1
	move.l -3704(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L6729
	move.l 32(%a2),-3718(%a5)
.L6728:
	lea (-3165,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-3536,%a5),%a4
	move.l %a5,%d7
	add.l #-3552,%d7
.L6730:
	move.l -3738(%a5),%a0
	clr.l %d3
	move.b 9(%a0),%d3
	cmp.l %d3,%a6
	jcc .L6731
	move.l %a6,%d3
.L6731:
	tst.l %d3
	jne .L7000
	move.l %a6,%d2
.L6734:
	move.b %d2,(%a3)
	addq.l #1,%a3
	addq.l #1,%a6
	moveq #63,%d0
	cmp.l %a6,%d0
	jne .L6730
	move.w #2,-1822(%a5)
	move.b #1,-1750(%a5)
	move.b -3722(%a5),-1749(%a5)
	move.l -3718(%a5),-1748(%a5)
	move.b #2,-1744(%a5)
	move.l -3738(%a5),-1738(%a5)
	move.l #1024,-1734(%a5)
	move.l -3734(%a5),-1730(%a5)
	move.l -3714(%a5),-1726(%a5)
	move.b -3722(%a5),-1722(%a5)
	clr.b -1721(%a5)
	pea 252.w
	clr.l -(%sp)
	pea -1718(%a5)
	jsr memset
	pea 63.w
	clr.l -(%sp)
	pea -1461(%a5)
	jsr memset
	pea 63.w
	pea -3165(%a5)
	pea -1398(%a5)
	jsr memcpy
	clr.w -1828(%a5)
	clr.b -1720(%a5)
	clr.l -1466(%a5)
	move.b #1,-1462(%a5)
	lea (32,%sp),%sp
	clr.l (%sp)
	clr.l -(%sp)
	pea 3.w
	pea -3434(%a5)
	pea -1828(%a5)
	pea -3602(%a5)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4need,%a4
	jsr (%a4)
	move.l -3602(%a5),%d5
	lea (24,%sp),%sp
	jeq .L6867
	move.l -3598(%a5),-3734(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	pea -3434(%a5)
	pea -1828(%a5)
	pea -3610(%a5)
	jsr (%a4)
	move.l -3610(%a5),%a3
	lea (24,%sp),%sp
	tst.l %a3
	jeq .L6867
	move.l -3606(%a5),%d6
	move.l -3430(%a5),%d3
	move.l -3426(%a5),%d2
	move.l %d3,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6867
	move.l -3434(%a5),%a2
	move.l %d2,%d0
	add.l #14400,%d0
	tst.l %a2
	jeq .L6867
	move.l %a2,%d7
	add.l %d2,%d7
	move.l %d7,-3454(%a5)
	move.l #320,-3450(%a5)
	moveq #72,%d4
	move.l %d4,-3446(%a5)
	moveq #5,%d1
	move.l %d1,-3442(%a5)
	moveq #40,%d4
	move.l %d4,-3438(%a5)
	move.l %d3,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6867
	lea (%a2,%d0.l),%a6
	move.l %d2,%d4
	add.l #14984,%d4
	pea 584.w
	clr.l -(%sp)
	move.l %a6,-(%sp)
	jsr memset
	sub.l %d4,%d3
	lea (12,%sp),%sp
	moveq #79,%d0
	cmp.l %d3,%d0
	jcc .L6867
	add.l #15064,%d2
	move.l %d2,-3426(%a5)
	add.l %d4,%a2
	pea 80.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	lea g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer6SPRITE_0_llvm_229065295591234419,%a1
	move.l %a2,(%a1)
	lea (12,%sp),%sp
	cmp.l #199,%d6
	jls .L7001
	lea (132,%a3),%a0
	move.b 132(%a3),%d0
	move.b %d0,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_0_llvm_229065295591234419
	move.b 133(%a3),%d0
	move.b %d0,g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_1_llvm_229065295591234419
	move.l (%a1),%a1
	addq.l #4,%a1
	move.l %a3,%d2
	add.l #196,%d2
	move.l %a2,%d4
.L6737:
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
	move.l %a1,%d1
	addq.l #2,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	addq.l #4,%a1
	cmp.l %a0,%d2
	jne .L6737
	move.l %d4,%a2
	pea 72(%a2)
	move.l %d4,-(%sp)
	move.l %a5,%d3
	add.l #-3454,%d3
	move.l %d3,-(%sp)
	pea -3434(%a5)
	move.l %a5,%d4
	add.l #-3226,%d4
	move.l %d4,-(%sp)
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List3new
	lea (20,%sp),%sp
	cmp.b #2,-3209(%a5)
	jeq .L6867
	move.l %a5,%d2
	add.l #-3286,%d2
	pea 60.w
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	jsr memcpy
	pea 72(%a2)
	move.l %a2,-(%sp)
	move.l %d3,-(%sp)
	pea -3434(%a5)
	move.l %a5,%d3
	add.l #-3346,%d3
	move.l %d3,-(%sp)
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List3new
	lea (32,%sp),%sp
	cmp.b #2,-3329(%a5)
	jeq .L6867
	pea 60.w
	move.l %d3,-(%sp)
	pea -2910(%a5)
	jsr memcpy
	add.l #376,%d3
	pea 60.w
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	jsr memcpy
	pea 120.w
	move.l %d3,-(%sp)
	pea -2802(%a5)
	jsr memcpy
	moveq #1,%d3
	move.l %d3,-2842(%a5)
	move.l %d7,-2838(%a5)
	move.l #320,-2834(%a5)
	moveq #72,%d7
	move.l %d7,-2830(%a5)
	moveq #5,%d0
	move.l %d0,-2826(%a5)
	moveq #40,%d1
	move.l %d1,-2822(%a5)
	move.l %d5,-2850(%a5)
	move.l -3734(%a5),-2846(%a5)
	move.l %a3,-2814(%a5)
	move.l %d6,-2810(%a5)
	move.l #128,-2806(%a5)
	move.l %a6,-2818(%a5)
	lea (-2850,%a5),%a2
	lea (36,%sp),%sp
	pea 98.w
	clr.l -(%sp)
	pea 168(%a2)
	jsr memset
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	sub.l %a1,%a1
	jsr -222(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -270(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	move.l %a2,-(%sp)
	jsr f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen5clear
	addq.l #4,%a3
	move.l %a3,-3464(%a5)
	moveq #32,%d2
	move.l %d2,-3460(%a5)
	clr.l -3472(%a5)
	clr.l -3468(%a5)
	move.w #1,-3456(%a5)
	move.l %a5,%d2
	add.l #-3472,%d2
	move.l %d2,-(%sp)
	pea 1.w
	pea 48(%a2)
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours
	move.l %a3,-3464(%a5)
	moveq #32,%d3
	move.l %d3,-3460(%a5)
	clr.l -3472(%a5)
	clr.l -3468(%a5)
	move.w #1,-3456(%a5)
	move.l %d2,-(%sp)
	pea 1.w
	pea 108(%a2)
	jsr f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen6copperNtB4_4List7colours
	lea (36,%sp),%sp
	move.l %a2,(%sp)
	jsr f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen4dark
	move.l -2766(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCs8A2jCVAIxCX_10ami_screen14vertical_blank,g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0
	move.w -2850(%a5),%d5
	move.b -2585(%a5),%d2
	addq.l #4,%sp
	cmp.b #2,%d2
	jeq .L6867
	move.w -1828(%a5),%d3
	move.w -1826(%a5),%d6
	add.l #908,%d4
	pea 490.w
	pea -1824(%a5)
	move.l %d4,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	cmp.w #2,%d3
	jeq .L6867
	pea 490.w
	move.l %d4,-(%sp)
	pea -1330(%a5)
	jsr memcpy
	pea 263.w
	pea 2(%a2)
	pea -2582(%a5)
	jsr memcpy
	move.w %d3,-1334(%a5)
	move.w %d6,-1332(%a5)
	move.w %d5,-2584(%a5)
	move.b %d2,-2319(%a5)
	move.w #255,14676126
	moveq #4,%d3
	move.l %d3,-3038(%a5)
	lea (-3038,%a5),%a2
	move.l %a2,-3718(%a5)
	move.l -3038(%a5),%a0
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
	moveq #1,%d6
	move.l %d6,-756(%a5)
	clr.l -752(%a5)
	clr.l -748(%a5)
	clr.l -744(%a5)
	clr.l -740(%a5)
	clr.l -736(%a5)
	clr.l -732(%a5)
	clr.w -728(%a5)
	clr.l -726(%a5)
	clr.l -722(%a5)
	moveq #1,%d7
	move.l %d7,-718(%a5)
	clr.l -714(%a5)
	clr.l -710(%a5)
	clr.l -706(%a5)
	clr.l -702(%a5)
	clr.l -698(%a5)
	clr.l -694(%a5)
	clr.w -690(%a5)
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	moveq #1,%d0
	move.l %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28
	moveq #1,%d1
	move.l %d1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d2
	move.l %d2,-3102(%a5)
	move.l %a5,%d7
	add.l #-3102,%d7
	move.l -3102(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1
	move.l -1244(%a5),%a3
	move.l -1240(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d2
	cmp.l %d4,%d2
	jcc .L6738
	move.b 9(%a3),%d5
	move.l -3430(%a5),-3722(%a5)
	move.l -3426(%a5),-3734(%a5)
	tst.b %d5
	jne .L7002
	clr.l %d0
	sub.l %a6,%a6
.L6739:
	move.l -3434(%a5),%d3
	move.l -3734(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3426(%a5)
	tst.l %d3
	jeq .L6746
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	pea -3594(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	move.l -3722(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jhi .L7003
.L6746:
	clr.b %d2
.L6759:
	moveq #4,%d0
	move.l %d0,-3038(%a5)
	move.l -3718(%a5),%d3
	move.l -3038(%a5),%a0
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
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	moveq #1,%d6
	move.l %d6,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28
	moveq #1,%d0
	move.l %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3102(%a5)
	move.l -3102(%a5),%a0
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
	jeq .L6827
	lsl.l #2,%d2
	move.l g_switch_table_amiga_main(%d2.l),%a0
	add.l %a0,%d1
	clr.l %d0
.L6830:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6831
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6831:
	cmp.l %d1,%a0
	jne .L6830
.L6827:
	move.l -760(%a5),%d0
	lea g_anon_e2b376a0dd0bebb4741d126754fdca0c_55,%a0
.L6832:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L6833
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6833:
	cmp.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_55+6,%a0
	jne .L6832
	move.l -3726(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (f__RNvMNtCs2t2HQCwUxyO_8ami_game4lineNtB2_4Line6number.isra.0),%a3
	jsr (%a3)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_e2b376a0dd0bebb4741d126754fdca0c_56,%a0
.L6834:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6835
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6835:
	cmp.l #g_anon_e2b376a0dd0bebb4741d126754fdca0c_56+8,%a0
	jne .L6834
	move.l -3730(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.l -760(%a5),%d2
	addq.l #8,%sp
	moveq #80,%d0
	cmp.l %d2,%d0
	jcs .L7004
	pea -2584(%a5)
	jsr f__RNvMs_Cs8A2jCVAIxCX_10ami_screenNtB4_6Screen5clear
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCs8A2jCVAIxCX_10ami_screen4blit4wait,%a4
	jsr (%a4)
	move.l -2584(%a5),-3726(%a5)
	move.l -2580(%a5),%d6
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	clr.l -(%sp)
	move.l %d6,-(%sp)
	move.l -3726(%a5),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (24,%sp),%sp
	tst.l %d0
	jeq .L6882
	cmp.l #316,%d0
	jhi .L7005
	move.l %d0,%d3
	addq.l #3,%d3
.L6837:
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
	move.l -2556(%a5),%d3
	move.l -2560(%a5),%d4
	move.l %d3,%d5
	muls.l %d4,%d5
	move.l %d5,-3730(%a5)
	move.l %d7,%d1
	add.l %d1,%d1
	move.l %d5,%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6843
	move.l -3730(%a5),%d5
	add.l %d5,%d5
	add.l -2572(%a5),%d5
	or.w #768,%d7
	move.w %d7,%a3
	clr.l %d7
.L6842:
	addq.l #1,%d7
	jsr (%a4)
	move.w #778,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %a3,14676056
	add.l %d3,%d5
	cmp.l %d4,%d7
	jne .L6842
.L6843:
	jsr (%a4)
	move.l -2552(%a5),-3734(%a5)
	pea 528.w
	clr.l -(%sp)
	move.l -3734(%a5),-(%sp)
	jsr memset
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L7006
	move.l -3726(%a5),%a0
	move.b 1(%a0),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d0
	cmp.l %d6,%d0
	jcc .L7007
	subq.l #4,%d6
	cmp.l %d7,%d6
	jcs .L6847
	move.l %d7,%d0
	add.l %d0,%d0
	add.l %d7,%d0
	lsl.l #2,%d0
	add.l %d7,%d0
	cmp.l %d6,%d0
	jhi .L6847
	tst.l %d2
	jeq .L6883
	move.l -3726(%a5),%a6
	addq.l #4,%a6
	move.l %a2,%d6
	add.l %d2,%d6
	tst.b %d5
	jeq .L7008
	move.w #4,%a3
	move.l %d3,-3722(%a5)
.L6850:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L6851
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a6,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L6989
	tst.b %d0
	jne .L7009
.L6853:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6850
.L6989:
	move.l -3722(%a5),%d3
.L6848:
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
	jge .L6855
	move.w %d0,%d2
.L6855:
	move.l -2564(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6856
	moveq #14,%d0
.L6856:
	move.w %d0,%d7
	tst.w %d2
	jle .L6860
	cmp.w #2,%d1
	jgt .L6857
.L6860:
	jsr (%a4)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a3
.L6859:
	move.l (%a3),%d1
.L6863:
	move.l (%a3),%d0
	cmp.l %d1,%d0
	jeq .L6863
	move.l (%a3),%d1
	jra .L6863
.L6714:
	clr.l -3730(%a5)
	clr.l -3738(%a5)
	jra .L6722
.L6729:
	clr.l -3718(%a5)
	lea (-3165,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-3536,%a5),%a4
	move.l %a5,%d7
	add.l #-3552,%d7
	jra .L6730
.L7000:
	clr.l %d2
.L6733:
	move.l %d2,-(%sp)
	pea 1024.w
	move.l -3738(%a5),-(%sp)
	pea -3504(%a5)
	jsr (%a2)
	move.b -3491(%a5),%d6
	move.l %d2,-(%sp)
	pea 1024.w
	move.l -3738(%a5),-(%sp)
	pea -3520(%a5)
	jsr (%a2)
	move.w -3512(%a5),%d4
	lea (28,%sp),%sp
	move.l %a6,(%sp)
	pea 1024.w
	move.l -3738(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	move.b -3523(%a5),%d5
	move.l %a6,-(%sp)
	pea 1024.w
	move.l -3738(%a5),-(%sp)
	move.l %d7,-(%sp)
	jsr (%a2)
	lea (32,%sp),%sp
	cmp.w -3544(%a5),%d4
	jne .L6886
	cmp.b %d6,%d5
	jeq .L6734
.L6886:
	addq.l #1,%d2
	cmp.l %d3,%d2
	jne .L6733
	move.l %a6,%d2
	jra .L6734
.L7009:
	move.l %a3,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l -3734(%a5),%a0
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
	jne .L6850
	jra .L6989
.L6851:
	move.l -3726(%a5),%a0
	clr.l %d2
	move.b 4(%a0),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jhi .L6989
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6850
	jra .L6989
.L6883:
	move.w #4,%a3
	jra .L6848
.L6882:
	moveq #4,%d3
	jra .L6837
.L7002:
	and.l #255,%d5
	clr.l %d2
	sub.l %a6,%a6
	move.l %a5,%d6
	add.l #-3488,%d6
.L6741:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	lea (16,%sp),%sp
	cmp.b #5,-3478(%a5)
	jne .L6742
	tst.b -3476(%a5)
	jeq .L7010
.L6742:
	cmp.l %d5,%d2
	jne .L6741
.L7012:
.L6745:
	move.l %a6,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -3722(%a5),%d1
	sub.l -3734(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6739
	clr.b %d2
	jra .L6759
.L7010:
	move.l -3484(%a5),%d0
	mulu.l #2443359173,%d3:%d0
	moveq #9,%d0
	lsr.l %d0,%d3
	lsl.l #3,%d3
	pea 1.w
	clr.l %d0
	move.b -3477(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	lea (-3622,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find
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
	tst.w -3622(%a5)
	jne .L7011
	clr.l %d0
.L6743:
	move.l %d0,%a1
	lea 90800(%a1,%d1.l),%a0
	cmp.l %a6,%a0
	jls .L6742
	move.l %a0,%a6
	cmp.l %d5,%d2
	jne .L6741
	jra .L7012
.L7011:
	move.l %d0,%d3
	add.l %d3,%d3
	add.l %d0,%d3
	move.l %d3,%d0
	lsl.l #4,%d0
	sub.l %d3,%d0
	lsl.l #8,%d0
	jra .L6743
.L6857:
	move.l -2572(%a5),%a2
	move.w %d2,%d6
	lsl.w #1,%d6
	move.w -3728(%a5),%d5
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
	jeq .L6860
	move.l %d3,%d6
	add.l %d6,%d6
	muls.l %d4,%d6
	add.l %a2,%d6
	lsl.w #6,%d7
	add.w #-128,%d7
	or.w %d2,%d7
	clr.l %d5
	move.l -3734(%a5),%a2
.L6861:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L7013
.L6884:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %a2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jeq .L6860
.L6995:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jne .L6884
.L7013:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %a2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jne .L6995
	jra .L6860
.L7005:
	move.l #316,%d0
	move.l %d0,%d3
	addq.l #3,%d3
	jra .L6837
.L6999:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3730(%a5)
	moveq #4,%d4
	move.l %d4,-3676(%a5)
	move.l %a5,%d0
	add.l #-3676,%d0
	move.l -3730(%a5),%d0
	clr.l %d1
	move.l -3676(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3738(%a5)
	jra .L6723
.L6998:
	move.l #4096,%d0
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3730(%a5)
	moveq #4,%d7
	move.l %d7,-3664(%a5)
	move.l %a5,%d0
	add.l #-3664,%d0
	move.l %d5,%d0
	move.l -3664(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,-3738(%a5)
	jne .L6721
	jra .L6714
.L7003:
	move.l -3734(%a5),%d4
	add.l %d3,%d4
	bfextu %d4{#0:#8},%d6
	move.l %d4,%d5
	and.l #16777215,%d5
	move.l -3594(%a5),-3734(%a5)
	move.l %d2,%d0
	add.l #5632,%d0
	move.l %d0,-3426(%a5)
	add.l %d2,%d3
	move.l %d7,%a3
	clr.l %d2
.L6747:
	pea 16.w
	pea .LC0
	move.l %a3,-(%sp)
	jsr memcpy
	addq.l #1,%d2
	lea (16,%a3),%a3
	lea (12,%sp),%sp
	moveq #4,%d1
	cmp.l %d2,%d1
	jne .L6747
	pea 32.w
	clr.l -(%sp)
	pea 188(%a2)
	jsr memset
	pea 12.w
	clr.l -(%sp)
	pea 136(%a2)
	jsr memset
	pea 64.w
	move.l %d7,-(%sp)
	pea -3034(%a5)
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
	lea (-3434,%a5),%a0
	move.l %a0,-310(%a5)
	lea (-1334,%a5),%a1
	move.l %a1,-306(%a5)
	lea (-2584,%a5),%a0
	move.l %a0,-302(%a5)
	move.l %d3,-298(%a5)
	clr.w -294(%a5)
	move.w #5632,-292(%a5)
	move.l -3734(%a5),-290(%a5)
	move.b %d6,-262(%a5)
	clr.w %d5
	swap %d5
	move.b %d5,-261(%a5)
	move.w %d4,-260(%a5)
	move.l %a6,-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCs2t2HQCwUxyO_8ami_game4play4GAME,-286(%a5)
	moveq #1,%d5
	move.l %d5,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d6
	move.l %d6,-274(%a5)
	clr.l -270(%a5)
	clr.w -840(%a5)
	lea (36,%sp),%sp
	pea 68.w
	pea -3038(%a5)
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
	move.l #g__RNvNtCs2t2HQCwUxyO_8ami_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_17,-3562(%a5)
	moveq #35,%d1
	move.l %d1,-3558(%a5)
	clr.b -3554(%a5)
	lea (-3562,%a5),%a0
	move.l %a0,-3396(%a5)
	moveq #1,%d2
	move.l %d2,-3392(%a5)
	clr.w -3398(%a5)
	move.b #2,-3400(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3400,%d4
	lea f__RNvMs_NtCs8A2jCVAIxCX_10ami_screen5boardNtB6_6Screen5board,%a3
.L6748:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	pea -2584(%a5)
	jsr (%a3)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6748
	move.l %a5,%d3
	add.l #-1334,%d3
	move.l %a5,%d5
	add.l #-3570,%d5
	move.l %a5,%d6
	add.l #-3578,%d6
	lea f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find,%a6
.L6749:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a4)
	move.l -3570(%a5),%a3
	lea (24,%sp),%sp
	tst.l %a3
	jeq .L7014
.L6750:
	move.l -3566(%a5),%d2
	move.l %a3,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3578(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7015
	move.l %d0,-274(%a5)
	move.l -3574(%a5),-270(%a5)
	tst.l %d2
	jeq .L7016
	clr.l %d2
	move.b (%a3),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1240(%a5),-(%sp)
	move.l -1244(%a5),-(%sp)
	lea (-3628,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	tst.w -3628(%a5)
	jeq .L6757
	pea 255.w
	move.l %d2,-(%sp)
	pea 1804.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4both
	lea (24,%sp),%sp
	tst.l -3400(%a5)
	jne .L6757
	move.b -3396(%a5),%d2
	move.b -3395(%a5),%d0
.L6751:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6758
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a4)
	move.l -3570(%a5),%a3
	lea (24,%sp),%sp
	tst.l %a3
	jne .L6750
.L7014:
	move.b -3566(%a5),%d2
	move.b -3565(%a5),%d0
	jra .L6751
.L7015:
	move.b -3574(%a5),%d2
	move.b -3573(%a5),%d0
	jra .L6751
.L6758:
	cmp.b #-1,%d2
	jne .L6759
.L6757:
	moveq #2,%d0
	cmp.l -2544(%a5),%d0
	jcc .L7017
	move.l -2548(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L7018
.L6761:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6759
	move.l -306(%a5),%a3
	moveq #24,%d0
	add.l -310(%a5),%d0
	move.l %d0,-(%sp)
	pea 6(%a3)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,366(%a3)
	moveq #24,%d1
	add.l -310(%a5),%d1
	move.l %d1,-(%sp)
	pea -298(%a5)
	pea -3562(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load
	lea (20,%sp),%sp
	tst.l -3560(%a5)
	sne %d0
	neg.b %d0
	move.b -3562(%a5),%d1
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
	jsr f__RINvNtCs2t2HQCwUxyO_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a3
	move.l (%a3),%d0
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press,-3734(%a5)
	lea (150,%a2),%a0
	move.l %a0,-3722(%a5)
	lea (-3644,%a5),%a1
	move.l %a1,-3714(%a5)
	lea (-3648,%a5),%a0
	move.l %a0,-3738(%a5)
.L6772:
	pea -3634(%a5)
	move.l -3734(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-3634(%a5)
	jne .L6773
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6775
	move.l (%a3),%d3
	move.l -18(%a5),%d4
	move.l %d3,%d2
	sub.l %d4,%d2
	moveq #10,%d0
	cmp.l %d2,%d0
	jcc .L6777
	moveq #10,%d2
.L6777:
	move.l %d3,-18(%a5)
	cmp.l %d3,%d4
	jne .L6875
.L6786:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6779
	and.b #1,%d0
.L6780:
	jeq .L6791
.L6933:
	move.b -2(%a5),%d0
.L6790:
	tst.b %d0
	jne .L6791
	move.l %d3,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L7019
.L6791:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6792
	and.w #255,%d0
	move.w %d0,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+224
.L6792:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6793
	tst.b %d0
	jne .L7020
.L6794:
	move.w -840(%a5),%d5
	move.b %d5,%d6
	and.b #1,%d6
	btst #0,%d5
	jeq .L6800
	move.w -838(%a5),%d1
	sub.l %a0,%a0
.L6799:
	cmp.w #2,-618(%a5)
	jeq .L6878
	move.l -488(%a5),%a1
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L7021
	clr.l %d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	cmp.l #319,%d0
	jls .L7022
.L6801:
	cmp.w #159,%d1
	jle .L6879
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L6804
	move.l %d1,%d0
.L6804:
	lsl.l #8,%d0
	move.l -246(%a5),%d1
	cmp.l %d3,%d4
	jne .L7023
.L6805:
	move.l %d1,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d6
	jne .L6808
	cmp.b #1,13(%a0)
	jne .L6808
	tst.b -2(%a5)
	jne .L6808
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	lea g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629(%d0.l*2),%a0
	move.w 152(%a0),%d0
	add.w %d2,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6808:
	move.l -306(%a5),%a0
	move.w -336(%a5),108(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6809
	or.b %d3,%d0
	jne .L6810
.L6811:
	btst #0,-656(%a5)
	jne .L6815
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6793
	tst.b %d2
	jne .L7024
	move.b -2(%a5),%d2
	jne .L6824
	clr.l %d3
.L6868:
	move.b -208(%a5),%d0
	cmp.b #16,%d0
	jhi .L6793
	add.l %d3,%d3
	cmp.b %d0,%d2
	jeq .L7025
.L6820:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -3722(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6823
.L6826:
	move.l (%a3),%a0
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%d1
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6824:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6772
.L6875:
	clr.l %d5
	move.b -655(%a5),%d6
	and.b #1,%d6
.L6778:
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jeq .L6876
.L7027:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6877
.L7028:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L7026
.L6783:
	cmp.l %d2,%d5
	jcc .L6786
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jne .L7027
.L6876:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L7028
.L6877:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6783
.L7026:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6775
	btst #0,%d0
	jne .L6786
	cmp.l %d2,%d5
	jcc .L6786
	move.b -655(%a5),%d6
	and.b #1,%d6
	jra .L6778
.L7023:
	tst.w %d5
	jne .L6880
	moveq #22,%d4
	sub.l %a1,%a1
.L6807:
	addq.l #1,%a1
	move.l %d0,%d3
	sub.l %d1,%d3
	muls.l %d4,%d3
	asr.l #8,%d3
	add.l %d3,%d1
	cmp.l %d2,%a1
	jne .L6807
	move.l %d1,-246(%a5)
	jra .L6805
.L7020:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a2,%d0.l),%a1
	move.b -653(%a5),%d0
	lea (6,%a2),%a0
.L6796:
	cmp.b 12(%a0),%d0
	jeq .L7029
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L6796
	jra .L6794
.L7018:
	pea 8.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3640,%d2
	move.l #f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press,-3734(%a5)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5press,%a3
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle,%a6
.L6762:
	move.l %d2,-(%sp)
	move.l -3734(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3640(%a5)
	jne .L6763
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L7030
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	jra .L6762
.L6763:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6762
.L6809:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6811
.L6810:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L7031
	clr.l %d2
	clr.b %d3
.L6813:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3644(%a5)
	move.l -3714(%a5),%d5
	move.l -3644(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	move.l -3710(%a5),g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3648(%a5)
	move.l -3738(%a5),%d2
	move.l -3648(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6811
.L6879:
	clr.l %d0
	move.l -246(%a5),%d1
	cmp.l %d3,%d4
	jeq .L6805
	jra .L7023
.L7025:
	tst.l %d3
	jeq .L6824
	lea (150,%a2),%a0
	clr.l %d0
.L6821:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6820
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6821
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6772
.L6815:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6824
	move.b -658(%a5),%d2
	clr.l %d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6868
.L6793:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6773:
	pea -3634(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6772
.L6878:
	move.l #320,%d0
	jra .L6801
.L6800:
	move.w -242(%a5),%d1
	add.w #160,%d1
	sub.l %a0,%a0
	moveq #1,%d6
	jra .L6799
.L6779:
	move.b %d0,%d5
	and.b #1,%d5
	move.l %a2,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6791
	tst.b %d5
	jne .L6933
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6790
.L7030:
	move.l -306(%a5),%d5
	move.l -310(%a5),%d4
	clr.l %d2
	move.b %d3,%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %a5,%d6
	add.l #-3586,%d6
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3586(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7032
.L6768:
	move.l %d0,-274(%a5)
	move.l -3582(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+252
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
	jra .L6761
.L6880:
	moveq #11,%d4
	sub.l %a1,%a1
	jra .L6807
.L7024:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6824
	clr.l %d3
	move.b %d2,%d3
	jra .L6868
.L7031:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3616,%a5),%a0
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store4find_llvm_1449804890519636657
	lea (16,%sp),%sp
	btst #0,-3615(%a5)
	jeq .L6811
	move.l -3614(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs2t2HQCwUxyO_8ami_game5storeNtB2_5Store5bytes_llvm_1449804890519636657
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6811
	move.l %d1,-3710(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3644(%a5)
	move.l -3714(%a5),%d5
	move.l -3644(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	move.l -3710(%a5),g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3648(%a5)
	move.l -3738(%a5),%d2
	move.l -3648(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6811
.L6775:
	move.b %d1,%d2
	jra .L6759
.L7019:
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
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_32_llvm_10585295122071666629
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l #f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,-3742(%a5)
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,%a1
	jsr (%a1)
	pea 207.w
	pea 15.w
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_13_llvm_10585295122071666629
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l -3742(%a5),%a1
	jsr (%a1)
	lea (48,%sp),%sp
	jra .L6791
.L7029:
	move.w -840(%a5),%d5
	move.b %d5,%d6
	and.b #1,%d6
	btst #0,%d5
	jne .L6798
	move.w 4(%a0),%d1
	jra .L6799
.L6823:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a4
	clr.b %d4
	move.l #f__RNvMNtCs2t2HQCwUxyO_8ami_game4rowsNtB2_4Rows3add,-3742(%a5)
.L6825:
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
	move.l -3742(%a5),%a1
	jsr (%a1)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jeq .L6826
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
	move.l -3742(%a5),%a1
	jsr (%a1)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jne .L6825
	jra .L6826
.L6798:
	move.w -838(%a5),%d1
	clr.b %d6
	jra .L6799
.L7032:
	lea f__RNvMNtCs2t2HQCwUxyO_8ami_game4playNtB2_4Play4wait,%a3
.L6767:
	move.b -3582(%a5),%d0
	cmp.b #1,%d0
	jls .L7033
	clr.l %d1
	move.b -3581(%a5),%d1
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
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3586(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6767
	move.l %d0,-274(%a5)
	move.l -3582(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629+252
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
	jra .L6761
.L7033:
	clr.l %d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6759
	jra .L6761
.L7017:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7016:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7021:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7022:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_11
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L6726:
.L6864:
.L6865:
.L6866:
.L6867:
	jsr f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
.L7008:
	pea g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_10_llvm_229065295591234419
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7004:
	pea g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6738:
	pea g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L7007:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L7006:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6847:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L7001:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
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
.L7035:
	tst.l %a5
	jeq .L7034
.L7037:
	cmp.b #1,4(%a5)
	jeq .L7046
.L7038:
	move.l (%a5),%a5
	tst.l %a5
	jne .L7037
.L7034:
	movem.l (%sp)+,#24588
	addq.l #8,%sp
	rts
.L7046:
	tst.b 7(%a5)
	jmi .L7038
	btst #1,8(%a5)
	jne .L7038
	moveq #4,%d1
	move.l %d1,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7039
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d1
	move.l %d1,%a6
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,%a6
	move.b #3,(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES(%d1.l*4),%a6
	move.l %d2,(%a6)
	move.b %d0,(%a1)
.L7039:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	tst.l %a5
	jne .L7037
	jra .L7034
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12336,-(%sp)
.L7048:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%a2
	move.l (%a2),%a1
	move.l %d0,%d2
	sub.l %d1,%d2
	extb.l %d2
	lea (%a1,%d2.l),%a0
	tst.l %a0
	jlt .L7066
	cmp.w #319,%a0
	jls .L7050
	move.w #319,%a0
.L7050:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	extb.l %d0
	add.l %d2,%d0
	jmi .L7067
	cmp.l #255,%d0
	jls .L7052
	moveq #0,%d0
	not.b %d0
.L7052:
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
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input7BUTTONS_0,%a2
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
	jeq .L7054
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,%a2
	move.b (%a2),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,16(%sp)
	cmp.b 16(%sp),%d0
	jeq .L7054
	and.l #255,%d1
	move.l %d1,%a3
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,%a3
	move.b #1,(%a3)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES(%d1.l*4),%a3
	move.l %d3,(%a3)
	move.b %d0,(%a2)
.L7054:
	move.w %a1,%d0
	and.b %d0,%d2
	jeq .L7057
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7057
	and.l #255,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,%a2
	move.b #2,(%a2)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES(%d1.l*4),%a2
	move.l %a0,(%a2)
	move.b %d0,(%a1)
.L7057:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L7059
	jsr f__RNvCs8A2jCVAIxCX_10ami_screen14vertical_blank
.L7059:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L7047
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	jra f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
.L7060:
.L7047:
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	rts
.L7067:
	clr.l %d0
	jra .L7052
.L7066:
	sub.l %a0,%a0
	jra .L7050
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
.L7069:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L7075
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L7076
.L7071:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L7077
.L7068:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7077:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7076:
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
	jge .L7068
	jra .L7077
.L7075:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L7071
	jra .L7076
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
.L7079:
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
.L7082:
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
.L7085:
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
.L7088:
	btst #5,%d0
	jne .L7089
	tst.l %d0
	jne .L7096
	move.l %d1,%d0
	move.l %a0,%d1
.L7090:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7089:
	and.l #31,%d0
	lsr.l %d0,%d1
	clr.l %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7096:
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
.L7098:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L7104
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jlt .L7105
.L7100:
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
	jmi .L7106
.L7097:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7106:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7105:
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
	jpl .L7097
	jra .L7106
.L7104:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jge .L7100
	jra .L7105
	.size	__divdi3, .-__divdi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L7108:
	btst #5,%d1
	jne .L7109
	tst.l %d1
	jne .L7116
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L7110:
	move.l (%sp)+,%d2
	rts
.L7109:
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
.L7116:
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
.L7118:
	btst #5,%d0
	jne .L7119
	tst.l %d0
	jne .L7126
	move.l %d1,%d0
	move.l %a0,%d1
.L7120:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7119:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	clr.l %d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7126:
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
	.section	.rodata.g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well,"a"
	.type	g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well, @object
	.size	g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well, 30
g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well:
	.string	"\377\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\001"
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_11,"a"
	.align	2
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_11, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_11, 16
g_anon_27068e5e3ccab825435a32bb7616de13_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0013"
	.zero	3
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine5input7HANDLER,"aw"
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input7HANDLER, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input7HANDLER, 22
g__RNvNtCsa66MD9CLCZT_11ami_machine5input7HANDLER:
	.zero	8
	.ascii	"\002d"
	.long	g_anon_27068e5e3ccab825435a32bb7616de13_8
	.zero	4
	.long	input_stub
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_9,"a"
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_9, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_9, 13
g_anon_27068e5e3ccab825435a32bb7616de13_9:
	.string	"input.device"
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine4time6SERVER,"aw"
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine4time6SERVER, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine4time6SERVER, 22
g__RNvNtCsa66MD9CLCZT_11ami_machine4time6SERVER:
	.zero	8
	.ascii	"\002\n"
	.long	g_anon_27068e5e3ccab825435a32bb7616de13_8
	.zero	4
	.long	vertical_blank_stub
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_8,"a"
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_8, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_8, 7
g_anon_27068e5e3ccab825435a32bb7616de13_8:
	.string	"gannet"
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_6,"a"
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_6, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_6, 17
g_anon_27068e5e3ccab825435a32bb7616de13_6:
	.string	"graphics.library"
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_5,"a"
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_5, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_5, 17
g_anon_27068e5e3ccab825435a32bb7616de13_5:
	.string	"trackdisk.device"
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_4,"a"
	.align	2
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_4, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_4, 16
g_anon_27068e5e3ccab825435a32bb7616de13_4:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\376"
	.zero	3
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_2,"a"
	.align	2
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_2, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_2, 16
g_anon_27068e5e3ccab825435a32bb7616de13_2:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\020"
	.zero	3
	.section	.rodata.g_anon_27068e5e3ccab825435a32bb7616de13_1,"a"
	.align	2
	.type	g_anon_27068e5e3ccab825435a32bb7616de13_1, @object
	.size	g_anon_27068e5e3ccab825435a32bb7616de13_1, 16
g_anon_27068e5e3ccab825435a32bb7616de13_1:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\363"
	.zero	3
	.section	.rodata.g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE,"a"
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE, 1
g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE:
	.ascii	"\001"
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN,"aw",@nobits
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN, 24
g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN:
	.zero	24
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0,"aw",@nobits
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0, 2
g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0:
	.zero	2
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST,"aw"
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST, 48
g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine5input7BUTTONS_0,"aw",@nobits
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input7BUTTONS_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input7BUTTONS_0, 1
g__RNvNtCsa66MD9CLCZT_11ami_machine5input7BUTTONS_0:
	.zero	1
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES,"aw",@nobits
	.align	4
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES, 64
g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES:
	.zero	64
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,"aw",@nobits
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS, 16
g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS:
	.zero	16
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,"aw",@nobits
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0, 1
g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0:
	.zero	1
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT,"aw"
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT, 34
g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,"aw",@nobits
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0, 1
g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0:
	.zero	1
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,"aw"
	.align	4
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0, 4
g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0:
	.zero	3
	.ascii	"d"
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,"aw"
	.align	4
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0, 4
g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0:
	.zero	3
	.ascii	"\240"
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0, 4
g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0:
	.zero	4
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1,"aw",@nobits
	.align	4
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1, 4
g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1:
	.zero	4
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0, 4
g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0:
	.zero	4
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine4disk6DRIVE1,"aw"
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine4disk6DRIVE1, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine4disk6DRIVE1, 48
g__RNvNtCsa66MD9CLCZT_11ami_machine4disk6DRIVE1:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.data.g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT,"aw"
	.align	2
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT, 34
g__RNvNtCsa66MD9CLCZT_11ami_machine4disk11DRIVE1_PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0, @object
	.size	g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0, 4
g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0:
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
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419, 16
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_6_llvm_229065295591234419:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_87c472271103e395775038917b300694_12_llvm_11661713293453493068,"a"
	.align	2
	.type	g_anon_87c472271103e395775038917b300694_12_llvm_11661713293453493068, @object
	.size	g_anon_87c472271103e395775038917b300694_12_llvm_11661713293453493068, 16
g_anon_87c472271103e395775038917b300694_12_llvm_11661713293453493068:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068,"aw",@nobits
	.align	4
	.type	g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068, @object
	.size	g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068, 4
g__RNvCs8A2jCVAIxCX_10ami_screen4NEXT_0_llvm_11661713293453493068:
	.zero	4
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_15,"a"
	.align	2
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_15, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_15, 16
g_anon_e573a9a45656327fdadd32a7a4f14b36_15:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_13,"a"
	.align	2
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_13, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_13, 16
g_anon_e573a9a45656327fdadd32a7a4f14b36_13:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_12,"a"
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_12, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_12, 2
g_anon_e573a9a45656327fdadd32a7a4f14b36_12:
	.ascii	"\024\025"
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_11,"a"
	.align	2
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_11, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_11, 16
g_anon_e573a9a45656327fdadd32a7a4f14b36_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_10,"a"
	.align	2
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_10, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_10, 16
g_anon_e573a9a45656327fdadd32a7a4f14b36_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_9,"a"
	.align	2
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_9, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_9, 16
g_anon_e573a9a45656327fdadd32a7a4f14b36_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_7,"a"
	.align	2
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_7, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_7, 16
g_anon_e573a9a45656327fdadd32a7a4f14b36_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_e573a9a45656327fdadd32a7a4f14b36_2,"a"
	.align	2
	.type	g_anon_e573a9a45656327fdadd32a7a4f14b36_2, @object
	.size	g_anon_e573a9a45656327fdadd32a7a4f14b36_2, 16
g_anon_e573a9a45656327fdadd32a7a4f14b36_2:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_12,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_12, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_12, 16
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_10_llvm_229065295591234419,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_10_llvm_229065295591234419, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_10_llvm_229065295591234419, 16
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_10_llvm_229065295591234419:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_8,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_8, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_8, 20
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_8:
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
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_7,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_7, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_7, 16
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\204"
	.zero	3
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_4_llvm_229065295591234419,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_4_llvm_229065295591234419, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_4_llvm_229065295591234419, 16
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_4_llvm_229065295591234419:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"n"
	.zero	3
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_2_llvm_229065295591234419,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_2_llvm_229065295591234419, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_2_llvm_229065295591234419, 16
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_2_llvm_229065295591234419:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"o"
	.zero	3
	.section	.rodata.g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_1_llvm_229065295591234419,"a"
	.align	2
	.type	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_1_llvm_229065295591234419, @object
	.size	g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_1_llvm_229065295591234419, 16
g_anon_f8b6cff4b8177ee6363567e9d1d57ca6_1_llvm_229065295591234419:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"m"
	.zero	3
	.section	.bss.g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer6SPRITE_0_llvm_229065295591234419,"aw",@nobits
	.align	4
	.type	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer6SPRITE_0_llvm_229065295591234419, @object
	.size	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer6SPRITE_0_llvm_229065295591234419, 4
g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer6SPRITE_0_llvm_229065295591234419:
	.zero	4
	.section	.data.g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419,"aw"
	.type	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419, @object
	.size	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419, 1
g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer5SHOWN_0_llvm_229065295591234419:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_1_llvm_229065295591234419,"aw",@nobits
	.type	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_1_llvm_229065295591234419, @object
	.size	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_1_llvm_229065295591234419, 1
g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_1_llvm_229065295591234419:
	.zero	1
	.section	.bss.g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_0_llvm_229065295591234419,"aw",@nobits
	.type	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_0_llvm_229065295591234419, @object
	.size	g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_0_llvm_229065295591234419, 1
g__RNvNtCs8A2jCVAIxCX_10ami_screen7pointer3HOT_0_llvm_229065295591234419:
	.zero	1
	.section	.rodata.g_anon_87c472271103e395775038917b300694_11,"a"
	.align	2
	.type	g_anon_87c472271103e395775038917b300694_11, @object
	.size	g_anon_87c472271103e395775038917b300694_11, 16
g_anon_87c472271103e395775038917b300694_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\237"
	.zero	3
	.section	.rodata.g_anon_87c472271103e395775038917b300694_10,"a"
	.align	2
	.type	g_anon_87c472271103e395775038917b300694_10, @object
	.size	g_anon_87c472271103e395775038917b300694_10, 16
g_anon_87c472271103e395775038917b300694_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\200"
	.zero	3
	.section	.rodata.g_anon_87c472271103e395775038917b300694_9,"a"
	.align	2
	.type	g_anon_87c472271103e395775038917b300694_9, @object
	.size	g_anon_87c472271103e395775038917b300694_9, 16
g_anon_87c472271103e395775038917b300694_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\252"
	.zero	3
	.section	.rodata.g_anon_87c472271103e395775038917b300694_8,"a"
	.type	g_anon_87c472271103e395775038917b300694_8, @object
	.size	g_anon_87c472271103e395775038917b300694_8, 1
g_anon_87c472271103e395775038917b300694_8:
	.ascii	">"
	.section	.rodata.g_anon_87c472271103e395775038917b300694_7,"a"
	.type	g_anon_87c472271103e395775038917b300694_7, @object
	.size	g_anon_87c472271103e395775038917b300694_7, 1
g_anon_87c472271103e395775038917b300694_7:
	.ascii	"<"
	.section	.rodata.g_anon_87c472271103e395775038917b300694_1,"a"
	.align	2
	.type	g_anon_87c472271103e395775038917b300694_1, @object
	.size	g_anon_87c472271103e395775038917b300694_1, 16
g_anon_87c472271103e395775038917b300694_1:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"k"
	.zero	3
	.section	.data.g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER,"aw"
	.align	4
	.type	g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER, @object
	.size	g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER, 204
g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER:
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
	.section	.rodata.g_anon_a1c505def142c2b0a95cde65a8ef6a13_7,"a"
	.align	2
	.type	g_anon_a1c505def142c2b0a95cde65a8ef6a13_7, @object
	.size	g_anon_a1c505def142c2b0a95cde65a8ef6a13_7, 16
g_anon_a1c505def142c2b0a95cde65a8ef6a13_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"B"
	.zero	3
	.section	.rodata.g_anon_a1c505def142c2b0a95cde65a8ef6a13_5,"a"
	.align	2
	.type	g_anon_a1c505def142c2b0a95cde65a8ef6a13_5, @object
	.size	g_anon_a1c505def142c2b0a95cde65a8ef6a13_5, 16
g_anon_a1c505def142c2b0a95cde65a8ef6a13_5:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\331"
	.zero	3
	.section	.rodata.g_anon_a1c505def142c2b0a95cde65a8ef6a13_4,"a"
	.align	2
	.type	g_anon_a1c505def142c2b0a95cde65a8ef6a13_4, @object
	.size	g_anon_a1c505def142c2b0a95cde65a8ef6a13_4, 16
g_anon_a1c505def142c2b0a95cde65a8ef6a13_4:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\345"
	.zero	3
	.section	.rodata.g_anon_a1c505def142c2b0a95cde65a8ef6a13_3,"a"
	.align	2
	.type	g_anon_a1c505def142c2b0a95cde65a8ef6a13_3, @object
	.size	g_anon_a1c505def142c2b0a95cde65a8ef6a13_3, 16
g_anon_a1c505def142c2b0a95cde65a8ef6a13_3:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\033"
	.zero	3
	.section	.rodata.g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657,"a"
	.align	2
	.type	g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657, @object
	.size	g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657, 16
g_anon_34a1b739cd7dfe260ce00621af537d0b_12_llvm_1449804890519636657:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\202"
	.zero	3
	.section	.rodata.g_anon_34a1b739cd7dfe260ce00621af537d0b_10,"a"
	.align	2
	.type	g_anon_34a1b739cd7dfe260ce00621af537d0b_10, @object
	.size	g_anon_34a1b739cd7dfe260ce00621af537d0b_10, 16
g_anon_34a1b739cd7dfe260ce00621af537d0b_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\260"
	.zero	3
	.section	.rodata.g_anon_34a1b739cd7dfe260ce00621af537d0b_9_llvm_1449804890519636657,"a"
	.align	2
	.type	g_anon_34a1b739cd7dfe260ce00621af537d0b_9_llvm_1449804890519636657, @object
	.size	g_anon_34a1b739cd7dfe260ce00621af537d0b_9_llvm_1449804890519636657, 16
g_anon_34a1b739cd7dfe260ce00621af537d0b_9_llvm_1449804890519636657:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\240"
	.zero	3
	.section	.rodata.g_anon_34a1b739cd7dfe260ce00621af537d0b_6_llvm_1449804890519636657,"a"
	.align	2
	.type	g_anon_34a1b739cd7dfe260ce00621af537d0b_6_llvm_1449804890519636657, @object
	.size	g_anon_34a1b739cd7dfe260ce00621af537d0b_6_llvm_1449804890519636657, 16
g_anon_34a1b739cd7dfe260ce00621af537d0b_6_llvm_1449804890519636657:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"}"
	.zero	3
	.section	.rodata.g_anon_34a1b739cd7dfe260ce00621af537d0b_5_llvm_1449804890519636657,"a"
	.align	2
	.type	g_anon_34a1b739cd7dfe260ce00621af537d0b_5_llvm_1449804890519636657, @object
	.size	g_anon_34a1b739cd7dfe260ce00621af537d0b_5_llvm_1449804890519636657, 16
g_anon_34a1b739cd7dfe260ce00621af537d0b_5_llvm_1449804890519636657:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\213"
	.zero	3
	.section	.rodata.g_anon_34a1b739cd7dfe260ce00621af537d0b_4,"a"
	.align	2
	.type	g_anon_34a1b739cd7dfe260ce00621af537d0b_4, @object
	.size	g_anon_34a1b739cd7dfe260ce00621af537d0b_4, 16
g_anon_34a1b739cd7dfe260ce00621af537d0b_4:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\307"
	.zero	3
	.section	.rodata.g_anon_34a1b739cd7dfe260ce00621af537d0b_1_llvm_1449804890519636657,"a"
	.align	2
	.type	g_anon_34a1b739cd7dfe260ce00621af537d0b_1_llvm_1449804890519636657, @object
	.size	g_anon_34a1b739cd7dfe260ce00621af537d0b_1_llvm_1449804890519636657, 16
g_anon_34a1b739cd7dfe260ce00621af537d0b_1_llvm_1449804890519636657:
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
	.long	g_anon_e2b376a0dd0bebb4741d126754fdca0c_51
	.long	g_anon_e2b376a0dd0bebb4741d126754fdca0c_52
	.long	g_anon_e2b376a0dd0bebb4741d126754fdca0c_53
	.long	g_anon_e2b376a0dd0bebb4741d126754fdca0c_54
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_56,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_56, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_56, 8
g_anon_e2b376a0dd0bebb4741d126754fdca0c_56:
	.ascii	", other "
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_55,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_55, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_55, 6
g_anon_e2b376a0dd0bebb4741d126754fdca0c_55:
	.ascii	" Chip "
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_54,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_54, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_54, 25
g_anon_e2b376a0dd0bebb4741d126754fdca0c_54:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_53,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_53, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_53, 27
g_anon_e2b376a0dd0bebb4741d126754fdca0c_53:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_52,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_52, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_52, 34
g_anon_e2b376a0dd0bebb4741d126754fdca0c_52:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_51,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_51, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_51, 18
g_anon_e2b376a0dd0bebb4741d126754fdca0c_51:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_43,"a"
	.align	2
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_43, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_43, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_43:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_41_llvm_10585295122071666629,"a"
	.align	2
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_41_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_41_llvm_10585295122071666629, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_41_llvm_10585295122071666629:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_39_llvm_10585295122071666629,"a"
	.align	2
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_39_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_39_llvm_10585295122071666629, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_39_llvm_10585295122071666629:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629,"a"
	.align	2
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_38_llvm_10585295122071666629:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_37_llvm_10585295122071666629,"a"
	.align	2
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_37_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_37_llvm_10585295122071666629, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_37_llvm_10585295122071666629:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_35_llvm_10585295122071666629,"a"
	.align	2
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_35_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_35_llvm_10585295122071666629, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_35_llvm_10585295122071666629:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629,"a"
	.align	2
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_34_llvm_10585295122071666629:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_32_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_32_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_32_llvm_10585295122071666629, 11
g_anon_e2b376a0dd0bebb4741d126754fdca0c_32_llvm_10585295122071666629:
	.ascii	"Begin again"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_31_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_31_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_31_llvm_10585295122071666629, 20
g_anon_e2b376a0dd0bebb4741d126754fdca0c_31_llvm_10585295122071666629:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_30_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_30_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_30_llvm_10585295122071666629, 41
g_anon_e2b376a0dd0bebb4741d126754fdca0c_30_llvm_10585295122071666629:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_29_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_29_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_29_llvm_10585295122071666629, 39
g_anon_e2b376a0dd0bebb4741d126754fdca0c_29_llvm_10585295122071666629:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_28_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_28_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_28_llvm_10585295122071666629, 45
g_anon_e2b376a0dd0bebb4741d126754fdca0c_28_llvm_10585295122071666629:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_27_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_27_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_27_llvm_10585295122071666629, 48
g_anon_e2b376a0dd0bebb4741d126754fdca0c_27_llvm_10585295122071666629:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_26_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_26_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_26_llvm_10585295122071666629, 38
g_anon_e2b376a0dd0bebb4741d126754fdca0c_26_llvm_10585295122071666629:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_25_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_25_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_25_llvm_10585295122071666629, 47
g_anon_e2b376a0dd0bebb4741d126754fdca0c_25_llvm_10585295122071666629:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_24_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_24_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_24_llvm_10585295122071666629, 48
g_anon_e2b376a0dd0bebb4741d126754fdca0c_24_llvm_10585295122071666629:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_23_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_23_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_23_llvm_10585295122071666629, 45
g_anon_e2b376a0dd0bebb4741d126754fdca0c_23_llvm_10585295122071666629:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_22_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_22_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_22_llvm_10585295122071666629, 43
g_anon_e2b376a0dd0bebb4741d126754fdca0c_22_llvm_10585295122071666629:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_21_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_21_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_21_llvm_10585295122071666629, 15
g_anon_e2b376a0dd0bebb4741d126754fdca0c_21_llvm_10585295122071666629:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_20_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_20_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_20_llvm_10585295122071666629, 9
g_anon_e2b376a0dd0bebb4741d126754fdca0c_20_llvm_10585295122071666629:
	.ascii	"No, go on"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_19_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_19_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_19_llvm_10585295122071666629, 39
g_anon_e2b376a0dd0bebb4741d126754fdca0c_19_llvm_10585295122071666629:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_18_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_18_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_18_llvm_10585295122071666629, 8
g_anon_e2b376a0dd0bebb4741d126754fdca0c_18_llvm_10585295122071666629:
	.ascii	"Sound on"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_17_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_17_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_17_llvm_10585295122071666629, 9
g_anon_e2b376a0dd0bebb4741d126754fdca0c_17_llvm_10585295122071666629:
	.ascii	"Sound off"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_16_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_16_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_16_llvm_10585295122071666629, 4
g_anon_e2b376a0dd0bebb4741d126754fdca0c_16_llvm_10585295122071666629:
	.ascii	"Load"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_15_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_15_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_15_llvm_10585295122071666629, 4
g_anon_e2b376a0dd0bebb4741d126754fdca0c_15_llvm_10585295122071666629:
	.ascii	"Save"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_14_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_14_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_14_llvm_10585295122071666629, 16
g_anon_e2b376a0dd0bebb4741d126754fdca0c_14_llvm_10585295122071666629:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_13_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_13_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_13_llvm_10585295122071666629, 15
g_anon_e2b376a0dd0bebb4741d126754fdca0c_13_llvm_10585295122071666629:
	.ascii	"About this game"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629, 11
g_anon_e2b376a0dd0bebb4741d126754fdca0c_12_llvm_10585295122071666629:
	.ascii	"How to play"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_11_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_11_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_11_llvm_10585295122071666629, 10
g_anon_e2b376a0dd0bebb4741d126754fdca0c_11_llvm_10585295122071666629:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_10_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_10_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_10_llvm_10585295122071666629, 20
g_anon_e2b376a0dd0bebb4741d126754fdca0c_10_llvm_10585295122071666629:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_9_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_9_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_9_llvm_10585295122071666629, 5
g_anon_e2b376a0dd0bebb4741d126754fdca0c_9_llvm_10585295122071666629:
	.ascii	"Begin"
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_8_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_8_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_8_llvm_10585295122071666629, 37
g_anon_e2b376a0dd0bebb4741d126754fdca0c_8_llvm_10585295122071666629:
	.ascii	"and the keeper says it is not broken."
	.section	.rodata.g_anon_e2b376a0dd0bebb4741d126754fdca0c_7_llvm_10585295122071666629,"a"
	.type	g_anon_e2b376a0dd0bebb4741d126754fdca0c_7_llvm_10585295122071666629, @object
	.size	g_anon_e2b376a0dd0bebb4741d126754fdca0c_7_llvm_10585295122071666629, 29
g_anon_e2b376a0dd0bebb4741d126754fdca0c_7_llvm_10585295122071666629:
	.ascii	"The lighthouse has gone dark,"
	.section	.rodata.g__RNvNtCs2t2HQCwUxyO_8ami_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCs2t2HQCwUxyO_8ami_game5check5RIGHT, @object
	.size	g__RNvNtCs2t2HQCwUxyO_8ami_game5check5RIGHT, 784
g__RNvNtCs2t2HQCwUxyO_8ami_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCs2t2HQCwUxyO_8ami_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCs2t2HQCwUxyO_8ami_game5check5ASKED, @object
	.size	g__RNvNtCs2t2HQCwUxyO_8ami_game5check5ASKED, 56
g__RNvNtCs2t2HQCwUxyO_8ami_game5check5ASKED:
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
	.section	.bss.g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629,"aw",@nobits
	.align	2
	.type	g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629, @object
	.size	g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629, 256
g__RNvNtCs2t2HQCwUxyO_8ami_game4told4TOLD_llvm_10585295122071666629:
	.zero	256
	.section	.data.g__RNvNtCs2t2HQCwUxyO_8ami_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCs2t2HQCwUxyO_8ami_game4play4GAME, @object
	.size	g__RNvNtCs2t2HQCwUxyO_8ami_game4play4GAME, 2344
g__RNvNtCs2t2HQCwUxyO_8ami_game4play4GAME:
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
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51,"a"
	.align	2
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51, 32
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_51:
	.long	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_49
	.zero	3
	.ascii	"!"
	.long	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_50,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_50, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_50, 23
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_49,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_49, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_49, 33
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_48,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_48, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_48, 22
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_47,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_47, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_47, 30
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_39,"a"
	.align	2
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_39, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_39, 16
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_39:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_37,"a"
	.align	2
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_37, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_37, 16
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_37:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_36,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_36, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_36, 7
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_36:
	.ascii	"The End"
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_35,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_35, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_35, 22
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_34,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_34, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_34, 12
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_33,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_33, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_33, 14
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_32,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_32, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_32, 4
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_32:
	.ascii	" of "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_31,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_31, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_31, 17
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_30,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_30, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_30, 12
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_29,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_29, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_29, 25
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_28,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_28, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_28, 38
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_27,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_27, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_27, 14
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_26,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_26, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_26, 9
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_26:
	.ascii	" free of "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25, 13
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_24,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_24, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_24, 5
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_22,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_22, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_22, 19
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_21,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_21, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_21, 18
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_20,"a"
	.align	2
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_20, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_20, 16
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_20:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_19,"a"
	.align	2
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_19, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_19, 16
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_19:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_18,"a"
	.align	2
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_18, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_18, 54
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_18:
	.string	"\004"
	.zero	52
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_17,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_17, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_17, 35
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_16,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_16, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_16, 46
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_15,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_15, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_15, 16
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_14,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_14, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_14, 12
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_11,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_11, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_11, 18
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_10,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_10, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_10, 11
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_9,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_9, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_9, 6
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_8,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_8, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_8, 7
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_6,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_6, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_6, 23
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_5,"a"
	.type	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_5, @object
	.size	g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_5, 12
g_anon_bf1e2f0900607c5e5bf0b7fb5c45051a_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCs2t2HQCwUxyO_8ami_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCs2t2HQCwUxyO_8ami_game4play4ROWS, @object
	.size	g__RNvNtCs2t2HQCwUxyO_8ami_game4play4ROWS, 2252
g__RNvNtCs2t2HQCwUxyO_8ami_game4play4ROWS:
	.zero	2252
	.globl	__umoddi3
	.globl	__udivdi3
