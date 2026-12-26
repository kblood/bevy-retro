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
	.section	.text.f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press, @function
f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a0
.L12:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,%a1
	move.b (%a1),%d0
	move.b g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,%d1
	cmp.b %d0,%d1
	jeq .L20
	moveq #15,%d1
	and.l %d0,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,%a2
	move.b (%a2),10(%sp)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES(%d1.l*4),%a2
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
	.size	f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press, .-f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far:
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
	.size	f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near, .-f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near
	.section	.text.f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along, @function
f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along:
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
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_35
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along, .-f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a5
.L81:
	tst.l %a5
	jeq .L80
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
.L82:
.L80:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a5
.L89:
	tst.l %a5
	jeq .L88
	move.w #5,28(%a5)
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
.L90:
.L88:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget
	.section	.text.f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well,"ax",@progbits
	.align	2
	.type	f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well, @function
f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well:
	subq.l #8,%sp
	movem.l #15366,-(%sp)
	move.l 36(%sp),%a5
.L97:
	tst.l %a5
	jeq .L101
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
	jeq .L100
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
	jeq .L100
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
	jhi .L102
	and.l #31,%d0
	move.b g_switch_table__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well(%d0.l),%d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L100:
	st %d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L101:
	clr.b %d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L102:
	moveq #3,%d0
.L98:
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
	.size	f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well, .-f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a5
.L109:
	tst.l %a5
	jeq .L112
	move.w #13,28(%a5)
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
	tst.b %d0
	jne .L112
	move.l 32(%a5),%d0
.L111:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
.L112:
	clr.l %d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes
	.section	.text.f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait, @function
f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait:
.L116:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L115
	move.w #-31744,14676118
.L118:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L118
	move.w #1024,14676118
.L117:
.L115:
	rts
	.size	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait, .-f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw, @function
f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw:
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	.size	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw, .-f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip, @function
f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip:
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	.size	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip, .-f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place:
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	.size	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L229:
	pea g_anon_7d3f0fbe7044d731b25062aafe032350_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow, @function
f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d3
.L231:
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
	move.w %d2,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d3
	jne .L232
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+38
.L232:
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
	.size	f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow, .-f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
.L236:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L237
	cmp.l %d2,%d1
	jcc .L239
	move.b (%a1,%d1.l),%d0
.L241:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L242:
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
.L237:
	cmp.l %d2,%d1
	jcs .L240
.L239:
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
.L240:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L242
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L246:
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
	jne .L247
.L248:
	cmp.l %a5,%d0
	jcc .L264
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L255
.L253:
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
.L265:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L253
.L254:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L247:
	cmp.l %a5,%d0
	jcc .L265
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L254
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
	jeq .L253
.L255:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L248
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L267:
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
	jne .L268
.L269:
	cmp.l %d1,%a0
	jcc .L284
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L269
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L285:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L277
	clr.b %d2
.L268:
	cmp.l %d1,%a0
	jcc .L285
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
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
	jeq .L277
	clr.b %d2
	jra .L269
.L277:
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
.L287:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L288
	cmp.l %d0,%d1
	jcc .L290
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L292:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L293:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L286
	clr.b (%a1)
	clr.b 14(%a0)
.L294:
.L286:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L288:
	cmp.l %d0,%d1
	jcs .L291
.L290:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L293
.L291:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L293
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L298:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCsdwFWn1O1KA1_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCsdwFWn1O1KA1_17amiga_bare_screen14vertical_blank, @function
f__RNvCsdwFWn1O1KA1_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L300:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L303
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
.L301:
	move.l g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L299
	move.l %d0,14676096
	clr.w 14676104
	clr.l g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0
.L302:
.L299:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L303:
	clr.w %d0
	clr.w %d2
	jra .L301
	.size	f__RNvCsdwFWn1O1KA1_17amiga_bare_screen14vertical_blank, .-f__RNvCsdwFWn1O1KA1_17amiga_bare_screen14vertical_blank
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
.L310:
	move.l %d0,%d3
	clr.l %d2
	move.l %d3,%a5
	move.l %a1,%d6
	move.l %a0,%d5
	clr.l %d4
	tst.l %a1
	jeq .L311
	move.l %d4,%d7
	or.l %d5,%d7
	jne .L311
	move.l %d2,%d4
	or.l %d3,%d4
	jne .L353
	move.l %d1,%d7
	divul.l %d6,%d6:%d7
	sub.l %a4,%a4
	move.l %d6,%d1
	clr.l %d0
.L314:
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L311:
	move.l %d2,%d6
	or.l %d3,%d6
	jeq .L333
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L333
	bfffo %d5{#0:#0},%d2
	move.l %a5,%d4
	bfffo %d4{#0:#0},%d3
	sub.l %d3,%d2
	moveq #63,%d3
	and.l %d2,%d3
	moveq #-32,%d6
	add.l %d3,%d6
	jmi .L316
	move.l %a1,%d4
	lsl.l %d6,%d4
	clr.l %d5
	and.l #31,%d2
	moveq #1,%d6
	lsl.l %d2,%d6
	clr.l %d7
.L318:
	move.l %d0,%d2
	move.l %d1,%d3
	sub.l %d5,%d3
	subx.l %d4,%d2
	jmi .L321
	or.l %d6,%d7
	move.l %a0,%d0
	move.l %a1,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L354
	move.l %d2,%d0
	move.l %d3,%d1
.L321:
	lsr.l #1,%d4
	roxr.l #1,%d5
	lsr.l #1,%d6
	jra .L318
.L353:
	cmp.l %d3,%a1
	jls .L355
	bfffo %d3{#0:#0},%d2
	bfffo %d6{#0:#0},%d3
	cmp.l %d3,%d2
	jeq .L356
	moveq #32,%d4
	add.l %d4,%d3
	sub.l %d2,%d3
	moveq #31,%d2
	and.l %d3,%d2
	moveq #1,%d7
	lsl.l %d2,%d7
	moveq #-32,%d2
	add.l %d3,%d2
	jmi .L327
	move.l %a1,%d5
	lsl.l %d2,%d5
	move.l %d5,%a4
	sub.l %a5,%a5
	clr.l 36(%sp)
.L329:
	move.l %d0,%d4
	move.l %d1,%d5
	move.l %a4,%d2
	sub.l %a5,%d5
	subx.l %d2,%d4
	move.l %d4,%d2
	move.l %d5,%d3
	tst.l %d2
	jlt .L332
	or.l %d7,36(%sp)
	clr.l %d4
	moveq #-1,%d5
	sub.l %d3,%d5
	subx.l %d2,%d4
	jcc .L357
	move.l %d2,%d0
	move.l %d3,%d1
.L332:
	move.l %a4,%d2
	move.l %a5,%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,%a4
	move.l %d3,%a5
	lsr.l #1,%d7
	jra .L329
.L333:
	sub.l %a4,%a4
	clr.l %d7
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L355:
	cmp.l %d3,%a1
	jeq .L358
	move.l %d3,%d7
	divul.l %d6,%d2:%d7
	move.l %d7,%a4
	clr.l %d7
	cmp.l #65535,%a1
	jls .L325
	move.l %d2,%d0
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L314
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
.L330:
	move.l %d0,%d2
	move.l %d1,%d3
	move.l 40(%sp),%d4
	sub.l 44(%sp),%d3
	subx.l %d4,%d2
	move.l %d2,%a0
	move.l %d3,%a1
	tst.l %d2
	jlt .L331
	move.l %a5,%d5
	or.l %d5,%d7
	clr.l %d4
	moveq #-1,%d5
	sub.l %d5,%d3
	subx.l %d4,%d2
	jls .L359
	move.l %a0,%d0
	move.l %a1,%d1
.L331:
	move.l 40(%sp),%d2
	move.l 44(%sp),%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,40(%sp)
	move.l %d3,44(%sp)
	move.l %a5,%d3
	lsr.l #1,%d3
	move.l %d3,%a5
	jra .L330
.L316:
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
	jra .L318
.L356:
	move.l #-2147483648,%d7
	moveq #31,%d3
.L327:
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
	jra .L329
.L354:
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
.L357:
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
.L325:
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
.L358:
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
.L359:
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
	.section	.text.f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready7smaller,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready7smaller, @function
f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready7smaller:
	lea (-16,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 80(%sp),%d4
	move.l 84(%sp),%a3
.L361:
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a6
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
	jeq .L362
	tst.l %d4
	jne .L408
.L363:
	move.w 78(%sp),%d0
	lsl.w #4,%d0
	move.w %d0,%a2
	clr.w %d1
	cmp.w %d0,%d1
	jge .L360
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
.L374:
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
.L377:
	move.w %d2,%d4
	addq.w #1,%d2
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	bftst %d2{#28:#4}
	jeq .L388
	cmp.w %a0,%d1
	jne .L377
.L388:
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
	jne .L379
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
	jlt .L409
.L360:
	movem.l (%sp)+,#31996
	lea (16,%sp),%sp
	rts
.L409:
	add.w %a5,%d4
	muls.w %d5,%d4
	move.w %d2,%d7
.L381:
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jhi .L382
.L410:
	addq.w #1,%d7
	cmp.w %a2,%d7
	jge .L360
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jls .L410
.L382:
	cmp.w %a2,%d7
	jge .L360
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
	jra .L377
.L379:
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
	jge .L360
	jra .L409
.L362:
	tst.l %d4
	jeq .L363
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea memcpy,%a5
.L371:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L372:
	tst.l %d2
	jeq .L386
.L412:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L411
	cmp.l %a1,%d1
	jeq .L387
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L412
.L386:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L375:
	move.l %d7,-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (12,%sp),%sp
	cmp.l %d2,%d4
	jls .L383
	move.l %d4,%a1
.L383:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jhi .L371
.L387:
	move.l %a4,%d4
	jra .L363
.L408:
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea mirror,%a5
.L366:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L367:
	tst.l %d2
	jeq .L384
.L414:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L413
	cmp.l %a1,%d1
	jeq .L387
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L414
.L384:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L368:
	move.l 72(%sp),-(%sp)
	move.l 60(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (16,%sp),%sp
	cmp.l %d2,%d4
	jls .L370
	move.l %d4,%a1
.L370:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jls .L387
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	jra .L367
.L413:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L368
.L411:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L375
	.size	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready7smaller, .-f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready7smaller
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L416:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L417:
	tst.l (%a0)
	jeq .L424
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L417
	tst.b 2342(%a1)
	jne .L418
	move.b #2,2342(%a1)
.L418:
	clr.l %d0
.L420:
	addq.l #4,%sp
	rts
.L424:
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
	.section	.text.f__RNvXsj_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq,"ax",@progbits
	.align	2
	.type	f__RNvXsj_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, @function
f__RNvXsj_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%a0
.L426:
	move.w 20(%a0),%d0
	cmp.w 20(%a1),%d0
	jeq .L439
.L435:
	clr.b %d0
.L427:
.L425:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L439:
	move.w 22(%a0),%d1
	cmp.w 22(%a1),%d1
	jne .L435
	move.l 8(%a1),%d2
	cmp.l 8(%a0),%d2
	jne .L435
	move.l 12(%a1),%d1
	cmp.l 12(%a0),%d1
	sne %d0
	neg.b %d0
	tst.b %d0
	jne .L435
	move.w 16(%a0),%d2
	cmp.w 16(%a1),%d2
	jne .L425
	move.w 18(%a0),%d1
	cmp.w 18(%a1),%d1
	jne .L425
	move.b 24(%a1),%d1
	move.b 24(%a0),6(%sp)
	cmp.b #1,%d1
	jls .L440
	cmp.b #1,6(%sp)
	jls .L425
	cmp.b 6(%sp),%d1
	jne .L425
	cmp.b #4,%d1
	jeq .L429
.L430:
	move.b 32(%a1),%d1
	cmp.b 32(%a0),%d1
	jne .L425
	move.w 26(%a0),%d2
	cmp.w 26(%a1),%d2
	jne .L425
	move.w 28(%a0),%d1
	cmp.w 28(%a1),%d1
	jne .L425
	move.w 30(%a0),%d2
	cmp.w 30(%a1),%d2
	jne .L425
	move.w (%a0),%d1
	cmp.w (%a1),%d1
	jne .L425
	move.w 2(%a0),%d2
	cmp.w 2(%a1),%d2
	jne .L425
	move.w 4(%a0),%d1
	cmp.w 4(%a1),%d1
	jne .L425
	move.w 6(%a0),%d2
	cmp.w 6(%a1),%d2
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L440:
	cmp.b #1,6(%sp)
	jhi .L425
.L429:
	move.b 25(%a1),%d2
	cmp.b 25(%a0),%d2
	seq %d2
	neg.b %d2
	cmp.b 6(%sp),%d1
	seq %d1
	neg.b %d1
	and.b %d2,%d1
	jne .L430
	clr.b %d0
	jra .L425
	.size	f__RNvXsj_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, .-f__RNvXsj_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_13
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
.L444:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L486
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	clr.l %d0
.L449:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L450
	move.l %a4,%d4
.L450:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L461
	cmp.l %d7,%a5
	jcs .L461
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L452
	cmp.l %d6,%d2
	jhi .L452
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
	jeq .L456
	cmp.l %d6,%d2
	jeq .L487
	cmp.l %d5,%a4
	jcs .L472
.L460:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L461
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L488
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L461
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L461
.L465:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L467:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L467
	move.l %d7,%d1
	add.l %d3,%d1
.L466:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L468:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L474
	tst.b 47(%sp)
	jeq .L472
.L474:
	cmp.l %d6,%d2
	jcc .L461
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L454
	and.l #255,%d5
	jra .L449
.L488:
	cmp.l %d6,%d2
	jcc .L461
	moveq #15,%d3
.L463:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	clr.l %d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L464
	cmp.l %d6,%d2
	jcs .L463
.L461:
	clr.w %d0
.L446:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L456:
	cmp.l %d5,%a4
	jcs .L472
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L472
.L459:
	cmp.l %d6,%d2
	jcs .L460
	clr.w %d0
	jra .L446
.L454:
	cmp.l %d6,%d0
	jeq .L461
	moveq #15,%d5
.L455:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	clr.l %d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L449
	cmp.l %d6,%d0
	jne .L455
	clr.w %d0
	jra .L446
.L464:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L461
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L461
	move.l %d7,%d1
	tst.l %d3
	jne .L465
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L468
.L486:
	clr.l %d2
	jra .L468
.L472:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L487:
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
.L452:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L490:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747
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
.L492:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L493
	tst.b %d1
	jeq .L494
	and.l #255,%d1
	lsl.l #2,%d1
	lea (%a1,%d1.l),%a0
	clr.l %d0
.L496:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L497
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L496
.L494:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L497:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L493:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
	move.b 31(%sp),%d2
.L505:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L506
	cmp.b 514(%a0),%d2
	jeq .L504
.L506:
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
	jhi .L508
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L508
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L512
.L510:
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
	jne .L510
.L504:
	movem.l (%sp)+,#3084
	rts
.L512:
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
	jeq .L504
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
	jne .L512
	jra .L504
.L508:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game, @function
f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game:
	subq.l #8,%sp
	movem.l #8230,-(%sp)
	move.l 28(%sp),%a5
.L517:
	cmp.l #511,36(%sp)
	jls .L518
	tst.l %a5
	jeq .L529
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
	jeq .L524
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L525
	tst.l %d1
	jeq .L530
	move.l #66304,%d0
	move.w #3,%a0
.L520:
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
.L516:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L530:
	clr.w g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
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
	jeq .L531
.L522:
	move.w #-1,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+12
	clr.l %d0
.L523:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L529:
	clr.l %d1
	moveq #1,%d0
	swap %d0
	move.w #1,%a0
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
	jra .L516
.L525:
	moveq #1,%d0
	swap %d0
	move.w #1,%a0
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
	jra .L516
.L531:
	move.l 32(%sp),%a2
	clr.l %d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L522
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
	move.w %d1,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+10
	move.w 42(%sp),g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+12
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
.L524:
	move.l #65792,%d0
	move.w #2,%a0
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
	jra .L516
.L518:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_7_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game, .-f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	movem.l #12320,-(%sp)
.L533:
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
	jhi .L534
	tst.b %d2
	jeq .L532
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d0
	lsl.l #2,%d0
	lea (%a2,%d0.l),%a0
.L537:
	subq.l #1,%d1
	cmp.b #1,-1(%a0)
	jeq .L552
	subq.l #4,%a0
	cmp.l %a2,%a0
	jne .L537
.L536:
.L532:
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L552:
	cmp.b %d2,%d1
	jcc .L532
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
	jne .L553
	tst.l %a1
	jeq .L532
.L553:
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
	jne .L532
	move.l 16(%sp),%d3
	bfextu %d3{#16:#8},%d0
	cmp.l %d1,%d0
	jcs .L532
	move.l 32(%sp),%a0
	clr.w 2252(%a0)
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L534:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds:
	movem.l #15904,-(%sp)
	move.b 35(%sp),%d5
.L555:
	move.l 28(%sp),%a0
	move.b 2248(%a0),%d0
	clr.l %d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L556
	cmp.b #7,%d0
	jhi .L578
	tst.b %d0
	jne .L579
	movem.l (%sp)+,#1148
	rts
.L578:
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
.L561:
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
	jne .L562
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L561
.L562:
	cmp.l %a1,%d4
	jeq .L569
	sub.l %a1,%d4
	move.l 28(%sp),%a2
	lea 1744(%a2,%a1.l),%a0
	move.l #-1744,%d1
	sub.l %a2,%d1
	sub.l %a1,%d1
.L563:
	cmp.b (%a0),%d5
	jeq .L570
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jne .L563
.L569:
	clr.b %d0
	movem.l (%sp)+,#1148
	rts
.L579:
	move.l 28(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 28(%sp),%d1
.L564:
	cmp.b (%a0),%d5
	jeq .L570
.L580:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L569
	cmp.b (%a0),%d5
	jne .L580
.L570:
	moveq #1,%d0
.L559:
.L565:
	movem.l (%sp)+,#1148
	rts
.L556:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L582:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L583
	tst.b %d0
	jeq .L581
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
.L586:
	move.b 2(%a0),%d1
	and.b #6,%d1
	jne .L589
	cmp.b #1,3(%a0)
	jeq .L589
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L586
	clr.b %d0
.L581:
	rts
.L589:
	moveq #1,%d0
.L584:
	rts
.L583:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L595:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d0
.L596:
	tst.l (%a0)
	jeq .L597
	cmp.b #6,9(%a0)
	jeq .L598
.L597:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L596
.L603:
	clr.w %d0
.L599:
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L598:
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
	jhi .L600
	clr.l %d2
	move.b %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%a0
	tst.b %d1
	jeq .L603
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L603
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L600:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L608:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L620
	move.b 9(%a1),%d0
	jeq .L616
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L621
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L621:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	clr.l %d1
.L611:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L622
.L612:
	cmp.l %d1,%d0
	jeq .L616
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L611
.L616:
	clr.w %d0
	clr.l %d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L622:
	cmp.b (%a1),%d4
	jne .L612
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L612
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L620:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L624:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L626
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L626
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
.L626:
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
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L631:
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
	jcc .L641
	cmp.l %a2,%a0
	jne .L631
	pea g_anon_7d3f0fbe7044d731b25062aafe032350_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L641:
	move.l 80(%a5),%d0
	move.l %a0,%a1
.L633:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L635
	move.b (%a1),(%a5,%d0.l)
	move.l 80(%a5),%d0
	addq.l #1,%d0
	move.l %d0,80(%a5)
.L635:
	addq.l #1,%a1
	cmp.l %a1,%d3
	jne .L633
	movem.l (%sp)+,#9228
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0,"ax",@progbits
	.align	2
	.type	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0, @function
f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0:
	movem.l #16184,-(%sp)
	move.l 44(%sp),%a4
	move.l 48(%sp),%d1
	move.l 56(%sp),%a3
	move.l 60(%sp),%d5
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L643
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
	jhi .L668
	sub.l %a0,%d1
	cmp.l %d6,%d1
	jcs .L647
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	lsl.l #2,%d0
	add.l %d6,%d0
	cmp.l %d1,%d0
	jhi .L647
	tst.l 68(%sp)
	jeq .L648
	add.l %a0,%a4
	move.l 68(%sp),%d4
	add.l 64(%sp),%d4
	move.l 64(%sp),%a2
	tst.b %d3
	jeq .L669
.L650:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L651
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %a0,%d5
	jcs .L648
	tst.b %d0
	jne .L670
.L653:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L650
.L648:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L670:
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
	jne .L650
	jra .L648
.L651:
	clr.l %d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d5,%d0
	jhi .L648
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L650
	jra .L648
.L643:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L669:
	pea g_anon_7d3f0fbe7044d731b25062aafe032350_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L647:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L668:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0, .-f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0
	.section	.text.f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15920,-(%sp)
	move.l 60(%sp),%a3
	move.w 66(%sp),%d3
	move.b 71(%sp),%d2
.L672:
	cmp.b #4,%d2
	seq %d0
	extb.l %d0
	neg.l %d0
	move.l %d0,%d4
	bset #31,%d4
	cmp.l 168(%a3),%d4
	jeq .L673
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L674:
	move.l (%a0),%d0
	move.l 14675972,%d5
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L674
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
	jhi .L673
	move.l %d4,168(%a3)
	cmp.b #4,%d2
	jeq .L867
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a2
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
	jne .L868
.L680:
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
	jne .L684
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
	jne .L869
.L685:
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
	jne .L870
.L673:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jne .L871
.L702:
	cmp.l #-2147483648,172(%a3)
	jeq .L709
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L707:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L707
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
	jls .L872
.L709:
	move.l 176(%a3),%d0
	btst #0,%d3
	jeq .L718
.L878:
	cmp.b #6,%d2
	seq %d4
	extb.l %d4
	neg.l %d4
	or.l #-2147483646,%d4
	cmp.l %d4,%d0
	jeq .L671
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L720:
	move.l (%a0),%d0
	move.l 14675972,%d3
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L720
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
	jhi .L671
	move.l %d4,176(%a3)
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d2
	jeq .L873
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
	jeq .L734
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
.L732:
	move.l %d2,%d3
	addq.l #1,%d2
	jsr (%a3)
	bftst %d3{#29:#3}
	jne .L770
	move.w #1018,%d0
.L733:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d2
	jne .L732
	move.l %a3,%a2
	move.l %d4,%a3
.L734:
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_470e4c1d6f97e8bb193c1dd5005c508c_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L729
	move.w %d1,%d0
.L729:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L730
	moveq #71,%d5
.L730:
	cmp.w #19,%d0
	jle .L671
	cmp.w #59,%d1
	jgt .L874
.L671:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L871:
	cmp.b #5,%d2
	seq %d5
	neg.b %d5
	move.l #-2147483646,%d6
	or.b %d5,%d6
.L703:
	cmp.l 172(%a3),%d6
	jeq .L709
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L713:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L713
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
	jhi .L709
	move.l %d6,172(%a3)
	tst.b %d5
	jeq .L875
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a2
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
	jne .L742
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L876
.L743:
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jgt .L877
.L744:
	cmp.w #19,%d0
	jle .L709
	cmp.w #44,%d1
	jle .L709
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
	jeq .L709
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
.L759:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L777
	move.w #2826,%d0
.L760:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d6,14676048
	move.l %a2,14676052
	move.w %d3,14676056
	add.l %d4,%a2
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L759
	move.l 40(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	move.l 176(%a3),%d0
	btst #0,%d3
	jne .L878
.L718:
	cmp.l #-2147483648,%d0
	jeq .L671
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L721:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L721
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
	jhi .L671
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L671
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	clr.l %d2
.L722:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L671
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L722
	jra .L671
.L872:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L709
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
.L717:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d4,%a2
	cmp.l %d5,%d6
	jne .L717
	move.l 40(%sp),%a3
	jra .L709
.L868:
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
.L677:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d3,%d0
	jne .L763
	move.w #778,%d0
.L678:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #1858,14676056
	add.l %d2,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L677
	move.w 44(%sp),%d3
	move.w %a3,%d2
	move.l 40(%sp),%a3
.L679:
	cmp.b #4,%d2
	jne .L680
.L762:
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
	jeq .L697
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
.L695:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L767
	move.w #778,%d0
.L696:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L695
	move.b %d3,%d2
	move.w 36(%sp),%d3
.L697:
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
	jeq .L682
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
.L700:
	jsr (%a3)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L768
	move.w #778,%d0
.L701:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d5,%a2
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L700
	move.l %a3,%a2
	move.l 36(%sp),%a3
.L682:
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
	jeq .L698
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
.L704:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L769
	move.w #778,%d0
.L705:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %a2,%d5
	jne .L704
	move.l 36(%sp),%a3
.L698:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L702
	move.l #-2147483646,%d6
	clr.b %d5
	jra .L703
.L869:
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
.L691:
	move.l %d5,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d5
	subq.l #2,%d4
	jeq .L879
	move.w #778,%d0
.L692:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
	jne .L691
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
	jeq .L673
	jra .L870
.L684:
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
.L687:
	move.l %d6,%d4
	jsr (%a2)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L880
	move.w #778,%d0
.L688:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %d2,%d5
	cmp.l %d3,%d6
	jne .L687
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
	jeq .L685
	jra .L869
.L870:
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
.L693:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L881
	move.w #778,%d0
.L694:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %a2,%d5
	cmp.l %d2,%d6
	jne .L693
	move.l 36(%sp),%a3
	move.b %d3,%d2
	move.w 40(%sp),%d3
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L702
	jra .L871
.L763:
	move.w #1018,%d0
	jra .L678
.L881:
	move.w #1018,%d0
	jra .L694
.L880:
	move.w #1018,%d0
	jra .L688
.L879:
	move.w #1018,%d0
	jra .L692
.L767:
	move.w #1018,%d0
	jra .L696
.L768:
	move.w #1018,%d0
	jra .L701
.L769:
	move.w #1018,%d0
	jra .L705
.L770:
	move.w #778,%d0
	jra .L733
.L867:
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L762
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
	jra .L677
.L875:
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a2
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
	jne .L746
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L882
.L747:
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jgt .L883
.L748:
	cmp.w #19,%d0
	jle .L709
	cmp.w #44,%d1
	jle .L709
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
	jeq .L709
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
.L754:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L884
	move.w #2826,%d0
.L755:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d5,14676048
	move.l %a2,14676052
	move.w 40(%sp),14676056
	add.l %d2,%a2
	cmp.l %d3,%d6
	jne .L754
	move.l 48(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	jra .L709
.L873:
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
	jne .L724
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_470e4c1d6f97e8bb193c1dd5005c508c_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L885
.L725:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L886
.L726:
	cmp.w #19,%d0
	jle .L671
.L889:
	cmp.w #59,%d1
	jle .L671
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
	jeq .L671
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
.L740:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L773
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L740
.L892:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L883:
	moveq #56,%d4
	jra .L748
.L882:
	move.w %d1,%d0
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jle .L748
	jra .L883
.L746:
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
.L750:
	move.l %d5,%d4
	addq.l #1,%d5
	jsr (%a3)
	bftst %d4{#29:#3}
	jne .L774
	move.w #1018,%d0
.L751:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
	jne .L750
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
	pea g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L747
	jra .L882
.L877:
	moveq #56,%d5
	move.l %d5,40(%sp)
	jra .L744
.L876:
	move.w %d1,%d0
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jle .L744
	jra .L877
.L742:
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
.L756:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #1,%d4
	jeq .L887
	move.w #778,%d0
.L757:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d5,%a2
	cmp.l %d2,%d6
	jne .L756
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
	pea g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L743
	jra .L876
.L874:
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
	jeq .L671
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
.L735:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L888
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L735
.L891:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L886:
	moveq #71,%d5
	cmp.w #19,%d0
	jgt .L889
	jra .L671
.L885:
	move.w %d1,%d0
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L726
	jra .L886
.L724:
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
.L737:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L890
	move.w #778,%d0
.L738:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L737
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
	pea g_anon_470e4c1d6f97e8bb193c1dd5005c508c_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L725
	jra .L885
.L774:
	move.w #778,%d0
	jra .L751
.L887:
	move.w #1018,%d0
	jra .L757
.L890:
	move.w #1018,%d0
	jra .L738
.L777:
	move.w #3066,%d0
	jra .L760
.L888:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L735
	jra .L891
.L884:
	move.w #3066,%d0
	jra .L755
.L773:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L740
	jra .L892
	.size	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L894:
	move.b 2250(%a3),%d3
	jeq .L895
	clr.l %d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a4
.L896:
	tst.w (%a2)
	jeq .L898
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L900
	pea 16.w
	pea -10(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L898:
	cmp.l %d4,%d2
	jeq .L895
.L897:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L896
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L895:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L900:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L910:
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
	jeq .L912
	clr.b 907(%a3,%d4.l)
	move.l 2252(%a3),%d2
	move.l 2256(%a3),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	clr.l %d1
	move.l %d0,%d4
	or.l %d1,%d4
	jne .L934
.L912:
	lea (%a3,%a4.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L914
	clr.l %d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a5
.L915:
	cmp.l (%a2),%d4
	jeq .L917
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L918
	pea 16.w
	pea -4(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a5)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L917:
	cmp.l %d5,%d2
	jeq .L914
.L916:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L915
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L914:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L919:
	cmp.b #2,(%a0)
	jeq .L920
	cmp.l -9(%a0),%d4
	jeq .L935
.L920:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L919
.L938:
	cmp.l 2228(%a3),%d4
	jne .L921
	tst.w 2240(%a3)
	jeq .L921
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L921:
	cmp.l 2224(%a3),%d4
	jeq .L936
.L922:
	cmp.b #2,908(%a4)
	jeq .L937
.L923:
.L909:
	movem.l (%sp)+,#15420
	rts
.L935:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L919
	jra .L938
.L937:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L936:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L909
	jra .L937
.L934:
	move.w %d2,%d3
	swap %d3
	cmp.l 896(%a3,%a4.l),%d3
	jne .L912
	clr.w 2252(%a3)
	jra .L912
.L918:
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
.L940:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L939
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
	jls .L942
	tst.b 2342(%a0)
	jne .L943
	move.b #2,2342(%a0)
.L943:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
.L942:
	and.l #255,%d0
	move.l %d1,(%a1,%d0.l*4)
	addq.b #1,107(%a1)
.L941:
.L939:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a4
	move.l 76(%sp),%a2
	move.b 75(%sp),54(%sp)
.L950:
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
	jeq .L977
.L951:
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L964
.L978:
	moveq #64,%d3
	sub.b %d6,%d3
	move.b %d3,55(%sp)
	clr.w %d4
	move.b %d3,%d4
	move.w %d4,52(%sp)
.L953:
	and.l #2147483644,%d1
	jeq .L949
	lsl.l #2,%d2
	move.l 48(%a4,%d2.l),%a5
	addq.l #2,%a5
	move.l 40(%a4),%a3
	move.l 36(%a4),%a4
	tst.b 54(%sp)
	jeq .L965
	move.w #71,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
.L955:
	move.l %a0,%a2
	addq.l #4,%a0
	moveq #20,%d5
	cmp.l %d4,%d5
	jeq .L966
	moveq #21,%d6
	cmp.l %d4,%d6
	jne .L957
	moveq #1,%d0
.L956:
	tst.b 54(%sp)
	jne .L958
.L979:
	lsl.l #2,%d0
	move.l 60(%sp),%a2
	move.l (%a2,%d0.l),%d3
	bfextu %d3{#8:#8},%d2
.L959:
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
.L960:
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
	jcc .L961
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
	jcc .L961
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
	jne .L955
.L949:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L964:
	clr.w 52(%sp)
	clr.b 55(%sp)
	jra .L953
.L977:
	move.w %a3,%d6
	cmp.b %d6,%d5
	jne .L951
	cmp.b %d7,%d0
	jne .L951
	cmp.l %a5,%d1
	jne .L951
	move.l 44(%sp),%d3
	move.l 48(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L949
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L964
	jra .L978
.L965:
	move.w #67,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
	jra .L955
.L966:
	clr.l %d0
	tst.b 54(%sp)
	jeq .L979
.L958:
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
.L963:
	cmp.b #64,55(%sp)
	jeq .L959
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
	jra .L960
.L957:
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
	jeq .L963
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
	jra .L960
.L961:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsiXKLB58cYu7_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsiXKLB58cYu7_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsiXKLB58cYu7_10amiga_game:
	lea (-40,%sp),%sp
	movem.l #14342,-(%sp)
	move.l 64(%sp),%a5
.L981:
	cmp.w #2,(%a5)
	jeq .L1011
	lea (86,%a5),%a0
	move.l %a0,34(%sp)
	move.l 66(%a5),30(%sp)
	move.l 62(%a5),%d2
	move.l 30(%sp),%d4
	sub.l %d2,%d4
	move.l 46(%a5),%d3
	seq %d1
	neg.b %d1
	move.b %d1,22(%sp)
	cmp.l #511,%d4
	jhi .L983
	tst.b %d1
	jne .L983
	move.b 70(%a5),%d0
	and.b #1,%d0
	cmp.l 30(%sp),%d2
	sne %d1
	extb.l %d1
	and.l %d0,%d1
	btst #0,%d1
	jne .L983
	move.b 28(%a5),%d0
	tst.b 79(%sp)
	jne .L989
	cmp.b #-2,%d0
	jeq .L1036
	move.l 58(%a5),22(%sp)
	moveq #1,%d1
	sub.l 22(%sp),%d1
	move.l %d1,26(%sp)
	moveq #1,%d1
	cmp.l 22(%sp),%d1
	jcs .L992
	move.w 28(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 34(%sp),%a0
	move.l (%a0,%d1.l),38(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1009:
	cmp.b #-1,%d0
	jeq .L994
.L995:
	move.l %d3,-(%sp)
	move.l 42(%sp),%a0
	pea 512(%a0)
	move.l 42(%a5),%d0
	sub.l %d3,%d0
	move.l %d0,-(%sp)
	move.l 80(%sp),-(%sp)
	jsr f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L996
	cmp.b #-1,%d0
	jne .L1037
.L994:
	move.l %d2,%d3
	add.l #512,%d3
	sub.l 30(%sp),%d3
	move.w 24(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),%a6
	move.l %d4,-(%sp)
	pea (%a6,%d2.l)
	move.l 46(%sp),%a1
	pea (%a1,%d3.l)
	jsr memcpy
	move.l %d3,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 38(%sp),58(%a5)
	move.l 42(%a5),%d3
	move.l 50(%a5),%d4
	lea (12,%sp),%sp
	bftst %d4{#23:#9}
	sne %d0
	extb.l %d0
	move.l %d4,%d2
	moveq #9,%d1
	lsr.l %d1,%d2
	sub.l %d0,%d2
	move.l %d3,%d0
	mulu.l #3123612579,%d1:%d0
	lsr.l #3,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.l %d3,%d1
	sub.l %d0,%d1
	moveq #11,%d0
	sub.l %d1,%d0
	cmp.l %d2,%d0
	jcc .L998
	move.l %d0,%d2
.L998:
	move.l %d2,46(%a5)
	move.l %d2,%d1
	moveq #9,%d0
	lsl.l %d0,%d1
	move.l %d4,%d0
	cmp.l %d4,%d1
	jcc .L999
	move.l %d1,%d0
.L999:
	move.l %d0,54(%a5)
	sub.l %d0,%d4
	move.l %d4,50(%a5)
	tst.l %d2
	jeq .L1000
	move.l 68(%sp),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l %d3,%d0
	moveq #9,%d4
	lsl.l %d4,%d0
	move.l %d0,44(%a0)
	lea (512,%a6),%a6
	move.l %a6,40(%a0)
	move.l %d1,36(%a0)
	moveq #4,%d1
	move.l %d1,50(%sp)
	lea (50,%sp),%a0
	move.l 68(%sp),%a1
	move.l 50(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
.L1000:
	add.l %d2,%d3
	move.l %d3,42(%a5)
.L1001:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l (%sp)+,#24604
	lea (40,%sp),%sp
	rts
.L983:
	move.l 58(%a5),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcs .L985
	ext.l %d1
	lsl.l #2,%d1
	move.l 34(%sp),%a1
	move.l (%a1,%d1.l),%a0
	add.l %d2,%a0
	move.l %d4,%a6
	cmp.l 72(%sp),%d4
	jhi .L1038
	move.l 30(%a5),%a1
	move.l 34(%a5),%d1
	cmp.l 72(%sp),%d4
	sls %d0
	neg.b %d0
	and.b 22(%sp),%d0
	move.b %d0,22(%sp)
	btst #0,70(%a5)
	jeq .L1039
.L987:
	move.l 38(%a5),%d0
	move.l %a6,%d4
	add.l %d0,%d4
	cmp.l %d0,%d4
	jcs .L1012
	cmp.l %d1,%d4
	jls .L1040
.L1012:
	move.w #768,%d2
.L997:
	tst.l %d3
	jeq .L1006
	cmp.b #-2,28(%a5)
	jeq .L1041
.L1006:
	move.w #2,(%a5)
.L1042:
	move.w %d2,%d0
	movem.l (%sp)+,#24604
	lea (40,%sp),%sp
	rts
.L1038:
	move.l 72(%sp),%a6
	move.l 30(%a5),%a1
	move.l 34(%a5),%d1
	cmp.l 72(%sp),%d4
	sls %d0
	neg.b %d0
	and.b 22(%sp),%d0
	move.b %d0,22(%sp)
	btst #0,70(%a5)
	jne .L987
	jra .L1039
.L1011:
	move.w #-255,%d2
.L982:
	move.w %d2,%d0
	movem.l (%sp)+,#24604
	lea (40,%sp),%sp
	rts
.L1039:
	clr.l %d0
	move.b 22(%sp),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a1,-(%sp)
	move.l %a6,-(%sp)
	move.l %a0,-(%sp)
	move.l %a5,-(%sp)
	lea (78,%sp),%a0
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,55(%sp)
	jne .L1003
	move.l 46(%a5),%d3
	move.w #768,%d2
	jra .L997
.L1040:
	move.l %a6,-(%sp)
	move.l %a0,-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l %d4,38(%a5)
	lea (12,%sp),%sp
.L1004:
	add.l %a6,%d2
	move.l %d2,62(%a5)
	tst.b 22(%sp)
	jeq .L1001
.L1043:
	move.l 46(%a5),%d3
	move.w #-255,%d2
	jra .L997
.L1041:
	moveq #4,%d0
	move.l %d0,50(%sp)
	lea (50,%sp),%a0
	move.l 68(%sp),%a1
	move.l 50(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.w #2,(%a5)
	jra .L1042
.L1003:
	move.l 56(%sp),%a6
	move.l 62(%a5),%d2
	add.l %a6,%d2
	move.l %d2,62(%a5)
	tst.b 22(%sp)
	jeq .L1001
	jra .L1043
.L989:
	move.l 58(%a5),22(%sp)
	moveq #1,%d1
	sub.l 22(%sp),%d1
	move.l %d1,26(%sp)
	moveq #1,%d1
	cmp.l 22(%sp),%d1
	jcs .L992
	move.w 28(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 34(%sp),%a0
	move.l (%a0,%d1.l),38(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d0
	jne .L1009
	moveq #4,%d0
	move.l %d0,42(%sp)
	lea (42,%sp),%a0
	move.l 68(%sp),%a1
	move.l 42(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L994
	jra .L995
.L1037:
	move.w #768,%d2
	move.l 46(%a5),%d3
	jra .L997
.L1036:
	moveq #4,%d1
	move.l %d1,46(%sp)
	lea (46,%sp),%a0
	move.l 68(%sp),%a1
	move.l 46(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1001
	move.l 58(%a5),22(%sp)
	moveq #1,%d0
	sub.l 22(%sp),%d0
	move.l %d0,26(%sp)
	moveq #1,%d1
	cmp.l 22(%sp),%d1
	jcs .L992
	move.w 28(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),38(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	moveq #4,%d0
	move.l %d0,42(%sp)
	lea (42,%sp),%a0
	move.l 68(%sp),%a1
	move.l 42(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L994
	jra .L995
.L996:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d3
	jra .L997
.L985:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L992:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsiXKLB58cYu7_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsiXKLB58cYu7_10amiga_game
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1045:
	clr.l %d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsiXKLB58cYu7_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1055
	move.b %d0,7(%sp)
.L1049:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1047:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1055:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1051
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1050
	move.b #1,361(%a0,%d0.l)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1047
.L1051:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1050:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_9_llvm_4292212406285071618
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618
	.section	.text.f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE12colour_movesBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE12colour_movesBX_, @function
f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE12colour_movesBX_:
	movem.l #8248,-(%sp)
	move.l 20(%sp),%a3
	move.b 31(%sp),%d1
.L1057:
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
	jls .L1058
	move.l 36(%a3),%a2
	move.l %d1,%d2
	add.l %d2,%d2
	lea (%a2,%d2.l),%a0
	move.w #262,(%a0)
	move.l %d1,%a4
	addq.l #1,%a4
	cmp.l %a1,%a4
	jcc .L1058
	lea 2(%a2,%d2.l),%a2
	move.w %d0,(%a2)
	addq.l #6,%a0
	move.w #66,%a4
	add.l %d1,%a4
	move.l %d1,%d0
	addq.l #2,%d0
	move.w #382,%d2
	sub.w %d1,%d2
.L1060:
	cmp.l %d0,%a1
	jls .L1058
	lea (-2,%a0),%a2
	move.w %d2,%d1
	add.w %d0,%d1
	move.w %d1,(%a2)
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l %a1,%d1
	jcc .L1058
	clr.w (%a0)
	addq.l #2,%d0
	move.l %d0,44(%a3)
	addq.l #4,%a0
	cmp.l %d0,%a4
	jne .L1060
	movem.l (%sp)+,#7172
	rts
.L1058:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE12colour_movesBX_, .-f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE12colour_movesBX_
	.section	.text.f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE3newBX_:
	link.w %a5,#-68
	movem.l #15408,-(%sp)
	move.l 12(%a5),%a0
	move.l 24(%a5),%d2
.L1065:
	move.l 8(%a0),%d0
	move.l 4(%a0),%d1
	sub.l %d0,%d1
	cmp.l #2839,%d1
	jls .L1066
	move.l (%a0),%d1
	move.l %d0,%d3
	add.l #2840,%d3
	move.l %d3,8(%a0)
	tst.l %d1
	jeq .L1066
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
	jcc .L1070
	move.l -24(%a5),%a0
	move.w #268,4(%a0)
	subq.l #3,%d0
	jeq .L1070
	move.w #17,6(%a0)
	move.l -20(%a5),%d0
	moveq #4,%d1
	cmp.l %d0,%d1
	jcc .L1070
	move.l -24(%a5),%a0
	move.w #142,8(%a0)
	subq.l #5,%d0
	jeq .L1070
	move.w #11393,10(%a0)
	move.l -20(%a5),%d0
	moveq #6,%d4
	cmp.l %d0,%d4
	jcc .L1070
	move.l -24(%a5),%a0
	move.w #144,12(%a0)
	subq.l #7,%d0
	jeq .L1070
	move.w #11457,14(%a0)
	move.l -20(%a5),%d0
	moveq #8,%d3
	cmp.l %d0,%d3
	jcc .L1070
	move.l -24(%a5),%a0
	move.w #260,16(%a0)
	moveq #9,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w #36,18(%a0)
	move.l -20(%a5),%d0
	moveq #10,%d1
	cmp.l %d0,%d1
	jcc .L1070
	move.l -24(%a5),%a0
	move.w #256,20(%a0)
	moveq #11,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #512,22(%a0)
	move.l -20(%a5),%d0
	move.l -24(%a5),%a0
	move.l 20(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #12,%d4
	cmp.l %d0,%d4
	jcc .L1070
	move.w #288,24(%a0)
	moveq #13,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w %d1,26(%a0)
	moveq #14,%d1
	cmp.l %d0,%d1
	jeq .L1070
	move.w #290,28(%a0)
	moveq #15,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w 22(%a5),30(%a0)
	move.l %d2,%d3
	clr.w %d3
	swap %d3
	move.w %d3,%d1
	moveq #16,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w #292,32(%a0)
	moveq #17,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %d3,34(%a0)
	moveq #18,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #294,36(%a0)
	moveq #19,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %d2,%a1
	move.w %d2,38(%a0)
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #296,40(%a0)
	moveq #21,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %d1,42(%a0)
	moveq #22,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #298,44(%a0)
	moveq #23,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %d2,46(%a0)
	moveq #24,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #300,48(%a0)
	moveq #25,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %d1,50(%a0)
	moveq #26,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #302,52(%a0)
	moveq #27,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %d2,54(%a0)
	moveq #28,%d2
	cmp.l %d0,%d2
	jeq .L1070
	move.w #304,56(%a0)
	moveq #29,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w %d1,58(%a0)
	moveq #30,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w #306,60(%a0)
	moveq #31,%d2
	cmp.l %d0,%d2
	jeq .L1070
	move.w %a1,62(%a0)
	moveq #32,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #308,64(%a0)
	moveq #33,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %d1,66(%a0)
	moveq #34,%d2
	cmp.l %d0,%d2
	jeq .L1070
	move.w #310,68(%a0)
	moveq #35,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w %a1,70(%a0)
	moveq #36,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w #312,72(%a0)
	moveq #37,%d2
	cmp.l %d0,%d2
	jeq .L1070
	move.w %d1,74(%a0)
	moveq #38,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w #314,76(%a0)
	moveq #39,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w %a1,78(%a0)
	moveq #40,%d2
	cmp.l %d0,%d2
	jeq .L1070
	move.w #316,80(%a0)
	moveq #41,%d3
	cmp.l %d0,%d3
	jeq .L1070
	move.w %d1,82(%a0)
	moveq #42,%d4
	cmp.l %d0,%d4
	jeq .L1070
	move.w #318,84(%a0)
	moveq #43,%d1
	cmp.l %d0,%d1
	jeq .L1070
	move.w %a1,86(%a0)
	moveq #44,%d0
	move.l %d0,-16(%a5)
	moveq #44,%d1
	move.l %d1,-12(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea -60(%a5)
	lea f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE12colour_movesBX_,%a2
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
	jls .L1070
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #258,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 2(%a1,%d0.l),%a3
	clr.w (%a3)
	move.l %a0,%d2
	addq.l #2,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 4(%a1,%d0.l),%a3
	move.w #146,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 6(%a1,%d0.l),%a3
	move.w #56,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 8(%a1,%d0.l),%a3
	move.w #148,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 10(%a1,%d0.l),%a3
	move.w #184,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 12(%a1,%d0.l),%a3
	move.w #264,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 14(%a1,%d0.l),%a3
	clr.w (%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 16(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (9,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 18(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	move.l -24(%a5),%a1
	lea (10,%a0),%a3
	cmp.l %a3,%d1
	jls .L1070
	lea 20(%a1,%d0.l),%a3
	move.w #224,(%a3)
	lea (11,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 22(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (12,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 24(%a1,%d0.l),%a3
	move.w #226,(%a3)
	lea (13,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 26(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (14,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 28(%a1,%d0.l),%a3
	move.w #228,(%a3)
	lea (15,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 30(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (16,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 32(%a1,%d0.l),%a3
	move.w #230,(%a3)
	lea (17,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 34(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (18,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 36(%a1,%d0.l),%a3
	move.w #232,(%a3)
	lea (19,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 38(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (20,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 40(%a1,%d0.l),%a3
	move.w #234,(%a3)
	lea (21,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 42(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (22,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 44(%a1,%d0.l),%a3
	move.w #236,(%a3)
	lea (23,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 46(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (24,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 48(%a1,%d0.l),%a3
	move.w #238,(%a3)
	lea (25,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 50(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (26,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 52(%a1,%d0.l),%a3
	move.w #240,(%a3)
	lea (27,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 54(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (28,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 56(%a1,%d0.l),%a3
	move.w #242,(%a3)
	lea (29,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 58(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (30,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 60(%a1,%d0.l),%a3
	move.w #244,(%a3)
	lea (31,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 62(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (32,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 64(%a1,%d0.l),%a3
	move.w #246,(%a3)
	lea (33,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 66(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (34,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 68(%a1,%d0.l),%a3
	move.w #248,(%a3)
	lea (35,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 70(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (36,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 72(%a1,%d0.l),%a3
	move.w #250,(%a3)
	lea (37,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 74(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (38,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 76(%a1,%d0.l),%a3
	move.w #252,(%a3)
	lea (39,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 78(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (40,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 80(%a1,%d0.l),%a3
	move.w #254,(%a3)
	lea (41,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 82(%a1,%d0.l),%a1
	clr.w (%a1)
	lea (42,%a0),%a1
	move.l %a1,-16(%a5)
	move.l -20(%a5),%d1
	cmp.l %a1,%d1
	jls .L1070
	move.l -24(%a5),%a1
	lea 84(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (43,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 86(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (44,%a0),%a1
	cmp.l %a1,%d1
	jls .L1070
	move.l -24(%a5),%a1
	lea 88(%a1,%d0.l),%a3
	move.w #-8191,(%a3)
	lea (45,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 90(%a1,%d0.l),%a1
	move.w #-256,(%a1)
	move.l -20(%a5),%d1
	lea (46,%a0),%a1
	cmp.l %a1,%d1
	jls .L1070
	move.l -24(%a5),%a1
	lea 92(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (47,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 94(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (48,%a0),%a1
	cmp.l %a1,%d1
	jls .L1070
	move.l -24(%a5),%a1
	lea 96(%a1,%d0.l),%a3
	move.w #-8143,(%a3)
	lea (49,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 98(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	lea (50,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 100(%a1,%d0.l),%a3
	move.w #272,(%a3)
	lea (51,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 102(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (52,%a0),%a1
	cmp.l %a1,%d1
	jls .L1070
	move.l -24(%a5),%a1
	lea 104(%a1,%d0.l),%a3
	move.w #258,(%a3)
	lea (53,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 106(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (54,%a0),%a1
	cmp.l %a1,%d1
	jls .L1070
	move.l -24(%a5),%a1
	lea 108(%a1,%d0.l),%a3
	move.w #146,(%a3)
	lea (55,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
	lea 110(%a1,%d0.l),%a1
	move.w #56,(%a1)
	move.l -20(%a5),%d1
	lea (56,%a0),%a1
	cmp.l %a1,%d1
	jls .L1070
	move.l -24(%a5),%a1
	lea 112(%a1,%d0.l),%a3
	move.w #148,(%a3)
	lea (57,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1070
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
	jls .L1070
	move.l -24(%a5),%a1
	lea 116(%a1,%d0.l),%a3
	move.w #264,(%a3)
	lea (59,%a0),%a3
	cmp.l %d2,%a3
	jcc .L1070
	lea 118(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	move.l -20(%a5),%d2
	lea (60,%a0),%a1
	cmp.l %a1,%d2
	jls .L1070
	move.l -24(%a5),%a1
	lea 120(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (61,%a0),%a3
	cmp.l %d2,%a3
	jcc .L1070
	lea 122(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	tst.l %d3
	jne .L1188
	lea (62,%a0),%a0
.L1073:
	move.l -20(%a5),%d1
	cmp.l %a0,%d1
	jls .L1070
	move.l -24(%a5),%a1
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #-7887,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 2(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
	lea 4(%a1,%d0.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1070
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
	jls .L1070
	move.l -24(%a5),%a0
	move.l %d0,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a3
	move.w #-7631,(%a3)
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1070
	lea 2(%a0,%d1.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1070
	lea 4(%a0,%d1.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1070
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
	jls .L1070
	move.l -24(%a5),%a0
	move.l %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w #-7375,(%a2)
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1070
	lea 2(%a0,%d0.l),%a2
	move.w #-2,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1070
	lea 4(%a0,%d0.l),%a2
	move.w #272,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1070
	lea 6(%a0,%d0.l),%a0
	clr.w (%a0)
	move.l -20(%a5),%a1
	move.l %d1,%a0
	addq.l #4,%a0
	cmp.l %a0,%a1
	jls .L1070
	move.l -24(%a5),%a0
	lea 8(%a0,%d0.l),%a2
	move.w #-7167,(%a2)
	addq.l #2,%d2
	cmp.l %a1,%d2
	jcc .L1070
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
	jls .L1070
	move.l -24(%a5),%a0
	lea 12(%a0,%d0.l),%a2
	move.w #256,(%a2)
	move.l %d1,%d2
	addq.l #7,%d2
	cmp.l %a1,%d2
	jcc .L1070
	lea 14(%a0,%d0.l),%a0
	move.w %d3,(%a0)
	addq.l #8,%d1
	move.l %d1,-16(%a5)
	cmp.l -20(%a5),%d1
	jcc .L1070
	move.w #16,%a0
	add.l %d0,%a0
	add.l -24(%a5),%a0
	move.w #-1,(%a0)
	move.l -16(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-16(%a5)
	cmp.l -20(%a5),%d0
	jcc .L1070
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
.L1069:
.L1066:
	move.l 8(%a5),%a0
	move.b #2,17(%a0)
	movem.l -92(%a5),#3132
	unlk %a5
	rts
.L1188:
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
.L1074:
	addq.l #1,%d4
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	cmp.l %d2,%a0
	jcc .L1070
	lea (-6,%a1),%a3
	move.w -64(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L1070
	lea (-4,%a1),%a3
	move.w %d5,(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L1070
	lea (-2,%a1),%a3
	move.w -62(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L1070
	move.w %d1,(%a1)
	addq.l #4,%a0
	add.l -68(%a5),%d1
	addq.l #8,%a1
	cmp.l %d3,%d4
	jne .L1074
	jra .L1073
.L1070:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1190:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1191
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1191
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1194
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1194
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
.L1191:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1194:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_8
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note
	.section	.text.f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes, @function
f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a5
	move.l 72(%sp),%a2
	move.l 76(%sp),%d3
.L1198:
	tst.w 20(%a5)
	jne .L1197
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
.L1201:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1218
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1219
	moveq #1,%d2
.L1203:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1206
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
	jhi .L1220
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1206
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1206
	clr.l %d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1208
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1206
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
	jhi .L1208
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1213
	sub.l %a0,%a0
.L1209:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1210
	moveq #1,%d0
.L1210:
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
	jeq .L1201
.L1200:
.L1197:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1213:
	move.w %d1,%a0
	jra .L1209
.L1219:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1203
.L1218:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1208:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1220:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1206:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
.L1222:
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1366
	cmp.w #1,%d0
	jls .L1367
	subq.w #1,%d0
.L1229:
	move.w %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1225:
	tst.l %a2
	jeq .L1231
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d1
	cmp.l %d3,%d1
	jcc .L1232
	move.b 3(%a2),%d7
	clr.l %d0
	move.b %d7,%d0
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1368
	clr.l %d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1235
	move.l %d0,%a3
	subq.l #1,%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1248
	move.w #3,%a3
.L1248:
	sub.l %a6,%a6
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1249:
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
	jne .L1250
	move.b 33(%a5),%d0
	jeq .L1252
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1255
	move.b %d6,34(%a5)
.L1252:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1369
.L1258:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1249
.L1361:
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1235:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
.L1231:
	move.l #3,68(%sp)
	move.l #2,72(%sp)
	clr.l 76(%sp)
	clr.l 80(%sp)
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d4
	sub.l %a6,%a6
	clr.l %d6
.L1259:
	lea (14,%a1),%a0
	move.w 12(%a1),%d3
	jne .L1262
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1261
	subq.l #1,%d6
	jeq .L1261
	move.w 26(%a1),%d3
	jeq .L1261
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d6
.L1263:
	move.l 68(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d7
	lsl.l %d0,%d7
	move.w 8(%a0),%d0
	cmp.w %d3,%d0
	jcc .L1298
.L1376:
	tst.w %d0
	jeq .L1298
	cmp.w #1,%d0
	jeq .L1370
	cmp.w 10(%a0),%d0
	jeq .L1371
.L1289:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d7,%d4
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1261
.L1260:
	moveq #2,%d1
	cmp.l %d6,%d1
	jne .L1259
.L1261:
	tst.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	jeq .L1264
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50,%a0
	clr.l %d0
.L1265:
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1267:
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
	jne .L1268
	move.l -26(%a0),%a2
	tst.l %a2
	jeq .L1268
	btst #0,-3(%a0)
	jeq .L1269
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1372
	or.w %d3,%d2
.L1268:
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1267
.L1264:
	tst.w %d2
	jeq .L1266
	move.w %d2,14676118
.L1266:
	clr.w %d3
	cmp.w %a6,%d3
	jeq .L1280
	move.w %a6,%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1280:
	not.w %d2
	and.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%d2
	move.w %a6,%d0
	or.w %d2,%d0
	move.w %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L1367:
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28
	jne .L1373
	tst.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42
	jne .L1374
.L1230:
	move.l %d1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1225
.L1371:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1362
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
	jhi .L1296
	tst.l %d0
	jeq .L1375
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a3
	add.l #14676128,%a3
	move.l %a2,(%a3)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1289
.L1262:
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
	jcs .L1376
.L1298:
	or.w %d7,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1377
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.b #1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+85(%d0.l*2)
	move.w 8(%a0),%d0
	jeq .L1289
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1289
.L1370:
	move.l (%a0),%a3
	lea (4,%a0),%a2
	move.l (%a2),%a4
	moveq #3,%d3
	cmp.l %a4,%d3
	jcc .L1362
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
	jhi .L1296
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
	jcc .L1362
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
	jcc .L1378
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
	jra .L1289
.L1368:
	tst.b %d7
	jeq .L1235
	move.l %d0,%d5
	moveq #4,%d6
	cmp.l %d5,%d6
	jcc .L1237
	moveq #4,%d5
.L1237:
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+70,%a3
	clr.l %d4
	lea f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1238:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1239
.L1380:
	move.b 13(%a3),%d0
	jeq .L1241
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1244
	move.b %d6,14(%a3)
.L1241:
	move.w (%a3),%d0
	jeq .L1379
.L1247:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1361
.L1365:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1380
.L1239:
	move.b %d0,%d7
	subq.b #1,%d7
	move.b %d7,12(%a3)
	cmp.b #1,%d0
	jne .L1242
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1381:
	move.w (%a3),%d0
	jne .L1247
	jra .L1379
.L1366:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1229
	moveq #64,%d0
	move.w %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1225
.L1374:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1225
.L1373:
	and.w #-9,%d2
	tst.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42
	jeq .L1230
	jra .L1374
.L1379:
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
	jne .L1365
	jra .L1361
.L1369:
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1249
	jra .L1361
.L1242:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1381
.L1250:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1253
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1382:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1258
	jra .L1369
.L1244:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1246
	move.w #256,%d0
.L1246:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1381
.L1253:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1382
.L1269:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1383
	lea (36,%a1),%a4
.L1274:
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
	btst #0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1275
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1275:
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
.L1278:
	btst #0,(%a3)
	jeq .L1279
	clr.b (%a3)
	move.w %a6,%d1
	or.w %d3,%d1
	move.w %d1,%a6
.L1279:
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1264
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1267
.L1372:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1274
.L1383:
.L1273:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+203
	jne .L1384
.L1277:
	cmp.w %d1,%d7
	jeq .L1278
.L1387:
	lsl.l #4,%d6
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
	jra .L1278
.L1255:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1385
	add.w #-256,%d0
.L1386:
	move.w %d0,24(%a5)
	jra .L1382
.L1385:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1386
.L1384:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1278
	jra .L1387
.L1377:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1378:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1232:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1375:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1362:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1296:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1389:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1390
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1388
	btst #0,184(%a0)
	jeq .L1396
.L1391:
.L1388:
	move.l (%sp)+,%d2
	rts
.L1396:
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
.L1390:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1398:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1399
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
	jeq .L1400
	clr.l %d1
.L1401:
	cmp.l %a0,%d0
	jls .L1405
	addq.l #1,%d1
	clr.l %d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1401
.L1400:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1406
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1415
	clr.l %d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1406
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1399:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1415:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1406:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1405:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5count:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%d0
.L1417:
	moveq #9,%d1
	move.l %d0,%a0
	cmp.l 88(%a0),%d1
	jcc .L1418
	move.l %d0,%a1
	move.l 84(%a0),%a0
	move.b 9(%a0),%d1
	jne .L1432
	clr.l %d1
	clr.l %d4
.L1419:
	move.l %d4,%d0
	movem.l (%sp)+,#28
	rts
.L1432:
	clr.l %d2
	move.b %d1,%d2
	cmp.b #63,%d1
	jhi .L1433
	lea (424,%a1),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	clr.l %d4
	move.l #-425,%d3
	sub.l %d0,%d3
.L1422:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	move.l %d3,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jeq .L1434
.L1423:
	cmp.l %a0,%d2
	jne .L1422
.L1435:
	clr.l %d1
.L1424:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jeq .L1419
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jne .L1424
	jra .L1419
.L1434:
	cmp.b #1,-64(%a0)
	seq %d1
	extb.l %d1
	sub.l %d1,%d4
	cmp.l %a0,%d2
	jne .L1422
	jra .L1435
.L1418:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1433:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_4_llvm_4292212406285071618
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5count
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
.L1437:
	move.b (%a0),%d0
	jeq .L1443
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	clr.l %d0
.L1439:
	cmp.l %a2,%d1
	jhi .L1441
	cmp.l %d0,%d3
	jeq .L1441
	cmp.b (%a0),%d2
	jeq .L1447
.L1442:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1439
.L1443:
	clr.w %d0
.L1438:
	move.l 32(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1084
	addq.l #8,%sp
	rts
.L1447:
	cmp.b 1(%a0),%d4
	jne .L1442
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
.L1441:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person:
	link.w %a5,#-40
	movem.l #16176,-(%sp)
	move.l 12(%a5),%a1
	move.l 16(%a5),%d1
.L1449:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1450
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
	jhi .L1497
	cmp.l %d1,%d3
	jls .L1450
	tst.l -40(%a5)
	jeq .L1448
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a0),%d2
	move.l 8(%a0),-22(%a5)
	move.l 12(%a0),-32(%a5)
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1498
	cmp.w #16,%d3
	jhi .L1499
.L1457:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1500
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
	jle .L1459
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1459
	move.l 8(%a5),%a0
	move.l 4088(%a0),-36(%a5)
	moveq #39,%d6
	cmp.l -36(%a5),%d6
	jcs .L1459
	move.l -40(%a5),%a3
	move.b 4(%a3),%d7
	move.w %d7,%a0
	cmp.b #30,%d7
	jls .L1460
	move.w #30,%a0
.L1460:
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
.L1459:
	move.l -40(%a5),%a3
	tst.b (%a3)
	jne .L1501
.L1455:
.L1448:
	movem.l -72(%a5),#3324
	unlk %a5
	rts
.L1499:
	moveq #16,%d3
	jra .L1457
.L1498:
	moveq #8,%d3
	jra .L1457
.L1501:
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
	jeq .L1502
.L1462:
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
.L1465:
	move.w %a1,%d6
	cmp.b #1,%d6
	jeq .L1503
.L1466:
	clr.l %d6
	move.w 10(%a2),%d6
	move.l %d6,%a1
	move.w #16,%a2
.L1467:
	move.l %a1,%d7
	muls.l -36(%a5),%d7
	move.l %a2,%d6
	lsr.l %d6,%d7
	move.l %d7,%a1
	tst.b %d0
	jne .L1468
	moveq #1,%d0
.L1468:
	tst.b %d1
	jne .L1469
	and.l #255,%d0
	subq.l #1,%d0
	cmp.l %d0,%a1
	jcc .L1471
	move.l %a1,%d0
.L1471:
	move.l %d2,%d1
	subq.l #6,%d1
	moveq #1,%d6
	cmp.l %d1,%d6
	jcc .L1475
	move.l -40(%a5),%a3
	clr.l %d1
	move.b 6(%a3),%d1
	lsl.l #8,%d1
	or.b 7(%a3),%d1
	add.l %a0,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jcc .L1473
	clr.l %d1
	move.b (%a3,%d0.l),%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1475
	move.l -40(%a5),%a3
	clr.l %d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1477
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d6
	cmp.l %d1,%d6
	jcc .L1477
	moveq #15,%d7
	cmp.l %d2,%d7
	jcc .L1504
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
	jhi .L1505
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
	jhi .L1481
	move.l -32(%a5),%d6
	sub.l -36(%a5),%d6
	move.l %d1,%d7
	add.l %d7,%d7
	move.l %d7,%a0
	add.l %d1,%a0
	cmp.l %d6,%a0
	jhi .L1481
	cmp.l %a1,%d0
	jhi .L1483
	move.l %a1,%a0
	sub.l %d0,%a0
	move.l %d1,%d6
	lsl.l #2,%d6
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l %a0,%a1
	jhi .L1483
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
	jeq .L1506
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
	jhi .L1489
.L1508:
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
	jls .L1487
	moveq #2,%d1
.L1487:
	move.w %d4,%d6
	and.w #-16,%d6
	cmp.w -26(%a5),%d6
	jge .L1448
	move.w %d4,%a1
	lea (15,%a1),%a1
	move.w %a1,%d6
	asr.w #4,%d6
	add.w %d6,%d1
	move.w %d1,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1448
	move.l 8(%a5),%a3
	move.l 4088(%a3),%a1
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L1448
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
.L1503:
	move.l (%a2),%a1
	move.l %a1,%d7
	lsr.l #4,%d7
	move.l %d7,%a1
	move.w #20,%a2
	jra .L1467
.L1502:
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
	jne .L1462
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1462
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1462
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1507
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
	jne .L1466
	jra .L1503
.L1506:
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
	jls .L1508
.L1489:
	move.w -32(%a5),%d1
	move.w %a0,%d5
	jra .L1487
.L1469:
	and.w #255,%d0
	move.w %a1,%d7
	and.l #0xFFFF,%d7
	divu.w %d0,%d7
	move.l %d7,%d0
	swap %d0
	and.l #65535,%d0
	jra .L1471
.L1481:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1505:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1507:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1483:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1450:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1500:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1497:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1504:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1477:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1473:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1475:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person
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
.L1510:
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L1511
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
	jhi .L1529
	sub.l %a3,%a1
	cmp.l %d2,%a1
	jcs .L1515
	move.l %d2,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	move.l %a0,%d3
	lsl.l #2,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	cmp.l %a1,%a0
	jhi .L1515
	tst.l %d0
	jeq .L1516
	tst.b %d1
	jeq .L1530
	move.l 32(%sp),%a0
	move.l %a0,%d2
	add.l %d0,%d2
	sub.l %a1,%a1
.L1519:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d1,%d0
	jcc .L1521
	and.l #255,%d0
	add.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1519
.L1532:
	tst.l %a1
	jeq .L1531
	move.l %a1,%d0
	subq.l #1,%d0
.L1516:
	movem.l (%sp)+,#3084
	rts
.L1521:
	move.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1519
	jra .L1532
.L1531:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1516
.L1530:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1515:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1529:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1511:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board:
	lea (-116,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 164(%sp),%a4
	move.l 168(%sp),%a5
	move.b 175(%sp),62(%sp)
.L1534:
	move.b 179(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1720
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1721
	cmp.l %d6,%d1
	jne .L1722
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1535:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1536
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
	jeq .L1539
	move.l 12(%a4),%d2
	clr.l %d3
.L1538:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a3,%d2
	cmp.l %d7,%d3
	jne .L1538
.L1539:
	move.w %a2,%d3
	move.b %d3,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1536:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
.L1540:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1540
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
	jeq .L1541
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1542
	subq.l #1,%d6
	jeq .L1543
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	tst.l %d7
	jne .L1878
	move.l #-2147483648,%d0
.L1544:
	cmp.l 180(%a4),%d0
	jeq .L1553
.L1552:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1552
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
	jls .L1879
.L1553:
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
	jne .L1560
.L1903:
	tst.l 54(%sp)
	jeq .L1561
	clr.b %d3
.L1562:
	move.l %a3,%a0
	move.l 54(%sp),%a1
	add.l %a3,%a1
	move.l 54(%sp),%d6
.L1564:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1564
.L1563:
	tst.b %d3
	jeq .L1726
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jeq .L1570
.L1569:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1569
.L1912:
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
	jhi .L1570
	move.l %d5,184(%a4)
	tst.b %d3
	jeq .L1880
	move.w #5,%a5
	move.b #1,108(%sp)
.L1571:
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
	jeq .L1607
	move.l %d1,%d3
	add.l %d3,%d3
	add.l %d1,%d3
	lsl.l #2,%d3
	add.l 12(%a4),%d3
	clr.l %d5
	move.b %d4,%d0
	move.w %a5,%d4
	move.w %d0,%a5
.L1605:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1733
	move.w #778,%d0
.L1606:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1605
	move.w %a5,%d4
.L1607:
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1602
	move.w %d1,%d3
.L1602:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #25,%d7
	jle .L1603
	moveq #26,%d7
.L1603:
	tst.w %d3
	jle .L1570
	cmp.w #14,%d0
	jle .L1570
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
	jeq .L1570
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
.L1608:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 108(%sp),%d0
	jne .L1734
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1608
.L1570:
	tst.b 50(%sp)
	jeq .L1568
	cmp.b #1,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jne .L1611
	clr.l %d0
.L1612:
	tst.b %d6
	jeq .L1736
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jeq .L1619
.L1618:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1618
.L1911:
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
	jhi .L1619
	move.l %d3,188(%a4)
	tst.b %d6
	jeq .L1881
	moveq #5,%d2
	move.b #1,54(%sp)
.L1620:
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
	jeq .L1627
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #2,%d3
	sub.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1625:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1738
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1625
.L1627:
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1622
	move.w %d1,%d3
.L1622:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #40,%d7
	jle .L1623
	moveq #41,%d7
.L1623:
	tst.w %d3
	jle .L1619
	cmp.w #29,%d0
	jle .L1619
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
	jeq .L1619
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
.L1628:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1739
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1628
.L1619:
	tst.b 50(%sp)
	jeq .L1617
	cmp.b #2,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jne .L1631
	clr.l %d0
.L1632:
	tst.b %d6
	jeq .L1741
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jeq .L1639
.L1638:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1638
.L1913:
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
	jhi .L1639
	move.l %d3,192(%a4)
	tst.b %d6
	jeq .L1882
	moveq #5,%d2
	move.b #1,54(%sp)
.L1640:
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
	jeq .L1647
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	add.l %d3,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1645:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1743
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1645
.L1647:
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1642
	move.w %d1,%d3
.L1642:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #55,%d7
	jle .L1643
	moveq #56,%d7
.L1643:
	tst.w %d3
	jle .L1639
	cmp.w #44,%d0
	jle .L1639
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
	jeq .L1639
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
.L1648:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1744
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1648
.L1639:
	tst.b 50(%sp)
	jeq .L1637
	cmp.b #3,92(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jne .L1651
	clr.l %d0
.L1652:
	tst.b %d3
	jeq .L1747
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jeq .L1655
.L1654:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1654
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
	jhi .L1655
	move.l %d4,196(%a4)
	tst.b %d3
	jeq .L1883
	moveq #5,%d2
	move.w #1,%a3
.L1656:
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
	jeq .L1663
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1661:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1749
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1661
.L1663:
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1658
	move.w %d1,%d3
.L1658:
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1659
	moveq #71,%d6
.L1659:
	tst.w %d3
	jle .L1655
	cmp.w #59,%d0
	jle .L1655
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
	jeq .L1655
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
.L1664:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1750
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1664
.L1655:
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
.L1573:
	cmp.l 58(%sp),%d2
	jcc .L1728
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 87(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a5
	cmp.b #2,62(%sp)
	jeq .L1884
	tst.b %d7
	jeq .L1729
	move.l #768,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1574:
	cmp.l (%a3),%d3
	jne .L1583
.L1600:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1573
.L1542:
	jsr (%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (116,%sp),%sp
	rts
.L1720:
	clr.l %d6
	move.w #1,%a2
	jra .L1535
.L1541:
	move.l 2(%a5),%d7
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1885
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1886
.L1724:
	move.l #-2147483648,%d1
.L1549:
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
.L1699:
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1702
.L1714:
	cmp.l 50(%sp),%a5
	jeq .L1542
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
	jne .L1887
	clr.l %d4
.L1696:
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
	jeq .L1714
	jra .L1702
.L1886:
	move.l %d7,%a0
	move.l %d3,%a1
	add.l %d7,%a1
	move.l %d3,%d1
.L1698:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1698
	bset #31,%d1
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
	jra .L1699
.L1702:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1702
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
	jhi .L1714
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
	jne .L1703
	tst.l %a5
	jeq .L1888
.L1857:
	move.l 40(%a4),%a0
	tst.l %a0
	jeq .L1712
	moveq #2,%d0
	cmp.l %a0,%d0
	jcc .L1716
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
	jhi .L1598
	sub.l %d0,%a0
	cmp.w #399,%a0
	jls .L1598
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1714
.L1543:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 66(%sp),-(%sp)
	clr.l %d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1889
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
.L1547:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcc .L1751
.L1890:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),50(%sp)
	move.l -6(%a3),%d6
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d6
	jne .L1667
	tst.b %d0
	jne .L1668
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b %d7
.L1666:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jne .L1678
.L1679:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jeq .L1542
.L1870:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcs .L1890
.L1751:
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.l %d6
	moveq #1,%d3
	move.l %d3,50(%sp)
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1679
.L1678:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1678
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
	jhi .L1679
	move.l %d0,(%a1)
	tst.b %d7
	jeq .L1681
	moveq #5,%d4
.L1681:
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
	jne .L1691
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1898:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jne .L1870
	jra .L1542
.L1667:
	move.l 50(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1669
	tst.b %d0
	jeq .L1891
	cmp.b #3,62(%sp)
	jeq .L1892
	cmp.l 54(%sp),%d1
	jcs .L1684
	clr.l %d0
	clr.b %d7
.L1675:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1677:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1677
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1676:
	moveq #4,%d4
.L1894:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1679
	jra .L1678
.L1668:
	cmp.b #3,62(%sp)
	jeq .L1893
	cmp.l 54(%sp),%d1
	jcs .L1684
	move.l #-1073741824,%d0
	clr.b %d7
	moveq #4,%d4
	jra .L1894
.L1722:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1535
.L1721:
	move.w #3,%a2
	jra .L1535
.L1885:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1724
	jra .L1886
.L1878:
	move.l %a3,%a0
	lea (%a3,%d7.l),%a1
	move.l %d7,%d0
.L1551:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1551
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1552
	jra .L1553
.L1889:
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
	jra .L1547
.L1892:
	cmp.l 74(%sp),%a0
	jeq .L1895
.L1683:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1686
	move.l %d1,%d3
.L1686:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1687:
	cmp.l %d1,%d3
	jeq .L1867
	cmp.l %d1,%a5
	jeq .L1712
	move.l 4(%a1),%d0
	jeq .L1866
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1867
.L1689:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1687
	move.l #536870912,%d0
	moveq #1,%d7
.L1674:
	tst.l %d6
	jne .L1675
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1894
.L1888:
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L1896
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jgt .L1897
.L1710:
	tst.w %d2
	jle .L1714
	cmp.w #3,%d0
	jle .L1714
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
	jeq .L1714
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
.L1718:
	move.l %d6,%d2
	jsr (%a6)
	and.l #6,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L1764
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1718
	jra .L1714
.L1691:
	muls.l 46(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,82(%sp)
	move.l 58(%sp),%d6
.L1692:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1760
	move.w #778,%d0
.L1693:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1692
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1898
.L1893:
	cmp.l 74(%sp),%a0
	jne .L1683
	move.l #-536870912,%d0
	moveq #1,%d7
	moveq #4,%d4
	jra .L1894
.L1583:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1583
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
	jhi .L1600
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
	jeq .L1584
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
	jne .L1585
.L1594:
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
	jne .L1899
.L1586:
	cmp.l 58(%sp),%d2
	jcc .L1600
	move.l 54(%sp),%a1
	move.l 36(%a1),%d3
	move.l 40(%a1),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1597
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
	jhi .L1598
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1598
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1573
	jra .L1542
.L1899:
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
.L1595:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jne .L1732
.L1900:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jeq .L1586
.L1871:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jeq .L1900
.L1732:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jne .L1871
	jra .L1586
.L1585:
	move.l 108(%sp),%d0
	muls.l %d1,%d0
	move.l 54(%sp),%a1
	add.l 12(%a1),%d0
	move.l %d5,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	or.w #1856,%d3
	clr.l %d5
.L1592:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1731
.L1901:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1594
.L1872:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1901
.L1731:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1872
	jra .L1594
.L1703:
	muls.l %d7,%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,62(%sp)
.L1706:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr (%a6)
	tst.b %d2
	jeq .L1762
	bftst %d6{#29:#3}
	jne .L1762
	move.w #1018,%d0
.L1707:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jne .L1706
	move.l 62(%sp),%d6
	tst.l %a5
	jne .L1857
	jra .L1888
.L1879:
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
	jne .L1555
.L1559:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1902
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1914:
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
	jeq .L1903
.L1560:
	tst.b 92(%sp)
	seq %d3
	neg.b %d3
	tst.l 54(%sp)
	jne .L1562
	clr.l %d6
	jra .L1563
.L1728:
	move.l #-2147483648,%d3
	sub.l %a5,%a5
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1600
	jra .L1583
.L1884:
	tst.b %d7
	jeq .L1904
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1579
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1600
	jra .L1583
.L1729:
	move.l #256,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1574
.L1904:
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1905
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1600
	jra .L1583
.L1584:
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
	jeq .L1586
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
.L1590:
	jsr (%a6)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1730
	move.w #778,%d0
.L1591:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a4,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1590
	move.l 108(%sp),%d2
	jra .L1586
.L1730:
	move.w #1018,%d0
	jra .L1591
.L1760:
	move.w #1018,%d0
	jra .L1693
.L1762:
	move.w #778,%d0
	jra .L1707
.L1867:
	clr.l %d0
.L1866:
	clr.b %d7
	jra .L1674
.L1887:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1700:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1696
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1700
	jra .L1696
.L1684:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1688:
	move.l 4(%a0),%d0
	jeq .L1866
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1867
	cmp.l %d1,%d3
	jeq .L1867
	lea (10,%a0),%a0
	cmp.l %d1,%a5
	jeq .L1712
	addq.l #1,%d1
	jra .L1688
.L1630:
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1906
.L1637:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jeq .L1745
	clr.b %d3
.L1651:
	move.l 96(%sp),%a0
	move.l 88(%sp),%a1
	add.l %a0,%a1
	move.l 88(%sp),%d0
.L1653:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1652
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1653
	jra .L1652
.L1610:
	move.l %d2,%d3
	moveq #29,%d6
	lsl.l %d6,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1907
.L1617:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jeq .L1630
	clr.b %d6
.L1631:
	move.l 104(%sp),%a0
	move.l 74(%sp),%a1
	add.l %a0,%a1
	move.l 74(%sp),%d0
.L1633:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1632
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1633
	jra .L1632
.L1561:
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1908
.L1568:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jeq .L1610
	clr.b %d6
.L1611:
	move.l 100(%sp),%a0
	move.l 70(%sp),%a1
	add.l %a0,%a1
	move.l 70(%sp),%d0
.L1613:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1612
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1613
	jra .L1612
.L1891:
	move.l %a1,%a0
	add.l %d6,%a1
	move.l %d6,%d0
.L1671:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1671
	bset #31,%d0
	moveq #3,%d4
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1679
	jra .L1678
.L1579:
	or.w #768,%d3
.L1581:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1909:
	cmp.l (%a3),%d3
	jeq .L1600
	jra .L1583
.L1905:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1909
.L1669:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1672:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1672
	move.l %d7,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1910
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1894
.L1747:
	clr.l %d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jne .L1654
	jra .L1655
.L1741:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1638
	jra .L1639
.L1745:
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
	jne .L1654
	jra .L1655
.L1736:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1618
	jra .L1619
.L1726:
	clr.l %d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1569
	jra .L1570
.L1897:
	moveq #15,%d6
	jra .L1710
.L1896:
	move.w %d1,%d2
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jle .L1710
	jra .L1897
.L1895:
	move.l #536870912,%d0
	moveq #1,%d7
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
	jra .L1677
.L1880:
	addq.b #1,%d2
	move.w %d2,%a5
	move.b #4,108(%sp)
	jra .L1571
.L1883:
	addq.b #1,%d2
	move.w #4,%a3
	jra .L1656
.L1882:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1640
.L1881:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1620
.L1907:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1618
	jra .L1911
.L1908:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1569
	jra .L1912
.L1906:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1638
	jra .L1913
.L1910:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d4
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1679
	jra .L1678
.L1902:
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
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1914
.L1555:
	move.l 12(%a4),%d2
	clr.l %d3
.L1558:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1559
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1558
	jra .L1559
.L1733:
	move.w #1018,%d0
	jra .L1606
.L1738:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1625
	jra .L1627
.L1743:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1645
	jra .L1647
.L1749:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1661
	jra .L1663
.L1750:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1664
	jra .L1655
.L1734:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1608
	jra .L1570
.L1739:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1628
	jra .L1619
.L1744:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1648
	jra .L1639
.L1764:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1718
	jra .L1714
.L1598:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1597:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1716:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1712:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1916:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1917
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	clr.w (%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1917
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1917
	lea 8(%a3,%d0.l),%a0
	move.w #184,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1917
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1917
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
	jcc .L1917
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1917
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1917
	lea 28(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (17,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 32(%a3,%d0.l),%a1
	move.w %d3,(%a1)
	lea (19,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 36(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (21,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 40(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (23,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 44(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (25,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 48(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (27,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 52(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (29,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 56(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (31,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 60(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (33,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 64(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (35,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 68(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (37,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 72(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (39,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 76(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (41,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1917
	lea 80(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (43,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1917
	lea 84(%a3,%d0.l),%a0
	move.w #528,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1917:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_CsjlB20s98qPL_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_CsjlB20s98qPL_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_CsjlB20s98qPL_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0,%a0
.L1925:
.L1926:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1926
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1929
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1929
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
	lea f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1929
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1929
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
.L1929:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_CsjlB20s98qPL_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_CsjlB20s98qPL_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsiXKLB58cYu7_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsiXKLB58cYu7_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsiXKLB58cYu7_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1934:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1935
	move.b 2(%a1),%d0
	jeq .L1933
	clr.l %d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	clr.l %d0
.L1938:
	cmp.l %a3,%a0
	jhi .L1960
	jeq .L1940
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1942
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1940
	cmp.b #63,%d1
	jhi .L1945
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1945
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1942
	cmp.b %d3,%d1
	jeq .L1942
.L1945:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1938
	clr.b %d0
.L1936:
.L1933:
	movem.l (%sp)+,#7180
	rts
.L1942:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1933
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1940:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1960:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1935:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsiXKLB58cYu7_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsiXKLB58cYu7_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game, @function
f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a0
.L1962:
	moveq #3,%d0
	cmp.l 28(%sp),%d0
	jcc .L1963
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
	jeq .L1977
.L1972:
	move.l 20(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1967:
.L1977:
	move.l 28(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L1978
.L1965:
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L1972
	moveq #11,%d0
	cmp.l 28(%sp),%d0
	jcc .L1979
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
	jne .L1972
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.b 7(%a0),%d0
	move.l %d0,12(%sp)
	move.w #32,%a1
	add.l %d0,%a1
	cmp.l 28(%sp),%a1
	jhi .L1972
	tst.l 12(%sp)
	jeq .L1973
	lea (32,%a0),%a1
	move.l 12(%sp),%d0
	add.l %a1,%d0
	move.l %d0,8(%sp)
	move.l #-2128831035,%d0
.L1971:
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
	jne .L1971
.L1970:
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
	jne .L1972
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
.L1973:
	move.l #-2128831035,%d0
	jra .L1970
.L1979:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1963:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_8
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1978:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game, .-f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
.L1981:
	move.w 22(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jeq .L1983
.L1986:
	clr.b %d0
	movem.l (%sp)+,#28
	rts
.L1992:
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jne .L1986
.L1983:
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 900(%a1,%d0.l),%d2
	cmp.l 24(%sp),%d2
	jeq .L1987
	tst.l %d2
	sne %d3
	neg.b %d3
	lea (896,%a1),%a0
	clr.l %d1
.L1984:
	cmp.l (%a0),%d2
	seq %d0
	neg.b %d0
	and.b %d3,%d0
	jne .L1992
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d4
	cmp.l %d1,%d4
	jne .L1984
	movem.l (%sp)+,#28
	rts
.L1987:
	moveq #1,%d0
.L1982:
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
.L1994:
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
.L1995:
	cmp.l %d2,%d4
	jeq .L1998
	tst.l (%a2)
	jne .L2006
.L1998:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1995
.L2007:
	clr.b %d3
.L1997:
.L1993:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L2006:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L1998
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1993
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1995
	jra .L2007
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
.L2009:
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
	jhi .L2010
	tst.b %d0
	jeq .L2011
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2013:
	cmp.b 12(%a0),%d3
	jeq .L2014
.L2015:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L2013
.L2011:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	clr.l %d2
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a5
.L2017:
	cmp.l %d2,%d4
	jeq .L2019
	tst.l (%a2)
	jeq .L2019
	cmp.b #1,12(%a2)
	jeq .L2020
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2019
.L2020:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2019
	cmp.b 35(%sp),%d3
	jeq .L2040
.L2021:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L2008
.L2019:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2017
	clr.b %d0
.L2008:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2014:
	cmp.l 4(%a0),%d5
	jeq .L2015
	moveq #1,%d0
.L2016:
.L2041:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2040:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2021
	cmp.b #7,%d0
	jeq .L2021
	moveq #1,%d0
	jra .L2041
.L2010:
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
.L2043:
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
	move.w .L2046(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&10
.L2046:
	.word .L2074-.L2046
	.word .L2054-.L2046
	.word .L2053-.L2046
	.word .L2052-.L2046
	.word .L2051-.L2046
	.word .L2050-.L2046
	.word .L2072-.L2046
	.word .L2048-.L2046
	.word .L2047-.L2046
	.word .L2045-.L2046
.L2066:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2048:
	tst.l %a1
	sne %d2
	neg.b %d2
	move.b %d2,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d1
.L2062:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	move.b 8(%sp),%d2
	and.b %d0,%d2
	jne .L2088
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2062
.L2074:
	moveq #1,%d0
.L2055:
.L2042:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2072:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2047:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2050:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2045:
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
.L2054:
	tst.l %a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2053:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2089
	tst.b %d0
	jeq .L2074
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2061:
	cmp.l (%a0),%a1
	jeq .L2072
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2061
	moveq #1,%d0
	jra .L2042
.L2052:
	cmp.w #2,(%a2)
	jeq .L2074
	cmp.l 20(%a2),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2051:
	cmp.b #2,59(%a2)
	jeq .L2074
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
.L2088:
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
	jne .L2090
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2066
	jhi .L2067
	cmp.b #2,%d1
	jeq .L2042
.L2064:
	move.b %d2,%d0
.L2091:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2067:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2064
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2090:
	clr.b %d2
	move.b %d2,%d0
	jra .L2091
.L2089:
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
.L2093:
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
.L2094:
	move.l (%a0),%d0
	jeq .L2095
	cmp.l %d1,%d0
	jeq .L2095
	cmp.b #1,12(%a0)
	jeq .L2115
.L2095:
	addq.l #1,%a5
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %a5,%d0
	jne .L2094
.L2105:
	sub.l %a5,%a5
.L2096:
	move.b 2245(%a2),%d1
	cmp.b #7,%d1
	jhi .L2099
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2107
	move.l 24(%a0),%d0
	cmp.l %a5,%d0
	jeq .L2100
	tst.l %d0
	jeq .L2100
.L2107:
	lea (18,%sp),%a0
.L2100:
	move.w #2,(%a0)
	movem.l (%sp)+,#11264
	addq.l #8,%sp
	rts
.L2115:
	move.l %d1,-(%sp)
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2105
	move.w %a5,%a5
	move.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	add.l %d0,%d0
	move.l 896(%a2,%d0.l),%a5
	tst.l %a5
	jeq .L2096
	clr.l 14(%sp)
.L2098:
	move.l 14(%sp),%d0
	cmp.l 28(%sp),%d0
	jeq .L2102
	cmp.l (%a3),%a5
	jeq .L2103
.L2102:
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2098
	jra .L2096
.L2103:
	move.l 14(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2098
	jra .L2096
.L2099:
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
.L2117:
	moveq #23,%d0
	cmp.l %d1,%d0
	jcc .L2123
	clr.l %d0
	move.b 22(%a0),%d0
	lsl.l #8,%d0
	or.b 23(%a0),%d0
	clr.l %d2
	move.b 19(%sp),%d2
	lsl.l #2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2120
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L2120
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
.L2123:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2120:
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
.L2125:
	moveq #17,%d0
	cmp.l %d1,%d0
	jcc .L2131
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
	jhi .L2128
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2128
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
.L2131:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2128:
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
.L2133:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2134
	move.b 1(%a5),%d3
	jne .L2144
	clr.b %d0
.L2135:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2144:
	clr.l %d6
	move.b %d3,%d6
	clr.l %d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a2
.L2137:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2139
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2137
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2139:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2134:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2146:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2147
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
	jeq .L2154
	move.b -8(%a5),%d0
.L2150:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2147:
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
.L2154:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2150
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2156:
	clr.l %d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2157
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2158:
	cmp.l %d0,%a1
	jeq .L2169
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2170
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2163
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2163
	cmp.b %d2,%d4
	jeq .L2171
.L2164:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2158
.L2157:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2171:
	clr.l %d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2164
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
.L2170:
	clr.w %d2
	clr.w %d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2163:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2169:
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
.L2173:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2179
	clr.l %d1
	move.b 30(%a0),%d1
	lsl.l #8,%d1
	or.b 31(%a0),%d1
	clr.l %d2
	move.b 19(%sp),%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	jhi .L2176
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2176
	clr.l %d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2179:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2176:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2181:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2182
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2182
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2182:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2187:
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
	jhi .L2188
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2189:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2190
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2191:
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2190:
	move.w %d0,%d1
	lsl.w #4,%d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2188:
	lsl.w #4,%d2
	jra .L2189
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.w 14(%sp),%a1
.L2195:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2203
	move.b %d0,%d2
	addq.b #1,%d2
.L2199:
	add.b %d1,%d0
	and.l #31,%d0
	move.w %a1,2260(%a0,%d0.l*2)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	rts
.L2203:
	cmp.b #31,%d1
	jhi .L2204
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
.L2204:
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
.L2206:
	moveq #27,%d0
	cmp.l %d2,%d0
	jcc .L2212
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
	jhi .L2209
	sub.l %d0,%d2
	moveq #25,%d1
	cmp.l %d2,%d1
	jcc .L2209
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
.L2212:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2209:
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
.L2214:
	moveq #29,%d1
	cmp.l %d0,%d1
	jcc .L2220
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
	jhi .L2217
	sub.l %d1,%d0
	moveq #5,%d2
	cmp.l %d0,%d2
	jcc .L2217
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
.L2220:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2217:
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
.L2222:
	cmp.b #7,%d1
	jhi .L2223
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2221
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2221
	cmp.b #3,%d1
	jeq .L2230
.L2225:
.L2221:
	moveq #1,%d0
	rts
.L2230:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
.L2223:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2232:
	move.b 2250(%a2),%d4
	clr.l %d2
	move.b %d4,%d2
	jeq .L2233
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,%a4
.L2236:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	clr.l %d0
.L2237:
	cmp.l (%a0),%d1
	jne .L2249
	tst.b %d6
	jne .L2273
.L2249:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2237
.L2250:
	cmp.l %d2,%d3
	jeq .L2233
.L2270:
.L2235:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2236
	pea g_anon_36683225439e53b7ed2c8edfda26a160_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2273:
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
	jne .L2270
.L2233:
	moveq #3,%d6
	cmp.l 2328(%a2),%d6
	jcc .L2238
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2231
	and.l #255,%d3
	move.l %a2,%d5
	add.l #672,%d5
	lsl.l #4,%d2
	add.l %d5,%d2
	lea (16,%a2),%a2
	clr.l %d0
.L2241:
	tst.b %d4
	jne .L2274
	clr.b %d1
.L2242:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2275
	cmp.w #2,(%a2)
	jeq .L2276
	moveq #1,%d1
.L2247:
	cmp.b 72(%a2),%d1
	jeq .L2248
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2248:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2241
.L2231:
	movem.l (%sp)+,#7420
	rts
.L2274:
	move.l %d5,%a0
.L2243:
	btst #0,14(%a0)
	jeq .L2245
	clr.l %d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2277
.L2245:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2243
	clr.b %d1
	jra .L2242
.L2276:
	cmp.b #2,59(%a2)
	jeq .L2247
	move.b 58(%a2),%d1
	jra .L2247
.L2277:
	moveq #2,%d1
	jra .L2242
.L2275:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2238:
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
.L2279:
	cmp.l %d0,%d1
	jls .L2280
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L2280
	move.b (%a1,%d0.l),%d3
	move.w %d3,%a0
	move.b (%a1,%d2.l),%d2
	move.l %d0,%d3
	addq.l #2,%d3
	cmp.l %d1,%d3
	jcc .L2280
	addq.l #3,%d0
	cmp.l %d1,%d0
	jcc .L2280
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
.L2280:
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
.L2285:
	move.l 80(%sp),%a0
	move.b 32(%a0),67(%sp)
	move.l 4(%a0),%d6
	tst.b 67(%sp)
	jne .L2286
	tst.l %d6
	jeq .L2314
	move.l 80(%sp),%a0
	move.l (%a0),%a2
.L2298:
	move.l 80(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2300
.L2303:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2299:
.L2286:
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
.L2289:
	move.b 66(%sp),%d3
	addq.b #1,66(%sp)
	cmp.l %a0,%d6
	jls .L2290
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
	jne .L2315
.L2291:
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2289
.L2316:
.L2297:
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
	jeq .L2298
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2315:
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
.L2293:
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
	jeq .L2294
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
	jle .L2295
	cmp.l %a6,%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2294:
	addq.l #4,%d4
	cmp.l %a4,%d3
	jne .L2293
	move.l %d7,%a6
	move.l 68(%sp),%a4
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2289
	jra .L2316
.L2295:
	cmp.l %a6,%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2294
.L2300:
	move.l 80(%sp),%a1
	move.l 24(%a1),%a3
	clr.l %d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a4
	lea f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,%a5
	move.w 72(%sp),%d7
	move.w 74(%sp),%a6
.L2301:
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
	jne .L2317
.L2302:
	addq.l #1,%d2
	addq.l #8,%a3
	cmp.l %d5,%d2
	jeq .L2303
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
	jeq .L2302
.L2317:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2290:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2314:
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
.L2319:
	move.l 28(%a0),46(%sp)
	jeq .L2328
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
.L2321:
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
	jeq .L2322
	cmp.l 60(%sp),%d2
	jeq .L2343
	jls .L2327
.L2322:
	tst.w 44(%sp)
	jeq .L2331
	cmp.l 50(%sp),%d2
	jeq .L2344
	jcc .L2327
.L2331:
	move.l %d2,50(%sp)
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
.L2325:
.L2327:
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2321
.L2345:
	move.l 80(%sp),%a1
	move.l 50(%sp),2(%a1)
	move.l 64(%sp),6(%a1)
	move.w 70(%sp),10(%a1)
	move.w 68(%sp),12(%a1)
.L2320:
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2343:
	cmp.l 72(%sp),%d6
	jhi .L2322
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2321
	jra .L2345
.L2344:
	cmp.l 64(%sp),%d6
	jcc .L2327
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
	jra .L2327
.L2328:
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
.L2347:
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
	jlt .L2415
	move.l 66(%sp),%d1
.L2348:
	tst.l 70(%sp)
	jlt .L2416
	move.l 70(%sp),%d0
.L2349:
	move.l %d1,%d7
	cmp.l %d1,%d0
	jls .L2350
	move.l %d0,%d7
.L2350:
	moveq #3,%d1
	cmp.l %d7,%d1
	jcs .L2351
.L2378:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2351:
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
	jeq .L2392
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2354
	move.w %d5,%d0
.L2354:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,58(%sp)
	cmp.w %d3,%d5
	jle .L2355
	move.w %d5,%d3
.L2355:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,92(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2356
	move.w %d4,%d0
.L2356:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,100(%sp)
	cmp.w %d2,%d4
	jle .L2357
	move.w %d4,%d2
.L2357:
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
.L2358:
	addq.b #1,90(%sp)
	cmp.l %a0,%a6
	jls .L2359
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
	jne .L2417
.L2360:
	move.l 62(%sp),%a0
	add.l 54(%sp),%a0
	move.b 91(%sp),%d4
	cmp.b 90(%sp),%d4
	jne .L2358
	move.l 124(%sp),%d7
	moveq #32,%d0
	cmp.l 96(%sp),%d0
	jcs .L2383
	moveq #1,%d1
	cmp.l 96(%sp),%d1
	jcc .L2378
.L2353:
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
.L2379:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2380:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2386
.L2352:
.L2384:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2386
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2384
.L2386:
	cmp.l %d3,%d1
	jne .L2379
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
.L2381:
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jgt .L2418
.L2382:
	addq.l #4,%a2
	cmp.l %d3,%a2
	jeq .L2378
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jle .L2382
	jra .L2418
.L2416:
	move.l 78(%sp),%d0
	sub.l %a0,%d0
	jra .L2349
.L2415:
	move.l 74(%sp),%d1
	sub.l %a1,%d1
	jra .L2348
.L2392:
	moveq #2,%d0
	move.l %d0,96(%sp)
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
	jra .L2379
.L2417:
	move.w %d0,%d5
	bfextu %d0{#0:#16},%d2
	move.l 62(%sp),%d4
	sub.l %a2,%a2
.L2362:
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
	jle .L2364
	move.w %d3,%d0
.L2364:
	move.w %d0,%a0
	cmp.l 58(%sp),%a0
	jlt .L2363
	move.w %d2,%d0
	cmp.w %d2,%d3
	jge .L2365
	move.w %d3,%d0
.L2365:
	move.w %d0,%a0
	cmp.l 92(%sp),%a0
	jgt .L2363
	move.w %d5,%d0
	cmp.w %d5,%d6
	jle .L2366
	move.w %d6,%d0
.L2366:
	move.w %d0,%a0
	cmp.l 100(%sp),%a0
	jlt .L2363
	move.w %d5,%d0
	cmp.w %d5,%d6
	jge .L2367
	move.w %d6,%d0
.L2367:
	move.w %d0,%a0
	cmp.l 116(%sp),%a0
	jgt .L2363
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
	jeq .L2368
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
	jlt .L2419
	move.l %d1,%a1
	sub.l 108(%sp),%a1
	tst.l %a1
	jlt .L2368
	cmp.l 46(%sp),%a1
	jgt .L2368
	move.l 70(%sp),%d0
	muls.l 104(%sp),%d0
	move.l 66(%sp),%d1
	muls.l 120(%sp),%d1
	sub.l %d1,%d0
.L2387:
	tst.l %d0
	jlt .L2368
	cmp.l 46(%sp),%d0
	jhi .L2368
	cmp.l #65535,46(%sp)
	jhi .L2420
.L2374:
	moveq #31,%d0
	cmp.l 96(%sp),%d0
	jcs .L2376
	move.l %a1,%d0
	moveq #14,%d1
	lsl.l %d1,%d0
	divu.l 46(%sp),%d0
	move.w 98(%sp),%a1
	move.l %d0,128(%sp,%a1.l*4)
.L2376:
	addq.l #1,96(%sp)
.L2368:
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
	jne .L2421
.L2363:
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2362
	jra .L2360
.L2421:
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
	jcs .L2373
	move.w 98(%sp),%a0
	move.l %d0,128(%sp,%a0.l*4)
.L2373:
	addq.l #1,96(%sp)
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2362
	jra .L2360
.L2418:
	add.l %d2,%d0
	move.l %d0,%d0
	jpl .L2422
	addq.l #1,%d0
.L2422:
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
	jne .L2382
.L2383:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2419:
	move.l %d0,%a1
	sub.l %d1,%a1
	sub.l 112(%sp),%a0
	move.l %a0,46(%sp)
	tst.l %a1
	jlt .L2368
	cmp.l %a1,%a0
	jlt .L2368
	move.l 66(%sp),%d0
	muls.l 120(%sp),%d0
	move.l 70(%sp),%d1
	muls.l 104(%sp),%d1
	sub.l %d1,%d0
	jra .L2387
.L2420:
	move.l 46(%sp),%d1
	move.l %a1,%d0
.L2375:
	lsr.l #1,%d0
	move.l %d1,%a0
	lsr.l #1,%d1
	cmp.l #131071,%a0
	jhi .L2375
	move.l %d1,46(%sp)
	move.l %d0,%a1
	jra .L2374
.L2359:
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
.L2424:
	move.l (%a0),(%a2)
	move.w 4(%a0),4(%a2)
	clr.w (%a0)
	move.w (%a2),%d0
	btst #0,%d0
	jne .L2423
	move.b 18(%a0),%d0
	cmp.b #-1,%d0
	jeq .L2438
	move.b 19(%a0),11(%sp)
	clr.l %d1
	move.b %d0,%d1
	cmp.b 11(%sp),%d0
	jne .L2439
	st %d0
.L2429:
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
.L2431:
.L2425:
.L2423:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2438:
	move.w 6(%a0),%d0
	move.l 8(%a0),%d1
	clr.w 6(%a0)
	btst #0,%d0
	jeq .L2440
	move.w #1,(%a2)
	move.l %d1,2(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2439:
	move.l %d1,%d0
	muls.l 12(%a1),%d0
	move.l %d0,12(%sp)
	clr.l %d0
	move.b 11(%sp),%d0
	add.l 16(%a1),%d0
	add.l 12(%sp),%d0
	cmp.l 4(%a1),%d0
	jcc .L2432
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
	jra .L2423
.L2440:
	move.l 12(%a0),(%a2)
	move.w 16(%a0),4(%a2)
	clr.w 12(%a0)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2432:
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
.L2442:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2449
	move.b (%a1),%d3
	add.b 1(%a1),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2449
	tst.b %d3
	jeq .L2448
	clr.b %d1
	move.w #4,%a0
.L2446:
	cmp.l %a0,%d2
	jls .L2447
	addq.b #1,%d1
	clr.l %d0
	move.b (%a1,%a0.l),%d0
	lsl.l #2,%d0
	lea 2(%a0,%d0.l),%a0
	cmp.b %d3,%d1
	jne .L2446
.L2445:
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
.L2448:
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
.L2449:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2447:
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
.L2453:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2459
	clr.l %d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	clr.l %d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2456
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2456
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
.L2459:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2456:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
	move.w 18(%a5),%d0
.L2461:
	bfextu %d0{#16:#8},%d1
	move.l %d1,%a0
	clr.l %d1
	move.b %d0,%d1
	bftst %d0{#16:#8}
	jeq .L2462
	move.w %a0,%d0
	cmp.b #2,%d0
	jeq .L2463
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	move.w %d0,%d1
	move.w #-1,%a0
.L2465:
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
.L2463:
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
.L2462:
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
.L2470:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2478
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
	jhi .L2473
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2473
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
	jhi .L2475
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2475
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
.L2478:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2475:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2473:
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
.L2480:
	moveq #25,%d0
	cmp.l %d1,%d0
	jcc .L2486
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
	jhi .L2483
	sub.l %d0,%d1
	moveq #13,%d2
	cmp.l %d1,%d2
	jcc .L2483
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
.L2486:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2483:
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
.L2488:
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
	jcc .L2489
	move.l 8(%a5),%a3
	move.b (%a3,%d0.l),%d4
	jeq .L2507
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a1
	sub.l %d0,%a1
	add.l 8(%a5),%d0
	move.l %d0,-18(%a5)
	clr.l %d2
	sub.l %a0,%a0
	move.w %a2,%a2
.L2494:
	cmp.l %a1,%d2
	jcc .L2493
	moveq #1,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2493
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
	jcc .L2493
	moveq #3,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2493
	cmp.l %d1,%a2
	jle .L2496
	addq.l #1,%a0
	addq.l #4,%d2
	cmp.l %d4,%a0
	jne .L2494
	lsl.l #2,%d4
	subq.l #2,%d4
	cmp.l %a1,%d4
	jcc .L2493
	moveq #1,%d1
	or.l %d4,%d1
	cmp.l %a1,%d1
	jcc .L2493
	move.l -18(%a5),%a0
	clr.w %d0
	move.b (%a0,%d4.l),%d0
	lsl.w #8,%d0
	move.b (%a0,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2487:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2507:
	move.l #256,%d0
.L2490:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2496:
	move.l -18(%a5),%a3
	move.b (%a3,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a3,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l %a0
	jeq .L2487
	move.l %d2,%d3
	subq.l #4,%d3
	cmp.l %a1,%d3
	jcc .L2493
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a1,%d4
	jcc .L2493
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
	jcc .L2493
	moveq #1,%d4
	or.l %d2,%d4
	cmp.l %a1,%d4
	jcc .L2493
	cmp.l %d1,%d3
	jge .L2487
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
.L2493:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2489:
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
.L2509:
	cmp.b #7,%d1
	jhi .L2520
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
	jeq .L2526
.L2520:
	clr.w %d1
.L2510:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2526:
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
	jlt .L2527
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jlt .L2528
.L2512:
	asr.l #4,%d0
	move.l %d0,-40(%a5)
	move.l -36(%a5),%a2
	move.w 60(%a2),%a2
	move.l %a2,-36(%a5)
	move.w -18(%a5),%a0
	move.w -32(%a5),%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L2513
	tst.w -32(%a5)
	jlt .L2521
	cmp.w #-2047,-28(%a5)
	jge .L2515
	move.l #-32768,%d0
	sub.l %a0,%d0
	move.l %d0,-28(%a5)
	move.l #32767,%d1
	sub.l %a2,%d1
	move.l #-32768,%d0
.L2516:
	add.l %d1,%d1
	cmp.l %a1,%d1
	jgt .L2523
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
.L2530:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2513:
	move.w -32(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-32(%a5)
.L2514:
	cmp.w #-2047,-28(%a5)
	jlt .L2522
.L2529:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
.L2517:
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l -32(%a5),%d1
	sub.l -36(%a5),%d1
	jpl .L2516
	move.l -36(%a5),%d1
	sub.l -32(%a5),%d1
	jra .L2516
.L2528:
	moveq #15,%d1
	add.l %d1,%d0
	jra .L2512
.L2527:
	moveq #15,%d2
	add.l %d2,%d1
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jge .L2512
	jra .L2528
.L2522:
	move.l #-32768,%d0
	jra .L2517
.L2521:
	move.l #-32768,-32(%a5)
	cmp.w #-2047,-28(%a5)
	jlt .L2522
	jra .L2529
.L2523:
	clr.w %d1
	move.l %a1,%d2
	asr.l #4,%d2
	move.l -40(%a5),%d0
	asr.l #4,%d0
	muls.l %d0,%d2
	move.l %d2,%a1
	jra .L2530
.L2515:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l #32767,%d1
	sub.l -36(%a5),%d1
	jra .L2516
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-52
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2532:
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
.L2533:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2599
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2538:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2576
	cmp.b #-1,%d0
	jeq .L2576
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2602
.L2536:
.L2576:
.L2537:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2538
.L2599:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2603
.L2539:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2604
	tst.b %d1
	jeq .L2550
	lea (1744,%a4),%a0
	and.l #255,%d1
	add.l %a0,%d1
	clr.b %d0
.L2548:
	addq.l #1,%a0
	cmp.b #31,%d0
	jhi .L2549
	and.l #255,%d0
	move.b -1(%a0),188(%a3,%d0.l)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2549:
	cmp.l %d1,%a0
	jne .L2548
.L2550:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2605
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2551:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2552:
	cmp.l %a0,%a1
	jeq .L2606
.L2556:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2607
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2556
.L2606:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2608
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2609
	tst.b %d3
	jne .L2610
.L2561:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2575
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
.L2607:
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
	jra .L2552
.L2575:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -92(%a5),#23804
	unlk %a5
	rts
.L2608:
	move.b -41(%a5),%d0
	btst #0,%d0
	jeq .L2611
.L2573:
	move.b #1,-41(%a5)
	jra .L2561
.L2603:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2539
	clr.l %d2
	move.b -2(%a5),%d2
	and.l #255,%d1
	add.l %d2,%d1
	lea 72(%a3,%d2.l),%a1
	lea 608(%a4,%d2.l),%a0
	moveq #64,%d0
	cmp.l %d2,%d0
	jhi .L2612
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
.L2543:
	cmp.l %a0,%a2
	jeq .L2613
	move.b (%a0),%d0
	addq.l #1,%a0
	btst #0,%d0
	jeq .L2614
	st %d0
.L2554:
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2543
	jra .L2539
.L2602:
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
	jhi .L2615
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
	jra .L2533
.L2611:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2566:
	tst.l (%a2)
	jne .L2616
.L2567:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2566
.L2617:
	clr.b -41(%a5)
	jra .L2561
.L2616:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2573
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2566
	jra .L2617
.L2610:
	lea (2196,%a4),%a2
	clr.l %d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2564:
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
	jhi .L2565
	and.l #255,%d2
	move.w -30(%a5),150(%a3,%d2.l*2)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2565:
	cmp.l %a2,%d3
	jne .L2564
	jra .L2561
.L2614:
	move.b 1071(%a0),%d0
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2543
	jra .L2539
.L2615:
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
	jra .L2533
.L2612:
	moveq #64,%d2
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
	jra .L2543
.L2604:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2613:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2609:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2605:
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
.L2619:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2620
	cmp.w #2,%d0
	jeq .L2621
	tst.w %d0
	jne .L2622
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2636
.L2622:
	clr.b %d0
.L2629:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2621:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2622
	cmp.b #-1,%d0
	jeq .L2622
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
.L2620:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
.L2636:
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
	jhi .L2622
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2622
	clr.l %d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2637
	move.l -18(%a5),%a0
	move.b 608(%a0,%d0.l),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2637:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2639:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2640
	tst.b %d0
	jne .L2835
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2645
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2642:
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
	jhi .L2737
.L2837:
	tst.b %d1
	jeq .L2737
	move.l #67174399,%d0
.L2638:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2640:
	cmp.w #179,-84(%a5)
	jgt .L2734
	tst.b %d0
	jne .L2734
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2645
	tst.b -118(%a5)
	jne .L2734
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2734
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2836
	move.w #-1,-100(%a5)
.L2676:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2699
	btst #0,502(%a2)
	jeq .L2832
.L2699:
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
	jeq .L2832
	move.w -100(%a5),%d2
	bfextu %d2{#16:#8},%d0
	bftst %d2{#16:#8}
	jeq .L2701
	cmp.b #2,%d0
	jhi .L2702
	clr.l %d0
	move.w %d2,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2835:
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
	jls .L2837
.L2737:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2738
	tst.b %d0
	jeq .L2738
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2734:
	moveq #0,%d0
	not.w %d0
.L2643:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2738:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2739
	tst.b %d0
	jeq .L2739
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2739:
	tst.b -116(%a5)
	jeq .L2650
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2734
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2711
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2838
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2650:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2652
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2839
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2836:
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
	jls .L2736
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%a1
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2678
	moveq #64,%d1
.L2678:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (608,%a2),%a2
	move.l %a2,-92(%a5)
.L2679:
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
.L2680:
	cmp.l -88(%a5),%d0
	jeq .L2840
	move.l %d0,%d1
	addq.l #1,%d1
	btst #0,(%a0)
	jeq .L2841
	addq.l #1,%a0
	cmp.l %a1,%d1
	jeq .L2677
	move.l %d1,%d0
	jra .L2680
.L2701:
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
	jge .L2702
.L2832:
	clr.l %d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2736:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2677:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2684
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2676
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2686:
.L2687:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2688
	cmp.b -118(%a5),%d0
	jne .L2687
	jra .L2676
.L2652:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2656
	tst.b %d0
	jeq .L2656
	clr.l %d1
.L2654:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	clr.l %d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2645
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2703
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2841:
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
	jge .L2695
	cmp.w %d2,%d0
	jgt .L2695
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2695
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2695
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2695
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2695:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2697
	move.b -119(%a5),%d0
.L2697:
	and.l #255,%d0
	move.l %d0,%a1
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2698
	moveq #64,%d1
.L2698:
	cmp.l -122(%a5),%a1
	jeq .L2677
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
	jra .L2680
.L2688:
	cmp.b #7,-116(%a5)
	jhi .L2689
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
	jle .L2842
.L2693:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2694
	move.b -118(%a5),%d0
.L2694:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2687
	jra .L2676
.L2842:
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
	jeq .L2693
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2693
.L2702:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2839:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2843
	moveq #24,%d0
	lsl.l %d0,%d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2844:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2711:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2656:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2740
	tst.b %d0
	jeq .L2740
	moveq #1,%d1
	jra .L2654
.L2703:
	move.l #256,%d0
	move.l 8(%a5),%a2
	or.b 188(%a2,%a0.l),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2843:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2638
	moveq #24,%d2
	lsl.l %d2,%d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2844
.L2838:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2714
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2715
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2716
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2717
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2740:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2741
	tst.b %d0
	jeq .L2741
	moveq #2,%d1
	jra .L2654
.L2714:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2741:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2742
	tst.b %d0
	jeq .L2742
	moveq #3,%d1
	jra .L2654
.L2715:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2742:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2743
	tst.b %d0
	jeq .L2743
	moveq #4,%d1
	jra .L2654
.L2716:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2743:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2744
	tst.b %d0
	jeq .L2744
	moveq #5,%d1
	jra .L2654
.L2717:
	move.l #393215,%d0
.L2646:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2744:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2745
	tst.b %d0
	jeq .L2745
	moveq #6,%d1
	jra .L2654
.L2745:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2746
	tst.b %d0
	jeq .L2746
	moveq #7,%d1
	jra .L2654
.L2746:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2747
	tst.b %d0
	jeq .L2747
	moveq #8,%d1
	jra .L2654
.L2747:
	tst.b -106(%a5)
	jeq .L2748
	tst.b %d0
	jeq .L2748
	moveq #9,%d1
	jra .L2654
.L2748:
	tst.b -118(%a5)
	jeq .L2749
	tst.b %d0
	jeq .L2749
	moveq #10,%d1
	jra .L2654
.L2749:
	tst.b -116(%a5)
	jeq .L2750
	tst.b %d0
	jeq .L2750
	moveq #11,%d1
	jra .L2654
.L2750:
	tst.b -114(%a5)
	jeq .L2751
	tst.b %d0
	jeq .L2751
	moveq #12,%d1
	jra .L2654
.L2751:
	tst.b -102(%a5)
	jeq .L2752
	tst.b %d0
	jeq .L2752
	moveq #13,%d1
	jra .L2654
.L2752:
	tst.b -96(%a5)
	jeq .L2753
	tst.b %d0
	jeq .L2753
	moveq #14,%d1
	jra .L2654
.L2753:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2754
	tst.b %d0
	jeq .L2754
	moveq #15,%d1
	jra .L2654
.L2754:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2684:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2840:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2689:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2645:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2846:
	move.l 12(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2847
	cmp.b #10,%d0
	jeq .L2847
.L2848:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2849
	move.l 12(%a5),%a0
	cmp.b #1,361(%a2,%a0.l)
	jeq .L2850
	clr.l %d0
.L2851:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2847:
	btst #0,-2(%a5)
	jeq .L2848
	move.l -16(%a5),%d1
	jra .L2848
.L2850:
	move.w 14(%a5),%a0
	move.l %a0,%d0
	lsl.l #2,%d0
	move.l 104(%a2,%d0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2849:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_5_llvm_4292212406285071618
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2861:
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
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2874
	clr.w %d0
.L2862:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2874:
	move.l -36(%a5),-44(%a5)
	move.l 8(%a5),%a0
	move.b 100(%a0),-39(%a5)
	move.l -44(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -16(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a4
	jsr (%a4)
	lea (16,%sp),%sp
	move.b -39(%a5),%d0
	cmp.b -3(%a5),%d0
	jeq .L2866
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2864
	clr.l %d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2865
.L2866:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2869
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
.L2867:
	cmp.b -21(%a5),%d5
	jne .L2868
	cmp.b -20(%a5),%d4
	jne .L2868
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2875
.L2868:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2866
.L2865:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2867
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2865
	jra .L2866
.L2875:
	move.l -52(%a5),-44(%a5)
	jra .L2866
.L2869:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2864:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618
	.section	.text.f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2877:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2879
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
	jcc .L2879
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2879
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
	jcc .L2879
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2879
	clr.l %d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2883
	cmp.l %a1,%d1
	jcs .L2883
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2879:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2883:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2887:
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
	jeq .L2888
	clr.l %d4
	move.b %d3,%d4
.L2892:
	tst.l %d1
	jne .L2927
.L2894:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L2904:
.L2927:
	move.l %d2,%d0
	add.l %d1,%d0
	move.l %d2,%a0
	sub.l %a1,%a1
.L2890:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L2928
.L2891:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L2894
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L2891
.L2928:
	sub.l %a1,%d1
	add.l %a1,%d2
	subq.l #1,%d4
	jne .L2892
.L2893:
.L2888:
	tst.l %d1
	jne .L2929
	tst.l %d2
	jeq .L2894
	move.w #60,10(%a2)
.L2900:
	move.b %d3,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L2929:
	move.l %d2,%a1
	add.l %d1,%a1
	move.l %d2,%a0
	clr.l %d0
.L2897:
	cmp.b #12,(%a0)
	jeq .L2902
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L2897
	move.l %d1,%d0
.L2898:
.L2902:
	tst.l %d2
	jeq .L2894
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
	jls .L2905
	moveq #60,%d0
.L2905:
	move.w %d0,10(%a2)
	jne .L2900
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L2931:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2932
	cmp.w #2,%d0
	jeq .L2933
	tst.w %d0
	jne .L2936
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L2935:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L2934:
	unlk %a5
	rts
.L2933:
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
	jra .L2934
.L2936:
	moveq #1,%d0
	clr.l %d1
	unlk %a5
	rts
.L2932:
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
	jra .L2934
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L2940:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L2941
	tst.b -154(%a5)
	jne .L3036
.L2941:
	btst #0,500(%a2)
	jne .L3037
	cmp.w #-1,%d3
	jeq .L2955
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2969
	cmp.w #2,%d0
	jeq .L2970
	tst.w %d0
	jne .L2971
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3038
.L2972:
	cmp.b #-1,%d2
	jeq .L2979
	and.l #255,%d2
.L2975:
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
	jeq .L2990
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2977:
	clr.l %d1
.L2981:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2982
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2982:
	cmp.l %d0,%a0
	jne .L2981
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2983
	lea -84(%a5,%d1.l),%a0
.L2980:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2983:
	tst.l -178(%a5)
	jeq .L2955
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2985:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2986
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2986:
	cmp.l -190(%a5),%d0
	jne .L2985
.L2955:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3037:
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
	jne .L3039
	lea (-84,%a5),%a0
.L2945:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2965:
	tst.l -178(%a5)
	jeq .L2955
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2967:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2968
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2968:
	cmp.l -190(%a5),%d0
	jne .L2967
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3036:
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
	jne .L3040
	lea (-84,%a5),%a0
.L2942:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2950:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L2951
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2953:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2954
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2954:
	cmp.l %d0,%a0
	jne .L2953
.L2951:
	cmp.w -180(%a5),%d3
	jeq .L2955
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2956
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
	jne .L3033
.L2957:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2960
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2960:
	tst.l -178(%a5)
	jeq .L2955
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2961:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2962
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2962:
	cmp.l -190(%a5),%d0
	jne .L2961
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3039:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d1
.L2963:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2964
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2964:
	cmp.l %d0,%a0
	jne .L2963
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2965
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2965
.L2970:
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
	jra .L2972
.L2956:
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
	jeq .L2960
.L3033:
	move.l %d0,%a0
	add.l %d1,%d0
.L2958:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2959
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2959:
	cmp.l %a0,%d0
	jne .L2958
	jra .L2957
.L2990:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2983
.L2969:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L2979
	move.b -151(%a5),%d2
	jra .L2972
.L2979:
	clr.l %d2
	jra .L2975
.L3038:
	cmp.b #-1,%d2
	jeq .L2971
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
	jne .L2975
.L2971:
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_24,%a0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_24+5,%d0
	clr.l %d1
	jra .L2981
.L3040:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d2
.L2948:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2949
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2949:
	cmp.l %d0,%a0
	jne .L2948
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2950
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L2950
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a2
	move.b 63(%sp),%d6
	move.w 66(%sp),%a6
.L3042:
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
	jeq .L3043
	and.l #255,%d3
	lea (684,%a2),%a3
	moveq #1,%d2
	clr.l %d4
	lea memmove,%a4
.L3044:
	cmp.b (%a3),%d6
	jeq .L3046
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3047
	pea 16.w
	pea -12(%a3)
	move.w %d4,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a2,%d0.l)
	jsr (%a4)
	addq.l #1,%d4
	lea (12,%sp),%sp
.L3046:
	cmp.l %d3,%d2
	jeq .L3064
.L3045:
	addq.l #1,%d2
	lea (16,%a3),%a3
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3044
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3043:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3061
	moveq #60,%d0
	move.l #672,%d3
.L3052:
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
.L3064:
	move.b %d4,%d3
	move.b %d4,2250(%a2)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%d2
	jeq .L3048
.L3061:
	move.l %d0,%a1
	add.l %d1,%a1
	move.l %d0,%a0
	clr.l %d2
.L3049:
	cmp.b #12,(%a0)
	jeq .L3048
	addq.l #1,%a0
	addq.l #1,%d2
	cmp.l %a1,%a0
	jne .L3049
	move.l %d1,%d2
.L3048:
	cmp.b #7,%d3
	jhi .L3050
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
	jls .L3052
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
.L3050:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3047:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1244
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3066:
	lea (-336,%a5),%a3
	move.l %a5,-1230(%a5)
	move.l %a3,%a0
.L3067:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1230(%a5),%a0
	jne .L3067
	btst #0,185(%a4)
	jne .L3068
	btst #0,834(%a4)
	jne .L3654
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3076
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
.L3384:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3420
	move.b 839(%a4),%d0
.L3102:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3072
	tst.b %d1
	jeq .L3109
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3107:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3391
	and.l #255,%d0
	lsl.l #4,%d0
	lea 368(%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1022(%a5)
	move.l 8(%a2),-1018(%a5)
	move.l 12(%a2),-1014(%a5)
.L3108:
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3107
.L3109:
	moveq #24,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3655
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
.L3110:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3110
	move.l %d0,-1126(%a5)
	move.l %a0,-1090(%a5)
	move.l 274(%a4),-1202(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),%d5
	jne .L3111
	move.l -762(%a5),%a6
	moveq #4,%d0
	cmp.l %a6,%d0
	jcc .L3112
	move.l -766(%a5),-1230(%a5)
	move.l -1230(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3656
.L3111:
	move.l -1202(%a5),%a2
	clr.l 4088(%a2)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a3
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
	jhi .L3072
	lea (-964,%a5),%a3
	cmp.b #1,%d0
	jls .L3123
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3124:
	move.l %d5,%a0
	move.l %d4,%d3
.L3125:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3126
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3126
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3129
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3125
.L3129:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3124
	move.l %d7,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	move.l %d0,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jne .L3131
.L3130:
	lea f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3136:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%a3
	jne .L3136
.L3137:
	move.b 70(%a4),-1186(%a5)
	cmp.b #4,-1186(%a5)
	jhi .L3072
.L3133:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3072
	tst.b %d0
	jeq .L3142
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
.L3143:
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
	jeq .L3144
	and.l #255,%d2
	move.l %d0,%d3
.L3148:
	tst.l %d1
	jne .L3657
.L3145:
.L3197:
.L3198:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3143
.L3691:
	move.l -1218(%a5),%a4
.L3142:
	tst.l -1170(%a5)
	jeq .L3244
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
.L3202:
	move.l -1226(%a5),%a0
	move.b 12(%a0),-1227(%a5)
	move.l (%a0),-1210(%a5)
	move.l 4(%a0),-1218(%a5)
	jeq .L3401
	move.l -1218(%a5),%d4
	move.l -1210(%a5),%d5
	sub.l %a3,%a3
	clr.l -1222(%a5)
.L3214:
	move.l %d5,%d2
	add.l %d4,%d2
	move.l %d5,%a0
	sub.l %a1,%a1
.L3204:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3658
	addq.l #1,%a0
	moveq #1,%d1
	cmp.l %d2,%a0
	jne .L3204
	move.l %d5,%a0
	move.l %d4,%d0
.L3203:
	moveq #1,%d2
	cmp.l -1194(%a5),%d2
	jcc .L3154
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
.L3213:
	cmp.l -1194(%a5),%a2
	jhi .L3155
	cmp.l %a4,%d7
	jcs .L3158
	cmp.l %d7,%d2
	jhi .L3158
	tst.l %d0
	jne .L3659
.L3206:
	tst.b %d1
	jne .L3212
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d1
	tst.l %d4
	jne .L3214
	move.l %d5,%a0
	jra .L3213
.L3654:
	btst #0,836(%a4)
	jne .L3660
	cmp.w #2,222(%a4)
	jeq .L3420
	clr.l -1170(%a5)
.L3073:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3102
	move.b %d1,%d0
	jra .L3102
.L3123:
	move.l %d7,%d1
	lsl.l #2,%d1
	add.l %a3,%d1
	move.l %d1,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jeq .L3661
.L3131:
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
.L3134:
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
	jeq .L3662
	tst.b %d0
	jne .L3219
	cmp.l %d5,%a3
	jeq .L3405
	move.l %a3,%a6
	addq.l #4,%a3
.L3219:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3220
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3223
.L3217:
	cmp.b #-1,%d4
	jeq .L3225
.L3664:
	cmp.b #63,%d4
	jhi .L3226
	and.l #255,%d4
	move.l -1130(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3226
	cmp.b #-1,-1186(%a5)
	jeq .L3225
	cmp.b -1186(%a5),%d0
	jeq .L3225
.L3226:
	addq.l #1,%d2
	cmp.l -1178(%a5),%d2
	jeq .L3663
.L3230:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4732(%a4),%d2
	jcs .L3134
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3223:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3408
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3220
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3223
.L3224:
.L3699:
	cmp.b #-1,%d4
	jne .L3664
.L3225:
	cmp.b #1,-1218(%a5)
	jls .L3409
	move.b -1162(%a5),%d0
	jne .L3229
	moveq #1,%d0
.L3229:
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
.L3228:
	moveq #3,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3232
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 3(%a0),%d0
	moveq #10,%d1
	lsl.l %d1,%d0
	move.l %d0,-1218(%a5)
	cmp.l -1166(%a5),%d0
	jhi .L3665
	move.l -1166(%a5),%a0
	sub.l -1218(%a5),%a0
	moveq #15,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3666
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
	jhi .L3667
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
	jhi .L3236
	move.l %a0,%d4
	sub.l %a1,%d4
	move.l %d0,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d0,%a0
	cmp.l %d4,%a0
	jhi .L3236
	cmp.l -1206(%a5),%d1
	jhi .L3241
	move.l -1206(%a5),%a0
	sub.l %d1,%a0
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	cmp.l %a0,%d3
	jhi .L3241
	clr.w %d3
	move.b -1226(%a5),%d3
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d3,%d0
	move.w %d6,%d4
	and.w #-16,%d4
	cmp.w -1146(%a5),%d4
	jge .L3226
	move.w %d0,%d4
	lsl.w #4,%d4
	cmp.w -1158(%a5),%d4
	jle .L3226
	move.l 4088(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3226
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
	jne .L3230
.L3663:
	move.l -1130(%a5),%a4
	move.l %d5,-1226(%a5)
	tst.l %a6
	jeq .L3137
	lea f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3141:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jeq .L3137
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jne .L3141
	jra .L3137
.L3391:
	clr.l %d0
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3107
	jra .L3109
.L3306:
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
.L3310:
	cmp.l (%a0),%d2
	jeq .L3668
.L3328:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3310
	move.l -1174(%a5),%a3
	move.l (%a3),-1170(%a5)
	move.l 4(%a3),-1218(%a5)
	tst.w %d3
	jne .L3330
	moveq #1,%d0
	cmp.l -1218(%a5),%d0
	jcc .L3154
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
	jhi .L3155
	move.l -1218(%a5),%d1
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L3158
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	cmp.l %d1,%d0
	jhi .L3158
	clr.l %d1
	clr.l -1134(%a5)
	moveq #2,%d5
	move.l %d5,-1194(%a5)
	moveq #1,%d0
	move.l %d0,-1166(%a5)
.L3331:
	btst #0,%d6
	jeq .L3414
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jne .L3669
.L3320:
	moveq #39,%d2
	cmp.l %d7,%d2
	jcs .L3361
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a2)
	move.l %d4,4(%a2)
	move.l -340(%a5),%d7
	addq.l #1,%d7
	move.l %d7,-340(%a5)
.L3361:
	move.l -1222(%a5),%a2
	addq.l #1,344(%a2)
.L3299:
	lea (34,%a6),%a6
	addq.l #1,-1230(%a5)
	moveq #34,%d4
	add.l %d4,-1226(%a5)
	cmp.l -1186(%a5),%a6
	jne .L3283
	move.l -1060(%a5),%d7
	move.l -1222(%a5),%a4
.L3282:
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1202(%a5),%a2
	move.l -1206(%a5),%a3
	move.l 4088(%a3),1360(%a2)
	move.l 4088(%a3),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3296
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
	jcs .L3254
	move.l -1174(%a5),%a3
	btst #0,265(%a3)
	jeq .L3418
	move.b #40,-1226(%a5)
.L3362:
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
	jeq .L3419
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
.L3363:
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
	jls .L3364
	add.l %d1,%d1
	lea (%a3,%d1.l),%a1
	move.w %d6,(%a1)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L3364
	lea 4(%a3,%d1.l),%a1
	move.w -1222(%a5),(%a1)
	move.l %a0,%d0
	addq.l #5,%d0
	cmp.l %d2,%d0
	jcc .L3364
	lea 8(%a3,%d1.l),%a1
	move.w #184,(%a1)
	addq.l #2,%d0
	cmp.l %d2,%d0
	jcc .L3364
	lea 12(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (9,%a0),%a1
	cmp.l %d2,%a1
	jcc .L3364
	lea 16(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (11,%a0),%a0
	move.l %a0,-1222(%a5)
	tst.l %d3
	jeq .L3370
	tst.b %d5
	jeq .L3670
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
.L3366:
	addq.l #1,%d7
	cmp.l %d2,%d1
	jcc .L3364
	lea (-4,%a0),%a2
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.w %d5,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %d2,%a1
	jcc .L3364
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d4,%d0
	cmp.l %d3,%d7
	jne .L3366
.L3370:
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
	jcc .L3364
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
	jhi .L3368
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3368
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
	jsr f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3373:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3373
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
.L3074:
.L3420:
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3662:
	tst.b %d0
	jne .L3217
	cmp.l %a3,%d5
	jeq .L3217
.L3222:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3220
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1130(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3407
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3222
	jra .L3217
.L3409:
	clr.l %d4
	jra .L3228
.L3068:
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_36,-336(%a5)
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
	jcc .L3076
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
	jra .L3384
.L3405:
	sub.l %a6,%a6
	jra .L3217
.L3657:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	clr.l %d0
.L3146:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3671
.L3147:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3198
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3147
.L3671:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3148
	move.l %d3,-1222(%a5)
.L3144:
	tst.l %d1
	jne .L3672
.L3149:
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3393
.L3693:
	move.l %d1,%d5
	move.l -1222(%a5),%d6
	sub.l %a3,%a3
	clr.l -1226(%a5)
.L3167:
	move.l %d6,%d3
	add.l %d5,%d3
	move.l %d6,%a0
	sub.l %a1,%a1
.L3152:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3673
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3152
	move.l %d6,%a0
	move.l %d5,%d0
.L3151:
	moveq #1,%d3
	cmp.l -1118(%a5),%d3
	jcc .L3154
	move.b 1(%a2),%d4
	clr.l %d7
	move.b %d4,%d7
	move.l %d7,%a6
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d7,%d3
	lsl.l #2,%d3
	add.l %d7,%d3
.L3166:
	moveq #3,%d7
	cmp.l -1118(%a5),%d7
	jcc .L3155
	cmp.l %a4,%a6
	jhi .L3158
	cmp.l %a4,%d3
	jhi .L3158
	tst.l %d0
	jne .L3674
.L3159:
	tst.b %d2
	jne .L3165
.L3685:
	addq.w #1,%a3
	move.l %d5,%d0
	moveq #1,%d2
	tst.l %d5
	jne .L3167
	move.l %d6,%a0
	jra .L3166
.L3212:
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
	jeq .L3404
	moveq #9,%d2
.L3215:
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
	jge .L3216
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1158(%a5),%d3
	jle .L3216
	move.l -1202(%a5),%a2
	move.l 4088(%a2),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3216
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
.L3216:
	move.l -1206(%a5),%d0
	cmp.l -1226(%a5),%d0
	jne .L3202
	move.l -1182(%a5),%a4
.L3244:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3244
	move.l %d0,-1086(%a5)
	move.l %a0,-1082(%a5)
.L3245:
	lea g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0,%a2
	move.l (%a2),%d7
	tst.l %d7
	jne .L3245
	move.l -1174(%a5),%a3
	move.l 8(%a3),%d5
.L3246:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3246
	move.l %d0,-1162(%a5)
	move.l %a0,-1078(%a5)
	move.l -766(%a5),%a0
	move.l -762(%a5),%a2
	moveq #2,%d0
	cmp.l %a2,%d0
	jcc .L3247
	move.b 2(%a0),%d2
	jeq .L3248
	and.l #255,%d2
	lea (16,%a0),%a0
	lea (-16,%a2),%a1
	clr.l %d1
	moveq #16,%d0
.L3250:
	cmp.l %d0,%a2
	jcs .L3675
	jeq .L3254
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3253
	moveq #1,%d4
	cmp.l %a1,%d4
	jcc .L3254
	cmp.b #63,%d3
	jhi .L3256
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3256
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3253
	cmp.b %d4,%d3
	jeq .L3253
.L3256:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a1
	cmp.l %d2,%d1
	jne .L3250
.L3248:
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	clr.l %d6
.L3260:
	cmp.l #1023,%d1
	jls .L3258
	add.l %a0,%d6
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3410
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -996(%a5),%d4
	clr.l %d0
	lea (16,%sp),%sp
.L3261:
	cmp.b #-1,%d2
	jeq .L3262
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
.L3262:
	move.l %d6,-890(%a5)
	move.l #256,-886(%a5)
	move.b %d3,-882(%a5)
	move.l %d4,-898(%a5)
	move.l %d0,-894(%a5)
	clr.b -881(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3263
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
	jsr f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jeq .L3676
	move.l -1178(%a5),%a3
	move.l 4(%a3),%d5
	move.l 330(%a4),%d4
	jeq .L3266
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
.L3270:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l -1222(%a5),%d3
	jls .L3271
	move.l -1222(%a5),%d3
.L3271:
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jls .L3270
	move.l -1226(%a5),%d7
	move.l -1230(%a5),%a4
	move.l -1202(%a5),%a2
	clr.l 1360(%a2)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	clr.l -1210(%a5)
.L3268:
	clr.l 344(%a4)
	move.l -1206(%a5),%a2
	move.l 4088(%a2),%d0
	jeq .L3282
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
.L3283:
	move.l %d7,%d0
	lsl.l #3,%d0
	lea -660(%a5,%d0.l),%a2
	tst.l %d7
	jne .L3677
.L3292:
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jls .L3298
.L3682:
	move.l %a6,-(%sp)
	move.l -1226(%a5),-(%sp)
	jsr f__RNvXsj_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jne .L3299
.L3300:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.w 20(%a6),%d1
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
.L3301:
	cmp.w 20(%a0),%d1
	jeq .L3678
.L3302:
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3301
.L3295:
	move.w 16(%a6),%d3
	clr.l %d4
	move.w %d3,%d4
	move.l %d4,-1210(%a5)
	cmp.b #1,%d6
	jls .L3306
	cmp.b #3,%d6
	jeq .L3307
	cmp.b #4,%d6
	jeq .L3306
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
.L3308:
	cmp.l (%a0),%d2
	jeq .L3679
.L3311:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3308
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
	jeq .L3313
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
	jhi .L3680
.L3314:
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3320
	cmp.w #6,%d3
	jhi .L3320
	moveq #72,%d0
	cmp.w %a3,%d0
	jcs .L3320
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
	lea f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready7smaller,%a3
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
.L3321:
	lsl.w #3,%d3
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
.L3322:
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jeq .L3323
.L3681:
	move.l %a4,14676040
	move.l -1218(%a5),14676052
	move.w %a3,14676056
	moveq #1,%d5
	moveq #3,%d3
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jne .L3681
.L3323:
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
	jcs .L3324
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
.L3312:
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3320
.L3659:
	tst.b %d3
	jeq .L3207
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3209:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3402
	and.l #255,%d0
	add.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3209
.L3684:
	tst.l %a1
	jeq .L3206
	subq.l #1,%a1
	cmp.l -1222(%a5),%a1
	jls .L3206
	move.l %a1,-1222(%a5)
	jra .L3206
.L3677:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3293:
	cmp.w (%a0),%d0
	jle .L3294
	cmp.w 4(%a0),%d1
	jge .L3294
	cmp.w 2(%a0),%d2
	jle .L3294
	cmp.w 6(%a0),%d3
	jlt .L3641
.L3294:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3293
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jhi .L3682
.L3298:
	tst.l %d2
	jne .L3300
.L3641:
	move.b 24(%a6),%d6
	jra .L3295
.L3678:
	move.w 22(%a6),%d2
	cmp.w 22(%a0),%d2
	jne .L3302
	move.l 8(%a0),%d3
	cmp.l 8(%a6),%d3
	jne .L3302
	move.l 12(%a0),%d4
	cmp.l 12(%a6),%d4
	sne %d2
	neg.b %d2
	tst.b %d2
	jne .L3302
	move.w 16(%a6),%d5
	cmp.w 16(%a0),%d5
	jne .L3302
	move.w 18(%a6),%d2
	cmp.w 18(%a0),%d2
	jne .L3302
	move.b 24(%a0),%d2
	cmp.b #1,%d2
	jls .L3683
	cmp.b #1,%d6
	jls .L3302
	cmp.b %d2,%d6
	jne .L3302
	cmp.b #4,%d6
	jeq .L3304
.L3305:
	move.b 32(%a0),%d4
	cmp.b 32(%a6),%d4
	jne .L3302
	move.w 26(%a6),%d5
	cmp.w 26(%a0),%d5
	jne .L3302
	move.w 28(%a6),%d2
	cmp.w 28(%a0),%d2
	jne .L3302
	move.w 30(%a6),%d3
	cmp.w 30(%a0),%d3
	jne .L3302
	move.w (%a6),%d4
	cmp.w (%a0),%d4
	jne .L3302
	move.w 2(%a6),%d5
	cmp.w 2(%a0),%d5
	jne .L3302
	move.w 4(%a6),%d2
	cmp.w 4(%a0),%d2
	jne .L3302
	move.w 6(%a6),%d3
	cmp.w 6(%a0),%d3
	jeq .L3299
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3301
	jra .L3295
.L3679:
	cmp.b 38(%a0),%d1
	jne .L3311
	cmp.w 32(%a0),%d5
	jne .L3311
	cmp.w 34(%a0),%d6
	jne .L3311
	move.w 36(%a0),%d3
	cmp.w %a1,%d3
	jne .L3311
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3320
.L3402:
	move.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3209
	jra .L3684
.L3658:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d1
	jra .L3203
.L3674:
	tst.b %d4
	jeq .L3207
	move.l %a0,%d7
	add.l %d0,%d7
	sub.l %a1,%a1
.L3162:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3394
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3162
.L3694:
	tst.l %a1
	jeq .L3159
	subq.l #1,%a1
	cmp.l -1226(%a5),%a1
	jls .L3159
	move.l %a1,-1226(%a5)
	tst.b %d2
	jeq .L3685
.L3165:
	tst.b -1186(%a5)
	jne .L3686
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
	jle .L3687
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
.L3178:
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
	jcs .L3688
	move.l %d2,%d3
	lsl.l #4,%d3
	move.l %d3,%a1
	add.l %d2,%a1
	move.l %a1,%d3
	add.l %d3,%d3
	move.l %d3,%a1
	add.l -1162(%a5),%a1
	cmp.l -1206(%a5),%d2
	jne .L3689
.L3185:
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jeq .L3399
.L3695:
	cmp.b 339(%a3),%d3
	jeq .L3400
	moveq #1,%d6
	cmp.l -1210(%a5),%d6
	jcs .L3194
	move.w #339,%a0
	sub.l -1210(%a5),%a0
	moveq #1,%d7
	sub.l -1210(%a5),%d7
	move.l %d7,-1210(%a5)
.L3193:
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
	jeq .L3198
	move.w %a2,%d2
	lsl.w #4,%d2
	cmp.w -1158(%a5),%d2
	jle .L3198
	tst.w %d4
	jle .L3690
	move.l -1210(%a5),%a3
	move.b g_anon_e88ab6c1fa23489cbf3181033bf07f90_16(%a3),25(%a1)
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
.L3696:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3143
	jra .L3691
.L3672:
	move.l -1222(%a5),%a1
	add.l %d1,%a1
	move.l -1222(%a5),%a0
	clr.l %d0
.L3150:
	cmp.b #12,(%a0)
	jeq .L3392
.L3692:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3149
	cmp.b #12,(%a0)
	jne .L3692
.L3392:
	move.l %d0,%d1
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3693
.L3393:
	move.l -1222(%a5),%a0
	clr.l -1226(%a5)
	clr.l %d0
	clr.l %d5
	move.l %a0,%d6
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3151
.L3394:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3162
	jra .L3694
.L3673:
	sub.l %a1,%d5
	move.l %d6,%a0
	add.l %a1,%d6
	clr.b %d2
	jra .L3151
.L3689:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d3
	add.w #15,%d3
	asr.w #4,%d3
	add.w %a2,%d3
	move.l -1146(%a5),%a0
.L3190:
	cmp.w (%a0),%d3
	jle .L3191
	cmp.w 4(%a0),%d6
	jge .L3191
	move.w %d4,%d7
	add.w %d5,%d7
	cmp.w 2(%a0),%d7
	jle .L3191
	cmp.w 6(%a0),%d4
	jge .L3191
	move.w 22(%a0),%d4
	sub.w %d5,%d4
.L3191:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3190
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jne .L3695
.L3399:
	move.w #338,%a0
	clr.l -1210(%a5)
	jra .L3193
.L3690:
	moveq #1,%d4
	move.l -1210(%a5),%a3
	move.b g_anon_e88ab6c1fa23489cbf3181033bf07f90_16(%a3),25(%a1)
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
	jra .L3696
.L3404:
	moveq #11,%d2
	jra .L3215
.L3401:
	move.l -1210(%a5),%a0
	clr.l -1222(%a5)
	clr.l %d0
	clr.l %d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d1
	jra .L3203
.L3668:
	tst.b 38(%a0)
	jne .L3328
	cmp.w #16,32(%a0)
	jne .L3328
	cmp.w 34(%a0),%d1
	jne .L3328
	cmp.w 36(%a0),%d3
	jne .L3328
	move.l 12(%a0),%d4
	move.l 20(%a0),%d3
	move.l 24(%a0),-1166(%a5)
	move.l 28(%a0),%a3
	move.l -1166(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1194(%a5)
.L3329:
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
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip,%a4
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
	jra .L3320
.L3687:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jge .L3176
	move.w -1178(%a5),%d0
.L3176:
	cmp.w %a0,%d0
	jle .L3177
	move.w %a0,%d0
.L3177:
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
	jra .L3178
.L3307:
	move.l -1222(%a5),%a3
	move.l 246(%a3),%a1
	move.l %a1,%d0
	add.l #1280,%d0
.L3309:
	cmp.l #g_anon_470e4c1d6f97e8bb193c1dd5005c508c_9,(%a1)
	jeq .L3697
.L3326:
	lea (40,%a1),%a1
	cmp.l %d0,%a1
	jne .L3309
	pea 20.w
	move.l -1138(%a5),-(%sp)
	lea (-1050,%a5),%a0
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1049(%a5)
	jeq .L3320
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
	jcs .L3324
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l 246(%a3),%a1
	add.l %d0,%a1
	move.l #g_anon_470e4c1d6f97e8bb193c1dd5005c508c_9,(%a1)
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
.L3327:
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3320
.L3697:
	tst.b 38(%a1)
	jne .L3326
	cmp.w #16,32(%a1)
	jne .L3326
	cmp.w 34(%a1),%d3
	jne .L3326
	tst.w 36(%a1)
	jne .L3326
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3320
.L3686:
	move.l -1230(%a5),%a2
	move.b 2(%a2),%d2
	move.l -1218(%a5),%a0
	addq.l #6,%a0
	clr.l %d0
	move.l -1122(%a5),%a1
.L3169:
	cmp.b 12(%a0),%d2
	jeq .L3698
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3169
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
	jle .L3631
.L3701:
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
.L3181:
	move.l (%a0),%a2
	tst.l %a2
	jeq .L3398
	moveq #5,%d7
	cmp.l 4(%a0),%d7
	jcc .L3175
	clr.w %d1
	move.b 5(%a2),%d1
.L3187:
	addq.l #1,%d3
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3188
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3188
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3199
	moveq #8,%d2
.L3200:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d4
	jge .L3188
	move.w %d4,%d2
	add.w %d5,%d2
	cmp.w %d7,%d2
	jle .L3188
	move.w %a4,%d4
	add.w %d7,%d4
.L3188:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d3
	jne .L3181
	move.l -1118(%a5),%d1
	jra .L3178
.L3398:
	moveq #50,%d1
	jra .L3187
.L3199:
	cmp.w #16,%d2
	jls .L3200
	moveq #16,%d2
	jra .L3200
.L3414:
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jeq .L3320
	jra .L3669
.L3400:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1210(%a5)
	jra .L3193
.L3410:
	clr.l %d4
	clr.l %d0
	jra .L3261
.L3419:
	clr.l -1230(%a5)
	move.w #56,-1222(%a5)
	clr.w %d6
	jra .L3363
.L3418:
	clr.b -1226(%a5)
	jra .L3362
.L3676:
	move.l -1202(%a5),%a2
	move.l 1360(%a2),-1210(%a5)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	tst.l -1210(%a5)
	jeq .L3268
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
.L3269:
	move.l -1206(%a5),%a0
	move.l 4088(%a0),%d2
	cmp.l %a3,%d2
	jls .L3272
	move.l %a2,-(%sp)
	move.l -1122(%a5),-(%sp)
	jsr f__RNvXsj_NtCsjlB20s98qPL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jeq .L3273
.L3281:
	lea (34,%a2),%a2
	addq.l #1,%a3
	moveq #34,%d6
	add.l %d6,-1122(%a5)
	cmp.l -1198(%a5),%a2
	jne .L3269
	move.l -1142(%a5),%d7
	move.l -1138(%a5),%a4
	jra .L3268
.L3313:
	move.l -1210(%a5),%d6
	add.l %d6,%d6
	move.l -1198(%a5),%d5
	muls.l %d6,%d5
	move.l %d5,%a3
	move.l -1170(%a5),-1182(%a5)
	move.l -1182(%a5),%d0
	or.l %d2,%d0
	cmp.l #2097151,%d0
	jhi .L3319
	move.b -1187(%a5),%d0
	and.b #1,%d0
	jne .L3319
	move.l %d5,-(%sp)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3320
	move.l -1054(%a5),-1218(%a5)
	lsl.w #3,%d3
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jra .L3322
.L3408:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3699
.L3698:
	lsl.l #4,%d0
	lea -726(%a5,%d0.l),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L3700
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3175
	clr.w %d3
	move.b 5(%a0),%d3
.L3171:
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
	jhi .L3182
.L3722:
	moveq #8,%d0
.L3183:
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3723:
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
	jgt .L3701
.L3631:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jlt .L3702
	cmp.w %a0,%d0
	jgt .L3703
.L3180:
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
.L3715:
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
	jra .L3181
.L3330:
	move.l -1210(%a5),%d3
	add.l %d2,%d3
	clr.l %d0
.L3332:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3704
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3332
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
.L3336:
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
.L3341:
	move.l %d4,%a0
	clr.l %d0
.L3342:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3705
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3342
.L3642:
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
	jra .L3331
.L3680:
	moveq #2,%d4
	move.l %d4,-1194(%a5)
	jra .L3314
.L3656:
	and.l #255,%d0
	move.l %d0,%a2
	moveq #9,%d1
	cmp.l %a6,%d1
	jcc .L3076
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a6,%d0
	jhi .L3121
	moveq #1,%d6
	move.l %d5,%a1
	move.l -1202(%a5),%a3
	move.l %a0,-1218(%a5)
	move.l %a4,-1222(%a5)
.L3119:
	move.l %a6,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3121
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3122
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
.L3122:
	cmp.l %a2,%d6
	jeq .L3706
.L3120:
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
	jls .L3119
.L3121:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3272:
	tst.l %d2
	jeq .L3275
.L3273:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	move.l -1206(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.w 20(%a2),%d0
	move.l -1118(%a5),%a0
.L3276:
	cmp.w 20(%a0),%d0
	jeq .L3707
.L3277:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3276
.L3275:
	move.w (%a2),%a4
	move.w 2(%a2),%d7
	move.w 4(%a2),-1218(%a5)
	move.w 6(%a2),%d6
	move.w %a4,%d1
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3708
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3709
.L3285:
	asr.w #4,%d0
	cmp.w -1218(%a5),%d0
	jle .L3286
	move.w -1218(%a5),%d0
.L3286:
	move.w %d7,%a0
	tst.w %d7
	jlt .L3710
	move.w %d6,%a1
	cmp.w #179,%d6
	jgt .L3411
.L3712:
	move.w %d6,%d3
.L3288:
	cmp.w %d1,%d0
	jle .L3281
	move.w %a1,%d2
	cmp.w %a0,%d2
	jle .L3281
	tst.l -1182(%a5)
	jeq .L3266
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
.L3290:
	move.l %d4,%d3
	sub.l %d2,%d3
	cmp.l %d3,%d5
	jcc .L3291
	move.l %d5,%d3
.L3291:
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jcs .L3290
	move.l %a3,%a2
	move.l %a4,%a3
	move.w -1146(%a5),%a4
	move.w -1134(%a5),%d7
	move.w -1130(%a5),%d6
	move.l -1166(%a5),-1122(%a5)
	moveq #39,%d2
	cmp.l -1210(%a5),%d2
	jcs .L3281
	move.w -1208(%a5),%d4
	move.w %a4,-660(%a5,%d4.w*8)
	move.w %d7,-658(%a5,%d4.w*8)
	move.w -1218(%a5),-656(%a5,%d4.w*8)
	move.w %d6,-654(%a5,%d4.w*8)
	move.l -340(%a5),%d5
	addq.l #1,%d5
	move.l %d5,-1210(%a5)
	move.l %d5,-340(%a5)
	jra .L3281
.L3707:
	move.w 22(%a2),%d1
	cmp.w 22(%a0),%d1
	jne .L3277
	move.l 8(%a0),%d2
	cmp.l 8(%a2),%d2
	jne .L3277
	move.l 12(%a0),%d3
	cmp.l 12(%a2),%d3
	sne %d1
	neg.b %d1
	tst.b %d1
	jne .L3277
	move.w 16(%a2),%d4
	cmp.w 16(%a0),%d4
	jne .L3277
	move.w 18(%a2),%d5
	cmp.w 18(%a0),%d5
	jne .L3277
	move.b 24(%a0),%d2
	move.b 24(%a2),%d1
	cmp.b #1,%d2
	jls .L3711
	cmp.b #1,%d1
	jls .L3277
	cmp.b %d2,%d1
	jne .L3277
	cmp.b #4,%d2
	jeq .L3279
.L3280:
	move.b 32(%a0),%d7
	cmp.b 32(%a2),%d7
	jne .L3277
	move.w 26(%a2),%d1
	cmp.w 26(%a0),%d1
	jne .L3277
	move.w 28(%a2),%d2
	cmp.w 28(%a0),%d2
	jne .L3277
	move.w 30(%a2),%d3
	cmp.w 30(%a0),%d3
	jne .L3277
	move.w (%a2),%d4
	cmp.w (%a0),%d4
	jne .L3277
	move.w 2(%a2),%d5
	cmp.w 2(%a0),%d5
	jne .L3277
	move.w 4(%a2),%d6
	cmp.w 4(%a0),%d6
	jne .L3277
	move.w 6(%a2),%d7
	cmp.w 6(%a0),%d7
	jeq .L3281
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3276
	jra .L3275
.L3709:
	add.w #15,%d0
	jra .L3285
.L3710:
	sub.l %a0,%a0
	move.w %d6,%a1
	cmp.w #179,%d6
	jle .L3712
.L3411:
	move.w #180,%a1
	move.w %a1,%d3
	jra .L3288
.L3708:
	clr.w %d1
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3285
	jra .L3709
.L3670:
	clr.l %d0
	move.l -1230(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1222(%a5),%d1
	jra .L3366
.L3661:
	tst.b %d0
	jne .L3130
	clr.b -1186(%a5)
	jra .L3133
.L3669:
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
	jeq .L3415
	move.l %d2,-1182(%a5)
	move.l -1210(%a5),-1198(%a5)
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
.L3346:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3713
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3346
	move.l -1182(%a5),%a1
	move.b -1146(%a5),-1142(%a5)
	move.l -1198(%a5),%d0
.L3345:
	moveq #1,%d1
	cmp.l -1218(%a5),%d1
	jcc .L3154
	move.l %d7,-1098(%a5)
	move.l %d2,-1094(%a5)
.L3350:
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
	jhi .L3155
	move.l %a3,%a0
	sub.l -1234(%a5),%a0
	cmp.l %d7,%a0
	jcs .L3158
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %a0,%d1
	jhi .L3158
	tst.l %d0
	jne .L3348
.L3357:
	tst.b -1142(%a5)
	jne .L3349
	move.l -1074(%a5),%d2
	add.l %d2,-1150(%a5)
	move.l -1198(%a5),%d0
	jeq .L3714
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
	jra .L3346
.L3703:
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
	jra .L3715
.L3702:
	move.w -1178(%a5),%d0
	cmp.w %a0,%d0
	jle .L3180
	jra .L3703
.L3348:
	move.l -1234(%a5),%a3
	add.l -1170(%a5),%a3
	move.l %a3,-1234(%a5)
	tst.b %d4
	jeq .L3207
	move.l %a1,%a3
	move.l %a1,%d5
	add.l %d0,%d5
	move.l %a1,%a0
	sub.l %a1,%a1
.L3353:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3417
	and.l #255,%d0
	move.l -1234(%a5),%a4
	add.l %d0,%a4
.L3352:
	clr.l %d0
	move.b (%a4),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d5,%a0
	jne .L3353
	move.l -1134(%a5),%d0
	addq.l #1,%d0
	tst.l %a1
	jne .L3354
	move.w #1,%a1
.L3354:
	sub.l %a1,%d0
	lsr.l #1,%d0
	move.l %d0,%a4
	move.l -1134(%a5),%d2
	move.l %d7,-1242(%a5)
.L3355:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3356
.L3717:
	clr.l %d1
	move.b %d0,%d1
	move.l -1234(%a5),%a0
	clr.l %d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d2,%a0
	jhi .L3357
	tst.b %d0
	jne .L3716
.L3359:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jeq .L3357
.L3648:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcs .L3717
.L3356:
	move.l -1234(%a5),%a1
	clr.l %d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d2,%d0
	jhi .L3357
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L3648
	jra .L3357
.L3349:
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1130(%a5),%d3
	add.l -1122(%a5),%d3
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	clr.w 14676068
	clr.w 14676066
	clr.w 14676064
	clr.w 14676070
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	move.l -1222(%a5),%a3
	move.l 262(%a3),%d1
	moveq #31,%d0
	cmp.l %d1,%d0
	jcs .L3324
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
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit5strip,%a4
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
	jra .L3320
.L3716:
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
	jne .L3648
	jra .L3357
.L3660:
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
	jhi .L3072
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
.L3077:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
.L3078:
.L3553:
	tst.l %a2
	jeq .L3388
	cmp.b -1226(%a5),%d6
	jcc .L3388
	clr.l %d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3718
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3083:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3719
	cmp.b #-1,(%a0)
	jne .L3085
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3083
	move.b -1226(%a5),%d6
.L3079:
.L3388:
	move.l %a6,%a2
.L3089:
	cmp.l -1166(%a5),%a6
	jeq .L3720
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3388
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
	jeq .L3388
	tst.b %d3
	jeq .L3388
	move.w -944(%a5),%d1
	clr.l %d0
	move.b -1202(%a5),%d0
	mulu.w -1218(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1202(%a5)
.L3088:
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
	jlt .L3092
	move.w -1178(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3093
	move.w %d3,%d1
.L3093:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3092
	move.w %d4,%d3
.L3092:
	cmp.w #171,%d2
	jgt .L3389
	cmp.w #8,%d2
	jge .L3096
	moveq #8,%d2
.L3096:
	tst.l -1170(%a5)
	jne .L3721
.L3095:
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
.L3727:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
	jra .L3553
.L3700:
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
	jls .L3722
.L3182:
	cmp.w #16,%d0
	jls .L3183
	moveq #16,%d0
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3723
.L3253:
	moveq #2,%d6
	cmp.l %a1,%d6
	jcc .L3257
	clr.l %d6
	move.b 2(%a0),%d6
	moveq #10,%d0
	lsl.l %d0,%d6
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	cmp.l %d6,%d1
	jcs .L3258
	sub.l %d6,%d1
	jra .L3260
.L3417:
	move.l -1234(%a5),%a4
	jra .L3352
.L3713:
	sub.l %d1,-1198(%a5)
	move.l -1182(%a5),%a1
	add.l %d1,-1182(%a5)
	clr.b -1142(%a5)
	jra .L3345
.L3714:
	move.b -1146(%a5),-1142(%a5)
	move.l -1182(%a5),%a1
	jra .L3350
.L3705:
	move.l %d5,%a1
	sub.l %d0,%a1
	move.l %d4,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d4,%d3
	add.l %d5,%d3
	cmp.l %d5,%d0
	jeq .L3642
	move.l %a0,%d4
	move.l %a1,%d5
	move.l %d4,%a0
	clr.l %d0
	jra .L3342
.L3706:
	move.l %a1,%d5
	move.l -1222(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3111
	move.l -1202(%a5),%a3
	lea (4092,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-980,%d3
.L3114:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3115:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3117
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
	jne .L3115
.L3117:
	lea (16,%a3),%a3
	cmp.l %d5,%d4
	jeq .L3111
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3115
.L3704:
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
	jne .L3724
.L3334:
	move.l -1198(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %a4,-1134(%a5)
	cmp.l %a4,%d0
	jls .L3336
	move.l %d0,-1134(%a5)
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
	jra .L3341
.L3407:
	move.l %a0,%a6
	jra .L3217
.L3720:
	cmp.w #2,222(%a4)
	jne .L3073
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3724:
	move.l %d3,%d1
	move.l -1198(%a5),-1194(%a5)
.L3335:
	move.l %d5,%a0
	clr.l %d0
.L3337:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3725
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3337
	move.l -1194(%a5),-1198(%a5)
	jra .L3334
.L3718:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3083
.L3085:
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
	jle .L3086
	move.w %d0,%d1
.L3086:
	add.w -846(%a5),%d0
	cmp.w -1222(%a5),%d0
	jle .L3087
	move.w -1222(%a5),%d0
.L3087:
	cmp.w %d1,%d0
	jle .L3553
	tst.b %d3
	jeq .L3553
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
	jra .L3088
.L3415:
	move.l %d2,%a1
	move.b -1146(%a5),-1142(%a5)
	clr.l %d0
	move.l %d2,-1182(%a5)
	clr.l -1198(%a5)
	jra .L3345
.L3725:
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
	jls .L3339
	move.l %d0,%a4
.L3339:
	move.l -1194(%a5),%d1
	add.l %d5,%d1
	tst.l -1198(%a5)
	jeq .L3412
	move.l -1198(%a5),-1194(%a5)
	move.l -1182(%a5),%d5
	move.l %d5,%a0
	clr.l %d0
	jra .L3337
.L3683:
	cmp.b #1,%d6
	jhi .L3302
.L3304:
	move.b 25(%a0),%d3
	cmp.b 25(%a6),%d3
	jne .L3302
	cmp.b %d2,%d6
	jeq .L3305
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3301
	jra .L3295
.L3412:
	move.l -1182(%a5),%d5
	clr.l -1198(%a5)
	jra .L3334
.L3319:
	move.l %a3,%d5
	lsl.l #3,%d5
	pea (%a3,%d5.l)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3320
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
	jne .L3726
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jra .L3322
.L3726:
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
	jsr f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait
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
	jra .L3322
.L3711:
	cmp.b #1,%d1
	jhi .L3277
.L3279:
	move.b 25(%a0),%d6
	cmp.b 25(%a2),%d6
	jne .L3277
	cmp.b %d2,%d1
	jeq .L3280
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3276
	jra .L3275
.L3389:
	move.w #172,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3727
.L3721:
	addq.w #4,%d0
	move.w %d0,-1194(%a5)
.L3097:
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
.L3098:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3728
.L3099:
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
	jge .L3100
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3729
.L3101:
	cmp.w #9,%d0
	jgt .L3100
	move.l -1162(%a5),%d5
	cmp.w #168,%d2
	jhi .L3730
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
	jra .L3098
.L3100:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3095
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3099
.L3728:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3099
.L3729:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3101
.L3730:
	addq.w #3,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3727
.L3719:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3257:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3154:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3155:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3076:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3072:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3655:
	pea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3112:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3296:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3364:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3266:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3126:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3688:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3194:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3258:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3263:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3324:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3175:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3368:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3241:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3665:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3666:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3667:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3236:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3232:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3220:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3254:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3158:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3207:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3247:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3675:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d3
.L3732:
	tst.l 68(%sp)
	jeq .L3731
	move.l 2240(%a1),%d2
	move.l 68(%sp),%d4
	add.l %a0,%d4
	move.l %d2,%d0
.L3740:
	addq.l #1,%a0
	cmp.l #1999,%d0
	jhi .L3741
	move.b -1(%a0),%d1
	cmp.b #32,%d1
	jcc .L3742
	moveq #32,%d1
.L3742:
	move.b %d1,(%a1,%d0.l)
	move.l 2240(%a1),%d0
	addq.l #1,%d0
	move.l %d0,2240(%a1)
.L3741:
	cmp.l %d4,%a0
	jne .L3740
	cmp.l %d0,%d2
	jcc .L3731
	move.l 2244(%a1),%a0
	moveq #39,%d1
	cmp.l %a0,%d1
	jcs .L3731
	move.l 60(%sp),%d4
	subq.l #4,%d4
	cmp.l #2000,%d0
	jhi .L3744
	move.l %d0,%d6
	sub.l %d2,%d6
	lea (%a1,%d2.l),%a3
	moveq #1,%d1
	cmp.l 60(%sp),%d1
	jcc .L3736
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d1
	cmp.l 60(%sp),%d1
	jcc .L3737
	cmp.l %d4,%d7
	jhi .L3745
.L3739:
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %d4,%d1
	jhi .L3745
	tst.b %d5
	jne .L3746
	tst.l %d6
	jne .L3770
.L3759:
	moveq #1,%d6
.L3747:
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
	jls .L3731
	moveq #39,%d2
	cmp.l %a0,%d2
	jcs .L3731
.L3743:
	cmp.l #2000,%d0
	jhi .L3744
	move.l %d0,%d6
	sub.l %d1,%d6
	lea (%a1,%d1.l),%a3
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	cmp.l %d4,%d7
	jhi .L3745
	move.l %d1,%d2
	jra .L3739
.L3731:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3746:
	tst.l %d6
	jeq .L3759
	add.l %a1,%d0
	move.l %d0,40(%sp)
	clr.l %d1
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3750:
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jhi .L3751
.L3772:
	lea (4,%a2),%a5
.L3752:
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jhi .L3771
.L3753:
	addq.l #1,%a3
	addq.l #1,%a4
	cmp.l 40(%sp),%a3
	jeq .L3747
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jls .L3772
.L3751:
	and.l #255,%d0
	lea 4(%a2,%d0.l),%a5
	cmp.b #32,%d7
	jne .L3752
	move.l %a4,44(%sp)
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jls .L3753
.L3771:
	tst.l 44(%sp)
	jne .L3754
	move.l %a4,44(%sp)
.L3754:
	move.l 44(%sp),%d6
	jne .L3747
	moveq #1,%d6
	jra .L3747
.L3744:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_39_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3770:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3745:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3737:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3736:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 35(%sp),19(%sp)
.L3774:
	clr.l %d0
	move.b 27(%sp),%d0
	move.w .L3777(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3777:
	.word .L3773-.L3777
	.word .L3783-.L3777
	.word .L3782-.L3777
	.word .L3781-.L3777
	.word .L3780-.L3777
	.word .L3779-.L3777
	.word .L3773-.L3777
	.word .L3778-.L3777
	.word .L3773-.L3777
.L3776:
.L3773:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3779:
	pea 201.w
	pea 45.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_31_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_32_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_33_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_34_llvm_11170963209481967747,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
.L3778:
	pea 200.w
	pea 11.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_35_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_16_llvm_11170963209481967747,36(%sp)
.L3795:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
.L3783:
	tst.b 31(%sp)
	jeq .L3794
	pea 203.w
	pea 20.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_13_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_14_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3787:
	pea 206.w
	pea 11.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3796:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_16_llvm_11170963209481967747,36(%sp)
	jra .L3795
.L3782:
	pea 201.w
	pea 16.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_17_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_18_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_19_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3788
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_21_llvm_11170963209481967747,%d0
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
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_14_llvm_11170963209481967747,36(%sp)
.L3797:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
.L3781:
	pea 255.w
	pea 39.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_22_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_23_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_24_llvm_11170963209481967747,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
.L3780:
	pea 201.w
	pea 43.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_25_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_26_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_27_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_28_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_29_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_30_llvm_11170963209481967747,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add
.L3794:
	pea 200.w
	pea 5.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_12_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3796
.L3788:
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_20_llvm_11170963209481967747,%d0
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
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_14_llvm_11170963209481967747,36(%sp)
	jra .L3797
	.size	f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-524
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3799:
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
	jne .L3912
.L3801:
	movem.l -564(%a5),#23804
	unlk %a5
	rts
.L3912:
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
	jsr f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3802
	cmp.b #8,%d2
	jne .L3801
	pea 255.w
	pea 18.w
	pea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_21
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	lea (24,%sp),%sp
	moveq #2,%d0
	move.l -504(%a5),%a0
	cmp.l 40(%a0),%d0
	jcc .L3803
	move.l 36(%a0),%a0
	move.b 2(%a0),%d5
	jeq .L3801
	and.l #255,%d5
	clr.l %d3
	lea f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,%a3
	move.l -504(%a5),%a4
.L3806:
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
	jeq .L3801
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
	jne .L3806
	jra .L3801
.L3802:
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game5check5RIGHT,%a4
	sub.l %a3,%a3
	clr.l -496(%a5)
.L3807:
	move.l %a3,%d1
	lsr.l #1,%d1
	mulu.l #2454267027,%d0:%d1
	bfexts %d0{#14:#16},%d0
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game5check5ASKED(%d0.l*4),%a0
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
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game5check5ASKED(%d0.l*4),%a0
	move.l (%a0),%d3
	tst.l %d3
	jeq .L3875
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
	jne .L3809
	moveq #-1,%d4
	cmp.l %d3,%d4
	jne .L3809
	move.l %d0,%d1
	add.l %d2,%d1
	lsl.l #5,%d0
	move.l %d0,%d5
	sub.l %d1,%d5
	moveq #1,%d7
	move.l %d7,-524(%a5)
	clr.l -520(%a5)
.L3810:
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
	jmi .L3815
.L3921:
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
	jmi .L3817
.L3922:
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
	jne .L3807
.L3923:
	clr.l %d3
	clr.l %d5
	lea (-160,%a5),%a3
	lea memset,%a6
	lea (-160,%a5),%a0
	move.l %a0,-520(%a5)
.L3819:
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
.L3820:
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
.L3821:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3821
	move.l %d3,%d0
	add.l %d4,%d0
	cmp.l #160,%d0
	jhi .L3823
	cmp.l %d4,%d0
	jcs .L3823
	cmp.l -516(%a5),%d2
	jhi .L3913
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
.L3826:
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
	jne .L3827
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3826
.L3828:
	cmp.w #160,%a1
	jhi .L3914
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3915
.L3830:
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3820
.L3925:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3819
	move.l -496(%a5),%d0
	add.l %d5,%d0
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+220
	lea stack,%a0
	clr.l %d0
.L3822:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3916
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3822
	move.w #10240,%d0
.L3835:
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 4(%a4),%d0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25,%a0
	clr.l %d1
	lea (f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
.L3836:
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3837
.L3842:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3917
.L3838:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3851
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	move.l 16(%a4),%d0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 20(%a4),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_27,%a0
	clr.l %d1
.L3844:
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3845
.L3850:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3918
.L3846:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3851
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
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618(%d0.l*2),%a4
	move.w 168(%a4),%d3
	move.w 152(%a4),%d1
	clr.l -260(%a5)
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_28,%a0
	lea (24,%sp),%sp
	clr.l %d0
.L3852:
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3853
	move.b (%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3853:
	addq.l #1,%a0
	cmp.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_28+38,%a0
	jne .L3852
	and.l #65535,%d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	tst.w %d1
	jne .L3854
	moveq #1,%d1
.L3854:
	and.l #65535,%d1
	divu.l %d1,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3851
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
	move.w g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+226,%d0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_29,%a0
	clr.l %d1
.L3855:
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3856
.L3861:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3919
.L3857:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3851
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
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+222,%a0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_33,-352(%a5)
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
.L3862:
	move.l 4(%a4),%d0
	jne .L3863
.L3867:
	move.l 8(%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	lea (12,%a4),%a4
	addq.l #8,%sp
	cmp.l -520(%a5),%a4
	jne .L3862
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3851
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.w g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+220,%d1
	move.w g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+224,%d0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_34,%a0
	clr.l %d1
.L3868:
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3869
.L3874:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3920
.L3870:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3851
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
.L3875:
	clr.l -524(%a5)
	clr.l %d5
	moveq #32,%d6
	move.l %d6,-520(%a5)
.L3808:
	tst.l %d2
	jne .L3810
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
	jpl .L3921
.L3815:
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
	jpl .L3922
.L3817:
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
	jne .L3807
	jra .L3923
.L3809:
	move.l %d2,%d1
	divs.l %d3,%d1
	add.l %d1,%d0
	move.l %d0,%d5
	lsl.l #5,%d5
	sub.l %d0,%d5
	move.w %d2,%d0
	moveq #-1,%d4
	cmp.l %d3,%d4
	jeq .L3811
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
	jeq .L3812
	move.w %d2,%a0
	ext.l %d1
	move.l %a0,%d4
	divsl.l %d1,%d1:%d4
	add.l %d1,%d0
.L3812:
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
	jra .L3808
.L3811:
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
	jra .L3808
.L3915:
	move.l %a4,%d1
	add.l %d3,%d1
.L3831:
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jne .L3924
.L3832:
	addq.l #1,%a4
	cmp.l %d1,%a4
	jeq .L3830
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jeq .L3832
.L3924:
	addq.l #1,%d5
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3820
	jra .L3925
.L3827:
	addq.l #1,%d5
	jra .L3828
.L3916:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 4(%a4),%d0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25,%a0
	clr.l %d1
	lea (f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
	jra .L3836
.L3837:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3840:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3841
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3841:
	cmp.l %d1,%a0
	jne .L3840
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3838
.L3917:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3842
	jra .L3837
.L3845:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3848:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3849
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3849:
	cmp.l %d1,%a0
	jne .L3848
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3846
.L3918:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3850
	jra .L3845
.L3856:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3859:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3860
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3860:
	cmp.l %d1,%a0
	jne .L3859
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3857
.L3919:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3861
	jra .L3856
.L3863:
	move.l (%a4),%a0
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3865:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3866
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3866:
	cmp.l %d1,%a0
	jne .L3865
	jra .L3867
.L3869:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3872:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3873
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3873:
	cmp.l %d1,%a0
	jne .L3872
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3870
.L3920:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3874
	jra .L3869
.L3914:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3913:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3823:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3803:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3851:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L3927:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L3928
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L3928
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L3933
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
.L3928:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3933:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game:
	link.w %a5,#-48
	movem.l #15394,-(%sp)
	move.l 8(%a5),%a2
	move.b 19(%a5),%d4
.L3935:
	move.l 12(%a5),-48(%a5)
	move.w g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+16
	clr.w %d3
	move.b %d4,%d3
	move.w %d3,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN
	move.l -48(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes
	move.l %d0,%d2
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+2
	move.b 72(%a2),%d1
	addq.l #4,%sp
	cmp.b #2,%d1
	jeq .L3954
	move.l 74(%a2),%d0
	move.w #2,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
	cmp.l %d2,%d0
	jne .L3937
	move.b 73(%a2),%d0
.L3938:
	cmp.b #1,%d1
	jne .L3946
.L3956:
	cmp.b %d0,%d4
	jeq .L3955
.L3946:
	clr.w %d3
	move.b 94(%a2),%d3
	clr.b %d0
.L3941:
	move.w %d3,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+14
	movem.l -72(%a5),#17468
	unlk %a5
	rts
.L3954:
	move.w #2,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
.L3937:
	tst.l -48(%a5)
	jeq .L3939
	move.l -48(%a5),%a0
	move.w #14,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-12(%a5)
	lea (-12,%a5),%a0
	move.l -48(%a5),%a1
	move.l -12(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-16(%a5)
	lea (-16,%a5),%a0
	move.l -48(%a5),%a1
	move.l -16(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3939
	move.l -48(%a5),%a0
	move.l 32(%a0),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jne .L3943
	move.l -48(%a5),%a0
	move.w #5,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d5
	move.l %d5,-20(%a5)
	lea (-20,%a5),%a0
	move.l -48(%a5),%a1
	move.l -20(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-24(%a5)
	lea (-24,%a5),%a0
	move.l -48(%a5),%a1
	move.l -24(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+18
	move.l 86(%a2),-36(%a5)
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #5632,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d1
	move.l %d1,-28(%a5)
	lea (-28,%a5),%a0
	move.l %a0,-44(%a5)
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d5
	move.l %d5,-32(%a5)
	lea (-32,%a5),%a0
	move.l %a0,-40(%a5)
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #11264,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -44(%a5),%a0
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -40(%a5),%a0
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #16896,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d1
	move.l %d1,-28(%a5)
	move.l -44(%a5),%a0
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d5
	move.l %d5,-32(%a5)
	move.l -40(%a5),%a0
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #22528,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d5
	move.l %d5,-28(%a5)
	move.l -44(%a5),%a0
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-32(%a5)
	move.l -40(%a5),%a0
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #28160,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -44(%a5),%a0
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -40(%a5),%a0
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #33792,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d1
	move.l %d1,-28(%a5)
	move.l -44(%a5),%a0
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d5
	move.l %d5,-32(%a5)
	move.l -40(%a5),%a0
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #39424,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d5
	move.l %d5,-28(%a5)
	move.l -44(%a5),%a0
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-32(%a5)
	move.l -40(%a5),%a0
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #45056,44(%a0)
	move.l -36(%a5),40(%a0)
	move.l #512,36(%a0)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -44(%a5),%a0
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -40(%a5),%a0
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3946
	move.l 82(%a2),-(%sp)
	move.l 78(%a2),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	pea 512.w
	move.l -36(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	jsr f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game
	lea (28,%sp),%sp
	cmp.l #65535,%d0
	jhi .L3946
	bfextu %d0{#16:#8},%d1
	move.w %d0,72(%a2)
	move.l %d2,74(%a2)
	cmp.b #1,%d1
	jne .L3946
	jra .L3956
.L3939:
	clr.w g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
.L3943:
	move.l -48(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	clr.w %d3
	move.b 94(%a2),%d3
	clr.b %d0
	jra .L3941
.L3955:
	move.b %d0,94(%a2)
	moveq #1,%d0
	move.w %d3,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+14
	movem.l -72(%a5),#17468
	unlk %a5
	rts
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game:
	lea (-24,%sp),%sp
	movem.l #15926,-(%sp)
	move.l %a0,%a2
	move.l 64(%sp),%a5
	move.l 68(%sp),%a6
	move.b 83(%sp),%d2
.L3958:
	move.l 72(%sp),-(%sp)
	move.l 82(%a5),-(%sp)
	move.l 78(%a5),-(%sp)
	lea (56,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b 73(%sp),%d3
	clr.l %d0
	move.b %d3,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game
	lea (28,%sp),%sp
	tst.b %d0
	jeq .L3964
	move.l 44(%sp),%d5
	tst.b %d2
	jne .L3965
	move.l 48(%sp),36(%sp)
	btst #0,58(%sp)
	jeq .L3965
.L3960:
	clr.l %d4
	move.w 52(%sp),%d4
	clr.w (%a5)
	clr.l 6(%a5)
	clr.b 10(%a5)
	pea 16.w
	move.l %a3,-(%sp)
	pea 12(%a5)
	jsr memcpy
	move.b #-2,28(%a5)
	move.l 88(%sp),30(%a5)
	move.l 48(%sp),34(%a5)
	clr.l 38(%a5)
	clr.b 58(%a5)
	clr.b 59(%a5)
	clr.b 60(%a5)
	clr.b 61(%a5)
	clr.b 62(%a5)
	clr.b 63(%a5)
	clr.b 64(%a5)
	clr.b 65(%a5)
	clr.b 66(%a5)
	clr.b 67(%a5)
	clr.b 68(%a5)
	clr.b 69(%a5)
	move.b %d2,70(%a5)
	lea (12,%sp),%sp
	bftst %d5{#23:#9}
	sne %d0
	extb.l %d0
	move.l %d0,%a0
	move.l %d4,%d0
	mulu.l #3123612579,%d1:%d0
	lsr.l #3,%d1
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.l %d4,%d1
	sub.l %d0,%d1
	moveq #11,%d0
	sub.l %d1,%d0
	move.l %d5,%d2
	moveq #9,%d1
	lsr.l %d1,%d2
	sub.l %a0,%d2
	cmp.l %d2,%d0
	jcc .L3961
	move.l %d0,%d2
.L3961:
	move.l %d2,46(%a5)
	move.l %d2,%d0
	moveq #9,%d6
	lsl.l %d6,%d0
	move.l %d0,%d1
	cmp.l %d0,%d5
	jcc .L3962
	move.l %d5,%d1
.L3962:
	move.l %d1,54(%a5)
	sub.l %d1,%d5
	move.l %d5,50(%a5)
	tst.l %d2
	jeq .L3963
	move.l 90(%a5),%d1
	add.l #512,%d1
	move.w #2,28(%a6)
	clr.b 30(%a6)
	move.l %d4,%d5
	moveq #9,%d6
	lsl.l %d6,%d5
	move.l %d5,44(%a6)
	move.l %d1,40(%a6)
	move.l %d0,36(%a6)
	moveq #4,%d0
	move.l %d0,40(%sp)
	lea (40,%sp),%a0
	move.l %a6,%a1
	move.l 40(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
.L3963:
	add.l %d2,%d4
	move.l %d4,42(%a5)
	st %d0
.L3959:
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#27772
	lea (24,%sp),%sp
	rts
.L3964:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#27772
	lea (24,%sp),%sp
	rts
.L3965:
	move.l %d5,36(%sp)
	moveq #1,%d2
	jra .L3960
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5begin_llvm_4292212406285071618,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5begin_llvm_4292212406285071618, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5begin_llvm_4292212406285071618:
	link.w %a5,#-28
	movem.l #12336,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L3973:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a3
	move.l 88(%a3),-(%sp)
	move.l 84(%a3),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L3974
	cmp.b #10,%d0
	jeq .L3974
	sub.l %a1,%a1
.L3975:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L3976
	move.w %d2,%d3
	move.l 8(%a5),%a3
	lea 104(%a3,%d3.w*4),%a0
	tst.l (%a0)
	jeq .L4019
.L3978:
	move.l 8(%a5),%a3
	move.b #1,360(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a3
	move.l 24(%a3),-(%sp)
	move.l 8(%a5),%a3
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L3983
.L4020:
	move.b -17(%a5),-27(%a5)
.L3984:
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L3974:
	move.b -2(%a5),%d3
	and.b #1,%d3
	move.w %d3,%a1
	jeq .L3975
	move.l -16(%a5),%d1
	jra .L3975
.L4019:
	addq.l #7,%d1
	and.w #65528,%d1
	cmp.b #8,%d0
	jeq .L3980
	cmp.b #9,%d0
	jeq .L3980
	move.l 12(%a5),%a3
	move.l 20(%a3),-26(%a5)
	move.l 16(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L3981
	move.l 12(%a5),%a3
	move.l 12(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,20(%a3)
	tst.l %d0
	jeq .L3981
.L4016:
	add.l -26(%a5),%d0
.L3985:
	move.l %d0,(%a0)
.L4021:
	move.l 8(%a5),%a3
	move.b #1,360(%a3)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a0),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a3
	move.l 24(%a3),-(%sp)
	move.l 8(%a5),%a3
	pea 6(%a3)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4020
.L3983:
	move.l 8(%a5),%a3
	move.w #1,(%a3)
	move.l %d2,2(%a3)
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L3980:
	move.l 12(%a5),%a3
	move.l 8(%a3),-26(%a5)
	move.l 4(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L3986
	move.l 12(%a5),%a3
	move.l (%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,8(%a3)
	tst.l %d0
	jne .L4016
.L3986:
	move.l 12(%a5),%a3
	move.l 12(%a3),%d0
	cmp.l #2097151,%d0
	jhi .L3988
	move.l 20(%a3),-26(%a5)
	move.l 16(%a3),%d3
	sub.l -26(%a5),%d3
	cmp.l %d1,%d3
	jcs .L3988
	add.l -26(%a5),%d1
	move.l %d1,20(%a3)
	tst.l %d0
	jne .L4016
.L3988:
	move.l 8(%a5),%a3
	move.b #2,361(%a3,%d2.l)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L3981:
	move.l 12(%a5),%a3
	move.l 8(%a3),-26(%a5)
	move.l 4(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L3988
	move.l 12(%a5),%a3
	move.l (%a3),%d0
	add.l -26(%a5),%d1
	move.l %d1,8(%a3)
	tst.l %d0
	jeq .L3988
	add.l -26(%a5),%d0
	move.l %d0,(%a0)
	jra .L4021
.L3976:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5begin_llvm_4292212406285071618, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5begin_llvm_4292212406285071618
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-60(%a5)
.L4023:
	tst.w (%a2)
	jne .L4024
	move.l 84(%a2),-56(%a5)
	move.l 88(%a2),-52(%a5)
	moveq #9,%d0
	cmp.l -52(%a5),%d0
	jcc .L4025
	move.l -56(%a5),%a0
	move.b 9(%a0),%d0
	jne .L4072
.L4026:
	move.b 360(%a2),%d0
	and.b #1,%d0
	clr.b 360(%a2)
	tst.b %d0
	jne .L4073
.L4047:
.L4022:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4072:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	lea (424,%a2),%a0
	clr.l -64(%a5)
.L4028:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L4074
.L4030:
	cmp.l %d2,%d1
	jeq .L4026
.L4029:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L4028
.L4035:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_4_llvm_4292212406285071618
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4074:
	tst.b -64(%a0)
	jne .L4030
	move.l %d2,-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4048
	cmp.b #9,%d0
	jne .L4075
	btst #0,102(%a2)
	jeq .L4049
	move.b -5(%a5),%d0
	cmp.b 103(%a2),%d0
	jeq .L4050
.L4049:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L4031:
	move.l -64(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L4033
	move.b 102(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 103(%a2),-35(%a5)
	lea 424(%a2,%a0.l),%a0
	move.l %a0,-48(%a5)
.L4034:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L4035
	move.l -48(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-48(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L4076
.L4036:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4034
.L4033:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 356(%a2),%d0
	jcs .L4022
	move.l %d2,-(%sp)
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5begin_llvm_4292212406285071618
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L4022
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L4045
	tst.b 361(%a2,%d2.l)
	jne .L4022
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L4042:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4024:
	clr.l -(%sp)
	pea 1024.w
	move.l -60(%a5),%a0
	move.l 24(%a0),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L4022
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4073:
	move.l -60(%a5),%a0
	move.l 24(%a0),8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
.L4075:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L4031
.L4076:
	move.l -48(%a5),%a0
	tst.b -64(%a0)
	jne .L4036
	move.l -64(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4051
	cmp.b #9,%d0
	jne .L4052
	tst.b -36(%a5)
	jeq .L4054
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L4077
.L4054:
	moveq #3,%d0
.L4039:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L4036
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4034
	jra .L4033
.L4050:
	clr.l -40(%a5)
	jra .L4031
.L4077:
	clr.l %d0
.L4037:
	cmp.l -40(%a5),%d0
	jge .L4039
	move.l -64(%a5),%d2
	jra .L4039
.L4048:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L4031
.L4052:
	moveq #2,%d0
	jra .L4037
.L4051:
	moveq #1,%d0
	jra .L4037
.L4045:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4025:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L4079:
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L4080
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4102
	move.l 28(%sp),%a0
	lea 361(%a0,%a5.l),%a0
	move.l %a0,6(%sp)
.L4084:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L4085
	cmp.b #2,%d0
	jeq .L4086
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4103
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5begin_llvm_4292212406285071618
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L4084
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	clr.l %d0
.L4094:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4080:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	clr.l %d0
	jra .L4094
.L4085:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618
	addq.l #8,%sp
	tst.l %d0
	jeq .L4104
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4086:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	clr.l %d0
	jra .L4094
.L4103:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),%a0
	move.l 24(%a0),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L4084
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	clr.l %d0
	jra .L4094
.L4104:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	clr.l %d0
	jra .L4094
.L4102:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_8_llvm_4292212406285071618
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both:
	link.w %a5,#-20
	movem.l #15392,-(%sp)
	move.w 22(%a5),%d2
.L4106:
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
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need,%a2
	jsr (%a2)
	move.l -8(%a5),%d5
	lea (24,%sp),%sp
	jeq .L4112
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
	jeq .L4113
	move.l %d5,(%a0)
	move.l -20(%a5),4(%a0)
	move.l %d0,8(%a0)
	move.l -12(%a5),12(%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4108:
.L4112:
	move.l 8(%a5),%a0
	move.w -4(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4113:
	move.w -12(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store6unpack_llvm_4292212406285071618,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store6unpack_llvm_4292212406285071618, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store6unpack_llvm_4292212406285071618:
	link.w %a5,#-68
	movem.l #14336,-(%sp)
	move.l %a0,-66(%a5)
.L4115:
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
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618
	lea (16,%sp),%sp
	btst #0,-47(%a5)
	jne .L4138
	moveq #1,%d1
	clr.b -61(%a5)
.L4116:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4138:
	move.l -46(%a5),-56(%a5)
	move.l -56(%a5),-(%sp)
	move.l 8(%a5),%a0
	move.l 88(%a0),-(%sp)
	move.l 84(%a0),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),-60(%a5)
	lea (16,%sp),%sp
	move.l -60(%a5),%a1
	cmp.l 32(%a5),%a1
	jls .L4139
	moveq #3,%d1
.L4144:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4139:
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -36(%a5)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need
	move.l -36(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4140
	move.l -32(%a5),%d1
	btst #0,-2(%a5)
	jne .L4141
	cmp.l -60(%a5),%d1
	jne .L4124
	move.l -60(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l 28(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4123:
	st %d1
.L4145:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4140:
	move.b -32(%a5),%d1
	jne .L4142
	move.l 12(%a5),%a0
	move.l 24(%a0),%d2
.L4122:
	move.l 8(%a5),%a1
	tst.w (%a1)
	jeq .L4143
	pea 1.w
	pea 11264.w
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-52,%a5),%a0
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4step_llvm_4292212406285071618,%a1
	jsr (%a1)
	move.b -52(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4122
	move.b -51(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4141:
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
	jeq .L4123
	moveq #3,%d1
	jra .L4144
.L4142:
	move.b -31(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4143:
	move.b #1,360(%a1)
	clr.l -(%sp)
	move.l 28(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea 6(%a1)
	lea (-50,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCsiXKLB58cYu7_10amiga_game
	move.b -50(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4126
	move.b -49(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4126:
	pea 1.w
	pea 11264.w
	move.l %d2,-(%sp)
	move.l 8(%a5),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCsiXKLB58cYu7_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4127
	btst #0,%d0
	jeq .L4126
	st %d1
	jra .L4145
.L4127:
	move.b %d0,-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4124:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store6unpack_llvm_4292212406285071618, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store6unpack_llvm_4292212406285071618
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4147:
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
	jeq .L4181
.L4146:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4181:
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
	jeq .L4146
	move.l 82(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 82(%sp),%d0
	jcc .L4149
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4149:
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
.L4150:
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
	jne .L4150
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
.L4151:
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
.L4148:
.L4152:
	cmp.l %d3,%d4
	jls .L4153
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4153
	move.l (%a2),%d0
	addq.l #4,%a2
	clr.l %d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4158
	cmp.l %d5,%d6
	jeq .L4156
	move.l %d5,%d1
	muls.l 12(%a6),%d1
	add.l 16(%a6),%d1
	moveq #0,%d0
	not.b %d0
	and.l %d6,%d0
	add.l %d1,%d0
	cmp.l 4(%a6),%d0
	jcc .L4157
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4158
.L4156:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4182
	cmp.b #1,%d0
	jeq .L4162
.L4158:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4152
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 82(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4151
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4182:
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
	jeq .L4161
	move.b #1,96(%sp,%d5.l)
.L4162:
	move.b (%a3),%d0
	jeq .L4183
	cmp.b #1,%d0
	jne .L4158
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4158
.L4161:
	move.b #2,96(%sp,%d5.l)
	jra .L4158
.L4183:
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
	jeq .L4184
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4158
.L4184:
	move.b #2,(%a3)
	jra .L4158
.L4153:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4157:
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
.L4186:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4206
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4188
.L4191:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4189:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4188:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4207
	clr.w -84(%a5)
.L4190:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4208
.L4198:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4192:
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
	jeq .L4195
	clr.l %d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4196:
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
	jne .L4189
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
	jne .L4196
.L4195:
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
.L4208:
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
	jne .L4189
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4192
.L4207:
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
	jeq .L4191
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
	jeq .L4198
	jra .L4208
.L4206:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4210:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4211
	move.l %d5,%d0
.L4211:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4209
	cmp.l %d0,%d4
	jcc .L4209
.L4214:
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	lea 2000(%a2,%d1.l),%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4215
.L4219:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	clr.l %d2
	move.w %a1,%d2
	clr.l %d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4216
	cmp.w #2000,%d1
	jhi .L4216
	cmp.l %d2,%d3
	jeq .L4231
	cmp.b #32,(%a2,%d2.l)
	jne .L4209
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4209
	cmp.l %d4,%d0
	jhi .L4219
.L4209:
	movem.l (%sp)+,#1084
	rts
.L4215:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4231:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_40_llvm_11170963209481967747
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4216:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_42_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear:
	lea (-16,%sp),%sp
	movem.l #12294,-(%sp)
.L4233:
	clr.l -(%sp)
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 48(%sp),-(%sp)
	lea (42,%sp),%a6
	move.l %a6,%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618
	lea (16,%sp),%sp
	btst #0,27(%sp)
	jne .L4255
.L4235:
.L4232:
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4255:
	move.l 28(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,18(%sp)
	tst.l %a5
	jeq .L4232
	moveq #4,%d1
	move.l %d1,26(%sp)
	move.l 26(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4236
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4256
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
	jhi .L4257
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
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4244
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42,%a6
	cmp.w %a6,%d2
	jeq .L4245
	sub.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+24,%a0
	sub.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+38,%a6
	move.w %a6,%d3
	cmp.w %a0,%d3
	jcs .L4258
	sub.l %a0,%a0
	lea (16,%a0),%a0
.L4239:
.L4242:
	move.w %a1,%d2
	tst.b %d2
	jeq .L4246
.L4259:
	move.l %d0,%d3
	muls.l %d1,%d3
	mulu.l #3968460647,%d2:%d3
	moveq #12,%d3
	lsr.l %d3,%d2
	move.l %d2,%a1
	addq.w #3,%a1
.L4243:
	move.l %a5,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12(%a0)
.L4236:
	moveq #4,%d0
	move.l %d0,22(%sp)
	lea (22,%sp),%a0
	move.l 22(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4244:
	move.w #16,%a0
	move.w %a1,%d2
	tst.b %d2
	jne .L4259
.L4246:
	move.w #2,%a1
	move.l %a5,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12(%a0)
	jra .L4236
.L4245:
	move.w #30,%a0
	jra .L4242
.L4258:
	move.w #14,%a0
	lea (16,%a0),%a0
	jra .L4242
.L4256:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4257:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4disk,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4disk, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4disk:
	subq.l #4,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 16(%sp),%a6
.L4261:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0
	move.l 534(%a6),%a5
	lea (12,%sp),%sp
	cmp.w #2,6(%a5)
	jeq .L4262
	tst.l 52(%a5)
	jeq .L4262
	cmp.b #-2,34(%a5)
	jeq .L4267
.L4262:
	move.b #1,360(%a5)
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L4267:
	move.l 530(%a6),%a0
	move.l 24(%a0),%a1
	moveq #4,%d0
	move.l %d0,8(%sp)
	move.l %sp,%d0
	addq.l #8,%d0
	move.l 8(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	cmp.b #29,%d0
	jhi .L4264
	moveq #31,%d1
	and.l %d0,%d1
	move.b g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end(%d1.l),%d1
.L4263:
	move.b %d1,34(%a5)
	move.b %d0,35(%a5)
.L4268:
	move.b #1,360(%a5)
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L4264:
	moveq #3,%d1
	move.b %d1,34(%a5)
	move.b %d0,35(%a5)
	jra .L4268
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4disk, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4disk
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618:
	lea (-24,%sp),%sp
	movem.l #8230,-(%sp)
	move.l 52(%sp),%a2
	move.l 56(%sp),%d1
.L4270:
	tst.l %a2
	jeq .L4283
	move.l 48(%sp),%a0
	move.l (%a0),16(%sp)
	move.l 4(%a0),20(%sp)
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
	move.l 16(%sp),40(%a2)
	move.l 20(%sp),36(%a2)
	moveq #4,%d0
	move.l %d0,28(%sp)
	lea (28,%sp),%a5
	move.l %a2,%a1
	move.l 28(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,24(%sp)
	lea (24,%sp),%a0
	move.l %a2,%a1
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	not.b %d1
	and.l %d0,%d1
	move.l %d1,%a2
	cmp.b #28,%d0
	jeq .L4273
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L4274
	tst.l %d1
	jne .L4275
	move.l 48(%sp),%a0
	move.l 8(%a0),-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game
	move.l 48(%sp),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L4276
	move.l 28(%sp),%a2
.L4276:
	neg.w %d0
	move.l 44(%sp),%a0
	move.w %d0,(%a0)
	move.l %a2,2(%a0)
	movem.l (%sp)+,#25604
	lea (24,%sp),%sp
	rts
.L4277:
.L4275:
	move.l 44(%sp),%a0
	clr.w (%a0)
	movem.l (%sp)+,#25604
	lea (24,%sp),%sp
	rts
.L4283:
	clr.b %d0
	sub.l %a0,%a0
	clr.w %d1
	move.l %a0,%d2
	bfins %d2,%d1{#16:#8}
	move.b %d0,%d1
	move.l 44(%sp),%a0
	move.w %d1,2(%a0)
	move.w #2,(%a0)
.L4284:
	movem.l (%sp)+,#25604
	lea (24,%sp),%sp
	rts
.L4274:
	sub.l %a0,%a0
	clr.w %d1
	move.l %a0,%d2
	bfins %d2,%d1{#16:#8}
	move.b %d0,%d1
	move.l 44(%sp),%a0
	move.w %d1,2(%a0)
	move.w #2,(%a0)
	jra .L4284
.L4273:
	move.w #1,%a0
	clr.w %d1
	move.l %a0,%d2
	bfins %d2,%d1{#16:#8}
	move.b %d0,%d1
	move.l 44(%sp),%a0
	move.w %d1,2(%a0)
	move.w #2,(%a0)
	jra .L4284
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L4286:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (20,%sp),%sp
	cmp.l #65535,%d0
	jhi .L4293
	tst.b %d0
	seq %d0
	extb.l %d0
	and.l %d1,%d0
	btst #0,%d0
	jne .L4305
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4290:
.L4305:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	move.w -6(%a5),-18(%a5)
	lea (16,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L4306
	move.w -4(%a5),%d0
.L4293:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L4309:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4306:
	move.l -4(%a5),-16(%a5)
	pea 1.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L4307
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L4295
	tst.b %d1
	jeq .L4302
	cmp.l -16(%a5),%a0
	jhi .L4299
.L4302:
	clr.l %d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
.L4308:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4295:
	tst.b %d1
	jne .L4299
	clr.l %d0
	clr.l -16(%a5)
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4308
.L4307:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L4309
.L4299:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4308
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game:
	link.w %a5,#-40
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L4311:
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	move.w -22(%a5),%d2
	move.b -20(%a5),-33(%a5)
	move.b -19(%a5),-29(%a5)
	lea (12,%sp),%sp
	cmp.w #2,%d2
	jeq .L4328
	btst #0,%d2
	jeq .L4329
	move.b -33(%a5),%d0
	or.b -29(%a5),%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L4317
.L4319:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	cmp.w #1,%d2
	jeq .L4318
.L4316:
	clr.l %d0
.L4321:
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
.L4320:
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L4328:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	cmp.b #-1,-33(%a5)
	jne .L4314
	move.b -29(%a5),%d0
	btst #0,%d0
	jeq .L4316
.L4318:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECsiXKLB58cYu7_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L4322
	move.l -4(%a5),-38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L4320
.L4329:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	clr.l %d0
	jra .L4321
.L4317:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L4319
	move.b -26(%a5),-33(%a5)
	move.b -25(%a5),-29(%a5)
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
.L4314:
	move.b -33(%a5),1(%a2)
	move.b -29(%a5),2(%a2)
	moveq #1,%d0
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L4322:
	clr.l -38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L4320
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game
	.section	.text.f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4331:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4332
	cmp.l %a1,%d0
	jcc .L4334
	move.b (%a0,%d0.l),%d3
.L4336:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4337:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4338
.L4343:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4339:
.L4332:
	cmp.l %a1,%d0
	jcs .L4335
.L4334:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4343
.L4338:
	btst #0,%d1
	jeq .L4344
.L4340:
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
.L4345:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4335:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4337
.L4344:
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
	jra .L4345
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
.L4347:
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
	jne .L4348
.L4362:
	clr.w %d0
.L4349:
	move.w %d0,(%a5)
	move.l %d2,2(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4348:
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
	jhi .L4373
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
	jeq .L4351
	btst #0,79(%sp)
	jne .L4352
	btst #0,73(%sp)
	jne .L4374
	tst.w 66(%sp)
	jeq .L4361
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4360:
	cmp.w %a6,%d0
	jne .L4361
	cmp.w 36(%sp),%d1
	jeq .L4351
.L4361:
	move.w #1,78(%sp)
	move.w %a6,80(%sp)
	move.w 36(%sp),82(%sp)
.L4351:
	lea (46,%sp),%a3
	move.l 66(%sp),(%a3)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	moveq #40,%d5
	add.l %sp,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next,%a6
.L4354:
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4355
	cmp.w 42(%sp),%d3
	jne .L4356
	cmp.w 44(%sp),%d4
	jeq .L4354
.L4356:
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
.L4355:
	move.w #2,(%a4)
	cmp.b #-1,39(%sp)
	jeq .L4362
	move.b 39(%sp),71(%a4)
	clr.w %d0
	jra .L4349
.L4352:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4360
.L4374:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4360
.L4373:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #15932,-(%sp)
	move.l 188(%sp),%a4
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4376:
	cmp.b #2,%d5
	jeq .L4403
	move.l 538(%a4),%d2
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_16,46(%sp)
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
	lea f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4379:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4379
	moveq #46,%d3
	add.l %sp,%d3
.L4380:
	move.l 530(%a4),%a3
	move.l 24(%a3),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	move.l 534(%a4),%d6
	addq.l #6,%d6
	addq.l #4,%sp
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game,%a4
.L4386:
	move.w #50,%a0
.L4388:
	move.l (%a5),%d1
.L4387:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4387
	subq.l #1,%a0
	tst.l %a0
	jne .L4388
	cmp.b #2,%d5
	jne .L4389
	move.l %d4,-(%sp)
	move.l 24(%a3),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618,%a1
	lea (12,%sp),%sp
.L4390:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+24,%a0
	jne .L4390
	tst.b %d0
	jeq .L4386
.L4389:
	clr.w g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+254
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_17,36(%sp)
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
.L4391:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4391
	movem.l (%sp)+,#15484
	lea (148,%sp),%sp
	rts
.L4403:
	lea (100,%sp),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_14,%a0
	lea (12,%sp),%sp
	clr.l %d0
.L4378:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4381
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4381:
	addq.l #1,%a0
	cmp.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_14+12,%a0
	jne .L4378
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a3,-(%sp)
	jsr (f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_15,%a0
	addq.l #8,%sp
.L4382:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4383
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4383:
	addq.l #1,%a0
	cmp.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_15+16,%a0
	jne .L4382
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4404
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
	lea f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4385:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4385
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+254
	move.l 530(%a4),%a3
	move.l 24(%a3),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	move.l 534(%a4),%d6
	addq.l #6,%d6
	addq.l #4,%sp
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game,%a4
	jra .L4386
.L4404:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.b 19(%a5),%d1
	move.w 22(%a5),-168(%a5)
.L4406:
	cmp.b #7,%d1
	jhi .L4412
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
	jeq .L4412
	move.w -168(%a5),%d3
	bfextu %d3{#16:#8},%d2
	move.b %d2,-159(%a5)
	bftst %d3{#16:#8}
	jeq .L4408
	cmp.b #2,%d2
	jne .L4412
	cmp.b #7,-167(%a5)
	jhi .L4412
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
	jeq .L4479
.L4410:
.L4411:
.L4412:
	moveq #2,%d0
.L4413:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4408:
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
	jhi .L4412
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4412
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
	jcs .L4480
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4420:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d3
	cmp.w %a0,%d3
	jcs .L4421
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4422:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4482:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4479:
	cmp.b -167(%a5),%d1
	jne .L4481
	move.l -142(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4486:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4421:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4482
.L4480:
	lsl.w #4,%d1
	jra .L4420
.L4481:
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
	jmi .L4483
.L4424:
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
	jlt .L4484
	move.l -142(%a5),%d1
.L4425:
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l -166(%a5),%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l -166(%a5),%a1
	cmp.l %d0,%a1
	jgt .L4426
	add.l %d1,%d1
	move.l -166(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l -166(%a5),%a1
	cmp.l %d1,%a1
	jle .L4426
	move.w -128(%a5),%a1
	move.l %a1,%d3
	sub.l -122(%a5),%d3
	move.l %d3,-118(%a5)
	jmi .L4485
	move.l -118(%a5),%d1
.L4427:
	move.l %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%d1
	cmp.l %d1,%d0
	jle .L4426
	move.w -158(%a5),%d3
	cmp.w -130(%a5),%d3
	jne .L4462
	move.w -128(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4462
	st -159(%a5)
.L4428:
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4494:
	clr.b %d0
	jra .L4486
.L4483:
	add.l #255,%d0
	jra .L4424
.L4426:
	move.l -150(%a5),-(%sp)
	move.l -154(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -154(%a5),%d0
	jhi .L4487
	move.l -154(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -146(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -142(%a5)
	jlt .L4488
.L4436:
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
	jeq .L4437
	move.w -66(%a5),-166(%a5)
	move.w -64(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
.L4440:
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
	jmi .L4489
.L4441:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jlt .L4490
.L4447:
	move.w -158(%a5),%d2
	cmp.w -166(%a5),%d2
	jne .L4463
	move.w -170(%a5),%d3
	cmp.w -154(%a5),%d3
	jne .L4463
	st -159(%a5)
.L4448:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4492:
	clr.b %d0
	jra .L4486
.L4489:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jge .L4447
	jra .L4490
.L4488:
	move.l -166(%a5),%d2
	neg.l %d2
	move.l %d2,-134(%a5)
	jra .L4436
.L4490:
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
	jeq .L4443
	move.w -86(%a5),-130(%a5)
	move.w -84(%a5),-128(%a5)
	clr.l %d3
	move.w -128(%a5),%d3
	move.l %d3,-146(%a5)
	clr.l %d2
	move.w -130(%a5),%d2
	move.l %d2,-142(%a5)
.L4446:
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
	jge .L4447
	move.w -128(%a5),-154(%a5)
	move.w -130(%a5),-166(%a5)
	jra .L4447
.L4437:
	btst #0,-73(%a5)
	jeq .L4439
	move.w -72(%a5),-166(%a5)
	move.w -70(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4440
.L4463:
	move.w -166(%a5),%a1
	move.l -126(%a5),%d1
	sub.l %a1,%d1
	move.w -154(%a5),%a0
	move.l -122(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4491
	tst.l %d0
	jlt .L4454
	cmp.l %d1,%d0
	jls .L4461
.L4452:
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
.L4493:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4492
.L4454:
	sub.l -122(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4452
.L4461:
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4492
.L4439:
	btst #0,-79(%a5)
	jeq .L4458
	move.w -78(%a5),-166(%a5)
	move.w -76(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4440
.L4484:
	move.l -126(%a5),%d1
	sub.l %a0,%d1
	jra .L4425
.L4458:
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
	jpl .L4441
	jra .L4489
.L4491:
	sub.l -126(%a5),%a1
	tst.l %d0
	jlt .L4451
	cmp.l %d0,%a1
	jcc .L4448
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4493
.L4443:
	btst #0,-93(%a5)
	jeq .L4445
	move.w -92(%a5),-130(%a5)
	move.w -90(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4446
.L4445:
	btst #0,-99(%a5)
	jeq .L4446
	move.w -98(%a5),-130(%a5)
	move.w -96(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4446
.L4485:
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	jra .L4427
.L4451:
	sub.l -122(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4448
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4493
.L4462:
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	tst.l %d0
	jlt .L4430
	move.l %d0,-142(%a5)
.L4430:
	tst.l %d1
	jlt .L4431
	move.l %d1,-118(%a5)
.L4431:
	move.l -142(%a5),%d3
	cmp.l -118(%a5),%d3
	jcc .L4432
	bfextu %d1{#0:#1},%d1
	move.b %d1,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4494
.L4432:
	tst.l %d0
	jlt .L4428
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4494
.L4487:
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
.L4496:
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
	jls .L4510
	move.l (%a2),%a3
	sub.l %a5,%a5
.L4542:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4499
	cmp.b #8,%d0
	jhi .L4500
	and.l #255,%d0
	move.w .L4502(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4502:
	.word .L4499-.L4502
	.word .L4509-.L4502
	.word .L4508-.L4502
	.word .L4507-.L4502
	.word .L4506-.L4502
	.word .L4505-.L4502
	.word .L4504-.L4502
	.word .L4503-.L4502
	.word .L4501-.L4502
.L4499:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#15388
	lea (48,%sp),%sp
	rts
.L4503:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4510
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4559
.L4511:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4533
	lea 44(%sp,%a5.w*4),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4532:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4542
.L4510:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4504:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4510
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4560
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
	jls .L4510
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	jra .L4511
.L4508:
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
	jra .L4511
.L4509:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4510
	move.b (%a3,%a0.l),%d0
	extb.l %d0
	jra .L4511
.L4501:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d3
	cmp.l %d0,%d3
	jcs .L4561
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
	jhi .L4542
	jra .L4510
.L4506:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4510
	clr.l %d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4511
.L4505:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4510
	move.b (%a3,%a0.l),%d0
	clr.l %d1
	move.b %d0,%d1
	cmp.b #63,%d0
	jhi .L4562
	clr.l %d0
	move.b 1680(%a4,%d1.l),%d0
	jra .L4511
.L4507:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4510
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4563
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 1776(%a4,%d0.l),%d0
	jra .L4511
.L4500:
	lea (-2,%a5),%a0
	moveq #7,%d4
	cmp.l %a0,%d4
	jcs .L4554
	lea 44(%sp,%a0.w*4),%a0
	move.l (%a0),30(%sp)
	move.w %a5,%d3
	ext.l %d3
	lsl.l #2,%d3
	move.l 40(%sp,%d3.l),%d3
	add.b #-9,%d0
	cmp.b #6,%d0
	jhi .L4523
	and.l #255,%d0
	move.w .L4525(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4525:
	.word .L4531-.L4525
	.word .L4530-.L4525
	.word .L4529-.L4525
	.word .L4528-.L4525
	.word .L4527-.L4525
	.word .L4526-.L4525
	.word .L4524-.L4525
.L4559:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	clr.l %d0
	move.b %d1,%d0
	jra .L4511
.L4526:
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
	jhi .L4542
	jra .L4510
.L4524:
	move.l 30(%sp),%d0
	add.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d4
	and.l %d4,%d3
	jmi .L4556
.L4537:
	subq.l #1,%a5
.L4564:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4542
	jra .L4510
.L4531:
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
	jhi .L4542
	jra .L4510
.L4530:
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
	jhi .L4542
	jra .L4510
.L4529:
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
	jhi .L4542
	jra .L4510
.L4528:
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
	jhi .L4542
	jra .L4510
.L4527:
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
	jhi .L4542
	jra .L4510
.L4523:
	move.l 30(%sp),%d0
	sub.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d3
	and.l %d4,%d3
	jpl .L4537
.L4556:
	move.l 30(%sp),%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4564
.L4554:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4533:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4563:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4562:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4561:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4560:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-928
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4566:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4653
	lea (2341,%a0),%a1
	clr.b -884(%a5)
	clr.b -891(%a5)
	clr.b %d5
.L4568:
	move.b 2340(%a0),%d0
	cmp.b #31,%d0
	jhi .L4569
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
	jeq .L4570
	cmp.b #1,%d7
	jls .L4572
	move.b %d2,%d6
	subq.b #2,%d7
	clr.l %d0
	move.b %d7,%d0
	move.w .L4575(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4575:
	.word .L4579-.L4575
	.word .L4578-.L4575
	.word .L4572-.L4575
	.word .L4577-.L4575
	.word .L4576-.L4575
	.word .L4574-.L4575
.L4572:
	move.w %d2,504(%a6)
.L4585:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4568
.L4570:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -891(%a5)
	jeq .L4565
	tst.b -884(%a5)
	jeq .L4733
.L4567:
.L4565:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4576:
	btst #0,502(%a6)
	jeq .L4585
	cmp.b 503(%a6),%d2
	jne .L4585
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4568
	jra .L4570
.L4577:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4587
	tst.b %d0
	jne .L4734
.L4675:
	clr.l %d0
.L4650:
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
.L4749:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4568
	jra .L4570
.L4578:
	move.l 534(%a6),%d2
	clr.l %d3
	move.b %d6,%d3
	cmp.b #-1,%d6
	jne .L4735
	move.b #1,-884(%a5)
.L4583:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4747:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4568
	jra .L4570
.L4579:
	cmp.w #2,222(%a6)
	jeq .L4592
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4736
.L4592:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4582
	cmp.b 498(%a6),%d6
	jne .L4582
.L4593:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4587
	tst.b %d0
	jne .L4737
	move.l 352(%a6),%a0
	moveq #1,%d2
	cmp.l 356(%a6),%d2
	jcc .L4645
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4647
.L4674:
	clr.l %d0
	move.l %d0,594(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4751:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4568
	jra .L4570
.L4574:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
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
	jne .L4568
	jra .L4570
.L4582:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_CsjlB20s98qPL_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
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
.L4594:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jeq .L4738
.L4596:
	move.l -794(%a5),-904(%a5)
	moveq #1,%d4
	cmp.l -904(%a5),%d4
	jcc .L4645
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4735,%d0
	jls .L4599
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
	jeq .L4599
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
	jcs .L4599
	move.l 578(%a6),%a4
	add.l %a1,%d1
	move.l %d1,586(%a6)
	tst.l %a4
	jeq .L4599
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
	jcs .L4599
	move.l %d1,%d3
	add.l %d0,%d3
	move.l %a0,%d2
	sub.l %d3,%d2
	cmp.l %d0,%d2
	jcs .L4739
	add.l %d3,%d0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l #4319,%d2
	jls .L4740
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1279,%d2
	jls .L4741
	move.l %d0,%d4
	add.l #5600,%d4
	sub.l %d4,%a0
	cmp.l #57343,%a0
	jhi .L4655
	cmp.l #53247,%a0
	jhi .L4656
	cmp.l #49151,%a0
	jhi .L4657
	cmp.l #45055,%a0
	jhi .L4658
	cmp.l #40959,%a0
	jhi .L4659
	cmp.l #36863,%a0
	jhi .L4660
	cmp.w #32767,%a0
	jhi .L4661
	cmp.w #28671,%a0
	jhi .L4662
	cmp.w #24575,%a0
	jhi .L4663
	cmp.w #20479,%a0
	jhi .L4664
	cmp.w #16383,%a0
	jhi .L4665
	cmp.w #12287,%a0
	jhi .L4666
	cmp.w #8191,%a0
	jls .L4742
	move.l #8192,-900(%a5)
	move.w #13792,%a0
.L4603:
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
.L4604:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L4604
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
	jcc .L4605
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4743
	moveq #84,%d7
	add.l %d2,%d7
	moveq #88,%d6
	add.l %d2,%d6
	move.l #f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game,-928(%a5)
.L4611:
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
	jeq .L4612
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
	jcs .L4599
	move.l 578(%a6),%d0
	add.l %a0,%d2
	move.l %d2,586(%a6)
	tst.l %d0
	jeq .L4599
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
.L4612:
	move.l %a6,-(%sp)
	move.l -904(%a5),-(%sp)
	move.l -924(%a5),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsiXKLB58cYu7_10amiga_game4playNtBX_4Play4show0EBZ_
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
.L4636:
	cmp.w #2,%d0
	jeq .L4613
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
	jeq .L4614
	move.b -908(%a5),%d6
	neg.b %d6
.L4615:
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
	jhi .L4744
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
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store6unpack_llvm_4292212406285071618,%a2
	jsr (%a2)
	move.b -852(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4745
	move.b -851(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4597:
	cmp.b #2,%d1
	jne .L4746
.L4620:
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
.L4760:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jne .L4596
.L4738:
	move.b -794(%a5),%d0
	move.b -793(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4620
	jra .L4746
.L4735:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-836,%a5),%a0
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-835(%a5)
	jeq .L4583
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
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4747
.L4653:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4734:
	and.l #255,%d0
	lea 188(%a6,%d0.l),%a1
	lea (188,%a6),%a0
.L4651:
	cmp.b (%a0),%d6
	jeq .L4748
.L4652:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L4675
	cmp.b (%a0),%d6
	jne .L4652
.L4748:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
	jra .L4749
.L4736:
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7picture,%a2
.L4591:
	cmp.b #56,%d0
	jls .L4595
	moveq #56,%d0
.L4595:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4592
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4591
	jra .L4592
.L4737:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4642:
	cmp.b 12(%a0),%d0
	jeq .L4750
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4642
	clr.w %d1
.L4644:
	move.l 352(%a6),%a0
	moveq #1,%d4
	cmp.l 356(%a6),%d4
	jcc .L4645
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4647
	cmp.w #159,%d1
	jle .L4674
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4649
	move.l %d1,%d0
.L4649:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4751
.L4733:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4657:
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
	jra .L4604
.L4613:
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
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	sub.l -882(%a5),%d0
	and.l #7,%d6
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618(%d6.l*2),%a0
	move.w %d0,184(%a0)
	lea (24,%sp),%sp
	jra .L4593
.L4614:
	move.b -920(%a5),%d6
	jra .L4615
.L4750:
	move.w 4(%a0),%d1
	jra .L4644
.L4743:
	cmp.b #8,%d0
	jls .L4608
	moveq #8,%d0
.L4608:
	and.l #255,%d0
	move.l %d0,-900(%a5)
	clr.l %d3
	move.w #84,%a3
	add.l %d2,%a3
	move.w #88,%a2
	add.l %d2,%a2
	move.l #f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game,-928(%a5)
	move.l %a6,-920(%a5)
	move.l %d2,%a6
.L4609:
	move.w -890(%a5),-816(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	clr.l %d0
.L4610:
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
	jne .L4752
.L4637:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4671
.L4754:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -900(%a5),%d3
	jne .L4609
	move.l -920(%a5),%a6
	jra .L4611
.L4752:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 1804.w
	move.l -920(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -814(%a5)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both
	move.l -814(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4753
	move.l -810(%a5),%a0
	move.l -806(%a5),%d1
	move.l -802(%a5),12(%a4)
	move.l %d0,(%a4)
	move.l %a0,4(%a4)
	move.l %d1,8(%a4)
	move.l -920(%a5),%a1
	move.l 534(%a1),%a6
	lea (84,%a6),%a3
	move.l %a3,%d7
	lea (88,%a6),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4754
.L4671:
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
	jeq .L4637
	jra .L4752
.L4655:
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
	jra .L4604
.L4656:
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
	jra .L4604
.L4739:
	move.l %d3,586(%a6)
.L4599:
	clr.w %d0
.L4639:
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
.L4756:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4745:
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
	jeq .L4755
	move.b -849(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4620
	jra .L4746
.L4753:
	move.l -920(%a5),%a6
	move.b -810(%a5),%d0
	move.b -809(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4620
	jra .L4746
.L4658:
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
	jra .L4604
.L4662:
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
	jra .L4604
.L4746:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
	jra .L4756
.L4741:
	move.l %a2,586(%a6)
	clr.w %d0
	jra .L4639
.L4659:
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
	jra .L4604
.L4755:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	sub.l %d3,%d0
	lsl.l #3,%d0
	cmp.l -864(%a5),%d0
	jhi .L4669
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
	jcs .L4669
	move.l %d3,%d1
	add.l %d1,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-904(%a5)
	tst.l %d4
	jeq .L4757
	move.l -864(%a5),%d4
	cmp.l -904(%a5),%d4
	jcs .L4627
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
	jeq .L4626
	cmp.l %d4,%d0
	jcc .L4758
.L4627:
	moveq #3,%d0
	cmp.l %d5,%d0
	jeq .L4759
	move.b %d6,-5(%a5,%d5.l)
	moveq #2,%d0
	cmp.l -928(%a5),%d0
	jeq .L4613
	move.w -750(%a5),%d0
	moveq #1,%d2
	moveq #2,%d1
	move.l %d1,-928(%a5)
	tst.w %d0
	jeq .L4613
	move.l %d5,%d1
	jra .L4636
.L4660:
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
	jra .L4604
.L4661:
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
	jra .L4604
.L4669:
	move.b -877(%a5),-883(%a5)
	moveq #3,%d0
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4760
.L4663:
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
	jra .L4604
.L4740:
	move.l %d0,586(%a6)
	clr.w %d0
	jra .L4639
.L4664:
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
	jra .L4604
.L4666:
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
	jra .L4604
.L4665:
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
	jra .L4604
.L4626:
	move.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-872(%a5)
	move.l -864(%a5),%d2
	divu.l -904(%a5),%d2
	move.l %d2,-864(%a5)
	cmp.l #180,%d2
	jls .L4628
	move.l #180,-864(%a5)
.L4628:
	move.l %a3,%d2
	sub.l %a4,%d2
	move.l -916(%a5),-876(%a5)
	clr.l -888(%a5)
	move.w %d7,-868(%a5)
	move.l -900(%a5),%a0
	move.l %d5,-900(%a5)
	move.l %a6,-856(%a5)
	move.l %d2,%a6
.L4629:
	addq.l #1,-888(%a5)
	move.l -860(%a5),%d4
	move.l -876(%a5),%d2
	move.l %a0,%a2
	move.l -904(%a5),%d3
	move.l -872(%a5),%d5
	move.l %a0,%d7
	add.l %d0,%d7
.L4630:
	move.l %d7,%d0
	sub.l %a2,%d0
	move.l %a2,%a0
	tst.l %d2
	jeq .L4631
	cmp.l %d5,%a4
	jhi .L4631
	sub.l %a4,%d5
	move.l %d2,%d1
	add.l %a4,%d2
.L4635:
	cmp.l %d0,%a3
	jhi .L4633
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
	jra .L4630
.L4631:
	cmp.l %d3,%a4
	jhi .L4633
	sub.l %a4,%d3
	move.l %d4,%d1
	add.l %a4,%d4
	clr.l %d2
	jra .L4635
.L4633:
	move.l -872(%a5),%d4
	add.l %d4,-876(%a5)
	move.l -904(%a5),%d2
	add.l %d2,-860(%a5)
	move.l -864(%a5),%d4
	cmp.l -888(%a5),%d4
	jhi .L4629
	move.w -868(%a5),%d7
	move.l -900(%a5),%d5
	move.l -856(%a5),%a6
	jra .L4627
.L4742:
	move.l %d4,586(%a6)
	clr.w %d0
	jra .L4639
.L4605:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4759:
	pea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4758:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4757:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_16
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4744:
	pea g_anon_038fc4855dce64a4b191f0f6824a2b84_12_llvm_4292212406285071618
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4647:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4569:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4645:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4587:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news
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
	jeq .L4762
	cmp.l %d1,%d0
	jcc .L5074
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4764:
	cmp.l %d1,%a0
	jcs .L4767
.L5083:
	clr.b %d2
.L4768:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4776
.L4775:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4777:
	move.b (%a2,%a1.l),(%a0)
.L4774:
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
	jcc .L4778
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L5075
	tst.b %d0
	jeq .L4838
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
.L4784:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4785
	cmp.l %a0,%d0
	jcc .L5076
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
.L5056:
	cmp.l %a0,%d1
	jcc .L4792
.L4790:
	move.b (%a1,%d1.l),71(%a2)
.L4791:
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
	jeq .L4796
.L5085:
	cmp.l %d1,%d0
	jcc .L5057
	move.b (%a0,%d0.l),72(%a2)
.L4800:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4798:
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
	jeq .L4801
	cmp.l %a0,%d0
	jcc .L5058
	move.b (%a1,%d0.l),%d1
.L4805:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4803:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4806
	move.w #2,(%a2)
.L4807:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4825
	cmp.l %a0,%d0
	jcc .L5059
	move.b (%a1,%d0.l),%d1
.L4829:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4827:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4830
	move.b #2,59(%a2)
.L4831:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4784
.L5089:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4838:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L5077
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4839
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d2
	add.l #1744,%d2
	and.l #255,%d0
	move.l %d6,%a6
	lea 1679(%a6,%d0.l),%a3
	move.l 12(%a5),-32(%a5)
.L4842:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L5078
	cmp.l %d1,%d0
	jcc .L5069
	move.b (%a0,%d0.l),(%a2)
.L4967:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4965:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jeq .L5079
.L5037:
.L4841:
	addq.l #1,%a2
	cmp.l %d2,%a2
	jne .L4842
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4762:
	cmp.l %d1,%d0
	jcc .L5080
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4764
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L5081
.L4769:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L5082
	cmp.l %a0,%a1
	jcs .L4775
.L4776:
	clr.b %d2
	jra .L4774
.L5080:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4769
.L5081:
	cmp.l %a1,%d1
	jls .L4776
	clr.b %d2
.L4773:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4774
.L5074:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L5083
.L4767:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4775
	jra .L4776
.L4785:
	cmp.l %a0,%d0
	jcc .L5084
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L5056
	cmp.l %a0,%d1
	jcs .L4795
.L4792:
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
	jne .L5085
.L4796:
	cmp.l %d1,%d0
	jcc .L5057
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4798
.L5069:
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
	jne .L5037
.L5079:
	move.l %a6,12(%a5)
.L4839:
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
	jhi .L5086
	tst.b %d0
	jeq .L4846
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
	jeq .L5087
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4847:
	cmp.l %d1,%d0
	jcc .L5088
.L4849:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5039
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4849
.L5088:
	cmp.l %a1,%a0
	jeq .L5041
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4847
.L5078:
	cmp.l %d1,%d0
	jcc .L5069
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4965
.L5084:
	cmp.l %a0,%d1
	jcc .L4792
	clr.b %d3
.L4795:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4791
.L4830:
	lea (46,%a2),%a0
	moveq #59,%d3
	add.l %a2,%d3
	cmp.b #2,%d4
	jeq .L5013
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4832:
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
	jeq .L4833
	cmp.l %d1,%d0
	jcc .L5060
	move.b (%a0,%d0.l),58(%a2)
.L4837:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4835:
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
.L5094:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4784
	jra .L5089
.L5059:
	clr.b %d3
	jra .L4827
.L4825:
	cmp.l %a0,%d0
	jcc .L5059
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	jra .L4827
.L4806:
	cmp.w #2,%d3
	jeq .L5090
.L4808:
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
	jeq .L4809
.L5092:
	cmp.l %d1,%d0
	jcc .L5091
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4815
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4816:
	move.b (%a0,%a1.l),18(%a2)
.L4820:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4824
	move.b (%a0,%a1.l),19(%a2)
.L4823:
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
	jra .L4807
.L5090:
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
	jne .L5092
.L4809:
	cmp.l %d1,%d0
	jcc .L5093
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4818
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4819:
	move.b 18(%a2),(%a0,%a1.l)
.L4821:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4824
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
	jra .L4807
.L5058:
	clr.b %d4
	jra .L4803
.L4801:
	cmp.l %a0,%d0
	jcc .L5058
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4803
.L5057:
	clr.b %d1
	jra .L4798
.L4824:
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
	jra .L4807
.L5060:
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
	jra .L5094
.L4833:
	cmp.l %d1,%d0
	jcc .L5060
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4835
.L5076:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4792
	clr.b %d3
	move.b (%a1,%d1.l),71(%a2)
	jra .L4791
.L5041:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4846:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d4
	cmp.b #64,%d4
	jhi .L4857
	tst.b %d4
	jeq .L4862
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d4
	lsl.l #2,%d4
	add.l %a2,%d4
	move.l %a5,%d2
	subq.l #4,%d2
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4861:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d2,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4861
	move.l -32(%a5),12(%a5)
.L4862:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L5095
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L5096
	tst.b %d0
	jeq .L4865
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
	jeq .L5097
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4866:
	cmp.l %d1,%d0
	jcc .L5098
.L4868:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5043
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4868
.L5098:
	cmp.l %a1,%a0
	jeq .L5045
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4866
.L5043:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4865:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L5099
	move.l 16(%a5),%a2
	clr.l %d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4877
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
	jeq .L5100
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4878:
	cmp.l %d1,%d0
	jcc .L5101
.L4880:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5047
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4880
.L5101:
	cmp.l %a1,%a0
	jeq .L5049
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4878
.L5047:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4877:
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
.L4888:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4889
.L4954:
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4888
.L5109:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L5102
	cmp.l %a0,%d0
	jcc .L5061
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4896:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4894:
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
	jeq .L4897
.L5115:
	cmp.l %a0,%d0
	jcc .L5103
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L5062
.L4902:
	move.b (%a1,%d1.l),%d2
.L4903:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jne .L4907
.L5111:
	move.l %d6,%a0
	clr.w (%a0)
.L4908:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d3,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L5104
	tst.b %d0
	jeq .L4912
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
	jeq .L5105
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4913:
	cmp.l %d1,%d0
	jcc .L5106
.L4915:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5051
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4915
.L5106:
	cmp.l %a1,%a0
	jeq .L5053
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4913
.L4889:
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
	jeq .L5107
	cmp.l %a0,%d0
	jcc .L5108
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
.L5067:
	cmp.l %a0,%d1
	jcc .L4949
.L4947:
	move.b (%a1,%d1.l),8(%a2)
.L4948:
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
	jhi .L4953
	tst.b %d0
	jeq .L4954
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
.L4956:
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
	jeq .L4957
	cmp.l %d1,%d0
	jcc .L5068
	move.b (%a1,%d0.l),(%a3)
.L4961:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4959:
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
	jne .L4956
.L5112:
	move.l -28(%a5),%a2
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4888
	jra .L5109
.L5107:
	cmp.l %a0,%d0
	jcc .L5110
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L5067
	cmp.l %a0,%d1
	jcs .L4952
.L4949:
	clr.b %d2
	jra .L4948
.L5103:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4976
.L5062:
	move.b %d4,%d2
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jeq .L5111
.L4907:
	btst #0,%d4
	jeq .L4909
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4910:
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
	jra .L4908
.L5068:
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
	jne .L4956
	jra .L5112
.L4957:
	cmp.l %d1,%d0
	jcc .L5068
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4959
.L5110:
	cmp.l %a0,%d1
	jcc .L4949
	clr.b %d2
.L4952:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4948
.L5051:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
.L4912:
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
	jhi .L4923
	tst.b %d3
	jeq .L4938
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
.L4927:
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
	jeq .L4928
	cmp.l %d1,%d0
	jcc .L5064
	move.b (%a0,%d0.l),(%a3)
.L4932:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4930:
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
	jeq .L4933
	cmp.l %d1,%d0
	jcc .L5065
	move.b (%a0,%d0.l),(%a6)
.L4937:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4935:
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
	jne .L4927
.L5114:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4938:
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
	jeq .L5113
	cmp.l %a0,%d1
	jcs .L4939
	clr.b %d0
	clr.b %d2
.L4940:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5065:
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
	jne .L4927
	jra .L5114
.L4933:
	cmp.l %d1,%d0
	jcc .L5065
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4935
.L5064:
	clr.b %d1
	jra .L4930
.L4928:
	cmp.l %d1,%d0
	jcc .L5064
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4930
.L5108:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4949
	clr.b %d2
	move.b (%a1,%d1.l),8(%a2)
	jra .L4948
.L4818:
	clr.b %d3
	jra .L4821
.L5093:
	cmp.l %d1,%a1
	jcc .L4818
	clr.b %d3
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4821
.L5091:
	cmp.l %d1,%a1
	jcc .L4815
	clr.b %d3
	move.b (%a0,%a1.l),18(%a2)
	jra .L4820
.L4815:
	clr.b %d3
	jra .L4820
.L5113:
	cmp.l %a0,%d1
	jcs .L4941
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5061:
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
	jne .L5115
.L4897:
	cmp.l %a0,%d0
	jcc .L5116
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
	jeq .L5117
	cmp.l %a0,%d1
	jcs .L4902
.L5063:
	clr.b %d5
	jra .L4903
.L5102:
	cmp.l %a0,%d0
	jcc .L5061
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4894
.L5013:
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
	jra .L4832
.L5053:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
	jra .L4912
.L4909:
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
	jra .L4908
.L5049:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4877
.L4941:
	move.b 2251(%a6),(%a1,%d1.l)
.L4942:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L5118:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5039:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4846
.L5045:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4865
.L4939:
	move.b (%a1,%d1.l),2251(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L5118
.L5116:
	move.w (%a6),%d4
	move.b %d4,%d2
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4903
.L4906:
	move.b %d2,(%a1,%d1.l)
	jra .L4903
.L4976:
	clr.b %d5
	move.b (%a1,%d1.l),%d2
	jra .L4903
.L5117:
	cmp.l %a0,%d1
	jcc .L5063
	move.b %d2,(%a1,%d1.l)
	jra .L4903
.L5082:
	cmp.l %a0,%a1
	jcc .L4776
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4774
.L5105:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4914:
	cmp.l %d1,%d0
	jcc .L5119
.L4917:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5051
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4917
.L5119:
	cmp.l %a1,%a0
	jeq .L5053
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4914
.L5087:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4848:
	cmp.l %d1,%d0
	jcc .L5120
.L4851:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5039
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4851
.L5120:
	cmp.l %a1,%a0
	jeq .L5041
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4848
.L5100:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4879:
	cmp.l %d1,%d0
	jcc .L5121
.L4882:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5047
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4882
.L5121:
	cmp.l %a1,%a0
	jeq .L5049
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4879
.L5097:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4867:
	cmp.l %d1,%d0
	jcc .L5122
.L4870:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5043
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4870
.L5122:
	cmp.l %a1,%a0
	jeq .L5045
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4867
.L4923:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4953:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5104:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4778:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5075:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4857:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5095:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5096:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5099:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5077:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5086:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-108
	movem.l #12346,-(%sp)
.L5124:
	move.l 8(%a5),%a2
	btst #0,834(%a2)
	jeq .L5125
	btst #0,185(%a2)
	jeq .L5126
.L5125:
	move.l 8(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	moveq #11,%d1
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_10,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L5131:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5132
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5132:
	cmp.l %d1,%a0
	jne .L5131
.L5133:
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L5123
	move.w #1,%a1
	add.l %a0,%d1
	jra .L5131
.L5126:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4disk
	clr.l -(%sp)
	move.l 8(%a5),%a4
	move.l 530(%a4),%a0
	move.l 24(%a0),-(%sp)
	move.l 534(%a4),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5209
.L5128:
	move.l 8(%a5),%a2
	move.l 554(%a2),-104(%a5)
	move.l 530(%a2),%a0
	move.l 24(%a0),%a3
	move.l %a3,-(%sp)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	move.w -58(%a5),%a2
	lea (12,%sp),%sp
	moveq #2,%d0
	cmp.w %a2,%d0
	jeq .L5210
.L5206:
	move.l -56(%a5),-100(%a5)
	move.l -52(%a5),-108(%a5)
	tst.l %a3
	jeq .L5140
	move.w #15,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d1
	move.l %d1,-68(%a5)
	lea (-68,%a5),%a0
	move.l %a3,%a1
	move.l -68(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d2
	move.l %d2,-72(%a5)
	lea (-72,%a5),%a0
	move.l %a3,%a1
	move.l -72(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L5140
	tst.l 32(%a3)
	jne .L5141
.L5140:
	move.l %a2,%d0
	btst #0,%d0
	jne .L5138
	moveq #1,%d3
	move.l %d3,-100(%a5)
	clr.l -96(%a5)
.L5139:
	move.l 8(%a5),%a2
	move.l 546(%a2),-108(%a5)
	moveq #31,%d0
	cmp.l -108(%a5),%d0
	jcc .L5211
	move.l 8(%a5),%a4
	move.l 542(%a4),%a2
	clr.l -38(%a5)
	move.b #1,-34(%a5)
	clr.w -48(%a5)
	lea (32,%a2),%a0
	move.l %a0,-46(%a5)
	moveq #-32,%d0
	add.l -108(%a5),%d0
	move.l %d0,-42(%a5)
	move.l -104(%a5),%a4
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -48(%a5)
	move.l %a4,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5167
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5212
.L5144:
	lea (32,%a0),%a1
	cmp.l -108(%a5),%a1
	jhi .L5213
	tst.l %d0
	jeq .L5167
	move.w %a0,-104(%a5)
	lea (32,%a2),%a0
	add.l %a2,%a1
	move.l #-2128831035,%a6
.L5146:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	move.l %a6,%d0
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
	move.l %d0,%a6
	sub.l %d1,%a6
	cmp.l %a1,%a0
	jne .L5146
.L5143:
	move.l 8(%a5),%a4
	move.l 550(%a4),-92(%a5)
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
	move.w -104(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b -103(%a5),7(%a2)
	moveq #8,%d2
	move.l %d2,-24(%a5)
	move.l -92(%a5),-20(%a5)
	moveq #12,%d3
	move.l %d3,-16(%a5)
	move.l -100(%a5),-12(%a5)
	moveq #16,%d0
	move.l %d0,-8(%a5)
	move.l %a6,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
.L5147:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -108(%a5),%d1
	jhi .L5169
	moveq #-5,%d3
	cmp.l %d0,%d3
	jcs .L5169
	move.l 4(%a0),%d1
	move.l %d1,%d2
	moveq #24,%d3
	lsr.l %d3,%d2
	move.b %d2,(%a2,%d0.l)
	bfextu %d1{#8:#8},%d2
	move.b %d2,1(%a2,%d0.l)
	bfextu %d1{#16:#8},%d3
	move.b %d3,2(%a2,%d0.l)
	move.b %d1,3(%a2,%d0.l)
	addq.l #8,%a0
	cmp.l %a5,%a0
	jne .L5147
	tst.l %a3
	jeq .L5150
	move.w #3,28(%a3)
	clr.b 30(%a3)
	move.l -96(%a5),%d0
	add.l %d0,%d0
	add.l -96(%a5),%d0
	lsl.l #2,%d0
	sub.l -96(%a5),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	add.l #889856,%d0
	move.l %d0,44(%a3)
	move.l %a2,40(%a3)
	move.l -108(%a5),36(%a3)
	moveq #4,%d0
	move.l %d0,-76(%a5)
	lea (-76,%a5),%a0
	move.l %a3,%a1
	move.l -76(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-80(%a5)
	lea (-80,%a5),%a0
	move.l %a3,%a1
	move.l -80(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5141
	moveq #29,%d0
	cmp.l %d1,%d0
	jeq .L5150
	tst.l %d1
	jne .L5156
	move.w #4,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d2
	move.l %d2,-84(%a5)
	lea (-84,%a5),%a0
	move.l %a3,%a1
	move.l -84(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-88(%a5)
	lea (-88,%a5),%a0
	move.l %a3,%a1
	move.l -88(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5141
	moveq #29,%d3
	cmp.l %d1,%d3
	jeq .L5150
	tst.l %d1
	jne .L5156
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget
	move.l -96(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -64(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	move.w -64(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L5214
	btst #0,%d0
	jeq .L5156
	move.l -100(%a5),%a4
	cmp.l -62(%a5),%a4
	jne .L5156
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
.L5135:
	move.l 8(%a5),%a4
	move.b #1,835(%a4)
	moveq #-1,%d0
	move.l %d0,818(%a4)
	clr.l 814(%a4)
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_9,%a0
	clr.l %d0
.L5163:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L5164
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5164:
	addq.l #1,%a0
	cmp.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_9+6,%a0
	jne .L5163
.L5165:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
.L5134:
.L5123:
	movem.l -132(%a5),#23564
	unlk %a5
	rts
.L5209:
	clr.l -(%sp)
	pea 2.w
	move.l %a4,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a2
	move.l 554(%a2),-104(%a5)
	move.l 530(%a2),%a0
	move.l 24(%a0),%a3
	move.l %a3,-(%sp)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCsiXKLB58cYu7_10amiga_game_llvm_4292212406285071618
	move.w -58(%a5),%a2
	lea (12,%sp),%sp
	moveq #2,%d0
	cmp.w %a2,%d0
	jne .L5206
	jra .L5210
.L5167:
	clr.w -104(%a5)
	move.l #-2128831035,%a6
	move.l 8(%a5),%a4
	move.l 550(%a4),-92(%a5)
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
	move.w -104(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b -103(%a5),7(%a2)
	moveq #8,%d2
	move.l %d2,-24(%a5)
	move.l -92(%a5),-20(%a5)
	moveq #12,%d3
	move.l %d3,-16(%a5)
	move.l -100(%a5),-12(%a5)
	moveq #16,%d0
	move.l %d0,-8(%a5)
	move.l %a6,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
	jra .L5147
.L5138:
	moveq #1,%d2
	sub.l -100(%a5),%d2
	move.l %d2,-96(%a5)
	move.l -108(%a5),%d3
	addq.l #1,%d3
	move.l %d3,-100(%a5)
	jra .L5139
.L5210:
	move.b -56(%a5),%d3
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	cmp.b #-1,%d3
	jeq .L5135
	clr.l %d0
	move.b %d3,%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51(%d0.l*8),%a2
.L5136:
	move.l (%a2),%a3
	move.l 4(%a2),%a2
	move.l 8(%a5),%a4
	moveq #-1,%d1
	move.l %d1,818(%a4)
	clr.l 814(%a4)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_10,%a0
	clr.l %d0
.L5159:
	tst.l %d1
	jne .L5215
.L5160:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L5165
.L5168:
	move.w #1,%a1
	move.l %a2,%d1
	move.l %a3,%a0
	jeq .L5160
	jra .L5215
.L5212:
	move.w #5600,%a0
	jra .L5144
.L5215:
	add.l %a0,%d1
.L5161:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5162
	move.l 8(%a5),%a4
	move.b -1(%a0),734(%a4,%d0.l)
	move.l 814(%a4),%d0
	addq.l #1,%d0
	move.l %d0,814(%a4)
.L5162:
	cmp.l %d1,%a0
	jne .L5161
	moveq #1,%d1
	cmp.l %a1,%d1
	jne .L5168
	jra .L5165
.L5141:
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51+8,%a2
.L5155:
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
.L5216:
	move.l (%a2),%a3
	move.l 4(%a2),%a2
	move.l 8(%a5),%a4
	moveq #-1,%d1
	move.l %d1,818(%a4)
	clr.l 814(%a4)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_10,%a0
	clr.l %d0
	jra .L5159
.L5156:
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51+24,%a2
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	jra .L5216
.L5150:
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51,%a2
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	jra .L5216
.L5214:
	clr.l %d0
	move.b -62(%a5),%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51(%d0.l*8),%a2
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	jra .L5216
.L5211:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5169:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_10_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5213:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_11_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-768
	movem.l #16186,-(%sp)
.L5218:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5366
.L5219:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%a3
	move.l 8(%a5),%a4
	cmp.w 518(%a4),%d2
	jne .L5221
	cmp.w 520(%a4),%d3
	jeq .L5367
.L5221:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under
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
	jhi .L5228
	moveq #3,%d6
	cmp.l %d1,%d6
	jne .L5228
	clr.l %d1
.L5228:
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
.L5222:
	move.l 8(%a5),%a4
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L5224
	tst.b %d0
	jeq .L5313
	move.l 8(%a5),%a4
	tst.b 838(%a4)
	jne .L5313
	move.b 632(%a4),%d2
	cmp.b #16,%d2
	jhi .L5224
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5226
.L5313:
	moveq #1,%d2
.L5226:
	move.l 8(%a5),%a4
	clr.l %d0
	move.b 516(%a4),%d0
	move.w .L5231(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5231:
	.word .L5234-.L5231
	.word .L5232-.L5231
	.word .L5234-.L5231
	.word .L5233-.L5231
	.word .L5232-.L5231
	.word .L5230-.L5231
	.word .L5230-.L5231
.L5366:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCsiXKLB58cYu7_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5219
	btst #0,%d2
	jeq .L5219
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-762(%a5)
.L5223:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5223
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5219
.L5232:
	move.l 8(%a5),%a4
	move.b 185(%a4),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5235:
.L5237:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d0
	move.w %d0,%a0
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jeq .L5316
.L5376:
	tst.b %d1
	jne .L5316
	move.b 632(%a4),%d0
	cmp.b #16,%d0
	jhi .L5224
	tst.b %d0
	sne %d0
	neg.b %d0
.L5238:
	move.b %d0,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d3
	move.b 517(%a4),-754(%a5)
	move.l (%a2),%a4
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jeq .L5368
.L5239:
	tst.b %d1
	jeq .L5240
.L5372:
	cmp.b #8,%d1
	jne .L5241
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5369
	move.l 36(%a0),%a1
	clr.l %d0
	move.b 2(%a1),%d0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_21,-420(%a5)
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5247:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d0
	addq.l #4,%sp
	cmp.b #3,%d0
	jhi .L5224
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
	jeq .L5283
.L5285:
	sub.l %a0,%a0
.L5284:
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jne .L5320
.L5374:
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
	jne .L5289
.L5375:
	cmp.b #16,%d2
	jhi .L5224
	tst.b %d2
	jeq .L5321
	or.w #32,%d0
	clr.w -762(%a5)
.L5291:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),-766(%a5)
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,%a3
	btst #0,500(%a2)
	jeq .L5322
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5292:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5323
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5293:
	move.l 8(%a5),%a1
	move.b 220(%a1),%d1
	cmp.b #32,%d1
	jhi .L5224
	move.b 70(%a1),%d6
	cmp.b #4,%d6
	jhi .L5224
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
.L5294:
	move.w 4(%a1),%d3
	move.l (%a1),%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5295
	moveq #127,%d0
.L5295:
	ext.l %d0
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618(%d0.l*2),%a2
	move.w %d3,(%a2)
	addq.l #6,%a1
	cmp.l %a3,%a1
	jne .L5294
	move.l -762(%a5),8(%a5)
	tst.b %d1
	jeq .L5299
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-762(%a5)
.L5298:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5298
	move.l -762(%a5),8(%a5)
.L5299:
	move.w %a0,%d0
	or.b %d2,%d0
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618,%a2
	clr.l %d2
.L5297:
	tst.b %d0
	jne .L5370
	move.l 8(%a5),-762(%a5)
.L5300:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5300
.L5362:
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d0
	cmp.b #4,%d0
	jhi .L5224
	tst.b %d0
	jeq .L5304
	addq.l #6,%a2
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a2,%d0.l),%a4
	move.l #g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5305:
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
.L5306:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5306
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%a4
	jne .L5305
	move.l -762(%a5),8(%a5)
.L5304:
	move.w g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+16,%d0
	bftst %d0{#27:#5}
	jne .L5307
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	move.l %d0,-734(%a5)
	moveq #12,%d1
	add.l %d0,%d1
	move.l %d1,-730(%a5)
	moveq #100,%d0
	clr.l %d1
	move.l %a2,-762(%a5)
.L5308:
	move.l %d1,%d4
	addq.l #4,%d4
	move.l -734(%a5,%d1.l),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d5
	sub.l 8(%a0),%d5
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5309:
	move.l %d5,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d1
	bfextu %d1{#0:#16},%d3
	move.l %d0,%a0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5310
	move.w #127,%a0
.L5310:
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618(%a0.w*2),%a0
	move.w %d3,(%a0)
	move.l %d0,%a0
	addq.l #1,%a0
	moveq #127,%d7
	cmp.l %a0,%d7
	jcc .L5311
	move.w #127,%a0
.L5311:
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618(%a0.w*2),%a0
	move.w %d1,(%a0)
	addq.l #2,%d0
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5371
	moveq #2,%d2
	jra .L5309
.L5368:
	move.l (%a2),%d0
	moveq #100,%d6
	add.l %d0,%d6
	move.l %d6,818(%a1)
	tst.b %d1
	jne .L5372
.L5240:
	move.l 8(%a5),%a1
	move.b 632(%a1),%d0
	cmp.b #16,%d0
	jhi .L5224
	tst.b %d0
	jne .L5241
	move.w %a0,%d0
	or.b 185(%a1),%d0
	btst #0,%d0
	jeq .L5246
	cmp.l %a4,%d2
	jhi .L5246
	move.l 8(%a5),%a4
	move.l 538(%a4),%a3
	move.b 264(%a3),%d2
	move.b #1,265(%a3)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a4
	jsr (%a4)
	cmp.b #1,%d2
	jhi .L5373
	move.l 8(%a5),-762(%a5)
.L5260:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5260
.L5381:
	move.l -762(%a5),8(%a5)
	jsr (%a4)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	jra .L5247
.L5283:
	move.l %a3,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5285
	lea (896,%a3),%a2
	lea (1776,%a3),%a6
	move.l 8(%a5),-762(%a5)
.L5286:
	tst.l (%a2)
	jeq .L5287
	cmp.b #1,12(%a2)
	jeq .L5319
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5319
.L5287:
	lea (110,%a2),%a2
	cmp.l %a6,%a2
	jne .L5286
	move.l -762(%a5),8(%a5)
	move.b 2245(%a3),%d1
	cmp.b #7,%d1
	jhi .L5285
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
	jeq .L5374
.L5320:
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
	jeq .L5375
.L5289:
	or.w #32,%d0
	move.b %d6,%d7
	and.w #255,%d7
	move.w %d7,-762(%a5)
	cmp.b #16,%d2
	jls .L5291
.L5224:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5234:
	move.l 8(%a5),%a4
	cmp.w #-1,528(%a4)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d0
	move.w %d0,%a0
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jne .L5376
.L5316:
	moveq #1,%d0
	move.b %d0,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d3
	move.b 517(%a4),-754(%a5)
	move.l (%a2),%a4
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jne .L5239
	jra .L5368
.L5230:
	clr.l %d0
	move.b %d2,%d0
	jra .L5237
.L5371:
	moveq #4,%d1
	subq.l #8,%d4
	jne .L5308
	move.l -762(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+216
	move.w %d1,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+218
.L5307:
	movem.l -808(%a5),#23804
	unlk %a5
	rts
.L5241:
	cmp.l %a4,%d2
	jhi .L5251
	move.l 8(%a5),%a2
	move.l 574(%a2),%a4
	lea (-368,%a5),%a3
	move.l %a3,%a2
	lea (60,%a3),%a1
	move.l %a3,%a0
	move.l 8(%a5),-762(%a5)
.L5252:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5252
	move.l -762(%a5),8(%a5)
	move.l 2248(%a4),%d2
	move.l %d2,-(%sp)
	move.l %a4,-(%sp)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747,%a6
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d6
	sub.l %d2,%d6
	move.l %d6,-752(%a5)
	cmp.l %d2,%d0
	jls .L5282
	move.l -752(%a5),%a1
	moveq #6,%d1
	cmp.l %a1,%d1
	jcc .L5275
	move.w #6,%a1
.L5275:
	moveq #39,%d6
	cmp.l %d2,%d6
	jcs .L5317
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
.L5277:
	moveq #39,%d7
	cmp.l %d2,%d7
	jcs .L5278
	move.w (%a0),%d4
	move.w 2(%a0),%d7
	clr.l %d0
	move.w %d4,%d0
	clr.l %d1
	move.w %d7,%d1
	cmp.w %d4,%d7
	jcs .L5279
	cmp.w #2000,%d7
	jhi .L5279
	sub.l %d0,%d1
	add.l %a4,%d0
	cmp.l %a1,%d2
	jeq .L5377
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
	jne .L5277
	move.l -766(%a5),8(%a5)
.L5282:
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
	jcs .L5378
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5247
.L5323:
	sub.l %a2,%a2
	jra .L5293
.L5322:
	sub.l %a6,%a6
	jra .L5292
.L5370:
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747,%a6
	move.l 8(%a5),-762(%a5)
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5324
.L5379:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5236
	ext.l %d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.b 2004(%a3,%d0.l),%d0
	and.w #255,%d0
.L5301:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5362
.L5365:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5379
.L5324:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5365
	jra .L5362
.L5251:
	move.l 8(%a5),%a4
	move.l 538(%a4),%d1
	move.l 814(%a4),%d0
	moveq #80,%d2
	cmp.l %d0,%d2
	jcs .L5253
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5247
.L5321:
	clr.w -762(%a5)
	jra .L5291
.L5367:
	move.w 522(%a4),%d0
	cmp.w 598(%a4),%d0
	jne .L5221
	cmp.l 524(%a4),%a3
	jcs .L5222
	jra .L5221
.L5233:
	move.l 8(%a5),%a4
	move.l 574(%a4),%a3
	move.l 2248(%a3),%d0
	clr.l %d3
	move.b 517(%a4),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5314
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5236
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
	jra .L5237
.L5246:
	move.l 8(%a5),%a1
	move.b 148(%a1),%d0
	cmp.b #3,%d0
	jhi .L5224
	tst.b %d0
	jne .L5255
	move.l 8(%a5),%a0
	clr.l %d0
	move.w 528(%a0),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	lea (-84,%a5),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5256:
	cmp.l %a4,%d2
	jhi .L5261
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5253
	tst.l %d0
	jne .L5264
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5264
	lea (646,%a2),%a6
.L5261:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a2
	move.l 558(%a2),%a4
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a2),%d0
	jcc .L5265
	lea (-696,%a5),%a2
	clr.l %d2
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a3
	move.l 8(%a5),-762(%a5)
.L5266:
	clr.l %d0
	move.b 1(%a4),%d0
	cmp.l %d2,%d0
	jhi .L5267
	moveq #1,%d0
	clr.l %d1
.L5268:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d2
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d2,%d0
	jne .L5266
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
	jhi .L5224
	move.l %d1,%d0
	jne .L5269
	moveq #1,%d0
.L5269:
	subq.l #1,%d0
	move.l 8(%a5),%a4
	move.l 642(%a4),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5270
	move.l %a0,%d0
.L5270:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5380
	move.l 8(%a5),%a4
	move.l 538(%a4),%a1
	move.l -88(%a5),%a0
	moveq #80,%d2
	cmp.l %a0,%d2
	jcs .L5253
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
	jsr f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5247
.L5267:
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
	jra .L5268
.L5317:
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
	jra .L5277
.L5255:
	lea (-84,%a5),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5256
.L5314:
	clr.l %d0
	jra .L5237
.L5264:
	move.l %a3,%a6
	jra .L5261
.L5373:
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
	jeq .L5259
	move.l 12(%a3),%d2
	clr.l %d3
	move.l 8(%a5),-762(%a5)
.L5258:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d6,%d2
	cmp.l %a6,%d3
	jne .L5258
	move.l -762(%a5),8(%a5)
.L5259:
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
	jne .L5260
	jra .L5381
.L5319:
	move.l -762(%a5),8(%a5)
	move.w #4,%a0
	jra .L5284
.L5279:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_42_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5278:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5369:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5236:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5378:
	pea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5380:
	pea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5265:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5377:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_43_llvm_11170963209481967747
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5253:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-484
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5383:
	lea (608,%a2),%a6
	move.l %a6,-476(%a5)
	move.w #20000,%d4
	clr.b %d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,%a3
	sub.l %a4,%a4
	move.l %d6,-212(%a5)
	move.l %a2,%d7
.L5385:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
.L5386:
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jls .L5387
	tst.w %d6
	jne .L5392
.L5388:
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5387
.L5397:
	move.l %a6,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %a6,%d2
	jeq .L5705
	move.l 110(%a2),%d0
	cmp.l %a4,%d0
	jls .L5952
	lea (110,%a2),%a2
	move.l %a6,-212(%a5)
	move.l %d1,%a6
.L5392:
	moveq #7,%d1
	cmp.l -212(%a5),%d1
	jcs .L5389
	move.w -210(%a5),%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	add.l %d1,%d1
	move.l %d7,%a0
.L5394:
	cmp.l 896(%a0,%d1.l),%d0
	jcc .L5953
	move.l %a0,%d7
	moveq #1,%d6
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5397
.L5387:
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5386
.L5955:
	move.l -212(%a5),%a6
	tst.w %d6
	jne .L5395
	sub.l %a4,%a4
	tst.b %d3
	jne .L5954
.L5916:
	move.l %d7,%a2
.L5400:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5952:
	move.l %a6,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %a6,%d6
	jeq .L5708
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %a6,-212(%a5)
	move.l %d1,%a6
	cmp.l %a4,%d0
	jhi .L5392
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5386
	jra .L5955
.L5953:
	addq.l #1,%a6
	moveq #8,%d5
	cmp.l %a6,%d5
	jeq .L5707
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jhi .L5394
	move.l %a0,%d7
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5386
	jra .L5955
.L5954:
	clr.b %d3
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5386
.L5705:
	move.w #7,%a6
	moveq #1,%d6
.L5398:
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
	jne .L5956
	btst #0,%d0
	jne .L5916
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5957
.L5697:
	move.l -444(%a5),%a6
	clr.l 96(%a6)
.L5410:
	tst.w %d4
	jeq .L5916
	moveq #1,%d3
.L5384:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5386
.L5708:
	move.l %a6,-212(%a5)
	moveq #1,%d6
.L5395:
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5398
.L5958:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5707:
	move.l %a0,%d7
	move.l -212(%a5),%a6
	moveq #1,%d6
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5398
	jra .L5958
.L5957:
	move.l %d7,%a0
	st 2247(%a0)
	move.l -444(%a5),%a6
	clr.l 96(%a6)
	jra .L5410
.L5956:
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
.L5402:
	move.b 105(%a4),%d6
	move.b %d5,%d3
	tst.b %d6
	jne .L5913
	tst.b %d5
	jne .L5400
	tst.w %d7
	jeq .L5959
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d4
	subq.l #1,%d4
	move.l %d4,-460(%a5)
	cmp.b #24,%d2
	jhi .L5960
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
	move.w .L5418(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5418:
	.word .L5423-.L5418
	.word .L5422-.L5418
	.word .L5421-.L5418
	.word .L5420-.L5418
	.word .L5419-.L5418
	.word .L5417-.L5418
.L5419:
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
	jhi .L5961
	not.w %d1
	moveq #15,%d4
	asr.w %d4,%d1
	add.w #-32768,%d1
	move.w %d1,-454(%a5)
.L5447:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5448
	not.w %d0
	moveq #15,%d5
	asr.w %d5,%d0
	add.w #-32768,%d0
	move.w %d0,-468(%a5)
.L5449:
	move.b -29(%a5),%d4
.L5446:
	cmp.b #7,-469(%a5)
	jhi .L5435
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
	jeq .L5962
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5464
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
.L5439:
.L5436:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
.L5913:
	move.l -216(%a5),%a4
	move.w %d7,%d4
	move.l %a2,%d7
.L5403:
	tst.b %d3
	jne .L5916
	move.l -444(%a5),%a6
	tst.b 107(%a6)
	jne .L5410
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jne .L5697
	jra .L5957
.L5420:
	and.l #65535,%d4
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d4,%a1
	addq.l #1,%a1
	cmp.l %d0,%d4
	jcc .L5431
	move.b (%a0,%d4.l),-469(%a5)
	move.l %d4,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5431
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d4
	move.l %d4,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5431
	move.b (%a0,%d1.l),%d4
	pea -136(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d5
	move.w %d5,-454(%a5)
	move.w %d0,-468(%a5)
	addq.l #4,%sp
	jra .L5446
.L5421:
	move.w 10(%a2),%d4
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-468(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5963
	move.w 12(%a2),-456(%a5)
	cmp.w #-1,-456(%a5)
	jeq .L5443
	move.w -456(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5443
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5729
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-228(%a5)
	clr.l -224(%a5)
	move.l -228(%a5),%d4
	or.l -224(%a5),%d4
	jeq .L5928
.L5661:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5925
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5925
.L5698:
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5975:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5422:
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
	jeq .L5964
	tst.b %d0
	jne .L5965
.L5440:
	move.b %d2,%d4
	subq.b #1,%d4
	move.b 107(%a4),%d2
	cmp.b %d4,%d2
	jls .L5924
	move.b %d4,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-308(%a5)
	clr.l -304(%a5)
	move.l -308(%a5),%d1
	or.l -304(%a5),%d1
	jeq .L5732
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5732
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcc .L5698
.L5732:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d4,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5417:
	move.b %d4,-469(%a5)
	move.w %d4,%d1
	and.w #255,%d1
	cmp.b #7,%d4
	jhi .L5435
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
	jeq .L5966
	cmp.b 2246(%a2),%d6
	jne .L5712
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5967
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-364(%a5)
	clr.l -360(%a5)
	move.l -364(%a5),%d1
	or.l -360(%a5),%d1
	jne .L5715
	move.b %d4,2245(%a2)
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
.L5925:
	move.b 107(%a4),%d2
.L5924:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5423:
	tst.w %d4
	jne .L5968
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
	jeq .L5436
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %a0,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5436
	move.l %a1,%d1
	bfextu %d1{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5436
	clr.w 2252(%a2)
.L5938:
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5965:
	bfextu %d0{#16:#8},%d4
	move.b %d4,-465(%a5)
	cmp.b #2,108(%a4)
	seq %d1
	neg.b %d1
	move.b %d0,-472(%a5)
	cmp.b #16,%d0
	jls .L5441
	move.b #16,-472(%a5)
.L5441:
	clr.l %d4
	and.l #255,%d1
	move.l %d1,-456(%a5)
.L5442:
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
	jeq .L5615
	move.b -465(%a5),%d0
	add.b %d6,%d0
	bfextu %d0{#24:#5},%d1
	move.l %d1,%a0
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.b 2160(%a2,%a0.l),%d1
	jeq .L5615
.L5622:
	addq.b #1,%d6
	cmp.b -472(%a5),%d6
	jeq .L5623
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	jra .L5442
.L5615:
	move.w -154(%a5),%d0
	jne .L5969
.L5621:
	moveq #15,%d3
	cmp.l %d4,%d3
	jcs .L5625
	move.b %d6,2196(%a2,%d4.l)
	addq.l #1,%d4
	jra .L5622
.L5969:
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
	jne .L5621
	jra .L5622
.L5963:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d2,%d0
	jcc .L5729
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d6
	and.l #65536,%d6
	move.l %d6,-260(%a5)
	clr.l -256(%a5)
	move.l -260(%a5),%d1
	or.l -256(%a5),%d1
	jne .L5661
.L5928:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
.L5977:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5962:
	cmp.b 2246(%a2),%d6
	jne .L5711
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5918
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-372(%a5)
	clr.l -368(%a5)
	move.l -372(%a5),%d3
	or.l -368(%a5),%d3
	jeq .L5918
	clr.b %d3
	move.b %d6,-435(%a5)
	move.b %d4,-429(%a5)
	move.b %d6,-430(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d0
.L5470:
	move.l %a0,%d1
	move.l %a1,%d2
	move.w %a0,%d2
	swap %d2
	cmp.l 96(%a4),%d2
	jne .L5475
	move.l %a1,%d2
	bfextu %d2{#16:#8},%d1
	cmp.l -460(%a5),%d1
	jcs .L5475
	clr.w 2252(%a2)
.L5475:
	tst.b %d0
	jne .L5473
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
.L5477:
	tst.b %d3
	jeq .L5925
.L5478:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
.L5479:
	cmp.l %d3,%d2
	jeq .L5480
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5480
	move.l -472(%a5),%a6
	cmp.b #2,12(%a6)
	jeq .L5970
.L5480:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5479
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5971
.L5483:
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
	jne .L5718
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
.L5485:
	tst.l (%a0)
	jeq .L5972
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5485
	tst.b 2342(%a2)
	jne .L5486
	move.b #2,2342(%a2)
.L5486:
	clr.l %d0
.L5488:
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #7,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5980:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5970:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5480
.L5971:
	move.l -464(%a5),%a6
	move.b #3,908(%a6)
	jra .L5483
.L5711:
	move.b %d6,-430(%a5)
	moveq #1,%d3
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5459
.L5460:
	move.b -449(%a5),%d5
	btst #2,%d5
	jne .L5462
	move.l -464(%a5),%a0
	or.b #4,802(%a0,%a6.l)
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5462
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
	jne .L5402
	jra .L5913
.L5459:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5460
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
	jne .L5402
	jra .L5913
.L5462:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5465
	tst.b %d3
	jne .L5973
.L5919:
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
.L5974:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
	jra .L5479
.L5973:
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
	jra .L5974
.L5448:
	lsl.w #4,%d0
	move.w %d0,-468(%a5)
	move.b -29(%a5),%d4
	jra .L5446
.L5961:
	lsl.w #4,%d1
	move.w %d1,-454(%a5)
	jra .L5447
.L5464:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d1
	and.l #65536,%d1
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d2
	or.l -384(%a5),%d2
	jne .L5713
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
	jra .L5924
.L5968:
	move.l 2324(%a2),%a6
	move.l 2328(%a2),-468(%a5)
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-480(%a5)
	move.l %a6,-148(%a5)
	move.l -468(%a5),-144(%a5)
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.l -480(%a5),%d6
	move.b (%a6,%d6.l),-452(%a5)
	cmp.b #31,-452(%a5)
	jls .L5490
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
	jeq .L5924
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5924
	bfextu %d5{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5924
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5975
.L5918:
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
	jra .L5924
.L5718:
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
	jra .L5485
.L5443:
	move.b 14(%a2),%d6
	move.w %d4,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5627
	move.b 2245(%a2),-452(%a5)
	cmp.b #7,-452(%a5)
	jhi .L5628
	move.w %d4,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5629
	clr.w -424(%a5)
	clr.w -440(%a5)
.L5630:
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
	jeq .L5632
	move.w 60(%a6),%d0
	move.b 15(%a2),%d1
	move.w %d1,%a0
	cmp.w 2(%a2),%d0
	jne .L5633
	move.w 62(%a6),%d1
	cmp.w 4(%a2),%d1
	jeq .L5976
.L5633:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5638
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5436
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-244(%a5)
	clr.l -240(%a5)
	move.l -244(%a5),%d4
	or.l -240(%a5),%d4
	jne .L5661
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
	jra .L5977
.L5976:
	move.w -424(%a5),%d3
	cmp.w 6(%a2),%d3
	jne .L5636
	move.w -440(%a5),%d5
	cmp.w 8(%a2),%d5
	jne .L5636
.L5634:
	move.w #512,%d5
	cmp.w %a1,%d5
	jeq .L5978
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5660
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-268(%a5)
	clr.l -264(%a5)
	move.l -268(%a5),%d5
	or.l -264(%a5),%d5
	jne .L5655
.L5660:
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
	jne .L5663
	bfextu %d0{#16:#8},%d5
	cmp.w #255,%d4
	jhi .L5676
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5676
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d4,%d0
	jhi .L5676
	move.b %d4,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5676
	cmp.w #63,%d4
	jhi .L5671
	move.l -476(%a5),%a6
	move.l -468(%a5),%d0
	btst #0,(%a6,%d0.l)
	jeq .L5979
.L5676:
	cmp.b #-1,%d6
	jeq .L5910
.L5922:
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5675:
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5923:
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	bfextu %d0{#0:#16},%d1
.L5690:
	btst #0,%d1
	jne .L5731
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5925
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5431
	cmp.l %d0,%d2
	jls .L5431
	move.l -452(%a5),%a6
	move.b (%a6,%d0.l),%d0
	jeq .L5925
	move.l -452(%a5),%a6
	move.b (%a6,%d3.l),%d1
	clr.l %d4
	move.b %d1,%d4
	jmi .L5694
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
	jls .L5560
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5560
	move.l -452(%a5),%a6
	clr.w %d0
	move.b (%a6,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a6,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5678:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5926:
	move.l %d0,-(%sp)
.L5933:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
.L5998:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5964:
	move.b -449(%a5),%d2
	or.b #4,%d2
	move.l -404(%a5),%a6
	move.b %d2,2(%a6)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5933
.L5712:
	move.b -429(%a5),%d4
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5460
	jra .L5459
.L5966:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5469
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5729:
	clr.b %d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5713:
	move.b %d6,-435(%a5)
	jra .L5470
.L5967:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5490:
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
	move.w .L5495(%pc,%a1.l*2),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5495:
	.word .L5493-.L5495
	.word .L5522-.L5495
	.word .L5521-.L5495
	.word .L5521-.L5495
	.word .L5520-.L5495
	.word .L5519-.L5495
	.word .L5518-.L5495
	.word .L5517-.L5495
	.word .L5516-.L5495
	.word .L5515-.L5495
	.word .L5514-.L5495
	.word .L5513-.L5495
	.word .L5513-.L5495
	.word .L5512-.L5495
	.word .L5511-.L5495
	.word .L5510-.L5495
	.word .L5509-.L5495
	.word .L5508-.L5495
	.word .L5508-.L5495
	.word .L5507-.L5495
	.word .L5506-.L5495
	.word .L5505-.L5495
	.word .L5504-.L5495
	.word .L5503-.L5495
	.word .L5502-.L5495
	.word .L5501-.L5495
	.word .L5500-.L5495
	.word .L5499-.L5495
	.word .L5498-.L5495
	.word .L5497-.L5495
	.word .L5496-.L5495
	.word .L5494-.L5495
.L5465:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-356(%a5)
	clr.l -352(%a5)
	move.l -356(%a5),%d5
	or.l -352(%a5),%d5
	jne .L5716
	tst.b %d3
	jeq .L5919
	move.b -430(%a5),-435(%a5)
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
.L5473:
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
	jne .L5478
	jra .L5925
.L5972:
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
	jra .L5980
.L5959:
	move.l -448(%a5),%d4
	tst.b 2342(%a2)
	jne .L5412
	move.b #1,2342(%a2)
.L5412:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5400
	tst.b 107(%a4)
	jne .L5400
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5696
	clr.l 96(%a4)
.L5981:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5696:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5981
.L5469:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-380(%a5)
	clr.l -376(%a5)
	move.l -380(%a5),%d1
	or.l -376(%a5),%d1
	jeq .L5471
	move.b -418(%a5),%d4
	move.w -426(%a5),-468(%a5)
	move.w -428(%a5),-454(%a5)
	clr.b %d0
	jra .L5470
.L5623:
	tst.l %d4
	jeq .L5440
	move.b %d4,2249(%a2)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #6,904(%a6)
	move.b 107(%a4),%d2
	jra .L5924
.L5632:
	move.l -468(%a5),-(%sp)
	move.l -404(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5639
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
	jeq .L5982
	move.l -166(%a5),%a0
	move.l -480(%a5),%a6
	move.w (%a6),%d0
	cmp.w #2,%d0
	jeq .L5727
	btst #0,13(%a6)
	jne .L5983
	move.l -480(%a5),%a6
	btst #0,7(%a6)
	jeq .L5659
	move.w 8(%a6),%d0
	move.w 10(%a6),%d1
.L5658:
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
.L5656:
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
.L5931:
	move.b -452(%a5),904(%a6)
.L5936:
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6011:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5627:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5662
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-236(%a5)
	clr.l -232(%a5)
	move.l -236(%a5),%d0
	or.l -232(%a5),%d0
	jeq .L5662
.L5655:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5660
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5660
	clr.w 2252(%a2)
	jra .L5660
.L5662:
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
	jeq .L5703
.L5663:
	cmp.b #-1,%d6
	jeq .L5984
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	clr.l %d3
	move.b %d6,%d3
	move.l %d3,-460(%a5)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5685:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5691
.L5731:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5926
.L5691:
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
	jra .L5923
.L5978:
	cmp.b -452(%a5),%d4
	jeq .L5646
	move.w %d4,%d5
	and.w #255,%d5
	cmp.b #7,%d4
	jhi .L5647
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
	jne .L5648
	cmp.w %a0,%d1
	jne .L5648
	move.l -480(%a5),%a6
	move.b 71(%a6),-469(%a5)
.L5653:
	move.l -480(%a5),%a6
	move.b -469(%a5),71(%a6)
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5654
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-300(%a5)
	clr.l -296(%a5)
	move.l -300(%a5),%d1
	or.l -296(%a5),%d1
	jne .L5655
.L5654:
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
	jne .L5663
.L5703:
	bfextu %d0{#16:#8},%d5
	cmp.b #-1,%d6
	jne .L5922
.L5910:
	cmp.b #-1,%d5
	jeq .L5985
	move.b %d5,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	jra .L5675
.L5716:
	move.b -430(%a5),-435(%a5)
	move.b %d3,%d0
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d3
	jra .L5470
.L5715:
	move.b -429(%a5),%d4
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	clr.b %d0
	jra .L5470
.L5984:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5986
	move.l -452(%a5),%a6
	move.b 1(%a6),%d6
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	tst.b %d6
	jne .L5911
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	clr.b %d6
	clr.l -460(%a5)
.L5988:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5731
	jra .L5691
.L5636:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5634
.L5638:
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
	jeq .L5987
	move.l -464(%a5),%a6
	move.l -472(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	jra .L5936
.L5629:
	move.w %d4,%d1
	and.w #255,%d1
	move.w %d4,%d0
	and.w #248,%d0
	jne .L5631
	and.l #65535,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.w 76(%a2,%d0.l),-424(%a5)
	move.w 78(%a2,%d0.l),-440(%a5)
	jra .L5630
.L5471:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	jra .L5924
.L5639:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5660
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-276(%a5)
	clr.l -272(%a5)
	move.l -276(%a5),%d0
	or.l -272(%a5),%d0
	jeq .L5660
	jra .L5655
.L5987:
	cmp.b #2,%d1
	jeq .L5632
	cmp.w %a1,%d5
	jls .L5632
	move.l -464(%a5),%a6
	move.l -484(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6002:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5982:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5660
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-284(%a5)
	clr.l -280(%a5)
	move.l -284(%a5),%d1
	or.l -280(%a5),%d1
	jeq .L5660
	jra .L5655
.L5911:
	and.l #255,%d6
	clr.l %d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5682:
	move.l %d3,-460(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5683
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5686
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
	jne .L5686
.L5683:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5682
	clr.l %d3
.L5687:
.L5688:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5689
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5687
	clr.b %d6
	clr.l -460(%a5)
	jra .L5988
.L5686:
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
	jne .L5731
	jra .L5691
.L5689:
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
	jne .L5731
	jra .L5691
.L5979:
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5676
	cmp.b #1,%d6
	jeq .L5673
	cmp.b #-1,%d6
	jne .L5922
	cmp.b #-1,%d5
	jeq .L5679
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
	jeq .L5679
	move.b %d5,%d6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5923
.L5496:
	lsl.l #2,%d1
	lea (%a4,%d1.l),%a1
	move.l -460(%a5),%d0
.L5548:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5598
	tst.b -1(%a1)
	jeq .L5599
.L5598:
	subq.l #4,%a1
	cmp.l %a4,%a1
	jeq .L5722
	subq.l #1,%d0
	jra .L5548
.L5599:
	move.l %d0,-460(%a5)
	cmp.b %d2,%d0
	jcc .L5938
	move.b %d0,%d2
.L5600:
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
	jeq .L5436
	move.l %a1,%d6
	bfextu %d6{#16:#8},%d4
	cmp.l %d4,%d1
	jhi .L5436
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jne .L5436
.L6005:
	clr.w 2252(%a2)
	jra .L5938
.L5722:
	move.b -469(%a5),%d2
	clr.l %d1
	jra .L5600
.L5497:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.b %d2
	jne .L5594
	clr.w 2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jeq .L5921
	tst.w 2238(%a2)
	jne .L5597
	move.w #16384,2238(%a2)
.L5597:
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
.L5595:
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5989:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5594:
	move.w #16384,2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jne .L5597
	move.w #16384,%d0
.L5921:
	move.l #2238,%d1
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5989
.L5500:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	tst.w 2252(%a2)
	jne .L5925
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
.L5930:
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
.L5990:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5501:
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
	jra .L5990
.L5498:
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
	jeq .L5991
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5591
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-400(%a5)
.L5592:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5593
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-398(%a5)
	move.w -406(%a5),%d1
.L5545:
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
.L5992:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5499:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b 2251(%a2),%d1
	jeq .L5925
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
	jra .L5930
.L5591:
	lsl.w #4,%d2
	move.w %d2,-400(%a5)
	jra .L5592
.L5991:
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
	jra .L5992
.L5504:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d3
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
.L5583:
	cmp.l -448(%a5),%d2
	jeq .L5584
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5584
	move.l -472(%a5),%a6
	cmp.b 10(%a6),%d3
	jeq .L5993
.L5584:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5583
	cmp.b 106(%a4),%d3
	jne .L5925
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L5990
.L5673:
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
	jne .L5675
.L5679:
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d4,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5926
.L5593:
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
	jra .L5992
.L5502:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5994
.L5587:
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
	jne .L5402
	jra .L5913
.L5503:
	cmp.l -468(%a5),%d6
	jcc .L5431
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
	jra .L5933
.L5994:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5587
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5996:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5506:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5995
.L5537:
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
.L6013:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5507:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.w %d0
	jne .L5536
	moveq #1,%d0
.L5536:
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
	jne .L5402
	jra .L5913
.L5505:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l %a2,%d1
	add.l #1776,%d1
	lea (896,%a2),%a0
.L5581:
	tst.l (%a0)
	jeq .L5582
	cmp.b 10(%a0),%d2
	jeq .L5925
.L5582:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5581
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
.L6004:
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5995:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5537
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5996
.L5993:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5584
.L5508:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5579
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
	jne .L5402
	jra .L5913
.L5509:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5431
	cmp.l -468(%a5),%d0
	jcc .L5431
	move.b (%a6,%d6.l),%d1
	move.b (%a6,%d0.l),%d2
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5578
	move.b %d2,1680(%a2,%d0.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5494:
	clr.b 107(%a4)
	move.l %a2,%d0
	add.l #1776,%d0
	lea (896,%a2),%a0
.L5549:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5549
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5601:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -476(%a5),%a0
	jne .L5601
	move.w 2238(%a2),2240(%a2)
	move.b #1,2244(%a2)
	clr.w 2252(%a2)
	pea 1792.w
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	jra .L5930
.L5516:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5431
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
	jhi .L5573
	and.l #255,%d2
	move.l %d0,1776(%a2,%d2.l*4)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5512:
	addq.w #8,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5933
.L5513:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d2
	clr.l %d3
	move.b %d2,%d3
	move.l -480(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-456(%a5)
	cmp.l -468(%a5),%a0
	jcc .L5431
	move.b (%a6,%a0.l),%d4
	clr.l %d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -454(%a5),%d0
	move.l -404(%a5),%a0
	move.w %d0,(%a0)
	tst.b %d2
	jlt .L5574
	lea 2032(%a2,%d3.l),%a1
	move.l %a1,-460(%a5)
	move.b (%a1),%d5
	cmp.b #11,-452(%a5)
	jeq .L5997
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
	jls .L5609
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5610
	moveq #1,%d0
.L5610:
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
	jeq .L5612
	cmp.b -452(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-469(%a5)
.L5612:
	move.l %d2,2216(%a2)
	move.l %d3,2220(%a2)
	add.b -469(%a5),%d0
.L5608:
	move.b %d0,%d1
	addq.b #1,%d1
	move.l -460(%a5),%a0
	move.b %d1,(%a0)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -456(%a5),%d0
	cmp.l -468(%a5),%d0
	jcc .L5560
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5560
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
	jra .L5998
.L5514:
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
	jne .L5999
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5515:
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
	jne .L5530
	move.w %d4,%d3
.L5530:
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
	jra .L5998
.L5999:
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
	jra .L5998
.L5609:
	tst.b %d4
	jne .L5613
	moveq #1,%d4
.L5613:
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
	jra .L5608
.L5997:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5608
	move.b %d5,%d0
	jra .L5608
.L5510:
	cmp.l -468(%a5),%d6
	jcc .L5431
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
	jra .L5998
.L5511:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d1
	jhi .L5577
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
	jne .L5402
	jra .L5913
.L5520:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5431
	cmp.l -468(%a5),%d0
	jcc .L5431
	move.b (%a6,%d6.l),%d2
	move.b (%a6,%d0.l),%d1
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d2
	jhi .L5557
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L6000
	move.b %d1,44(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L5518:
	cmp.l -468(%a5),%d6
	jcc .L5431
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
	jne .L5925
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5925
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
	jra .L5930
.L5519:
	move.l -480(%a5),%d1
	addq.l #2,%d1
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d6
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%d1
	jcc .L5431
	move.b (%a6,%d1.l),%d5
	cmp.l -468(%a5),%d0
	jcc .L5431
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
	jcc .L5560
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5560
	move.b (%a6,%d0.l),%d1
	move.b (%a6,%a0.l),%d0
	cmp.b #7,%d6
	jhi .L5562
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
	jeq .L6001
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
	jeq .L5925
	move.l -464(%a5),%a6
	move.l %d3,900(%a6)
	move.b %d6,904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6002
.L5522:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	clr.l %d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-424(%a5)
	jeq .L5552
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6003
.L5552:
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
	jra .L6004
.L5493:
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
	jeq .L5436
	bfextu %d1{#16:#8},%d4
	cmp.l -460(%a5),%d4
	jcs .L5436
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jeq .L6005
	jra .L5436
.L5985:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5923
.L5983:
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
	jra .L5656
.L5727:
	clr.w %d0
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
	jra .L5931
.L5659:
	btst #0,%d0
	jeq .L5727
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
	jra .L5656
.L5648:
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
	jlt .L6006
.L5650:
	tst.l %d1
	jlt .L6007
	move.l %d1,%a0
.L5651:
	cmp.l %d0,%a0
	jls .L5652
	bfextu %d1{#0:#1},%d1
	move.b %d1,-469(%a5)
	jra .L5653
.L6006:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5650
.L6007:
	sub.l %d5,%a0
	jra .L5651
.L5652:
	tst.l %a6
	jlt .L5653
	move.b #3,-469(%a5)
	jra .L5653
.L5646:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5654
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-252(%a5)
	clr.l -248(%a5)
	move.l -252(%a5),%d0
	or.l -248(%a5),%d0
	jne .L5655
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
	jne .L5663
	jra .L5703
.L5517:
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L6008
	tst.b %d0
	jeq .L5925
	and.l #255,%d0
	lea 1744(%a2,%d0.l),%a0
	move.l %a0,-472(%a5)
	lea (1744,%a2),%a0
	clr.l %d1
.L5569:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L6009
	addq.l #1,%a0
	cmp.l -472(%a5),%a0
	jne .L5569
	move.b 107(%a4),%d2
	jra .L5924
.L6003:
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5552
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
	jne .L5402
	jra .L5913
.L5521:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5431
	move.b (%a6,%d6.l),%d2
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%a0
	jcc .L5431
	move.b (%a6,%a0.l),%d3
	cmp.b #2,-452(%a5)
	jeq .L6010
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
	jeq .L5556
.L5555:
	cmp.b #7,%d2
	jhi .L5602
	clr.l %d4
	move.b %d2,%d4
	move.l %d4,%d0
	lsl.l #3,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	cmp.b #-1,86(%a2,%d0.l)
	jeq .L5556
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
	jeq .L5925
	move.l -464(%a5),%a6
	move.l -172(%a5),900(%a6)
	move.b %d2,904(%a6)
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6011
.L6001:
	move.l %d3,46(%a0)
	move.l -456(%a5),50(%a0)
	clr.w 54(%a0)
	move.w %d1,56(%a0)
	move.w #2,58(%a0)
	move.b 107(%a4),%d2
	jra .L5924
.L6000:
	move.b %d1,71(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L6009:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L6012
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
	jra .L6013
.L5556:
	tst.b 2342(%a2)
	jne .L5925
	move.b #3,2342(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5402
	jra .L5913
.L6010:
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
	jra .L5555
.L5602:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5562:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6012:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5557:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5647:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5671:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5579:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5574:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5960:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5389:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5628:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5573:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5625:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5631:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5431:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5578:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6008:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5577:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5435:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5986:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5560:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5694:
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
.L6015:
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
	jeq .L6048
	move.b (%a5),2245(%a2)
	move.l %d3,2216(%a2)
	move.l %d4,2220(%a2)
	moveq #2,%d0
	cmp.l %d2,%d0
	jcc .L6017
	move.b 2(%a5),%d0
	jne .L6049
	moveq #6,%d1
	cmp.l %d2,%d1
	jcc .L6050
	move.b 6(%a5),%d4
	jne .L6034
	moveq #13,%d0
	cmp.l %d2,%d0
	jcc .L6023
.L6033:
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
.L6053:
	move.b 6(%a5),%d4
	jeq .L6033
.L6034:
	and.l #255,%d4
	lea (608,%a2),%a3
	clr.l %d3
	lea (34,%sp),%a6
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object,%a4
.L6031:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d3,%d0
	jeq .L6051
	addq.l #1,%d3
	move.b 55(%sp),1072(%a3)
	move.b 56(%sp),%d1
	and.b #1,%d1
	move.b %d1,(%a3)
	addq.l #1,%a3
	cmp.l %d4,%d3
	jne .L6031
	moveq #13,%d0
	cmp.l %d2,%d0
	jcs .L6033
	jra .L6023
.L6049:
	and.l #255,%d0
	subq.l #1,%d0
	moveq #63,%d1
	cmp.l %d0,%d1
	jcs .L6052
.L6022:
	moveq #19,%d1
	cmp.l %d2,%d1
	jcc .L6023
	clr.l %d1
	move.b 18(%a5),%d1
	lsl.l #8,%d1
	or.b 19(%a5),%d1
	move.l %d1,%a0
	cmp.l %d2,%d1
	jhi .L6028
	lea (1776,%a2),%a1
	and.l #65535,%d0
	lsl.l #2,%d0
	lea 1780(%a2,%d0.l),%a3
.L6027:
	move.l %d2,%d0
	sub.l %a0,%d0
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L6028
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
	jeq .L6053
.L6026:
	clr.l %d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	move.l %a1,%a0
	sub.l %a2,%a0
	lea -1776(%a0,%d0.l),%a0
	cmp.l %d2,%a0
	jls .L6027
.L6028:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6052:
	moveq #63,%d0
	jra .L6022
.L6051:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6023:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6050:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6017:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6048:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6055:
	move.l 830(%a2),%d0
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d1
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
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-52
	movem.l #8240,-(%sp)
.L6058:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4disk
	clr.l -(%sp)
	move.l 8(%a5),%a2
	move.l 530(%a2),%a0
	move.l 24(%a0),-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCsiXKLB58cYu7_10amiga_game
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L6110
.L6059:
	move.l 8(%a5),%a2
	move.l 530(%a2),%a0
	move.l 24(%a0),-(%sp)
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L6060
	clr.l %d0
	move.b -25(%a5),%d0
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51(%d0.l*8),%a0
	move.l (%a0),-50(%a5)
	move.l 4(%a0),%a2
	move.l 8(%a5),%a3
	moveq #-1,%d2
	move.l %d2,818(%a3)
	clr.l 814(%a3)
	move.w #2,%a1
	moveq #12,%d1
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_5,%a0
	clr.l %d0
.L6061:
	tst.l %d1
	jne .L6111
.L6064:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L6067
	move.w #1,%a1
	move.l %a2,%d1
	move.l -50(%a5),%a0
	jeq .L6064
	jra .L6111
.L6060:
	move.l -24(%a5),-50(%a5)
	jeq .L6112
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
	jne .L6113
.L6069:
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
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L6067:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#3076
	unlk %a5
	rts
.L6110:
	clr.l -(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L6059
.L6111:
	add.l %a0,%d1
.L6065:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6066
	move.l 8(%a5),%a3
	move.b -1(%a0),734(%a3,%d0.l)
	move.l 814(%a3),%d0
	addq.l #1,%d0
	move.l %d0,814(%a3)
.L6066:
	cmp.l %d1,%a0
	jne .L6065
	jra .L6064
.L6112:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	moveq #12,%d1
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_5,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L6077:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6078
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6078:
	cmp.l %d1,%a0
	jne .L6077
.L6079:
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L6067
	move.w #1,%a1
	add.l %a0,%d1
	jra .L6077
.L6113:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L6069
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L6070
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a3
	cmp.b 3(%a3),%d1
	jcc .L6069
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L6072
	move.l -46(%a5),%a3
	cmp.b 5(%a3),%d0
	jcs .L6074
	cmp.b #-1,%d0
	jne .L6069
.L6074:
	move.b 2251(%a2),-50(%a5)
	cmp.b #-1,%d0
	jeq .L6075
	move.l #512,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6075:
	cmp.b #-1,-50(%a5)
	jeq .L6076
	move.l #256,%d2
	or.b -50(%a5),%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6076:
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
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_8,%a0
	clr.l %d0
.L6081:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6082
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6082:
	addq.l #1,%a0
	cmp.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_8+7,%a0
	jne .L6081
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#3076
	unlk %a5
	rts
.L6072:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6070:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6115:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	move.w .L6118(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L6118:
	.word .L6126-.L6118
	.word .L6125-.L6118
	.word .L6124-.L6118
	.word .L6123-.L6118
	.word .L6122-.L6118
	.word .L6121-.L6118
	.word .L6120-.L6118
	.word .L6119-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
	.word .L6114-.L6118
.L6125:
	btst #0,185(%a2)
	jeq .L6137
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6117:
.L6114:
	move.l (%sp)+,%a2
	rts
.L6119:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
.L6126:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin
.L6124:
	btst #0,185(%a2)
	jeq .L6138
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save
.L6123:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4load
.L6122:
	move.b 837(%a2),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	moveq #2,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
.L6121:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
.L6120:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
.L6137:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6114
.L6138:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-216
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.w 14(%a5),-182(%a5)
.L6140:
	moveq #3,%d0
	cmp.l 2328(%a4),%d0
	jcc .L6141
	move.l 2324(%a4),%a0
	move.b 3(%a0),%d0
	jeq .L6142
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
.L6144:
	move.w -182(%a5),%d2
	add.w %d2,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L6147
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -172(%a5),%d1
	jls .L6170
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L6147
	move.b #2,59(%a6)
.L6147:
	cmp.w #2,(%a6)
	jeq .L6174
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6245
.L6174:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jeq .L6246
.L6238:
.L6145:
	addq.l #1,-190(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -190(%a5),%d0
	jne .L6144
	pea g_anon_36683225439e53b7ed2c8edfda26a160_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6245:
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
	jne .L6247
	move.l #3840,-162(%a5)
	move.l #15360,%d2
.L6176:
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
	jle .L6177
	moveq #26,%d0
.L6177:
	muls.l %d2,%d0
	mulu.l #1374389535,%d1:%d0
	lsr.l #8,%d1
	muls.l -180(%a5),%d1
	move.l %d1,-210(%a5)
	move.w -38(%a5),%d0
	jeq .L6207
	move.w -32(%a5),%d1
	move.l -36(%a5),%d2
	add.l %d2,-210(%a5)
	move.w -46(%a5),%a1
	move.w -44(%a5),%d6
	move.w -42(%a5),-202(%a5)
	move.w -40(%a5),-200(%a5)
.L6182:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jhi .L6248
.L6205:
	sub.l %d2,-210(%a5)
	add.w -202(%a5),%a1
	move.w %a1,-14(%a5)
	add.w -200(%a5),%d6
	move.w %d6,-12(%a5)
	clr.w -38(%a5)
.L6207:
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6198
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
	jeq .L6181
	move.w -14(%a5),%d5
	move.w -12(%a5),%d7
	move.l %a2,-198(%a5)
	move.l %a6,-166(%a5)
.L6183:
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
	jne .L6211
	cmp.w %d7,%d6
	jne .L6211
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
.L6191:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L6191
	move.w %d3,-202(%a5)
	move.w %d4,-200(%a5)
	tst.l %d0
	jne .L6249
	clr.w -38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w %d3,-42(%a5)
	move.w %d4,-40(%a5)
.L6196:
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
	jhi .L6198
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
	jne .L6183
	move.l -166(%a5),%a6
.L6181:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6201
	move.b %d0,-3(%a5)
.L6201:
	move.w #2,-74(%a5)
.L6206:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6261:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jne .L6238
.L6246:
	move.l -170(%a5),%a4
.L6142:
	move.b 2250(%a4),%d5
	jeq .L6148
	and.l #255,%d5
	lea (682,%a4),%a2
	clr.l %d3
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -182(%a5),%d6
.L6149:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6250
	move.w %d6,%d1
.L6150:
	move.w (%a2),%d0
	jeq .L6166
.L6252:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L6167
	move.w %d0,%a0
.L6167:
	move.w %d0,%d2
	sub.w %a0,%d2
	move.w %d2,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6251
.L6168:
	tst.w %d2
	jeq .L6166
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6252
.L6166:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L6149
.L6148:
	move.l %a4,-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	clr.l %d2
	move.w -182(%a5),%d2
	lea (900,%a4),%a0
	move.l %a4,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L6151:
	cmp.b #1,5(%a0)
	jeq .L6253
.L6152:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6151
.L6255:
	move.w 2238(%a4),%d1
	move.w 2240(%a4),%a0
	cmp.w %a0,%d1
	jeq .L6161
	clr.l %d0
	move.w 2242(%a4),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6254
	cmp.w %a0,%d1
	jcc .L6156
.L6257:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6239
.L6158:
	move.w %a0,2238(%a4)
.L6161:
	btst #0,2244(%a4)
	jeq .L6162
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6163:
.L6170:
	add.w -182(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L6147
	cmp.w 56(%a6),%d1
	jcs .L6147
	move.b #2,59(%a6)
	jra .L6147
.L6251:
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6168
.L6253:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L6153
	clr.l %d0
	move.l %d0,(%a0)
.L6256:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6151
	jra .L6255
.L6153:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6256
.L6162:
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6247:
	clr.l %d2
	move.w %d0,%d2
	bfextu %d0{#16:#14},%d0
	move.l %d0,-162(%a5)
	jra .L6176
.L6156:
	cmp.w %d1,%d0
	jcc .L6158
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L6158
.L6239:
	move.w %d1,%a0
	move.w %a0,2238(%a4)
	jra .L6161
.L6254:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L6156
	jra .L6257
.L6211:
	tst.l %d3
	jlt .L6186
	tst.l %d4
	jlt .L6258
	cmp.l %d3,%d4
	jls .L6240
.L6188:
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
.L6263:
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
	jra .L6191
.L6258:
	move.l %a2,%d0
	sub.l -214(%a5),%d0
	cmp.l %d3,%d0
	jhi .L6188
.L6240:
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
	jra .L6191
.L6249:
	clr.l %d2
.L6195:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d2
	cmp.l %a0,%d1
	jcs .L6193
	add.l %d0,%d2
	sub.l %a0,%d1
.L6193:
	lsr.l #2,%d0
	jne .L6195
.L6194:
	move.w %d2,%d0
	move.w %d2,-38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w -202(%a5),-42(%a5)
	move.w -200(%a5),-40(%a5)
	tst.w %d2
	jeq .L6196
	move.l %a6,%a0
	move.l %a2,%d1
	move.l -198(%a5),%a2
	move.l -166(%a5),%a6
	cmp.b #1,-191(%a5)
	jls .L6259
	tst.l %d3
	jlt .L6260
.L6203:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
.L6265:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jls .L6205
.L6248:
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
	jra .L6261
.L6186:
	move.l %a6,%d0
	sub.l %a4,%d0
	tst.l %d4
	jlt .L6262
	cmp.l %d4,%d0
	jcs .L6188
.L6210:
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
	jra .L6191
.L6262:
	move.l %a2,%d1
	sub.l -214(%a5),%d1
	cmp.l %d0,%d1
	jls .L6210
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
	jra .L6263
.L6259:
	tst.l %d4
	jlt .L6264
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
.L6266:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
	jra .L6265
.L6260:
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
	jra .L6265
.L6264:
	move.l %d1,%d4
	sub.l -214(%a5),%d4
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
	jra .L6266
.L6198:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6250:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6141:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6268:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6270
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6271
	subq.w #2,%d0
	and.l #65535,%d0
	move.w .L6274(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6274:
	.word .L6278-.L6274
	.word .L6277-.L6274
	.word .L6276-.L6274
	.word .L6275-.L6274
	.word .L6273-.L6274
.L6273:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6304:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6481
.L6305:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6304
.L6270:
	clr.b %d0
.L6378:
.L6267:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6271:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6482
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6287:
	tst.l (%a2)
	jne .L6483
.L6288:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6287
	cmp.w #-1,-66(%a5)
	jeq .L6484
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6485
.L6321:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6324
.L6325:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6270
.L6323:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6270
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6270
.L6320:
	move.l %a3,%a2
	clr.l %d4
.L6326:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6327
	cmp.b #1,12(%a2)
	jeq .L6486
.L6327:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6326
	cmp.b #7,%d2
	jhi .L6487
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d0.l*2)
	tst.b -52(%a5)
	jne .L6330
	st -60(%a5)
.L6330:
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
.L6331:
	tst.l (%a3)
	jeq .L6488
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6331
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6270
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6267
.L6483:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6288
	clr.b %d0
	jra .L6267
.L6275:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6284
	tst.b %d0
	jeq .L6489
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
.L6295:
	move.l 4(%a2),%a1
	tst.l %a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	clr.l %d0
.L6296:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6490
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6296
.L6300:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6295
	clr.b %d2
.L6298:
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6301:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6302
	tst.b %d2
	jne .L6339
.L6340:
	btst #0,10(%a3)
	jne .L6386
	cmp.l -68(%a5),%a2
	jeq .L6346
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6302
	addq.l #1,%a2
	jra .L6340
.L6276:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6270
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6491
	cmp.b %d3,%d0
	jls .L6270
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
	jne .L6492
.L6335:
	moveq #7,%d5
	cmp.l %d4,%d5
	jcs .L6336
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
	jne .L6338
	clr.l %d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6338:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6497:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6277:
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
	jra .L6287
.L6278:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6279:
	tst.l (%a2)
	jne .L6493
.L6285:
	lea (110,%a2),%a2
	cmp.l %a2,%d3
	jne .L6279
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	clr.l %d3
.L6315:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6314
	cmp.b #1,12(%a3)
	jeq .L6494
.L6314:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6315
	cmp.b #7,%d2
	jhi .L6495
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
	jhi .L6496
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6375:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6376
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L6377:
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
	jeq .L6270
.L6474:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6497
.L6493:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6285
	clr.b %d0
	jra .L6267
.L6481:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6305
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6306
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
.L6308:
	move.l (%a2),%a3
	tst.l %a3
	jne .L6498
.L6311:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6308
.L6306:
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
.L6348:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6352
	cmp.w #-20537,%d3
	jhi .L6352
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6354:
	cmp.w #2,(%a0)
	jeq .L6355
	cmp.w #5,%d4
	jls .L6355
	moveq #5,%d4
.L6355:
	cmp.b #2,59(%a0)
	jeq .L6357
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6357
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6357
	move.w %d1,%d4
.L6357:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6354
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6284
	tst.b %d1
	jne .L6499
	move.w #800,%a1
.L6367:
	lea (%a2,%a1.l),%a0
.L6362:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6363
	cmp.b #1,9(%a0)
	jeq .L6500
.L6363:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6362
.L6366:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6368
	move.w 2242(%a4),%d1
	jeq .L6368
	cmp.w %a1,%d0
	jls .L6369
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6370:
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
	jls .L6368
	move.w %a0,%d4
.L6368:
	tst.w %d4
	jne .L6374
	moveq #1,%d4
.L6374:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6348
.L6352:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6338
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6338
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6338
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6497
.L6494:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6314
.L6496:
	lsl.w #4,%d4
	jra .L6375
.L6341:
	cmp.l (%a0),%d1
	jne .L6344
	move.w %a1,%d5
	tst.b %d5
	jne .L6501
.L6344:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6341
	cmp.l -68(%a5),%a2
	jeq .L6346
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6302
.L6347:
	move.l %a2,%d4
	move.l %d0,%a2
.L6339:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	clr.l %d0
	jra .L6341
.L6501:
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
	jeq .L6386
	move.l %a0,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6386
	cmp.l -68(%a5),%a2
	jeq .L6346
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6347
.L6302:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6485:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6321
.L6322:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6270
	cmp.w #-1,-44(%a5)
	jne .L6502
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	clr.l %d4
	jra .L6326
.L6324:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6325
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6270
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6323
.L6489:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6267
.L6486:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6327
.L6498:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6311
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6503
	jcc .L6311
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6504:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6308
	jra .L6306
.L6500:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6364
	moveq #50,%d1
.L6364:
	cmp.w %d4,%d1
	jcc .L6365
	move.w %d1,%d4
.L6365:
	cmp.w #1680,%a1
	jeq .L6366
	lea (%a2,%a1.l),%a0
	jra .L6362
.L6499:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6360:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6361
	move.w %a1,%d4
.L6361:
	cmp.l %a0,%d1
	jne .L6360
	move.w #800,%a1
	jra .L6367
.L6492:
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
	jra .L6335
.L6490:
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
	jeq .L6298
	move.l %a0,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6300
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6301
.L6346:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6270
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6497
.L6386:
	move.l %d4,%d0
	move.l %a2,%d4
.L6342:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6301
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6497
.L6484:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6270
	move.l %a3,%a2
	clr.l %d4
	jra .L6326
.L6376:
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
	jne .L6474
	jra .L6270
.L6482:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6287
.L6488:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6270
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6497
.L6369:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6370
.L6503:
	cmp.b -64(%a5),%d0
	jcc .L6311
	move.b %d0,-64(%a5)
	jra .L6504
.L6502:
	move.w -44(%a5),-66(%a5)
	jra .L6323
.L6487:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6491:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6336:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6284:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6495:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6506:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6507
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6512
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6512:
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
.L6509:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6507:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6514:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5order
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d6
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
	jeq .L6515
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6515:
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
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6520:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6728
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6729
.L6526:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6538
	cmp.b #2,%d1
	jne .L6730
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6731
	tst.b %d0
	jeq .L6560
	cmp.b #1,%d0
	jne .L6732
	cmp.b #68,%d1
	jhi .L6564
	cmp.b #66,%d1
	jhi .L6547
	cmp.b #55,%d1
	jeq .L6566
	cmp.b #64,%d1
	jne .L6519
.L6547:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6652
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row
.L6729:
	tst.b %d0
	jne .L6528
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6537
	tst.b %d1
	jeq .L6526
.L6528:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6519:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6728:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6519
	cmp.b #2,%d0
	jne .L6733
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6734
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6519
.L6530:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6535
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6519
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6730:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	moveq #24,%d1
	lsr.l %d1,%d0
	jne .L6542
	cmp.w #179,-38(%a5)
	jgt .L6542
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6547
	cmp.b #7,%d0
	jeq .L6548
	tst.b %d0
	jne .L6698
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6519
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6519
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6537
	tst.b %d0
	jne .L6624
	btst #0,184(%a2)
	jne .L6735
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6736
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6737
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6637:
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
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6752:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6733:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6519
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),%a0
	bfextu %d0{#8:#8},%d1
	add.l %a0,%d1
	move.l %d1,-34(%a5)
	move.l %a0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6644
	moveq #39,%d0
	cmp.l -34(%a5),%d0
	jcs .L6533
	move.w -32(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
	add.b #76,%d0
	jra .L6530
.L6538:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6698
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6556
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6556
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6641
	cmp.w #-1,%d0
	jeq .L6641
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6556:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6525:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6698:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6701
.L6645:
	moveq #7,%d0
.L6558:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6740:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6542:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6551
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6552
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6553
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6738
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6739
	tst.b %d0
	jeq .L6587
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6641
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6537
	tst.b %d0
	jeq .L6519
.L6641:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play9next_line
.L6739:
	tst.b %d0
	jne .L6645
.L6701:
	move.l -42(%a5),%a2
.L6718:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6740
.L6732:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6519
	and.l #255,%d1
	move.w .L6568(%pc,%d1.l*2),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6568:
	.word .L6566-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6567-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6567-.L6568
	.word .L6567-.L6568
	.word .L6569-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6519-.L6568
	.word .L6567-.L6568
.L6552:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6599
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6537
	tst.b %d0
	jne .L6599
	btst #0,184(%a2)
	jne .L6641
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	clr.l %d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6537
	cmp.l %d0,%d1
	jls .L6519
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6548:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5begin
.L6564:
	cmp.b #95,%d1
	jne .L6519
.L6565:
.L6567:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6718
.L6723:
	moveq #7,%d0
	jra .L6558
.L6566:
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
	jra f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow
.L6569:
	cmp.b #7,%d0
	jeq .L6519
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6723
	jra .L6718
.L6734:
	clr.b %d0
	jra .L6530
.L6560:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6519
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6570
	and.l #255,%d0
	move.w .L6572(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6572:
	.word .L6578-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6577-.L6572
	.word .L6570-.L6572
	.word .L6641-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6641-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6575-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6574-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6573-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6570-.L6572
	.word .L6571-.L6572
.L6570:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6519
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6537
	tst.b %d0
	jne .L6588
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play11choose_verb
.L6571:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
.L6573:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4load
.L6574:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4save
.L6575:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6741
.L6580:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6586
	btst #0,500(%a2)
	jeq .L6587
.L6586:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6576:
.L6583:
.L6741:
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
	jeq .L6580
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6587:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6577:
	move.l -42(%a5),%a2
	move.b 837(%a2),%d2
	and.b #1,%d2
	move.b %d2,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	tst.b %d2
	jeq .L6646
	lea g_anon_bca8e6422aee9ad1b99020a3defb132c_20_llvm_11170963209481967747,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
.L6584:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6585
	move.l -42(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6585:
	cmp.l %d1,%a0
	jne .L6584
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6578:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6731:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
.L6652:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row
.L6738:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6641
	tst.b 838(%a2)
	jne .L6641
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6537
	tst.b %d2
	jne .L6641
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6742
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play11choose_verb
.L6553:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6649
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6533
	move.w -26(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
.L6591:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6743
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6602
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6744
.L6609:
	cmp.w #3,%d1
	jgt .L6602
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6745
.L6610:
	cmp.w #3,%d1
	jgt .L6602
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6744:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6609
.L6745:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6610
.L6551:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6597
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6537
	tst.b %d0
	jne .L6597
	btst #0,184(%a2)
	jne .L6641
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6612
	moveq #16,%d0
.L6612:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6597:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6651
	clr.l %d0
.L6614:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6614
.L6613:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6746:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6599:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3end_llvm_11170963209481967747
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6519
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6746
.L6644:
	moveq #75,%d0
.L6532:
	jra .L6530
.L6743:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6603:
	cmp.b (%a0),%d0
	jeq .L6747
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6603
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6651:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6746
.L6602:
	cmp.b #-1,%d0
	jeq .L6519
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6714:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6753:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6649:
	st %d0
	jra .L6591
.L6624:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6519
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6519
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6748
.L6627:
	cmp.w #3,%d0
	jgt .L6519
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6749
.L6628:
	cmp.w #3,%d0
	jgt .L6519
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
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
.L6748:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6627
.L6749:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6628
.L6747:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6742:
	subq.l #2,%d0
	jne .L6519
	cmp.w #-1,-32(%a5)
	jeq .L6519
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6750
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6751
.L6618:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6751:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6619
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6618
.L6619:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6646:
	lea g_anon_bca8e6422aee9ad1b99020a3defb132c_21_llvm_11170963209481967747,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
	jra .L6584
.L6735:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6519
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6630:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6631
.L6634:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6519
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6634
.L6631:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6634
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_22,%a0
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_22+19,%d1
	clr.l %d0
.L6638:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6639
	move.l -42(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6639:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6638
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6737:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6752
.L6588:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6714
.L6736:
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
	jra .L6753
.L6750:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6537:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6535:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6533:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5press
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
	link.w %a5,#-3548
	movem.l #16186,-(%sp)
	move.l 8(%a5),%d2
.L6755:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6756:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6756
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618,%a0
	clr.l %d1
.L6757:
	move.w %d1,-3472(%a5)
	move.w -3472(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6757
	moveq #4,%d5
	move.l %d5,-3426(%a5)
	move.l %a5,%d0
	add.l #-3426,%d0
	lea g_anon_1b642d10b30f146ce396de6f0dfa267d_5,%a1
	clr.l %d0
	move.l -3426(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d6
	move.l %d6,-3430(%a5)
	move.l %a5,%d0
	add.l #-3430,%d0
	move.l #131074,%d1
	move.l -3430(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d3
	moveq #4,%d7
	move.l %d7,-3434(%a5)
	move.l %a5,%d0
	add.l #-3434,%d0
	move.l -3434(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6758
.L6759:
	cmp.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6760
	cmp.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6758
.L6760:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6758
	move.l %d0,%a0
	jra .L6759
.L6758:
	move.l %d3,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3494(%a5)
	btst #1,15(%a1)
	jne .L6761
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6762
.L6763:
	tst.l %a1
	jne .L6766
	move.l %a0,%a1
.L6764:
.L6765:
	move.l (%a0),%a0
	tst.l %a0
	jeq .L6762
.L6766:
	move.l 4(%a0),%d5
	cmp.l 4(%a1),%d5
	jls .L6765
	move.l %a0,%a1
	jra .L6765
.L6762:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L7041
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3498(%a5)
	moveq #4,%d4
	move.l %d4,-3438(%a5)
	move.l %a5,%d0
	add.l #-3438,%d0
	move.l %d5,%d0
	move.l -3438(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jeq .L6761
.L6768:
	and.w #65528,%d3
	tst.l -3498(%a5)
	jeq .L6769
	add.l #-12288,%d3
	move.l %d3,-3494(%a5)
.L6769:
	moveq #4,%d3
	move.l %d3,-3442(%a5)
	move.l %a5,%d0
	add.l #-3442,%d0
	move.l -3494(%a5),%d0
	moveq #2,%d1
	move.l -3442(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3502(%a5)
	tst.l -3498(%a5)
	jne .L6770
	moveq #4,%d1
	move.l %d1,-3446(%a5)
	move.l %a5,%d0
	add.l #-3446,%d0
	moveq #2,%d1
	swap %d1
	move.l -3446(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	and.w #65528,%d0
	cmp.l #12288,%d0
	jcs .L7042
	add.l #-12288,%d0
	move.l %d0,-3498(%a5)
	moveq #4,%d0
	move.l %d0,-3450(%a5)
	move.l %a5,%d0
	add.l #-3450,%d0
	move.l -3498(%a5),%d0
	clr.l %d1
	move.l -3450(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
.L6770:
	moveq #4,%d4
	move.l %d4,-3454(%a5)
	move.l %a5,%d0
	add.l #-3454,%d0
	moveq #5,%d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time6SERVER,%a1
	move.l -3454(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input8COUNTERS_0
	moveq #4,%d5
	move.l %d5,-3462(%a5)
	move.l %a5,%d0
	add.l #-3462,%d0
	moveq #-1,%d0
	move.l -3462(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT+15
	moveq #4,%d6
	move.l %d6,-3466(%a5)
	move.l %a5,%d0
	add.l #-3466,%d0
	sub.l %a1,%a1
	move.l -3466(%a5),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT+16
	move.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT+24,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT+20
	move.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT+20,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT+28
	move.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST+14
	moveq #4,%d7
	move.l %d7,-3470(%a5)
	move.l %a5,%d0
	add.l #-3470,%d0
	lea g_anon_1b642d10b30f146ce396de6f0dfa267d_8,%a0
	clr.l %d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST,%a1
	clr.l %d1
	move.l -3470(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6772
	move.w #9,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST+28
	move.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7HANDLER,g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST+40
	moveq #4,%d3
	move.l %d3,-3458(%a5)
	move.l %a5,%d0
	add.l #-3458,%d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST,%a1
	move.l -3458(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6772:
	tst.l -3502(%a5)
	jeq .L6911
	move.l -3502(%a5),-3310(%a5)
	move.l -3494(%a5),-3306(%a5)
	move.l %a4,-3298(%a5)
	move.l -3498(%a5),-3294(%a5)
	move.l %d2,-3286(%a5)
	cmp.l #12287,-3494(%a5)
	jls .L6911
	move.l -3502(%a5),%d5
	add.l #6144,%d5
	move.l %d5,-3484(%a5)
	move.l #12288,-3302(%a5)
	pea 2.w
	move.l -3502(%a5),-(%sp)
	pea 4.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jne .L6911
	cmp.l #1023,-3498(%a5)
	jls .L6911
	move.l #1024,-3290(%a5)
	tst.l %a4
	jeq .L6911
	pea 1024.w
	move.l -3502(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr memcpy
	clr.l %d0
	move.b (%a4),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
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
	jne .L6911
	clr.l %d0
	move.b 4(%a4),%d0
	lsl.l #8,%d0
	or.b 5(%a4),%d0
	cmp.w #3,%d0
	jne .L6911
	cmp.b #63,9(%a4)
	jhi .L6911
	move.b 7(%a4),-3489(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes
	move.l %d0,-3480(%a5)
	lea (-840,%a5),%a0
	move.l %a0,-3506(%a5)
	move.l %a0,-3530(%a5)
	lea (63,%a0),%a1
	move.l %a1,-3510(%a5)
	addq.l #4,%sp
	clr.l -3542(%a5)
	clr.l -3538(%a5)
	move.l #-3220,%d2
	add.l %a5,%d2
	move.l %d2,-3534(%a5)
.L6774:
	move.l -3538(%a5),%d3
	clr.l %d4
	move.b 9(%a4),%d4
	cmp.l %d4,%d3
	jcc .L6775
	move.l %d3,%d4
.L6775:
	tst.l %d4
	jne .L7043
.L6778:
	move.l -3530(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3530(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3538(%a5)
	move.l -3542(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3542(%a5)
	move.l -3510(%a5),%a0
	cmp.l -3530(%a5),%a0
	jne .L6774
.L7045:
	move.w #2,-1810(%a5)
	clr.b -1807(%a5)
	move.b #1,-1738(%a5)
	move.b -3489(%a5),-1737(%a5)
	move.l -3480(%a5),-1736(%a5)
	move.l %a4,-1732(%a5)
	move.l #1024,-1728(%a5)
	move.l -3502(%a5),-1724(%a5)
	move.l -3484(%a5),-1720(%a5)
	move.b -3489(%a5),-1716(%a5)
	pea 252.w
	clr.l -(%sp)
	pea -1712(%a5)
	jsr memset
	pea 63.w
	clr.l -(%sp)
	pea -1455(%a5)
	jsr memset
	pea 63.w
	move.l -3506(%a5),-(%sp)
	pea -1392(%a5)
	jsr memcpy
	clr.w -1816(%a5)
	clr.b -1714(%a5)
	clr.l -1460(%a5)
	move.b #1,-1456(%a5)
	lea (32,%sp),%sp
	clr.l (%sp)
	clr.l -(%sp)
	pea 3.w
	move.l %a5,%d5
	add.l #-3310,%d5
	move.l %d5,-(%sp)
	pea -1816(%a5)
	pea -3376(%a5)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4need,%a4
	jsr (%a4)
	move.l -3376(%a5),%d2
	lea (24,%sp),%sp
	jeq .L6911
	move.l -3372(%a5),%d7
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	move.l %d5,-(%sp)
	pea -1816(%a5)
	pea -3384(%a5)
	jsr (%a4)
	move.l -3384(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L6911
	move.l -3306(%a5),%d4
	move.l -3302(%a5),%d3
	move.l %d4,%d0
	sub.l %d3,%d0
	cmp.l #14399,%d0
	jhi .L7044
.L6773:
.L6910:
.L6911:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6761:
	clr.l -3498(%a5)
	sub.l %a4,%a4
	jra .L6769
.L7043:
	clr.l %d6
	clr.l %d7
	clr.l %d2
	lea (-2300,%a5),%a0
	move.l %a0,-3518(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a3
	lea (-2566,%a5),%a1
	move.l %a1,-3522(%a5)
	lea (-3096,%a5),%a0
	move.l %a0,-3526(%a5)
	lea (-3164,%a5),%a2
	move.l %d4,-3514(%a5)
.L6777:
	move.l %d2,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -3518(%a5),-(%sp)
	jsr (%a3)
	move.b -2287(%a5),%d0
	move.w %d0,%a6
	move.l %d2,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -3522(%a5),-(%sp)
	jsr (%a3)
	move.w -2558(%a5),%d5
	lea (28,%sp),%sp
	move.l %d3,(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	pea -2832(%a5)
	jsr (%a3)
	move.b -2819(%a5),%d4
	move.l %d3,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -3526(%a5),-(%sp)
	jsr (%a3)
	lea (32,%sp),%sp
	cmp.w -3088(%a5),%d5
	jne .L6931
	move.w %a6,%d1
	cmp.b %d1,%d4
	jeq .L6917
.L6931:
	addq.l #1,%d2
	move.l %d6,%d5
	or.l -3542(%a5),%d5
	move.l %d5,-3228(%a5)
	move.l %d7,%d0
	or.l -3538(%a5),%d0
	move.l %d0,-3224(%a5)
	lea (-3228,%a5),%a0
	move.l %a0,-3546(%a5)
	lea (-1328,%a5),%a6
.L6780:
	addq.l #4,-3546(%a5)
	move.l -3546(%a5),%a1
	move.l -4(%a1),-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.l (%a2),(%a6)
	move.l 4(%a2),4(%a6)
	move.l 8(%a2),8(%a6)
	move.l 12(%a2),12(%a6)
	lea (-1312,%a5),%a6
	lea (16,%sp),%sp
	move.l -3546(%a5),%a1
	cmp.l -3534(%a5),%a1
	jne .L6780
	moveq #1,%d0
	add.l #0,%d7
	addx.l %d0,%d6
	cmp.l -3514(%a5),%d2
	jne .L6777
	move.l -3530(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3530(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3538(%a5)
	move.l -3542(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3542(%a5)
	move.l -3510(%a5),%a0
	cmp.l -3530(%a5),%a0
	jne .L6774
	jra .L7045
.L6917:
	move.l %d2,%d3
	move.l -3530(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3530(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3538(%a5)
	move.l -3542(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3542(%a5)
	move.l -3510(%a5),%a0
	cmp.l -3530(%a5),%a0
	jne .L6774
	jra .L7045
.L7044:
	move.l -3310(%a5),%d6
	jeq .L6911
	move.l -3380(%a5),%a6
	move.l %d3,%d0
	add.l #14400,%d0
	move.l %d6,%d1
	add.l %d3,%d1
	move.l %d1,-3542(%a5)
	move.l %d1,-3164(%a5)
	move.l #320,-3160(%a5)
	moveq #72,%d1
	move.l %d1,-3156(%a5)
	moveq #5,%d1
	move.l %d1,-3152(%a5)
	moveq #40,%d1
	move.l %d1,-3148(%a5)
	move.l %d4,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6911
	add.l %d6,%d0
	move.l %d0,-3534(%a5)
	move.l %d3,%a3
	lea (14984,%a3),%a3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.w #199,%a6
	jls .L7046
	sub.l %a3,%d4
	moveq #79,%d0
	cmp.l %d4,%d0
	jcc .L6911
	add.l #15064,%d3
	move.l %d3,-3302(%a5)
	add.l %d6,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 132(%a2),%d0
	move.b %d0,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_0
	move.b 133(%a2),%d0
	move.b %d0,g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_1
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
	lea (-3164,%a5),%a0
	move.l %a0,-3526(%a5)
	pea -3164(%a5)
	move.l %d5,-(%sp)
	move.l %a5,%d4
	add.l #-2300,%d4
	move.l %d4,-(%sp)
	jsr f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-2283(%a5)
	jeq .L6911
	lea (-2566,%a5),%a1
	move.l %a1,-3488(%a5)
	pea 60.w
	move.l %d4,-(%sp)
	move.l %a1,-(%sp)
	jsr memcpy
	pea 72(%a3)
	move.l %a3,-(%sp)
	pea -3164(%a5)
	move.l %d5,-(%sp)
	move.l %a5,%d6
	add.l #-3096,%d6
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-3079(%a5)
	jeq .L6911
	pea 60.w
	move.l %d6,-(%sp)
	pea -1268(%a5)
	jsr memcpy
	pea 60.w
	move.l -3488(%a5),-(%sp)
	pea -1328(%a5)
	jsr memcpy
	pea 120.w
	pea -1328(%a5)
	pea -792(%a5)
	jsr memcpy
	moveq #1,%d1
	move.l %d1,-832(%a5)
	move.l -3542(%a5),-828(%a5)
	move.l #320,-824(%a5)
	moveq #72,%d3
	move.l %d3,-820(%a5)
	moveq #5,%d0
	move.l %d0,-816(%a5)
	moveq #40,%d1
	move.l %d1,-812(%a5)
	move.l %d2,-840(%a5)
	move.l %d7,-836(%a5)
	move.l %a2,-804(%a5)
	move.l %a6,-800(%a5)
	move.l #128,-796(%a5)
	move.l -3534(%a5),-808(%a5)
	lea (36,%sp),%sp
	pea 98.w
	clr.l -(%sp)
	move.l -3506(%a5),%a0
	pea 168(%a0)
	jsr memset
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	sub.l %a1,%a1
	jsr -222(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -812(%a5),-3542(%a5)
	move.l -816(%a5),%d3
	move.l -3542(%a5),%d2
	muls.l %d3,%d2
	move.l %d2,%a0
	lea (-40,%a0),%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (12,%sp),%sp
	tst.l %d3
	jeq .L6789
	move.l -828(%a5),%d2
	clr.l %d7
.L6788:
	addq.l #1,%d7
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l -3542(%a5),%d2
	cmp.l %d3,%d7
	jne .L6788
.L6789:
	jsr (%a3)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	move.l -3506(%a5),%a1
	pea 168(%a1)
	jsr memset
	move.l %a2,%d2
	addq.l #4,%d2
	move.l %d2,-3220(%a5)
	moveq #32,%d7
	move.l %d7,-3216(%a5)
	clr.l -3228(%a5)
	clr.l -3224(%a5)
	move.w #1,-3212(%a5)
	move.l %a5,%d7
	add.l #-3228,%d7
	move.l %d7,-(%sp)
	pea 1.w
	move.l -3506(%a5),%a0
	pea 48(%a0)
	lea f__RNvMs_NtCsdwFWn1O1KA1_17amiga_bare_screen6copperINtB4_4ListNtCsjlB20s98qPL_12amiga_screen6LayoutE7coloursBX_,%a2
	jsr (%a2)
	move.l %d2,-3220(%a5)
	moveq #32,%d0
	move.l %d0,-3216(%a5)
	clr.l -3228(%a5)
	clr.l -3224(%a5)
	move.w #1,-3212(%a5)
	move.l %d7,-(%sp)
	pea 1.w
	move.l -3506(%a5),%a0
	pea 108(%a0)
	jsr (%a2)
	lea (32,%sp),%sp
	move.l -3506(%a5),(%sp)
	jsr f__RNvMs0_CsjlB20s98qPL_12amiga_screenNtB5_6Screen4dark
	move.l -756(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCsdwFWn1O1KA1_17amiga_bare_screen14vertical_blank,g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0
	pea 266.w
	move.l -3506(%a5),-(%sp)
	pea -2832(%a5)
	jsr memcpy
	move.w -840(%a5),-3542(%a5)
	move.b -575(%a5),%d3
	lea (16,%sp),%sp
	cmp.b #2,%d3
	jeq .L6911
	pea 263.w
	pea -2830(%a5)
	move.l %d6,-(%sp)
	jsr memcpy
	move.w -1816(%a5),%d2
	move.w -1814(%a5),%a2
	pea 484.w
	pea -1812(%a5)
	move.l %d4,-(%sp)
	jsr memcpy
	lea (24,%sp),%sp
	cmp.w #2,%d2
	jeq .L6911
	pea 484.w
	move.l %d4,-(%sp)
	pea -1324(%a5)
	jsr memcpy
	pea 263.w
	move.l %d6,-(%sp)
	pea -2564(%a5)
	jsr memcpy
	move.w %d2,-1328(%a5)
	move.w %a2,-1326(%a5)
	move.w -3542(%a5),-2566(%a5)
	move.b %d3,-2301(%a5)
	move.w #255,14676126
	moveq #4,%d4
	move.l %d4,-3164(%a5)
	move.l -3526(%a5),%d2
	move.l -3164(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	move.l -3506(%a5),%a0
	clr.l (%a0)
	clr.l 4(%a0)
	moveq #1,%d6
	move.l %d6,8(%a0)
	clr.l 12(%a0)
	clr.l 16(%a0)
	clr.l 20(%a0)
	clr.l 24(%a0)
	clr.l 28(%a0)
	clr.l 32(%a0)
	clr.w 36(%a0)
	clr.l -802(%a5)
	clr.l -798(%a5)
	moveq #1,%d0
	move.l %d0,-794(%a5)
	clr.l -790(%a5)
	clr.l -786(%a5)
	clr.l -782(%a5)
	clr.l -778(%a5)
	clr.l -774(%a5)
	clr.l -770(%a5)
	clr.w -766(%a5)
	clr.l -764(%a5)
	clr.l -760(%a5)
	moveq #1,%d1
	move.l %d1,-756(%a5)
	clr.l -752(%a5)
	clr.l -748(%a5)
	clr.l -744(%a5)
	clr.l -740(%a5)
	clr.l -736(%a5)
	clr.l -732(%a5)
	clr.w -728(%a5)
	clr.l -726(%a5)
	clr.l -722(%a5)
	moveq #1,%d2
	move.l %d2,-718(%a5)
	clr.l -714(%a5)
	clr.l -710(%a5)
	clr.l -706(%a5)
	clr.l -702(%a5)
	clr.l -698(%a5)
	clr.l -694(%a5)
	clr.w -690(%a5)
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d3
	move.l %d3,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d4
	move.l %d4,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	pea 152.w
	move.l %a0,-(%sp)
	pea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d6
	move.l %d6,-3228(%a5)
	move.l -3228(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1
	move.l -1244(%a5),%a2
	move.l -1240(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d2
	cmp.l %d4,%d2
	jcc .L6790
	move.b 9(%a2),%d6
	move.l -3306(%a5),-3530(%a5)
	move.l -3302(%a5),-3534(%a5)
	tst.b %d6
	jne .L7047
	clr.l %d0
	clr.l -3542(%a5)
.L6791:
	move.l -3310(%a5),%d6
	move.l -3534(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3302(%a5)
	tst.l %d6
	jeq .L6798
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	pea -3368(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -3530(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jls .L6798
	move.l -3534(%a5),%d3
	add.l %d6,%d3
	bfextu %d3{#0:#8},%d0
	move.b %d0,-3531(%a5)
	move.l %d3,%d1
	and.l #16777215,%d1
	move.l %d1,-3530(%a5)
	move.l -3368(%a5),%a6
	move.l %d2,%d0
	add.l #5632,%d0
	move.l %d0,-3302(%a5)
	move.l %d7,%a2
	clr.l %d4
.L6799:
	pea 16.w
	pea .LC0
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d4
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d1
	cmp.l %d4,%d1
	jne .L6799
	pea 32.w
	clr.l -(%sp)
	move.l -3506(%a5),%a0
	pea 188(%a0)
	jsr memset
	pea 12.w
	clr.l -(%sp)
	move.l -3506(%a5),%a1
	pea 136(%a1)
	jsr memset
	pea 64.w
	move.l %d7,-(%sp)
	pea -3160(%a5)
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
	lea (-3310,%a5),%a0
	move.l %a0,-310(%a5)
	lea (-1328,%a5),%a1
	move.l %a1,-306(%a5)
	lea (-2566,%a5),%a0
	move.l %a0,-302(%a5)
	add.l %d2,%d6
	move.l %d6,-298(%a5)
	clr.w -294(%a5)
	move.w #5632,-292(%a5)
	move.l %a6,-290(%a5)
	move.b -3531(%a5),-262(%a5)
	move.l -3530(%a5),%d0
	clr.w %d0
	swap %d0
	move.b %d0,-261(%a5)
	move.w %d3,-260(%a5)
	move.l -3542(%a5),-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCsiXKLB58cYu7_10amiga_game4play4GAME,-286(%a5)
	moveq #1,%d6
	move.l %d6,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d0
	move.l %d0,-274(%a5)
	clr.l -270(%a5)
	clr.w -840(%a5)
	lea (36,%sp),%sp
	pea 68.w
	pea -3164(%a5)
	pea -838(%a5)
	jsr memcpy
	clr.b -770(%a5)
	pea 64.w
	pea 255.w
	move.l -3506(%a5),%a0
	pea 72(%a0)
	jsr memset
	clr.b -692(%a5)
	pea 33.w
	clr.l -(%sp)
	move.l -3506(%a5),%a1
	pea 150(%a1)
	jsr memset
	clr.l -656(%a5)
	clr.w -620(%a5)
	move.w #2,-618(%a5)
	clr.l -246(%a5)
	clr.w -242(%a5)
	move.w #64,-2(%a5)
	clr.w -6(%a5)
	move.l #g__RNvNtCsiXKLB58cYu7_10amiga_game4play4ROWS,-266(%a5)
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
	moveq #1,%d1
	move.l %d1,-330(%a5)
	clr.b -326(%a5)
	clr.b -332(%a5)
	move.l #g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_17,-3336(%a5)
	moveq #35,%d2
	move.l %d2,-3332(%a5)
	clr.b -3328(%a5)
	lea (-3336,%a5),%a0
	move.l %a0,-3278(%a5)
	moveq #1,%d3
	move.l %d3,-3274(%a5)
	clr.w -3280(%a5)
	move.b #2,-3282(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3282,%d4
	lea f__RNvMs_NtCsjlB20s98qPL_12amiga_screen5boardNtB6_6Screen5board,%a2
	move.l -3488(%a5),%d3
.L6800:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6800
	move.l %a5,%d3
	add.l #-3344,%d3
	move.l %a5,%d6
	add.l #-3352,%d6
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game,%a6
.L6801:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3344(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L7048
.L6802:
	move.l -3340(%a5),%d2
	move.l %a2,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3352(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7049
	move.l %d0,-274(%a5)
	move.l -3348(%a5),-270(%a5)
	tst.l %d2
	jeq .L7050
	clr.l %d2
	move.b (%a2),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1240(%a5),-(%sp)
	move.l -1244(%a5),-(%sp)
	lea (-3402,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	tst.w -3402(%a5)
	jeq .L6809
	pea 255.w
	move.l %d2,-(%sp)
	pea 1804.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4both
	lea (24,%sp),%sp
	tst.l -3282(%a5)
	jne .L6809
	move.b -3278(%a5),%d2
	move.b -3277(%a5),%d0
.L6803:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6810
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3344(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jne .L6802
.L7048:
	move.b -3340(%a5),%d2
	move.b -3339(%a5),%d0
	jra .L6803
.L7042:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3498(%a5)
	moveq #4,%d0
	move.l %d0,-3450(%a5)
	move.l %a5,%d0
	add.l #-3450,%d0
	move.l -3498(%a5),%d0
	clr.l %d1
	move.l -3450(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
	jra .L6770
.L7041:
	move.l #4096,%d0
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3498(%a5)
	moveq #4,%d4
	move.l %d4,-3438(%a5)
	move.l %a5,%d0
	add.l #-3438,%d0
	move.l %d5,%d0
	move.l -3438(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jne .L6768
	jra .L6761
.L7047:
	and.l #255,%d6
	clr.l %d2
	clr.l -3542(%a5)
	move.l #f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,-3522(%a5)
	lea (-3326,%a5),%a6
.L6793:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	move.l -3522(%a5),%a0
	jsr (%a0)
	lea (16,%sp),%sp
	cmp.b #5,-3316(%a5)
	jne .L6794
	tst.b -3314(%a5)
	jeq .L7051
.L6794:
	cmp.l %d6,%d2
	jne .L6793
.L6797:
	move.l -3542(%a5),%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -3530(%a5),%d1
	sub.l -3534(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6791
.L6798:
	clr.b %d2
.L6811:
	moveq #4,%d0
	move.l %d0,-3164(%a5)
	move.l -3526(%a5),%d5
	move.l -3164(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	move.l -3506(%a5),%a0
	clr.l (%a0)
	clr.l 4(%a0)
	moveq #1,%d1
	move.l %d1,8(%a0)
	clr.l 12(%a0)
	clr.l 16(%a0)
	clr.l 20(%a0)
	clr.l 24(%a0)
	clr.l 28(%a0)
	clr.l 32(%a0)
	clr.w 36(%a0)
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
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d6
	move.l %d6,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d0
	move.l %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	lea (-840,%a5),%a0
	move.l %a0,-3506(%a5)
	pea 152.w
	move.l %a0,-(%sp)
	pea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3228(%a5)
	move.l -3228(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l -3506(%a5),-(%sp)
	jsr memset
	and.l #255,%d2
	clr.l %d1
	move.b g_switch_table_amiga_main_9(%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6881
	lsl.l #2,%d2
	move.l g_switch_table_amiga_main(%d2.l),%a0
	add.l %a0,%d1
	clr.l %d0
.L6884:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6885
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6885:
	cmp.l %d1,%a0
	jne .L6884
.L6881:
	move.l -760(%a5),%d0
	lea g_anon_bca8e6422aee9ad1b99020a3defb132c_50,%a0
.L6886:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6887
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6887:
	cmp.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_50+6,%a0
	jne .L6886
	move.l -3494(%a5),-(%sp)
	move.l -3506(%a5),-(%sp)
	lea (f__RNvMNtCsiXKLB58cYu7_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_bca8e6422aee9ad1b99020a3defb132c_51,%a0
.L6888:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6889
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6889:
	cmp.l #g_anon_bca8e6422aee9ad1b99020a3defb132c_51+8,%a0
	jne .L6888
	move.l -3498(%a5),-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L7052
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -2538(%a5),%d4
	move.l -2542(%a5),%d3
	move.l %d4,%d7
	muls.l %d3,%d7
	move.w %d7,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L6895
	move.l -2554(%a5),%d2
	clr.l %d5
.L6894:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6894
.L6895:
	jsr (%a3)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	move.l -3488(%a5),%a1
	pea 168(%a1)
	jsr memset
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	move.l -2566(%a5),%a4
	move.l -2562(%a5),-3542(%a5)
	move.l %a2,-(%sp)
	move.l -3506(%a5),-(%sp)
	clr.l -(%sp)
	move.l -3542(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (32,%sp),%sp
	tst.l %d0
	jne .L7053
	moveq #4,%d2
.L6892:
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
	jeq .L6902
	move.l %d7,%d2
	add.l %d2,%d2
	add.l -2554(%a5),%d2
	or.w #768,%d6
	clr.l %d5
.L6901:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6901
.L6902:
	jsr (%a3)
	move.l -2534(%a5),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %a2,-(%sp)
	move.l -3506(%a5),-(%sp)
	pea 320.w
	pea 4.w
	clr.l -(%sp)
	move.l -3542(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L6898
	move.w %d1,%d5
.L6898:
	move.l -2546(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6899
	moveq #14,%d0
.L6899:
	move.w %d0,%a2
	tst.w %d5
	jle .L6906
	cmp.w #2,%d1
	jle .L6906
	move.l -2554(%a5),%a4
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
	jeq .L6906
	move.l %d4,%d6
	add.l %d6,%d6
	muls.l %d3,%d6
	add.l %a4,%d6
	move.w %a2,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	or.w %d5,%d0
	move.w %d0,%a2
	clr.l %d7
.L6907:
	move.l %d7,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d7
	subq.l #2,%d5
	jeq .L7054
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d4,%d6
	cmp.l %d3,%d7
	jne .L6907
.L6906:
	jsr (%a3)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
.L6905:
	move.l (%a2),%d1
.L6909:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6909
	move.l (%a2),%d1
	jra .L6909
.L7054:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d4,%d6
	cmp.l %d3,%d7
	jne .L6907
	jra .L6906
.L7053:
	cmp.l #316,%d0
	jls .L6896
	move.l #316,%d0
.L6896:
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6892
.L7051:
	move.l -3322(%a5),%d0
	mulu.l #2443359173,%d3:%d0
	moveq #9,%d0
	lsr.l %d0,%d3
	lsl.l #3,%d3
	pea 1.w
	clr.l %d0
	move.b -3315(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	lea (-3396,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCsiXKLB58cYu7_10amiga_game
	moveq #56,%d1
	add.l %d3,%d1
	lsr.l #6,%d1
	move.l %d1,%d0
	lsl.l #4,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #8,%d0
	lea (20,%sp),%sp
	tst.w -3396(%a5)
	jne .L7055
	clr.l %d1
.L6795:
	move.l %d1,%a1
	lea 90800(%a1,%d0.l),%a0
	cmp.l -3542(%a5),%a0
	jls .L6794
	move.l %a0,-3542(%a5)
	jra .L6794
.L7055:
	move.l %d1,%d3
	add.l %d3,%d3
	add.l %d1,%d3
	move.l %d3,%d1
	lsl.l #4,%d1
	sub.l %d3,%d1
	lsl.l #8,%d1
	jra .L6795
.L7049:
	move.b -3348(%a5),%d2
	move.b -3347(%a5),%d0
	jra .L6803
.L6810:
	cmp.b #-1,%d2
	jne .L6811
.L6809:
	moveq #2,%d0
	cmp.l -2526(%a5),%d0
	jcc .L7056
	move.l -2530(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L7057
.L6813:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6811
	move.l -306(%a5),%a2
	cmp.w #2,6(%a2)
	jeq .L7034
	tst.l 52(%a2)
	jeq .L7034
	cmp.b #-2,34(%a2)
	jeq .L7021
.L7034:
	move.l %a5,%d2
	add.l #-3336,%d2
.L6824:
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 24(%a0),-(%sp)
	pea -298(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game
	lea (12,%sp),%sp
	tst.l -3334(%a5)
	sne %d0
	neg.b %d0
	move.b -3336(%a5),%d1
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
	moveq #1,%d5
	and.l %d0,%d5
	move.l %d5,-(%sp)
	pea 1.w
	jsr f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press,-3542(%a5)
	move.l -3506(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3534(%a5)
	lea (-3418,%a5),%a1
	move.l %a1,-3530(%a5)
	lea (-3422,%a5),%a0
	move.l %a0,-3522(%a5)
	move.l -3506(%a5),%a4
.L6826:
	pea -3408(%a5)
	move.l -3542(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-3408(%a5)
	jne .L6827
	move.l %a4,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6829
	move.l (%a2),%d3
	move.l -18(%a5),%d4
	move.l %d3,%d2
	sub.l %d4,%d2
	moveq #10,%d0
	cmp.l %d2,%d0
	jcc .L6831
	moveq #10,%d2
.L6831:
	move.l %d3,-18(%a5)
	cmp.l %d3,%d4
	jne .L6921
.L6840:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6833
	and.b #1,%d0
.L6834:
	jeq .L6845
.L6979:
	move.b -2(%a5),%d0
.L6844:
	tst.b %d0
	jne .L6845
	move.l %d3,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L7058
.L6845:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6846
	and.w #255,%d0
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+224
.L6846:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6847
	tst.b %d0
	jne .L7059
.L6848:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jeq .L6854
	move.w -838(%a5),%d6
	sub.l %a0,%a0
.L6853:
	cmp.w #2,-618(%a5)
	jeq .L6924
	move.l -488(%a5),%a1
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L7060
	clr.l %d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	cmp.l #319,%d0
	jls .L7061
.L6855:
	cmp.w #159,%d6
	jle .L6925
	and.l #65535,%d6
	move.l %d6,%a1
	lea (-160,%a1),%a1
	add.l #-320,%d0
	cmp.l %d0,%a1
	jcc .L6858
	move.l %a1,%d0
.L6858:
	lsl.l #8,%d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jne .L7062
.L6859:
	move.l %a1,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d5
	jne .L6862
	cmp.b #1,13(%a0)
	jne .L6862
	tst.b -2(%a5)
	jne .L6862
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	lea g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618(%d0.l*2),%a0
	move.w 152(%a0),%d0
	add.w %d2,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6862:
	move.l -306(%a5),%a0
	move.w -336(%a5),102(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6863
	or.b %d3,%d0
	jne .L6864
.L6865:
	btst #0,-656(%a5)
	jne .L6869
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6847
	tst.b %d2
	jne .L7063
	move.b -2(%a5),%d2
	jne .L6878
	clr.l %d3
.L6912:
	move.b -208(%a5),%d0
	cmp.b #16,%d0
	jhi .L6847
	add.l %d3,%d3
	cmp.b %d0,%d2
	jeq .L7064
.L6874:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -3534(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6877
.L6880:
	move.l (%a2),%a0
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6878:
	move.l %a4,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6826
.L7057:
	pea 8.w
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3414,%d2
	move.l #f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press,-3542(%a5)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle,%a6
.L6814:
	move.l %d2,-(%sp)
	move.l -3542(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3414(%a5)
	jne .L6815
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L7065
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	jra .L6814
.L6815:
	move.l %d2,-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6814
.L7065:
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
	add.l #-3360,%d6
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3360(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7066
.L6820:
	move.l %d0,-274(%a5)
	move.l -3356(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+252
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
	jra .L6813
.L7066:
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4wait,%a2
.L6819:
	move.b -3356(%a5),%d0
	cmp.b #1,%d0
	jls .L7067
	clr.l %d1
	move.b -3355(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3360(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6819
	move.l %d0,-274(%a5)
	move.l -3356(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+252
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
	jra .L6813
.L7021:
	move.l -310(%a5),%a0
	move.l 24(%a0),%a1
	moveq #4,%d5
	move.l %d5,-3336(%a5)
	move.l %a5,%d2
	add.l #-3336,%d2
	move.l -3336(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	cmp.b #29,%d0
	jhi .L6920
	moveq #31,%d1
	and.l %d0,%d1
	move.b g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end(%d1.l),%d1
.L6825:
	move.b %d1,34(%a2)
	move.b %d0,35(%a2)
.L7073:
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 24(%a0),-(%sp)
	pea -298(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCsiXKLB58cYu7_10amiga_game
	lea (12,%sp),%sp
	tst.l -3334(%a5)
	sne %d0
	neg.b %d0
	move.b -3336(%a5),%d1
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
	moveq #1,%d5
	and.l %d0,%d5
	move.l %d5,-(%sp)
	pea 1.w
	jsr f__RINvNtCsiXKLB58cYu7_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press,-3542(%a5)
	move.l -3506(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3534(%a5)
	lea (-3418,%a5),%a1
	move.l %a1,-3530(%a5)
	lea (-3422,%a5),%a0
	move.l %a0,-3522(%a5)
	move.l -3506(%a5),%a4
	jra .L6826
.L7067:
	clr.l %d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6811
	jra .L6813
.L6921:
	clr.l %d5
	move.b -655(%a5),%d6
	and.b #1,%d6
.L6832:
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jeq .L6922
.L7069:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6923
.L7070:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L7068
.L6837:
	cmp.l %d2,%d5
	jcc .L6840
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jne .L7069
.L6922:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L7070
.L6923:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6837
.L7068:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	move.l %a4,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6829
	btst #0,%d0
	jne .L6840
	cmp.l %d2,%d5
	jcc .L6840
	move.b -655(%a5),%d6
	and.b #1,%d6
	jra .L6832
.L7059:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a1
	move.b -653(%a5),%d0
	lea (6,%a4),%a0
.L6850:
	cmp.b 12(%a0),%d0
	jeq .L7071
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L6850
	jra .L6848
.L6924:
	move.l #320,%d0
	jra .L6855
.L6833:
	move.b %d0,%d5
	and.b #1,%d5
	move.l %a4,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6845
	tst.b %d5
	jne .L6979
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6844
.L6827:
	pea -3408(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6826
.L6854:
	move.w -242(%a5),%d6
	add.w #160,%d6
	sub.l %a0,%a0
	moveq #1,%d5
	jra .L6853
.L7062:
	tst.w %d1
	jne .L6926
	moveq #22,%d4
	clr.l %d3
.L6861:
	addq.l #1,%d3
	move.l %d0,%d1
	sub.l %a1,%d1
	muls.l %d4,%d1
	asr.l #8,%d1
	add.l %d1,%a1
	cmp.l %d2,%d3
	jne .L6861
	move.l %a1,-246(%a5)
	jra .L6859
.L6869:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6878
	move.b -658(%a5),%d2
	clr.l %d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6912
.L6847:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6925:
	clr.l %d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jeq .L6859
	jra .L7062
.L6863:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6865
.L6864:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L7072
	clr.l %d2
	clr.b %d3
.L6867:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3418(%a5)
	move.l -3530(%a5),%d5
	move.l -3418(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8
	move.l -3476(%a5),g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3422(%a5)
	move.l -3522(%a5),%d2
	move.l -3422(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6865
.L6926:
	moveq #11,%d4
	clr.l %d3
	jra .L6861
.L6829:
	move.b %d1,%d2
	jra .L6811
.L7072:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3390,%a5),%a0
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4find_llvm_4292212406285071618
	lea (16,%sp),%sp
	btst #0,-3389(%a5)
	jeq .L6865
	move.l -3388(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store5bytes_llvm_4292212406285071618
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6865
	move.l %d1,-3476(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3418(%a5)
	move.l -3530(%a5),%d5
	move.l -3418(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8
	move.l -3476(%a5),g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3422(%a5)
	move.l -3522(%a5),%d2
	move.l -3422(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6865
.L7063:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6878
	clr.l %d3
	move.b %d2,%d3
	jra .L6912
.L7064:
	tst.l %d3
	jeq .L6878
	lea (150,%a4),%a0
	clr.l %d0
.L6875:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6874
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6875
	move.l %a4,-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCsiXKLB58cYu7_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6826
.L6877:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a0
	move.l %a0,-3518(%a5)
	clr.b %d4
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,%a6
.L6879:
	addq.l #2,-3518(%a5)
	move.l -302(%a5),%d5
	move.l -3518(%a5),%a1
	clr.l %d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	clr.l %d2
	move.b %d4,%d2
	addq.b #1,%d4
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d5,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	move.l -266(%a5),-(%sp)
	jsr (%a6)
	lea (24,%sp),%sp
	cmp.l -3518(%a5),%d3
	jeq .L6880
	addq.l #2,-3518(%a5)
	move.l -302(%a5),%d5
	move.l -3518(%a5),%a1
	clr.l %d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	clr.l %d2
	move.b %d4,%d2
	addq.b #1,%d4
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d5,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	move.l -266(%a5),-(%sp)
	jsr (%a6)
	lea (24,%sp),%sp
	cmp.l -3518(%a5),%d3
	jne .L6879
	jra .L6880
.L7071:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jne .L6852
	move.w 4(%a0),%d6
	jra .L6853
.L7058:
	move.b #7,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),-3518(%a5)
	move.l -3518(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
	move.l -302(%a5),%d5
	move.l %d5,%d6
	addq.l #4,%d6
	pea 200.w
	pea 11.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_35_llvm_11170963209481967747
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l -3518(%a5),-(%sp)
	lea f__RNvMNtCsiXKLB58cYu7_10amiga_game4rowsNtB2_4Rows3add,%a6
	jsr (%a6)
	pea 207.w
	pea 15.w
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_16_llvm_11170963209481967747
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l -3518(%a5),-(%sp)
	jsr (%a6)
	lea (48,%sp),%sp
	jra .L6845
.L6852:
	move.w -838(%a5),%d6
	clr.b %d5
	jra .L6853
.L6920:
	moveq #3,%d1
	move.b %d1,34(%a2)
	move.b %d0,35(%a2)
	jra .L7073
.L7061:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L7060:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7050:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7052:
	pea g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6790:
	pea g_anon_e88ab6c1fa23489cbf3181033bf07f90_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7056:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7046:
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
.L7075:
	tst.l %a5
	jeq .L7074
.L7077:
	cmp.b #1,4(%a5)
	jeq .L7086
.L7078:
	move.l (%a5),%a5
	tst.l %a5
	jne .L7077
.L7074:
	movem.l (%sp)+,#24588
	addq.l #8,%sp
	rts
.L7086:
	tst.b 7(%a5)
	jmi .L7078
	btst #1,8(%a5)
	jne .L7078
	moveq #4,%d1
	move.l %d1,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7079
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d1
	move.l %d1,%a6
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES(%d1.l*4),%a6
	move.l %d2,(%a6)
	move.b %d0,(%a1)
.L7079:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	tst.l %a5
	jne .L7077
	jra .L7074
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12336,-(%sp)
.L7088:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a1
	move.l %d0,%d2
	sub.l %d1,%d2
	extb.l %d2
	lea (%a1,%d2.l),%a0
	tst.l %a0
	jlt .L7106
	cmp.w #319,%a0
	jls .L7090
	move.w #319,%a0
.L7090:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	extb.l %d0
	add.l %d2,%d0
	jmi .L7107
	cmp.l #255,%d0
	jls .L7092
	moveq #0,%d0
	not.b %d0
.L7092:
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
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L7094
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,16(%sp)
	cmp.b 16(%sp),%d0
	jeq .L7094
	and.l #255,%d1
	move.l %d1,%a3
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES(%d1.l*4),%a3
	move.l %d3,(%a3)
	move.b %d0,(%a2)
.L7094:
	move.w %a1,%d0
	and.b %d0,%d2
	jeq .L7097
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7097
	and.l #255,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES(%d1.l*4),%a2
	move.l %a0,(%a2)
	move.b %d0,(%a1)
.L7097:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L7099
	jsr f__RNvCsdwFWn1O1KA1_17amiga_bare_screen14vertical_blank
.L7099:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L7087
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	jra f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L7100:
.L7087:
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	rts
.L7107:
	clr.l %d0
	jra .L7092
.L7106:
	sub.l %a0,%a0
	jra .L7090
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
.L7109:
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
.L7112:
	btst #5,%d0
	jne .L7113
	tst.l %d0
	jne .L7120
	move.l %d1,%d0
	move.l %a0,%d1
.L7114:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7113:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	clr.l %d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7120:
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
.L7122:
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
.L7125:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L7131
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jlt .L7132
.L7127:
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
	jmi .L7133
.L7124:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7133:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7132:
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
	jpl .L7124
	jra .L7133
.L7131:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jge .L7127
	jra .L7132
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
.L7135:
	btst #5,%d0
	jne .L7136
	tst.l %d0
	jne .L7143
	move.l %d1,%d0
	move.l %a0,%d1
.L7137:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7136:
	and.l #31,%d0
	lsr.l %d0,%d1
	clr.l %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7143:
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
.L7145:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L7151
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L7152
.L7147:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L7153
.L7144:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7153:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7152:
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
	jge .L7144
	jra .L7153
.L7151:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L7147
	jra .L7152
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L7155:
	btst #5,%d1
	jne .L7156
	tst.l %d1
	jne .L7163
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L7157:
	move.l (%sp)+,%d2
	rts
.L7156:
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
.L7163:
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
.L7165:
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
	.section	.rodata.g_switch_table__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well,"a"
	.type	g_switch_table__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well, @object
	.size	g_switch_table__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well, 30
g_switch_table__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well:
	.string	"\377\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\001"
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
	.section	.rodata.g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end,"a"
	.type	g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end, @object
	.size	g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end, 30
g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end:
	.string	"\377\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\001"
	.section	.rodata.g_anon_1b642d10b30f146ce396de6f0dfa267d_10,"a"
	.align	2
	.type	g_anon_1b642d10b30f146ce396de6f0dfa267d_10, @object
	.size	g_anon_1b642d10b30f146ce396de6f0dfa267d_10, 16
g_anon_1b642d10b30f146ce396de6f0dfa267d_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.data.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7HANDLER,"aw"
	.align	2
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7HANDLER, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7HANDLER, 22
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7HANDLER:
	.zero	8
	.ascii	"\002d"
	.long	g_anon_1b642d10b30f146ce396de6f0dfa267d_7
	.zero	4
	.long	input_stub
	.section	.rodata.g_anon_1b642d10b30f146ce396de6f0dfa267d_8,"a"
	.type	g_anon_1b642d10b30f146ce396de6f0dfa267d_8, @object
	.size	g_anon_1b642d10b30f146ce396de6f0dfa267d_8, 13
g_anon_1b642d10b30f146ce396de6f0dfa267d_8:
	.string	"input.device"
	.section	.data.g__RNvNtCsiFtEXcKcduk_10amiga_bare4time6SERVER,"aw"
	.align	2
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time6SERVER, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time6SERVER, 22
g__RNvNtCsiFtEXcKcduk_10amiga_bare4time6SERVER:
	.zero	8
	.ascii	"\002\n"
	.long	g_anon_1b642d10b30f146ce396de6f0dfa267d_7
	.zero	4
	.long	vertical_blank_stub
	.section	.rodata.g_anon_1b642d10b30f146ce396de6f0dfa267d_7,"a"
	.type	g_anon_1b642d10b30f146ce396de6f0dfa267d_7, @object
	.size	g_anon_1b642d10b30f146ce396de6f0dfa267d_7, 7
g_anon_1b642d10b30f146ce396de6f0dfa267d_7:
	.string	"gannet"
	.section	.rodata.g_anon_1b642d10b30f146ce396de6f0dfa267d_5,"a"
	.type	g_anon_1b642d10b30f146ce396de6f0dfa267d_5, @object
	.size	g_anon_1b642d10b30f146ce396de6f0dfa267d_5, 17
g_anon_1b642d10b30f146ce396de6f0dfa267d_5:
	.string	"graphics.library"
	.section	.rodata.g_anon_1b642d10b30f146ce396de6f0dfa267d_4,"a"
	.align	2
	.type	g_anon_1b642d10b30f146ce396de6f0dfa267d_4, @object
	.size	g_anon_1b642d10b30f146ce396de6f0dfa267d_4, 16
g_anon_1b642d10b30f146ce396de6f0dfa267d_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\004"
	.zero	3
	.section	.rodata.g_anon_1b642d10b30f146ce396de6f0dfa267d_2,"a"
	.align	2
	.type	g_anon_1b642d10b30f146ce396de6f0dfa267d_2, @object
	.size	g_anon_1b642d10b30f146ce396de6f0dfa267d_2, 16
g_anon_1b642d10b30f146ce396de6f0dfa267d_2:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\026"
	.zero	3
	.section	.rodata.g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE,"a"
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE, 1
g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE:
	.ascii	"\001"
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN,"aw",@nobits
	.align	2
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN, 24
g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN:
	.zero	24
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input8COUNTERS_0,"aw",@nobits
	.align	2
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input8COUNTERS_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input8COUNTERS_0, 2
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input8COUNTERS_0:
	.zero	2
	.section	.data.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST,"aw"
	.align	2
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST, 48
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7BUTTONS_0,"aw",@nobits
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7BUTTONS_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7BUTTONS_0, 1
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7BUTTONS_0:
	.zero	1
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES,"aw",@nobits
	.align	4
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES, 64
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES:
	.zero	64
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,"aw",@nobits
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS, 16
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS:
	.zero	16
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,"aw",@nobits
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0, 1
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0:
	.zero	1
	.section	.data.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT,"aw"
	.align	2
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT, 34
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,"aw",@nobits
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0, 1
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0:
	.zero	1
	.section	.data.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,"aw"
	.align	4
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0, 4
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0:
	.zero	3
	.ascii	"d"
	.section	.data.g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,"aw"
	.align	4
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0, 4
g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0:
	.zero	3
	.ascii	"\240"
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0, 4
g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0:
	.zero	4
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1,"aw",@nobits
	.align	4
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1, 4
g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1:
	.zero	4
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0, 4
g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0:
	.zero	4
	.section	.bss.g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0, @object
	.size	g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0, 4
g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0:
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
	.section	.rodata.g_anon_7d3f0fbe7044d731b25062aafe032350_6,"a"
	.align	2
	.type	g_anon_7d3f0fbe7044d731b25062aafe032350_6, @object
	.size	g_anon_7d3f0fbe7044d731b25062aafe032350_6, 16
g_anon_7d3f0fbe7044d731b25062aafe032350_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_7d3f0fbe7044d731b25062aafe032350_4,"a"
	.align	2
	.type	g_anon_7d3f0fbe7044d731b25062aafe032350_4, @object
	.size	g_anon_7d3f0fbe7044d731b25062aafe032350_4, 16
g_anon_7d3f0fbe7044d731b25062aafe032350_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_7d3f0fbe7044d731b25062aafe032350_3,"a"
	.align	2
	.type	g_anon_7d3f0fbe7044d731b25062aafe032350_3, @object
	.size	g_anon_7d3f0fbe7044d731b25062aafe032350_3, 16
g_anon_7d3f0fbe7044d731b25062aafe032350_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCsdwFWn1O1KA1_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0, 4
g__RNvCsdwFWn1O1KA1_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_470e4c1d6f97e8bb193c1dd5005c508c_9,"a"
	.align	2
	.type	g_anon_470e4c1d6f97e8bb193c1dd5005c508c_9, @object
	.size	g_anon_470e4c1d6f97e8bb193c1dd5005c508c_9, 20
g_anon_470e4c1d6f97e8bb193c1dd5005c508c_9:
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
	.section	.rodata.g_anon_470e4c1d6f97e8bb193c1dd5005c508c_7,"a"
	.type	g_anon_470e4c1d6f97e8bb193c1dd5005c508c_7, @object
	.size	g_anon_470e4c1d6f97e8bb193c1dd5005c508c_7, 1
g_anon_470e4c1d6f97e8bb193c1dd5005c508c_7:
	.ascii	">"
	.section	.rodata.g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6,"a"
	.type	g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6, @object
	.size	g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6, 1
g_anon_470e4c1d6f97e8bb193c1dd5005c508c_6:
	.ascii	"<"
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_21,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_21, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_21, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_20,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_20, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_20, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_19,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_19, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_19, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_16,"a"
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_16, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_16, 2
g_anon_e88ab6c1fa23489cbf3181033bf07f90_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_15,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_15, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_15, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_14,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_14, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_14, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_13,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_13, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_13, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_12,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_12, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_12, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_11,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_11, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_11, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_9,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_9, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_9, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_8,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_8, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_8, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_6,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_6, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_6, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_4,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_4, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_4, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_3,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_3, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_3, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_e88ab6c1fa23489cbf3181033bf07f90_1,"a"
	.align	2
	.type	g_anon_e88ab6c1fa23489cbf3181033bf07f90_1, @object
	.size	g_anon_e88ab6c1fa23489cbf3181033bf07f90_1, 16
g_anon_e88ab6c1fa23489cbf3181033bf07f90_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"a"
	.zero	3
	.section	.data.g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER,"aw"
	.align	4
	.type	g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER, @object
	.size	g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER, 204
g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER:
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
	.section	.rodata.g_anon_7abd16c3c83680a13fef7617e327c90e_7,"a"
	.align	2
	.type	g_anon_7abd16c3c83680a13fef7617e327c90e_7, @object
	.size	g_anon_7abd16c3c83680a13fef7617e327c90e_7, 16
g_anon_7abd16c3c83680a13fef7617e327c90e_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"@"
	.zero	3
	.section	.rodata.g_anon_7abd16c3c83680a13fef7617e327c90e_5,"a"
	.align	2
	.type	g_anon_7abd16c3c83680a13fef7617e327c90e_5, @object
	.size	g_anon_7abd16c3c83680a13fef7617e327c90e_5, 16
g_anon_7abd16c3c83680a13fef7617e327c90e_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\331"
	.zero	3
	.section	.rodata.g_anon_7abd16c3c83680a13fef7617e327c90e_4,"a"
	.align	2
	.type	g_anon_7abd16c3c83680a13fef7617e327c90e_4, @object
	.size	g_anon_7abd16c3c83680a13fef7617e327c90e_4, 16
g_anon_7abd16c3c83680a13fef7617e327c90e_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\345"
	.zero	3
	.section	.rodata.g_anon_7abd16c3c83680a13fef7617e327c90e_3,"a"
	.align	2
	.type	g_anon_7abd16c3c83680a13fef7617e327c90e_3, @object
	.size	g_anon_7abd16c3c83680a13fef7617e327c90e_3, 16
g_anon_7abd16c3c83680a13fef7617e327c90e_3:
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
	.long	g_anon_bca8e6422aee9ad1b99020a3defb132c_46
	.long	g_anon_bca8e6422aee9ad1b99020a3defb132c_47
	.long	g_anon_bca8e6422aee9ad1b99020a3defb132c_48
	.long	g_anon_bca8e6422aee9ad1b99020a3defb132c_49
	.section	.bss.g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618,"aw",@nobits
	.align	2
	.type	g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618, @object
	.size	g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618, 256
g__RNvNtCsiXKLB58cYu7_10amiga_game4told4TOLD_llvm_4292212406285071618:
	.zero	256
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_51,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_51, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_51, 8
g_anon_bca8e6422aee9ad1b99020a3defb132c_51:
	.ascii	", other "
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_50,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_50, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_50, 6
g_anon_bca8e6422aee9ad1b99020a3defb132c_50:
	.ascii	" Chip "
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_49,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_49, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_49, 25
g_anon_bca8e6422aee9ad1b99020a3defb132c_49:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_48,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_48, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_48, 27
g_anon_bca8e6422aee9ad1b99020a3defb132c_48:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_47,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_47, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_47, 34
g_anon_bca8e6422aee9ad1b99020a3defb132c_47:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_46,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_46, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_46, 18
g_anon_bca8e6422aee9ad1b99020a3defb132c_46:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_43_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_43_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_43_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_43_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_42_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_42_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_42_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_42_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_41_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_40_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_40_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_40_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_40_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_39_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_39_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_39_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_39_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_37_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_35_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_35_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_35_llvm_11170963209481967747, 11
g_anon_bca8e6422aee9ad1b99020a3defb132c_35_llvm_11170963209481967747:
	.ascii	"Begin again"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_34_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_34_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_34_llvm_11170963209481967747, 20
g_anon_bca8e6422aee9ad1b99020a3defb132c_34_llvm_11170963209481967747:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_33_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_33_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_33_llvm_11170963209481967747, 41
g_anon_bca8e6422aee9ad1b99020a3defb132c_33_llvm_11170963209481967747:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_32_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_32_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_32_llvm_11170963209481967747, 39
g_anon_bca8e6422aee9ad1b99020a3defb132c_32_llvm_11170963209481967747:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_31_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_31_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_31_llvm_11170963209481967747, 45
g_anon_bca8e6422aee9ad1b99020a3defb132c_31_llvm_11170963209481967747:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_30_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_30_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_30_llvm_11170963209481967747, 48
g_anon_bca8e6422aee9ad1b99020a3defb132c_30_llvm_11170963209481967747:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_29_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_29_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_29_llvm_11170963209481967747, 38
g_anon_bca8e6422aee9ad1b99020a3defb132c_29_llvm_11170963209481967747:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_28_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_28_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_28_llvm_11170963209481967747, 47
g_anon_bca8e6422aee9ad1b99020a3defb132c_28_llvm_11170963209481967747:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_27_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_27_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_27_llvm_11170963209481967747, 48
g_anon_bca8e6422aee9ad1b99020a3defb132c_27_llvm_11170963209481967747:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_26_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_26_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_26_llvm_11170963209481967747, 45
g_anon_bca8e6422aee9ad1b99020a3defb132c_26_llvm_11170963209481967747:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_25_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_25_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_25_llvm_11170963209481967747, 43
g_anon_bca8e6422aee9ad1b99020a3defb132c_25_llvm_11170963209481967747:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_24_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_24_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_24_llvm_11170963209481967747, 15
g_anon_bca8e6422aee9ad1b99020a3defb132c_24_llvm_11170963209481967747:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_23_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_23_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_23_llvm_11170963209481967747, 9
g_anon_bca8e6422aee9ad1b99020a3defb132c_23_llvm_11170963209481967747:
	.ascii	"No, go on"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_22_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_22_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_22_llvm_11170963209481967747, 39
g_anon_bca8e6422aee9ad1b99020a3defb132c_22_llvm_11170963209481967747:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_21_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_21_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_21_llvm_11170963209481967747, 8
g_anon_bca8e6422aee9ad1b99020a3defb132c_21_llvm_11170963209481967747:
	.ascii	"Sound on"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_20_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_20_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_20_llvm_11170963209481967747, 9
g_anon_bca8e6422aee9ad1b99020a3defb132c_20_llvm_11170963209481967747:
	.ascii	"Sound off"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_19_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_19_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_19_llvm_11170963209481967747, 4
g_anon_bca8e6422aee9ad1b99020a3defb132c_19_llvm_11170963209481967747:
	.ascii	"Load"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_18_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_18_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_18_llvm_11170963209481967747, 4
g_anon_bca8e6422aee9ad1b99020a3defb132c_18_llvm_11170963209481967747:
	.ascii	"Save"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_17_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_17_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_17_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_17_llvm_11170963209481967747:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_16_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_16_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_16_llvm_11170963209481967747, 15
g_anon_bca8e6422aee9ad1b99020a3defb132c_16_llvm_11170963209481967747:
	.ascii	"About this game"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747, 11
g_anon_bca8e6422aee9ad1b99020a3defb132c_15_llvm_11170963209481967747:
	.ascii	"How to play"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_14_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_14_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_14_llvm_11170963209481967747, 10
g_anon_bca8e6422aee9ad1b99020a3defb132c_14_llvm_11170963209481967747:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_13_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_13_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_13_llvm_11170963209481967747, 20
g_anon_bca8e6422aee9ad1b99020a3defb132c_13_llvm_11170963209481967747:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_12_llvm_11170963209481967747,"a"
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_12_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_12_llvm_11170963209481967747, 5
g_anon_bca8e6422aee9ad1b99020a3defb132c_12_llvm_11170963209481967747:
	.ascii	"Begin"
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_11_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_11_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_11_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_11_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_10_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_10_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_10_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_10_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_8,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_8, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_8, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.rodata.g_anon_bca8e6422aee9ad1b99020a3defb132c_7_llvm_11170963209481967747,"a"
	.align	2
	.type	g_anon_bca8e6422aee9ad1b99020a3defb132c_7_llvm_11170963209481967747, @object
	.size	g_anon_bca8e6422aee9ad1b99020a3defb132c_7_llvm_11170963209481967747, 16
g_anon_bca8e6422aee9ad1b99020a3defb132c_7_llvm_11170963209481967747:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_17,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_17, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_17, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_13,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_13, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_13, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\266"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_12_llvm_4292212406285071618,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_12_llvm_4292212406285071618, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_12_llvm_4292212406285071618, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_12_llvm_4292212406285071618:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\246"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_10,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_10, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_10, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"q"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_9_llvm_4292212406285071618,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_9_llvm_4292212406285071618, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_9_llvm_4292212406285071618, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_9_llvm_4292212406285071618:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\203"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_8_llvm_4292212406285071618,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_8_llvm_4292212406285071618, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_8_llvm_4292212406285071618, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_8_llvm_4292212406285071618:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\221"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_7,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_7, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_7, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\315"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_6,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_6, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_6, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"N"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_5_llvm_4292212406285071618,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_5_llvm_4292212406285071618, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_5_llvm_4292212406285071618, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_5_llvm_4292212406285071618:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"`"
	.zero	3
	.section	.rodata.g_anon_038fc4855dce64a4b191f0f6824a2b84_4_llvm_4292212406285071618,"a"
	.align	2
	.type	g_anon_038fc4855dce64a4b191f0f6824a2b84_4_llvm_4292212406285071618, @object
	.size	g_anon_038fc4855dce64a4b191f0f6824a2b84_4_llvm_4292212406285071618, 16
g_anon_038fc4855dce64a4b191f0f6824a2b84_4_llvm_4292212406285071618:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"R"
	.zero	3
	.section	.rodata.g__RNvNtCsiXKLB58cYu7_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCsiXKLB58cYu7_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCsiXKLB58cYu7_10amiga_game5check5RIGHT, 784
g__RNvNtCsiXKLB58cYu7_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCsiXKLB58cYu7_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCsiXKLB58cYu7_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCsiXKLB58cYu7_10amiga_game5check5ASKED, 56
g__RNvNtCsiXKLB58cYu7_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCsiXKLB58cYu7_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCsiXKLB58cYu7_10amiga_game4play4GAME, @object
	.size	g__RNvNtCsiXKLB58cYu7_10amiga_game4play4GAME, 2344
g__RNvNtCsiXKLB58cYu7_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51,"a"
	.align	2
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51, 32
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_51:
	.long	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_49
	.zero	3
	.ascii	"!"
	.long	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_50,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_50, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_50, 23
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_49,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_49, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_49, 33
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_48,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_48, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_48, 22
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_47,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_47, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_47, 30
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_39,"a"
	.align	2
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_39, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_39, 16
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_37,"a"
	.align	2
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_37, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_37, 16
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_36,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_36, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_36, 7
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_36:
	.ascii	"The End"
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_35,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_35, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_35, 22
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_34,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_34, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_34, 12
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_33,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_33, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_33, 14
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_32,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_32, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_32, 4
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_32:
	.ascii	" of "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_31,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_31, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_31, 17
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_30,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_30, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_30, 12
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_29,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_29, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_29, 25
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_28,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_28, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_28, 38
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_27,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_27, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_27, 14
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_26,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_26, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_26, 9
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_26:
	.ascii	" free of "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25, 13
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_24,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_24, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_24, 5
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_22,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_22, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_22, 19
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_21,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_21, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_21, 18
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_20,"a"
	.align	2
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_20, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_20, 16
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_19,"a"
	.align	2
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_19, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_19, 16
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_17,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_17, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_17, 35
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_16,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_16, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_16, 46
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_15,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_15, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_15, 16
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_14,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_14, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_14, 12
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_11,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_11, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_11, 18
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_10,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_10, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_10, 11
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_9,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_9, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_9, 6
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_8,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_8, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_8, 7
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_6,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_6, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_6, 23
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_5,"a"
	.type	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_5, @object
	.size	g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_5, 12
g_anon_19b2d4c92b72bd639a97312aaf5f7bd6_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCsiXKLB58cYu7_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCsiXKLB58cYu7_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCsiXKLB58cYu7_10amiga_game4play4ROWS, 2252
g__RNvNtCsiXKLB58cYu7_10amiga_game4play4ROWS:
	.zero	2252
	.globl	__umoddi3
	.globl	__udivdi3
