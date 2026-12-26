| Made by make.py from sources with this stamp: 2eae59c23b9f42c3e6bbff41c8bbe2cb785a0ad3946ad7f7c6348aecc4b9e989
	.text
	.section	.text.f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press, @function
f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l 16(%sp),%a0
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
	move.b (%a2),6(%sp)
	lsl.l #2,%d1
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES,%d1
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
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L22:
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
.L23:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L23
	tst.l %d0
	jeq .L21
	move.l %d0,%d2
	moveq #0,%d0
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
.L35:
	move.w 58(%sp),%a2
	move.w 50(%sp),%a3
	move.w 42(%sp),%a0
	move.l %a2,%d0
	cmp.l %a2,%a3
	jge .L37
	move.l %a3,%d0
.L37:
	subq.l #3,%d0
	cmp.l %d0,%a0
	jlt .L48
	move.l %a2,%d0
	cmp.l %a2,%a3
	jgt .L51
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L48
.L57:
	move.w 12(%sp),%a4
	move.l %a4,12(%sp)
	move.w %a1,%a1
	move.l %a1,16(%sp)
	move.w %d1,%a4
	move.l %a4,20(%sp)
	move.l 12(%sp),%d0
	cmp.l %d0,%a1
	jlt .L52
.L39:
	subq.l #3,%d0
	cmp.l 20(%sp),%d0
	jgt .L48
	move.l 12(%sp),%d0
	cmp.l 16(%sp),%d0
	jlt .L53
	addq.l #3,%d0
	cmp.l 20(%sp),%d0
	jlt .L48
.L58:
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
	jmi .L54
	tst.l 28(%sp)
	jlt .L55
.L42:
	tst.l 24(%sp)
	jlt .L56
.L43:
	move.l 28(%sp),%d1
	cmp.l 24(%sp),%d1
	jcc .L44
	move.l 24(%sp),%d1
.L44:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%d1
	cmp.l %d0,%d1
	sge %d0
	neg.b %d0
	movem.l (%sp)+,#7168
	lea (24,%sp),%sp
	rts
.L48:
	clr.b %d0
.L36:
	movem.l (%sp)+,#7168
	lea (24,%sp),%sp
	rts
.L51:
	move.l %a3,%d0
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L48
	jra .L57
.L52:
	move.l %a1,%d0
	jra .L39
.L53:
	move.l 16(%sp),%d0
	addq.l #3,%d0
	cmp.l 20(%sp),%d0
	jlt .L48
	jra .L58
.L56:
	move.l 16(%sp),%a4
	sub.l 12(%sp),%a4
	move.l %a4,24(%sp)
	jra .L43
.L55:
	sub.l %a2,%a3
	move.l %a3,28(%sp)
	tst.l 24(%sp)
	jge .L43
	jra .L56
.L54:
	neg.l %d0
	tst.l 28(%sp)
	jge .L42
	jra .L55
	.size	f__RNvNtCs1svuU70v26n_9ami_rules4walk4near, .-f__RNvNtCs1svuU70v26n_9ami_rules4walk4near
	.section	.text.f__RNvNtCs1svuU70v26n_9ami_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCs1svuU70v26n_9ami_rules4walk5along, @function
f__RNvNtCs1svuU70v26n_9ami_rules4walk5along:
	subq.l #4,%sp
	movem.l #14392,-(%sp)
	move.w 34(%sp),24(%sp)
	move.w 38(%sp),26(%sp)
.L60:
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
	jmi .L61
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
	jmi .L78
	move.l %d2,%d1
	cmp.l %d2,%d0
	jcs .L79
.L62:
	cmp.l #65535,%d2
	jhi .L65
.L66:
	tst.l %d2
	jne .L68
.L67:
	move.l %d2,%d0
	movem.l (%sp)+,#7196
	addq.l #4,%sp
	rts
.L65:
	lsr.l #1,%d1
	move.l %d2,%d0
	lsr.l #1,%d2
	cmp.l #131071,%d0
	jhi .L65
.L68:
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
.L79:
	move.l %d0,%d1
	jra .L62
.L78:
	moveq #0,%d1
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
	moveq #0,%d1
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
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a5
	cmp.w #0,%a5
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
	lea g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well,%a0
	move.b (%a0,%d0.l),%d0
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
	.section	.text.f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait, @function
f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait:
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
	.size	f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait, .-f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	.section	.text.unlikely.f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero:
.L117:
	pea g_anon_60f6be0070a06a64f97300aa68327897_13_llvm_12959104415036807295
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw, @function
f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw:
	lea (-36,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 82(%sp),%d6
	move.w 86(%sp),%d7
.L119:
	move.l 76(%sp),%a2
	move.l 8(%a2),%d4
	move.w %d6,%d0
	asr.w #4,%d0
	and.w #15,%d6
	move.w %d0,%d5
	add.w %d4,%d5
	cmp.w #-1,%d0
	jlt .L135
	clr.w 46(%sp)
	move.w #-1,%a1
.L120:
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
	jge .L121
	move.w %d1,%a0
.L121:
	subq.w #1,%d0
	move.w %d0,%d3
	sub.w %a1,%d3
	cmp.w %a0,%d3
	jge .L118
	move.w %d7,%d1
	neg.w %d1
	move.w %d1,38(%sp)
	jmi .L136
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jlt .L137
.L124:
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L118
.L138:
	moveq #12,%d1
	lsl.w %d1,%d6
	cmp.w %a0,%d5
	jge .L129
	move.l #-65536,60(%sp)
.L126:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L118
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
.L127:
	addq.l #1,%d5
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.l %d3,14676040
	move.l %d4,14676044
	move.l 38(%sp),14676048
	move.l %d3,14676052
	move.w %d6,14676056
	add.l %d7,%d4
	add.l %d2,%d3
	cmp.l 34(%sp),%d5
	jne .L127
.L118:
	movem.l (%sp)+,#3324
	lea (36,%sp),%sp
	rts
.L137:
	move.w %d1,42(%sp)
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L118
	jra .L138
.L136:
	clr.w 38(%sp)
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jge .L124
	jra .L137
.L135:
	move.w %d0,%d3
	not.w %d3
	move.w %d3,46(%sp)
	move.w %d0,%a1
	jra .L120
.L129:
	moveq #-1,%d1
	move.l %d1,60(%sp)
	jra .L126
	.size	f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw, .-f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw
	.section	.text.f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip, @function
f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip:
	lea (-36,%sp),%sp
	movem.l #16160,-(%sp)
	move.w 90(%sp),%d2
	move.w 94(%sp),%d7
	move.b 99(%sp),29(%sp)
.L140:
	move.w %d2,%d4
	asr.w #4,%d4
	and.w #15,%d2
	move.w %d4,%d6
	add.w 82(%sp),%d6
	cmp.w #-1,%d4
	jlt .L158
	clr.w 42(%sp)
	move.w #-1,%a1
.L141:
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
	jge .L142
	move.w %d0,%d1
.L142:
	move.w %d4,%d0
	subq.w #1,%d0
	move.w %d0,%d4
	sub.w %a1,%d4
	cmp.w %d1,%d4
	jge .L139
	move.w %d7,%d5
	neg.w %d5
	move.w %d5,34(%sp)
	jmi .L159
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jgt .L160
.L145:
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L139
.L161:
	cmp.w %d1,%d6
	jge .L151
	move.l #-65536,56(%sp)
.L147:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #0,14676034
	move.l 56(%sp),14676036
	move.l 76(%sp),%d0
	sub.l %d6,%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	tst.l 30(%sp)
	jeq .L139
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
.L148:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L152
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
	jne .L148
.L139:
	movem.l (%sp)+,#1276
	lea (36,%sp),%sp
	rts
.L160:
	move.w %a0,40(%sp)
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L139
	jra .L161
.L159:
	clr.w 34(%sp)
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jle .L145
	jra .L160
.L158:
	move.w %d4,%d5
	not.w %d5
	move.w %d5,42(%sp)
	move.w %d4,%a1
	jra .L141
.L151:
	moveq #-1,%d5
	move.l %d5,56(%sp)
	jra .L147
.L152:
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
	jne .L148
	jra .L139
	.size	f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip, .-f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	.section	.text.f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L163:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L198
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L165
	clr.l 12(%a2)
	move.l %d1,%d0
	moveq #0,%d2
.L165:
	move.l (%a2),%a0
	cmp.l 20(%a0),%d0
	jls .L166
	cmp.l 24(%a0),%d2
	jcc .L166
	clr.l 16(%a0)
.L166:
	cmp.l 56(%a0),%d0
	jls .L167
	cmp.l 60(%a0),%d2
	jcc .L167
	clr.l 52(%a0)
.L167:
	cmp.l 92(%a0),%d0
	jls .L168
	cmp.l 96(%a0),%d2
	jcc .L168
	clr.l 88(%a0)
.L168:
	cmp.l 128(%a0),%d0
	jls .L169
	cmp.l 132(%a0),%d2
	jcc .L169
	clr.l 124(%a0)
.L169:
	cmp.l 164(%a0),%d0
	jls .L170
	cmp.l 168(%a0),%d2
	jcc .L170
	clr.l 160(%a0)
.L170:
	cmp.l 200(%a0),%d0
	jls .L171
	cmp.l 204(%a0),%d2
	jcc .L171
	clr.l 196(%a0)
.L171:
	cmp.l 236(%a0),%d0
	jls .L172
	cmp.l 240(%a0),%d2
	jcc .L172
	clr.l 232(%a0)
.L172:
	cmp.l 272(%a0),%d0
	jls .L173
	cmp.l 276(%a0),%d2
	jcc .L173
	clr.l 268(%a0)
.L173:
	cmp.l 308(%a0),%d0
	jls .L174
	cmp.l 312(%a0),%d2
	jcc .L174
	clr.l 304(%a0)
.L174:
	cmp.l 344(%a0),%d0
	jls .L175
	cmp.l 348(%a0),%d2
	jcc .L175
	clr.l 340(%a0)
.L175:
	cmp.l 380(%a0),%d0
	jls .L176
	cmp.l 384(%a0),%d2
	jcc .L176
	clr.l 376(%a0)
.L176:
	cmp.l 416(%a0),%d0
	jls .L177
	cmp.l 420(%a0),%d2
	jcc .L177
	clr.l 412(%a0)
.L177:
	cmp.l 452(%a0),%d0
	jls .L178
	cmp.l 456(%a0),%d2
	jcc .L178
	clr.l 448(%a0)
.L178:
	cmp.l 488(%a0),%d0
	jls .L179
	cmp.l 492(%a0),%d2
	jcc .L179
	clr.l 484(%a0)
.L179:
	cmp.l 524(%a0),%d0
	jls .L180
	cmp.l 528(%a0),%d2
	jcc .L180
	clr.l 520(%a0)
.L180:
	cmp.l 560(%a0),%d0
	jls .L181
	cmp.l 564(%a0),%d2
	jcc .L181
	clr.l 556(%a0)
.L181:
	cmp.l 596(%a0),%d0
	jls .L182
	cmp.l 600(%a0),%d2
	jcc .L182
	clr.l 592(%a0)
.L182:
	cmp.l 632(%a0),%d0
	jls .L183
	cmp.l 636(%a0),%d2
	jcc .L183
	clr.l 628(%a0)
.L183:
	cmp.l 668(%a0),%d0
	jls .L184
	cmp.l 672(%a0),%d2
	jcc .L184
	clr.l 664(%a0)
.L184:
	cmp.l 704(%a0),%d0
	jls .L185
	cmp.l 708(%a0),%d2
	jcc .L185
	clr.l 700(%a0)
.L185:
	cmp.l 740(%a0),%d0
	jls .L186
	cmp.l 744(%a0),%d2
	jcc .L186
	clr.l 736(%a0)
.L186:
	cmp.l 776(%a0),%d0
	jls .L187
	cmp.l 780(%a0),%d2
	jcc .L187
	clr.l 772(%a0)
.L187:
	cmp.l 812(%a0),%d0
	jls .L188
	cmp.l 816(%a0),%d2
	jcc .L188
	clr.l 808(%a0)
.L188:
	cmp.l 848(%a0),%d0
	jls .L189
	cmp.l 852(%a0),%d2
	jcc .L189
	clr.l 844(%a0)
.L189:
	cmp.l 884(%a0),%d0
	jls .L190
	cmp.l 888(%a0),%d2
	jcc .L190
	clr.l 880(%a0)
.L190:
	cmp.l 920(%a0),%d0
	jls .L191
	cmp.l 924(%a0),%d2
	jcc .L191
	clr.l 916(%a0)
.L191:
	cmp.l 956(%a0),%d0
	jls .L192
	cmp.l 960(%a0),%d2
	jcc .L192
	clr.l 952(%a0)
.L192:
	cmp.l 992(%a0),%d0
	jls .L193
	cmp.l 996(%a0),%d2
	jcc .L193
	clr.l 988(%a0)
.L193:
	cmp.l 1028(%a0),%d0
	jls .L194
	cmp.l 1032(%a0),%d2
	jcc .L194
	clr.l 1024(%a0)
.L194:
	cmp.l 1064(%a0),%d0
	jls .L195
	cmp.l 1068(%a0),%d2
	jcc .L195
	clr.l 1060(%a0)
.L195:
	cmp.l 1100(%a0),%d0
	jls .L196
	cmp.l 1104(%a0),%d2
	jcc .L196
	clr.l 1096(%a0)
.L196:
	cmp.l 1136(%a0),%d0
	jls .L197
	cmp.l 1140(%a0),%d2
	jcc .L197
	clr.l 1132(%a0)
.L197:
	move.l 16(%a2),%d1
	addq.l #1,%d1
	and.l #31,%d1
	move.l %d1,16(%a2)
	muls.w #36,%d1
	move.l %d2,20(%a0,%d1.l)
	move.l %d0,24(%a0,%d1.l)
	move.l %d0,12(%a2)
	addq.l #1,24(%a2)
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L164:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L198:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place
	.section	.text.f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor, @function
f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a0
.L202:
	tst.b 8(%a0)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a5
	cmp.w #0,%a5
	jeq .L201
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
.L203:
.L201:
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
	move.b 27(%sp),%d2
.L210:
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
	move.w %d3,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202
	tst.b %d2
	jne .L211
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38
.L211:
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
.L215:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L216
	cmp.l %d2,%d1
	jcc .L218
	move.b (%a1,%d1.l),%d0
.L220:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L221:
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
.L216:
	cmp.l %d2,%d1
	jcs .L219
.L218:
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
.L219:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L221
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L225:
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
	jne .L226
.L227:
	cmp.l %a5,%d0
	jcc .L243
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L234
.L232:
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
.L244:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L232
.L233:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L226:
	cmp.l %a5,%d0
	jcc .L244
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L233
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
	jeq .L232
.L234:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L227
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L246:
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
	jne .L247
.L248:
	cmp.l %d1,%a0
	jcc .L263
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L248
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L264:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L256
	clr.b %d2
.L247:
	cmp.l %d1,%a0
	jcc .L264
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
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
	jeq .L256
	clr.b %d2
	jra .L248
.L256:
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
.L266:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L267
	cmp.l %d0,%d1
	jcc .L269
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L271:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L272:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L265
	clr.b (%a1)
	clr.b 14(%a0)
.L273:
.L265:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L267:
	cmp.l %d0,%d1
	jcs .L270
.L269:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L272
.L270:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L272
	.size	f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner:
.L277:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCs4tmZsoa52sL_10ami_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCs4tmZsoa52sL_10ami_screen14vertical_blank, @function
f__RNvCs4tmZsoa52sL_10ami_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L279:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%a0
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%d1
	move.b g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_0_llvm_12263141191633142999,%d0
	move.b g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_1_llvm_12263141191633142999,%d2
	move.w %d2,%a1
	move.b g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999,%d2
	tst.b %d2
	jeq .L282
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
.L280:
	move.l g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer6SPRITE_0_llvm_12263141191633142999,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295,%d0
	tst.l %d0
	jeq .L278
	move.l %d0,14676096
	move.w #0,14676104
	moveq #0,%d0
	move.l %d0,g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295
.L281:
.L278:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L282:
	clr.w %d0
	clr.w %d2
	jra .L280
	.size	f__RNvCs4tmZsoa52sL_10ami_screen14vertical_blank, .-f__RNvCs4tmZsoa52sL_10ami_screen14vertical_blank
	.section	.text.f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen4icon,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen4icon, @function
f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen4icon:
	link.w %a5,#-24
	movem.l #15418,-(%sp)
	move.w 18(%a5),-20(%a5)
	move.w 22(%a5),-18(%a5)
.L289:
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait,%a2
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw
	lea (28,%sp),%sp
	movem.l -56(%a5),#23612
	unlk %a5
	rts
	.size	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen4icon, .-f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen4icon
	.section	.text.f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen5clear,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen5clear, @function
f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen5clear:
	movem.l #14394,-(%sp)
	move.l 32(%sp),%a3
.L292:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a4
	move.l (%a4),%a6
	jsr -456(%a6)
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait,%a2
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
	jeq .L293
	move.l 12(%a3),%a6
	moveq #0,%d2
.L294:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a6,14676040
	move.l %a6,14676052
	move.w #4628,14676056
	add.l %d4,%a6
	cmp.l %d3,%d2
	jne .L294
.L293:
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
	.size	f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen5clear, .-f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen5clear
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
.L302:
	move.l %d2,%d7
	moveq #0,%d6
	move.l %d7,40(%sp)
	move.l %d5,%a3
	move.l %d4,%a1
	sub.l %a0,%a0
	tst.l %d5
	jeq .L303
	cmp.w #0,%a0
	jne .L303
	cmp.w #0,%a1
	jne .L303
	move.l %d3,44(%sp)
	move.l %d6,%d0
	or.l %d7,%d0
	jne .L345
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
.L306:
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L303:
	move.l %d6,%d1
	or.l %d7,%d1
	jeq .L325
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcs .L325
	cmp.w #0,%a0
	jne .L353
	cmp.w #0,%a1
	jeq .L326
.L353:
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
	jlt .L308
.L352:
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
.L310:
	move.l %d2,%d0
	move.l %d3,%d1
	sub.l %d7,%d1
	subx.l %d6,%d0
	jmi .L313
	move.l %a1,%d2
	move.l %a0,%d3
	or.l %d3,%d2
	move.l %d2,%a1
	move.l %d4,%d2
	move.l %d5,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L346
	move.l %d0,%d2
	move.l %d1,%d3
.L313:
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %a0,%d0
	lsr.l #1,%d0
	move.l %d0,%a0
	jra .L310
.L345:
	cmp.l 40(%sp),%d5
	jls .L347
	move.l %d7,-(%sp)
	jsr __clzsi2
	move.l %d0,%d7
	move.l %d5,(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	cmp.l %d0,%d7
	jeq .L348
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
	jlt .L319
	move.l %d5,%d0
	move.l %a1,%d6
	lsl.l %d6,%d0
	moveq #0,%d1
	clr.l 40(%sp)
.L321:
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	move.l %d6,%d4
	move.l %d7,%d5
	tst.l %d4
	jlt .L324
	move.l %a0,%d6
	or.l %d6,40(%sp)
	clr.l %d6
	moveq #-1,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L349
	move.l %d4,%d2
	move.l %d5,%d3
.L324:
	lsr.l #1,%d0
	roxr.l #1,%d1
	move.l %a0,%d7
	lsr.l #1,%d7
	move.l %d7,%a0
	jra .L321
.L325:
	moveq #0,%d6
	clr.l 40(%sp)
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L347:
	cmp.l 40(%sp),%d5
	jeq .L350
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
	jls .L317
	move.l 48(%sp),%d2
	move.l 44(%sp),%d3
	move.l %d4,%d0
	move.l %d5,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L306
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
.L322:
	move.l %d2,%d4
	move.l %d3,%d5
	move.l 32(%sp),%d7
	sub.l 36(%sp),%d5
	subx.l %d7,%d4
	move.l %d4,52(%sp)
	move.l %d5,56(%sp)
	tst.l %d4
	jlt .L323
	move.l %a0,%d0
	or.l %d0,40(%sp)
	clr.l %d0
	moveq #-1,%d1
	sub.l %d1,%d5
	subx.l %d0,%d4
	jls .L351
	move.l 52(%sp),%d2
	move.l 56(%sp),%d3
.L323:
	move.l 32(%sp),%d4
	move.l 36(%sp),%d5
	lsr.l #1,%d4
	roxr.l #1,%d5
	move.l %d4,32(%sp)
	move.l %d5,36(%sp)
	move.l %a0,%d5
	lsr.l #1,%d5
	move.l %d5,%a0
	jra .L322
.L326:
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
	jge .L352
.L308:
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
	jra .L310
.L348:
	move.l #-2147483648,%a0
	moveq #31,%d6
.L319:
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
	jra .L321
.L346:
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
.L349:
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
.L317:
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
.L350:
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
.L351:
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
.L355:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L356:
	tst.l (%a0)
	jeq .L363
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L356
	tst.b 2342(%a1)
	jne .L357
	move.b #2,2342(%a1)
.L357:
	moveq #0,%d0
.L359:
	addq.l #4,%sp
	rts
.L363:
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
.L365:
	moveq #0,%d0
	move.b 101(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,(%a5)
	jeq .L364
	tst.l 46(%a5)
	jeq .L364
	cmp.b #-2,28(%a5)
	jeq .L371
.L366:
.L364:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L371:
	tst.b 9(%a6)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a6,%d0.l),%a1
	moveq #4,%d0
	move.l %d0,8(%sp)
	move.l %sp,%d0
	addq.l #8,%d0
	move.l 8(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	cmp.b #29,%d0
	jhi .L368
	lea g_switch_table__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well,%a0
	moveq #31,%d1
	and.l %d0,%d1
	move.b (%a0,%d1.l),%d1
.L367:
	move.b %d1,28(%a5)
	move.b %d0,29(%a5)
.L372:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L368:
	moveq #3,%d1
	move.b %d1,28(%a5)
	move.b %d0,29(%a5)
	jra .L372
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause
	.section	.text.unlikely.f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_49_llvm_2512525509664520934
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
.L376:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L418
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	moveq #0,%d0
.L381:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L382
	move.l %a4,%d4
.L382:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L393
	cmp.l %d7,%a5
	jcs .L393
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L384
	cmp.l %d6,%d2
	jhi .L384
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
	jeq .L388
	cmp.l %d6,%d2
	jeq .L419
	cmp.l %d5,%a4
	jcs .L404
.L392:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L393
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L420
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L393
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L393
.L397:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L399:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L399
	move.l %d7,%d1
	add.l %d3,%d1
.L398:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L400:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L406
	tst.b 47(%sp)
	jeq .L404
.L406:
	cmp.l %d6,%d2
	jcc .L393
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L386
	and.l #255,%d5
	jra .L381
.L420:
	cmp.l %d6,%d2
	jcc .L393
	moveq #15,%d3
.L395:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	moveq #0,%d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L396
	cmp.l %d6,%d2
	jcs .L395
.L393:
	clr.w %d0
.L378:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L388:
	cmp.l %d5,%a4
	jcs .L404
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L404
.L391:
	cmp.l %d6,%d2
	jcs .L392
	clr.w %d0
	jra .L378
.L386:
	cmp.l %d6,%d0
	jeq .L393
	moveq #15,%d5
.L387:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	moveq #0,%d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L381
	cmp.l %d6,%d0
	jne .L387
	clr.w %d0
	jra .L378
.L396:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L393
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L393
	move.l %d7,%d1
	tst.l %d3
	jne .L397
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L400
.L418:
	moveq #0,%d2
	jra .L400
.L404:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L419:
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
.L384:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report:
.L422:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934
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
.L424:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L425
	tst.b %d1
	jeq .L426
	and.l #255,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (%a1,%d1.l),%a0
	moveq #0,%d0
.L428:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L429
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L428
.L426:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L429:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L425:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
	move.b 31(%sp),%d2
.L437:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L438
	cmp.b 514(%a0),%d2
	jeq .L436
.L438:
	move.l %d0,510(%a0)
	move.b %d1,514(%a0)
	move.l 538(%a0),%a1
	move.l 36(%a1),%a0
	move.l 40(%a1),%d1
	mulu.w #68,%d0
	addq.l #4,%d0
	add.l 44(%a1),%d0
	cmp.l %d1,%d0
	jhi .L440
	sub.l %d0,%d1
	moveq #67,%d3
	cmp.l %d1,%d3
	jcc .L440
	add.l %d0,%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_0_llvm_12263141191633142999
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_1_llvm_12263141191633142999
	move.l g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer6SPRITE_0_llvm_12263141191633142999,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L444
.L442:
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
	jne .L442
.L436:
	movem.l (%sp)+,#3084
	rts
.L444:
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
	jeq .L436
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
	jne .L444
	jra .L436
.L440:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point
	.section	.text.f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which,"ax",@progbits
	.align	2
	.type	f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which, @function
f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which:
	subq.l #8,%sp
	movem.l #8230,-(%sp)
	move.l 28(%sp),%a0
.L449:
	cmp.l #511,36(%sp)
	jls .L450
	tst.b 8(%a0)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a5
	cmp.w #0,%a5
	jeq .L463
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
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L458
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L459
	tst.l %d1
	jeq .L464
	move.l %d1,%d0
	or.l #66304,%d0
	moveq #3,%d1
.L451:
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
.L448:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L463:
	moveq #1,%d0
	swap %d0
	moveq #1,%d1
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	jra .L448
.L464:
	move.w #0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	move.w 42(%sp),%a0
	move.l 32(%sp),%a2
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
	cmp.l #1195462228,%d0
	jeq .L465
.L455:
	move.w #-1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+8
	move.w #-1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+10
	move.w %a0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+12
	moveq #0,%d0
.L456:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L459:
	move.l #65565,%d0
	moveq #1,%d1
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	jra .L448
.L465:
	move.l 32(%sp),%a2
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L455
	move.b 7(%a2),%d0
	move.w %d0,%a0
	moveq #0,%d1
	move.b %d0,%d1
	lsl.l #8,%d1
	or.b 8(%a2),%d1
	ror.w #8,%d1
	moveq #0,%d0
	move.b 12(%a2),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	move.l %d0,%d2
	moveq #0,%d0
	move.b 13(%a2),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	moveq #0,%d0
	move.b 14(%a2),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 15(%a2),%d0
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+8
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+10
	move.w 42(%sp),g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+12
	cmp.l 40(%sp),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	lsl.l #8,%d0
	move.w %a0,%d1
	or.b %d1,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L458:
	move.l #65820,%d0
	moveq #2,%d1
	move.w %d1,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+6
	jra .L448
.L450:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which, .-f__RNvNtCsa66MD9CLCZT_11ami_machine5parts5which
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	move.l %d2,-(%sp)
.L467:
	move.w 30(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	move.l 24(%sp),%a1
	add.l %d0,%a1
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L468
	tst.b %d1
	jeq .L466
	moveq #0,%d0
	move.b %d1,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	lea (%a1,%a0.l),%a0
.L471:
	subq.l #1,%d0
	cmp.b #1,-1(%a0)
	jeq .L486
	subq.l #4,%a0
	cmp.l %a1,%a0
	jne .L471
.L470:
.L466:
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L486:
	cmp.b %d1,%d0
	jcc .L466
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
	jeq .L466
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
	jne .L466
	move.l 16(%sp),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l %d0,%d1
	jcs .L466
	clr.w 2252(%a0)
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L468:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds:
	movem.l #15872,-(%sp)
	move.b 31(%sp),%d5
.L488:
	move.l 24(%sp),%a0
	move.b 2248(%a0),%d0
	moveq #0,%d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L489
	cmp.b #7,%d0
	jhi .L511
	tst.b %d0
	jne .L512
	movem.l (%sp)+,#124
	rts
.L511:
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
.L494:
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
	jne .L495
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L494
.L495:
	cmp.l %a1,%d4
	jeq .L502
	sub.l %a1,%d4
	sub.l %a0,%a0
	lea (1744,%a1),%a1
	add.l 24(%sp),%a1
.L496:
	cmp.b (%a1,%a0.l),%d5
	jeq .L503
	addq.l #1,%a0
	cmp.l %d4,%a0
	jne .L496
.L502:
	clr.b %d0
	movem.l (%sp)+,#124
	rts
.L512:
	move.l 24(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 24(%sp),%d1
.L497:
	cmp.b (%a0),%d5
	jeq .L503
.L513:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L502
	cmp.b (%a0),%d5
	jne .L513
.L503:
	moveq #1,%d0
.L492:
.L498:
	movem.l (%sp)+,#124
	rts
.L489:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_19_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L515:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L516
	tst.b %d0
	jeq .L514
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a0,%d1
	add.l %d0,%d1
.L519:
	move.b 2(%a0),%d0
	and.b #6,%d0
	jne .L522
	cmp.b #1,3(%a0)
	jeq .L522
	addq.l #4,%a0
	cmp.l %d1,%a0
	jne .L519
.L514:
	rts
.L522:
	moveq #1,%d0
.L517:
	rts
.L516:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L528:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d0
.L529:
	tst.l (%a0)
	jeq .L530
	cmp.b #6,9(%a0)
	jeq .L531
.L530:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L529
.L536:
	clr.w %d0
.L532:
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L531:
	move.w %d0,%d1
	muls.w #110,%d1
	add.l #800,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	move.b 107(%a0),%d2
	cmp.b #24,%d2
	jhi .L533
	moveq #0,%d1
	move.b %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l %d1,%a0
	tst.b %d2
	jeq .L536
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L536
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L533:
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
.L541:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L553
	move.b 9(%a1),%d2
	jeq .L549
	moveq #-16,%d1
	and.l 28(%sp),%d1
	moveq #16,%d0
	cmp.l %d1,%d0
	jne .L554
.L549:
	clr.w %d0
	moveq #0,%d1
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L554:
	moveq #-32,%d0
	add.l %d0,%d1
	move.l %d1,%d0
	lsr.l #4,%d0
	and.l #255,%d2
	move.l %d2,%a0
	subq.l #1,%a0
	moveq #0,%d1
.L544:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jeq .L555
.L545:
	cmp.l %d1,%a0
	jeq .L549
	cmp.l %d1,%d0
	jeq .L549
	addq.l #1,%d1
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d3
	jne .L545
.L555:
	cmp.b (%a1),%d4
	jne .L545
	move.b 19(%sp),%d2
	cmp.b 2(%a1),%d2
	jne .L545
	moveq #1,%d0
	move.w %d0,(%a2)
	move.l %d1,2(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#1052
	addq.l #4,%sp
	rts
.L553:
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
.L557:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L559
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L559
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
.L559:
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
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0:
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
.L564:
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
	jcc .L574
	cmp.l %a4,%a5
	jne .L564
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_37_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L574:
	move.l 80(%a2),%d0
	move.l %a5,%a0
.L566:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L568
	move.b (%a0),(%a2,%d0.l)
	move.l 80(%a2),%d0
	addq.l #1,%d0
	move.l %d0,80(%a2)
.L568:
	addq.l #1,%a0
	cmp.l %a0,%d3
	jne .L566
	movem.l (%sp)+,#15372
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L576:
	move.b 2250(%a3),%d3
	jeq .L577
	moveq #0,%d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a4
.L578:
	tst.w (%a2)
	jeq .L580
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L582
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
.L580:
	cmp.l %d4,%d2
	jeq .L577
.L579:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L578
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L577:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L582:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L592:
	move.w 42(%sp),%d0
	muls.w #110,%d0
	move.l %d0,%d1
	add.l #800,%d1
	lea (%a3,%d1.l),%a0
	tst.b 107(%a0)
	jeq .L594
	clr.b 107(%a0)
	move.l 2252(%a3),%d4
	move.l 2256(%a3),%d5
	move.l %d4,%d2
	and.l #65536,%d2
	moveq #0,%d3
	move.l %d2,%d1
	or.l %d3,%d1
	jne .L616
.L594:
	lea (%a3,%d0.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L596
	moveq #0,%d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a5
.L597:
	cmp.l (%a2),%d4
	jeq .L599
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L600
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
.L599:
	cmp.l %d5,%d2
	jeq .L596
.L598:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L597
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L596:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L601:
	cmp.b #2,(%a0)
	jeq .L602
	cmp.l -9(%a0),%d4
	jeq .L617
.L602:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L601
.L620:
	cmp.l 2228(%a3),%d4
	jne .L603
	tst.w 2240(%a3)
	jeq .L603
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L603:
	cmp.l 2224(%a3),%d4
	jeq .L618
.L604:
	cmp.b #2,908(%a4)
	jeq .L619
.L605:
.L591:
	movem.l (%sp)+,#15420
	rts
.L617:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L601
	jra .L620
.L619:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L618:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L591
	jra .L619
.L616:
	move.w %d4,%d5
	swap %d5
	cmp.l 96(%a0),%d5
	jne .L594
	clr.w 2252(%a3)
	jra .L594
.L600:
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
.L622:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L621
	move.w 2(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	lea (%a0,%d0.l),%a1
	move.b 107(%a1),%d0
	cmp.b #23,%d0
	jls .L624
	tst.b 2342(%a0)
	jne .L625
	move.b #2,2342(%a0)
.L625:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
.L624:
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d1,(%a1,%d0.l)
	addq.b #1,107(%a1)
.L623:
.L621:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen7buttons:
	lea (-96,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 144(%sp),%a5
	move.b 155(%sp),%d0
	move.w %d0,%a6
	move.b 159(%sp),69(%sp)
.L632:
	move.w 150(%sp),94(%sp)
	cmp.b #4,%d0
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a5),%d3
	jeq .L733
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
.L633:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L633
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
	jhi .L733
	move.l %d3,168(%a5)
	move.w %a6,%d1
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait,%a2
	cmp.b #4,%d1
	jeq .L739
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
	jne .L740
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.w #-2,14676064
	move.w #-2,14676070
.L641:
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
.L634:
	move.l #g_anon_60f6be0070a06a64f97300aa68327897_8,104(%sp)
	moveq #1,%d0
	move.l %d0,108(%sp)
	move.l #19595306,112(%sp)
	move.l #1310734,116(%sp)
	move.b #5,120(%sp)
	move.l #g_anon_60f6be0070a06a64f97300aa68327897_9,122(%sp)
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
	move.l #g_anon_60f6be0070a06a64f97300aa68327897_8,60(%sp)
	moveq #0,%d4
	move.l %a2,74(%sp)
	move.w %a6,%d5
.L650:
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
	jcs .L651
	move.b 94(%sp,%d1.l),%d1
	and.b #1,%d1
	cmp.b 16(%a0),%d5
	jeq .L652
	clr.b %d4
.L653:
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l #168,%d0
	lea (%a5,%d0.l),%a6
	move.l (%a6),%d0
	tst.b %d1
	jeq .L656
	move.l #-2147483646,%d7
	or.b %d4,%d7
	cmp.l %d7,%d0
	jne .L741
.L658:
	moveq #1,%d0
	cmp.l %a4,%d0
	jeq .L631
	move.l 122(%sp),60(%sp)
	move.l 126(%sp),%d0
	move.l 130(%sp),%d2
	move.l 134(%sp),%d3
	move.w #1,%a4
	moveq #1,%d4
	jra .L650
.L733:
	move.l #__mulsi3,52(%sp)
	move.l #g_anon_60f6be0070a06a64f97300aa68327897_8,104(%sp)
	moveq #1,%d0
	move.l %d0,108(%sp)
	move.l #19595306,112(%sp)
	move.l #1310734,116(%sp)
	move.b #5,120(%sp)
	move.l #g_anon_60f6be0070a06a64f97300aa68327897_9,122(%sp)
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
	move.l #g_anon_60f6be0070a06a64f97300aa68327897_8,60(%sp)
	moveq #0,%d4
	move.l %a2,74(%sp)
	move.w %a6,%d5
	jra .L650
.L656:
	cmp.l #-2147483648,%d0
	jeq .L658
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l 44(%sp),%d6
.L660:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L660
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
	jhi .L658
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
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait,%a2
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
	jeq .L658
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
.L664:
	addq.l #1,%d3
	jsr (%a2)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d4,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jeq .L658
	addq.l #1,%d3
	jsr (%a2)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d4,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jne .L664
	jra .L658
.L631:
	movem.l (%sp)+,#31996
	lea (96,%sp),%sp
	rts
.L652:
	move.b 17(%a0),%d4
	cmp.b #2,%d5
	jeq .L655
	cmp.b #3,%d5
	jeq .L655
	cmp.b #1,%d5
	sne %d7
	neg.b %d7
	cmp.b 69(%sp),%d4
	seq %d4
	neg.b %d4
	or.b %d7,%d4
	jra .L653
.L741:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l 44(%sp),%d6
.L657:
	move.l (%a0),%d0
	move.l 14675972,%a1
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L657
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
	jhi .L658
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
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait,%a2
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
	jeq .L742
	tst.l 74(%sp)
	jne .L743
	moveq #5,%d3
.L665:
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
	jcc .L666
	move.l 82(%sp),%a2
	move.b 1(%a2),%d0
	moveq #0,%d1
	move.b %d0,%d1
	moveq #3,%d4
	cmp.l 48(%sp),%d4
	jcc .L744
	cmp.l 86(%sp),%d1
	jhi .L670
	move.w %d1,%d4
	mulu.w #13,%d4
	cmp.l 86(%sp),%d4
	jhi .L670
	tst.b %d0
	jeq .L745
	move.l 60(%sp),%a2
	move.b (%a2),%d7
	add.b #-32,%d7
	cmp.b %d0,%d7
	jcc .L672
	moveq #0,%d0
	move.b %d7,%d0
	move.l 82(%sp),%a2
	moveq #0,%d4
	move.b 4(%a2,%d0.l),%d4
	move.l %d2,%a2
	add.l %d4,%a2
	cmp.l %a1,%a2
	jhi .L698
	tst.b %d7
	jeq .L675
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
.L675:
	move.l %d4,%a1
	lea 1(%a1,%d2.l),%a1
	move.l %a1,%d2
	moveq #15,%d0
	and.l %d2,%d0
.L673:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L658
.L655:
	cmp.b 69(%sp),%d4
	seq %d4
	neg.b %d4
	jra .L653
.L740:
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
.L638:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L693
	move.w #778,%d0
.L639:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #1858,14676056
	add.l %d3,%d4
	addq.l #1,%d5
	cmp.l %d5,%d2
	jne .L638
.L640:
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
	jeq .L642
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
.L643:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L746
	move.w #778,%d0
.L686:
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d7,14676052
	move.w #129,14676056
	add.l %d3,%d7
	cmp.l %d6,%d2
	jne .L643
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
.L687:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L747
	move.w #778,%d0
.L688:
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #129,14676056
	add.l %d3,%a3
	cmp.l %d6,%d2
	jne .L687
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d6
	move.l %d6,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	add.l %d7,%d4
	moveq #0,%d6
.L689:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L748
.L703:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	cmp.l %d6,%d2
	jeq .L634
.L737:
	move.l %d6,%d5
	jsr (%a2)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jne .L703
.L748:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	cmp.l %d6,%d2
	jne .L737
	jra .L634
.L672:
	move.l 82(%sp),%a2
	moveq #0,%d4
	move.b 4(%a2),%d4
	move.l %d2,%d0
	add.l %d4,%d0
	cmp.l %a1,%d0
	jls .L675
.L698:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L658
.L693:
	move.w #1018,%d0
	jra .L639
.L746:
	move.w #1018,%d0
	jra .L686
.L747:
	move.w #1018,%d0
	jra .L688
.L739:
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
	jeq .L637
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
	jra .L638
.L742:
	tst.l 74(%sp)
	jne .L680
	moveq #4,%d3
	jra .L665
.L642:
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
.L644:
	jsr (%a2)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L694
	move.w #778,%d0
.L645:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %d3,%d5
	addq.l #1,%d4
	cmp.l %d4,%d2
	jne .L644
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
.L646:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L695
	move.w #778,%d0
.L647:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w #129,14676056
	add.l %d3,%d6
	addq.l #1,%d5
	cmp.l %d5,%d2
	jne .L646
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.w 48(%sp),14676064
	move.w 48(%sp),14676070
	add.l %a3,%d4
	moveq #0,%d5
.L648:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L696
.L749:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	addq.l #1,%d5
	cmp.l %d5,%d2
	jeq .L634
.L738:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L749
.L696:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d3,%d4
	addq.l #1,%d5
	cmp.l %d5,%d2
	jne .L738
	jra .L634
.L695:
	move.w #1018,%d0
	jra .L647
.L694:
	move.w #1018,%d0
	jra .L645
.L637:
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
	jra .L634
.L680:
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
.L681:
	move.l %d3,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d3
	tst.l %d2
	jne .L699
	move.w #1018,%d0
.L682:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %a6,14676056
	add.l %d7,%d4
	cmp.l %a3,%d3
	jne .L681
	move.l %d6,44(%sp)
	moveq #4,%d3
	jra .L665
.L743:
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
.L684:
	move.l %d3,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L750
	move.w #778,%d0
.L685:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %a6,14676056
	add.l %d7,%d4
	cmp.l %a3,%d3
	jne .L684
	move.l %d6,44(%sp)
	moveq #5,%d3
	jra .L665
.L699:
	move.w #778,%d0
	jra .L682
.L750:
	move.w #1018,%d0
	jra .L685
.L651:
	pea g_anon_60f6be0070a06a64f97300aa68327897_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L745:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_10_llvm_12263141191633142999
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L670:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L744:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L666:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List3new,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List3new, @function
f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List3new:
	subq.l #4,%sp
	movem.l #15920,-(%sp)
	move.l 36(%sp),%a3
	move.l 40(%sp),%a0
	move.l 52(%sp),%d0
.L752:
	move.l 8(%a0),%d1
	move.l 4(%a0),%a1
	sub.l %d1,%a1
	cmp.w #519,%a1
	jls .L753
	move.l (%a0),%a1
	move.l %d1,%d2
	add.l #520,%d2
	move.l %d2,8(%a0)
	cmp.w #0,%a1
	jeq .L753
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
	jne .L774
	move.w #-7887,308(%a2)
	move.w #-2,310(%a2)
	move.w #154,%a1
	move.w #156,%a0
	move.l %a2,%d1
	add.l #308,%d1
.L757:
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
.L758:
	move.w %d5,%a1
	add.w %d0,%a1
	move.w %a1,(%a0)
	lea (2,%a0),%a1
	move.w #0,(%a1)
	move.l %d0,%d3
	addq.l #2,%d0
	moveq #31,%d6
	cmp.l %d1,%d6
	jeq .L775
.L759:
	addq.l #1,%d1
	addq.l #4,%a0
	cmp.l %d4,%d1
	jne .L758
.L760:
	pea g_anon_60f6be0070a06a64f97300aa68327897_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L753:
	move.b #2,17(%a3)
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L756:
.L774:
	move.l 44(%sp),%a0
	move.l (%a0),%d1
	lea (308,%a2),%a0
	moveq #0,%d3
	moveq #101,%d0
	not.b %d0
.L761:
	move.w %d0,%a1
	lea (70,%a1),%a1
	move.w %a1,(%a0)
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	move.w %d5,2(%a0)
	cmp.l #258,%d0
	jeq .L760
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
	jeq .L776
	move.l %a1,%d0
	jra .L761
.L775:
	cmp.l #257,%d3
	jhi .L760
	ext.l %d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	move.w #-7631,(%a0)
	lea 2(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #255,%d3
	jhi .L760
	lea 4(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 6(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #253,%d3
	jhi .L760
	lea 8(%a2,%d0.l),%a0
	move.w #-7375,(%a0)
	lea 10(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #251,%d3
	jhi .L760
	lea 12(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 14(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #249,%d3
	jhi .L760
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
	jhi .L760
	lea 20(%a2,%d0.l),%a0
	move.w #256,(%a0)
	lea 22(%a2,%d0.l),%a0
	move.w %d1,(%a0)
	cmp.l #245,%d3
	jhi .L760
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
.L776:
	cmp.l #255,%d0
	jhi .L760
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
	jhi .L760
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
	jra .L758
	.size	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List3new, .-f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List3new
	.section	.text.f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours, @function
f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours:
	lea (-24,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 64(%sp),%a3
	move.l 72(%sp),%a2
	move.b 71(%sp),%d7
.L778:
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
	jne .L779
	cmp.b %d6,%d1
	jne .L779
	cmp.b %d5,%d0
	jne .L779
	cmp.l %d4,%a1
	jne .L779
	move.l 42(%sp),%d3
	move.l 46(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L777
.L779:
	move.l %a1,%d5
	add.l %a1,%d5
	cmp.b #63,%d1
	jhi .L803
	moveq #64,%d6
	sub.b %d1,%d6
	clr.w %d3
	move.b %d6,%d3
.L781:
	move.l %d5,%d1
	and.l #2147483646,%d1
	jeq .L777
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
	jeq .L782
	cmp.b #64,%d6
	jeq .L822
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
.L789:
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
	jeq .L790
	move.w %d5,%d0
	lsl.w #8,%d0
	and.w #240,%d6
	or.w %d6,%d0
.L791:
	move.l 50(%sp),%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L788
	or.w %d4,%d0
	move.w %d0,(%a2)
	addq.l #2,%a0
	addq.l #1,%d1
	addq.l #4,%a2
	cmp.l %d1,%a1
	jne .L789
.L777:
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L803:
	clr.w %d3
	clr.b %d6
	jra .L781
.L782:
	cmp.b #64,%d6
	jeq .L823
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
.L796:
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jeq .L805
.L824:
	moveq #21,%d1
	cmp.l %a1,%d1
	jne .L798
	lea (4,%a2),%a1
.L797:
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
.L801:
	lsl.w #8,%d5
	move.w %d0,%d4
	and.w #240,%d4
	or.w %d4,%d5
	and.w #15,%d0
.L802:
	move.l 50(%sp),%a1
	add.l %a0,%a1
	cmp.l %d2,%a1
	jcc .L788
	or.w %d5,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l 38(%sp),%d6
	jeq .L777
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jne .L824
.L805:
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
	jra .L801
.L790:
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
	jra .L791
.L798:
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
	jne .L801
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
	jra .L802
.L822:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a2
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
	add.l %a0,%d1
.L787:
	move.l %a0,%d0
	add.l %d4,%d0
	cmp.l %d2,%d0
	jcc .L788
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
	jne .L787
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L823:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a3
	lsr.l #1,%d1
	sub.l %a1,%a1
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
.L792:
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L804
.L825:
	moveq #21,%d5
	cmp.l %d0,%d5
	jne .L794
	move.l %a2,%d0
	addq.l #4,%d0
.L793:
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
.L795:
	move.l %d4,%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L788
	lsl.w #8,%d0
	and.w #255,%d3
	or.w %d3,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l %a1,%d1
	jeq .L777
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jne .L825
.L804:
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
	jra .L795
.L794:
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 1(%a0),%d3
	move.b (%a0),%d0
	and.b #15,%d0
	jra .L795
.L788:
	pea g_anon_60f6be0070a06a64f97300aa68327897_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours, .-f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L827:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L828
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L828
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L831
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L831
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
.L828:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L831:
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
.L835:
	tst.w 20(%a5)
	jne .L834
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
.L838:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L855
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L856
	moveq #1,%d2
.L840:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L843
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
	jhi .L857
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L843
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L843
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L845
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L843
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
	jhi .L845
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L850
	sub.l %a0,%a0
.L846:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L847
	moveq #1,%d0
.L847:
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
	jeq .L838
.L837:
.L834:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L850:
	move.w %d1,%a0
	jra .L846
.L856:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L840
.L855:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L845:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_27
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L857:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L843:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-48,%sp),%sp
	movem.l #16190,-(%sp)
.L859:
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER,%a2
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1003
	cmp.w #1,%d0
	jls .L1004
	subq.w #1,%d0
.L866:
	move.w %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44
	clr.w %d2
.L862:
	cmp.w #0,%a2
	jeq .L868
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4,%d3
	moveq #3,%d6
	cmp.l %d3,%d6
	jcc .L869
	move.b 3(%a2),%d7
	moveq #0,%d0
	move.b %d7,%d0
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46,%d1
	jne .L1005
	moveq #0,%d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L872
	subq.l #1,%d0
	move.l %d0,46(%sp)
	moveq #3,%d7
	cmp.l %d0,%d7
	jcc .L885
	moveq #3,%d0
	move.l %d0,46(%sp)
.L885:
	moveq #0,%d7
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50,%a5
	lea (52,%sp),%a6
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5soundNtB4_5Music4note,%a4
.L886:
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
	jne .L887
	move.b 33(%a5),%d0
	jeq .L889
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L892
	move.b %d6,34(%a5)
.L889:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1006
.L895:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L886
.L998:
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46,%d1
.L872:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
.L868:
	move.l #3,76(%sp)
	move.l #2,80(%sp)
	clr.l 84(%sp)
	clr.l 88(%sp)
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+16,%a1
	clr.w %d5
	clr.w 50(%sp)
	moveq #0,%d3
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50,%a5
.L896:
	lea (14,%a1),%a0
	move.w 12(%a1),%d4
	jne .L899
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%a0
	jeq .L898
	subq.l #1,%d3
	jeq .L898
	move.w 26(%a1),%d4
	jeq .L898
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d3
.L900:
	move.l 76(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d6
	lsl.l %d0,%d6
	move.w 8(%a0),%d0
	cmp.w %d4,%d0
	jcc .L935
.L1013:
	tst.w %d0
	jeq .L935
	cmp.w #1,%d0
	jeq .L1007
	cmp.w 10(%a0),%d0
	jeq .L1008
.L926:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d6,%d5
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%a1
	jeq .L898
.L897:
	moveq #2,%d4
	cmp.l %d3,%d4
	jne .L896
.L898:
	tst.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	jeq .L901
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50,%a0
	moveq #0,%d0
.L902:
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%a4
.L904:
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
	jne .L905
	move.l -26(%a0),%a2
	cmp.w #0,%a2
	jeq .L905
	btst #0,-3(%a0)
	jeq .L906
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1009
	or.w %d3,%d2
.L905:
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202,%a0
	jne .L904
.L901:
	tst.w %d2
	jeq .L903
	move.w %d2,14676118
.L903:
	tst.w 50(%sp)
	jeq .L917
	move.w 50(%sp),%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L917:
	not.w %d2
	and.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%d2
	or.w 50(%sp),%d2
	move.w %d2,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (48,%sp),%sp
	rts
.L1004:
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28.l
	jne .L1010
	tst.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42.l
	jne .L1011
.L867:
	move.l %d1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L862
.L1008:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L999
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
	jhi .L933
	tst.l %d0
	jeq .L1012
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a4
	add.l #14676128,%a4
	move.l %a2,(%a4)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L926
.L899:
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
	jcs .L1013
.L935:
	or.w %d6,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1014
	muls.w #38,%d1
	move.b #1,35(%a5,%d1.l)
	move.w 8(%a0),%d0
	jeq .L926
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L926
.L1007:
	move.l (%a0),%a4
	lea (4,%a0),%a2
	move.l (%a2),%a6
	moveq #3,%d4
	cmp.l %a6,%d4
	jcc .L999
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
	jhi .L933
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
	jcc .L999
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
	jcc .L1015
	move.l (%a0),%a2
	clr.w %d0
	move.b 4(%a2),%d0
	add.l #14676136,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	or.w %d6,50(%sp)
	move.w 8(%a0),%d0
	jra .L926
.L1005:
	tst.b %d7
	jeq .L872
	move.l %d0,%d5
	moveq #4,%d7
	cmp.l %d5,%d7
	jcc .L874
	moveq #4,%d5
.L874:
	lea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+70,%a3
	moveq #0,%d4
	lea f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes,%a4
.L875:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L876
.L1017:
	move.b 13(%a3),%d0
	jeq .L878
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L881
	move.b %d6,14(%a3)
.L878:
	move.w (%a3),%d0
	jeq .L1016
.L884:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L998
.L1002:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1017
.L876:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,12(%a3)
	cmp.b #1,%d0
	jne .L879
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1018:
	move.w (%a3),%d0
	jne .L884
	jra .L1016
.L1003:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L866
	moveq #64,%d0
	move.w %d0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44
	clr.w %d2
	jra .L862
.L1011:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	move.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+4
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+58
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+62
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+66
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+70
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+74
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+78
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+82
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+86
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+88
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+96
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+100
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+104
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+108
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+112
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+116
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+120
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+124
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+126
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+134
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+138
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+142
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+146
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+150
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+154
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+158
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+162
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+164
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+172
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+176
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+180
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+184
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+188
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+192
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+196
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+200
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L862
.L1010:
	and.w #-9,%d2
	tst.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42.l
	jeq .L867
	jra .L1011
.L1016:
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
	jne .L1002
	jra .L998
.L1006:
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsk8YahAgfmt8_9ami_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L886
	jra .L998
.L879:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1018
.L887:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L890
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1019:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L895
	jra .L1006
.L881:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L883
	move.w #256,%d0
.L883:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1018
.L890:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1019
.L906:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1020
	lea (36,%a1),%a4
.L911:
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
	btst #0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+203
	jeq .L912
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L912:
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
.L915:
	btst #0,(%a3)
	jeq .L916
	clr.b (%a3)
	or.w %d3,50(%sp)
.L916:
	cmp.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202,%a0
	jeq .L901
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+48,%a4
	jra .L904
.L1009:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L911
.L1020:
.L910:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+203
	jne .L1021
.L914:
	cmp.w %d1,%d7
	jeq .L915
.L1024:
	lsl.l #4,%d4
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
	jra .L915
.L892:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1022
	add.w #-256,%d0
.L1023:
	move.w %d0,24(%a5)
	jra .L1019
.L1022:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1023
.L1021:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L915
	jra .L1024
.L1014:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_5
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1015:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L869:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1012:
	pea g_anon_a1c505def142c2b0a95cde65a8ef6a13_4
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L999:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L933:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1026:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1027
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1025
	btst #0,184(%a0)
	jeq .L1033
.L1028:
.L1025:
	move.l (%sp)+,%d2
	rts
.L1033:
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
.L1027:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1035:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1036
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
	jeq .L1037
	moveq #0,%d1
.L1038:
	cmp.l %a0,%d0
	jls .L1042
	addq.l #1,%d1
	moveq #0,%d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1038
.L1037:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1043
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1052
	moveq #0,%d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1043
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1036:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1052:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1043:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_24
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1042:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_25
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5count, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5count:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
.L1054:
	moveq #9,%d0
	cmp.l 94(%a2),%d0
	jcc .L1055
	move.l 90(%a2),%a0
	move.b 9(%a0),%d0
	jne .L1069
	sub.l %a2,%a2
	sub.l %a3,%a3
.L1056:
	move.l %a3,%d0
	move.l %a2,%d1
	movem.l (%sp)+,#3084
	rts
.L1069:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L1070
	lea (430,%a2),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	sub.l %a3,%a3
	move.l #-431,%d3
	sub.l %a2,%d3
.L1059:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	lea (%a0,%d3.l),%a2
	cmp.l %d1,%a2
	jeq .L1071
.L1060:
	cmp.l %a0,%d2
	jne .L1059
.L1072:
	sub.l %a2,%a2
.L1061:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jeq .L1056
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jne .L1061
	jra .L1056
.L1071:
	cmp.b #1,-64(%a0)
	seq %d1
	ext.w %d1
	sub.w %d1,%a3
	cmp.l %a0,%d2
	jne .L1059
	jra .L1072
.L1055:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1070:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_20_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5count, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5count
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
.L1074:
	move.b (%a0),%d0
	jeq .L1080
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	moveq #0,%d0
.L1076:
	cmp.l %a2,%d1
	jhi .L1078
	cmp.l %d0,%d3
	jeq .L1078
	cmp.b (%a0),%d2
	jeq .L1084
.L1079:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1076
.L1080:
	clr.w %d0
.L1075:
	move.l 28(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1052
	addq.l #8,%sp
	rts
.L1084:
	cmp.b 1(%a0),%d4
	jne .L1079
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
.L1078:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person:
	lea (-36,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 80(%sp),%a0
	move.l 84(%sp),%d1
.L1086:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1087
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
	jhi .L1127
	cmp.l %d1,%d3
	jls .L1087
	cmp.w #0,%a5
	jeq .L1085
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a1),%d2
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1128
	cmp.w #16,%d3
	jhi .L1129
.L1094:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1130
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
	jle .L1096
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w 46(%sp),%d7
	jle .L1096
	move.l 76(%sp),%a1
	move.l 3608(%a1),%a0
	moveq #39,%d6
	cmp.l %a0,%d6
	jcs .L1096
	move.b 4(%a5),%d7
	move.w %d7,%a1
	cmp.b #30,%d7
	jls .L1097
	move.w #30,%a1
.L1097:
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
.L1096:
	tst.b (%a5)
	jne .L1131
.L1092:
.L1085:
	movem.l (%sp)+,#11516
	lea (36,%sp),%sp
	rts
.L1129:
	moveq #16,%d3
	jra .L1094
.L1128:
	moveq #8,%d3
	jra .L1094
.L1131:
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
	jeq .L1132
.L1099:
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
.L1102:
	move.w %a0,%d1
	cmp.b #1,%d1
	jeq .L1133
.L1103:
	moveq #0,%d1
	move.w 10(%a2),%d1
	move.w #16,%a2
.L1104:
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %a2,%d6
	lsr.l %d6,%d0
	move.b 60(%sp),%d1
	jne .L1105
	moveq #1,%d1
.L1105:
	tst.b 38(%sp)
	jne .L1106
	and.l #255,%d1
	subq.l #1,%d1
	cmp.l %d1,%d0
	jcc .L1108
	move.l %d0,%d1
.L1108:
	move.l %d2,%d0
	subq.l #6,%d0
	moveq #1,%d7
	cmp.l %d0,%d7
	jcc .L1112
	moveq #0,%d0
	move.b 6(%a5),%d0
	lsl.l #8,%d0
	or.b 7(%a5),%d0
	add.l 48(%sp),%d0
	add.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L1110
	move.b (%a5,%d1.l),%d1
	and.l #255,%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1112
	moveq #0,%d0
	move.b 8(%a5),%d0
	lsl.l #8,%d0
	or.b 9(%a5),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1114
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d7
	cmp.l %d1,%d7
	jcc .L1114
	moveq #15,%d1
	cmp.l %d2,%d1
	jcc .L1134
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
	jhi .L1135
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
	jhi .L1118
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
	jhi .L1118
	move.b 5(%a0),%d0
	ext.w %d0
	move.b 4(%a0),%d7
	ext.w %d7
	move.w %d7,%a0
	clr.w %d6
	move.b 38(%sp),%d6
	move.w %d6,38(%sp)
	cmp.b #2,54(%sp)
	jeq .L1136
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
	jhi .L1122
.L1138:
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
	jls .L1120
	move.w #2,%a1
.L1120:
	move.w %d4,%d5
	and.w #-16,%d5
	cmp.w 52(%sp),%d5
	jge .L1085
	move.w %d4,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %d5,%a1
	move.w %a1,%d5
	lsl.w #4,%d5
	cmp.w 46(%sp),%d5
	jle .L1085
	move.l 76(%sp),%a3
	move.l 3608(%a3),%d5
	moveq #39,%d6
	cmp.l %d5,%d6
	jcs .L1085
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
.L1133:
	move.l (%a2),%d1
	lsr.l #4,%d1
	move.w #20,%a2
	jra .L1104
.L1132:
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
	jne .L1099
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1099
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1099
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1137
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
	jne .L1103
	jra .L1133
.L1136:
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
	jls .L1138
.L1122:
	move.w 38(%sp),%a1
	move.w %d2,60(%sp)
	jra .L1120
.L1106:
	and.w #255,%d1
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	move.l %d0,%d1
	swap %d1
	and.l #65535,%d1
	jra .L1108
.L1087:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1137:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1118:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1135:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_29
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1130:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1127:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1134:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1114:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1110:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1112:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d2
.L1140:
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1141
	move.b 1(%a2),%d3
	moveq #0,%d4
	move.b %d3,%d4
	muls.w %d3,%d2
	and.l #255,%d2
	mulu.w #13,%d2
	addq.l #4,%d2
	cmp.l %d1,%d2
	jhi .L1159
	sub.l %d2,%d1
	cmp.l %d4,%d1
	jcs .L1145
	mulu.w #13,%d4
	cmp.l %d1,%d4
	jhi .L1145
	tst.l %d0
	jeq .L1146
	tst.b %d3
	jeq .L1160
	move.l 32(%sp),%a0
	move.l %a0,%d4
	add.l %d0,%d4
	sub.l %a1,%a1
.L1149:
	move.b (%a0),%d1
	addq.l #1,%a0
	add.b #-32,%d1
	cmp.b %d3,%d1
	jcc .L1151
	and.l #255,%d1
	add.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1149
.L1162:
	cmp.w #0,%a1
	jeq .L1161
	move.l %a1,%d0
	subq.l #1,%d0
.L1146:
	movem.l (%sp)+,#1052
	rts
.L1151:
	move.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1149
	jra .L1162
.L1161:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1146
.L1160:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1145:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1159:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1141:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board:
	lea (-108,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 156(%sp),%a4
	move.l 160(%sp),%a3
	move.b 167(%sp),63(%sp)
	move.b 171(%sp),%d3
.L1164:
	move.b (%a3),%d2
	cmp.b #1,%d2
	jls .L1342
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1343
	cmp.l %d6,%d1
	jne .L1344
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1165:
	cmp.b #4,%d2
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1166
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L1169
	move.l 12(%a4),%d4
	moveq #0,%d5
.L1168:
	addq.l #1,%d5
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #4628,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jne .L1168
.L1169:
	move.w %a2,%d4
	move.b %d4,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1166:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
.L1170:
	move.l (%a2),%d0
	move.l 14675972,%d4
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1170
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
	jeq .L1171
	moveq #3,%d0
	cmp.l %d6,%d0
	jeq .L1172
	subq.l #1,%d6
	jeq .L1173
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen7buttons
	lea (20,%sp),%sp
	tst.l %d7
	jne .L1502
	move.l #-2147483648,%d0
.L1174:
	cmp.l 180(%a4),%d0
	jeq .L1184
.L1182:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1182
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
	jls .L1503
.L1184:
	lea (12,%a4),%a0
	move.l %a0,96(%sp)
.L1183:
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
.L1202:
	move.l (%a5),%a3
	move.l 4(%a5),%d2
	cmp.l 76(%sp),%d7
	seq %d3
	neg.b %d3
	tst.b 80(%sp)
	jne .L1203
	and.b 84(%sp),%d3
	tst.l %d2
	jne .L1504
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
	jne .L1208
.L1209:
	addq.l #1,%d7
	addq.l #8,%a5
	moveq #15,%d0
	add.l %d0,58(%sp)
	addq.l #4,%a6
	moveq #4,%d1
	cmp.l %d7,%d1
	jne .L1202
	move.l 68(%sp),%a4
	move.b 54(%sp),%d7
	and.b #1,%d7
	move.b %d7,54(%sp)
	lea (200,%a4),%a3
	moveq #0,%d2
	move.l 92(%sp),%a6
	move.l %a4,%a5
.L1213:
	cmp.l 50(%sp),%d2
	jcc .L1351
	move.b (%a6,%d2.l),%d3
	cmp.b 64(%sp),%d3
	seq %d0
	neg.b %d0
	and.b 54(%sp),%d0
	move.w %d0,%a0
	and.l #255,%d3
	cmp.b #2,63(%sp)
	jeq .L1505
	move.w %a0,%d4
	tst.b %d4
	jeq .L1352
	move.l #768,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d5
.L1214:
	cmp.l (%a3),%d4
	jne .L1223
.L1240:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d6
	cmp.l %d2,%d6
	jne .L1213
.L1172:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (108,%sp),%sp
	rts
.L1342:
	moveq #0,%d6
	move.w #1,%a2
	jra .L1165
.L1171:
	move.l 2(%a3),%a5
	move.l 6(%a3),%d2
	move.l 10(%a3),54(%sp)
	moveq #5,%d6
	cmp.l 54(%sp),%d6
	jcs .L1506
	cmp.b #3,63(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,63(%sp)
	and.l #255,%d3
	move.l %d3,76(%sp)
	tst.l %d2
	jne .L1507
.L1346:
	move.l #-2147483648,%d1
.L1179:
	moveq #3,%d0
	move.l %d0,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d0
	not.b %d0
	clr.b %d7
.L1307:
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1310
.L1317:
	cmp.l 54(%sp),%a6
	jeq .L1172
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
	jne .L1508
	moveq #0,%d4
.L1304:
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
	jeq .L1317
	jra .L1310
.L1507:
	move.l %a5,%a0
	lea (%a5,%d2.l),%a1
	move.l %d2,%d1
.L1306:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a1,%a0
	jne .L1306
	bset #31,%d1
	moveq #3,%d0
	move.l %d0,50(%sp)
	sub.l %a6,%a6
	moveq #75,%d0
	not.b %d0
	clr.b %d7
	jra .L1307
.L1310:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1310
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
	jhi .L1317
	move.l %d1,(%a1)
	tst.b %d7
	jeq .L1311
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L1312
.L1315:
	cmp.w #0,%a6
	jeq .L1509
	move.l 40(%a4),%d1
	jeq .L1510
	moveq #2,%d4
	cmp.l %d1,%d4
	jcc .L1324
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
	jhi .L1238
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1238
	move.w 52(%sp),%d1
	subq.w #5,%d1
	move.w %d1,-(%sp)
	clr.w -(%sp)
	pea 6.w
	pea (%a0,%d0.l)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen4icon
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jcc .L1190
	move.l %d3,%a0
	move.b 1(%a0),%d4
	moveq #0,%d6
	move.b %d4,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1191
	subq.l #4,%d0
	cmp.l %d6,%d0
	jcs .L1194
	move.w %d6,%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1194
	tst.l %d2
	jne .L1511
	move.w #1,%a0
.L1326:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1317
.L1173:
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen7buttons
	move.l %d6,78(%sp)
	lea (20,%sp),%sp
	moveq #6,%d7
	cmp.l %d6,%d7
	jcs .L1512
	addq.b #1,%d3
	move.b %d3,80(%sp)
	lea (10,%a5),%a3
	moveq #3,%d7
	move.w #3,%a6
	clr.b 57(%sp)
	move.l %d6,50(%sp)
	move.l %a4,%d6
.L1177:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 50(%sp),%a0
	jcc .L1360
.L1513:
	move.l %d7,%d1
	subq.l #2,%d1
	move.l -10(%a3),%a4
	move.l -6(%a3),%d2
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d2
	jne .L1264
	tst.b %d0
	jne .L1265
	move.l #-2147483648,%d0
	moveq #3,%d5
	clr.b 57(%sp)
.L1263:
	move.w %d7,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l (%a1),%d0
	jne .L1276
.L1292:
	lea (11,%a6),%a6
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d7,%d0
	jeq .L1172
.L1493:
	move.l %d7,%a0
	subq.l #3,%a0
	cmp.l 50(%sp),%a0
	jcs .L1513
.L1360:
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
	jeq .L1292
.L1276:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1276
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
	jhi .L1292
	move.l %d0,(%a1)
	tst.b 57(%sp)
	jeq .L1514
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L1515
	moveq #5,%d5
.L1295:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jcc .L1190
	move.l 68(%sp),%a0
	move.b 1(%a0),%d3
	moveq #0,%d4
	move.b %d3,%d4
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1191
	subq.l #4,%d0
	cmp.l %d4,%d0
	jcs .L1194
	move.w %d4,%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1194
	tst.l %d2
	jne .L1516
	move.w #1,%a0
.L1298:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1531:
	lea (11,%a6),%a6
	addq.l #1,%d7
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d7,%d0
	jne .L1493
	jra .L1172
.L1264:
	cmp.b #32,(%a4)
	jeq .L1266
	tst.b %d0
	jeq .L1517
	cmp.b #3,63(%sp)
	jeq .L1518
	cmp.l 58(%sp),%d1
	jcs .L1281
	moveq #0,%d0
	clr.b 57(%sp)
.L1272:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d4
.L1274:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1274
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1273:
	moveq #4,%d5
.L1520:
	move.w %d7,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l (%a1),%d0
	jeq .L1292
	jra .L1276
.L1265:
	cmp.b #3,63(%sp)
	jeq .L1519
	cmp.l 58(%sp),%d1
	jcs .L1281
	move.l #-1073741824,%d0
	clr.b 57(%sp)
	moveq #4,%d5
	jra .L1520
.L1344:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1165
.L1343:
	move.w #3,%a2
	jra .L1165
.L1514:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L1295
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
.L1294:
	addq.l #1,%d4
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a4,%d3
	cmp.l %a5,%d4
	jne .L1294
	move.l 68(%sp),%a4
	jra .L1295
.L1311:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L1315
	move.l 50(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l 72(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l 12(%a4),%d3
	add.l %d0,%d3
	moveq #0,%d4
.L1319:
	addq.l #1,%d4
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jeq .L1315
	addq.l #1,%d4
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	cmp.l %d5,%d4
	jne .L1319
	jra .L1315
.L1506:
	moveq #5,%d4
	move.l %d4,54(%sp)
	cmp.b #3,63(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,63(%sp)
	and.l #255,%d3
	move.l %d3,76(%sp)
	tst.l %d2
	jeq .L1346
	jra .L1507
.L1512:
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
	jra .L1177
.L1502:
	move.l %a5,%a0
	lea (%a5,%d7.l),%a1
	move.l %d7,%d0
.L1181:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1181
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1182
	jra .L1184
.L1208:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1208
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
	jhi .L1209
	move.l %d1,(%a6)
	tst.b %d4
	jne .L1521
	tst.b %d3
	jeq .L1522
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L1254
.L1255:
	move.b #4,100(%sp)
.L1245:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jcc .L1190
	move.b 1(%a0),%d5
	moveq #0,%d6
	move.b %d5,%d6
	move.w %d6,%d3
	mulu.w #13,%d3
	move.l %d3,%d1
	addq.l #4,%d1
	cmp.l %d0,%d1
	jhi .L1191
	sub.l %d1,%d0
	cmp.l %d6,%d0
	jcs .L1194
	cmp.l %d3,%d0
	jcs .L1194
	tst.l %d2
	jne .L1523
	move.w #1,%a0
.L1246:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1209
.L1223:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1223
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
	jhi .L1240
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
	jeq .L1224
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L1225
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L1524
.L1226:
	cmp.l 50(%sp),%d2
	jcc .L1240
	move.l 36(%a5),%a0
	move.l 40(%a5),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1237
	moveq #0,%d1
	move.b 1(%a0),%d1
	mulu.w #68,%d1
	add.l 44(%a5),%d1
	mulu.w #400,%d3
	moveq #4,%d4
	or.l %d4,%d3
	add.l %d1,%d3
	cmp.l %d0,%d3
	jhi .L1238
	sub.l %d3,%d0
	cmp.l #399,%d0
	jls .L1238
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen4icon
	lea (16,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d6
	cmp.l %d2,%d6
	jne .L1213
	jra .L1172
.L1524:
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
.L1235:
	move.l %d6,%d2
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	and.l #7,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L1355
	move.w #1018,%d0
.L1236:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d7,14676056
	add.l %d4,%d5
	cmp.l %a4,%d6
	jne .L1235
	move.l 80(%sp),%d2
	jra .L1226
.L1225:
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
.L1232:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1354
	move.w #778,%d0
.L1233:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a4,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1232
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L1226
	jra .L1524
.L1518:
	cmp.l 76(%sp),%a0
	jeq .L1525
.L1280:
	move.l 58(%sp),%d3
	cmp.l %d3,%d1
	jls .L1283
	move.l %d1,%d3
.L1283:
	move.l %a3,%a1
	move.l 50(%sp),%d4
	move.b 80(%sp),%d5
.L1284:
	cmp.l %d1,%d3
	jeq .L1486
	cmp.l %d1,%d4
	jeq .L1286
	move.l 4(%a1),%d0
	jeq .L1485
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1486
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d5,%d1
	jne .L1284
	move.l #536870912,%d0
	move.b #1,57(%sp)
.L1271:
	tst.l %d2
	jne .L1272
	or.l #-1073741824,%d0
	moveq #4,%d5
	jra .L1520
.L1519:
	cmp.l 76(%sp),%a0
	jne .L1280
	move.l #-536870912,%d0
	move.b #1,57(%sp)
	moveq #4,%d5
	jra .L1520
.L1503:
	move.l %d0,180(%a4)
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L1185
.L1189:
	move.l %d7,-(%sp)
	move.l %a5,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1526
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
.L1187:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jcc .L1190
	move.l 80(%sp),%a0
	move.b 1(%a0),%d5
	moveq #0,%d4
	move.b %d5,%d4
	move.l %d4,68(%sp)
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1191
	subq.l #4,%d0
	cmp.l 68(%sp),%d0
	jcs .L1194
	move.w 70(%sp),%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1194
	tst.l %d7
	jeq .L1347
	move.l 80(%sp),%a0
	addq.l #4,%a0
	move.l %a0,100(%sp)
	move.l %a5,%d4
	add.l %d7,%d4
	tst.b %d5
	jeq .L1247
	move.b %d2,88(%sp)
	move.l %a4,96(%sp)
	move.l 80(%sp),%a4
	move.l %a3,80(%sp)
	move.l 100(%sp),%a3
.L1197:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1198
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a3,%d1.l),%d2
	lea (%a6,%d2.l),%a0
	cmp.l %a0,%d3
	jcs .L1483
	tst.b %d0
	jne .L1527
.L1200:
	addq.l #1,%a5
	lea 1(%a6,%d2.l),%a6
	cmp.l %d4,%a5
	jne .L1197
.L1483:
	move.b 88(%sp),%d2
	move.l 96(%sp),%a4
	move.l 80(%sp),%a3
	move.l %a6,%d0
	and.l #15,%d0
.L1195:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
.L1546:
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
	jra .L1202
.L1351:
	move.l #-2147483648,%d4
	moveq #0,%d3
	moveq #1,%d5
	sub.l %a0,%a0
	cmp.l (%a3),%d4
	jeq .L1240
	jra .L1223
.L1505:
	cmp.l 76(%sp),%d2
	seq %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L1528
	move.l %d3,%d4
	tst.b %d0
	jne .L1219
	or.l #-2147482880,%d4
	moveq #1,%d5
	cmp.l (%a3),%d4
	jeq .L1240
	jra .L1223
.L1352:
	move.l #256,%d4
	or.l %d3,%d4
	bset #31,%d4
	moveq #1,%d5
	jra .L1214
.L1355:
	move.w #778,%d0
	jra .L1236
.L1354:
	move.w #1018,%d0
	jra .L1233
.L1203:
	cmp.l 88(%sp),%d7
	seq %d4
	neg.b %d4
	and.b 84(%sp),%d3
	tst.l %d2
	jne .L1205
	moveq #0,%d0
.L1206:
	tst.b %d4
	jeq .L1350
	move.l #1073741824,%d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a6),%d1
	jeq .L1209
	jra .L1208
.L1528:
	move.l %d3,%d4
	tst.b %d0
	jeq .L1220
	or.w #256,%d4
.L1221:
	or.l #-2147482624,%d4
	moveq #2,%d5
.L1529:
	cmp.l (%a3),%d4
	jeq .L1240
	jra .L1223
.L1224:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L1226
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
.L1230:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d7,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d5,%d0
	jne .L1353
	move.w #778,%d0
.L1231:
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d3,14676056
	add.l %d2,%d6
	addq.l #1,%d7
	cmp.l %a4,%d7
	jne .L1230
	move.l 84(%sp),%d2
	move.l 92(%sp),%d3
	jra .L1226
.L1353:
	move.w #1018,%d0
	jra .L1231
.L1504:
	clr.b %d4
.L1205:
	move.l %a3,%a0
	lea (%a3,%d2.l),%a1
	move.l %d2,%d0
.L1207:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1206
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1207
	jra .L1206
.L1350:
	moveq #0,%d5
	move.l %d3,%d1
	moveq #29,%d6
	lsl.l %d6,%d1
	or.l %d5,%d1
	eor.l %d0,%d1
	bset #31,%d1
	cmp.l (%a6),%d1
	jeq .L1209
	jra .L1208
.L1220:
	or.l #-2147483392,%d4
	moveq #1,%d5
	cmp.l (%a3),%d4
	jeq .L1240
	jra .L1223
.L1219:
	or.w #768,%d4
	or.l #-2147482624,%d4
	moveq #2,%d5
	jra .L1529
.L1486:
	moveq #0,%d0
.L1485:
	clr.b 57(%sp)
	jra .L1271
.L1508:
	move.l %a5,%a0
	lea (%a5,%d1.l),%a1
	move.l %d1,%d4
.L1308:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jeq .L1304
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a1,%a0
	jne .L1308
	jra .L1304
.L1281:
	move.l %d7,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 50(%sp),%d4
	move.l 58(%sp),%d3
.L1285:
	move.l 4(%a0),%d0
	jeq .L1485
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1486
	cmp.l %d1,%d3
	jeq .L1486
	lea (10,%a0),%a0
	cmp.l %d1,%d4
	jeq .L1286
	addq.l #1,%d1
	jra .L1285
.L1517:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d0
.L1268:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a1,%a0
	jne .L1268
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
	jeq .L1292
	jra .L1276
.L1516:
	addq.l #4,%a0
	move.l %a0,84(%sp)
	add.l %a4,%d2
	tst.b %d3
	jeq .L1247
	move.w #6,%a5
	move.l %a3,88(%sp)
	move.l %a0,%a3
	move.l %d7,84(%sp)
	move.l %d2,%d7
	move.l %a6,92(%sp)
	move.l 68(%sp),%a6
	move.l %d6,68(%sp)
.L1299:
	move.b (%a4),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1300
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a3,%d1.l),%d2
	lea (%a5,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1487
	tst.b %d0
	jne .L1530
.L1302:
	addq.l #1,%a4
	lea 1(%a5,%d2.l),%a5
	cmp.l %d7,%a4
	jne .L1299
.L1532:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1531
.L1530:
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
	jne .L1299
	jra .L1532
.L1300:
	moveq #0,%d2
	move.b 4(%a6),%d2
	move.l %a5,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jls .L1302
.L1487:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1531
.L1266:
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d4
.L1269:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1269
	move.b 57(%sp),%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1533
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d5
	jra .L1520
.L1522:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L1255
	move.l 58(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 68(%sp),%a1
	move.l 12(%a1),%d4
	add.l %d0,%d4
	moveq #0,%d5
.L1259:
	move.l %d5,%d3
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1358
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1259
.L1543:
	move.b #4,100(%sp)
	jra .L1245
.L1521:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L1534
	move.b #1,100(%sp)
	jra .L1245
.L1509:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jcc .L1190
	move.l %d4,%a0
	move.b 1(%a0),%d3
	moveq #0,%d6
	move.b %d3,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L1191
	subq.l #4,%d0
	cmp.l %d6,%d0
	jcs .L1194
	move.w %d6,%d1
	mulu.w #13,%d1
	cmp.l %d0,%d1
	jhi .L1194
	tst.l %d2
	jne .L1535
	moveq #1,%d0
.L1332:
	move.l 28(%a4),%d3
	move.w %d3,%d2
	moveq #15,%d1
	lsr.w %d1,%d2
	add.w %d3,%d2
	asr.w #1,%d2
	cmp.w %d2,%d0
	jge .L1338
	move.w %d0,%d2
.L1338:
	move.l 20(%a4),%d4
	move.w %d4,%d0
	cmp.w #14,%d4
	jle .L1339
	moveq #15,%d4
.L1339:
	tst.w %d2
	jle .L1317
	cmp.w #3,%d0
	jle .L1317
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %d7,%d0
	move.w %d0,14676068
	move.w %a3,14676064
	move.w %a3,14676070
	tst.l %d6
	jeq .L1317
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
.L1340:
	move.l %d4,%d2
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	and.l #6,%d2
	addq.l #1,%d4
	tst.l %d2
	jne .L1375
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %a3,14676048
	move.l %d5,14676052
	move.w %d7,14676056
	add.l %d3,%d5
	cmp.l %d6,%d4
	jne .L1340
	jra .L1317
.L1511:
	addq.l #4,%a0
	move.l %a0,64(%sp)
	add.l %a5,%d2
	tst.b %d4
	jeq .L1247
	move.l %a5,%a3
	move.w #12,%a5
	move.l %d6,80(%sp)
	move.l %a6,58(%sp)
	move.l %d3,%a6
	move.l %a4,68(%sp)
	move.l %a0,%a4
.L1327:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L1328
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d3
	move.b (%a4,%d1.l),%d3
	lea (%a5,%d3.l),%a0
	cmp.w #304,%a0
	jhi .L1536
	tst.b %d0
	jne .L1537
.L1330:
	addq.l #1,%a3
	lea 1(%a5,%d3.l),%a5
	cmp.l %d2,%a3
	jne .L1327
.L1488:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1317
.L1537:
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
	jne .L1327
	jra .L1488
.L1328:
	moveq #0,%d3
	move.b 4(%a6),%d3
	move.l %a5,%d0
	add.l %d3,%d0
	cmp.l #304,%d0
	jhi .L1488
	addq.l #1,%a3
	lea 1(%a5,%d3.l),%a5
	cmp.l %d2,%a3
	jne .L1327
	jra .L1488
.L1523:
	move.l %a0,%d3
	add.l %d1,%d3
	add.l %a3,%d2
	tst.b %d5
	jeq .L1247
	move.w #6,%a4
	move.l %d7,104(%sp)
	move.l %a5,46(%sp)
	move.l %d3,%a5
.L1248:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L1249
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d3
	move.b (%a5,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.w #320,%a0
	jhi .L1484
	tst.b %d0
	jne .L1538
.L1251:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d2,%a3
	jne .L1248
.L1539:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1209
.L1538:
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
	jne .L1248
	jra .L1539
.L1249:
	moveq #0,%d3
	move.b (%a5),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l #320,%d0
	jls .L1251
.L1484:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1209
.L1525:
	move.l #536870912,%d0
	move.b #1,57(%sp)
	move.l %a4,%a0
	lea (%a4,%d2.l),%a1
	move.l %d2,%d4
	jra .L1274
.L1515:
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
.L1296:
	move.l %d5,%d3
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1369
	move.w #1018,%d0
.L1297:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #723,14676056
	add.l %a4,%d4
	cmp.l %a5,%d5
	jne .L1296
	move.l 68(%sp),%a4
	moveq #5,%d5
	jra .L1295
.L1312:
	move.l 50(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l 72(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l 12(%a4),%d4
	add.l %d0,%d4
	moveq #0,%d5
.L1320:
	move.l %d5,%d3
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1372
.L1540:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #723,14676056
	add.l %a3,%d4
	cmp.l %d6,%d5
	jeq .L1315
.L1498:
	move.l %d5,%d3
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jeq .L1540
.L1372:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #723,14676056
	add.l %a3,%d4
	cmp.l %d6,%d5
	jne .L1498
	jra .L1315
.L1533:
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
	jeq .L1292
	jra .L1276
.L1185:
	move.l 12(%a4),%d3
	moveq #0,%d4
.L1188:
	addq.l #1,%d4
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %a6,%d3
	cmp.l %d5,%d4
	jeq .L1189
	addq.l #1,%d4
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #778,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #788,14676056
	add.l %a6,%d3
	cmp.l %d5,%d4
	jne .L1188
	jra .L1189
.L1526:
	move.l #320,%d3
	clr.l 84(%sp)
	sub.l %a6,%a6
	jra .L1187
.L1527:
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
	jne .L1197
	jra .L1483
.L1535:
	move.l %d4,%d7
	addq.l #4,%d7
	move.l %a5,%d5
	add.l %d2,%d5
	tst.b %d3
	jeq .L1247
	move.w #6,%a3
	move.l %d6,68(%sp)
	move.l %a6,%d0
	move.l %d4,%a6
	move.l %a4,%d1
	move.l %d7,%a4
	move.l %d1,%d7
	move.l %d0,%d4
.L1333:
	move.b (%a5),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L1334
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L1490
	tst.b %d0
	jne .L1541
.L1336:
	addq.l #1,%a5
	lea 1(%a3,%d2.l),%a3
	cmp.l %d5,%a5
	jne .L1333
.L1490:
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
	jra .L1332
.L1541:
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
	jne .L1333
	jra .L1490
.L1534:
	move.l 58(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 68(%sp),%a1
	move.l 12(%a1),%d3
	add.l %d0,%d3
	moveq #0,%d4
.L1257:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1357
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %a4,%d3
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L1257
.L1544:
	move.b #1,100(%sp)
	jra .L1245
.L1254:
	move.l 58(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 68(%sp),%a1
	move.l 12(%a1),%d4
	add.l %d0,%d4
	moveq #0,%d5
.L1261:
	move.l %d5,%d3
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	and.l #7,%d3
	addq.l #1,%d5
	subq.l #1,%d3
	jeq .L1542
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1261
.L1545:
	move.b #4,100(%sp)
	jra .L1245
.L1369:
	move.w #778,%d0
	jra .L1297
.L1198:
	moveq #0,%d2
	move.b 4(%a4),%d2
	move.l %a6,%d0
	add.l %d2,%d0
	cmp.l %d0,%d3
	jcs .L1483
	addq.l #1,%a5
	lea 1(%a6,%d2.l),%a6
	cmp.l %d4,%a5
	jne .L1197
	jra .L1483
.L1334:
	moveq #0,%d2
	move.b 4(%a6),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jhi .L1490
	addq.l #1,%a5
	lea 1(%a3,%d2.l),%a3
	cmp.l %d5,%a5
	jne .L1333
	jra .L1490
.L1358:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1259
	jra .L1543
.L1357:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %a4,%d3
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L1257
	jra .L1544
.L1542:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #900,14676056
	add.l %a4,%d4
	cmp.l %d6,%d5
	jne .L1261
	jra .L1545
.L1375:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %a3,14676048
	move.l %d5,14676052
	move.w %d7,14676056
	add.l %d3,%d5
	cmp.l %d6,%d4
	jne .L1340
	jra .L1317
.L1347:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1546
.L1536:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1317
.L1247:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_10_llvm_12263141191633142999
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1238:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1324:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1510:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1194:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1286:
	pea g_anon_60f6be0070a06a64f97300aa68327897_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1237:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1191:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1190:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List4dark, @function
f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List4dark:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1548:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1549
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	move.w #0,(%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1549
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1549
	lea 8(%a3,%d0.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1549
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1549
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
	jcc .L1549
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1549
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1549
	lea 28(%a3,%d0.l),%a5
	move.w %d1,(%a5)
	lea (17,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1549
	lea 32(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (19,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1549
	lea 36(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (21,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1549
	lea 40(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (23,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1549
	lea 44(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (25,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1549
	lea 48(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (27,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1549
	lea 52(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (29,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1549
	lea 56(%a3,%d0.l),%a0
	move.w %a1,(%a0)
	lea (31,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1549
	lea 60(%a3,%d0.l),%a0
	move.w #20992,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1549:
	pea g_anon_60f6be0070a06a64f97300aa68327897_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List4dark, .-f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List4dark
	.section	.text.f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen4dark, @function
f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295,%a0
.L1557:
.L1558:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1558
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List4dark,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1561
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1561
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
	lea f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours,%a2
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
	jhi .L1561
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1561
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
.L1561:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen4dark, .-f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen4dark
	.section	.text.f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsh7R2XM2uRrI_8ami_game4playNtB11_4Play4show0EB13_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsh7R2XM2uRrI_8ami_game4playNtB11_4Play4show0EB13_, @function
f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsh7R2XM2uRrI_8ami_game4playNtB11_4Play4show0EB13_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1566:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1567
	move.b 2(%a1),%d0
	jeq .L1565
	moveq #0,%d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	moveq #0,%d0
.L1570:
	cmp.l %a3,%a0
	jhi .L1592
	jeq .L1572
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1574
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1572
	cmp.b #63,%d1
	jhi .L1577
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1577
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1574
	cmp.b %d3,%d1
	jeq .L1574
.L1577:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1570
	clr.b %d0
.L1568:
.L1565:
	movem.l (%sp)+,#7180
	rts
.L1574:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1565
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1572:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_2_llvm_12263141191633142999
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1592:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_4_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1567:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_1_llvm_12263141191633142999
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsh7R2XM2uRrI_8ami_game4playNtB11_4Play4show0EB13_, .-f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsh7R2XM2uRrI_8ami_game4playNtB11_4Play4show0EB13_
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L1594:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L1595
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L1595
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L1600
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
.L1595:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1600:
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
.L1602:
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
.L1603:
	move.l %a4,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.b %d0,%d2
	addq.l #8,%sp
	jeq .L1611
	tst.b 8(%a2)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a2,%d0.l),-66(%a5)
	jeq .L1608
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
	jne .L1608
	move.l -66(%a5),%a0
	move.l 32(%a0),%d3
	move.w %d3,%d0
.L1606:
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+2
	move.l %a4,%d0
	add.l %d0,%d0
	add.l %a4,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a0
	lea 72(%a0,%d0.l),%a4
	move.b (%a4),%d1
	cmp.b #2,%d1
	jeq .L1609
	cmp.l 2(%a4),%d3
	jeq .L1628
.L1609:
	move.w #2,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	tst.l -66(%a5)
	jeq .L1629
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
	jne .L1614
	move.l -66(%a5),%a0
	move.l 32(%a0),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	tst.l %d1
	jne .L1616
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
	jne .L1611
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
	jne .L1611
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
	jne .L1611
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
	jne .L1611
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
	jne .L1611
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
	jne .L1611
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
	jne .L1611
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
	jne .L1611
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
	jhi .L1611
	move.l %d0,%d1
	lsr.l #8,%d1
	move.w %d0,(%a4)
	move.l %d3,2(%a4)
.L1612:
	cmp.b #1,%d1
	jeq .L1630
.L1611:
	move.w #1,%a4
	subq.l #1,%d4
	jne .L1618
	clr.b 8(%a2)
	move.l 8(%a5),%a0
	clr.w %d3
	move.b 100(%a0),%d3
	clr.b %d2
.L1607:
	move.w %d3,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+14
	move.b %d2,%d0
	movem.l -100(%a5),#23612
	unlk %a5
	rts
.L1608:
	clr.w %d0
	moveq #0,%d3
	jra .L1606
.L1618:
	moveq #1,%d4
	jra .L1603
.L1614:
	move.w #0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
.L1616:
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
	jra .L1611
.L1628:
	move.w #2,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	cmp.b #1,%d1
	jne .L1611
	jra .L1630
.L1629:
	move.w #0,g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+4
	jra .L1611
.L1630:
	cmp.b 1(%a4),%d5
	jne .L1611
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
	movem.l #14374,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%a6
.L1632:
	move.l 42(%a2),%d2
	move.l 50(%a2),%d3
	move.l %d3,%d0
	and.l #511,%d0
	sne %d0
	ext.w %d0
	move.l %d3,%d1
	moveq #9,%d4
	lsr.l %d4,%d1
	move.l %d1,%a5
	sub.w %d0,%a5
	pea 11.w
	move.l %d2,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	moveq #11,%d1
	sub.l %d0,%d1
	cmp.l %a5,%d1
	jcc .L1633
	move.l %d1,%a5
.L1633:
	move.l %a5,46(%a2)
	move.l %a5,%d1
	moveq #9,%d0
	lsl.l %d0,%d1
	move.l %d3,%d0
	cmp.l %d3,%d1
	jcc .L1634
	move.l %d1,%d0
.L1634:
	move.l %d0,54(%a2)
	sub.l %d0,%d3
	move.l %d3,50(%a2)
	cmp.w #0,%a5
	jeq .L1635
	move.l 58(%a2),%a0
	moveq #1,%d0
	sub.l %a0,%d0
	moveq #1,%d3
	cmp.l %a0,%d3
	jcs .L1636
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 40(%sp),%a0
	move.l (%a0,%d0.l),%a0
	lea (512,%a0),%a0
	move.b 8(%a6),%d0
	move.b %d0,9(%a6)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a6,%d0.l),%a1
	move.w #2,28(%a1)
	clr.b 30(%a1)
	move.l %d2,%d0
	moveq #9,%d4
	lsl.l %d4,%d0
	move.l %d0,44(%a1)
	move.l %a0,40(%a1)
	move.l %d1,36(%a1)
	moveq #4,%d0
	move.l %d0,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
.L1635:
	add.l %a5,%d2
	move.l %d2,42(%a2)
	movem.l (%sp)+,#25628
	addq.l #4,%sp
	rts
.L1636:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask, .-f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step:
	lea (-40,%sp),%sp
	movem.l #15398,-(%sp)
	move.l 72(%sp),%a5
	move.b 87(%sp),%d0
	move.w %d0,%a6
.L1643:
	moveq #0,%d0
	move.b 101(%a5),%d0
	move.l %d0,-(%sp)
	move.l 80(%sp),-(%sp)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,(%a5)
	jeq .L1669
	lea (92,%a5),%a2
	move.l %a2,38(%sp)
	move.l 66(%a5),34(%sp)
	move.l 62(%a5),%d3
	move.l 34(%sp),%d2
	sub.l %d3,%d2
	move.l 46(%a5),%d4
	seq %d1
	neg.b %d1
	cmp.l #511,%d2
	jhi .L1645
	tst.b %d1
	jne .L1645
	move.b 70(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a0
	cmp.l 34(%sp),%d3
	sne %d0
	ext.w %d0
	ext.l %d0
	move.l %a0,%d5
	and.l %d5,%d0
	btst #0,%d0
	jne .L1645
	move.b 28(%a5),%d1
	move.w %a6,%d0
	tst.b %d0
	jne .L1651
	cmp.b #-2,%d1
	jeq .L1694
	move.l 58(%a5),30(%sp)
	moveq #1,%d5
	sub.l 30(%sp),%d5
	move.l %d5,42(%sp)
	moveq #1,%d0
	cmp.l 30(%sp),%d0
	jcs .L1655
	move.w 44(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),46(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1667:
	cmp.b #-1,%d1
	jeq .L1657
.L1658:
	move.l %d4,-(%sp)
	move.l 50(%sp),%a0
	pea 512(%a0)
	move.l 42(%a5),%d0
	sub.l %d4,%d0
	move.l %d0,-(%sp)
	move.l 88(%sp),-(%sp)
	jsr f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L1659
	cmp.b #-1,%d0
	jeq .L1657
.L1691:
	move.l 46(%a5),%d4
	move.w #768,%d2
.L1660:
	tst.l %d4
	jeq .L1665
	cmp.b #-2,28(%a5)
	jeq .L1695
.L1665:
	move.w #2,(%a5)
.L1642:
	move.w %d2,%d0
	movem.l (%sp)+,#25660
	lea (40,%sp),%sp
	rts
.L1645:
	move.l 58(%a5),%d0
	moveq #1,%d5
	cmp.l %d0,%d5
	jcs .L1647
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),%d0
	add.l %d3,%d0
	move.l %d0,34(%sp)
	move.l %d2,%a6
	cmp.l 80(%sp),%d2
	jhi .L1696
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 80(%sp),%d2
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jeq .L1697
.L1649:
	move.l 38(%a5),%d0
	lea (%a6,%d0.l),%a2
	move.l %a2,30(%sp)
	cmp.l %d0,%a2
	jcs .L1670
	cmp.l %a0,%a2
	jls .L1698
.L1670:
	move.w #768,%d2
	jra .L1660
.L1696:
	move.l 80(%sp),%a6
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 80(%sp),%d2
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jne .L1649
	jra .L1697
.L1669:
	move.w #-255,%d2
.L1644:
	move.w %d2,%d0
	movem.l (%sp)+,#25660
	lea (40,%sp),%sp
	rts
.L1697:
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	move.l %a1,-(%sp)
	move.l %a6,-(%sp)
	move.l 50(%sp),-(%sp)
	move.l %a5,-(%sp)
	lea (86,%sp),%a0
	jsr f__RNvMNtCsh62wMSosMgH_12ami_contract3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,63(%sp)
	jeq .L1691
	move.l 64(%sp),%a6
	move.l 62(%a5),%d3
.L1663:
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jeq .L1654
	move.l 46(%a5),%d4
	move.w #-255,%d2
	jra .L1660
.L1698:
	move.l %a6,-(%sp)
	move.l 38(%sp),-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l 42(%sp),38(%a5)
	lea (12,%sp),%sp
	jra .L1663
.L1695:
	move.l 76(%sp),%a2
	tst.b 9(%a2)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a2,%d0.l),%a1
	moveq #4,%d0
	move.l %d0,50(%sp)
	lea (50,%sp),%a0
	move.l 50(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.w #2,(%a5)
	jra .L1642
.L1651:
	move.l 58(%a5),30(%sp)
	moveq #1,%d5
	sub.l 30(%sp),%d5
	move.l %d5,42(%sp)
	moveq #1,%d0
	cmp.l 30(%sp),%d0
	jcs .L1655
	move.w %d5,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),46(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d1
	jne .L1667
	move.l 76(%sp),%a2
	tst.b 9(%a2)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a2,%d0.l),%a1
	moveq #4,%d1
	move.l %d1,54(%sp)
	lea (54,%sp),%a0
	move.l 54(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1658
.L1657:
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 34(%sp),%d4
	move.w 32(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	add.l (%a2,%d0.l),%d3
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l 54(%sp),%a0
	pea (%a0,%d4.l)
	jsr memcpy
	move.l %d4,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 54(%sp),58(%a5)
	move.l %a2,-(%sp)
	move.l 92(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsa66MD9CLCZT_11ami_machine5partsNtB5_4Load3ask
	lea (24,%sp),%sp
.L1654:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l (%sp)+,#25660
	lea (40,%sp),%sp
	rts
.L1694:
	move.l 76(%sp),%a2
	tst.b 9(%a2)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a2,%d0.l),%a1
	moveq #4,%d5
	move.l %d5,58(%sp)
	lea (58,%sp),%a0
	move.l 58(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1654
	move.l 58(%a5),30(%sp)
	moveq #1,%d5
	sub.l 30(%sp),%d5
	move.l %d5,42(%sp)
	moveq #1,%d0
	cmp.l 30(%sp),%d0
	jcs .L1655
	move.w 44(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),46(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 76(%sp),%a2
	tst.b 9(%a2)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a2,%d0.l),%a1
	moveq #4,%d1
	move.l %d1,54(%sp)
	lea (54,%sp),%a0
	move.l 54(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1658
	jra .L1657
.L1659:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d4
	jra .L1660
.L1647:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1655:
	pea g_anon_27068e5e3ccab825435a32bb7616de13_2
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1700:
	moveq #0,%d0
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
	jeq .L1710
	move.b %d0,7(%sp)
.L1704:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1702:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1710:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1706
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1705
	add.l %d0,%a0
	move.b #1,367(%a0)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1702
.L1706:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1705:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_46_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin:
	lea (-12,%sp),%sp
	movem.l #14384,-(%sp)
	move.l %a0,%a3
	move.l 36(%sp),%a2
	move.b 55(%sp),31(%sp)
.L1712:
	move.l 84(%a2),%a1
	move.l 88(%a2),%d1
	move.l 44(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %d1,%a0
	jhi .L1714
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L1714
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
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1717
	tst.b 23(%sp)
	sne %d0
	neg.b %d0
	move.b 31(%sp),%d1
	eor.b #1,%d1
	and.b %d0,%d1
	move.b %d1,23(%sp)
	jeq .L1718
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
.L1715:
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1717:
	moveq #2,%d0
	move.b %d0,(%a3)
	move.b %d4,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3100
	lea (12,%sp),%sp
	rts
.L1718:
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
	jra .L1715
.L1714:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5begin_llvm_2512525509664520934,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5begin_llvm_2512525509664520934, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5begin_llvm_2512525509664520934:
	link.w %a5,#-24
	movem.l #12346,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L1722:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a4
	move.l 94(%a4),-(%sp)
	move.l 90(%a4),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%a0
	move.b -6(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #5,%d1
	jeq .L1723
	cmp.b #10,%d1
	jeq .L1723
	sub.l %a1,%a1
.L1724:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L1725
	move.w %d2,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a4
	lea 110(%a4,%d0.l),%a3
	tst.l (%a3)
	jeq .L1768
.L1727:
	move.l 8(%a5),%a6
	move.b #1,366(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a4
	pea 24(%a4)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1732
.L1769:
	move.b -17(%a5),-23(%a5)
.L1733:
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L1723:
	move.b -2(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a1
	jeq .L1724
	move.l -16(%a5),%a0
	jra .L1724
.L1768:
	move.l %a0,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	cmp.b #8,%d1
	jeq .L1729
	cmp.b #9,%d1
	jeq .L1729
	move.l 12(%a5),%a4
	move.l 20(%a4),%a0
	move.l 16(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L1730
	move.l 12(%a5),%a4
	move.l 12(%a4),%d1
	lea (%a0,%d0.l),%a6
	move.l %a6,20(%a4)
	tst.l %d1
	jeq .L1730
.L1765:
	move.l %d1,%d0
	add.l %a0,%d0
.L1734:
	move.l %d0,(%a3)
.L1770:
	move.l 8(%a5),%a6
	move.b #1,366(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a4
	pea 24(%a4)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L1769
.L1732:
	move.l 8(%a5),%a6
	move.w #1,(%a6)
	move.l %d2,2(%a6)
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L1729:
	move.l 12(%a5),%a4
	move.l 8(%a4),%a0
	move.l 4(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L1735
	move.l 12(%a5),%a6
	move.l (%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,8(%a6)
	tst.l %d1
	jne .L1765
.L1735:
	move.l 12(%a5),%a4
	move.l 12(%a4),%d1
	cmp.l #2097151,%d1
	jhi .L1737
	move.l 20(%a4),%a0
	move.l 16(%a4),%d3
	sub.l %a0,%d3
	cmp.l %d0,%d3
	jcs .L1737
	add.l %a0,%d0
	move.l %d0,20(%a4)
	tst.l %d1
	jne .L1765
.L1737:
	add.l 8(%a5),%d2
	move.l %d2,%a0
	move.b #2,367(%a0)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L1730:
	move.l 12(%a5),%a6
	move.l 8(%a6),%a0
	move.l 4(%a6),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L1737
	move.l 12(%a5),%a4
	move.l (%a4),%d1
	add.l %a0,%d0
	move.l %d0,8(%a4)
	tst.l %d1
	jeq .L1737
	move.l %d1,%d0
	add.l %a0,%d0
	move.l %d0,(%a3)
	jra .L1770
.L1725:
	pea g_anon_60f6be0070a06a64f97300aa68327897_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5begin_llvm_2512525509664520934, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5begin_llvm_2512525509664520934
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-56(%a5)
.L1772:
	tst.w (%a2)
	jne .L1773
	move.l 90(%a2),-52(%a5)
	move.l 94(%a2),-48(%a5)
	moveq #9,%d0
	cmp.l -48(%a5),%d0
	jcc .L1774
	move.l -52(%a5),%a0
	move.b 9(%a0),%d0
	jne .L1821
.L1775:
	move.b 366(%a2),%d0
	and.b #1,%d0
	clr.b 366(%a2)
	tst.b %d0
	jne .L1822
.L1796:
.L1771:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L1821:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	lea (430,%a2),%a0
	move.l %a0,-60(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	clr.l -64(%a5)
.L1777:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L1823
.L1779:
	cmp.l %d2,%d1
	jeq .L1775
.L1778:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L1777
.L1784:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_20_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1823:
	tst.b -64(%a0)
	jne .L1779
	move.l %d2,-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1797
	cmp.b #9,%d0
	jne .L1824
	btst #0,108(%a2)
	jeq .L1798
	move.b -5(%a5),%d0
	cmp.b 109(%a2),%d0
	jeq .L1799
.L1798:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L1780:
	move.l -64(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L1782
	move.b 108(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 109(%a2),-35(%a5)
	move.l -60(%a5),%a0
	add.l -64(%a5),%a0
	move.l %a0,-60(%a5)
.L1783:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L1784
	move.l -60(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-60(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L1825
.L1785:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1783
.L1782:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 362(%a2),%d0
	jcs .L1771
	move.l %d2,-(%sp)
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5begin_llvm_2512525509664520934
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L1771
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L1794
	lea (%a2,%d2.l),%a0
	tst.b 367(%a0)
	jne .L1771
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
.L1791:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L1773:
	clr.l -(%sp)
	pea 1024.w
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L1771
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L1822:
	moveq #24,%d0
	add.l -56(%a5),%d0
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
.L1824:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L1780
.L1825:
	move.l -60(%a5),%a0
	tst.b -64(%a0)
	jne .L1785
	move.l -64(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L1800
	cmp.b #9,%d0
	jne .L1801
	tst.b -36(%a5)
	jeq .L1803
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L1826
.L1803:
	moveq #3,%d0
.L1788:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L1785
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L1783
	jra .L1782
.L1799:
	clr.l -40(%a5)
	jra .L1780
.L1826:
	moveq #0,%d0
.L1786:
	cmp.l -40(%a5),%d0
	jge .L1788
	move.l -64(%a5),%d2
	jra .L1788
.L1797:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L1780
.L1801:
	moveq #2,%d0
	jra .L1786
.L1800:
	moveq #1,%d0
	jra .L1786
.L1794:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_44
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1774:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle
	.section	.text.f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open,"ax",@progbits
	.align	2
	.type	f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open, @function
f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open:
	lea (-12,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 28(%sp),%a2
.L1828:
	moveq #3,%d0
	cmp.l 32(%sp),%d0
	jcc .L1829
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
	jeq .L1843
.L1838:
	move.l 24(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (12,%sp),%sp
	rts
.L1833:
.L1843:
	move.l 32(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1844
.L1831:
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L1838
	moveq #11,%d0
	cmp.l 32(%sp),%d0
	jcc .L1845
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
	jne .L1838
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.l %d0,12(%sp)
	move.w #32,%a0
	add.l %d0,%a0
	cmp.l 32(%sp),%a0
	jhi .L1838
	tst.l 12(%sp)
	jeq .L1839
	lea (32,%a2),%a1
	move.l %a1,8(%sp)
	move.l 12(%sp),%d2
	add.l %a1,%d2
	move.l %d2,16(%sp)
	move.l #-2128831035,%d0
.L1837:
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
	jne .L1837
.L1836:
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
	jne .L1838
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
.L1839:
	move.l #-2128831035,%d0
	jra .L1836
.L1845:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L1829:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_35
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L1844:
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
.L1847:
	tst.b 8(%a0)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a2
	cmp.w #0,%a2
	jeq .L1852
	move.l 12(%a5),%a0
	move.l (%a0),-28(%a5)
	move.l 4(%a0),-24(%a5)
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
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
	moveq #0,%d1
	move.b %d0,%d1
	move.l %d1,%a2
	cmp.b #28,%d0
	jeq .L1853
	moveq #29,%d0
	cmp.l %a2,%d0
	jeq .L1854
	cmp.w #0,%a2
	jne .L1849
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
	jeq .L1850
	move.l -12(%a5),%a2
.L1850:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %a2,2(%a0)
	move.l -36(%a5),%a2
	move.l -32(%a5),%a6
	unlk %a5
	rts
.L1851:
.L1852:
	clr.b %d1
	clr.b %d0
.L1848:
	move.l 8(%a5),%a0
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	move.w #2,(%a0)
.L1860:
	move.l -36(%a5),%a2
	move.l -32(%a5),%a6
	unlk %a5
	rts
.L1849:
	move.l 8(%a5),%a0
	clr.w (%a0)
	move.l -36(%a5),%a2
	move.l -32(%a5),%a6
	unlk %a5
	rts
.L1854:
	clr.b %d1
	moveq #29,%d0
	move.l 8(%a5),%a0
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	move.w #2,(%a0)
	jra .L1860
.L1853:
	moveq #1,%d1
	move.l 8(%a5),%a0
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	move.w #2,(%a0)
	jra .L1860
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest:
	link.w %a5,#-24
	movem.l #8242,-(%sp)
	move.l 16(%a5),%a2
.L1862:
	tst.b 8(%a2)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a2,%d0.l),%a3
	cmp.w #0,%a3
	jeq .L1863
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
.L1863:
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
	jhi .L1870
	tst.b %d0
	seq %d0
	ext.w %d0
	ext.l %d0
	and.l %d0,%d1
	btst #0,%d1
	jne .L1885
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	movem.l -40(%a5),#19460
	unlk %a5
	rts
.L1867:
.L1885:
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
	jne .L1886
	move.w -4(%a5),%d0
.L1870:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L1889:
	movem.l -40(%a5),#19460
	unlk %a5
	rts
.L1886:
	move.l -4(%a5),-24(%a5)
	pea 1.w
	move.l %a2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr (%a6)
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L1887
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.l %a3,%d2
	btst #0,%d2
	jeq .L1872
	tst.b %d1
	jeq .L1882
	cmp.l -24(%a5),%a0
	jhi .L1876
.L1882:
	moveq #0,%d0
	move.l 8(%a5),%a0
	move.w %a3,(%a0)
	move.l %d0,2(%a0)
	move.l -24(%a5),6(%a0)
.L1888:
	movem.l -40(%a5),#19460
	unlk %a5
	rts
.L1872:
	tst.b %d1
	jne .L1876
	moveq #0,%d0
	clr.l -24(%a5)
	move.l 8(%a5),%a0
	move.w %a3,(%a0)
	move.l %d0,2(%a0)
	move.l -24(%a5),6(%a0)
	jra .L1888
.L1887:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L1889
.L1876:
	move.w %d0,%a3
	move.l %a0,-24(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w %a3,(%a0)
	move.l %d0,2(%a0)
	move.l -24(%a5),6(%a0)
	jra .L1888
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest
	.section	.text.f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load, @function
f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load:
	link.w %a5,#-44
	movem.l #12322,-(%sp)
	move.l 8(%a5),%a2
.L1891:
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
	jeq .L1892
	move.l %a6,%d0
	btst #0,%d0
	jeq .L1931
	or.b %d3,%d2
	and.w #255,%d2
	or.w -18(%a5),%d2
	tst.w %d2
	jeq .L1897
.L1901:
	moveq #1,%d0
	cmp.w %a6,%d0
	seq %d2
	neg.b %d2
	move.b %d2,%d0
	move.l 16(%a5),%a0
	tst.b 8(%a0)
	jne .L1932
	move.l 16(%a5),%a0
	move.l (%a0),-44(%a5)
	jeq .L1902
	st %d3
.L1895:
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
.L1903:
	cmp.b #-1,%d3
	jeq .L1933
	move.b %d3,1(%a2)
	move.b %d2,2(%a2)
	moveq #1,%d0
.L1907:
	move.b %d0,(%a2)
	movem.l -60(%a5),#17420
	unlk %a5
	rts
.L1931:
	move.l 16(%a5),%a0
	move.b 8(%a0),%d2
	jeq .L1934
	move.l 16(%a5),%a0
	move.l 4(%a0),-44(%a5)
	jeq .L1896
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
	jra .L1903
.L1897:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L1901
	move.b -26(%a5),%d3
	move.b -25(%a5),%d2
.L1892:
	move.l 16(%a5),%a0
	tst.b 8(%a0)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),-44(%a5)
	jeq .L1903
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
	jra .L1903
.L1933:
	move.b %d2,%d0
	and.b #1,%d0
.L1902:
	tst.b %d0
	jne .L1935
.L1896:
	moveq #0,%d0
.L1908:
	move.l %d0,2(%a2)
	move.l -40(%a5),6(%a2)
	clr.b %d0
.L1936:
	move.b %d0,(%a2)
	movem.l -60(%a5),#17420
	unlk %a5
	rts
.L1932:
	move.l 16(%a5),%a0
	move.l 4(%a0),-44(%a5)
	jeq .L1902
	st %d3
	jra .L1895
.L1934:
	move.l (%a0),-44(%a5)
	jeq .L1896
	st %d3
	jra .L1895
.L1935:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RNvNtCsh62wMSosMgH_12ami_contract4disk4open
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L1910
	move.l -4(%a5),-40(%a5)
	move.l %d0,2(%a2)
	move.l -40(%a5),6(%a2)
	clr.b %d0
	jra .L1936
.L1910:
	clr.l -40(%a5)
	move.l %d0,2(%a2)
	move.l -40(%a5),6(%a2)
	clr.b %d0
	jra .L1936
	.size	f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load, .-f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L1938:
	move.w 18(%sp),%d1
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jeq .L1940
.L1943:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1949:
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jne .L1943
.L1940:
	add.l 12(%sp),%d1
	move.l %d1,%a0
	move.l 900(%a0),%a1
	cmp.l 20(%sp),%a1
	jeq .L1944
	cmp.w #0,%a1
	sne %d2
	neg.b %d2
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1941:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b %d2,%d0
	jne .L1949
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d3
	cmp.l %d1,%d3
	jne .L1941
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1944:
	moveq #1,%d0
.L1939:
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
.L1951:
	move.w %d4,%d0
	muls.w #110,%d0
	move.l 28(%sp),%a0
	add.l %d0,%a0
	move.l 896(%a0),20(%sp)
	move.l 28(%sp),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a3
.L1952:
	cmp.l %d2,%d4
	jeq .L1955
	tst.l (%a2)
	jne .L1963
.L1955:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1952
.L1964:
	clr.b %d3
.L1954:
.L1950:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L1963:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L1955
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1950
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1952
	jra .L1964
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
.L1966:
	move.w %d4,%d0
	muls.w #110,%d0
	lea (%a3,%d0.l),%a0
	move.l 896(%a0),%d5
	move.b 2250(%a3),%d0
	cmp.b #8,%d0
	jhi .L1967
	tst.b %d0
	jeq .L1968
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1970:
	cmp.b 12(%a0),%d3
	jeq .L1971
.L1972:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L1970
.L1968:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	moveq #0,%d2
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds,%a5
.L1974:
	cmp.l %d2,%d4
	jeq .L1976
	tst.l (%a2)
	jeq .L1976
	cmp.b #1,12(%a2)
	jeq .L1977
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L1976
.L1977:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L1976
	cmp.b 35(%sp),%d3
	jeq .L1997
.L1978:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L1965
.L1976:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1974
	clr.b %d0
.L1965:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1971:
	cmp.l 4(%a0),%d5
	jeq .L1972
	moveq #1,%d0
.L1973:
.L1998:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1997:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L1978
	cmp.b #7,%d0
	jeq .L1978
	moveq #1,%d0
	jra .L1998
.L1967:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5ready:
	subq.l #8,%sp
	move.l %a2,-(%sp)
.L2000:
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
	move.w .L2003(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&10
.L2003:
	.word .L2031-.L2003
	.word .L2011-.L2003
	.word .L2010-.L2003
	.word .L2009-.L2003
	.word .L2008-.L2003
	.word .L2007-.L2003
	.word .L2029-.L2003
	.word .L2005-.L2003
	.word .L2004-.L2003
	.word .L2002-.L2003
.L2023:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2005:
	cmp.w #0,%a1
	sne %d0
	neg.b %d0
	move.b %d0,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L2019:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b 8(%sp),%d0
	move.b %d0,7(%sp)
	jne .L2045
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2019
.L2031:
	moveq #1,%d0
.L2012:
.L1999:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2029:
	clr.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2004:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2007:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2002:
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
.L2011:
	cmp.w #0,%a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2010:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2046
	tst.b %d0
	jeq .L2031
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2018:
	cmp.l (%a0),%a1
	jeq .L2029
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2018
	moveq #1,%d0
	jra .L1999
.L2009:
	move.l 8(%sp),%a0
	cmp.w #2,(%a0)
	jeq .L2031
	move.l 8(%sp),%a0
	cmp.l 20(%a0),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2008:
	move.l 8(%sp),%a2
	cmp.b #2,59(%a2)
	jeq .L2031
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
.L2045:
	muls.w #110,%d1
	add.l #800,%d1
	add.l 16(%sp),%d1
	move.l %d1,8(%sp)
	move.l %d1,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2047
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2023
	jhi .L2024
	cmp.b #2,%d1
	jeq .L1999
.L2021:
	move.b 7(%sp),%d0
.L2048:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2024:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2021
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2047:
	clr.b 7(%sp)
	move.b 7(%sp),%d0
	jra .L2048
.L2046:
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
.L2050:
	lea (800,%a5),%a3
	move.w 30(%sp),%d0
	muls.w #110,%d0
	move.l 96(%a3,%d0.l),%d1
	lea (896,%a5),%a2
	move.l %a2,%a0
	moveq #0,%d2
.L2051:
	move.l (%a0),%d0
	jeq .L2052
	cmp.l %d1,%d0
	jeq .L2052
	cmp.b #1,12(%a0)
	jeq .L2072
.L2052:
	addq.l #1,%d2
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2051
.L2062:
	moveq #0,%d2
.L2053:
	move.b 2245(%a5),%d0
	cmp.b #7,%d0
	jhi .L2056
	and.l #255,%d0
	muls.w #74,%d0
	lea 16(%a5,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2064
	move.l 24(%a0),%d0
	cmp.l %d2,%d0
	jeq .L2057
	tst.l %d0
	jeq .L2057
.L2064:
	lea (18,%sp),%a0
.L2057:
	move.w #2,(%a0)
	movem.l (%sp)+,#11268
	addq.l #4,%sp
	rts
.L2072:
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2062
	muls.w #110,%d2
	move.l 96(%a3,%d2.l),%d2
	jeq .L2053
	sub.l %a3,%a3
.L2055:
	cmp.l 28(%sp),%a3
	jeq .L2059
	cmp.l (%a2),%d2
	jeq .L2060
.L2059:
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2055
	jra .L2053
.L2060:
	move.l %a3,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2055
	jra .L2053
.L2056:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_32
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
.L2074:
	moveq #23,%d0
	cmp.l %a1,%d0
	jcc .L2080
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
	jhi .L2077
	sub.l %d0,%a1
	moveq #3,%d1
	cmp.l %a1,%d1
	jcc .L2077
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
.L2080:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2077:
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
.L2082:
	moveq #17,%d0
	cmp.l 16(%sp),%d0
	jcc .L2088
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
	jhi .L2085
	move.l 16(%sp),%d2
	sub.l %d0,%d2
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L2085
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
.L2088:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2085:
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
.L2090:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2091
	move.b 1(%a5),%d3
	jne .L2101
	clr.b %d0
.L2092:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2101:
	moveq #0,%d6
	move.b %d3,%d6
	moveq #0,%d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb,%a2
.L2094:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2096
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2094
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2096:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2091:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2103:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2104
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
	jeq .L2111
	move.b -8(%a5),%d0
.L2107:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2104:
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
.L2111:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2107
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2113:
	moveq #0,%d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2114
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2115:
	cmp.l %d0,%a1
	jeq .L2126
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2127
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2120
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2120
	cmp.b %d2,%d4
	jeq .L2128
.L2121:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2115
.L2114:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_5
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2128:
	moveq #0,%d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2121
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
.L2127:
	clr.w %d0
	clr.w %d1
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2120:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2126:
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
.L2130:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2136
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
	jhi .L2133
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2133
	moveq #0,%d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2136:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2133:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2138:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2139
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2139
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2139:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, @function
f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2144:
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
	jhi .L2145
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2146:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2147
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2148:
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2147:
	move.w %d0,%d1
	lsl.w #4,%d1
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2145:
	lsl.w #4,%d2
	jra .L2146
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots, .-f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.w 18(%sp),6(%sp)
.L2152:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2160
	move.b %d0,%d2
	addq.b #1,%d2
.L2156:
	add.b %d1,%d0
	and.l #31,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 6(%sp),2260(%a1)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L2160:
	cmp.b #31,%d1
	jhi .L2161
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
.L2161:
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
.L2163:
	moveq #27,%d0
	cmp.l %d1,%d0
	jcc .L2169
	moveq #0,%d0
	move.b 26(%a0),%d0
	lsl.l #8,%d0
	or.b 27(%a0),%d0
	moveq #0,%d2
	move.b 59(%sp),%d2
	mulu.w #26,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2166
	sub.l %d0,%d1
	moveq #25,%d2
	cmp.l %d1,%d2
	jcc .L2166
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
.L2169:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2166:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4talk:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
.L2171:
	moveq #29,%d0
	cmp.l 12(%sp),%d0
	jcc .L2177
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
	jhi .L2174
	move.l 12(%sp),%a1
	sub.l %d1,%a1
	moveq #5,%d2
	cmp.l %a1,%d2
	jcc .L2174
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
.L2177:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2174:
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
.L2179:
	cmp.b #7,%d0
	jhi .L2180
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2178
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2178
	cmp.b #3,%d1
	jeq .L2187
.L2182:
.L2178:
	moveq #1,%d0
	rts
.L2187:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
.L2180:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_42
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2189:
	move.b 2250(%a2),%d4
	moveq #0,%d2
	move.b %d4,%d2
	jeq .L2190
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game5heard,%a4
.L2193:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	moveq #0,%d0
.L2194:
	cmp.l (%a0),%d1
	jne .L2206
	tst.b %d6
	jne .L2230
.L2206:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2194
.L2207:
	cmp.l %d2,%d3
	jeq .L2190
.L2227:
.L2192:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2193
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_22
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2230:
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
	jne .L2227
.L2190:
	moveq #3,%d5
	cmp.l 2328(%a2),%d5
	jcc .L2195
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2188
	and.l #255,%d3
	lea (672,%a2),%a1
	lsl.l #4,%d2
	add.l %a1,%d2
	lea (16,%a2),%a2
	moveq #0,%d0
.L2198:
	tst.b %d4
	jne .L2231
	clr.b %d1
.L2199:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2232
	cmp.w #2,(%a2)
	jeq .L2233
	moveq #1,%d1
.L2204:
	cmp.b 72(%a2),%d1
	jeq .L2205
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2205:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2198
.L2188:
	movem.l (%sp)+,#7420
	rts
.L2231:
	move.l %a1,%a0
.L2200:
	btst #0,14(%a0)
	jeq .L2202
	moveq #0,%d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2234
.L2202:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2200
	clr.b %d1
	jra .L2199
.L2233:
	cmp.b #2,59(%a2)
	jeq .L2204
	move.b 58(%a2),%d1
	jra .L2204
.L2234:
	moveq #2,%d1
	jra .L2199
.L2232:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2195:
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
.L2236:
	cmp.l %d1,%a0
	jls .L2237
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a0,%d2
	jcc .L2237
	move.b (%a1,%d1.l),%d0
	move.b (%a1,%d2.l),%d2
	move.l %d1,%d3
	addq.l #2,%d3
	cmp.l %a0,%d3
	jcc .L2237
	addq.l #3,%d1
	cmp.l %a0,%d1
	jcc .L2237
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
.L2237:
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
.L2242:
	move.l 84(%sp),%a0
	move.b 32(%a0),75(%sp)
	move.l 4(%a0),%a6
	jne .L2243
	cmp.w #0,%a6
	jeq .L2271
	move.l 84(%sp),%a0
	move.l (%a0),%a5
.L2255:
	move.l 84(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2257
.L2260:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2256:
.L2243:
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
.L2246:
	move.b 74(%sp),%d4
	addq.b #1,74(%sp)
	cmp.l %a0,%a6
	jls .L2247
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
	jne .L2272
.L2248:
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2246
.L2273:
.L2254:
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
	jeq .L2255
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2272:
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
.L2250:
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
	jeq .L2251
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
	jle .L2252
	cmp.l 46(%sp),%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2251:
	addq.l #4,%d6
	cmp.l 54(%sp),%d5
	jne .L2250
	move.l %d7,%a2
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2246
	jra .L2273
.L2252:
	cmp.l 46(%sp),%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2251
.L2257:
	move.l 84(%sp),%a1
	move.l 24(%a1),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4spot_llvm_15261421407149643492,%a3
	lea f__RNvNtCs1svuU70v26n_9ami_rules4walk4near,%a4
	move.w 76(%sp),%d6
	move.w 78(%sp),%d7
.L2258:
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
	jne .L2274
.L2259:
	addq.l #1,%d2
	addq.l #8,%a2
	cmp.l %d5,%d2
	jeq .L2260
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
	jeq .L2259
.L2274:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2247:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_1
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2271:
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
.L2276:
	move.l 28(%a0),46(%sp)
	jeq .L2285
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
.L2278:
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
	jeq .L2279
	cmp.l 68(%sp),%d5
	jeq .L2300
	jls .L2284
.L2279:
	tst.w 44(%sp)
	jeq .L2288
	cmp.l 50(%sp),%d5
	jeq .L2301
	jcc .L2284
.L2288:
	move.l %d5,50(%sp)
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
.L2282:
.L2284:
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2278
.L2302:
	move.l 88(%sp),%a2
	move.l 50(%sp),2(%a2)
	move.l 72(%sp),6(%a2)
	move.w 78(%sp),10(%a2)
	move.w 76(%sp),12(%a2)
.L2277:
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L2300:
	cmp.l 80(%sp),%d6
	jhi .L2279
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2278
	jra .L2302
.L2301:
	cmp.l 72(%sp),%d6
	jcc .L2284
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
	jra .L2284
.L2285:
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
.L2304:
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
	jlt .L2372
	move.l 54(%sp),%d1
.L2305:
	tst.l 66(%sp)
	jlt .L2373
	move.l 66(%sp),%d0
.L2306:
	move.l %d1,58(%sp)
	cmp.l %d1,%d0
	jls .L2307
	move.l %d0,58(%sp)
.L2307:
	moveq #3,%d1
	cmp.l 58(%sp),%d1
	jcs .L2308
.L2335:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2308:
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
	jeq .L2349
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2311
	move.w %d5,%d0
.L2311:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,50(%sp)
	cmp.w %d3,%d5
	jle .L2312
	move.w %d5,%d3
.L2312:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,88(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2313
	move.w %d4,%d0
.L2313:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,96(%sp)
	cmp.w %d2,%d4
	jle .L2314
	move.w %d4,%d2
.L2314:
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
.L2315:
	addq.b #1,86(%sp)
	cmp.l %a0,%a2
	jls .L2316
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
	jne .L2374
.L2317:
	move.l 62(%sp),%a0
	add.l 46(%sp),%a0
	move.b 87(%sp),%d0
	cmp.b 86(%sp),%d0
	jne .L2315
	moveq #32,%d1
	cmp.l 92(%sp),%d1
	jcs .L2340
	moveq #1,%d0
	cmp.l 92(%sp),%d0
	jcc .L2335
.L2310:
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
.L2336:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2337:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2343
.L2309:
.L2341:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2343
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2341
.L2343:
	cmp.l %d3,%d1
	jne .L2336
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
.L2338:
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jgt .L2375
.L2339:
	addq.l #4,%a2
	cmp.l %d4,%a2
	jeq .L2335
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jle .L2339
	jra .L2375
.L2373:
	move.l 74(%sp),%d0
	sub.l %a0,%d0
	jra .L2306
.L2372:
	move.l 70(%sp),%d1
	sub.l %a1,%d1
	jra .L2305
.L2349:
	moveq #2,%d0
	move.l %d0,92(%sp)
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
	jra .L2336
.L2374:
	move.w %d0,%d5
	clr.w %d0
	swap %d0
	move.l %d0,%a6
	move.l 62(%sp),%d6
	moveq #0,%d2
.L2319:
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
	jle .L2321
	move.w %d3,%d0
.L2321:
	move.w %d0,%a0
	cmp.l 50(%sp),%a0
	jlt .L2320
	move.w %d1,%d0
	cmp.w %d1,%d3
	jge .L2322
	move.w %d3,%d0
.L2322:
	move.w %d0,%a0
	cmp.l 88(%sp),%a0
	jgt .L2320
	move.w %d5,%d0
	cmp.w %d5,%d4
	jle .L2323
	move.w %d4,%d0
.L2323:
	move.w %d0,%a0
	cmp.l 96(%sp),%a0
	jlt .L2320
	move.w %d5,%d0
	cmp.w %d5,%d4
	jge .L2324
	move.w %d4,%d0
.L2324:
	move.w %d0,%a0
	cmp.l 124(%sp),%a0
	jgt .L2320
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
	jeq .L2325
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
	jlt .L2376
	move.l 112(%sp),%d1
	sub.l %d0,%d1
	move.l %d1,108(%sp)
	jmi .L2325
	cmp.l 128(%sp),%d1
	jgt .L2325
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
.L2344:
	tst.l %d1
	jlt .L2325
	cmp.l 128(%sp),%d1
	jhi .L2325
	cmp.l #65535,128(%sp)
	jhi .L2377
.L2331:
	moveq #31,%d0
	cmp.l 92(%sp),%d0
	jcs .L2333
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
.L2333:
	addq.l #1,92(%sp)
.L2325:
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
	jne .L2378
.L2320:
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2319
	jra .L2317
.L2378:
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
	jcs .L2330
	move.w 94(%sp),%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (132,%sp),%a0
	move.l %d0,(%a0,%d1.l)
.L2330:
	addq.l #1,92(%sp)
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2319
	jra .L2317
.L2375:
	add.l %d3,%d2
	move.l %d2,%d2
	jpl .L2379
	addq.l #1,%d2
.L2379:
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
	jne .L2339
.L2340:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2376:
	sub.l 112(%sp),%d0
	move.l %d0,108(%sp)
	move.l 120(%sp),%d0
	sub.l 116(%sp),%d0
	move.l %d0,128(%sp)
	tst.l 108(%sp)
	jlt .L2325
	cmp.l 108(%sp),%d0
	jlt .L2325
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
	jra .L2344
.L2377:
	move.l 128(%sp),%d0
	move.l 108(%sp),%d1
.L2332:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L2332
	move.l %d0,128(%sp)
	move.l %d1,108(%sp)
	jra .L2331
.L2316:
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
.L2381:
	move.l (%a2),(%a3)
	move.w 4(%a2),4(%a3)
	clr.w (%a2)
	move.w (%a3),%d0
	btst #0,%d0
	jne .L2380
	move.b 18(%a2),%d0
	cmp.b #-1,%d0
	jeq .L2395
	move.b 19(%a2),15(%sp)
	moveq #0,%d1
	move.b %d0,%d1
	move.l %d1,10(%sp)
	cmp.b 15(%sp),%d0
	jne .L2396
	st %d0
.L2386:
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
.L2388:
.L2382:
.L2380:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2395:
	move.w 6(%a2),%d0
	move.l 8(%a2),%d1
	clr.w 6(%a2)
	btst #0,%d0
	jeq .L2397
	move.w #1,(%a3)
	move.l %d1,2(%a3)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2396:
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
	jcc .L2389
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
	jra .L2380
.L2397:
	move.l 12(%a2),(%a3)
	move.w 16(%a2),4(%a3)
	clr.w 12(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2389:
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
.L2399:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2406
	move.b (%a2),%d3
	add.b 1(%a2),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2406
	tst.b %d3
	jeq .L2405
	clr.b %d1
	move.w #4,%a1
.L2403:
	cmp.l %a1,%d2
	jls .L2404
	addq.b #1,%d1
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea 2(%a1,%a0.l),%a1
	cmp.b %d3,%d1
	jne .L2403
.L2402:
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
.L2405:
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
.L2406:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2404:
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
.L2410:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2416
	moveq #0,%d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	moveq #0,%d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2413
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2413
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
.L2416:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2413:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor, .-f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
.L2418:
	moveq #0,%d0
	move.b 18(%a5),%d0
	moveq #0,%d1
	move.b 19(%a5),%d1
	tst.b %d0
	jeq .L2419
	cmp.b #2,%d0
	jeq .L2420
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4item
	lea (12,%sp),%sp
	st %d1
.L2422:
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
.L2420:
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
.L2419:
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
.L2427:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2435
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
	jhi .L2430
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2430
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
	jhi .L2432
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2432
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
.L2435:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2432:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_18
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2430:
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
.L2437:
	moveq #25,%d0
	cmp.l %d2,%d0
	jcc .L2443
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
	jhi .L2440
	sub.l %d0,%d2
	moveq #13,%d1
	cmp.l %d2,%d1
	jcc .L2440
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
.L2443:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2440:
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
.L2445:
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
	jcc .L2446
	move.l 8(%a5),%a0
	move.b (%a0,%d0.l),%d4
	jeq .L2464
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a0
	sub.l %d0,%a0
	move.l 8(%a5),%a1
	add.l %d0,%a1
	moveq #0,%d1
	clr.l -18(%a5)
	move.w %a2,%a2
.L2451:
	cmp.l %a0,%d1
	jcc .L2450
	moveq #1,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2450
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
	jcc .L2450
	moveq #3,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2450
	cmp.l %d2,%a2
	jle .L2453
	addq.l #1,-18(%a5)
	addq.l #4,%d1
	cmp.l -18(%a5),%d4
	jne .L2451
	add.l %d4,%d4
	move.l %d4,%a2
	lea -2(%a2,%d4.l),%a2
	move.l %a2,%d0
	cmp.l %a0,%a2
	jcc .L2450
	moveq #1,%d1
	or.l %d0,%d1
	cmp.l %a0,%d1
	jcc .L2450
	move.b (%a1,%a2.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2444:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2464:
	move.l #256,%d0
.L2447:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2453:
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l -18(%a5)
	jeq .L2444
	move.l %d1,%d3
	subq.l #4,%d3
	cmp.l %a0,%d3
	jcc .L2450
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a0,%d4
	jcc .L2450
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
	jcc .L2450
	moveq #1,%d4
	or.l %d1,%d4
	cmp.l %a0,%d4
	jcc .L2450
	cmp.l %d2,%d3
	jge .L2444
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
.L2450:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2446:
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
.L2466:
	cmp.b #7,%d1
	jhi .L2477
	and.l #255,%d1
	move.w %d1,%d2
	muls.w #74,%d2
	lea 16(%a0,%d2.l),%a1
	move.l %a1,-42(%a5)
	move.b 70(%a1),-38(%a5)
	move.b -38(%a5),%d2
	cmp.b 2246(%a0),%d2
	jeq .L2483
.L2477:
	clr.w -42(%a5)
.L2467:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2483:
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
	jlt .L2484
	asr.l #4,%d0
	move.l %d0,-38(%a5)
	moveq #0,%d0
	move.b -2(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d0
	jlt .L2485
.L2469:
	asr.l #4,%d0
	move.l -42(%a5),%a2
	move.w 60(%a2),%a1
	move.w -18(%a5),%a0
	move.w -34(%a5),%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2470
	tst.w -34(%a5)
	jlt .L2478
	cmp.w #-2047,-30(%a5)
	jge .L2472
	move.l #-32768,%d1
	sub.l %a0,%d1
	move.l %d1,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	move.l #-32768,-42(%a5)
.L2473:
	move.l %d1,%a1
	add.l %d1,%a1
	cmp.l -38(%a5),%a1
	jgt .L2480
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
.L2487:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2470:
	move.w -34(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-34(%a5)
.L2471:
	cmp.w #-2047,-30(%a5)
	jlt .L2479
.L2486:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
.L2474:
	move.l -42(%a5),%a2
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l -34(%a5),%d1
	sub.l %a1,%d1
	jpl .L2473
	move.l %a1,%d1
	sub.l -34(%a5),%d1
	jra .L2473
.L2485:
	moveq #15,%d2
	add.l %d2,%d0
	jra .L2469
.L2484:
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
	jge .L2469
	jra .L2485
.L2479:
	move.l #-32768,-42(%a5)
	jra .L2474
.L2478:
	move.l #-32768,-34(%a5)
	cmp.w #-2047,-30(%a5)
	jlt .L2479
	jra .L2486
.L2480:
	clr.w -42(%a5)
	move.l -38(%a5),%d1
	asr.l #4,%d1
	asr.l #4,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	jra .L2487
.L2472:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	jra .L2473
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene, @function
f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene:
	link.w %a5,#-56
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2489:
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
.L2490:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2556
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2495:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2533
	cmp.b #-1,%d0
	jeq .L2533
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2559
.L2493:
.L2533:
.L2494:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2495
.L2556:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2560
.L2496:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2561
	tst.b %d1
	jeq .L2507
	lea (1744,%a4),%a1
	and.l #255,%d1
	add.l %a1,%d1
	clr.b %d0
.L2505:
	addq.l #1,%a1
	cmp.b #31,%d0
	jhi .L2506
	and.l #255,%d0
	lea (%a3,%d0.l),%a0
	move.b -1(%a1),188(%a0)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2506:
	cmp.l %d1,%a1
	jne .L2505
.L2507:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2562
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2508:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2509:
	cmp.l %a0,%a1
	jeq .L2563
.L2513:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2564
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2513
.L2563:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2565
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2566
	tst.b %d3
	jne .L2567
.L2518:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2532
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
.L2564:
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
	jra .L2509
.L2532:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -96(%a5),#23804
	unlk %a5
	rts
.L2565:
	move.b -41(%a5),%d2
	btst #0,%d2
	jeq .L2568
.L2530:
	move.b #1,-41(%a5)
	jra .L2518
.L2560:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2496
	moveq #0,%d0
	move.b -2(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	add.l %d0,%a1
	lea 72(%a3,%d0.l),%a0
	move.l %d0,%d1
	moveq #64,%d2
	cmp.l %d0,%d2
	jhi .L2569
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
.L2500:
	addq.l #1,%d0
	cmp.l -40(%a5),%a0
	jeq .L2570
	btst #0,(%a2,%d0.l)
	jeq .L2571
	st %d1
.L2511:
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2500
.L2575:
	move.l %d2,%a3
	jra .L2496
.L2559:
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
	jhi .L2572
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
	jra .L2490
.L2568:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2523:
	tst.l (%a2)
	jne .L2573
.L2524:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2523
.L2574:
	clr.b -41(%a5)
	jra .L2518
.L2573:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2530
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2523
	jra .L2574
.L2567:
	lea (2196,%a4),%a2
	moveq #0,%d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2521:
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
	jhi .L2522
	and.l #255,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a0
	move.w -30(%a5),150(%a0)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2522:
	cmp.l %a2,%d3
	jne .L2521
	jra .L2518
.L2571:
	move.b (%a3,%d0.l),%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2500
	jra .L2575
.L2572:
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
	jra .L2490
.L2569:
	moveq #64,%d1
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
	jra .L2500
.L2561:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2570:
	pea g_anon_ea7ecabcadf471789c22426206d759f6_13_llvm_15261421407149643492
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2566:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2562:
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
.L2577:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2578
	cmp.w #2,%d0
	jeq .L2579
	tst.w %d0
	jne .L2580
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2594
.L2580:
	clr.b %d0
.L2587:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2579:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2580
	cmp.b #-1,%d0
	jeq .L2580
	and.w #7,%d2
	muls.w #74,%d2
	move.l -18(%a5),%a0
	cmp.b 86(%a0,%d2.l),%d0
	seq %d0
	neg.b %d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2578:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
.L2594:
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
	jhi .L2580
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2580
	moveq #0,%d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2595
	add.l -18(%a5),%d0
	move.l %d0,%a0
	move.b 608(%a0),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2595:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_11
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2597:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2598
	tst.b %d0
	jne .L2794
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2603
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2600:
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
	jhi .L2695
.L2796:
	tst.b %d1
	jeq .L2695
	move.l #67174399,%d0
.L2596:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2598:
	cmp.w #179,-84(%a5)
	jgt .L2692
	tst.b %d0
	jne .L2692
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2603
	tst.b -118(%a5)
	jne .L2692
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2692
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2795
	move.w #-1,-100(%a5)
.L2634:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2657
	btst #0,502(%a2)
	jeq .L2791
.L2657:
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
	jeq .L2791
	move.w -100(%a5),%d0
	lsr.w #8,%d0
	tst.b %d0
	jeq .L2659
	cmp.b #2,%d0
	jhi .L2660
.L2791:
	moveq #0,%d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2794:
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
	jls .L2796
.L2695:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2696
	tst.b %d0
	jeq .L2696
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2692:
	moveq #0,%d0
	not.w %d0
.L2601:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2696:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2697
	tst.b %d0
	jeq .L2697
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2697:
	tst.b -116(%a5)
	jeq .L2608
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2692
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2669
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2797
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2608:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2610
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2798
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2795:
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
	jls .L2694
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%a0
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2636
	moveq #64,%d1
.L2636:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (607,%a2),%a2
	move.l %a2,-92(%a5)
.L2637:
	and.l #255,%d1
	move.l %d1,%a1
.L2638:
	cmp.l %d0,%a1
	jeq .L2799
	move.l %d0,%d1
	addq.l #1,%d1
	move.l -92(%a5),%a2
	btst #0,(%a2,%d1.l)
	jeq .L2800
	cmp.l %a0,%d1
	jeq .L2635
	move.l %d1,%d0
	jra .L2638
.L2659:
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
	jlt .L2791
.L2660:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2694:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2635:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2642
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2634
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2644:
.L2645:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2646
	cmp.b -118(%a5),%d0
	jne .L2645
	jra .L2634
.L2610:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2614
	tst.b %d0
	jeq .L2614
	moveq #0,%d1
.L2612:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2603
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2661
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2646:
	cmp.b #7,-116(%a5)
	jhi .L2647
	moveq #0,%d0
	move.b -116(%a5),%d0
	move.w %d0,%d1
	muls.w #74,%d1
	move.l -110(%a5),%a2
	move.w 78(%a2,%d1.l),-98(%a5)
	move.w -94(%a5),%d2
	cmp.w -98(%a5),%d2
	jle .L2801
.L2651:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2652
	move.b -118(%a5),%d0
.L2652:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2645
	jra .L2634
.L2801:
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
	jeq .L2651
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2651
.L2800:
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
	jge .L2653
	cmp.w %d2,%d0
	jgt .L2653
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2653
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2653
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2653
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2653:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2655
	move.b -119(%a5),%d0
.L2655:
	and.l #255,%d0
	move.l %d0,%a0
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2656
	moveq #64,%d1
.L2656:
	cmp.l -122(%a5),%a0
	jeq .L2635
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	jra .L2638
.L2661:
	add.l 8(%a5),%a0
	move.l #256,%d0
	or.b 188(%a0),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2614:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2698
	tst.b %d0
	jeq .L2698
	moveq #1,%d1
	jra .L2612
.L2798:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2802
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2803:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2669:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2802:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2596
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2803
.L2797:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2672
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2673
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2674
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2675
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2698:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2699
	tst.b %d0
	jeq .L2699
	moveq #2,%d1
	jra .L2612
.L2672:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2699:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2700
	tst.b %d0
	jeq .L2700
	moveq #3,%d1
	jra .L2612
.L2673:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2700:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2701
	tst.b %d0
	jeq .L2701
	moveq #4,%d1
	jra .L2612
.L2674:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2701:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2702
	tst.b %d0
	jeq .L2702
	moveq #5,%d1
	jra .L2612
.L2675:
	move.l #393215,%d0
.L2604:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2702:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2703
	tst.b %d0
	jeq .L2703
	moveq #6,%d1
	jra .L2612
.L2703:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2704
	tst.b %d0
	jeq .L2704
	moveq #7,%d1
	jra .L2612
.L2704:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2705
	tst.b %d0
	jeq .L2705
	moveq #8,%d1
	jra .L2612
.L2705:
	tst.b -106(%a5)
	jeq .L2706
	tst.b %d0
	jeq .L2706
	moveq #9,%d1
	jra .L2612
.L2706:
	tst.b -118(%a5)
	jeq .L2707
	tst.b %d0
	jeq .L2707
	moveq #10,%d1
	jra .L2612
.L2707:
	tst.b -116(%a5)
	jeq .L2708
	tst.b %d0
	jeq .L2708
	moveq #11,%d1
	jra .L2612
.L2708:
	tst.b -114(%a5)
	jeq .L2709
	tst.b %d0
	jeq .L2709
	moveq #12,%d1
	jra .L2612
.L2709:
	tst.b -102(%a5)
	jeq .L2710
	tst.b %d0
	jeq .L2710
	moveq #13,%d1
	jra .L2612
.L2710:
	tst.b -96(%a5)
	jeq .L2711
	tst.b %d0
	jeq .L2711
	moveq #14,%d1
	jra .L2612
.L2711:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2712
	tst.b %d0
	jeq .L2712
	moveq #15,%d1
	jra .L2612
.L2712:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2642:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2603:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2647:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2799:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d4
.L2805:
	tst.l 68(%sp)
	jeq .L2804
	move.l 2240(%a1),%d3
	move.l 68(%sp),%d2
	add.l %a0,%d2
	move.l %d3,%d1
.L2813:
	addq.l #1,%a0
	cmp.l #1999,%d1
	jhi .L2814
	move.b -1(%a0),%d0
	cmp.b #32,%d0
	jcc .L2815
	moveq #32,%d0
.L2815:
	move.b %d0,(%a1,%d1.l)
	move.l 2240(%a1),%d1
	addq.l #1,%d1
	move.l %d1,2240(%a1)
.L2814:
	cmp.l %d2,%a0
	jne .L2813
	cmp.l %d1,%d3
	jcc .L2804
	move.l 2244(%a1),%d0
	moveq #39,%d2
	cmp.l %d0,%d2
	jcs .L2804
	move.l 60(%sp),%d6
	subq.l #4,%d6
	cmp.l #2000,%d1
	jhi .L2817
	move.l %d1,%a3
	sub.l %d3,%a3
	lea (%a1,%d3.l),%a0
	moveq #1,%d2
	cmp.l 60(%sp),%d2
	jcc .L2809
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	moveq #3,%d2
	cmp.l 60(%sp),%d2
	jcc .L2810
	cmp.l %d6,%d5
	jhi .L2818
.L2812:
	mulu.w #13,%d5
	cmp.l %d6,%d5
	jhi .L2818
	tst.b %d7
	jne .L2819
	cmp.w #0,%a3
	jne .L2843
.L2832:
	move.w #1,%a3
.L2820:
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
	jls .L2804
	moveq #39,%d3
	cmp.l %d0,%d3
	jcs .L2804
.L2816:
	cmp.l #2000,%d1
	jhi .L2817
	move.l %d1,%a3
	sub.l %d2,%a3
	lea (%a1,%d2.l),%a0
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	cmp.l %d6,%d5
	jhi .L2818
	move.l %d2,%d3
	jra .L2812
.L2804:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L2819:
	cmp.w #0,%a3
	jeq .L2832
	add.l %a1,%d1
	move.l %d1,40(%sp)
	moveq #0,%d2
	clr.l 44(%sp)
	sub.l %a4,%a4
.L2823:
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jhi .L2824
.L2845:
	lea (4,%a2),%a5
.L2825:
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jhi .L2844
.L2826:
	addq.l #1,%a0
	addq.l #1,%a4
	cmp.l 40(%sp),%a0
	jeq .L2820
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jls .L2845
.L2824:
	and.l #255,%d1
	lea 4(%a2,%d1.l),%a5
	cmp.b #32,%d5
	jne .L2825
	move.l %a4,44(%sp)
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jls .L2826
.L2844:
	tst.l 44(%sp)
	jne .L2827
	move.l %a4,44(%sp)
.L2827:
	move.l 44(%sp),%a3
	cmp.w #0,%a3
	jne .L2820
	move.w #1,%a3
	jra .L2820
.L2817:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2843:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2818:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2810:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2809:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCsh7R2XM2uRrI_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCsh7R2XM2uRrI_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, @function
f__RINvNtCsh7R2XM2uRrI_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 31(%sp),18(%sp)
	move.b 35(%sp),19(%sp)
.L2847:
	moveq #0,%d0
	move.b 27(%sp),%d0
	add.l %d0,%d0
	move.w .L2850(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L2850:
	.word .L2846-.L2850
	.word .L2856-.L2850
	.word .L2855-.L2850
	.word .L2854-.L2850
	.word .L2853-.L2850
	.word .L2852-.L2850
	.word .L2846-.L2850
	.word .L2851-.L2850
	.word .L2846-.L2850
.L2849:
.L2846:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L2852:
	pea 201.w
	pea 45.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_30_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_31_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_32_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_33_llvm_2512525509664520934,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
.L2851:
	pea 200.w
	pea 11.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_34_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_14_llvm_2512525509664520934,36(%sp)
.L2868:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
.L2856:
	pea 255.w
	pea 29.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_8_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 255.w
	pea 37.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_9_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	tst.b 18(%sp)
	jeq .L2867
	pea 203.w
	pea 20.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_11_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_12_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L2860:
	pea 206.w
	pea 11.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L2869:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_14_llvm_2512525509664520934,36(%sp)
	jra .L2868
.L2855:
	pea 201.w
	pea 16.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_15_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_16_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_17_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L2861
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_19_llvm_2512525509664520934,%d0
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
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_12_llvm_2512525509664520934,36(%sp)
.L2870:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
.L2854:
	pea 255.w
	pea 39.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_21_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_22_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_23_llvm_2512525509664520934,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
.L2853:
	pea 201.w
	pea 43.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_24_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_25_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_26_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_27_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_28_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_29_llvm_2512525509664520934,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add
.L2867:
	pea 200.w
	pea 5.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_10_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L2869
.L2861:
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_18_llvm_2512525509664520934,%d0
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
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_12_llvm_2512525509664520934,36(%sp)
	jra .L2870
	.size	f__RINvNtCsh7R2XM2uRrI_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_, .-f__RINvNtCsh7R2XM2uRrI_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open:
	link.w %a5,#-540
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L2872:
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
	jne .L2985
.L2874:
	movem.l -580(%a5),#23804
	unlk %a5
	rts
.L2985:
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
	jsr f__RINvNtCsh7R2XM2uRrI_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L2875
	cmp.b #8,%d2
	jne .L2874
	pea 255.w
	pea 18.w
	pea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_21
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	lea (24,%sp),%sp
	moveq #2,%d0
	cmp.l 40(%a4),%d0
	jcc .L2876
	move.l 36(%a4),%a0
	move.b 2(%a0),%d4
	jeq .L2874
	and.l #255,%d4
	moveq #0,%d2
	lea f__RNvMs_NtCsh62wMSosMgH_12ami_contract5panelNtB4_8Pictures8language,%a2
.L2879:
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
	jeq .L2874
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
	jne .L2879
	jra .L2874
.L2875:
	lea g__RNvNtCsh7R2XM2uRrI_8ami_game5check5RIGHT,%a2
	sub.l %a6,%a6
	clr.l -504(%a5)
.L2880:
	pea 14.w
	move.l %a6,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game5check5ASKED,%a0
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
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game5check5ASKED,%a0
	move.l (%a0),%d2
	tst.l %d2
	jeq .L2948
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
	jne .L2882
	moveq #-1,%d5
	cmp.l %d2,%d5
	jne .L2882
	move.l %d4,%d0
	add.l %d3,%d0
	lsl.l #5,%d4
	sub.l %d0,%d4
	moveq #1,%d0
	move.l %d0,-540(%a5)
	clr.l -536(%a5)
.L2883:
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
	jmi .L2888
.L2994:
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
	jlt .L2890
.L2995:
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
	jne .L2880
.L2996:
	moveq #0,%d3
	clr.l -536(%a5)
	move.l #memset,%d4
	lea (-160,%a5),%a0
	move.l %a0,-532(%a5)
	move.l %a4,-508(%a5)
.L2892:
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
.L2893:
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
.L2894:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L2894
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l #160,%d0
	jhi .L2896
	cmp.l %d6,%d0
	jcs .L2896
	cmp.l -524(%a5),%d2
	jhi .L2986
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
.L2899:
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
	jne .L2900
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L2899
.L2901:
	cmp.w #160,%a6
	jhi .L2987
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L2988
.L2903:
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L2893
.L2998:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L2892
	move.l -508(%a5),%a4
	move.l -536(%a5),%d0
	add.l -504(%a5),%d0
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+220
	lea stack,%a0
	moveq #0,%d0
.L2895:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L2989
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L2895
	move.w #10240,%d0
.L2908:
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a2
	move.l 4(%a2),%d0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25,%a0
	moveq #0,%d1
.L2909:
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jne .L2910
.L2915:
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2990
.L2911:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2924
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	move.l 16(%a2),%d0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 20(%a2),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_27,%a0
	moveq #0,%d1
.L2917:
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L2918
.L2923:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2991
.L2919:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2924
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
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a2
	move.w 168(%a2),%d3
	move.w 152(%a2),%d1
	clr.l -260(%a5)
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_28,%a1
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_28+38,%d4
	lea (24,%sp),%sp
	moveq #0,%d0
.L2925:
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L2926
	lea (%a5,%d0.l),%a0
	move.b (%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2926:
	addq.l #1,%a1
	cmp.l %d4,%a1
	jne .L2925
	tst.w %d1
	jne .L2927
	moveq #1,%d1
.L2927:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	mulu.w #50,%d3
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L2924
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w 184(%a2),%d1
	move.w g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+226,%d0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_29,%a0
	moveq #0,%d1
.L2928:
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L2929
.L2934:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2992
.L2930:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2924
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
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5count
	move.w g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+222,%a0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_33,-352(%a5)
	moveq #14,%d7
	move.l %d7,-348(%a5)
	moveq #0,%d0
	move.w %a0,%d0
	move.l %d0,-344(%a5)
	clr.l -260(%a5)
	lea (-376,%a5),%a2
	lea (36,%a2),%a6
	lea (28,%sp),%sp
.L2935:
	move.l 4(%a2),%d0
	jne .L2936
.L2940:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	lea (12,%a2),%a2
	addq.l #8,%sp
	cmp.l %a2,%a6
	jne .L2935
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L2924
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+220,%d1
	move.w g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+224,%d0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_34,%a0
	moveq #0,%d1
.L2941:
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L2942
.L2947:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L2993
.L2943:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L2924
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
.L2948:
	clr.l -540(%a5)
	moveq #0,%d4
	moveq #32,%d7
	move.l %d7,-536(%a5)
.L2881:
	tst.l %d3
	jne .L2883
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
	jpl .L2994
.L2888:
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
	jge .L2995
.L2890:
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
	jne .L2880
	jra .L2996
.L2882:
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
	jeq .L2884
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
	jeq .L2885
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w %d3,%a0
	move.l %a0,-(%sp)
	jsr __modsi3
	addq.l #8,%sp
	add.l %d0,%d5
.L2885:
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
	jra .L2881
.L2884:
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
	jra .L2881
.L2988:
	move.l %a3,%d1
	add.l %d3,%d1
.L2904:
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jne .L2997
.L2905:
	addq.l #1,%a3
	cmp.l %d1,%a3
	jeq .L2903
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jeq .L2905
.L2997:
	addq.l #1,-536(%a5)
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L2893
	jra .L2998
.L2900:
	addq.l #1,-536(%a5)
	jra .L2901
.L2989:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a2
	move.l 4(%a2),%d0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25,%a0
	moveq #0,%d1
	jra .L2909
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
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2911
.L2990:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jeq .L2915
	jra .L2910
.L2918:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2921:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L2922
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2922:
	cmp.l %d1,%a0
	jne .L2921
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2919
.L2991:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L2923
	jra .L2918
.L2929:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2932:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L2933
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2933:
	cmp.l %d1,%a0
	jne .L2932
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2930
.L2992:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L2934
	jra .L2929
.L2936:
	move.l (%a2),%a1
	move.l %a1,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2938:
	addq.l #1,%a1
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L2939
	lea (%a5,%d0.l),%a0
	move.b -1(%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2939:
	cmp.l %d1,%a1
	jne .L2938
	jra .L2940
.L2942:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L2945:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L2946
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L2946:
	cmp.l %d1,%a0
	jne .L2945
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L2943
.L2993:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L2947
	jra .L2942
.L2987:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_52
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L2986:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L2896:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCs38epWEE32N0_4core5slice5indexNtB5_10RangeError6report
.L2876:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L2924:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	.section	.text.f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, @function
f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L3000:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L3002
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
	jcc .L3002
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L3002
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
	jcc .L3002
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L3002
	moveq #0,%d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L3006
	cmp.l %a1,%d1
	jcs .L3006
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L3002:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3006:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text, .-f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L3010:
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
	jeq .L3011
	moveq #0,%d4
	move.b %d2,%d4
.L3015:
	tst.l %d1
	jne .L3050
.L3017:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L3027:
.L3050:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L3013:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L3051
.L3014:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L3017
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L3014
.L3051:
	sub.l %a1,%d1
	add.l %a1,%d3
	subq.l #1,%d4
	jne .L3015
.L3016:
.L3011:
	tst.l %d1
	jne .L3052
	tst.l %d3
	jeq .L3017
	move.w #60,10(%a2)
.L3023:
	move.b %d2,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L3052:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L3020:
	cmp.b #12,(%a0)
	jeq .L3025
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d0,%a0
	jne .L3020
	move.l %d1,%a1
.L3021:
.L3025:
	tst.l %d3
	jeq .L3017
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
	jls .L3028
	moveq #60,%d0
.L3028:
	move.w %d0,10(%a2)
	jne .L3023
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5label, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L3054:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3055
	cmp.w #2,%d0
	jeq .L3056
	tst.w %d0
	jne .L3059
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L3058:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L3057:
	unlk %a5
	rts
.L3056:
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
	jra .L3057
.L3059:
	moveq #1,%d0
	moveq #0,%d1
	unlk %a5
	rts
.L3055:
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
	jra .L3057
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5label, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5order, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L3063:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L3064
	tst.b -154(%a5)
	jne .L3159
.L3064:
	btst #0,500(%a2)
	jne .L3160
	cmp.w #-1,%d3
	jeq .L3078
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3092
	cmp.w #2,%d0
	jeq .L3093
	tst.w %d0
	jne .L3094
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3161
.L3095:
	cmp.b #-1,%d2
	jeq .L3102
	and.l #255,%d2
.L3098:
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
	jeq .L3113
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3100:
	moveq #0,%d1
.L3104:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3105
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3105:
	cmp.l %d0,%a0
	jne .L3104
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3106
	lea -84(%a5,%d1.l),%a0
.L3103:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3106:
	tst.l -178(%a5)
	jeq .L3078
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3108:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3109
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3109:
	cmp.l -190(%a5),%d0
	jne .L3108
.L3078:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3160:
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
	jne .L3162
	lea (-84,%a5),%a0
.L3068:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3088:
	tst.l -178(%a5)
	jeq .L3078
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3090:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3091
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3091:
	cmp.l -190(%a5),%d0
	jne .L3090
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3159:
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
	jne .L3163
	lea (-84,%a5),%a0
.L3065:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3073:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L3074
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3076:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3077
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3077:
	cmp.l %d0,%a0
	jne .L3076
.L3074:
	cmp.w -180(%a5),%d3
	jeq .L3078
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3079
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
	jne .L3156
.L3080:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3083
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3083:
	tst.l -178(%a5)
	jeq .L3078
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3084:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3085
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3085:
	cmp.l -190(%a5),%d0
	jne .L3084
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3162:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d1
.L3086:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3087
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3087:
	cmp.l %d0,%a0
	jne .L3086
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3088
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3088
.L3093:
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
	jra .L3095
.L3079:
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
	jeq .L3083
.L3156:
	move.l %d0,%a0
	add.l %d1,%d0
.L3081:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3082
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3082:
	cmp.l %a0,%d0
	jne .L3081
	jra .L3080
.L3113:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3106
.L3092:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L3102
	move.b -151(%a5),%d2
	jra .L3095
.L3102:
	moveq #0,%d2
	jra .L3098
.L3161:
	cmp.b #-1,%d2
	jeq .L3094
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
	jne .L3098
.L3094:
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_24,%a0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_24+5,%d0
	moveq #0,%d1
	jra .L3104
.L3163:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d2
.L3071:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3072
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3072:
	cmp.l %d0,%a0
	jne .L3071
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3073
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L3073
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5order, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a3
	move.b 63(%sp),%d5
	move.w 66(%sp),%a6
.L3165:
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
	jeq .L3166
	and.l #255,%d3
	lea (684,%a3),%a2
	moveq #1,%d2
	moveq #0,%d4
	lea memmove,%a4
.L3167:
	cmp.b (%a2),%d5
	jeq .L3169
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3170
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
.L3169:
	cmp.l %d3,%d2
	jeq .L3187
.L3168:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3167
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_1_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3166:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3184
	moveq #60,%d0
	move.l #672,%d3
.L3175:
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
.L3187:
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
	jeq .L3171
.L3184:
	move.l %d0,%d2
	add.l %d1,%d2
	move.l %d0,%a0
	sub.l %a1,%a1
.L3172:
	cmp.b #12,(%a0)
	jeq .L3171
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d2,%a0
	jne .L3172
	move.l %d1,%a1
.L3171:
	cmp.b #7,%d3
	jhi .L3173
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
	jls .L3175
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
.L3173:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_34
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3170:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_2_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7picture, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7picture:
	link.w %a5,#-1204
	movem.l #16186,-(%sp)
.L3189:
	lea (-336,%a5),%a4
	move.l %a5,-1196(%a5)
	move.l %a4,%a0
.L3190:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1196(%a5),%a0
	jne .L3190
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L3191
	btst #0,834(%a2)
	jne .L3869
	moveq #15,%d0
	move.l 8(%a5),%a2
	cmp.l 562(%a2),%d0
	jcc .L3199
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
.L3548:
	move.l 8(%a5),%a2
	move.w 598(%a2),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a2)
	jeq .L3595
	move.b 839(%a2),%d0
.L3224:
	move.l 8(%a5),%a2
	move.b %d0,221(%a2)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a2),%d1
	cmp.b #4,%d1
	jhi .L3195
	tst.b %d1
	jeq .L3231
	move.w #18,%a1
	add.l 8(%a5),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
	move.l 8(%a5),%d2
.L3229:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3554
	and.l #255,%d0
	lsl.l #4,%d0
	add.l #368,%d0
	move.l %d2,%a2
	add.l %d0,%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1020(%a5)
	move.l 8(%a2),-1016(%a5)
	move.l 12(%a2),-1012(%a5)
.L3230:
	move.l %d0,(%a0)
	move.l -1020(%a5),4(%a0)
	move.l -1016(%a5),8(%a0)
	move.l -1012(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3229
.L3231:
	moveq #24,%d0
	cmp.l %d7,%d0
	jcs .L3870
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
.L3232:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3232
	move.l %d0,-1092(%a5)
	move.l %a0,-1062(%a5)
	move.l 8(%a5),%a2
	move.l 274(%a2),-1160(%a5)
	move.l -1160(%a5),%a4
	move.l 4252(%a4),%d2
	jne .L3233
	move.l -762(%a5),%a4
	moveq #4,%d0
	cmp.l %a4,%d0
	jcc .L3234
	move.l -766(%a5),%a3
	move.b 4(%a3),%d0
	jne .L3871
.L3233:
	move.l -1160(%a5),%a2
	clr.l 3608(%a2)
	move.l -770(%a5),%a4
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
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
	jhi .L3195
	cmp.b #1,%d0
	jls .L3872
	move.l %a5,%d6
	add.l #-930,%d6
	move.l %d6,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3248:
	move.l %d5,%a0
	move.l %d4,%d3
.L3249:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3250
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3250
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3253
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3249
.L3253:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3248
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	move.l %d0,-1124(%a5)
	move.l -1160(%a5),%a2
	move.l 4252(%a2),-1172(%a5)
	jne .L3255
.L3555:
	move.l %d6,%a6
	lea (4,%a6),%a3
.L3254:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l -1160(%a5),-(%sp)
	lea f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1124(%a5),%a3
	jeq .L3259
	move.l -1160(%a5),%d2
	move.l -1124(%a5),%d3
.L3260:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l %d3,%a3
	jne .L3260
.L3259:
	move.l 8(%a5),%a2
	lea (244,%a2),%a2
	move.l %a2,-1140(%a5)
	move.b 70(%a4),-1176(%a5)
	cmp.b #4,-1176(%a5)
	jhi .L3195
.L3257:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3195
	tst.b %d0
	jeq .L3264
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
.L3265:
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
	jeq .L3266
	and.l #255,%d2
	move.l %d0,%a1
.L3270:
	cmp.w #0,%a3
	jne .L3873
.L3267:
.L3324:
.L3325:
	addq.l #4,-1196(%a5)
	move.l -1148(%a5),%d2
	cmp.l -1196(%a5),%d2
	jne .L3265
.L3915:
	move.l -1172(%a5),%a4
.L3264:
	move.l -730(%a5),%d0
	jeq .L3373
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
.L3341:
	move.l -1192(%a5),%a1
	move.b 12(%a1),-1193(%a5)
	move.l (%a1),-1176(%a5)
	move.l 4(%a1),-1184(%a5)
	jeq .L3569
	move.l -1184(%a5),%d4
	move.l -1176(%a5),%d5
	clr.w -1144(%a5)
	clr.l -1188(%a5)
.L3353:
	move.l %d5,%a1
	add.l %d4,%a1
	move.l %d5,%a0
	moveq #0,%d1
.L3343:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3874
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %a1,%a0
	jne .L3343
	move.l %d5,%a0
	move.l %d4,%d0
.L3342:
	moveq #1,%d1
	cmp.l %a3,%d1
	jcc .L3276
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
.L3352:
	cmp.l %a3,%d1
	jhi .L3277
	cmp.l %a4,%d7
	jcs .L3280
	cmp.l %d7,%a6
	jhi .L3280
	tst.l %d0
	jne .L3875
.L3345:
	tst.b %d2
	jne .L3351
	addq.w #1,-1144(%a5)
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3353
	move.l %d5,%a0
	jra .L3352
.L3869:
	btst #0,836(%a2)
	jne .L3876
	move.l 8(%a5),%a2
	cmp.w #2,222(%a2)
	jeq .L3595
	moveq #0,%d7
.L3197:
	move.l 8(%a5),%a4
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3224
	move.b %d1,%d0
	jra .L3224
.L3872:
	move.l %a5,%d6
	add.l #-930,%d6
	move.l %d7,%d1
	add.l %d7,%d1
	add.l %d1,%d1
	add.l %d6,%d1
	move.l %d1,-1124(%a5)
	move.l -1160(%a5),%a2
	move.l 4252(%a2),-1172(%a5)
	jeq .L3877
.L3255:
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
.L3258:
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
	jeq .L3878
	tst.b %d0
	jne .L3358
	cmp.l %d4,%a3
	jeq .L3850
	move.l %a3,%a6
	addq.l #4,%a3
.L3358:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3359
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1144(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d2
	jgt .L3879
.L3356:
	cmp.b #-1,%d3
	jeq .L3363
.L3881:
	cmp.b #63,%d3
	jhi .L3364
	and.l #255,%d3
	move.l -1144(%a5),%a0
	move.b 72(%a0,%d3.l),%d0
	cmp.b #-1,%d0
	jeq .L3364
	cmp.b #-1,-1168(%a5)
	jeq .L3363
	cmp.b -1168(%a5),%d0
	jeq .L3363
.L3364:
	addq.l #1,%a2
	cmp.l -1172(%a5),%a2
	jeq .L3880
.L3368:
	moveq #16,%d0
	add.l %d0,-1120(%a5)
	moveq #1,%d0
	cmp.l 4252(%a4),%a2
	jcs .L3258
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3879:
	move.l -1144(%a5),%a6
.L3362:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d4,%a3
	jeq .L3576
	move.l %a3,%a0
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3359
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	cmp.w 12(%a6,%d1.l),%d2
	jgt .L3362
.L3575:
	move.l %a0,%a6
	cmp.b #-1,%d3
	jne .L3881
.L3363:
	cmp.b #1,-1192(%a5)
	jls .L3577
	move.b -1148(%a5),%d0
	jne .L3367
	moveq #1,%d0
.L3367:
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
.L3366:
	moveq #15,%d0
	cmp.l -1156(%a5),%d0
	jcc .L3882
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
	jhi .L3883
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
	jcs .L3372
	move.l %d1,%a0
	sub.l %a1,%a0
	add.l %d0,%d0
	mulu.w %d3,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L3372
	clr.w %d1
	move.b %d6,%d1
	move.w %d5,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d1,%d0
	move.w %d5,%d2
	and.w #-16,%d2
	cmp.w -1132(%a5),%d2
	jge .L3364
	move.w %d0,%d2
	lsl.w #4,%d2
	cmp.w -1136(%a5),%d2
	jle .L3364
	move.l 3608(%a4),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3364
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
	jne .L3368
.L3880:
	move.l -1144(%a5),%a4
	cmp.w #0,%a6
	jne .L3254
	move.l 8(%a5),%a2
	lea (244,%a2),%a2
	move.l %a2,-1140(%a5)
	move.b 70(%a4),-1176(%a5)
	cmp.b #4,-1176(%a5)
	jls .L3257
	jra .L3195
.L3873:
	move.l %a1,%d1
	add.l %a3,%d1
	move.l %a1,%a0
	moveq #0,%d0
.L3268:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3884
.L3269:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jeq .L3325
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3269
.L3884:
	sub.l %d0,%a3
	add.l %d0,%a1
	subq.l #1,%d2
	jne .L3270
	move.l %a1,-1188(%a5)
.L3266:
	cmp.w #0,%a3
	jne .L3885
.L3557:
	clr.l -1192(%a5)
	move.l -1188(%a5),%a0
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	clr.w %d1
	moveq #1,%d2
.L3273:
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L3276
	move.b 1(%a6),%d3
	moveq #0,%d7
	move.b %d3,%d7
	move.w %d7,%d6
	mulu.w #13,%d6
	move.l %d6,%a4
.L3288:
	moveq #3,%d6
	cmp.l %a2,%d6
	jcc .L3277
	cmp.l -1058(%a5),%d7
	jhi .L3280
	cmp.l -1058(%a5),%a4
	jhi .L3280
	tst.l %d0
	jne .L3886
.L3281:
	tst.b %d2
	jne .L3287
.L3909:
	addq.w #1,%d1
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jeq .L3887
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
.L3274:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3888
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3274
	move.l %d5,%a0
	move.l %d4,%d0
	jra .L3273
.L3351:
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
	jeq .L3572
	moveq #9,%d0
.L3354:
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
	jge .L3355
	move.w %d1,%d3
	lsl.w #4,%d3
	cmp.w -1168(%a5),%d3
	jle .L3355
	move.l -1160(%a5),%a4
	move.l 3608(%a4),%d3
	moveq #39,%d4
	cmp.l %d3,%d4
	jcs .L3355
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
.L3355:
	move.l -1172(%a5),%a1
	cmp.l -1192(%a5),%a1
	jne .L3341
	move.l -1148(%a5),%a4
.L3373:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3373
	move.l %d0,-1058(%a5)
	move.l %a0,-1054(%a5)
.L3374:
	lea g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295,%a2
	move.l (%a2),%d0
	tst.l %d0
	jne .L3374
	move.l %d0,-1042(%a5)
	move.l -1128(%a5),%a2
	move.l 8(%a2),%d5
.L3375:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3375
	move.l %d0,-1050(%a5)
	move.l %a0,-1046(%a5)
	move.l -766(%a5),%a3
	move.l -762(%a5),%a1
	moveq #2,%d0
	cmp.l %a1,%d0
	jcc .L3376
	move.b 2(%a3),%d2
	jeq .L3578
	and.l #255,%d2
	lea (16,%a3),%a0
	lea (-16,%a1),%a2
	moveq #0,%d1
	moveq #16,%d0
.L3379:
	cmp.l %a1,%d0
	jhi .L3889
	jeq .L3383
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3382
	moveq #1,%d4
	cmp.l %a2,%d4
	jcc .L3383
	cmp.b #63,%d3
	jhi .L3385
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3385
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3382
	cmp.b %d4,%d3
	jeq .L3382
.L3385:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	cmp.l %d2,%d1
	jne .L3379
.L3578:
	moveq #0,%d1
.L3377:
	moveq #7,%d7
	cmp.l %a1,%d7
	jcc .L3199
	moveq #0,%d0
	move.b 6(%a3),%d0
	lsl.l #8,%d0
	or.b 7(%a3),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L3388
	sub.l %d0,%a1
	moveq #63,%d1
	cmp.l %a1,%d1
	jcc .L3388
	add.l %d0,%a3
	move.b 221(%a4),%d3
	move.l 8(%a5),%a2
	move.w 338(%a2),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3579
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -746(%a5),-(%sp)
	move.l -750(%a5),-(%sp)
	pea -962(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story5actor
	move.l -962(%a5),%d4
	moveq #0,%d0
	lea (16,%sp),%sp
.L3389:
	cmp.b #-1,%d2
	jeq .L3390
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
.L3390:
	move.l %a3,-870(%a5)
	moveq #32,%d7
	move.l %d7,-866(%a5)
	move.b %d3,-862(%a5)
	move.l %d4,-878(%a5)
	move.l %d0,-874(%a5)
	clr.b -861(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3386
	move.w #48,%a2
	add.l -1128(%a5),%a2
	move.l %a2,-1076(%a5)
	pea -878(%a5)
	clr.l -(%sp)
	move.w %d5,%d0
	muls.w #60,%d0
	pea (%a2,%d0.l)
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a4
	move.l (%a4),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L3391
	move.l -1132(%a5),%a2
	move.l 4(%a2),%d3
	move.l 330(%a4),%d2
	jeq .L3392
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
.L3396:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l %d3,%d4
	jcc .L3397
	move.l %d4,%d3
.L3397:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jls .L3396
	move.l -1160(%a5),%a2
	clr.l 1200(%a2)
	move.l -1156(%a5),%a4
	lea (2408,%a4),%a4
	move.l %a4,-1088(%a5)
	clr.l -1196(%a5)
.L3394:
	move.l 8(%a5),%a2
	clr.l 344(%a2)
	move.l -1156(%a5),%a4
	move.l 3608(%a4),%d0
	jeq .L3413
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
.L3414:
	move.l -1196(%a5),%d0
	lsl.l #3,%d0
	lea (-660,%a5),%a3
	add.l %d0,%a3
	tst.l -1196(%a5)
	jne .L3890
.L3423:
	move.l -1160(%a5),%a2
	move.l 1200(%a2),%d2
	cmp.l -1188(%a5),%d2
	jls .L3430
.L3895:
	move.l -1192(%a5),%a4
	move.w 16(%a4),%d0
	move.w 16(%a6),%d1
	cmp.w %d0,%d1
	jne .L3891
	move.w 18(%a6),%d1
	move.l -1192(%a5),%a2
	cmp.w 18(%a2),%d1
	jne .L3851
	move.l -1192(%a5),%a4
	move.l 8(%a4),%a4
	cmp.l 8(%a6),%a4
	jne .L3851
	move.w 12(%a6),%d1
	move.l -1192(%a5),%a2
	cmp.w 12(%a2),%d1
	jne .L3851
	move.w 14(%a6),%d1
	move.l -1192(%a5),%a2
	cmp.w 14(%a2),%d1
	jne .L3851
	move.l -1192(%a5),%a4
	move.b 20(%a4),%d1
	move.b 20(%a6),%d4
	cmp.b #1,%d1
	jls .L3892
	cmp.b #1,%d4
	jls .L3432
	cmp.b %d1,%d4
	jne .L3432
	cmp.b #4,%d1
	jeq .L3435
.L3436:
	move.l -1192(%a5),%a2
	move.b 28(%a2),%d1
	cmp.b 28(%a6),%d1
	jne .L3432
	move.w 22(%a6),%d1
	cmp.w 22(%a2),%d1
	jne .L3432
	move.w 24(%a6),%d3
	cmp.w 24(%a2),%d3
	jne .L3432
	move.w 26(%a6),%d5
	cmp.w 26(%a2),%d5
	jne .L3432
	move.w (%a6),%d6
	cmp.w (%a2),%d6
	jne .L3432
	move.w 2(%a6),%d7
	cmp.w 2(%a2),%d7
	jne .L3432
	move.w 4(%a6),%d1
	cmp.w 4(%a2),%d1
	jne .L3432
	move.w 6(%a6),%d3
	cmp.w 6(%a2),%d3
	jne .L3432
.L3437:
	lea (30,%a6),%a6
	addq.l #1,-1188(%a5)
	moveq #30,%d5
	add.l %d5,-1192(%a5)
	cmp.l -1112(%a5),%a6
	jne .L3414
.L3413:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1160(%a5),%a2
	move.l -1156(%a5),%a4
	move.l 3608(%a4),1200(%a2)
	move.l 3608(%a4),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3427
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
	jcs .L3893
	move.l -1128(%a5),%a4
	btst #0,265(%a4)
	jeq .L3591
	move.w #40,%a6
.L3525:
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
	jeq .L3894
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
	jcc .L3533
	move.w %d4,%d1
	neg.w %d1
	and.w #15,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	add.w %d1,%d0
	move.w #48,-1196(%a5)
.L3538:
	move.l %a0,%d1
	add.l %a0,%d1
	lea (%a3,%d1.l),%a0
	move.w %d0,(%a0)
	move.l %a1,%d0
	addq.l #3,%d0
	cmp.l %d0,%d3
	jls .L3533
	lea 4(%a3,%d1.l),%a0
	move.w -1196(%a5),(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3533
	lea 8(%a3,%d1.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3533
	lea 12(%a3,%d1.l),%a0
	move.w %d6,(%a0)
	lea (9,%a1),%a0
	cmp.l %a0,%d3
	jls .L3533
	lea 16(%a3,%d1.l),%a0
	move.w %d6,(%a0)
	lea (11,%a1),%a1
	move.l %a1,-1196(%a5)
	tst.l %d2
	jeq .L3532
	move.l (%a2),%d0
	tst.b %d7
	jeq .L3535
	move.w %d4,%a0
	moveq #15,%d4
	add.l %a0,%d4
	lsr.l #3,%d4
	and.l #536870910,%d4
	move.l %d0,%a0
	lea -2(%a0,%d4.l),%a0
	move.l %a0,%d0
.L3535:
	lea 24(%a3,%d1.l),%a0
	move.l -1196(%a5),%d1
	move.l -1042(%a5),%d4
.L3528:
	addq.l #1,%d4
	cmp.l %d1,%d3
	jls .L3533
	lea (-4,%a0),%a2
	move.l %d0,%d6
	clr.w %d6
	swap %d6
	move.w %d6,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %a1,%d3
	jls .L3533
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d5,%d0
	cmp.l %d4,%d2
	jne .L3528
.L3532:
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	move.l %d0,%d1
	add.l -1196(%a5),%d1
	cmp.l %d1,%d3
	jls .L3533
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
	jhi .L3530
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3530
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours
	move.l 36(%a4),%d0
	lea g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a2)
	lea (12,%sp),%sp
.L3536:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3536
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
.L3537:
.L3595:
	movem.l -1244(%a5),#23804
	unlk %a5
	rts
.L3875:
	tst.b %d3
	jeq .L3346
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3348:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3570
	and.l #255,%d0
	add.l %d1,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3348
.L3908:
	cmp.w #0,%a1
	jeq .L3345
	subq.l #1,%a1
	cmp.l -1188(%a5),%a1
	jls .L3345
	move.l %a1,-1188(%a5)
	jra .L3345
.L3890:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3424:
	cmp.w (%a0),%d0
	jle .L3425
	cmp.w 4(%a0),%d1
	jge .L3425
	cmp.w 2(%a0),%d2
	jle .L3425
	cmp.w 6(%a0),%d3
	jlt .L3852
.L3425:
	addq.l #8,%a0
	cmp.l %a0,%a3
	jne .L3424
	move.l -1160(%a5),%a2
	move.l 1200(%a2),%d2
	cmp.l -1188(%a5),%d2
	jhi .L3895
.L3430:
	tst.l %d2
	jeq .L3852
	move.w 16(%a6),%d0
.L3851:
	move.b 20(%a6),%d4
.L3432:
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l -1160(%a5),%d1
	move.l -1160(%a5),%a0
.L3438:
	cmp.w 16(%a0),%d0
	jeq .L3896
.L3439:
	lea (30,%a0),%a0
	cmp.l %a0,%d1
	jne .L3438
.L3426:
	move.w 12(%a6),%d3
	moveq #0,%d2
	move.w %d3,%d2
	move.l %d2,-1176(%a5)
	cmp.b #1,%d4
	jls .L3443
.L3904:
	cmp.b #3,%d4
	jeq .L3444
	cmp.b #4,%d4
	jeq .L3443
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
.L3445:
	cmp.l (%a0),%d2
	jeq .L3897
.L3448:
	lea (36,%a0),%a0
	cmp.l %d0,%a0
	jne .L3445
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
	jeq .L3450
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
	jls .L3451
	moveq #2,%d6
	move.l %d6,-1168(%a5)
.L3451:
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1037(%a5)
	jne .L3898
.L3453:
	clr.w -896(%a5)
.L3486:
	moveq #39,%d2
	cmp.l -1196(%a5),%d2
	jcs .L3524
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a3)
	move.l %d4,4(%a3)
	move.l -340(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-1196(%a5)
	move.l %d4,-340(%a5)
.L3524:
	move.l 8(%a5),%a2
	addq.l #1,344(%a2)
	lea (30,%a6),%a6
	addq.l #1,-1188(%a5)
	moveq #30,%d5
	add.l %d5,-1192(%a5)
	cmp.l -1112(%a5),%a6
	jne .L3414
	jra .L3413
.L3896:
	move.w 18(%a6),%d5
	cmp.w 18(%a0),%d5
	jne .L3439
	move.l 8(%a0),%d6
	cmp.l 8(%a6),%d6
	jne .L3439
	move.w 12(%a6),%d7
	cmp.w 12(%a0),%d7
	jne .L3439
	move.w 14(%a6),%d2
	cmp.w 14(%a0),%d2
	jne .L3439
	move.b 20(%a0),%d2
	cmp.b #1,%d2
	jls .L3899
	cmp.b #1,%d4
	jls .L3439
	cmp.b %d2,%d4
	jne .L3439
	cmp.b #4,%d4
	jeq .L3441
.L3442:
	move.b 28(%a0),%d5
	cmp.b 28(%a6),%d5
	jne .L3439
	move.w 22(%a6),%d6
	cmp.w 22(%a0),%d6
	jne .L3439
	move.w 24(%a6),%d7
	cmp.w 24(%a0),%d7
	jne .L3439
	move.w 26(%a6),%d2
	cmp.w 26(%a0),%d2
	jne .L3439
	move.w (%a6),%d3
	cmp.w (%a0),%d3
	jne .L3439
	move.w 2(%a6),%d5
	cmp.w 2(%a0),%d5
	jne .L3439
	move.w 4(%a6),%d6
	cmp.w 4(%a0),%d6
	jne .L3439
	move.w 6(%a6),%d7
	cmp.w 6(%a0),%d7
	jeq .L3437
	lea (30,%a0),%a0
	cmp.l %a0,%d1
	jne .L3438
	jra .L3426
.L3897:
	cmp.b 18(%a0),%d1
	jne .L3448
	cmp.w 12(%a0),%d5
	jne .L3448
	move.w -1172(%a5),%d3
	cmp.w 14(%a0),%d3
	jne .L3448
	cmp.w 16(%a0),%d4
	jne .L3448
	lea (-896,%a5),%a2
	pea 16.w
	pea -16(%a0)
	pea 2(%a2)
	jsr memcpy
	lea (12,%sp),%sp
.L3449:
	move.w #1,-896(%a5)
	moveq #0,%d0
	move.w 18(%a6),%d0
	move.l %d0,-(%sp)
	move.w 16(%a6),%d0
	move.l %d0,-(%sp)
	pea 2(%a2)
	move.l -1132(%a5),-(%sp)
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3486
.L3898:
	cmp.w #6,%d3
	jhi .L3453
	cmp.w #72,-1116(%a5)
	jhi .L3453
	move.l -1036(%a5),%a2
	move.l -1148(%a5),-(%sp)
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	move.l 8(%a5),%a0
	move.l 266(%a0),-1120(%a5)
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L3900
	tst.w -1116(%a5)
	jne .L3901
.L3582:
	moveq #0,%d7
.L3465:
	tst.w -1144(%a5)
	jne .L3902
	move.w -1136(%a5),%d5
	ext.l %d5
	move.l -1168(%a5),-1176(%a5)
	move.l -1176(%a5),%d3
	add.l %d3,%d3
.L3464:
	move.l %a2,%d0
.L3457:
	move.l -1148(%a5),%d6
	add.l %d0,%d6
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
.L3458:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jeq .L3459
.L3903:
	move.l -1172(%a5),14676040
	move.l %d6,14676052
	move.w %d7,14676056
	moveq #1,%d3
	moveq #3,%d4
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jne .L3903
.L3459:
	move.w #0,14676064
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d7,14676056
	move.l 8(%a5),%a4
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3460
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3486
.L3852:
	move.b 20(%a6),%d4
	move.w 12(%a6),%d3
	moveq #0,%d2
	move.w %d3,%d2
	move.l %d2,-1176(%a5)
	cmp.b #1,%d4
	jhi .L3904
.L3443:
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
.L3447:
	cmp.l (%a0),%d2
	jeq .L3905
.L3490:
	lea (36,%a0),%a0
	cmp.l %a0,%d0
	jne .L3447
	move.l -1128(%a5),%a2
	move.l (%a2),-1148(%a5)
	move.l 4(%a2),-1184(%a5)
	tst.w %d3
	jne .L3492
	moveq #1,%d0
	cmp.l -1184(%a5),%d0
	jcc .L3276
	move.l -1148(%a5),%a2
	move.b 1(%a2),%d0
	moveq #0,%d1
	move.b %d0,%d1
	muls.w %d4,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l -1184(%a5),%d0
	jhi .L3277
	move.l -1184(%a5),%a0
	sub.l %d0,%a0
	cmp.l %d1,%a0
	jcs .L3280
	mulu.w #13,%d1
	cmp.l %a0,%d1
	jhi .L3280
	moveq #0,%d1
	moveq #0,%d7
	moveq #2,%d0
	move.l %d0,-1144(%a5)
	moveq #1,%d3
	move.l %d3,-1124(%a5)
.L3493:
	btst #0,%d4
	jeq .L3587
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place
	move.b -1025(%a5),%d5
	and.b #1,%d5
	move.b %d5,-1120(%a5)
	addq.l #8,%sp
	jeq .L3486
.L3920:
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
	jeq .L3588
	move.l -1176(%a5),-1172(%a5)
	move.l %d2,-1168(%a5)
	move.l -1168(%a5),%a1
	add.l -1172(%a5),%a1
	move.l -1168(%a5),%a0
	moveq #0,%d1
.L3509:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3906
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3509
	move.l -1168(%a5),%a1
	move.b -1120(%a5),-1116(%a5)
	move.l -1172(%a5),%d0
.L3508:
	moveq #1,%d1
	cmp.l -1184(%a5),%d1
	jcc .L3276
	move.l %a6,-1080(%a5)
	move.w %d4,%a6
.L3513:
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
	jhi .L3277
	move.l -1184(%a5),%a0
	sub.l %d1,%a0
	cmp.l %d4,%a0
	jcs .L3280
	move.w %d4,%d3
	mulu.w #13,%d3
	cmp.l %a0,%d3
	jhi .L3280
	tst.l %d0
	jne .L3511
	tst.b -1116(%a5)
	jne .L3512
.L3944:
	move.l -1068(%a5),%d3
	add.l %d3,-1136(%a5)
	move.l -1172(%a5),%d0
	jeq .L3907
	move.w %a6,%d4
	move.l -1080(%a5),%a6
	move.l -1168(%a5),%a1
	add.l -1172(%a5),%a1
	move.l -1168(%a5),%a0
	moveq #0,%d1
	jra .L3509
.L3570:
	move.l %d1,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3348
	jra .L3908
.L3874:
	sub.l %d1,%d4
	move.l %d5,%a0
	add.l %d1,%d5
	clr.b %d2
	jra .L3342
.L3887:
	move.l %d5,%a0
	jra .L3288
.L3886:
	tst.b %d3
	jeq .L3346
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3284:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3558
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3284
.L3916:
	cmp.w #0,%a1
	jeq .L3281
	subq.l #1,%a1
	cmp.l -1192(%a5),%a1
	jls .L3281
	move.l %a1,-1192(%a5)
	tst.b %d2
	jeq .L3909
.L3287:
	tst.b -1176(%a5)
	jne .L3910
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
	jge .L3911
	muls.w #11,%d1
	move.w %d1,%d6
	add.w #14,%d6
	moveq #46,%d3
	sub.w %d1,%d3
	move.w -1168(%a5),%d2
.L3303:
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
	jcs .L3912
	move.l %d0,%d1
	lsl.l #4,%d1
	move.l %d1,%a1
	sub.l %d0,%a1
	add.l %a1,%a1
	add.l -1124(%a5),%a1
	cmp.l -1156(%a5),%d0
	jne .L3913
.L3310:
	move.l -1196(%a5),%a0
	move.b 2(%a0),%d1
	move.l 8(%a5),%a0
	cmp.b 338(%a0),%d1
	jeq .L3563
.L3917:
	cmp.b 339(%a0),%d1
	jeq .L3564
	moveq #1,%d4
	cmp.l -1184(%a5),%d4
	jcs .L3319
	moveq #95,%d5
	sub.l -1184(%a5),%d5
	moveq #1,%d7
	sub.l -1184(%a5),%d7
	move.l %d7,-1184(%a5)
.L3318:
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
	jeq .L3325
	move.w %d4,%d0
	lsl.w #4,%d0
	cmp.w -1136(%a5),%d0
	jle .L3325
	tst.w %d3
	jle .L3914
	lea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_12,%a0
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
.L3918:
	addq.l #4,-1196(%a5)
	move.l -1148(%a5),%d2
	cmp.l -1196(%a5),%d2
	jne .L3265
	jra .L3915
.L3885:
	move.l -1188(%a5),%d1
	add.l %a3,%d1
	move.l -1188(%a5),%a0
	moveq #0,%d0
.L3272:
	cmp.b #12,(%a0)
	jeq .L3556
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %d1,%a0
	jne .L3272
.L3271:
	cmp.w #0,%a3
	jeq .L3557
	move.l %a3,%d4
	move.l -1188(%a5),%d5
	clr.w %d1
	clr.l -1192(%a5)
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
	jra .L3274
.L3558:
	moveq #4,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3284
	jra .L3916
.L3888:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d2
	jra .L3273
.L3913:
	move.w %d2,%d4
	asr.w #4,%d4
	move.w %d2,%d1
	add.w #15,%d1
	asr.w #4,%d1
	add.w %a4,%d1
	move.l -1104(%a5),%a0
.L3315:
	cmp.w (%a0),%d1
	jle .L3316
	cmp.w 4(%a0),%d4
	jge .L3316
	move.w %d3,%d5
	add.w %d6,%d5
	cmp.w 2(%a0),%d5
	jle .L3316
	cmp.w 6(%a0),%d3
	jge .L3316
	move.w 18(%a0),%d3
	sub.w %d6,%d3
.L3316:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L3315
	move.l -1196(%a5),%a0
	move.b 2(%a0),%d1
	move.l 8(%a5),%a0
	cmp.b 338(%a0),%d1
	jne .L3917
.L3563:
	moveq #94,%d5
	clr.l -1184(%a5)
	jra .L3318
.L3914:
	moveq #1,%d3
	lea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_12,%a0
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
	jra .L3918
.L3572:
	moveq #11,%d0
	jra .L3354
.L3554:
	moveq #0,%d0
	move.l %d0,(%a0)
	move.l -1020(%a5),4(%a0)
	move.l -1016(%a5),8(%a0)
	move.l -1012(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3229
	jra .L3231
.L3905:
	tst.b 18(%a0)
	jne .L3490
	cmp.w #16,12(%a0)
	jne .L3490
	cmp.w 14(%a0),%d1
	jne .L3490
	cmp.w 16(%a0),%d3
	jne .L3490
	move.l -16(%a0),%d4
	move.l -12(%a0),%d3
	move.l -8(%a0),-1124(%a5)
	move.l -4(%a0),%a2
	move.l -1124(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1144(%a5)
.L3491:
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
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip,%a4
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
	jra .L3486
.L3569:
	clr.l -1188(%a5)
	move.l -1176(%a5),%a0
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	clr.w -1144(%a5)
	moveq #1,%d2
	jra .L3342
.L3878:
	tst.b %d0
	jne .L3356
	cmp.l %a3,%d4
	jeq .L3356
.L3361:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3359
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1144(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d2
	jle .L3575
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs4tmZsoa52sL_10ami_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d4,%a3
	jne .L3361
	jra .L3356
.L3444:
	move.l 8(%a5),%a2
	move.l 246(%a2),%a0
	lea (16,%a0),%a1
	move.l %a0,%d0
	add.l #1168,%d0
.L3446:
	cmp.l #g_anon_c3d40bc80d97870ae69193754599ee8e_8,(%a1)
	jeq .L3919
.L3487:
	lea (36,%a1),%a1
	cmp.l %d0,%a1
	jne .L3446
	pea 20.w
	move.l -1108(%a5),-(%sp)
	lea (-1032,%a5),%a0
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1031(%a5)
	jeq .L3486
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
	jcs .L3460
	muls.w #36,%d0
	move.l 246(%a2),%a1
	add.l %d0,%a1
	move.l #g_anon_c3d40bc80d97870ae69193754599ee8e_8,16(%a1)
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
.L3488:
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3486
.L3919:
	tst.b 18(%a1)
	jne .L3487
	cmp.w #16,12(%a1)
	jne .L3487
	cmp.w 14(%a1),%d3
	jne .L3487
	tst.w 16(%a1)
	jne .L3487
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3486
.L3891:
	move.w %d1,%d0
	move.b 20(%a6),%d4
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l -1160(%a5),%d1
	move.l -1160(%a5),%a0
	jra .L3438
.L3911:
	move.w -1100(%a5),%d2
	sub.w -1190(%a5),%d2
	cmp.w -1168(%a5),%d2
	jge .L3301
	move.w -1168(%a5),%d2
.L3301:
	cmp.w %d2,%d0
	jge .L3302
	move.w %d0,%d2
.L3302:
	muls.w #11,%d1
	move.w %d1,%d6
	add.w #14,%d6
	moveq #46,%d3
	sub.w %d1,%d3
	jra .L3303
.L3576:
	move.l %d4,%a3
.L3850:
	sub.l %a6,%a6
	jra .L3356
.L3587:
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place
	move.b -1025(%a5),%d5
	and.b #1,%d5
	move.b %d5,-1120(%a5)
	addq.l #8,%sp
	jeq .L3486
	jra .L3920
.L3577:
	moveq #0,%d1
	jra .L3366
.L3910:
	move.l -1196(%a5),%a4
	move.b 2(%a4),%d2
	move.l -1172(%a5),%a0
	addq.l #6,%a0
	moveq #0,%d0
	move.l -1084(%a5),%a1
.L3291:
	cmp.b 12(%a0),%d2
	jeq .L3921
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3291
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
	jle .L3922
.L3544:
	move.w %d1,%d4
	muls.w #11,%d4
	move.w %d4,%d6
	add.w #14,%d6
	move.w %a1,%d3
	sub.w %d6,%d3
	move.w -1168(%a5),%d2
.L3300:
	tst.l -1112(%a5)
	jeq .L3562
	moveq #5,%d5
	cmp.l -1096(%a5),%d5
	jcc .L3312
	move.l -1112(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3304:
	move.w %d0,%a0
	add.w %d2,%a0
	move.l -1172(%a5),%a4
	move.w 10(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3313
	add.w #-9,%d0
	cmp.w %a0,%d0
	jge .L3313
	move.l -1172(%a5),%a4
	move.w 14(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jls .L3923
	cmp.w #16,%d0
	jhi .L3924
.L3327:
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
	jge .L3313
	cmp.w %a1,%d1
	jge .L3313
	move.w %d5,%d3
.L3313:
	cmp.b #1,-1176(%a5)
	jeq .L3303
	tst.l -1108(%a5)
	jeq .L3566
	moveq #5,%d0
	cmp.l -1080(%a5),%d0
	jcc .L3312
	move.l -1108(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3329:
	move.l -1172(%a5),%a4
	move.w 26(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3330
	add.w #-9,%d0
	cmp.w %a0,%d0
	jlt .L3925
.L3330:
	cmp.b #2,-1176(%a5)
	jeq .L3303
	tst.l -1088(%a5)
	jeq .L3567
	moveq #5,%d0
	cmp.l -1072(%a5),%d0
	jcc .L3312
	move.l -1088(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3333:
	move.l -1172(%a5),%a4
	move.w 42(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3334
.L3954:
	add.w #-9,%d0
	cmp.w %a0,%d0
	jge .L3334
	move.w 46(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jls .L3926
	cmp.w #16,%d0
	jhi .L3927
.L3336:
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 44(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3334
	move.w %d3,%d0
	add.w %d6,%d0
	cmp.w %d1,%d0
	jle .L3334
	moveq #-17,%d3
	sub.w %d4,%d3
	add.w %d1,%d3
.L3334:
	cmp.b #3,-1176(%a5)
	jeq .L3303
	tst.l -1076(%a5)
	jeq .L3568
	moveq #5,%d0
	cmp.l -1068(%a5),%d0
	jcc .L3312
	move.l -1076(%a5),%a4
	clr.w %d5
	move.b 5(%a4),%d5
.L3337:
	move.l -1172(%a5),%a4
	move.w 58(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3303
	add.w #-9,%d0
	cmp.w %a0,%d0
	jge .L3303
	move.w 62(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jls .L3928
	cmp.w #16,%d0
	jhi .L3929
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 60(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3303
.L3957:
	move.w %d3,%d0
	add.w %d6,%d0
	cmp.w %d1,%d0
	jle .L3303
	moveq #-17,%d3
	sub.w %d4,%d3
	add.w %d1,%d3
	jra .L3303
.L3191:
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_36,-336(%a5)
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
	jcc .L3199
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
	jra .L3548
.L3564:
	moveq #95,%d5
	moveq #1,%d4
	move.l %d4,-1184(%a5)
	jra .L3318
.L3579:
	moveq #0,%d4
	moveq #0,%d0
	jra .L3389
.L3492:
	move.l -1176(%a5),%d3
	add.l %d2,%d3
	moveq #0,%d0
.L3494:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3930
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3494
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
.L3498:
	moveq #0,%d1
	move.l %d2,%d5
	move.l -1176(%a5),%d6
.L3503:
	move.l %d5,%a0
	moveq #0,%d0
.L3504:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3931
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3504
.L3853:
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
	jra .L3493
.L3391:
	move.l -1160(%a5),%a4
	move.l 1200(%a4),-1196(%a5)
	move.l -1156(%a5),%a2
	lea (2408,%a2),%a2
	move.l %a2,-1088(%a5)
	tst.l -1196(%a5)
	jeq .L3394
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
.L3395:
	move.l -1156(%a5),%a2
	move.l 3608(%a2),%d2
	cmp.l -1192(%a5),%d2
	jls .L3398
.L3934:
	move.w 16(%a6),%d0
	move.l -1104(%a5),%a4
	move.w 16(%a4),%d1
	cmp.w %d0,%d1
	jne .L3932
	move.l -1104(%a5),%a2
	move.w 18(%a2),%d1
	cmp.w 18(%a6),%d1
	jne .L3400
	move.l 8(%a6),%a4
	cmp.l 8(%a2),%a4
	jne .L3400
	move.w 12(%a2),%d1
	cmp.w 12(%a6),%d1
	jne .L3400
	move.w 14(%a2),%d3
	cmp.w 14(%a6),%d3
	jne .L3400
	move.b 20(%a6),%d3
	move.b 20(%a2),%d1
	cmp.b #1,%d3
	jls .L3933
	cmp.b #1,%d1
	jls .L3400
	cmp.b %d3,%d1
	jne .L3400
	cmp.b #4,%d3
	jeq .L3404
.L3405:
	move.b 28(%a6),%d1
	move.l -1104(%a5),%a2
	cmp.b 28(%a2),%d1
	jne .L3400
	move.w 22(%a2),%d1
	cmp.w 22(%a6),%d1
	jne .L3400
	move.w 24(%a2),%d3
	cmp.w 24(%a6),%d3
	jne .L3400
	move.w 26(%a2),%d4
	cmp.w 26(%a6),%d4
	jne .L3400
	move.w (%a2),%d5
	cmp.w (%a6),%d5
	jne .L3400
	move.w 2(%a2),%d6
	cmp.w 2(%a6),%d6
	jne .L3400
	move.w 4(%a2),%d7
	cmp.w 4(%a6),%d7
	jne .L3400
	move.w 6(%a2),%d1
	cmp.w 6(%a6),%d1
	jne .L3400
.L3412:
	moveq #30,%d3
	add.l %d3,-1104(%a5)
	addq.l #1,-1192(%a5)
	lea (30,%a6),%a6
	move.l -1168(%a5),%d4
	cmp.l -1104(%a5),%d4
	jeq .L3394
.L3858:
	move.l -1156(%a5),%a2
	move.l 3608(%a2),%d2
	cmp.l -1192(%a5),%d2
	jhi .L3934
.L3398:
	tst.l %d2
	jeq .L3401
	move.l -1104(%a5),%a2
	move.w 16(%a2),%d0
.L3400:
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l #2408,%d1
	add.l -1156(%a5),%d1
	move.l -1088(%a5),%a0
.L3407:
	cmp.w 16(%a0),%d0
	jeq .L3935
.L3408:
	lea (30,%a0),%a0
	cmp.l %d1,%a0
	jne .L3407
.L3401:
	move.l -1104(%a5),%a2
	move.w (%a2),-1188(%a5)
	move.w 2(%a2),%d7
	move.w 4(%a2),-1172(%a5)
	move.w 6(%a2),%d5
	move.w -1188(%a5),%d2
	jmi .L3936
	move.l -1132(%a5),%a4
	move.w 6(%a4),%d0
	jmi .L3937
.L3416:
	asr.w #4,%d0
	cmp.w -1172(%a5),%d0
	jle .L3417
	move.w -1172(%a5),%d0
.L3417:
	move.w %d7,%d3
	jmi .L3938
	move.w %d5,%d1
	cmp.w #179,%d5
	jgt .L3580
.L3952:
	move.w %d5,%d6
.L3419:
	cmp.w %d2,%d0
	jle .L3412
	cmp.w %d3,%d1
	jle .L3412
	tst.l -1148(%a5)
	jeq .L3392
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
.L3421:
	move.l %d3,%d2
	sub.l %a2,%d2
	cmp.l %d2,%d4
	jcc .L3422
	move.l %d4,%d2
.L3422:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jcs .L3421
	move.l -1144(%a5),-1104(%a5)
	move.w -1116(%a5),%d7
	move.w -1112(%a5),%d5
	move.l -1136(%a5),%a6
	moveq #39,%d1
	cmp.l -1196(%a5),%d1
	jcs .L3412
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
	jne .L3858
	jra .L3394
.L3894:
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
	jcc .L3533
	move.w #56,-1196(%a5)
	clr.w %d0
	jra .L3538
.L3591:
	sub.l %a6,%a6
	jra .L3525
.L3450:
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
	jne .L3593
	cmp.l #2097151,%d2
	jhi .L3593
	move.l %d0,-(%sp)
	move.l -1108(%a5),-(%sp)
	lea (-1038,%a5),%a0
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1037(%a5)
	jeq .L3453
	move.l -1036(%a5),%d0
	clr.l -1148(%a5)
	move.l -1148(%a5),%d6
	add.l %d0,%d6
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jra .L3458
.L3562:
	moveq #50,%d5
	jra .L3304
.L3556:
	move.l %d0,%a3
	jra .L3271
.L3921:
	lsl.l #4,%d0
	lea (-726,%a5),%a0
	lea (%a0,%d0.l),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L3939
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3312
	clr.w %d4
	move.b 5(%a0),%d4
.L3293:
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
	jhi .L3307
.L3945:
	moveq #8,%d0
.L3308:
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3946:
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
	jgt .L3544
.L3922:
	move.w -1100(%a5),%d2
	sub.w -1190(%a5),%d2
	cmp.w -1168(%a5),%d2
	jlt .L3940
	cmp.w %a0,%d2
	jgt .L3941
.L3299:
	move.w %d1,%d4
	muls.w #11,%d4
	move.w %d4,%d6
	add.w #14,%d6
	move.w %a1,%d3
	sub.w %d6,%d3
	jra .L3300
.L3871:
	and.l #255,%d0
	move.l %d0,-1196(%a5)
	moveq #9,%d3
	cmp.l %a4,%d3
	jcc .L3199
	moveq #0,%d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	cmp.l %a4,%d0
	jhi .L3243
	move.w #16,%a2
	move.w #1,%a6
	move.l %a4,%d5
	move.l -1160(%a5),%a4
	move.l -1196(%a5),-1184(%a5)
	move.l %d2,%a1
.L3241:
	move.l %d5,%d1
	sub.l %d0,%d1
	moveq #15,%d4
	cmp.l %d1,%d4
	jcc .L3243
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L3244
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
.L3244:
	cmp.l -1184(%a5),%a6
	jeq .L3942
.L3242:
	addq.l #1,%a6
	moveq #0,%d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	add.l %a2,%d0
	lea (16,%a2),%a2
	cmp.l %d5,%d0
	jls .L3241
.L3243:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3877:
	tst.b %d0
	jne .L3555
	move.l 8(%a5),%a2
	lea (244,%a2),%a2
	move.l %a2,-1140(%a5)
	clr.b -1176(%a5)
	jra .L3257
.L3925:
	move.w 30(%a4),%d1
	addq.w #8,%d1
	move.w %d1,%d0
	lsr.w #4,%d0
	cmp.w #127,%d1
	jhi .L3331
	moveq #8,%d0
.L3332:
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 28(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jge .L3330
	move.w %d3,%d0
	add.w %d6,%d0
	cmp.w %d1,%d0
	jle .L3330
	moveq #-17,%d3
	sub.w %d4,%d3
	add.w %d1,%d3
	jra .L3330
.L3511:
	add.l -1148(%a5),%d1
	move.l %d1,-1200(%a5)
	tst.b %d5
	jeq .L3346
	move.l %a1,%a2
	move.l %a1,%d6
	add.l %d0,%d6
	sub.l %a4,%a4
.L3516:
	move.b (%a1),%d0
	addq.l #1,%a1
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L3590
	and.l #255,%d0
	move.l -1200(%a5),%a0
	add.l %d0,%a0
.L3515:
	moveq #0,%d0
	move.b (%a0),%d0
	lea 1(%a4,%d0.l),%a4
	cmp.l %d6,%a1
	jne .L3516
	move.l %d7,%d1
	addq.l #1,%d1
	move.l %a4,%d0
	jne .L3517
	moveq #1,%d0
.L3517:
	sub.l %d0,%d1
	lsr.l #1,%d1
	move.l %d1,%a4
	move.l %d2,-1204(%a5)
.L3518:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L3519
	moveq #0,%d1
	move.b %d0,%d1
	move.l -1200(%a5),%a0
	moveq #0,%d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d7,%a0
	jhi .L3854
	tst.b %d0
	jne .L3943
.L3522:
	addq.l #1,%a2
	lea 1(%a4,%d3.l),%a4
	cmp.l %d6,%a2
	jne .L3518
.L3854:
	move.l -1204(%a5),%d2
	tst.b -1116(%a5)
	jeq .L3944
.L3512:
	move.l -1080(%a5),%a6
	move.l -1140(%a5),%d3
	add.l -1084(%a5),%d3
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #0,14676068
	move.w #0,14676066
	move.w #0,14676064
	move.w #0,14676070
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	move.l 8(%a5),%a2
	move.l 262(%a2),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3460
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
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit5strip,%a4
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
	jra .L3486
.L3943:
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
	jne .L3518
	jra .L3854
.L3941:
	move.w %a0,%d2
	move.w %d1,%d4
	muls.w #11,%d4
	move.w %d4,%d6
	add.w #14,%d6
	move.w %a1,%d3
	sub.w %d6,%d3
	jra .L3300
.L3940:
	move.w -1168(%a5),%d2
	cmp.w %a0,%d2
	jle .L3299
	jra .L3941
.L3924:
	moveq #16,%d0
	jra .L3327
.L3923:
	moveq #8,%d0
	jra .L3327
.L3939:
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
	jls .L3945
.L3307:
	cmp.w #16,%d0
	jls .L3308
	moveq #16,%d0
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3946
.L3876:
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
	jhi .L3195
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
.L3200:
	moveq #24,%d0
	cmp.l %d7,%d0
	sne %d5
	neg.b %d5
	move.b -1196(%a5),%d2
	move.l -1124(%a5),%d3
.L3201:
.L3747:
	cmp.w #0,%a3
	jeq .L3836
	cmp.b -1128(%a5),%d2
	jcc .L3836
	moveq #0,%d0
	move.b %d2,%d0
	lea 72(%a3,%d0.l),%a0
	cmp.b #64,%d2
	jcs .L3947
	and.l #255,%d2
	lea 72(%a3,%d2.l),%a1
.L3206:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3948
	cmp.b #-1,(%a0)
	jne .L3208
	addq.l #1,%a0
	cmp.l %d3,%d0
	jne .L3206
	move.b -1128(%a5),-1196(%a5)
.L3202:
	move.l %d7,-1184(%a5)
	move.l -1160(%a5),%d7
.L3551:
	move.l %a6,%a2
.L3212:
	cmp.l %a6,%d7
	jeq .L3949
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d6,%d2
	jeq .L3551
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
	jeq .L3551
	tst.b %d5
	jeq .L3551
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
.L3211:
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
	jlt .L3214
	move.w -1140(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3215
	move.w %d3,%d1
.L3215:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3214
	move.w %d4,%d3
.L3214:
	cmp.w #171,%d2
	jgt .L3552
	cmp.w #8,%d2
	jge .L3218
	moveq #8,%d2
.L3218:
	tst.l %d7
	jne .L3950
.L3217:
	move.l -1168(%a5),(%a4)
	move.l -1148(%a5),4(%a4)
	move.w %d3,8(%a4)
	move.w %d2,10(%a4)
	move.b #1,12(%a4)
	addq.l #1,%d7
	lea (14,%a4),%a4
.L3962:
	moveq #24,%d0
	cmp.l %d7,%d0
	sne %d5
	neg.b %d5
	move.b -1196(%a5),%d2
	move.l -1124(%a5),%d3
	jra .L3747
.L3568:
	moveq #50,%d5
	jra .L3337
.L3382:
	moveq #2,%d6
	cmp.l %a2,%d6
	jcc .L3386
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #6,%d1
	jra .L3377
.L3519:
	move.l -1200(%a5),%a1
	moveq #0,%d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d7,%d0
	jhi .L3854
	addq.l #1,%a2
	lea 1(%a4,%d3.l),%a4
	cmp.l %d6,%a2
	jne .L3518
	jra .L3854
.L3590:
	move.l -1200(%a5),%a0
	jra .L3515
.L3935:
	move.l -1104(%a5),%a1
	move.w 18(%a1),%d2
	cmp.w 18(%a0),%d2
	jne .L3408
	move.l 8(%a0),%a2
	cmp.l 8(%a1),%a2
	jne .L3408
	move.w 12(%a1),%d2
	cmp.w 12(%a0),%d2
	jne .L3408
	move.w 14(%a1),%d3
	cmp.w 14(%a0),%d3
	jne .L3408
	move.b 20(%a0),%d3
	move.b 20(%a1),%d2
	cmp.b #1,%d3
	jls .L3951
	cmp.b #1,%d2
	jls .L3408
	cmp.b %d3,%d2
	jne .L3408
	cmp.b #4,%d3
	jeq .L3410
.L3411:
	move.b 28(%a0),%d2
	move.l -1104(%a5),%a1
	cmp.b 28(%a1),%d2
	jne .L3408
	move.w 22(%a1),%d2
	cmp.w 22(%a0),%d2
	jne .L3408
	move.w 24(%a1),%d3
	cmp.w 24(%a0),%d3
	jne .L3408
	move.w 26(%a1),%d4
	cmp.w 26(%a0),%d4
	jne .L3408
	move.w (%a1),%d5
	cmp.w (%a0),%d5
	jne .L3408
	move.w 2(%a1),%d6
	cmp.w 2(%a0),%d6
	jne .L3408
	move.w 4(%a1),%d7
	cmp.w 4(%a0),%d7
	jne .L3408
	move.w 6(%a1),%d2
	cmp.w 6(%a0),%d2
	jeq .L3412
	lea (30,%a0),%a0
	cmp.l %d1,%a0
	jne .L3407
	jra .L3401
.L3936:
	clr.w %d2
	move.l -1132(%a5),%a4
	move.w 6(%a4),%d0
	jpl .L3416
.L3937:
	add.w #15,%d0
	jra .L3416
.L3938:
	clr.w %d3
	move.w %d5,%d1
	cmp.w #179,%d5
	jle .L3952
.L3580:
	move.w #180,%d1
	move.w %d1,%d6
	jra .L3419
.L3906:
	sub.l %d1,-1172(%a5)
	move.l -1168(%a5),%a1
	add.l %d1,-1168(%a5)
	clr.b -1116(%a5)
	jra .L3508
.L3907:
	move.b -1120(%a5),-1116(%a5)
	move.l -1168(%a5),%a1
	jra .L3513
.L3931:
	move.l %d6,%a1
	sub.l %d0,%a1
	move.l %d5,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d5,%d3
	add.l %d6,%d3
	cmp.l %d6,%d0
	jeq .L3853
	move.l %a0,%d5
	move.l %a1,%d6
	move.l %d5,%a0
	moveq #0,%d0
	jra .L3504
.L3932:
	move.w %d1,%d0
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l #2408,%d1
	add.l -1156(%a5),%d1
	move.l -1088(%a5),%a0
	jra .L3407
.L3930:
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
	jne .L3953
.L3496:
	move.l -1172(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	move.l -1184(%a5),-(%sp)
	move.l -1148(%a5),-(%sp)
	jsr (%a2)
	lea (20,%sp),%sp
	move.l %d0,%d7
	cmp.l %d0,%a4
	jls .L3498
	move.l %a4,%d7
	moveq #0,%d1
	move.l %d2,%d5
	move.l -1176(%a5),%d6
	jra .L3503
.L3942:
	move.l %a1,%d2
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3233
	move.l -1160(%a5),%a3
	lea (3612,%a3),%a3
	moveq #1,%d5
	move.l %a5,%d4
	add.l #-946,%d4
.L3236:
	move.l %d5,%d3
	addq.l #1,%d5
	move.l %a3,%a2
.L3237:
	move.w 24(%a2),%d1
	cmp.w 8(%a2),%d1
	jge .L3239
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
	jne .L3237
.L3239:
	lea (16,%a3),%a3
	cmp.l %d5,%d2
	jeq .L3233
	move.l %d5,%d3
	addq.l #1,%d5
	move.l %a3,%a2
	jra .L3237
.L3566:
	moveq #50,%d5
	jra .L3329
.L3331:
	cmp.w #16,%d0
	jls .L3332
	moveq #16,%d0
	jra .L3332
.L3567:
	moveq #50,%d5
	move.l -1172(%a5),%a4
	move.w 42(%a4),%d0
	move.w %d0,%d1
	add.w #9,%d1
	cmp.w %d2,%d1
	jle .L3334
	jra .L3954
.L3836:
	move.b %d2,-1196(%a5)
	move.l %d7,-1184(%a5)
	move.l -1160(%a5),%d7
	jra .L3551
.L3949:
	move.l -1184(%a5),%d7
	move.l 8(%a5),%a2
	cmp.w #2,222(%a2)
	jne .L3197
	movem.l -1244(%a5),#23804
	unlk %a5
	rts
.L3899:
	cmp.b #1,%d4
	jhi .L3439
.L3441:
	move.b 21(%a0),%d3
	cmp.b 21(%a6),%d3
	jne .L3439
	cmp.b %d2,%d4
	jeq .L3442
	lea (30,%a0),%a0
	cmp.l %a0,%d1
	jne .L3438
	jra .L3426
.L3588:
	move.l %d2,%a1
	move.b -1120(%a5),-1116(%a5)
	moveq #0,%d0
	move.l %d2,-1168(%a5)
	clr.l -1172(%a5)
	jra .L3508
.L3593:
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l %a0,%d0
	move.l %d0,-1148(%a5)
	pea (%a0,%d0.l)
	move.l -1108(%a5),-(%sp)
	lea (-1038,%a5),%a0
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1037(%a5)
	jeq .L3453
	move.l -1036(%a5),%a2
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	tst.b -1100(%a5)
	jeq .L3955
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr mirror
	lea (16,%sp),%sp
	move.l %a2,%d0
	jra .L3457
.L3953:
	move.l %d3,%d1
	move.l -1172(%a5),-1168(%a5)
.L3497:
	move.l %d6,%a0
	moveq #0,%d0
.L3499:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3956
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3499
	move.l -1168(%a5),-1172(%a5)
	jra .L3496
.L3926:
	moveq #8,%d0
	jra .L3336
.L3927:
	moveq #16,%d0
	jra .L3336
.L3951:
	cmp.b #1,%d2
	jhi .L3408
.L3410:
	move.b 21(%a0),%d4
	move.l -1104(%a5),%a1
	cmp.b 21(%a1),%d4
	jne .L3408
	cmp.b %d3,%d2
	jeq .L3411
	lea (30,%a0),%a0
	cmp.l %d1,%a0
	jne .L3407
	jra .L3401
.L3928:
	moveq #8,%d0
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 60(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jlt .L3957
	jra .L3303
.L3929:
	moveq #16,%d0
	muls.w %d5,%d0
	lsr.w #4,%d0
	move.l -1172(%a5),%a4
	move.w 60(%a4),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #12,%d0
	cmp.w %d0,%d3
	jlt .L3957
	jra .L3303
.L3947:
	moveq #64,%d2
	and.l #255,%d2
	lea 72(%a3,%d2.l),%a1
	jra .L3206
.L3902:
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
.L3476:
	move.w -1172(%a5),%d2
	add.w %d7,%d2
	muls.w %d5,%d2
	asr.w #4,%d2
	move.w -1096(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d2,%d1
	move.w %d7,%d3
.L3479:
	move.w %d3,%d4
	addq.w #1,%d3
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	move.w %d3,%d6
	and.w #15,%d6
	jeq .L3594
	cmp.w %a0,%d1
	jne .L3479
.L3594:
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
	jeq .L3481
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jlt .L3958
.L3846:
	move.l -1084(%a5),%d2
.L3959:
	move.w -1136(%a5),%d5
	ext.l %d5
	move.l -1168(%a5),-1176(%a5)
	move.l -1176(%a5),%d3
	add.l %d3,%d3
	jra .L3464
.L3958:
	move.w -1172(%a5),%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.w %d3,%d7
.L3483:
	move.w %d0,%d1
	add.w %d5,%d0
	eor.w %d0,%d1
	cmp.w #15,%d1
	jhi .L3484
	addq.w #1,%d7
	cmp.w -1144(%a5),%d7
	jne .L3483
	move.l -1084(%a5),%d2
	jra .L3959
.L3933:
	cmp.b #1,%d1
	jhi .L3400
.L3404:
	move.b 21(%a6),%d4
	move.l -1104(%a5),%a2
	cmp.b 21(%a2),%d4
	jne .L3400
	cmp.b %d3,%d1
	jeq .L3405
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l #2408,%d1
	add.l -1156(%a5),%d1
	move.l -1088(%a5),%a0
	jra .L3407
.L3955:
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
	jra .L3457
.L3484:
	cmp.w -1144(%a5),%d7
	jge .L3846
	move.w -1172(%a5),%d2
	add.w %d7,%d2
	muls.w %d5,%d2
	asr.w #4,%d2
	move.w -1096(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d2,%d1
	move.w %d7,%d3
	jra .L3479
.L3481:
	jsr f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait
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
	jge .L3846
	jra .L3958
.L3956:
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
	jls .L3501
	move.l %d0,%a4
.L3501:
	move.l -1168(%a5),%d1
	add.l %d6,%d1
	tst.l %d5
	jeq .L3585
	move.l %d5,-1168(%a5)
	move.l -1172(%a5),%d6
	move.l %d6,%a0
	moveq #0,%d0
	jra .L3499
.L3208:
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
	jle .L3209
	move.w %d0,%d1
.L3209:
	add.w -846(%a5),%d0
	cmp.w -1176(%a5),%d0
	jle .L3210
	move.w -1176(%a5),%d0
.L3210:
	cmp.w %d1,%d0
	jle .L3747
	tst.b %d5
	jeq .L3747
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
	jra .L3211
.L3892:
	cmp.b #1,%d4
	jhi .L3432
.L3435:
	move.l -1192(%a5),%a2
	move.b 21(%a2),%d3
	cmp.b 21(%a6),%d3
	jne .L3432
	cmp.b %d1,%d4
	jeq .L3436
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	add.l -1160(%a5),%d1
	move.l -1160(%a5),%a0
	jra .L3438
.L3900:
	tst.w -1116(%a5)
	jeq .L3582
	move.l -1120(%a5),-1116(%a5)
	moveq #0,%d6
	moveq #0,%d7
	move.l %d5,%d1
	subq.w #1,%d4
.L3473:
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
.L3474:
	tst.l %d6
	jeq .L3584
	move.l %d6,%d3
	addq.l #1,%d3
	move.w -1084(%a5),%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3960
	cmp.l %d3,%a1
	jeq .L3465
	move.w %a0,%d0
	move.l %d3,%d6
	jra .L3474
.L3901:
	move.l -1120(%a5),-1116(%a5)
	moveq #0,%d6
	moveq #0,%d7
	move.l %d5,%d1
	subq.w #1,%d4
.L3468:
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
.L3469:
	tst.l %d6
	jeq .L3583
	move.l %d6,%d3
	addq.l #1,%d3
	move.w -1084(%a5),%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3961
	cmp.l %d3,%a1
	jeq .L3465
	move.w %a0,%d0
	move.l %d3,%d6
	jra .L3469
.L3960:
	move.l %d6,-(%sp)
	move.l -1176(%a5),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d6
.L3477:
	move.l -1176(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1116(%a5),-(%sp)
	jsr memcpy
	addq.l #1,%d7
	move.l %d5,%d1
	lea (12,%sp),%sp
	cmp.l %d5,%d6
	jls .L3485
	move.l %d6,%d1
.L3485:
	move.l -1176(%a5),%d3
	add.l %d3,-1116(%a5)
	cmp.l %d5,%d6
	jcc .L3465
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
	jra .L3474
.L3584:
	move.l %d2,%d0
	moveq #1,%d6
	jra .L3477
.L3961:
	move.l %d6,-(%sp)
	move.l -1176(%a5),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d6
.L3470:
	pea 5.w
	move.l -1104(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1116(%a5),-(%sp)
	jsr mirror
	addq.l #1,%d7
	move.l %d5,%d1
	lea (16,%sp),%sp
	cmp.l %d5,%d6
	jls .L3472
	move.l %d6,%d1
.L3472:
	move.l -1176(%a5),%d3
	add.l %d3,-1116(%a5)
	cmp.l %d5,%d6
	jcc .L3465
	move.w %d4,%d0
	add.w %d6,%d0
	muls.w -1084(%a5),%d0
	move.l %d1,%a1
	jra .L3469
.L3583:
	move.l %d2,%d0
	moveq #1,%d6
	jra .L3470
.L3585:
	move.l -1172(%a5),%d6
	clr.l -1172(%a5)
	jra .L3496
.L3552:
	move.w #172,%d2
	move.l -1168(%a5),(%a4)
	move.l -1148(%a5),4(%a4)
	move.w %d3,8(%a4)
	move.w %d2,10(%a4)
	move.b #1,12(%a4)
	addq.l #1,%d7
	lea (14,%a4),%a4
	jra .L3962
.L3950:
	addq.w #4,%d0
	move.w %d0,-1136(%a5)
.L3219:
	lea (-336,%a5),%a2
	move.l %d5,-1116(%a5)
.L3220:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3963
.L3221:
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
	jge .L3222
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3964
.L3223:
	cmp.w #9,%d0
	jgt .L3222
	move.l -1116(%a5),%d5
	cmp.w #168,%d2
	jhi .L3965
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1116(%a5)
	jra .L3220
.L3222:
	lea (14,%a2),%a2
	cmp.l %a2,%a4
	jeq .L3217
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3221
.L3963:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3221
.L3964:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3223
.L3965:
	addq.w #3,%d2
	move.l -1168(%a5),(%a4)
	move.l -1148(%a5),4(%a4)
	move.w %d3,8(%a4)
	move.w %d2,10(%a4)
	move.b #1,12(%a4)
	addq.l #1,%d7
	lea (14,%a4),%a4
	jra .L3962
.L3948:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3912:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3319:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3306:
.L3312:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3460:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_7
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3372:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_8
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3388:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_2
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3386:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3392:
	jsr f__RNvNtNtCs38epWEE32N0_4core9panicking11panic_const23panic_const_div_by_zero
.L3199:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3195:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3870:
	pea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3234:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_3_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3359:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3276:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3277:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3427:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_7
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3383:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_2_llvm_12263141191633142999
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3250:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_2
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3530:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_22
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3280:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3346:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3376:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_1_llvm_12263141191633142999
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3889:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_4_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3882:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_4
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3883:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L3893:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3533:
	pea g_anon_60f6be0070a06a64f97300aa68327897_12
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7picture, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L3967:
	move.l 8(%a5),%a0
	move.l 90(%a0),%a2
	move.l 94(%a0),%d2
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
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L3980
	clr.w %d0
.L3968:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3980:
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
	jeq .L3972
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L3970
	moveq #0,%d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L3971
.L3972:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L3975
	move.l 8(%a5),%a0
	add.l -44(%a5),%a0
	moveq #0,%d0
	move.b 430(%a0),%d0
	move.l %d0,%a4
	moveq #1,%d0
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L3973:
	cmp.b -21(%a5),%d5
	jne .L3974
	cmp.b -20(%a5),%d4
	jne .L3974
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L3981
.L3974:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L3972
.L3971:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L3973
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L3971
	jra .L3972
.L3981:
	move.l -52(%a5),-44(%a5)
	jra .L3972
.L3975:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L3970:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L3983:
	move.l 12(%a5),-(%sp)
	move.l 94(%a2),-(%sp)
	move.l 90(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L3984
	cmp.b #10,%d0
	jeq .L3984
.L3985:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L3986
	move.l 12(%a5),%a0
	add.l %a2,%a0
	cmp.b #1,367(%a0)
	jeq .L3987
	moveq #0,%d0
.L3988:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3984:
	btst #0,-2(%a5)
	jeq .L3985
	move.l -16(%a5),%d1
	jra .L3985
.L3987:
	move.w 14(%a5),%a0
	add.l %a0,%a0
	add.l %a0,%a0
	move.l 110(%a2,%a0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L3986:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L3998:
	moveq #0,%d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L3999
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4021
	move.l %a5,%d0
	add.l #367,%d0
	add.l 28(%sp),%d0
	move.l %d0,6(%sp)
.L4003:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L4004
	cmp.b #2,%d0
	jeq .L4005
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4022
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5begin_llvm_2512525509664520934
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L4003
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	moveq #0,%d0
.L4013:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3999:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	moveq #0,%d0
	jra .L4013
.L4004:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934
	addq.l #8,%sp
	tst.l %d0
	jeq .L4023
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4005:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	moveq #0,%d0
	jra .L4013
.L4022:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L4003
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	moveq #0,%d0
	jra .L4013
.L4023:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	moveq #0,%d0
	jra .L4013
.L4021:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_45_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need
	.section	.text.f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4025:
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
	jeq .L4059
.L4024:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4059:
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
	jeq .L4024
	move.l 50(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 50(%sp),%d0
	jcc .L4027
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4027:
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
.L4028:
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
	jne .L4028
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
.L4029:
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
.L4026:
.L4030:
	cmp.l %d3,%d4
	jls .L4031
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4031
	move.l (%a2),%d0
	addq.l #4,%a2
	moveq #0,%d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4036
	cmp.l %d5,%d6
	jeq .L4034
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
	jcc .L4035
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4036
.L4034:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4060
	cmp.b #1,%d0
	jeq .L4040
.L4036:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4030
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 88(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4029
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4060:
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
	jeq .L4039
	move.b #1,96(%sp,%d5.l)
.L4040:
	move.b (%a3),%d0
	jeq .L4061
	cmp.b #1,%d0
	jne .L4036
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4036
.L4039:
	move.b #2,96(%sp,%d5.l)
	jra .L4036
.L4061:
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
	jeq .L4062
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4036
.L4062:
	move.b #2,(%a3)
	jra .L4036
.L4031:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4035:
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
.L4064:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4084
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4066
.L4069:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4067:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4066:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4085
	clr.w -84(%a5)
.L4068:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4086
.L4076:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4070:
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
	jeq .L4073
	moveq #0,%d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4074:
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
	jne .L4067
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
	jne .L4074
.L4073:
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
.L4086:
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
	jne .L4067
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4070
.L4085:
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
	jeq .L4069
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
	jeq .L4076
	jra .L4086
.L4084:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4088:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4089
	move.l %d5,%d0
.L4089:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4087
	cmp.l %d0,%d4
	jcc .L4087
.L4092:
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a2,%d1
	add.l #2000,%d1
	add.l %d1,%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4093
.L4097:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	moveq #0,%d2
	move.w %a1,%d2
	moveq #0,%d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4094
	cmp.w #2000,%d1
	jhi .L4094
	cmp.l %d2,%d3
	jeq .L4109
	cmp.b #32,(%a2,%d2.l)
	jne .L4087
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4087
	cmp.l %d4,%d0
	jhi .L4097
.L4087:
	movem.l (%sp)+,#1084
	rts
.L4093:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4109:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_39_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4094:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_41_llvm_2512525509664520934
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear:
	lea (-28,%sp),%sp
	movem.l #8230,-(%sp)
.L4111:
	clr.l -(%sp)
	moveq #0,%d0
	move.b 59(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 60(%sp),-(%sp)
	lea (54,%sp),%a5
	move.l %a5,%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934
	lea (16,%sp),%sp
	btst #0,39(%sp)
	jne .L4133
.L4113:
.L4110:
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4133:
	move.l 40(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934
	addq.l #8,%sp
	move.l %d0,%a2
	move.l %d1,18(%sp)
	cmp.w #0,%a2
	jeq .L4110
	moveq #4,%d1
	move.l %d1,38(%sp)
	move.l 38(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+202
	jeq .L4114
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4134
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
	jhi .L4135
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
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28,%d1
	jeq .L4122
	move.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4123
	sub.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24,%d1
	sub.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38,%a0
	cmp.w %a0,%d1
	jhi .L4136
	sub.l %a5,%a5
	lea (16,%a5),%a5
.L4117:
.L4120:
	tst.b %d0
	jeq .L4124
.L4137:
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
.L4121:
	add.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER,%a5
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
.L4114:
	moveq #4,%d0
	move.l %d0,34(%sp)
	lea (34,%sp),%a0
	move.l 34(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4122:
	move.w #16,%a5
	tst.b %d0
	jne .L4137
.L4124:
	moveq #2,%d0
	move.l #__udivsi3,30(%sp)
	add.l #g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER,%a5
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
	jra .L4114
.L4123:
	move.w #30,%a5
	jra .L4120
.L4136:
	move.w #14,%a5
	lea (16,%a5),%a5
	jra .L4120
.L4134:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4135:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4139:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4140
	cmp.l %a1,%d0
	jcc .L4142
	move.b (%a0,%d0.l),%d3
.L4144:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4145:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4146
.L4151:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4147:
.L4140:
	cmp.l %a1,%d0
	jcs .L4143
.L4142:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4151
.L4146:
	btst #0,%d1
	jeq .L4152
.L4148:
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
.L4153:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4143:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4145
.L4152:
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
	jra .L4153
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
.L4155:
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
	jne .L4156
.L4170:
	clr.w %d0
.L4157:
	move.l %d4,%a0
	move.w %d0,(%a0)
	move.l %d5,2(%a0)
	move.l %d4,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4156:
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
	jhi .L4181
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
	jeq .L4159
	btst #0,79(%sp)
	jne .L4160
	btst #0,73(%sp)
	jne .L4182
	tst.w 66(%sp)
	jeq .L4169
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4168:
	cmp.w %a2,%d0
	jne .L4169
	cmp.w %a3,%d1
	jeq .L4159
.L4169:
	move.w #1,78(%sp)
	move.w %a2,80(%sp)
	move.w %a3,82(%sp)
.L4159:
	lea (46,%sp),%a2
	move.l 66(%sp),(%a2)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	lea (40,%sp),%a4
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules4walkNtB4_3Way4next,%a3
.L4162:
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4163
	cmp.w 42(%sp),%d2
	jne .L4164
	cmp.w 44(%sp),%d3
	jeq .L4162
.L4164:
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
.L4163:
	move.w #2,(%a6)
	cmp.b #-1,39(%sp)
	jeq .L4170
	move.b 39(%sp),71(%a6)
	clr.w %d0
	jra .L4157
.L4160:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4168
.L4182:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4168
.L4181:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 188(%sp),%a3
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4184:
	cmp.b #2,%d5
	jeq .L4211
	move.l 538(%a3),%d2
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_16,46(%sp)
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
	lea f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board,%a2
.L4187:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4187
	moveq #46,%d3
	add.l %sp,%d3
.L4188:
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
.L4194:
	move.w #50,%a0
.L4196:
	move.l (%a5),%d1
.L4195:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4195
	subq.l #1,%a0
	cmp.w #0,%a0
	jne .L4196
	cmp.b #2,%d5
	jne .L4197
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN,%a0
	lea g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a1
	lea (12,%sp),%sp
.L4198:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5parts4SEEN+24,%a0
	jne .L4198
	tst.b %d0
	jeq .L4194
.L4197:
	move.w #0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+254
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_17,36(%sp)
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
.L4199:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4199
	movem.l (%sp)+,#11516
	lea (148,%sp),%sp
	rts
.L4211:
	lea (100,%sp),%a5
	pea 84.w
	clr.l -(%sp)
	move.l %a5,-(%sp)
	jsr memset
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_14,%a0
	lea (12,%sp),%sp
	moveq #0,%d0
.L4186:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4189
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4189:
	addq.l #1,%a0
	cmp.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_14+12,%a0
	jne .L4186
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a5,-(%sp)
	jsr (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_15,%a0
	addq.l #8,%sp
.L4190:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4191
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4191:
	addq.l #1,%a0
	cmp.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_15+16,%a0
	jne .L4190
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4212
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
	lea f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4193:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4193
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+254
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
	jra .L4194
.L4212:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d2,-(%sp)
	move.b 19(%a5),%d0
	move.w 22(%a5),-168(%a5)
.L4214:
	cmp.b #7,%d0
	jhi .L4220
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
	jeq .L4220
	move.w -168(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,-163(%a5)
	jeq .L4216
	cmp.b #2,%d2
	jne .L4220
	cmp.b #7,-167(%a5)
	jhi .L4220
	move.w -168(%a5),%d2
	and.w #255,%d2
	mulu.w #74,%d2
	add.l %d2,%a0
	move.l %a0,-162(%a5)
	cmp.b 70(%a0),%d1
	jeq .L4287
.L4218:
.L4219:
.L4220:
	moveq #2,%d0
.L4221:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4216:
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
	jhi .L4220
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4220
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
	jcs .L4288
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4228:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4229
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4230:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4290:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4287:
	cmp.b -167(%a5),%d0
	jne .L4289
	move.l -146(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4294:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4229:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4290
.L4288:
	lsl.w #4,%d1
	jra .L4228
.L4289:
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
	jmi .L4291
.L4232:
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
	jlt .L4292
	move.l -146(%a5),%d1
.L4233:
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
	jgt .L4234
	move.l -174(%a5),%d1
	add.l %d1,%d1
	move.l -174(%a5),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jle .L4234
	move.w -132(%a5),%a1
	move.l %a1,-118(%a5)
	sub.l -126(%a5),%a1
	move.l %a1,-122(%a5)
	jmi .L4293
	move.l -122(%a5),%a1
.L4235:
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %a1,%d0
	cmp.l %d0,%d1
	jle .L4234
	move.w -162(%a5),%d2
	cmp.w -134(%a5),%d2
	jne .L4270
	move.w -132(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4270
	st -163(%a5)
.L4236:
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4302:
	clr.b %d0
	jra .L4294
.L4291:
	add.l #255,%d0
	jra .L4232
.L4234:
	move.l -154(%a5),-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -150(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -158(%a5),%d0
	jhi .L4295
	move.l -158(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -150(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -146(%a5)
	jlt .L4296
.L4244:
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
	jeq .L4245
	move.w -66(%a5),-174(%a5)
	move.w -64(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
.L4248:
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
	jmi .L4297
.L4249:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jlt .L4298
.L4255:
	move.w -162(%a5),%d2
	cmp.w -174(%a5),%d2
	jne .L4271
	move.w -170(%a5),%d2
	cmp.w -158(%a5),%d2
	jne .L4271
	st -163(%a5)
.L4256:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4300:
	clr.b %d0
	jra .L4294
.L4297:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jge .L4255
	jra .L4298
.L4296:
	move.l -174(%a5),%d2
	neg.l %d2
	move.l %d2,-138(%a5)
	jra .L4244
.L4298:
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
	jeq .L4251
	move.w -86(%a5),-134(%a5)
	move.w -84(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
.L4254:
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
	jge .L4255
	move.w -132(%a5),-158(%a5)
	move.w -134(%a5),-174(%a5)
	jra .L4255
.L4245:
	btst #0,-73(%a5)
	jeq .L4247
	move.w -72(%a5),-174(%a5)
	move.w -70(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4248
.L4271:
	move.w -174(%a5),%a1
	move.l -130(%a5),%d1
	sub.l %a1,%d1
	move.w -158(%a5),%a0
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4299
	tst.l %d0
	jlt .L4262
	cmp.l %d1,%d0
	jls .L4269
.L4260:
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
.L4301:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4300
.L4262:
	sub.l -126(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4260
.L4269:
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4300
.L4247:
	btst #0,-79(%a5)
	jeq .L4266
	move.w -78(%a5),-174(%a5)
	move.w -76(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4248
.L4292:
	move.l -130(%a5),%d1
	sub.l %a0,%d1
	jra .L4233
.L4266:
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
	jpl .L4249
	jra .L4297
.L4299:
	sub.l -130(%a5),%a1
	tst.l %d0
	jlt .L4259
	cmp.l %d0,%a1
	jcc .L4256
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4301
.L4251:
	btst #0,-93(%a5)
	jeq .L4253
	move.w -92(%a5),-134(%a5)
	move.w -90(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4254
.L4253:
	btst #0,-99(%a5)
	jeq .L4254
	move.w -98(%a5),-134(%a5)
	move.w -96(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4254
.L4293:
	move.l -126(%a5),%a1
	sub.l -118(%a5),%a1
	jra .L4235
.L4259:
	sub.l -126(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4256
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4301
.L4270:
	move.l -130(%a5),%d0
	sub.l %a0,%d0
	move.l -126(%a5),%d1
	sub.l -118(%a5),%d1
	tst.l %d0
	jlt .L4238
	move.l %d0,-146(%a5)
.L4238:
	tst.l %d1
	jlt .L4239
	move.l %d1,-122(%a5)
.L4239:
	move.l -146(%a5),%d2
	cmp.l -122(%a5),%d2
	jcc .L4240
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4302
.L4240:
	tst.l %d0
	jlt .L4236
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4302
.L4295:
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
.L4304:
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
	jls .L4318
	move.l (%a2),%a3
	sub.l %a5,%a5
	move.l #.L4310,%a4
.L4350:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4307
	cmp.b #8,%d0
	jhi .L4308
	and.l #255,%d0
	add.l %d0,%d0
	move.w (%a4,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4310:
	.word .L4307-.L4310
	.word .L4317-.L4310
	.word .L4316-.L4310
	.word .L4315-.L4310
	.word .L4314-.L4310
	.word .L4313-.L4310
	.word .L4312-.L4310
	.word .L4311-.L4310
	.word .L4309-.L4310
.L4307:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#31772
	lea (44,%sp),%sp
	rts
.L4311:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4318
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4367
.L4319:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4341
	move.w %a5,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea 44(%sp,%d1.l),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4340:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4350
.L4318:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4312:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4318
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4368
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a6,%d0.l),%d0
	addq.l #3,%d3
	move.l %d3,8(%a2)
	cmp.l %d1,%d2
	jls .L4318
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	jra .L4319
.L4316:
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
	jra .L4319
.L4317:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4318
	move.b (%a3,%a0.l),%d0
	ext.w %d0
	ext.l %d0
	jra .L4319
.L4309:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d4
	cmp.l %d0,%d4
	jcs .L4369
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
	jhi .L4350
	jra .L4318
.L4314:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4318
	moveq #0,%d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4319
.L4313:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4318
	move.b (%a3,%a0.l),%d1
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L4370
	lea (%a6,%d0.l),%a0
	moveq #0,%d0
	move.b 1680(%a0),%d0
	jra .L4319
.L4315:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4318
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4371
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea (%a6,%d0.l),%a0
	move.l 1776(%a0),%d0
	jra .L4319
.L4308:
	lea (-2,%a5),%a0
	moveq #7,%d3
	cmp.l %a0,%d3
	jcs .L4362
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
	jhi .L4331
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4333(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4333:
	.word .L4339-.L4333
	.word .L4338-.L4333
	.word .L4337-.L4333
	.word .L4336-.L4333
	.word .L4335-.L4333
	.word .L4334-.L4333
	.word .L4332-.L4333
.L4367:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	moveq #0,%d0
	move.b %d1,%d0
	jra .L4319
.L4334:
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
	jhi .L4350
	jra .L4318
.L4332:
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
	jmi .L4364
.L4345:
	subq.l #1,%a5
.L4372:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4350
	jra .L4318
.L4339:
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
	jhi .L4350
	jra .L4318
.L4338:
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
	jhi .L4350
	jra .L4318
.L4337:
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
	jhi .L4350
	jra .L4318
.L4336:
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
	jhi .L4350
	jra .L4318
.L4335:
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
	jhi .L4350
	jra .L4318
.L4331:
	move.l %d3,%d0
	sub.l %a1,%d0
	move.l %a1,%d4
	eor.l %d3,%d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	eor.l %d0,%d4
	not.l %d4
	and.l 40(%sp),%d4
	jpl .L4345
.L4364:
	move.l %d3,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4372
.L4362:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_38
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4341:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4371:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4370:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_35
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4369:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_37
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4368:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_36
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news:
	link.w %a5,#-936
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4374:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4463
	lea (2341,%a0),%a1
	clr.b -905(%a5)
	clr.b -906(%a5)
	clr.b %d5
	move.l #-552,%d4
	add.l %a5,%d4
	move.l %d4,-894(%a5)
.L4376:
	move.b 2340(%a0),%d1
	cmp.b #31,%d1
	jhi .L4377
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
	jeq .L4378
	cmp.b #1,%d0
	jls .L4380
	move.b %d2,%d7
	subq.b #2,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4383(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4383:
	.word .L4387-.L4383
	.word .L4386-.L4383
	.word .L4380-.L4383
	.word .L4385-.L4383
	.word .L4384-.L4383
	.word .L4382-.L4383
.L4380:
	move.w %d2,504(%a6)
.L4393:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4376
.L4378:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -906(%a5)
	jeq .L4373
	tst.b -905(%a5)
	jeq .L4527
.L4375:
.L4373:
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4384:
	btst #0,502(%a6)
	jeq .L4393
	cmp.b 503(%a6),%d2
	jne .L4393
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4376
	jra .L4378
.L4385:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4395
	tst.b %d0
	jne .L4528
.L4477:
	moveq #0,%d0
.L4460:
	move.l %d0,642(%a6)
	move.b #1,-906(%a5)
.L4544:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4376
	jra .L4378
.L4386:
	move.l 534(%a6),%d2
	moveq #0,%d3
	move.b %d7,%d3
	cmp.b #-1,%d7
	jne .L4529
	move.b #1,-905(%a5)
.L4391:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4541:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4376
	jra .L4378
.L4387:
	cmp.w #2,222(%a6)
	jeq .L4400
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4530
.L4400:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4390
	cmp.b 498(%a6),%d7
	jne .L4390
.L4401:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4395
	tst.b %d0
	jne .L4531
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4455
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4457
.L4476:
	moveq #0,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4546:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4376
	jra .L4378
.L4382:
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
	jne .L4376
	jra .L4378
.L4390:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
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
.L4402:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -916(%a5),-(%sp)
	pea 6.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -828(%a5)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need
	move.l -828(%a5),-932(%a5)
	lea (24,%sp),%sp
	jeq .L4532
	move.l -824(%a5),-920(%a5)
	moveq #1,%d0
	cmp.l -920(%a5),%d0
	jcc .L4455
	move.l 582(%a6),%d1
	move.l 586(%a6),%a1
	move.l %d1,%d0
	sub.l %a1,%d0
	cmp.l #4255,%d0
	jls .L4407
	move.l -932(%a5),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.l 578(%a6),%a4
	lea (4256,%a1),%a0
	move.l %a0,586(%a6)
	cmp.w #0,%a4
	jeq .L4407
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
	jcs .L4407
	move.l %a0,%d4
	add.l %d0,%d4
	add.l #1808,%d0
	move.l %d1,%a1
	sub.l %d4,%a1
	cmp.l %d0,%a1
	jcs .L4533
	move.l %d4,%d6
	add.l %d0,%d6
	move.l %d1,%a1
	sub.l %d6,%a1
	cmp.l %d0,%a1
	jcs .L4534
	add.l %d6,%d0
	move.l %d0,586(%a6)
	move.l %d1,%a1
	sub.l %d0,%a1
	cmp.w #4319,%a1
	jls .L4407
	move.l 578(%a6),%d2
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %d1,%a1
	sub.l %a2,%a1
	cmp.w #1151,%a1
	jls .L4478
	tst.l %d2
	jeq .L4478
	move.l %d0,%d5
	add.l #5472,%d5
	sub.l %d5,%d1
	cmp.l #28671,%d1
	jhi .L4465
	cmp.l #24575,%d1
	jhi .L4466
	cmp.l #20479,%d1
	jhi .L4467
	cmp.l #16383,%d1
	jhi .L4468
	cmp.l #12287,%d1
	jhi .L4469
	cmp.l #8191,%d1
	jls .L4535
	move.l #8192,%d7
	move.w #13664,%a1
.L4416:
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
.L4417:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %d4,%a0
	jne .L4417
	move.b -895(%a5),-2(%a5)
	move.l -932(%a5),-148(%a5)
	move.l -920(%a5),-144(%a5)
	moveq #1,%d5
	move.l %d5,-140(%a5)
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
	moveq #5,%d6
	move.l %d6,-210(%a5)
	move.l %d3,-206(%a5)
	move.l %a1,-202(%a5)
	move.l -928(%a5),-198(%a5)
	move.l #180,-194(%a5)
	moveq #5,%d7
	move.l %d7,-190(%a5)
	move.l %d3,-186(%a5)
	move.l -900(%a5),-182(%a5)
	move.l -928(%a5),-178(%a5)
	move.l #180,-174(%a5)
	moveq #5,%d0
	move.l %d0,-170(%a5)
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
	jcc .L4418
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4536
	moveq #90,%d6
	add.l %d2,%d6
	moveq #94,%d7
	add.l %d2,%d7
	move.l #f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find,-936(%a5)
.L4424:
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
	move.w -880(%a5),%d5
	lea (20,%sp),%sp
	jeq .L4425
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
	jcs .L4407
	move.l 578(%a6),%d0
	add.l %a0,%d1
	move.l %d1,586(%a6)
	tst.l %d0
	jeq .L4407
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
	moveq #1,%d5
.L4425:
	move.l %a6,-(%sp)
	move.l -920(%a5),-(%sp)
	move.l -932(%a5),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsh7R2XM2uRrI_8ami_game4playNtB11_4Play4show0EB13_
	lea (12,%sp),%sp
	move.b %d0,-936(%a5)
	move.l -900(%a5),-770(%a5)
	move.l -928(%a5),-766(%a5)
	move.l #180,-762(%a5)
	moveq #5,%d2
	move.l %d2,-758(%a5)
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
	moveq #1,%d4
	move.l %d4,-932(%a5)
	moveq #0,%d0
	cmp.w #2,%d3
	jeq .L4428
.L4540:
	muls.w #22,%d0
	lea (-772,%a5),%a1
	lea (%a1,%d0.l),%a0
	move.l 2(%a0),-920(%a5)
	move.l 10(%a0),%d6
	move.l 14(%a0),-924(%a5)
	move.l 18(%a0),%d4
	move.l %d1,%d7
	addq.l #1,%d7
	move.l %d7,-684(%a5)
	move.l 534(%a6),%a2
	move.l 530(%a6),%a3
	tst.l %d1
	jeq .L4429
	move.b -912(%a5),%d3
	neg.b %d3
.L4430:
	moveq #0,%d2
	move.b %d3,%d2
	move.l %d2,-(%sp)
	move.l -916(%a5),-(%sp)
	pea 5.w
	move.l %a2,-(%sp)
	lea (-874,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934
	lea (16,%sp),%sp
	btst #0,-873(%a5)
	jeq .L4471
	move.l -872(%a5),-928(%a5)
	lea __mulsi3,%a4
	move.l -924(%a5),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	addq.l #4,%sp
	move.l %d4,(%sp)
	move.l %d0,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%d6
	move.l -928(%a5),-(%sp)
	move.l 94(%a2),-(%sp)
	move.l 90(%a2),-(%sp)
	pea -798(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	move.l -794(%a5),%d4
	lea (16,%sp),%sp
	cmp.l %d6,%d4
	jhi .L4472
	move.l %d2,-(%sp)
	move.l -916(%a5),-(%sp)
	pea 5.w
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -844(%a5)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need
	move.l -844(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4537
	move.l -840(%a5),%d1
	btst #0,-784(%a5)
	jne .L4538
	cmp.l %d4,%d1
	jne .L4439
	move.l %d4,-(%sp)
	move.l %d0,-(%sp)
	move.l -920(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4440:
	moveq #3,%d0
	cmp.l %d7,%d0
	jeq .L4539
	move.b %d3,-5(%a5,%d7.l)
	moveq #2,%d1
	cmp.l -932(%a5),%d1
	jeq .L4428
	move.w -750(%a5),%d3
	moveq #1,%d0
	moveq #2,%d1
	move.l %d1,-932(%a5)
	tst.w %d3
	jeq .L4428
	move.l %d7,%d1
	cmp.w #2,%d3
	jne .L4540
.L4428:
	move.b -895(%a5),%d7
	move.w -276(%a5),%d3
	move.l %a5,%d2
	add.l #-552,%d2
	pea 274.w
	pea -274(%a5)
	move.l %d2,-(%sp)
	jsr memcpy
	move.w %d5,222(%a6)
	move.w %d3,224(%a6)
	pea 274.w
	move.l %d2,-(%sp)
	pea 226(%a6)
	jsr memcpy
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	sub.l -890(%a5),%d1
	moveq #7,%d0
	and.l %d7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a0
	move.w %d1,184(%a0)
	lea (24,%sp),%sp
	jra .L4401
.L4529:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-856,%a5),%a0
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-855(%a5)
	jeq .L4391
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
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4541
.L4532:
	move.b -824(%a5),%d0
	move.b -823(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4405:
	cmp.b #2,%d1
	jne .L4542
.L4438:
	moveq #0,%d1
	move.b %d0,%d1
.L4431:
	moveq #0,%d0
	move.b -896(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4402
.L4463:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4528:
	and.l #255,%d0
	add.l #188,%d0
	add.l %a6,%d0
	lea (188,%a6),%a0
.L4461:
	cmp.b (%a0),%d7
	jeq .L4543
.L4462:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4477
	cmp.b (%a0),%d7
	jne .L4462
.L4543:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-906(%a5)
	jra .L4544
.L4530:
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7picture,%a2
.L4399:
	cmp.b #56,%d0
	jls .L4403
	moveq #56,%d0
.L4403:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4400
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4399
	jra .L4400
.L4531:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4452:
	cmp.b 12(%a0),%d0
	jeq .L4545
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4452
	clr.w %d1
.L4454:
	move.l 352(%a6),%a0
	moveq #1,%d4
	cmp.l 356(%a6),%d4
	jcc .L4455
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4457
	cmp.w #159,%d1
	jle .L4476
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4459
	move.l %d1,%d0
.L4459:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4546
.L4465:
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
	jra .L4417
.L4527:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4468:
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
	jra .L4417
.L4429:
	move.b -936(%a5),%d3
	jra .L4430
.L4545:
	move.w 4(%a0),%d1
	jra .L4454
.L4536:
	cmp.b #8,%d0
	jls .L4421
	moveq #8,%d0
.L4421:
	and.l #255,%d0
	move.l %d0,-904(%a5)
	lea (-132,%a5),%a4
	moveq #0,%d3
	move.w #90,%a3
	add.l %d2,%a3
	move.w #94,%a2
	add.l %d2,%a2
	move.l #f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find,-936(%a5)
	move.l %a6,-924(%a5)
	move.l %d2,%a6
.L4422:
	move.w -908(%a5),-812(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	moveq #0,%d0
.L4423:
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
	jne .L4547
.L4448:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4473
.L4549:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -904(%a5),%d3
	jne .L4422
	move.l -924(%a5),%a6
	jra .L4424
.L4547:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l -924(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -836(%a5)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need
	move.l -836(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4548
	move.l -832(%a5),4(%a4)
	move.l %d0,(%a4)
	moveq #1,%d0
	move.l %d0,8(%a4)
	clr.l 12(%a4)
	move.l -924(%a5),%a0
	move.l 534(%a0),%a6
	lea (90,%a6),%a3
	move.l %a3,%d6
	lea (94,%a6),%a2
	move.l %a2,%d7
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4549
.L4473:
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
	jeq .L4448
	jra .L4547
.L4538:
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
	jeq .L4440
	move.b -885(%a5),-886(%a5)
	move.b -885(%a5),-896(%a5)
	moveq #3,%d0
	moveq #0,%d1
	move.b %d0,%d1
	jra .L4431
.L4466:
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
	jra .L4417
.L4467:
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
	jra .L4417
.L4469:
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
	jra .L4417
.L4548:
	move.l -924(%a5),%a6
	move.b -832(%a5),%d0
	move.b -831(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4438
	jra .L4542
.L4407:
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4537:
	move.b -840(%a5),%d0
	jne .L4517
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4step_llvm_2512525509664520934,%a4
.L4433:
	tst.w (%a2)
	jeq .L4550
	pea 1.w
	pea 11264.w
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	lea (-884,%a5),%a0
	jsr (%a4)
	move.b -884(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4433
	move.b -883(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -896(%a5),-886(%a5)
	move.b -896(%a5),-885(%a5)
	cmp.b #2,%d1
	jeq .L4438
.L4542:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -896(%a5),%d2
	or.w %d0,%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4550:
	move.b #1,366(%a2)
	lea (24,%a3),%a3
	clr.l -(%sp)
	move.l -920(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	move.l %a3,-(%sp)
	pea 6(%a2)
	lea (-882,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5begin
	move.b -882(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4519
	lea f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4step,%a4
.L4442:
	pea 1.w
	pea 11264.w
	move.l %a3,-(%sp)
	pea 6(%a2)
	jsr (%a4)
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4445
	btst #0,%d0
	jeq .L4442
	jra .L4440
.L4445:
	move.b %d0,-896(%a5)
	and.l #65535,%d1
	move.b %d0,-886(%a5)
	move.b %d0,-885(%a5)
	moveq #0,%d0
	move.b -896(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4402
.L4534:
	move.l %d6,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4533:
	move.l %d4,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4478:
	move.l %a2,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4472:
	move.b -886(%a5),-896(%a5)
	moveq #3,%d1
	moveq #0,%d0
	move.b -896(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4402
.L4471:
	move.w #256,%d2
.L4409:
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4535:
	move.l %d5,586(%a6)
	clr.w %d2
	move.b -896(%a5),%d2
	move.w %d2,%d0
	movem.l -976(%a5),#23804
	unlk %a5
	rts
.L4519:
	move.b -881(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -896(%a5),-886(%a5)
	move.b -896(%a5),-885(%a5)
	cmp.b #2,%d1
	jeq .L4438
	jra .L4542
.L4517:
	move.b -839(%a5),-896(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -896(%a5),-886(%a5)
	move.b -896(%a5),-885(%a5)
	cmp.b #2,%d1
	jeq .L4438
	jra .L4542
.L4539:
	pea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_39
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4377:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_13
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4455:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4439:
	jsr (f__RNvNvNtCs38epWEE32N0_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
.L4418:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4395:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4457:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_5
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news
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
	jeq .L4552
	cmp.l %d1,%d0
	jcc .L4864
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4554:
	cmp.l %d1,%a0
	jcs .L4557
.L4873:
	clr.b %d2
.L4558:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4566
.L4565:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4567:
	move.b (%a2,%a1.l),(%a0)
.L4564:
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
	jcc .L4568
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L4865
	tst.b %d0
	jeq .L4628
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
.L4574:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4575
	cmp.l %a0,%d0
	jcc .L4866
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
.L4838:
	cmp.l %a0,%d1
	jcc .L4582
.L4580:
	move.b (%a1,%d1.l),71(%a2)
.L4581:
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
	jeq .L4586
.L4875:
	cmp.l %d1,%d0
	jcc .L4839
	move.b (%a0,%d0.l),72(%a2)
.L4590:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4588:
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
	jeq .L4591
	cmp.l %a0,%d0
	jcc .L4840
	move.b (%a1,%d0.l),%d1
.L4595:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4593:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4596
	move.w #2,(%a2)
.L4597:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4615
	cmp.l %a0,%d0
	jcc .L4841
	move.b (%a1,%d0.l),%d1
.L4619:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4617:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4620
	move.b #2,59(%a2)
.L4621:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4574
.L4892:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4628:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L4867
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4629
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d3
	add.l #1744,%d3
	and.l #255,%d0
	add.l #1679,%d0
	move.l %d0,%d2
	add.l %d6,%d2
	move.l 12(%a5),-32(%a5)
.L4632:
	move.l -32(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%d1
	move.l 10(%a3),%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4868
	cmp.l %d1,%d0
	jcc .L4855
	move.b (%a0,%d0.l),(%a2)
.L4757:
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
.L4755:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs1svuU70v26n_9ami_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jeq .L4869
.L4831:
.L4631:
	addq.l #1,%a2
	cmp.l %a2,%d3
	jne .L4632
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_17
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4552:
	cmp.l %d1,%d0
	jcc .L4870
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4554
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L4871
.L4559:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L4872
	cmp.l %a0,%a1
	jcs .L4565
.L4566:
	clr.b %d2
	jra .L4564
.L4870:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4559
.L4871:
	cmp.l %a1,%d1
	jls .L4566
	clr.b %d2
.L4563:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4564
.L4864:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L4873
.L4557:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4565
	jra .L4566
.L4575:
	cmp.l %a0,%d0
	jcc .L4874
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L4838
	cmp.l %a0,%d1
	jcs .L4585
.L4582:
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
	jne .L4875
.L4586:
	cmp.l %d1,%d0
	jcc .L4839
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4588
.L4855:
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
	jne .L4831
.L4869:
	move.l %a6,12(%a5)
.L4629:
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
	jhi .L4876
	tst.b %d0
	jeq .L4636
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4877
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4637:
	cmp.l %a0,%d1
	jls .L4878
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4637
.L4843:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
.L4636:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d0
	cmp.b #64,%d0
	jhi .L4647
	tst.b %d0
	jeq .L4652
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
.L4651:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d3,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4651
	move.l -32(%a5),12(%a5)
.L4652:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L4879
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L4880
	tst.b %d0
	jeq .L4655
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4881
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4656:
	cmp.l %a0,%d1
	jls .L4882
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4656
.L4844:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4655:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L4883
	move.l 16(%a5),%a2
	moveq #0,%d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4667
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4884
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4668:
	cmp.l %a0,%d1
	jls .L4885
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4668
.L4845:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4667:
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
.L4678:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a1
	jsr (%a1)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4679
.L4744:
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4678
.L4900:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L4886
	cmp.l %a0,%d0
	jcc .L4846
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4686:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4684:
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
	jeq .L4687
.L4905:
	cmp.l %a0,%d0
	jcc .L4887
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L4847
.L4692:
	move.b (%a1,%d1.l),%d3
.L4693:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jne .L4697
.L4902:
	move.l %d6,%a0
	clr.w (%a0)
.L4698:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L4888
	tst.b %d0
	jeq .L4702
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4889
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4703:
	cmp.l %a0,%d1
	jls .L4890
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4703
.L4849:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4702:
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
	jhi .L4713
	tst.b %d3
	jeq .L4728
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
.L4717:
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
	jeq .L4718
	cmp.l %d1,%d0
	jcc .L4850
	move.b (%a0,%d0.l),(%a3)
.L4722:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4720:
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
	jeq .L4723
	cmp.l %d1,%d0
	jcc .L4851
	move.b (%a0,%d0.l),(%a6)
.L4727:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4725:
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
	jne .L4717
.L4904:
	move.l -32(%a5),12(%a5)
	move.l %d2,%a3
.L4728:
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
	jeq .L4891
	cmp.l %a0,%d1
	jcs .L4729
	clr.b %d0
	clr.b %d2
.L4730:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4868:
	cmp.l %d1,%d0
	jcc .L4855
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
	jra .L4755
.L4874:
	cmp.l %a0,%d1
	jcc .L4582
	clr.b %d2
.L4585:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4581
.L4620:
	lea (46,%a2),%a0
	moveq #59,%d2
	add.l %a2,%d2
	cmp.b #2,%d4
	jeq .L4807
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4622:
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
	jeq .L4623
	cmp.l %d1,%d0
	jcc .L4842
	move.b (%a0,%d0.l),58(%a2)
.L4627:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4625:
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
.L4897:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4574
	jra .L4892
.L4841:
	clr.b %d2
	jra .L4617
.L4615:
	cmp.l %a0,%d0
	jcc .L4841
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	jra .L4617
.L4596:
	cmp.w #2,%d2
	jeq .L4893
.L4598:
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
	jeq .L4599
.L4895:
	cmp.l %d1,%d0
	jcc .L4894
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4605
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4606:
	move.b (%a0,%a1.l),18(%a2)
.L4610:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4614
	move.b (%a0,%a1.l),19(%a2)
.L4613:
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
	jra .L4597
.L4893:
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
	jne .L4895
.L4599:
	cmp.l %d1,%d0
	jcc .L4896
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4608
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4609:
	move.b 18(%a2),(%a0,%a1.l)
.L4611:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4614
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
	jra .L4597
.L4840:
	clr.b %d4
	jra .L4593
.L4591:
	cmp.l %a0,%d0
	jcc .L4840
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4593
.L4839:
	clr.b %d1
	jra .L4588
.L4614:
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
	jra .L4597
.L4842:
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
	jra .L4897
.L4623:
	cmp.l %d1,%d0
	jcc .L4842
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4625
.L4866:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4582
	clr.b %d2
	move.b (%a1,%d1.l),71(%a2)
	jra .L4581
.L4679:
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
	jeq .L4898
	cmp.l %a0,%d0
	jcc .L4899
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
.L4853:
	cmp.l %a0,%d1
	jcc .L4739
.L4737:
	move.b (%a1,%d1.l),8(%a2)
.L4738:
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
	jhi .L4743
	tst.b %d0
	jeq .L4744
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
.L4746:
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
	jeq .L4747
	cmp.l %d1,%d0
	jcc .L4854
	move.b (%a1,%d0.l),(%a3)
.L4751:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4749:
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
	jne .L4746
.L4903:
	move.l %d7,%a2
	move.l -28(%a5),%d7
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4678
	jra .L4900
.L4898:
	cmp.l %a0,%d0
	jcc .L4901
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L4853
	cmp.l %a0,%d1
	jcs .L4742
.L4739:
	clr.b %d3
	jra .L4738
.L4887:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4769
.L4847:
	move.b %d4,%d3
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jeq .L4902
.L4697:
	btst #0,%d4
	jeq .L4699
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4700:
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
	jra .L4698
.L4854:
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
	jne .L4746
	jra .L4903
.L4747:
	cmp.l %d1,%d0
	jcc .L4854
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4749
.L4851:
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
	jne .L4717
	jra .L4904
.L4723:
	cmp.l %d1,%d0
	jcc .L4851
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4725
.L4850:
	clr.b %d1
	jra .L4720
.L4718:
	cmp.l %d1,%d0
	jcc .L4850
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4720
.L4901:
	cmp.l %a0,%d1
	jcc .L4739
	clr.b %d3
.L4742:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4738
.L4885:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4834
	clr.b %d3
	jra .L4668
.L4878:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4832
	clr.b %d3
	jra .L4637
.L4882:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4833
	clr.b %d3
	jra .L4656
.L4890:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4835
	clr.b %d3
	jra .L4703
.L4899:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4739
	clr.b %d3
	move.b (%a1,%d1.l),8(%a2)
	jra .L4738
.L4608:
	clr.b %d2
	jra .L4611
.L4896:
	cmp.l %d1,%a1
	jcc .L4608
	clr.b %d2
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4611
.L4894:
	cmp.l %d1,%a1
	jcc .L4605
	clr.b %d2
	move.b (%a0,%a1.l),18(%a2)
	jra .L4610
.L4605:
	clr.b %d2
	jra .L4610
.L4846:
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
	jne .L4905
.L4687:
	cmp.l %a0,%d0
	jcc .L4906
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
	jeq .L4907
	cmp.l %a0,%d1
	jcs .L4692
.L4848:
	clr.b %d5
	jra .L4693
.L4886:
	cmp.l %a0,%d0
	jcc .L4846
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4684
.L4891:
	cmp.l %a0,%d1
	jcs .L4731
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4807:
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
	jra .L4622
.L4729:
	move.b (%a1,%d1.l),2251(%a6)
.L4732:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L4908:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4833:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4655
.L4731:
	move.b 2251(%a6),(%a1,%d1.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L4908
.L4699:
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
	jra .L4698
.L4834:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4667
.L4832:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
	jra .L4636
.L4835:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4702
.L4906:
	move.w (%a6),%d4
	move.b %d4,%d3
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4693
.L4696:
	move.b %d3,(%a1,%d1.l)
	jra .L4693
.L4769:
	clr.b %d5
	move.b (%a1,%d1.l),%d3
	jra .L4693
.L4907:
	cmp.l %a0,%d1
	jcc .L4848
	move.b %d3,(%a1,%d1.l)
	jra .L4693
.L4872:
	cmp.l %a0,%a1
	jcc .L4566
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4564
.L4889:
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4704:
	cmp.l %a0,%d1
	jls .L4909
.L4707:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4849
	cmp.l %a0,%d1
	jhi .L4707
.L4909:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4835
	clr.b %d3
	jra .L4704
.L4877:
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4638:
	cmp.l %a0,%d1
	jls .L4910
.L4641:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4843
	cmp.l %a0,%d1
	jhi .L4641
.L4910:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4832
	clr.b %d3
	jra .L4638
.L4884:
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4669:
	cmp.l %a0,%d1
	jls .L4911
.L4672:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4845
	cmp.l %a0,%d1
	jhi .L4672
.L4911:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4834
	clr.b %d3
	jra .L4669
.L4881:
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4657:
	cmp.l %a0,%d1
	jls .L4912
.L4660:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4844
	cmp.l %a0,%d1
	jhi .L4660
.L4912:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4833
	clr.b %d3
	jra .L4657
.L4713:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_15
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4743:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4888:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_14
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4568:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4865:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_10
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4647:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_12
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4879:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_9
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4880:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_13
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4883:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4867:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L4876:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_11
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save:
	link.w %a5,#-88
	movem.l #8242,-(%sp)
.L4914:
	move.l 8(%a5),%a0
	btst #0,834(%a0)
	jeq .L4915
	btst #0,185(%a0)
	jeq .L4916
.L4915:
	move.l 8(%a5),%a0
	moveq #-1,%d2
	move.l %d2,818(%a0)
	clr.l 814(%a0)
	moveq #11,%d1
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_10,%a0
	move.w #2,%a2
	moveq #0,%d0
	add.l %a0,%d1
.L4921:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L4922
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4922:
	cmp.l %d1,%a0
	jne .L4921
.L4923:
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a2,%d2
	jeq .L4913
	move.w #1,%a2
	add.l %a0,%d1
	jra .L4921
.L4916:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999
	move.l 8(%a5),%a1
	move.l 534(%a1),%a2
	move.l 530(%a1),-82(%a5)
	move.l -82(%a5),%a0
	pea 24(%a0)
	pea 6(%a2)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a0
	add.l 530(%a0),%d0
	move.l %d0,-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L4992
.L4918:
	move.l 8(%a5),%a0
	move.l 554(%a0),%a2
	move.l -82(%a5),%a1
	pea 24(%a1)
	pea 542(%a0)
	pea -26(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest
	move.w -26(%a5),-84(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-84(%a5)
	jeq .L4993
.L4989:
	move.l -24(%a5),-74(%a5)
	move.l -20(%a5),-78(%a5)
	move.l -82(%a5),%a0
	tst.b 32(%a0)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 24(%a0,%d0.l),%a3
	cmp.w #0,%a3
	jeq .L4930
	move.w #15,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d2
	move.l %d2,-36(%a5)
	lea (-36,%a5),%a0
	move.l %a3,%a1
	move.l -36(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-40(%a5)
	lea (-40,%a5),%a0
	move.l %a3,%a1
	move.l -40(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4930
	tst.l 32(%a3)
	jne .L4931
.L4930:
	move.w -84(%a5),%d2
	btst #0,%d2
	jne .L4928
	moveq #1,%d1
	move.l %d1,-78(%a5)
	clr.l -70(%a5)
.L4929:
	move.l 8(%a5),%a0
	move.l 546(%a0),-74(%a5)
	moveq #31,%d0
	cmp.l -74(%a5),%d0
	jcc .L4994
	move.l 8(%a5),%a0
	move.l 542(%a0),%a6
	clr.l -6(%a5)
	move.b #1,-2(%a5)
	clr.w -16(%a5)
	lea (32,%a6),%a1
	move.l %a1,-14(%a5)
	moveq #-32,%d0
	add.l -74(%a5),%d0
	move.l %d0,-10(%a5)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -16(%a5)
	move.l %a2,-(%sp)
	jsr (f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L4954
	move.l -6(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L4995
.L4934:
	lea (32,%a0),%a1
	cmp.l -74(%a5),%a1
	jhi .L4996
	tst.l %d0
	jeq .L4954
	move.w %a0,-66(%a5)
	lea (32,%a6),%a2
	add.l %a6,%a1
	move.l %a1,-86(%a5)
	move.l #-2128831035,%d0
.L4936:
	move.b (%a2),%d1
	addq.l #1,%a2
	and.l #255,%d1
	move.l #16777619,-(%sp)
	eor.l %d0,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	cmp.l -86(%a5),%a2
	jne .L4936
.L4933:
	move.l 8(%a5),%a0
	move.l 550(%a0),%d1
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
	move.w -66(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,6(%a6)
	move.b -65(%a5),7(%a6)
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	move.b %d2,8(%a6)
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	move.b %d2,9(%a6)
	move.l %d1,%d2
	lsr.l #8,%d2
	move.b %d2,10(%a6)
	move.b %d1,11(%a6)
	move.l -78(%a5),%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,12(%a6)
	move.l -78(%a5),%d1
	clr.w %d1
	swap %d1
	move.b %d1,13(%a6)
	move.l -78(%a5),%d1
	lsr.l #8,%d1
	move.b %d1,14(%a6)
	move.b -75(%a5),15(%a6)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,16(%a6)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,17(%a6)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,18(%a6)
	move.b %d0,19(%a6)
	cmp.w #0,%a3
	jeq .L4937
	move.w #3,28(%a3)
	clr.b 30(%a3)
	move.l -70(%a5),%d0
	add.l %d0,%d0
	add.l -70(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l -70(%a5),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	add.l #889856,%d0
	move.l %d0,44(%a3)
	move.l %a6,40(%a3)
	move.l -74(%a5),36(%a3)
	moveq #4,%d0
	move.l %d0,-44(%a5)
	lea (-44,%a5),%a0
	move.l %a3,%a1
	move.l -44(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-48(%a5)
	lea (-48,%a5),%a0
	move.l %a3,%a1
	move.l -48(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4931
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L4937
	tst.l %d1
	jne .L4943
	move.w #4,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d1
	move.l %d1,-52(%a5)
	lea (-52,%a5),%a0
	move.l %a3,%a1
	move.l -52(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d2
	move.l %d2,-56(%a5)
	lea (-56,%a5),%a0
	move.l %a3,%a1
	move.l -56(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4931
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L4937
	tst.l %d1
	jne .L4943
	move.w #5,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d2
	move.l %d2,-60(%a5)
	lea (-60,%a5),%a0
	move.l %a3,%a1
	move.l -60(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-64(%a5)
	lea (-64,%a5),%a0
	move.l %a3,%a1
	move.l -64(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.l -70(%a5),-(%sp)
	move.l -82(%a5),%a0
	pea 24(%a0)
	move.l 8(%a5),%a1
	pea 542(%a1)
	pea -32(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4read
	move.w -32(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L4997
	btst #0,%d0
	jeq .L4943
	move.l -78(%a5),%d2
	cmp.l -30(%a5),%d2
	jne .L4943
	move.l -82(%a5),%a0
	pea 24(%a0)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L4925:
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_9,%a0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_9+6,%d1
	moveq #0,%d0
.L4950:
	moveq #79,%d2
	cmp.l %d0,%d2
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
	cmp.l %d1,%a0
	jne .L4950
.L4952:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
.L4924:
.L4913:
	movem.l -104(%a5),#19460
	unlk %a5
	rts
.L4992:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a0
	move.l 554(%a0),%a2
	move.l -82(%a5),%a1
	pea 24(%a1)
	pea 542(%a0)
	pea -26(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves6newest
	move.w -26(%a5),-84(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-84(%a5)
	jne .L4989
	jra .L4993
.L4954:
	clr.w -66(%a5)
	move.l #-2128831035,%d0
	jra .L4933
.L4928:
	moveq #1,%d2
	sub.l -74(%a5),%d2
	move.l %d2,-70(%a5)
	move.l -78(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-78(%a5)
	jra .L4929
.L4993:
	move.b -24(%a5),%d0
	move.w %d0,%a2
	move.l -82(%a5),%a0
	pea 24(%a0)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	move.w %a2,%d0
	cmp.b #-1,%d0
	jeq .L4925
	and.l #255,%d0
	lsl.l #3,%d0
	move.l %d0,%a2
	add.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51,%a2
.L4926:
	move.l (%a2),%a6
	move.l 4(%a2),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #11,%d1
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_10,%a0
	moveq #0,%d0
.L4946:
	tst.l %d1
	jne .L4998
.L4947:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L4952
.L4955:
	move.w #1,%a2
	move.l %a3,%d1
	move.l %a6,%a0
	jeq .L4947
	jra .L4998
.L4995:
	move.w #5600,%a0
	jra .L4934
.L4998:
	add.l %a0,%d1
.L4948:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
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
	moveq #1,%d1
	cmp.l %a2,%d1
	jne .L4955
	jra .L4952
.L4931:
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51+8,%a2
.L4942:
	move.l -82(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L4999:
	move.l (%a2),%a6
	move.l 4(%a2),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #11,%d1
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_10,%a0
	moveq #0,%d0
	jra .L4946
.L4943:
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51+24,%a2
	move.l -82(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L4999
.L4937:
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51,%a2
	move.l -82(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L4999
.L4997:
	moveq #0,%d0
	move.b -30(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a2
	add.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51,%a2
	move.l -82(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsa66MD9CLCZT_11ami_machine4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L4999
.L4996:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_37
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L4994:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show:
	link.w %a5,#-776
	movem.l #16186,-(%sp)
.L5001:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5140
.L5002:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%d2
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%d3
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d4
	move.l 8(%a5),%a6
	cmp.w 518(%a6),%d2
	jne .L5004
	cmp.w 520(%a6),%d3
	jeq .L5141
.L5004:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under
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
	jhi .L5011
	moveq #3,%d5
	cmp.l %d1,%d5
	jne .L5011
	moveq #0,%d1
.L5011:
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
.L5005:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5007
	tst.b %d0
	jeq .L5090
	move.l 8(%a5),%a6
	tst.b 838(%a6)
	jne .L5090
	move.b 632(%a6),%d2
	cmp.b #16,%d2
	jhi .L5007
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5009
.L5090:
	moveq #1,%d2
.L5009:
	move.l 8(%a5),%a6
	moveq #0,%d0
	move.b 516(%a6),%d0
	add.l %d0,%d0
	move.w .L5014(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5014:
	.word .L5017-.L5014
	.word .L5015-.L5014
	.word .L5017-.L5014
	.word .L5016-.L5014
	.word .L5015-.L5014
	.word .L5013-.L5014
	.word .L5013-.L5014
.L5140:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCsh62wMSosMgH_12ami_contract4roomNtB6_4Room6groundNCNvMNtCsh7R2XM2uRrI_8ami_game4playNtB11_4Play4show0EB13_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5002
	btst #0,%d2
	jeq .L5002
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-768(%a5)
.L5006:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5006
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5002
.L5015:
	move.l 8(%a5),%a6
	move.b 185(%a6),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5018:
.L5020:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d5
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d5
	jeq .L5093
.L5149:
	tst.b %d1
	jne .L5093
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5007
	tst.b %d0
	sne %d0
	neg.b %d0
.L5021:
	move.b %d0,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d4
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d4,%d0
	jeq .L5142
.L5022:
	tst.b %d1
	jeq .L5023
.L5146:
	cmp.b #8,%d1
	jne .L5024
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5143
	move.l 36(%a0),%a1
	moveq #0,%d0
	move.b 2(%a1),%d0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_21,-420(%a5)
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5030:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7picture
	move.w g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d5
	addq.l #4,%sp
	cmp.b #3,%d5
	jhi .L5007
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
	jeq .L5060
.L5062:
	clr.w %d2
.L5061:
	move.l 8(%a5),%a6
	tst.b 839(%a6)
	jne .L5097
.L5147:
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
	jne .L5066
.L5148:
	cmp.b #16,%d2
	jhi .L5007
	tst.b %d2
	jeq .L5098
	or.w #32,%d0
	clr.w -768(%a5)
.L5068:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),%a4
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,-752(%a5)
	btst #0,500(%a2)
	jeq .L5099
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a0
	addq.w #1,%a0
.L5069:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5100
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5070:
	move.l 8(%a5),%a6
	move.b 220(%a6),%d1
	cmp.b #32,%d1
	jhi .L5007
	move.b 70(%a6),%d4
	move.w %d4,%a1
	cmp.b #4,%d4
	jhi .L5007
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
.L5071:
	move.w 4(%a2),%a1
	move.l (%a2),%d0
	moveq #127,%d3
	cmp.l %d0,%d3
	jcc .L5072
	moveq #127,%d0
.L5072:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a0
	move.w %a1,(%a0)
	addq.l #6,%a2
	cmp.l %a3,%a2
	jne .L5071
	move.l -768(%a5),8(%a5)
	tst.b %d1
	jeq .L5076
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-768(%a5)
.L5075:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5075
	move.l -768(%a5),8(%a5)
.L5076:
	or.b %d2,%d5
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a2
	moveq #0,%d2
.L5074:
	tst.b %d5
	jne .L5144
	move.l 8(%a5),-768(%a5)
.L5077:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5077
.L5136:
	move.l -768(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d4
	cmp.b #4,%d4
	jhi .L5007
	tst.b %d4
	jeq .L5081
	addq.l #6,%a2
	and.l #255,%d4
	lsl.l #4,%d4
	add.l %a2,%d4
	move.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-768(%a5)
.L5082:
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
.L5083:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5083
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d4
	jne .L5082
	move.l -768(%a5),8(%a5)
.L5081:
	move.w g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+16,%d0
	and.w #31,%d0
	jne .L5084
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	move.l %d0,-734(%a5)
	moveq #12,%d1
	add.l %d0,%d1
	move.l %d1,-730(%a5)
	moveq #100,%d1
	moveq #0,%d0
	move.l %a2,-768(%a5)
.L5085:
	move.l %d0,%d4
	addq.l #4,%d4
	lea (%a5,%d0.l),%a0
	move.l -734(%a0),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d3
	sub.l 8(%a0),%d3
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5086:
	move.l %d3,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d0
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d1,%a0
	moveq #127,%d6
	cmp.l %d1,%d6
	jcc .L5087
	move.w #127,%a0
.L5087:
	move.w %a0,%a0
	add.l %a0,%a0
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a0
	move.w %d5,(%a0)
	move.w %d0,%d5
	move.l %d1,%d0
	addq.l #1,%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5088
	moveq #127,%d0
.L5088:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a0
	move.w %d5,(%a0)
	addq.l #2,%d1
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5145
	moveq #2,%d2
	jra .L5086
.L5142:
	move.l (%a2),%a1
	lea (100,%a1),%a0
	move.l %a0,818(%a6)
	tst.b %d1
	jne .L5146
.L5023:
	move.l 8(%a5),%a6
	move.b 632(%a6),%d0
	cmp.b #16,%d0
	jhi .L5007
	tst.b %d0
	jne .L5024
	or.b 185(%a6),%d5
	btst #0,%d5
	jeq .L5029
	cmp.l %a3,%d4
	jhi .L5029
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_18
	move.l 8(%a5),%a2
	move.l 538(%a2),-(%sp)
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5030
.L5060:
	move.l %a4,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5062
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
	move.l 8(%a5),-768(%a5)
.L5063:
	tst.l (%a2)
	jeq .L5064
	cmp.b #1,12(%a2)
	jeq .L5096
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5096
.L5064:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L5063
	move.l -768(%a5),8(%a5)
	move.b 2245(%a4),%d0
	cmp.b #7,%d0
	jhi .L5062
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
	jeq .L5147
.L5097:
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
	jeq .L5148
.L5066:
	or.w #32,%d0
	clr.w %d1
	move.b %d5,%d1
	move.w %d1,-768(%a5)
	cmp.b #16,%d2
	jls .L5068
.L5007:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5017:
	move.l 8(%a5),%a6
	cmp.w #-1,528(%a6)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point
	move.l 8(%a5),%a6
	move.b 184(%a6),%d5
	move.b 838(%a6),%d1
	lea (12,%sp),%sp
	btst #0,%d5
	jne .L5149
.L5093:
	moveq #1,%d0
	move.b %d0,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999
	move.l 8(%a5),%a6
	move.b 516(%a6),%d2
	move.b 517(%a6),%d3
	move.l (%a2),%a3
	move.l 818(%a6),%d4
	lea (734,%a6),%a4
	moveq #-1,%d0
	cmp.l %d4,%d0
	jne .L5022
	jra .L5142
.L5013:
	moveq #0,%d0
	move.b %d2,%d0
	jra .L5020
.L5145:
	moveq #4,%d0
	subq.l #8,%d4
	jne .L5085
	move.l -768(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+216
	move.w %d1,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+218
.L5084:
	movem.l -816(%a5),#23804
	unlk %a5
	rts
.L5024:
	cmp.l %a3,%d4
	jhi .L5032
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-768(%a5)
.L5033:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5033
	move.l -768(%a5),8(%a5)
	move.l 2248(%a3),%d5
	move.l %d5,-(%sp)
	move.l %a3,-(%sp)
	move.l #f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934,%d4
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,%d1
	sub.l %d5,%d1
	move.l %d1,-768(%a5)
	cmp.l %d5,%d0
	jls .L5059
	moveq #39,%d1
	cmp.l %d5,%d1
	jcs .L5094
	move.w #40,%a4
	sub.l %d5,%a4
.L5052:
	move.l -768(%a5),%d1
	moveq #6,%d0
	cmp.l %d1,%d0
	jcc .L5053
	moveq #6,%d1
.L5053:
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
.L5054:
	move.l -772(%a5),%d1
	add.l %d0,%d1
	moveq #39,%d2
	cmp.l %d1,%d2
	jcs .L5055
	move.w (%a0),%a1
	move.w 2(%a0),%d2
	moveq #0,%d1
	move.w %a1,%d1
	moveq #0,%d5
	move.w %d2,%d5
	cmp.w %a1,%d2
	jcs .L5056
	cmp.w #2000,%d2
	jhi .L5056
	sub.l %d1,%d5
	add.l %a3,%d1
	cmp.l %a4,%d0
	jeq .L5150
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
	jne .L5054
	move.b %d4,%d2
	move.b %d6,%d3
	move.l -764(%a5),8(%a5)
	move.l -752(%a5),%d4
.L5059:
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
	jcs .L5151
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5030
.L5100:
	sub.l %a2,%a2
	jra .L5070
.L5099:
	sub.l %a0,%a0
	jra .L5069
.L5144:
	move.l 8(%a5),-768(%a5)
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934,%a4
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5101
.L5152:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5019
	ext.l %d3
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d3
	add.l %d3,%d3
	lea (%a3,%d3.l),%a0
	clr.w %d0
	move.b 2004(%a0),%d0
.L5078:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5136
.L5139:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5152
.L5101:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5139
	jra .L5136
.L5032:
	move.l 8(%a5),%a6
	move.l 538(%a6),%d1
	move.l 814(%a6),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L5034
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5030
.L5098:
	clr.w -768(%a5)
	jra .L5068
.L5141:
	move.w 522(%a6),%d0
	cmp.w 598(%a6),%d0
	jne .L5004
	cmp.l 524(%a6),%d4
	jcs .L5005
	jra .L5004
.L5016:
	move.l 8(%a5),%a6
	move.l 574(%a6),%a3
	move.l 2248(%a3),%d0
	moveq #0,%d3
	move.b 517(%a6),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5091
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5019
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
	jra .L5020
.L5029:
	move.l 8(%a5),%a6
	move.b 148(%a6),%d0
	cmp.b #3,%d0
	jhi .L5007
	tst.b %d0
	jne .L5036
	move.l 8(%a5),%a6
	moveq #0,%d0
	move.w 528(%a6),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	moveq #-84,%d5
	add.l %a5,%d5
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5037:
	cmp.l %a3,%d4
	jhi .L5038
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5034
	tst.l %d0
	jne .L5041
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5041
	lea (646,%a2),%a4
.L5038:
	pea 84.w
	move.l %a4,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a6
	move.l 558(%a6),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a6),%d0
	jcc .L5042
	lea (-696,%a5),%a2
	moveq #0,%d4
	move.l %a6,-768(%a5)
.L5043:
	moveq #0,%d0
	move.b 1(%a3),%d0
	cmp.l %d4,%d0
	jhi .L5044
	moveq #1,%d0
	moveq #0,%d1
.L5045:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d4
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d4,%d0
	jne .L5043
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
	jhi .L5007
	move.l %d1,%d0
	jne .L5046
	moveq #1,%d0
.L5046:
	subq.l #1,%d0
	move.l 8(%a5),%a6
	move.l 642(%a6),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5047
	move.l %a0,%d0
.L5047:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5153
	move.l 8(%a5),%a6
	move.l 538(%a6),%a1
	move.l -88(%a5),%a0
	moveq #80,%d4
	cmp.l %a0,%d4
	jcs .L5034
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5030
.L5044:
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
	jra .L5045
.L5094:
	sub.l %a4,%a4
	jra .L5052
.L5036:
	moveq #-84,%d5
	add.l %a5,%d5
	pea 84.w
	clr.l -(%sp)
	move.l %d5,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5037
.L5091:
	moveq #0,%d0
	jra .L5020
.L5041:
	move.l %d5,%a4
	jra .L5038
.L5096:
	move.l -768(%a5),8(%a5)
	moveq #4,%d2
	jra .L5061
.L5056:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_41_llvm_2512525509664520934
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5055:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5150:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_43_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5034:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5143:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5019:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5151:
	pea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_20
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5153:
	pea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_19
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5042:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run:
	link.w %a5,#-516
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5155:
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
.L5157:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
.L5158:
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jls .L5159
	tst.w %d5
	jne .L5164
.L5160:
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5159
.L5169:
	move.l %d4,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %d4,%d2
	jeq .L5477
	move.l 110(%a2),%d0
	cmp.l %d7,%d0
	jls .L5717
	lea (110,%a2),%a2
	move.l %d4,%d6
	move.l %d1,%d4
.L5164:
	moveq #7,%d1
	cmp.l %d6,%d1
	jcs .L5161
	move.w %d6,%d1
	muls.w #110,%d1
	move.l -486(%a5),%a0
	add.l %d1,%a0
.L5166:
	cmp.l 896(%a0),%d0
	jcc .L5718
	moveq #1,%d5
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5169
.L5159:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5158
.L5720:
	move.l %d6,%d4
	tst.w %d5
	jne .L5167
	moveq #0,%d7
	tst.b %d3
	jne .L5719
.L5688:
	move.l -486(%a5),%a2
.L5172:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5717:
	move.l %d4,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %d4,%d6
	jeq .L5480
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %d4,%d6
	move.l %d1,%d4
	cmp.l %d7,%d0
	jhi .L5164
	moveq #1,%d5
.L5721:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5158
	jra .L5720
.L5718:
	addq.l #1,%d4
	moveq #8,%d5
	cmp.l %d4,%d5
	jeq .L5479
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jhi .L5166
	moveq #1,%d5
	jra .L5721
.L5719:
	clr.b %d3
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5158
.L5477:
	moveq #7,%d4
	moveq #1,%d5
.L5170:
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
	jne .L5722
	btst #0,%d0
	jne .L5688
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5723
.L5469:
	clr.l 96(%a6)
.L5182:
	clr.w %d0
	cmp.w %a4,%d0
	jeq .L5688
	moveq #1,%d3
.L5156:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5158
.L5480:
	move.l %d4,%d6
	moveq #1,%d5
.L5167:
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5170
.L5724:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_33
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5479:
	move.l %d6,%d4
	moveq #1,%d5
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5170
	jra .L5724
.L5723:
	move.l -486(%a5),%a2
	st 2247(%a2)
	clr.l 96(%a6)
	jra .L5182
.L5722:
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
.L5174:
	move.b 105(%a6),%d6
	move.b %d3,%d4
	tst.b %d6
	jne .L5685
	tst.b %d3
	jne .L5686
	tst.w %d7
	jeq .L5725
	moveq #0,%d1
	move.b %d2,%d1
	move.l %d1,%d5
	subq.l #1,%d5
	move.l %d5,-474(%a5)
	cmp.b #24,%d2
	jhi .L5726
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
	move.w .L5190(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5190:
	.word .L5195-.L5190
	.word .L5194-.L5190
	.word .L5193-.L5190
	.word .L5192-.L5190
	.word .L5191-.L5190
	.word .L5189-.L5190
.L5191:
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
	jhi .L5727
	not.w %d1
	moveq #15,%d5
	asr.w %d5,%d1
	add.w #-32768,%d1
	move.w %d1,-464(%a5)
.L5219:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5220
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
	move.w %d0,-482(%a5)
.L5221:
	move.b -29(%a5),%d5
.L5218:
	cmp.b #7,-486(%a5)
	jhi .L5207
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
	jeq .L5728
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5236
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
.L5211:
.L5208:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
.L5685:
	move.w %d7,%a4
	move.l -216(%a5),%d7
	move.l -212(%a5),%d6
	move.l -502(%a5),-486(%a5)
.L5175:
	tst.b %d4
	jne .L5688
	tst.b 107(%a6)
	jne .L5182
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jne .L5469
	jra .L5723
.L5192:
	and.l #65535,%d5
	move.l -502(%a5),%a2
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d5,%a1
	addq.l #1,%a1
	cmp.l %d0,%d5
	jcc .L5203
	move.b (%a0,%d5.l),-486(%a5)
	move.l %d5,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5203
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d5
	move.l %d5,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5203
	move.b (%a0,%d1.l),%d5
	pea -136(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4dots
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d3,-464(%a5)
	move.w %d0,-482(%a5)
	addq.l #4,%sp
	jra .L5218
.L5193:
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
	jeq .L5729
	move.l -502(%a5),%a4
	move.w 12(%a4),-466(%a5)
	cmp.w #-1,-466(%a5)
	jeq .L5215
	move.w -466(%a5),-(%sp)
	clr.w -(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5215
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5501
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
	jeq .L5701
.L5433:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5697
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5697
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5194:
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
	jeq .L5730
	tst.b %d0
	jne .L5731
.L5212:
	move.b %d2,%d5
	subq.b #1,%d5
	move.b 107(%a6),%d2
	cmp.b %d5,%d2
	jls .L5696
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
	jne .L5390
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5195:
	tst.w %d5
	jne .L5732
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
	jeq .L5208
	move.l %d5,%d0
	move.l %d6,%d1
	move.w %d5,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5208
	move.l %d6,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5208
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
.L5769:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5189:
	move.b %d5,-486(%a5)
	move.w %d5,%d0
	and.w #255,%d0
	cmp.b #7,%d5
	jhi .L5207
	mulu.w #74,%d0
	move.l -502(%a5),%a0
	lea 16(%a0,%d0.l),%a2
	lea (70,%a2),%a1
	move.l %a1,-454(%a5)
	move.b 70(%a2),%d6
	cmp.b #-1,%d6
	jeq .L5733
	move.l -502(%a5),%a1
	cmp.b 2246(%a1),%d6
	jne .L5484
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5734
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
	jne .L5487
	move.b %d5,2245(%a4)
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
.L5699:
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5740:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5731:
	move.l %d0,%d4
	lsr.l #8,%d4
	move.l %d4,-482(%a5)
	cmp.b #2,108(%a6)
	seq %d1
	neg.b %d1
	move.b %d0,-486(%a5)
	cmp.b #16,%d0
	jls .L5213
	move.b #16,-486(%a5)
.L5213:
	moveq #0,%d4
	lea (-156,%a5),%a2
	and.l #255,%d1
	move.l %d1,-466(%a5)
.L5214:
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
	jeq .L5387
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
	jeq .L5387
.L5394:
	addq.b #1,%d6
	cmp.b -486(%a5),%d6
	jeq .L5395
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	jra .L5214
.L5387:
	move.w -154(%a5),%d0
	jne .L5735
.L5393:
	moveq #15,%d0
	cmp.l %d4,%d0
	jcs .L5397
	move.l -502(%a5),%a0
	add.l %d4,%a0
	move.b %d6,2196(%a0)
	addq.l #1,%d4
	jra .L5394
.L5735:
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
	jne .L5393
	jra .L5394
.L5729:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d2,%d0
	jcc .L5501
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
	jne .L5433
.L5701:
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
.L5742:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5485:
	move.b %d6,-449(%a5)
.L5242:
	move.l -514(%a5),%d1
	move.l -510(%a5),%d2
	move.w %d1,%d2
	clr.w %d1
	swap %d2
	swap %d1
	move.l %d1,%a0
	move.l %d2,%a1
	cmp.l 96(%a6),%a1
	jne .L5247
	move.l -510(%a5),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l -474(%a5),%d1
	jcs .L5247
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5247:
	tst.b %d0
	jne .L5245
	move.l -502(%a5),%a4
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
.L5249:
	tst.b %d4
	jeq .L5699
.L5250:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
.L5251:
	cmp.l %d3,%d2
	jeq .L5252
	tst.l (%a2)
	jeq .L5252
	cmp.b #2,12(%a2)
	jeq .L5736
.L5252:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5251
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5737
.L5255:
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
	jne .L5490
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
.L5257:
	tst.l (%a0)
	jeq .L5738
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5257
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5258
	move.b #2,2342(%a2)
.L5258:
	moveq #0,%d0
.L5260:
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #7,904(%a4)
.L5697:
	move.b 107(%a6),%d2
.L5696:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5728:
	move.l -502(%a5),%a0
	cmp.b 2246(%a0),%d6
	jne .L5483
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5691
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
	jeq .L5691
	clr.b %d4
	move.b %d6,-449(%a5)
	move.b %d5,-443(%a5)
	move.b %d6,-444(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d0
	jra .L5242
.L5736:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5252
.L5737:
	move.l -478(%a5),%a4
	move.b #3,908(%a4)
	jra .L5255
.L5483:
	move.b %d6,-444(%a5)
	moveq #1,%d4
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5231
.L5232:
	move.b -459(%a5),%d3
	btst #2,%d3
	jne .L5234
	move.l -478(%a5),%a0
	add.l %a4,%a0
	or.b #4,802(%a0)
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5234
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
	jne .L5174
	jra .L5685
.L5231:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5232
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
	jne .L5174
	jra .L5685
.L5234:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5237
	tst.b %d4
	jne .L5739
	move.l -502(%a5),%a2
	move.b -486(%a5),2245(%a2)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
.L5745:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
	jra .L5251
.L5236:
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
	jne .L5485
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
	jra .L5740
.L5727:
	lsl.w #4,%d1
	move.w %d1,-464(%a5)
	jra .L5219
.L5220:
	lsl.w #4,%d0
	move.w %d0,-482(%a5)
	move.b -29(%a5),%d5
	jra .L5218
.L5732:
	move.l -502(%a5),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-482(%a5)
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,-506(%a5)
	move.l %a4,-148(%a5)
	move.l -482(%a5),-144(%a5)
	cmp.l -482(%a5),%d0
	jcc .L5203
	move.l -506(%a5),%d0
	move.b (%a4,%d0.l),-462(%a5)
	cmp.b #31,-462(%a5)
	jls .L5262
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
	jeq .L5696
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5696
	move.l %d5,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5696
.L5391:
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5707:
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5490:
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
	jra .L5257
.L5215:
	move.l -502(%a5),%a2
	move.b 14(%a2),%d6
	move.w %d5,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5399
	move.b 2245(%a2),-462(%a5)
	cmp.b #7,-462(%a5)
	jhi .L5400
	move.w %d5,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5401
	clr.w -432(%a5)
	clr.w -438(%a5)
.L5402:
	moveq #0,%d0
	move.b -462(%a5),%d0
	move.l %d0,-454(%a5)
	move.w -452(%a5),%d0
	muls.w #74,%d0
	move.l -502(%a5),%a4
	lea 16(%a4,%d0.l),%a2
	move.w (%a4),%d0
	btst #0,%d0
	jeq .L5404
	move.w 60(%a2),%d0
	move.b 15(%a4),%d1
	move.w %d1,%a0
	cmp.w 2(%a4),%d0
	jne .L5405
	move.w 62(%a2),%d1
	cmp.w 4(%a4),%d1
	jeq .L5741
.L5405:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5410
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5208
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
	jne .L5433
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
	jra .L5742
.L5741:
	move.w -432(%a5),%d3
	cmp.w 6(%a4),%d3
	jne .L5408
	move.w -438(%a5),%d4
	cmp.w 8(%a4),%d4
	jne .L5408
.L5406:
	move.w #512,%d4
	cmp.w %a1,%d4
	jeq .L5743
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5432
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
	jne .L5427
.L5432:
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
	jne .L5435
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.w #255,%d5
	jhi .L5448
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5448
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d5,%d0
	jhi .L5448
	move.b %d5,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5448
	cmp.w #63,%d5
	jhi .L5443
	move.l -494(%a5),%a4
	move.l -482(%a5),%d0
	btst #0,(%a4,%d0.l)
	jeq .L5744
.L5448:
	cmp.b #-1,%d6
	jeq .L5682
.L5694:
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
.L5447:
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5695:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
.L5462:
	btst #0,%d1
	jne .L5503
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5697
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5203
	cmp.l %d0,%d2
	jls .L5203
	move.b (%a2,%d0.l),%d0
	jeq .L5699
	move.b (%a2,%d3.l),%d1
	moveq #0,%d4
	move.b %d1,%d4
	move.l %d4,%a0
	jmi .L5466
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
	jls .L5332
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5332
	clr.w %d0
	move.b (%a2,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a2,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5450:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5698:
	move.l %d0,-(%sp)
.L5705:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
.L5774:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5691:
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
	jra .L5740
.L5730:
	move.b -459(%a5),%d2
	or.b #4,%d2
	move.b %d2,2(%a2)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5705
.L5484:
	move.b -443(%a5),%d5
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5232
	jra .L5231
.L5733:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5241
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5501:
	clr.b %d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5734:
	move.l -502(%a5),%a4
	move.b %d5,2245(%a4)
	move.b 107(%a6),%d2
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5262:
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
	move.w .L5267(%pc,%d0.l),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5267:
	.word .L5265-.L5267
	.word .L5294-.L5267
	.word .L5293-.L5267
	.word .L5293-.L5267
	.word .L5292-.L5267
	.word .L5291-.L5267
	.word .L5290-.L5267
	.word .L5289-.L5267
	.word .L5288-.L5267
	.word .L5287-.L5267
	.word .L5286-.L5267
	.word .L5285-.L5267
	.word .L5285-.L5267
	.word .L5284-.L5267
	.word .L5283-.L5267
	.word .L5282-.L5267
	.word .L5281-.L5267
	.word .L5280-.L5267
	.word .L5280-.L5267
	.word .L5279-.L5267
	.word .L5278-.L5267
	.word .L5277-.L5267
	.word .L5276-.L5267
	.word .L5275-.L5267
	.word .L5274-.L5267
	.word .L5273-.L5267
	.word .L5272-.L5267
	.word .L5271-.L5267
	.word .L5270-.L5267
	.word .L5269-.L5267
	.word .L5268-.L5267
	.word .L5266-.L5267
.L5237:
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
	jne .L5488
	tst.b %d4
	jne .L5489
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	jra .L5745
.L5738:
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
	jra .L5697
.L5725:
	move.l -458(%a5),%d4
	move.l %a6,%a4
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5184
	move.b #1,2342(%a2)
.L5184:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5172
	tst.b 107(%a4)
	jne .L5172
	move.l -478(%a5),%a0
	cmp.b #2,908(%a0)
	jeq .L5468
	clr.l 96(%a4)
.L5746:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5468:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5746
.L5395:
	tst.l %d4
	jeq .L5212
	move.l -502(%a5),%a2
	move.b %d4,2249(%a2)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #6,904(%a4)
.L5703:
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5686:
	move.l -502(%a5),%a2
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
.L5241:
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
	jeq .L5243
	move.b -430(%a5),%d5
	move.w -440(%a5),-482(%a5)
	move.w -442(%a5),-464(%a5)
	clr.b %d0
	jra .L5242
.L5404:
	move.l -482(%a5),-(%sp)
	move.l -454(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5411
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
	jeq .L5747
	move.l -166(%a5),%a0
	move.w (%a2),%d0
	cmp.w #2,%d0
	jeq .L5499
	btst #0,13(%a2)
	jne .L5748
	btst #0,7(%a2)
	jeq .L5431
	move.w 8(%a2),%d0
	move.w 10(%a2),%d1
.L5430:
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
.L5428:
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
.L5754:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5390:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5504
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcc .L5391
.L5504:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5489:
	move.b -444(%a5),-449(%a5)
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
.L5245:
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
	jne .L5250
	jra .L5699
.L5399:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5434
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
	jeq .L5434
.L5427:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5432
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5432
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
	jra .L5432
.L5743:
	cmp.b -462(%a5),%d5
	jeq .L5418
	move.w %d5,%d3
	and.w #255,%d3
	cmp.b #7,%d5
	jhi .L5419
	mulu.w #74,%d3
	move.l -502(%a5),%a4
	move.w 78(%a4,%d3.l),%a0
	move.w 76(%a4,%d3.l),%a1
	cmp.w %a1,%d0
	jne .L5420
	cmp.w %a0,%d1
	jne .L5420
	move.b 71(%a2),-483(%a5)
.L5425:
	move.b -483(%a5),71(%a2)
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5434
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
	jne .L5427
.L5434:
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
	jeq .L5749
.L5435:
	cmp.b #-1,%d6
	jeq .L5750
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	moveq #0,%d3
	move.b %d6,%d3
	move.l %d3,-474(%a5)
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
.L5457:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5463
.L5503:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5698
.L5463:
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
	jra .L5695
.L5749:
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.b #-1,%d6
	jne .L5694
.L5682:
	cmp.b #-1,%d4
	jeq .L5751
	move.b %d4,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	jra .L5447
.L5488:
	move.b -444(%a5),-449(%a5)
	move.b %d4,%d0
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d4
	jra .L5242
.L5739:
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
	jra .L5745
.L5487:
	move.b -443(%a5),%d5
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	clr.b %d0
	jra .L5242
.L5401:
	move.w %d5,%d0
	and.w #255,%d0
	move.w %d5,%d1
	and.w #248,%d1
	jne .L5403
	mulu.w #74,%d0
	move.l -502(%a5),%a2
	move.w 76(%a2,%d0.l),-432(%a5)
	move.w 78(%a2,%d0.l),-438(%a5)
	jra .L5402
.L5408:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5406
.L5410:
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
	jeq .L5752
	move.l -478(%a5),%a2
	move.l -486(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #3,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5411:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5432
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
	jeq .L5432
	jra .L5427
.L5243:
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5750:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5753
	move.b 1(%a2),%d6
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	tst.b %d6
	jne .L5683
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	clr.b %d6
	clr.l -474(%a5)
.L5757:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5503
	jra .L5463
.L5747:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5432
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
	jeq .L5432
	jra .L5427
.L5752:
	cmp.b #2,%d1
	jeq .L5404
	cmp.w %a1,%d4
	jls .L5404
	move.l -478(%a5),%a2
	move.l -506(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5748:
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
	jra .L5428
.L5499:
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
	jra .L5754
.L5744:
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5448
	cmp.b #1,%d6
	jeq .L5445
	cmp.b #-1,%d6
	jne .L5694
	cmp.b #-1,%d4
	jeq .L5451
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
	jeq .L5451
	move.b %d4,%d6
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5695
.L5431:
	btst #0,%d0
	jeq .L5499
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
	jra .L5428
.L5445:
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
	jne .L5447
.L5451:
	move.l -502(%a5),%a2
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d5,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5698
.L5266:
	clr.b 107(%a6)
	move.l -502(%a5),%d0
	add.l #1776,%d0
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5321:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5321
	move.l -502(%a5),%a2
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5373:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -494(%a5),%a0
	jne .L5373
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
	jne .L5174
	jra .L5685
.L5418:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5434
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
	jne .L5427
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
	jne .L5435
	jra .L5749
.L5420:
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
	jlt .L5755
.L5422:
	tst.l %d1
	jlt .L5756
	move.l %d1,%a0
.L5423:
	cmp.l %d0,%a0
	jls .L5424
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-483(%a5)
	jra .L5425
.L5755:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5422
.L5756:
	sub.l %d4,%a0
	jra .L5423
.L5424:
	cmp.w #0,%a4
	jlt .L5425
	move.b #3,-483(%a5)
	jra .L5425
.L5683:
	and.l #255,%d6
	moveq #0,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
.L5454:
	move.l %d3,-474(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5455
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5458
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
	jne .L5458
.L5455:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5454
	moveq #0,%d3
.L5459:
.L5460:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5461
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5459
	clr.b %d6
	clr.l -474(%a5)
	jra .L5757
.L5458:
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
	jne .L5503
	jra .L5463
.L5461:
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
	jne .L5503
	jra .L5463
.L5751:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game7look_up,%a4
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5695
.L5268:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	lea (%a6,%a0.l),%a1
	move.l -474(%a5),%d0
.L5320:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5370
	tst.b -1(%a1)
	jeq .L5371
.L5370:
	subq.l #4,%a1
	cmp.l %a6,%a1
	jeq .L5494
	subq.l #1,%d0
	jra .L5320
.L5371:
	move.l %d0,-474(%a5)
	cmp.b %d2,%d0
	jcs .L5495
	move.b 107(%a6),%d2
.L5758:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5494:
	move.b -483(%a5),%d2
	moveq #0,%d1
.L5372:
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
	jeq .L5208
	move.l -470(%a5),%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l %d6,%d1
	jhi .L5208
	move.l -474(%a5),%d0
	move.l -470(%a5),%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5208
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5758
.L5495:
	move.b %d0,%d2
	jra .L5372
.L5269:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.b %d2
	jne .L5366
	move.l -502(%a5),%a4
	clr.w 2240(%a4)
	move.l -466(%a5),2228(%a4)
	tst.w %d0
	jeq .L5693
	move.l -502(%a5),%a4
	tst.w 2238(%a4)
	jne .L5369
	move.w #16384,2238(%a4)
.L5369:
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
.L5367:
	move.l -502(%a5),%a2
	move.w %d0,(%a2,%d1.l)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #5,904(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5760:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5270:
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
	jeq .L5759
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5363
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-416(%a5)
.L5364:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5365
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-414(%a5)
	move.w -418(%a5),%d0
.L5317:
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
.L5761:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5271:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d1
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	cmp.b 2251(%a4),%d1
	jeq .L5707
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
.L5770:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5366:
	move.l -502(%a5),%a2
	move.w #16384,2240(%a2)
	move.l -466(%a5),2228(%a2)
	tst.w %d0
	jne .L5369
	move.w #16384,%d0
.L5693:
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
	jra .L5760
.L5363:
	lsl.w #4,%d2
	move.w %d2,-416(%a5)
	jra .L5364
.L5759:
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
	jra .L5761
.L5365:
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
	jra .L5761
.L5272:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	tst.w 2252(%a4)
	jne .L5707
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
	jne .L5174
	jra .L5685
.L5273:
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
.L5764:
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5274:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5762
.L5359:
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
	jne .L5174
	jra .L5685
.L5275:
	cmp.l -482(%a5),%d6
	jcc .L5203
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
	jne .L5174
	jra .L5685
.L5762:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5359
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.w #8,904(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5276:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d3
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
.L5355:
	cmp.l -458(%a5),%d2
	jeq .L5356
	tst.l (%a2)
	jeq .L5356
	cmp.b 10(%a2),%d3
	jeq .L5763
.L5356:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5355
	cmp.b 106(%a6),%d3
	jne .L5697
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5764
.L5763:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5356
.L5277:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%d1
	add.l #1776,%d1
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5353:
	tst.l (%a0)
	jeq .L5354
	cmp.b 10(%a0),%d2
	jeq .L5697
.L5354:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5353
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
	jne .L5174
	jra .L5685
.L5278:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5765
.L5309:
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
	jne .L5174
	jra .L5685
.L5279:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.w %d0
	jne .L5308
	moveq #1,%d0
.L5308:
	and.l #65535,%d0
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #1,904(%a4)
	move.b 107(%a6),%d2
	jra .L5696
.L5765:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5309
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #8,904(%a4)
	move.b 107(%a6),%d2
	jra .L5696
.L5280:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5351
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
	jra .L5740
.L5281:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5203
	cmp.l -482(%a5),%d0
	jcc .L5203
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5350
	move.l -502(%a5),%a0
	add.l %d0,%a0
	move.b %d2,1680(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5288:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5203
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
	jhi .L5345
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
	jra .L5740
.L5284:
	addq.w #8,%d5
	move.w %d5,(%a2)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5705
.L5292:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5203
	cmp.l -482(%a5),%d0
	jcc .L5203
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d1
	jhi .L5329
	moveq #0,%d0
	move.b %d1,%d0
	muls.w #74,%d0
	move.l -502(%a5),%a2
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5766
	move.b %d2,44(%a0)
	move.b 107(%a6),%d2
	jra .L5696
.L5293:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d2
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%a0
	jcc .L5203
	move.b (%a4,%a0.l),%d3
	cmp.b #2,-462(%a5)
	jeq .L5767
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
	jeq .L5328
.L5327:
	cmp.b #7,%d2
	jhi .L5374
	moveq #0,%d1
	move.b %d2,%d1
	move.w %d1,%d4
	muls.w #74,%d4
	move.l -502(%a5),%a4
	cmp.b #-1,86(%a4,%d4.l)
	jeq .L5328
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
	jeq .L5697
	move.l -478(%a5),%a4
	move.l -172(%a5),900(%a4)
	move.b %d2,904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	jra .L5696
.L5766:
	move.b %d2,71(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5294:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules3runNtB2_4Code4word
	move.w %d0,%d4
	moveq #0,%d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-438(%a5)
	jeq .L5324
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5768
.L5324:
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
	jne .L5174
	jra .L5685
.L5265:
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
	jeq .L5208
	move.l %d1,%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l -474(%a5),%d6
	jcs .L5208
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5208
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5769
.L5768:
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5324
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.b %d2,904(%a2)
	move.b #9,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5328:
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5703
	move.l -502(%a5),%a4
	move.b #3,2342(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5174
	jra .L5685
.L5767:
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
	jra .L5327
.L5290:
	cmp.l -482(%a5),%d6
	jcc .L5203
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
	jne .L5699
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5703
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
	jra .L5770
.L5291:
	move.l -506(%a5),%d1
	addq.l #2,%d1
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d4
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%d1
	jcc .L5203
	move.b (%a4,%d1.l),%d3
	cmp.l -482(%a5),%d0
	jcc .L5203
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
	jcc .L5332
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l -482(%a5),%d1
	jcc .L5332
	move.b (%a4,%d0.l),%d0
	move.b (%a4,%d1.l),%d1
	cmp.b #7,%d4
	jhi .L5334
	lsl.w #8,%d0
	and.w #255,%d1
	or.w %d1,%d0
	muls.w #74,%d5
	move.l -502(%a5),%a2
	move.w #2,16(%a2,%d5.l)
	clr.w 80(%a2,%d5.l)
	tst.b %d3
	jeq .L5771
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
	jeq .L5699
	move.l -478(%a5),%a2
	move.l %d2,900(%a2)
	move.b %d4,904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5289:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5772
	tst.b %d0
	jeq .L5699
	and.l #255,%d0
	move.l -498(%a5),%d3
	add.l %d0,%d3
	move.l -498(%a5),%a0
	moveq #0,%d1
.L5341:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5773
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L5341
	move.b 107(%a6),%d2
	jra .L5696
.L5282:
	cmp.l -482(%a5),%d6
	jcc .L5203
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
	jra .L5774
.L5771:
	move.l %d2,62(%a2,%d5.l)
	move.l -466(%a5),66(%a2,%d5.l)
	clr.w 70(%a2,%d5.l)
	move.w %d0,72(%a2,%d5.l)
	move.w #2,74(%a2,%d5.l)
	move.b 107(%a6),%d2
	jra .L5696
.L5286:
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
	jne .L5775
	move.w -138(%a5),(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5740
.L5287:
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
	jne .L5302
	move.w %d4,%d3
.L5302:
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
	jra .L5774
.L5283:
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d0
	jhi .L5349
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
	jne .L5174
	jra .L5685
.L5285:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5203
	move.b (%a4,%d6.l),%d2
	moveq #0,%d3
	move.b %d2,%d3
	move.l -506(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-474(%a5)
	cmp.l -482(%a5),%a0
	jcc .L5203
	move.b (%a4,%a0.l),%d4
	moveq #0,%d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -472(%a5),%d0
	move.w %d0,(%a2)
	tst.b %d2
	jlt .L5346
	move.l -490(%a5),%a2
	add.l %d3,%a2
	move.b (%a2),%d5
	cmp.b #11,-462(%a5)
	jeq .L5776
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
	jls .L5381
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5382
	moveq #1,%d0
.L5382:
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
	jeq .L5384
	cmp.b -466(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-483(%a5)
.L5384:
	move.l -502(%a5),%a0
	move.l %d2,2216(%a0)
	move.l %d3,2220(%a0)
	add.b -483(%a5),%d0
.L5380:
	move.b %d0,%d1
	addq.b #1,%d1
	move.b %d1,(%a2)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -474(%a5),%d0
	cmp.l -482(%a5),%d0
	jcc .L5332
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -482(%a5),%a0
	jcc .L5332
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
	jra .L5774
.L5773:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5777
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
	jne .L5174
	jra .L5685
.L5775:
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
	jra .L5774
.L5381:
	tst.b %d4
	jne .L5385
	moveq #1,%d4
.L5385:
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
	jra .L5380
.L5776:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5380
	move.b %d5,%d0
	jra .L5380
.L5346:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_56
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5419:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_47
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5351:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_59
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5777:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_54
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L5334:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_52
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5345:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_55
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5349:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_57
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5207:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_43
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5753:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_30
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5400:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_48
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5403:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_49
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5203:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_10
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5443:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_8
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5161:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5772:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_53
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5350:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_58
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5329:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_51
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5374:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_50
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5726:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_40
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5397:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_41
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5332:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5466:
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
.L5779:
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
	jeq .L5812
	move.b (%a5),2245(%a2)
	move.l %d4,2216(%a2)
	move.l %d5,2220(%a2)
	moveq #2,%d0
	cmp.l %d3,%d0
	jcc .L5781
	move.b 2(%a5),%d1
	jne .L5813
	moveq #6,%d2
	cmp.l %d3,%d2
	jcc .L5814
	move.b 6(%a5),%d4
	jne .L5798
	moveq #13,%d2
	cmp.l %d3,%d2
	jcc .L5787
.L5797:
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
.L5817:
	move.b 6(%a5),%d4
	jeq .L5797
.L5798:
	and.l #255,%d4
	moveq #0,%d2
	moveq #38,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story6object,%a6
	lea (1679,%a2),%a4
	lea (607,%a2),%a3
.L5795:
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d2,%d0
	jeq .L5815
	addq.l #1,%d2
	move.b 59(%sp),(%a4,%d2.l)
	move.b 60(%sp),%d0
	and.b #1,%d0
	move.b %d0,(%a3,%d2.l)
	cmp.l %d4,%d2
	jne .L5795
	moveq #13,%d2
	cmp.l %d3,%d2
	jcs .L5797
	jra .L5787
.L5813:
	and.l #255,%d1
	subq.l #1,%d1
	moveq #63,%d0
	cmp.l %d1,%d0
	jcs .L5816
.L5786:
	moveq #19,%d2
	cmp.l %d3,%d2
	jcc .L5787
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	cmp.l %d3,%d0
	jhi .L5792
	lea (1776,%a2),%a0
	and.l #65535,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (1780,%a2),%a1
	add.l %d1,%a1
.L5791:
	move.l %d3,%d1
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L5792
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
	jeq .L5817
.L5790:
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	add.l #-1776,%d0
	sub.l %a2,%d0
	add.l %a0,%d0
	cmp.l %d3,%d0
	jls .L5791
.L5792:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_16
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L5816:
	moveq #63,%d1
	jra .L5786
.L5815:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_18_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5787:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5814:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_7_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5781:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_5_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5812:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin, .-f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5819:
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
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4load, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #8240,-(%sp)
.L5822:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999
	move.l 8(%a5),%a0
	move.l 534(%a0),%a3
	move.w #24,%a2
	add.l 530(%a0),%a2
	move.l %a2,-(%sp)
	pea 6(%a3)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts5pause
	move.b #1,366(%a3)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a0
	add.l 530(%a0),%d0
	move.l %d0,-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4look
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L5872
.L5823:
	move.l %a2,-(%sp)
	move.l 8(%a5),%a0
	pea 542(%a0)
	pea -26(%a5)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L5824
	moveq #0,%d0
	move.b -25(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51,%a0
	move.l (%a0),-46(%a5)
	move.l 4(%a0),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d2
	move.l %d2,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #12,%d1
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_5,%a0
	moveq #0,%d0
.L5825:
	tst.l %d1
	jne .L5873
.L5828:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L5831
	move.w #1,%a2
	move.l %a3,%d1
	move.l -46(%a5),%a0
	jeq .L5828
	jra .L5873
.L5824:
	move.l -24(%a5),%a3
	cmp.w #0,%a3
	jeq .L5874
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
	jne .L5875
.L5833:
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
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L5831:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#3076
	unlk %a5
	rts
.L5872:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L5823
.L5873:
	add.l %a0,%d1
.L5829:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5830
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5830:
	cmp.l %d1,%a0
	jne .L5829
	jra .L5828
.L5874:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #12,%d1
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_5,%a0
	move.w #2,%a2
	moveq #0,%d0
	add.l %a0,%d1
.L5841:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5842
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5842:
	cmp.l %d1,%a0
	jne .L5841
.L5843:
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a2,%d2
	jeq .L5831
	move.w #1,%a2
	add.l %a0,%d1
	jra .L5841
.L5875:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L5833
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L5834
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a0
	cmp.b 3(%a0),%d1
	jcc .L5833
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L5836
	move.l -46(%a5),%a0
	cmp.b 5(%a0),%d0
	jcs .L5838
	cmp.b #-1,%d0
	jne .L5833
.L5838:
	move.b 2251(%a2),%d1
	move.w %d1,%a3
	cmp.b #-1,%d0
	jeq .L5839
	move.l #512,%d2
	or.b %d0,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5839:
	move.w %a3,%d0
	cmp.b #-1,%d0
	jeq .L5840
	move.l #256,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5840:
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
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_8,%a0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_8+7,%d1
	moveq #0,%d0
.L5845:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5846
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5846:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L5845
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#3076
	unlk %a5
	rts
.L5836:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_29
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5834:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4load, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5877:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L5880(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L5880:
	.word .L5888-.L5880
	.word .L5887-.L5880
	.word .L5886-.L5880
	.word .L5885-.L5880
	.word .L5884-.L5880
	.word .L5883-.L5880
	.word .L5882-.L5880
	.word .L5881-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
	.word .L5876-.L5880
.L5887:
	btst #0,185(%a2)
	jeq .L5899
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L5879:
.L5876:
	move.l (%sp)+,%a2
	rts
.L5881:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
.L5888:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin
.L5886:
	btst #0,185(%a2)
	jeq .L5900
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save
.L5885:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4load
.L5884:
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
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
.L5883:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
.L5882:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
.L5899:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L5876
.L5900:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass:
	link.w %a5,#-220
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
	move.w 14(%a5),-190(%a5)
.L5902:
	moveq #3,%d0
	cmp.l 2328(%a6),%d0
	jcc .L5903
	move.l 2324(%a6),%a0
	move.b 3(%a0),%d0
	jeq .L5904
	and.l #255,%d0
	subq.l #1,%d0
	move.l %d0,-180(%a5)
	clr.l -194(%a5)
	move.w -190(%a5),%d1
	not.w %d1
	move.w %d1,-176(%a5)
	move.l %a6,-174(%a5)
	lea (16,%a6),%a6
.L5906:
	move.w -190(%a5),%d1
	add.w %d1,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L5909
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -176(%a5),%d1
	jls .L5932
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L5909
	move.b #2,59(%a6)
.L5909:
	cmp.w #2,(%a6)
	jeq .L5936
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6007
.L5936:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jeq .L6008
.L6000:
.L5907:
	addq.l #1,-194(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -194(%a5),%d0
	jne .L5906
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_20
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6007:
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
	jne .L6009
	move.l #3840,-166(%a5)
	move.l #15360,%d2
.L5938:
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
	jle .L5939
	moveq #26,%d0
.L5939:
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
	jeq .L5969
	move.w -32(%a5),%d1
	move.l -36(%a5),%d0
	add.l %d0,-220(%a5)
	move.w -46(%a5),%d3
	move.w -44(%a5),%d5
	move.w -42(%a5),%d7
	move.w -40(%a5),-212(%a5)
.L5944:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jhi .L6010
.L5967:
	sub.l %d0,-220(%a5)
	add.w %d7,%d3
	move.w %d3,-14(%a5)
	add.w -212(%a5),%d5
	move.w %d5,-12(%a5)
	clr.w -38(%a5)
.L5969:
	move.l -188(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a4,%d0
	jhi .L5960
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
	jeq .L5943
	move.w -14(%a5),%d4
	move.w -12(%a5),%d6
	move.l %a4,-216(%a5)
	move.w -182(%a5),%d2
	move.l %a6,-170(%a5)
.L5945:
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
	jne .L5973
	cmp.w %d6,%d5
	jne .L5973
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
.L5953:
	move.l %d7,%d1
	lsr.l #2,%d7
	cmp.l %d1,%d0
	jcs .L5953
	move.w %a3,%a1
	move.w %a2,-212(%a5)
	tst.l %d1
	jne .L6011
	clr.w -38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a3,-42(%a5)
	move.w %a2,-40(%a5)
.L5958:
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
	jhi .L5960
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
	jne .L5945
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
.L5943:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L5963
	move.b %d0,-3(%a5)
.L5963:
	move.w #2,-74(%a5)
.L5968:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6023:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jne .L6000
.L6008:
	move.l -174(%a5),%a6
.L5904:
	move.b 2250(%a6),%d5
	jeq .L5910
	and.l #255,%d5
	lea (682,%a6),%a2
	moveq #0,%d3
	lea f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part,%a3
	move.w -190(%a5),%d6
.L5911:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6012
	move.w %d6,%d1
.L5912:
	move.w (%a2),%d0
	jeq .L5928
.L6014:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L5929
	move.w %d0,%a0
.L5929:
	move.w %d0,%a1
	sub.w %a0,%a1
	move.w %a1,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6013
.L5930:
	tst.w %d2
	jeq .L5928
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6014
.L5928:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L5911
.L5910:
	move.l %a6,-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	moveq #0,%d2
	move.w -190(%a5),%d2
	lea (900,%a6),%a0
	move.l %a6,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L5913:
	cmp.b #1,5(%a0)
	jeq .L6015
.L5914:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5913
.L6017:
	move.w 2238(%a6),%d1
	move.w 2240(%a6),%a0
	cmp.w %a0,%d1
	jeq .L5923
	moveq #0,%d0
	move.w 2242(%a6),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6016
	cmp.w %a0,%d1
	jcc .L5918
.L6019:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6001
.L5920:
	move.w %a0,2238(%a6)
.L5923:
	btst #0,2244(%a6)
	jeq .L5924
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L5925:
.L5932:
	add.w -190(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L5909
	cmp.w 56(%a6),%d1
	jcs .L5909
	move.b #2,59(%a6)
	jra .L5909
.L6013:
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L5930
.L6015:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L5915
	moveq #0,%d0
	move.l %d0,(%a0)
.L6018:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5913
	jra .L6017
.L5915:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6018
.L5924:
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L6009:
	and.l #65535,%d2
	move.l %d2,%d0
	lsr.l #2,%d0
	move.l %d0,-166(%a5)
	jra .L5938
.L5918:
	cmp.w %d1,%d0
	jcc .L5920
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L5920
.L6001:
	move.w %d1,%a0
	move.w %a0,2238(%a6)
	jra .L5923
.L6016:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L5918
	jra .L6019
.L5973:
	cmp.w #0,%a3
	jlt .L5948
	cmp.w #0,%a2
	jlt .L6020
	cmp.l %a3,%a2
	jls .L6002
.L5950:
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
.L6025:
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
	jra .L5953
.L6020:
	move.l -202(%a5),%d0
	sub.l %a4,%d0
	cmp.l %a3,%d0
	jhi .L5950
.L6002:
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
	jra .L5953
.L6011:
	moveq #0,%d7
.L5957:
	move.l %d1,%a0
	add.l %d7,%a0
	lsr.l #1,%d7
	cmp.l %a0,%d0
	jcs .L5955
	add.l %d1,%d7
	sub.l %a0,%d0
.L5955:
	lsr.l #2,%d1
	jne .L5957
.L5956:
	move.w %d7,-38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a1,-42(%a5)
	move.w -212(%a5),-40(%a5)
	tst.w %d7
	jeq .L5958
	move.w %d7,%d4
	move.l %a6,%d6
	move.l %a4,-162(%a5)
	move.l -216(%a5),%a4
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
	move.l %d7,%d2
	move.w %a1,%d7
	cmp.b #1,-195(%a5)
	jls .L6021
	cmp.w #0,%a3
	jlt .L6022
.L5965:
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
.L6027:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jls .L5967
.L6010:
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
	jra .L6023
.L5948:
	move.l -206(%a5),%d0
	sub.l %a6,%d0
	cmp.w #0,%a2
	jlt .L6024
	cmp.l %a2,%d0
	jcs .L5950
.L5972:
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
	jra .L5953
.L6024:
	move.l -202(%a5),%d1
	sub.l %a4,%d1
	cmp.l %d0,%d1
	jls .L5972
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
	jra .L6025
.L6021:
	cmp.w #0,%a2
	jlt .L6026
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
.L6028:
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
	jra .L6027
.L6022:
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
	jra .L6027
.L6026:
	move.l -202(%a5),%a2
	sub.l -162(%a5),%a2
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
	jra .L6028
.L5960:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_17
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6012:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_19
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L5903:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_6
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass, .-f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, @function
f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6030:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6032
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6033
	subq.w #2,%d0
	and.l #65535,%d0
	add.l %d0,%d0
	move.w .L6036(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6036:
	.word .L6040-.L6036
	.word .L6039-.L6036
	.word .L6038-.L6036
	.word .L6037-.L6036
	.word .L6035-.L6036
.L6035:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut,%d3
.L6066:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6243
.L6067:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6066
.L6032:
	clr.b %d0
.L6140:
.L6029:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6033:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6244
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6049:
	tst.l (%a2)
	jne .L6245
.L6050:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6049
	cmp.w #-1,-66(%a5)
	jeq .L6246
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6247
.L6083:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6086
.L6087:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6032
.L6085:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6032
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6032
.L6082:
	move.l %a3,%a2
	moveq #0,%d4
.L6088:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6089
	cmp.b #1,12(%a2)
	jeq .L6248
.L6089:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6088
	cmp.b #7,%d2
	jhi .L6249
	and.l #255,%d2
	muls.w #74,%d2
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d2.l)
	tst.b -52(%a5)
	jne .L6092
	st -60(%a5)
.L6092:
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
.L6093:
	tst.l (%a3)
	jeq .L6250
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6093
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6032
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6029
.L6245:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6050
	clr.b %d0
	jra .L6029
.L6037:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6046
	tst.b %d0
	jeq .L6251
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
.L6057:
	move.l 4(%a2),%a1
	cmp.w #0,%a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	moveq #0,%d0
.L6058:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6252
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6058
.L6062:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6057
	clr.b %d2
.L6060:
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6063:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6064
	tst.b %d2
	jne .L6101
.L6102:
	btst #0,10(%a3)
	jne .L6148
	cmp.l -68(%a5),%a2
	jeq .L6108
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6064
	addq.l #1,%a2
	jra .L6102
.L6038:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6032
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6253
	cmp.b %d3,%d0
	jls .L6032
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
	jne .L6254
.L6097:
	moveq #7,%d3
	cmp.l %d4,%d3
	jcs .L6098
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
	jne .L6100
	moveq #0,%d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6100:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6259:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6039:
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
	jra .L6049
.L6040:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6041:
	tst.l (%a2)
	jne .L6255
.L6047:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6041
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	moveq #0,%d3
.L6077:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6076
	cmp.b #1,12(%a3)
	jeq .L6256
.L6076:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6077
	cmp.b #7,%d2
	jhi .L6257
	and.l #255,%d2
	move.w %d2,%d0
	muls.w #74,%d0
	move.l 8(%a5),%a4
	lea 16(%a4,%d0.l),%a3
	move.w #2,(%a3)
	move.w %d4,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6258
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6137:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6138
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
.L6139:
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
	jeq .L6032
.L6236:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6259
.L6255:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6047
	clr.b %d0
	jra .L6029
.L6243:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6067
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6068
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
.L6070:
	move.l (%a2),%a3
	cmp.w #0,%a3
	jne .L6260
.L6073:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6070
.L6068:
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
.L6110:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6114
	cmp.w #-20537,%d3
	jhi .L6114
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6116:
	cmp.w #2,(%a0)
	jeq .L6117
	cmp.w #5,%d4
	jls .L6117
	moveq #5,%d4
.L6117:
	cmp.b #2,59(%a0)
	jeq .L6119
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6119
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6119
	move.w %d1,%d4
.L6119:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6116
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6046
	tst.b %d1
	jne .L6261
	move.w #800,%a1
.L6129:
	lea (%a2,%a1.l),%a0
.L6124:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6125
	cmp.b #1,9(%a0)
	jeq .L6262
.L6125:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6124
.L6128:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6130
	move.w 2242(%a4),%d1
	jeq .L6130
	cmp.w %a1,%d0
	jls .L6131
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6132:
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
	jls .L6130
	move.w %a0,%d4
.L6130:
	tst.w %d4
	jne .L6136
	moveq #1,%d4
.L6136:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6110
.L6114:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6100
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6100
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6100
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6259
.L6256:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6076
.L6258:
	lsl.w #4,%d4
	jra .L6137
.L6103:
	cmp.l (%a0),%d1
	jne .L6106
	move.w %a1,%d5
	tst.b %d5
	jne .L6263
.L6106:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6103
	cmp.l -68(%a5),%a2
	jeq .L6108
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6064
.L6109:
	move.l %a2,%d4
	move.l %d0,%a2
.L6101:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	moveq #0,%d0
	jra .L6103
.L6263:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6148
	pea (%a0,%d0.l)
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6148
	cmp.l -68(%a5),%a2
	jeq .L6108
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6109
.L6064:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6247:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6083
.L6084:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6032
	cmp.w #-1,-44(%a5)
	jne .L6264
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6088
.L6086:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6087
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6032
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6085
.L6251:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6029
.L6248:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6089
.L6260:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6073
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6265
	jcc .L6073
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6266:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6070
	jra .L6068
.L6262:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6126
	moveq #50,%d1
.L6126:
	cmp.w %d4,%d1
	jcc .L6127
	move.w %d1,%d4
.L6127:
	cmp.w #1680,%a1
	jeq .L6128
	lea (%a2,%a1.l),%a0
	jra .L6124
.L6261:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6122:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6123
	move.w %a1,%d4
.L6123:
	cmp.l %a0,%d1
	jne .L6122
	move.w #800,%a1
	jra .L6129
.L6254:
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
	jra .L6097
.L6252:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6060
	pea (%a0,%d0.l)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6062
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6063
.L6108:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6032
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6259
.L6148:
	move.l %d4,%d0
	move.l %a2,%d4
.L6104:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6063
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs1svuU70v26n_9ami_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6259
.L6246:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6032
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6088
.L6138:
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
	jne .L6236
	jra .L6032
.L6244:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6049
.L6250:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6032
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6259
.L6131:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6132
.L6265:
	cmp.b -64(%a5),%d0
	jcc .L6073
	move.b %d0,-64(%a5)
	jra .L6266
.L6264:
	move.w -44(%a5),-66(%a5)
	jra .L6085
.L6249:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6253:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_6
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6098:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_27
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6046:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_20_llvm_13148967402835067235
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6257:
	pea g_anon_f1800a97baf54cedf988f33cddf35fd1_24
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input, .-f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play9next_line, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6268:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6269
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6274
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6274:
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
.L6271:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6269:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play9next_line, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6276:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5order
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
	jeq .L6277
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6277:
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
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5press, @function
f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6282:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6490
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6491
.L6288:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6300
	cmp.b #2,%d1
	jne .L6492
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6493
	tst.b %d0
	jeq .L6322
	cmp.b #1,%d0
	jne .L6494
	cmp.b #68,%d1
	jhi .L6326
	cmp.b #66,%d1
	jhi .L6309
	cmp.b #55,%d1
	jeq .L6328
	cmp.b #64,%d1
	jne .L6281
.L6309:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6414
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row
.L6491:
	tst.b %d0
	jne .L6290
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6299
	tst.b %d1
	jeq .L6288
.L6290:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6281:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6490:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6281
	cmp.b #2,%d0
	jne .L6495
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6496
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6281
.L6292:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6297
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6281
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6492:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	tst.l %d0
	jne .L6304
	cmp.w #179,-38(%a5)
	jgt .L6304
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6309
	cmp.b #7,%d0
	jeq .L6310
	tst.b %d0
	jne .L6460
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6281
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6281
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6299
	tst.b %d0
	jne .L6386
	btst #0,184(%a2)
	jne .L6497
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6498
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6499
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6399:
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
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6514:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6495:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6281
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
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6406
	moveq #39,%d3
	cmp.l -34(%a5),%d3
	jcs .L6295
	move.w -32(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
	add.b #76,%d0
	jra .L6292
.L6300:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6460
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6318
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6318
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6403
	cmp.w #-1,%d0
	jeq .L6403
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6318:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6287:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6460:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6463
.L6407:
	moveq #7,%d0
.L6320:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6502:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6304:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6313
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6314
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6315
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6500
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6501
	tst.b %d0
	jeq .L6349
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6403
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6299
	tst.b %d0
	jeq .L6281
.L6403:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play9next_line
.L6501:
	tst.b %d0
	jne .L6407
.L6463:
	move.l -42(%a5),%a2
.L6480:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6502
.L6494:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6281
	and.l #255,%d1
	add.l %d1,%d1
	move.w .L6330(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6330:
	.word .L6328-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6329-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6329-.L6330
	.word .L6329-.L6330
	.word .L6331-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6281-.L6330
	.word .L6329-.L6330
.L6314:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6361
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6299
	tst.b %d0
	jne .L6361
	btst #0,184(%a2)
	jne .L6403
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	moveq #0,%d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6299
	cmp.l %d0,%d1
	jls .L6281
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6310:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5begin
.L6326:
	cmp.b #95,%d1
	jne .L6281
.L6327:
.L6329:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6480
.L6485:
	moveq #7,%d0
	jra .L6320
.L6328:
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
.L6331:
	cmp.b #7,%d0
	jeq .L6281
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6485
	jra .L6480
.L6496:
	clr.b %d0
	jra .L6292
.L6322:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6281
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6332
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L6334(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6334:
	.word .L6340-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6339-.L6334
	.word .L6332-.L6334
	.word .L6403-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6403-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6337-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6336-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6335-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6332-.L6334
	.word .L6333-.L6334
.L6332:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6281
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6299
	tst.b %d0
	jne .L6350
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play11choose_verb
.L6333:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
.L6335:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4load
.L6336:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4save
.L6337:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6503
.L6342:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6348
	btst #0,500(%a2)
	jeq .L6349
.L6348:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6338:
.L6345:
.L6503:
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
	jeq .L6342
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6349:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6339:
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
	jeq .L6408
	lea g_anon_f3779c986cd3ec480abeeb991630eaa0_18_llvm_2512525509664520934,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
.L6346:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6347
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6347:
	cmp.l %d1,%a0
	jne .L6346
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6340:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6493:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
.L6414:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row
.L6500:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6403
	tst.b 838(%a2)
	jne .L6403
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6299
	tst.b %d2
	jne .L6403
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6504
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play11choose_verb
.L6315:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6411
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6295
	move.w -26(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
.L6353:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6505
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6364
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6506
.L6371:
	cmp.w #3,%d1
	jgt .L6364
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6507
.L6372:
	cmp.w #3,%d1
	jgt .L6364
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6506:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6371
.L6507:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6372
.L6313:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6359
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6299
	tst.b %d0
	jne .L6359
	btst #0,184(%a2)
	jne .L6403
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6374
	moveq #16,%d0
.L6374:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6359:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6413
	moveq #0,%d0
.L6376:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6376
.L6375:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6508:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6361:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3end_llvm_2512525509664520934
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6281
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6508
.L6406:
	moveq #75,%d0
.L6294:
	jra .L6292
.L6505:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6365:
	cmp.b (%a0),%d0
	jeq .L6509
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6365
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6413:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6508
.L6364:
	cmp.b #-1,%d0
	jeq .L6281
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6476:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6515:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6411:
	st %d0
	jra .L6353
.L6386:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6281
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6281
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6510
.L6389:
	cmp.w #3,%d0
	jgt .L6281
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6511
.L6390:
	cmp.w #3,%d0
	jgt .L6281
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
.L6510:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6389
.L6511:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6390
.L6509:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6504:
	subq.l #2,%d0
	jne .L6281
	cmp.w #-1,-32(%a5)
	jeq .L6281
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6512
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6513
.L6380:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6513:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6381
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6380
.L6381:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6408:
	lea g_anon_f3779c986cd3ec480abeeb991630eaa0_19_llvm_2512525509664520934,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
	jra .L6346
.L6497:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCs1svuU70v26n_9ami_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6281
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6392:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6393
.L6396:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6281
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6396
.L6393:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCs1svuU70v26n_9ami_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6396
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_22,%a0
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_22+19,%d1
	moveq #0,%d0
.L6400:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6401
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6401:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6400
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6499:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6514
.L6350:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6476
.L6498:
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
	jra .L6515
.L6512:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6299:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6297:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6295:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_28
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5press, .-f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5press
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
	link.w %a5,#-3748
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L6517:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6518:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6518
	lea g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a0
	moveq #0,%d1
.L6519:
	move.w %d1,-3706(%a5)
	move.w -3706(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6519
	moveq #4,%d5
	move.l %d5,-3652(%a5)
	move.l %a5,%d0
	add.l #-3652,%d0
	lea g_anon_27068e5e3ccab825435a32bb7616de13_6,%a1
	moveq #0,%d0
	move.l -3652(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d6
	move.l %d6,-3656(%a5)
	move.l %a5,%d0
	add.l #-3656,%d0
	move.l #131074,%d1
	move.l -3656(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d2
	moveq #4,%d7
	move.l %d7,-3660(%a5)
	move.l %a5,%d0
	add.l #-3660,%d0
	move.l -3660(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6520
.L6521:
	cmp.l #g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE,20(%a1)
	jhi .L6522
	cmp.l #g__RNvNtCsa66MD9CLCZT_11ami_machine6memory4HERE,24(%a1)
	jhi .L6520
.L6522:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6520
	move.l %d0,%a0
	jra .L6521
.L6520:
	move.l %d2,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3726(%a5)
	btst #1,15(%a1)
	jne .L6523
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6524
.L6525:
	cmp.w #0,%a1
	jne .L6528
	move.l %a0,%a1
.L6526:
.L6527:
	move.l (%a0),%a0
	cmp.w #0,%a0
	jeq .L6524
.L6528:
	move.l 4(%a0),%d3
	cmp.l 4(%a1),%d3
	jls .L6527
	move.l %a0,%a1
	jra .L6527
.L6524:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L6807
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3730(%a5)
	moveq #4,%d4
	move.l %d4,-3664(%a5)
	move.l %a5,%d0
	add.l #-3664,%d0
	move.l %d5,%d0
	move.l -3664(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,-3738(%a5)
	jeq .L6523
.L6530:
	and.w #65528,%d2
	tst.l -3730(%a5)
	jeq .L6531
	add.l #-12288,%d2
	move.l %d2,-3726(%a5)
.L6531:
	moveq #4,%d3
	move.l %d3,-3668(%a5)
	move.l %a5,%d0
	add.l #-3668,%d0
	move.l -3726(%a5),%d0
	moveq #2,%d1
	move.l -3668(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3734(%a5)
	tst.l -3730(%a5)
	jne .L6532
	moveq #4,%d2
	move.l %d2,-3672(%a5)
	move.l %a5,%d0
	add.l #-3672,%d0
	moveq #2,%d1
	swap %d1
	move.l -3672(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	and.w #65528,%d0
	cmp.l #12288,%d0
	jcs .L6808
	add.l #-12288,%d0
	move.l %d0,-3730(%a5)
	moveq #4,%d1
	move.l %d1,-3676(%a5)
	move.l %a5,%d0
	add.l #-3676,%d0
	move.l -3730(%a5),%d0
	moveq #0,%d1
	move.l -3676(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3738(%a5)
.L6532:
	moveq #4,%d5
	move.l %d5,-3680(%a5)
	move.l %a5,%d0
	add.l #-3680,%d0
	moveq #5,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time6SERVER,%a1
	move.l -3680(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0
	moveq #4,%d6
	move.l %d6,-3688(%a5)
	move.l %a5,%d0
	add.l #-3688,%d0
	moveq #-1,%d0
	move.l -3688(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsa66MD9CLCZT_11ami_machine5input4PORT+15
	moveq #4,%d7
	move.l %d7,-3692(%a5)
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
	moveq #4,%d0
	move.l %d0,-3696(%a5)
	move.l %a5,%d0
	add.l #-3696,%d0
	lea g_anon_27068e5e3ccab825435a32bb7616de13_9,%a0
	moveq #0,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST,%a1
	moveq #0,%d1
	move.l -3696(%a5),%a3
	move.l (%a3),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6534
	move.w #9,g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST+28
	move.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input7HANDLER,g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST+40
	moveq #4,%d4
	move.l %d4,-3684(%a5)
	move.l %a5,%d0
	add.l #-3684,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input7REQUEST,%a1
	move.l -3684(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6534:
	tst.l -3734(%a5)
	jeq .L6676
	move.l -3734(%a5),-3434(%a5)
	move.l -3726(%a5),-3430(%a5)
	move.l -3738(%a5),-3422(%a5)
	move.l -3730(%a5),-3418(%a5)
	clr.l -3414(%a5)
	move.l %a2,-3410(%a5)
	clr.l -3406(%a5)
	clr.w -3402(%a5)
	cmp.l #12287,-3726(%a5)
	jls .L6676
	move.l -3734(%a5),%d2
	add.l #6144,%d2
	move.l %d2,-3714(%a5)
	move.l #12288,-3426(%a5)
	pea 2.w
	move.l -3734(%a5),-(%sp)
	pea 2.w
	pea -3410(%a5)
	jsr f__RNvNtCsa66MD9CLCZT_11ami_machine5parts9read_well
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jne .L6676
	cmp.l #1023,-3730(%a5)
	jls .L6676
	move.l #1024,-3414(%a5)
	tst.l -3738(%a5)
	jeq .L6676
	pea 1024.w
	move.l -3734(%a5),-(%sp)
	move.l -3738(%a5),-(%sp)
	jsr memcpy
	move.l -3738(%a5),%a0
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
	jne .L6676
	moveq #0,%d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L6676
	cmp.b #63,9(%a0)
	jhi .L6676
	move.b 7(%a0),-3722(%a5)
	cmp.w #0,%a2
	jeq .L6538
	move.w #13,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d2
	move.l %d2,-3700(%a5)
	move.l %a5,%d0
	add.l #-3700,%d0
	move.l %a2,%a1
	move.l -3700(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-3704(%a5)
	move.l %a5,%d0
	add.l #-3704,%d0
	move.l %a2,%a1
	move.l -3704(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L6538
	move.l 32(%a2),-3718(%a5)
.L6537:
	lea (-3165,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-3536,%a5),%a4
	move.l %a5,%d7
	add.l #-3552,%d7
.L6539:
	move.l -3738(%a5),%a0
	moveq #0,%d3
	move.b 9(%a0),%d3
	cmp.l %d3,%a6
	jcc .L6540
	move.l %a6,%d3
.L6540:
	tst.l %d3
	jne .L6809
	move.l %a6,%d2
.L6543:
	move.b %d2,(%a3)
	addq.l #1,%a3
	addq.l #1,%a6
	moveq #63,%d0
	cmp.l %a6,%d0
	jne .L6539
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
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4need,%a4
	jsr (%a4)
	move.l -3602(%a5),%d5
	lea (24,%sp),%sp
	jeq .L6676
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
	cmp.w #0,%a3
	jeq .L6676
	move.l -3606(%a5),%d6
	move.l -3430(%a5),%d3
	move.l -3426(%a5),%d2
	move.l %d3,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6676
	move.l -3434(%a5),%a2
	move.l %d2,%d0
	add.l #14400,%d0
	cmp.w #0,%a2
	jeq .L6676
	move.l %a2,%d7
	add.l %d2,%d7
	move.l %d7,-3454(%a5)
	move.l #320,-3450(%a5)
	moveq #72,%d1
	move.l %d1,-3446(%a5)
	moveq #5,%d4
	move.l %d4,-3442(%a5)
	moveq #40,%d1
	move.l %d1,-3438(%a5)
	move.l %d3,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6676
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
	jcc .L6676
	add.l #15064,%d2
	move.l %d2,-3426(%a5)
	add.l %d4,%a2
	pea 80.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	lea g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer6SPRITE_0_llvm_12263141191633142999,%a1
	move.l %a2,(%a1)
	lea (12,%sp),%sp
	cmp.l #135,%d6
	jls .L6810
	lea (68,%a3),%a0
	move.b 68(%a3),%d0
	move.b %d0,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_0_llvm_12263141191633142999
	move.b 69(%a3),%d0
	move.b %d0,g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_1_llvm_12263141191633142999
	move.l (%a1),%a1
	addq.l #4,%a1
	move.l %a3,%d2
	add.l #132,%d2
	move.l %a2,%d4
.L6546:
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
	move.l %a1,%d1
	addq.l #2,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	addq.l #4,%a1
	cmp.l %a0,%d2
	jne .L6546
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List3new
	lea (20,%sp),%sp
	cmp.b #2,-3209(%a5)
	jeq .L6676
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
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List3new
	lea (32,%sp),%sp
	cmp.b #2,-3329(%a5)
	jeq .L6676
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
	moveq #1,%d0
	move.l %d0,-2842(%a5)
	move.l %d7,-2838(%a5)
	move.l #320,-2834(%a5)
	moveq #72,%d1
	move.l %d1,-2830(%a5)
	moveq #5,%d2
	move.l %d2,-2826(%a5)
	moveq #40,%d3
	move.l %d3,-2822(%a5)
	move.l %d5,-2850(%a5)
	move.l -3734(%a5),-2846(%a5)
	move.l %a3,-2814(%a5)
	move.l %d6,-2810(%a5)
	moveq #64,%d5
	move.l %d5,-2806(%a5)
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
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	move.l %a2,-(%sp)
	jsr f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen5clear
	addq.l #4,%a3
	move.l %a3,-3464(%a5)
	moveq #32,%d6
	move.l %d6,-3460(%a5)
	clr.l -3472(%a5)
	clr.l -3468(%a5)
	move.w #1,-3456(%a5)
	move.l %a5,%d2
	add.l #-3472,%d2
	move.l %d2,-(%sp)
	pea 1.w
	pea 48(%a2)
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours
	move.l %a3,-3464(%a5)
	moveq #32,%d7
	move.l %d7,-3460(%a5)
	clr.l -3472(%a5)
	clr.l -3468(%a5)
	move.w #1,-3456(%a5)
	move.l %d2,-(%sp)
	pea 1.w
	pea 108(%a2)
	jsr f__RNvMs_NtCs4tmZsoa52sL_10ami_screen6copperNtB4_4List7colours
	lea (36,%sp),%sp
	move.l %a2,(%sp)
	jsr f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen4dark
	move.l -2766(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCs4tmZsoa52sL_10ami_screen14vertical_blank,g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0
	move.w -2850(%a5),%d5
	move.b -2585(%a5),%d2
	addq.l #4,%sp
	cmp.b #2,%d2
	jeq .L6676
	move.w -1828(%a5),%d3
	move.w -1826(%a5),%d6
	add.l #908,%d4
	pea 490.w
	pea -1824(%a5)
	move.l %d4,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	cmp.w #2,%d3
	jeq .L6676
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
	moveq #4,%d0
	move.l %d0,-3038(%a5)
	lea (-3038,%a5),%a2
	move.l %a2,-3714(%a5)
	move.l -3038(%a5),%a0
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
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	moveq #1,%d5
	move.l %d5,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28
	moveq #1,%d6
	move.l %d6,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d7
	move.l %d7,-3102(%a5)
	lea (-3102,%a5),%a0
	move.l %a0,-3718(%a5)
	move.l -3102(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1
	move.l -1244(%a5),%a3
	move.l -1240(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d0
	cmp.l %d4,%d0
	jcc .L6547
	move.b 9(%a3),%d5
	move.l -3430(%a5),-3734(%a5)
	move.l -3426(%a5),%a6
	tst.b %d5
	jne .L6811
	moveq #0,%d0
	moveq #0,%d7
.L6548:
	move.l -3434(%a5),%d3
	move.l %d0,%d2
	add.l %a6,%d2
	move.l %d2,-3426(%a5)
	tst.l %d3
	jeq .L6555
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	pea -3594(%a5)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4head
	move.l -3734(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jhi .L6812
.L6555:
	clr.b %d2
.L6568:
	moveq #4,%d0
	move.l %d0,-3038(%a5)
	move.l -3714(%a5),%d3
	move.l -3038(%a5),%a0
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
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	moveq #1,%d6
	move.l %d6,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+16
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+20
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+24
	clr.w g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+28
	moveq #1,%d7
	move.l %d7,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+30
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+34
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+38
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+42
	clr.l g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d0
	move.l %d0,-3102(%a5)
	move.l -3718(%a5),%d3
	move.l -3102(%a5),%a0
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
	jeq .L6636
	lsl.l #2,%d2
	lea g_switch_table_amiga_main,%a0
	move.l (%a0,%d2.l),%a0
	add.l %a0,%d1
	moveq #0,%d0
.L6639:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6640
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6640:
	cmp.l %d1,%a0
	jne .L6639
.L6636:
	move.l -760(%a5),%d0
	lea g_anon_f3779c986cd3ec480abeeb991630eaa0_64,%a0
.L6641:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L6642
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6642:
	cmp.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_64+6,%a0
	jne .L6641
	move.l -3726(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (f__RNvMNtCsh7R2XM2uRrI_8ami_game4lineNtB2_4Line6number.isra.0),%a3
	jsr (%a3)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_f3779c986cd3ec480abeeb991630eaa0_65,%a0
.L6643:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6644
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6644:
	cmp.l #g_anon_f3779c986cd3ec480abeeb991630eaa0_65+8,%a0
	jne .L6643
	move.l -3730(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.l -760(%a5),%d2
	addq.l #8,%sp
	moveq #80,%d0
	cmp.l %d2,%d0
	jcs .L6813
	pea -2584(%a5)
	jsr f__RNvMs_Cs4tmZsoa52sL_10ami_screenNtB4_6Screen5clear
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCs4tmZsoa52sL_10ami_screen4blit4wait,%a4
	jsr (%a4)
	move.l -2584(%a5),-3722(%a5)
	move.l -2580(%a5),%d6
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	clr.l -(%sp)
	move.l %d6,-(%sp)
	move.l -3722(%a5),-(%sp)
	jsr f__RNvMs_NtCsh62wMSosMgH_12ami_contract7lettersNtB4_7Letters5width
	lea (24,%sp),%sp
	tst.l %d0
	jeq .L6691
	cmp.l #316,%d0
	jhi .L6814
	move.l %d0,%d3
	addq.l #3,%d3
.L6646:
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
	move.l -2556(%a5),%d3
	move.l -2560(%a5),%d4
	move.l #__mulsi3,-3726(%a5)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-3730(%a5)
	move.l %d7,%d1
	add.l %d7,%d1
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6652
	move.l -3730(%a5),%d5
	add.l %d5,%d5
	add.l -2572(%a5),%d5
	or.w #768,%d7
	move.w %d7,%a3
	moveq #0,%d7
.L6651:
	addq.l #1,%d7
	jsr (%a4)
	move.w #778,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %a3,14676056
	add.l %d3,%d5
	cmp.l %d4,%d7
	jne .L6651
.L6652:
	jsr (%a4)
	move.l -2552(%a5),-3734(%a5)
	pea 528.w
	clr.l -(%sp)
	move.l -3734(%a5),-(%sp)
	jsr memset
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L6815
	move.l -3722(%a5),%a0
	move.b 1(%a0),%d5
	moveq #0,%d7
	move.b %d5,%d7
	moveq #3,%d0
	cmp.l %d6,%d0
	jcc .L6816
	subq.l #4,%d6
	cmp.l %d7,%d6
	jcs .L6656
	move.w %d7,%d0
	mulu.w #13,%d0
	cmp.l %d6,%d0
	jhi .L6656
	tst.l %d2
	jeq .L6692
	move.l -3722(%a5),%a6
	addq.l #4,%a6
	move.l %a2,%d6
	add.l %d2,%d6
	tst.b %d5
	jeq .L6817
	move.w #4,%a3
	move.l %d3,-3718(%a5)
.L6659:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d5,%d0
	jcc .L6660
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a6,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.w #320,%a0
	jhi .L6798
	tst.b %d0
	jne .L6818
.L6662:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6659
.L6798:
	move.l -3718(%a5),%d3
.L6657:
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
	jge .L6664
	move.w %d0,%d2
.L6664:
	move.l -2564(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6665
	moveq #14,%d0
.L6665:
	move.w %d0,%d5
	tst.w %d2
	jle .L6669
	cmp.w #2,%d1
	jgt .L6666
.L6669:
	jsr (%a4)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a3
.L6668:
	move.l (%a3),%d1
.L6672:
	move.l (%a3),%d0
	cmp.l %d1,%d0
	jeq .L6672
	move.l (%a3),%d1
	jra .L6672
.L6523:
	clr.l -3730(%a5)
	clr.l -3738(%a5)
	jra .L6531
.L6538:
	clr.l -3718(%a5)
	lea (-3165,%a5),%a3
	sub.l %a6,%a6
	lea f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part,%a2
	lea (-3536,%a5),%a4
	move.l %a5,%d7
	add.l #-3552,%d7
	jra .L6539
.L6809:
	moveq #0,%d2
.L6542:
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
	jne .L6695
	cmp.b %d6,%d5
	jeq .L6543
.L6695:
	addq.l #1,%d2
	cmp.l %d3,%d2
	jne .L6542
	move.l %a6,%d2
	jra .L6543
.L6818:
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
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d7,%d0
	pea (%a6,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6659
	jra .L6798
.L6660:
	move.l -3722(%a5),%a0
	moveq #0,%d2
	move.b 4(%a0),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l #320,%d0
	jhi .L6798
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L6659
	jra .L6798
.L6692:
	move.w #4,%a3
	jra .L6657
.L6691:
	moveq #4,%d3
	jra .L6646
.L6811:
	and.l #255,%d5
	moveq #0,%d2
	moveq #0,%d7
	move.l %a5,%d6
	add.l #-3488,%d6
.L6550:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	jsr f__RNvMs0_NtCsh62wMSosMgH_12ami_contract4diskNtB5_4List4part
	lea (16,%sp),%sp
	cmp.b #5,-3478(%a5)
	jne .L6551
	tst.b -3476(%a5)
	jeq .L6819
.L6551:
	cmp.l %d5,%d2
	jne .L6550
.L6821:
.L6554:
	move.l %d7,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -3734(%a5),%d1
	sub.l %a6,%d1
	cmp.l %d0,%d1
	jcc .L6548
	clr.b %d2
	jra .L6568
.L6819:
	pea 900.w
	move.l -3484(%a5),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d3
	lsl.l #3,%d3
	pea 1.w
	moveq #0,%d0
	move.b -3477(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a3,-(%sp)
	lea (-3622,%a5),%a0
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find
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
	tst.w -3622(%a5)
	jne .L6820
	moveq #0,%d0
.L6552:
	add.l %a1,%d0
	cmp.l %d7,%d0
	jls .L6551
	move.l %d0,%d7
	cmp.l %d5,%d2
	jne .L6550
	jra .L6821
.L6820:
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	move.l %d3,%d1
	lsl.l #8,%d1
	add.l %d1,%d3
	add.l %d3,%d0
	jra .L6552
.L6666:
	move.l -2572(%a5),%d6
	move.w %d2,%a2
	add.w %d2,%a2
	move.w -3728(%a5),%a3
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
	jeq .L6669
	move.l %d4,-(%sp)
	move.l %d3,%a0
	pea (%a0,%d3.l)
	move.l -3726(%a5),%a2
	jsr (%a2)
	addq.l #8,%sp
	add.l %d0,%d6
	move.w %d5,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	or.w %d2,%d0
	move.w %d0,%a2
	moveq #0,%d5
	move.l -3734(%a5),%d7
.L6670:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L6822
.L6693:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d7,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jeq .L6669
.L6804:
	move.l %d5,%d2
	jsr (%a4)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jne .L6693
.L6822:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d7,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d3,%d6
	cmp.l %d4,%d5
	jne .L6804
	jra .L6669
.L6814:
	move.l #316,%d0
	move.l %d0,%d3
	addq.l #3,%d3
	jra .L6646
.L6808:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3730(%a5)
	moveq #4,%d1
	move.l %d1,-3676(%a5)
	move.l %a5,%d0
	add.l #-3676,%d0
	move.l -3730(%a5),%d0
	moveq #0,%d1
	move.l -3676(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3738(%a5)
	jra .L6532
.L6807:
	move.l #4096,%d0
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3730(%a5)
	moveq #4,%d4
	move.l %d4,-3664(%a5)
	move.l %a5,%d0
	add.l #-3664,%d0
	move.l %d5,%d0
	move.l -3664(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,-3738(%a5)
	jne .L6530
	jra .L6523
.L6812:
	move.l %d3,%d4
	add.l %a6,%d4
	move.l %d4,%d6
	clr.w %d6
	swap %d6
	lsr.w #8,%d6
	move.l %d4,%d5
	and.l #16777215,%d5
	move.l -3594(%a5),-3734(%a5)
	move.l %d2,%d0
	add.l #5632,%d0
	move.l %d0,-3426(%a5)
	add.l %d2,%d3
	lea (-3102,%a5),%a3
	moveq #0,%d2
.L6556:
	pea 16.w
	pea .LC0
	move.l %a3,-(%sp)
	jsr memcpy
	addq.l #1,%d2
	lea (16,%a3),%a3
	lea (12,%sp),%sp
	moveq #4,%d1
	cmp.l %d2,%d1
	jne .L6556
	pea 32.w
	clr.l -(%sp)
	pea 188(%a2)
	jsr memset
	pea 12.w
	clr.l -(%sp)
	pea 136(%a2)
	jsr memset
	pea 64.w
	pea -3102(%a5)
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
	lea (-1334,%a5),%a0
	move.l %a0,-306(%a5)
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
	move.l %d7,-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4play4GAME,-286(%a5)
	moveq #1,%d3
	move.l %d3,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d4
	move.l %d4,-274(%a5)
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
	move.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_17,-3562(%a5)
	moveq #35,%d6
	move.l %d6,-3558(%a5)
	clr.b -3554(%a5)
	lea (-3562,%a5),%a0
	move.l %a0,-3396(%a5)
	moveq #1,%d7
	move.l %d7,-3392(%a5)
	clr.w -3398(%a5)
	move.b #2,-3400(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d5
	add.l #-3400,%d5
	lea f__RNvMs_NtCs4tmZsoa52sL_10ami_screen5boardNtB6_6Screen5board,%a3
.L6557:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d5,-(%sp)
	pea -2584(%a5)
	jsr (%a3)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6557
	move.l %a5,%d3
	add.l #-1334,%d3
	move.l %a5,%d4
	add.l #-3562,%d4
	move.l %a5,%d6
	add.l #-3570,%d6
	lea f__RNvMNtCsa66MD9CLCZT_11ami_machine5partsNtB2_5Parts4find,%a6
	move.l %a5,%d7
	add.l #-3586,%d7
.L6558:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr (%a4)
	move.l -3562(%a5),%a3
	lea (24,%sp),%sp
	cmp.w #0,%a3
	jeq .L6823
.L6559:
	move.l -3558(%a5),%d2
	move.l %a3,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3570(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6824
	move.l %d0,-274(%a5)
	move.l -3566(%a5),-270(%a5)
	tst.l %d2
	jeq .L6825
	moveq #0,%d2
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
	jeq .L6566
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	tst.l -3586(%a5)
	jeq .L6826
.L6566:
	moveq #2,%d0
	cmp.l -2544(%a5),%d0
	jcc .L6827
	move.l -2548(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L6828
.L6570:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5begin
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6568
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
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsa66MD9CLCZT_11ami_machine5savesNtB2_5Saves4load
	lea (20,%sp),%sp
	tst.l -3398(%a5)
	sne %d0
	neg.b %d0
	move.b -3400(%a5),%d1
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
	jsr f__RINvNtCsh7R2XM2uRrI_8ami_game5pages4pageNCNvMNtB4_4playNtBH_4Play4open0EB4_
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a3
	move.l (%a3),%d0
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press,-3734(%a5)
	lea (150,%a2),%a0
	move.l %a0,-3722(%a5)
	lea (-3644,%a5),%a0
	move.l %a0,-3738(%a5)
	lea (-3648,%a5),%a0
	move.l %a0,-3742(%a5)
.L6581:
	pea -3634(%a5)
	move.l -3734(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3634(%a5)
	jne .L6582
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6584
	move.l (%a3),%d4
	move.l -18(%a5),%d6
	move.l %d4,%d3
	sub.l %d6,%d3
	moveq #10,%d0
	cmp.l %d3,%d0
	jcc .L6586
	moveq #10,%d3
.L6586:
	move.l %d4,-18(%a5)
	cmp.l %d4,%d6
	jne .L6684
.L6595:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6588
	and.b #1,%d0
.L6589:
	jeq .L6600
.L6742:
	move.b -2(%a5),%d0
.L6599:
	tst.b %d0
	jne .L6600
	move.l %d4,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L6829
.L6600:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6601
	and.w #255,%d0
	move.w %d0,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+224
.L6601:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6602
	tst.b %d0
	jne .L6830
.L6603:
	move.w -840(%a5),%d7
	move.b %d7,%d5
	and.b #1,%d5
	btst #0,%d7
	jeq .L6609
	move.w -838(%a5),%d1
	sub.l %a4,%a4
.L6608:
	cmp.w #2,-618(%a5)
	jeq .L6687
	move.l -488(%a5),%a0
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L6831
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L6832
.L6610:
	cmp.w #159,%d1
	jle .L6688
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L6613
	move.l %d1,%d0
.L6613:
	move.l %d0,%d2
	lsl.l #8,%d2
	move.l -246(%a5),-3746(%a5)
	cmp.l %d4,%d6
	jne .L6833
.L6614:
	move.l -3746(%a5),%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d5
	jne .L6617
	cmp.b #1,13(%a4)
	jne .L6617
	tst.b -2(%a5)
	jne .L6617
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,%a0
	move.w 152(%a0),%d0
	add.w %d3,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6617:
	move.l -306(%a5),%a0
	move.w -336(%a5),108(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6618
	or.b %d3,%d0
	jne .L6619
.L6620:
	btst #0,-656(%a5)
	jne .L6624
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6602
	tst.b %d2
	jne .L6834
	move.b -2(%a5),%d2
	jne .L6633
	moveq #0,%d3
.L6677:
	move.b -208(%a5),%d1
	cmp.b #16,%d1
	jhi .L6602
	add.l %d3,%d3
	cmp.b %d1,%d2
	jeq .L6835
.L6629:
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
	jne .L6632
.L6635:
	move.l (%a3),%a0
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%d1
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6633:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6581
.L6826:
	moveq #0,%d2
	move.b -3582(%a5),%d2
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	moveq #0,%d0
	move.b -3581(%a5),%d0
	swap %d0
	clr.w %d0
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	clr.w %d0
	swap %d0
.L6560:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6567
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3434(%a5)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr (%a4)
	move.l -3562(%a5),%a3
	lea (24,%sp),%sp
	cmp.w #0,%a3
	jne .L6559
.L6823:
	move.b -3558(%a5),%d2
	move.b -3557(%a5),%d0
	jra .L6560
.L6824:
	move.b -3566(%a5),%d2
	move.b -3565(%a5),%d0
	jra .L6560
.L6684:
	moveq #0,%d2
	move.b -655(%a5),%d5
	and.b #1,%d5
.L6587:
	addq.l #1,%d2
	move.b -1(%a5),%d0
	tst.b %d5
	jeq .L6685
.L6837:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6686
.L6838:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L6836
.L6592:
	cmp.l %d3,%d2
	jcc .L6595
	addq.l #1,%d2
	move.b -1(%a5),%d0
	tst.b %d5
	jne .L6837
.L6685:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L6838
.L6686:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6592
.L6836:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCs1svuU70v26n_9ami_rules4timeNtB4_4Game4pass
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6584
	btst #0,%d0
	jne .L6595
	cmp.l %d3,%d2
	jcc .L6595
	move.b -655(%a5),%d5
	and.b #1,%d5
	jra .L6587
.L6833:
	tst.w %d7
	jne .L6689
	moveq #22,%d6
	moveq #0,%d4
.L6616:
	addq.l #1,%d4
	move.l %d6,-(%sp)
	move.l %d2,%d1
	sub.l -3746(%a5),%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	asr.l #8,%d0
	add.l %d0,-3746(%a5)
	cmp.l %d3,%d4
	jne .L6616
	move.l -3746(%a5),-246(%a5)
	jra .L6614
.L6830:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a2,%d0.l),%a0
	move.b -653(%a5),%d0
	lea (6,%a2),%a4
.L6605:
	cmp.b 12(%a4),%d0
	jeq .L6839
	lea (16,%a4),%a4
	cmp.l %a0,%a4
	jne .L6605
	jra .L6603
.L6828:
	pea 8.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3640,%d2
	move.l #f__RNvNtCsa66MD9CLCZT_11ami_machine5input5press,-3734(%a5)
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5press,%a3
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle,%a6
.L6571:
	move.l %d2,-(%sp)
	move.l -3734(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3640(%a5)
	jne .L6572
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L6840
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	jra .L6571
.L6572:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6571
.L6618:
	move.b -335(%a5),%d5
	cmp.b -333(%a5),%d5
	jeq .L6620
.L6619:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L6841
	moveq #0,%d2
	clr.b %d3
.L6622:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3644(%a5)
	move.l -3738(%a5),%d3
	move.l -3644(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	move.l -3710(%a5),g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3648(%a5)
	move.l -3742(%a5),%d2
	move.l -3648(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6620
.L6567:
	cmp.b #-1,%d2
	jne .L6568
	jra .L6566
.L6624:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6633
	move.b -658(%a5),%d2
	moveq #0,%d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6677
.L6602:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6835:
	tst.l %d3
	jeq .L6633
	lea (150,%a2),%a0
	moveq #0,%d0
.L6630:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6629
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6630
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6581
.L6688:
	moveq #0,%d2
	move.l -246(%a5),-3746(%a5)
	cmp.l %d4,%d6
	jeq .L6614
	jra .L6833
.L6687:
	move.l #320,%d0
	jra .L6610
.L6609:
	move.w -242(%a5),%d1
	add.w #160,%d1
	sub.l %a4,%a4
	moveq #1,%d5
	jra .L6608
.L6582:
	pea -3634(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6581
.L6840:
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
	add.l #-3578,%d7
	move.l %d7,-(%sp)
	jsr (%a4)
	move.l -3578(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6842
.L6577:
	move.l %d0,-274(%a5)
	move.l -3574(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+252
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
	jra .L6570
.L6689:
	moveq #11,%d6
	moveq #0,%d4
	jra .L6616
.L6584:
	move.b %d1,%d2
	jra .L6568
.L6588:
	move.b %d0,%d2
	and.b #1,%d2
	move.l %a2,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs1svuU70v26n_9ami_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6600
	tst.b %d2
	jne .L6742
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6599
.L6841:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3616,%a5),%a0
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store4find_llvm_2512525509664520934
	lea (16,%sp),%sp
	btst #0,-3615(%a5)
	jeq .L6620
	move.l -3614(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsh7R2XM2uRrI_8ami_game5storeNtB2_5Store5bytes_llvm_2512525509664520934
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6620
	move.l %d1,-3710(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3644(%a5)
	move.l -3738(%a5),%d3
	move.l -3644(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+8
	move.l -3710(%a5),g__RNvNtCsk8YahAgfmt8_9ami_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3648(%a5)
	move.l -3742(%a5),%d2
	move.l -3648(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6620
.L6834:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6633
	moveq #0,%d3
	move.b %d2,%d3
	jra .L6677
.L6829:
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
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_34_llvm_2512525509664520934
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l #f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,-3746(%a5)
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 207.w
	pea 15.w
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_14_llvm_2512525509664520934
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l (%a6),-(%sp)
	move.l %a4,-(%sp)
	move.l -3746(%a5),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	jra .L6600
.L6842:
	lea f__RNvMNtCsh7R2XM2uRrI_8ami_game4playNtB2_4Play4wait,%a3
.L6576:
	move.b -3574(%a5),%d0
	cmp.b #1,%d0
	jls .L6843
	moveq #0,%d1
	move.b -3573(%a5),%d1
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
	jsr (%a4)
	move.l -3578(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6576
	move.l %d0,-274(%a5)
	move.l -3574(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934+252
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
	jra .L6570
.L6632:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a4
	clr.b %d4
	move.l #f__RNvMNtCsh7R2XM2uRrI_8ami_game4rowsNtB2_4Rows3add,-3746(%a5)
.L6634:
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
	move.l -3746(%a5),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jeq .L6635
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
	move.l -3746(%a5),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	cmp.l %d3,%a4
	jne .L6634
	jra .L6635
.L6839:
	move.w -840(%a5),%d7
	move.b %d7,%d5
	and.b #1,%d5
	btst #0,%d7
	jne .L6607
	move.w 4(%a4),%d1
	jra .L6608
.L6843:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6568
	jra .L6570
.L6607:
	move.w -838(%a5),%d1
	clr.b %d5
	jra .L6608
.L6810:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_23
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6817:
	pea g_anon_c3d40bc80d97870ae69193754599ee8e_10_llvm_12263141191633142999
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6813:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6547:
	pea g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6816:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_33
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6815:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_31
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6656:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_32
	jsr (f__RNvNtNtCs38epWEE32N0_4core5slice5index16slice_index_fail.isra.0)
.L6831:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_3
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6832:
	pea g_anon_4599ca33b02195d0ccd7f244b84b1b1a_5
	jsr f__RNvNtCs38epWEE32N0_4core9panicking9panic_fmt
.L6827:
	pea g_anon_e82f3eed3d5a276de188fd7c7f756038_21
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6825:
	pea g_anon_d865aba293dd8c4cf5f49f9a9e1d2195_4_llvm_13148967402835067235
	jsr (f__RNvNtCs38epWEE32N0_4core9panicking18panic_bounds_check.isra.0)
.L6535:
.L6673:
.L6674:
.L6675:
.L6676:
	jsr f__RNvNvNtCs38epWEE32N0_4core6result13unwrap_failed19unwrap_failed_inner
	.size	amiga_main, .-amiga_main
	.section	.text.input_events,"ax",@progbits
	.align	2
	.globl	input_events
	.type	input_events, @function
input_events:
	subq.l #8,%sp
	movem.l #12326,-(%sp)
	move.l 32(%sp),%a5
.L6845:
	cmp.w #0,%a5
	jeq .L6844
.L6847:
	cmp.b #1,4(%a5)
	jeq .L6856
.L6848:
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6847
.L6844:
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L6856:
	tst.b 7(%a5)
	jmi .L6848
	btst #1,8(%a5)
	jne .L6848
	moveq #4,%d1
	move.l %d1,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6849
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d0
	move.l %d0,%a6
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,%a6
	move.b #3,(%a6)
	lsl.l #2,%d0
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES,%d0
	move.l %d0,%a2
	move.l %d2,(%a2)
	move.b %d1,(%a1)
.L6849:
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6847
	jra .L6844
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12344,-(%sp)
.L6858:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1X_0,%a2
	move.l (%a2),%a0
	move.l %d0,%d2
	sub.l %d1,%d2
	ext.w %d2
	lea (%a0,%d2.w),%a0
	cmp.w #0,%a0
	jlt .L6876
	cmp.w #319,%a0
	jls .L6860
	move.w #319,%a0
.L6860:
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	ext.w %d0
	move.l %d2,%a4
	lea (%a4,%d0.w),%a3
	move.l %a3,%d2
	jmi .L6877
	cmp.w #255,%a3
	jls .L6862
	moveq #0,%d2
	not.b %d2
.L6862:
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
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input7BUTTONS_0,%a2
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
	jeq .L6864
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,%a2
	move.b (%a2),%d0
	move.b %d0,%d2
	addq.b #1,%d2
	and.b #15,%d2
	move.b g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,20(%sp)
	cmp.b 20(%sp),%d2
	jeq .L6864
	and.l #255,%d0
	move.l %d0,%a3
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,%a3
	move.b #1,(%a3)
	lsl.l #2,%d0
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES,%d0
	move.l %d0,%a4
	move.l %d3,(%a4)
	move.b %d2,(%a2)
.L6864:
	move.w %a1,%d0
	and.b %d0,%d1
	jeq .L6867
	lea g__RNvNtCsa66MD9CLCZT_11ami_machine5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsa66MD9CLCZT_11ami_machine5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6867
	and.l #255,%d0
	move.l %d0,%a2
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input5KINDS,%a2
	move.b #2,(%a2)
	lsl.l #2,%d0
	add.l #g__RNvNtCsa66MD9CLCZT_11ami_machine5input6PLACES,%d0
	move.l %d0,%a2
	move.l %a0,(%a2)
	move.b %d1,(%a1)
.L6867:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L6869
	jsr f__RNvCs4tmZsoa52sL_10ami_screen14vertical_blank
.L6869:
	move.l g__RNvNtCsa66MD9CLCZT_11ami_machine4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L6857
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	jra f__RNvYNCNvNtCsk8YahAgfmt8_9ami_sound7machine5start0INtNtNtCs38epWEE32N0_4core3ops8function6FnOnceuE9call_onceB8_
.L6870:
.L6857:
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	rts
.L6877:
	moveq #0,%d2
	jra .L6862
.L6876:
	sub.l %a0,%a0
	jra .L6860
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
.L6879:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L6885
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L6886
.L6881:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsiy52m76iS2k_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L6887
.L6878:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6887:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6886:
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
	jge .L6878
	jra .L6887
.L6885:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L6881
	jra .L6886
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
.L6889:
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
.L6892:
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
.L6895:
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
.L6898:
	btst #5,%d0
	jne .L6899
	tst.l %d0
	jne .L6906
	move.l %d1,%d0
	move.l %a0,%d1
.L6900:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6899:
	and.l #31,%d0
	lsr.l %d0,%d1
	moveq #0,%d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6906:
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
.L6908:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L6914
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jlt .L6915
.L6910:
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
	jmi .L6916
.L6907:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6916:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6915:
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
	jpl .L6907
	jra .L6916
.L6914:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jge .L6910
	jra .L6915
	.size	__divdi3, .-__divdi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L6918:
	btst #5,%d1
	jne .L6919
	tst.l %d1
	jne .L6926
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L6920:
	move.l (%sp)+,%d2
	rts
.L6919:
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
.L6926:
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
.L6928:
	btst #5,%d0
	jne .L6929
	tst.l %d0
	jne .L6936
	move.l %d1,%d0
	move.l %a0,%d1
.L6930:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6929:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	moveq #0,%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6936:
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
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999, 16
g_anon_c3d40bc80d97870ae69193754599ee8e_6_llvm_12263141191633142999:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_60f6be0070a06a64f97300aa68327897_13_llvm_12959104415036807295,"a"
	.align	2
	.type	g_anon_60f6be0070a06a64f97300aa68327897_13_llvm_12959104415036807295, @object
	.size	g_anon_60f6be0070a06a64f97300aa68327897_13_llvm_12959104415036807295, 16
g_anon_60f6be0070a06a64f97300aa68327897_13_llvm_12959104415036807295:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295,"aw",@nobits
	.align	4
	.type	g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295, @object
	.size	g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295, 4
g__RNvCs4tmZsoa52sL_10ami_screen4NEXT_0_llvm_12959104415036807295:
	.zero	4
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_15,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_15, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_15, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_15:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_13,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_13, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_13, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_13:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_12,"a"
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_12, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_12, 2
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_12:
	.ascii	"\024\025"
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_11,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_11, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_11, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_10,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_10, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_10, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_9,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_9, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_9, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_9:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_7,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_7, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_7, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_5,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_5, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_5, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_5:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_4599ca33b02195d0ccd7f244b84b1b1a_2,"a"
	.align	2
	.type	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_2, @object
	.size	g_anon_4599ca33b02195d0ccd7f244b84b1b1a_2, 16
g_anon_4599ca33b02195d0ccd7f244b84b1b1a_2:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_12,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_12, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_12, 16
g_anon_c3d40bc80d97870ae69193754599ee8e_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_10_llvm_12263141191633142999,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_10_llvm_12263141191633142999, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_10_llvm_12263141191633142999, 16
g_anon_c3d40bc80d97870ae69193754599ee8e_10_llvm_12263141191633142999:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_8,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_8, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_8, 20
g_anon_c3d40bc80d97870ae69193754599ee8e_8:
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
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_7,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_7, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_7, 16
g_anon_c3d40bc80d97870ae69193754599ee8e_7:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\204"
	.zero	3
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_4_llvm_12263141191633142999,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_4_llvm_12263141191633142999, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_4_llvm_12263141191633142999, 16
g_anon_c3d40bc80d97870ae69193754599ee8e_4_llvm_12263141191633142999:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"n"
	.zero	3
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_2_llvm_12263141191633142999,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_2_llvm_12263141191633142999, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_2_llvm_12263141191633142999, 16
g_anon_c3d40bc80d97870ae69193754599ee8e_2_llvm_12263141191633142999:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"o"
	.zero	3
	.section	.rodata.g_anon_c3d40bc80d97870ae69193754599ee8e_1_llvm_12263141191633142999,"a"
	.align	2
	.type	g_anon_c3d40bc80d97870ae69193754599ee8e_1_llvm_12263141191633142999, @object
	.size	g_anon_c3d40bc80d97870ae69193754599ee8e_1_llvm_12263141191633142999, 16
g_anon_c3d40bc80d97870ae69193754599ee8e_1_llvm_12263141191633142999:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"m"
	.zero	3
	.section	.bss.g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer6SPRITE_0_llvm_12263141191633142999,"aw",@nobits
	.align	4
	.type	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer6SPRITE_0_llvm_12263141191633142999, @object
	.size	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer6SPRITE_0_llvm_12263141191633142999, 4
g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer6SPRITE_0_llvm_12263141191633142999:
	.zero	4
	.section	.data.g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999,"aw"
	.type	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999, @object
	.size	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999, 1
g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer5SHOWN_0_llvm_12263141191633142999:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_1_llvm_12263141191633142999,"aw",@nobits
	.type	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_1_llvm_12263141191633142999, @object
	.size	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_1_llvm_12263141191633142999, 1
g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_1_llvm_12263141191633142999:
	.zero	1
	.section	.bss.g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_0_llvm_12263141191633142999,"aw",@nobits
	.type	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_0_llvm_12263141191633142999, @object
	.size	g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_0_llvm_12263141191633142999, 1
g__RNvNtCs4tmZsoa52sL_10ami_screen7pointer3HOT_0_llvm_12263141191633142999:
	.zero	1
	.section	.rodata.g_anon_60f6be0070a06a64f97300aa68327897_12,"a"
	.align	2
	.type	g_anon_60f6be0070a06a64f97300aa68327897_12, @object
	.size	g_anon_60f6be0070a06a64f97300aa68327897_12, 16
g_anon_60f6be0070a06a64f97300aa68327897_12:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\237"
	.zero	3
	.section	.rodata.g_anon_60f6be0070a06a64f97300aa68327897_11,"a"
	.align	2
	.type	g_anon_60f6be0070a06a64f97300aa68327897_11, @object
	.size	g_anon_60f6be0070a06a64f97300aa68327897_11, 16
g_anon_60f6be0070a06a64f97300aa68327897_11:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\200"
	.zero	3
	.section	.rodata.g_anon_60f6be0070a06a64f97300aa68327897_10,"a"
	.align	2
	.type	g_anon_60f6be0070a06a64f97300aa68327897_10, @object
	.size	g_anon_60f6be0070a06a64f97300aa68327897_10, 16
g_anon_60f6be0070a06a64f97300aa68327897_10:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\252"
	.zero	3
	.section	.rodata.g_anon_60f6be0070a06a64f97300aa68327897_9,"a"
	.type	g_anon_60f6be0070a06a64f97300aa68327897_9, @object
	.size	g_anon_60f6be0070a06a64f97300aa68327897_9, 1
g_anon_60f6be0070a06a64f97300aa68327897_9:
	.ascii	">"
	.section	.rodata.g_anon_60f6be0070a06a64f97300aa68327897_8,"a"
	.type	g_anon_60f6be0070a06a64f97300aa68327897_8, @object
	.size	g_anon_60f6be0070a06a64f97300aa68327897_8, 1
g_anon_60f6be0070a06a64f97300aa68327897_8:
	.ascii	"<"
	.section	.rodata.g_anon_60f6be0070a06a64f97300aa68327897_1,"a"
	.align	2
	.type	g_anon_60f6be0070a06a64f97300aa68327897_1, @object
	.size	g_anon_60f6be0070a06a64f97300aa68327897_1, 16
g_anon_60f6be0070a06a64f97300aa68327897_1:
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
	.long	g_anon_f3779c986cd3ec480abeeb991630eaa0_60
	.long	g_anon_f3779c986cd3ec480abeeb991630eaa0_61
	.long	g_anon_f3779c986cd3ec480abeeb991630eaa0_62
	.long	g_anon_f3779c986cd3ec480abeeb991630eaa0_63
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_65,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_65, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_65, 8
g_anon_f3779c986cd3ec480abeeb991630eaa0_65:
	.ascii	", other "
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_64,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_64, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_64, 6
g_anon_f3779c986cd3ec480abeeb991630eaa0_64:
	.ascii	" Chip "
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_63,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_63, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_63, 25
g_anon_f3779c986cd3ec480abeeb991630eaa0_63:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_62,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_62, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_62, 27
g_anon_f3779c986cd3ec480abeeb991630eaa0_62:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_61,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_61, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_61, 34
g_anon_f3779c986cd3ec480abeeb991630eaa0_61:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_60,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_60, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_60, 18
g_anon_f3779c986cd3ec480abeeb991630eaa0_60:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_52,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_52, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_52, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_52:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_50_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\202"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_49_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_49_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_49_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_49_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\260"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_46_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_46_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_46_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_46_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"}"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_45_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_45_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_45_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_45_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\213"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_44,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_44, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_44, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_44:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\307"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_43_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_43_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_43_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_43_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_41_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_41_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_41_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_41_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_40_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_39_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_39_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_39_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_39_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_37_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_37_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_37_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_37_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_36_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_34_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_34_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_34_llvm_2512525509664520934, 11
g_anon_f3779c986cd3ec480abeeb991630eaa0_34_llvm_2512525509664520934:
	.ascii	"Begin again"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_33_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_33_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_33_llvm_2512525509664520934, 20
g_anon_f3779c986cd3ec480abeeb991630eaa0_33_llvm_2512525509664520934:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_32_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_32_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_32_llvm_2512525509664520934, 41
g_anon_f3779c986cd3ec480abeeb991630eaa0_32_llvm_2512525509664520934:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_31_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_31_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_31_llvm_2512525509664520934, 39
g_anon_f3779c986cd3ec480abeeb991630eaa0_31_llvm_2512525509664520934:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_30_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_30_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_30_llvm_2512525509664520934, 45
g_anon_f3779c986cd3ec480abeeb991630eaa0_30_llvm_2512525509664520934:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_29_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_29_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_29_llvm_2512525509664520934, 48
g_anon_f3779c986cd3ec480abeeb991630eaa0_29_llvm_2512525509664520934:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_28_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_28_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_28_llvm_2512525509664520934, 38
g_anon_f3779c986cd3ec480abeeb991630eaa0_28_llvm_2512525509664520934:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_27_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_27_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_27_llvm_2512525509664520934, 47
g_anon_f3779c986cd3ec480abeeb991630eaa0_27_llvm_2512525509664520934:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_26_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_26_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_26_llvm_2512525509664520934, 48
g_anon_f3779c986cd3ec480abeeb991630eaa0_26_llvm_2512525509664520934:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_25_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_25_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_25_llvm_2512525509664520934, 45
g_anon_f3779c986cd3ec480abeeb991630eaa0_25_llvm_2512525509664520934:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_24_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_24_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_24_llvm_2512525509664520934, 43
g_anon_f3779c986cd3ec480abeeb991630eaa0_24_llvm_2512525509664520934:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_23_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_23_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_23_llvm_2512525509664520934, 15
g_anon_f3779c986cd3ec480abeeb991630eaa0_23_llvm_2512525509664520934:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_22_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_22_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_22_llvm_2512525509664520934, 9
g_anon_f3779c986cd3ec480abeeb991630eaa0_22_llvm_2512525509664520934:
	.ascii	"No, go on"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_21_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_21_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_21_llvm_2512525509664520934, 39
g_anon_f3779c986cd3ec480abeeb991630eaa0_21_llvm_2512525509664520934:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_20_llvm_2512525509664520934,"a"
	.align	2
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_20_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_20_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_20_llvm_2512525509664520934:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.zero	2
	.string	"L"
	.zero	3
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_19_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_19_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_19_llvm_2512525509664520934, 8
g_anon_f3779c986cd3ec480abeeb991630eaa0_19_llvm_2512525509664520934:
	.ascii	"Sound on"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_18_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_18_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_18_llvm_2512525509664520934, 9
g_anon_f3779c986cd3ec480abeeb991630eaa0_18_llvm_2512525509664520934:
	.ascii	"Sound off"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_17_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_17_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_17_llvm_2512525509664520934, 4
g_anon_f3779c986cd3ec480abeeb991630eaa0_17_llvm_2512525509664520934:
	.ascii	"Load"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_16_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_16_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_16_llvm_2512525509664520934, 4
g_anon_f3779c986cd3ec480abeeb991630eaa0_16_llvm_2512525509664520934:
	.ascii	"Save"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_15_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_15_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_15_llvm_2512525509664520934, 16
g_anon_f3779c986cd3ec480abeeb991630eaa0_15_llvm_2512525509664520934:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_14_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_14_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_14_llvm_2512525509664520934, 15
g_anon_f3779c986cd3ec480abeeb991630eaa0_14_llvm_2512525509664520934:
	.ascii	"About this game"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934, 11
g_anon_f3779c986cd3ec480abeeb991630eaa0_13_llvm_2512525509664520934:
	.ascii	"How to play"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_12_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_12_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_12_llvm_2512525509664520934, 10
g_anon_f3779c986cd3ec480abeeb991630eaa0_12_llvm_2512525509664520934:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_11_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_11_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_11_llvm_2512525509664520934, 20
g_anon_f3779c986cd3ec480abeeb991630eaa0_11_llvm_2512525509664520934:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_10_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_10_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_10_llvm_2512525509664520934, 5
g_anon_f3779c986cd3ec480abeeb991630eaa0_10_llvm_2512525509664520934:
	.ascii	"Begin"
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_9_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_9_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_9_llvm_2512525509664520934, 37
g_anon_f3779c986cd3ec480abeeb991630eaa0_9_llvm_2512525509664520934:
	.ascii	"and the keeper says it is not broken."
	.section	.rodata.g_anon_f3779c986cd3ec480abeeb991630eaa0_8_llvm_2512525509664520934,"a"
	.type	g_anon_f3779c986cd3ec480abeeb991630eaa0_8_llvm_2512525509664520934, @object
	.size	g_anon_f3779c986cd3ec480abeeb991630eaa0_8_llvm_2512525509664520934, 29
g_anon_f3779c986cd3ec480abeeb991630eaa0_8_llvm_2512525509664520934:
	.ascii	"The lighthouse has gone dark,"
	.section	.rodata.g__RNvNtCsh7R2XM2uRrI_8ami_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCsh7R2XM2uRrI_8ami_game5check5RIGHT, @object
	.size	g__RNvNtCsh7R2XM2uRrI_8ami_game5check5RIGHT, 784
g__RNvNtCsh7R2XM2uRrI_8ami_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCsh7R2XM2uRrI_8ami_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCsh7R2XM2uRrI_8ami_game5check5ASKED, @object
	.size	g__RNvNtCsh7R2XM2uRrI_8ami_game5check5ASKED, 56
g__RNvNtCsh7R2XM2uRrI_8ami_game5check5ASKED:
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
	.section	.bss.g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934,"aw",@nobits
	.align	2
	.type	g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934, @object
	.size	g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934, 256
g__RNvNtCsh7R2XM2uRrI_8ami_game4told4TOLD_llvm_2512525509664520934:
	.zero	256
	.section	.data.g__RNvNtCsh7R2XM2uRrI_8ami_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCsh7R2XM2uRrI_8ami_game4play4GAME, @object
	.size	g__RNvNtCsh7R2XM2uRrI_8ami_game4play4GAME, 2344
g__RNvNtCsh7R2XM2uRrI_8ami_game4play4GAME:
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
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51,"a"
	.align	2
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51, 32
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_51:
	.long	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_49
	.zero	3
	.ascii	"!"
	.long	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_50,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_50, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_50, 23
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_49,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_49, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_49, 33
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_48,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_48, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_48, 22
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_47,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_47, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_47, 30
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_39,"a"
	.align	2
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_39, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_39, 16
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_39:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_37,"a"
	.align	2
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_37, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_37, 16
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_37:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_36,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_36, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_36, 7
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_36:
	.ascii	"The End"
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_35,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_35, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_35, 22
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_34,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_34, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_34, 12
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_33,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_33, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_33, 14
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_32,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_32, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_32, 4
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_32:
	.ascii	" of "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_31,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_31, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_31, 17
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_30,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_30, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_30, 12
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_29,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_29, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_29, 25
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_28,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_28, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_28, 38
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_27,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_27, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_27, 14
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_26,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_26, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_26, 9
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_26:
	.ascii	" free of "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25, 13
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_24,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_24, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_24, 5
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_22,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_22, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_22, 19
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_21,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_21, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_21, 18
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_20,"a"
	.align	2
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_20, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_20, 16
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_20:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_19,"a"
	.align	2
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_19, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_19, 16
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_19:
	.long	g_anon_2ea8d91eff7c40cbdbad1dfc8c11ad23_1_llvm_11417538742850523023
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_18,"a"
	.align	2
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_18, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_18, 54
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_18:
	.string	"\004"
	.zero	52
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_17,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_17, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_17, 35
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_16,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_16, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_16, 46
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_15,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_15, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_15, 16
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_14,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_14, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_14, 12
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_11,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_11, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_11, 18
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_10,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_10, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_10, 11
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_9,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_9, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_9, 6
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_8,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_8, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_8, 7
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_6,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_6, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_6, 23
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_5,"a"
	.type	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_5, @object
	.size	g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_5, 12
g_anon_8e371a58fadcad45ea9ec01d0bc7b10c_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCsh7R2XM2uRrI_8ami_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCsh7R2XM2uRrI_8ami_game4play4ROWS, @object
	.size	g__RNvNtCsh7R2XM2uRrI_8ami_game4play4ROWS, 2252
g__RNvNtCsh7R2XM2uRrI_8ami_game4play4ROWS:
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
