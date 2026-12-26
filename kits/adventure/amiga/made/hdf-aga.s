| Made by make.py from sources with this stamp: 76493d6e54abb0663976627939c070eb42793af4ca10c09646ae20436a6a55fb
	.text
	.section	.text.unlikely.f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt,"ax",@progbits
	.align	2
	.type	f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt, @function
f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt:
	subq.l #4,%sp
.L2:
	move.l 8(%sp),%a0
	move.l 8(%a0),(%sp)
.L3:
	moveq #12,%d0
.L4:
	subq.l #1,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.l (%sp),%d1
	jne .L7
	move.w #15,%a0
	jra .L5
.L7:
	move.w #3840,%a0
.L5:
	move.l #60000,%d1
.L6:
	move.w %a0,14676352
	subq.l #1,%d1
	jne .L6
	tst.l %d0
	jne .L4
	jra .L3
	.size	f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt, .-f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.section	.text.f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press, @function
f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a0
.L12:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,%a1
	move.b (%a1),%d0
	move.b g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,%d1
	cmp.b %d0,%d1
	jeq .L20
	moveq #15,%d1
	and.l %d0,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,%a2
	move.b (%a2),10(%sp)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES(%d1.l*4),%a2
	move.l (%a2),%d1
	addq.b #1,%d0
	and.b #15,%d0
	move.b %d0,(%a1)
	bfextu %d1{#0:#16},%d0
	move.l %d0,%a1
	cmp.b #1,10(%sp)
	jeq .L16
	cmp.b #2,10(%sp)
	jeq .L17
	move.b %d1,15(%sp)
	move.b #2,13(%sp)
.L15:
	clr.w %d0
	move.b 13(%sp),%d2
	bfins %d2,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
.L14:
.L11:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L16:
	clr.b 13(%sp)
	clr.w %d0
	move.b 13(%sp),%d2
	bfins %d2,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
	jra .L11
.L20:
	st (%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L17:
	move.b #1,13(%sp)
	clr.w %d0
	move.b 13(%sp),%d2
	bfins %d2,%d0{#16:#8}
	move.b 15(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
	jra .L11
	.size	f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press, .-f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause:
	move.l 4(%sp),%a0
.L22:
	move.b 143(%a0),%d0
	cmp.b #7,%d0
	jhi .L23
	clr.l %d1
	move.b %d0,%d1
	lsl.l #2,%d1
	move.l 8(%sp),%a1
	tst.l 2(%a1,%d1.l)
	jne .L27
.L23:
	cmp.w #2,6(%a0)
	jeq .L24
	tst.l 52(%a0)
	jeq .L24
	cmp.b #-2,34(%a0)
	jeq .L28
.L24:
	move.b #1,402(%a0)
	rts
.L27:
	move.b %d0,34(%a1)
	jra .L23
.L28:
	move.l 8(%sp),%a1
	move.w (%a1),34(%a0)
	move.b #1,402(%a0)
	rts
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far:
	move.l %d2,-(%sp)
.L30:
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
.L31:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L31
	tst.l %d0
	jeq .L29
	move.l %d0,%d2
	clr.l %d0
.L34:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d0
	cmp.l %d1,%a0
	jhi .L33
	add.l %d2,%d0
	sub.l %a0,%d1
.L33:
	lsr.l #2,%d2
	jne .L34
.L32:
.L29:
	move.l (%sp)+,%d2
	rts
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	.section	.text.f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,"ax",@progbits
	.align	2
	.type	f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near, @function
f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near:
	lea (-20,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 38(%sp),16(%sp)
	move.w 46(%sp),12(%sp)
	move.w 54(%sp),8(%sp)
.L43:
	move.w 50(%sp),%a1
	move.w 42(%sp),%d1
	ext.l %d1
	move.w 34(%sp),%a0
	move.l %a1,%d0
	cmp.l %a1,%d1
	jge .L45
	move.l %d1,%d0
.L45:
	subq.l #3,%d0
	cmp.l %d0,%a0
	jlt .L56
	move.l %a1,%d0
	cmp.l %a1,%d1
	jgt .L59
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L56
.L65:
	move.w 8(%sp),%a2
	move.l %a2,8(%sp)
	move.w 12(%sp),%a2
	move.l %a2,12(%sp)
	move.w 16(%sp),%a2
	move.l %a2,16(%sp)
	move.l 8(%sp),%d0
	cmp.l 12(%sp),%d0
	jgt .L60
.L47:
	subq.l #3,%d0
	cmp.l 16(%sp),%d0
	jgt .L56
	move.l 8(%sp),%d0
	cmp.l 12(%sp),%d0
	jlt .L61
	addq.l #3,%d0
	cmp.l 16(%sp),%d0
	jlt .L56
.L66:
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
	jmi .L62
	tst.l 24(%sp)
	jlt .L63
.L50:
	tst.l 20(%sp)
	jlt .L64
.L51:
	move.l 24(%sp),%d1
	cmp.l 20(%sp),%d1
	jcc .L52
	move.l 20(%sp),%d1
.L52:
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
.L56:
	clr.b %d0
.L44:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (20,%sp),%sp
	rts
.L59:
	move.l %d1,%d0
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L56
	jra .L65
.L60:
	move.l 12(%sp),%d0
	jra .L47
.L61:
	move.l 12(%sp),%d0
	addq.l #3,%d0
	cmp.l 16(%sp),%d0
	jlt .L56
	jra .L66
.L64:
	move.l 12(%sp),%a0
	sub.l 8(%sp),%a0
	move.l %a0,20(%sp)
	jra .L51
.L63:
	sub.l %a1,%d1
	move.l %d1,24(%sp)
	tst.l 20(%sp)
	jge .L51
	jra .L64
.L62:
	neg.l %d0
	tst.l 24(%sp)
	jge .L50
	jra .L63
	.size	f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near, .-f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near
	.section	.text.f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along, @function
f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along:
	movem.l #12336,-(%sp)
.L68:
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
	jmi .L69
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
	jlt .L86
	move.l %d0,%d1
	cmp.l %d0,%a0
	jcs .L87
.L70:
	cmp.l #65535,%d0
	jhi .L73
.L74:
	tst.l %d0
	jne .L76
.L75:
	movem.l (%sp)+,#3084
	rts
.L73:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L73
.L76:
	moveq #14,%d2
	lsl.l %d2,%d1
	move.l %d1,%d3
	divu.l %d0,%d3
	move.l %d3,%d0
	movem.l (%sp)+,#3084
	rts
.L87:
	move.l %a0,%d1
	jra .L70
.L86:
	clr.l %d1
	jra .L70
.L69:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_35
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along, .-f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along
	.section	.text.f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait, @function
f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait:
.L89:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L88
	move.w #-31744,14676118
.L91:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L91
	move.w #1024,14676118
.L90:
.L88:
	rts
	.size	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait, .-f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw, @function
f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw:
	lea (-44,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 90(%sp),%d5
	move.w 94(%sp),%d6
.L99:
	move.l 84(%sp),%a3
	move.l 12(%a3),%d3
	move.w %d5,%d0
	asr.w #4,%d0
	and.w #15,%d5
	move.w %d0,%d4
	add.w %d3,%d4
	cmp.w #-1,%d0
	jlt .L134
	clr.w 48(%sp)
	move.w #-1,%a1
.L100:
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
	jge .L101
	move.w %d1,%a0
.L101:
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	move.w %a2,%d1
	cmp.w %a0,%d1
	jge .L98
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,40(%sp)
	jmi .L135
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jlt .L136
.L104:
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L98
.L138:
	moveq #12,%d1
	lsl.w %d1,%d5
	cmp.w %a0,%d4
	jge .L109
	move.l #-65536,68(%sp)
.L106:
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
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jeq .L98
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
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jne .L137
.L98:
	movem.l (%sp)+,#3324
	lea (44,%sp),%sp
	rts
.L136:
	move.w %d1,44(%sp)
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L98
	jra .L138
.L135:
	clr.w 40(%sp)
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jge .L104
	jra .L136
.L134:
	move.w %d0,%d7
	not.w %d7
	move.w %d7,48(%sp)
	move.w %d0,%a1
	jra .L100
.L109:
	moveq #-1,%d1
	move.l %d1,68(%sp)
	jra .L106
.L137:
	add.l %d2,%a2
	add.l 60(%sp),%d0
	move.l %d0,36(%sp)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jeq .L98
	add.l %d2,%a2
	move.l 60(%sp),%d7
	add.l 36(%sp),%d7
	move.l %d7,36(%sp)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jeq .L98
	add.l %d2,%a2
	move.l 60(%sp),%d1
	add.l %d7,%d1
	move.l %d1,36(%sp)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jeq .L98
	add.l %d2,%a2
	move.l %a2,44(%sp)
	move.l 36(%sp),%a2
	add.l 60(%sp),%a2
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jeq .L98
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
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jeq .L98
	moveq #6,%d4
	move.l 32(%sp),%d6
.L107:
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jeq .L98
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jne .L107
	jra .L98
	.size	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw, .-f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip, @function
f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip:
	lea (-28,%sp),%sp
	movem.l #16160,-(%sp)
	move.l 60(%sp),%a0
	move.w 82(%sp),%d2
	move.w 86(%sp),%d6
	move.b 91(%sp),%d4
.L140:
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,%a2
	and.w #15,%d2
	move.w %d0,%d5
	add.w 74(%sp),%d5
	moveq #-1,%d1
	cmp.w %d0,%d1
	jgt .L158
	clr.w 38(%sp)
	move.w #-1,%a1
.L141:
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
	jge .L142
	move.w %d0,%d1
.L142:
	move.w %a2,%d0
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	cmp.w %a2,%d1
	jle .L139
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,28(%sp)
	jmi .L159
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jlt .L160
.L145:
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L139
.L161:
	cmp.w %d1,%d5
	jge .L151
	move.l #-65536,48(%sp)
.L147:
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
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	clr.w 14676034
	move.l 48(%sp),14676036
	move.l 68(%sp),%d0
	sub.l %d5,%d0
	move.w %d0,14676068
	move.w 42(%sp),14676064
	move.w 42(%sp),14676070
	tst.l 32(%sp)
	jeq .L139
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
.L148:
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L152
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
	jne .L148
.L139:
	movem.l (%sp)+,#1276
	lea (28,%sp),%sp
	rts
.L160:
	move.w %d7,36(%sp)
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L139
	jra .L161
.L159:
	clr.w 28(%sp)
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jge .L145
	jra .L160
.L158:
	not.w %d0
	move.w %d0,38(%sp)
	move.w %a2,%a1
	jra .L141
.L151:
	moveq #-1,%d5
	move.l %d5,48(%sp)
	jra .L147
.L152:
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
	jne .L148
	jra .L139
	.size	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip, .-f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place:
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
	clr.l %d2
.L165:
	move.l (%a2),%a0
	cmp.l 4(%a0),%d0
	jls .L166
	cmp.l 8(%a0),%d2
	jcc .L166
	clr.l (%a0)
.L166:
	cmp.l 44(%a0),%d0
	jls .L167
	cmp.l 48(%a0),%d2
	jcc .L167
	clr.l 40(%a0)
.L167:
	cmp.l 84(%a0),%d0
	jls .L168
	cmp.l 88(%a0),%d2
	jcc .L168
	clr.l 80(%a0)
.L168:
	cmp.l 124(%a0),%d0
	jls .L169
	cmp.l 128(%a0),%d2
	jcc .L169
	clr.l 120(%a0)
.L169:
	cmp.l 164(%a0),%d0
	jls .L170
	cmp.l 168(%a0),%d2
	jcc .L170
	clr.l 160(%a0)
.L170:
	cmp.l 204(%a0),%d0
	jls .L171
	cmp.l 208(%a0),%d2
	jcc .L171
	clr.l 200(%a0)
.L171:
	cmp.l 244(%a0),%d0
	jls .L172
	cmp.l 248(%a0),%d2
	jcc .L172
	clr.l 240(%a0)
.L172:
	cmp.l 284(%a0),%d0
	jls .L173
	cmp.l 288(%a0),%d2
	jcc .L173
	clr.l 280(%a0)
.L173:
	cmp.l 324(%a0),%d0
	jls .L174
	cmp.l 328(%a0),%d2
	jcc .L174
	clr.l 320(%a0)
.L174:
	cmp.l 364(%a0),%d0
	jls .L175
	cmp.l 368(%a0),%d2
	jcc .L175
	clr.l 360(%a0)
.L175:
	cmp.l 404(%a0),%d0
	jls .L176
	cmp.l 408(%a0),%d2
	jcc .L176
	clr.l 400(%a0)
.L176:
	cmp.l 444(%a0),%d0
	jls .L177
	cmp.l 448(%a0),%d2
	jcc .L177
	clr.l 440(%a0)
.L177:
	cmp.l 484(%a0),%d0
	jls .L178
	cmp.l 488(%a0),%d2
	jcc .L178
	clr.l 480(%a0)
.L178:
	cmp.l 524(%a0),%d0
	jls .L179
	cmp.l 528(%a0),%d2
	jcc .L179
	clr.l 520(%a0)
.L179:
	cmp.l 564(%a0),%d0
	jls .L180
	cmp.l 568(%a0),%d2
	jcc .L180
	clr.l 560(%a0)
.L180:
	cmp.l 604(%a0),%d0
	jls .L181
	cmp.l 608(%a0),%d2
	jcc .L181
	clr.l 600(%a0)
.L181:
	cmp.l 644(%a0),%d0
	jls .L182
	cmp.l 648(%a0),%d2
	jcc .L182
	clr.l 640(%a0)
.L182:
	cmp.l 684(%a0),%d0
	jls .L183
	cmp.l 688(%a0),%d2
	jcc .L183
	clr.l 680(%a0)
.L183:
	cmp.l 724(%a0),%d0
	jls .L184
	cmp.l 728(%a0),%d2
	jcc .L184
	clr.l 720(%a0)
.L184:
	cmp.l 764(%a0),%d0
	jls .L185
	cmp.l 768(%a0),%d2
	jcc .L185
	clr.l 760(%a0)
.L185:
	cmp.l 804(%a0),%d0
	jls .L186
	cmp.l 808(%a0),%d2
	jcc .L186
	clr.l 800(%a0)
.L186:
	cmp.l 844(%a0),%d0
	jls .L187
	cmp.l 848(%a0),%d2
	jcc .L187
	clr.l 840(%a0)
.L187:
	cmp.l 884(%a0),%d0
	jls .L188
	cmp.l 888(%a0),%d2
	jcc .L188
	clr.l 880(%a0)
.L188:
	cmp.l 924(%a0),%d0
	jls .L189
	cmp.l 928(%a0),%d2
	jcc .L189
	clr.l 920(%a0)
.L189:
	cmp.l 964(%a0),%d0
	jls .L190
	cmp.l 968(%a0),%d2
	jcc .L190
	clr.l 960(%a0)
.L190:
	cmp.l 1004(%a0),%d0
	jls .L191
	cmp.l 1008(%a0),%d2
	jcc .L191
	clr.l 1000(%a0)
.L191:
	cmp.l 1044(%a0),%d0
	jls .L192
	cmp.l 1048(%a0),%d2
	jcc .L192
	clr.l 1040(%a0)
.L192:
	cmp.l 1084(%a0),%d0
	jls .L193
	cmp.l 1088(%a0),%d2
	jcc .L193
	clr.l 1080(%a0)
.L193:
	cmp.l 1124(%a0),%d0
	jls .L194
	cmp.l 1128(%a0),%d2
	jcc .L194
	clr.l 1120(%a0)
.L194:
	cmp.l 1164(%a0),%d0
	jls .L195
	cmp.l 1168(%a0),%d2
	jcc .L195
	clr.l 1160(%a0)
.L195:
	cmp.l 1204(%a0),%d0
	jls .L196
	cmp.l 1208(%a0),%d2
	jcc .L196
	clr.l 1200(%a0)
.L196:
	cmp.l 1244(%a0),%d0
	jls .L197
	cmp.l 1248(%a0),%d2
	jcc .L197
	clr.l 1240(%a0)
.L197:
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
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	.size	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L202:
	pea g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow, @function
f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d3
.L204:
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
	move.w %d2,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d3
	jne .L205
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+38
.L205:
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
	.size	f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow, .-f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
.L209:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L210
	cmp.l %d2,%d1
	jcc .L212
	move.b (%a1,%d1.l),%d0
.L214:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L215:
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
.L210:
	cmp.l %d2,%d1
	jcs .L213
.L212:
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
.L213:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L215
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L219:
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
	jne .L220
.L221:
	cmp.l %a5,%d0
	jcc .L237
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L228
.L226:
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
.L238:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L226
.L227:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L220:
	cmp.l %a5,%d0
	jcc .L238
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L227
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
.L237:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L226
.L228:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L221
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L240:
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
	jne .L241
.L242:
	cmp.l %d1,%a0
	jcc .L257
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L242
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L258:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L250
	clr.b %d2
.L241:
	cmp.l %d1,%a0
	jcc .L258
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L241
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L257:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L250
	clr.b %d2
	jra .L242
.L250:
	clr.b %d2
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.l 16(%sp),%a1
.L260:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L261
	cmp.l %d0,%d1
	jcc .L263
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L265:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L266:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L259
	clr.b (%a1)
	clr.b 14(%a0)
.L267:
.L259:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L261:
	cmp.l %d0,%d1
	jcs .L264
.L263:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L266
.L264:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L266
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L271:
	pea g_anon_6517427479b741de6665fbf493863beb_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCse0kCNUpoLaZ_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCse0kCNUpoLaZ_17amiga_bare_screen14vertical_blank, @function
f__RNvCse0kCNUpoLaZ_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L273:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L276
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
.L274:
	move.l g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L272
	move.l %d0,14676096
	clr.w 14676104
	clr.l g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0
.L275:
.L272:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L276:
	clr.w %d0
	clr.w %d2
	jra .L274
	.size	f__RNvCse0kCNUpoLaZ_17amiga_bare_screen14vertical_blank, .-f__RNvCse0kCNUpoLaZ_17amiga_bare_screen14vertical_blank
	.section	.text.f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem, @function
f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem:
	lea (-12,%sp),%sp
	movem.l #16172,-(%sp)
	move.l 52(%sp),%a2
	move.l 56(%sp),%d0
	move.l 60(%sp),%d1
	move.l 64(%sp),%a0
	move.l 68(%sp),%a1
.L283:
	move.l %d0,%d3
	clr.l %d2
	move.l %d3,%a5
	move.l %a1,%d6
	move.l %a0,%d5
	clr.l %d4
	tst.l %a1
	jeq .L284
	move.l %d4,%d7
	or.l %d5,%d7
	jne .L284
	move.l %d2,%d4
	or.l %d3,%d4
	jne .L326
	move.l %d1,%d7
	divul.l %d6,%d6:%d7
	sub.l %a4,%a4
	move.l %d6,%d1
	clr.l %d0
.L287:
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L284:
	move.l %d2,%d6
	or.l %d3,%d6
	jeq .L306
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L306
	bfffo %d5{#0:#0},%d2
	move.l %a5,%d4
	bfffo %d4{#0:#0},%d3
	sub.l %d3,%d2
	moveq #63,%d3
	and.l %d2,%d3
	moveq #-32,%d6
	add.l %d3,%d6
	jmi .L289
	move.l %a1,%d4
	lsl.l %d6,%d4
	clr.l %d5
	and.l #31,%d2
	moveq #1,%d6
	lsl.l %d2,%d6
	clr.l %d7
.L291:
	move.l %d0,%d2
	move.l %d1,%d3
	sub.l %d5,%d3
	subx.l %d4,%d2
	jmi .L294
	or.l %d6,%d7
	move.l %a0,%d0
	move.l %a1,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L327
	move.l %d2,%d0
	move.l %d3,%d1
.L294:
	lsr.l #1,%d4
	roxr.l #1,%d5
	lsr.l #1,%d6
	jra .L291
.L326:
	cmp.l %d3,%a1
	jls .L328
	bfffo %d3{#0:#0},%d2
	bfffo %d6{#0:#0},%d3
	cmp.l %d3,%d2
	jeq .L329
	moveq #32,%d4
	add.l %d4,%d3
	sub.l %d2,%d3
	moveq #31,%d2
	and.l %d3,%d2
	moveq #1,%d7
	lsl.l %d2,%d7
	moveq #-32,%d2
	add.l %d3,%d2
	jmi .L300
	move.l %a1,%d5
	lsl.l %d2,%d5
	move.l %d5,%a4
	sub.l %a5,%a5
	clr.l 36(%sp)
.L302:
	move.l %d0,%d4
	move.l %d1,%d5
	move.l %a4,%d2
	sub.l %a5,%d5
	subx.l %d2,%d4
	move.l %d4,%d2
	move.l %d5,%d3
	tst.l %d2
	jlt .L305
	or.l %d7,36(%sp)
	clr.l %d4
	moveq #-1,%d5
	sub.l %d3,%d5
	subx.l %d2,%d4
	jcc .L330
	move.l %d2,%d0
	move.l %d3,%d1
.L305:
	move.l %a4,%d2
	move.l %a5,%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,%a4
	move.l %d3,%a5
	lsr.l #1,%d7
	jra .L302
.L306:
	sub.l %a4,%a4
	clr.l %d7
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L328:
	cmp.l %d3,%a1
	jeq .L331
	move.l %d3,%d7
	divul.l %d6,%d2:%d7
	move.l %d7,%a4
	clr.l %d7
	cmp.l #65535,%a1
	jls .L298
	move.l %d2,%d0
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L287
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
.L303:
	move.l %d0,%d2
	move.l %d1,%d3
	move.l 40(%sp),%d4
	sub.l 44(%sp),%d3
	subx.l %d4,%d2
	move.l %d2,%a0
	move.l %d3,%a1
	tst.l %d2
	jlt .L304
	move.l %a5,%d5
	or.l %d5,%d7
	clr.l %d4
	moveq #-1,%d5
	sub.l %d5,%d3
	subx.l %d4,%d2
	jls .L332
	move.l %a0,%d0
	move.l %a1,%d1
.L304:
	move.l 40(%sp),%d2
	move.l 44(%sp),%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,40(%sp)
	move.l %d3,44(%sp)
	move.l %a5,%d3
	lsr.l #1,%d3
	move.l %d3,%a5
	jra .L303
.L289:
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
	jra .L291
.L329:
	move.l #-2147483648,%d7
	moveq #31,%d3
.L300:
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
	jra .L302
.L327:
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
.L330:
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
.L298:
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
.L331:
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
.L332:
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
	.size	f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem, .-f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	.section	.text.f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready7smaller,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready7smaller, @function
f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready7smaller:
	lea (-16,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 80(%sp),%d4
	move.l 84(%sp),%a3
.L334:
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a6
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
	jeq .L335
	tst.l %d4
	jne .L381
.L336:
	move.w 78(%sp),%d0
	lsl.w #4,%d0
	move.w %d0,%a2
	clr.w %d1
	cmp.w %d0,%d1
	jge .L333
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
.L347:
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
.L350:
	move.w %d2,%d4
	addq.w #1,%d2
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	bftst %d2{#28:#4}
	jeq .L361
	cmp.w %a0,%d1
	jne .L350
.L361:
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
	jne .L352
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
	jlt .L382
.L333:
	movem.l (%sp)+,#31996
	lea (16,%sp),%sp
	rts
.L382:
	add.w %a5,%d4
	muls.w %d5,%d4
	move.w %d2,%d7
.L354:
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jhi .L355
.L383:
	addq.w #1,%d7
	cmp.w %a2,%d7
	jge .L333
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jls .L383
.L355:
	cmp.w %a2,%d7
	jge .L333
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
	jra .L350
.L352:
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
	jge .L333
	jra .L382
.L335:
	tst.l %d4
	jeq .L336
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea memcpy,%a5
.L344:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L345:
	tst.l %d2
	jeq .L359
.L385:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L384
	cmp.l %a1,%d1
	jeq .L360
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L385
.L359:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L348:
	move.l %d7,-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (12,%sp),%sp
	cmp.l %d2,%d4
	jls .L356
	move.l %d4,%a1
.L356:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jhi .L344
.L360:
	move.l %a4,%d4
	jra .L336
.L381:
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea mirror,%a5
.L339:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L340:
	tst.l %d2
	jeq .L357
.L387:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L386
	cmp.l %a1,%d1
	jeq .L360
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L387
.L357:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L341:
	move.l 72(%sp),-(%sp)
	move.l 60(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (16,%sp),%sp
	cmp.l %d2,%d4
	jls .L343
	move.l %d4,%a1
.L343:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jls .L360
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	jra .L340
.L386:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L341
.L384:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L348
	.size	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready7smaller, .-f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready7smaller
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L389:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L390:
	tst.l (%a0)
	jeq .L397
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L390
	tst.b 2342(%a1)
	jne .L391
	move.b #2,2342(%a1)
.L391:
	clr.l %d0
.L393:
	addq.l #4,%sp
	rts
.L397:
	move.l %d0,(%a0)
	move.b 2(%sp),12(%a0)
	move.b 3(%sp),10(%a0)
	move.b #1,11(%a0)
	clr.l 4(%a0)
	clr.w 8(%a0)
	move.l 20(%sp),-96(%a0)
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn
	.section	.text.f__RNvXsj_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq,"ax",@progbits
	.align	2
	.type	f__RNvXsj_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, @function
f__RNvXsj_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%a0
.L399:
	move.w 20(%a0),%d0
	cmp.w 20(%a1),%d0
	jeq .L412
.L408:
	clr.b %d0
.L400:
.L398:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L412:
	move.w 22(%a0),%d1
	cmp.w 22(%a1),%d1
	jne .L408
	move.l 8(%a1),%d2
	cmp.l 8(%a0),%d2
	jne .L408
	move.l 12(%a1),%d1
	cmp.l 12(%a0),%d1
	sne %d0
	neg.b %d0
	tst.b %d0
	jne .L408
	move.w 16(%a0),%d2
	cmp.w 16(%a1),%d2
	jne .L398
	move.w 18(%a0),%d1
	cmp.w 18(%a1),%d1
	jne .L398
	move.b 24(%a1),%d1
	move.b 24(%a0),6(%sp)
	cmp.b #1,%d1
	jls .L413
	cmp.b #1,6(%sp)
	jls .L398
	cmp.b 6(%sp),%d1
	jne .L398
	cmp.b #4,%d1
	jeq .L402
.L403:
	move.b 32(%a1),%d1
	cmp.b 32(%a0),%d1
	jne .L398
	move.w 26(%a0),%d2
	cmp.w 26(%a1),%d2
	jne .L398
	move.w 28(%a0),%d1
	cmp.w 28(%a1),%d1
	jne .L398
	move.w 30(%a0),%d2
	cmp.w 30(%a1),%d2
	jne .L398
	move.w (%a0),%d1
	cmp.w (%a1),%d1
	jne .L398
	move.w 2(%a0),%d2
	cmp.w 2(%a1),%d2
	jne .L398
	move.w 4(%a0),%d1
	cmp.w 4(%a1),%d1
	jne .L398
	move.w 6(%a0),%d2
	cmp.w 6(%a1),%d2
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L413:
	cmp.b #1,6(%sp)
	jhi .L398
.L402:
	move.b 25(%a1),%d2
	cmp.b 25(%a0),%d2
	seq %d2
	neg.b %d2
	cmp.b 6(%sp),%d1
	seq %d1
	neg.b %d1
	and.b %d2,%d1
	jne .L403
	clr.b %d0
	jra .L398
	.size	f__RNvXsj_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, .-f__RNvXsj_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_14
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, .-f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0, @function
f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0:
	move.l 4(%sp),-(%sp)
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0, .-f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0
	.section	.text.f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed, @function
f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed:
	subq.l #8,%sp
	movem.l #16190,-(%sp)
	move.l %a0,48(%sp)
	move.l 56(%sp),%a2
	move.l 60(%sp),%a3
	move.l 64(%sp),%d6
	move.l 68(%sp),%a6
	move.l 72(%sp),%a5
	move.b 79(%sp),47(%sp)
.L417:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L459
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	clr.l %d0
.L422:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L423
	move.l %a4,%d4
.L423:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L434
	cmp.l %d7,%a5
	jcs .L434
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L425
	cmp.l %d6,%d2
	jhi .L425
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
	jeq .L429
	cmp.l %d6,%d2
	jeq .L460
	cmp.l %d5,%a4
	jcs .L445
.L433:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L434
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L461
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L434
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L434
.L438:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L440:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L440
	move.l %d7,%d1
	add.l %d3,%d1
.L439:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L441:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L447
	tst.b 47(%sp)
	jeq .L445
.L447:
	cmp.l %d6,%d2
	jcc .L434
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L427
	and.l #255,%d5
	jra .L422
.L461:
	cmp.l %d6,%d2
	jcc .L434
	moveq #15,%d3
.L436:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	clr.l %d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L437
	cmp.l %d6,%d2
	jcs .L436
.L434:
	clr.w %d0
.L419:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L429:
	cmp.l %d5,%a4
	jcs .L445
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L445
.L432:
	cmp.l %d6,%d2
	jcs .L433
	clr.w %d0
	jra .L419
.L427:
	cmp.l %d6,%d0
	jeq .L434
	moveq #15,%d5
.L428:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	clr.l %d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L422
	cmp.l %d6,%d0
	jne .L428
	clr.w %d0
	jra .L419
.L437:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L434
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L434
	move.l %d7,%d1
	tst.l %d3
	jne .L438
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L441
.L459:
	clr.l %d2
	jra .L441
.L445:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L460:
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
.L425:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L463:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, .-f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
	move.l 12(%sp),%a1
.L465:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L466
	tst.b %d1
	jeq .L467
	and.l #255,%d1
	lsl.l #2,%d1
	lea (%a1,%d1.l),%a0
	clr.l %d0
.L469:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L470
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L469
.L467:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L470:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L466:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
	move.b 31(%sp),%d2
.L478:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L479
	cmp.b 514(%a0),%d2
	jeq .L477
.L479:
	move.l %d0,510(%a0)
	move.b %d1,514(%a0)
	move.l 538(%a0),%a1
	move.l 40(%a1),%d1
	and.l #65535,%d0
	move.l %d0,%d3
	lsl.l #4,%d3
	add.l %d3,%d0
	lsl.l #2,%d0
	move.l %d0,%a0
	addq.l #4,%a0
	add.l 44(%a1),%a0
	cmp.l %d1,%a0
	jhi .L481
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L481
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L485
.L483:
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
	jne .L483
.L477:
	movem.l (%sp)+,#3084
	rts
.L485:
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
	jeq .L477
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
	jne .L485
	jra .L477
.L481:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	movem.l #12320,-(%sp)
.L490:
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
	jhi .L491
	tst.b %d2
	jeq .L489
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d0
	lsl.l #2,%d0
	lea (%a2,%d0.l),%a0
.L494:
	subq.l #1,%d1
	cmp.b #1,-1(%a0)
	jeq .L509
	subq.l #4,%a0
	cmp.l %a2,%a0
	jne .L494
.L493:
.L489:
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L509:
	cmp.b %d2,%d1
	jcc .L489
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
	jne .L510
	tst.l %a1
	jeq .L489
.L510:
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
	jne .L489
	move.l 16(%sp),%d3
	bfextu %d3{#16:#8},%d0
	cmp.l %d1,%d0
	jcs .L489
	move.l 32(%sp),%a0
	clr.w 2252(%a0)
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L491:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds:
	movem.l #15904,-(%sp)
	move.b 35(%sp),%d5
.L512:
	move.l 28(%sp),%a0
	move.b 2248(%a0),%d0
	clr.l %d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L513
	cmp.b #7,%d0
	jhi .L535
	tst.b %d0
	jne .L536
	movem.l (%sp)+,#1148
	rts
.L535:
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
.L518:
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
	jne .L519
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L518
.L519:
	cmp.l %a1,%d4
	jeq .L526
	sub.l %a1,%d4
	move.l 28(%sp),%a2
	lea 1744(%a2,%a1.l),%a0
	move.l #-1744,%d1
	sub.l %a2,%d1
	sub.l %a1,%d1
.L520:
	cmp.b (%a0),%d5
	jeq .L527
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jne .L520
.L526:
	clr.b %d0
	movem.l (%sp)+,#1148
	rts
.L536:
	move.l 28(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 28(%sp),%d1
.L521:
	cmp.b (%a0),%d5
	jeq .L527
.L537:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L526
	cmp.b (%a0),%d5
	jne .L537
.L527:
	moveq #1,%d0
.L516:
.L522:
	movem.l (%sp)+,#1148
	rts
.L513:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L539:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L540
	tst.b %d0
	jeq .L538
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
.L543:
	move.b 2(%a0),%d1
	and.b #6,%d1
	jne .L546
	cmp.b #1,3(%a0)
	jeq .L546
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L543
	clr.b %d0
.L538:
	rts
.L546:
	moveq #1,%d0
.L541:
	rts
.L540:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L552:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d0
.L553:
	tst.l (%a0)
	jeq .L554
	cmp.b #6,9(%a0)
	jeq .L555
.L554:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L553
.L560:
	clr.w %d0
.L556:
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L555:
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
	jhi .L557
	clr.l %d2
	move.b %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%a0
	tst.b %d1
	jeq .L560
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L560
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L557:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L565:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L577
	move.b 9(%a1),%d0
	jeq .L573
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L578
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L578:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	clr.l %d1
.L568:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L579
.L569:
	cmp.l %d1,%d0
	jeq .L573
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L568
.L573:
	clr.w %d0
	clr.l %d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L579:
	cmp.b (%a1),%d4
	jne .L569
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L569
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L577:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L581:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L583
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L583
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
.L583:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part, .-f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	.section	.text.unlikely.f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0, @function
f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0:
	move.l 4(%sp),-(%sp)
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0, .-f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L588:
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
	jcc .L598
	cmp.l %a2,%a0
	jne .L588
	pea g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L598:
	move.l 80(%a5),%d0
	move.l %a0,%a1
.L590:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L592
	move.b (%a1),(%a5,%d0.l)
	move.l 80(%a5),%d0
	addq.l #1,%d0
	move.l %d0,80(%a5)
.L592:
	addq.l #1,%a1
	cmp.l %a1,%d3
	jne .L590
	movem.l (%sp)+,#9228
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0,"ax",@progbits
	.align	2
	.type	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0, @function
f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0:
	movem.l #16184,-(%sp)
	move.l 44(%sp),%a4
	move.l 48(%sp),%d1
	move.l 56(%sp),%a3
	move.l 60(%sp),%d5
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L600
	move.b 1(%a4),%d3
	clr.l %d6
	move.b %d3,%d6
	move.b 55(%sp),%d0
	neg.b %d0
	and.b %d3,%d0
	and.l #255,%d0
	move.l %d0,%d2
	add.l %d2,%d2
	add.l %d0,%d2
	lsl.l #2,%d2
	move.l %d0,%a1
	lea 4(%a1,%d2.l),%a0
	cmp.l %d1,%a0
	jhi .L625
	sub.l %a0,%d1
	cmp.l %d6,%d1
	jcs .L604
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	lsl.l #2,%d0
	add.l %d6,%d0
	cmp.l %d1,%d0
	jhi .L604
	tst.l 68(%sp)
	jeq .L605
	add.l %a0,%a4
	move.l 68(%sp),%d4
	add.l 64(%sp),%d4
	move.l 64(%sp),%a2
	tst.b %d3
	jeq .L626
.L607:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L608
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %a0,%d5
	jcs .L605
	tst.b %d0
	jne .L627
.L610:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L607
.L605:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L627:
	move.l %a3,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 48(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d6,%d0
	pea (%a4,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L607
	jra .L605
.L608:
	clr.l %d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d5,%d0
	jhi .L605
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L607
	jra .L605
.L600:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L626:
	pea g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L604:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L625:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0, .-f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0
	.section	.text.f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15920,-(%sp)
	move.l 60(%sp),%a3
	move.w 66(%sp),%d3
	move.b 71(%sp),%d2
.L629:
	cmp.b #4,%d2
	seq %d0
	extb.l %d0
	neg.l %d0
	move.l %d0,%d4
	bset #31,%d4
	cmp.l 168(%a3),%d4
	jeq .L630
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L631:
	move.l (%a0),%d0
	move.l 14675972,%d5
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L631
	bfextu %d5{#15:#9},%d5
	move.l %d5,%a1
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%a1
	cmp.l 72(%sp),%a1
	jhi .L630
	move.l %d4,168(%a3)
	cmp.b #4,%d2
	jeq .L824
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d6
	move.l 28(%sp),%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jne .L825
.L637:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d4
	move.l %d4,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d4
	move.l 28(%sp),%d0
	muls.l %d4,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d4
	jne .L641
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d5
	move.l %d5,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d4
	move.l 28(%sp),%d0
	muls.l %d4,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d4
	jne .L826
.L642:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d4
	move.l %d4,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d4
	move.l 28(%sp),%d0
	muls.l %d4,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d4
	jne .L827
.L630:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jne .L828
.L659:
	cmp.l #-2147483648,172(%a3)
	jeq .L666
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L664:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L664
	bfextu %d4{#15:#9},%d4
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%d4
	cmp.l 72(%sp),%d4
	jls .L829
.L666:
	move.l 176(%a3),%d0
	btst #0,%d3
	jeq .L675
.L835:
	cmp.b #6,%d2
	seq %d4
	extb.l %d4
	neg.l %d4
	or.l #-2147483646,%d4
	cmp.l %d4,%d0
	jeq .L628
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L677:
	move.l (%a0),%d0
	move.l 14675972,%d3
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L677
	bfextu %d3{#15:#9},%d3
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%d3
	cmp.l 72(%sp),%d3
	jhi .L628
	move.l %d4,176(%a3)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d2
	jeq .L830
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d6
	move.l 24(%a3),%d5
	move.l %d6,%d0
	muls.l %d5,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L691
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a0
	clr.l %d2
	move.l %a3,%d4
	move.l %a2,%a3
	move.l %a0,%a2
.L689:
	move.l %d2,%d3
	addq.l #1,%d2
	jsr (%a3)
	bftst %d3{#29:#3}
	jne .L727
	move.w #1018,%d0
.L690:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d2
	jne .L689
	move.l %a3,%a2
	move.l %d4,%a3
.L691:
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_73ebbb635eb1883826e4b54df23a8e50_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a3),%d3
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.w %d3,%d1
	moveq #15,%d2
	lsr.w %d2,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	add.w #19,%d0
	cmp.w %d0,%d1
	jge .L686
	move.w %d1,%d0
.L686:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L687
	moveq #71,%d5
.L687:
	cmp.w #19,%d0
	jle .L628
	cmp.w #59,%d1
	jgt .L831
.L628:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L828:
	cmp.b #5,%d2
	seq %d5
	neg.b %d5
	move.l #-2147483646,%d6
	or.b %d5,%d6
.L660:
	cmp.l 172(%a3),%d6
	jeq .L666
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L670:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L670
	bfextu %d4{#15:#9},%d4
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%d4
	cmp.l 72(%sp),%d4
	jhi .L666
	move.l %d6,172(%a3)
	tst.b %d5
	jeq .L832
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),36(%sp)
	move.l 24(%a3),%d4
	move.l 36(%sp),%d0
	muls.l %d4,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d4
	jne .L699
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_73ebbb635eb1883826e4b54df23a8e50_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a3),%d4
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.w %d4,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d4,%d1
	asr.w #1,%d1
	add.w #19,%d0
	cmp.w %d0,%d1
	jlt .L833
.L700:
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jgt .L834
.L701:
	cmp.w #19,%d0
	jle .L666
	cmp.w #44,%d1
	jle .L666
	add.w #-19,%d0
	move.w %d0,46(%sp)
	move.l 12(%a3),52(%sp)
	move.l 24(%a3),48(%sp)
	move.l 48(%sp),%d6
	muls.l %d4,%d6
	add.l %d0,%d0
	move.l %d6,%d5
	sub.l %d0,%d5
	jsr (%a2)
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w 46(%sp),%d1
	lsl.w #1,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w %d5,14676064
	move.w %d5,14676070
	tst.l 48(%sp)
	jeq .L666
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	lsl.l #2,%d0
	sub.l %d6,%d0
	lsl.l #2,%d0
	move.l 52(%sp),%a0
	lea 38(%a0,%d0.l),%a0
	move.w 42(%sp),%d0
	lsl.w #6,%d0
	add.w #-2816,%d0
	or.w 46(%sp),%d0
	clr.l %d5
	move.l %a3,40(%sp)
	move.w %d3,52(%sp)
	move.w %d0,%d3
	move.b %d2,44(%sp)
	move.l 48(%sp),%d2
	move.l %a2,%a3
	move.l %a0,%a2
	move.l 36(%sp),%d6
.L716:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L734
	move.w #2826,%d0
.L717:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d6,14676048
	move.l %a2,14676052
	move.w %d3,14676056
	add.l %d4,%a2
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L716
	move.l 40(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	move.l 176(%a3),%d0
	btst #0,%d3
	jne .L835
.L675:
	cmp.l #-2147483648,%d0
	jeq .L628
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L678:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L678
	bfextu %d2{#15:#9},%d2
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	add.l %d0,%d2
	cmp.l 72(%sp),%d2
	jhi .L628
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d4
	move.l 24(%a3),%d3
	move.l %d4,%d0
	muls.l %d3,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d3
	jeq .L628
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	clr.l %d2
.L679:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L628
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L679
	jra .L628
.L829:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),36(%sp)
	move.l 24(%a3),%d5
	move.l 36(%sp),%d0
	muls.l %d5,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L666
	move.l %d0,%d4
	lsl.l #2,%d4
	add.l %d0,%d4
	lsl.l #2,%d4
	add.l %d0,%d4
	add.l %d4,%d4
	add.l 12(%a3),%d4
	moveq #36,%d0
	add.l %d0,%d4
	clr.l %d6
	move.l %a3,40(%sp)
	move.l %a2,%a3
	move.l %d4,%a2
	move.l 36(%sp),%d4
.L674:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d4,%a2
	cmp.l %d5,%d6
	jne .L674
	move.l 40(%sp),%a3
	jra .L666
.L825:
	move.b #1,36(%sp)
	moveq #36,%d1
	add.l 12(%a3),%d1
	move.l %d0,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	lsl.l #2,%d4
	add.l %d1,%d4
	clr.l %d5
	move.l %a3,40(%sp)
	move.w %d3,44(%sp)
	move.b 36(%sp),%d3
	move.w %d2,%a3
	move.l 28(%sp),%d2
.L634:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d3,%d0
	jne .L720
	move.w #778,%d0
.L635:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #1858,14676056
	add.l %d2,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L634
	move.w 44(%sp),%d3
	move.w %a3,%d2
	move.l 40(%sp),%a3
.L636:
	cmp.b #4,%d2
	jne .L637
.L719:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d6
	move.l 28(%sp),%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L654
	moveq #38,%d1
	add.l 12(%a3),%d1
	move.l %d0,%d4
	lsl.l #2,%d4
	add.l %d0,%d4
	lsl.l #2,%d4
	add.l %d1,%d4
	clr.l %d5
	move.w %d3,36(%sp)
	move.b %d2,%d3
	move.l %d6,%d2
	move.l 28(%sp),%d6
.L652:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L724
	move.w #778,%d0
.L653:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L652
	move.b %d3,%d2
	move.w 36(%sp),%d3
.L654:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d6
	move.l 28(%sp),%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L639
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 38(%a0,%d1.l),%a0
	clr.l %d4
	move.l %a3,36(%sp)
	move.l %a2,%a3
	move.l %a0,%a2
	move.l 28(%sp),%d5
.L657:
	jsr (%a3)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L725
	move.w #778,%d0
.L658:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d5,%a2
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L657
	move.l %a3,%a2
	move.l 36(%sp),%a3
.L639:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d4
	move.l %d4,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d6
	move.l 28(%sp),%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L655
	moveq #38,%d1
	add.l 12(%a3),%d1
	move.l %d0,%d4
	lsl.l #4,%d4
	sub.l %d0,%d4
	add.l %d4,%d4
	add.l %d1,%d4
	clr.l %d5
	move.l %a3,36(%sp)
	move.l %a2,%a3
	move.l %d6,%a2
	move.l 28(%sp),%d6
.L661:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L726
	move.w #778,%d0
.L662:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %a2,%d5
	jne .L661
	move.l 36(%sp),%a3
.L655:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L659
	move.l #-2147483646,%d6
	clr.b %d5
	jra .L660
.L826:
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 38(%a0,%d1.l),%a0
	clr.l %d5
	move.l %a3,36(%sp)
	move.w %d3,40(%sp)
	move.b %d2,%d3
	move.l %d4,%d2
	move.l %a2,%a3
	move.l %a0,%a2
	move.l 28(%sp),%d6
.L648:
	move.l %d5,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d5
	subq.l #2,%d4
	jeq .L836
	move.w #778,%d0
.L649:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
	jne .L648
	move.b %d3,%d2
	move.w 40(%sp),%d3
	move.l %a3,%a2
	move.l 36(%sp),%a3
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d4
	move.l %d4,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d4
	move.l 28(%sp),%d0
	muls.l %d4,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d4
	jeq .L630
	jra .L827
.L641:
	moveq #38,%d1
	add.l 12(%a3),%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	lsl.l #2,%d5
	add.l %d1,%d5
	clr.l %d6
	move.l %a3,36(%sp)
	move.w %d3,40(%sp)
	move.l %d4,%d3
	move.w %d2,%a3
	move.l 28(%sp),%d2
.L644:
	move.l %d6,%d4
	jsr (%a2)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L837
	move.w #778,%d0
.L645:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %d2,%d5
	cmp.l %d3,%d6
	jne .L644
	move.w 40(%sp),%d3
	move.w %a3,%d2
	move.l 36(%sp),%a3
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-64,%d5
	move.l %d5,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d4
	move.l 28(%sp),%d0
	muls.l %d4,%d0
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d4
	jeq .L642
	jra .L826
.L827:
	moveq #38,%d1
	add.l 12(%a3),%d1
	move.l %d0,%d5
	lsl.l #4,%d5
	sub.l %d0,%d5
	add.l %d5,%d5
	add.l %d1,%d5
	clr.l %d6
	move.l %a3,36(%sp)
	move.w %d3,40(%sp)
	move.b %d2,%d3
	move.l %d4,%d2
	move.l %a2,%a3
	move.l 28(%sp),%a2
.L650:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L838
	move.w #778,%d0
.L651:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %a2,%d5
	cmp.l %d2,%d6
	jne .L650
	move.l 36(%sp),%a3
	move.b %d3,%d2
	move.w 40(%sp),%d3
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L659
	jra .L828
.L720:
	move.w #1018,%d0
	jra .L635
.L838:
	move.w #1018,%d0
	jra .L651
.L837:
	move.w #1018,%d0
	jra .L645
.L836:
	move.w #1018,%d0
	jra .L649
.L724:
	move.w #1018,%d0
	jra .L653
.L725:
	move.w #1018,%d0
	jra .L658
.L726:
	move.w #1018,%d0
	jra .L662
.L727:
	move.w #778,%d0
	jra .L690
.L824:
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),28(%sp)
	move.l 24(%a3),%d6
	move.l 28(%sp),%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L719
	move.b #2,36(%sp)
	moveq #36,%d1
	add.l 12(%a3),%d1
	move.l %d0,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	lsl.l #2,%d4
	add.l %d1,%d4
	clr.l %d5
	move.l %a3,40(%sp)
	move.w %d3,44(%sp)
	move.b 36(%sp),%d3
	move.w %d2,%a3
	move.l 28(%sp),%d2
	jra .L634
.L832:
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d6
	move.l 24(%a3),36(%sp)
	move.l 36(%sp),%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l 36(%sp)
	jne .L703
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_73ebbb635eb1883826e4b54df23a8e50_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a3),%d5
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.w %d5,%d1
	moveq #15,%d4
	lsr.w %d4,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	add.w #19,%d0
	cmp.w %d0,%d1
	jlt .L839
.L704:
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jgt .L840
.L705:
	cmp.w #19,%d0
	jle .L666
	cmp.w #44,%d1
	jle .L666
	add.w #-19,%d0
	move.w %d0,42(%sp)
	move.l 12(%a3),52(%sp)
	move.l 24(%a3),44(%sp)
	move.l 44(%sp),%d6
	muls.l %d5,%d6
	add.l %d0,%d0
	move.l %d6,%d1
	sub.l %d0,%d1
	move.l %d1,48(%sp)
	jsr (%a2)
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w 42(%sp),%d1
	lsl.w #1,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w 50(%sp),14676064
	move.w 50(%sp),14676070
	tst.l 44(%sp)
	jeq .L666
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	lsl.l #2,%d0
	sub.l %d6,%d0
	lsl.l #2,%d0
	move.l 52(%sp),%a0
	lea 38(%a0,%d0.l),%a0
	move.w %d4,%d0
	lsl.w #6,%d0
	add.w #-2816,%d0
	or.w 42(%sp),%d0
	move.w %d0,40(%sp)
	move.l %a3,48(%sp)
	move.w %d3,52(%sp)
	move.l 44(%sp),%d3
	move.b %d2,44(%sp)
	move.l %d5,%d2
	move.l 36(%sp),%d5
	move.l %a2,%a3
	move.l %a0,%a2
	clr.l %d6
.L711:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L841
	move.w #2826,%d0
.L712:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d5,14676048
	move.l %a2,14676052
	move.w 40(%sp),14676056
	add.l %d2,%a2
	cmp.l %d3,%d6
	jne .L711
	move.l 48(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	jra .L666
.L830:
	jsr (%a2)
	clr.w 14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d6
	move.l 24(%a3),%d5
	move.l %d6,%d0
	muls.l %d5,%d0
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jne .L681
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_73ebbb635eb1883826e4b54df23a8e50_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a3),%d3
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.w %d3,%d1
	moveq #15,%d2
	lsr.w %d2,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	add.w #19,%d0
	cmp.w %d0,%d1
	jlt .L842
.L682:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L843
.L683:
	cmp.w #19,%d0
	jle .L628
.L846:
	cmp.w #59,%d1
	jle .L628
	move.w %d0,%d2
	add.w #-19,%d2
	move.l 12(%a3),28(%sp)
	move.l 24(%a3),%d6
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d0,32(%sp)
	move.l %d2,%d0
	add.l %d0,%d0
	move.l 32(%sp),%a3
	sub.l %d0,%a3
	jsr (%a2)
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	move.w %d2,%d1
	lsl.w #1,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w %a3,14676064
	move.w %a3,14676070
	tst.l %d6
	jeq .L628
	move.l 32(%sp),%d0
	lsl.l #4,%d0
	sub.l 32(%sp),%d0
	lsl.l #2,%d0
	sub.l 32(%sp),%d0
	move.l 28(%sp),%a0
	lea 38(%a0,%d0.l),%a3
	lsl.w #6,%d5
	add.w #-3776,%d5
	or.w %d2,%d5
	move.w %d5,32(%sp)
	clr.l %d2
.L697:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L730
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L697
.L849:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L840:
	moveq #56,%d4
	jra .L705
.L839:
	move.w %d1,%d0
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jle .L705
	jra .L840
.L703:
	move.l %d0,%d4
	lsl.l #2,%d4
	add.l %d0,%d4
	lsl.l #2,%d4
	add.l %d0,%d4
	add.l %d4,%d4
	add.l 12(%a3),%d4
	moveq #36,%d5
	add.l %d5,%d4
	clr.l %d5
	move.l %a3,40(%sp)
	move.w %d3,44(%sp)
	move.b %d2,%d3
	move.l 36(%sp),%d2
	move.l %a2,%a3
	move.l %d4,%a2
.L707:
	move.l %d5,%d4
	addq.l #1,%d5
	jsr (%a3)
	bftst %d4{#29:#3}
	jne .L731
	move.w #1018,%d0
.L708:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
	jne .L707
	move.b %d3,%d2
	move.w 44(%sp),%d3
	move.l %a3,%a2
	move.l 40(%sp),%a3
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_73ebbb635eb1883826e4b54df23a8e50_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a3),%d5
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.w %d5,%d1
	moveq #15,%d4
	lsr.w %d4,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	add.w #19,%d0
	cmp.w %d0,%d1
	jge .L704
	jra .L839
.L834:
	moveq #56,%d5
	move.l %d5,40(%sp)
	jra .L701
.L833:
	move.w %d1,%d0
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jle .L701
	jra .L834
.L699:
	move.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	add.l %d5,%d5
	add.l 12(%a3),%d5
	moveq #36,%d0
	add.l %d0,%d5
	clr.l %d6
	move.l %a3,40(%sp)
	move.w %d3,44(%sp)
	move.b %d2,%d3
	move.l %d4,%d2
	move.l %a2,%a3
	move.l %d5,%a2
	move.l 36(%sp),%d5
.L713:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #1,%d4
	jeq .L844
	move.w #778,%d0
.L714:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d5,%a2
	cmp.l %d2,%d6
	jne .L713
	move.b %d3,%d2
	move.w 44(%sp),%d3
	move.l %a3,%a2
	move.l 40(%sp),%a3
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_73ebbb635eb1883826e4b54df23a8e50_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a3),%d4
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.w %d4,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d4,%d1
	asr.w #1,%d1
	add.w #19,%d0
	cmp.w %d0,%d1
	jge .L700
	jra .L833
.L831:
	move.w %d0,%d2
	add.w #-19,%d2
	move.l 12(%a3),28(%sp)
	move.l 24(%a3),%d6
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d0,%a3
	move.l %d2,%d0
	add.l %d0,%d0
	move.l %a3,%d1
	sub.l %d0,%d1
	move.l %d1,32(%sp)
	jsr (%a2)
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d2,%d1
	lsl.w #1,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w 34(%sp),14676064
	move.w 34(%sp),14676070
	tst.l %d6
	jeq .L628
	move.l %a3,%d0
	lsl.l #4,%d0
	sub.l %a3,%d0
	lsl.l #2,%d0
	sub.l %a3,%d0
	move.l 28(%sp),%a0
	lea 38(%a0,%d0.l),%a3
	lsl.w #6,%d5
	add.w #-3776,%d5
	or.w %d2,%d5
	move.w %d5,32(%sp)
	clr.l %d5
.L692:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L845
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L692
.L848:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L843:
	moveq #71,%d5
	cmp.w #19,%d0
	jgt .L846
	jra .L628
.L842:
	move.w %d1,%d0
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L683
	jra .L843
.L681:
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a0
	clr.l %d3
	move.l %a2,%d0
	move.l %a0,%a2
	move.l %a3,%d4
	move.l %d0,%a3
.L694:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L847
	move.w #778,%d0
.L695:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L694
	move.l %a3,%a2
	move.l %d4,%a3
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_73ebbb635eb1883826e4b54df23a8e50_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a3),%d3
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.w %d3,%d1
	moveq #15,%d2
	lsr.w %d2,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	add.w #19,%d0
	cmp.w %d0,%d1
	jge .L682
	jra .L842
.L731:
	move.w #778,%d0
	jra .L708
.L844:
	move.w #1018,%d0
	jra .L714
.L847:
	move.w #1018,%d0
	jra .L695
.L734:
	move.w #3066,%d0
	jra .L717
.L845:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L692
	jra .L848
.L841:
	move.w #3066,%d0
	jra .L712
.L730:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L697
	jra .L849
	.size	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L851:
	move.b 2250(%a3),%d3
	jeq .L852
	clr.l %d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a4
.L853:
	tst.w (%a2)
	jeq .L855
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L857
	pea 16.w
	pea -10(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L855:
	cmp.l %d4,%d2
	jeq .L852
.L854:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L853
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L852:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L857:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L867:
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
	jeq .L869
	clr.b 907(%a3,%d4.l)
	move.l 2252(%a3),%d2
	move.l 2256(%a3),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	clr.l %d1
	move.l %d0,%d4
	or.l %d1,%d4
	jne .L891
.L869:
	lea (%a3,%a4.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L871
	clr.l %d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a5
.L872:
	cmp.l (%a2),%d4
	jeq .L874
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L875
	pea 16.w
	pea -4(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a5)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L874:
	cmp.l %d5,%d2
	jeq .L871
.L873:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L872
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L871:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L876:
	cmp.b #2,(%a0)
	jeq .L877
	cmp.l -9(%a0),%d4
	jeq .L892
.L877:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L876
.L895:
	cmp.l 2228(%a3),%d4
	jne .L878
	tst.w 2240(%a3)
	jeq .L878
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L878:
	cmp.l 2224(%a3),%d4
	jeq .L893
.L879:
	cmp.b #2,908(%a4)
	jeq .L894
.L880:
.L866:
	movem.l (%sp)+,#15420
	rts
.L892:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L876
	jra .L895
.L894:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L893:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L866
	jra .L894
.L891:
	move.w %d2,%d3
	swap %d3
	cmp.l 896(%a3,%a4.l),%d3
	jne .L869
	clr.w 2252(%a3)
	jra .L869
.L875:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push:
	subq.l #4,%sp
	move.l 8(%sp),%a0
	move.l 12(%sp),(%sp)
	move.l 16(%sp),%d1
.L897:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L896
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
	jls .L899
	tst.b 2342(%a0)
	jne .L900
	move.b #2,2342(%a0)
.L900:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
.L899:
	and.l #255,%d0
	move.l %d1,(%a1,%d0.l*4)
	addq.b #1,107(%a1)
.L898:
.L896:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a4
	move.l 76(%sp),%a2
	move.b 75(%sp),54(%sp)
.L907:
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
	jeq .L934
.L908:
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L921
.L935:
	moveq #64,%d3
	sub.b %d6,%d3
	move.b %d3,55(%sp)
	clr.w %d4
	move.b %d3,%d4
	move.w %d4,52(%sp)
.L910:
	and.l #2147483644,%d1
	jeq .L906
	lsl.l #2,%d2
	move.l 48(%a4,%d2.l),%a5
	addq.l #2,%a5
	move.l 40(%a4),%a3
	move.l 36(%a4),%a4
	tst.b 54(%sp)
	jeq .L922
	move.w #71,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
.L912:
	move.l %a0,%a2
	addq.l #4,%a0
	moveq #20,%d5
	cmp.l %d4,%d5
	jeq .L923
	moveq #21,%d6
	cmp.l %d4,%d6
	jne .L914
	moveq #1,%d0
.L913:
	tst.b 54(%sp)
	jne .L915
.L936:
	lsl.l #2,%d0
	move.l 60(%sp),%a2
	move.l (%a2,%d0.l),%d3
	bfextu %d3{#8:#8},%d2
.L916:
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
.L917:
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
	jcc .L918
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
	jcc .L918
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
	jne .L912
.L906:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L921:
	clr.w 52(%sp)
	clr.b 55(%sp)
	jra .L910
.L934:
	move.w %a3,%d6
	cmp.b %d6,%d5
	jne .L908
	cmp.b %d7,%d0
	jne .L908
	cmp.l %a5,%d1
	jne .L908
	move.l 44(%sp),%d3
	move.l 48(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L906
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L921
	jra .L935
.L922:
	move.w #67,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
	jra .L912
.L923:
	clr.l %d0
	tst.b 54(%sp)
	jeq .L936
.L915:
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
.L920:
	cmp.b #64,55(%sp)
	jeq .L916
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
	jra .L917
.L914:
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
	jeq .L920
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
	jra .L917
.L918:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE12colour_movesBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE12colour_movesBX_, @function
f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE12colour_movesBX_:
	movem.l #8248,-(%sp)
	move.l 20(%sp),%a3
	move.b 31(%sp),%d1
.L938:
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
	jls .L939
	move.l 36(%a3),%a2
	move.l %d1,%d2
	add.l %d2,%d2
	lea (%a2,%d2.l),%a0
	move.w #262,(%a0)
	move.l %d1,%a4
	addq.l #1,%a4
	cmp.l %a1,%a4
	jcc .L939
	lea 2(%a2,%d2.l),%a2
	move.w %d0,(%a2)
	addq.l #6,%a0
	move.w #66,%a4
	add.l %d1,%a4
	move.l %d1,%d0
	addq.l #2,%d0
	move.w #382,%d2
	sub.w %d1,%d2
.L941:
	cmp.l %d0,%a1
	jls .L939
	lea (-2,%a0),%a2
	move.w %d2,%d1
	add.w %d0,%d1
	move.w %d1,(%a2)
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l %a1,%d1
	jcc .L939
	clr.w (%a0)
	addq.l #2,%d0
	move.l %d0,44(%a3)
	addq.l #4,%a0
	cmp.l %d0,%a4
	jne .L941
	movem.l (%sp)+,#7172
	rts
.L939:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE12colour_movesBX_, .-f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE12colour_movesBX_
	.section	.text.f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE3newBX_:
	link.w %a5,#-68
	movem.l #15408,-(%sp)
	move.l 12(%a5),%a0
	move.l 24(%a5),%d2
.L946:
	move.l 8(%a0),%d0
	move.l 4(%a0),%d1
	sub.l %d0,%d1
	cmp.l #2839,%d1
	jls .L947
	move.l (%a0),%d1
	move.l %d0,%d3
	add.l #2840,%d3
	move.l %d3,8(%a0)
	tst.l %d1
	jeq .L947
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
	jcc .L951
	move.l -24(%a5),%a0
	move.w #268,4(%a0)
	subq.l #3,%d0
	jeq .L951
	move.w #17,6(%a0)
	move.l -20(%a5),%d0
	moveq #4,%d1
	cmp.l %d0,%d1
	jcc .L951
	move.l -24(%a5),%a0
	move.w #142,8(%a0)
	subq.l #5,%d0
	jeq .L951
	move.w #11393,10(%a0)
	move.l -20(%a5),%d0
	moveq #6,%d4
	cmp.l %d0,%d4
	jcc .L951
	move.l -24(%a5),%a0
	move.w #144,12(%a0)
	subq.l #7,%d0
	jeq .L951
	move.w #11457,14(%a0)
	move.l -20(%a5),%d0
	moveq #8,%d3
	cmp.l %d0,%d3
	jcc .L951
	move.l -24(%a5),%a0
	move.w #260,16(%a0)
	moveq #9,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w #36,18(%a0)
	move.l -20(%a5),%d0
	moveq #10,%d1
	cmp.l %d0,%d1
	jcc .L951
	move.l -24(%a5),%a0
	move.w #256,20(%a0)
	moveq #11,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #512,22(%a0)
	move.l -20(%a5),%d0
	move.l -24(%a5),%a0
	move.l 20(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #12,%d4
	cmp.l %d0,%d4
	jcc .L951
	move.w #288,24(%a0)
	moveq #13,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w %d1,26(%a0)
	moveq #14,%d1
	cmp.l %d0,%d1
	jeq .L951
	move.w #290,28(%a0)
	moveq #15,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w 22(%a5),30(%a0)
	move.l %d2,%d3
	clr.w %d3
	swap %d3
	move.w %d3,%d1
	moveq #16,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w #292,32(%a0)
	moveq #17,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %d3,34(%a0)
	moveq #18,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #294,36(%a0)
	moveq #19,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %d2,%a1
	move.w %d2,38(%a0)
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #296,40(%a0)
	moveq #21,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %d1,42(%a0)
	moveq #22,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #298,44(%a0)
	moveq #23,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %d2,46(%a0)
	moveq #24,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #300,48(%a0)
	moveq #25,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %d1,50(%a0)
	moveq #26,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #302,52(%a0)
	moveq #27,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %d2,54(%a0)
	moveq #28,%d2
	cmp.l %d0,%d2
	jeq .L951
	move.w #304,56(%a0)
	moveq #29,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w %d1,58(%a0)
	moveq #30,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w #306,60(%a0)
	moveq #31,%d2
	cmp.l %d0,%d2
	jeq .L951
	move.w %a1,62(%a0)
	moveq #32,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #308,64(%a0)
	moveq #33,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %d1,66(%a0)
	moveq #34,%d2
	cmp.l %d0,%d2
	jeq .L951
	move.w #310,68(%a0)
	moveq #35,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w %a1,70(%a0)
	moveq #36,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w #312,72(%a0)
	moveq #37,%d2
	cmp.l %d0,%d2
	jeq .L951
	move.w %d1,74(%a0)
	moveq #38,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w #314,76(%a0)
	moveq #39,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w %a1,78(%a0)
	moveq #40,%d2
	cmp.l %d0,%d2
	jeq .L951
	move.w #316,80(%a0)
	moveq #41,%d3
	cmp.l %d0,%d3
	jeq .L951
	move.w %d1,82(%a0)
	moveq #42,%d4
	cmp.l %d0,%d4
	jeq .L951
	move.w #318,84(%a0)
	moveq #43,%d1
	cmp.l %d0,%d1
	jeq .L951
	move.w %a1,86(%a0)
	moveq #44,%d0
	move.l %d0,-16(%a5)
	moveq #44,%d1
	move.l %d1,-12(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea -60(%a5)
	lea f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE12colour_movesBX_,%a2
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
	jls .L951
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #258,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 2(%a1,%d0.l),%a3
	clr.w (%a3)
	move.l %a0,%d2
	addq.l #2,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 4(%a1,%d0.l),%a3
	move.w #146,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 6(%a1,%d0.l),%a3
	move.w #56,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 8(%a1,%d0.l),%a3
	move.w #148,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 10(%a1,%d0.l),%a3
	move.w #184,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 12(%a1,%d0.l),%a3
	move.w #264,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 14(%a1,%d0.l),%a3
	clr.w (%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 16(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (9,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 18(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	move.l -24(%a5),%a1
	lea (10,%a0),%a3
	cmp.l %a3,%d1
	jls .L951
	lea 20(%a1,%d0.l),%a3
	move.w #224,(%a3)
	lea (11,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 22(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (12,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 24(%a1,%d0.l),%a3
	move.w #226,(%a3)
	lea (13,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 26(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (14,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 28(%a1,%d0.l),%a3
	move.w #228,(%a3)
	lea (15,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 30(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (16,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 32(%a1,%d0.l),%a3
	move.w #230,(%a3)
	lea (17,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 34(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (18,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 36(%a1,%d0.l),%a3
	move.w #232,(%a3)
	lea (19,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 38(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (20,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 40(%a1,%d0.l),%a3
	move.w #234,(%a3)
	lea (21,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 42(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (22,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 44(%a1,%d0.l),%a3
	move.w #236,(%a3)
	lea (23,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 46(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (24,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 48(%a1,%d0.l),%a3
	move.w #238,(%a3)
	lea (25,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 50(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (26,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 52(%a1,%d0.l),%a3
	move.w #240,(%a3)
	lea (27,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 54(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (28,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 56(%a1,%d0.l),%a3
	move.w #242,(%a3)
	lea (29,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 58(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (30,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 60(%a1,%d0.l),%a3
	move.w #244,(%a3)
	lea (31,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 62(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (32,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 64(%a1,%d0.l),%a3
	move.w #246,(%a3)
	lea (33,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 66(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (34,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 68(%a1,%d0.l),%a3
	move.w #248,(%a3)
	lea (35,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 70(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (36,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 72(%a1,%d0.l),%a3
	move.w #250,(%a3)
	lea (37,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 74(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (38,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 76(%a1,%d0.l),%a3
	move.w #252,(%a3)
	lea (39,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 78(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (40,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 80(%a1,%d0.l),%a3
	move.w #254,(%a3)
	lea (41,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 82(%a1,%d0.l),%a1
	clr.w (%a1)
	lea (42,%a0),%a1
	move.l %a1,-16(%a5)
	move.l -20(%a5),%d1
	cmp.l %a1,%d1
	jls .L951
	move.l -24(%a5),%a1
	lea 84(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (43,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 86(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (44,%a0),%a1
	cmp.l %a1,%d1
	jls .L951
	move.l -24(%a5),%a1
	lea 88(%a1,%d0.l),%a3
	move.w #-8191,(%a3)
	lea (45,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 90(%a1,%d0.l),%a1
	move.w #-256,(%a1)
	move.l -20(%a5),%d1
	lea (46,%a0),%a1
	cmp.l %a1,%d1
	jls .L951
	move.l -24(%a5),%a1
	lea 92(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (47,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 94(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (48,%a0),%a1
	cmp.l %a1,%d1
	jls .L951
	move.l -24(%a5),%a1
	lea 96(%a1,%d0.l),%a3
	move.w #-8143,(%a3)
	lea (49,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 98(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	lea (50,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 100(%a1,%d0.l),%a3
	move.w #272,(%a3)
	lea (51,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 102(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (52,%a0),%a1
	cmp.l %a1,%d1
	jls .L951
	move.l -24(%a5),%a1
	lea 104(%a1,%d0.l),%a3
	move.w #258,(%a3)
	lea (53,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 106(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (54,%a0),%a1
	cmp.l %a1,%d1
	jls .L951
	move.l -24(%a5),%a1
	lea 108(%a1,%d0.l),%a3
	move.w #146,(%a3)
	lea (55,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
	lea 110(%a1,%d0.l),%a1
	move.w #56,(%a1)
	move.l -20(%a5),%d1
	lea (56,%a0),%a1
	cmp.l %a1,%d1
	jls .L951
	move.l -24(%a5),%a1
	lea 112(%a1,%d0.l),%a3
	move.w #148,(%a3)
	lea (57,%a0),%a3
	cmp.l %d1,%a3
	jcc .L951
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
	jls .L951
	move.l -24(%a5),%a1
	lea 116(%a1,%d0.l),%a3
	move.w #264,(%a3)
	lea (59,%a0),%a3
	cmp.l %d2,%a3
	jcc .L951
	lea 118(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	move.l -20(%a5),%d2
	lea (60,%a0),%a1
	cmp.l %a1,%d2
	jls .L951
	move.l -24(%a5),%a1
	lea 120(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (61,%a0),%a3
	cmp.l %d2,%a3
	jcc .L951
	lea 122(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	tst.l %d3
	jne .L1069
	lea (62,%a0),%a0
.L954:
	move.l -20(%a5),%d1
	cmp.l %a0,%d1
	jls .L951
	move.l -24(%a5),%a1
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #-7887,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 2(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
	lea 4(%a1,%d0.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L951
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
	jls .L951
	move.l -24(%a5),%a0
	move.l %d0,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a3
	move.w #-7631,(%a3)
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L951
	lea 2(%a0,%d1.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L951
	lea 4(%a0,%d1.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L951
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
	jls .L951
	move.l -24(%a5),%a0
	move.l %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w #-7375,(%a2)
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L951
	lea 2(%a0,%d0.l),%a2
	move.w #-2,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L951
	lea 4(%a0,%d0.l),%a2
	move.w #272,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L951
	lea 6(%a0,%d0.l),%a0
	clr.w (%a0)
	move.l -20(%a5),%a1
	move.l %d1,%a0
	addq.l #4,%a0
	cmp.l %a0,%a1
	jls .L951
	move.l -24(%a5),%a0
	lea 8(%a0,%d0.l),%a2
	move.w #-7167,(%a2)
	addq.l #2,%d2
	cmp.l %a1,%d2
	jcc .L951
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
	jls .L951
	move.l -24(%a5),%a0
	lea 12(%a0,%d0.l),%a2
	move.w #256,(%a2)
	move.l %d1,%d2
	addq.l #7,%d2
	cmp.l %a1,%d2
	jcc .L951
	lea 14(%a0,%d0.l),%a0
	move.w %d3,(%a0)
	addq.l #8,%d1
	move.l %d1,-16(%a5)
	cmp.l -20(%a5),%d1
	jcc .L951
	move.w #16,%a0
	add.l %d0,%a0
	add.l -24(%a5),%a0
	move.w #-1,(%a0)
	move.l -16(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-16(%a5)
	cmp.l -20(%a5),%d0
	jcc .L951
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
.L950:
.L947:
	move.l 8(%a5),%a0
	move.b #2,17(%a0)
	movem.l -92(%a5),#3132
	unlk %a5
	rts
.L1069:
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
.L955:
	addq.l #1,%d4
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	cmp.l %d2,%a0
	jcc .L951
	lea (-6,%a1),%a3
	move.w -64(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L951
	lea (-4,%a1),%a3
	move.w %d5,(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L951
	lea (-2,%a1),%a3
	move.w -62(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L951
	move.w %d1,(%a1)
	addq.l #4,%a0
	add.l -68(%a5),%d1
	addq.l #8,%a1
	cmp.l %d3,%d4
	jne .L955
	jra .L954
.L951:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1071:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1072
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1072
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1075
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1075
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
.L1072:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1075:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_8
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note
	.section	.text.f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes, @function
f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a5
	move.l 72(%sp),%a2
	move.l 76(%sp),%d3
.L1079:
	tst.w 20(%a5)
	jne .L1078
	move.l 12(%a5),%d2
	move.b 35(%a5),%d5
	move.l 16(%a5),%d4
	move.w 2(%a5),%a0
	move.l (%a5),%d0
	move.l 4(%a5),%d1
	move.l %d3,%d6
	subq.l #4,%d6
	move.l %d6,52(%sp)
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,%a3
	move.l %d4,44(%sp)
.L1082:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1099
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1100
	moveq #1,%d2
.L1084:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1087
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
	jhi .L1101
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1087
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1087
	clr.l %d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1089
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1087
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
	jhi .L1089
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1094
	sub.l %a0,%a0
.L1090:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1091
	moveq #1,%d0
.L1091:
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
	jeq .L1082
.L1081:
.L1078:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1094:
	move.w %d1,%a0
	jra .L1090
.L1100:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1084
.L1099:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1089:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1101:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1087:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
.L1103:
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1247
	cmp.w #1,%d0
	jls .L1248
	subq.w #1,%d0
.L1110:
	move.w %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1106:
	tst.l %a2
	jeq .L1112
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d1
	cmp.l %d3,%d1
	jcc .L1113
	move.b 3(%a2),%d7
	clr.l %d0
	move.b %d7,%d0
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1249
	clr.l %d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1116
	move.l %d0,%a3
	subq.l #1,%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1129
	move.w #3,%a3
.L1129:
	sub.l %a6,%a6
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1130:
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
	jne .L1131
	move.b 33(%a5),%d0
	jeq .L1133
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1136
	move.b %d6,34(%a5)
.L1133:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1250
.L1139:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1130
.L1242:
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1116:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
.L1112:
	move.l #3,68(%sp)
	move.l #2,72(%sp)
	clr.l 76(%sp)
	clr.l 80(%sp)
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d4
	sub.l %a6,%a6
	clr.l %d6
.L1140:
	lea (14,%a1),%a0
	move.w 12(%a1),%d3
	jne .L1143
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1142
	subq.l #1,%d6
	jeq .L1142
	move.w 26(%a1),%d3
	jeq .L1142
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d6
.L1144:
	move.l 68(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d7
	lsl.l %d0,%d7
	move.w 8(%a0),%d0
	cmp.w %d3,%d0
	jcc .L1179
.L1257:
	tst.w %d0
	jeq .L1179
	cmp.w #1,%d0
	jeq .L1251
	cmp.w 10(%a0),%d0
	jeq .L1252
.L1170:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d7,%d4
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1142
.L1141:
	moveq #2,%d1
	cmp.l %d6,%d1
	jne .L1140
.L1142:
	tst.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	jeq .L1145
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50,%a0
	clr.l %d0
.L1146:
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1148:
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
	jne .L1149
	move.l -26(%a0),%a2
	tst.l %a2
	jeq .L1149
	btst #0,-3(%a0)
	jeq .L1150
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1253
	or.w %d3,%d2
.L1149:
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1148
.L1145:
	tst.w %d2
	jeq .L1147
	move.w %d2,14676118
.L1147:
	clr.w %d3
	cmp.w %a6,%d3
	jeq .L1161
	move.w %a6,%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1161:
	not.w %d2
	and.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%d2
	move.w %a6,%d0
	or.w %d2,%d0
	move.w %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L1248:
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28
	jne .L1254
	tst.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42
	jne .L1255
.L1111:
	move.l %d1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1106
.L1252:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1243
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
	jhi .L1177
	tst.l %d0
	jeq .L1256
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a3
	add.l #14676128,%a3
	move.l %a2,(%a3)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1170
.L1143:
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
	jcs .L1257
.L1179:
	or.w %d7,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1258
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.b #1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+85(%d0.l*2)
	move.w 8(%a0),%d0
	jeq .L1170
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1170
.L1251:
	move.l (%a0),%a3
	lea (4,%a0),%a2
	move.l (%a2),%a4
	moveq #3,%d3
	cmp.l %a4,%d3
	jcc .L1243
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
	jhi .L1177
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
	jcc .L1243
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
	jcc .L1259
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
	jra .L1170
.L1249:
	tst.b %d7
	jeq .L1116
	move.l %d0,%d5
	moveq #4,%d6
	cmp.l %d5,%d6
	jcc .L1118
	moveq #4,%d5
.L1118:
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+70,%a3
	clr.l %d4
	lea f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1119:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1120
.L1261:
	move.b 13(%a3),%d0
	jeq .L1122
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1125
	move.b %d6,14(%a3)
.L1122:
	move.w (%a3),%d0
	jeq .L1260
.L1128:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1242
.L1246:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1261
.L1120:
	move.b %d0,%d7
	subq.b #1,%d7
	move.b %d7,12(%a3)
	cmp.b #1,%d0
	jne .L1123
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1262:
	move.w (%a3),%d0
	jne .L1128
	jra .L1260
.L1247:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1110
	moveq #64,%d0
	move.w %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1106
.L1255:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1106
.L1254:
	and.w #-9,%d2
	tst.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42
	jeq .L1111
	jra .L1255
.L1260:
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
	jne .L1246
	jra .L1242
.L1250:
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1130
	jra .L1242
.L1123:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1262
.L1131:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1134
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1263:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1139
	jra .L1250
.L1125:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1127
	move.w #256,%d0
.L1127:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1262
.L1134:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1263
.L1150:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1264
	lea (36,%a1),%a4
.L1155:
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
	btst #0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1156
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1156:
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
.L1159:
	btst #0,(%a3)
	jeq .L1160
	clr.b (%a3)
	move.w %a6,%d1
	or.w %d3,%d1
	move.w %d1,%a6
.L1160:
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1145
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1148
.L1253:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1155
.L1264:
.L1154:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+203
	jne .L1265
.L1158:
	cmp.w %d1,%d7
	jeq .L1159
.L1268:
	lsl.l #4,%d6
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
	jra .L1159
.L1136:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1266
	add.w #-256,%d0
.L1267:
	move.w %d0,24(%a5)
	jra .L1263
.L1266:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1267
.L1265:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1159
	jra .L1268
.L1258:
	pea g_anon_6517427479b741de6665fbf493863beb_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1259:
	pea g_anon_6517427479b741de6665fbf493863beb_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1113:
	pea g_anon_6517427479b741de6665fbf493863beb_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1256:
	pea g_anon_6517427479b741de6665fbf493863beb_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1243:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1177:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1270:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1271
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1269
	btst #0,184(%a0)
	jeq .L1277
.L1272:
.L1269:
	move.l (%sp)+,%d2
	rts
.L1277:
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
.L1271:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1279:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1280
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
	jeq .L1281
	clr.l %d1
.L1282:
	cmp.l %a0,%d0
	jls .L1286
	addq.l #1,%d1
	clr.l %d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1282
.L1281:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1287
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1296
	clr.l %d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1287
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1280:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1296:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1287:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1286:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5count:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%d0
.L1298:
	moveq #9,%d1
	move.l %d0,%a0
	cmp.l 130(%a0),%d1
	jcc .L1299
	move.l %d0,%a1
	move.l 126(%a0),%a0
	move.b 9(%a0),%d1
	jne .L1313
	clr.l %d1
	clr.l %d4
.L1300:
	move.l %d4,%d0
	movem.l (%sp)+,#28
	rts
.L1313:
	clr.l %d2
	move.b %d1,%d2
	cmp.b #63,%d1
	jhi .L1314
	lea (466,%a1),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	clr.l %d4
	move.l #-467,%d3
	sub.l %d0,%d3
.L1303:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	move.l %d3,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jeq .L1315
.L1304:
	cmp.l %a0,%d2
	jne .L1303
.L1316:
	clr.l %d1
.L1305:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jeq .L1300
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jne .L1305
	jra .L1300
.L1315:
	cmp.b #1,-64(%a0)
	seq %d1
	extb.l %d1
	sub.l %d1,%d4
	cmp.l %a0,%d2
	jne .L1303
	jra .L1316
.L1299:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1314:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_4_llvm_8376275219768997586
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5count
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find:
	subq.l #8,%sp
	movem.l #15392,-(%sp)
	move.l 36(%sp),%a0
	move.l 40(%sp),%a2
	move.b 47(%sp),%d2
	move.b 51(%sp),%d4
.L1318:
	move.b (%a0),%d0
	jeq .L1324
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	clr.l %d0
.L1320:
	cmp.l %a2,%d1
	jhi .L1322
	cmp.l %d0,%d3
	jeq .L1322
	cmp.b (%a0),%d2
	jeq .L1328
.L1323:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1320
.L1324:
	clr.w %d0
.L1319:
	move.l 32(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1084
	addq.l #8,%sp
	rts
.L1328:
	cmp.b 1(%a0),%d4
	jne .L1323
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
.L1322:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person:
	link.w %a5,#-40
	movem.l #16176,-(%sp)
	move.l 12(%a5),%a1
	move.l 16(%a5),%d1
.L1330:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1331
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
	jhi .L1378
	cmp.l %d1,%d3
	jls .L1331
	tst.l -40(%a5)
	jeq .L1329
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a0),%d2
	move.l 8(%a0),-22(%a5)
	move.l 12(%a0),-32(%a5)
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1379
	cmp.w #16,%d3
	jhi .L1380
.L1338:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1381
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
	jle .L1340
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1340
	move.l 8(%a5),%a0
	move.l 4088(%a0),-36(%a5)
	moveq #39,%d6
	cmp.l -36(%a5),%d6
	jcs .L1340
	move.l -40(%a5),%a3
	move.b 4(%a3),%d7
	move.w %d7,%a0
	cmp.b #30,%d7
	jls .L1341
	move.w #30,%a0
.L1341:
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
.L1340:
	move.l -40(%a5),%a3
	tst.b (%a3)
	jne .L1382
.L1336:
.L1329:
	movem.l -72(%a5),#3324
	unlk %a5
	rts
.L1380:
	moveq #16,%d3
	jra .L1338
.L1379:
	moveq #8,%d3
	jra .L1338
.L1382:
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
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jeq .L1383
.L1343:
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
.L1346:
	move.w %a1,%d6
	cmp.b #1,%d6
	jeq .L1384
.L1347:
	clr.l %d6
	move.w 10(%a2),%d6
	move.l %d6,%a1
	move.w #16,%a2
.L1348:
	move.l %a1,%d7
	muls.l -36(%a5),%d7
	move.l %a2,%d6
	lsr.l %d6,%d7
	move.l %d7,%a1
	tst.b %d0
	jne .L1349
	moveq #1,%d0
.L1349:
	tst.b %d1
	jne .L1350
	and.l #255,%d0
	subq.l #1,%d0
	cmp.l %d0,%a1
	jcc .L1352
	move.l %a1,%d0
.L1352:
	move.l %d2,%d1
	subq.l #6,%d1
	moveq #1,%d6
	cmp.l %d1,%d6
	jcc .L1356
	move.l -40(%a5),%a3
	clr.l %d1
	move.b 6(%a3),%d1
	lsl.l #8,%d1
	or.b 7(%a3),%d1
	add.l %a0,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jcc .L1354
	clr.l %d1
	move.b (%a3,%d0.l),%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1356
	move.l -40(%a5),%a3
	clr.l %d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1358
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d6
	cmp.l %d1,%d6
	jcc .L1358
	moveq #15,%d7
	cmp.l %d2,%d7
	jcc .L1385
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
	jhi .L1386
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
	jhi .L1362
	move.l -32(%a5),%d6
	sub.l -36(%a5),%d6
	move.l %d1,%d7
	add.l %d7,%d7
	move.l %d7,%a0
	add.l %d1,%a0
	cmp.l %d6,%a0
	jhi .L1362
	cmp.l %a1,%d0
	jhi .L1364
	move.l %a1,%a0
	sub.l %d0,%a0
	move.l %d1,%d6
	lsl.l #2,%d6
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l %a0,%a1
	jhi .L1364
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
	jeq .L1387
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
	jhi .L1370
.L1389:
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
	jls .L1368
	moveq #2,%d1
.L1368:
	move.w %d4,%d6
	and.w #-16,%d6
	cmp.w -26(%a5),%d6
	jge .L1329
	move.w %d4,%a1
	lea (15,%a1),%a1
	move.w %a1,%d6
	asr.w #4,%d6
	add.w %d6,%d1
	move.w %d1,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1329
	move.l 8(%a5),%a3
	move.l 4088(%a3),%a1
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L1329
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
.L1384:
	move.l (%a2),%a1
	move.l %a1,%d7
	lsr.l #4,%d7
	move.l %d7,%a1
	move.w #20,%a2
	jra .L1348
.L1383:
	moveq #0,%d1
	not.b %d1
	and.l -36(%a5),%d1
	move.l %d1,-(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1343
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1343
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1343
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1388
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
	jne .L1347
	jra .L1384
.L1387:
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
	jls .L1389
.L1370:
	move.w -32(%a5),%d1
	move.w %a0,%d5
	jra .L1368
.L1350:
	and.w #255,%d0
	move.w %a1,%d7
	and.l #0xFFFF,%d7
	divu.w %d0,%d7
	move.l %d7,%d0
	swap %d0
	and.l #65535,%d0
	jra .L1352
.L1362:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1386:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1388:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1364:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1331:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1381:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1378:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1385:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1358:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1354:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1356:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%a1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d1
	move.w %d1,%a0
.L1391:
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L1392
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
	jhi .L1410
	sub.l %a3,%a1
	cmp.l %d2,%a1
	jcs .L1396
	move.l %d2,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	move.l %a0,%d3
	lsl.l #2,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	cmp.l %a1,%a0
	jhi .L1396
	tst.l %d0
	jeq .L1397
	tst.b %d1
	jeq .L1411
	move.l 32(%sp),%a0
	move.l %a0,%d2
	add.l %d0,%d2
	sub.l %a1,%a1
.L1400:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d1,%d0
	jcc .L1402
	and.l #255,%d0
	add.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1400
.L1413:
	tst.l %a1
	jeq .L1412
	move.l %a1,%d0
	subq.l #1,%d0
.L1397:
	movem.l (%sp)+,#3084
	rts
.L1402:
	move.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1400
	jra .L1413
.L1412:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1397
.L1411:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1396:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1410:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1392:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board:
	lea (-116,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 164(%sp),%a4
	move.l 168(%sp),%a5
	move.b 175(%sp),62(%sp)
.L1415:
	move.b 179(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1601
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1602
	cmp.l %d6,%d1
	jne .L1603
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1416:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1417
	jsr (%a6)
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
	jeq .L1420
	move.l 12(%a4),%d2
	clr.l %d3
.L1419:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a3,%d2
	cmp.l %d7,%d3
	jne .L1419
.L1420:
	move.w %a2,%d3
	move.b %d3,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1417:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
.L1421:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1421
	bfextu %d2{#15:#9},%d2
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	move.l %d0,%a1
	lea 200(%a1,%d1.l),%a0
	add.l %a0,%d2
	move.l %d2,66(%sp)
	moveq #2,%d0
	cmp.l %d6,%d0
	jeq .L1422
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1423
	subq.l #1,%d6
	jeq .L1424
	move.l 6(%a5),%a3
	move.l 10(%a5),%d7
	and.b #1,%d5
	move.b %d5,50(%sp)
	move.b 1(%a5),92(%sp)
	move.l 46(%a5),78(%sp)
	move.l 50(%a5),58(%sp)
	move.b 4(%a5),%d5
	and.b #1,%d5
	move.b %d5,82(%sp)
	move.b 5(%a5),87(%sp)
	move.l %d2,-(%sp)
	clr.l %d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	tst.l %d7
	jne .L1759
	move.l #-2147483648,%d0
.L1425:
	cmp.l 180(%a4),%d0
	jeq .L1434
.L1433:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1433
	bfextu %d2{#15:#9},%d2
	move.l %d1,%d3
	lsl.l #2,%d3
	add.l %d1,%d3
	lsl.l #3,%d3
	sub.l %d1,%d3
	lsl.l #3,%d3
	add.l %d3,%d1
	add.l %d1,%d2
	cmp.l 66(%sp),%d2
	jls .L1760
.L1434:
	move.l 14(%a5),%a3
	move.l 18(%a5),54(%sp)
	move.l 22(%a5),100(%sp)
	move.l 26(%a5),70(%sp)
	move.l 30(%a5),104(%sp)
	move.l 34(%a5),74(%sp)
	move.l 38(%a5),96(%sp)
	move.l 42(%a5),88(%sp)
	cmp.b #1,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,46(%sp)
	clr.l %d3
	move.b %d4,%d3
	move.l %d3,112(%sp)
	tst.b %d4
	seq %d2
	neg.b %d2
	and.b %d0,%d2
	move.l %d2,%d5
	moveq #29,%d6
	lsl.l %d6,%d5
	tst.b 50(%sp)
	jne .L1441
.L1784:
	tst.l 54(%sp)
	jeq .L1442
	clr.b %d3
.L1443:
	move.l %a3,%a0
	move.l 54(%sp),%a1
	add.l %a3,%a1
	move.l 54(%sp),%d6
.L1445:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1445
.L1444:
	tst.b %d3
	jeq .L1607
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jeq .L1451
.L1450:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1450
.L1793:
	bfextu %d6{#15:#9},%d1
	move.l %d0,%d6
	lsl.l #2,%d6
	add.l %d0,%d6
	lsl.l #3,%d6
	sub.l %d0,%d6
	lsl.l #3,%d6
	add.l %d0,%d6
	add.l %d6,%d1
	cmp.l 66(%sp),%d1
	jhi .L1451
	move.l %d5,184(%a4)
	tst.b %d3
	jeq .L1761
	move.w #5,%a5
	move.b #1,108(%sp)
.L1452:
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 28(%a4),%d7
	move.l 24(%a4),%d6
	move.l %d7,%d1
	muls.l %d6,%d1
	move.w %d1,%d0
	subq.w #8,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d6
	jeq .L1488
	move.l %d1,%d3
	add.l %d3,%d3
	add.l %d1,%d3
	lsl.l #2,%d3
	add.l 12(%a4),%d3
	clr.l %d5
	move.b %d4,%d0
	move.w %a5,%d4
	move.w %d0,%a5
.L1486:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1614
	move.w #778,%d0
.L1487:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1486
	move.w %a5,%d4
.L1488:
	jsr (%a6)
	move.l 32(%a4),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	move.l 66(%sp),-(%sp)
	move.l %a3,-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d6,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a4),%d5
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d2
	extb.l %d2
	lsr.l #4,%d0
	move.w %d5,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1483
	move.w %d1,%d3
.L1483:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #25,%d7
	jle .L1484
	moveq #26,%d7
.L1484:
	tst.w %d3
	jle .L1451
	cmp.w #14,%d0
	jle .L1451
	move.l 12(%a4),116(%sp)
	move.l 24(%a4),%a3
	move.l %a3,%d0
	muls.l %d5,%d0
	move.l %d0,%a5
	move.w %d3,%d2
	lsl.w #1,%d2
	sub.w %d2,%d0
	move.w %d0,54(%sp)
	jsr (%a6)
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	moveq #44,%d0
	sub.w %d2,%d0
	move.w %d0,14676068
	move.w 54(%sp),14676064
	move.w 54(%sp),14676070
	tst.l %a3
	jeq .L1451
	move.l %a5,%d2
	lsl.l #3,%d2
	sub.l %a5,%d2
	add.l %d2,%d2
	add.l 116(%sp),%d2
	move.w %d7,%d0
	lsl.w #6,%d0
	add.w #-896,%d0
	or.w %d3,%d0
	clr.l %d3
	move.w %d0,%a5
.L1489:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 108(%sp),%d0
	jne .L1615
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1489
.L1451:
	tst.b 50(%sp)
	jeq .L1449
	cmp.b #1,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jne .L1492
	clr.l %d0
.L1493:
	tst.b %d6
	jeq .L1617
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jeq .L1500
.L1499:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1499
.L1792:
	bfextu %d5{#15:#9},%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 66(%sp),%d1
	jhi .L1500
	move.l %d3,188(%a4)
	tst.b %d6
	jeq .L1762
	moveq #5,%d2
	move.b #1,54(%sp)
.L1501:
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 28(%a4),%d7
	move.l 24(%a4),%d6
	move.l %d7,%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L1508
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #2,%d3
	sub.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1506:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1619
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1506
.L1508:
	jsr (%a6)
	move.l 32(%a4),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	move.l 82(%sp),-(%sp)
	move.l 116(%sp),-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d6,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a4),%d5
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d2
	extb.l %d2
	lsr.l #4,%d0
	move.w %d5,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1503
	move.w %d1,%d3
.L1503:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #40,%d7
	jle .L1504
	moveq #41,%d7
.L1504:
	tst.w %d3
	jle .L1500
	cmp.w #29,%d0
	jle .L1500
	move.l 12(%a4),100(%sp)
	move.l 24(%a4),%a3
	move.l %a3,%d0
	muls.l %d5,%d0
	move.l %d0,%a5
	move.w %d3,%d2
	lsl.w #1,%d2
	sub.w %d2,%d0
	move.w %d0,70(%sp)
	jsr (%a6)
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	moveq #44,%d0
	sub.w %d2,%d0
	move.w %d0,14676068
	move.w 70(%sp),14676064
	move.w 70(%sp),14676070
	tst.l %a3
	jeq .L1500
	move.l %a5,%d2
	lsl.l #3,%d2
	sub.l %a5,%d2
	lsl.l #2,%d2
	add.l %a5,%d2
	add.l 100(%sp),%d2
	move.w %d7,%d0
	lsl.w #6,%d0
	add.w #-1856,%d0
	or.w %d3,%d0
	move.w %d0,%a5
	clr.l %d3
.L1509:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1620
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1509
.L1500:
	tst.b 50(%sp)
	jeq .L1498
	cmp.b #2,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jne .L1512
	clr.l %d0
.L1513:
	tst.b %d6
	jeq .L1622
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jeq .L1520
.L1519:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1519
.L1794:
	bfextu %d5{#15:#9},%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 66(%sp),%d1
	jhi .L1520
	move.l %d3,192(%a4)
	tst.b %d6
	jeq .L1763
	moveq #5,%d2
	move.b #1,54(%sp)
.L1521:
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 28(%a4),%d7
	move.l 24(%a4),%d6
	move.l %d7,%d0
	muls.l %d6,%d0
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L1528
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	add.l %d3,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1526:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1624
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1526
.L1528:
	jsr (%a6)
	move.l 32(%a4),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	move.l 86(%sp),-(%sp)
	move.l 120(%sp),-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d6,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a4),%d5
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d2
	extb.l %d2
	lsr.l #4,%d0
	move.w %d5,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1523
	move.w %d1,%d3
.L1523:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #55,%d7
	jle .L1524
	moveq #56,%d7
.L1524:
	tst.w %d3
	jle .L1520
	cmp.w #44,%d0
	jle .L1520
	move.l 12(%a4),74(%sp)
	move.l 24(%a4),%a3
	move.l %a3,%d0
	muls.l %d5,%d0
	move.l %d0,%a5
	move.w %d3,%d2
	lsl.w #1,%d2
	sub.w %d2,%d0
	move.w %d0,70(%sp)
	jsr (%a6)
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	moveq #44,%d0
	sub.w %d2,%d0
	move.w %d0,14676068
	move.w 70(%sp),14676064
	move.w 70(%sp),14676070
	tst.l %a3
	jeq .L1520
	move.l %a5,%d2
	add.l %d2,%d2
	add.l %a5,%d2
	lsl.l #2,%d2
	sub.l %a5,%d2
	lsl.l #2,%d2
	add.l 74(%sp),%d2
	move.w %d7,%d0
	lsl.w #6,%d0
	add.w #-2816,%d0
	or.w %d3,%d0
	move.w %d0,%a5
	clr.l %d3
.L1529:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1625
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1529
.L1520:
	tst.b 50(%sp)
	jeq .L1518
	cmp.b #3,92(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jne .L1532
	clr.l %d0
.L1533:
	tst.b %d3
	jeq .L1628
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jeq .L1536
.L1535:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1535
	bfextu %d5{#15:#9},%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 66(%sp),%d1
	jhi .L1536
	move.l %d4,196(%a4)
	tst.b %d3
	jeq .L1764
	moveq #5,%d2
	move.w #1,%a3
.L1537:
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l 28(%a4),%d6
	move.l 24(%a4),%d5
	move.l %d6,%d0
	muls.l %d5,%d0
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L1544
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1542:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1630
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1542
.L1544:
	jsr (%a6)
	move.l 32(%a4),%d5
	pea 528.w
	clr.l -(%sp)
	move.l %d5,-(%sp)
	jsr memset
	move.l 100(%sp),-(%sp)
	move.l 112(%sp),-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d5,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a4),%d4
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d2
	extb.l %d2
	lsr.l #4,%d0
	move.w %d4,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d4,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1539
	move.w %d1,%d3
.L1539:
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1540
	moveq #71,%d6
.L1540:
	tst.w %d3
	jle .L1536
	cmp.w #59,%d0
	jle .L1536
	move.l 12(%a4),50(%sp)
	move.l 24(%a4),%d7
	move.l %d4,%d0
	muls.l %d7,%d0
	move.l %d0,%a5
	move.w %d3,%d2
	lsl.w #1,%d2
	sub.w %d2,%d0
	move.w %d0,46(%sp)
	jsr (%a6)
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	moveq #44,%d0
	sub.w %d2,%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	tst.l %d7
	jeq .L1536
	move.l %a5,%d2
	lsl.l #4,%d2
	sub.l %a5,%d2
	lsl.l #2,%d2
	sub.l %a5,%d2
	add.l 50(%sp),%d2
	move.w %d6,%d0
	lsl.w #6,%d0
	add.w #-3776,%d0
	or.w %d3,%d0
	move.w %d0,%a5
	clr.l %d3
	move.l %d4,%d0
	move.w %a3,%d4
	move.l %d0,%a3
.L1545:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1631
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1545
.L1536:
	move.l 32(%a4),50(%sp)
	move.l 50(%sp),%a0
	lea (400,%a0),%a0
	move.l %a0,46(%sp)
	move.l 50(%sp),%a1
	addq.l #8,%a1
	move.l %a1,88(%sp)
	move.l 50(%sp),%a0
	addq.l #4,%a0
	move.l %a0,92(%sp)
	lea (200,%a4),%a3
	clr.l %d2
	move.w #12,%a1
	add.l 50(%sp),%a1
	move.l %a1,100(%sp)
	move.w #16,%a0
	add.l 50(%sp),%a0
	move.l %a0,104(%sp)
	move.l %a4,54(%sp)
.L1454:
	cmp.l 58(%sp),%d2
	jcc .L1609
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 87(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a5
	cmp.b #2,62(%sp)
	jeq .L1765
	tst.b %d7
	jeq .L1610
	move.l #768,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1455:
	cmp.l (%a3),%d3
	jne .L1464
.L1481:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1454
.L1423:
	jsr (%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (116,%sp),%sp
	rts
.L1601:
	clr.l %d6
	move.w #1,%a2
	jra .L1416
.L1422:
	move.l 2(%a5),%d7
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1766
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1767
.L1605:
	move.l #-2147483648,%d1
.L1430:
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
.L1580:
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1583
.L1595:
	cmp.l 50(%sp),%a5
	jeq .L1423
	move.l %a5,%d3
	addq.l #1,%d3
	moveq #11,%d5
	add.l %d5,%d7
	cmp.l 58(%sp),%d3
	seq %d2
	neg.b %d2
	and.b 54(%sp),%d2
	move.l %a5,-(%sp)
	pea 36(%a4)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	addq.l #8,%sp
	move.l %d0,46(%sp)
	move.l %d1,%d6
	jne .L1768
	clr.l %d4
.L1577:
	move.l %d2,%d1
	moveq #29,%d0
	lsl.l %d0,%d1
	eor.l %d4,%d1
	bset #31,%d1
	clr.l %d0
	move.w %d3,%d0
	lsl.l #2,%d0
	add.l #180,%d0
	move.l %d3,%a5
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jeq .L1595
	jra .L1583
.L1767:
	move.l %d7,%a0
	move.l %d3,%a1
	add.l %d7,%a1
	move.l %d3,%d1
.L1579:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1579
	bset #31,%d1
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
	jra .L1580
.L1583:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1583
	bfextu %d3{#15:#9},%d3
	move.l %d0,%d4
	lsl.l #2,%d4
	add.l %d0,%d4
	lsl.l #3,%d4
	sub.l %d0,%d4
	lsl.l #3,%d4
	add.l %d0,%d4
	add.l %d4,%d3
	cmp.l 66(%sp),%d3
	jhi .L1595
	move.l %d1,(%a1)
	jsr (%a6)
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
	jne .L1584
	tst.l %a5
	jeq .L1769
.L1738:
	move.l 40(%a4),%a0
	tst.l %a0
	jeq .L1593
	moveq #2,%d0
	cmp.l %a0,%d0
	jcc .L1597
	move.l 36(%a4),%d3
	move.l %d3,%a1
	clr.l %d1
	move.b (%a1),%d1
	subq.l #1,%d1
	clr.l %d0
	move.b 2(%a1),%d0
	sub.l %d0,%d1
	add.l %a5,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #4,%d0
	clr.l %d4
	move.b 1(%a1),%d4
	move.l %d4,%d1
	lsl.l #4,%d1
	add.l %d4,%d1
	lsl.l #2,%d1
	move.l 44(%a4),%a1
	addq.l #4,%a1
	add.l %a1,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L1479
	sub.l %d0,%a0
	cmp.w #399,%a0
	jls .L1479
	add.l %d0,%d3
	jsr (%a6)
	move.l 32(%a4),%a3
	pea 400.w
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	jsr memcpy
	move.l %a3,%d3
	add.l #400,%d3
	move.l %a3,132(%sp)
	clr.l 136(%sp)
	move.l %d3,140(%sp)
	moveq #2,%d0
	move.l %d0,144(%sp)
	moveq #20,%d1
	move.l %d1,148(%sp)
	jsr (%a6)
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d4
	move.l %d4,14676036
	move.w #16,14676068
	move.w #16,14676066
	move.w #16,14676064
	clr.w 14676070
	move.l %a3,%d4
	addq.l #8,%d4
	move.l %a3,%d5
	addq.l #4,%d5
	jsr (%a6)
	move.l #14676048,%a0
	move.l %a3,(%a0)
	move.l #14676044,%a1
	move.l %d5,(%a1)
	move.l #14676040,%a0
	move.l %d4,(%a0)
	move.l #14676052,%a1
	move.l %d3,(%a1)
	move.w #1282,14676056
	jsr (%a6)
	lea (12,%a3),%a0
	move.l #14676048,%a1
	move.l %a0,(%a1)
	lea (16,%a3),%a3
	move.l #14676044,%a0
	move.l %a3,(%a0)
	clr.w 14676064
	move.l #14676040,%a1
	move.l %d3,(%a1)
	move.l #14676052,%a0
	move.l %d3,(%a0)
	move.w #1282,14676056
	move.w %d7,%d0
	subq.w #5,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	pea 6.w
	pea 140(%sp)
	pea 12(%a4)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw
	jsr (%a6)
	move.l 32(%a4),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	lea (36,%sp),%sp
	move.l %d6,(%sp)
	move.l 50(%sp),-(%sp)
	pea 304.w
	pea 12.w
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d3,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	lea (32,%sp),%sp
	addq.b #4,%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d7,-(%sp)
	pea 16.w
	pea 12.w
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1595
.L1424:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 66(%sp),-(%sp)
	clr.l %d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1770
	move.b %d4,%d5
	addq.b #1,%d5
	move.b %d5,78(%sp)
	and.l #255,%d4
	move.l %d4,74(%sp)
	lea (10,%a3),%a3
	moveq #3,%d2
	move.w #3,%a5
	clr.b %d7
	move.l %a5,46(%sp)
	move.l %d6,%a5
.L1428:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcc .L1632
.L1771:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),50(%sp)
	move.l -6(%a3),%d6
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d6
	jne .L1548
	tst.b %d0
	jne .L1549
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b %d7
.L1547:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jne .L1559
.L1560:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jeq .L1423
.L1751:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcs .L1771
.L1632:
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.l %d6
	moveq #1,%d3
	move.l %d3,50(%sp)
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1560
.L1559:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1559
	bfextu %d3{#15:#9},%d3
	move.l %d1,%d5
	lsl.l #2,%d5
	add.l %d1,%d5
	lsl.l #3,%d5
	sub.l %d1,%d5
	lsl.l #3,%d5
	add.l %d1,%d5
	add.l %d5,%d3
	cmp.l 66(%sp),%d3
	jhi .L1560
	move.l %d0,(%a1)
	tst.b %d7
	jeq .L1562
	moveq #5,%d4
.L1562:
	and.l #255,%d4
	move.l %d4,70(%sp)
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a4),58(%sp)
	move.l 24(%a4),%d5
	move.l 58(%sp),%d3
	muls.l %d5,%d3
	move.w %d3,%d0
	add.w #-38,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1572
	jsr (%a6)
	move.l 32(%a4),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	move.l %d6,-(%sp)
	move.l 66(%sp),-(%sp)
	pea 320.w
	pea 6.w
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d3,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	lea (44,%sp),%sp
	move.l 70(%sp),-(%sp)
	move.l 50(%sp),-(%sp)
	clr.l -(%sp)
	pea 12.w
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1779:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jne .L1751
	jra .L1423
.L1548:
	move.l 50(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1550
	tst.b %d0
	jeq .L1772
	cmp.b #3,62(%sp)
	jeq .L1773
	cmp.l 54(%sp),%d1
	jcs .L1565
	clr.l %d0
	clr.b %d7
.L1556:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1558:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1558
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1557:
	moveq #4,%d4
.L1775:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1560
	jra .L1559
.L1549:
	cmp.b #3,62(%sp)
	jeq .L1774
	cmp.l 54(%sp),%d1
	jcs .L1565
	move.l #-1073741824,%d0
	clr.b %d7
	moveq #4,%d4
	jra .L1775
.L1603:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1416
.L1602:
	move.w #3,%a2
	jra .L1416
.L1766:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1605
	jra .L1767
.L1759:
	move.l %a3,%a0
	lea (%a3,%d7.l),%a1
	move.l %d7,%d0
.L1432:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1432
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1433
	jra .L1434
.L1770:
	moveq #6,%d7
	move.l %d7,54(%sp)
	move.b %d4,%d5
	addq.b #1,%d5
	move.b %d5,78(%sp)
	and.l #255,%d4
	move.l %d4,74(%sp)
	lea (10,%a3),%a3
	moveq #3,%d2
	move.w #3,%a5
	clr.b %d7
	move.l %a5,46(%sp)
	move.l %d6,%a5
	jra .L1428
.L1773:
	cmp.l 74(%sp),%a0
	jeq .L1776
.L1564:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1567
	move.l %d1,%d3
.L1567:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1568:
	cmp.l %d1,%d3
	jeq .L1748
	cmp.l %d1,%a5
	jeq .L1593
	move.l 4(%a1),%d0
	jeq .L1747
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1748
.L1570:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1568
	move.l #536870912,%d0
	moveq #1,%d7
.L1555:
	tst.l %d6
	jne .L1556
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1775
.L1769:
	jsr (%a6)
	move.l 32(%a4),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	move.l %d6,-(%sp)
	move.l 62(%sp),-(%sp)
	pea 320.w
	pea 6.w
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d3,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	move.l 28(%a4),%d5
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d4
	extb.l %d4
	move.l %d0,%d2
	lsr.l #4,%d2
	move.w %d5,%d1
	moveq #15,%d6
	lsr.w %d6,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	sub.w %d4,%d2
	cmp.w %d2,%d1
	jlt .L1777
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jgt .L1778
.L1591:
	tst.w %d2
	jle .L1595
	cmp.w #3,%d0
	jle .L1595
	move.l 12(%a4),70(%sp)
	move.l 24(%a4),46(%sp)
	move.l 46(%sp),%d4
	muls.l %d5,%d4
	move.l %d4,%a3
	move.w %d2,%d4
	lsl.w #1,%d4
	move.w %a3,%a0
	sub.w %d4,%a0
	move.w %a0,62(%sp)
	jsr (%a6)
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %d4,%d0
	move.w %d0,14676068
	move.w 62(%sp),14676064
	move.w 62(%sp),14676070
	tst.l 46(%sp)
	jeq .L1595
	move.l %a3,%d4
	add.l %d4,%d4
	add.l %a3,%d4
	add.l 70(%sp),%d4
	move.w %d6,%d0
	lsl.w #6,%d0
	add.w #-192,%d0
	or.w %d2,%d0
	move.w %d0,%a3
	clr.l %d6
.L1599:
	move.l %d6,%d2
	jsr (%a6)
	and.l #6,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L1645
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1599
	jra .L1595
.L1572:
	muls.l 46(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,82(%sp)
	move.l 58(%sp),%d6
.L1573:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1641
	move.w #778,%d0
.L1574:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1573
	move.l 82(%sp),%d6
	jsr (%a6)
	move.l 32(%a4),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	move.l %d6,-(%sp)
	move.l 66(%sp),-(%sp)
	pea 320.w
	pea 6.w
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d3,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	lea (44,%sp),%sp
	move.l 70(%sp),-(%sp)
	move.l 50(%sp),-(%sp)
	clr.l -(%sp)
	pea 12.w
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1779
.L1774:
	cmp.l 74(%sp),%a0
	jne .L1564
	move.l #-536870912,%d0
	moveq #1,%d7
	moveq #4,%d4
	jra .L1775
.L1464:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1464
	bfextu %d5{#15:#9},%d1
	move.l %d0,%d5
	lsl.l #2,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 66(%sp),%d1
	jhi .L1481
	move.l %d3,(%a3)
	move.w %d2,%d1
	and.w #7,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	sub.w %d1,%d0
	lsl.w #1,%d0
	move.w %d0,70(%sp)
	add.w #57,%d0
	move.l %d2,%d1
	lsr.l #3,%d1
	neg.w %d1
	and.w #30,%d1
	move.w %d1,74(%sp)
	clr.l %d1
	move.w %d0,%d1
	move.w 74(%sp),%a0
	lea (12,%a0),%a0
	clr.l %d3
	move.w %a0,%d3
	move.l %d3,108(%sp)
	bfextu %d0{#16:#12},%d5
	moveq #28,%d6
	add.l %d6,%d1
	move.l %d1,%d3
	lsr.l #4,%d3
	sub.l %d5,%d3
	addq.l #1,%d3
	and.l #15,%d0
	moveq #0,%d6
	not.w %d6
	lsr.l %d0,%d6
	swap %d6
	clr.w %d6
	and.l #15,%d1
	move.l #-32768,%d0
	asr.l %d1,%d0
	or.w %d0,%d6
	move.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,96(%sp)
	tst.b %d7
	jeq .L1465
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	move.l %d6,14676036
	move.l 54(%sp),%a0
	move.l 28(%a0),%d7
	move.l 24(%a0),%d6
	move.l %d7,%d1
	muls.l %d6,%d1
	move.l %d1,%d0
	sub.l 96(%sp),%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d6
	jne .L1466
.L1475:
	move.w 70(%sp),%d3
	add.w #58,%d3
	clr.l %d4
	move.w %d3,%d4
	bfextu %d3{#16:#12},%d7
	moveq #26,%d0
	add.l %d0,%d4
	move.l %d4,%d5
	lsr.l #4,%d5
	sub.l %d7,%d5
	addq.l #1,%d5
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	and.l #14,%d3
	moveq #0,%d0
	not.w %d0
	lsr.l %d3,%d0
	swap %d0
	clr.w %d0
	and.l #14,%d4
	move.l #-32768,%d1
	asr.l %d4,%d1
	and.l #65534,%d1
	or.l %d1,%d0
	move.l %d0,14676036
	move.l 54(%sp),%a0
	move.l 28(%a0),%a4
	move.l 24(%a0),%d6
	move.l %a4,%d1
	muls.l %d6,%d1
	move.l %d5,%d3
	add.l %d3,%d3
	move.l %d1,%d0
	sub.l %d3,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d6
	jne .L1780
.L1467:
	cmp.l 58(%sp),%d2
	jcc .L1481
	move.l 54(%sp),%a1
	move.l 36(%a1),%d3
	move.l 40(%a1),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1478
	move.l %d3,%a0
	clr.l %d4
	move.b 1(%a0),%d4
	move.l %d4,%d0
	lsl.l #4,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	move.l %d0,%a0
	add.l 44(%a1),%a0
	move.l %a5,%d0
	add.l %d0,%d0
	add.l %a5,%d0
	lsl.l #3,%d0
	add.l %a5,%d0
	lsl.l #4,%d0
	moveq #4,%d4
	or.l %d4,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jhi .L1479
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1479
	add.l %d0,%d3
	jsr (%a6)
	pea 400.w
	move.l %d3,-(%sp)
	move.l 58(%sp),-(%sp)
	jsr memcpy
	move.l 62(%sp),152(%sp)
	clr.l 156(%sp)
	move.l 58(%sp),160(%sp)
	moveq #2,%d4
	move.l %d4,164(%sp)
	moveq #20,%d5
	move.l %d5,168(%sp)
	jsr (%a6)
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #16,14676068
	move.w #16,14676066
	move.w #16,14676064
	clr.w 14676070
	jsr (%a6)
	move.l #14676048,%a0
	move.l 62(%sp),(%a0)
	move.l #14676044,%a1
	move.l 104(%sp),(%a1)
	move.l #14676040,%a5
	move.l 100(%sp),(%a5)
	move.l #14676052,%a4
	move.l 58(%sp),(%a4)
	move.w #1282,14676056
	jsr (%a6)
	move.l #14676048,%a0
	move.l 112(%sp),(%a0)
	move.l #14676044,%a1
	move.l 116(%sp),(%a1)
	clr.w 14676064
	move.l 58(%sp),(%a5)
	move.l 58(%sp),(%a4)
	move.w #1282,14676056
	move.w 86(%sp),%d0
	add.w #16,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w 86(%sp),%d0
	add.w #61,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	pea 160(%sp)
	move.l 78(%sp),%a0
	pea 12(%a0)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1454
	jra .L1423
.L1780:
	move.w 74(%sp),%d0
	add.w #13,%d0
	and.l #65535,%d0
	muls.l %d1,%d0
	move.l 54(%sp),%a0
	add.l 12(%a0),%d0
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d0,%d3
	or.w #1728,%d5
	clr.l %d4
.L1476:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jne .L1613
.L1781:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jeq .L1467
.L1752:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jeq .L1781
.L1613:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jne .L1752
	jra .L1467
.L1466:
	move.l 108(%sp),%d0
	muls.l %d1,%d0
	move.l 54(%sp),%a1
	add.l 12(%a1),%d0
	move.l %d5,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	or.w #1856,%d3
	clr.l %d5
.L1473:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1612
.L1782:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1475
.L1753:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1782
.L1612:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1753
	jra .L1475
.L1584:
	muls.l %d7,%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,62(%sp)
.L1587:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr (%a6)
	tst.b %d2
	jeq .L1643
	bftst %d6{#29:#3}
	jne .L1643
	move.w #1018,%d0
.L1588:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jne .L1587
	move.l 62(%sp),%d6
	tst.l %a5
	jne .L1738
	jra .L1769
.L1760:
	move.l %d0,180(%a4)
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d6
	move.l %d6,14676036
	move.l 28(%a4),%d6
	move.l 24(%a4),%d5
	move.l %d6,%d0
	muls.l %d5,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1436
.L1440:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1783
	move.l #320,%d1
	sub.l %d0,%d1
	lsr.l #1,%d1
	moveq #15,%d3
	not.b %d3
	and.l %d1,%d3
	moveq #15,%d5
	and.l %d1,%d5
	move.l #320,%d6
	sub.l %d3,%d6
	jsr (%a6)
	move.l 32(%a4),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	move.l %d5,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	lea (44,%sp),%sp
	pea 5.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 12.w
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d2,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1795:
	move.l 14(%a5),%a3
	move.l 18(%a5),54(%sp)
	move.l 22(%a5),100(%sp)
	move.l 26(%a5),70(%sp)
	move.l 30(%a5),104(%sp)
	move.l 34(%a5),74(%sp)
	move.l 38(%a5),96(%sp)
	move.l 42(%a5),88(%sp)
	cmp.b #1,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,46(%sp)
	clr.l %d3
	move.b %d4,%d3
	move.l %d3,112(%sp)
	tst.b %d4
	seq %d2
	neg.b %d2
	and.b %d0,%d2
	move.l %d2,%d5
	moveq #29,%d6
	lsl.l %d6,%d5
	tst.b 50(%sp)
	jeq .L1784
.L1441:
	tst.b 92(%sp)
	seq %d3
	neg.b %d3
	tst.l 54(%sp)
	jne .L1443
	clr.l %d6
	jra .L1444
.L1609:
	move.l #-2147483648,%d3
	sub.l %a5,%a5
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1481
	jra .L1464
.L1765:
	tst.b %d7
	jeq .L1785
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1460
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1481
	jra .L1464
.L1610:
	move.l #256,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1455
.L1785:
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1786
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1481
	jra .L1464
.L1465:
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	move.l %d6,14676036
	move.l 54(%sp),%a1
	move.l 28(%a1),%a4
	move.l 24(%a1),%d7
	move.l %a4,%d0
	muls.l %d7,%d0
	move.l %d0,%d1
	sub.l 96(%sp),%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d7
	jeq .L1467
	muls.l 108(%sp),%d0
	move.l 54(%sp),%a0
	add.l 12(%a0),%d0
	add.l %d5,%d5
	add.l %d0,%d5
	or.w #1856,%d3
	move.w %d3,96(%sp)
	clr.l %d6
	move.l %d2,108(%sp)
	move.w 96(%sp),%d2
.L1471:
	jsr (%a6)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1611
	move.w #778,%d0
.L1472:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a4,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1471
	move.l 108(%sp),%d2
	jra .L1467
.L1611:
	move.w #1018,%d0
	jra .L1472
.L1641:
	move.w #1018,%d0
	jra .L1574
.L1643:
	move.w #778,%d0
	jra .L1588
.L1748:
	clr.l %d0
.L1747:
	clr.b %d7
	jra .L1555
.L1768:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1581:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1577
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1581
	jra .L1577
.L1565:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1569:
	move.l 4(%a0),%d0
	jeq .L1747
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1748
	cmp.l %d1,%d3
	jeq .L1748
	lea (10,%a0),%a0
	cmp.l %d1,%a5
	jeq .L1593
	addq.l #1,%d1
	jra .L1569
.L1511:
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1787
.L1518:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jeq .L1626
	clr.b %d3
.L1532:
	move.l 96(%sp),%a0
	move.l 88(%sp),%a1
	add.l %a0,%a1
	move.l 88(%sp),%d0
.L1534:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1533
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1534
	jra .L1533
.L1491:
	move.l %d2,%d3
	moveq #29,%d6
	lsl.l %d6,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1788
.L1498:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jeq .L1511
	clr.b %d6
.L1512:
	move.l 104(%sp),%a0
	move.l 74(%sp),%a1
	add.l %a0,%a1
	move.l 74(%sp),%d0
.L1514:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1513
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1514
	jra .L1513
.L1442:
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1789
.L1449:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jeq .L1491
	clr.b %d6
.L1492:
	move.l 100(%sp),%a0
	move.l 70(%sp),%a1
	add.l %a0,%a1
	move.l 70(%sp),%d0
.L1494:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1493
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1494
	jra .L1493
.L1772:
	move.l %a1,%a0
	add.l %d6,%a1
	move.l %d6,%d0
.L1552:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1552
	bset #31,%d0
	moveq #3,%d4
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1560
	jra .L1559
.L1460:
	or.w #768,%d3
.L1462:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1790:
	cmp.l (%a3),%d3
	jeq .L1481
	jra .L1464
.L1786:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1790
.L1550:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1553:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1553
	move.l %d7,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1791
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1775
.L1628:
	clr.l %d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jne .L1535
	jra .L1536
.L1622:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1519
	jra .L1520
.L1626:
	clr.l %d0
	clr.l %d1
	clr.b %d3
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jne .L1535
	jra .L1536
.L1617:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1499
	jra .L1500
.L1607:
	clr.l %d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1450
	jra .L1451
.L1778:
	moveq #15,%d6
	jra .L1591
.L1777:
	move.w %d1,%d2
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jle .L1591
	jra .L1778
.L1776:
	move.l #536870912,%d0
	moveq #1,%d7
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
	jra .L1558
.L1761:
	addq.b #1,%d2
	move.w %d2,%a5
	move.b #4,108(%sp)
	jra .L1452
.L1764:
	addq.b #1,%d2
	move.w #4,%a3
	jra .L1537
.L1763:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1521
.L1762:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1501
.L1788:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1499
	jra .L1792
.L1789:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1450
	jra .L1793
.L1787:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1519
	jra .L1794
.L1791:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d4
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1560
	jra .L1559
.L1783:
	move.l #320,%d6
	clr.l %d5
	clr.l %d3
	jsr (%a6)
	move.l 32(%a4),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	move.l %d6,-(%sp)
	move.l %d5,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	lea (44,%sp),%sp
	pea 5.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 12.w
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,-(%sp)
	pea 44.w
	move.l %d2,-(%sp)
	pea 12(%a4)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1795
.L1436:
	move.l 12(%a4),%d2
	clr.l %d3
.L1439:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1440
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1439
	jra .L1440
.L1614:
	move.w #1018,%d0
	jra .L1487
.L1619:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1506
	jra .L1508
.L1624:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1526
	jra .L1528
.L1630:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1542
	jra .L1544
.L1631:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1545
	jra .L1536
.L1615:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1489
	jra .L1451
.L1620:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1509
	jra .L1500
.L1625:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1529
	jra .L1520
.L1645:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1599
	jra .L1595
.L1479:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1478:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1597:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1593:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1797:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1798
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	clr.w (%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1798
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1798
	lea 8(%a3,%d0.l),%a0
	move.w #184,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1798
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1798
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
	jcc .L1798
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1798
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1798
	lea 28(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (17,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 32(%a3,%d0.l),%a1
	move.w %d3,(%a1)
	lea (19,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 36(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (21,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 40(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (23,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 44(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (25,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 48(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (27,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 52(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (29,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 56(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (31,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 60(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (33,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 64(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (35,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 68(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (37,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 72(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (39,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 76(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (41,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1798
	lea 80(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (43,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1798
	lea 84(%a3,%d0.l),%a0
	move.w #528,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1798:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_Csh31Sm7PN0ZH_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_Csh31Sm7PN0ZH_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_Csh31Sm7PN0ZH_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0,%a0
.L1806:
.L1807:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1807
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1810
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1810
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
	lea f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1810
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1810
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
.L1810:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_Csh31Sm7PN0ZH_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_Csh31Sm7PN0ZH_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsjMaz31S5TYM_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsjMaz31S5TYM_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsjMaz31S5TYM_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1815:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1816
	move.b 2(%a1),%d0
	jeq .L1814
	clr.l %d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	clr.l %d0
.L1819:
	cmp.l %a3,%a0
	jhi .L1841
	jeq .L1821
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1823
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1821
	cmp.b #63,%d1
	jhi .L1826
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1826
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1823
	cmp.b %d3,%d1
	jeq .L1823
.L1826:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1819
	clr.b %d0
.L1817:
.L1814:
	movem.l (%sp)+,#7180
	rts
.L1823:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1814
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1821:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1841:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1816:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsjMaz31S5TYM_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsjMaz31S5TYM_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask:
	subq.l #8,%sp
	movem.l #15906,-(%sp)
	move.l 40(%sp),%a2
.L1843:
	move.l 42(%a2),%d5
	move.l 50(%a2),%d1
	bftst %d1{#23:#9}
	sne %d3
	extb.l %d3
	move.l %d1,%d4
	moveq #9,%d0
	lsr.l %d0,%d4
	move.l %d5,%d0
	mulu.l #3123612579,%d2:%d0
	lsr.l #3,%d2
	move.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	sub.l %d2,%d0
	move.l %d5,%a0
	sub.l %d0,%a0
	moveq #11,%d0
	sub.l %a0,%d0
	sub.l %d3,%d4
	cmp.l %d4,%d0
	jcc .L1844
	move.l %d0,%d4
.L1844:
	move.l %d4,46(%a2)
	move.l %d4,%d6
	moveq #9,%d0
	lsl.l %d0,%d6
	move.l %d1,%d0
	cmp.l %d1,%d6
	jcc .L1845
	move.l %d6,%d0
.L1845:
	move.l %d0,54(%a2)
	sub.l %d0,%d1
	move.l %d1,50(%a2)
	tst.l %d4
	jeq .L1846
	move.l 58(%a2),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcs .L1847
	move.l 44(%sp),%a0
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L1863
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 44(%sp),%a0
	move.l 2(%a0,%d0.l),28(%sp)
	jne .L1864
	clr.b %d0
.L1850:
	move.l 44(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
.L1846:
	add.l %d4,%d5
	move.l %d5,42(%a2)
	movem.l (%sp)+,#17532
	addq.l #8,%sp
	rts
.L1864:
	eor.w #1,%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 48(%sp),%a0
	move.l (%a0,%d1.l),32(%sp)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	move.l %d5,%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1852
	move.l 32(%sp),%d2
	add.l #512,%d2
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	move.l %d6,%d3
	jsr -42(%a6)
	cmp.l %d6,%d0
	jeq .L1854
.L1852:
	moveq #3,%d0
	move.l 44(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1846
.L1854:
	st %d0
	move.l 44(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1846
.L1847:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1863:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask, .-f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsjMaz31S5TYM_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsjMaz31S5TYM_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsjMaz31S5TYM_10amiga_game:
	lea (-40,%sp),%sp
	movem.l #15878,-(%sp)
	move.l 72(%sp),%a5
.L1866:
	move.b 137(%a5),%d1
	cmp.b #7,%d1
	jhi .L1867
	clr.l %d2
	move.b %d1,%d2
	lsl.l #2,%d2
	move.l 76(%sp),%a0
	tst.l 2(%a0,%d2.l)
	jne .L1908
.L1867:
	cmp.w #2,(%a5)
	jeq .L1893
.L1911:
	lea (128,%a5),%a0
	move.l %a0,38(%sp)
	move.l 66(%a5),34(%sp)
	move.l 62(%a5),%d6
	move.l 34(%sp),%d5
	sub.l %d6,%d5
	move.l 46(%a5),%d3
	seq %d1
	neg.b %d1
	move.l 58(%a5),%d4
	cmp.l #511,%d5
	jhi .L1869
	tst.b %d1
	jne .L1869
	move.b 70(%a5),%d0
	and.b #1,%d0
	cmp.l 34(%sp),%d6
	sne %d2
	extb.l %d2
	and.l %d0,%d2
	btst #0,%d2
	jeq .L1870
.L1869:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcs .L1871
	ext.l %d4
	lsl.l #2,%d4
	move.l 38(%sp),%a0
	move.l (%a0,%d4.l),%a6
	add.l %d6,%a6
	move.l %d5,%d3
	cmp.l 80(%sp),%d5
	jhi .L1909
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 80(%sp),%d5
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jeq .L1910
.L1873:
	move.l 38(%a5),%d0
	move.l %d3,%d4
	add.l %d0,%d4
	cmp.l %d0,%d4
	jcs .L1891
	cmp.l %a0,%d4
	jls .L1889
.L1891:
	move.w #768,%d0
.L1881:
	move.w #2,(%a5)
.L1865:
	movem.l (%sp)+,#24700
	lea (40,%sp),%sp
	rts
.L1909:
	move.l 80(%sp),%d3
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 80(%sp),%d5
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jne .L1873
	jra .L1910
.L1908:
	move.b %d1,34(%a0)
	cmp.w #2,(%a5)
	jne .L1911
.L1893:
	move.w #-255,%d0
.L1868:
	movem.l (%sp)+,#24700
	lea (40,%sp),%sp
	rts
.L1870:
	moveq #1,%d0
	sub.l %d4,%d0
	move.l %d0,42(%sp)
	moveq #1,%d1
	cmp.l %d4,%d1
	jcs .L1875
	move.w 44(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 38(%sp),%a0
	move.l (%a0,%d0.l),46(%sp)
	clr.l 46(%a5)
	move.b 28(%a5),%d0
	move.b #-2,28(%a5)
	cmp.b #-2,%d0
	jeq .L1912
.L1876:
	cmp.b #-1,%d0
	jeq .L1877
	move.l 76(%sp),%a0
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L1878
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 2(%a0,%d0.l),30(%sp)
	jne .L1913
	clr.w %d0
	move.b 25(%a5),%d0
	or.w #512,%d0
	move.w #2,(%a5)
	jra .L1865
.L1910:
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	move.l %a1,-(%sp)
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	lea (86,%sp),%a0
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,63(%sp)
	jeq .L1891
	move.l 64(%sp),%d3
	move.l 62(%a5),%d6
.L1892:
	add.l %d3,%d6
	move.l %d6,62(%a5)
	tst.b %d2
	jne .L1894
.L1888:
	move.w #-256,%d0
.L1914:
	movem.l (%sp)+,#24700
	lea (40,%sp),%sp
	rts
.L1889:
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l %d4,38(%a5)
	lea (12,%sp),%sp
	add.l %d3,%d6
	move.l %d6,62(%a5)
	tst.b %d2
	jeq .L1888
	jra .L1894
.L1912:
	move.l 76(%sp),%a0
	move.b (%a0),%d0
	jra .L1876
.L1894:
	move.w #-255,%d0
	move.w #2,(%a5)
	jra .L1865
.L1913:
	move.l 46(%sp),%a0
	lea (512,%a0),%a0
	move.l %a0,58(%sp)
	move.l %d3,%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	move.l %d0,50(%sp)
	move.l 42(%a5),%d0
	sub.l %d3,%d0
	lsl.l %d1,%d0
	move.l %d0,54(%sp)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l %d0,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1885
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 58(%sp),%d2
	move.l 50(%sp),%d3
	jsr -42(%a6)
	cmp.l 50(%sp),%d0
	jne .L1885
.L1877:
	move.l %d6,%d2
	add.l #512,%d2
	sub.l 34(%sp),%d2
	ext.l %d4
	lsl.l #2,%d4
	move.l 38(%sp),%a0
	add.l (%a0,%d4.l),%d6
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l 54(%sp),%a0
	pea (%a0,%d2.l)
	jsr memcpy
	move.l %d2,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 54(%sp),58(%a5)
	move.l 50(%sp),-(%sp)
	move.l 92(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	move.w #-256,%d0
	jra .L1914
.L1885:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 54(%sp),%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1883
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 58(%sp),%d2
	move.l 50(%sp),%d3
	jsr -42(%a6)
	cmp.l 50(%sp),%d0
	jeq .L1877
.L1883:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 54(%sp),%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1891
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 58(%sp),%d2
	move.l 50(%sp),%d3
	jsr -42(%a6)
	cmp.l %d3,%d0
	jeq .L1877
	move.w #768,%d0
	jra .L1881
.L1878:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1875:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1871:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsjMaz31S5TYM_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsjMaz31S5TYM_10amiga_game
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1916:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsjMaz31S5TYM_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jeq .L1926
	move.b %d0,7(%sp)
.L1920:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1918:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1926:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1922
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1921
	move.b #1,403(%a0,%d0.l)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1918
.L1922:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1921:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_10_llvm_8376275219768997586
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586
	.section	.text.f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game, @function
f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game:
	movem.l #14338,-(%sp)
	move.l 20(%sp),%a0
.L1928:
	cmp.l #511,28(%sp)
	jls .L1929
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L1930
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 2(%a0,%d0.l),%d4
	jne .L1942
	move.l #65791,%d0
	moveq #1,%d1
.L1931:
	move.w %d1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+6
.L1927:
	movem.l (%sp)+,#16412
	rts
.L1942:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d4,%d1
	move.l #1024,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1934
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a1
	move.l (%a1),%a6
	move.l %d4,%d1
	move.l 24(%sp),%d2
	move.l #512,%d3
	jsr -42(%a6)
	cmp.l %d0,%d3
	jeq .L1943
.L1934:
	move.l #66559,%d0
	moveq #3,%d1
	move.w %d1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+6
	jra .L1927
.L1943:
	clr.w g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+6
	move.w 34(%sp),%a0
	move.l 24(%sp),%a1
	clr.l %d0
	move.b (%a1),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 1(%a1),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a1),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a1),%d0
	cmp.l #1195462228,%d0
	jeq .L1944
.L1936:
	move.w #-1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+12
	clr.l %d0
.L1937:
	movem.l (%sp)+,#16412
	rts
.L1944:
	move.l 24(%sp),%a1
	clr.l %d0
	move.b 4(%a1),%d0
	lsl.l #8,%d0
	or.b 5(%a1),%d0
	cmp.w #3,%d0
	jne .L1936
	move.b 7(%a1),%d2
	clr.l %d1
	move.b %d2,%d1
	lsl.l #8,%d1
	or.b 8(%a1),%d1
	ror.w #8,%d1
	clr.l %d0
	move.b 12(%a1),%d0
	moveq #24,%d3
	lsl.l %d3,%d0
	clr.l %d3
	move.b 13(%a1),%d3
	swap %d3
	clr.w %d3
	or.l %d0,%d3
	clr.l %d0
	move.b 14(%a1),%d0
	lsl.l #8,%d0
	or.l %d3,%d0
	or.b 15(%a1),%d0
	move.w %d1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+10
	move.w 34(%sp),g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+12
	cmp.l 32(%sp),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	lsl.l #8,%d0
	or.b %d2,%d0
	movem.l (%sp)+,#16412
	rts
.L1930:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1929:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_7_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game, .-f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game
	.section	.text.f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game, @function
f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a0
.L1946:
	moveq #3,%d0
	cmp.l 28(%sp),%d0
	jcc .L1947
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
	jeq .L1961
.L1956:
	move.l 20(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1951:
.L1961:
	move.l 28(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L1962
.L1949:
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L1956
	moveq #11,%d0
	cmp.l 28(%sp),%d0
	jcc .L1963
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
	jne .L1956
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.b 7(%a0),%d0
	move.l %d0,12(%sp)
	move.w #32,%a1
	add.l %d0,%a1
	cmp.l 28(%sp),%a1
	jhi .L1956
	tst.l 12(%sp)
	jeq .L1957
	lea (32,%a0),%a1
	move.l 12(%sp),%d0
	add.l %a1,%d0
	move.l %d0,8(%sp)
	move.l #-2128831035,%d0
.L1955:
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
	jne .L1955
.L1954:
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
	jne .L1956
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
.L1957:
	move.l #-2128831035,%d0
	jra .L1954
.L1963:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1947:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_8
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1962:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game, .-f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
.L1965:
	move.w 22(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jeq .L1967
.L1970:
	clr.b %d0
	movem.l (%sp)+,#28
	rts
.L1976:
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jne .L1970
.L1967:
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 900(%a1,%d0.l),%d2
	cmp.l 24(%sp),%d2
	jeq .L1971
	tst.l %d2
	sne %d3
	neg.b %d3
	lea (896,%a1),%a0
	clr.l %d1
.L1968:
	cmp.l (%a0),%d2
	seq %d0
	neg.b %d0
	and.b %d3,%d0
	jne .L1976
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d4
	cmp.l %d1,%d4
	jne .L1968
	movem.l (%sp)+,#28
	rts
.L1971:
	moveq #1,%d0
.L1966:
	movem.l (%sp)+,#28
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred:
	subq.l #4,%sp
	movem.l #14384,-(%sp)
	move.l 32(%sp),%d4
.L1978:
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
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a3
.L1979:
	cmp.l %d2,%d4
	jeq .L1982
	tst.l (%a2)
	jne .L1990
.L1982:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1979
.L1991:
	clr.b %d3
.L1981:
.L1977:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L1990:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L1982
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1977
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1979
	jra .L1991
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed:
	subq.l #4,%sp
	movem.l #15420,-(%sp)
	move.l 40(%sp),%a3
	move.l 44(%sp),%d4
	move.b 51(%sp),%d3
.L1993:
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
	jhi .L1994
	tst.b %d0
	jeq .L1995
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1997:
	cmp.b 12(%a0),%d3
	jeq .L1998
.L1999:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L1997
.L1995:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	clr.l %d2
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a5
.L2001:
	cmp.l %d2,%d4
	jeq .L2003
	tst.l (%a2)
	jeq .L2003
	cmp.b #1,12(%a2)
	jeq .L2004
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2003
.L2004:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2003
	cmp.b 35(%sp),%d3
	jeq .L2024
.L2005:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L1992
.L2003:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2001
	clr.b %d0
.L1992:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1998:
	cmp.l 4(%a0),%d5
	jeq .L1999
	moveq #1,%d0
.L2000:
.L2025:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2024:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2005
	cmp.b #7,%d0
	jeq .L2005
	moveq #1,%d0
	jra .L2025
.L1994:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2027:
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
	move.w .L2030(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&10
.L2030:
	.word .L2058-.L2030
	.word .L2038-.L2030
	.word .L2037-.L2030
	.word .L2036-.L2030
	.word .L2035-.L2030
	.word .L2034-.L2030
	.word .L2056-.L2030
	.word .L2032-.L2030
	.word .L2031-.L2030
	.word .L2029-.L2030
.L2050:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2032:
	tst.l %a1
	sne %d2
	neg.b %d2
	move.b %d2,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d1
.L2046:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	move.b 8(%sp),%d2
	and.b %d0,%d2
	jne .L2072
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2046
.L2058:
	moveq #1,%d0
.L2039:
.L2026:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2056:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2031:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2034:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2029:
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2038:
	tst.l %a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2037:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2073
	tst.b %d0
	jeq .L2058
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2045:
	cmp.l (%a0),%a1
	jeq .L2056
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2045
	moveq #1,%d0
	jra .L2026
.L2036:
	cmp.w #2,(%a2)
	jeq .L2058
	cmp.l 20(%a2),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2035:
	cmp.b #2,59(%a2)
	jeq .L2058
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
.L2072:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2074
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2050
	jhi .L2051
	cmp.b #2,%d1
	jeq .L2026
.L2048:
	move.b %d2,%d0
.L2075:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2051:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2048
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2074:
	clr.b %d2
	move.b %d2,%d0
	jra .L2075
.L2073:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action:
	subq.l #8,%sp
	movem.l #52,-(%sp)
	move.l 24(%sp),%a2
.L2077:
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
.L2078:
	move.l (%a0),%d0
	jeq .L2079
	cmp.l %d1,%d0
	jeq .L2079
	cmp.b #1,12(%a0)
	jeq .L2099
.L2079:
	addq.l #1,%a5
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %a5,%d0
	jne .L2078
.L2089:
	sub.l %a5,%a5
.L2080:
	move.b 2245(%a2),%d1
	cmp.b #7,%d1
	jhi .L2083
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2091
	move.l 24(%a0),%d0
	cmp.l %a5,%d0
	jeq .L2084
	tst.l %d0
	jeq .L2084
.L2091:
	lea (18,%sp),%a0
.L2084:
	move.w #2,(%a0)
	movem.l (%sp)+,#11264
	addq.l #8,%sp
	rts
.L2099:
	move.l %d1,-(%sp)
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2089
	move.w %a5,%a5
	move.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	add.l %d0,%d0
	move.l 896(%a2,%d0.l),%a5
	tst.l %a5
	jeq .L2080
	clr.l 14(%sp)
.L2082:
	move.l 14(%sp),%d0
	cmp.l 28(%sp),%d0
	jeq .L2086
	cmp.l (%a3),%a5
	jeq .L2087
.L2086:
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2082
	jra .L2080
.L2087:
	move.l 14(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2082
	jra .L2080
.L2083:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_32
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d1
.L2101:
	moveq #23,%d0
	cmp.l %d1,%d0
	jcc .L2107
	clr.l %d0
	move.b 22(%a0),%d0
	lsl.l #8,%d0
	or.b 23(%a0),%d0
	clr.l %d2
	move.b 19(%sp),%d2
	lsl.l #2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2104
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L2104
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
.L2107:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2104:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a2
	move.l 20(%sp),%a0
	move.l 24(%sp),%d1
.L2109:
	moveq #17,%d0
	cmp.l %d1,%d0
	jcc .L2115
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
	jhi .L2112
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2112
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
.L2115:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2112:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining:
	subq.l #8,%sp
	movem.l #15924,-(%sp)
	move.l %a0,%a3
	move.l 44(%sp),%a5
	move.l 48(%sp),%d4
.L2117:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2118
	move.b 1(%a5),%d3
	jne .L2128
	clr.b %d0
.L2119:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2128:
	clr.l %d6
	move.b %d3,%d6
	clr.l %d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a2
.L2121:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2123
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2121
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2123:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2118:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2130:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2131
	move.b 501(%a0),%d3
	clr.l %d0
	move.b %d3,%d0
	move.l %d0,-(%sp)
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -6(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	cmp.w #-1,-12(%a5)
	jeq .L2138
	move.b -8(%a5),%d0
.L2134:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2131:
	move.l 8(%a5),%a1
	move.l 554(%a1),%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	lea (-10,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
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
.L2138:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2134
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2140:
	clr.l %d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2141
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2142:
	cmp.l %d0,%a1
	jeq .L2153
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2154
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2147
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2147
	cmp.b %d2,%d4
	jeq .L2155
.L2148:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2142
.L2141:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2155:
	clr.l %d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2148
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
.L2154:
	clr.w %d2
	clr.w %d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2147:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2153:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L2157:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2163
	clr.l %d1
	move.b 30(%a0),%d1
	lsl.l #8,%d1
	or.b 31(%a0),%d1
	clr.l %d2
	move.b 19(%sp),%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	jhi .L2160
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2160
	clr.l %d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2163:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2160:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2165:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2166
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2166
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2166:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2171:
	move.l 12(%sp),-(%sp)
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,%a2
	jsr (%a2)
	move.w %d0,%d2
	move.l 16(%sp),-(%sp)
	jsr (%a2)
	move.w %d2,%d1
	add.w #-2048,%d1
	addq.l #8,%sp
	cmp.w #-4097,%d1
	jhi .L2172
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2173:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2174
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2175:
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2174:
	move.w %d0,%d1
	lsl.w #4,%d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2172:
	lsl.w #4,%d2
	jra .L2173
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.w 14(%sp),%a1
.L2179:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2187
	move.b %d0,%d2
	addq.b #1,%d2
.L2183:
	add.b %d1,%d0
	and.l #31,%d0
	move.w %a1,2260(%a0,%d0.l*2)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	rts
.L2187:
	cmp.b #31,%d1
	jhi .L2188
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
.L2188:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object:
	lea (-16,%sp),%sp
	movem.l #16128,-(%sp)
	move.l 44(%sp),%a1
	move.l 48(%sp),%a0
	move.l 52(%sp),%d2
.L2190:
	moveq #27,%d0
	cmp.l %d2,%d0
	jcc .L2196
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
	jhi .L2193
	sub.l %d0,%d2
	moveq #25,%d1
	cmp.l %d2,%d1
	jcc .L2193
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
.L2196:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2193:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.l 16(%sp),%d0
.L2198:
	moveq #29,%d1
	cmp.l %d0,%d1
	jcc .L2204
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
	jhi .L2201
	sub.l %d1,%d0
	moveq #5,%d2
	cmp.l %d0,%d2
	jcc .L2201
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
.L2204:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2201:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
	move.b 15(%sp),%d1
.L2206:
	cmp.b #7,%d1
	jhi .L2207
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2205
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2205
	cmp.b #3,%d1
	jeq .L2214
.L2209:
.L2205:
	moveq #1,%d0
	rts
.L2214:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
.L2207:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2216:
	move.b 2250(%a2),%d4
	clr.l %d2
	move.b %d4,%d2
	jeq .L2217
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,%a4
.L2220:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	clr.l %d0
.L2221:
	cmp.l (%a0),%d1
	jne .L2233
	tst.b %d6
	jne .L2257
.L2233:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2221
.L2234:
	cmp.l %d2,%d3
	jeq .L2217
.L2254:
.L2219:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2220
	pea g_anon_36683225439e53b7ed2c8edfda26a160_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2257:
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
	jne .L2254
.L2217:
	moveq #3,%d6
	cmp.l 2328(%a2),%d6
	jcc .L2222
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2215
	and.l #255,%d3
	move.l %a2,%d5
	add.l #672,%d5
	lsl.l #4,%d2
	add.l %d5,%d2
	lea (16,%a2),%a2
	clr.l %d0
.L2225:
	tst.b %d4
	jne .L2258
	clr.b %d1
.L2226:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2259
	cmp.w #2,(%a2)
	jeq .L2260
	moveq #1,%d1
.L2231:
	cmp.b 72(%a2),%d1
	jeq .L2232
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2232:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2225
.L2215:
	movem.l (%sp)+,#7420
	rts
.L2258:
	move.l %d5,%a0
.L2227:
	btst #0,14(%a0)
	jeq .L2229
	clr.l %d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2261
.L2229:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2227
	clr.b %d1
	jra .L2226
.L2260:
	cmp.b #2,59(%a2)
	jeq .L2231
	move.b 58(%a2),%d1
	jra .L2231
.L2261:
	moveq #2,%d1
	jra .L2226
.L2259:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2222:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%d1
	move.l 20(%sp),%d0
.L2263:
	cmp.l %d0,%d1
	jls .L2264
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L2264
	move.b (%a1,%d0.l),%d3
	move.w %d3,%a0
	move.b (%a1,%d2.l),%d2
	move.l %d0,%d3
	addq.l #2,%d3
	cmp.l %d1,%d3
	jcc .L2264
	addq.l #3,%d0
	cmp.l %d1,%d0
	jcc .L2264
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
.L2264:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on:
	lea (-32,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 86(%sp),72(%sp)
	move.w 90(%sp),74(%sp)
.L2269:
	move.l 80(%sp),%a0
	move.b 32(%a0),67(%sp)
	move.l 4(%a0),%d6
	tst.b 67(%sp)
	jne .L2270
	tst.l %d6
	jeq .L2298
	move.l 80(%sp),%a0
	move.l (%a0),%a2
.L2282:
	move.l 80(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2284
.L2287:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2283:
.L2270:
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
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a5
.L2273:
	move.b 66(%sp),%d3
	addq.b #1,66(%sp)
	cmp.l %a0,%d6
	jls .L2274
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
	jne .L2299
.L2275:
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2273
.L2300:
.L2281:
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
	jeq .L2282
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2299:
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
.L2277:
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
	jeq .L2278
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
	jle .L2279
	cmp.l %a6,%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2278:
	addq.l #4,%d4
	cmp.l %a4,%d3
	jne .L2277
	move.l %d7,%a6
	move.l 68(%sp),%a4
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2273
	jra .L2300
.L2279:
	cmp.l %a6,%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2278
.L2284:
	move.l 80(%sp),%a1
	move.l 24(%a1),%a3
	clr.l %d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a4
	lea f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,%a5
	move.w 72(%sp),%d7
	move.w 74(%sp),%a6
.L2285:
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
	jne .L2301
.L2286:
	addq.l #1,%d2
	addq.l #8,%a3
	cmp.l %d5,%d2
	jeq .L2287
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
	jeq .L2286
.L2301:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2274:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2298:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest:
	lea (-32,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 84(%sp),%a0
	move.l 96(%sp),%a1
	move.w 90(%sp),56(%sp)
	move.w 94(%sp),58(%sp)
.L2303:
	move.l 28(%a0),46(%sp)
	jeq .L2312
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
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a3
.L2305:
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
	jsr f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along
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
	jeq .L2306
	cmp.l 60(%sp),%d2
	jeq .L2327
	jls .L2311
.L2306:
	tst.w 44(%sp)
	jeq .L2315
	cmp.l 50(%sp),%d2
	jeq .L2328
	jcc .L2311
.L2315:
	move.l %d2,50(%sp)
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
.L2309:
.L2311:
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2305
.L2329:
	move.l 80(%sp),%a1
	move.l 50(%sp),2(%a1)
	move.l 64(%sp),6(%a1)
	move.w 70(%sp),10(%a1)
	move.w 68(%sp),12(%a1)
.L2304:
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2327:
	cmp.l 72(%sp),%d6
	jhi .L2306
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2305
	jra .L2329
.L2328:
	cmp.l 64(%sp),%d6
	jcc .L2311
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
	jra .L2311
.L2312:
	clr.w 44(%sp)
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free:
	lea (-212,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 266(%sp),82(%sp)
	move.w 270(%sp),84(%sp)
	move.w 274(%sp),86(%sp)
	move.w 278(%sp),88(%sp)
.L2331:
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
	jlt .L2399
	move.l 66(%sp),%d1
.L2332:
	tst.l 70(%sp)
	jlt .L2400
	move.l 70(%sp),%d0
.L2333:
	move.l %d1,%d7
	cmp.l %d1,%d0
	jls .L2334
	move.l %d0,%d7
.L2334:
	moveq #3,%d1
	cmp.l %d7,%d1
	jcs .L2335
.L2362:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2335:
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
	jeq .L2376
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2338
	move.w %d5,%d0
.L2338:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,58(%sp)
	cmp.w %d3,%d5
	jle .L2339
	move.w %d5,%d3
.L2339:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,92(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2340
	move.w %d4,%d0
.L2340:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,100(%sp)
	cmp.w %d2,%d4
	jle .L2341
	move.w %d4,%d2
.L2341:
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
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a3
	move.l %d7,124(%sp)
	move.l %a6,%a5
	move.l %a2,%a6
.L2342:
	addq.b #1,90(%sp)
	cmp.l %a0,%a6
	jls .L2343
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
	jne .L2401
.L2344:
	move.l 62(%sp),%a0
	add.l 54(%sp),%a0
	move.b 91(%sp),%d4
	cmp.b 90(%sp),%d4
	jne .L2342
	move.l 124(%sp),%d7
	moveq #32,%d0
	cmp.l 96(%sp),%d0
	jcs .L2367
	moveq #1,%d1
	cmp.l 96(%sp),%d1
	jcc .L2362
.L2337:
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
.L2363:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2364:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2370
.L2336:
.L2368:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2370
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2368
.L2370:
	cmp.l %d3,%d1
	jne .L2363
	move.l 128(%sp),%d2
	clr.l %d3
	move.w 98(%sp),%d3
	lsl.l #2,%d3
	add.l %a4,%d3
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a3
	move.l 66(%sp),%a6
	move.l 70(%sp),%d5
	move.l 260(%sp),%d6
	move.w 82(%sp),%a4
	move.w 84(%sp),%a5
.L2365:
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jgt .L2402
.L2366:
	addq.l #4,%a2
	cmp.l %d3,%a2
	jeq .L2362
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jle .L2366
	jra .L2402
.L2400:
	move.l 78(%sp),%d0
	sub.l %a0,%d0
	jra .L2333
.L2399:
	move.l 74(%sp),%d1
	sub.l %a1,%d1
	jra .L2332
.L2376:
	moveq #2,%d0
	move.l %d0,96(%sp)
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
	jra .L2363
.L2401:
	move.w %d0,%d5
	bfextu %d0{#0:#16},%d2
	move.l 62(%sp),%d4
	sub.l %a2,%a2
.L2346:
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
	jle .L2348
	move.w %d3,%d0
.L2348:
	move.w %d0,%a0
	cmp.l 58(%sp),%a0
	jlt .L2347
	move.w %d2,%d0
	cmp.w %d2,%d3
	jge .L2349
	move.w %d3,%d0
.L2349:
	move.w %d0,%a0
	cmp.l 92(%sp),%a0
	jgt .L2347
	move.w %d5,%d0
	cmp.w %d5,%d6
	jle .L2350
	move.w %d6,%d0
.L2350:
	move.w %d0,%a0
	cmp.l 100(%sp),%a0
	jlt .L2347
	move.w %d5,%d0
	cmp.w %d5,%d6
	jge .L2351
	move.w %d6,%d0
.L2351:
	move.w %d0,%a0
	cmp.l 116(%sp),%a0
	jgt .L2347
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
	jeq .L2352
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
	jlt .L2403
	move.l %d1,%a1
	sub.l 108(%sp),%a1
	tst.l %a1
	jlt .L2352
	cmp.l 46(%sp),%a1
	jgt .L2352
	move.l 70(%sp),%d0
	muls.l 104(%sp),%d0
	move.l 66(%sp),%d1
	muls.l 120(%sp),%d1
	sub.l %d1,%d0
.L2371:
	tst.l %d0
	jlt .L2352
	cmp.l 46(%sp),%d0
	jhi .L2352
	cmp.l #65535,46(%sp)
	jhi .L2404
.L2358:
	moveq #31,%d0
	cmp.l 96(%sp),%d0
	jcs .L2360
	move.l %a1,%d0
	moveq #14,%d1
	lsl.l %d1,%d0
	divu.l 46(%sp),%d0
	move.w 98(%sp),%a1
	move.l %d0,128(%sp,%a1.l*4)
.L2360:
	addq.l #1,96(%sp)
.L2352:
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
	jsr f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2405
.L2347:
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2346
	jra .L2344
.L2405:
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
	jsr f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along
	lea (24,%sp),%sp
	moveq #31,%d1
	cmp.l 96(%sp),%d1
	jcs .L2357
	move.w 98(%sp),%a0
	move.l %d0,128(%sp,%a0.l*4)
.L2357:
	addq.l #1,96(%sp)
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2346
	jra .L2344
.L2402:
	add.l %d2,%d0
	move.l %d0,%d0
	jpl .L2406
	addq.l #1,%d0
.L2406:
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
	jne .L2366
.L2367:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2403:
	move.l %d0,%a1
	sub.l %d1,%a1
	sub.l 112(%sp),%a0
	move.l %a0,46(%sp)
	tst.l %a1
	jlt .L2352
	cmp.l %a1,%a0
	jlt .L2352
	move.l 66(%sp),%d0
	muls.l 120(%sp),%d0
	move.l 70(%sp),%d1
	muls.l 104(%sp),%d1
	sub.l %d1,%d0
	jra .L2371
.L2404:
	move.l 46(%sp),%d1
	move.l %a1,%d0
.L2359:
	lsr.l #1,%d0
	move.l %d1,%a0
	lsr.l #1,%d1
	cmp.l #131071,%a0
	jhi .L2359
	move.l %d1,46(%sp)
	move.l %d0,%a1
	jra .L2358
.L2343:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next:
	subq.l #8,%sp
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%a0
	move.l 28(%sp),%a1
.L2408:
	move.l (%a0),(%a2)
	move.w 4(%a0),4(%a2)
	clr.w (%a0)
	move.w (%a2),%d0
	btst #0,%d0
	jne .L2407
	move.b 18(%a0),%d0
	cmp.b #-1,%d0
	jeq .L2422
	move.b 19(%a0),11(%sp)
	clr.l %d1
	move.b %d0,%d1
	cmp.b 11(%sp),%d0
	jne .L2423
	st %d0
.L2413:
	move.b %d0,18(%a0)
	lsl.l #2,%d1
	add.l 8(%a1),%d1
	move.l %d1,-(%sp)
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d1
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	move.w #1,(%a2)
.L2415:
.L2409:
.L2407:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2422:
	move.w 6(%a0),%d0
	move.l 8(%a0),%d1
	clr.w 6(%a0)
	btst #0,%d0
	jeq .L2424
	move.w #1,(%a2)
	move.l %d1,2(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2423:
	move.l %d1,%d0
	muls.l 12(%a1),%d0
	move.l %d0,12(%sp)
	clr.l %d0
	move.b 11(%sp),%d0
	add.l 16(%a1),%d0
	add.l 12(%sp),%d0
	cmp.l 4(%a1),%d0
	jcc .L2416
	move.l (%a1),%a3
	move.b (%a3,%d0.l),%d0
	move.b %d0,18(%a0)
	lsl.l #2,%d1
	add.l 8(%a1),%d1
	move.l %d1,-(%sp)
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d1
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	move.w #1,(%a2)
	jra .L2407
.L2424:
	move.l 12(%a0),(%a2)
	move.w 16(%a0),4(%a2)
	clr.w 12(%a0)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2416:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_21_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new:
	movem.l #16160,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%a1
	move.l 40(%sp),%d2
.L2426:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2433
	move.b (%a1),%d3
	add.b 1(%a1),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2433
	tst.b %d3
	jeq .L2432
	clr.b %d1
	move.w #4,%a0
.L2430:
	cmp.l %a0,%d2
	jls .L2431
	addq.b #1,%d1
	clr.l %d0
	move.b (%a1,%a0.l),%d0
	lsl.l #2,%d0
	lea 2(%a0,%d0.l),%a0
	cmp.b %d3,%d1
	jne .L2430
.L2429:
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
.L2432:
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
.L2433:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2431:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor:
	movem.l #15872,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a0
	move.l 32(%sp),%d1
.L2437:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2443
	clr.l %d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	clr.l %d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2440
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2440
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
.L2443:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2440:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
	move.w 18(%a5),%d0
.L2445:
	bfextu %d0{#16:#8},%d1
	move.l %d1,%a0
	clr.l %d1
	move.b %d0,%d1
	bftst %d0{#16:#8}
	jeq .L2446
	move.w %a0,%d0
	cmp.b #2,%d0
	jeq .L2447
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	move.w %d0,%d1
	move.w #-1,%a0
.L2449:
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
.L2447:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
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
.L2446:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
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
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a2
	move.l 16(%sp),%a0
	move.l 20(%sp),%a1
.L2454:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2462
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
	jhi .L2457
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2457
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
	jhi .L2459
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2459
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
.L2462:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2459:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2457:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room:
	movem.l #15872,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a0
	move.l 32(%sp),%d1
.L2464:
	moveq #25,%d0
	cmp.l %d1,%d0
	jcc .L2470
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
	jhi .L2467
	sub.l %d0,%d1
	moveq #13,%d2
	cmp.l %d1,%d2
	jcc .L2467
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
.L2470:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2467:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at:
	link.w %a5,#-20
	movem.l #14384,-(%sp)
	move.l 12(%a5),%d2
	move.l 20(%a5),%a2
.L2472:
	clr.l %d0
	move.b 19(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -4(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %d2,%d0
	jcc .L2473
	move.l 8(%a5),%a3
	move.b (%a3,%d0.l),%d4
	jeq .L2491
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a1
	sub.l %d0,%a1
	add.l 8(%a5),%d0
	move.l %d0,-18(%a5)
	clr.l %d2
	sub.l %a0,%a0
	move.w %a2,%a2
.L2478:
	cmp.l %a1,%d2
	jcc .L2477
	moveq #1,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2477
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
	jcc .L2477
	moveq #3,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2477
	cmp.l %d1,%a2
	jle .L2480
	addq.l #1,%a0
	addq.l #4,%d2
	cmp.l %d4,%a0
	jne .L2478
	lsl.l #2,%d4
	subq.l #2,%d4
	cmp.l %a1,%d4
	jcc .L2477
	moveq #1,%d1
	or.l %d4,%d1
	cmp.l %a1,%d1
	jcc .L2477
	move.l -18(%a5),%a0
	clr.w %d0
	move.b (%a0,%d4.l),%d0
	lsl.w #8,%d0
	move.b (%a0,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2471:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2491:
	move.l #256,%d0
.L2474:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2480:
	move.l -18(%a5),%a3
	move.b (%a3,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a3,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l %a0
	jeq .L2471
	move.l %d2,%d3
	subq.l #4,%d3
	cmp.l %a1,%d3
	jcc .L2477
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a1,%d4
	jcc .L2477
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
	jcc .L2477
	moveq #1,%d4
	or.l %d2,%d4
	cmp.l %a1,%d4
	jcc .L2477
	cmp.l %d1,%d3
	jge .L2471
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
.L2477:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2473:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers:
	link.w %a5,#-44
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-44(%a5)
	move.b 15(%a5),%d1
	move.w 18(%a5),-32(%a5)
	move.w 22(%a5),-28(%a5)
.L2493:
	cmp.b #7,%d1
	jhi .L2504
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
	jeq .L2510
.L2504:
	clr.w %d1
.L2494:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2510:
	move.l 2324(%a2),-22(%a5)
	move.l 2328(%a2),-40(%a5)
	move.l %a0,-(%sp)
	move.l -40(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -36(%a5),%a2
	move.w 62(%a2),-18(%a5)
	move.w -18(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -40(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	clr.l %d1
	move.b -3(%a5),%d1
	muls.l %d0,%d1
	lea (32,%sp),%sp
	tst.l %d1
	jlt .L2511
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jlt .L2512
.L2496:
	asr.l #4,%d0
	move.l %d0,-40(%a5)
	move.l -36(%a5),%a2
	move.w 60(%a2),%a2
	move.l %a2,-36(%a5)
	move.w -18(%a5),%a0
	move.w -32(%a5),%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L2497
	tst.w -32(%a5)
	jlt .L2505
	cmp.w #-2047,-28(%a5)
	jge .L2499
	move.l #-32768,%d0
	sub.l %a0,%d0
	move.l %d0,-28(%a5)
	move.l #32767,%d1
	sub.l %a2,%d1
	move.l #-32768,%d0
.L2500:
	add.l %d1,%d1
	cmp.l %a1,%d1
	jgt .L2507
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
.L2514:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2497:
	move.w -32(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-32(%a5)
.L2498:
	cmp.w #-2047,-28(%a5)
	jlt .L2506
.L2513:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
.L2501:
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l -32(%a5),%d1
	sub.l -36(%a5),%d1
	jpl .L2500
	move.l -36(%a5),%d1
	sub.l -32(%a5),%d1
	jra .L2500
.L2512:
	moveq #15,%d1
	add.l %d1,%d0
	jra .L2496
.L2511:
	moveq #15,%d2
	add.l %d2,%d1
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jge .L2496
	jra .L2512
.L2506:
	move.l #-32768,%d0
	jra .L2501
.L2505:
	move.l #-32768,-32(%a5)
	cmp.w #-2047,-28(%a5)
	jlt .L2506
	jra .L2513
.L2507:
	clr.w %d1
	move.l %a1,%d2
	asr.l #4,%d2
	move.l -40(%a5),%d0
	asr.l #4,%d0
	muls.l %d0,%d2
	move.l %d2,%a1
	jra .L2514
.L2499:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l #32767,%d1
	sub.l -36(%a5),%d1
	jra .L2500
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-52
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2516:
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
.L2517:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2583
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2522:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2560
	cmp.b #-1,%d0
	jeq .L2560
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2586
.L2520:
.L2560:
.L2521:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2522
.L2583:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2587
.L2523:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2588
	tst.b %d1
	jeq .L2534
	lea (1744,%a4),%a0
	and.l #255,%d1
	add.l %a0,%d1
	clr.b %d0
.L2532:
	addq.l #1,%a0
	cmp.b #31,%d0
	jhi .L2533
	and.l #255,%d0
	move.b -1(%a0),188(%a3,%d0.l)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2533:
	cmp.l %d1,%a0
	jne .L2532
.L2534:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2589
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2535:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2536:
	cmp.l %a0,%a1
	jeq .L2590
.L2540:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2591
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2540
.L2590:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2592
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2593
	tst.b %d3
	jne .L2594
.L2545:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2559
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
.L2591:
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
	jra .L2536
.L2559:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -92(%a5),#23804
	unlk %a5
	rts
.L2592:
	move.b -41(%a5),%d0
	btst #0,%d0
	jeq .L2595
.L2557:
	move.b #1,-41(%a5)
	jra .L2545
.L2587:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2523
	clr.l %d2
	move.b -2(%a5),%d2
	and.l #255,%d1
	add.l %d2,%d1
	lea 72(%a3,%d2.l),%a1
	lea 608(%a4,%d2.l),%a0
	moveq #64,%d0
	cmp.l %d2,%d0
	jhi .L2596
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
.L2527:
	cmp.l %a0,%a2
	jeq .L2597
	move.b (%a0),%d0
	addq.l #1,%a0
	btst #0,%d0
	jeq .L2598
	st %d0
.L2538:
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2527
	jra .L2523
.L2586:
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
	jhi .L2599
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
	jra .L2517
.L2595:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2550:
	tst.l (%a2)
	jne .L2600
.L2551:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2550
.L2601:
	clr.b -41(%a5)
	jra .L2545
.L2600:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2557
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2550
	jra .L2601
.L2594:
	lea (2196,%a4),%a2
	clr.l %d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2548:
	addq.l #1,%a2
	clr.l %d0
	move.b -1(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	cmp.b #15,%d2
	jhi .L2549
	and.l #255,%d2
	move.w -30(%a5),150(%a3,%d2.l*2)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2549:
	cmp.l %a2,%d3
	jne .L2548
	jra .L2545
.L2598:
	move.b 1071(%a0),%d0
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2527
	jra .L2523
.L2599:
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
	jra .L2517
.L2596:
	moveq #64,%d2
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
	jra .L2527
.L2588:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2597:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2593:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2589:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find:
	link.w %a5,#-20
	move.l %d2,-(%sp)
	move.l 8(%a5),-18(%a5)
	move.w 14(%a5),%d2
.L2603:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2604
	cmp.w #2,%d0
	jeq .L2605
	tst.w %d0
	jne .L2606
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2620
.L2606:
	clr.b %d0
.L2613:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2605:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2606
	cmp.b #-1,%d0
	jeq .L2606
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
.L2604:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
.L2620:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -18(%a5),%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -2(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d2,%d0
	jhi .L2606
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2606
	clr.l %d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2621
	move.l -18(%a5),%a0
	move.b 608(%a0,%d0.l),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2621:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2623:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2624
	tst.b %d0
	jne .L2819
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2629
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2626:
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
	jhi .L2721
.L2821:
	tst.b %d1
	jeq .L2721
	move.l #67174399,%d0
.L2622:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2624:
	cmp.w #179,-84(%a5)
	jgt .L2718
	tst.b %d0
	jne .L2718
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2629
	tst.b -118(%a5)
	jne .L2718
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2718
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2820
	move.w #-1,-100(%a5)
.L2660:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2683
	btst #0,502(%a2)
	jeq .L2816
.L2683:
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	btst #0,-71(%a5)
	jeq .L2816
	move.w -100(%a5),%d2
	bfextu %d2{#16:#8},%d0
	bftst %d2{#16:#8}
	jeq .L2685
	cmp.b #2,%d0
	jhi .L2686
	clr.l %d0
	move.w %d2,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2819:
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
	jls .L2821
.L2721:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2722
	tst.b %d0
	jeq .L2722
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2718:
	moveq #0,%d0
	not.w %d0
.L2627:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2722:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2723
	tst.b %d0
	jeq .L2723
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2723:
	tst.b -116(%a5)
	jeq .L2634
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2718
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2695
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2822
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2634:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2636
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2823
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2820:
	move.l 2324(%a2),-114(%a5)
	move.l 2328(%a2),-106(%a5)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -106(%a5),-(%sp)
	move.l -114(%a5),-(%sp)
	pea -66(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -54(%a5),%d1
	move.b %d1,%d2
	add.b -53(%a5),%d2
	move.b %d2,-98(%a5)
	lea (16,%sp),%sp
	cmp.b %d1,%d2
	jls .L2720
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%a1
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2662
	moveq #64,%d1
.L2662:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (608,%a2),%a2
	move.l %a2,-92(%a5)
.L2663:
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
.L2664:
	cmp.l -88(%a5),%d0
	jeq .L2824
	move.l %d0,%d1
	addq.l #1,%d1
	btst #0,(%a0)
	jeq .L2825
	addq.l #1,%a0
	cmp.l %a1,%d1
	jeq .L2661
	move.l %d1,%d0
	jra .L2664
.L2685:
	move.l -70(%a5),-114(%a5)
	move.w -100(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -110(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -52(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -38(%a5),%d0
	muls.w -36(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -114(%a5),%d0
	jge .L2686
.L2816:
	clr.l %d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2720:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2661:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2668
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2660
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2670:
.L2671:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2672
	cmp.b -118(%a5),%d0
	jne .L2671
	jra .L2660
.L2636:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2640
	tst.b %d0
	jeq .L2640
	clr.l %d1
.L2638:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	clr.l %d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2629
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2687
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2825:
	move.l %d1,-122(%a5)
	moveq #0,%d2
	not.b %d2
	and.l %d0,%d2
	move.l %d2,-88(%a5)
	move.l %d2,-(%sp)
	move.l -106(%a5),-(%sp)
	move.l -114(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -12(%a5),%d1
	move.w -16(%a5),%d0
	move.w %d1,%a0
	add.w %d0,%a0
	lea (16,%sp),%sp
	move.w -96(%a5),%d2
	cmp.w %a0,%d2
	jge .L2679
	cmp.w %d2,%d0
	jgt .L2679
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2679
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2679
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2679
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2679:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2681
	move.b -119(%a5),%d0
.L2681:
	and.l #255,%d0
	move.l %d0,%a1
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2682
	moveq #64,%d1
.L2682:
	cmp.l -122(%a5),%a1
	jeq .L2661
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
	jra .L2664
.L2672:
	cmp.b #7,-116(%a5)
	jhi .L2673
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
	jle .L2826
.L2677:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2678
	move.b -118(%a5),%d0
.L2678:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2671
	jra .L2660
.L2826:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a0,-(%sp)
	move.l -110(%a5),-(%sp)
	lea (-78,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	tst.w -78(%a5)
	jeq .L2677
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2677
.L2686:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2823:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2827
	moveq #24,%d0
	lsl.l %d0,%d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2828:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2695:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2640:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2724
	tst.b %d0
	jeq .L2724
	moveq #1,%d1
	jra .L2638
.L2687:
	move.l #256,%d0
	move.l 8(%a5),%a2
	or.b 188(%a2,%a0.l),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2827:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2622
	moveq #24,%d2
	lsl.l %d2,%d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2828
.L2822:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2698
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2699
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2700
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2701
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2724:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2725
	tst.b %d0
	jeq .L2725
	moveq #2,%d1
	jra .L2638
.L2698:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2725:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2726
	tst.b %d0
	jeq .L2726
	moveq #3,%d1
	jra .L2638
.L2699:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2726:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2727
	tst.b %d0
	jeq .L2727
	moveq #4,%d1
	jra .L2638
.L2700:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2727:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2728
	tst.b %d0
	jeq .L2728
	moveq #5,%d1
	jra .L2638
.L2701:
	move.l #393215,%d0
.L2630:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2728:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2729
	tst.b %d0
	jeq .L2729
	moveq #6,%d1
	jra .L2638
.L2729:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2730
	tst.b %d0
	jeq .L2730
	moveq #7,%d1
	jra .L2638
.L2730:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2731
	tst.b %d0
	jeq .L2731
	moveq #8,%d1
	jra .L2638
.L2731:
	tst.b -106(%a5)
	jeq .L2732
	tst.b %d0
	jeq .L2732
	moveq #9,%d1
	jra .L2638
.L2732:
	tst.b -118(%a5)
	jeq .L2733
	tst.b %d0
	jeq .L2733
	moveq #10,%d1
	jra .L2638
.L2733:
	tst.b -116(%a5)
	jeq .L2734
	tst.b %d0
	jeq .L2734
	moveq #11,%d1
	jra .L2638
.L2734:
	tst.b -114(%a5)
	jeq .L2735
	tst.b %d0
	jeq .L2735
	moveq #12,%d1
	jra .L2638
.L2735:
	tst.b -102(%a5)
	jeq .L2736
	tst.b %d0
	jeq .L2736
	moveq #13,%d1
	jra .L2638
.L2736:
	tst.b -96(%a5)
	jeq .L2737
	tst.b %d0
	jeq .L2737
	moveq #14,%d1
	jra .L2638
.L2737:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2738
	tst.b %d0
	jeq .L2738
	moveq #15,%d1
	jra .L2638
.L2738:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2668:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2824:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2673:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2629:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2830:
	move.l 12(%a5),-(%sp)
	move.l 130(%a2),-(%sp)
	move.l 126(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2831
	cmp.b #10,%d0
	jeq .L2831
.L2832:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2833
	move.l 12(%a5),%a0
	cmp.b #1,403(%a2,%a0.l)
	jeq .L2834
	clr.l %d0
.L2835:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2831:
	btst #0,-2(%a5)
	jeq .L2832
	move.l -16(%a5),%d1
	jra .L2832
.L2834:
	move.w 14(%a5),%a0
	move.l %a0,%d0
	lsl.l #2,%d0
	move.l 146(%a2,%d0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2833:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_5_llvm_8376275219768997586
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2845:
	move.l 8(%a5),%a0
	move.l 126(%a0),%a2
	move.l 130(%a0),%d2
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
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2858
	clr.w %d0
.L2846:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2858:
	move.l -36(%a5),-44(%a5)
	move.l 8(%a5),%a0
	move.b 142(%a0),-39(%a5)
	move.l -44(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -16(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a4
	jsr (%a4)
	lea (16,%sp),%sp
	move.b -39(%a5),%d0
	cmp.b -3(%a5),%d0
	jeq .L2850
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2848
	clr.l %d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2849
.L2850:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2853
	move.l 8(%a5),%a0
	move.l -44(%a5),%d0
	move.b 466(%a0,%d0.l),%d0
	and.l #255,%d0
	move.l %d0,%a4
	moveq #1,%d0
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2851:
	cmp.b -21(%a5),%d5
	jne .L2852
	cmp.b -20(%a5),%d4
	jne .L2852
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2859
.L2852:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2850
.L2849:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2851
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2849
	jra .L2850
.L2859:
	move.l -52(%a5),-44(%a5)
	jra .L2850
.L2853:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2848:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586
	.section	.text.f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2861:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2863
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
	jcc .L2863
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2863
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
	jcc .L2863
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2863
	clr.l %d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2867
	cmp.l %a1,%d1
	jcs .L2867
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2863:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2867:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2871:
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
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,%d2
	tst.b %d3
	jeq .L2872
	clr.l %d4
	move.b %d3,%d4
.L2876:
	tst.l %d1
	jne .L2911
.L2878:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L2888:
.L2911:
	move.l %d2,%d0
	add.l %d1,%d0
	move.l %d2,%a0
	sub.l %a1,%a1
.L2874:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L2912
.L2875:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L2878
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L2875
.L2912:
	sub.l %a1,%d1
	add.l %a1,%d2
	subq.l #1,%d4
	jne .L2876
.L2877:
.L2872:
	tst.l %d1
	jne .L2913
	tst.l %d2
	jeq .L2878
	move.w #60,10(%a2)
.L2884:
	move.b %d3,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L2913:
	move.l %d2,%a1
	add.l %d1,%a1
	move.l %d2,%a0
	clr.l %d0
.L2881:
	cmp.b #12,(%a0)
	jeq .L2886
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L2881
	move.l %d1,%d0
.L2882:
.L2886:
	tst.l %d2
	jeq .L2878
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
	jls .L2889
	moveq #60,%d0
.L2889:
	move.w %d0,10(%a2)
	jne .L2884
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L2915:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2916
	cmp.w #2,%d0
	jeq .L2917
	tst.w %d0
	jne .L2920
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L2919:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L2918:
	unlk %a5
	rts
.L2917:
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.w -38(%a5),%d0
	lea (16,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	jra .L2918
.L2920:
	moveq #1,%d0
	clr.l %d1
	unlk %a5
	rts
.L2916:
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	clr.w %d0
	swap %d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	jra .L2918
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L2924:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L2925
	tst.b -154(%a5)
	jne .L3020
.L2925:
	btst #0,500(%a2)
	jne .L3021
	cmp.w #-1,%d3
	jeq .L2939
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2953
	cmp.w #2,%d0
	jeq .L2954
	tst.w %d0
	jne .L2955
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3022
.L2956:
	cmp.b #-1,%d2
	jeq .L2963
	and.l #255,%d2
.L2959:
	move.l %d2,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -150(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -150(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L2974
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2961:
	clr.l %d1
.L2965:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2966
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2966:
	cmp.l %d0,%a0
	jne .L2965
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2967
	lea -84(%a5,%d1.l),%a0
.L2964:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2967:
	tst.l -178(%a5)
	jeq .L2939
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2969:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2970
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2970:
	cmp.l -190(%a5),%d0
	jne .L2969
.L2939:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3021:
	clr.l %d0
	move.b 501(%a2),%d0
	move.l %d0,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -144(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -144(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3023
	lea (-84,%a5),%a0
.L2929:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2949:
	tst.l -178(%a5)
	jeq .L2939
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2951:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2952
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2952:
	cmp.l -190(%a5),%d0
	jne .L2951
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3020:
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
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.l 566(%a2),-162(%a5)
	move.l 570(%a2),-158(%a5)
	clr.l %d0
	move.w -138(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3024
	lea (-84,%a5),%a0
.L2926:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2934:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L2935
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2937:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2938
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2938:
	cmp.l %d0,%a0
	jne .L2937
.L2935:
	cmp.w -180(%a5),%d3
	jeq .L2939
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2940
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3017
.L2941:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2944
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2944:
	tst.l -178(%a5)
	jeq .L2939
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2945:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2946
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2946:
	cmp.l -190(%a5),%d0
	jne .L2945
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3023:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d1
.L2947:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2948
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2948:
	cmp.l %d0,%a0
	jne .L2947
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2949
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2949
.L2954:
	moveq #0,%d0
	not.b %d0
	and.l %d3,%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -126(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.b -114(%a5),%d2
	lea (16,%sp),%sp
	jra .L2956
.L2940:
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L2944
.L3017:
	move.l %d0,%a0
	add.l %d1,%d0
.L2942:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2943
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2943:
	cmp.l %a0,%d0
	jne .L2942
	jra .L2941
.L2974:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2967
.L2953:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L2963
	move.b -151(%a5),%d2
	jra .L2956
.L2963:
	clr.l %d2
	jra .L2959
.L3022:
	cmp.b #-1,%d2
	jeq .L2955
	and.l #255,%d2
	move.l #65535,-(%sp)
	move.l %d2,-(%sp)
	clr.l %d0
	move.w -92(%a5),%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L2959
.L2955:
	lea g_anon_bbd24ce825e1172a21854946f111ae95_24,%a0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_24+5,%d0
	clr.l %d1
	jra .L2965
.L3024:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d2
.L2932:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2933
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2933:
	cmp.l %d0,%a0
	jne .L2932
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2934
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L2934
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a2
	move.b 63(%sp),%d6
	move.w 66(%sp),%a6
.L3026:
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	lea (12,%sp),%sp
	move.b %d0,47(%sp)
	move.l 2212(%a2),%d7
	move.l %d7,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a2)
	move.b 2250(%a2),%d3
	jeq .L3027
	and.l #255,%d3
	lea (684,%a2),%a3
	moveq #1,%d2
	clr.l %d4
	lea memmove,%a4
.L3028:
	cmp.b (%a3),%d6
	jeq .L3030
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3031
	pea 16.w
	pea -12(%a3)
	move.w %d4,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a2,%d0.l)
	jsr (%a4)
	addq.l #1,%d4
	lea (12,%sp),%sp
.L3030:
	cmp.l %d3,%d2
	jeq .L3048
.L3029:
	addq.l #1,%d2
	lea (16,%a3),%a3
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3028
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3027:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3045
	moveq #60,%d0
	move.l #672,%d3
.L3036:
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
.L3048:
	move.b %d4,%d3
	move.b %d4,2250(%a2)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%d2
	jeq .L3032
.L3045:
	move.l %d0,%a1
	add.l %d1,%a1
	move.l %d0,%a0
	clr.l %d2
.L3033:
	cmp.b #12,(%a0)
	jeq .L3032
	addq.l #1,%a0
	addq.l #1,%d2
	cmp.l %a1,%a0
	jne .L3033
	move.l %d1,%d2
.L3032:
	cmp.b #7,%d3
	jhi .L3034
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
	jls .L3036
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
.L3034:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3031:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1244
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3050:
	lea (-336,%a5),%a3
	move.l %a5,-1230(%a5)
	move.l %a3,%a0
.L3051:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1230(%a5),%a0
	jne .L3051
	btst #0,185(%a4)
	jne .L3052
	btst #0,834(%a4)
	jne .L3638
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3060
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #1,%d3
	move.l %d3,-1170(%a5)
	lea (-336,%a5),%a0
	move.w #46,%a1
.L3368:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3404
	move.b 839(%a4),%d0
.L3086:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3056
	tst.b %d1
	jeq .L3093
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3091:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3375
	and.l #255,%d0
	lsl.l #4,%d0
	lea 368(%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1022(%a5)
	move.l 8(%a2),-1018(%a5)
	move.l 12(%a2),-1014(%a5)
.L3092:
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3091
.L3093:
	moveq #24,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3639
	move.w 598(%a4),-1158(%a5)
	move.l 570(%a4),-1198(%a5)
	move.l 566(%a4),-1182(%a5)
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
	move.l -1182(%a5),-742(%a5)
	move.l -1198(%a5),-738(%a5)
	move.w -1158(%a5),-662(%a5)
	lea (-336,%a5),%a0
	move.l %a0,-734(%a5)
	move.l -1170(%a5),-730(%a5)
	move.l 538(%a4),-1174(%a5)
	lea (12,%sp),%sp
.L3094:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3094
	move.l %d0,-1126(%a5)
	move.l %a0,-1090(%a5)
	move.l 274(%a4),-1202(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),%d5
	jne .L3095
	move.l -762(%a5),%a6
	moveq #4,%d0
	cmp.l %a6,%d0
	jcc .L3096
	move.l -766(%a5),-1230(%a5)
	move.l -1230(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3640
.L3095:
	move.l -1202(%a5),%a2
	clr.l 4088(%a2)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a3
	move.l (%a3),-1150(%a5)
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
	jhi .L3056
	lea (-964,%a5),%a3
	cmp.b #1,%d0
	jls .L3107
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3108:
	move.l %d5,%a0
	move.l %d4,%d3
.L3109:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3110
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3110
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3113
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3109
.L3113:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3108
	move.l %d7,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	move.l %d0,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jne .L3115
.L3114:
	lea f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3120:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%a3
	jne .L3120
.L3121:
	move.b 70(%a4),-1186(%a5)
	cmp.b #4,-1186(%a5)
	jhi .L3056
.L3117:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3056
	tst.b %d0
	jeq .L3126
	clr.l %d4
	move.b -1186(%a5),%d4
	move.l %d4,-1130(%a5)
	move.l -1202(%a5),%a2
	move.l 4088(%a2),-1206(%a5)
	lea (136,%a4),%a3
	move.l %a3,-1230(%a5)
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	move.l %d0,-1194(%a5)
	move.l %d4,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a2
	move.l %a2,-1122(%a5)
	move.w -1158(%a5),%a3
	lea (160,%a3),%a3
	move.w %a3,-1150(%a5)
	move.l -1202(%a5),%a2
	lea (2728,%a2),%a2
	move.l %a2,-1162(%a5)
	move.l -1206(%a5),%d0
	lsl.l #4,%d0
	add.l -1206(%a5),%d0
	add.l %d0,%d0
	add.l %a2,%d0
	move.l %d0,-1146(%a5)
	move.l 340(%a4),-1210(%a5)
	move.w -1158(%a5),%a3
	addq.w #2,%a3
	move.w %a3,-1178(%a5)
	move.w -1158(%a5),%d2
	add.w #320,%d2
	move.w %d2,-1166(%a5)
	move.w -1158(%a5),%d3
	add.w #316,%d3
	move.w %d3,-1134(%a5)
	move.l %a4,-1218(%a5)
.L3127:
	move.l -1230(%a5),%a2
	move.b 3(%a2),%d2
	clr.l %d0
	move.w (%a2),%d0
	move.l %d0,-(%sp)
	move.l -1198(%a5),-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1222(%a5)
	tst.b %d2
	jeq .L3128
	and.l #255,%d2
	move.l %d0,%d3
.L3132:
	tst.l %d1
	jne .L3641
.L3129:
.L3181:
.L3182:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3127
.L3675:
	move.l -1218(%a5),%a4
.L3126:
	tst.l -1170(%a5)
	jeq .L3228
	move.l -1170(%a5),%d0
	lsl.l #3,%d0
	sub.l -1170(%a5),%d0
	add.l %d0,%d0
	move.l #-336,%d1
	add.l %a5,%d1
	add.l %d0,%d1
	move.l %d1,-1206(%a5)
	move.w -1158(%a5),%d2
	add.w #320,%d2
	move.w %d2,-1198(%a5)
	move.l -1174(%a5),%a2
	move.l (%a2),%a6
	move.l 4(%a2),-1230(%a5)
	lea (-336,%a5),%a3
	move.l %a3,-1226(%a5)
	move.l -1230(%a5),-1194(%a5)
	move.l %a4,-1182(%a5)
.L3186:
	move.l -1226(%a5),%a0
	move.b 12(%a0),-1227(%a5)
	move.l (%a0),-1210(%a5)
	move.l 4(%a0),-1218(%a5)
	jeq .L3385
	move.l -1218(%a5),%d4
	move.l -1210(%a5),%d5
	sub.l %a3,%a3
	clr.l -1222(%a5)
.L3198:
	move.l %d5,%d2
	add.l %d4,%d2
	move.l %d5,%a0
	sub.l %a1,%a1
.L3188:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3642
	addq.l #1,%a0
	moveq #1,%d1
	cmp.l %d2,%a0
	jne .L3188
	move.l %d5,%a0
	move.l %d4,%d0
.L3187:
	moveq #1,%d2
	cmp.l -1194(%a5),%d2
	jcc .L3138
	move.b 1(%a6),%d3
	clr.l %d6
	move.b %d3,%d6
	move.l %d6,%a4
	move.b -1227(%a5),%d6
	muls.w %d3,%d6
	and.l #255,%d6
	move.l %d6,%d2
	add.l %d2,%d2
	add.l %d6,%d2
	lsl.l #2,%d2
	move.l %d6,%a1
	lea 4(%a1,%d2.l),%a2
	move.l -1194(%a5),%d7
	sub.l %a2,%d7
	move.l %a4,%d2
	add.l %d2,%d2
	add.l %a4,%d2
	lsl.l #2,%d2
	add.l %a4,%d2
.L3197:
	cmp.l -1194(%a5),%a2
	jhi .L3139
	cmp.l %a4,%d7
	jcs .L3142
	cmp.l %d7,%d2
	jhi .L3142
	tst.l %d0
	jne .L3643
.L3190:
	tst.b %d1
	jne .L3196
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d1
	tst.l %d4
	jne .L3198
	move.l %d5,%a0
	jra .L3197
.L3638:
	btst #0,836(%a4)
	jne .L3644
	cmp.w #2,222(%a4)
	jeq .L3404
	clr.l -1170(%a5)
.L3057:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3086
	move.b %d1,%d0
	jra .L3086
.L3107:
	move.l %d7,%d1
	lsl.l #2,%d1
	add.l %a3,%d1
	move.l %d1,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jeq .L3645
.L3115:
	move.w -1158(%a5),%d2
	add.w #320,%d2
	move.w %d2,-1146(%a5)
	move.l -758(%a5),-1134(%a5)
	move.l -754(%a5),-1166(%a5)
	move.l -762(%a5),-1222(%a5)
	move.l -766(%a5),-1230(%a5)
	move.l -1202(%a5),%a2
	lea (4092,%a2),%a2
	sub.l %a6,%a6
	clr.b %d0
	clr.l %d2
	move.l -1226(%a5),%d5
	move.l %a4,-1130(%a5)
	move.l -1202(%a5),%a4
.L3118:
	move.l (%a2),-1206(%a5)
	move.w 4(%a2),%d6
	move.w 6(%a2),-1194(%a5)
	move.w 8(%a2),%d3
	move.b 10(%a2),%d4
	move.b 11(%a2),-1186(%a5)
	move.b 12(%a2),-1218(%a5)
	move.b 13(%a2),-1162(%a5)
	move.b 14(%a2),-1226(%a5)
	move.b 15(%a2),-1210(%a5)
	tst.l %a6
	jeq .L3646
	tst.b %d0
	jne .L3203
	cmp.l %d5,%a3
	jeq .L3389
	move.l %a3,%a6
	addq.l #4,%a3
.L3203:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3204
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3207
.L3201:
	cmp.b #-1,%d4
	jeq .L3209
.L3648:
	cmp.b #63,%d4
	jhi .L3210
	and.l #255,%d4
	move.l -1130(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3210
	cmp.b #-1,-1186(%a5)
	jeq .L3209
	cmp.b -1186(%a5),%d0
	jeq .L3209
.L3210:
	addq.l #1,%d2
	cmp.l -1178(%a5),%d2
	jeq .L3647
.L3214:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4732(%a4),%d2
	jcs .L3118
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3207:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3392
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3204
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3207
.L3208:
.L3683:
	cmp.b #-1,%d4
	jne .L3648
.L3209:
	cmp.b #1,-1218(%a5)
	jls .L3393
	move.b -1162(%a5),%d0
	jne .L3213
	moveq #1,%d0
.L3213:
	and.l #255,%d0
	move.l -1150(%a5),%d1
	divu.l %d0,%d1
	clr.l %d0
	move.b -1218(%a5),%d0
	divul.l %d0,%d0:%d1
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d1,%d0
	move.l %d0,%d4
	add.l %d4,%d4
.L3212:
	moveq #3,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3216
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 3(%a0),%d0
	moveq #10,%d1
	lsl.l %d1,%d0
	move.l %d0,-1218(%a5)
	cmp.l -1166(%a5),%d0
	jhi .L3649
	move.l -1166(%a5),%a0
	sub.l -1218(%a5),%a0
	moveq #15,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3650
	move.l -1230(%a5),%a1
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
	move.l %d0,-1186(%a5)
	cmp.l -1222(%a5),%d0
	jhi .L3651
	clr.l %d0
	move.b -1226(%a5),%d0
	clr.l %d3
	move.b -1210(%a5),%d3
	move.w %d0,%d1
	mulu.w %d3,%d1
	mulu.w %d4,%d1
	add.l -1206(%a5),%d1
	move.l -1222(%a5),%d4
	sub.l -1186(%a5),%d4
	move.l %d4,-1206(%a5)
	add.l %d0,%d0
	mulu.w %d3,%d0
	move.l %d1,%d4
	mulu.l #3435973837,%d3:%d4
	lsr.l #2,%d3
	move.l %d3,%d4
	add.l %d4,%d4
	move.l %d4,%a1
	add.l %d3,%a1
	cmp.l %a0,%a1
	jhi .L3220
	move.l %a0,%d4
	sub.l %a1,%d4
	move.l %d0,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d0,%a0
	cmp.l %d4,%a0
	jhi .L3220
	cmp.l -1206(%a5),%d1
	jhi .L3225
	move.l -1206(%a5),%a0
	sub.l %d1,%a0
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	cmp.l %a0,%d3
	jhi .L3225
	clr.w %d3
	move.b -1226(%a5),%d3
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d3,%d0
	move.w %d6,%d4
	and.w #-16,%d4
	cmp.w -1146(%a5),%d4
	jge .L3210
	move.w %d0,%d4
	lsl.w #4,%d4
	cmp.w -1158(%a5),%d4
	jle .L3210
	move.l 4088(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3210
	clr.w %d4
	move.b -1210(%a5),%d4
	move.w %d4,-1226(%a5)
	move.w %a0,%a0
	move.l %a0,%d4
	lsl.l #4,%d4
	add.l %a0,%d4
	add.l %d4,%d4
	lea 2728(%a4,%d4.l),%a0
	move.w %d6,%d4
	asr.w #4,%d4
	move.w %d4,(%a0)
	move.w -1194(%a5),2(%a0)
	move.w %d0,4(%a0)
	move.w -1194(%a5),%d4
	add.w -1226(%a5),%d4
	move.w %d4,6(%a0)
	move.l -1186(%a5),%d0
	add.l %d1,%d0
	add.l -1230(%a5),%d0
	move.l %d0,8(%a0)
	move.l -1218(%a5),%d0
	add.l %a1,%d0
	add.l -1134(%a5),%d0
	move.l %d0,12(%a0)
	move.w %d3,16(%a0)
	move.w -1226(%a5),18(%a0)
	move.w %d6,20(%a0)
	move.w -1194(%a5),22(%a0)
	move.b #2,24(%a0)
	move.l #1048576,26(%a0)
	clr.l 30(%a0)
	addq.l #1,4088(%a4)
	addq.l #1,%d2
	cmp.l -1178(%a5),%d2
	jne .L3214
.L3647:
	move.l -1130(%a5),%a4
	move.l %d5,-1226(%a5)
	tst.l %a6
	jeq .L3121
	lea f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3125:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jeq .L3121
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jne .L3125
	jra .L3121
.L3375:
	clr.l %d0
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3091
	jra .L3093
.L3290:
	move.b 25(%a6),-1069(%a5)
	move.l 8(%a6),%d2
	move.b %d6,%d4
	addq.b #1,%d4
	move.b %d4,-1070(%a5)
	clr.w %d1
	move.b %d4,%d1
	move.l %d2,%a1
	move.l -1222(%a5),%a3
	move.l 246(%a3),%a0
	move.l %a0,%d0
	add.l #1280,%d0
.L3294:
	cmp.l (%a0),%d2
	jeq .L3652
.L3312:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3294
	move.l -1174(%a5),%a3
	move.l (%a3),-1170(%a5)
	move.l 4(%a3),-1218(%a5)
	tst.w %d3
	jne .L3314
	moveq #1,%d0
	cmp.l -1218(%a5),%d0
	jcc .L3138
	move.l -1170(%a5),%a3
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
	cmp.l -1218(%a5),%a0
	jhi .L3139
	move.l -1218(%a5),%d1
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L3142
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	cmp.l %d1,%d0
	jhi .L3142
	clr.l %d1
	clr.l -1134(%a5)
	moveq #2,%d5
	move.l %d5,-1194(%a5)
	moveq #1,%d0
	move.l %d0,-1166(%a5)
.L3315:
	btst #0,%d6
	jeq .L3398
	moveq #9,%d3
	muls.l %d3,%d1
	move.l %d1,-1106(%a5)
	moveq #16,%d4
	add.l %d1,%d4
	move.l %d4,-1102(%a5)
	muls.l -1194(%a5),%d4
	move.l %d4,-1130(%a5)
	move.l %d4,%d0
	add.l %d0,%d0
	moveq #2,%d5
	or.l %d0,%d5
	move.l %d5,-(%sp)
	move.l -1138(%a5),-(%sp)
	lea (-1044,%a5),%a0
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jne .L3653
.L3304:
	moveq #39,%d2
	cmp.l %d7,%d2
	jcs .L3345
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a2)
	move.l %d4,4(%a2)
	move.l -340(%a5),%d7
	addq.l #1,%d7
	move.l %d7,-340(%a5)
.L3345:
	move.l -1222(%a5),%a2
	addq.l #1,344(%a2)
.L3283:
	lea (34,%a6),%a6
	addq.l #1,-1230(%a5)
	moveq #34,%d4
	add.l %d4,-1226(%a5)
	cmp.l -1186(%a5),%a6
	jne .L3267
	move.l -1060(%a5),%d7
	move.l -1222(%a5),%a4
.L3266:
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1202(%a5),%a2
	move.l -1206(%a5),%a3
	move.l 4088(%a3),1360(%a2)
	move.l 4088(%a3),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3280
	move.l %d1,%d0
	lsl.l #4,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l %d0,-(%sp)
	move.l -1118(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l -1174(%a5),%a2
	move.l 8(%a2),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L3238
	move.l -1174(%a5),%a3
	btst #0,265(%a3)
	jeq .L3402
	move.b #40,-1226(%a5)
.L3346:
	ext.l %d0
	move.l %d0,%d1
	lsl.l #4,%d1
	sub.l %d0,%d1
	lsl.l #2,%d1
	move.l -1114(%a5),%a6
	add.l %d1,%a6
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %d1,%d0
	lsl.l #2,%d0
	move.l -1110(%a5),%a2
	add.l %d0,%a2
	cmp.l #320,4(%a2)
	shi %d1
	neg.b %d1
	cmp.w #-64,-1158(%a5)
	sne %d0
	neg.b %d0
	move.b %d1,%d5
	and.b %d0,%d5
	jeq .L3403
	move.w -1158(%a5),%d0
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
	move.l %d4,-1230(%a5)
	move.w #24,-1222(%a5)
.L3347:
	move.l 16(%a2),%d4
	move.l 12(%a2),%d3
	move.l %d4,%d0
	muls.l %d3,%d0
	move.l -1230(%a5),%a1
	lea 65496(%a1,%d0.l),%a1
	move.l %a1,-1218(%a5)
	move.l 56(%a6),%a0
	move.l %a0,%d1
	addq.l #1,%d1
	move.l 40(%a6),%d2
	move.l 36(%a6),%a3
	cmp.l %d1,%d2
	jls .L3348
	add.l %d1,%d1
	lea (%a3,%d1.l),%a1
	move.w %d6,(%a1)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L3348
	lea 4(%a3,%d1.l),%a1
	move.w -1222(%a5),(%a1)
	move.l %a0,%d0
	addq.l #5,%d0
	cmp.l %d2,%d0
	jcc .L3348
	lea 8(%a3,%d1.l),%a1
	move.w #184,(%a1)
	addq.l #2,%d0
	cmp.l %d2,%d0
	jcc .L3348
	lea 12(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (9,%a0),%a1
	cmp.l %d2,%a1
	jcc .L3348
	lea 16(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (11,%a0),%a0
	move.l %a0,-1222(%a5)
	tst.l %d3
	jeq .L3354
	tst.b %d5
	jeq .L3654
	move.w -1158(%a5),%a0
	moveq #63,%d0
	add.l %a0,%d0
	lsr.l #3,%d0
	and.l #536870904,%d0
	move.l -1230(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1222(%a5),%d1
.L3350:
	addq.l #1,%d7
	cmp.l %d2,%d1
	jcc .L3348
	lea (-4,%a0),%a2
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.w %d5,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %d2,%a1
	jcc .L3348
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d4,%d0
	cmp.l %d3,%d7
	jne .L3350
.L3354:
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
	move.l -1162(%a5),%d0
	lsl.l #2,%d0
	add.l -1162(%a5),%d0
	lsl.l #3,%d0
	sub.l -1162(%a5),%d0
	lsl.l #3,%d0
	move.l -1162(%a5),%d7
	add.l %d0,%d7
	move.l -1078(%a5),%d0
	bfextu %d0{#15:#9},%d6
	move.l %d3,%d0
	lsl.l #2,%d0
	add.l -1222(%a5),%d0
	cmp.l %d2,%d0
	jcc .L3348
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
	move.l -1174(%a5),%a3
	move.l 44(%a3),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l 40(%a3),%d1
	jhi .L3352
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3352
	move.l -1174(%a5),%a3
	move.l 36(%a3),%d1
	addq.l #4,%d1
	move.l %d1,-908(%a5)
	lsr.l #2,%d0
	move.l %d0,-904(%a5)
	move.b -1226(%a5),-900(%a5)
	clr.l -916(%a5)
	clr.l -912(%a5)
	move.b #1,-899(%a5)
	pea -916(%a5)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3357:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3357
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
.L3058:
.L3404:
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3646:
	tst.b %d0
	jne .L3201
	cmp.l %a3,%d5
	jeq .L3201
.L3206:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3204
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1130(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3391
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3206
	jra .L3201
.L3393:
	clr.l %d4
	jra .L3212
.L3052:
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_36,-336(%a5)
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
	jcc .L3060
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #2,%d2
	move.l %d2,-1170(%a5)
	lea (-322,%a5),%a0
	move.w #23,%a1
	jra .L3368
.L3389:
	sub.l %a6,%a6
	jra .L3201
.L3641:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	clr.l %d0
.L3130:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3655
.L3131:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3182
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3131
.L3655:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3132
	move.l %d3,-1222(%a5)
.L3128:
	tst.l %d1
	jne .L3656
.L3133:
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3377
.L3677:
	move.l %d1,%d5
	move.l -1222(%a5),%d6
	sub.l %a3,%a3
	clr.l -1226(%a5)
.L3151:
	move.l %d6,%d3
	add.l %d5,%d3
	move.l %d6,%a0
	sub.l %a1,%a1
.L3136:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3657
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3136
	move.l %d6,%a0
	move.l %d5,%d0
.L3135:
	moveq #1,%d3
	cmp.l -1118(%a5),%d3
	jcc .L3138
	move.b 1(%a2),%d4
	clr.l %d7
	move.b %d4,%d7
	move.l %d7,%a6
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d7,%d3
	lsl.l #2,%d3
	add.l %d7,%d3
.L3150:
	moveq #3,%d7
	cmp.l -1118(%a5),%d7
	jcc .L3139
	cmp.l %a4,%a6
	jhi .L3142
	cmp.l %a4,%d3
	jhi .L3142
	tst.l %d0
	jne .L3658
.L3143:
	tst.b %d2
	jne .L3149
.L3669:
	addq.w #1,%a3
	move.l %d5,%d0
	moveq #1,%d2
	tst.l %d5
	jne .L3151
	move.l %d6,%a0
	jra .L3150
.L3196:
	moveq #14,%d0
	add.l %d0,-1226(%a5)
	move.l -1222(%a5),%d0
	addq.l #2,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.b -1227(%a5),%d1
	btst #0,%d1
	jeq .L3388
	moveq #9,%d2
.L3199:
	move.w -1220(%a5),%d1
	addq.w #2,%d1
	move.w %d1,%d3
	moveq #15,%d4
	lsr.w %d4,%d3
	add.w %d1,%d3
	asr.w #1,%d3
	move.l -1226(%a5),%a0
	move.w -6(%a0),%d1
	sub.w %d3,%d1
	move.w %d1,%d3
	add.w #15,%d3
	asr.w #4,%d3
	add.w %d3,%d0
	move.w %d1,%d3
	and.w #-16,%d3
	cmp.w -1198(%a5),%d3
	jge .L3200
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1158(%a5),%d3
	jle .L3200
	move.l -1202(%a5),%a2
	move.l 4088(%a2),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3200
	move.w %a3,%d4
	muls.w %d4,%d2
	add.w #14,%d2
	move.w %d2,%d3
	moveq #15,%d5
	lsr.w %d5,%d3
	add.w %d2,%d3
	asr.w #1,%d3
	move.l -1226(%a5),%a2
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
	move.l -1210(%a5),8(%a0)
	clr.l 12(%a0)
	move.w -1216(%a5),16(%a0)
	clr.w 18(%a0)
	move.w %d1,20(%a0)
	move.w %a1,22(%a0)
	move.b -1227(%a5),24(%a0)
	move.b #18,25(%a0)
	move.l #1048576,26(%a0)
	clr.l 30(%a0)
	addq.l #1,4088(%a3)
.L3200:
	move.l -1206(%a5),%d0
	cmp.l -1226(%a5),%d0
	jne .L3186
	move.l -1182(%a5),%a4
.L3228:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3228
	move.l %d0,-1086(%a5)
	move.l %a0,-1082(%a5)
.L3229:
	lea g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0,%a2
	move.l (%a2),%d7
	tst.l %d7
	jne .L3229
	move.l -1174(%a5),%a3
	move.l 8(%a3),%d5
.L3230:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3230
	move.l %d0,-1162(%a5)
	move.l %a0,-1078(%a5)
	move.l -766(%a5),%a0
	move.l -762(%a5),%a2
	moveq #2,%d0
	cmp.l %a2,%d0
	jcc .L3231
	move.b 2(%a0),%d2
	jeq .L3232
	and.l #255,%d2
	lea (16,%a0),%a0
	lea (-16,%a2),%a1
	clr.l %d1
	moveq #16,%d0
.L3234:
	cmp.l %d0,%a2
	jcs .L3659
	jeq .L3238
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3237
	moveq #1,%d4
	cmp.l %a1,%d4
	jcc .L3238
	cmp.b #63,%d3
	jhi .L3240
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3240
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3237
	cmp.b %d4,%d3
	jeq .L3237
.L3240:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a1
	cmp.l %d2,%d1
	jne .L3234
.L3232:
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	clr.l %d6
.L3244:
	cmp.l #1023,%d1
	jls .L3242
	add.l %a0,%d6
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3394
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -996(%a5),%d4
	clr.l %d0
	lea (16,%sp),%sp
.L3245:
	cmp.b #-1,%d2
	jeq .L3246
	moveq #0,%d1
	not.b %d1
	and.l %d2,%d1
	move.l %d1,-(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -996(%a5),%d0
	lea (16,%sp),%sp
.L3246:
	move.l %d6,-890(%a5)
	move.l #256,-886(%a5)
	move.b %d3,-882(%a5)
	move.l %d4,-898(%a5)
	move.l %d0,-894(%a5)
	clr.b -881(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3247
	move.w #48,%a2
	add.l -1174(%a5),%a2
	move.l %a2,-1114(%a5)
	pea -898(%a5)
	clr.l -(%sp)
	move.w %d5,%d2
	ext.l %d2
	move.l %d2,%d0
	lsl.l #4,%d0
	sub.l %d2,%d0
	lsl.l #2,%d0
	pea (%a2,%d0.l)
	jsr f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	lea (278,%a4),%a2
	move.l %a2,-1110(%a5)
	move.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l %d0,%d1
	lsl.l #2,%d1
	add.l %a2,%d1
	move.l %d1,-1178(%a5)
	move.l 274(%a4),-1206(%a5)
	move.l %d0,%d1
	lsl.l #4,%d1
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l -1206(%a5),%d0
	move.l %d0,-1202(%a5)
	clr.l -340(%a5)
	move.b 244(%a4,%d5.l),%d0
	and.b #1,%d0
	clr.b 244(%a4,%d5.l)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L3660
	move.l -1178(%a5),%a3
	move.l 4(%a3),%d5
	move.l 330(%a4),%d4
	jeq .L3250
	lsr.l #4,%d5
	move.l #1024,%d6
	divu.l %d4,%d6
	move.l %d6,-1222(%a5)
	move.l 334(%a4),%d0
	move.l %d5,%d1
	add.l %d1,%d1
	move.w %d0,%a2
	sub.w %d1,%a2
	move.l -1178(%a5),%a3
	move.l 16(%a3),%d6
	move.w %d6,%a3
	sub.w %d1,%a3
	move.l 318(%a4),-1230(%a5)
	move.l %d4,%d3
	muls.l %d0,%d3
	move.l -1178(%a5),%a0
	move.l (%a0),%a6
	muls.l 12(%a0),%d6
	lsl.l #6,%d4
	and.l #63,%d5
	clr.l %d2
	move.l %d7,-1226(%a5)
	move.l -1230(%a5),%d7
	move.l %a4,-1230(%a5)
	move.l %d5,%a4
	move.l %d4,%d5
	move.l %d3,%d4
.L3254:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l -1222(%a5),%d3
	jls .L3255
	move.l -1222(%a5),%d3
.L3255:
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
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
	jls .L3254
	move.l -1226(%a5),%d7
	move.l -1230(%a5),%a4
	move.l -1202(%a5),%a2
	clr.l 1360(%a2)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	clr.l -1210(%a5)
.L3252:
	clr.l 344(%a4)
	move.l -1206(%a5),%a2
	move.l 4088(%a2),%d0
	jeq .L3266
	move.l %d0,%d1
	lsl.l #4,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	add.l -1118(%a5),%d0
	move.l %d0,-1186(%a5)
	lea (246,%a4),%a3
	move.l %a3,-1138(%a5)
	move.l -1202(%a5),-1226(%a5)
	move.l -1118(%a5),%a6
	clr.l -1230(%a5)
	move.l %d7,-1060(%a5)
	move.l -1210(%a5),%d7
	move.l %a4,-1222(%a5)
.L3267:
	move.l %d7,%d0
	lsl.l #3,%d0
	lea -660(%a5,%d0.l),%a2
	tst.l %d7
	jne .L3661
.L3276:
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jls .L3282
.L3666:
	move.l %a6,-(%sp)
	move.l -1226(%a5),-(%sp)
	jsr f__RNvXsj_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jne .L3283
.L3284:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.w 20(%a6),%d1
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
.L3285:
	cmp.w 20(%a0),%d1
	jeq .L3662
.L3286:
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3285
.L3279:
	move.w 16(%a6),%d3
	clr.l %d4
	move.w %d3,%d4
	move.l %d4,-1210(%a5)
	cmp.b #1,%d6
	jls .L3290
	cmp.b #3,%d6
	jeq .L3291
	cmp.b #4,%d6
	jeq .L3290
	move.l 8(%a6),%d2
	move.l 26(%a6),%d5
	move.l 30(%a6),%d6
	move.l %d5,-1242(%a5)
	move.l %d6,-1238(%a5)
	move.l %d5,%d6
	clr.w %d6
	clr.l %d5
	swap %d6
	move.l %d5,-1218(%a5)
	move.l %d6,-1214(%a5)
	move.w %d6,%a4
	move.w -1240(%a5),-1182(%a5)
	move.l -1238(%a5),%d0
	bfextu %d0{#0:#16},%d6
	move.l %d6,%a1
	move.l -1242(%a5),%d4
	move.l -1238(%a5),%d5
	move.b %d4,%d5
	lsr.l #8,%d4
	ror.l #8,%d5
	move.l %d4,-1194(%a5)
	move.l %d5,-1190(%a5)
	move.b %d5,%d1
	move.l %d2,%d4
	move.l -1222(%a5),%a3
	move.l 246(%a3),%a0
	move.l %a0,%d0
	add.l #1280,%d0
	move.w %d3,%a3
	move.w %a4,%d5
	move.w -1182(%a5),%d6
.L3292:
	cmp.l (%a0),%d2
	jeq .L3663
.L3295:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3292
	move.w %a3,%d3
	move.w %d5,%a4
	move.w %d6,-1182(%a5)
	move.w 18(%a6),%a3
	clr.l %d5
	move.w %a3,%d5
	move.l %d5,-1198(%a5)
	move.l 12(%a6),-1170(%a5)
	move.l -1218(%a5),%d0
	move.l -1214(%a5),%d1
	clr.l %d5
	moveq #16,%d6
	sub.l %d6,%d1
	subx.l %d5,%d0
	jeq .L3297
	move.w %d3,%d0
	lsl.w #4,%d0
	subq.w #1,%d0
	add.w -1182(%a5),%d0
	move.w %a4,%d6
	muls.w %d6,%d0
	asr.w #4,%d0
	muls.w -1182(%a5),%d6
	asr.w #4,%d6
	sub.w %d6,%d0
	addq.w #1,%d0
	bftst %d0{#28:#4}
	sne %d1
	extb.l %d1
	ext.l %d0
	lsr.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,-1194(%a5)
	moveq #2,%d1
	cmp.l %d0,%d1
	jhi .L3664
.L3298:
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
	move.l %a0,-1150(%a5)
	move.l -1194(%a5),%d6
	add.l %d6,%d6
	move.l %a0,%d5
	muls.l %d6,%d5
	move.l %d5,%d4
	lsl.l #3,%d4
	move.l %d4,-1166(%a5)
	move.l %d4,%a0
	pea (%a0,%d5.l)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3304
	cmp.w #6,%d3
	jhi .L3304
	moveq #72,%d0
	cmp.w %a3,%d0
	jcs .L3304
	move.l -1054(%a5),%d4
	move.l -1166(%a5),%d3
	add.l %d4,%d3
	move.l %d3,-1218(%a5)
	move.l %d5,%d0
	lsl.l #2,%d0
	add.l %d5,%d0
	add.l %d4,%d0
	move.l %d0,-1182(%a5)
	move.l -1166(%a5),-(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	move.l -1242(%a5),%a0
	move.l -1238(%a5),%a1
	move.l %a0,-1030(%a5)
	move.l %a1,-1026(%a5)
	move.l -1222(%a5),%a3
	move.l 266(%a3),%d3
	move.l %d6,-(%sp)
	move.l %d4,-(%sp)
	pea -1030(%a5)
	move.l -1198(%a5),-(%sp)
	move.l -1210(%a5),-(%sp)
	pea 5.w
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	lea f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready7smaller,%a3
	jsr (%a3)
	move.l -1242(%a5),%d0
	move.l -1238(%a5),%d1
	move.l %d0,-1038(%a5)
	move.l %d1,-1034(%a5)
	lea (40,%sp),%sp
	move.l %d6,(%sp)
	move.l -1182(%a5),-(%sp)
	pea -1038(%a5)
	move.l -1198(%a5),-(%sp)
	move.l -1210(%a5),-(%sp)
	pea 3.w
	move.l -1170(%a5),-(%sp)
	move.l %d3,-(%sp)
	jsr (%a3)
	move.w -1192(%a5),%d3
	lea (32,%sp),%sp
	move.l -1194(%a5),-1210(%a5)
	move.l -1150(%a5),-1198(%a5)
.L3305:
	lsl.w #3,%d3
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1210(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1170(%a5)
	move.l -1198(%a5),%d0
	lsl.l #6,%d0
	or.w -1208(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1242(%a5),%a0
	move.l -1238(%a5),%a1
	move.l %a0,-1194(%a5)
	move.l %a1,-1190(%a5)
	move.l -1170(%a5),%a4
.L3306:
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jeq .L3307
.L3665:
	move.l %a4,14676040
	move.l -1218(%a5),14676052
	move.w %a3,14676056
	moveq #1,%d5
	moveq #3,%d3
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jne .L3665
.L3307:
	move.l -1194(%a5),%d5
	move.l -1190(%a5),%d6
	move.l %d5,-1242(%a5)
	move.l %d6,-1238(%a5)
	clr.w 14676064
	move.l -1218(%a5),14676040
	move.l -1218(%a5),14676052
	move.w %a3,14676056
	move.l -1222(%a5),%a3
	move.l 262(%a3),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3308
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
	move.l -1182(%a5),16(%a0,%d0.l)
	move.l -1218(%a5),20(%a0,%d0.l)
	move.l -1210(%a5),24(%a0,%d0.l)
	move.l -1198(%a5),28(%a0,%d0.l)
.L3296:
	move.l %d4,-880(%a5)
	move.l -1182(%a5),-876(%a5)
	move.l -1218(%a5),-872(%a5)
	move.l -1210(%a5),-868(%a5)
	move.l -1198(%a5),-864(%a5)
	clr.l %d0
	move.w 22(%a6),%d0
	move.l %d0,-(%sp)
	move.w 20(%a6),%d0
	move.l %d0,-(%sp)
	pea -880(%a5)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3304
.L3643:
	tst.b %d3
	jeq .L3191
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3193:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3386
	and.l #255,%d0
	add.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3193
.L3668:
	tst.l %a1
	jeq .L3190
	subq.l #1,%a1
	cmp.l -1222(%a5),%a1
	jls .L3190
	move.l %a1,-1222(%a5)
	jra .L3190
.L3661:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3277:
	cmp.w (%a0),%d0
	jle .L3278
	cmp.w 4(%a0),%d1
	jge .L3278
	cmp.w 2(%a0),%d2
	jle .L3278
	cmp.w 6(%a0),%d3
	jlt .L3625
.L3278:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3277
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jhi .L3666
.L3282:
	tst.l %d2
	jne .L3284
.L3625:
	move.b 24(%a6),%d6
	jra .L3279
.L3662:
	move.w 22(%a6),%d2
	cmp.w 22(%a0),%d2
	jne .L3286
	move.l 8(%a0),%d3
	cmp.l 8(%a6),%d3
	jne .L3286
	move.l 12(%a0),%d4
	cmp.l 12(%a6),%d4
	sne %d2
	neg.b %d2
	tst.b %d2
	jne .L3286
	move.w 16(%a6),%d5
	cmp.w 16(%a0),%d5
	jne .L3286
	move.w 18(%a6),%d2
	cmp.w 18(%a0),%d2
	jne .L3286
	move.b 24(%a0),%d2
	cmp.b #1,%d2
	jls .L3667
	cmp.b #1,%d6
	jls .L3286
	cmp.b %d2,%d6
	jne .L3286
	cmp.b #4,%d6
	jeq .L3288
.L3289:
	move.b 32(%a0),%d4
	cmp.b 32(%a6),%d4
	jne .L3286
	move.w 26(%a6),%d5
	cmp.w 26(%a0),%d5
	jne .L3286
	move.w 28(%a6),%d2
	cmp.w 28(%a0),%d2
	jne .L3286
	move.w 30(%a6),%d3
	cmp.w 30(%a0),%d3
	jne .L3286
	move.w (%a6),%d4
	cmp.w (%a0),%d4
	jne .L3286
	move.w 2(%a6),%d5
	cmp.w 2(%a0),%d5
	jne .L3286
	move.w 4(%a6),%d2
	cmp.w 4(%a0),%d2
	jne .L3286
	move.w 6(%a6),%d3
	cmp.w 6(%a0),%d3
	jeq .L3283
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3285
	jra .L3279
.L3663:
	cmp.b 38(%a0),%d1
	jne .L3295
	cmp.w 32(%a0),%d5
	jne .L3295
	cmp.w 34(%a0),%d6
	jne .L3295
	move.w 36(%a0),%d3
	cmp.w %a1,%d3
	jne .L3295
	move.l 12(%a0),%d4
	move.l 16(%a0),-1182(%a5)
	move.l 20(%a0),-1218(%a5)
	move.l 24(%a0),-1210(%a5)
	move.l 28(%a0),-1198(%a5)
	move.l %d4,-880(%a5)
	move.l -1182(%a5),-876(%a5)
	move.l -1218(%a5),-872(%a5)
	move.l -1210(%a5),-868(%a5)
	move.l -1198(%a5),-864(%a5)
	clr.l %d0
	move.w 22(%a6),%d0
	move.l %d0,-(%sp)
	move.w 20(%a6),%d0
	move.l %d0,-(%sp)
	pea -880(%a5)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3304
.L3386:
	move.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3193
	jra .L3668
.L3642:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d1
	jra .L3187
.L3658:
	tst.b %d4
	jeq .L3191
	move.l %a0,%d7
	add.l %d0,%d7
	sub.l %a1,%a1
.L3146:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3378
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3146
.L3678:
	tst.l %a1
	jeq .L3143
	subq.l #1,%a1
	cmp.l -1226(%a5),%a1
	jls .L3143
	move.l %a1,-1226(%a5)
	tst.b %d2
	jeq .L3669
.L3149:
	tst.b -1186(%a5)
	jne .L3670
	move.w -1224(%a5),%d2
	addq.w #2,%d2
	move.w %d2,%d0
	moveq #15,%d3
	lsr.w %d3,%d0
	add.w %d2,%d0
	asr.w #1,%d0
	move.w -1150(%a5),%a0
	sub.w %d0,%a0
	move.w -1178(%a5),%d4
	cmp.w %a0,%d4
	jle .L3671
	move.w %a3,%d0
	lsl.w #1,%d0
	add.w %a3,%d0
	lsl.w #2,%d0
	sub.w %a3,%d0
	move.w %d0,%d5
	add.w #14,%d5
	moveq #46,%d4
	sub.w %d0,%d4
	move.w -1178(%a5),%d0
.L3162:
	move.l -1226(%a5),%d3
	addq.l #2,%d3
	bftst %d3{#28:#4}
	sne %d2
	extb.l %d2
	lsr.l #4,%d3
	move.l %d3,%a2
	sub.l %d2,%a2
	move.l -1202(%a5),%a3
	move.l 4088(%a3),%d2
	cmp.l -1206(%a5),%d2
	jcs .L3672
	move.l %d2,%d3
	lsl.l #4,%d3
	move.l %d3,%a1
	add.l %d2,%a1
	move.l %a1,%d3
	add.l %d3,%d3
	move.l %d3,%a1
	add.l -1162(%a5),%a1
	cmp.l -1206(%a5),%d2
	jne .L3673
.L3169:
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jeq .L3383
.L3679:
	cmp.b 339(%a3),%d3
	jeq .L3384
	moveq #1,%d6
	cmp.l -1210(%a5),%d6
	jcs .L3178
	move.w #339,%a0
	sub.l -1210(%a5),%a0
	moveq #1,%d7
	sub.l -1210(%a5),%d7
	move.l %d7,-1210(%a5)
.L3177:
	move.l -1218(%a5),%a3
	move.b %d3,(%a3,%a0.l)
	move.l -1210(%a5),340(%a3)
	move.w %d0,%d3
	add.w #15,%d3
	asr.w #4,%d3
	add.w %d3,%a2
	move.w %d0,%d3
	and.w #-16,%d3
	cmp.w -1166(%a5),%d3
	slt %d3
	neg.b %d3
	moveq #39,%d6
	cmp.l %d2,%d6
	scc %d2
	neg.b %d2
	and.b %d2,%d3
	jeq .L3182
	move.w %a2,%d2
	lsl.w #4,%d2
	cmp.w -1158(%a5),%d2
	jle .L3182
	tst.w %d4
	jle .L3674
	move.l -1210(%a5),%a3
	move.b g_anon_bfb1c096c034541d8c984892fa3fb0ab_16(%a3),25(%a1)
	move.w %d0,%d2
	asr.w #4,%d2
	move.w %d2,(%a1)
	move.w %d4,2(%a1)
	move.w %a2,4(%a1)
	add.w %d4,%d5
	move.w %d5,6(%a1)
	move.l -1222(%a5),8(%a1)
	clr.l 12(%a1)
	move.w %d1,16(%a1)
	clr.w 18(%a1)
	move.w %d0,20(%a1)
	move.w %d4,22(%a1)
	clr.b 24(%a1)
	move.l #1048576,26(%a1)
	clr.l 30(%a1)
	move.l -1202(%a5),%a2
	addq.l #1,4088(%a2)
.L3680:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3127
	jra .L3675
.L3656:
	move.l -1222(%a5),%a1
	add.l %d1,%a1
	move.l -1222(%a5),%a0
	clr.l %d0
.L3134:
	cmp.b #12,(%a0)
	jeq .L3376
.L3676:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3133
	cmp.b #12,(%a0)
	jne .L3676
.L3376:
	move.l %d0,%d1
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3677
.L3377:
	move.l -1222(%a5),%a0
	clr.l -1226(%a5)
	clr.l %d0
	clr.l %d5
	move.l %a0,%d6
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3135
.L3378:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3146
	jra .L3678
.L3657:
	sub.l %a1,%d5
	move.l %d6,%a0
	add.l %a1,%d6
	clr.b %d2
	jra .L3135
.L3673:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d3
	add.w #15,%d3
	asr.w #4,%d3
	add.w %a2,%d3
	move.l -1146(%a5),%a0
.L3174:
	cmp.w (%a0),%d3
	jle .L3175
	cmp.w 4(%a0),%d6
	jge .L3175
	move.w %d4,%d7
	add.w %d5,%d7
	cmp.w 2(%a0),%d7
	jle .L3175
	cmp.w 6(%a0),%d4
	jge .L3175
	move.w 22(%a0),%d4
	sub.w %d5,%d4
.L3175:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3174
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jne .L3679
.L3383:
	move.w #338,%a0
	clr.l -1210(%a5)
	jra .L3177
.L3674:
	moveq #1,%d4
	move.l -1210(%a5),%a3
	move.b g_anon_bfb1c096c034541d8c984892fa3fb0ab_16(%a3),25(%a1)
	move.w %d0,%d2
	asr.w #4,%d2
	move.w %d2,(%a1)
	move.w %d4,2(%a1)
	move.w %a2,4(%a1)
	add.w %d4,%d5
	move.w %d5,6(%a1)
	move.l -1222(%a5),8(%a1)
	clr.l 12(%a1)
	move.w %d1,16(%a1)
	clr.w 18(%a1)
	move.w %d0,20(%a1)
	move.w %d4,22(%a1)
	clr.b 24(%a1)
	move.l #1048576,26(%a1)
	clr.l 30(%a1)
	move.l -1202(%a5),%a2
	addq.l #1,4088(%a2)
	jra .L3680
.L3388:
	moveq #11,%d2
	jra .L3199
.L3385:
	move.l -1210(%a5),%a0
	clr.l -1222(%a5)
	clr.l %d0
	clr.l %d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d1
	jra .L3187
.L3652:
	tst.b 38(%a0)
	jne .L3312
	cmp.w #16,32(%a0)
	jne .L3312
	cmp.w 34(%a0),%d1
	jne .L3312
	cmp.w 36(%a0),%d3
	jne .L3312
	move.l 12(%a0),%d4
	move.l 20(%a0),%d3
	move.l 24(%a0),-1166(%a5)
	move.l 28(%a0),%a3
	move.l -1166(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1194(%a5)
.L3313:
	move.w 20(%a6),%d5
	clr.l %d2
	move.w 22(%a6),%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1166(%a5),-(%sp)
	move.l -1194(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1178(%a5),-(%sp)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip,%a4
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
	move.l -1166(%a5),-(%sp)
	move.l -1194(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	jra .L3304
.L3671:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jge .L3160
	move.w -1178(%a5),%d0
.L3160:
	cmp.w %a0,%d0
	jle .L3161
	move.w %a0,%d0
.L3161:
	move.w %a3,%d2
	lsl.w #1,%d2
	add.w %a3,%d2
	lsl.w #2,%d2
	move.w %d2,%a0
	sub.w %a3,%a0
	move.w %a0,%d5
	add.w #14,%d5
	moveq #46,%d4
	sub.w %a0,%d4
	jra .L3162
.L3291:
	move.l -1222(%a5),%a3
	move.l 246(%a3),%a1
	move.l %a1,%d0
	add.l #1280,%d0
.L3293:
	cmp.l #g_anon_73ebbb635eb1883826e4b54df23a8e50_9,(%a1)
	jeq .L3681
.L3310:
	lea (40,%a1),%a1
	cmp.l %d0,%a1
	jne .L3293
	pea 20.w
	move.l -1138(%a5),-(%sp)
	lea (-1050,%a5),%a0
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1049(%a5)
	jeq .L3304
	move.l -1048(%a5),%a0
	clr.l %d1
	move.w -1208(%a5),%d1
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
	move.l -1210(%a5),%d2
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
	move.l -1222(%a5),%a3
	move.l 262(%a3),%d1
	cmp.l %d1,%d6
	jcs .L3308
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l 246(%a3),%a1
	add.l %d0,%a1
	move.l #g_anon_73ebbb635eb1883826e4b54df23a8e50_9,(%a1)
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
.L3311:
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
	move.l -1178(%a5),-(%sp)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3304
.L3681:
	tst.b 38(%a1)
	jne .L3310
	cmp.w #16,32(%a1)
	jne .L3310
	cmp.w 34(%a1),%d3
	jne .L3310
	tst.w 36(%a1)
	jne .L3310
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
	move.l -1178(%a5),-(%sp)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3304
.L3670:
	move.l -1230(%a5),%a2
	move.b 2(%a2),%d2
	move.l -1218(%a5),%a0
	addq.l #6,%a0
	clr.l %d0
	move.l -1122(%a5),%a1
.L3153:
	cmp.b 12(%a0),%d2
	jeq .L3682
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3153
	move.w -1150(%a5),%d4
	move.w #60,%a1
	move.w -1224(%a5),%d3
	addq.w #2,%d3
	move.w %d3,%d0
	moveq #15,%d5
	lsr.w %d5,%d0
	add.w %d3,%d0
	asr.w #1,%d0
	move.w %d4,%a0
	sub.w %d0,%a0
	move.w -1178(%a5),%d6
	cmp.w %a0,%d6
	jle .L3615
.L3685:
	move.w %a3,%d0
	lsl.w #1,%d0
	add.w %a3,%d0
	lsl.w #2,%d0
	move.w %d0,%a0
	sub.w %a3,%a0
	move.w %a0,%d5
	add.w #14,%d5
	move.w %a1,%d4
	sub.w %d5,%d4
	move.w -1178(%a5),%d0
	move.w %d0,%a3
	add.w %d3,%a3
	moveq #-17,%d3
	sub.w %a0,%d3
	move.w %d3,%a4
	lea (-726,%a5),%a0
	move.w #10,%a1
	add.l -1218(%a5),%a1
	clr.l %d3
	move.l %d1,-1118(%a5)
	move.l -1130(%a5),%d6
.L3165:
	move.l (%a0),%a2
	tst.l %a2
	jeq .L3382
	moveq #5,%d7
	cmp.l 4(%a0),%d7
	jcc .L3159
	clr.w %d1
	move.b 5(%a2),%d1
.L3171:
	addq.l #1,%d3
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3172
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3172
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3183
	moveq #8,%d2
.L3184:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d4
	jge .L3172
	move.w %d4,%d2
	add.w %d5,%d2
	cmp.w %d7,%d2
	jle .L3172
	move.w %a4,%d4
	add.w %d7,%d4
.L3172:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d3
	jne .L3165
	move.l -1118(%a5),%d1
	jra .L3162
.L3382:
	moveq #50,%d1
	jra .L3171
.L3183:
	cmp.w #16,%d2
	jls .L3184
	moveq #16,%d2
	jra .L3184
.L3398:
	moveq #11,%d3
	muls.l %d3,%d1
	move.l %d1,-1106(%a5)
	moveq #16,%d4
	add.l %d1,%d4
	move.l %d4,-1102(%a5)
	muls.l -1194(%a5),%d4
	move.l %d4,-1130(%a5)
	move.l %d4,%d0
	add.l %d0,%d0
	moveq #2,%d5
	or.l %d0,%d5
	move.l %d5,-(%sp)
	move.l -1138(%a5),-(%sp)
	lea (-1044,%a5),%a0
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jeq .L3304
	jra .L3653
.L3384:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1210(%a5)
	jra .L3177
.L3394:
	clr.l %d4
	clr.l %d0
	jra .L3245
.L3403:
	clr.l -1230(%a5)
	move.w #56,-1222(%a5)
	clr.w %d6
	jra .L3347
.L3402:
	clr.b -1226(%a5)
	jra .L3346
.L3660:
	move.l -1202(%a5),%a2
	move.l 1360(%a2),-1210(%a5)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	tst.l -1210(%a5)
	jeq .L3252
	move.l -1210(%a5),%d0
	lsl.l #4,%d0
	add.l -1210(%a5),%d0
	add.l %d0,%d0
	add.l %a2,%d0
	move.l %d0,-1198(%a5)
	move.l 330(%a4),-1182(%a5)
	move.l 334(%a4),-1194(%a5)
	move.l 318(%a4),-1186(%a5)
	move.l -1182(%a5),%d2
	muls.l -1194(%a5),%d2
	move.l %d2,-1230(%a5)
	move.l -1182(%a5),%d3
	lsl.l #6,%d3
	move.l %d3,-1170(%a5)
	move.l %a3,-1226(%a5)
	sub.l %a3,%a3
	clr.l -1210(%a5)
	move.l %d7,-1142(%a5)
	move.l -1226(%a5),-1122(%a5)
	move.l %a4,-1138(%a5)
.L3253:
	move.l -1206(%a5),%a0
	move.l 4088(%a0),%d2
	cmp.l %a3,%d2
	jls .L3256
	move.l %a2,-(%sp)
	move.l -1122(%a5),-(%sp)
	jsr f__RNvXsj_NtCsh31Sm7PN0ZH_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jeq .L3257
.L3265:
	lea (34,%a2),%a2
	addq.l #1,%a3
	moveq #34,%d6
	add.l %d6,-1122(%a5)
	cmp.l -1198(%a5),%a2
	jne .L3253
	move.l -1142(%a5),%d7
	move.l -1138(%a5),%a4
	jra .L3252
.L3297:
	move.l -1210(%a5),%d6
	add.l %d6,%d6
	move.l -1198(%a5),%d5
	muls.l %d6,%d5
	move.l %d5,%a3
	move.l -1170(%a5),-1182(%a5)
	move.l -1182(%a5),%d0
	or.l %d2,%d0
	cmp.l #2097151,%d0
	jhi .L3303
	move.b -1187(%a5),%d0
	and.b #1,%d0
	jne .L3303
	move.l %d5,-(%sp)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3304
	move.l -1054(%a5),-1218(%a5)
	lsl.w #3,%d3
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1210(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1170(%a5)
	move.l -1198(%a5),%d0
	lsl.l #6,%d0
	or.w -1208(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1242(%a5),%a0
	move.l -1238(%a5),%a1
	move.l %a0,-1194(%a5)
	move.l %a1,-1190(%a5)
	move.l -1170(%a5),%a4
	jra .L3306
.L3392:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3683
.L3682:
	lsl.l #4,%d0
	lea -726(%a5,%d0.l),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L3684
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3159
	clr.w %d3
	move.b 5(%a0),%d3
.L3155:
	move.l -1218(%a5),%a2
	lea 6(%a2,%d0.l),%a0
	move.w 4(%a0),%d4
	move.w 6(%a0),%a1
	subq.w #3,%a1
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jhi .L3166
.L3706:
	moveq #8,%d0
.L3167:
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3707:
	move.w -1224(%a5),%d3
	addq.w #2,%d3
	move.w %d3,%d0
	moveq #15,%d5
	lsr.w %d5,%d0
	add.w %d3,%d0
	asr.w #1,%d0
	move.w %d4,%a0
	sub.w %d0,%a0
	move.w -1178(%a5),%d6
	cmp.w %a0,%d6
	jgt .L3685
.L3615:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jlt .L3686
	cmp.w %a0,%d0
	jgt .L3687
.L3164:
	move.w %a3,%d2
	lsl.w #1,%d2
	add.w %a3,%d2
	lsl.w #2,%d2
	move.w %d2,%a0
	sub.w %a3,%a0
	move.w %a0,%d5
	add.w #14,%d5
	move.w %a1,%d4
	sub.w %d5,%d4
.L3699:
	move.w %d0,%a3
	add.w %d3,%a3
	moveq #-17,%d3
	sub.w %a0,%d3
	move.w %d3,%a4
	lea (-726,%a5),%a0
	move.w #10,%a1
	add.l -1218(%a5),%a1
	clr.l %d3
	move.l %d1,-1118(%a5)
	move.l -1130(%a5),%d6
	jra .L3165
.L3314:
	move.l -1210(%a5),%d3
	add.l %d2,%d3
	clr.l %d0
.L3316:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3688
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3316
	move.l -1210(%a5),-(%sp)
	move.l %d2,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,-1134(%a5)
.L3320:
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
.L3325:
	move.l %d4,%a0
	clr.l %d0
.L3326:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3689
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3326
.L3626:
	move.l -1134(%a5),%d0
	addq.l #2,%d0
	bftst %d0{#28:#4}
	sne %d3
	extb.l %d3
	lsr.l #4,%d0
	sub.l %d3,%d0
	move.l %d0,-1166(%a5)
	add.l %d0,%d0
	move.l %d0,-1194(%a5)
	jra .L3315
.L3664:
	moveq #2,%d4
	move.l %d4,-1194(%a5)
	jra .L3298
.L3640:
	and.l #255,%d0
	move.l %d0,%a2
	moveq #9,%d1
	cmp.l %a6,%d1
	jcc .L3060
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a6,%d0
	jhi .L3105
	moveq #1,%d6
	move.l %d5,%a1
	move.l -1202(%a5),%a3
	move.l %a0,-1218(%a5)
	move.l %a4,-1222(%a5)
.L3103:
	move.l %a6,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3105
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3106
	move.l -1218(%a5),%a0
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
	move.b 3(%a0),-1230(%a5)
	move.b 2(%a0),%d7
	move.b 1(%a0),%d5
	move.b (%a0),-1226(%a5)
	move.w %a1,%d0
	ext.l %d0
	lsl.l #4,%d0
	or.b 15(%a0),%d4
	move.l %d4,4092(%a3,%d0.l)
	move.w %d3,4096(%a3,%d0.l)
	move.w %d2,4098(%a3,%d0.l)
	move.w %d1,4100(%a3,%d0.l)
	move.b -1226(%a5),4102(%a3,%d0.l)
	move.b %d5,4103(%a3,%d0.l)
	move.b %d7,4104(%a3,%d0.l)
	move.b -1230(%a5),4105(%a3,%d0.l)
	move.w %a4,4106(%a3,%d0.l)
	move.l 4732(%a3),%a1
	addq.l #1,%a1
	move.l %a1,4732(%a3)
.L3106:
	cmp.l %a2,%d6
	jeq .L3690
.L3104:
	move.l -1218(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	move.l %d6,%d1
	lsl.l #4,%d1
	add.l %d1,%d0
	addq.l #1,%d6
	cmp.l %a6,%d0
	jls .L3103
.L3105:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3256:
	tst.l %d2
	jeq .L3259
.L3257:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	move.l -1206(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.w 20(%a2),%d0
	move.l -1118(%a5),%a0
.L3260:
	cmp.w 20(%a0),%d0
	jeq .L3691
.L3261:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3260
.L3259:
	move.w (%a2),%a4
	move.w 2(%a2),%d7
	move.w 4(%a2),-1218(%a5)
	move.w 6(%a2),%d6
	move.w %a4,%d1
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3692
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3693
.L3269:
	asr.w #4,%d0
	cmp.w -1218(%a5),%d0
	jle .L3270
	move.w -1218(%a5),%d0
.L3270:
	move.w %d7,%a0
	tst.w %d7
	jlt .L3694
	move.w %d6,%a1
	cmp.w #179,%d6
	jgt .L3395
.L3696:
	move.w %d6,%d3
.L3272:
	cmp.w %d1,%d0
	jle .L3265
	move.w %a1,%d2
	cmp.w %a0,%d2
	jle .L3265
	tst.l -1182(%a5)
	jeq .L3250
	move.w %d0,%a1
	sub.w %d1,%a1
	move.w %a0,%d2
	ext.l %d2
	move.l #1024,%d5
	divu.l -1182(%a5),%d5
	move.w %d3,%d4
	sub.w %a0,%d4
	and.l #65535,%d4
	add.l %d2,%d4
	move.l %a1,%d0
	add.l %d0,%d0
	move.w -1192(%a5),%a6
	sub.w %d0,%a6
	move.l -1178(%a5),%a0
	move.l 16(%a0),%d3
	move.w %d3,%a0
	sub.w %d0,%a0
	move.w %a0,-1166(%a5)
	move.w %d1,%d0
	lsl.w #1,%d0
	and.l #65535,%d0
	move.l -1186(%a5),%d1
	add.l %d0,%d1
	move.l -1178(%a5),%a0
	muls.l 12(%a0),%d3
	move.l %d3,-1226(%a5)
	move.l (%a0),%d3
	add.l %d0,%d3
	move.w %a1,%d0
	and.w #63,%d0
	move.w %d0,-1220(%a5)
	move.w %a4,-1146(%a5)
	move.l %a3,%a4
	move.l %a2,%a3
	move.w %d7,-1134(%a5)
	move.w %d6,-1130(%a5)
	move.l -1170(%a5),%d6
	move.w -1166(%a5),%d7
	move.l %d1,%a2
	move.l -1122(%a5),-1166(%a5)
	move.l %d3,-1150(%a5)
.L3274:
	move.l %d4,%d3
	sub.l %d2,%d3
	cmp.l %d3,%d5
	jcc .L3275
	move.l %d5,%d3
.L3275:
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #2544,14676032
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	move.w %a6,14676068
	move.w %d7,14676070
	move.l -1230(%a5),%d0
	muls.l %d2,%d0
	add.l %a2,%d0
	move.l %d0,14676048
	move.l -1226(%a5),%d0
	muls.l %d2,%d0
	add.l -1150(%a5),%d0
	move.l %d0,14676052
	move.l %d6,%d0
	muls.l %d3,%d0
	move.w -1220(%a5),%d1
	or.l %d1,%d0
	move.w %d0,14676056
	add.l %d3,%d2
	cmp.l %d4,%d2
	jcs .L3274
	move.l %a3,%a2
	move.l %a4,%a3
	move.w -1146(%a5),%a4
	move.w -1134(%a5),%d7
	move.w -1130(%a5),%d6
	move.l -1166(%a5),-1122(%a5)
	moveq #39,%d2
	cmp.l -1210(%a5),%d2
	jcs .L3265
	move.w -1208(%a5),%d4
	move.w %a4,-660(%a5,%d4.w*8)
	move.w %d7,-658(%a5,%d4.w*8)
	move.w -1218(%a5),-656(%a5,%d4.w*8)
	move.w %d6,-654(%a5,%d4.w*8)
	move.l -340(%a5),%d5
	addq.l #1,%d5
	move.l %d5,-1210(%a5)
	move.l %d5,-340(%a5)
	jra .L3265
.L3691:
	move.w 22(%a2),%d1
	cmp.w 22(%a0),%d1
	jne .L3261
	move.l 8(%a0),%d2
	cmp.l 8(%a2),%d2
	jne .L3261
	move.l 12(%a0),%d3
	cmp.l 12(%a2),%d3
	sne %d1
	neg.b %d1
	tst.b %d1
	jne .L3261
	move.w 16(%a2),%d4
	cmp.w 16(%a0),%d4
	jne .L3261
	move.w 18(%a2),%d5
	cmp.w 18(%a0),%d5
	jne .L3261
	move.b 24(%a0),%d2
	move.b 24(%a2),%d1
	cmp.b #1,%d2
	jls .L3695
	cmp.b #1,%d1
	jls .L3261
	cmp.b %d2,%d1
	jne .L3261
	cmp.b #4,%d2
	jeq .L3263
.L3264:
	move.b 32(%a0),%d7
	cmp.b 32(%a2),%d7
	jne .L3261
	move.w 26(%a2),%d1
	cmp.w 26(%a0),%d1
	jne .L3261
	move.w 28(%a2),%d2
	cmp.w 28(%a0),%d2
	jne .L3261
	move.w 30(%a2),%d3
	cmp.w 30(%a0),%d3
	jne .L3261
	move.w (%a2),%d4
	cmp.w (%a0),%d4
	jne .L3261
	move.w 2(%a2),%d5
	cmp.w 2(%a0),%d5
	jne .L3261
	move.w 4(%a2),%d6
	cmp.w 4(%a0),%d6
	jne .L3261
	move.w 6(%a2),%d7
	cmp.w 6(%a0),%d7
	jeq .L3265
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3260
	jra .L3259
.L3693:
	add.w #15,%d0
	jra .L3269
.L3694:
	sub.l %a0,%a0
	move.w %d6,%a1
	cmp.w #179,%d6
	jle .L3696
.L3395:
	move.w #180,%a1
	move.w %a1,%d3
	jra .L3272
.L3692:
	clr.w %d1
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3269
	jra .L3693
.L3654:
	clr.l %d0
	move.l -1230(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1222(%a5),%d1
	jra .L3350
.L3645:
	tst.b %d0
	jne .L3114
	clr.b -1186(%a5)
	jra .L3117
.L3653:
	move.l -1042(%a5),-1122(%a5)
	move.l -1130(%a5),-(%sp)
	clr.l -(%sp)
	move.l -1122(%a5),-(%sp)
	jsr memset
	muls.l -1194(%a5),%d3
	move.l %d3,-1074(%a5)
	move.l -1194(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1150(%a5)
	lea (12,%sp),%sp
	tst.l -1210(%a5)
	jeq .L3399
	move.l %d2,-1182(%a5)
	move.l -1210(%a5),-1198(%a5)
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
.L3330:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3697
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3330
	move.l -1182(%a5),%a1
	move.b -1146(%a5),-1142(%a5)
	move.l -1198(%a5),%d0
.L3329:
	moveq #1,%d1
	cmp.l -1218(%a5),%d1
	jcc .L3138
	move.l %d7,-1098(%a5)
	move.l %d2,-1094(%a5)
.L3334:
	move.l -1170(%a5),%a3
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
	move.l %a0,-1234(%a5)
	move.l -1218(%a5),%a3
	cmp.l %a3,%a0
	jhi .L3139
	move.l %a3,%a0
	sub.l -1234(%a5),%a0
	cmp.l %d7,%a0
	jcs .L3142
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %a0,%d1
	jhi .L3142
	tst.l %d0
	jne .L3332
.L3341:
	tst.b -1142(%a5)
	jne .L3333
	move.l -1074(%a5),%d2
	add.l %d2,-1150(%a5)
	move.l -1198(%a5),%d0
	jeq .L3698
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
	jra .L3330
.L3687:
	move.w %a0,%d0
	move.w %a3,%d2
	lsl.w #1,%d2
	add.w %a3,%d2
	lsl.w #2,%d2
	move.w %d2,%a0
	sub.w %a3,%a0
	move.w %a0,%d5
	add.w #14,%d5
	move.w %a1,%d4
	sub.w %d5,%d4
	jra .L3699
.L3686:
	move.w -1178(%a5),%d0
	cmp.w %a0,%d0
	jle .L3164
	jra .L3687
.L3332:
	move.l -1234(%a5),%a3
	add.l -1170(%a5),%a3
	move.l %a3,-1234(%a5)
	tst.b %d4
	jeq .L3191
	move.l %a1,%a3
	move.l %a1,%d5
	add.l %d0,%d5
	move.l %a1,%a0
	sub.l %a1,%a1
.L3337:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3401
	and.l #255,%d0
	move.l -1234(%a5),%a4
	add.l %d0,%a4
.L3336:
	clr.l %d0
	move.b (%a4),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d5,%a0
	jne .L3337
	move.l -1134(%a5),%d0
	addq.l #1,%d0
	tst.l %a1
	jne .L3338
	move.w #1,%a1
.L3338:
	sub.l %a1,%d0
	lsr.l #1,%d0
	move.l %d0,%a4
	move.l -1134(%a5),%d2
	move.l %d7,-1242(%a5)
.L3339:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3340
.L3701:
	clr.l %d1
	move.b %d0,%d1
	move.l -1234(%a5),%a0
	clr.l %d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d2,%a0
	jhi .L3341
	tst.b %d0
	jne .L3700
.L3343:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jeq .L3341
.L3632:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcs .L3701
.L3340:
	move.l -1234(%a5),%a1
	clr.l %d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d2,%d0
	jhi .L3341
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L3632
	jra .L3341
.L3333:
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1130(%a5),%d3
	add.l -1122(%a5),%d3
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	clr.w 14676068
	clr.w 14676066
	clr.w 14676064
	clr.w 14676070
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.l #14676048,%a3
	move.l -1122(%a5),(%a3)
	move.l #14676044,%a4
	move.l -1122(%a5),(%a4)
	move.l #14676040,%a0
	move.l -1122(%a5),(%a0)
	move.l #14676052,%a1
	move.l %d3,(%a1)
	move.l -1102(%a5),%d5
	lsl.l #6,%d5
	move.l -1166(%a5),%d0
	or.l %d5,%d0
	move.l #14676056,%a0
	move.w %d0,(%a0)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.l %d3,(%a3)
	move.l -1194(%a5),%d0
	add.l %d3,%d0
	move.l %d0,(%a4)
	move.l -1166(%a5),%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	move.l #14676040,%a1
	move.l %d0,(%a1)
	move.l #14676052,%a3
	move.l %d3,(%a3)
	move.l %d5,%d0
	add.l #65408,%d0
	or.l -1166(%a5),%d0
	move.l #14676056,%a0
	move.w %d0,(%a0)
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	move.l -1222(%a5),%a3
	move.l 262(%a3),%d1
	moveq #31,%d0
	cmp.l %d1,%d0
	jcs .L3308
	move.w #14,%a3
	add.l -1106(%a5),%a3
	move.l -1194(%a5),%d4
	add.l -1122(%a5),%d4
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l -1222(%a5),%a1
	move.l 246(%a1),%a0
	add.l %d0,%a0
	move.l %d2,(%a0)
	move.l -1210(%a5),%d0
	swap %d0
	clr.w %d0
	moveq #16,%d1
	swap %d1
	or.b -1070(%a5),%d1
	move.l %d1,32(%a0)
	move.l %d0,36(%a0)
	move.l %d4,12(%a0)
	clr.l 16(%a0)
	move.l %d3,20(%a0)
	move.l -1166(%a5),24(%a0)
	move.l %a3,28(%a0)
	move.w 20(%a6),%d5
	clr.l %d2
	move.w 22(%a6),%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1166(%a5),-(%sp)
	move.l -1194(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1178(%a5),-(%sp)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit5strip,%a4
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
	move.l -1166(%a5),-(%sp)
	move.l -1194(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	jra .L3304
.L3700:
	move.l %a4,%d0
	and.l #15,%d0
	move.l %d0,-(%sp)
	move.l -1194(%a5),-(%sp)
	move.l %a4,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	add.l -1150(%a5),%d0
	move.l -1122(%a5),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l -1242(%a5),%d0
	move.l -1234(%a5),%a1
	pea (%a1,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L3632
	jra .L3341
.L3644:
	clr.l %d0
	move.b 186(%a4),%d0
	move.l %d0,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -1010(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -998(%a5),%d6
	move.b %d6,%d2
	add.b -997(%a5),%d2
	move.b %d2,-1226(%a5)
	move.b 70(%a4),%d0
	lea (16,%sp),%sp
	cmp.b #4,%d0
	jhi .L3056
	lea (6,%a4),%a6
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a6,%d0
	move.w 598(%a4),-1230(%a5)
	move.w -1230(%a5),%d7
	add.w #320,%d7
	move.w %d7,-1222(%a5)
	move.b 187(%a4),%d7
	move.l 538(%a4),-1174(%a5)
	move.w -1230(%a5),%a2
	addq.w #2,%a2
	move.w %a2,-1182(%a5)
	move.w -1230(%a5),%d2
	add.w #318,%d2
	move.w %d2,-1178(%a5)
	move.l %a4,-1202(%a5)
	clr.l -1170(%a5)
	clr.l %d3
	move.b -1226(%a5),%d3
	move.l %d3,-1186(%a5)
	move.l %d0,-1166(%a5)
.L3061:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
.L3062:
.L3537:
	tst.l %a2
	jeq .L3372
	cmp.b -1226(%a5),%d6
	jcc .L3372
	clr.l %d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3702
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3067:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3703
	cmp.b #-1,(%a0)
	jne .L3069
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3067
	move.b -1226(%a5),%d6
.L3063:
.L3372:
	move.l %a6,%a2
.L3073:
	cmp.l -1166(%a5),%a6
	jeq .L3704
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3372
	move.l 558(%a4),%d4
	move.l 562(%a4),%d5
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -932(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.b -918(%a5),-1202(%a5)
	move.w 8(%a2),-1218(%a5)
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -948(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.w 4(%a2),%d4
	lea (32,%sp),%sp
	cmp.w -1230(%a5),%d4
	sgt %d0
	neg.b %d0
	cmp.w -1222(%a5),%d4
	slt %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L3372
	tst.b %d3
	jeq .L3372
	move.w -944(%a5),%d1
	clr.l %d0
	move.b -1202(%a5),%d0
	mulu.w -1218(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1202(%a5)
.L3072:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1210(%a5)
	move.l %d1,-1206(%a5)
	move.l -1174(%a5),%a2
	move.l (%a2),%d5
	move.l 4(%a2),-1218(%a5)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea 1.w
	move.l -1218(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l #f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,-1198(%a5)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	move.w -1182(%a5),%d3
	add.w %d0,%d3
	cmp.w %d3,%d4
	jlt .L3076
	move.w -1178(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3077
	move.w %d3,%d1
.L3077:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3076
	move.w %d4,%d3
.L3076:
	cmp.w #171,%d2
	jgt .L3373
	cmp.w #8,%d2
	jge .L3080
	moveq #8,%d2
.L3080:
	tst.l -1170(%a5)
	jne .L3705
.L3079:
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
.L3711:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
	jra .L3537
.L3684:
	moveq #50,%d3
	move.l -1218(%a5),%a2
	lea 6(%a2,%d0.l),%a0
	move.w 4(%a0),%d4
	move.w 6(%a0),%a1
	subq.w #3,%a1
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jls .L3706
.L3166:
	cmp.w #16,%d0
	jls .L3167
	moveq #16,%d0
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3707
.L3237:
	moveq #2,%d6
	cmp.l %a1,%d6
	jcc .L3241
	clr.l %d6
	move.b 2(%a0),%d6
	moveq #10,%d0
	lsl.l %d0,%d6
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	cmp.l %d6,%d1
	jcs .L3242
	sub.l %d6,%d1
	jra .L3244
.L3401:
	move.l -1234(%a5),%a4
	jra .L3336
.L3697:
	sub.l %d1,-1198(%a5)
	move.l -1182(%a5),%a1
	add.l %d1,-1182(%a5)
	clr.b -1142(%a5)
	jra .L3329
.L3698:
	move.b -1146(%a5),-1142(%a5)
	move.l -1182(%a5),%a1
	jra .L3334
.L3689:
	move.l %d5,%a1
	sub.l %d0,%a1
	move.l %d4,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d4,%d3
	add.l %d5,%d3
	cmp.l %d5,%d0
	jeq .L3626
	move.l %a0,%d4
	move.l %a1,%d5
	move.l %d4,%a0
	clr.l %d0
	jra .L3326
.L3690:
	move.l %a1,%d5
	move.l -1222(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3095
	move.l -1202(%a5),%a3
	lea (4092,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-980,%d3
.L3098:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3099:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3101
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
	jne .L3099
.L3101:
	lea (16,%a3),%a3
	cmp.l %d5,%d4
	jeq .L3095
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3099
.L3688:
	move.l -1210(%a5),%d5
	sub.l %d0,%d5
	move.l %d5,-1198(%a5)
	move.l %d2,%d5
	add.l %d0,%d5
	clr.l %d4
	move.b %d6,%d4
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,%a3
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %d0,%a4
	tst.l -1198(%a5)
	jne .L3708
.L3318:
	move.l -1198(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %a4,-1134(%a5)
	cmp.l %a4,%d0
	jls .L3320
	move.l %d0,-1134(%a5)
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
	jra .L3325
.L3391:
	move.l %a0,%a6
	jra .L3201
.L3704:
	cmp.w #2,222(%a4)
	jne .L3057
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3708:
	move.l %d3,%d1
	move.l -1198(%a5),-1194(%a5)
.L3319:
	move.l %d5,%a0
	clr.l %d0
.L3321:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3709
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3321
	move.l -1194(%a5),-1198(%a5)
	jra .L3318
.L3702:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3067
.L3069:
	move.b %d0,%d6
	moveq #0,%d5
	not.b %d5
	and.l %d1,%d5
	move.l %d5,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -860(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -850(%a5),%d0
	move.w -1230(%a5),%d1
	lea (16,%sp),%sp
	cmp.w %d1,%d0
	jle .L3070
	move.w %d0,%d1
.L3070:
	add.w -846(%a5),%d0
	cmp.w -1222(%a5),%d0
	jle .L3071
	move.w -1222(%a5),%d0
.L3071:
	cmp.w %d1,%d0
	jle .L3537
	tst.b %d3
	jeq .L3537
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
	move.l %d1,-1154(%a5)
	clr.l -1158(%a5)
	move.l -1158(%a5),%d0
	move.l -1154(%a5),%d1
	swap %d0
	swap %d1
	move.w %d1,%d0
	clr.w %d1
	move.l %d0,%d3
	or.w -852(%a5),%d3
	bfextu %d1{#0:#16},%d4
	move.w %d3,%d1
	jra .L3072
.L3399:
	move.l %d2,%a1
	move.b -1146(%a5),-1142(%a5)
	clr.l %d0
	move.l %d2,-1182(%a5)
	clr.l -1198(%a5)
	jra .L3329
.L3709:
	move.l -1194(%a5),%d1
	sub.l %d0,%d1
	move.l %d1,-1198(%a5)
	add.l %d5,%d0
	move.l %d0,-1182(%a5)
	move.l %a1,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	cmp.l %a4,%d0
	jls .L3323
	move.l %d0,%a4
.L3323:
	move.l -1194(%a5),%d1
	add.l %d5,%d1
	tst.l -1198(%a5)
	jeq .L3396
	move.l -1198(%a5),-1194(%a5)
	move.l -1182(%a5),%d5
	move.l %d5,%a0
	clr.l %d0
	jra .L3321
.L3667:
	cmp.b #1,%d6
	jhi .L3286
.L3288:
	move.b 25(%a0),%d3
	cmp.b 25(%a6),%d3
	jne .L3286
	cmp.b %d2,%d6
	jeq .L3289
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3285
	jra .L3279
.L3396:
	move.l -1182(%a5),%d5
	clr.l -1198(%a5)
	jra .L3318
.L3303:
	move.l %a3,%d5
	lsl.l #3,%d5
	pea (%a3,%d5.l)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3304
	move.l -1054(%a5),%d4
	add.l %d4,%d5
	move.l %d5,-1218(%a5)
	move.l %a3,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	add.l %d4,%d0
	move.l %d0,-1182(%a5)
	move.l -1242(%a5),%a0
	move.l -1238(%a5),%a1
	move.l %a0,-1030(%a5)
	move.l %a1,-1026(%a5)
	clr.l %d5
	move.w -1196(%a5),%d5
	move.l %d5,%d0
	lsl.l #2,%d0
	add.l %d5,%d0
	clr.l -1068(%a5)
	move.l %a1,%d1
	and.l #256,%d1
	move.l %d1,-1064(%a5)
	move.l -1068(%a5),%d1
	or.l -1064(%a5),%d1
	jne .L3710
	muls.l %d6,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	jsr memcpy
	move.l %a3,%d0
	add.l %d0,%d0
	pea (%a3,%d0.l)
	move.l -1170(%a5),-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr memcpy
	lea (24,%sp),%sp
	lsl.w #3,%d3
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1210(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1170(%a5)
	move.l -1198(%a5),%d0
	lsl.l #6,%d0
	or.w -1208(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1242(%a5),%a0
	move.l -1238(%a5),%a1
	move.l %a0,-1194(%a5)
	move.l %a1,-1190(%a5)
	move.l -1170(%a5),%a4
	jra .L3306
.L3710:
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
	move.l -1170(%a5),-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr (%a3)
	lea (32,%sp),%sp
	lsl.w #3,%d3
	jsr f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,14676068
	move.w %d3,14676066
	move.w %d3,14676064
	clr.w 14676070
	move.l -1210(%a5),%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	move.l %d0,-1170(%a5)
	move.l -1198(%a5),%d0
	lsl.l #6,%d0
	or.w -1208(%a5),%d0
	move.w %d0,%a3
	clr.l %d3
	moveq #2,%d5
	move.l -1242(%a5),%a0
	move.l -1238(%a5),%a1
	move.l %a0,-1194(%a5)
	move.l %a1,-1190(%a5)
	move.l -1170(%a5),%a4
	jra .L3306
.L3695:
	cmp.b #1,%d1
	jhi .L3261
.L3263:
	move.b 25(%a0),%d6
	cmp.b 25(%a2),%d6
	jne .L3261
	cmp.b %d2,%d1
	jeq .L3264
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3260
	jra .L3259
.L3373:
	move.w #172,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3711
.L3705:
	addq.w #4,%d0
	move.w %d0,-1194(%a5)
.L3081:
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
.L3082:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3712
.L3083:
	move.l 4(%a2),-(%sp)
	move.l (%a2),-(%sp)
	pea 1.w
	move.l -1218(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l -1198(%a5),%a0
	jsr (%a0)
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	add.w -1194(%a5),%d0
	cmp.w %d0,%d4
	jge .L3084
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3713
.L3085:
	cmp.w #9,%d0
	jgt .L3084
	move.l -1162(%a5),%d5
	cmp.w #168,%d2
	jhi .L3714
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
	jra .L3082
.L3084:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3079
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3083
.L3712:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3083
.L3713:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3085
.L3714:
	addq.w #3,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3711
.L3703:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3241:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3138:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3139:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3060:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3056:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3639:
	pea g_anon_bbd24ce825e1172a21854946f111ae95_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3096:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3280:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3348:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3250:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3110:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3672:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3178:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3242:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3247:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3308:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3159:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3352:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3225:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3649:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3650:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3651:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3220:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3216:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3204:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3238:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3142:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3191:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3231:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3659:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d3
.L3716:
	tst.l 68(%sp)
	jeq .L3715
	move.l 2240(%a1),%d2
	move.l 68(%sp),%d4
	add.l %a0,%d4
	move.l %d2,%d0
.L3724:
	addq.l #1,%a0
	cmp.l #1999,%d0
	jhi .L3725
	move.b -1(%a0),%d1
	cmp.b #32,%d1
	jcc .L3726
	moveq #32,%d1
.L3726:
	move.b %d1,(%a1,%d0.l)
	move.l 2240(%a1),%d0
	addq.l #1,%d0
	move.l %d0,2240(%a1)
.L3725:
	cmp.l %d4,%a0
	jne .L3724
	cmp.l %d0,%d2
	jcc .L3715
	move.l 2244(%a1),%a0
	moveq #39,%d1
	cmp.l %a0,%d1
	jcs .L3715
	move.l 60(%sp),%d4
	subq.l #4,%d4
	cmp.l #2000,%d0
	jhi .L3728
	move.l %d0,%d6
	sub.l %d2,%d6
	lea (%a1,%d2.l),%a3
	moveq #1,%d1
	cmp.l 60(%sp),%d1
	jcc .L3720
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d1
	cmp.l 60(%sp),%d1
	jcc .L3721
	cmp.l %d4,%d7
	jhi .L3729
.L3723:
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %d4,%d1
	jhi .L3729
	tst.b %d5
	jne .L3730
	tst.l %d6
	jne .L3754
.L3743:
	moveq #1,%d6
.L3731:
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
	jls .L3715
	moveq #39,%d2
	cmp.l %a0,%d2
	jcs .L3715
.L3727:
	cmp.l #2000,%d0
	jhi .L3728
	move.l %d0,%d6
	sub.l %d1,%d6
	lea (%a1,%d1.l),%a3
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	cmp.l %d4,%d7
	jhi .L3729
	move.l %d1,%d2
	jra .L3723
.L3715:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3730:
	tst.l %d6
	jeq .L3743
	add.l %a1,%d0
	move.l %d0,40(%sp)
	clr.l %d1
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3734:
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jhi .L3735
.L3756:
	lea (4,%a2),%a5
.L3736:
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jhi .L3755
.L3737:
	addq.l #1,%a3
	addq.l #1,%a4
	cmp.l 40(%sp),%a3
	jeq .L3731
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jls .L3756
.L3735:
	and.l #255,%d0
	lea 4(%a2,%d0.l),%a5
	cmp.b #32,%d7
	jne .L3736
	move.l %a4,44(%sp)
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jls .L3737
.L3755:
	tst.l 44(%sp)
	jne .L3738
	move.l %a4,44(%sp)
.L3738:
	move.l 44(%sp),%d6
	jne .L3731
	moveq #1,%d6
	jra .L3731
.L3728:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_39_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3754:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3729:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3721:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3720:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCsjMaz31S5TYM_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCsjMaz31S5TYM_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCsjMaz31S5TYM_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 35(%sp),19(%sp)
.L3758:
	clr.l %d0
	move.b 27(%sp),%d0
	move.w .L3761(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3761:
	.word .L3757-.L3761
	.word .L3767-.L3761
	.word .L3766-.L3761
	.word .L3765-.L3761
	.word .L3764-.L3761
	.word .L3763-.L3761
	.word .L3757-.L3761
	.word .L3762-.L3761
	.word .L3757-.L3761
.L3760:
.L3757:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3763:
	pea 201.w
	pea 45.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_31_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_32_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_33_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_34_llvm_4900514268051886833,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
.L3762:
	pea 200.w
	pea 11.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_35_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_16_llvm_4900514268051886833,36(%sp)
.L3779:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
.L3767:
	tst.b 31(%sp)
	jeq .L3778
	pea 203.w
	pea 20.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_13_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_14_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3771:
	pea 206.w
	pea 11.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3780:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_16_llvm_4900514268051886833,36(%sp)
	jra .L3779
.L3766:
	pea 201.w
	pea 16.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_17_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_18_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_19_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3772
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_21_llvm_4900514268051886833,%d0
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
	pea g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_14_llvm_4900514268051886833,36(%sp)
.L3781:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
.L3765:
	pea 255.w
	pea 39.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_22_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_23_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_24_llvm_4900514268051886833,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
.L3764:
	pea 201.w
	pea 43.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_25_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_26_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_27_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_28_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_29_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_30_llvm_4900514268051886833,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add
.L3778:
	pea 200.w
	pea 5.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_12_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3780
.L3772:
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_20_llvm_4900514268051886833,%d0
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
	pea g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e5734b89d9f0bb809343663fa972c331_14_llvm_4900514268051886833,36(%sp)
	jra .L3781
	.size	f__RINvNtCsjMaz31S5TYM_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCsjMaz31S5TYM_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-524
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3783:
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
	jne .L3896
.L3785:
	movem.l -564(%a5),#23804
	unlk %a5
	rts
.L3896:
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
	jsr f__RINvNtCsjMaz31S5TYM_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3786
	cmp.b #8,%d2
	jne .L3785
	pea 255.w
	pea 18.w
	pea g_anon_bbd24ce825e1172a21854946f111ae95_21
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	lea (24,%sp),%sp
	moveq #2,%d0
	move.l -504(%a5),%a0
	cmp.l 40(%a0),%d0
	jcc .L3787
	move.l 36(%a0),%a0
	move.b 2(%a0),%d5
	jeq .L3785
	and.l #255,%d5
	clr.l %d3
	lea f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,%a3
	move.l -504(%a5),%a4
.L3790:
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
	jeq .L3785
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
	jne .L3790
	jra .L3785
.L3786:
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game5check5RIGHT,%a4
	sub.l %a3,%a3
	clr.l -496(%a5)
.L3791:
	move.l %a3,%d1
	lsr.l #1,%d1
	mulu.l #2454267027,%d0:%d1
	bfexts %d0{#14:#16},%d0
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game5check5ASKED(%d0.l*4),%a0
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
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game5check5ASKED(%d0.l*4),%a0
	move.l (%a0),%d3
	tst.l %d3
	jeq .L3859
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
	jne .L3793
	moveq #-1,%d4
	cmp.l %d3,%d4
	jne .L3793
	move.l %d0,%d1
	add.l %d2,%d1
	lsl.l #5,%d0
	move.l %d0,%d5
	sub.l %d1,%d5
	moveq #1,%d7
	move.l %d7,-524(%a5)
	clr.l -520(%a5)
.L3794:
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
	jmi .L3799
.L3905:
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
	jmi .L3801
.L3906:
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
	jne .L3791
.L3907:
	clr.l %d3
	clr.l %d5
	lea (-160,%a5),%a3
	lea memset,%a6
	lea (-160,%a5),%a0
	move.l %a0,-520(%a5)
.L3803:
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
.L3804:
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
.L3805:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3805
	move.l %d3,%d0
	add.l %d4,%d0
	cmp.l #160,%d0
	jhi .L3807
	cmp.l %d4,%d0
	jcs .L3807
	cmp.l -516(%a5),%d2
	jhi .L3897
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
.L3810:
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
	jne .L3811
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3810
.L3812:
	cmp.w #160,%a1
	jhi .L3898
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3899
.L3814:
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3804
.L3909:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3803
	move.l -496(%a5),%d0
	add.l %d5,%d0
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+220
	lea stack,%a0
	clr.l %d0
.L3806:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3900
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3806
	move.w #10240,%d0
.L3819:
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 40(%a4),%d0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 44(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_25,%a0
	clr.l %d1
	lea (f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
.L3820:
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3821
.L3826:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3901
.L3822:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3835
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	move.l 52(%a4),%d0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 56(%a4),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_27,%a0
	clr.l %d1
.L3828:
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3829
.L3834:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3902
.L3830:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3835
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
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586(%d0.l*2),%a4
	move.w 168(%a4),%d3
	move.w 152(%a4),%d1
	clr.l -260(%a5)
	lea g_anon_bbd24ce825e1172a21854946f111ae95_28,%a0
	lea (24,%sp),%sp
	clr.l %d0
.L3836:
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3837
	move.b (%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3837:
	addq.l #1,%a0
	cmp.l #g_anon_bbd24ce825e1172a21854946f111ae95_28+38,%a0
	jne .L3836
	and.l #65535,%d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	tst.w %d1
	jne .L3838
	moveq #1,%d1
.L3838:
	and.l #65535,%d1
	divu.l %d1,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3835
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
	move.w g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+226,%d0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_29,%a0
	clr.l %d1
.L3839:
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3840
.L3845:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3903
.L3841:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3835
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
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+222,%a0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_33,-352(%a5)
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
.L3846:
	move.l 4(%a4),%d0
	jne .L3847
.L3851:
	move.l 8(%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	lea (12,%a4),%a4
	addq.l #8,%sp
	cmp.l -520(%a5),%a4
	jne .L3846
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3835
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.w g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+220,%d1
	move.w g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+224,%d0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_34,%a0
	clr.l %d1
.L3852:
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3853
.L3858:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3904
.L3854:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3835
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
.L3859:
	clr.l -524(%a5)
	clr.l %d5
	moveq #32,%d6
	move.l %d6,-520(%a5)
.L3792:
	tst.l %d2
	jne .L3794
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
	jpl .L3905
.L3799:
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
	jpl .L3906
.L3801:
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
	jne .L3791
	jra .L3907
.L3793:
	move.l %d2,%d1
	divs.l %d3,%d1
	add.l %d1,%d0
	move.l %d0,%d5
	lsl.l #5,%d5
	sub.l %d0,%d5
	move.w %d2,%d0
	moveq #-1,%d4
	cmp.l %d3,%d4
	jeq .L3795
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
	jeq .L3796
	move.w %d2,%a0
	ext.l %d1
	move.l %a0,%d4
	divsl.l %d1,%d1:%d4
	add.l %d1,%d0
.L3796:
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
	jra .L3792
.L3795:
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
	jra .L3792
.L3899:
	move.l %a4,%d1
	add.l %d3,%d1
.L3815:
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jne .L3908
.L3816:
	addq.l #1,%a4
	cmp.l %d1,%a4
	jeq .L3814
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jeq .L3816
.L3908:
	addq.l #1,%d5
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3804
	jra .L3909
.L3811:
	addq.l #1,%d5
	jra .L3812
.L3900:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 40(%a4),%d0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 44(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_25,%a0
	clr.l %d1
	lea (f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
	jra .L3820
.L3821:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3824:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3825
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3825:
	cmp.l %d1,%a0
	jne .L3824
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3822
.L3901:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3826
	jra .L3821
.L3829:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3832:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3833
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3833:
	cmp.l %d1,%a0
	jne .L3832
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3830
.L3902:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3834
	jra .L3829
.L3840:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3843:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3844
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3844:
	cmp.l %d1,%a0
	jne .L3843
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3841
.L3903:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3845
	jra .L3840
.L3847:
	move.l (%a4),%a0
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3849:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3850
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3850:
	cmp.l %d1,%a0
	jne .L3849
	jra .L3851
.L3853:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3856:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3857
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3857:
	cmp.l %d1,%a0
	jne .L3856
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3854
.L3904:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3858
	jra .L3853
.L3898:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3897:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3807:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3787:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3835:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L3911:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L3912
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L3912
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L3917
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
.L3912:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3917:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game:
	link.w %a5,#-24
	movem.l #16186,-(%sp)
	move.l 12(%a5),%a4
	move.b 19(%a5),-17(%a5)
.L3919:
	move.w g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+16
	clr.w %d7
	move.b -17(%a5),%d7
	move.w %d7,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN
	lea (2,%a4),%a0
	move.w #72,%a2
	add.l 8(%a5),%a2
	lea (34,%a4),%a3
	clr.l %d4
	move.l %a0,-22(%a5)
.L3920:
	move.l -22(%a5),%a0
	move.l (%a0),%d0
	addq.l #4,-22(%a5)
	tst.l %d0
	jeq .L3922
	move.b %d4,34(%a4)
	clr.w g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+2
	move.b (%a2),%d1
	cmp.b #2,%d1
	jeq .L3923
	tst.l 2(%a2)
	jne .L3923
	move.w #2,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+4
.L3928:
	cmp.b #1,%d1
	jeq .L3947
.L3922:
	addq.l #1,%d4
	addq.l #6,%a2
	cmp.l -22(%a5),%a3
	jne .L3920
	tst.l 2(%a4)
	jne .L3948
.L3921:
	move.l 8(%a5),%a0
	clr.w %d7
	move.b 136(%a0),%d7
	clr.b %d0
.L3925:
	move.w %d7,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+14
	movem.l -64(%a5),#23804
	unlk %a5
	rts
.L3923:
	move.w #2,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+4
	move.l -22(%a5),%a0
	move.l -4(%a0),%d1
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jeq .L3922
	clr.w g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+18
	move.l -4(%a0),%d5
	jeq .L3922
	move.l 8(%a5),%a0
	move.l 128(%a0),-16(%a5)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #5632,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l #512,%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l %d0,%d3
	jne .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #11264,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #16896,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #22528,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	cmp.l #512,%d0
	jne .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #28160,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l #512,%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l %d0,%d3
	jne .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #33792,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #39424,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #45056,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3922
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,%d2
	cmp.l #512,%d0
	jne .L3922
	move.l 8(%a5),%a0
	move.l 124(%a0),-(%sp)
	move.l 120(%a0),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -16(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game
	lea (28,%sp),%sp
	cmp.l #65535,%d0
	jhi .L3922
	bfextu %d0{#16:#8},%d1
	move.w %d0,(%a2)
	clr.l 2(%a2)
	cmp.b #1,%d1
	jne .L3922
	jra .L3947
.L3948:
	clr.b 34(%a4)
	move.l 8(%a5),%a0
	clr.w %d7
	move.b 136(%a0),%d7
	clr.b %d0
	jra .L3925
.L3947:
	move.b -17(%a5),%d0
	cmp.b 1(%a2),%d0
	jne .L3922
	move.l 8(%a5),%a0
	move.b %d0,136(%a0)
	moveq #1,%d0
	move.w %d7,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+14
	movem.l -64(%a5),#23804
	unlk %a5
	rts
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game:
	lea (-32,%sp),%sp
	movem.l #8244,-(%sp)
	move.l %a0,%a2
	move.l 52(%sp),%a5
	move.b 71(%sp),18(%sp)
.L3950:
	move.l 60(%sp),-(%sp)
	move.l 124(%a5),-(%sp)
	move.l 120(%a5),-(%sp)
	lea (44,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b 61(%sp),%d2
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game
	lea (28,%sp),%sp
	tst.b %d0
	jeq .L3953
	move.l 32(%sp),22(%sp)
	tst.b 18(%sp)
	jne .L3954
	move.l 36(%sp),18(%sp)
	clr.b 27(%sp)
	btst #0,46(%sp)
	jeq .L3954
	clr.l %d0
	move.w 40(%sp),%d0
	move.l %d0,28(%sp)
	move.l 56(%sp),%a0
	move.b 34(%a0),137(%a5)
	clr.w (%a5)
	clr.l 6(%a5)
	clr.b 10(%a5)
	pea 16.w
	move.l %a3,-(%sp)
	pea 12(%a5)
	jsr memcpy
	move.b #-2,28(%a5)
	move.l 76(%sp),30(%a5)
	move.l 30(%sp),34(%a5)
	clr.l 38(%a5)
	move.l 40(%sp),42(%a5)
	clr.l 46(%a5)
	move.l 34(%sp),50(%a5)
	pea 16.w
	clr.l -(%sp)
	pea 54(%a5)
	jsr memset
	move.b 51(%sp),70(%a5)
	pea 128(%a5)
	move.l 84(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask
	lea (36,%sp),%sp
	st %d0
.L3951:
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3953:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3954:
	move.l 22(%sp),18(%sp)
	move.b #1,27(%sp)
	clr.l %d0
	move.w 40(%sp),%d0
	move.l %d0,28(%sp)
	move.l 56(%sp),%a0
	move.b 34(%a0),137(%a5)
	clr.w (%a5)
	clr.l 6(%a5)
	clr.b 10(%a5)
	pea 16.w
	move.l %a3,-(%sp)
	pea 12(%a5)
	jsr memcpy
	move.b #-2,28(%a5)
	move.l 76(%sp),30(%a5)
	move.l 30(%sp),34(%a5)
	clr.l 38(%a5)
	move.l 40(%sp),42(%a5)
	clr.l 46(%a5)
	move.l 34(%sp),50(%a5)
	pea 16.w
	clr.l -(%sp)
	pea 54(%a5)
	jsr memset
	move.b 51(%sp),70(%a5)
	pea 128(%a5)
	move.l 84(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask
	lea (36,%sp),%sp
	st %d0
	jra .L3951
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5begin_llvm_8376275219768997586,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5begin_llvm_8376275219768997586, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5begin_llvm_8376275219768997586:
	link.w %a5,#-28
	movem.l #12336,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L3959:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a3
	move.l 130(%a3),-(%sp)
	move.l 126(%a3),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L3960
	cmp.b #10,%d0
	jeq .L3960
	sub.l %a1,%a1
.L3961:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L3962
	move.w %d2,%d3
	move.l 8(%a5),%a3
	lea 146(%a3,%d3.w*4),%a0
	tst.l (%a0)
	jeq .L4005
.L3964:
	move.l 8(%a5),%a3
	move.b #1,402(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L3969
.L4006:
	move.b -17(%a5),-27(%a5)
.L3970:
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L3960:
	move.b -2(%a5),%d3
	and.b #1,%d3
	move.w %d3,%a1
	jeq .L3961
	move.l -16(%a5),%d1
	jra .L3961
.L4005:
	addq.l #7,%d1
	and.w #65528,%d1
	cmp.b #8,%d0
	jeq .L3966
	cmp.b #9,%d0
	jeq .L3966
	move.l 12(%a5),%a3
	move.l 56(%a3),-26(%a5)
	move.l 52(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L3967
	move.l 12(%a5),%a3
	move.l 48(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,56(%a3)
	tst.l %d0
	jeq .L3967
.L4002:
	add.l -26(%a5),%d0
.L3971:
	move.l %d0,(%a0)
.L4007:
	move.l 8(%a5),%a3
	move.b #1,402(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4006
.L3969:
	move.l 8(%a5),%a3
	move.w #1,(%a3)
	move.l %d2,2(%a3)
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L3966:
	move.l 12(%a5),%a3
	move.l 44(%a3),-26(%a5)
	move.l 40(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L3972
	move.l 12(%a5),%a3
	move.l 36(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,44(%a3)
	tst.l %d0
	jne .L4002
.L3972:
	move.l 12(%a5),%a3
	move.l 48(%a3),%d0
	cmp.l #2097151,%d0
	jhi .L3974
	move.l 56(%a3),-26(%a5)
	move.l 52(%a3),%d3
	sub.l -26(%a5),%d3
	cmp.l %d1,%d3
	jcs .L3974
	add.l -26(%a5),%d1
	move.l %d1,56(%a3)
	tst.l %d0
	jne .L4002
.L3974:
	move.l 8(%a5),%a3
	move.b #2,403(%a3,%d2.l)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L3967:
	move.l 12(%a5),%a3
	move.l 44(%a3),-26(%a5)
	move.l 40(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L3974
	move.l 12(%a5),%a3
	move.l 36(%a3),%d0
	add.l -26(%a5),%d1
	move.l %d1,44(%a3)
	tst.l %d0
	jeq .L3974
	add.l -26(%a5),%d0
	move.l %d0,(%a0)
	jra .L4007
.L3962:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5begin_llvm_8376275219768997586, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5begin_llvm_8376275219768997586
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-60
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L4009:
	tst.w (%a2)
	jne .L4010
	move.l 126(%a2),-56(%a5)
	move.l 130(%a2),-52(%a5)
	moveq #9,%d0
	cmp.l -52(%a5),%d0
	jcc .L4011
	move.l -56(%a5),%a0
	move.b 9(%a0),%d0
	jne .L4055
.L4012:
	clr.b 402(%a2)
.L4033:
.L4008:
	move.l -68(%a5),%d2
	move.l -64(%a5),%a2
	unlk %a5
	rts
.L4055:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	lea (466,%a2),%a0
	clr.l -60(%a5)
.L4014:
	move.l -60(%a5),%d2
	addq.l #1,-60(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L4056
.L4016:
	cmp.l %d2,%d1
	jeq .L4012
.L4015:
	moveq #63,%d0
	cmp.l -60(%a5),%d0
	jne .L4014
.L4021:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_4_llvm_8376275219768997586
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4056:
	tst.b -64(%a0)
	jne .L4016
	move.l %d2,-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4034
	cmp.b #9,%d0
	jne .L4057
	btst #0,144(%a2)
	jeq .L4035
	move.b -5(%a5),%d0
	cmp.b 145(%a2),%d0
	jeq .L4036
.L4035:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L4017:
	move.l -60(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L4019
	move.b 144(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 145(%a2),-35(%a5)
	lea 466(%a2,%a0.l),%a0
	move.l %a0,-48(%a5)
.L4020:
	moveq #63,%d0
	cmp.l -60(%a5),%d0
	jeq .L4021
	move.l -48(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-48(%a5)
	and.l #255,%d0
	cmp.l -60(%a5),%d0
	jeq .L4058
.L4022:
	addq.l #1,-60(%a5)
	move.l -44(%a5),%d0
	cmp.l -60(%a5),%d0
	jne .L4020
.L4019:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 398(%a2),%d0
	jcs .L4008
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5begin_llvm_8376275219768997586
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L4008
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L4031
	tst.b 403(%a2,%d2.l)
	jne .L4008
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,398(%a2)
.L4028:
	move.l -68(%a5),%d2
	move.l -64(%a5),%a2
	unlk %a5
	rts
.L4010:
	pea 1024.w
	move.l 12(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586
	lea (12,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L4008
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,398(%a2)
	move.l -68(%a5),%d2
	move.l -64(%a5),%a2
	unlk %a5
	rts
.L4057:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L4017
.L4058:
	move.l -48(%a5),%a0
	tst.b -64(%a0)
	jne .L4022
	move.l -60(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4037
	cmp.b #9,%d0
	jne .L4038
	tst.b -36(%a5)
	jeq .L4040
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L4059
.L4040:
	moveq #3,%d0
.L4025:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L4022
	move.l %d1,-40(%a5)
	addq.l #1,-60(%a5)
	move.l -44(%a5),%d0
	cmp.l -60(%a5),%d0
	jne .L4020
	jra .L4019
.L4036:
	clr.l -40(%a5)
	jra .L4017
.L4059:
	clr.l %d0
.L4023:
	cmp.l -40(%a5),%d0
	jge .L4025
	move.l -60(%a5),%d2
	jra .L4025
.L4034:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L4017
.L4038:
	moveq #2,%d0
	jra .L4023
.L4037:
	moveq #1,%d0
	jra .L4023
.L4031:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4011:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L4061:
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L4062
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4084
	move.l 28(%sp),%a0
	lea 403(%a0,%a5.l),%a0
	move.l %a0,6(%sp)
.L4066:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L4067
	cmp.b #2,%d0
	jeq .L4068
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4085
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5begin_llvm_8376275219768997586
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L4066
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	clr.l %d0
.L4076:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4062:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	clr.l %d0
	jra .L4076
.L4067:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586
	addq.l #8,%sp
	tst.l %d0
	jeq .L4086
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4068:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	clr.l %d0
	jra .L4076
.L4085:
	pea 11264.w
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (22,%sp),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586
	lea (12,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L4066
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	clr.l %d0
	jra .L4076
.L4086:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	clr.l %d0
	jra .L4076
.L4084:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_9_llvm_8376275219768997586
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both:
	link.w %a5,#-20
	movem.l #15392,-(%sp)
	move.w 22(%a5),%d2
.L4088:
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
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need,%a2
	jsr (%a2)
	move.l -8(%a5),%d5
	lea (24,%sp),%sp
	jeq .L4094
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
	jeq .L4095
	move.l %d5,(%a0)
	move.l -20(%a5),4(%a0)
	move.l %d0,8(%a0)
	move.l -12(%a5),12(%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4090:
.L4094:
	move.l 8(%a5),%a0
	move.w -4(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4095:
	move.w -12(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store6unpack_llvm_8376275219768997586,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store6unpack_llvm_8376275219768997586, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store6unpack_llvm_8376275219768997586:
	link.w %a5,#-68
	movem.l #14336,-(%sp)
	move.l %a0,-66(%a5)
.L4097:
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
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586
	lea (16,%sp),%sp
	btst #0,-47(%a5)
	jne .L4120
	moveq #1,%d1
	clr.b -61(%a5)
.L4098:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4120:
	move.l -46(%a5),-56(%a5)
	move.l -56(%a5),-(%sp)
	move.l 8(%a5),%a0
	move.l 130(%a0),-(%sp)
	move.l 126(%a0),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),-60(%a5)
	lea (16,%sp),%sp
	move.l -60(%a5),%a1
	cmp.l 32(%a5),%a1
	jls .L4121
	moveq #3,%d1
.L4125:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4121:
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -36(%a5)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -36(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4122
	move.l -32(%a5),%d1
	btst #0,-2(%a5)
	jne .L4123
	cmp.l -60(%a5),%d1
	jne .L4105
	move.l -60(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l 28(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4104:
	st %d1
.L4126:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4122:
	move.b -32(%a5),%d1
	jeq .L4100
	move.b -31(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4100:
	move.l 8(%a5),%a0
	tst.w (%a0)
	jeq .L4124
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-52,%a5),%a0
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4step_llvm_8376275219768997586,%a1
	jsr (%a1)
	move.b -52(%a5),%d1
	lea (12,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4100
	move.b -51(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4123:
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
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	cmp.w #1,-42(%a5)
	jeq .L4104
	moveq #3,%d1
	jra .L4125
.L4124:
	move.b #1,402(%a0)
	clr.l -(%sp)
	move.l 28(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a0)
	lea (-50,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsjMaz31S5TYM_10amiga_game
	move.b -50(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4107
	move.b -49(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4107:
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),%a0
	pea 6(%a0)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsjMaz31S5TYM_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L4108
	btst #0,%d0
	jeq .L4107
	st %d1
	jra .L4126
.L4108:
	move.b %d0,-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4105:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store6unpack_llvm_8376275219768997586, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store6unpack_llvm_8376275219768997586
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4128:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free
	move.b %d0,%d3
	lea (20,%sp),%sp
	jeq .L4162
.L4127:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4162:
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
	jeq .L4127
	move.l 82(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 82(%sp),%d0
	jcc .L4130
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4130:
	move.l 8(%a6),88(%sp)
	move.l (%a6),%a4
	move.l 4(%a6),%d4
	move.l %d2,74(%sp)
	lea (224,%sp),%a3
	move.l %d2,%a2
	clr.l %d6
	move.l 88(%sp),%d7
	sub.l %d2,%d7
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far,%a5
	move.l %a6,50(%sp)
	move.l %d7,%a6
	move.l 70(%sp),%d7
.L4131:
	addq.l #1,%d6
	pea (%a6,%a2.l)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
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
	jne .L4131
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
.L4132:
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
.L4129:
.L4133:
	cmp.l %d3,%d4
	jls .L4134
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4134
	move.l (%a2),%d0
	addq.l #4,%a2
	clr.l %d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4139
	cmp.l %d5,%d6
	jeq .L4137
	move.l %d5,%d1
	muls.l 12(%a6),%d1
	add.l 16(%a6),%d1
	moveq #0,%d0
	not.b %d0
	and.l %d6,%d0
	add.l %d1,%d0
	cmp.l 4(%a6),%d0
	jcc .L4138
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4139
.L4137:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4163
	cmp.b #1,%d0
	jeq .L4143
.L4139:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4133
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 82(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4132
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4163:
	move.l 74(%sp),-(%sp)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	lea (12,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.l 78(%sp),-(%sp)
	move.l 66(%sp),-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free
	lea (20,%sp),%sp
	tst.b %d0
	jeq .L4142
	move.b #1,96(%sp,%d5.l)
.L4143:
	move.b (%a3),%d0
	jeq .L4164
	cmp.b #1,%d0
	jne .L4139
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4139
.L4142:
	move.b #2,96(%sp,%d5.l)
	jra .L4139
.L4164:
	move.l 92(%sp),%a0
	pea (%a0,%a2.l)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free
	lea (20,%sp),%sp
	tst.b %d0
	jeq .L4165
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4139
.L4165:
	move.b #2,(%a3)
	jra .L4139
.L4134:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4138:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_21_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route:
	link.w %a5,#-96
	movem.l #14368,-(%sp)
	move.w 18(%a5),-92(%a5)
	move.w 22(%a5),-88(%a5)
	move.w 26(%a5),%d3
	move.w 30(%a5),%d4
.L4167:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4187
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4169
.L4172:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4170:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4169:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4188
	clr.w -84(%a5)
.L4171:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4189
.L4179:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4173:
	clr.w -68(%a5)
	clr.w -48(%a5)
	pea -68(%a5)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	pea -48(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest
	move.w -48(%a5),%d2
	lea (20,%sp),%sp
	btst #0,%d2
	jeq .L4176
	clr.l %d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4177:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L4170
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest
	move.w -48(%a5),%d2
	lea (20,%sp),%sp
	btst #0,%d2
	jne .L4177
.L4176:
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
.L4189:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L4170
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4173
.L4188:
	clr.w -58(%a5)
	pea -58(%a5)
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest
	lea (20,%sp),%sp
	btst #0,-33(%a5)
	jeq .L4172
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
	jeq .L4179
	jra .L4189
.L4187:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4191:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4192
	move.l %d5,%d0
.L4192:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4190
	cmp.l %d0,%d4
	jcc .L4190
.L4195:
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	lea 2000(%a2,%d1.l),%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4196
.L4200:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	clr.l %d2
	move.w %a1,%d2
	clr.l %d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4197
	cmp.w #2000,%d1
	jhi .L4197
	cmp.l %d2,%d3
	jeq .L4212
	cmp.b #32,(%a2,%d2.l)
	jne .L4190
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4190
	cmp.l %d4,%d0
	jhi .L4200
.L4190:
	movem.l (%sp)+,#1084
	rts
.L4196:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4212:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_40_llvm_4900514268051886833
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4197:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_42_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear:
	lea (-16,%sp),%sp
	movem.l #12294,-(%sp)
.L4214:
	clr.l -(%sp)
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 48(%sp),-(%sp)
	lea (42,%sp),%a6
	move.l %a6,%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586
	lea (16,%sp),%sp
	btst #0,27(%sp)
	jne .L4236
.L4216:
.L4213:
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4236:
	move.l 28(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,18(%sp)
	tst.l %a5
	jeq .L4213
	moveq #4,%d1
	move.l %d1,26(%sp)
	move.l 26(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4217
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4237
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
	jhi .L4238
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
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4225
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42,%a6
	cmp.w %a6,%d2
	jeq .L4226
	sub.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+24,%a0
	sub.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+38,%a6
	move.w %a6,%d3
	cmp.w %a0,%d3
	jcs .L4239
	sub.l %a0,%a0
	lea (16,%a0),%a0
.L4220:
.L4223:
	move.w %a1,%d2
	tst.b %d2
	jeq .L4227
.L4240:
	move.l %d0,%d3
	muls.l %d1,%d3
	mulu.l #3968460647,%d2:%d3
	moveq #12,%d3
	lsr.l %d3,%d2
	move.l %d2,%a1
	addq.w #3,%a1
.L4224:
	move.l %a5,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12(%a0)
.L4217:
	moveq #4,%d0
	move.l %d0,22(%sp)
	lea (22,%sp),%a0
	move.l 22(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4225:
	move.w #16,%a0
	move.w %a1,%d2
	tst.b %d2
	jne .L4240
.L4227:
	move.w #2,%a1
	move.l %a5,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12(%a0)
	jra .L4217
.L4226:
	move.w #30,%a0
	jra .L4223
.L4239:
	move.w #14,%a0
	lea (16,%a0),%a0
	jra .L4223
.L4237:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4238:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586:
	link.w %a5,#-20
	movem.l #14338,-(%sp)
	move.l 16(%a5),%a0
	move.l 20(%a5),%d1
.L4242:
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L4243
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 2(%a0,%d0.l),%d4
	jne .L4244
	move.l 8(%a5),%a0
	move.w #255,2(%a0)
	move.w #2,(%a0)
	movem.l -36(%a5),#16412
	unlk %a5
	rts
.L4245:
.L4244:
	move.l 12(%a5),%a0
	move.l (%a0),-16(%a5)
	move.l 4(%a0),-20(%a5)
	move.l %d1,%d2
	add.l %d2,%d2
	add.l %d1,%d2
	lsl.l #2,%d2
	sub.l %d1,%d2
	add.l #1738,%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d4,%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L4246
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d4,%d1
	move.l -16(%a5),%d2
	move.l -20(%a5),%d3
	jsr -42(%a6)
	cmp.l -20(%a5),%d0
	jeq .L4251
.L4246:
	move.l 8(%a5),%a0
	clr.w (%a0)
	movem.l -36(%a5),#16412
	unlk %a5
	rts
.L4251:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -20(%a5),-(%sp)
	move.l -16(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game
	move.l -8(%a5),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L4247
	move.l -12(%a5),%d1
.L4247:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	movem.l -36(%a5),#16412
	unlk %a5
	rts
.L4243:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L4253:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (16,%sp),%sp
	cmp.l #65535,%d0
	jhi .L4260
	tst.b %d0
	seq %d0
	extb.l %d0
	and.l %d1,%d0
	btst #0,%d0
	jne .L4272
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4257:
.L4272:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	move.w -6(%a5),-18(%a5)
	lea (16,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L4273
	move.w -4(%a5),%d0
.L4260:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L4276:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4273:
	move.l -4(%a5),-16(%a5)
	pea 1.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L4274
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L4262
	tst.b %d1
	jeq .L4269
	cmp.l -16(%a5),%a0
	jhi .L4266
.L4269:
	clr.l %d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
.L4275:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4262:
	tst.b %d1
	jne .L4266
	clr.l %d0
	clr.l -16(%a5)
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4275
.L4274:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L4276
.L4266:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4275
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsjMaz31S5TYM_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsjMaz31S5TYM_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsjMaz31S5TYM_10amiga_game:
	link.w %a5,#-32
	move.l %d2,-(%sp)
.L4278:
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	move.w -22(%a5),%d1
	move.b -20(%a5),%d0
	move.b -19(%a5),%d2
	move.w %d2,%a0
	lea (12,%sp),%sp
	cmp.w #2,%d1
	jeq .L4295
	btst #0,%d1
	jeq .L4287
	or.b %d2,%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L4296
	cmp.w #1,%d1
	jne .L4287
.L4285:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsjMaz31S5TYM_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L4288
	move.l -4(%a5),-32(%a5)
.L4282:
	move.l 8(%a5),%a1
	move.l %d0,2(%a1)
	move.l -32(%a5),6(%a1)
	clr.b %d0
.L4286:
	move.l 8(%a5),%a0
	move.b %d0,(%a0)
	move.l -36(%a5),%d2
	unlk %a5
	rts
.L4295:
	cmp.b #-1,%d0
	jne .L4281
	move.l %a0,%d2
	btst #0,%d2
	jne .L4285
.L4287:
	clr.l %d0
	move.l 8(%a5),%a1
	move.l %d0,2(%a1)
	move.l -32(%a5),6(%a1)
	clr.b %d0
	jra .L4286
.L4296:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L4285
	move.b -26(%a5),%d0
	move.b -25(%a5),%d1
	move.w %d1,%a0
.L4281:
	move.l 8(%a5),%a1
	move.b %d0,1(%a1)
	move.w %a0,%d0
	move.b %d0,2(%a1)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.b %d0,(%a0)
	move.l -36(%a5),%d2
	unlk %a5
	rts
.L4288:
	clr.l -32(%a5)
	move.l 8(%a5),%a1
	move.l %d0,2(%a1)
	move.l -32(%a5),6(%a1)
	clr.b %d0
	jra .L4286
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsjMaz31S5TYM_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsjMaz31S5TYM_10amiga_game
	.section	.text.f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4298:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4299
	cmp.l %a1,%d0
	jcc .L4301
	move.b (%a0,%d0.l),%d3
.L4303:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4304:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4305
.L4310:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4306:
.L4299:
	cmp.l %a1,%d0
	jcs .L4302
.L4301:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4310
.L4305:
	btst #0,%d1
	jeq .L4311
.L4307:
	move.w 4(%a2),-8(%a5)
	move.w 2(%a2),-2(%a5)
	pea -2(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a0
	jsr (%a0)
	move.w -2(%a5),-6(%a5)
	move.w -8(%a5),-4(%a5)
	pea -4(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a1
	jsr (%a1)
	move.w -6(%a5),2(%a2)
	move.w -4(%a5),4(%a2)
	lea (16,%sp),%sp
.L4312:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4302:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4304
.L4311:
	move.w #1,(%a2)
	clr.w 2(%a2)
	clr.w 4(%a2)
	move.w 4(%a2),-8(%a5)
	move.w 2(%a2),-2(%a5)
	pea -2(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a0
	jsr (%a0)
	move.w -2(%a5),-6(%a5)
	move.w -8(%a5),-4(%a5)
	pea -4(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a1
	jsr (%a1)
	move.w -6(%a5),2(%a2)
	move.w -4(%a5),4(%a2)
	lea (16,%sp),%sp
	jra .L4312
	.size	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, .-f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to:
	lea (-84,%sp),%sp
	movem.l #15422,-(%sp)
	move.l %a0,%a5
	move.l 124(%sp),%a0
	move.w 134(%sp),%a6
	move.w 138(%sp),36(%sp)
	move.b 143(%sp),39(%sp)
	move.b 147(%sp),%d5
.L4314:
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
	jne .L4315
.L4329:
	clr.w %d0
.L4316:
	move.w %d0,(%a5)
	move.l %d2,2(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4315:
	move.l 2324(%a0),%a3
	move.l 2328(%a0),%d3
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	lea (98,%sp),%a2
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w 110(%sp),%d0
	lea (16,%sp),%sp
	cmp.l %d3,%d0
	jhi .L4340
	sub.l %d0,%d3
	move.l %d3,-(%sp)
	pea (%a3,%d0.l)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	lea (36,%sp),%sp
	tst.b %d5
	jeq .L4318
	btst #0,79(%sp)
	jne .L4319
	btst #0,73(%sp)
	jne .L4341
	tst.w 66(%sp)
	jeq .L4328
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4327:
	cmp.w %a6,%d0
	jne .L4328
	cmp.w 36(%sp),%d1
	jeq .L4318
.L4328:
	move.w #1,78(%sp)
	move.w %a6,80(%sp)
	move.w 36(%sp),82(%sp)
.L4318:
	lea (46,%sp),%a3
	move.l 66(%sp),(%a3)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	moveq #40,%d5
	add.l %sp,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next,%a6
.L4321:
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4322
	cmp.w 42(%sp),%d3
	jne .L4323
	cmp.w 44(%sp),%d4
	jeq .L4321
.L4323:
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
.L4322:
	move.w #2,(%a4)
	cmp.b #-1,39(%sp)
	jeq .L4329
	move.b 39(%sp),71(%a4)
	clr.w %d0
	jra .L4316
.L4319:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4327
.L4341:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4327
.L4340:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 188(%sp),%a3
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4343:
	cmp.b #2,%d5
	jeq .L4370
	move.l 538(%a3),%d2
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_16,46(%sp)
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
	lea f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4346:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4346
	moveq #46,%d3
	add.l %sp,%d3
.L4347:
	move.l 534(%a3),%d7
	addq.l #6,%d7
	move.l 530(%a3),%d6
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game,%a3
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
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586,%a1
	lea (12,%sp),%sp
.L4357:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+24,%a0
	jne .L4357
	tst.b %d0
	jeq .L4353
.L4356:
	clr.w g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+254
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_17,36(%sp)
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
	movem.l (%sp)+,#11516
	lea (148,%sp),%sp
	rts
.L4370:
	lea (100,%sp),%a5
	pea 84.w
	clr.l -(%sp)
	move.l %a5,-(%sp)
	jsr memset
	lea g_anon_bbd24ce825e1172a21854946f111ae95_14,%a0
	lea (12,%sp),%sp
	clr.l %d0
.L4345:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4348
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4348:
	addq.l #1,%a0
	cmp.l #g_anon_bbd24ce825e1172a21854946f111ae95_14+12,%a0
	jne .L4345
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a5,-(%sp)
	jsr (f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_15,%a0
	addq.l #8,%sp
.L4349:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4350
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4350:
	addq.l #1,%a0
	cmp.l #g_anon_bbd24ce825e1172a21854946f111ae95_15+16,%a0
	jne .L4349
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4371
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
	lea f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4352:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4352
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+254
	move.l 534(%a3),%d7
	addq.l #6,%d7
	move.l 530(%a3),%d6
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game,%a3
	jra .L4353
.L4371:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.b 19(%a5),%d1
	move.w 22(%a5),-168(%a5)
.L4373:
	cmp.b #7,%d1
	jhi .L4379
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
	jeq .L4379
	move.w -168(%a5),%d3
	bfextu %d3{#16:#8},%d2
	move.b %d2,-159(%a5)
	bftst %d3{#16:#8}
	jeq .L4375
	cmp.b #2,%d2
	jne .L4379
	cmp.b #7,-167(%a5)
	jhi .L4379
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
	jeq .L4446
.L4377:
.L4378:
.L4379:
	moveq #2,%d0
.L4380:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4375:
	move.l 12(%a5),%a0
	move.l 2324(%a0),-162(%a5)
	move.l 2328(%a0),-166(%a5)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	pea -114(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -102(%a5),%d0
	lea (16,%sp),%sp
	cmp.b -167(%a5),%d0
	jhi .L4379
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4379
	move.w -168(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	pea -60(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -60(%a5),%d1
	move.w -58(%a5),%d0
	move.w %d1,%a0
	lea (-2048,%a0),%a0
	lea (16,%sp),%sp
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4447
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4387:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d3
	cmp.w %a0,%d3
	jcs .L4388
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4389:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4449:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4446:
	cmp.b -167(%a5),%d1
	jne .L4448
	move.l -142(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4453:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4388:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4449
.L4447:
	lsl.w #4,%d1
	jra .L4387
.L4448:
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,%a1
	lea (%a1,%d0.l*8),%a1
	move.l %a1,%d0
	lsl.l #6,%d0
	move.l %d0,-138(%a5)
	jmi .L4450
.L4391:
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
	jlt .L4451
	move.l -142(%a5),%d1
.L4392:
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l -166(%a5),%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l -166(%a5),%a1
	cmp.l %d0,%a1
	jgt .L4393
	add.l %d1,%d1
	move.l -166(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l -166(%a5),%a1
	cmp.l %d1,%a1
	jle .L4393
	move.w -128(%a5),%a1
	move.l %a1,%d3
	sub.l -122(%a5),%d3
	move.l %d3,-118(%a5)
	jmi .L4452
	move.l -118(%a5),%d1
.L4394:
	move.l %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%d1
	cmp.l %d1,%d0
	jle .L4393
	move.w -158(%a5),%d3
	cmp.w -130(%a5),%d3
	jne .L4429
	move.w -128(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4429
	st -159(%a5)
.L4395:
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4461:
	clr.b %d0
	jra .L4453
.L4450:
	add.l #255,%d0
	jra .L4391
.L4393:
	move.l -150(%a5),-(%sp)
	move.l -154(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -154(%a5),%d0
	jhi .L4454
	move.l -154(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -146(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -142(%a5)
	jlt .L4455
.L4403:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-67(%a5)
	jeq .L4404
	move.w -66(%a5),-166(%a5)
	move.w -64(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
.L4407:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -150(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-150(%a5)
	move.l -138(%a5),%d0
	jmi .L4456
.L4408:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jlt .L4457
.L4414:
	move.w -158(%a5),%d2
	cmp.w -166(%a5),%d2
	jne .L4430
	move.w -170(%a5),%d3
	cmp.w -154(%a5),%d3
	jne .L4430
	st -159(%a5)
.L4415:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4459:
	clr.b %d0
	jra .L4453
.L4456:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jge .L4414
	jra .L4457
.L4455:
	move.l -166(%a5),%d2
	neg.l %d2
	move.l %d2,-134(%a5)
	jra .L4403
.L4457:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-87(%a5)
	jeq .L4410
	move.w -86(%a5),-130(%a5)
	move.w -84(%a5),-128(%a5)
	clr.l %d3
	move.w -128(%a5),%d3
	move.l %d3,-146(%a5)
	clr.l %d2
	move.w -130(%a5),%d2
	move.l %d2,-142(%a5)
.L4413:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -118(%a5),-(%sp)
	clr.w -(%sp)
	move.l -146(%a5),-(%sp)
	move.l -142(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	add.l -138(%a5),%d0
	cmp.l -150(%a5),%d0
	jge .L4414
	move.w -128(%a5),-154(%a5)
	move.w -130(%a5),-166(%a5)
	jra .L4414
.L4404:
	btst #0,-73(%a5)
	jeq .L4406
	move.w -72(%a5),-166(%a5)
	move.w -70(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4407
.L4430:
	move.w -166(%a5),%a1
	move.l -126(%a5),%d1
	sub.l %a1,%d1
	move.w -154(%a5),%a0
	move.l -122(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4458
	tst.l %d0
	jlt .L4421
	cmp.l %d1,%d0
	jls .L4428
.L4419:
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
.L4460:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4459
.L4421:
	sub.l -122(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4419
.L4428:
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4459
.L4406:
	btst #0,-79(%a5)
	jeq .L4425
	move.w -78(%a5),-166(%a5)
	move.w -76(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4407
.L4451:
	move.l -126(%a5),%d1
	sub.l %a0,%d1
	jra .L4392
.L4425:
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-150(%a5)
	move.l -138(%a5),%d0
	jpl .L4408
	jra .L4456
.L4458:
	sub.l -126(%a5),%a1
	tst.l %d0
	jlt .L4418
	cmp.l %d0,%a1
	jcc .L4415
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4460
.L4410:
	btst #0,-93(%a5)
	jeq .L4412
	move.w -92(%a5),-130(%a5)
	move.w -90(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4413
.L4412:
	btst #0,-99(%a5)
	jeq .L4413
	move.w -98(%a5),-130(%a5)
	move.w -96(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4413
.L4452:
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	jra .L4394
.L4418:
	sub.l -122(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4415
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4460
.L4429:
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	tst.l %d0
	jlt .L4397
	move.l %d0,-142(%a5)
.L4397:
	tst.l %d1
	jlt .L4398
	move.l %d1,-118(%a5)
.L4398:
	move.l -142(%a5),%d3
	cmp.l -118(%a5),%d3
	jcc .L4399
	bfextu %d1{#0:#1},%d1
	move.b %d1,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4461
.L4399:
	tst.l %d0
	jlt .L4395
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4461
.L4454:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval:
	lea (-48,%sp),%sp
	movem.l #14396,-(%sp)
	move.l 80(%sp),%a4
	move.l 88(%sp),%a2
.L4463:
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
	jls .L4477
	move.l (%a2),%a3
	sub.l %a5,%a5
.L4509:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4466
	cmp.b #8,%d0
	jhi .L4467
	and.l #255,%d0
	move.w .L4469(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4469:
	.word .L4466-.L4469
	.word .L4476-.L4469
	.word .L4475-.L4469
	.word .L4474-.L4469
	.word .L4473-.L4469
	.word .L4472-.L4469
	.word .L4471-.L4469
	.word .L4470-.L4469
	.word .L4468-.L4469
.L4466:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#15388
	lea (48,%sp),%sp
	rts
.L4470:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4477
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4526
.L4478:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4500
	lea 44(%sp,%a5.w*4),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4499:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4509
.L4477:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4471:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4477
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4527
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
	jls .L4477
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	jra .L4478
.L4475:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,36(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d3
	move.w 40(%sp),%d0
	swap %d0
	clr.w %d0
	or.w %d3,%d0
	addq.l #8,%sp
	jra .L4478
.L4476:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4477
	move.b (%a3,%a0.l),%d0
	extb.l %d0
	jra .L4478
.L4468:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d3
	cmp.l %d0,%d3
	jcs .L4528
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
	jhi .L4509
	jra .L4477
.L4473:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4477
	clr.l %d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4478
.L4472:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4477
	move.b (%a3,%a0.l),%d0
	clr.l %d1
	move.b %d0,%d1
	cmp.b #63,%d0
	jhi .L4529
	clr.l %d0
	move.b 1680(%a4,%d1.l),%d0
	jra .L4478
.L4474:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4477
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4530
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 1776(%a4,%d0.l),%d0
	jra .L4478
.L4467:
	lea (-2,%a5),%a0
	moveq #7,%d4
	cmp.l %a0,%d4
	jcs .L4521
	lea 44(%sp,%a0.w*4),%a0
	move.l (%a0),30(%sp)
	move.w %a5,%d3
	ext.l %d3
	lsl.l #2,%d3
	move.l 40(%sp,%d3.l),%d3
	add.b #-9,%d0
	cmp.b #6,%d0
	jhi .L4490
	and.l #255,%d0
	move.w .L4492(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4492:
	.word .L4498-.L4492
	.word .L4497-.L4492
	.word .L4496-.L4492
	.word .L4495-.L4492
	.word .L4494-.L4492
	.word .L4493-.L4492
	.word .L4491-.L4492
.L4526:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	clr.l %d0
	move.b %d1,%d0
	jra .L4478
.L4493:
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
	jhi .L4509
	jra .L4477
.L4491:
	move.l 30(%sp),%d0
	add.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d4
	and.l %d4,%d3
	jmi .L4523
.L4504:
	subq.l #1,%a5
.L4531:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4509
	jra .L4477
.L4498:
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
	jhi .L4509
	jra .L4477
.L4497:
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
	jhi .L4509
	jra .L4477
.L4496:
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
	jhi .L4509
	jra .L4477
.L4495:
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
	jhi .L4509
	jra .L4477
.L4494:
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
	jhi .L4509
	jra .L4477
.L4490:
	move.l 30(%sp),%d0
	sub.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d3
	and.l %d4,%d3
	jpl .L4504
.L4523:
	move.l 30(%sp),%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4531
.L4521:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4500:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4530:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4529:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4528:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4527:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-928
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4533:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4620
	lea (2341,%a0),%a1
	clr.b -884(%a5)
	clr.b -891(%a5)
	clr.b %d5
.L4535:
	move.b 2340(%a0),%d0
	cmp.b #31,%d0
	jhi .L4536
	clr.l %d1
	move.b %d0,%d1
	add.l %d1,%d1
	move.w 2260(%a0,%d1.l),%d2
	bfextu %d2{#16:#8},%d7
	addq.b #1,%d0
	and.b #31,%d0
	move.b %d0,2340(%a0)
	subq.b #1,%d3
	move.b %d3,(%a1)
	cmp.b #-1,%d7
	jeq .L4537
	cmp.b #1,%d7
	jls .L4539
	move.b %d2,%d6
	subq.b #2,%d7
	clr.l %d0
	move.b %d7,%d0
	move.w .L4542(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4542:
	.word .L4546-.L4542
	.word .L4545-.L4542
	.word .L4539-.L4542
	.word .L4544-.L4542
	.word .L4543-.L4542
	.word .L4541-.L4542
.L4539:
	move.w %d2,504(%a6)
.L4552:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4535
.L4537:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -891(%a5)
	jeq .L4532
	tst.b -884(%a5)
	jeq .L4700
.L4534:
.L4532:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4543:
	btst #0,502(%a6)
	jeq .L4552
	cmp.b 503(%a6),%d2
	jne .L4552
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4535
	jra .L4537
.L4544:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4554
	tst.b %d0
	jne .L4701
.L4642:
	clr.l %d0
.L4617:
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
.L4716:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4535
	jra .L4537
.L4545:
	move.l 534(%a6),%d2
	clr.l %d3
	move.b %d6,%d3
	cmp.b #-1,%d6
	jne .L4702
	move.b #1,-884(%a5)
.L4550:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4714:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4535
	jra .L4537
.L4546:
	cmp.w #2,222(%a6)
	jeq .L4559
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4703
.L4559:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4549
	cmp.b 498(%a6),%d6
	jne .L4549
.L4560:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4554
	tst.b %d0
	jne .L4704
	move.l 352(%a6),%a0
	moveq #1,%d2
	cmp.l 356(%a6),%d2
	jcc .L4612
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4614
.L4641:
	clr.l %d0
	move.l %d0,594(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4718:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4535
	jra .L4537
.L4541:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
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
	jne .L4535
	jra .L4537
.L4549:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_Csh31Sm7PN0ZH_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),-882(%a5)
	move.w %d6,%d0
	lsl.w #8,%d0
	or.w #255,%d0
	move.w %d0,-890(%a5)
	clr.l %d2
	move.b %d6,%d2
	move.l %d2,-896(%a5)
	lea (16,%sp),%sp
	move.b %d7,-877(%a5)
	move.b %d6,-878(%a5)
.L4561:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jeq .L4705
.L4563:
	move.l -794(%a5),-904(%a5)
	moveq #1,%d4
	cmp.l -904(%a5),%d4
	jcc .L4612
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4735,%d0
	jls .L4566
	move.l -790(%a5),%d6
	move.l -786(%a5),%d7
	move.l -924(%a5),%a1
	clr.l %d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	move.l 578(%a6),%a3
	move.l %d1,%a1
	lea (4736,%a1),%a1
	move.l %a1,586(%a6)
	tst.l %a3
	jeq .L4566
	and.l #65535,%d0
	move.l %d0,-912(%a5)
	add.l %d1,%a3
	clr.l 1360(%a3)
	clr.l 2724(%a3)
	clr.l 4088(%a3)
	clr.l 4732(%a3)
	moveq #63,%d0
	add.l -912(%a5),%d0
	move.l %d0,%d1
	lsr.l #3,%d1
	and.l #16376,%d1
	move.l %d1,-916(%a5)
	move.l %d1,%d2
	add.l %d2,%d2
	add.l %d1,%d2
	move.l %d2,%d1
	lsl.l #4,%d1
	sub.l %d2,%d1
	lsl.l #5,%d1
	sub.l %a1,%a0
	cmp.l %d1,%a0
	jcs .L4566
	move.l 578(%a6),%a4
	add.l %a1,%d1
	move.l %d1,586(%a6)
	tst.l %a4
	jeq .L4566
	and.l #131008,%d0
	move.l %d0,%d2
	add.l %d2,%d2
	add.l %d0,%d2
	move.l %d2,%d0
	lsl.l #4,%d0
	sub.l %d2,%d0
	lsl.l #2,%d0
	add.l #11528,%d0
	move.l 582(%a6),%a0
	move.l %a0,%d2
	sub.l %d1,%d2
	cmp.l %d0,%d2
	jcs .L4566
	move.l %d1,%d3
	add.l %d0,%d3
	move.l %a0,%d2
	sub.l %d3,%d2
	cmp.l %d0,%d2
	jcs .L4706
	add.l %d3,%d0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l #4319,%d2
	jls .L4707
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1279,%d2
	jls .L4708
	move.l %d0,%d4
	add.l #5600,%d4
	sub.l %d4,%a0
	cmp.l #57343,%a0
	jhi .L4622
	cmp.l #53247,%a0
	jhi .L4623
	cmp.l #49151,%a0
	jhi .L4624
	cmp.l #45055,%a0
	jhi .L4625
	cmp.l #40959,%a0
	jhi .L4626
	cmp.l #36863,%a0
	jhi .L4627
	cmp.w #32767,%a0
	jhi .L4628
	cmp.w #28671,%a0
	jhi .L4629
	cmp.w #24575,%a0
	jhi .L4630
	cmp.w #20479,%a0
	jhi .L4631
	cmp.w #16383,%a0
	jhi .L4632
	cmp.w #12287,%a0
	jhi .L4633
	cmp.w #8191,%a0
	jls .L4709
	move.l #8192,-900(%a5)
	move.w #13792,%a0
.L4570:
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
.L4571:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L4571
	move.b -878(%a5),-2(%a5)
	move.l -924(%a5),-148(%a5)
	move.l -904(%a5),-144(%a5)
	move.l %d6,-140(%a5)
	move.l %d7,-136(%a5)
	move.w #257,-256(%a5)
	move.b %d2,-254(%a5)
	clr.w %d3
	swap %d3
	move.b %d3,-253(%a5)
	move.w %a2,-252(%a5)
	move.l %a4,-250(%a5)
	move.l -900(%a5),-246(%a5)
	clr.l -242(%a5)
	clr.l -238(%a5)
	move.l -908(%a5),-234(%a5)
	clr.l -230(%a5)
	move.l %a3,-226(%a5)
	move.l -928(%a5),-222(%a5)
	move.l -912(%a5),-218(%a5)
	move.l #180,-214(%a5)
	moveq #8,%d4
	move.l %d4,-210(%a5)
	move.l %d5,-206(%a5)
	move.l -920(%a5),-202(%a5)
	move.l -912(%a5),-198(%a5)
	move.l #180,-194(%a5)
	moveq #8,%d6
	move.l %d6,-190(%a5)
	move.l %d5,-186(%a5)
	move.l -888(%a5),-182(%a5)
	move.l -912(%a5),-178(%a5)
	move.l #180,-174(%a5)
	moveq #8,%d7
	move.l %d7,-170(%a5)
	move.l -916(%a5),-166(%a5)
	move.w #-1,-162(%a5)
	clr.l -160(%a5)
	clr.l -156(%a5)
	clr.l -152(%a5)
	lea (-132,%a5),%a4
	pea 128.w
	move.l %d1,-(%sp)
	move.l %a4,-(%sp)
	jsr memcpy
	move.w #-1,-4(%a5)
	clr.w -278(%a5)
	lea (12,%sp),%sp
	moveq #3,%d4
	cmp.l 562(%a6),%d4
	jcc .L4572
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4710
	moveq #126,%d7
	add.l %d2,%d7
	move.l %d2,%d6
	add.l #130,%d6
	move.l #f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game,-928(%a5)
.L4578:
	pea 1.w
	move.l -896(%a5),-(%sp)
	pea 5.w
	move.l %d6,%a0
	move.l (%a0),-(%sp)
	move.l %d7,%a1
	move.l (%a1),-(%sp)
	lea (-848,%a5),%a0
	move.l -928(%a5),%a1
	jsr (%a1)
	move.w -848(%a5),%d7
	lea (20,%sp),%sp
	jeq .L4579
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
	jcs .L4566
	move.l 578(%a6),%d0
	add.l %a0,%d2
	move.l %d2,586(%a6)
	tst.l %d0
	jeq .L4566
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
	moveq #1,%d7
.L4579:
	move.l %a6,-(%sp)
	move.l -904(%a5),-(%sp)
	move.l -924(%a5),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsjMaz31S5TYM_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	move.b %d0,-920(%a5)
	move.l -888(%a5),-770(%a5)
	move.l -912(%a5),-766(%a5)
	move.l #180,-762(%a5)
	moveq #8,%d2
	move.l %d2,-758(%a5)
	move.l -916(%a5),-754(%a5)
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
	move.b %d4,-908(%a5)
	move.l -222(%a5),-916(%a5)
	move.l -206(%a5),%d0
	muls.l -210(%a5),%d0
	muls.l -214(%a5),%d0
	move.l %d0,-912(%a5)
	clr.l %d1
	moveq #1,%d0
	moveq #1,%d3
	move.l %d3,-928(%a5)
	clr.l %d2
.L4603:
	cmp.w #2,%d0
	jeq .L4580
	move.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea -772(%a5,%d0.l),%a0
	move.l 2(%a0),-900(%a5)
	move.l 10(%a0),-888(%a5)
	move.l 14(%a0),-876(%a5)
	move.l 18(%a0),-872(%a5)
	move.l %d1,%d5
	addq.l #1,%d5
	move.l %d5,-684(%a5)
	move.l 534(%a6),%a4
	move.l 530(%a6),%a3
	tst.l %d1
	jeq .L4581
	move.b -908(%a5),%d6
	neg.b %d6
.L4582:
	move.l -924(%a5),%a0
	clr.l %d4
	move.b (%a0),%d4
	lsl.l #8,%d4
	or.b 1(%a0),%d4
	moveq #15,%d3
	add.l %d4,%d3
	move.l %d3,%d2
	lsr.l #4,%d2
	move.l %d2,-868(%a5)
	move.l %d2,%d3
	lsl.l #3,%d2
	sub.l %d3,%d2
	lsl.l #5,%d2
	add.l %d3,%d2
	lsl.l #3,%d2
	cmp.l -912(%a5),%d2
	jhi .L4711
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-904(%a5)
	move.l %d2,-(%sp)
	move.l -916(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -896(%a5),-(%sp)
	pea 5.w
	move.l %a3,-(%sp)
	move.l %a4,-(%sp)
	lea (-852,%a5),%a0
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store6unpack_llvm_8376275219768997586,%a2
	jsr (%a2)
	move.b -852(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4712
	move.b -851(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4564:
	cmp.b #2,%d1
	jne .L4713
.L4587:
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
.L4727:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jne .L4563
.L4705:
	move.b -794(%a5),%d0
	move.b -793(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4587
	jra .L4713
.L4702:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-836,%a5),%a0
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-835(%a5)
	jeq .L4550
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
	or.b %d4,-884(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4714
.L4620:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4701:
	and.l #255,%d0
	lea 188(%a6,%d0.l),%a1
	lea (188,%a6),%a0
.L4618:
	cmp.b (%a0),%d6
	jeq .L4715
.L4619:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L4642
	cmp.b (%a0),%d6
	jne .L4619
.L4715:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
	jra .L4716
.L4703:
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7picture,%a2
.L4558:
	cmp.b #56,%d0
	jls .L4562
	moveq #56,%d0
.L4562:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4559
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4558
	jra .L4559
.L4704:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4609:
	cmp.b 12(%a0),%d0
	jeq .L4717
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4609
	clr.w %d1
.L4611:
	move.l 352(%a6),%a0
	moveq #1,%d4
	cmp.l 356(%a6),%d4
	jcc .L4612
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4614
	cmp.w #159,%d1
	jle .L4641
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4616
	move.l %d1,%d0
.L4616:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4718
.L4700:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4624:
	move.l #49152,-900(%a5)
	move.l #54752,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4580:
	move.b -878(%a5),%d6
	move.w -276(%a5),%d3
	move.l %a5,%d2
	add.l #-552,%d2
	pea 274.w
	pea -274(%a5)
	move.l %d2,-(%sp)
	jsr memcpy
	move.w %d7,222(%a6)
	move.w %d3,224(%a6)
	pea 274.w
	move.l %d2,-(%sp)
	pea 226(%a6)
	jsr memcpy
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	sub.l -882(%a5),%d0
	and.l #7,%d6
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586(%d6.l*2),%a0
	move.w %d0,184(%a0)
	lea (24,%sp),%sp
	jra .L4560
.L4581:
	move.b -920(%a5),%d6
	jra .L4582
.L4717:
	move.w 4(%a0),%d1
	jra .L4611
.L4710:
	cmp.b #8,%d0
	jls .L4575
	moveq #8,%d0
.L4575:
	and.l #255,%d0
	move.l %d0,-900(%a5)
	clr.l %d3
	move.w #126,%a3
	add.l %d2,%a3
	move.l %d2,%a2
	lea (130,%a2),%a2
	move.l #f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game,-928(%a5)
	move.l %a6,-920(%a5)
	move.l %d2,%a6
.L4576:
	move.w -890(%a5),-816(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	clr.l %d0
.L4577:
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
	move.l -928(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -842(%a5)
	jne .L4719
.L4604:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4638
.L4721:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -900(%a5),%d3
	jne .L4576
	move.l -920(%a5),%a6
	jra .L4578
.L4719:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 1804.w
	move.l -920(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -814(%a5)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both
	move.l -814(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4720
	move.l -810(%a5),%a0
	move.l -806(%a5),%d1
	move.l -802(%a5),12(%a4)
	move.l %d0,(%a4)
	move.l %a0,4(%a4)
	move.l %d1,8(%a4)
	move.l -920(%a5),%a1
	move.l 534(%a1),%a6
	lea (126,%a6),%a3
	move.l %a3,%d7
	lea (130,%a6),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4721
.L4638:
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
	move.l -928(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -842(%a5)
	jeq .L4604
	jra .L4719
.L4622:
	move.l #57344,-900(%a5)
	move.l #62944,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4623:
	move.l #53248,-900(%a5)
	move.l #58848,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4706:
	move.l %d3,586(%a6)
.L4566:
	clr.w %d0
.L4606:
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
.L4723:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4712:
	move.l -916(%a5),%d1
	add.l %d2,%d1
	move.l %d1,-860(%a5)
	move.l -912(%a5),%d0
	sub.l %d2,%d0
	move.l %d0,-864(%a5)
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l -904(%a5),-(%sp)
	move.l -896(%a5),-(%sp)
	pea 10.w
	move.l %a3,-(%sp)
	move.l %a4,-(%sp)
	lea (-850,%a5),%a0
	jsr (%a2)
	move.b -850(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4722
	move.b -849(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4587
	jra .L4713
.L4720:
	move.l -920(%a5),%a6
	move.b -810(%a5),%d0
	move.b -809(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4587
	jra .L4713
.L4625:
	move.l #45056,-900(%a5)
	move.l #50656,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4629:
	move.l #28672,-900(%a5)
	move.l #34272,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4713:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
	jra .L4723
.L4708:
	move.l %a2,586(%a6)
	clr.w %d0
	jra .L4606
.L4626:
	move.l #40960,-900(%a5)
	move.l #46560,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4722:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	sub.l %d3,%d0
	lsl.l #3,%d0
	cmp.l -864(%a5),%d0
	jhi .L4636
	move.l -888(%a5),%d0
	muls.l -876(%a5),%d0
	muls.l -872(%a5),%d0
	moveq #63,%d1
	add.l %d4,%d1
	move.l %d1,%d2
	lsr.l #6,%d2
	move.l %d2,%a3
	add.l %d2,%d2
	lea (%a3,%d2.l),%a0
	move.l %a0,%d1
	lsl.l #4,%d1
	sub.l %a0,%d1
	lsl.l #8,%d1
	cmp.l %d1,%d0
	jcs .L4636
	move.l %d3,%d1
	add.l %d1,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-904(%a5)
	tst.l %d4
	jeq .L4724
	move.l -864(%a5),%d4
	cmp.l -904(%a5),%d4
	jcs .L4594
	move.l -868(%a5),%d2
	add.l %d2,%d2
	move.l %d2,%a4
	move.l %a3,%d4
	lsl.l #3,%d4
	move.l %d4,%a3
	move.l %d0,%d2
	divul.l %d4,%d1:%d2
	sub.l %d1,%d0
	cmp.l %a4,%d4
	scs %d1
	neg.b %d1
	tst.b %d1
	jeq .L4593
	cmp.l %d4,%d0
	jcc .L4725
.L4594:
	moveq #3,%d0
	cmp.l %d5,%d0
	jeq .L4726
	move.b %d6,-5(%a5,%d5.l)
	moveq #2,%d0
	cmp.l -928(%a5),%d0
	jeq .L4580
	move.w -750(%a5),%d0
	moveq #1,%d2
	moveq #2,%d1
	move.l %d1,-928(%a5)
	tst.w %d0
	jeq .L4580
	move.l %d5,%d1
	jra .L4603
.L4627:
	move.l #36864,-900(%a5)
	move.l #42464,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4628:
	move.l #32768,-900(%a5)
	move.l #38368,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4636:
	move.b -877(%a5),-883(%a5)
	moveq #3,%d0
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4727
.L4630:
	move.l #24576,-900(%a5)
	move.w #30176,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4707:
	move.l %d0,586(%a6)
	clr.w %d0
	jra .L4606
.L4631:
	move.l #20480,-900(%a5)
	move.w #26080,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4633:
	move.l #12288,-900(%a5)
	move.w #17888,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4632:
	move.l #16384,-900(%a5)
	move.w #21984,%a0
	add.l %a4,%a1
	move.l %a1,-888(%a5)
	move.l -916(%a5),%d5
	addq.l #8,%d5
	lea 8(%a4,%d1.l),%a1
	move.l %a1,-928(%a5)
	lea 8(%a4,%d3.l),%a1
	move.l %a1,-920(%a5)
	lea (%a4,%d0.l),%a1
	move.l %a1,-908(%a5)
	lea (%a4,%a2.l),%a2
	add.l %a0,%d0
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
	add.l %d4,%a4
	move.l %a2,%d0
	bfextu %d0{#0:#8},%d2
	move.l %a2,%d3
	and.l #16777215,%d3
	move.l %a5,%d1
	add.l #-680,%d1
	move.l %d1,%a0
	move.l %d1,%d0
	add.l #128,%d0
	lea (24,%sp),%sp
	jra .L4571
.L4593:
	move.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-872(%a5)
	move.l -864(%a5),%d2
	divu.l -904(%a5),%d2
	move.l %d2,-864(%a5)
	cmp.l #180,%d2
	jls .L4595
	move.l #180,-864(%a5)
.L4595:
	move.l %a3,%d2
	sub.l %a4,%d2
	move.l -916(%a5),-876(%a5)
	clr.l -888(%a5)
	move.w %d7,-868(%a5)
	move.l -900(%a5),%a0
	move.l %d5,-900(%a5)
	move.l %a6,-856(%a5)
	move.l %d2,%a6
.L4596:
	addq.l #1,-888(%a5)
	move.l -860(%a5),%d4
	move.l -876(%a5),%d2
	move.l %a0,%a2
	move.l -904(%a5),%d3
	move.l -872(%a5),%d5
	move.l %a0,%d7
	add.l %d0,%d7
.L4597:
	move.l %d7,%d0
	sub.l %a2,%d0
	move.l %a2,%a0
	tst.l %d2
	jeq .L4598
	cmp.l %d5,%a4
	jhi .L4598
	sub.l %a4,%d5
	move.l %d2,%d1
	add.l %a4,%d2
.L4602:
	cmp.l %d0,%a3
	jhi .L4600
	move.l %a4,-(%sp)
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l %a6,-(%sp)
	clr.l -(%sp)
	pea (%a4,%a2.l)
	jsr memset
	add.l %a3,%a2
	lea (24,%sp),%sp
	jra .L4597
.L4598:
	cmp.l %d3,%a4
	jhi .L4600
	sub.l %a4,%d3
	move.l %d4,%d1
	add.l %a4,%d4
	clr.l %d2
	jra .L4602
.L4600:
	move.l -872(%a5),%d4
	add.l %d4,-876(%a5)
	move.l -904(%a5),%d2
	add.l %d2,-860(%a5)
	move.l -864(%a5),%d4
	cmp.l -888(%a5),%d4
	jhi .L4596
	move.w -868(%a5),%d7
	move.l -900(%a5),%d5
	move.l -856(%a5),%a6
	jra .L4594
.L4709:
	move.l %d4,586(%a6)
	clr.w %d0
	jra .L4606
.L4572:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4726:
	pea g_anon_bbd24ce825e1172a21854946f111ae95_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4725:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4724:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_16
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4711:
	pea g_anon_1f810d9c6f9fdc984c2051b2529fc96b_13_llvm_8376275219768997586
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4614:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4536:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4612:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4554:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news
	.section	.text.f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0, @function
f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0:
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
	jeq .L4729
	cmp.l %d1,%d0
	jcc .L5041
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4731:
	cmp.l %d1,%a0
	jcs .L4734
.L5050:
	clr.b %d2
.L4735:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4743
.L4742:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4744:
	move.b (%a2,%a1.l),(%a0)
.L4741:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #3,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a3
	pea 2244(%a3)
	move.l %a2,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	moveq #3,%d0
	cmp.l 20(%a5),%d0
	jcc .L4745
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L5042
	tst.b %d0
	jeq .L4805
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
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a4
	move.l %a5,%d7
	subq.l #8,%d7
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l %d6,-20(%a5)
	move.l 12(%a5),-32(%a5)
.L4751:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4752
	cmp.l %a0,%d0
	jcc .L5043
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
.L5023:
	cmp.l %a0,%d1
	jcc .L4759
.L4757:
	move.b (%a1,%d1.l),71(%a2)
.L4758:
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
	jeq .L4763
.L5052:
	cmp.l %d1,%d0
	jcc .L5024
	move.b (%a0,%d0.l),72(%a2)
.L4767:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4765:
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
	jeq .L4768
	cmp.l %a0,%d0
	jcc .L5025
	move.b (%a1,%d0.l),%d1
.L4772:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4770:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4773
	move.w #2,(%a2)
.L4774:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4792
	cmp.l %a0,%d0
	jcc .L5026
	move.b (%a1,%d0.l),%d1
.L4796:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4794:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4797
	move.b #2,59(%a2)
.L4798:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4751
.L5056:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4805:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L5044
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4806
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d2
	add.l #1744,%d2
	and.l #255,%d0
	move.l %d6,%a6
	lea 1679(%a6,%d0.l),%a3
	move.l 12(%a5),-32(%a5)
.L4809:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L5045
	cmp.l %d1,%d0
	jcc .L5036
	move.b (%a0,%d0.l),(%a2)
.L4934:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4932:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jeq .L5046
.L5004:
.L4808:
	addq.l #1,%a2
	cmp.l %d2,%a2
	jne .L4809
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4729:
	cmp.l %d1,%d0
	jcc .L5047
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4731
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L5048
.L4736:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L5049
	cmp.l %a0,%a1
	jcs .L4742
.L4743:
	clr.b %d2
	jra .L4741
.L5047:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4736
.L5048:
	cmp.l %a1,%d1
	jls .L4743
	clr.b %d2
.L4740:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4741
.L5041:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L5050
.L4734:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4742
	jra .L4743
.L4752:
	cmp.l %a0,%d0
	jcc .L5051
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L5023
	cmp.l %a0,%d1
	jcs .L4762
.L4759:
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
	jne .L5052
.L4763:
	cmp.l %d1,%d0
	jcc .L5024
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4765
.L5036:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jne .L5004
.L5046:
	move.l %a6,12(%a5)
.L4806:
	pea 32.w
	move.l %d6,%a0
	pea 2248(%a0)
	move.l 12(%a5),-(%sp)
	move.l #f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count,%d3
	move.l %d3,%a1
	jsr (%a1)
	move.l %d6,%a2
	move.b 2248(%a2),%d0
	lea (12,%sp),%sp
	cmp.b #32,%d0
	jhi .L5053
	tst.b %d0
	jeq .L4813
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
	jeq .L5054
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4814:
	cmp.l %d1,%d0
	jcc .L5055
.L4816:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5006
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4816
.L5055:
	cmp.l %a1,%a0
	jeq .L5008
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4814
.L5045:
	cmp.l %d1,%d0
	jcc .L5036
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4932
.L5051:
	cmp.l %a0,%d1
	jcc .L4759
	clr.b %d3
.L4762:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4758
.L4797:
	lea (46,%a2),%a0
	moveq #59,%d3
	add.l %a2,%d3
	cmp.b #2,%d4
	jeq .L4980
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4799:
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
	jeq .L4800
	cmp.l %d1,%d0
	jcc .L5027
	move.b (%a0,%d0.l),58(%a2)
.L4804:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4802:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
.L5061:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4751
	jra .L5056
.L5026:
	clr.b %d3
	jra .L4794
.L4792:
	cmp.l %a0,%d0
	jcc .L5026
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	jra .L4794
.L4773:
	cmp.w #2,%d3
	jeq .L5057
.L4775:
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
	jeq .L4776
.L5059:
	cmp.l %d1,%d0
	jcc .L5058
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4782
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4783:
	move.b (%a0,%a1.l),18(%a2)
.L4787:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4791
	move.b (%a0,%a1.l),19(%a2)
.L4790:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jra .L4774
.L5057:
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
	jne .L5059
.L4776:
	cmp.l %d1,%d0
	jcc .L5060
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4785
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4786:
	move.b 18(%a2),(%a0,%a1.l)
.L4788:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4791
	move.b 19(%a2),(%a0,%a1.l)
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jra .L4774
.L5025:
	clr.b %d4
	jra .L4770
.L4768:
	cmp.l %a0,%d0
	jcc .L5025
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4770
.L5024:
	clr.b %d1
	jra .L4765
.L4791:
	clr.b %d3
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jra .L4774
.L5027:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	jra .L5061
.L4800:
	cmp.l %d1,%d0
	jcc .L5027
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4802
.L5043:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4759
	clr.b %d3
	move.b (%a1,%d1.l),71(%a2)
	jra .L4758
.L5008:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4813:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d4
	cmp.b #64,%d4
	jhi .L4824
	tst.b %d4
	jeq .L4829
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d4
	lsl.l #2,%d4
	add.l %a2,%d4
	move.l %a5,%d2
	subq.l #4,%d2
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4828:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d2,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4828
	move.l -32(%a5),12(%a5)
.L4829:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L5062
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L5063
	tst.b %d0
	jeq .L4832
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
	jeq .L5064
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4833:
	cmp.l %d1,%d0
	jcc .L5065
.L4835:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5010
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4835
.L5065:
	cmp.l %a1,%a0
	jeq .L5012
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4833
.L5010:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4832:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L5066
	move.l 16(%a5),%a2
	clr.l %d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4844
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
	jeq .L5067
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4845:
	cmp.l %d1,%d0
	jcc .L5068
.L4847:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5014
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4847
.L5068:
	cmp.l %a1,%a0
	jeq .L5016
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4845
.L5014:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4844:
	move.l %d6,%a6
	pea 2192(%a6)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	jsr (%a3)
	lea (896,%a6),%a2
	move.l %d6,%d7
	add.l #1776,%d7
	addq.l #8,%sp
	move.l %d6,-32(%a5)
	move.l 12(%a5),-20(%a5)
	move.l %a3,%d4
.L4855:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4856
.L4921:
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4855
.L5076:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L5069
	cmp.l %a0,%d0
	jcc .L5028
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4863:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4861:
	move.l 12(%a5),%a2
	move.b %d1,14(%a2)
	addq.l #1,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a6
	pea 10(%a6)
	move.l %a2,-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a4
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
	jeq .L4864
.L5082:
	cmp.l %a0,%d0
	jcc .L5070
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L5029
.L4869:
	move.b (%a1,%d1.l),%d2
.L4870:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jne .L4874
.L5078:
	move.l %d6,%a0
	clr.w (%a0)
.L4875:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d3,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L5071
	tst.b %d0
	jeq .L4879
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
	jeq .L5072
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4880:
	cmp.l %d1,%d0
	jcc .L5073
.L4882:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5018
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4882
.L5073:
	cmp.l %a1,%a0
	jeq .L5020
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4880
.L4856:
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
	jeq .L5074
	cmp.l %a0,%d0
	jcc .L5075
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
.L5034:
	cmp.l %a0,%d1
	jcc .L4916
.L4914:
	move.b (%a1,%d1.l),8(%a2)
.L4915:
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
	jhi .L4920
	tst.b %d0
	jeq .L4921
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
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a2
.L4923:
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
	jeq .L4924
	cmp.l %d1,%d0
	jcc .L5035
	move.b (%a1,%d0.l),(%a3)
.L4928:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4926:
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
	jne .L4923
.L5079:
	move.l -28(%a5),%a2
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4855
	jra .L5076
.L5074:
	cmp.l %a0,%d0
	jcc .L5077
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L5034
	cmp.l %a0,%d1
	jcs .L4919
.L4916:
	clr.b %d2
	jra .L4915
.L5070:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4943
.L5029:
	move.b %d4,%d2
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jeq .L5078
.L4874:
	btst #0,%d4
	jeq .L4876
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4877:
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
	jra .L4875
.L5035:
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
	jne .L4923
	jra .L5079
.L4924:
	cmp.l %d1,%d0
	jcc .L5035
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4926
.L5077:
	cmp.l %a0,%d1
	jcc .L4916
	clr.b %d2
.L4919:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4915
.L5018:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
.L4879:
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
	jhi .L4890
	tst.b %d3
	jeq .L4905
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
.L4894:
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
	jeq .L4895
	cmp.l %d1,%d0
	jcc .L5031
	move.b (%a0,%d0.l),(%a3)
.L4899:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4897:
	move.l -32(%a5),%a1
	move.b %d1,14(%a1)
	addq.l #1,%d0
	move.l %d0,10(%a1)
	pea -2(%a2)
	move.l %a1,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	move.l -32(%a5),%a1
	move.l 2(%a1),%a0
	move.l 6(%a1),%d1
	move.l 10(%a1),%d0
	move.w (%a1),%d4
	addq.l #8,%sp
	btst #0,%d4
	jeq .L4900
	cmp.l %d1,%d0
	jcc .L5032
	move.b (%a0,%d0.l),(%a6)
.L4904:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4902:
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
	jne .L4894
.L5081:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4905:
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
	jsr f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jeq .L5080
	cmp.l %a0,%d1
	jcs .L4906
	clr.b %d0
	clr.b %d2
.L4907:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5032:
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
	jne .L4894
	jra .L5081
.L4900:
	cmp.l %d1,%d0
	jcc .L5032
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4902
.L5031:
	clr.b %d1
	jra .L4897
.L4895:
	cmp.l %d1,%d0
	jcc .L5031
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4897
.L5075:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4916
	clr.b %d2
	move.b (%a1,%d1.l),8(%a2)
	jra .L4915
.L4785:
	clr.b %d3
	jra .L4788
.L5060:
	cmp.l %d1,%a1
	jcc .L4785
	clr.b %d3
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4788
.L5058:
	cmp.l %d1,%a1
	jcc .L4782
	clr.b %d3
	move.b (%a0,%a1.l),18(%a2)
	jra .L4787
.L4782:
	clr.b %d3
	jra .L4787
.L5080:
	cmp.l %a0,%d1
	jcs .L4908
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5028:
	clr.b %d1
	move.l 12(%a5),%a2
	move.b %d1,14(%a2)
	addq.l #1,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a6
	pea 10(%a6)
	move.l %a2,-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a4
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
	jne .L5082
.L4864:
	cmp.l %a0,%d0
	jcc .L5083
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
	jeq .L5084
	cmp.l %a0,%d1
	jcs .L4869
.L5030:
	clr.b %d5
	jra .L4870
.L5069:
	cmp.l %a0,%d0
	jcc .L5028
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4861
.L4980:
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
	jra .L4799
.L5020:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
	jra .L4879
.L4876:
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
	jra .L4875
.L5016:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4844
.L4908:
	move.b 2251(%a6),(%a1,%d1.l)
.L4909:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L5085:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5006:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4813
.L5012:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4832
.L4906:
	move.b (%a1,%d1.l),2251(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L5085
.L5083:
	move.w (%a6),%d4
	move.b %d4,%d2
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4870
.L4873:
	move.b %d2,(%a1,%d1.l)
	jra .L4870
.L4943:
	clr.b %d5
	move.b (%a1,%d1.l),%d2
	jra .L4870
.L5084:
	cmp.l %a0,%d1
	jcc .L5030
	move.b %d2,(%a1,%d1.l)
	jra .L4870
.L5049:
	cmp.l %a0,%a1
	jcc .L4743
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4741
.L5072:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4881:
	cmp.l %d1,%d0
	jcc .L5086
.L4884:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5018
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4884
.L5086:
	cmp.l %a1,%a0
	jeq .L5020
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4881
.L5054:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4815:
	cmp.l %d1,%d0
	jcc .L5087
.L4818:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5006
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4818
.L5087:
	cmp.l %a1,%a0
	jeq .L5008
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4815
.L5067:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4846:
	cmp.l %d1,%d0
	jcc .L5088
.L4849:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5014
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4849
.L5088:
	cmp.l %a1,%a0
	jeq .L5016
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4846
.L5064:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4834:
	cmp.l %d1,%d0
	jcc .L5089
.L4837:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5010
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4837
.L5089:
	cmp.l %a1,%a0
	jeq .L5012
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4834
.L4890:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4920:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5071:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4745:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5042:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4824:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5062:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5063:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5066:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5044:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5053:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-84
	movem.l #14370,-(%sp)
.L5091:
	move.l 8(%a5),%a2
	btst #0,834(%a2)
	jeq .L5092
	btst #0,185(%a2)
	jeq .L5093
.L5092:
	move.l 8(%a5),%a2
	moveq #-1,%d2
	move.l %d2,818(%a2)
	clr.l 814(%a2)
	moveq #11,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_10,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L5098:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5099
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5099:
	cmp.l %d1,%a0
	jne .L5098
.L5100:
	lea g_anon_bbd24ce825e1172a21854946f111ae95_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L5090
	move.w #1,%a1
	add.l %a0,%d1
	jra .L5098
.L5093:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a2
	move.l 530(%a2),-80(%a5)
	move.l -80(%a5),-(%sp)
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause
	clr.l -(%sp)
	move.l 530(%a2),-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L5159
.L5095:
	move.l 8(%a5),%a2
	move.l 554(%a2),%a6
	move.l -80(%a5),-(%sp)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	move.w -58(%a5),%d0
	lea (12,%sp),%sp
	cmp.w #2,%d0
	jeq .L5160
.L5154:
	btst #0,%d0
	jeq .L5126
	moveq #1,%d4
	sub.l -56(%a5),%d4
	move.l %d4,-72(%a5)
	move.l -52(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-68(%a5)
.L5104:
	move.l 8(%a5),%a2
	move.l 546(%a2),-84(%a5)
	moveq #31,%d0
	cmp.l -84(%a5),%d0
	jcc .L5161
	move.l 8(%a5),%a0
	move.l 542(%a0),%a2
	clr.l -38(%a5)
	move.b #1,-34(%a5)
	clr.w -48(%a5)
	lea (32,%a2),%a1
	move.l %a1,-46(%a5)
	moveq #-32,%d0
	add.l -84(%a5),%d0
	move.l %d0,-42(%a5)
	move.l 2328(%a6),-(%sp)
	move.l 2324(%a6),-(%sp)
	pea -48(%a5)
	move.l %a6,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5128
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5162
.L5107:
	lea (32,%a0),%a1
	cmp.l -84(%a5),%a1
	jhi .L5163
	tst.l %d0
	jeq .L5128
	move.w %a0,%d3
	lea (32,%a2),%a0
	move.l %a1,%d1
	add.l %a2,%d1
	move.l #-2128831035,%d2
.L5109:
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	eor.l %d2,%d0
	move.l %d0,%d2
	moveq #15,%d4
	lsl.l %d4,%d2
	add.l %d0,%d2
	lsl.l #2,%d2
	sub.l %d0,%d2
	lsl.l #3,%d2
	add.l %d0,%d2
	lsl.l #2,%d2
	add.l %d0,%d2
	lsl.l #2,%d2
	sub.l %d0,%d2
	cmp.l %d1,%a0
	jne .L5109
.L5106:
	move.l 8(%a5),%a0
	move.l 550(%a0),%a6
	pea 24.w
	clr.l -(%sp)
	pea 8(%a2)
	jsr memset
	move.b #83,(%a2)
	move.b #65,1(%a2)
	move.b #86,2(%a2)
	move.b #69,3(%a2)
	clr.b 4(%a2)
	move.b #3,5(%a2)
	move.w %d3,%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b %d3,7(%a2)
	moveq #8,%d3
	move.l %d3,-24(%a5)
	move.l %a6,-20(%a5)
	moveq #12,%d4
	move.l %d4,-16(%a5)
	move.l -68(%a5),-12(%a5)
	moveq #16,%d0
	move.l %d0,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
.L5110:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -84(%a5),%d1
	jhi .L5132
	moveq #-5,%d4
	cmp.l %d0,%d4
	jcs .L5132
	move.l 4(%a0),%d1
	move.l %d1,%d2
	moveq #24,%d3
	lsr.l %d3,%d2
	move.b %d2,(%a2,%d0.l)
	bfextu %d1{#8:#8},%d2
	move.b %d2,1(%a2,%d0.l)
	bfextu %d1{#16:#8},%d2
	move.b %d2,2(%a2,%d0.l)
	move.b %d1,3(%a2,%d0.l)
	addq.l #8,%a0
	cmp.l %a5,%a0
	jne .L5110
	move.l -80(%a5),%a0
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L5113
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 2(%a0,%d0.l),-76(%a5)
	jne .L5164
	moveq #30,%d3
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_47,%d2
.L5103:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_10,%a0
	clr.l %d0
.L5119:
	tst.l %d1
	jne .L5165
.L5120:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L5125
	move.w #1,%a1
	move.l %d3,%d1
	move.l %d2,%a0
	jeq .L5120
	jra .L5165
.L5160:
	move.b -56(%a5),%d0
	cmp.b #-1,%d0
	jne .L5166
.L5102:
	move.l 8(%a5),%a2
	move.b #1,835(%a2)
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_bbd24ce825e1172a21854946f111ae95_9,%a0
	clr.l %d0
.L5123:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L5124
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5124:
	addq.l #1,%a0
	cmp.l #g_anon_bbd24ce825e1172a21854946f111ae95_9+6,%a0
	jne .L5123
.L5125:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
.L5101:
.L5090:
	movem.l -104(%a5),#17436
	unlk %a5
	rts
.L5159:
	clr.l -(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a2
	move.l 554(%a2),%a6
	move.l -80(%a5),-(%sp)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	move.w -58(%a5),%d0
	lea (12,%sp),%sp
	cmp.w #2,%d0
	jne .L5154
	jra .L5160
.L5165:
	add.l %a0,%d1
.L5121:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L5122
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5122:
	cmp.l %d1,%a0
	jne .L5121
	jra .L5120
.L5164:
	move.l -72(%a5),%d2
	add.l %d2,%d2
	add.l -72(%a5),%d2
	lsl.l #2,%d2
	sub.l -72(%a5),%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	add.l #889856,%d2
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -76(%a5),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L5115
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a1
	move.l (%a1),%a6
	move.l -76(%a5),%d1
	move.l %a2,%d2
	move.l -84(%a5),%d3
	jsr -48(%a6)
	cmp.l %d3,%d0
	jeq .L5167
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	jsr -132(%a6)
	cmp.l #214,%d0
	jeq .L5130
	cmp.l #223,%d0
	jeq .L5130
.L5115:
	moveq #23,%d3
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_50,%d2
.L5169:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_10,%a0
	clr.l %d0
	jra .L5119
.L5126:
	moveq #1,%d1
	move.l %d1,-68(%a5)
	clr.l -72(%a5)
	jra .L5104
.L5128:
	clr.w %d3
	move.l #-2128831035,%d2
	move.l 8(%a5),%a0
	move.l 550(%a0),%a6
	pea 24.w
	clr.l -(%sp)
	pea 8(%a2)
	jsr memset
	move.b #83,(%a2)
	move.b #65,1(%a2)
	move.b #86,2(%a2)
	move.b #69,3(%a2)
	clr.b 4(%a2)
	move.b #3,5(%a2)
	move.w %d3,%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b %d3,7(%a2)
	moveq #8,%d3
	move.l %d3,-24(%a5)
	move.l %a6,-20(%a5)
	moveq #12,%d4
	move.l %d4,-16(%a5)
	move.l -68(%a5),-12(%a5)
	moveq #16,%d0
	move.l %d0,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
	jra .L5110
.L5166:
	and.l #255,%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_51(%d0.l*8),%a0
	move.l (%a0),%d2
	move.l 4(%a0),%d3
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_10,%a0
	clr.l %d0
	jra .L5119
.L5162:
	move.w #5600,%a0
	jra .L5107
.L5130:
	moveq #22,%d3
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_48,%d2
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_10,%a0
	clr.l %d0
	jra .L5119
.L5167:
	move.l -72(%a5),-(%sp)
	move.l -80(%a5),-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -64(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsjMaz31S5TYM_10amiga_game_llvm_8376275219768997586
	move.w -64(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L5168
	btst #0,%d0
	jeq .L5115
	move.l -68(%a5),%a2
	cmp.l -62(%a5),%a2
	jeq .L5102
	moveq #23,%d3
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_50,%d2
	jra .L5169
.L5168:
	clr.l %d0
	move.b -62(%a5),%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_51(%d0.l*8),%a0
	move.l (%a0),%d2
	move.l 4(%a0),%d3
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_10,%a0
	clr.l %d0
	jra .L5119
.L5113:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5161:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5132:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_10_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5163:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_11_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-768
	movem.l #16186,-(%sp)
.L5171:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5319
.L5172:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%a3
	move.l 8(%a5),%a4
	cmp.w 518(%a4),%d2
	jne .L5174
	cmp.w 520(%a4),%d3
	jeq .L5320
.L5174:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	moveq #24,%d6
	lsr.l %d6,%d1
	bfextu %d0{#8:#8},%d7
	move.l %d7,%a0
	move.l 8(%a5),%a4
	move.b 838(%a4),%d6
	subq.b #4,%d6
	cmp.b #2,%d6
	jhi .L5181
	moveq #3,%d6
	cmp.l %d1,%d6
	jne .L5181
	clr.l %d1
.L5181:
	move.l 8(%a5),%a4
	move.b %d1,516(%a4)
	move.w %a0,%d1
	move.b %d1,517(%a4)
	move.w %d2,518(%a4)
	move.w %d3,520(%a4)
	move.w 598(%a4),522(%a4)
	lea (10,%a3),%a0
	move.l %a0,524(%a4)
	move.w %d0,528(%a4)
.L5175:
	move.l 8(%a5),%a4
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L5177
	tst.b %d0
	jeq .L5266
	move.l 8(%a5),%a4
	tst.b 838(%a4)
	jne .L5266
	move.b 632(%a4),%d2
	cmp.b #16,%d2
	jhi .L5177
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5179
.L5266:
	moveq #1,%d2
.L5179:
	move.l 8(%a5),%a4
	clr.l %d0
	move.b 516(%a4),%d0
	move.w .L5184(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5184:
	.word .L5187-.L5184
	.word .L5185-.L5184
	.word .L5187-.L5184
	.word .L5186-.L5184
	.word .L5185-.L5184
	.word .L5183-.L5184
	.word .L5183-.L5184
.L5319:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsjMaz31S5TYM_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5172
	btst #0,%d2
	jeq .L5172
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-762(%a5)
.L5176:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5176
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5172
.L5185:
	move.l 8(%a5),%a4
	move.b 185(%a4),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5188:
.L5190:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d0
	move.w %d0,%a0
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jeq .L5269
.L5329:
	tst.b %d1
	jne .L5269
	move.b 632(%a4),%d0
	cmp.b #16,%d0
	jhi .L5177
	tst.b %d0
	sne %d0
	neg.b %d0
.L5191:
	move.b %d0,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d3
	move.b 517(%a4),-754(%a5)
	move.l (%a2),%a4
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jeq .L5321
.L5192:
	tst.b %d1
	jeq .L5193
.L5325:
	cmp.b #8,%d1
	jne .L5194
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5322
	move.l 36(%a0),%a1
	clr.l %d0
	move.b 2(%a1),%d0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_21,-420(%a5)
	moveq #18,%d2
	move.l %d2,-416(%a5)
	move.l %d0,-412(%a5)
	move.b #3,-422(%a5)
	move.b -754(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -422(%a5)
	move.l %a0,-(%sp)
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5200:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d0
	addq.l #4,%sp
	cmp.b #3,%d0
	jhi .L5177
	move.b 186(%a2),%d3
	move.w 598(%a2),-754(%a5)
	move.w 518(%a2),-752(%a5)
	move.w 520(%a2),%a4
	move.b 184(%a2),-767(%a5)
	move.b -767(%a5),%d2
	lsl.b #1,%d2
	tst.b %d0
	sne %d6
	neg.b %d6
	move.l 554(%a2),%a3
	btst #0,2244(%a3)
	jeq .L5236
.L5238:
	sub.l %a0,%a0
.L5237:
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jne .L5273
.L5327:
	tst.b 221(%a2)
	sne %d1
	ext.w %d1
	neg.w %d1
	lsl.w #3,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-768(%a5)
	move.b -768(%a5),%d0
	lsl.b #4,%d0
	or.b %d2,%d0
	or.b %d6,%d0
	and.w #255,%d0
	move.w %a0,%d2
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d6
	move.w %d6,%a0
	move.b 632(%a2),%d2
	tst.b %d6
	jne .L5242
.L5328:
	cmp.b #16,%d2
	jhi .L5177
	tst.b %d2
	jeq .L5274
	or.w #32,%d0
	clr.w -762(%a5)
.L5244:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),-766(%a5)
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,%a3
	btst #0,500(%a2)
	jeq .L5275
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5245:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5276
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5246:
	move.l 8(%a5),%a1
	move.b 220(%a1),%d1
	cmp.b #32,%d1
	jhi .L5177
	move.b 70(%a1),%d6
	cmp.b #4,%d6
	jhi .L5177
	moveq #9,%d4
	move.l %d4,-240(%a5)
	move.w %d3,-236(%a5)
	moveq #10,%d5
	move.l %d5,-234(%a5)
	move.w -754(%a5),-230(%a5)
	moveq #11,%d7
	move.l %d7,-228(%a5)
	move.w -752(%a5),-224(%a5)
	moveq #12,%d3
	move.l %d3,-222(%a5)
	move.w %a4,-218(%a5)
	moveq #13,%d4
	move.l %d4,-216(%a5)
	move.w %d0,-212(%a5)
	moveq #14,%d5
	move.l %d5,-210(%a5)
	move.w -766(%a5),-206(%a5)
	moveq #15,%d7
	move.l %d7,-204(%a5)
	move.w -762(%a5),-200(%a5)
	moveq #49,%d0
	move.l %d0,-198(%a5)
	move.w %a3,-194(%a5)
	moveq #56,%d3
	move.l %d3,-192(%a5)
	move.w %a6,-188(%a5)
	moveq #57,%d4
	move.l %d4,-186(%a5)
	move.w %a2,-182(%a5)
	moveq #16,%d5
	move.l %d5,-180(%a5)
	clr.w %d0
	move.b %d1,%d0
	move.w %d0,-176(%a5)
	moveq #58,%d7
	move.l %d7,-174(%a5)
	clr.w %d0
	move.b %d6,%d0
	move.w %d0,-170(%a5)
	lea (-240,%a5),%a1
	lea (-168,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5247:
	move.w 4(%a1),%d3
	move.l (%a1),%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5248
	moveq #127,%d0
.L5248:
	ext.l %d0
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586(%d0.l*2),%a2
	move.w %d3,(%a2)
	addq.l #6,%a1
	cmp.l %a3,%a1
	jne .L5247
	move.l -762(%a5),8(%a5)
	tst.b %d1
	jeq .L5252
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-762(%a5)
.L5251:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5251
	move.l -762(%a5),8(%a5)
.L5252:
	move.w %a0,%d0
	or.b %d2,%d0
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586,%a2
	clr.l %d2
.L5250:
	tst.b %d0
	jne .L5323
	move.l 8(%a5),-762(%a5)
.L5253:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5253
.L5315:
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d0
	cmp.b #4,%d0
	jhi .L5177
	tst.b %d0
	jeq .L5257
	addq.l #6,%a2
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a2,%d0.l),%a4
	move.l #g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5258:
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
.L5259:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5259
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%a4
	jne .L5258
	move.l -762(%a5),8(%a5)
.L5257:
	move.w g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+16,%d0
	bftst %d0{#27:#5}
	jne .L5260
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	moveq #36,%d1
	add.l %d0,%d1
	move.l %d1,-734(%a5)
	moveq #48,%d2
	add.l %d0,%d2
	move.l %d2,-730(%a5)
	moveq #100,%d0
	clr.l %d1
	move.l %a2,-762(%a5)
.L5261:
	move.l %d1,%d4
	addq.l #4,%d4
	move.l -734(%a5,%d1.l),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d5
	sub.l 8(%a0),%d5
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5262:
	move.l %d5,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d1
	bfextu %d1{#0:#16},%d3
	move.l %d0,%a0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5263
	move.w #127,%a0
.L5263:
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586(%a0.w*2),%a0
	move.w %d3,(%a0)
	move.l %d0,%a0
	addq.l #1,%a0
	moveq #127,%d7
	cmp.l %a0,%d7
	jcc .L5264
	move.w #127,%a0
.L5264:
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586(%a0.w*2),%a0
	move.w %d1,(%a0)
	addq.l #2,%d0
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5324
	moveq #2,%d2
	jra .L5262
.L5321:
	move.l (%a2),%d0
	moveq #100,%d6
	add.l %d0,%d6
	move.l %d6,818(%a1)
	tst.b %d1
	jne .L5325
.L5193:
	move.l 8(%a5),%a1
	move.b 632(%a1),%d0
	cmp.b #16,%d0
	jhi .L5177
	tst.b %d0
	jne .L5194
	move.w %a0,%d0
	or.b 185(%a1),%d0
	btst #0,%d0
	jeq .L5199
	cmp.l %a4,%d2
	jhi .L5199
	move.l 8(%a5),%a4
	move.l 538(%a4),%a3
	move.b 264(%a3),%d2
	move.b #1,265(%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a4
	jsr (%a4)
	cmp.b #1,%d2
	jhi .L5326
	move.l 8(%a5),-762(%a5)
.L5213:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5213
.L5334:
	move.l -762(%a5),8(%a5)
	jsr (%a4)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	jra .L5200
.L5236:
	move.l %a3,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5238
	lea (896,%a3),%a2
	lea (1776,%a3),%a6
	move.l 8(%a5),-762(%a5)
.L5239:
	tst.l (%a2)
	jeq .L5240
	cmp.b #1,12(%a2)
	jeq .L5272
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5272
.L5240:
	lea (110,%a2),%a2
	cmp.l %a6,%a2
	jne .L5239
	move.l -762(%a5),8(%a5)
	move.b 2245(%a3),%d1
	cmp.b #7,%d1
	jhi .L5238
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	cmp.w #2,16(%a3,%d0.l)
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #2,%d0
	move.w %d0,%a0
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jeq .L5327
.L5273:
	moveq #8,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-768(%a5)
	move.b -768(%a5),%d0
	lsl.b #4,%d0
	or.b %d2,%d0
	or.b %d6,%d0
	and.w #255,%d0
	move.w %a0,%d2
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d6
	move.w %d6,%a0
	move.b 632(%a2),%d2
	tst.b %d6
	jeq .L5328
.L5242:
	or.w #32,%d0
	move.b %d6,%d7
	and.w #255,%d7
	move.w %d7,-762(%a5)
	cmp.b #16,%d2
	jls .L5244
.L5177:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5187:
	move.l 8(%a5),%a4
	cmp.w #-1,528(%a4)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d0
	move.w %d0,%a0
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jne .L5329
.L5269:
	moveq #1,%d0
	move.b %d0,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d3
	move.b 517(%a4),-754(%a5)
	move.l (%a2),%a4
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jne .L5192
	jra .L5321
.L5183:
	clr.l %d0
	move.b %d2,%d0
	jra .L5190
.L5324:
	moveq #4,%d1
	subq.l #8,%d4
	jne .L5261
	move.l -762(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+216
	move.w %d1,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+218
.L5260:
	movem.l -808(%a5),#23804
	unlk %a5
	rts
.L5194:
	cmp.l %a4,%d2
	jhi .L5204
	move.l 8(%a5),%a2
	move.l 574(%a2),%a4
	lea (-368,%a5),%a3
	move.l %a3,%a2
	lea (60,%a3),%a1
	move.l %a3,%a0
	move.l 8(%a5),-762(%a5)
.L5205:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5205
	move.l -762(%a5),8(%a5)
	move.l 2248(%a4),%d2
	move.l %d2,-(%sp)
	move.l %a4,-(%sp)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833,%a6
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d6
	sub.l %d2,%d6
	move.l %d6,-752(%a5)
	cmp.l %d2,%d0
	jls .L5235
	move.l -752(%a5),%a1
	moveq #6,%d1
	cmp.l %a1,%d1
	jcc .L5228
	move.w #6,%a1
.L5228:
	moveq #39,%d6
	cmp.l %d2,%d6
	jcs .L5270
	moveq #40,%d1
	sub.l %d2,%d1
	move.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 2000(%a4,%d0.l),%a0
	move.l %d2,%d6
	add.l %a1,%d6
	move.l %d1,%a1
	add.l %d2,%a1
	move.l 8(%a5),-766(%a5)
	move.l %d4,-762(%a5)
	move.l %d5,-758(%a5)
.L5230:
	moveq #39,%d7
	cmp.l %d2,%d7
	jcs .L5231
	move.w (%a0),%d4
	move.w 2(%a0),%d7
	clr.l %d0
	move.w %d4,%d0
	clr.l %d1
	move.w %d7,%d1
	cmp.w %d4,%d7
	jcs .L5232
	cmp.w #2000,%d7
	jhi .L5232
	sub.l %d0,%d1
	add.l %a4,%d0
	cmp.l %a1,%d2
	jeq .L5330
	cmp.b #-1,4(%a0)
	sne %d7
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	neg.b %d7
	move.b %d7,8(%a2)
	addq.l #1,%d2
	addq.l #6,%a0
	lea (10,%a2),%a2
	cmp.l %d6,%d2
	jne .L5230
	move.l -766(%a5),8(%a5)
.L5235:
	lea (-308,%a5),%a2
	pea 60.w
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l 8(%a5),%a0
	move.l 538(%a0),%d6
	lea (12,%sp),%sp
	moveq #6,%d0
	cmp.l -752(%a5),%d0
	jcs .L5331
	move.l 2248(%a4),%d2
	move.l %d2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l 2244(%a4),%d0
	scs %d1
	ext.w %d1
	neg.w %d1
	tst.l %d2
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #8,%d0
	move.l %a2,-526(%a5)
	move.l -752(%a5),-522(%a5)
	or.w %d0,%d1
	move.w %d1,-528(%a5)
	move.b #2,-530(%a5)
	clr.l %d0
	move.b -754(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -530(%a5)
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5200
.L5276:
	sub.l %a2,%a2
	jra .L5246
.L5275:
	sub.l %a6,%a6
	jra .L5245
.L5323:
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833,%a6
	move.l 8(%a5),-762(%a5)
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5277
.L5332:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5189
	ext.l %d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.b 2004(%a3,%d0.l),%d0
	and.w #255,%d0
.L5254:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5315
.L5318:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5332
.L5277:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5318
	jra .L5315
.L5204:
	move.l 8(%a5),%a4
	move.l 538(%a4),%d1
	move.l 814(%a4),%d0
	moveq #80,%d2
	cmp.l %d0,%d2
	jcs .L5206
	move.l %a6,-726(%a5)
	move.l %d0,-722(%a5)
	clr.b -718(%a5)
	lea (-726,%a5),%a0
	move.l %a0,-472(%a5)
	moveq #1,%d0
	move.l %d0,-468(%a5)
	clr.w -474(%a5)
	move.b #2,-476(%a5)
	clr.l %d0
	move.b -754(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -476(%a5)
	move.l %d1,-(%sp)
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5200
.L5274:
	clr.w -762(%a5)
	jra .L5244
.L5320:
	move.w 522(%a4),%d0
	cmp.w 598(%a4),%d0
	jne .L5174
	cmp.l 524(%a4),%a3
	jcs .L5175
	jra .L5174
.L5186:
	move.l 8(%a5),%a4
	move.l 574(%a4),%a3
	move.l 2248(%a3),%d0
	clr.l %d3
	move.b 517(%a4),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5267
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5189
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
	jra .L5190
.L5199:
	move.l 8(%a5),%a1
	move.b 148(%a1),%d0
	cmp.b #3,%d0
	jhi .L5177
	tst.b %d0
	jne .L5208
	move.l 8(%a5),%a0
	clr.l %d0
	move.w 528(%a0),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	lea (-84,%a5),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5209:
	cmp.l %a4,%d2
	jhi .L5214
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5206
	tst.l %d0
	jne .L5217
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5217
	lea (646,%a2),%a6
.L5214:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a2
	move.l 558(%a2),%a4
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a2),%d0
	jcc .L5218
	lea (-696,%a5),%a2
	clr.l %d2
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a3
	move.l 8(%a5),-762(%a5)
.L5219:
	clr.l %d0
	move.b 1(%a4),%d0
	cmp.l %d2,%d0
	jhi .L5220
	moveq #1,%d0
	clr.l %d1
.L5221:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d2
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d2,%d0
	jne .L5219
	move.l -762(%a5),8(%a5)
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
	jhi .L5177
	move.l %d1,%d0
	jne .L5222
	moveq #1,%d0
.L5222:
	subq.l #1,%d0
	move.l 8(%a5),%a4
	move.l 642(%a4),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5223
	move.l %a0,%d0
.L5223:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5333
	move.l 8(%a5),%a4
	move.l 538(%a4),%a1
	move.l -88(%a5),%a0
	moveq #80,%d2
	cmp.l %a0,%d2
	jcs .L5206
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
	move.w 500(%a4),-584(%a5)
	lea 188(%a4,%d0.l),%a4
	move.l %a4,-538(%a5)
	move.l %d1,%d2
	sub.l %d0,%d2
	move.l %d2,-534(%a5)
	tst.l %d0
	sne %d2
	neg.b %d2
	move.b %d2,-582(%a5)
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %d1,%a0
	scs %d1
	neg.b %d1
	move.b %d1,-581(%a5)
	move.l 8(%a5),%a2
	move.w 502(%a2),-580(%a5)
	clr.l %d0
	move.b -754(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -584(%a5)
	move.l %a1,-(%sp)
	jsr f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5200
.L5220:
	move.l %d2,-(%sp)
	move.l -762(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -748(%a5)
	jsr (%a3)
	clr.l %d0
	move.w -748(%a5),%d0
	move.l %d0,-(%sp)
	move.l -762(%a5),%a1
	move.l 570(%a1),-(%sp)
	move.l 566(%a1),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	jra .L5221
.L5270:
	clr.l %d1
	move.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 2000(%a4,%d0.l),%a0
	move.l %d2,%d6
	add.l %a1,%d6
	move.l %d1,%a1
	add.l %d2,%a1
	move.l 8(%a5),-766(%a5)
	move.l %d4,-762(%a5)
	move.l %d5,-758(%a5)
	jra .L5230
.L5208:
	lea (-84,%a5),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5209
.L5267:
	clr.l %d0
	jra .L5190
.L5217:
	move.l %a3,%a6
	jra .L5214
.L5326:
	jsr (%a4)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l 28(%a3),%d6
	move.l 24(%a3),%a6
	move.l %a6,%d0
	muls.l %d6,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %a6
	jeq .L5212
	move.l 12(%a3),%d2
	clr.l %d3
	move.l 8(%a5),-762(%a5)
.L5211:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d6,%d2
	cmp.l %a6,%d3
	jne .L5211
	move.l -762(%a5),8(%a5)
.L5212:
	clr.b 264(%a3)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a3)
	jsr memset
	lea (12,%sp),%sp
	move.l 8(%a5),-762(%a5)
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5213
	jra .L5334
.L5272:
	move.l -762(%a5),8(%a5)
	move.w #4,%a0
	jra .L5237
.L5232:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_42_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5231:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5322:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5189:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5331:
	pea g_anon_bbd24ce825e1172a21854946f111ae95_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5333:
	pea g_anon_bbd24ce825e1172a21854946f111ae95_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5218:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5330:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_43_llvm_4900514268051886833
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5206:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-484
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5336:
	lea (608,%a2),%a6
	move.l %a6,-476(%a5)
	move.w #20000,%d4
	clr.b %d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,%a3
	sub.l %a4,%a4
	move.l %d6,-212(%a5)
	move.l %a2,%d7
.L5338:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
.L5339:
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jls .L5340
	tst.w %d6
	jne .L5345
.L5341:
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5340
.L5350:
	move.l %a6,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %a6,%d2
	jeq .L5658
	move.l 110(%a2),%d0
	cmp.l %a4,%d0
	jls .L5905
	lea (110,%a2),%a2
	move.l %a6,-212(%a5)
	move.l %d1,%a6
.L5345:
	moveq #7,%d1
	cmp.l -212(%a5),%d1
	jcs .L5342
	move.w -210(%a5),%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	add.l %d1,%d1
	move.l %d7,%a0
.L5347:
	cmp.l 896(%a0,%d1.l),%d0
	jcc .L5906
	move.l %a0,%d7
	moveq #1,%d6
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5350
.L5340:
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5339
.L5908:
	move.l -212(%a5),%a6
	tst.w %d6
	jne .L5348
	sub.l %a4,%a4
	tst.b %d3
	jne .L5907
.L5869:
	move.l %d7,%a2
.L5353:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5905:
	move.l %a6,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %a6,%d6
	jeq .L5661
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %a6,-212(%a5)
	move.l %d1,%a6
	cmp.l %a4,%d0
	jhi .L5345
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5339
	jra .L5908
.L5906:
	addq.l #1,%a6
	moveq #8,%d5
	cmp.l %a6,%d5
	jeq .L5660
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jhi .L5347
	move.l %a0,%d7
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5339
	jra .L5908
.L5907:
	clr.b %d3
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5339
.L5658:
	move.w #7,%a6
	moveq #1,%d6
.L5351:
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
	jne .L5909
	btst #0,%d0
	jne .L5869
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5910
.L5650:
	move.l -444(%a5),%a6
	clr.l 96(%a6)
.L5363:
	tst.w %d4
	jeq .L5869
	moveq #1,%d3
.L5337:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5339
.L5661:
	move.l %a6,-212(%a5)
	moveq #1,%d6
.L5348:
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5351
.L5911:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5660:
	move.l %a0,%d7
	move.l -212(%a5),%a6
	moveq #1,%d6
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5351
	jra .L5911
.L5910:
	move.l %d7,%a0
	st 2247(%a0)
	move.l -444(%a5),%a6
	clr.l 96(%a6)
	jra .L5363
.L5909:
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
.L5355:
	move.b 105(%a4),%d6
	move.b %d5,%d3
	tst.b %d6
	jne .L5866
	tst.b %d5
	jne .L5353
	tst.w %d7
	jeq .L5912
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d4
	subq.l #1,%d4
	move.l %d4,-460(%a5)
	cmp.b #24,%d2
	jhi .L5913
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
	move.w .L5371(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5371:
	.word .L5376-.L5371
	.word .L5375-.L5371
	.word .L5374-.L5371
	.word .L5373-.L5371
	.word .L5372-.L5371
	.word .L5370-.L5371
.L5372:
	moveq #0,%d0
	not.b %d0
	and.l %d4,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -54(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	bfextu %d4{#16:#8},%d5
	move.b %d5,-469(%a5)
	move.b -30(%a5),%d6
	move.w -50(%a5),%d1
	move.w -48(%a5),%d0
	move.w %d1,%d4
	add.w #-2048,%d4
	lea (16,%sp),%sp
	cmp.w #-4097,%d4
	jhi .L5914
	not.w %d1
	moveq #15,%d4
	asr.w %d4,%d1
	add.w #-32768,%d1
	move.w %d1,-454(%a5)
.L5400:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5401
	not.w %d0
	moveq #15,%d5
	asr.w %d5,%d0
	add.w #-32768,%d0
	move.w %d0,-468(%a5)
.L5402:
	move.b -29(%a5),%d4
.L5399:
	cmp.b #7,-469(%a5)
	jhi .L5388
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
	jeq .L5915
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5417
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
.L5392:
.L5389:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
.L5866:
	move.l -216(%a5),%a4
	move.w %d7,%d4
	move.l %a2,%d7
.L5356:
	tst.b %d3
	jne .L5869
	move.l -444(%a5),%a6
	tst.b 107(%a6)
	jne .L5363
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jne .L5650
	jra .L5910
.L5373:
	and.l #65535,%d4
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d4,%a1
	addq.l #1,%a1
	cmp.l %d0,%d4
	jcc .L5384
	move.b (%a0,%d4.l),-469(%a5)
	move.l %d4,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5384
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d4
	move.l %d4,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5384
	move.b (%a0,%d1.l),%d4
	pea -136(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d5
	move.w %d5,-454(%a5)
	move.w %d0,-468(%a5)
	addq.l #4,%sp
	jra .L5399
.L5374:
	move.w 10(%a2),%d4
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-468(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5916
	move.w 12(%a2),-456(%a5)
	cmp.w #-1,-456(%a5)
	jeq .L5396
	move.w -456(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5396
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5682
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-228(%a5)
	clr.l -224(%a5)
	move.l -228(%a5),%d4
	or.l -224(%a5),%d4
	jeq .L5881
.L5614:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5878
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5878
.L5651:
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5928:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5375:
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	and.l #255,%d4
	move.l %d4,%a6
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	move.b -449(%a5),%d4
	btst #2,%d4
	jeq .L5917
	tst.b %d0
	jne .L5918
.L5393:
	move.b %d2,%d4
	subq.b #1,%d4
	move.b 107(%a4),%d2
	cmp.b %d4,%d2
	jls .L5877
	move.b %d4,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-308(%a5)
	clr.l -304(%a5)
	move.l -308(%a5),%d1
	or.l -304(%a5),%d1
	jeq .L5685
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5685
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcc .L5651
.L5685:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d4,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5370:
	move.b %d4,-469(%a5)
	move.w %d4,%d1
	and.w #255,%d1
	cmp.b #7,%d4
	jhi .L5388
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
	jeq .L5919
	cmp.b 2246(%a2),%d6
	jne .L5665
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5920
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-364(%a5)
	clr.l -360(%a5)
	move.l -364(%a5),%d1
	or.l -360(%a5),%d1
	jne .L5668
	move.b %d4,2245(%a2)
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
.L5878:
	move.b 107(%a4),%d2
.L5877:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5376:
	tst.w %d4
	jne .L5921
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
	jeq .L5389
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %a0,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5389
	move.l %a1,%d1
	bfextu %d1{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5389
	clr.w 2252(%a2)
.L5891:
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5918:
	bfextu %d0{#16:#8},%d4
	move.b %d4,-465(%a5)
	cmp.b #2,108(%a4)
	seq %d1
	neg.b %d1
	move.b %d0,-472(%a5)
	cmp.b #16,%d0
	jls .L5394
	move.b #16,-472(%a5)
.L5394:
	clr.l %d4
	and.l #255,%d1
	move.l %d1,-456(%a5)
.L5395:
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	pea -156(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	btst #0,-150(%a5)
	jeq .L5568
	move.b -465(%a5),%d0
	add.b %d6,%d0
	bfextu %d0{#24:#5},%d1
	move.l %d1,%a0
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.b 2160(%a2,%a0.l),%d1
	jeq .L5568
.L5575:
	addq.b #1,%d6
	cmp.b -472(%a5),%d6
	jeq .L5576
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	jra .L5395
.L5568:
	move.w -154(%a5),%d0
	jne .L5922
.L5574:
	moveq #15,%d3
	cmp.l %d4,%d3
	jcs .L5578
	move.b %d6,2196(%a2,%d4.l)
	addq.l #1,%d4
	jra .L5575
.L5922:
	move.l %d3,-124(%a5)
	move.l %d5,-120(%a5)
	and.l #65535,%d0
	move.l %d0,-116(%a5)
	pea -124(%a5)
	move.l -456(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	lea (12,%sp),%sp
	tst.l %d0
	jne .L5574
	jra .L5575
.L5916:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d2,%d0
	jcc .L5682
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d6
	and.l #65536,%d6
	move.l %d6,-260(%a5)
	clr.l -256(%a5)
	move.l -260(%a5),%d1
	or.l -256(%a5),%d1
	jne .L5614
.L5881:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
.L5930:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5915:
	cmp.b 2246(%a2),%d6
	jne .L5664
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5871
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-372(%a5)
	clr.l -368(%a5)
	move.l -372(%a5),%d3
	or.l -368(%a5),%d3
	jeq .L5871
	clr.b %d3
	move.b %d6,-435(%a5)
	move.b %d4,-429(%a5)
	move.b %d6,-430(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d0
.L5423:
	move.l %a0,%d1
	move.l %a1,%d2
	move.w %a0,%d2
	swap %d2
	cmp.l 96(%a4),%d2
	jne .L5428
	move.l %a1,%d2
	bfextu %d2{#16:#8},%d1
	cmp.l -460(%a5),%d1
	jcs .L5428
	clr.w 2252(%a2)
.L5428:
	tst.b %d0
	jne .L5426
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
.L5430:
	tst.b %d3
	jeq .L5878
.L5431:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
.L5432:
	cmp.l %d3,%d2
	jeq .L5433
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5433
	move.l -472(%a5),%a6
	cmp.b #2,12(%a6)
	jeq .L5923
.L5433:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5432
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5924
.L5436:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	move.l 2192(%a2),%d1
	moveq #31,%d2
	and.l %d6,%d2
	moveq #1,%d0
	lsl.l %d2,%d0
	move.l %d1,%d2
	and.l %d0,%d2
	addq.l #8,%sp
	jne .L5671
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a2),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a2)
	lea (24,%sp),%sp
	lea (896,%a2),%a0
	move.l -220(%a5),%a1
.L5438:
	tst.l (%a0)
	jeq .L5925
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5438
	tst.b 2342(%a2)
	jne .L5439
	move.b #2,2342(%a2)
.L5439:
	clr.l %d0
.L5441:
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #7,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5933:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5923:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5433
.L5924:
	move.l -464(%a5),%a6
	move.b #3,908(%a6)
	jra .L5436
.L5664:
	move.b %d6,-430(%a5)
	moveq #1,%d3
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5412
.L5413:
	move.b -449(%a5),%d5
	btst #2,%d5
	jne .L5415
	move.l -464(%a5),%a0
	or.b #4,802(%a0,%a6.l)
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5415
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -84(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -78(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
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
	jne .L5355
	jra .L5866
.L5412:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5413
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
	jne .L5355
	jra .L5866
.L5415:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5418
	tst.b %d3
	jne .L5926
.L5872:
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
.L5927:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
	jra .L5432
.L5926:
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
	jra .L5927
.L5401:
	lsl.w #4,%d0
	move.w %d0,-468(%a5)
	move.b -29(%a5),%d4
	jra .L5399
.L5914:
	lsl.w #4,%d1
	move.w %d1,-454(%a5)
	jra .L5400
.L5417:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d1
	and.l #65536,%d1
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d2
	or.l -384(%a5),%d2
	jne .L5666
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
	jra .L5877
.L5921:
	move.l 2324(%a2),%a6
	move.l 2328(%a2),-468(%a5)
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-480(%a5)
	move.l %a6,-148(%a5)
	move.l -468(%a5),-144(%a5)
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.l -480(%a5),%d6
	move.b (%a6,%d6.l),-452(%a5)
	cmp.b #31,-452(%a5)
	jls .L5443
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
	jeq .L5877
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5877
	bfextu %d5{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5877
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5928
.L5871:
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
	jra .L5877
.L5671:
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a2),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a2)
	lea (24,%sp),%sp
	lea (896,%a2),%a0
	move.l -220(%a5),%a1
	jra .L5438
.L5396:
	move.b 14(%a2),%d6
	move.w %d4,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5580
	move.b 2245(%a2),-452(%a5)
	cmp.b #7,-452(%a5)
	jhi .L5581
	move.w %d4,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5582
	clr.w -424(%a5)
	clr.w -440(%a5)
.L5583:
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
	jeq .L5585
	move.w 60(%a6),%d0
	move.b 15(%a2),%d1
	move.w %d1,%a0
	cmp.w 2(%a2),%d0
	jne .L5586
	move.w 62(%a6),%d1
	cmp.w 4(%a2),%d1
	jeq .L5929
.L5586:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5591
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5389
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-244(%a5)
	clr.l -240(%a5)
	move.l -244(%a5),%d4
	or.l -240(%a5),%d4
	jne .L5614
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
	jra .L5930
.L5929:
	move.w -424(%a5),%d3
	cmp.w 6(%a2),%d3
	jne .L5589
	move.w -440(%a5),%d5
	cmp.w 8(%a2),%d5
	jne .L5589
.L5587:
	move.w #512,%d5
	cmp.w %a1,%d5
	jeq .L5931
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5613
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-268(%a5)
	clr.l -264(%a5)
	move.l -268(%a5),%d5
	or.l -264(%a5),%d5
	jne .L5608
.L5613:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5616
	bfextu %d0{#16:#8},%d5
	cmp.w #255,%d4
	jhi .L5629
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5629
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d4,%d0
	jhi .L5629
	move.b %d4,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5629
	cmp.w #63,%d4
	jhi .L5624
	move.l -476(%a5),%a6
	move.l -468(%a5),%d0
	btst #0,(%a6,%d0.l)
	jeq .L5932
.L5629:
	cmp.b #-1,%d6
	jeq .L5863
.L5875:
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5628:
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5876:
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	bfextu %d0{#0:#16},%d1
.L5643:
	btst #0,%d1
	jne .L5684
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5878
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5384
	cmp.l %d0,%d2
	jls .L5384
	move.l -452(%a5),%a6
	move.b (%a6,%d0.l),%d0
	jeq .L5878
	move.l -452(%a5),%a6
	move.b (%a6,%d3.l),%d1
	clr.l %d4
	move.b %d1,%d4
	jmi .L5647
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
	jls .L5513
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5513
	move.l -452(%a5),%a6
	clr.w %d0
	move.b (%a6,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a6,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5631:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5879:
	move.l %d0,-(%sp)
.L5886:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
.L5951:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5917:
	move.b -449(%a5),%d2
	or.b #4,%d2
	move.l -404(%a5),%a6
	move.b %d2,2(%a6)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5886
.L5665:
	move.b -429(%a5),%d4
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5413
	jra .L5412
.L5919:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5422
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5682:
	clr.b %d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5666:
	move.b %d6,-435(%a5)
	jra .L5423
.L5920:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5443:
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
	move.w .L5448(%pc,%a1.l*2),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5448:
	.word .L5446-.L5448
	.word .L5475-.L5448
	.word .L5474-.L5448
	.word .L5474-.L5448
	.word .L5473-.L5448
	.word .L5472-.L5448
	.word .L5471-.L5448
	.word .L5470-.L5448
	.word .L5469-.L5448
	.word .L5468-.L5448
	.word .L5467-.L5448
	.word .L5466-.L5448
	.word .L5466-.L5448
	.word .L5465-.L5448
	.word .L5464-.L5448
	.word .L5463-.L5448
	.word .L5462-.L5448
	.word .L5461-.L5448
	.word .L5461-.L5448
	.word .L5460-.L5448
	.word .L5459-.L5448
	.word .L5458-.L5448
	.word .L5457-.L5448
	.word .L5456-.L5448
	.word .L5455-.L5448
	.word .L5454-.L5448
	.word .L5453-.L5448
	.word .L5452-.L5448
	.word .L5451-.L5448
	.word .L5450-.L5448
	.word .L5449-.L5448
	.word .L5447-.L5448
.L5418:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-356(%a5)
	clr.l -352(%a5)
	move.l -356(%a5),%d5
	or.l -352(%a5),%d5
	jne .L5669
	tst.b %d3
	jeq .L5872
	move.b -430(%a5),-435(%a5)
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
.L5426:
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
	jne .L5431
	jra .L5878
.L5925:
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
	jra .L5933
.L5912:
	move.l -448(%a5),%d4
	tst.b 2342(%a2)
	jne .L5365
	move.b #1,2342(%a2)
.L5365:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5353
	tst.b 107(%a4)
	jne .L5353
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5649
	clr.l 96(%a4)
.L5934:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5649:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5934
.L5422:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-380(%a5)
	clr.l -376(%a5)
	move.l -380(%a5),%d1
	or.l -376(%a5),%d1
	jeq .L5424
	move.b -418(%a5),%d4
	move.w -426(%a5),-468(%a5)
	move.w -428(%a5),-454(%a5)
	clr.b %d0
	jra .L5423
.L5576:
	tst.l %d4
	jeq .L5393
	move.b %d4,2249(%a2)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #6,904(%a6)
	move.b 107(%a4),%d2
	jra .L5877
.L5585:
	move.l -468(%a5),-(%sp)
	move.l -404(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5592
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	btst #0,-167(%a5)
	jeq .L5935
	move.l -166(%a5),%a0
	move.l -480(%a5),%a6
	move.w (%a6),%d0
	cmp.w #2,%d0
	jeq .L5680
	btst #0,13(%a6)
	jne .L5936
	move.l -480(%a5),%a6
	btst #0,7(%a6)
	jeq .L5612
	move.w 8(%a6),%d0
	move.w 10(%a6),%d1
.L5611:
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
.L5609:
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
.L5884:
	move.b -452(%a5),904(%a6)
.L5889:
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5964:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5580:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5615
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-236(%a5)
	clr.l -232(%a5)
	move.l -236(%a5),%d0
	or.l -232(%a5),%d0
	jeq .L5615
.L5608:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5613
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5613
	clr.w 2252(%a2)
	jra .L5613
.L5615:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a1
	jsr (%a1)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jeq .L5656
.L5616:
	cmp.b #-1,%d6
	jeq .L5937
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	clr.l %d3
	move.b %d6,%d3
	move.l %d3,-460(%a5)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5638:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5644
.L5684:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5879
.L5644:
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
	jra .L5876
.L5931:
	cmp.b -452(%a5),%d4
	jeq .L5599
	move.w %d4,%d5
	and.w #255,%d5
	cmp.b #7,%d4
	jhi .L5600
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
	jne .L5601
	cmp.w %a0,%d1
	jne .L5601
	move.l -480(%a5),%a6
	move.b 71(%a6),-469(%a5)
.L5606:
	move.l -480(%a5),%a6
	move.b -469(%a5),71(%a6)
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5607
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-300(%a5)
	clr.l -296(%a5)
	move.l -300(%a5),%d1
	or.l -296(%a5),%d1
	jne .L5608
.L5607:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5616
.L5656:
	bfextu %d0{#16:#8},%d5
	cmp.b #-1,%d6
	jne .L5875
.L5863:
	cmp.b #-1,%d5
	jeq .L5938
	move.b %d5,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	jra .L5628
.L5669:
	move.b -430(%a5),-435(%a5)
	move.b %d3,%d0
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d3
	jra .L5423
.L5668:
	move.b -429(%a5),%d4
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	clr.b %d0
	jra .L5423
.L5937:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5939
	move.l -452(%a5),%a6
	move.b 1(%a6),%d6
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	tst.b %d6
	jne .L5864
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	clr.b %d6
	clr.l -460(%a5)
.L5941:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5684
	jra .L5644
.L5589:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5587
.L5591:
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
	jeq .L5940
	move.l -464(%a5),%a6
	move.l -472(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	jra .L5889
.L5582:
	move.w %d4,%d1
	and.w #255,%d1
	move.w %d4,%d0
	and.w #248,%d0
	jne .L5584
	and.l #65535,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.w 76(%a2,%d0.l),-424(%a5)
	move.w 78(%a2,%d0.l),-440(%a5)
	jra .L5583
.L5424:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	jra .L5877
.L5592:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5613
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-276(%a5)
	clr.l -272(%a5)
	move.l -276(%a5),%d0
	or.l -272(%a5),%d0
	jeq .L5613
	jra .L5608
.L5940:
	cmp.b #2,%d1
	jeq .L5585
	cmp.w %a1,%d5
	jls .L5585
	move.l -464(%a5),%a6
	move.l -484(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5955:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5935:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5613
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-284(%a5)
	clr.l -280(%a5)
	move.l -284(%a5),%d1
	or.l -280(%a5),%d1
	jeq .L5613
	jra .L5608
.L5864:
	and.l #255,%d6
	clr.l %d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5635:
	move.l %d3,-460(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5636
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5639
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
	jne .L5639
.L5636:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5635
	clr.l %d3
.L5640:
.L5641:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5642
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5640
	clr.b %d6
	clr.l -460(%a5)
	jra .L5941
.L5639:
	move.b %d3,%d6
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea (-200,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5684
	jra .L5644
.L5642:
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
	jne .L5684
	jra .L5644
.L5932:
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5629
	cmp.b #1,%d6
	jeq .L5626
	cmp.b #-1,%d6
	jne .L5875
	cmp.b #-1,%d5
	jeq .L5632
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,-(%sp)
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jeq .L5632
	move.b %d5,%d6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5876
.L5449:
	lsl.l #2,%d1
	lea (%a4,%d1.l),%a1
	move.l -460(%a5),%d0
.L5501:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5551
	tst.b -1(%a1)
	jeq .L5552
.L5551:
	subq.l #4,%a1
	cmp.l %a4,%a1
	jeq .L5675
	subq.l #1,%d0
	jra .L5501
.L5552:
	move.l %d0,-460(%a5)
	cmp.b %d2,%d0
	jcc .L5891
	move.b %d0,%d2
.L5553:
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
	jeq .L5389
	move.l %a1,%d6
	bfextu %d6{#16:#8},%d4
	cmp.l %d4,%d1
	jhi .L5389
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jne .L5389
.L5958:
	clr.w 2252(%a2)
	jra .L5891
.L5675:
	move.b -469(%a5),%d2
	clr.l %d1
	jra .L5553
.L5450:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.b %d2
	jne .L5547
	clr.w 2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jeq .L5874
	tst.w 2238(%a2)
	jne .L5550
	move.w #16384,2238(%a2)
.L5550:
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
.L5548:
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5942:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5547:
	move.w #16384,2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jne .L5550
	move.w #16384,%d0
.L5874:
	move.l #2238,%d1
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5942
.L5453:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	tst.w 2252(%a2)
	jne .L5878
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
.L5883:
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
.L5943:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5454:
	addq.w #1,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L5943
.L5451:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,%a6
	jsr (%a6)
	move.w %d0,%d2
	move.l %d3,-(%sp)
	jsr (%a6)
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #8,%sp
	cmp.w #-32768,%d2
	jeq .L5944
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5544
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-400(%a5)
.L5545:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5546
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-398(%a5)
	move.w -406(%a5),%d1
.L5498:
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
.L5945:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5452:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b 2251(%a2),%d1
	jeq .L5878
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	jra .L5883
.L5544:
	lsl.w #4,%d2
	move.w %d2,-400(%a5)
	jra .L5545
.L5944:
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
	jra .L5945
.L5457:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d3
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
.L5536:
	cmp.l -448(%a5),%d2
	jeq .L5537
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5537
	move.l -472(%a5),%a6
	cmp.b 10(%a6),%d3
	jeq .L5946
.L5537:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5536
	cmp.b 106(%a4),%d3
	jne .L5878
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L5943
.L5626:
	move.l #65535,-(%sp)
	pea 1.w
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5628
.L5632:
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d4,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5879
.L5546:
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
	jra .L5945
.L5455:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5947
.L5540:
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	clr.l %d0
	move.b %d2,%d0
	swap %d0
	clr.w %d0
	moveq #1,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (28,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5456:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5886
.L5947:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5540
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5949:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5459:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5948
.L5490:
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	swap %d2
	clr.w %d2
	or.w #512,%d2
	move.l %d2,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (20,%sp),%sp
.L5966:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5460:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.w %d0
	jne .L5489
	moveq #1,%d0
.L5489:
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
	jne .L5355
	jra .L5866
.L5458:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l %a2,%d1
	add.l #1776,%d1
	lea (896,%a2),%a0
.L5534:
	tst.l (%a0)
	jeq .L5535
	cmp.b 10(%a0),%d2
	jeq .L5878
.L5535:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5534
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	pea 3.w
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (16,%sp),%sp
.L5957:
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5948:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5490
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5949
.L5946:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5537
.L5461:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5532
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
	jne .L5355
	jra .L5866
.L5462:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5384
	cmp.l -468(%a5),%d0
	jcc .L5384
	move.b (%a6,%d6.l),%d1
	move.b (%a6,%d0.l),%d2
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5531
	move.b %d2,1680(%a2,%d0.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5447:
	clr.b 107(%a4)
	move.l %a2,%d0
	add.l #1776,%d0
	lea (896,%a2),%a0
.L5502:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5502
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5554:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -476(%a5),%a0
	jne .L5554
	move.w 2238(%a2),2240(%a2)
	move.b #1,2244(%a2)
	clr.w 2252(%a2)
	pea 1792.w
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	jra .L5883
.L5469:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	clr.l %d0
	move.b -440(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	lea (12,%sp),%sp
	cmp.b #63,%d2
	jhi .L5526
	and.l #255,%d2
	move.l %d0,1776(%a2,%d2.l*4)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5465:
	addq.w #8,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5886
.L5466:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	clr.l %d3
	move.b %d2,%d3
	move.l -480(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-456(%a5)
	cmp.l -468(%a5),%a0
	jcc .L5384
	move.b (%a6,%a0.l),%d4
	clr.l %d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -454(%a5),%d0
	move.l -404(%a5),%a0
	move.w %d0,(%a0)
	tst.b %d2
	jlt .L5527
	lea 2032(%a2,%d3.l),%a1
	move.l %a1,-460(%a5)
	move.b (%a1),%d5
	cmp.b #11,-452(%a5)
	jeq .L5950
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
	jls .L5562
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5563
	moveq #1,%d0
.L5563:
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
	jeq .L5565
	cmp.b -452(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-469(%a5)
.L5565:
	move.l %d2,2216(%a2)
	move.l %d3,2220(%a2)
	add.b -469(%a5),%d0
.L5561:
	move.b %d0,%d1
	addq.b #1,%d1
	move.l -460(%a5),%a0
	move.b %d1,(%a0)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -456(%a5),%d0
	cmp.l -468(%a5),%d0
	jcc .L5513
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5513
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5951
.L5467:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %d3,-(%sp)
	clr.l %d0
	move.b -440(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	lea (16,%sp),%sp
	tst.l %d0
	jne .L5952
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5468:
	move.l %d6,-140(%a5)
	move.l %a5,%d2
	add.l #-148,%d2
	move.l %d2,-(%sp)
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,%a6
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	lea (20,%sp),%sp
	tst.l %d0
	jne .L5483
	move.w %d4,%d3
.L5483:
	swap %d3
	clr.w %d3
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5951
.L5952:
	swap %d2
	clr.w %d2
	move.l %d2,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5951
.L5562:
	tst.b %d4
	jne .L5566
	moveq #1,%d4
.L5566:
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
	jra .L5561
.L5950:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5561
	move.b %d5,%d0
	jra .L5561
.L5463:
	cmp.l -468(%a5),%d6
	jcc .L5384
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L5951
.L5464:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d1
	jhi .L5530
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
	jne .L5355
	jra .L5866
.L5473:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5384
	cmp.l -468(%a5),%d0
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	move.b (%a6,%d0.l),%d1
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d2
	jhi .L5510
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5953
	move.b %d1,44(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5471:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jne .L5878
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5878
	clr.l %d1
	move.b %d0,%d1
	move.b %d2,1744(%a2,%d1.l)
	addq.b #1,%d0
	move.b %d0,2248(%a2)
	move.l #1280,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	jra .L5883
.L5472:
	move.l -480(%a5),%d1
	addq.l #2,%d1
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d6
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%d1
	jcc .L5384
	move.b (%a6,%d1.l),%d5
	cmp.l -468(%a5),%d0
	jcc .L5384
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
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	clr.l %d0
	move.w -60(%a5),%d0
	clr.l %d1
	move.b %d5,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	lea (16,%sp),%sp
	cmp.l -468(%a5),%d0
	jcc .L5513
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5513
	move.b (%a6,%d0.l),%d1
	move.b (%a6,%a0.l),%d0
	cmp.b #7,%d6
	jhi .L5515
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
	jeq .L5954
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
	jeq .L5878
	move.l -464(%a5),%a6
	move.l %d3,900(%a6)
	move.b %d6,904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5955
.L5475:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	clr.l %d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-424(%a5)
	jeq .L5505
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5956
.L5505:
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (16,%sp),%sp
	jra .L5957
.L5446:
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
	jeq .L5389
	bfextu %d1{#16:#8},%d4
	cmp.l -460(%a5),%d4
	jcs .L5389
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jeq .L5958
	jra .L5389
.L5938:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5876
.L5936:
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
	jra .L5609
.L5680:
	clr.w %d0
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
	jra .L5884
.L5612:
	btst #0,%d0
	jeq .L5680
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
	jra .L5609
.L5601:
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
	jlt .L5959
.L5603:
	tst.l %d1
	jlt .L5960
	move.l %d1,%a0
.L5604:
	cmp.l %d0,%a0
	jls .L5605
	bfextu %d1{#0:#1},%d1
	move.b %d1,-469(%a5)
	jra .L5606
.L5959:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5603
.L5960:
	sub.l %d5,%a0
	jra .L5604
.L5605:
	tst.l %a6
	jlt .L5606
	move.b #3,-469(%a5)
	jra .L5606
.L5599:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5607
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-252(%a5)
	clr.l -248(%a5)
	move.l -252(%a5),%d0
	or.l -248(%a5),%d0
	jne .L5608
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5616
	jra .L5656
.L5470:
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5961
	tst.b %d0
	jeq .L5878
	and.l #255,%d0
	lea 1744(%a2,%d0.l),%a0
	move.l %a0,-472(%a5)
	lea (1744,%a2),%a0
	clr.l %d1
.L5522:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5962
	addq.l #1,%a0
	cmp.l -472(%a5),%a0
	jne .L5522
	move.b 107(%a4),%d2
	jra .L5877
.L5956:
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5505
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
	jne .L5355
	jra .L5866
.L5474:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5384
	move.b (%a6,%d6.l),%d2
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%a0
	jcc .L5384
	move.b (%a6,%a0.l),%d3
	cmp.b #2,-452(%a5)
	jeq .L5963
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.w -180(%a5),-420(%a5)
	move.w -178(%a5),-416(%a5)
	move.b -176(%a5),-417(%a5)
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b -175(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #2,%d1
	jeq .L5509
.L5508:
	cmp.b #7,%d2
	jhi .L5555
	clr.l %d4
	move.b %d2,%d4
	move.l %d4,%d0
	lsl.l #3,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	cmp.b #-1,86(%a2,%d0.l)
	jeq .L5509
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	move.w -174(%a5),%d0
	and.w #1,%d0
	and.l %d0,%d3
	lea (28,%sp),%sp
	btst #0,%d3
	jeq .L5878
	move.l -464(%a5),%a6
	move.l -172(%a5),900(%a6)
	move.b %d2,904(%a6)
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5964
.L5954:
	move.l %d3,46(%a0)
	move.l -456(%a5),50(%a0)
	clr.w 54(%a0)
	move.w %d1,56(%a0)
	move.w #2,58(%a0)
	move.b 107(%a4),%d2
	jra .L5877
.L5953:
	move.b %d1,71(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5962:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5965
	move.l %a0,-(%sp)
	pea 1744(%a2,%d1.l)
	pea 1744(%a2,%a1.l)
	jsr memmove
	subq.b #1,2248(%a2)
	move.l #1536,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (20,%sp),%sp
	jra .L5966
.L5509:
	tst.b 2342(%a2)
	jne .L5878
	move.b #3,2342(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5355
	jra .L5866
.L5963:
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d4
	move.w %d4,-420(%a5)
	move.w %d0,-416(%a5)
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	st -417(%a5)
	moveq #1,%d1
	jra .L5508
.L5555:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5515:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5965:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5510:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5600:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5624:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5532:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5527:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5913:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5342:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5581:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5526:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5578:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5584:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5384:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5531:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5961:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5530:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5388:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5939:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5513:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5647:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin:
	lea (-28,%sp),%sp
	movem.l #14398,-(%sp)
	move.l 64(%sp),%a2
	move.l 68(%sp),%a5
	move.l 72(%sp),%d2
	move.l 84(%sp),%d3
	move.l 88(%sp),%d4
.L5968:
	move.l %a5,2324(%a2)
	move.l %d2,2328(%a2)
	move.l 76(%sp),2332(%a2)
	move.l 80(%sp),2336(%a2)
	pea 2252.w
	pea g_anon_36683225439e53b7ed2c8edfda26a160_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	lea (12,%sp),%sp
	tst.l %d2
	jeq .L6001
	move.b (%a5),2245(%a2)
	move.l %d3,2216(%a2)
	move.l %d4,2220(%a2)
	moveq #2,%d0
	cmp.l %d2,%d0
	jcc .L5970
	move.b 2(%a5),%d0
	jne .L6002
	moveq #6,%d1
	cmp.l %d2,%d1
	jcc .L6003
	move.b 6(%a5),%d4
	jne .L5987
	moveq #13,%d0
	cmp.l %d2,%d0
	jcc .L5976
.L5986:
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn
	lea (16,%sp),%sp
	move.l %a2,64(%sp)
	movem.l (%sp)+,#31772
	lea (28,%sp),%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
.L6006:
	move.b 6(%a5),%d4
	jeq .L5986
.L5987:
	and.l #255,%d4
	lea (608,%a2),%a3
	clr.l %d3
	lea (34,%sp),%a6
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object,%a4
.L5984:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d3,%d0
	jeq .L6004
	addq.l #1,%d3
	move.b 55(%sp),1072(%a3)
	move.b 56(%sp),%d1
	and.b #1,%d1
	move.b %d1,(%a3)
	addq.l #1,%a3
	cmp.l %d4,%d3
	jne .L5984
	moveq #13,%d0
	cmp.l %d2,%d0
	jcs .L5986
	jra .L5976
.L6002:
	and.l #255,%d0
	subq.l #1,%d0
	moveq #63,%d1
	cmp.l %d0,%d1
	jcs .L6005
.L5975:
	moveq #19,%d1
	cmp.l %d2,%d1
	jcc .L5976
	clr.l %d1
	move.b 18(%a5),%d1
	lsl.l #8,%d1
	or.b 19(%a5),%d1
	move.l %d1,%a0
	cmp.l %d2,%d1
	jhi .L5981
	lea (1776,%a2),%a1
	and.l #65535,%d0
	lsl.l #2,%d0
	lea 1780(%a2,%d0.l),%a3
.L5980:
	move.l %d2,%d0
	sub.l %a0,%d0
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L5981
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
	jeq .L6006
.L5979:
	clr.l %d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	move.l %a1,%a0
	sub.l %a2,%a0
	lea -1776(%a0,%d0.l),%a0
	cmp.l %d2,%a0
	jls .L5980
.L5981:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6005:
	moveq #63,%d0
	jra .L5975
.L6004:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5976:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6003:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5970:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6001:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6008:
	move.l 830(%a2),%d0
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d1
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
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
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-52
	movem.l #8240,-(%sp)
.L6011:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.l 530(%a3),%a2
	move.l %a2,-(%sp)
	move.l 534(%a3),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause
	clr.l -(%sp)
	move.l 530(%a3),-(%sp)
	move.l 534(%a3),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsjMaz31S5TYM_10amiga_game
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L6061
.L6012:
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsjMaz31S5TYM_10amiga_game
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L6013
	clr.l %d0
	move.b -25(%a5),%d0
	lea g_anon_bbd24ce825e1172a21854946f111ae95_51(%d0.l*8),%a0
	move.l (%a0),-50(%a5)
	move.l 4(%a0),%a2
	move.l 8(%a5),%a3
	moveq #-1,%d2
	move.l %d2,818(%a3)
	clr.l 814(%a3)
	move.w #2,%a1
	moveq #12,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_5,%a0
	clr.l %d0
.L6014:
	tst.l %d1
	jne .L6062
.L6017:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L6020
	move.w #1,%a1
	move.l %a2,%d1
	move.l -50(%a5),%a0
	jeq .L6017
	jra .L6062
.L6013:
	move.l -24(%a5),-50(%a5)
	jeq .L6063
	move.l -20(%a5),-30(%a5)
	move.l 8(%a5),%a3
	move.b #1,834(%a3)
	clr.b 504(%a3)
	move.l 554(%a3),%a2
	move.l 558(%a3),-46(%a5)
	move.l 562(%a3),-42(%a5)
	move.l 566(%a3),-38(%a5)
	move.l 570(%a3),-34(%a5)
	move.l -46(%a5),2324(%a2)
	move.l -42(%a5),2328(%a2)
	move.l -38(%a5),2332(%a2)
	move.l -34(%a5),2336(%a2)
	pea 2252.w
	pea g_anon_36683225439e53b7ed2c8edfda26a160_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	clr.l -6(%a5)
	move.b #1,-2(%a5)
	move.w #1,-16(%a5)
	move.l -50(%a5),-14(%a5)
	move.l -30(%a5),-10(%a5)
	move.l -42(%a5),-(%sp)
	move.l -46(%a5),-(%sp)
	pea -16(%a5)
	move.l %a2,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (28,%sp),%sp
	tst.b %d0
	jne .L6064
.L6022:
	move.l -46(%a5),2324(%a2)
	move.l -42(%a5),2328(%a2)
	move.l -38(%a5),2332(%a2)
	move.l -34(%a5),2336(%a2)
	pea 2252.w
	pea g_anon_36683225439e53b7ed2c8edfda26a160_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L6020:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#3076
	unlk %a5
	rts
.L6061:
	clr.l -(%sp)
	pea 2.w
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L6012
.L6062:
	add.l %a0,%d1
.L6018:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6019
	move.l 8(%a5),%a3
	move.b -1(%a0),734(%a3,%d0.l)
	move.l 814(%a3),%d0
	addq.l #1,%d0
	move.l %d0,814(%a3)
.L6019:
	cmp.l %d1,%a0
	jne .L6018
	jra .L6017
.L6063:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	moveq #12,%d1
	lea g_anon_bbd24ce825e1172a21854946f111ae95_5,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L6030:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6031
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6031:
	cmp.l %d1,%a0
	jne .L6030
.L6032:
	lea g_anon_bbd24ce825e1172a21854946f111ae95_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L6020
	move.w #1,%a1
	add.l %a0,%d1
	jra .L6030
.L6064:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L6022
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L6023
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a3
	cmp.b 3(%a3),%d1
	jcc .L6022
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L6025
	move.l -46(%a5),%a3
	cmp.b 5(%a3),%d0
	jcs .L6027
	cmp.b #-1,%d0
	jne .L6022
.L6027:
	move.b 2251(%a2),-50(%a5)
	cmp.b #-1,%d0
	jeq .L6028
	move.l #512,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6028:
	cmp.b #-1,-50(%a5)
	jeq .L6029
	move.l #256,%d2
	or.b -50(%a5),%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6029:
	move.l 8(%a5),%a3
	clr.b 838(%a3)
	clr.b 500(%a3)
	clr.b 502(%a3)
	clr.l 524(%a3)
	move.l 574(%a3),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b 632(%a3)
	moveq #-1,%d0
	move.l %d0,818(%a3)
	clr.l 814(%a3)
	lea g_anon_bbd24ce825e1172a21854946f111ae95_8,%a0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_8+7,%d1
	clr.l %d0
.L6034:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6035
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6035:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6034
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#3076
	unlk %a5
	rts
.L6025:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6023:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6066:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	move.w .L6069(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L6069:
	.word .L6077-.L6069
	.word .L6076-.L6069
	.word .L6075-.L6069
	.word .L6074-.L6069
	.word .L6073-.L6069
	.word .L6072-.L6069
	.word .L6071-.L6069
	.word .L6070-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
	.word .L6065-.L6069
.L6076:
	btst #0,185(%a2)
	jeq .L6088
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6068:
.L6065:
	move.l (%sp)+,%a2
	rts
.L6070:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
.L6077:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin
.L6075:
	btst #0,185(%a2)
	jeq .L6089
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save
.L6074:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4load
.L6073:
	move.b 837(%a2),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	moveq #2,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
.L6072:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
.L6071:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
.L6088:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6065
.L6089:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-216
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.w 14(%a5),-182(%a5)
.L6091:
	moveq #3,%d0
	cmp.l 2328(%a4),%d0
	jcc .L6092
	move.l 2324(%a4),%a0
	move.b 3(%a0),%d0
	jeq .L6093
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
.L6095:
	move.w -182(%a5),%d2
	add.w %d2,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L6098
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -172(%a5),%d1
	jls .L6121
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L6098
	move.b #2,59(%a6)
.L6098:
	cmp.w #2,(%a6)
	jeq .L6125
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6196
.L6125:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jeq .L6197
.L6189:
.L6096:
	addq.l #1,-190(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -190(%a5),%d0
	jne .L6095
	pea g_anon_36683225439e53b7ed2c8edfda26a160_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6196:
	move.l -170(%a5),%a0
	move.l 2324(%a0),%a2
	move.l 2328(%a0),%a3
	move.l -190(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -124(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.w -118(%a5),%d0
	lea (16,%sp),%sp
	jne .L6198
	move.l #3840,-162(%a5)
	move.l #15360,%d2
.L6127:
	and.l #255,%d3
	move.l %d3,-186(%a5)
	clr.l %d0
	move.w -12(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	moveq #26,%d1
	cmp.l %d0,%d1
	jle .L6128
	moveq #26,%d0
.L6128:
	muls.l %d2,%d0
	mulu.l #1374389535,%d1:%d0
	lsr.l #8,%d1
	muls.l -180(%a5),%d1
	move.l %d1,-210(%a5)
	move.w -38(%a5),%d0
	jeq .L6158
	move.w -32(%a5),%d1
	move.l -36(%a5),%d2
	add.l %d2,-210(%a5)
	move.w -46(%a5),%a1
	move.w -44(%a5),%d6
	move.w -42(%a5),-202(%a5)
	move.w -40(%a5),-200(%a5)
.L6133:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jhi .L6199
.L6156:
	sub.l %d2,-210(%a5)
	add.w -202(%a5),%a1
	move.w %a1,-14(%a5)
	add.w -200(%a5),%d6
	move.w %d6,-12(%a5)
	clr.w -38(%a5)
.L6158:
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6149
	move.l %a3,%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	pea (%a2,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	move.w -204(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),-204(%a5)
	lea (24,%sp),%sp
	move.w -204(%a5),%d2
	btst #0,%d2
	jeq .L6132
	move.w -14(%a5),%d5
	move.w -12(%a5),%d7
	move.l %a2,-198(%a5)
	move.l %a6,-166(%a5)
.L6134:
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
	jne .L6162
	cmp.w %d7,%d6
	jne .L6162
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
.L6142:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L6142
	move.w %d3,-202(%a5)
	move.w %d4,-200(%a5)
	tst.l %d0
	jne .L6200
	clr.w -38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w %d3,-42(%a5)
	move.w %d4,-40(%a5)
.L6147:
	move.w %d5,-14(%a5)
	move.w %d7,-12(%a5)
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l -198(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -130(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6149
	move.l %a3,%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -198(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	move.w -204(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),-204(%a5)
	lea (24,%sp),%sp
	move.w -204(%a5),%d2
	btst #0,%d2
	jne .L6134
	move.l -166(%a5),%a6
.L6132:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6152
	move.b %d0,-3(%a5)
.L6152:
	move.w #2,-74(%a5)
.L6157:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6212:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jne .L6189
.L6197:
	move.l -170(%a5),%a4
.L6093:
	move.b 2250(%a4),%d5
	jeq .L6099
	and.l #255,%d5
	lea (682,%a4),%a2
	clr.l %d3
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -182(%a5),%d6
.L6100:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6201
	move.w %d6,%d1
.L6101:
	move.w (%a2),%d0
	jeq .L6117
.L6203:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L6118
	move.w %d0,%a0
.L6118:
	move.w %d0,%d2
	sub.w %a0,%d2
	move.w %d2,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6202
.L6119:
	tst.w %d2
	jeq .L6117
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6203
.L6117:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L6100
.L6099:
	move.l %a4,-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	clr.l %d2
	move.w -182(%a5),%d2
	lea (900,%a4),%a0
	move.l %a4,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L6102:
	cmp.b #1,5(%a0)
	jeq .L6204
.L6103:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6102
.L6206:
	move.w 2238(%a4),%d1
	move.w 2240(%a4),%a0
	cmp.w %a0,%d1
	jeq .L6112
	clr.l %d0
	move.w 2242(%a4),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6205
	cmp.w %a0,%d1
	jcc .L6107
.L6208:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6190
.L6109:
	move.w %a0,2238(%a4)
.L6112:
	btst #0,2244(%a4)
	jeq .L6113
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6114:
.L6121:
	add.w -182(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L6098
	cmp.w 56(%a6),%d1
	jcs .L6098
	move.b #2,59(%a6)
	jra .L6098
.L6202:
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6119
.L6204:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L6104
	clr.l %d0
	move.l %d0,(%a0)
.L6207:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6102
	jra .L6206
.L6104:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6207
.L6113:
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6198:
	clr.l %d2
	move.w %d0,%d2
	bfextu %d0{#16:#14},%d0
	move.l %d0,-162(%a5)
	jra .L6127
.L6107:
	cmp.w %d1,%d0
	jcc .L6109
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L6109
.L6190:
	move.w %d1,%a0
	move.w %a0,2238(%a4)
	jra .L6112
.L6205:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L6107
	jra .L6208
.L6162:
	tst.l %d3
	jlt .L6137
	tst.l %d4
	jlt .L6209
	cmp.l %d3,%d4
	jls .L6191
.L6139:
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
.L6214:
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
	jra .L6142
.L6209:
	move.l %a2,%d0
	sub.l -214(%a5),%d0
	cmp.l %d3,%d0
	jhi .L6139
.L6191:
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
	jra .L6142
.L6200:
	clr.l %d2
.L6146:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d2
	cmp.l %a0,%d1
	jcs .L6144
	add.l %d0,%d2
	sub.l %a0,%d1
.L6144:
	lsr.l #2,%d0
	jne .L6146
.L6145:
	move.w %d2,%d0
	move.w %d2,-38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w -202(%a5),-42(%a5)
	move.w -200(%a5),-40(%a5)
	tst.w %d2
	jeq .L6147
	move.l %a6,%a0
	move.l %a2,%d1
	move.l -198(%a5),%a2
	move.l -166(%a5),%a6
	cmp.b #1,-191(%a5)
	jls .L6210
	tst.l %d3
	jlt .L6211
.L6154:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
.L6216:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jls .L6156
.L6199:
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
	jra .L6212
.L6137:
	move.l %a6,%d0
	sub.l %a4,%d0
	tst.l %d4
	jlt .L6213
	cmp.l %d4,%d0
	jcs .L6139
.L6161:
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
	jra .L6142
.L6213:
	move.l %a2,%d1
	sub.l -214(%a5),%d1
	cmp.l %d0,%d1
	jls .L6161
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
	jra .L6214
.L6210:
	tst.l %d4
	jlt .L6215
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
.L6217:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
	jra .L6216
.L6211:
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
	jra .L6216
.L6215:
	move.l %d1,%d4
	sub.l -214(%a5),%d4
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
	jra .L6217
.L6149:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6201:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6092:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6219:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6221
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6222
	subq.w #2,%d0
	and.l #65535,%d0
	move.w .L6225(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6225:
	.word .L6229-.L6225
	.word .L6228-.L6225
	.word .L6227-.L6225
	.word .L6226-.L6225
	.word .L6224-.L6225
.L6224:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6255:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6432
.L6256:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6255
.L6221:
	clr.b %d0
.L6329:
.L6218:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6222:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6433
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6238:
	tst.l (%a2)
	jne .L6434
.L6239:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6238
	cmp.w #-1,-66(%a5)
	jeq .L6435
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6436
.L6272:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6275
.L6276:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6221
.L6274:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6221
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6221
.L6271:
	move.l %a3,%a2
	clr.l %d4
.L6277:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6278
	cmp.b #1,12(%a2)
	jeq .L6437
.L6278:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6277
	cmp.b #7,%d2
	jhi .L6438
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d0.l*2)
	tst.b -52(%a5)
	jne .L6281
	st -60(%a5)
.L6281:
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
.L6282:
	tst.l (%a3)
	jeq .L6439
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6282
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6221
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6218
.L6434:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6239
	clr.b %d0
	jra .L6218
.L6226:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6235
	tst.b %d0
	jeq .L6440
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
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a3
.L6246:
	move.l 4(%a2),%a1
	tst.l %a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	clr.l %d0
.L6247:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6441
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6247
.L6251:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6246
	clr.b %d2
.L6249:
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6252:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6253
	tst.b %d2
	jne .L6290
.L6291:
	btst #0,10(%a3)
	jne .L6337
	cmp.l -68(%a5),%a2
	jeq .L6297
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6253
	addq.l #1,%a2
	jra .L6291
.L6227:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6221
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6442
	cmp.b %d3,%d0
	jls .L6221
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
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice
	move.b -10(%a5),%d3
	lea (20,%sp),%sp
	btst #0,%d3
	jne .L6443
.L6286:
	moveq #7,%d5
	cmp.l %d4,%d5
	jcs .L6287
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	lea (12,%sp),%sp
	btst #1,%d3
	jne .L6289
	clr.l %d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6289:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6448:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6228:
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
	jra .L6238
.L6229:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6230:
	tst.l (%a2)
	jne .L6444
.L6236:
	lea (110,%a2),%a2
	cmp.l %a2,%d3
	jne .L6230
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	clr.l %d3
.L6266:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6265
	cmp.b #1,12(%a3)
	jeq .L6445
.L6265:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6266
	cmp.b #7,%d2
	jhi .L6446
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
	jhi .L6447
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6326:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6327
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L6328:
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jeq .L6221
.L6425:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6448
.L6444:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6236
	clr.b %d0
	jra .L6218
.L6432:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6256
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6257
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
.L6259:
	move.l (%a2),%a3
	tst.l %a3
	jne .L6449
.L6262:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6259
.L6257:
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
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,%a3
	move.l 8(%a5),%d2
	add.l #608,%d2
	move.w #96,%a2
	add.l 8(%a5),%a2
.L6299:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6303
	cmp.w #-20537,%d3
	jhi .L6303
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6305:
	cmp.w #2,(%a0)
	jeq .L6306
	cmp.w #5,%d4
	jls .L6306
	moveq #5,%d4
.L6306:
	cmp.b #2,59(%a0)
	jeq .L6308
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6308
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6308
	move.w %d1,%d4
.L6308:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6305
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6235
	tst.b %d1
	jne .L6450
	move.w #800,%a1
.L6318:
	lea (%a2,%a1.l),%a0
.L6313:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6314
	cmp.b #1,9(%a0)
	jeq .L6451
.L6314:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6313
.L6317:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6319
	move.w 2242(%a4),%d1
	jeq .L6319
	cmp.w %a1,%d0
	jls .L6320
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6321:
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
	jls .L6319
	move.w %a0,%d4
.L6319:
	tst.w %d4
	jne .L6325
	moveq #1,%d4
.L6325:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6299
.L6303:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6289
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6289
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6289
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6448
.L6445:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6265
.L6447:
	lsl.w #4,%d4
	jra .L6326
.L6292:
	cmp.l (%a0),%d1
	jne .L6295
	move.w %a1,%d5
	tst.b %d5
	jne .L6452
.L6295:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6292
	cmp.l -68(%a5),%a2
	jeq .L6297
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6253
.L6298:
	move.l %a2,%d4
	move.l %d0,%a2
.L6290:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	clr.l %d0
	jra .L6292
.L6452:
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
	jeq .L6337
	move.l %a0,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6337
	cmp.l -68(%a5),%a2
	jeq .L6297
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6298
.L6253:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6436:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6272
.L6273:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6221
	cmp.w #-1,-44(%a5)
	jne .L6453
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	clr.l %d4
	jra .L6277
.L6275:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6276
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6221
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6274
.L6440:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6218
.L6437:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6278
.L6449:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6262
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6454
	jcc .L6262
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6455:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6259
	jra .L6257
.L6451:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6315
	moveq #50,%d1
.L6315:
	cmp.w %d4,%d1
	jcc .L6316
	move.w %d1,%d4
.L6316:
	cmp.w #1680,%a1
	jeq .L6317
	lea (%a2,%a1.l),%a0
	jra .L6313
.L6450:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6311:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6312
	move.w %a1,%d4
.L6312:
	cmp.l %a0,%d1
	jne .L6311
	move.w #800,%a1
	jra .L6318
.L6443:
	move.l -68(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	lsr.l #8,%d0
	add.b -64(%a5),%d0
	bfextu %d0{#24:#5},%d5
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	or.b %d1,2160(%a4,%d5.l)
	jra .L6286
.L6441:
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
	jeq .L6249
	move.l %a0,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6251
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6252
.L6297:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6221
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6448
.L6337:
	move.l %d4,%d0
	move.l %a2,%d4
.L6293:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6252
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6448
.L6435:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6221
	move.l %a3,%a2
	clr.l %d4
	jra .L6277
.L6327:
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jne .L6425
	jra .L6221
.L6433:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6238
.L6439:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6221
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6448
.L6320:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6321
.L6454:
	cmp.b -64(%a5),%d0
	jcc .L6262
	move.b %d0,-64(%a5)
	jra .L6455
.L6453:
	move.w -44(%a5),-66(%a5)
	jra .L6274
.L6438:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6442:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6287:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6235:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6446:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6457:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6458
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6463
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6463:
	move.w #5,-8(%a5)
	move.l 8(%a5),%a0
	move.l 554(%a0),-12(%a5)
	pea -8(%a5)
	move.l -12(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l 8(%a5),-(%sp)
	move.l -12(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.l 8(%a5),%a0
	clr.l 524(%a0)
	lea (16,%sp),%sp
.L6460:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6458:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6465:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5order
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d6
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
	jeq .L6466
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6466:
	move.b %d5,-88(%a5)
	move.b %d4,-87(%a5)
	move.w %d2,-86(%a5)
	move.w %d1,-92(%a5)
	move.w %d0,-90(%a5)
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	pea -92(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l 8(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.l 8(%a5),%a0
	clr.l 524(%a0)
	clr.b 500(%a0)
	clr.b 502(%a0)
	lea (16,%sp),%sp
	movem.l -120(%a5),#1148
	unlk %a5
	rts
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6471:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6679
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6680
.L6477:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6489
	cmp.b #2,%d1
	jne .L6681
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6682
	tst.b %d0
	jeq .L6511
	cmp.b #1,%d0
	jne .L6683
	cmp.b #68,%d1
	jhi .L6515
	cmp.b #66,%d1
	jhi .L6498
	cmp.b #55,%d1
	jeq .L6517
	cmp.b #64,%d1
	jne .L6470
.L6498:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6603
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row
.L6680:
	tst.b %d0
	jne .L6479
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6488
	tst.b %d1
	jeq .L6477
.L6479:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6470:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6679:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6470
	cmp.b #2,%d0
	jne .L6684
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6685
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6470
.L6481:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6486
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6470
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6681:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	moveq #24,%d1
	lsr.l %d1,%d0
	jne .L6493
	cmp.w #179,-38(%a5)
	jgt .L6493
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6498
	cmp.b #7,%d0
	jeq .L6499
	tst.b %d0
	jne .L6649
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6470
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6470
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6488
	tst.b %d0
	jne .L6575
	btst #0,184(%a2)
	jne .L6686
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6687
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6688
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6588:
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
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6703:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6684:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6470
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),%a0
	bfextu %d0{#8:#8},%d1
	add.l %a0,%d1
	move.l %d1,-34(%a5)
	move.l %a0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6595
	moveq #39,%d0
	cmp.l -34(%a5),%d0
	jcs .L6484
	move.w -32(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
	add.b #76,%d0
	jra .L6481
.L6489:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6649
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6507
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6507
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6592
	cmp.w #-1,%d0
	jeq .L6592
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6507:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6476:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6649:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6652
.L6596:
	moveq #7,%d0
.L6509:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6691:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6493:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6502
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6503
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6504
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6689
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6690
	tst.b %d0
	jeq .L6538
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6592
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6488
	tst.b %d0
	jeq .L6470
.L6592:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play9next_line
.L6690:
	tst.b %d0
	jne .L6596
.L6652:
	move.l -42(%a5),%a2
.L6669:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6691
.L6683:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6470
	and.l #255,%d1
	move.w .L6519(%pc,%d1.l*2),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6519:
	.word .L6517-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6518-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6518-.L6519
	.word .L6518-.L6519
	.word .L6520-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6470-.L6519
	.word .L6518-.L6519
.L6503:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6550
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6488
	tst.b %d0
	jne .L6550
	btst #0,184(%a2)
	jne .L6592
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	clr.l %d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6488
	cmp.l %d0,%d1
	jls .L6470
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6499:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5begin
.L6515:
	cmp.b #95,%d1
	jne .L6470
.L6516:
.L6518:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6669
.L6674:
	moveq #7,%d0
	jra .L6509
.L6517:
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
	jra f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow
.L6520:
	cmp.b #7,%d0
	jeq .L6470
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6674
	jra .L6669
.L6685:
	clr.b %d0
	jra .L6481
.L6511:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6470
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6521
	and.l #255,%d0
	move.w .L6523(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6523:
	.word .L6529-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6528-.L6523
	.word .L6521-.L6523
	.word .L6592-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6592-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6526-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6525-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6524-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6521-.L6523
	.word .L6522-.L6523
.L6521:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6470
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6488
	tst.b %d0
	jne .L6539
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play11choose_verb
.L6522:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
.L6524:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4load
.L6525:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4save
.L6526:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6692
.L6531:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6537
	btst #0,500(%a2)
	jeq .L6538
.L6537:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6527:
.L6534:
.L6692:
	move.w #6,-24(%a5)
	move.l -42(%a5),%a2
	move.l 554(%a2),-38(%a5)
	pea -24(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.b %d0,-34(%a5)
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
	tst.b -34(%a5)
	jeq .L6531
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6538:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6528:
	move.l -42(%a5),%a2
	move.b 837(%a2),%d2
	and.b #1,%d2
	move.b %d2,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	tst.b %d2
	jeq .L6597
	lea g_anon_e5734b89d9f0bb809343663fa972c331_20_llvm_4900514268051886833,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
.L6535:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6536
	move.l -42(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6536:
	cmp.l %d1,%a0
	jne .L6535
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6529:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6682:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
.L6603:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row
.L6689:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6592
	tst.b 838(%a2)
	jne .L6592
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6488
	tst.b %d2
	jne .L6592
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6693
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play11choose_verb
.L6504:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6600
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6484
	move.w -26(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
.L6542:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6694
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6553
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6695
.L6560:
	cmp.w #3,%d1
	jgt .L6553
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6696
.L6561:
	cmp.w #3,%d1
	jgt .L6553
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6695:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6560
.L6696:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6561
.L6502:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6548
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6488
	tst.b %d0
	jne .L6548
	btst #0,184(%a2)
	jne .L6592
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6563
	moveq #16,%d0
.L6563:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6548:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6602
	clr.l %d0
.L6565:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6565
.L6564:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6697:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6550:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3end_llvm_4900514268051886833
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6470
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6697
.L6595:
	moveq #75,%d0
.L6483:
	jra .L6481
.L6694:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6554:
	cmp.b (%a0),%d0
	jeq .L6698
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6554
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6602:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6697
.L6553:
	cmp.b #-1,%d0
	jeq .L6470
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6665:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6704:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6600:
	st %d0
	jra .L6542
.L6575:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6470
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6470
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6699
.L6578:
	cmp.w #3,%d0
	jgt .L6470
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6700
.L6579:
	cmp.w #3,%d0
	jgt .L6470
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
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
.L6699:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6578
.L6700:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6579
.L6698:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6693:
	subq.l #2,%d0
	jne .L6470
	cmp.w #-1,-32(%a5)
	jeq .L6470
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6701
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6702
.L6569:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6702:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6570
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6569
.L6570:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6597:
	lea g_anon_e5734b89d9f0bb809343663fa972c331_21_llvm_4900514268051886833,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
	jra .L6535
.L6686:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6470
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6581:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6582
.L6585:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6470
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6585
.L6582:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6585
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_bbd24ce825e1172a21854946f111ae95_22,%a0
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_22+19,%d1
	clr.l %d0
.L6589:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6590
	move.l -42(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6590:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6589
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6688:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6703
.L6539:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6665
.L6687:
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
	jra .L6704
.L6701:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6488:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6486:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6484:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5press
	.section	.rodata
.LC0:
	.string	"gannet-1.adf"
.LC1:
	.zero	8
	.string	"\001"
	.zero	6
	.section	.text.amiga_main,"ax",@progbits
	.align	2
	.globl	amiga_main
	.type	amiga_main, @function
amiga_main:
	link.w %a5,#-4024
	movem.l #16186,-(%sp)
.L6706:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6707:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6707
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586,%a0
	clr.l %d1
.L6708:
	move.w %d1,-3954(%a5)
	move.w -3954(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6708
	moveq #4,%d1
	move.l %d1,-3900(%a5)
	move.l %a5,%d0
	add.l #-3900,%d0
	lea g_anon_899e161e820d6226fd4e07e7bd99577f_7,%a1
	clr.l %d0
	move.l -3900(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d2
	move.l %d2,-3904(%a5)
	move.l %a5,%d0
	add.l #-3904,%d0
	sub.l %a1,%a1
	move.l -3904(%a5),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,%a0
	moveq #-1,%d3
	move.l %d3,184(%a0)
	moveq #4,%d4
	move.l %d4,-3908(%a5)
	move.l %a5,%d0
	add.l #-3908,%d0
	lea g_anon_899e161e820d6226fd4e07e7bd99577f_8,%a1
	moveq #33,%d0
	move.l -3908(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a2
	move.l %d0,(%a2)
	tst.l %d0
	jeq .L6711
	move.l %a5,%d6
	add.l #-3799,%d6
	pea 13.w
	pea .LC0
	move.l %d6,-(%sp)
	jsr memcpy
	move.l (%a2),%a6
	move.l %d6,%d1
	move.l #1005,%d2
	jsr -30(%a6)
	move.l %d0,%d5
	lea (12,%sp),%sp
	jne .L7008
.L6711:
	clr.l %d2
	clr.l %d3
	clr.l %d4
	clr.l %d7
	sub.l %a3,%a3
	clr.l -4012(%a5)
	clr.l -4020(%a5)
	clr.l %d5
.L6710:
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6712
.L6713:
	cmp.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6714
	cmp.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6712
.L6714:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6712
	move.l %d0,%a0
	jra .L6713
.L6712:
	move.l %d6,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3972(%a5)
	btst #1,15(%a1)
	jne .L6715
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6716
.L6717:
	tst.l %a1
	jne .L6720
	move.l %a0,%a1
.L6718:
.L6719:
	move.l (%a0),%a0
	tst.l %a0
	jeq .L6716
.L6720:
	move.l 4(%a0),%d1
	cmp.l 4(%a1),%d1
	jls .L6719
	move.l %a0,%a1
	jra .L6719
.L6716:
	move.l 4(%a1),%d0
	cmp.l #24576,%d0
	jcs .L7009
	add.l #-24576,%d0
	moveq #-8,%d1
	and.l %d0,%d1
	move.l %d1,-3980(%a5)
	moveq #4,%d0
	move.l %d0,-3920(%a5)
	move.l %a5,%d0
	add.l #-3920,%d0
	move.l %d1,%d0
	move.l -3920(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jeq .L6715
.L6722:
	and.w #65528,%d6
	tst.l -3980(%a5)
	jeq .L6723
	add.l #-12288,%d6
	move.l %d6,-3972(%a5)
.L6723:
	moveq #4,%d0
	move.l %d0,-3924(%a5)
	move.l %a5,%d0
	add.l #-3924,%d0
	move.l -3972(%a5),%d0
	moveq #2,%d1
	move.l -3924(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3976(%a5)
	tst.l -3980(%a5)
	jne .L6724
	moveq #4,%d6
	move.l %d6,-3928(%a5)
	move.l %a5,%d0
	add.l #-3928,%d0
	moveq #2,%d1
	swap %d1
	move.l -3928(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	and.w #65528,%d0
	cmp.l #12288,%d0
	jcs .L7010
	add.l #-12288,%d0
	move.l %d0,-3980(%a5)
	moveq #4,%d1
	move.l %d1,-3932(%a5)
	move.l %a5,%d0
	add.l #-3932,%d0
	move.l -3980(%a5),%d0
	clr.l %d1
	move.l -3932(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
.L6724:
	moveq #4,%d0
	move.l %d0,-3936(%a5)
	move.l %a5,%d0
	add.l #-3936,%d0
	moveq #5,%d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time6SERVER,%a1
	move.l -3936(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input8COUNTERS_0
	moveq #4,%d1
	move.l %d1,-3944(%a5)
	move.l %a5,%d0
	add.l #-3944,%d0
	moveq #-1,%d0
	move.l -3944(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT+15
	moveq #4,%d6
	move.l %d6,-3948(%a5)
	move.l %a5,%d0
	add.l #-3948,%d0
	sub.l %a1,%a1
	move.l -3948(%a5),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT+16
	move.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT+24,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT+20
	move.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT+20,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT+28
	move.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST+14
	moveq #4,%d0
	move.l %d0,-3952(%a5)
	move.l %a5,%d0
	add.l #-3952,%d0
	lea g_anon_899e161e820d6226fd4e07e7bd99577f_11,%a0
	clr.l %d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST,%a1
	clr.l %d1
	move.l -3952(%a5),%a6
	move.l (%a6),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6726
	move.w #9,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST+28
	move.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7HANDLER,g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST+40
	moveq #4,%d6
	move.l %d6,-3940(%a5)
	move.l %a5,%d0
	add.l #-3940,%d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST,%a1
	move.l -3940(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6726:
	tst.l -3976(%a5)
	jeq .L6870
	move.l -3976(%a5),-3632(%a5)
	move.l -3972(%a5),-3628(%a5)
	move.l %a4,-3620(%a5)
	move.l -3980(%a5),-3616(%a5)
	clr.l -3612(%a5)
	st -3668(%a5)
	move.l %d5,-3666(%a5)
	move.l -4020(%a5),-3662(%a5)
	move.l -4012(%a5),-3658(%a5)
	move.l %a3,-3654(%a5)
	move.l %d7,-3650(%a5)
	move.l %d4,-3646(%a5)
	move.l %d3,-3642(%a5)
	move.l %d2,-3638(%a5)
	clr.b -3634(%a5)
	cmp.l #12287,-3972(%a5)
	jls .L6870
	move.l #12288,-3624(%a5)
	tst.l %d5
	jeq .L6870
	moveq #3,%d4
	move.l -3976(%a5),%a3
.L6728:
	move.l (%a2),%a6
	move.l %d5,%d1
	move.l #2048,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L6729
	move.l (%a2),%a6
	move.l %d5,%d1
	move.l %a3,%d2
	move.l #1024,%d3
	jsr -42(%a6)
	cmp.l #1024,%d0
	jeq .L6730
.L6729:
	subq.l #1,%d4
	jne .L6728
.L6727:
.L6868:
.L6869:
.L6870:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6715:
	clr.l -3980(%a5)
	sub.l %a4,%a4
	jra .L6723
.L6730:
	move.l -3976(%a5),%d5
	add.l #6144,%d5
	move.l %d5,-3962(%a5)
	cmp.l #1023,-3980(%a5)
	jls .L6870
	move.l %d0,-3612(%a5)
	tst.l %a4
	jeq .L6870
	move.l %d0,-(%sp)
	move.l -3976(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr memcpy
	clr.l %d0
	move.b (%a4),%d0
	moveq #24,%d2
	lsl.l %d2,%d0
	clr.l %d1
	move.b 1(%a4),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a4),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a4),%d0
	lea (12,%sp),%sp
	cmp.l #1195462228,%d0
	jne .L6870
	clr.l %d0
	move.b 4(%a4),%d0
	lsl.l #8,%d0
	or.b 5(%a4),%d0
	cmp.w #3,%d0
	jne .L6870
	cmp.b #63,9(%a4)
	jhi .L6870
	move.b 7(%a4),-3967(%a5)
	lea (-3770,%a5),%a0
	lea (48,%a0),%a1
.L6731:
	move.b #2,(%a0)
	addq.l #6,%a0
	cmp.l %a0,%a1
	jne .L6731
	move.b #1,-3770(%a5)
	move.b -3967(%a5),-3769(%a5)
	clr.l -3768(%a5)
	move.l -3770(%a5),-3408(%a5)
	move.l -3766(%a5),-3404(%a5)
	move.l -3762(%a5),-3400(%a5)
	move.l -3758(%a5),-3396(%a5)
	move.l -3754(%a5),-3392(%a5)
	move.l -3750(%a5),-3388(%a5)
	move.l -3746(%a5),-3384(%a5)
	move.l -3742(%a5),-3380(%a5)
	move.l -3738(%a5),-3376(%a5)
	move.l -3734(%a5),-3372(%a5)
	move.l -3730(%a5),-3368(%a5)
	move.l -3726(%a5),-3364(%a5)
	pea 116.w
	pea -3476(%a5)
	pea -3356(%a5)
	jsr memcpy
	lea (-840,%a5),%a2
	move.l %a2,-3984(%a5)
	move.l %a2,-4008(%a5)
	lea (63,%a2),%a0
	move.l %a0,-3988(%a5)
	lea (12,%sp),%sp
	clr.l -4020(%a5)
	clr.l -4016(%a5)
	move.l #-3600,%d2
	add.l %a5,%d2
	move.l %d2,-4012(%a5)
.L6732:
	move.l -4016(%a5),%d3
	clr.l %d5
	move.b 9(%a4),%d5
	cmp.l %d5,%d3
	jcc .L6733
	move.l %d3,%d5
.L6733:
	tst.l %d5
	jne .L7011
.L6740:
	move.l -4008(%a5),%a2
	move.b %d3,(%a2)
	addq.l #1,-4008(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-4016(%a5)
	move.l -4020(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-4020(%a5)
	move.l -3988(%a5),%a2
	cmp.l -4008(%a5),%a2
	jne .L6732
.L7018:
	move.w #2,-3360(%a5)
	clr.b -3357(%a5)
	move.l %a4,-3240(%a5)
	move.l #1024,-3236(%a5)
	move.l -3976(%a5),-3232(%a5)
	move.l -3962(%a5),-3228(%a5)
	move.b -3967(%a5),-3224(%a5)
	clr.b -3223(%a5)
	pea 138.w
	pea -3360(%a5)
	pea -1894(%a5)
	jsr memcpy
	pea 252.w
	clr.l -(%sp)
	pea -1754(%a5)
	jsr memset
	pea 63.w
	clr.l -(%sp)
	pea -1497(%a5)
	jsr memset
	lea (36,%sp),%sp
	pea 63.w
	move.l -3984(%a5),-(%sp)
	pea -1434(%a5)
	jsr memcpy
	clr.w -1900(%a5)
	clr.b -1756(%a5)
	clr.l -1502(%a5)
	move.b #1,-1498(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 3.w
	lea (-3668,%a5),%a4
	move.l %a4,-(%sp)
	pea -1900(%a5)
	pea -3850(%a5)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -3850(%a5),%d4
	lea (36,%sp),%sp
	jeq .L6870
	move.l -3846(%a5),%d6
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	move.l %a4,-(%sp)
	pea -1900(%a5)
	pea -3858(%a5)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -3858(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L6870
	move.l -3628(%a5),%d5
	move.l -3624(%a5),%d2
	move.l %d5,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6870
	move.l -3632(%a5),%d3
	jeq .L6870
	move.l -3854(%a5),%d7
	move.l %d2,%d0
	add.l #14400,%d0
	move.l %d3,%d1
	add.l %d2,%d1
	move.l %d1,-4020(%a5)
	move.l %d1,-3544(%a5)
	move.l #320,-3540(%a5)
	moveq #72,%d1
	move.l %d1,-3536(%a5)
	moveq #5,%d1
	move.l %d1,-3532(%a5)
	moveq #40,%d1
	move.l %d1,-3528(%a5)
	move.l %d5,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6870
	add.l %d3,%d0
	move.l %d0,-4012(%a5)
	move.l %d2,%a3
	lea (14984,%a3),%a3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.l #199,%d7
	jls .L7012
	sub.l %a3,%d5
	moveq #79,%d0
	cmp.l %d5,%d0
	jcc .L6870
	add.l #15064,%d2
	move.l %d2,-3624(%a5)
	add.l %d3,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 132(%a2),%d0
	move.b %d0,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_0
	move.b 133(%a2),%d0
	move.b %d0,g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_1
	move.l (%a0),%a0
	clr.l %d1
	move.b 136(%a2),%d1
	lsl.l #8,%d1
	or.b 137(%a2),%d1
	clr.l %d0
	move.b 138(%a2),%d0
	lsl.l #8,%d0
	or.b 139(%a2),%d0
	lea (4,%a0),%a1
	move.w %d1,(%a1)
	lea (6,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 140(%a2),%d1
	lsl.l #8,%d1
	or.b 141(%a2),%d1
	clr.l %d0
	move.b 142(%a2),%d0
	lsl.l #8,%d0
	or.b 143(%a2),%d0
	lea (8,%a0),%a1
	move.w %d1,(%a1)
	lea (10,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 144(%a2),%d1
	lsl.l #8,%d1
	or.b 145(%a2),%d1
	clr.l %d0
	move.b 146(%a2),%d0
	lsl.l #8,%d0
	or.b 147(%a2),%d0
	lea (12,%a0),%a1
	move.w %d1,(%a1)
	lea (14,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 148(%a2),%d1
	lsl.l #8,%d1
	or.b 149(%a2),%d1
	clr.l %d0
	move.b 150(%a2),%d0
	lsl.l #8,%d0
	or.b 151(%a2),%d0
	lea (16,%a0),%a1
	move.w %d1,(%a1)
	lea (18,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 152(%a2),%d1
	lsl.l #8,%d1
	or.b 153(%a2),%d1
	clr.l %d0
	move.b 154(%a2),%d0
	lsl.l #8,%d0
	or.b 155(%a2),%d0
	lea (20,%a0),%a1
	move.w %d1,(%a1)
	lea (22,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 156(%a2),%d1
	lsl.l #8,%d1
	or.b 157(%a2),%d1
	clr.l %d0
	move.b 158(%a2),%d0
	lsl.l #8,%d0
	or.b 159(%a2),%d0
	lea (24,%a0),%a1
	move.w %d1,(%a1)
	lea (26,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 160(%a2),%d1
	lsl.l #8,%d1
	or.b 161(%a2),%d1
	clr.l %d0
	move.b 162(%a2),%d0
	lsl.l #8,%d0
	or.b 163(%a2),%d0
	lea (28,%a0),%a1
	move.w %d1,(%a1)
	lea (30,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 164(%a2),%d1
	lsl.l #8,%d1
	or.b 165(%a2),%d1
	clr.l %d0
	move.b 166(%a2),%d0
	lsl.l #8,%d0
	or.b 167(%a2),%d0
	lea (32,%a0),%a1
	move.w %d1,(%a1)
	lea (34,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 168(%a2),%d1
	lsl.l #8,%d1
	or.b 169(%a2),%d1
	clr.l %d0
	move.b 170(%a2),%d0
	lsl.l #8,%d0
	or.b 171(%a2),%d0
	lea (36,%a0),%a1
	move.w %d1,(%a1)
	lea (38,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 172(%a2),%d1
	lsl.l #8,%d1
	or.b 173(%a2),%d1
	clr.l %d0
	move.b 174(%a2),%d0
	lsl.l #8,%d0
	or.b 175(%a2),%d0
	lea (40,%a0),%a1
	move.w %d1,(%a1)
	lea (42,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 176(%a2),%d1
	lsl.l #8,%d1
	or.b 177(%a2),%d1
	clr.l %d0
	move.b 178(%a2),%d0
	lsl.l #8,%d0
	or.b 179(%a2),%d0
	lea (44,%a0),%a1
	move.w %d1,(%a1)
	lea (46,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 180(%a2),%d1
	lsl.l #8,%d1
	or.b 181(%a2),%d1
	clr.l %d0
	move.b 182(%a2),%d0
	lsl.l #8,%d0
	or.b 183(%a2),%d0
	lea (48,%a0),%a1
	move.w %d1,(%a1)
	lea (50,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 184(%a2),%d1
	lsl.l #8,%d1
	or.b 185(%a2),%d1
	clr.l %d0
	move.b 186(%a2),%d0
	lsl.l #8,%d0
	or.b 187(%a2),%d0
	lea (52,%a0),%a1
	move.w %d1,(%a1)
	lea (54,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 188(%a2),%d1
	lsl.l #8,%d1
	or.b 189(%a2),%d1
	clr.l %d0
	move.b 190(%a2),%d0
	lsl.l #8,%d0
	or.b 191(%a2),%d0
	lea (56,%a0),%a1
	move.w %d1,(%a1)
	lea (58,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 192(%a2),%d1
	lsl.l #8,%d1
	or.b 193(%a2),%d1
	clr.l %d0
	move.b 194(%a2),%d0
	lsl.l #8,%d0
	or.b 195(%a2),%d0
	lea (60,%a0),%a1
	move.w %d1,(%a1)
	lea (62,%a0),%a1
	move.w %d0,(%a1)
	clr.l %d1
	move.b 196(%a2),%d1
	lsl.l #8,%d1
	or.b 197(%a2),%d1
	clr.l %d0
	move.b 198(%a2),%d0
	lsl.l #8,%d0
	or.b 199(%a2),%d0
	lea (64,%a0),%a1
	move.w %d1,(%a1)
	lea (66,%a0),%a0
	move.w %d0,(%a0)
	pea 72(%a3)
	move.l %a3,-(%sp)
	lea (-3544,%a5),%a0
	move.l %a0,-4004(%a5)
	pea -3544(%a5)
	pea 36(%a4)
	move.l %a5,%d2
	add.l #-2426,%d2
	move.l %d2,-(%sp)
	lea f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE3newBX_,%a6
	jsr (%a6)
	lea (32,%sp),%sp
	cmp.b #2,-2409(%a5)
	jeq .L6870
	lea (-2692,%a5),%a1
	move.l %a1,-3966(%a5)
	pea 60.w
	move.l %d2,-(%sp)
	move.l %a1,-(%sp)
	jsr memcpy
	pea 72(%a3)
	move.l %a3,-(%sp)
	pea -3544(%a5)
	pea 36(%a4)
	move.l %a5,%d3
	add.l #-3222,%d3
	move.l %d3,-(%sp)
	jsr (%a6)
	lea (32,%sp),%sp
	cmp.b #2,-3205(%a5)
	jeq .L6870
	pea 60.w
	move.l %d3,-(%sp)
	pea -1310(%a5)
	jsr memcpy
	pea 60.w
	move.l -3966(%a5),-(%sp)
	pea -1370(%a5)
	jsr memcpy
	pea 120.w
	pea -1370(%a5)
	pea -792(%a5)
	jsr memcpy
	moveq #1,%d0
	move.l %d0,-832(%a5)
	move.l -4020(%a5),-828(%a5)
	move.l #320,-824(%a5)
	moveq #72,%d1
	move.l %d1,-820(%a5)
	moveq #5,%d5
	move.l %d5,-816(%a5)
	moveq #40,%d0
	move.l %d0,-812(%a5)
	move.l %d4,-840(%a5)
	move.l %d6,-836(%a5)
	move.l %a2,-804(%a5)
	move.l %d7,-800(%a5)
	move.l #128,-796(%a5)
	move.l -4012(%a5),-808(%a5)
	lea (36,%sp),%sp
	pea 98.w
	clr.l -(%sp)
	move.l -3984(%a5),%a0
	pea 168(%a0)
	jsr memset
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	sub.l %a1,%a1
	jsr -222(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -812(%a5),%d7
	move.l -816(%a5),%d5
	move.l %d7,%d1
	muls.l %d5,%d1
	move.l %d1,%a0
	lea (-40,%a0),%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (12,%sp),%sp
	tst.l %d5
	jeq .L6749
	move.l -828(%a5),%d4
	clr.l %d6
.L6748:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #4628,14676056
	add.l %d7,%d4
	cmp.l %d5,%d6
	jne .L6748
.L6749:
	jsr (%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	move.l -3984(%a5),%a1
	pea 168(%a1)
	jsr memset
	move.l %a2,%d4
	addq.l #4,%d4
	move.l %d4,-3600(%a5)
	moveq #32,%d5
	move.l %d5,-3596(%a5)
	clr.l -3608(%a5)
	clr.l -3604(%a5)
	move.w #1,-3592(%a5)
	move.l %a5,%d7
	add.l #-3608,%d7
	move.l %d7,-(%sp)
	pea 1.w
	move.l -3984(%a5),%a2
	pea 48(%a2)
	lea f__RNvMs_NtCse0kCNUpoLaZ_17amiga_bare_screen6copperINtB4_4ListNtCsh31Sm7PN0ZH_12amiga_screen6LayoutE7coloursBX_,%a2
	jsr (%a2)
	move.l %d4,-3600(%a5)
	moveq #32,%d6
	move.l %d6,-3596(%a5)
	clr.l -3608(%a5)
	clr.l -3604(%a5)
	move.w #1,-3592(%a5)
	move.l %d7,-(%sp)
	pea 1.w
	move.l -3984(%a5),%a0
	pea 108(%a0)
	jsr (%a2)
	lea (32,%sp),%sp
	move.l -3984(%a5),(%sp)
	jsr f__RNvMs0_Csh31Sm7PN0ZH_12amiga_screenNtB5_6Screen4dark
	move.l -756(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCse0kCNUpoLaZ_17amiga_bare_screen14vertical_blank,g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0
	pea 266.w
	move.l -3984(%a5),-(%sp)
	pea -2958(%a5)
	jsr memcpy
	move.w -840(%a5),%a2
	move.b -575(%a5),%d5
	lea (16,%sp),%sp
	cmp.b #2,%d5
	jeq .L6870
	pea 263.w
	pea -2956(%a5)
	move.l %d3,-(%sp)
	jsr memcpy
	move.w -1900(%a5),%d4
	move.w -1898(%a5),%d6
	pea 526.w
	pea -1896(%a5)
	move.l %d2,-(%sp)
	jsr memcpy
	lea (24,%sp),%sp
	cmp.w #2,%d4
	jeq .L6870
	pea 526.w
	move.l %d2,-(%sp)
	pea -1366(%a5)
	jsr memcpy
	pea 263.w
	move.l %d3,-(%sp)
	pea -2690(%a5)
	jsr memcpy
	move.w %d4,-1370(%a5)
	move.w %d6,-1368(%a5)
	move.w %a2,-2692(%a5)
	move.b %d5,-2427(%a5)
	move.w #255,14676126
	moveq #4,%d3
	move.l %d3,-3544(%a5)
	move.l -4004(%a5),%d2
	move.l -3544(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	move.l -3984(%a5),%a2
	clr.l (%a2)
	clr.l 4(%a2)
	moveq #1,%d4
	move.l %d4,8(%a2)
	clr.l 12(%a2)
	clr.l 16(%a2)
	clr.l 20(%a2)
	clr.l 24(%a2)
	clr.l 28(%a2)
	clr.l 32(%a2)
	clr.w 36(%a2)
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
	moveq #1,%d0
	move.l %d0,-718(%a5)
	clr.l -714(%a5)
	clr.l -710(%a5)
	clr.l -706(%a5)
	clr.l -702(%a5)
	clr.l -698(%a5)
	clr.l -694(%a5)
	clr.w -690(%a5)
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d1
	move.l %d1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d2
	move.l %d2,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d3
	move.l %d3,-3608(%a5)
	move.l -3608(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1
	move.l -1244(%a5),%a2
	move.l -1240(%a5),%d3
	lea (36,%sp),%sp
	moveq #9,%d2
	cmp.l %d3,%d2
	jcc .L6750
	move.b 9(%a2),%d5
	move.l -3628(%a5),-4008(%a5)
	move.l -3624(%a5),-4012(%a5)
	tst.b %d5
	jne .L7013
	clr.l %d0
	clr.l -4020(%a5)
.L6751:
	move.l -3632(%a5),%d4
	move.l -4012(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3624(%a5)
	tst.l %d4
	jeq .L6758
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	pea -3842(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -4008(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jls .L6758
	move.l -4012(%a5),%d3
	add.l %d4,%d3
	bfextu %d3{#0:#8},%d5
	move.b %d5,-4009(%a5)
	move.l %d3,%d6
	and.l #16777215,%d6
	move.l -3842(%a5),%a6
	move.l %d2,%d0
	add.l #5632,%d0
	move.l %d0,-3624(%a5)
	move.l %d7,%a2
	clr.l %d5
.L6759:
	pea 16.w
	pea .LC1
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d5
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d1
	cmp.l %d5,%d1
	jne .L6759
	pea 32.w
	clr.l -(%sp)
	move.l -3984(%a5),%a2
	pea 188(%a2)
	jsr memset
	pea 12.w
	clr.l -(%sp)
	pea 136(%a2)
	jsr memset
	pea 64.w
	move.l %d7,-(%sp)
	pea -3540(%a5)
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
	lea (-3668,%a5),%a0
	move.l %a0,-310(%a5)
	lea (-1370,%a5),%a1
	move.l %a1,-306(%a5)
	lea (-2692,%a5),%a2
	move.l %a2,-302(%a5)
	add.l %d2,%d4
	move.l %d4,-298(%a5)
	clr.w -294(%a5)
	move.w #5632,-292(%a5)
	move.l %a6,-290(%a5)
	move.b -4009(%a5),-262(%a5)
	clr.w %d6
	swap %d6
	move.b %d6,-261(%a5)
	move.w %d3,-260(%a5)
	move.l -4020(%a5),-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCsjMaz31S5TYM_10amiga_game4play4GAME,-286(%a5)
	moveq #1,%d5
	move.l %d5,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d6
	move.l %d6,-274(%a5)
	clr.l -270(%a5)
	clr.w -840(%a5)
	lea (36,%sp),%sp
	pea 68.w
	pea -3544(%a5)
	pea -838(%a5)
	jsr memcpy
	clr.b -770(%a5)
	pea 64.w
	pea 255.w
	move.l -3984(%a5),%a2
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
	move.l #g__RNvNtCsjMaz31S5TYM_10amiga_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_bbd24ce825e1172a21854946f111ae95_17,-3810(%a5)
	moveq #35,%d1
	move.l %d1,-3806(%a5)
	clr.b -3802(%a5)
	lea (-3810,%a5),%a0
	move.l %a0,-3718(%a5)
	moveq #1,%d2
	move.l %d2,-3714(%a5)
	clr.w -3720(%a5)
	move.b #2,-3722(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3722,%d4
	lea f__RNvMs_NtCsh31Sm7PN0ZH_12amiga_screen5boardNtB6_6Screen5board,%a2
	move.l -3966(%a5),%d3
.L6760:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6760
	move.l %a5,%d3
	add.l #-3818,%d3
	move.l %a5,%d5
	add.l #-3826,%d5
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait,%a6
.L6761:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a4,-(%sp)
	pea -1370(%a5)
	move.l %d3,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -3818(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L7014
.L6762:
	move.l -3814(%a5),%d2
	move.l %a2,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	move.l %a4,-(%sp)
	pea -1370(%a5)
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -3826(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7015
	move.l %d0,-274(%a5)
	move.l -3822(%a5),-270(%a5)
	tst.l %d2
	jeq .L7016
	clr.l %d2
	move.b (%a2),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1240(%a5),-(%sp)
	move.l -1244(%a5),-(%sp)
	lea (-3876,%a5),%a0
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game,%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -3876(%a5)
	jeq .L6769
	pea 255.w
	move.l %d2,-(%sp)
	pea 1804.w
	move.l %a4,-(%sp)
	pea -1370(%a5)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4both
	lea (24,%sp),%sp
	tst.l -3722(%a5)
	jne .L6769
	move.b -3718(%a5),%d2
	move.b -3717(%a5),%d0
.L6763:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6770
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -3984(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a4,-(%sp)
	pea -1370(%a5)
	move.l %d3,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -3818(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jne .L6762
.L7014:
	move.b -3814(%a5),%d2
	move.b -3813(%a5),%d0
	jra .L6763
.L7011:
	clr.l %d6
	clr.l %d7
	clr.l %d2
	lea (-2426,%a5),%a2
	move.l %a2,-3996(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a6
	lea (-2692,%a5),%a2
	move.l %a2,-4000(%a5)
	lea (-3222,%a5),%a2
	move.l %a2,-4004(%a5)
	lea (-3544,%a5),%a3
	move.l %d5,-3992(%a5)
.L6735:
	move.l %d2,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -3996(%a5),-(%sp)
	jsr (%a6)
	move.b -2413(%a5),-3968(%a5)
	move.l %d2,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -4000(%a5),-(%sp)
	jsr (%a6)
	move.w -2684(%a5),%d4
	lea (28,%sp),%sp
	move.l %d3,(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	pea -2958(%a5)
	jsr (%a6)
	move.b -2945(%a5),%d5
	move.l %d3,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -4004(%a5),-(%sp)
	jsr (%a6)
	lea (32,%sp),%sp
	cmp.w -3214(%a5),%d4
	jne .L6895
	cmp.b -3968(%a5),%d5
	jeq .L6736
.L6895:
	move.l %d6,%d0
	or.l -4020(%a5),%d0
	move.l %d0,-3608(%a5)
	move.l %d7,%d1
	or.l -4016(%a5),%d1
	move.l %d1,-3604(%a5)
	lea (-3608,%a5),%a2
	lea (-1370,%a5),%a0
	move.l %a0,-4024(%a5)
.L6738:
	addq.l #4,%a2
	move.l -4(%a2),-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	move.l -4024(%a5),%a1
	move.l (%a3),(%a1)
	move.l 4(%a3),4(%a1)
	move.l 8(%a3),8(%a1)
	move.l 12(%a3),12(%a1)
	lea (-1354,%a5),%a0
	move.l %a0,-4024(%a5)
	lea (16,%sp),%sp
	cmp.l -4012(%a5),%a2
	jne .L6738
	move.b -1360(%a5),%d0
	cmp.b -1344(%a5),%d0
	jne .L6739
	move.b -1359(%a5),%d1
	cmp.b -1343(%a5),%d1
	jeq .L7017
.L6739:
	addq.l #1,%d2
	moveq #1,%d0
	add.l #0,%d7
	addx.l %d0,%d6
	cmp.l -3992(%a5),%d2
	jne .L6735
	move.l -4008(%a5),%a2
	move.b %d3,(%a2)
	addq.l #1,-4008(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-4016(%a5)
	move.l -4020(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-4020(%a5)
	move.l -3988(%a5),%a2
	cmp.l -4008(%a5),%a2
	jne .L6732
	jra .L7018
.L7017:
	move.b -1358(%a5),%d5
	cmp.b -1342(%a5),%d5
	seq %d0
	neg.b %d0
	tst.b %d0
	jeq .L6739
.L6736:
	move.l %d2,%d3
	move.l -4008(%a5),%a2
	move.b %d3,(%a2)
	addq.l #1,-4008(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-4016(%a5)
	move.l -4020(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-4020(%a5)
	move.l -3988(%a5),%a2
	cmp.l -4008(%a5),%a2
	jne .L6732
	jra .L7018
.L7010:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3980(%a5)
	moveq #4,%d1
	move.l %d1,-3932(%a5)
	move.l %a5,%d0
	add.l #-3932,%d0
	move.l -3980(%a5),%d0
	clr.l %d1
	move.l -3932(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
	jra .L6724
.L7008:
	move.b #50,-3792(%a5)
	move.l (%a2),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,-4020(%a5)
	jeq .L6874
	move.b #51,-3792(%a5)
	move.l (%a2),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,-4012(%a5)
	jeq .L6875
	move.b #52,-3792(%a5)
	move.l (%a2),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%a3
	tst.l %d0
	jeq .L6876
	move.b #53,-3792(%a5)
	move.l (%a2),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%d7
	jeq .L6877
	move.b #54,-3792(%a5)
	move.l (%a2),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%d4
	jeq .L6878
	move.b #55,-3792(%a5)
	move.l (%a2),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%d3
	jeq .L6879
	move.b #56,-3792(%a5)
	move.l (%a2),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%d2
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jne .L6713
	jra .L6712
.L7009:
	move.l #24576,%d0
	add.l #-24576,%d0
	moveq #-8,%d1
	and.l %d0,%d1
	move.l %d1,-3980(%a5)
	moveq #4,%d0
	move.l %d0,-3920(%a5)
	move.l %a5,%d0
	add.l #-3920,%d0
	move.l %d1,%d0
	move.l -3920(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jne .L6722
	jra .L6715
.L6874:
	clr.l %d2
	clr.l %d3
	clr.l %d4
	clr.l %d7
	sub.l %a3,%a3
	clr.l -4012(%a5)
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jne .L6713
	jra .L6712
.L6875:
	clr.l %d2
	clr.l %d3
	clr.l %d4
	clr.l %d7
	sub.l %a3,%a3
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jne .L6713
	jra .L6712
.L6876:
	clr.l %d2
	clr.l %d3
	clr.l %d4
	clr.l %d7
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jne .L6713
	jra .L6712
.L6879:
	clr.l %d2
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jne .L6713
	jra .L6712
.L6878:
	clr.l %d2
	clr.l %d3
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jne .L6713
	jra .L6712
.L6877:
	clr.l %d2
	clr.l %d3
	clr.l %d4
	moveq #4,%d1
	move.l %d1,-3912(%a5)
	move.l %a5,%d0
	add.l #-3912,%d0
	move.l #131074,%d1
	move.l -3912(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d6
	moveq #4,%d0
	move.l %d0,-3916(%a5)
	move.l %a5,%d0
	add.l #-3916,%d0
	move.l -3916(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jne .L6713
	jra .L6712
.L7013:
	and.l #255,%d5
	clr.l %d2
	clr.l -4020(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a6
	move.l %a5,%d6
	add.l #-3786,%d6
.L6753:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	cmp.b #5,-3776(%a5)
	jne .L6754
	tst.b -3774(%a5)
	jeq .L7019
.L6754:
	cmp.l %d5,%d2
	jne .L6753
.L6757:
	move.l -4020(%a5),%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -4008(%a5),%d1
	sub.l -4012(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6751
.L6758:
	clr.b %d2
.L6771:
	moveq #4,%d0
	move.l %d0,-3544(%a5)
	move.l -4004(%a5),%d5
	move.l -3544(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	move.l -3984(%a5),%a2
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
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d6
	move.l %d6,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d0
	move.l %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	lea (-840,%a5),%a2
	move.l %a2,-3984(%a5)
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3608(%a5)
	move.l -3608(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	and.l #255,%d2
	clr.l %d1
	move.b g_switch_table_amiga_main_9(%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6839
	lsl.l #2,%d2
	move.l g_switch_table_amiga_main(%d2.l),%a0
	add.l %a0,%d1
	clr.l %d0
.L6842:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6843
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6843:
	cmp.l %d1,%a0
	jne .L6842
.L6839:
	move.l -760(%a5),%d0
	lea g_anon_e5734b89d9f0bb809343663fa972c331_50,%a0
.L6844:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6845
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6845:
	cmp.l #g_anon_e5734b89d9f0bb809343663fa972c331_50+6,%a0
	jne .L6844
	move.l -3972(%a5),-(%sp)
	move.l -3984(%a5),-(%sp)
	lea (f__RNvMNtCsjMaz31S5TYM_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_e5734b89d9f0bb809343663fa972c331_51,%a0
.L6846:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6847
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6847:
	cmp.l #g_anon_e5734b89d9f0bb809343663fa972c331_51+8,%a0
	jne .L6846
	move.l -3980(%a5),-(%sp)
	move.l -3984(%a5),-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L7020
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -2664(%a5),%d4
	move.l -2668(%a5),%d3
	move.l %d4,%d7
	muls.l %d3,%d7
	move.w %d7,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L6853
	move.l -2680(%a5),%d2
	clr.l %d5
.L6852:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6852
.L6853:
	jsr (%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	move.l -3966(%a5),%a1
	pea 168(%a1)
	jsr memset
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	move.l -2692(%a5),%a4
	move.l -2688(%a5),%a6
	move.l %a2,-(%sp)
	move.l -3984(%a5),-(%sp)
	clr.l -(%sp)
	move.l %a6,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (32,%sp),%sp
	tst.l %d0
	jne .L7021
	moveq #4,%d2
.L6850:
	move.l %d2,%d6
	lsr.l #4,%d6
	addq.l #1,%d6
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	and.l #15,%d2
	move.l #-32768,%d0
	asr.l %d2,%d0
	and.l #268435455,%d0
	move.l %d0,14676036
	move.l %d6,%d1
	add.l %d1,%d1
	move.l %d7,%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L6860
	move.l %d7,%d2
	add.l %d2,%d2
	add.l -2680(%a5),%d2
	or.w #768,%d6
	clr.l %d5
.L6859:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6859
.L6860:
	jsr (%a3)
	move.l -2660(%a5),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %a2,-(%sp)
	move.l -3984(%a5),-(%sp)
	pea 320.w
	pea 4.w
	clr.l -(%sp)
	move.l %a6,-(%sp)
	move.l %a4,-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen4text4draw.constprop.0)
	lea (44,%sp),%sp
	bftst %d0{#28:#4}
	sne %d6
	extb.l %d6
	lsr.l #4,%d0
	move.w %d4,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d4,%d1
	asr.w #1,%d1
	move.w %d0,%d5
	sub.w %d6,%d5
	cmp.w %d5,%d1
	jge .L6856
	move.w %d1,%d5
.L6856:
	move.l -2672(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6857
	moveq #14,%d0
.L6857:
	move.w %d0,%a2
	tst.w %d5
	jle .L6864
	cmp.w #2,%d1
	jle .L6864
	move.l -2680(%a5),%a4
	move.w %d5,%d6
	lsl.w #1,%d6
	sub.w %d6,%d7
	jsr (%a3)
	clr.w 14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %d6,%d0
	move.w %d0,14676068
	move.w %d7,14676064
	move.w %d7,14676070
	tst.l %d3
	jeq .L6864
	move.l %d4,%d6
	add.l %d6,%d6
	muls.l %d3,%d6
	add.l %a4,%d6
	move.w %a2,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	move.w %d0,%d7
	or.w %d5,%d7
	sub.l %a2,%a2
.L6865:
	move.l %a2,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%a2
	subq.l #2,%d5
	jeq .L7022
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d4,%d6
	cmp.l %d3,%a2
	jne .L6865
.L6864:
	jsr (%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
.L6863:
	move.l (%a2),%d1
.L6867:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6867
	move.l (%a2),%d1
	jra .L6867
.L7022:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d4,%d6
	cmp.l %d3,%a2
	jne .L6865
	jra .L6864
.L7021:
	cmp.l #316,%d0
	jls .L6854
	move.l #316,%d0
.L6854:
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6850
.L7019:
	move.l -3782(%a5),%d0
	mulu.l #2443359173,%d4:%d0
	moveq #9,%d0
	lsr.l %d0,%d4
	lsl.l #3,%d4
	pea 1.w
	clr.l %d0
	move.b -3775(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	lea (-3870,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsjMaz31S5TYM_10amiga_game
	moveq #56,%d0
	add.l %d4,%d0
	lsr.l #6,%d0
	move.l %d0,%d1
	lsl.l #4,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #8,%d1
	lea (20,%sp),%sp
	tst.w -3870(%a5)
	jne .L7023
	clr.l %d0
.L6755:
	move.l %d0,%a1
	lea 90800(%a1,%d1.l),%a0
	cmp.l -4020(%a5),%a0
	jls .L6754
	move.l %a0,-4020(%a5)
	jra .L6754
.L7023:
	move.l %d0,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	move.l %d4,%d0
	lsl.l #4,%d0
	sub.l %d4,%d0
	lsl.l #8,%d0
	jra .L6755
.L7015:
	move.b -3822(%a5),%d2
	move.b -3821(%a5),%d0
	jra .L6763
.L6770:
	cmp.b #-1,%d2
	jne .L6771
.L6769:
	moveq #2,%d0
	cmp.l -2652(%a5),%d0
	jcc .L7024
	move.l -2656(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L7025
.L6773:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3984(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6771
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5pause
	move.l -310(%a5),-(%sp)
	pea -298(%a5)
	pea -3810(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsjMaz31S5TYM_10amiga_game
	move.b -3810(%a5),%d0
	and.b #1,%d0
	eor.b #1,%d0
	lea (20,%sp),%sp
	tst.l -3808(%a5)
	sne %d1
	neg.b %d1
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
	moveq #1,%d5
	and.l %d0,%d5
	move.l %d5,-(%sp)
	pea 1.w
	jsr f__RINvNtCsjMaz31S5TYM_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press,-4020(%a5)
	move.l -3984(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-4008(%a5)
	lea (-3892,%a5),%a1
	move.l %a1,-4000(%a5)
	lea (-3896,%a5),%a0
	move.l %a0,-3996(%a5)
	move.l %a2,-4012(%a5)
	move.l -3984(%a5),%d5
.L6784:
	pea -3882(%a5)
	move.l -4020(%a5),%a2
	jsr (%a2)
	addq.l #4,%sp
	cmp.b #-1,-3882(%a5)
	jne .L6785
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6787
	move.l -4012(%a5),%a2
	move.l (%a2),%d3
	move.l -18(%a5),%d4
	move.l %d3,%d2
	sub.l %d4,%d2
	moveq #10,%d0
	cmp.l %d2,%d0
	jcc .L6789
	moveq #10,%d2
.L6789:
	move.l %d3,-18(%a5)
	cmp.l %d3,%d4
	jne .L6885
.L6798:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6791
	and.b #1,%d0
.L6792:
	jeq .L6803
.L6946:
	move.b -2(%a5),%d0
.L6802:
	tst.b %d0
	jne .L6803
	move.l %d3,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L7026
.L6803:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6804
	and.w #255,%d0
	move.w %d0,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+224
.L6804:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6805
	tst.b %d0
	jne .L7027
.L6806:
	move.w -840(%a5),%d1
	move.b %d1,%d6
	and.b #1,%d6
	btst #0,%d1
	jeq .L6812
	move.w -838(%a5),%a1
	sub.l %a0,%a0
.L6811:
	cmp.w #2,-618(%a5)
	jeq .L6888
	move.l -488(%a5),%a2
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L7028
	clr.l %d0
	move.b (%a2),%d0
	lsl.l #8,%d0
	or.b 1(%a2),%d0
	move.l %d0,%a2
	cmp.l #319,%d0
	jls .L7029
.L6813:
	move.w #159,%d0
	cmp.w %a1,%d0
	jge .L6889
	clr.l %d0
	move.w %a1,%d0
	move.l %d0,%a1
	lea (-160,%a1),%a1
	move.l %a2,%d0
	add.l #-320,%d0
	cmp.l %d0,%a1
	jcc .L6816
	move.l %a1,%d0
.L6816:
	lsl.l #8,%d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jne .L7030
.L6817:
	move.l %a1,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d6
	jne .L6820
	cmp.b #1,13(%a0)
	jne .L6820
	tst.b -2(%a5)
	jne .L6820
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	lea g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586(%d0.l*2),%a0
	move.w 152(%a0),%d0
	add.w %d2,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6820:
	move.l -306(%a5),%a0
	move.w -336(%a5),144(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6821
	or.b %d3,%d0
	jne .L6822
.L6823:
	btst #0,-656(%a5)
	jne .L6827
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6805
	tst.b %d2
	jne .L7031
	move.b -2(%a5),%d2
	jne .L6836
	clr.l %d3
.L6871:
	move.b -208(%a5),%d0
	cmp.b #16,%d0
	jhi .L6805
	add.l %d3,%d3
	cmp.b %d2,%d0
	jeq .L7032
.L6832:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -4008(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6835
.L6838:
	move.l -4012(%a5),%a2
	move.l (%a2),%a0
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6836:
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6784
.L6885:
	clr.l %d6
	move.b -655(%a5),%d1
	and.b #1,%d1
	move.w %d1,%a0
.L6790:
	addq.l #1,%d6
	move.b -1(%a5),%d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L6886
.L7034:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6887
.L7035:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L7033
.L6795:
	cmp.l %d2,%d6
	jcc .L6798
	addq.l #1,%d6
	move.b -1(%a5),%d0
	move.w %a0,%d1
	tst.b %d1
	jne .L7034
.L6886:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L7035
.L6887:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6795
.L7033:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6787
	btst #0,%d0
	jne .L6798
	cmp.l %d2,%d6
	jcc .L6798
	move.b -655(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a0
	jra .L6790
.L7025:
	pea 8.w
	move.l -3984(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3888,%d2
	move.l #f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press,-4020(%a5)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show,%a4
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle,%a6
.L6774:
	move.l %d2,-(%sp)
	move.l -4020(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3888(%a5)
	jne .L6775
.L7037:
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L7036
	move.l -3984(%a5),-(%sp)
	jsr (%a4)
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	move.l %d2,-(%sp)
	move.l -4020(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3888(%a5)
	jeq .L7037
.L6775:
	move.l %d2,-(%sp)
	move.l -3984(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6774
.L7027:
	and.l #255,%d0
	lsl.l #4,%d0
	move.l %d5,%a2
	lea 6(%a2,%d0.l),%a1
	move.b -653(%a5),%d0
	lea (6,%a2),%a0
.L6808:
	cmp.b 12(%a0),%d0
	jeq .L7038
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L6808
	jra .L6806
.L6888:
	move.w #320,%a2
	jra .L6813
.L7036:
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
	add.l #-3834,%d6
	move.l %d6,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -3834(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7039
.L6780:
	move.l %d0,-274(%a5)
	move.l -3830(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+252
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
	jra .L6773
.L6785:
	pea -3882(%a5)
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6784
.L6791:
	move.b %d0,%d6
	and.b #1,%d6
	move.l %d5,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6803
	tst.b %d6
	jne .L6946
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6802
.L6812:
	move.w -242(%a5),%a1
	lea (160,%a1),%a1
	sub.l %a0,%a0
	moveq #1,%d6
	jra .L6811
.L7030:
	tst.w %d1
	jne .L6890
	moveq #22,%d4
	clr.l %d3
.L6819:
	addq.l #1,%d3
	move.l %d0,%d1
	sub.l %a1,%d1
	muls.l %d4,%d1
	asr.l #8,%d1
	add.l %d1,%a1
	cmp.l %d2,%d3
	jne .L6819
	move.l %a1,-246(%a5)
	jra .L6817
.L6827:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6836
	move.b -658(%a5),%d2
	clr.l %d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6871
.L6805:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6889:
	clr.l %d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jeq .L6817
	jra .L7030
.L6821:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6823
.L6822:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L7040
	clr.l %d2
	clr.b %d3
.L6825:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3892(%a5)
	move.l -4000(%a5),%a2
	move.l -3892(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8
	move.l -3958(%a5),g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3896(%a5)
	move.l -3996(%a5),%d2
	move.l -3896(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6823
.L7039:
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4wait,%a2
.L6779:
	move.b -3830(%a5),%d0
	cmp.b #1,%d0
	jls .L7041
	clr.l %d1
	move.b -3829(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -3984(%a5),-(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4need
	move.l -3834(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6779
	move.l %d0,-274(%a5)
	move.l -3830(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586+252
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
	jra .L6773
.L6890:
	moveq #11,%d4
	clr.l %d3
	jra .L6819
.L7041:
	clr.l %d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6771
	jra .L6773
.L7040:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3864,%a5),%a0
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4find_llvm_8376275219768997586
	lea (16,%sp),%sp
	btst #0,-3863(%a5)
	jeq .L6823
	move.l -3862(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store5bytes_llvm_8376275219768997586
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6823
	move.l %d1,-3958(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3892(%a5)
	move.l -4000(%a5),%a2
	move.l -3892(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8
	move.l -3958(%a5),g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3896(%a5)
	move.l -3996(%a5),%d2
	move.l -3896(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6823
.L7031:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6836
	clr.l %d3
	move.b %d2,%d3
	jra .L6871
.L7032:
	tst.l %d3
	jeq .L6836
	move.l %d5,%a0
	lea (150,%a0),%a0
	clr.l %d0
.L6833:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6832
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6833
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsjMaz31S5TYM_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6784
.L6835:
	moveq #-17,%d6
	not.b %d6
	add.l %a5,%d6
	add.l %d3,%d6
	lea (-240,%a5),%a2
	clr.b %d3
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,%a6
.L6837:
	addq.l #2,%a2
	move.l -302(%a5),%a4
	clr.l %d0
	move.w -2(%a2),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	clr.l %d2
	move.b %d3,%d2
	addq.b #1,%d3
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l -266(%a5),-(%sp)
	jsr (%a6)
	lea (24,%sp),%sp
	cmp.l %a2,%d6
	jeq .L6838
	addq.l #2,%a2
	move.l -302(%a5),%a4
	clr.l %d0
	move.w -2(%a2),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	clr.l %d2
	move.b %d3,%d2
	addq.b #1,%d3
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	move.l -266(%a5),-(%sp)
	jsr (%a6)
	lea (24,%sp),%sp
	cmp.l %a2,%d6
	jne .L6837
	jra .L6838
.L7026:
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
	move.l -302(%a5),%a2
	move.l %a2,%d6
	addq.l #4,%d6
	pea 200.w
	pea 11.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_35_llvm_4900514268051886833
	move.l %d6,%a0
	move.l (%a0),-(%sp)
	move.l (%a2),-(%sp)
	move.l %a4,-(%sp)
	lea f__RNvMNtCsjMaz31S5TYM_10amiga_game4rowsNtB2_4Rows3add,%a6
	jsr (%a6)
	pea 207.w
	pea 15.w
	pea g_anon_e5734b89d9f0bb809343663fa972c331_16_llvm_4900514268051886833
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l (%a2),-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (48,%sp),%sp
	jra .L6803
.L6787:
	move.b %d1,%d2
	jra .L6771
.L7038:
	move.w -840(%a5),%d1
	move.b %d1,%d6
	and.b #1,%d6
	btst #0,%d1
	jne .L6810
	move.w 4(%a0),%a1
	jra .L6811
.L6810:
	move.w -838(%a5),%a1
	clr.b %d6
	jra .L6811
.L7016:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7028:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7024:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7029:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L7020:
	pea g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6750:
	pea g_anon_bfb1c096c034541d8c984892fa3fb0ab_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7012:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	amiga_main, .-amiga_main
	.section	.text.input_events,"ax",@progbits
	.align	2
	.globl	input_events
	.type	input_events, @function
input_events:
	subq.l #8,%sp
	movem.l #12294,-(%sp)
	move.l 28(%sp),%a5
.L7043:
	tst.l %a5
	jeq .L7042
.L7045:
	cmp.b #1,4(%a5)
	jeq .L7054
.L7046:
	move.l (%a5),%a5
	tst.l %a5
	jne .L7045
.L7042:
	movem.l (%sp)+,#24588
	addq.l #8,%sp
	rts
.L7054:
	tst.b 7(%a5)
	jmi .L7046
	btst #1,8(%a5)
	jne .L7046
	moveq #4,%d1
	move.l %d1,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7047
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d1
	move.l %d1,%a6
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES(%d1.l*4),%a6
	move.l %d2,(%a6)
	move.b %d0,(%a1)
.L7047:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	tst.l %a5
	jne .L7045
	jra .L7042
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12336,-(%sp)
.L7056:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a1
	move.l %d0,%d2
	sub.l %d1,%d2
	extb.l %d2
	lea (%a1,%d2.l),%a0
	tst.l %a0
	jlt .L7074
	cmp.w #319,%a0
	jls .L7058
	move.w #319,%a0
.L7058:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	extb.l %d0
	add.l %d2,%d0
	jmi .L7075
	cmp.l #255,%d0
	jls .L7060
	moveq #0,%d0
	not.b %d0
.L7060:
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
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L7062
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,16(%sp)
	cmp.b 16(%sp),%d0
	jeq .L7062
	and.l #255,%d1
	move.l %d1,%a3
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES(%d1.l*4),%a3
	move.l %d3,(%a3)
	move.b %d0,(%a2)
.L7062:
	move.w %a1,%d0
	and.b %d0,%d2
	jeq .L7065
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7065
	and.l #255,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES(%d1.l*4),%a2
	move.l %a0,(%a2)
	move.b %d0,(%a1)
.L7065:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L7067
	jsr f__RNvCse0kCNUpoLaZ_17amiga_bare_screen14vertical_blank
.L7067:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L7055
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	jra f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L7068:
.L7055:
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	rts
.L7075:
	clr.l %d0
	jra .L7060
.L7074:
	sub.l %a0,%a0
	jra .L7058
	.size	vertical_blank, .-vertical_blank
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
.L7077:
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	lea (20,%sp),%sp
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
	.size	__umoddi3, .-__umoddi3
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
.L7080:
	btst #5,%d0
	jne .L7081
	tst.l %d0
	jne .L7088
	move.l %d1,%d0
	move.l %a0,%d1
.L7082:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7081:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	clr.l %d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7088:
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
	.section	.text.__muldi3,"ax",@progbits
	.align	2
	.weak	__muldi3
	.type	__muldi3, @function
__muldi3:
	lea (-12,%sp),%sp
	movem.l #16176,-(%sp)
	move.l 52(%sp),%d3
	move.l 60(%sp),%d2
.L7090:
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
.L7093:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L7099
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jlt .L7100
.L7095:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l %d2,%a0
	move.l (%a0),%d0
	move.l 4(%a0),%d1
	move.l %a5,%d2
	eor.l %d2,%d3
	lea (20,%sp),%sp
	jmi .L7101
.L7092:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7101:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7100:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l %d2,%a0
	move.l (%a0),%d0
	move.l 4(%a0),%d1
	move.l %a5,%d2
	eor.l %d2,%d3
	lea (20,%sp),%sp
	jpl .L7092
	jra .L7101
.L7099:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jge .L7095
	jra .L7100
	.size	__divdi3, .-__divdi3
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
.L7103:
	btst #5,%d0
	jne .L7104
	tst.l %d0
	jne .L7111
	move.l %d1,%d0
	move.l %a0,%d1
.L7105:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7104:
	and.l #31,%d0
	lsr.l %d0,%d1
	clr.l %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7111:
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
.L7113:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L7119
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L7120
.L7115:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L7121
.L7112:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7121:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7120:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jge .L7112
	jra .L7121
.L7119:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L7115
	jra .L7120
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L7123:
	btst #5,%d1
	jne .L7124
	tst.l %d1
	jne .L7131
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L7125:
	move.l (%sp)+,%d2
	rts
.L7124:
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
.L7131:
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
.L7133:
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	lea (20,%sp),%sp
	move.l (%a5),%d0
	move.l 4(%a5),%d1
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
	.size	__udivdi3, .-__udivdi3
	.section	.rodata.g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030,"a"
	.type	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030, @object
	.size	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030, 11
g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030:
	.string	"<redacted>"
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_17,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_17, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_17, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\020"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_16,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_16, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_16, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\r"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_14,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_14, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_14, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"-"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_13,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_13, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_13, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"."
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_12,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_12, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_12, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	","
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_11,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_11, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_11, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"9"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_10,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_10, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_10, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"C"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_9,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_9, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_9, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"D"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_8,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_8, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_8, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"G"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_7,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_7, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_7, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"v"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_6,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_6, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_6, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"m"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_4,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_4, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_4, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"!"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_3,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_3, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_3, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"E"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_2,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_2, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_2, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_2:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"4"
	.zero	3
	.section	.rodata.g_anon_1a184c012b303bf555d7a9f09b56904f_1,"a"
	.align	2
	.type	g_anon_1a184c012b303bf555d7a9f09b56904f_1, @object
	.size	g_anon_1a184c012b303bf555d7a9f09b56904f_1, 16
g_anon_1a184c012b303bf555d7a9f09b56904f_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"I"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_23,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_23, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_23, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_23:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"]"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_22,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_22, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_22, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_22:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\\"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_21,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_21, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_21, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"P"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_20,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_20, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_20, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\202"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_19,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_19, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_19, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\204"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_18,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_18, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_18, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_18:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"u"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_17,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_17, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_17, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"r"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_16,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_16, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_16, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"x"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_15,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_15, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_15, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\207"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_14,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_14, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_14, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"o"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_13,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_13, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_13, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"k"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_12,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_12, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_12, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\236"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_11,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_11, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_11, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001{"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_10,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_10, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_10, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\202"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_9,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_9, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_9, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\001"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_7,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_7, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_7, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"s"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_6,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_6, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_6, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\206"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_5,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_5, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_5, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\205"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_4,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_4, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_4, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"&"
	.zero	3
	.section	.rodata.g_anon_5e5280091ecd971e7a3cf1b7817a015a_3,"a"
	.align	2
	.type	g_anon_5e5280091ecd971e7a3cf1b7817a015a_3, @object
	.size	g_anon_5e5280091ecd971e7a3cf1b7817a015a_3, 16
g_anon_5e5280091ecd971e7a3cf1b7817a015a_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"'"
	.zero	3
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_13,"a"
	.align	2
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_13, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_13, 16
g_anon_899e161e820d6226fd4e07e7bd99577f_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.data.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7HANDLER,"aw"
	.align	2
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7HANDLER, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7HANDLER, 22
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7HANDLER:
	.zero	8
	.ascii	"\002d"
	.long	g_anon_899e161e820d6226fd4e07e7bd99577f_10
	.zero	4
	.long	input_stub
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_11,"a"
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_11, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_11, 13
g_anon_899e161e820d6226fd4e07e7bd99577f_11:
	.string	"input.device"
	.section	.data.g__RNvNtCs54UWyXZgFMc_10amiga_bare4time6SERVER,"aw"
	.align	2
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time6SERVER, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time6SERVER, 22
g__RNvNtCs54UWyXZgFMc_10amiga_bare4time6SERVER:
	.zero	8
	.ascii	"\002\n"
	.long	g_anon_899e161e820d6226fd4e07e7bd99577f_10
	.zero	4
	.long	vertical_blank_stub
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_10,"a"
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_10, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_10, 7
g_anon_899e161e820d6226fd4e07e7bd99577f_10:
	.string	"gannet"
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_8,"a"
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_8, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_8, 12
g_anon_899e161e820d6226fd4e07e7bd99577f_8:
	.string	"dos.library"
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_7,"a"
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_7, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_7, 17
g_anon_899e161e820d6226fd4e07e7bd99577f_7:
	.string	"graphics.library"
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_6,"a"
	.align	2
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_6, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_6, 16
g_anon_899e161e820d6226fd4e07e7bd99577f_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\004"
	.zero	3
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_4,"a"
	.align	2
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_4, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_4, 16
g_anon_899e161e820d6226fd4e07e7bd99577f_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\026"
	.zero	3
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_3,"a"
	.align	2
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_3, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_3, 16
g_anon_899e161e820d6226fd4e07e7bd99577f_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\371"
	.zero	3
	.section	.rodata.g_anon_899e161e820d6226fd4e07e7bd99577f_1,"a"
	.align	2
	.type	g_anon_899e161e820d6226fd4e07e7bd99577f_1, @object
	.size	g_anon_899e161e820d6226fd4e07e7bd99577f_1, 16
g_anon_899e161e820d6226fd4e07e7bd99577f_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"8"
	.zero	3
	.section	.rodata.g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE,"a"
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE, 1
g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN,"aw",@nobits
	.align	2
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN, 24
g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN:
	.zero	24
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input8COUNTERS_0,"aw",@nobits
	.align	2
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input8COUNTERS_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input8COUNTERS_0, 2
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input8COUNTERS_0:
	.zero	2
	.section	.data.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST,"aw"
	.align	2
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST, 48
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7BUTTONS_0,"aw",@nobits
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7BUTTONS_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7BUTTONS_0, 1
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7BUTTONS_0:
	.zero	1
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES,"aw",@nobits
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES, 64
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES:
	.zero	64
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,"aw",@nobits
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS, 16
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS:
	.zero	16
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,"aw",@nobits
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0, 1
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0:
	.zero	1
	.section	.data.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT,"aw"
	.align	2
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT, 34
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,"aw",@nobits
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0, 1
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0:
	.zero	1
	.section	.data.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,"aw"
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0, 4
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0:
	.zero	3
	.ascii	"d"
	.section	.data.g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,"aw"
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0, 4
g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0:
	.zero	3
	.ascii	"\240"
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0, 4
g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0:
	.zero	4
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1,"aw",@nobits
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1, 4
g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1:
	.zero	4
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0, 4
g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0:
	.zero	4
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0, 4
g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0:
	.zero	4
	.section	.bss.g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0, @object
	.size	g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0, 4
g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0:
	.zero	4
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001("
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0016"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001#"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001c"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001~"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\222"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\220"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001m"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001h"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001g"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001C"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"|"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001 "
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001$"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\r"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\n"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001/"
	.zero	3
	.section	.rodata.g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896,"a"
	.align	2
	.type	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896, @object
	.size	g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896, 16
g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001."
	.zero	3
	.section	.rodata.g_anon_a6538311fcf8287a8aeaa6ae56e662c2_35,"a"
	.align	2
	.type	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_35, @object
	.size	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_35, 16
g_anon_a6538311fcf8287a8aeaa6ae56e662c2_35:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"W"
	.zero	3
	.section	.rodata.g_anon_a6538311fcf8287a8aeaa6ae56e662c2_23,"a"
	.align	2
	.type	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_23, @object
	.size	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_23, 16
g_anon_a6538311fcf8287a8aeaa6ae56e662c2_23:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\304"
	.zero	3
	.section	.rodata.g_anon_a6538311fcf8287a8aeaa6ae56e662c2_21_llvm_11849516039640794689,"a"
	.align	2
	.type	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_21_llvm_11849516039640794689, @object
	.size	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_21_llvm_11849516039640794689, 16
g_anon_a6538311fcf8287a8aeaa6ae56e662c2_21_llvm_11849516039640794689:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\242"
	.zero	3
	.section	.rodata.g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689,"a"
	.align	2
	.type	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689, @object
	.size	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689, 16
g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\225"
	.zero	3
	.section	.rodata.g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689,"a"
	.align	2
	.type	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689, @object
	.size	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689, 16
g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\222"
	.zero	3
	.section	.rodata.g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1,"a"
	.align	2
	.type	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1, @object
	.size	g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1, 16
g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\254"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_59,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_59, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_59, 16
g_anon_36683225439e53b7ed2c8edfda26a160_59:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002j"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_58,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_58, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_58, 16
g_anon_36683225439e53b7ed2c8edfda26a160_58:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002e"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_57,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_57, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_57, 16
g_anon_36683225439e53b7ed2c8edfda26a160_57:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002Z"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_56,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_56, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_56, 16
g_anon_36683225439e53b7ed2c8edfda26a160_56:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002E"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_55,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_55, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_55, 16
g_anon_36683225439e53b7ed2c8edfda26a160_55:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0021"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_54,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_54, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_54, 16
g_anon_36683225439e53b7ed2c8edfda26a160_54:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002("
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_53,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_53, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_53, 16
g_anon_36683225439e53b7ed2c8edfda26a160_53:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002'"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_52,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_52, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_52, 16
g_anon_36683225439e53b7ed2c8edfda26a160_52:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\021"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_51,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_51, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_51, 16
g_anon_36683225439e53b7ed2c8edfda26a160_51:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\006"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_50,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_50, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_50, 16
g_anon_36683225439e53b7ed2c8edfda26a160_50:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\371"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_49,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_49, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_49, 16
g_anon_36683225439e53b7ed2c8edfda26a160_49:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\270"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_48,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_48, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_48, 16
g_anon_36683225439e53b7ed2c8edfda26a160_48:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\267"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_47,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_47, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_47, 16
g_anon_36683225439e53b7ed2c8edfda26a160_47:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\327"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_43,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_43, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_43, 16
g_anon_36683225439e53b7ed2c8edfda26a160_43:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\212"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_42,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_42, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_42, 16
g_anon_36683225439e53b7ed2c8edfda26a160_42:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\335"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_41,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_41, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_41, 16
g_anon_36683225439e53b7ed2c8edfda26a160_41:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001Z"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_40,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_40, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_40, 16
g_anon_36683225439e53b7ed2c8edfda26a160_40:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001H"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_39,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_39, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_39, 16
g_anon_36683225439e53b7ed2c8edfda26a160_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"g"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_38,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_38, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_38, 16
g_anon_36683225439e53b7ed2c8edfda26a160_38:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"Z"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_37,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_37, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_37, 16
g_anon_36683225439e53b7ed2c8edfda26a160_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"V"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_36,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_36, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_36, 16
g_anon_36683225439e53b7ed2c8edfda26a160_36:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"M"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_35,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_35, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_35, 16
g_anon_36683225439e53b7ed2c8edfda26a160_35:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"J"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_34,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_34, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_34, 16
g_anon_36683225439e53b7ed2c8edfda26a160_34:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\347"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_33,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_33, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_33, 16
g_anon_36683225439e53b7ed2c8edfda26a160_33:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\036"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_32,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_32, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_32, 16
g_anon_36683225439e53b7ed2c8edfda26a160_32:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\306"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_30,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_30, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_30, 16
g_anon_36683225439e53b7ed2c8edfda26a160_30:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\007"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_29,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_29, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_29, 16
g_anon_36683225439e53b7ed2c8edfda26a160_29:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\023"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_28,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_28, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_28, 16
g_anon_36683225439e53b7ed2c8edfda26a160_28:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"H"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_27,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_27, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_27, 16
g_anon_36683225439e53b7ed2c8edfda26a160_27:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	":"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_24,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_24, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_24, 16
g_anon_36683225439e53b7ed2c8edfda26a160_24:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\035"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_22,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_22, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_22, 16
g_anon_36683225439e53b7ed2c8edfda26a160_22:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"t"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_21,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_21, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_21, 16
g_anon_36683225439e53b7ed2c8edfda26a160_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"{"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_20,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_20, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_20, 16
g_anon_36683225439e53b7ed2c8edfda26a160_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"+"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_19,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_19, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_19, 16
g_anon_36683225439e53b7ed2c8edfda26a160_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"7"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_17,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_17, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_17, 16
g_anon_36683225439e53b7ed2c8edfda26a160_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\253"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_15,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_15, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_15, 16
g_anon_36683225439e53b7ed2c8edfda26a160_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\241"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_14,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_14, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_14, 16
g_anon_36683225439e53b7ed2c8edfda26a160_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\231"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_13,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_13, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_13, 16
g_anon_36683225439e53b7ed2c8edfda26a160_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"c"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_12,"a"
	.align	4
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_12, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_12, 2252
g_anon_36683225439e53b7ed2c8edfda26a160_12:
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
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_11,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_11, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_11, 16
g_anon_36683225439e53b7ed2c8edfda26a160_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\312"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_10,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_10, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_10, 16
g_anon_36683225439e53b7ed2c8edfda26a160_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\336"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_9,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_9, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_9, 16
g_anon_36683225439e53b7ed2c8edfda26a160_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\350"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_8,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_8, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_8, 16
g_anon_36683225439e53b7ed2c8edfda26a160_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\275"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_7,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_7, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_7, 16
g_anon_36683225439e53b7ed2c8edfda26a160_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\003)"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_6,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_6, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_6, 16
g_anon_36683225439e53b7ed2c8edfda26a160_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001>"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_5,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_5, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_5, 16
g_anon_36683225439e53b7ed2c8edfda26a160_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001o"
	.zero	3
	.section	.rodata.g_anon_36683225439e53b7ed2c8edfda26a160_3,"a"
	.align	2
	.type	g_anon_36683225439e53b7ed2c8edfda26a160_3, @object
	.size	g_anon_36683225439e53b7ed2c8edfda26a160_3, 16
g_anon_36683225439e53b7ed2c8edfda26a160_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001p"
	.zero	3
	.section	.rodata.g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_6,"a"
	.align	2
	.type	g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_6, @object
	.size	g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_6, 16
g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_4,"a"
	.align	2
	.type	g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_4, @object
	.size	g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_4, 16
g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_3,"a"
	.align	2
	.type	g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_3, @object
	.size	g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_3, 16
g_anon_e7b0337b93ee5b1aebb3cb062a9b215f_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCse0kCNUpoLaZ_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0, 4
g__RNvCse0kCNUpoLaZ_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_73ebbb635eb1883826e4b54df23a8e50_9,"a"
	.align	2
	.type	g_anon_73ebbb635eb1883826e4b54df23a8e50_9, @object
	.size	g_anon_73ebbb635eb1883826e4b54df23a8e50_9, 20
g_anon_73ebbb635eb1883826e4b54df23a8e50_9:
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
	.section	.rodata.g_anon_73ebbb635eb1883826e4b54df23a8e50_7,"a"
	.type	g_anon_73ebbb635eb1883826e4b54df23a8e50_7, @object
	.size	g_anon_73ebbb635eb1883826e4b54df23a8e50_7, 1
g_anon_73ebbb635eb1883826e4b54df23a8e50_7:
	.ascii	">"
	.section	.rodata.g_anon_73ebbb635eb1883826e4b54df23a8e50_6,"a"
	.type	g_anon_73ebbb635eb1883826e4b54df23a8e50_6, @object
	.size	g_anon_73ebbb635eb1883826e4b54df23a8e50_6, 1
g_anon_73ebbb635eb1883826e4b54df23a8e50_6:
	.ascii	"<"
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_21,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_21, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_21, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_20,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_20, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_20, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_19,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_19, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_19, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_16,"a"
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_16, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_16, 2
g_anon_bfb1c096c034541d8c984892fa3fb0ab_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_15,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_15, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_15, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_14,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_14, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_14, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_13,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_13, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_13, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_12,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_12, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_12, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_11,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_11, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_11, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_9,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_9, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_9, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_8,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_8, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_8, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_6,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_6, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_6, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_4,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_4, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_4, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_3,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_3, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_3, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_bfb1c096c034541d8c984892fa3fb0ab_1,"a"
	.align	2
	.type	g_anon_bfb1c096c034541d8c984892fa3fb0ab_1, @object
	.size	g_anon_bfb1c096c034541d8c984892fa3fb0ab_1, 16
g_anon_bfb1c096c034541d8c984892fa3fb0ab_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"a"
	.zero	3
	.section	.data.g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER,"aw"
	.align	4
	.type	g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER, @object
	.size	g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER, 204
g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER:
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
	.section	.rodata.g_anon_6517427479b741de6665fbf493863beb_7,"a"
	.align	2
	.type	g_anon_6517427479b741de6665fbf493863beb_7, @object
	.size	g_anon_6517427479b741de6665fbf493863beb_7, 16
g_anon_6517427479b741de6665fbf493863beb_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"@"
	.zero	3
	.section	.rodata.g_anon_6517427479b741de6665fbf493863beb_5,"a"
	.align	2
	.type	g_anon_6517427479b741de6665fbf493863beb_5, @object
	.size	g_anon_6517427479b741de6665fbf493863beb_5, 16
g_anon_6517427479b741de6665fbf493863beb_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\331"
	.zero	3
	.section	.rodata.g_anon_6517427479b741de6665fbf493863beb_4,"a"
	.align	2
	.type	g_anon_6517427479b741de6665fbf493863beb_4, @object
	.size	g_anon_6517427479b741de6665fbf493863beb_4, 16
g_anon_6517427479b741de6665fbf493863beb_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\345"
	.zero	3
	.section	.rodata.g_anon_6517427479b741de6665fbf493863beb_3,"a"
	.align	2
	.type	g_anon_6517427479b741de6665fbf493863beb_3, @object
	.size	g_anon_6517427479b741de6665fbf493863beb_3, 16
g_anon_6517427479b741de6665fbf493863beb_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\033"
	.zero	3
	.section	.rodata.g_switch_table_amiga_main_9,"a"
	.align	4
	.type	g_switch_table_amiga_main_9, @object
	.size	g_switch_table_amiga_main_9, 4
g_switch_table_amiga_main_9:
	.ascii	"\022\"\033\031"
	.section	.rodata.g_switch_table_amiga_main,"a"
	.align	4
	.type	g_switch_table_amiga_main, @object
	.size	g_switch_table_amiga_main, 16
g_switch_table_amiga_main:
	.long	g_anon_e5734b89d9f0bb809343663fa972c331_46
	.long	g_anon_e5734b89d9f0bb809343663fa972c331_47
	.long	g_anon_e5734b89d9f0bb809343663fa972c331_48
	.long	g_anon_e5734b89d9f0bb809343663fa972c331_49
	.section	.bss.g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586,"aw",@nobits
	.align	2
	.type	g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586, @object
	.size	g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586, 256
g__RNvNtCsjMaz31S5TYM_10amiga_game4told4TOLD_llvm_8376275219768997586:
	.zero	256
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_51,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_51, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_51, 8
g_anon_e5734b89d9f0bb809343663fa972c331_51:
	.ascii	", other "
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_50,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_50, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_50, 6
g_anon_e5734b89d9f0bb809343663fa972c331_50:
	.ascii	" Chip "
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_49,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_49, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_49, 25
g_anon_e5734b89d9f0bb809343663fa972c331_49:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_48,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_48, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_48, 27
g_anon_e5734b89d9f0bb809343663fa972c331_48:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_47,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_47, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_47, 34
g_anon_e5734b89d9f0bb809343663fa972c331_47:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_46,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_46, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_46, 18
g_anon_e5734b89d9f0bb809343663fa972c331_46:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_43_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_43_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_43_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_43_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_42_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_42_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_42_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_42_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_41_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_40_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_40_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_40_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_40_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_39_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_39_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_39_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_39_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_37_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_35_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_35_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_35_llvm_4900514268051886833, 11
g_anon_e5734b89d9f0bb809343663fa972c331_35_llvm_4900514268051886833:
	.ascii	"Begin again"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_34_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_34_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_34_llvm_4900514268051886833, 20
g_anon_e5734b89d9f0bb809343663fa972c331_34_llvm_4900514268051886833:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_33_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_33_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_33_llvm_4900514268051886833, 41
g_anon_e5734b89d9f0bb809343663fa972c331_33_llvm_4900514268051886833:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_32_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_32_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_32_llvm_4900514268051886833, 39
g_anon_e5734b89d9f0bb809343663fa972c331_32_llvm_4900514268051886833:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_31_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_31_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_31_llvm_4900514268051886833, 45
g_anon_e5734b89d9f0bb809343663fa972c331_31_llvm_4900514268051886833:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_30_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_30_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_30_llvm_4900514268051886833, 48
g_anon_e5734b89d9f0bb809343663fa972c331_30_llvm_4900514268051886833:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_29_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_29_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_29_llvm_4900514268051886833, 38
g_anon_e5734b89d9f0bb809343663fa972c331_29_llvm_4900514268051886833:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_28_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_28_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_28_llvm_4900514268051886833, 47
g_anon_e5734b89d9f0bb809343663fa972c331_28_llvm_4900514268051886833:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_27_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_27_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_27_llvm_4900514268051886833, 48
g_anon_e5734b89d9f0bb809343663fa972c331_27_llvm_4900514268051886833:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_26_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_26_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_26_llvm_4900514268051886833, 45
g_anon_e5734b89d9f0bb809343663fa972c331_26_llvm_4900514268051886833:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_25_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_25_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_25_llvm_4900514268051886833, 43
g_anon_e5734b89d9f0bb809343663fa972c331_25_llvm_4900514268051886833:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_24_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_24_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_24_llvm_4900514268051886833, 15
g_anon_e5734b89d9f0bb809343663fa972c331_24_llvm_4900514268051886833:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_23_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_23_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_23_llvm_4900514268051886833, 9
g_anon_e5734b89d9f0bb809343663fa972c331_23_llvm_4900514268051886833:
	.ascii	"No, go on"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_22_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_22_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_22_llvm_4900514268051886833, 39
g_anon_e5734b89d9f0bb809343663fa972c331_22_llvm_4900514268051886833:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_21_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_21_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_21_llvm_4900514268051886833, 8
g_anon_e5734b89d9f0bb809343663fa972c331_21_llvm_4900514268051886833:
	.ascii	"Sound on"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_20_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_20_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_20_llvm_4900514268051886833, 9
g_anon_e5734b89d9f0bb809343663fa972c331_20_llvm_4900514268051886833:
	.ascii	"Sound off"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_19_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_19_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_19_llvm_4900514268051886833, 4
g_anon_e5734b89d9f0bb809343663fa972c331_19_llvm_4900514268051886833:
	.ascii	"Load"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_18_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_18_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_18_llvm_4900514268051886833, 4
g_anon_e5734b89d9f0bb809343663fa972c331_18_llvm_4900514268051886833:
	.ascii	"Save"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_17_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_17_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_17_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_17_llvm_4900514268051886833:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_16_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_16_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_16_llvm_4900514268051886833, 15
g_anon_e5734b89d9f0bb809343663fa972c331_16_llvm_4900514268051886833:
	.ascii	"About this game"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833, 11
g_anon_e5734b89d9f0bb809343663fa972c331_15_llvm_4900514268051886833:
	.ascii	"How to play"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_14_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_14_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_14_llvm_4900514268051886833, 10
g_anon_e5734b89d9f0bb809343663fa972c331_14_llvm_4900514268051886833:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_13_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_13_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_13_llvm_4900514268051886833, 20
g_anon_e5734b89d9f0bb809343663fa972c331_13_llvm_4900514268051886833:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_12_llvm_4900514268051886833,"a"
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_12_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_12_llvm_4900514268051886833, 5
g_anon_e5734b89d9f0bb809343663fa972c331_12_llvm_4900514268051886833:
	.ascii	"Begin"
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_11_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_11_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_11_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_11_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_10_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_10_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_10_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_10_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_8,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_8, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_8, 16
g_anon_e5734b89d9f0bb809343663fa972c331_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.rodata.g_anon_e5734b89d9f0bb809343663fa972c331_7_llvm_4900514268051886833,"a"
	.align	2
	.type	g_anon_e5734b89d9f0bb809343663fa972c331_7_llvm_4900514268051886833, @object
	.size	g_anon_e5734b89d9f0bb809343663fa972c331_7_llvm_4900514268051886833, 16
g_anon_e5734b89d9f0bb809343663fa972c331_7_llvm_4900514268051886833:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_17,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_17, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_17, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_14,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_14, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_14, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\266"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_13_llvm_8376275219768997586,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_13_llvm_8376275219768997586, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_13_llvm_8376275219768997586, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_13_llvm_8376275219768997586:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\246"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_11,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_11, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_11, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"q"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_10_llvm_8376275219768997586,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_10_llvm_8376275219768997586, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_10_llvm_8376275219768997586, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_10_llvm_8376275219768997586:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\203"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_9_llvm_8376275219768997586,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_9_llvm_8376275219768997586, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_9_llvm_8376275219768997586, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_9_llvm_8376275219768997586:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\221"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_8,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_8, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_8, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\315"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_7,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_7, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_7, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"N"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_5_llvm_8376275219768997586,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_5_llvm_8376275219768997586, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_5_llvm_8376275219768997586, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_5_llvm_8376275219768997586:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"`"
	.zero	3
	.section	.rodata.g_anon_1f810d9c6f9fdc984c2051b2529fc96b_4_llvm_8376275219768997586,"a"
	.align	2
	.type	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_4_llvm_8376275219768997586, @object
	.size	g_anon_1f810d9c6f9fdc984c2051b2529fc96b_4_llvm_8376275219768997586, 16
g_anon_1f810d9c6f9fdc984c2051b2529fc96b_4_llvm_8376275219768997586:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"R"
	.zero	3
	.section	.rodata.g__RNvNtCsjMaz31S5TYM_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCsjMaz31S5TYM_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCsjMaz31S5TYM_10amiga_game5check5RIGHT, 784
g__RNvNtCsjMaz31S5TYM_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCsjMaz31S5TYM_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCsjMaz31S5TYM_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCsjMaz31S5TYM_10amiga_game5check5ASKED, 56
g__RNvNtCsjMaz31S5TYM_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCsjMaz31S5TYM_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCsjMaz31S5TYM_10amiga_game4play4GAME, @object
	.size	g__RNvNtCsjMaz31S5TYM_10amiga_game4play4GAME, 2344
g__RNvNtCsjMaz31S5TYM_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_51,"a"
	.align	2
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_51, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_51, 32
g_anon_bbd24ce825e1172a21854946f111ae95_51:
	.long	g_anon_bbd24ce825e1172a21854946f111ae95_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_bbd24ce825e1172a21854946f111ae95_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_bbd24ce825e1172a21854946f111ae95_49
	.zero	3
	.ascii	"!"
	.long	g_anon_bbd24ce825e1172a21854946f111ae95_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_50,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_50, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_50, 23
g_anon_bbd24ce825e1172a21854946f111ae95_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_49,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_49, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_49, 33
g_anon_bbd24ce825e1172a21854946f111ae95_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_48,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_48, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_48, 22
g_anon_bbd24ce825e1172a21854946f111ae95_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_47,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_47, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_47, 30
g_anon_bbd24ce825e1172a21854946f111ae95_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_39,"a"
	.align	2
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_39, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_39, 16
g_anon_bbd24ce825e1172a21854946f111ae95_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_37,"a"
	.align	2
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_37, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_37, 16
g_anon_bbd24ce825e1172a21854946f111ae95_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_36,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_36, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_36, 7
g_anon_bbd24ce825e1172a21854946f111ae95_36:
	.ascii	"The End"
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_35,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_35, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_35, 22
g_anon_bbd24ce825e1172a21854946f111ae95_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_34,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_34, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_34, 12
g_anon_bbd24ce825e1172a21854946f111ae95_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_33,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_33, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_33, 14
g_anon_bbd24ce825e1172a21854946f111ae95_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_32,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_32, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_32, 4
g_anon_bbd24ce825e1172a21854946f111ae95_32:
	.ascii	" of "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_31,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_31, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_31, 17
g_anon_bbd24ce825e1172a21854946f111ae95_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_30,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_30, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_30, 12
g_anon_bbd24ce825e1172a21854946f111ae95_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_29,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_29, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_29, 25
g_anon_bbd24ce825e1172a21854946f111ae95_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_28,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_28, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_28, 38
g_anon_bbd24ce825e1172a21854946f111ae95_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_27,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_27, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_27, 14
g_anon_bbd24ce825e1172a21854946f111ae95_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_26,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_26, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_26, 9
g_anon_bbd24ce825e1172a21854946f111ae95_26:
	.ascii	" free of "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_25,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_25, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_25, 13
g_anon_bbd24ce825e1172a21854946f111ae95_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_24,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_24, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_24, 5
g_anon_bbd24ce825e1172a21854946f111ae95_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_22,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_22, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_22, 19
g_anon_bbd24ce825e1172a21854946f111ae95_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_21,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_21, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_21, 18
g_anon_bbd24ce825e1172a21854946f111ae95_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_20,"a"
	.align	2
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_20, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_20, 16
g_anon_bbd24ce825e1172a21854946f111ae95_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_19,"a"
	.align	2
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_19, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_19, 16
g_anon_bbd24ce825e1172a21854946f111ae95_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_17,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_17, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_17, 35
g_anon_bbd24ce825e1172a21854946f111ae95_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_16,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_16, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_16, 46
g_anon_bbd24ce825e1172a21854946f111ae95_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_15,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_15, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_15, 16
g_anon_bbd24ce825e1172a21854946f111ae95_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_14,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_14, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_14, 12
g_anon_bbd24ce825e1172a21854946f111ae95_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_11,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_11, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_11, 18
g_anon_bbd24ce825e1172a21854946f111ae95_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_10,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_10, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_10, 11
g_anon_bbd24ce825e1172a21854946f111ae95_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_9,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_9, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_9, 6
g_anon_bbd24ce825e1172a21854946f111ae95_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_8,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_8, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_8, 7
g_anon_bbd24ce825e1172a21854946f111ae95_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_6,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_6, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_6, 23
g_anon_bbd24ce825e1172a21854946f111ae95_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_bbd24ce825e1172a21854946f111ae95_5,"a"
	.type	g_anon_bbd24ce825e1172a21854946f111ae95_5, @object
	.size	g_anon_bbd24ce825e1172a21854946f111ae95_5, 12
g_anon_bbd24ce825e1172a21854946f111ae95_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCsjMaz31S5TYM_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCsjMaz31S5TYM_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCsjMaz31S5TYM_10amiga_game4play4ROWS, 2252
g__RNvNtCsjMaz31S5TYM_10amiga_game4play4ROWS:
	.zero	2252
	.globl	__umoddi3
	.globl	__udivdi3
