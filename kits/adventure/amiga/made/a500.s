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
	move.l 16(%sp),%a0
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
	move.b (%a2),6(%sp)
	lsl.l #2,%d1
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES,%d1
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
	jeq .L16
	cmp.b #2,6(%sp)
	jeq .L17
	move.b %d1,11(%sp)
	moveq #2,%d0
.L15:
	lsl.w #8,%d0
	move.b 11(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
.L14:
.L11:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L16:
	clr.b %d0
	lsl.w #8,%d0
	move.b 11(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
	jra .L11
.L20:
	st (%a0)
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L17:
	moveq #1,%d0
	lsl.w #8,%d0
	move.b 11(%sp),%d0
	move.w %d0,(%a0)
	move.w %a1,2(%a0)
	move.w %d1,4(%a0)
	jra .L11
	.size	f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press, .-f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far:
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
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	.section	.text.f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,"ax",@progbits
	.align	2
	.type	f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near, @function
f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near:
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
	.size	f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near, .-f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near
	.section	.text.f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along, @function
f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along:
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
	cmp.w #0,%a5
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
	cmp.w #0,%a5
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
	cmp.w #0,%a5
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
	lea g_switch_table__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well,%a0
	move.b (%a0,%d0.l),%d0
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
	cmp.w #0,%a5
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
	moveq #0,%d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk7changes
	.section	.text.f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, @function
f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_:
	lea (-20,%sp),%sp
	movem.l #15904,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%a2
	move.l 56(%sp),%d1
.L116:
	move.l 1200(%a0),%d5
	cmp.l %d5,%d1
	jcc .L117
	move.l %d1,%d0
	lsl.l #4,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 16(%a1),26(%sp)
	move.w 16(%a2),%d1
	move.w 18(%a2),%d0
	move.l 8(%a2),%d3
	move.w 12(%a2),28(%sp)
	move.w 14(%a2),30(%sp)
	cmp.w 26(%sp),%d1
	jeq .L118
.L182:
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
.L119:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jls .L154
.L137:
	move.b %d4,%d2
	subq.b #2,%d2
.L128:
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jeq .L186
.L131:
	cmp.w 16(%a0),%d1
	jeq .L187
.L134:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L131
.L155:
	clr.b %d2
.L115:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L117:
	tst.l %d5
	jeq .L155
	move.w 16(%a2),%d1
	move.w 18(%a2),%d0
	move.l 8(%a2),%d3
	move.w 12(%a2),28(%sp)
	move.w 14(%a2),30(%sp)
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	jra .L119
.L187:
	cmp.w 18(%a0),%d0
	jne .L134
	cmp.l 8(%a0),%d3
	jne .L134
	move.w 28(%sp),%d4
	cmp.w 12(%a0),%d4
	jne .L134
	move.w 30(%sp),%d6
	cmp.w 14(%a0),%d6
	jne .L134
	move.b 20(%a0),%d4
	cmp.b #1,%d4
	jls .L134
	subq.b #2,%d4
	cmp.b %d2,%d4
	jne .L134
	move.b 42(%sp),%d4
	cmp.b 28(%a0),%d4
	jne .L134
	cmp.w 22(%a0),%d5
	jne .L134
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L134
	move.w 32(%sp),%d4
	cmp.w 26(%a0),%d4
	jne .L134
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L134
	move.w 36(%sp),%d4
	cmp.w 2(%a0),%d4
	jne .L134
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L134
	move.w 40(%sp),%d4
	cmp.w 6(%a0),%d4
	jne .L134
.L156:
	moveq #1,%d2
.L120:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L154:
	moveq #2,%d2
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jne .L131
.L186:
	move.b 21(%a2),43(%sp)
.L132:
	cmp.w 16(%a0),%d1
	jeq .L188
.L133:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jeq .L155
.L185:
	cmp.w 16(%a0),%d1
	jne .L133
.L188:
	cmp.w 18(%a0),%d0
	jne .L133
	cmp.l 8(%a0),%d3
	jne .L133
	move.w 28(%sp),%d6
	cmp.w 12(%a0),%d6
	jne .L133
	move.w 30(%sp),%d2
	cmp.w 14(%a0),%d2
	jne .L133
	move.b 20(%a0),%d2
	cmp.b #1,%d2
	jhi .L133
	move.b 43(%sp),%d6
	cmp.b 21(%a0),%d6
	seq %d6
	neg.b %d6
	cmp.b %d2,%d4
	seq %d2
	neg.b %d2
	and.b %d6,%d2
	jeq .L133
	move.b 42(%sp),%d6
	cmp.b 28(%a0),%d6
	jne .L133
	cmp.w 22(%a0),%d5
	jne .L133
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L133
	move.w 32(%sp),%d6
	cmp.w 26(%a0),%d6
	jne .L133
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L133
	move.w 36(%sp),%d6
	cmp.w 2(%a0),%d6
	jne .L133
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L133
	move.w 40(%sp),%d6
	cmp.w 6(%a0),%d6
	jeq .L115
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L185
	jra .L155
.L118:
	cmp.w 18(%a1),%d0
	jne .L182
	cmp.l 8(%a1),%d3
	jne .L182
	move.w 28(%sp),%d2
	cmp.w 12(%a1),%d2
	jne .L182
	move.w 30(%sp),%d4
	cmp.w 14(%a1),%d4
	jne .L182
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	move.b 20(%a1),%d2
	cmp.b #1,%d2
	jls .L189
	cmp.b #1,%d4
	jls .L190
	cmp.b %d2,%d4
	jeq .L191
.L177:
	move.l %d5,%d1
	lsl.l #4,%d1
	sub.l %d5,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a1
	move.b %d4,%d2
	subq.b #2,%d2
	move.w 26(%sp),%d1
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jne .L131
	jra .L186
.L190:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	moveq #2,%d2
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jne .L131
	jra .L186
.L189:
	cmp.b #1,%d4
	jls .L123
	cmp.b #4,%d4
	jne .L177
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L128
.L191:
	cmp.b #4,%d2
	jeq .L123
	move.b 42(%sp),%d6
	cmp.b 28(%a1),%d6
	jne .L177
	move.w 22(%a2),%d1
	cmp.w 22(%a1),%d1
	jeq .L138
	move.l %d5,%d1
	lsl.l #4,%d1
	sub.l %d5,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a1
	move.w 26(%sp),%d1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L128
.L123:
	move.b 21(%a1),%d6
	cmp.b 21(%a2),%d6
	jne .L152
	cmp.b %d2,%d4
	jne .L152
.L130:
	move.b 42(%sp),%d1
	cmp.b 28(%a1),%d1
	jeq .L192
.L152:
	move.w 26(%sp),%d1
.L193:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jhi .L137
	jra .L154
.L192:
	move.w 22(%a2),%d2
	cmp.w 22(%a1),%d2
	jne .L152
.L138:
	move.w 24(%a2),%d6
	cmp.w 24(%a1),%d6
	jne .L152
	move.w 26(%a2),%d1
	cmp.w 26(%a1),%d1
	jne .L152
	move.w (%a2),%d2
	cmp.w (%a1),%d2
	jne .L152
	move.w 2(%a2),%d6
	cmp.w 2(%a1),%d6
	jne .L152
	move.w 4(%a2),%d1
	cmp.w 4(%a1),%d1
	jne .L152
	move.w 6(%a2),%d2
	cmp.w 6(%a1),%d2
	jeq .L156
	move.w 26(%sp),%d1
	jra .L193
	.size	f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, .-f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	.section	.text.f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait, @function
f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait:
.L195:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L194
	move.w #-31744,14676118
.L197:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L197
	move.w #1024,14676118
.L196:
.L194:
	rts
	.size	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait, .-f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw, @function
f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw:
	lea (-36,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 82(%sp),%d6
	move.w 86(%sp),%d7
.L205:
	move.l 76(%sp),%a2
	move.l 8(%a2),%d4
	move.w %d6,%d0
	asr.w #4,%d0
	and.w #15,%d6
	move.w %d0,%d5
	add.w %d4,%d5
	cmp.w #-1,%d0
	jlt .L221
	clr.w 46(%sp)
	move.w #-1,%a1
.L206:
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
	jge .L207
	move.w %d1,%a0
.L207:
	subq.w #1,%d0
	move.w %d0,%d3
	sub.w %a1,%d3
	cmp.w %a0,%d3
	jge .L204
	move.w %d7,%d1
	neg.w %d1
	move.w %d1,38(%sp)
	jmi .L222
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jlt .L223
.L210:
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L204
.L224:
	moveq #12,%d1
	lsl.w %d1,%d6
	cmp.w %a0,%d5
	jge .L215
	move.l #-65536,60(%sp)
.L212:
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
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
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
	jeq .L204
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
.L213:
	addq.l #1,%d5
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.l %d3,14676040
	move.l %d4,14676044
	move.l 38(%sp),14676048
	move.l %d3,14676052
	move.w %d6,14676056
	add.l %d7,%d4
	add.l %d2,%d3
	cmp.l 34(%sp),%d5
	jne .L213
.L204:
	movem.l (%sp)+,#3324
	lea (36,%sp),%sp
	rts
.L223:
	move.w %d1,42(%sp)
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L204
	jra .L224
.L222:
	clr.w 38(%sp)
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jge .L210
	jra .L223
.L221:
	move.w %d0,%d3
	not.w %d3
	move.w %d3,46(%sp)
	move.w %d0,%a1
	jra .L206
.L215:
	moveq #-1,%d1
	move.l %d1,60(%sp)
	jra .L212
	.size	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw, .-f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip, @function
f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip:
	lea (-36,%sp),%sp
	movem.l #16160,-(%sp)
	move.w 90(%sp),%d2
	move.w 94(%sp),%d7
	move.b 99(%sp),29(%sp)
.L226:
	move.w %d2,%d4
	asr.w #4,%d4
	and.w #15,%d2
	move.w %d4,%d6
	add.w 82(%sp),%d6
	cmp.w #-1,%d4
	jlt .L244
	clr.w 42(%sp)
	move.w #-1,%a1
.L227:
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
	jge .L228
	move.w %d0,%d1
.L228:
	move.w %d4,%d0
	subq.w #1,%d0
	move.w %d0,%d4
	sub.w %a1,%d4
	cmp.w %d1,%d4
	jge .L225
	move.w %d7,%d5
	neg.w %d5
	move.w %d5,34(%sp)
	jmi .L245
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jgt .L246
.L231:
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L225
.L247:
	cmp.w %d1,%d6
	jge .L237
	move.l #-65536,56(%sp)
.L233:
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
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #0,14676034
	move.l 56(%sp),14676036
	move.l 76(%sp),%d0
	sub.l %d6,%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	tst.l 30(%sp)
	jeq .L225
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
.L234:
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L238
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
	jne .L234
.L225:
	movem.l (%sp)+,#1276
	lea (36,%sp),%sp
	rts
.L246:
	move.w %a0,40(%sp)
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L225
	jra .L247
.L245:
	clr.w 34(%sp)
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jle .L231
	jra .L246
.L244:
	move.w %d4,%d5
	not.w %d5
	move.w %d5,42(%sp)
	move.w %d4,%a1
	jra .L227
.L237:
	moveq #-1,%d5
	move.l %d5,56(%sp)
	jra .L233
.L238:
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
	jne .L234
	jra .L225
	.size	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip, .-f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L249:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L284
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L251
	clr.l 12(%a2)
	move.l %d1,%d0
	moveq #0,%d2
.L251:
	move.l (%a2),%a0
	cmp.l 20(%a0),%d0
	jls .L252
	cmp.l 24(%a0),%d2
	jcc .L252
	clr.l 16(%a0)
.L252:
	cmp.l 56(%a0),%d0
	jls .L253
	cmp.l 60(%a0),%d2
	jcc .L253
	clr.l 52(%a0)
.L253:
	cmp.l 92(%a0),%d0
	jls .L254
	cmp.l 96(%a0),%d2
	jcc .L254
	clr.l 88(%a0)
.L254:
	cmp.l 128(%a0),%d0
	jls .L255
	cmp.l 132(%a0),%d2
	jcc .L255
	clr.l 124(%a0)
.L255:
	cmp.l 164(%a0),%d0
	jls .L256
	cmp.l 168(%a0),%d2
	jcc .L256
	clr.l 160(%a0)
.L256:
	cmp.l 200(%a0),%d0
	jls .L257
	cmp.l 204(%a0),%d2
	jcc .L257
	clr.l 196(%a0)
.L257:
	cmp.l 236(%a0),%d0
	jls .L258
	cmp.l 240(%a0),%d2
	jcc .L258
	clr.l 232(%a0)
.L258:
	cmp.l 272(%a0),%d0
	jls .L259
	cmp.l 276(%a0),%d2
	jcc .L259
	clr.l 268(%a0)
.L259:
	cmp.l 308(%a0),%d0
	jls .L260
	cmp.l 312(%a0),%d2
	jcc .L260
	clr.l 304(%a0)
.L260:
	cmp.l 344(%a0),%d0
	jls .L261
	cmp.l 348(%a0),%d2
	jcc .L261
	clr.l 340(%a0)
.L261:
	cmp.l 380(%a0),%d0
	jls .L262
	cmp.l 384(%a0),%d2
	jcc .L262
	clr.l 376(%a0)
.L262:
	cmp.l 416(%a0),%d0
	jls .L263
	cmp.l 420(%a0),%d2
	jcc .L263
	clr.l 412(%a0)
.L263:
	cmp.l 452(%a0),%d0
	jls .L264
	cmp.l 456(%a0),%d2
	jcc .L264
	clr.l 448(%a0)
.L264:
	cmp.l 488(%a0),%d0
	jls .L265
	cmp.l 492(%a0),%d2
	jcc .L265
	clr.l 484(%a0)
.L265:
	cmp.l 524(%a0),%d0
	jls .L266
	cmp.l 528(%a0),%d2
	jcc .L266
	clr.l 520(%a0)
.L266:
	cmp.l 560(%a0),%d0
	jls .L267
	cmp.l 564(%a0),%d2
	jcc .L267
	clr.l 556(%a0)
.L267:
	cmp.l 596(%a0),%d0
	jls .L268
	cmp.l 600(%a0),%d2
	jcc .L268
	clr.l 592(%a0)
.L268:
	cmp.l 632(%a0),%d0
	jls .L269
	cmp.l 636(%a0),%d2
	jcc .L269
	clr.l 628(%a0)
.L269:
	cmp.l 668(%a0),%d0
	jls .L270
	cmp.l 672(%a0),%d2
	jcc .L270
	clr.l 664(%a0)
.L270:
	cmp.l 704(%a0),%d0
	jls .L271
	cmp.l 708(%a0),%d2
	jcc .L271
	clr.l 700(%a0)
.L271:
	cmp.l 740(%a0),%d0
	jls .L272
	cmp.l 744(%a0),%d2
	jcc .L272
	clr.l 736(%a0)
.L272:
	cmp.l 776(%a0),%d0
	jls .L273
	cmp.l 780(%a0),%d2
	jcc .L273
	clr.l 772(%a0)
.L273:
	cmp.l 812(%a0),%d0
	jls .L274
	cmp.l 816(%a0),%d2
	jcc .L274
	clr.l 808(%a0)
.L274:
	cmp.l 848(%a0),%d0
	jls .L275
	cmp.l 852(%a0),%d2
	jcc .L275
	clr.l 844(%a0)
.L275:
	cmp.l 884(%a0),%d0
	jls .L276
	cmp.l 888(%a0),%d2
	jcc .L276
	clr.l 880(%a0)
.L276:
	cmp.l 920(%a0),%d0
	jls .L277
	cmp.l 924(%a0),%d2
	jcc .L277
	clr.l 916(%a0)
.L277:
	cmp.l 956(%a0),%d0
	jls .L278
	cmp.l 960(%a0),%d2
	jcc .L278
	clr.l 952(%a0)
.L278:
	cmp.l 992(%a0),%d0
	jls .L279
	cmp.l 996(%a0),%d2
	jcc .L279
	clr.l 988(%a0)
.L279:
	cmp.l 1028(%a0),%d0
	jls .L280
	cmp.l 1032(%a0),%d2
	jcc .L280
	clr.l 1024(%a0)
.L280:
	cmp.l 1064(%a0),%d0
	jls .L281
	cmp.l 1068(%a0),%d2
	jcc .L281
	clr.l 1060(%a0)
.L281:
	cmp.l 1100(%a0),%d0
	jls .L282
	cmp.l 1104(%a0),%d2
	jcc .L282
	clr.l 1096(%a0)
.L282:
	cmp.l 1136(%a0),%d0
	jls .L283
	cmp.l 1140(%a0),%d2
	jcc .L283
	clr.l 1132(%a0)
.L283:
	move.l 16(%a2),%d1
	addq.l #1,%d1
	and.l #31,%d1
	move.l %d1,16(%a2)
	muls.w #36,%d1
	move.l %d2,20(%a0,%d1.l)
	move.l %d0,24(%a0,%d1.l)
	move.l %d0,12(%a2)
	addq.l #1,24(%a2)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L250:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L284:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L288:
	pea g_anon_d8eda730c1b4c9d655022ac10473df74_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow, @function
f__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d2
.L290:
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
	move.w %d3,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d2
	jne .L291
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+38
.L291:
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
.L295:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L296
	cmp.l %d2,%d1
	jcc .L298
	move.b (%a1,%d1.l),%d0
.L300:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L301:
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
.L296:
	cmp.l %d2,%d1
	jcs .L299
.L298:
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
.L299:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L301
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L305:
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
	jne .L306
.L307:
	cmp.l %a5,%d0
	jcc .L323
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L314
.L312:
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
.L324:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L312
.L313:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L306:
	cmp.l %a5,%d0
	jcc .L324
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L313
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
.L323:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L312
.L314:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L307
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L326:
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
	jne .L327
.L328:
	cmp.l %d1,%a0
	jcc .L343
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L328
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L344:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L336
	clr.b %d2
.L327:
	cmp.l %d1,%a0
	jcc .L344
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L327
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L343:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L336
	clr.b %d2
	jra .L328
.L336:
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
.L346:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L347
	cmp.l %d0,%d1
	jcc .L349
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L351:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L352:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L345
	clr.b (%a1)
	clr.b 14(%a0)
.L353:
.L345:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L347:
	cmp.l %d0,%d1
	jcs .L350
.L349:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L352
.L350:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L352
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L357:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCscXyGWT8FOp7_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCscXyGWT8FOp7_17amiga_bare_screen14vertical_blank, @function
f__RNvCscXyGWT8FOp7_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L359:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L362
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
.L360:
	move.l g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L358
	move.l %d0,14676096
	move.w #0,14676104
	moveq #0,%d0
	move.l %d0,g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0
.L361:
.L358:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L362:
	clr.w %d0
	clr.w %d2
	jra .L360
	.size	f__RNvCscXyGWT8FOp7_17amiga_bare_screen14vertical_blank, .-f__RNvCscXyGWT8FOp7_17amiga_bare_screen14vertical_blank
	.section	.text.f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem, @function
f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem:
	lea (-28,%sp),%sp
	movem.l #16176,-(%sp)
	move.l 64(%sp),%a2
	move.l 68(%sp),%d2
	move.l 72(%sp),%d3
	move.l 76(%sp),%d4
	move.l 80(%sp),%d5
.L369:
	move.l %d2,%d7
	moveq #0,%d6
	move.l %d7,40(%sp)
	move.l %d5,%a3
	move.l %d4,%a1
	sub.l %a0,%a0
	tst.l %d5
	jeq .L370
	cmp.w #0,%a0
	jne .L370
	cmp.w #0,%a1
	jne .L370
	move.l %d3,44(%sp)
	move.l %d6,%d0
	or.l %d7,%d0
	jne .L412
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
.L373:
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L370:
	move.l %d6,%d1
	or.l %d7,%d1
	jeq .L392
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcs .L392
	cmp.w #0,%a0
	jne .L420
	cmp.w #0,%a1
	jeq .L393
.L420:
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
	jlt .L375
.L419:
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
.L377:
	move.l %d2,%d0
	move.l %d3,%d1
	sub.l %d7,%d1
	subx.l %d6,%d0
	jmi .L380
	move.l %a1,%d2
	move.l %a0,%d3
	or.l %d3,%d2
	move.l %d2,%a1
	move.l %d4,%d2
	move.l %d5,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L413
	move.l %d0,%d2
	move.l %d1,%d3
.L380:
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %a0,%d0
	lsr.l #1,%d0
	move.l %d0,%a0
	jra .L377
.L412:
	cmp.l 40(%sp),%d5
	jls .L414
	move.l %d7,-(%sp)
	jsr __clzsi2
	move.l %d0,%d7
	move.l %d5,(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	cmp.l %d0,%d7
	jeq .L415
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
	jlt .L386
	move.l %d5,%d0
	move.l %a1,%d6
	lsl.l %d6,%d0
	moveq #0,%d1
	clr.l 40(%sp)
.L388:
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	move.l %d6,%d4
	move.l %d7,%d5
	tst.l %d4
	jlt .L391
	move.l %a0,%d6
	or.l %d6,40(%sp)
	clr.l %d6
	moveq #-1,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L416
	move.l %d4,%d2
	move.l %d5,%d3
.L391:
	lsr.l #1,%d0
	roxr.l #1,%d1
	move.l %a0,%d7
	lsr.l #1,%d7
	move.l %d7,%a0
	jra .L388
.L392:
	moveq #0,%d6
	clr.l 40(%sp)
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L414:
	cmp.l 40(%sp),%d5
	jeq .L417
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
	jls .L384
	move.l 48(%sp),%d2
	move.l 44(%sp),%d3
	move.l %d4,%d0
	move.l %d5,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L373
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
.L389:
	move.l %d2,%d4
	move.l %d3,%d5
	move.l 32(%sp),%d7
	sub.l 36(%sp),%d5
	subx.l %d7,%d4
	move.l %d4,52(%sp)
	move.l %d5,56(%sp)
	tst.l %d4
	jlt .L390
	move.l %a0,%d0
	or.l %d0,40(%sp)
	clr.l %d0
	moveq #-1,%d1
	sub.l %d1,%d5
	subx.l %d0,%d4
	jls .L418
	move.l 52(%sp),%d2
	move.l 56(%sp),%d3
.L390:
	move.l 32(%sp),%d4
	move.l 36(%sp),%d5
	lsr.l #1,%d4
	roxr.l #1,%d5
	move.l %d4,32(%sp)
	move.l %d5,36(%sp)
	move.l %a0,%d5
	lsr.l #1,%d5
	move.l %d5,%a0
	jra .L389
.L393:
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
	jge .L419
.L375:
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
	jra .L377
.L415:
	move.l #-2147483648,%a0
	moveq #31,%d6
.L386:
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
	jra .L388
.L413:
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
.L416:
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
.L384:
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
.L417:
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
.L418:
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
	.size	f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem, .-f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L422:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L423:
	tst.l (%a0)
	jeq .L430
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L423
	tst.b 2342(%a1)
	jne .L424
	move.b #2,2342(%a1)
.L424:
	moveq #0,%d0
.L426:
	addq.l #4,%sp
	rts
.L430:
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
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_12_llvm_3359195370253076553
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
.L434:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L476
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	moveq #0,%d0
.L439:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L440
	move.l %a4,%d4
.L440:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L451
	cmp.l %d7,%a5
	jcs .L451
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L442
	cmp.l %d6,%d2
	jhi .L442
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
	jeq .L446
	cmp.l %d6,%d2
	jeq .L477
	cmp.l %d5,%a4
	jcs .L462
.L450:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L451
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L478
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L451
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L451
.L455:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L457:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L457
	move.l %d7,%d1
	add.l %d3,%d1
.L456:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L458:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L464
	tst.b 47(%sp)
	jeq .L462
.L464:
	cmp.l %d6,%d2
	jcc .L451
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L444
	and.l #255,%d5
	jra .L439
.L478:
	cmp.l %d6,%d2
	jcc .L451
	moveq #15,%d3
.L453:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	moveq #0,%d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L454
	cmp.l %d6,%d2
	jcs .L453
.L451:
	clr.w %d0
.L436:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L446:
	cmp.l %d5,%a4
	jcs .L462
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L462
.L449:
	cmp.l %d6,%d2
	jcs .L450
	clr.w %d0
	jra .L436
.L444:
	cmp.l %d6,%d0
	jeq .L451
	moveq #15,%d5
.L445:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	moveq #0,%d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L439
	cmp.l %d6,%d0
	jne .L445
	clr.w %d0
	jra .L436
.L454:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L451
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L451
	move.l %d7,%d1
	tst.l %d3
	jne .L455
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L458
.L476:
	moveq #0,%d2
	jra .L458
.L462:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L477:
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
.L442:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L480:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748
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
.L482:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L483
	tst.b %d1
	jeq .L484
	and.l #255,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (%a1,%d1.l),%a0
	moveq #0,%d0
.L486:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L487
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L486
.L484:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L487:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L483:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point:
	movem.l #8240,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d0
	move.b 27(%sp),%d2
.L495:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L496
	cmp.b 514(%a0),%d2
	jeq .L494
.L496:
	move.l %d0,510(%a0)
	move.b %d1,514(%a0)
	move.l 538(%a0),%a1
	move.l 40(%a1),%d1
	mulu.w #68,%d0
	addq.l #4,%d0
	move.l %d0,%a0
	add.l 44(%a1),%a0
	cmp.l %d1,%a0
	jhi .L498
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L498
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L502
.L500:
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
	jne .L500
.L494:
	movem.l (%sp)+,#3076
	rts
.L502:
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
	jeq .L494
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
	jne .L502
	jra .L494
.L498:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game, @function
f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game:
	subq.l #8,%sp
	movem.l #8230,-(%sp)
	move.l 28(%sp),%a5
.L507:
	cmp.l #511,36(%sp)
	jls .L508
	cmp.w #0,%a5
	jeq .L519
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
	jeq .L514
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L515
	tst.l %d1
	jeq .L520
	move.l #66304,%d0
	move.w #3,%a0
.L510:
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
.L506:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L520:
	move.w #0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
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
	jeq .L521
.L512:
	move.w #-1,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+12
	moveq #0,%d0
.L513:
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L519:
	moveq #0,%d1
	moveq #1,%d0
	swap %d0
	move.w #1,%a0
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
	jra .L506
.L515:
	moveq #1,%d0
	swap %d0
	move.w #1,%a0
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
	jra .L506
.L521:
	move.l 32(%sp),%a2
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L512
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
	move.w %d1,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+10
	move.w 42(%sp),g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+12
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
.L514:
	move.l #65792,%d0
	move.w #2,%a0
	move.w %a0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+6
	or.l %d1,%d0
	jra .L506
.L508:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_31_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game, .-f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	move.l %d2,-(%sp)
.L523:
	move.w 30(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	move.l 24(%sp),%a1
	add.l %d0,%a1
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L524
	tst.b %d1
	jeq .L522
	moveq #0,%d0
	move.b %d1,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	lea (%a1,%a0.l),%a0
.L527:
	subq.l #1,%d0
	cmp.b #1,-1(%a0)
	jeq .L542
	subq.l #4,%a0
	cmp.l %a1,%a0
	jne .L527
.L526:
.L522:
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L542:
	cmp.b %d1,%d0
	jcc .L522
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
	jeq .L522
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
	jne .L522
	move.l 16(%sp),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l %d0,%d1
	jcs .L522
	clr.w 2252(%a0)
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L524:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds:
	movem.l #15872,-(%sp)
	move.b 31(%sp),%d5
.L544:
	move.l 24(%sp),%a0
	move.b 2248(%a0),%d0
	moveq #0,%d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L545
	cmp.b #7,%d0
	jhi .L567
	tst.b %d0
	jne .L568
	movem.l (%sp)+,#124
	rts
.L567:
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
.L550:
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
	jne .L551
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L550
.L551:
	cmp.l %a1,%d4
	jeq .L558
	sub.l %a1,%d4
	sub.l %a0,%a0
	lea (1744,%a1),%a1
	add.l 24(%sp),%a1
.L552:
	cmp.b (%a1,%a0.l),%d5
	jeq .L559
	addq.l #1,%a0
	cmp.l %d4,%a0
	jne .L552
.L558:
	clr.b %d0
	movem.l (%sp)+,#124
	rts
.L568:
	move.l 24(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 24(%sp),%d1
.L553:
	cmp.b (%a0),%d5
	jeq .L559
.L569:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L558
	cmp.b (%a0),%d5
	jne .L569
.L559:
	moveq #1,%d0
.L548:
.L554:
	movem.l (%sp)+,#124
	rts
.L545:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L571:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L572
	tst.b %d0
	jeq .L570
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a0,%d1
	add.l %d0,%d1
.L575:
	move.b 2(%a0),%d0
	and.b #6,%d0
	jne .L578
	cmp.b #1,3(%a0)
	jeq .L578
	addq.l #4,%a0
	cmp.l %d1,%a0
	jne .L575
.L570:
	rts
.L578:
	moveq #1,%d0
.L573:
	rts
.L572:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L584:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d0
.L585:
	tst.l (%a0)
	jeq .L586
	cmp.b #6,9(%a0)
	jeq .L587
.L586:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L585
.L592:
	clr.w %d0
.L588:
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L587:
	move.w %d0,%d1
	muls.w #110,%d1
	add.l #800,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	move.b 107(%a0),%d2
	cmp.b #24,%d2
	jhi .L589
	moveq #0,%d1
	move.b %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l %d1,%a0
	tst.b %d2
	jeq .L592
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L592
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L589:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L597:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L609
	move.b 9(%a1),%d0
	jeq .L605
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L610
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L610:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	moveq #0,%d1
.L600:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L611
.L601:
	cmp.l %d1,%d0
	jeq .L605
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L600
.L605:
	clr.w %d0
	moveq #0,%d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L611:
	cmp.b (%a1),%d4
	jne .L601
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L601
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L609:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L613:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L615
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L615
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
.L615:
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
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L620:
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
	jcc .L630
	cmp.l %a4,%a5
	jne .L620
	pea g_anon_d8eda730c1b4c9d655022ac10473df74_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L630:
	move.l 80(%a2),%d0
	move.l %a5,%a0
.L622:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L624
	move.b (%a0),(%a2,%d0.l)
	move.l 80(%a2),%d0
	addq.l #1,%d0
	move.l %d0,80(%a2)
.L624:
	addq.l #1,%a0
	cmp.l %a0,%d3
	jne .L622
	movem.l (%sp)+,#15372
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L632:
	move.b 2250(%a3),%d3
	jeq .L633
	moveq #0,%d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a4
.L634:
	tst.w (%a2)
	jeq .L636
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L638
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
.L636:
	cmp.l %d4,%d2
	jeq .L633
.L635:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L634
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L633:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L638:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L648:
	move.w 42(%sp),%d0
	muls.w #110,%d0
	move.l %d0,%d1
	add.l #800,%d1
	lea (%a3,%d1.l),%a0
	tst.b 107(%a0)
	jeq .L650
	clr.b 107(%a0)
	move.l 2252(%a3),%d4
	move.l 2256(%a3),%d5
	move.l %d4,%d2
	and.l #65536,%d2
	moveq #0,%d3
	move.l %d2,%d1
	or.l %d3,%d1
	jne .L672
.L650:
	lea (%a3,%d0.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L652
	moveq #0,%d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a5
.L653:
	cmp.l (%a2),%d4
	jeq .L655
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L656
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
.L655:
	cmp.l %d5,%d2
	jeq .L652
.L654:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L653
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L652:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L657:
	cmp.b #2,(%a0)
	jeq .L658
	cmp.l -9(%a0),%d4
	jeq .L673
.L658:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L657
.L676:
	cmp.l 2228(%a3),%d4
	jne .L659
	tst.w 2240(%a3)
	jeq .L659
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L659:
	cmp.l 2224(%a3),%d4
	jeq .L674
.L660:
	cmp.b #2,908(%a4)
	jeq .L675
.L661:
.L647:
	movem.l (%sp)+,#15420
	rts
.L673:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L657
	jra .L676
.L675:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L674:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L647
	jra .L675
.L672:
	move.w %d4,%d5
	swap %d5
	cmp.l 96(%a0),%d5
	jne .L650
	clr.w 2252(%a3)
	jra .L650
.L656:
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
.L678:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L677
	move.w 2(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	lea (%a0,%d0.l),%a1
	move.b 107(%a1),%d0
	cmp.b #23,%d0
	jls .L680
	tst.b 2342(%a0)
	jne .L681
	move.b #2,2342(%a0)
.L681:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
.L680:
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d1,(%a1,%d0.l)
	addq.b #1,107(%a1)
.L679:
.L677:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw, @function
f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw:
	movem.l #16184,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%d1
	move.l 60(%sp),%a3
	move.l 64(%sp),%d4
	move.b 59(%sp),%d0
.L688:
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L689
	move.b 1(%a0),%d3
	moveq #0,%d5
	move.b %d3,%d5
	muls.w %d3,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d1,%d0
	jhi .L714
	sub.l %d0,%d1
	cmp.l %d5,%d1
	jcs .L693
	move.w %d5,%d2
	mulu.w #13,%d2
	cmp.l %d1,%d2
	jhi .L693
	tst.l 72(%sp)
	jeq .L694
	lea (%a0,%d0.l),%a4
	move.l 72(%sp),%d6
	add.l 68(%sp),%d6
	move.l 68(%sp),%a2
	tst.b %d3
	jeq .L715
.L696:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L697
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %d4,%a0
	jhi .L694
	tst.b %d0
	jne .L716
.L699:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L696
.L694:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L716:
	move.l %a3,%d7
	and.l #15,%d7
	move.l %d7,-(%sp)
	move.l 48(%sp),-(%sp)
	move.l %a3,%d0
	lsr.l #3,%d0
	and.l #536870910,%d0
	move.l 48(%sp),%a0
	pea (%a0,%d0.l)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d5,%d0
	pea (%a4,%d0.l)
	jsr letter
	lea (16,%sp),%sp
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L696
	jra .L694
.L697:
	moveq #0,%d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d0,%d4
	jcs .L694
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L696
	jra .L694
.L689:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L715:
	pea g_anon_d8eda730c1b4c9d655022ac10473df74_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L693:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L714:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw, .-f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	.section	.text.f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15928,-(%sp)
	move.l 64(%sp),%a3
	move.w 70(%sp),%d5
	move.b 75(%sp),%d4
.L718:
	cmp.b #4,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a3),%d3
	jeq .L719
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L720:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L720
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
	cmp.l 76(%sp),%d2
	jhi .L719
	move.l %d3,168(%a3)
	cmp.b #4,%d4
	jeq .L914
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d6
	lea __mulsi3,%a4
	move.l 34(%sp),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jne .L915
.L726:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d2
	move.l %d2,-(%sp)
	move.l 38(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d2
	jne .L730
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d2
	move.l %d2,-(%sp)
	move.l 38(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d2
	jne .L916
.L731:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.l 28(%a3),%d2
	move.l 24(%a3),%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jne .L917
.L719:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jne .L918
.L748:
	cmp.l #-2147483648,172(%a3)
	jeq .L755
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L753:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L753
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
	cmp.l 76(%sp),%d2
	jls .L919
.L755:
	move.l 176(%a3),%d0
	btst #0,%d5
	jeq .L764
.L925:
	cmp.b #6,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	or.l #-2147483646,%d3
	cmp.l %d3,%d0
	jeq .L717
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L766:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L766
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
	cmp.l 76(%sp),%d2
	jhi .L717
	move.l %d3,176(%a3)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d4
	jeq .L920
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d6
	move.l 24(%a3),%d5
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L780
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a0
	moveq #0,%d3
	move.l %a2,%d0
	move.l %a0,%a2
	move.l %a3,%d4
	move.l %d0,%a3
.L778:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	tst.l %d2
	jne .L816
	move.w #1018,%d0
.L779:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L778
	move.l %a3,%a2
	move.l %d4,%a3
.L780:
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_8b1e7af295ab72c60f9597e57c98ead2_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d3
	moveq #15,%d1
	and.l %d0,%d1
	lea (48,%sp),%sp
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.w %d3,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	move.w %a0,%d2
	add.w #19,%d2
	cmp.w %d2,%d1
	jge .L775
	move.w %d1,%d2
.L775:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L776
	moveq #71,%d5
.L776:
	cmp.w #19,%d2
	jle .L717
	cmp.w #59,%d1
	jgt .L921
.L717:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L918:
	cmp.b #5,%d4
	seq %d3
	neg.b %d3
	move.l #-2147483646,%d6
	or.b %d3,%d6
.L749:
	cmp.l 172(%a3),%d6
	jeq .L755
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L759:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L759
	move.l %d2,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	move.l %a0,%d2
	add.l %a0,%d2
	add.l %d0,%d2
	lsl.l #3,%d2
	sub.l %d0,%d2
	lsl.l #3,%d2
	add.l %d2,%d0
	add.l %d0,%d1
	cmp.l 76(%sp),%d1
	jhi .L755
	move.l %d6,172(%a3)
	tst.b %d3
	jeq .L922
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),42(%sp)
	move.l 24(%a3),%d2
	lea __mulsi3,%a4
	move.l %d2,-(%sp)
	move.l 46(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d2
	jne .L788
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_8b1e7af295ab72c60f9597e57c98ead2_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d3
	moveq #15,%d1
	and.l %d0,%d1
	lea (48,%sp),%sp
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.w %d3,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	move.w %a0,%d0
	add.w #19,%d0
	cmp.w %d0,%d1
	jlt .L923
.L789:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L924
.L790:
	cmp.w #19,%d0
	jle .L755
	cmp.w #44,%d1
	jle .L755
	add.w #-19,%d0
	move.w %d0,44(%sp)
	move.l 12(%a3),54(%sp)
	move.l 24(%a3),46(%sp)
	move.l 46(%sp),-(%sp)
	move.l %d3,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%a4
	move.w 44(%sp),%d0
	add.l %d0,%d0
	move.l %a4,%d1
	sub.l %d0,%d1
	move.l %d1,50(%sp)
	jsr (%a2)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w 44(%sp),%d1
	add.w %d1,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w 52(%sp),14676064
	move.w 52(%sp),14676070
	tst.l 46(%sp)
	jeq .L755
	move.l %a4,%d0
	add.l %a4,%d0
	add.l %a4,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l %a4,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 54(%sp),%a0
	lea 38(%a0,%d0.l),%a4
	lsl.w #6,%d2
	add.w #-2816,%d2
	or.w 44(%sp),%d2
	move.w %d2,42(%sp)
	moveq #0,%d2
	move.l %a3,50(%sp)
	move.w %d5,54(%sp)
	move.b %d4,%d5
	move.w 42(%sp),%d4
	move.l %a2,%a3
	move.l 46(%sp),%a2
.L805:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L823
	move.w #2826,%d0
.L806:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d4,14676056
	add.l %d3,%a4
	addq.l #1,%d2
	cmp.l %a2,%d2
	jne .L805
	move.l 50(%sp),%a3
	move.b %d5,%d4
	move.w 54(%sp),%d5
	move.l 176(%a3),%d0
	btst #0,%d5
	jne .L925
.L764:
	cmp.l #-2147483648,%d0
	jeq .L717
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
.L767:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L767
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
	cmp.l 76(%sp),%d2
	jhi .L717
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d4
	move.l 24(%a3),%d3
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d3
	jeq .L717
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	moveq #0,%d2
.L768:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L717
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L768
	jra .L717
.L919:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d3
	move.l 24(%a3),%d2
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d2
	jeq .L755
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 12(%a3),%a4
	lea 36(%a4,%d0.l),%a4
	moveq #0,%d6
.L763:
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jeq .L755
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jne .L763
	jra .L755
.L915:
	move.b #1,42(%sp)
	moveq #36,%d2
	add.l 12(%a3),%d2
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d2
	moveq #0,%d3
	move.l %a3,46(%sp)
	move.w %d4,%a3
	move.l 34(%sp),%d4
	move.l %a4,34(%sp)
	move.w %d5,%a4
	move.b 42(%sp),%d5
.L723:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d5,%d0
	jne .L809
	move.w #778,%d0
.L724:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #1858,14676056
	add.l %d4,%d2
	addq.l #1,%d3
	cmp.l %d6,%d3
	jne .L723
	move.w %a4,%d5
	move.w %a3,%d4
	move.l 46(%sp),%a3
	move.l 34(%sp),%a4
.L725:
	cmp.b #4,%d4
	jne .L726
.L808:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d6
	move.l %d6,-(%sp)
	move.l 38(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L743
	moveq #38,%d2
	add.l 12(%a3),%d2
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d2
	moveq #0,%d3
	move.l %a4,42(%sp)
	move.w %d4,%a4
	move.l %d6,%d4
	move.l 34(%sp),%d6
.L741:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L813
	move.w #778,%d0
.L742:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d4,%d3
	jne .L741
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L743:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d6
	move.l %d6,-(%sp)
	move.l 38(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L728
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	move.l 12(%a3),%a0
	add.l %d0,%a0
	lea 38(%a0,%d1.l),%a0
	moveq #0,%d2
	move.l %a4,42(%sp)
	move.w %d4,%a4
	move.l %a3,%d4
	move.l %a2,%a3
	move.l %a0,%a2
	move.l 34(%sp),%d3
.L746:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L814
	move.w #778,%d0
.L747:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d3,%a2
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L746
	move.l %a3,%a2
	move.l %d4,%a3
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L728:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d6
	move.l %d6,-(%sp)
	move.l 38(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L744
	moveq #38,%d2
	add.l 12(%a3),%d2
	move.l %d0,%d1
	lsl.l #4,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d2
	moveq #0,%d3
	move.l %a3,42(%sp)
	move.l %a2,%a3
	move.l %d6,%a2
	move.l 34(%sp),%d6
.L750:
	jsr (%a3)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L815
	move.w #778,%d0
.L751:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %a2,%d3
	jne .L750
	move.l 42(%sp),%a3
.L744:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L748
	move.l #-2147483646,%d6
	clr.b %d3
	jra .L749
.L916:
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	move.l 12(%a3),%a0
	add.l %d0,%a0
	lea 38(%a0,%d1.l),%a0
	moveq #0,%d3
	move.l %a3,42(%sp)
	move.l %a4,46(%sp)
	move.w %d5,%a4
	move.b %d4,%d5
	move.l %d2,%d4
	move.l %a2,%a3
	move.l %a0,%a2
	move.l 34(%sp),%d6
.L737:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L926
	move.w #778,%d0
.L738:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d4,%d3
	jne .L737
	move.b %d5,%d4
	move.w %a4,%d5
	move.l 46(%sp),%a4
	move.l %a3,%a2
	move.l 42(%sp),%a3
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d0
	move.l %d0,14676036
	move.l 28(%a3),%d2
	move.l 24(%a3),%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L719
	jra .L917
.L730:
	moveq #38,%d3
	add.l 12(%a3),%d3
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d3
	moveq #0,%d6
	move.l %a3,42(%sp)
	move.w %d4,%a3
	move.l 34(%sp),%d4
	move.l %a4,34(%sp)
	move.w %d5,%a4
	move.l %d2,%d5
.L733:
	move.l %d6,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #2,%d2
	jeq .L927
	move.w #778,%d0
.L734:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d4,%d3
	cmp.l %d5,%d6
	jne .L733
	move.w %a4,%d5
	move.w %a3,%d4
	move.l 42(%sp),%a3
	move.l 34(%sp),%a4
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-64,%d1
	move.l %d1,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d2
	move.l %d2,-(%sp)
	move.l 38(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #2,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d2
	jeq .L731
	jra .L916
.L917:
	moveq #38,%d3
	add.l 12(%a3),%d3
	move.l %d0,%d1
	lsl.l #4,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d3
	sub.l %a4,%a4
	move.l %a3,34(%sp)
	move.l %a2,%a3
	move.l %d6,%a2
	move.l %d2,%d6
.L739:
	move.l %a4,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%a4
	subq.l #2,%d2
	jeq .L928
	move.w #778,%d0
.L740:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d6,%d3
	cmp.l %a2,%a4
	jne .L739
	move.l 34(%sp),%a3
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L748
	jra .L918
.L809:
	move.w #1018,%d0
	jra .L724
.L926:
	move.w #1018,%d0
	jra .L738
.L928:
	move.w #1018,%d0
	jra .L740
.L927:
	move.w #1018,%d0
	jra .L734
.L814:
	move.w #1018,%d0
	jra .L747
.L815:
	move.w #1018,%d0
	jra .L751
.L813:
	move.w #1018,%d0
	jra .L742
.L816:
	move.w #778,%d0
	jra .L779
.L914:
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),34(%sp)
	move.l 24(%a3),%d6
	lea __mulsi3,%a4
	move.l %d6,-(%sp)
	move.l 38(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jeq .L808
	move.b #2,42(%sp)
	moveq #36,%d2
	add.l 12(%a3),%d2
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d2
	moveq #0,%d3
	move.l %a3,46(%sp)
	move.w %d4,%a3
	move.l 34(%sp),%d4
	move.l %a4,34(%sp)
	move.w %d5,%a4
	move.b 42(%sp),%d5
	jra .L723
.L922:
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a2
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),42(%sp)
	move.l 24(%a3),%d2
	lea __mulsi3,%a4
	move.l %d2,-(%sp)
	move.l 46(%sp),-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d2
	jne .L792
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),42(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 50(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_8b1e7af295ab72c60f9597e57c98ead2_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d6
	moveq #15,%d1
	and.l %d0,%d1
	lea (48,%sp),%sp
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.w %d6,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d6,%d1
	asr.w #1,%d1
	move.w %a0,%d3
	add.w #19,%d3
	cmp.w %d3,%d1
	jlt .L929
.L793:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L930
.L794:
	cmp.w #19,%d3
	jle .L755
	cmp.w #44,%d1
	jle .L755
	add.w #-19,%d3
	move.l 12(%a3),54(%sp)
	move.l 24(%a3),46(%sp)
	move.l 46(%sp),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%a4
	move.l %d3,%d0
	add.l %d0,%d0
	move.l %a4,%d1
	sub.l %d0,%d1
	move.l %d1,50(%sp)
	jsr (%a2)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d3,%d1
	add.w %d3,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w 52(%sp),14676064
	move.w 52(%sp),14676070
	tst.l 46(%sp)
	jeq .L755
	move.l %a4,%d0
	add.l %a4,%d0
	add.l %a4,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l %a4,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 54(%sp),%a0
	lea 38(%a0,%d0.l),%a4
	lsl.w #6,%d2
	add.w #-2816,%d2
	or.w %d3,%d2
	moveq #0,%d3
	move.l %a3,50(%sp)
	move.w %d5,54(%sp)
	move.w %d2,%d5
	move.b %d4,59(%sp)
	move.l 46(%sp),%d4
	move.l %a2,%a3
	move.l %d6,%a2
	move.l 42(%sp),%d6
.L800:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L931
	move.w #2826,%d0
.L801:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d5,14676056
	add.l %a2,%a4
	cmp.l %d4,%d3
	jne .L800
	move.l 50(%sp),%a3
	move.w 54(%sp),%d5
	move.b 59(%sp),%d4
	jra .L755
.L920:
	jsr (%a2)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #2097150,14676036
	move.l 28(%a3),%d6
	move.l 24(%a3),%d5
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #4,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jne .L770
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_8b1e7af295ab72c60f9597e57c98ead2_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d3
	moveq #15,%d1
	and.l %d0,%d1
	lea (48,%sp),%sp
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.w %d3,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	move.w %a0,%d2
	add.w #19,%d2
	cmp.w %d2,%d1
	jlt .L932
.L771:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L933
.L772:
	cmp.w #19,%d2
	jle .L717
.L936:
	cmp.w #59,%d1
	jle .L717
	add.w #-19,%d2
	move.l 12(%a3),38(%sp)
	move.l 24(%a3),%d6
	move.l %d6,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%a3
	move.l %d2,%d0
	add.l %d0,%d0
	move.l %a3,%a4
	sub.l %d0,%a4
	jsr (%a2)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d2,%d1
	add.w %d2,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w %a4,14676064
	move.w %a4,14676070
	tst.l %d6
	jeq .L717
	move.l %a3,%d0
	lsl.l #4,%d0
	sub.l %a3,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l %a3,%d0
	move.l 38(%sp),%a0
	lea 38(%a0,%d0.l),%a3
	lsl.w #6,%d5
	add.w #-3776,%d5
	or.w %d2,%d5
	moveq #0,%d2
.L786:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L819
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L786
.L939:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L930:
	moveq #56,%d2
	jra .L794
.L929:
	move.w %d1,%d3
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L794
	jra .L930
.L792:
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 12(%a3),%a0
	add.l %d0,%a0
	moveq #0,%d6
	move.l %a3,46(%sp)
	move.l %a4,50(%sp)
	move.w %d5,%a4
	move.b %d4,%d5
	move.l %d2,%d4
	move.l %a2,%a3
	lea (36,%a0),%a2
	move.l 42(%sp),%d3
.L796:
	move.l %d6,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L820
	move.w #1018,%d0
.L797:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d3,%a2
	cmp.l %d4,%d6
	jne .L796
	move.b %d5,%d4
	move.w %a4,%d5
	move.l 50(%sp),%a4
	move.l %a3,%a2
	move.l 46(%sp),%a3
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),42(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 50(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_8b1e7af295ab72c60f9597e57c98ead2_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d6
	moveq #15,%d1
	and.l %d0,%d1
	lea (48,%sp),%sp
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.w %d6,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d6,%d1
	asr.w #1,%d1
	move.w %a0,%d3
	add.w #19,%d3
	cmp.w %d3,%d1
	jge .L793
	jra .L929
.L924:
	moveq #56,%d2
	jra .L790
.L923:
	move.w %d1,%d0
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L790
	jra .L924
.L788:
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 12(%a3),%a0
	add.l %d0,%a0
	moveq #0,%d6
	move.l %a3,46(%sp)
	move.l %a4,50(%sp)
	move.w %d5,%a4
	move.b %d4,%d5
	move.l %d2,%d4
	move.l %a2,%a3
	lea (36,%a0),%a2
	move.l 42(%sp),%d3
.L802:
	move.l %d6,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #1,%d2
	jeq .L934
	move.w #778,%d0
.L803:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d3,%a2
	cmp.l %d4,%d6
	jne .L802
	move.b %d5,%d4
	move.w %a4,%d5
	move.l 50(%sp),%a4
	move.l %a3,%a2
	move.l 46(%sp),%a3
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_8b1e7af295ab72c60f9597e57c98ead2_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d3
	moveq #15,%d1
	and.l %d0,%d1
	lea (48,%sp),%sp
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.w %d3,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	move.w %a0,%d0
	add.w #19,%d0
	cmp.w %d0,%d1
	jge .L789
	jra .L923
.L921:
	add.w #-19,%d2
	move.l 12(%a3),38(%sp)
	move.l 24(%a3),%d6
	move.l %d6,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%a3
	move.l %d2,%d0
	add.l %d0,%d0
	move.l %a3,%a4
	sub.l %d0,%a4
	jsr (%a2)
	move.w #0,14676034
	moveq #-1,%d1
	move.l %d1,14676036
	move.w %d2,%d1
	add.w %d2,%d1
	moveq #44,%d0
	sub.w %d1,%d0
	move.w %d0,14676068
	move.w %a4,14676064
	move.w %a4,14676070
	tst.l %d6
	jeq .L717
	move.l %a3,%d0
	lsl.l #4,%d0
	sub.l %a3,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l %a3,%d0
	move.l 38(%sp),%a0
	lea 38(%a0,%d0.l),%a3
	lsl.w #6,%d5
	add.w #-3776,%d5
	or.w %d2,%d5
	move.w %d5,%a4
	moveq #0,%d5
.L781:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L935
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L781
.L938:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L933:
	moveq #71,%d5
	cmp.w #19,%d2
	jgt .L936
	jra .L717
.L932:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L772
	jra .L933
.L770:
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a0
	moveq #0,%d3
	move.l %a2,%d0
	move.l %a0,%a2
	move.l %a3,%d4
	move.l %d0,%a3
.L783:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L937
	move.w #778,%d0
.L784:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L783
	move.l %a3,%a2
	move.l %d4,%a3
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_8b1e7af295ab72c60f9597e57c98ead2_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d3
	moveq #15,%d1
	and.l %d0,%d1
	lea (48,%sp),%sp
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.w %d3,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	move.w %a0,%d2
	add.w #19,%d2
	cmp.w %d2,%d1
	jge .L771
	jra .L932
.L820:
	move.w #778,%d0
	jra .L797
.L934:
	move.w #1018,%d0
	jra .L803
.L937:
	move.w #1018,%d0
	jra .L784
.L823:
	move.w #3066,%d0
	jra .L806
.L935:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L781
	jra .L938
.L931:
	move.w #3066,%d0
	jra .L801
.L819:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L786
	jra .L939
	.size	f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE3newBX_:
	subq.l #4,%sp
	movem.l #15920,-(%sp)
	move.l 36(%sp),%a3
	move.l 40(%sp),%a0
	move.l 52(%sp),%d0
.L941:
	move.l 8(%a0),%d1
	move.l 4(%a0),%a1
	sub.l %d1,%a1
	cmp.w #519,%a1
	jls .L942
	move.l (%a0),%a1
	move.l %d1,%d2
	add.l #520,%d2
	move.l %d2,8(%a0)
	cmp.w #0,%a1
	jeq .L942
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
	jne .L964
	move.w #-7887,308(%a2)
	move.w #-2,310(%a2)
	move.w #154,%a1
	move.w #156,%a0
	move.l %a2,%d1
	add.l #308,%d1
.L946:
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
.L947:
	move.w %d5,%a1
	add.w %d0,%a1
	move.w %a1,(%a0)
	lea (2,%a0),%a1
	move.w #0,(%a1)
	move.l %d0,%d3
	addq.l #2,%d0
	moveq #31,%d6
	cmp.l %d1,%d6
	jeq .L965
.L951:
	addq.l #1,%d1
	addq.l #4,%a0
	cmp.l %d4,%d1
	jne .L947
.L949:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L942:
	move.b #2,17(%a3)
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L945:
.L964:
	move.l 44(%sp),%a0
	move.l (%a0),%d1
	lea (308,%a2),%a0
	moveq #0,%d3
	moveq #101,%d0
	not.b %d0
.L948:
	move.w %d0,%a1
	lea (70,%a1),%a1
	move.w %a1,(%a0)
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	move.w %d5,2(%a0)
	cmp.l #258,%d0
	jeq .L949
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
	jeq .L966
	move.l %a1,%d0
	jra .L948
.L965:
	cmp.l #257,%d3
	jhi .L949
	ext.l %d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	move.w #-7631,(%a0)
	lea 2(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #255,%d3
	jhi .L949
	lea 4(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 6(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #253,%d3
	jhi .L949
	lea 8(%a2,%d0.l),%a0
	move.w #-7375,(%a0)
	lea 10(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #251,%d3
	jhi .L949
	lea 12(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 14(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #249,%d3
	jhi .L949
	lea 16(%a2,%d0.l),%a0
	move.w #-7167,(%a0)
	lea 18(%a2,%d0.l),%a0
	move.w #-256,(%a0)
	move.w %d2,%d1
	moveq #12,%d6
	lsl.w %d6,%d1
	and.w #28672,%d1
	add.w %d2,%d2
	and.w #-528,%d2
	or.w %d2,%d1
	or.w #512,%d1
	cmp.l #247,%d3
	jhi .L949
	lea 20(%a2,%d0.l),%a0
	move.w #256,(%a0)
	lea 22(%a2,%d0.l),%a0
	move.w %d1,(%a0)
	cmp.l #245,%d3
	jhi .L949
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
	moveq #16,%d4
	add.l %d3,%d4
	move.l %d4,44(%a3)
	moveq #40,%d2
	move.l %d2,48(%a3)
	move.l 40(%sp),52(%a3)
	moveq #104,%d3
	move.l %d3,56(%a3)
	lea (12,%sp),%sp
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L966:
	cmp.l #255,%d0
	jhi .L949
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
	jhi .L949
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
	jra .L947
	.size	f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_:
	lea (-24,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 64(%sp),%a3
	move.l 72(%sp),%a2
	move.b 71(%sp),%d7
.L968:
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
	jne .L969
	cmp.b %d6,%d1
	jne .L969
	cmp.b %d5,%d0
	jne .L969
	cmp.l %d4,%a1
	jne .L969
	move.l 42(%sp),%d3
	move.l 46(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L967
.L969:
	move.l %a1,%d5
	add.l %a1,%d5
	cmp.b #63,%d1
	jhi .L993
	moveq #64,%d6
	sub.b %d1,%d6
	clr.w %d3
	move.b %d6,%d3
.L971:
	move.l %d5,%d1
	and.l #2147483646,%d1
	jeq .L967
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
	jeq .L972
	cmp.b #64,%d6
	jeq .L1012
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
.L979:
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
	jeq .L980
	move.w %d5,%d0
	lsl.w #8,%d0
	and.w #240,%d6
	or.w %d6,%d0
.L981:
	move.l 50(%sp),%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L978
	or.w %d4,%d0
	move.w %d0,(%a2)
	addq.l #2,%a0
	addq.l #1,%d1
	addq.l #4,%a2
	cmp.l %d1,%a1
	jne .L979
.L967:
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L993:
	clr.w %d3
	clr.b %d6
	jra .L971
.L972:
	cmp.b #64,%d6
	jeq .L1013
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
.L986:
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jeq .L995
.L1014:
	moveq #21,%d1
	cmp.l %a1,%d1
	jne .L988
	lea (4,%a2),%a1
.L987:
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
.L991:
	lsl.w #8,%d5
	move.w %d0,%d4
	and.w #240,%d4
	or.w %d4,%d5
	and.w #15,%d0
.L992:
	move.l 50(%sp),%a1
	add.l %a0,%a1
	cmp.l %d2,%a1
	jcc .L978
	or.w %d5,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l 38(%sp),%d6
	jeq .L967
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jne .L1014
.L995:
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
	jra .L991
.L980:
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
	jra .L981
.L988:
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
	jne .L991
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
	jra .L992
.L1012:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a2
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
	add.l %a0,%d1
.L977:
	move.l %a0,%d0
	add.l %d4,%d0
	cmp.l %d2,%d0
	jcc .L978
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
	jne .L977
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L1013:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a3
	lsr.l #1,%d1
	sub.l %a1,%a1
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
.L982:
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L994
.L1015:
	moveq #21,%d5
	cmp.l %d0,%d5
	jne .L984
	move.l %a2,%d0
	addq.l #4,%d0
.L983:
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
.L985:
	move.l %d4,%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L978
	lsl.w #8,%d0
	and.w #255,%d3
	or.w %d3,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l %a1,%d1
	jeq .L967
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jne .L1015
.L994:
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
	jra .L985
.L984:
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 1(%a0),%d3
	move.b (%a0),%d0
	and.b #15,%d0
	jra .L985
.L978:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCshaX9814fGzs_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCshaX9814fGzs_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCshaX9814fGzs_10amiga_game:
	lea (-40,%sp),%sp
	movem.l #14342,-(%sp)
	move.l 64(%sp),%a5
.L1017:
	cmp.w #2,(%a5)
	jeq .L1047
	lea (86,%a5),%a0
	move.l %a0,34(%sp)
	move.l 66(%a5),26(%sp)
	move.l 62(%a5),%d2
	move.l 26(%sp),%d4
	sub.l %d2,%d4
	move.l 46(%a5),%d3
	seq %d0
	neg.b %d0
	move.b %d0,22(%sp)
	cmp.l #511,%d4
	jhi .L1019
	tst.b %d0
	jne .L1019
	move.b 70(%a5),%d1
	and.b #1,%d1
	cmp.l 26(%sp),%d2
	sne %d0
	ext.w %d0
	ext.l %d0
	and.l %d1,%d0
	btst #0,%d0
	jne .L1019
	move.b 28(%a5),%d1
	tst.b 79(%sp)
	jne .L1025
	cmp.b #-2,%d1
	jeq .L1072
	move.l 58(%a5),22(%sp)
	moveq #1,%d0
	sub.l 22(%sp),%d0
	move.l %d0,30(%sp)
	moveq #1,%d0
	cmp.l 22(%sp),%d0
	jcs .L1028
	move.w 32(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),38(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1045:
	cmp.b #-1,%d1
	jeq .L1030
.L1031:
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
	jeq .L1032
	cmp.b #-1,%d0
	jne .L1073
.L1030:
	move.l %d2,%d3
	add.l #512,%d3
	sub.l 26(%sp),%d3
	move.w 24(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),%a6
	move.l %d4,-(%sp)
	pea (%a6,%d2.l)
	move.l 46(%sp),%a0
	pea (%a0,%d3.l)
	jsr memcpy
	move.l %d3,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 42(%sp),58(%a5)
	move.l 42(%a5),%d4
	move.l 50(%a5),%d3
	move.l %d3,%d0
	and.l #511,%d0
	lea (12,%sp),%sp
	sne %d0
	ext.w %d0
	move.l %d3,%d2
	moveq #9,%d1
	lsr.l %d1,%d2
	move.l %d2,%a0
	sub.w %d0,%a0
	move.l %a0,%d2
	pea 11.w
	move.l %d4,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	moveq #11,%d1
	sub.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L1034
	move.l %d1,%d2
.L1034:
	move.l %d2,46(%a5)
	move.l %d2,%d1
	moveq #9,%d0
	lsl.l %d0,%d1
	move.l %d3,%d0
	cmp.l %d3,%d1
	jcc .L1035
	move.l %d1,%d0
.L1035:
	move.l %d0,54(%a5)
	sub.l %d0,%d3
	move.l %d3,50(%a5)
	tst.l %d2
	jeq .L1036
	move.l 68(%sp),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l %d4,%d0
	moveq #9,%d3
	lsl.l %d3,%d0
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
.L1036:
	add.l %d2,%d4
	move.l %d4,42(%a5)
.L1037:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l (%sp)+,#24604
	lea (40,%sp),%sp
	rts
.L1019:
	move.l 58(%a5),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L1021
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),%d0
	add.l %d2,%d0
	move.l %d0,26(%sp)
	move.l %d4,%a6
	cmp.l 72(%sp),%d4
	jhi .L1074
	move.l 30(%a5),%a0
	move.l 34(%a5),%a1
	cmp.l 72(%sp),%d4
	sls %d1
	neg.b %d1
	and.b 22(%sp),%d1
	move.b %d1,22(%sp)
	btst #0,70(%a5)
	jeq .L1075
.L1023:
	move.l 38(%a5),%d0
	move.l %a6,%d4
	add.l %d0,%d4
	cmp.l %d0,%d4
	jcs .L1048
	cmp.l %a1,%d4
	jls .L1076
.L1048:
	move.w #768,%d2
.L1033:
	tst.l %d3
	jeq .L1042
	cmp.b #-2,28(%a5)
	jeq .L1077
.L1042:
	move.w #2,(%a5)
.L1078:
	move.w %d2,%d0
	movem.l (%sp)+,#24604
	lea (40,%sp),%sp
	rts
.L1074:
	move.l 72(%sp),%a6
	move.l 30(%a5),%a0
	move.l 34(%a5),%a1
	cmp.l 72(%sp),%d4
	sls %d1
	neg.b %d1
	and.b 22(%sp),%d1
	move.b %d1,22(%sp)
	btst #0,70(%a5)
	jne .L1023
	jra .L1075
.L1047:
	move.w #-255,%d2
.L1018:
	move.w %d2,%d0
	movem.l (%sp)+,#24604
	lea (40,%sp),%sp
	rts
.L1075:
	moveq #0,%d0
	move.b 22(%sp),%d0
	move.l %d0,-(%sp)
	move.l %a1,-(%sp)
	move.l %a0,-(%sp)
	move.l %a6,-(%sp)
	move.l 42(%sp),-(%sp)
	move.l %a5,-(%sp)
	lea (78,%sp),%a0
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,55(%sp)
	jne .L1039
	move.l 46(%a5),%d3
	move.w #768,%d2
	jra .L1033
.L1076:
	move.l %a6,-(%sp)
	move.l 30(%sp),-(%sp)
	pea (%a0,%d0.l)
	jsr memcpy
	move.l %d4,38(%a5)
	lea (12,%sp),%sp
.L1040:
	add.l %a6,%d2
	move.l %d2,62(%a5)
	tst.b 22(%sp)
	jeq .L1037
.L1079:
	move.l 46(%a5),%d3
	move.w #-255,%d2
	jra .L1033
.L1077:
	moveq #4,%d0
	move.l %d0,50(%sp)
	lea (50,%sp),%a0
	move.l 68(%sp),%a1
	move.l 50(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	move.w #2,(%a5)
	jra .L1078
.L1039:
	move.l 56(%sp),%a6
	move.l 62(%a5),%d2
	add.l %a6,%d2
	move.l %d2,62(%a5)
	tst.b 22(%sp)
	jeq .L1037
	jra .L1079
.L1025:
	move.l 58(%a5),22(%sp)
	moveq #1,%d0
	sub.l 22(%sp),%d0
	move.l %d0,30(%sp)
	moveq #1,%d0
	cmp.l 22(%sp),%d0
	jcs .L1028
	move.w 32(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 34(%sp),%a0
	move.l (%a0,%d0.l),38(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d1
	jne .L1045
	moveq #4,%d0
	move.l %d0,42(%sp)
	lea (42,%sp),%a0
	move.l 68(%sp),%a1
	move.l 42(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L1030
	jra .L1031
.L1073:
	move.w #768,%d2
	move.l 46(%a5),%d3
	jra .L1033
.L1072:
	moveq #4,%d1
	move.l %d1,46(%sp)
	lea (46,%sp),%a0
	move.l 68(%sp),%a1
	move.l 46(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1037
	move.l 58(%a5),22(%sp)
	moveq #1,%d0
	sub.l 22(%sp),%d0
	move.l %d0,30(%sp)
	moveq #1,%d1
	cmp.l 22(%sp),%d1
	jcs .L1028
	move.w 32(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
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
	jeq .L1030
	jra .L1031
.L1032:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d3
	jra .L1033
.L1021:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1028:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCshaX9814fGzs_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCshaX9814fGzs_10amiga_game
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553, @function
f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1081:
	moveq #0,%d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCshaX9814fGzs_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1091
	move.b %d0,7(%sp)
.L1085:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1083:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1091:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1087
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1086
	add.l %d0,%a0
	move.b #1,361(%a0)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1083
.L1087:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1086:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_9_llvm_3359195370253076553
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553, .-f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1093:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1094
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1094
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1097
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1097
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
.L1094:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1097:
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
.L1101:
	tst.w 20(%a5)
	jne .L1100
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
.L1104:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1121
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1122
	moveq #1,%d2
.L1106:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1109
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
	jhi .L1123
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1109
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1109
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1111
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1109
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
	jhi .L1111
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1116
	sub.l %a0,%a0
.L1112:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1113
	moveq #1,%d0
.L1113:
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
	jeq .L1104
.L1103:
.L1100:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1116:
	move.w %d1,%a0
	jra .L1112
.L1122:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1106
.L1121:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1111:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1123:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1109:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-48,%sp),%sp
	movem.l #16190,-(%sp)
.L1125:
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1269
	cmp.w #1,%d0
	jls .L1270
	subq.w #1,%d0
.L1132:
	move.w %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1128:
	cmp.w #0,%a2
	jeq .L1134
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d6
	cmp.l %d3,%d6
	jcc .L1135
	move.b 3(%a2),%d7
	moveq #0,%d0
	move.b %d7,%d0
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1271
	moveq #0,%d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1138
	subq.l #1,%d0
	move.l %d0,46(%sp)
	moveq #3,%d7
	cmp.l %d0,%d7
	jcc .L1151
	moveq #3,%d0
	move.l %d0,46(%sp)
.L1151:
	moveq #0,%d7
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea (52,%sp),%a6
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1152:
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
	jne .L1153
	move.b 33(%a5),%d0
	jeq .L1155
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1158
	move.b %d6,34(%a5)
.L1155:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1272
.L1161:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1152
.L1264:
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1138:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
.L1134:
	move.l #3,76(%sp)
	move.l #2,80(%sp)
	clr.l 84(%sp)
	clr.l 88(%sp)
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d5
	clr.w 50(%sp)
	moveq #0,%d3
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50,%a5
.L1162:
	lea (14,%a1),%a0
	move.w 12(%a1),%d4
	jne .L1165
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1164
	subq.l #1,%d3
	jeq .L1164
	move.w 26(%a1),%d4
	jeq .L1164
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d3
.L1166:
	move.l 76(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d6
	lsl.l %d0,%d6
	move.w 8(%a0),%d0
	cmp.w %d4,%d0
	jcc .L1201
.L1279:
	tst.w %d0
	jeq .L1201
	cmp.w #1,%d0
	jeq .L1273
	cmp.w 10(%a0),%d0
	jeq .L1274
.L1192:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d6,%d5
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1164
.L1163:
	moveq #2,%d4
	cmp.l %d3,%d4
	jne .L1162
.L1164:
	tst.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	jeq .L1167
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50,%a0
	moveq #0,%d0
.L1168:
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1170:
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
	jne .L1171
	move.l -26(%a0),%a2
	cmp.w #0,%a2
	jeq .L1171
	btst #0,-3(%a0)
	jeq .L1172
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1275
	or.w %d3,%d2
.L1171:
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1170
.L1167:
	tst.w %d2
	jeq .L1169
	move.w %d2,14676118
.L1169:
	tst.w 50(%sp)
	jeq .L1183
	move.w 50(%sp),%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1183:
	not.w %d2
	and.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%d2
	or.w 50(%sp),%d2
	move.w %d2,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (48,%sp),%sp
	rts
.L1270:
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28.l
	jne .L1276
	tst.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42.l
	jne .L1277
.L1133:
	move.l %d1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1128
.L1274:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1265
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
	jhi .L1199
	tst.l %d0
	jeq .L1278
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a4
	add.l #14676128,%a4
	move.l %a2,(%a4)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1192
.L1165:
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
	jcs .L1279
.L1201:
	or.w %d6,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1280
	muls.w #38,%d1
	move.b #1,35(%a5,%d1.l)
	move.w 8(%a0),%d0
	jeq .L1192
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1192
.L1273:
	move.l (%a0),%a4
	lea (4,%a0),%a2
	move.l (%a2),%a6
	moveq #3,%d4
	cmp.l %a6,%d4
	jcc .L1265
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
	jhi .L1199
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
	jcc .L1265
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
	jcc .L1281
	move.l (%a0),%a2
	clr.w %d0
	move.b 4(%a2),%d0
	add.l #14676136,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	or.w %d6,50(%sp)
	move.w 8(%a0),%d0
	jra .L1192
.L1271:
	tst.b %d7
	jeq .L1138
	move.l %d0,%d5
	moveq #4,%d7
	cmp.l %d5,%d7
	jcc .L1140
	moveq #4,%d5
.L1140:
	lea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+70,%a3
	moveq #0,%d4
	lea f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1141:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1142
.L1283:
	move.b 13(%a3),%d0
	jeq .L1144
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1147
	move.b %d6,14(%a3)
.L1144:
	move.w (%a3),%d0
	jeq .L1282
.L1150:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1264
.L1268:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1283
.L1142:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,12(%a3)
	cmp.b #1,%d0
	jne .L1145
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1284:
	move.w (%a3),%d0
	jne .L1150
	jra .L1282
.L1269:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1132
	moveq #64,%d0
	move.w %d0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1128
.L1277:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1128
.L1276:
	and.w #-9,%d2
	tst.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42.l
	jeq .L1133
	jra .L1277
.L1282:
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
	jne .L1268
	jra .L1264
.L1272:
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsiJveZ26Q5aA_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1152
	jra .L1264
.L1145:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1284
.L1153:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1156
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1285:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1161
	jra .L1272
.L1147:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1149
	move.w #256,%d0
.L1149:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1284
.L1156:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1285
.L1172:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1286
	lea (36,%a1),%a4
.L1177:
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
	btst #0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1178
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1178:
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
.L1181:
	btst #0,(%a3)
	jeq .L1182
	clr.b (%a3)
	or.w %d3,50(%sp)
.L1182:
	cmp.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1167
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1170
.L1275:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1177
.L1286:
.L1176:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+203
	jne .L1287
.L1180:
	cmp.w %d1,%d7
	jeq .L1181
.L1290:
	lsl.l #4,%d4
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
	jra .L1181
.L1158:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1288
	add.w #-256,%d0
.L1289:
	move.w %d0,24(%a5)
	jra .L1285
.L1288:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1289
.L1287:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1181
	jra .L1290
.L1280:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1281:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1135:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1278:
	pea g_anon_7abd16c3c83680a13fef7617e327c90e_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1265:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1199:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1292:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1293
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1291
	btst #0,184(%a0)
	jeq .L1299
.L1294:
.L1291:
	move.l (%sp)+,%d2
	rts
.L1299:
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
.L1293:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1301:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1302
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
	jeq .L1303
	moveq #0,%d1
.L1304:
	cmp.l %a0,%d0
	jls .L1308
	addq.l #1,%d1
	moveq #0,%d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1304
.L1303:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1309
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1318
	moveq #0,%d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1309
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1302:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1318:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1309:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1308:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5count:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
.L1320:
	moveq #9,%d0
	cmp.l 88(%a2),%d0
	jcc .L1321
	move.l 84(%a2),%a0
	move.b 9(%a0),%d0
	jne .L1335
	sub.l %a2,%a2
	sub.l %a3,%a3
.L1322:
	move.l %a3,%d0
	move.l %a2,%d1
	movem.l (%sp)+,#3084
	rts
.L1335:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L1336
	lea (424,%a2),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	sub.l %a3,%a3
	move.l #-425,%d3
	sub.l %a2,%d3
.L1325:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	lea (%a0,%d3.l),%a2
	cmp.l %d1,%a2
	jeq .L1337
.L1326:
	cmp.l %a0,%d2
	jne .L1325
.L1338:
	sub.l %a2,%a2
.L1327:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jeq .L1322
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jne .L1327
	jra .L1322
.L1337:
	cmp.b #1,-64(%a0)
	seq %d1
	ext.w %d1
	sub.w %d1,%a3
	cmp.l %a0,%d2
	jne .L1325
	jra .L1338
.L1321:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1336:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_4_llvm_3359195370253076553
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5count
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find:
	subq.l #8,%sp
	movem.l #14368,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a2
	move.b 43(%sp),%d2
	move.b 47(%sp),%d4
.L1340:
	move.b (%a0),%d0
	jeq .L1346
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	moveq #0,%d0
.L1342:
	cmp.l %a2,%d1
	jhi .L1344
	cmp.l %d0,%d3
	jeq .L1344
	cmp.b (%a0),%d2
	jeq .L1350
.L1345:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1342
.L1346:
	clr.w %d0
.L1341:
	move.l 28(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1052
	addq.l #8,%sp
	rts
.L1350:
	cmp.b 1(%a0),%d4
	jne .L1345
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
.L1344:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person:
	lea (-36,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 80(%sp),%a0
	move.l 84(%sp),%d1
.L1352:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1353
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
	jhi .L1393
	cmp.l %d1,%d3
	jls .L1353
	cmp.w #0,%a5
	jeq .L1351
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a1),%d2
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1394
	cmp.w #16,%d3
	jhi .L1395
.L1360:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1396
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
	jle .L1362
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w 46(%sp),%d7
	jle .L1362
	move.l 76(%sp),%a1
	move.l 3608(%a1),%a0
	moveq #39,%d6
	cmp.l %a0,%d6
	jcs .L1362
	move.b 4(%a5),%d7
	move.w %d7,%a1
	cmp.b #30,%d7
	jls .L1363
	move.w #30,%a1
.L1363:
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
.L1362:
	tst.b (%a5)
	jne .L1397
.L1358:
.L1351:
	movem.l (%sp)+,#11516
	lea (36,%sp),%sp
	rts
.L1395:
	moveq #16,%d3
	jra .L1360
.L1394:
	moveq #8,%d3
	jra .L1360
.L1397:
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
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jeq .L1398
.L1365:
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
.L1368:
	move.w %a0,%d1
	cmp.b #1,%d1
	jeq .L1399
.L1369:
	moveq #0,%d1
	move.w 10(%a2),%d1
	move.w #16,%a2
.L1370:
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %a2,%d6
	lsr.l %d6,%d0
	move.b 60(%sp),%d1
	jne .L1371
	moveq #1,%d1
.L1371:
	tst.b 38(%sp)
	jne .L1372
	and.l #255,%d1
	subq.l #1,%d1
	cmp.l %d1,%d0
	jcc .L1374
	move.l %d0,%d1
.L1374:
	move.l %d2,%d0
	subq.l #6,%d0
	moveq #1,%d7
	cmp.l %d0,%d7
	jcc .L1378
	moveq #0,%d0
	move.b 6(%a5),%d0
	lsl.l #8,%d0
	or.b 7(%a5),%d0
	add.l 48(%sp),%d0
	add.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L1376
	move.b (%a5,%d1.l),%d1
	and.l #255,%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1378
	moveq #0,%d0
	move.b 8(%a5),%d0
	lsl.l #8,%d0
	or.b 9(%a5),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1380
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d7
	cmp.l %d1,%d7
	jcc .L1380
	moveq #15,%d1
	cmp.l %d2,%d1
	jcc .L1400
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
	jhi .L1401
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
	jhi .L1384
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
	jhi .L1384
	move.b 5(%a0),%d0
	ext.w %d0
	move.b 4(%a0),%d7
	ext.w %d7
	move.w %d7,%a0
	clr.w %d6
	move.b 38(%sp),%d6
	move.w %d6,38(%sp)
	cmp.b #2,54(%sp)
	jeq .L1402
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
	jhi .L1388
.L1404:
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
	jls .L1386
	move.w #2,%a1
.L1386:
	move.w %d4,%d5
	and.w #-16,%d5
	cmp.w 52(%sp),%d5
	jge .L1351
	move.w %d4,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %d5,%a1
	move.w %a1,%d5
	lsl.w #4,%d5
	cmp.w 46(%sp),%d5
	jle .L1351
	move.l 76(%sp),%a3
	move.l 3608(%a3),%d5
	moveq #39,%d6
	cmp.l %d5,%d6
	jcs .L1351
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
.L1399:
	move.l (%a2),%d1
	lsr.l #4,%d1
	move.w #20,%a2
	jra .L1370
.L1398:
	moveq #0,%d1
	not.b %d1
	and.l 48(%sp),%d1
	move.l %d1,-(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1365
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1365
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1365
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1403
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
	jne .L1369
	jra .L1399
.L1402:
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
	jls .L1404
.L1388:
	move.w 38(%sp),%a1
	move.w %d2,60(%sp)
	jra .L1386
.L1372:
	and.w #255,%d1
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	move.l %d0,%d1
	swap %d1
	and.l #65535,%d1
	jra .L1374
.L1353:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1403:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1384:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1401:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1396:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1393:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1400:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1380:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1376:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1378:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d2
.L1406:
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1407
	move.b 1(%a2),%d3
	moveq #0,%d4
	move.b %d3,%d4
	muls.w %d3,%d2
	and.l #255,%d2
	mulu.w #13,%d2
	addq.l #4,%d2
	cmp.l %d1,%d2
	jhi .L1425
	sub.l %d2,%d1
	cmp.l %d4,%d1
	jcs .L1411
	mulu.w #13,%d4
	cmp.l %d1,%d4
	jhi .L1411
	tst.l %d0
	jeq .L1412
	tst.b %d3
	jeq .L1426
	move.l 32(%sp),%a0
	move.l %a0,%d4
	add.l %d0,%d4
	sub.l %a1,%a1
.L1415:
	move.b (%a0),%d1
	addq.l #1,%a0
	add.b #-32,%d1
	cmp.b %d3,%d1
	jcc .L1417
	and.l #255,%d1
	add.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1415
.L1428:
	cmp.w #0,%a1
	jeq .L1427
	move.l %a1,%d0
	subq.l #1,%d0
.L1412:
	movem.l (%sp)+,#1052
	rts
.L1417:
	move.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1415
	jra .L1428
.L1427:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1412
.L1426:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1411:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1425:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1407:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board:
	lea (-112,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 160(%sp),%d7
	move.l 164(%sp),%a5
	move.b 171(%sp),62(%sp)
.L1430:
	move.b 175(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1616
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1617
	cmp.l %d6,%d1
	jne .L1618
	move.l %d7,%a0
	cmp.b #1,264(%a0)
	seq %d0
	neg.b %d0
	move.w %d0,%a3
.L1431:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.l %d7,%a1
	move.b %d0,265(%a1)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a4
	jsr (%a4)
	move.w %a3,%d0
	move.l %d7,%a0
	cmp.b 264(%a0),%d0
	jeq .L1432
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l %d7,%a0
	move.l 28(%a0),%a6
	move.l 24(%a0),%a2
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	cmp.w #0,%a2
	jeq .L1435
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1434:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a6,%d2
	cmp.l %a2,%d3
	jne .L1434
.L1435:
	move.w %a3,%d0
	move.l %d7,%a0
	move.b %d0,264(%a0)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a0)
	jsr memset
	lea (12,%sp),%sp
.L1432:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
.L1436:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1436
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
	add.l #200,%d0
	add.l %d0,%d2
	move.l %d2,70(%sp)
	moveq #2,%d0
	cmp.l %d6,%d0
	jeq .L1437
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1438
	subq.l #1,%d6
	jeq .L1439
	move.l 6(%a5),%a6
	move.l 10(%a5),%a3
	and.b #1,%d5
	move.b %d5,50(%sp)
	move.b 1(%a5),74(%sp)
	move.l 46(%a5),78(%sp)
	move.l 50(%a5),58(%sp)
	move.b 4(%a5),%d5
	and.b #1,%d5
	move.b %d5,82(%sp)
	move.b 5(%a5),114(%sp)
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	cmp.w #0,%a3
	jne .L1774
	move.l #-2147483648,%d0
.L1440:
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jeq .L1449
.L1448:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1448
	lsr.l #8,%d2
	and.l #511,%d2
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	move.l %a0,%d3
	add.l %d1,%d3
	lsl.l #3,%d3
	sub.l %d1,%d3
	lsl.l #3,%d3
	add.l %d3,%d1
	add.l %d1,%d2
	cmp.l 70(%sp),%d2
	jls .L1775
.L1449:
	move.l 14(%a5),%a3
	move.l 18(%a5),%a6
	move.l 22(%a5),94(%sp)
	move.l 26(%a5),54(%sp)
	move.l 30(%a5),98(%sp)
	move.l 34(%a5),66(%sp)
	move.l 38(%a5),102(%sp)
	move.l 42(%a5),%a5
	cmp.b #1,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,46(%sp)
	moveq #0,%d3
	move.b %d4,%d3
	move.l %d3,110(%sp)
	tst.b %d4
	seq %d2
	neg.b %d2
	and.b %d0,%d2
	move.l %d2,%d5
	moveq #29,%d6
	lsl.l %d6,%d5
	tst.b 50(%sp)
	jne .L1456
.L1799:
	cmp.w #0,%a6
	jeq .L1457
	clr.b %d3
.L1458:
	move.l %a3,%a0
	lea (%a6,%a3.l),%a1
	move.l %a6,%d6
.L1460:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1460
.L1459:
	tst.b %d3
	jeq .L1622
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jeq .L1466
.L1465:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1465
.L1808:
	move.l %d6,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a0,%d6
	add.l %d0,%d6
	lsl.l #3,%d6
	sub.l %d0,%d6
	lsl.l #3,%d6
	add.l %d0,%d6
	add.l %d6,%d1
	cmp.l 70(%sp),%d1
	jhi .L1466
	move.l %d7,%a1
	move.l %d5,184(%a1)
	tst.b %d3
	jeq .L1776
	move.b #5,106(%sp)
	move.b #1,115(%sp)
.L1467:
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l %d7,%a0
	move.l 28(%a0),90(%sp)
	move.l 24(%a0),%d5
	move.l #__mulsi3,86(%sp)
	move.l %d5,-(%sp)
	move.l 94(%sp),-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L1503
	move.l %d0,%d2
	add.l %d0,%d2
	add.l %d0,%d2
	add.l %d2,%d2
	add.l %d2,%d2
	move.l %d7,%a1
	add.l 12(%a1),%d2
	moveq #0,%d3
	move.l %a3,116(%sp)
	move.l %a6,120(%sp)
	move.l 90(%sp),%a3
	move.w %d4,%a6
	move.b 106(%sp),%d4
.L1501:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1629
	move.w #778,%d0
.L1502:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1501
	move.l 116(%sp),%a3
	move.w %a6,%d4
	move.l 120(%sp),%a6
.L1503:
	jsr (%a4)
	move.l %d7,%a0
	move.l 32(%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	move.l %a6,-(%sp)
	move.l %a3,-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l %d7,%a0
	move.l 28(%a0),%d5
	moveq #15,%d2
	and.l %d0,%d2
	lea (48,%sp),%sp
	sne %d2
	ext.w %d2
	lsr.l #4,%d0
	move.w %d5,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1498
	move.w %d1,%d3
.L1498:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #25,%d0
	jle .L1499
	move.w #26,%a3
.L1499:
	tst.w %d3
	jle .L1466
	cmp.w #14,%d0
	jle .L1466
	move.l %d7,%a0
	move.l 12(%a0),106(%sp)
	move.l 24(%a0),%a6
	move.l %a6,-(%sp)
	move.l %d5,-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l %d0,%d2
	move.w %d3,%d0
	add.w %d3,%d0
	move.w %d0,90(%sp)
	move.w %d2,%d1
	sub.w %d0,%d1
	move.w %d1,86(%sp)
	jsr (%a4)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w 90(%sp),%d0
	move.w %d0,14676068
	move.w 86(%sp),14676064
	move.w 86(%sp),14676070
	cmp.w #0,%a6
	jeq .L1466
	move.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	move.l 106(%sp),%d2
	add.l %d0,%d2
	move.w %a3,%d0
	lsl.w #6,%d0
	add.w #-896,%d0
	or.w %d3,%d0
	moveq #0,%d3
	move.l %a5,90(%sp)
	move.w %d0,%a5
	move.l %d7,86(%sp)
	move.b 115(%sp),%d7
.L1504:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1630
	move.w #2826,%d0
.L1505:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1504
	move.l 90(%sp),%a5
	move.l 86(%sp),%d7
.L1466:
	tst.b 50(%sp)
	jeq .L1464
	cmp.b #1,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jne .L1507
	moveq #0,%d0
.L1508:
	tst.b %d6
	jeq .L1632
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jeq .L1515
.L1514:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1514
.L1807:
	move.l %d5,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a0,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 70(%sp),%d1
	jhi .L1515
	move.l %d7,%a1
	move.l %d3,188(%a1)
	tst.b %d6
	jeq .L1777
	move.w #5,%a6
	move.b #1,90(%sp)
.L1516:
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l %d7,%a0
	move.l 28(%a0),%d6
	move.l 24(%a0),%d5
	move.l #__mulsi3,86(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L1523
	move.l %d0,%d2
	add.l %d0,%d2
	add.l %d0,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d0,%d2
	move.l %d7,%a1
	add.l 12(%a1),%d2
	moveq #0,%d3
	move.b %d4,%d0
	move.w %a6,%d4
	move.w %d0,%a6
.L1521:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1634
	move.w #778,%d0
.L1522:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1521
	move.w %a6,%d4
.L1523:
	jsr (%a4)
	move.l %d7,%a0
	move.l 32(%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	move.l 66(%sp),-(%sp)
	move.l 110(%sp),-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l %d7,%a0
	move.l 28(%a0),%d5
	moveq #15,%d2
	and.l %d0,%d2
	lea (48,%sp),%sp
	sne %d2
	ext.w %d2
	lsr.l #4,%d0
	move.w %d5,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1518
	move.w %d1,%d3
.L1518:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #40,%d0
	jle .L1519
	move.w #41,%a3
.L1519:
	tst.w %d3
	jle .L1515
	cmp.w #29,%d0
	jle .L1515
	move.l %d7,%a0
	move.l 12(%a0),94(%sp)
	move.l 24(%a0),%a6
	move.l %a6,-(%sp)
	move.l %d5,-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l %d0,%d2
	move.w %d3,%d0
	add.w %d3,%d0
	move.w %d0,86(%sp)
	move.w %d2,%d1
	sub.w %d0,%d1
	move.w %d1,54(%sp)
	jsr (%a4)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w 86(%sp),%d0
	move.w %d0,14676068
	move.w 54(%sp),14676064
	move.w 54(%sp),14676070
	cmp.w #0,%a6
	jeq .L1515
	move.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d0,%d2
	add.l 94(%sp),%d2
	move.w %a3,%d0
	lsl.w #6,%d0
	add.w #-1856,%d0
	or.w %d3,%d0
	moveq #0,%d3
	move.l %a5,86(%sp)
	move.w %d0,%a5
	move.l %d7,54(%sp)
	move.b 90(%sp),%d7
.L1524:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1635
	move.w #2826,%d0
.L1525:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1524
	move.l 86(%sp),%a5
	move.l 54(%sp),%d7
.L1515:
	tst.b 50(%sp)
	jeq .L1513
	cmp.b #2,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jne .L1527
	moveq #0,%d0
.L1528:
	tst.b %d6
	jeq .L1637
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jeq .L1535
.L1534:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1534
.L1809:
	move.l %d5,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a0,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 70(%sp),%d1
	jhi .L1535
	move.l %d7,%a1
	move.l %d3,192(%a1)
	tst.b %d6
	jeq .L1778
	move.w #5,%a6
	move.b #1,54(%sp)
.L1536:
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l %d7,%a0
	move.l 28(%a0),%d6
	move.l 24(%a0),%d5
	move.l #__mulsi3,86(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L1543
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d0
	move.l %d0,%d2
	lsl.l #3,%d2
	sub.l %d0,%d2
	add.l %d2,%d2
	move.l %d7,%a1
	add.l 12(%a1),%d2
	moveq #0,%d3
	move.b %d4,%d0
	move.w %a6,%d4
	move.w %d0,%a6
.L1541:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1639
	move.w #778,%d0
.L1542:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1541
	move.w %a6,%d4
.L1543:
	jsr (%a4)
	move.l %d7,%a0
	move.l 32(%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	move.l 78(%sp),-(%sp)
	move.l 114(%sp),-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l %d7,%a0
	move.l 28(%a0),%d5
	moveq #15,%d2
	and.l %d0,%d2
	lea (48,%sp),%sp
	sne %d2
	ext.w %d2
	lsr.l #4,%d0
	move.w %d5,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d5,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1538
	move.w %d1,%d3
.L1538:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #55,%d0
	jle .L1539
	move.w #56,%a3
.L1539:
	tst.w %d3
	jle .L1535
	cmp.w #44,%d0
	jle .L1535
	move.l %d7,%a0
	move.l 12(%a0),94(%sp)
	move.l 24(%a0),%a6
	move.l %a6,-(%sp)
	move.l %d5,-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l %d0,%d2
	move.w %d3,%d0
	add.w %d3,%d0
	move.w %d0,86(%sp)
	move.w %d2,%d1
	sub.w %d0,%d1
	move.w %d1,66(%sp)
	jsr (%a4)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w 86(%sp),%d0
	move.w %d0,14676068
	move.w 66(%sp),14676064
	move.w 66(%sp),14676070
	cmp.w #0,%a6
	jeq .L1535
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l %d2,%d0
	move.l %d0,%d2
	add.l %d0,%d2
	add.l %d2,%d2
	add.l 94(%sp),%d2
	move.w %a3,%d0
	lsl.w #6,%d0
	add.w #-2816,%d0
	or.w %d3,%d0
	moveq #0,%d3
	move.l %a5,86(%sp)
	move.w %d0,%a5
	move.l %d7,66(%sp)
	move.b 54(%sp),%d7
.L1544:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1640
	move.w #2826,%d0
.L1545:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1544
	move.l 86(%sp),%a5
	move.l 66(%sp),%d7
.L1535:
	tst.b 50(%sp)
	jeq .L1533
	cmp.b #3,74(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jne .L1547
	moveq #0,%d0
.L1548:
	tst.b %d3
	jeq .L1643
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jeq .L1551
.L1550:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1550
	move.l %d5,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a0,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 70(%sp),%d1
	jhi .L1551
	move.l %d7,%a1
	move.l %d4,196(%a1)
	tst.b %d3
	jeq .L1779
	moveq #5,%d2
	move.b #1,46(%sp)
.L1552:
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #1073740800,14676036
	move.l %d7,%a0
	move.l 28(%a0),%d6
	move.l 24(%a0),%d5
	move.l #__mulsi3,86(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.w %d0,%d1
	subq.w #8,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jeq .L1559
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	move.l %d7,%a1
	add.l 12(%a1),%d3
	moveq #0,%d4
.L1557:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1645
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1557
.L1559:
	jsr (%a4)
	move.l %d7,%a0
	move.l 32(%a0),%d5
	pea 528.w
	clr.l -(%sp)
	move.l %d5,-(%sp)
	jsr memset
	move.l %a5,-(%sp)
	move.l 118(%sp),-(%sp)
	pea 320.w
	pea 6.w
	pea 1.w
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	pea 44.w
	move.l %d5,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l %d7,%a0
	move.l 28(%a0),%d4
	moveq #15,%d2
	and.l %d0,%d2
	lea (48,%sp),%sp
	sne %d2
	ext.w %d2
	lsr.l #4,%d0
	move.w %d4,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d4,%d1
	asr.w #1,%d1
	move.w %d0,%d3
	sub.w %d2,%d3
	cmp.w %d3,%d1
	jge .L1554
	move.w %d1,%d3
.L1554:
	move.l %d7,%a0
	move.l 20(%a0),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1555
	moveq #71,%d6
.L1555:
	tst.w %d3
	jle .L1551
	cmp.w #59,%d0
	jle .L1551
	move.l %d7,%a0
	move.l 12(%a0),50(%sp)
	move.l 24(%a0),%a3
	move.l %a3,-(%sp)
	move.l %d4,-(%sp)
	move.l 94(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l %d0,%d2
	move.w %d3,%a6
	add.w %d3,%a6
	move.w %d0,%a5
	sub.w %a6,%a5
	jsr (%a4)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %a6,%d0
	move.w %d0,14676068
	move.w %a5,14676064
	move.w %a5,14676070
	cmp.w #0,%a3
	jeq .L1551
	move.l %d2,%d0
	lsl.l #4,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l %d2,%d0
	move.l 50(%sp),%d2
	add.l %d0,%d2
	move.w %d6,%d0
	lsl.w #6,%d0
	add.w #-3776,%d0
	or.w %d3,%d0
	move.w %d0,%a6
	moveq #0,%d3
	move.l %d4,%a5
	move.b 46(%sp),%d4
.L1560:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1646
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1560
.L1551:
	move.l %d7,%a1
	move.l 32(%a1),50(%sp)
	move.l 50(%sp),%a0
	lea (400,%a0),%a0
	move.l %a0,46(%sp)
	move.l 50(%sp),%a1
	addq.l #8,%a1
	move.l %a1,86(%sp)
	move.l 50(%sp),%a0
	addq.l #4,%a0
	move.l %a0,94(%sp)
	move.l %d7,%a3
	lea (200,%a3),%a3
	moveq #0,%d2
	move.w #12,%a1
	add.l 50(%sp),%a1
	move.l %a1,98(%sp)
	move.w #16,%a0
	add.l 50(%sp),%a0
	move.l %a0,102(%sp)
	move.l %d7,54(%sp)
.L1469:
	cmp.l 58(%sp),%d2
	jcc .L1624
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 114(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a6
	cmp.b #2,62(%sp)
	jeq .L1780
	tst.b %d7
	jeq .L1625
	move.l #768,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1470:
	cmp.l (%a3),%d3
	jne .L1479
.L1496:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1469
.L1438:
	jsr (%a4)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (112,%sp),%sp
	rts
.L1616:
	moveq #0,%d6
	move.w #1,%a3
	jra .L1431
.L1437:
	move.l 2(%a5),46(%sp)
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1781
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1782
.L1620:
	move.l #-2147483648,%d1
.L1445:
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
.L1595:
	lea (%a3,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1598
.L1610:
	cmp.l 50(%sp),%d6
	jeq .L1438
	move.l %d6,%d3
	addq.l #1,%d3
	lea (11,%a6),%a6
	cmp.l 58(%sp),%d3
	seq %d2
	neg.b %d2
	and.b 54(%sp),%d2
	move.l %d6,-(%sp)
	pea 36(%a3)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	addq.l #8,%sp
	move.l %d0,46(%sp)
	move.l %d1,%d7
	jne .L1783
	moveq #0,%d4
.L1592:
	move.l %d2,%d1
	moveq #29,%d5
	lsl.l %d5,%d1
	eor.l %d4,%d1
	bset #31,%d1
	moveq #0,%d0
	move.w %d3,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l #180,%d0
	move.l %d3,%d6
	lea (%a3,%d0.l),%a1
	cmp.l (%a1),%d1
	jeq .L1610
	jra .L1598
.L1782:
	move.l 46(%sp),%a0
	lea (%a0,%d3.l),%a1
	move.l %d3,%d1
.L1594:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1594
	bset #31,%d1
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
	jra .L1595
.L1598:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1598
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
	cmp.l 70(%sp),%d3
	jhi .L1610
	move.l %d1,(%a1)
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a3),%d5
	move.l 24(%a3),%a5
	move.l #__mulsi3,62(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	move.l 70(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.w %d0,%d1
	add.w #-38,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	cmp.w #0,%a5
	jne .L1599
	tst.l %d6
	jeq .L1784
.L1753:
	move.l 40(%a3),%d1
	jeq .L1608
	moveq #2,%d3
	cmp.l %d1,%d3
	jcc .L1612
	move.l 36(%a3),%d3
	move.l %d3,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	move.l %d0,%a0
	subq.l #1,%a0
	move.l %d3,%a1
	move.b 2(%a1),%d0
	sub.l %d0,%a0
	add.l %d6,%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %a0,%d0
	lsl.l #3,%d0
	add.l %a0,%d0
	lsl.l #4,%d0
	moveq #0,%d4
	move.b 1(%a1),%d4
	mulu.w #68,%d4
	move.l 44(%a3),%a0
	addq.l #4,%a0
	add.l %a0,%d4
	add.l %d4,%d0
	cmp.l %d1,%d0
	jhi .L1494
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1494
	add.l %d0,%d3
	jsr (%a4)
	move.l 32(%a3),%a5
	pea 400.w
	move.l %d3,-(%sp)
	move.l %a5,-(%sp)
	jsr memcpy
	move.l %a5,%d3
	add.l #400,%d3
	move.l %a5,136(%sp)
	move.l %d3,140(%sp)
	moveq #2,%d0
	move.l %d0,144(%sp)
	moveq #20,%d1
	move.l %d1,148(%sp)
	jsr (%a4)
	move.w #4094,14676032
	move.w #0,14676034
	moveq #-1,%d4
	move.l %d4,14676036
	move.w #16,14676068
	move.w #16,14676066
	move.w #16,14676064
	move.w #0,14676070
	lea (8,%a5),%a0
	move.l %a0,74(%sp)
	move.l %a5,%d4
	addq.l #4,%d4
	jsr (%a4)
	move.l #14676048,%a1
	move.l %a5,(%a1)
	move.l #14676044,%a0
	move.l %d4,(%a0)
	move.l #14676040,%a1
	move.l 74(%sp),(%a1)
	move.l #14676052,%a0
	move.l %d3,(%a0)
	move.w #1282,14676056
	jsr (%a4)
	lea (12,%a5),%a0
	move.l #14676048,%a1
	move.l %a0,(%a1)
	lea (16,%a5),%a5
	move.l #14676044,%a0
	move.l %a5,(%a0)
	move.w #0,14676064
	move.l #14676040,%a1
	move.l %d3,(%a1)
	move.l #14676052,%a0
	move.l %d3,(%a0)
	move.w #1282,14676056
	move.w %a6,%d0
	subq.w #5,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	pea 6.w
	pea 144(%sp)
	pea 12(%a3)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw
	jsr (%a4)
	move.l 32(%a3),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	lea (36,%sp),%sp
	move.l %d7,(%sp)
	move.l 50(%sp),-(%sp)
	pea 304.w
	pea 12.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	lea (36,%sp),%sp
	addq.b #4,%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	pea 16.w
	pea 12.w
	moveq #15,%d1
	and.l %d0,%d1
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a1
	sub.w %d1,%a1
	move.l %a1,-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	pea 12(%a3)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1610
.L1439:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 70(%sp),-(%sp)
	moveq #0,%d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1785
	move.b %d4,%d5
	addq.b #1,%d5
	move.b %d5,78(%sp)
	and.l #255,%d4
	move.l %d4,74(%sp)
	lea (10,%a3),%a3
	moveq #3,%d2
	move.w #3,%a6
	clr.b 53(%sp)
	move.l %d7,%a5
.L1443:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcc .L1647
.L1786:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),46(%sp)
	move.l -6(%a3),%d7
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d7
	jne .L1563
	tst.b %d0
	jne .L1564
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b 53(%sp)
.L1562:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jne .L1574
.L1575:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jeq .L1438
.L1766:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcs .L1786
.L1647:
	move.l #-2147483648,%d0
	moveq #3,%d4
	moveq #0,%d7
	moveq #1,%d3
	move.l %d3,46(%sp)
	clr.b 53(%sp)
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1575
.L1574:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1574
	lsr.l #8,%d3
	and.l #511,%d3
	move.l %d1,%a0
	add.l %d1,%a0
	move.l %a0,%d5
	add.l %a0,%d5
	add.l %d1,%d5
	lsl.l #3,%d5
	sub.l %d1,%d5
	lsl.l #3,%d5
	add.l %d1,%d5
	add.l %d5,%d3
	cmp.l 70(%sp),%d3
	jhi .L1575
	move.l %d0,(%a1)
	tst.b 53(%sp)
	jeq .L1577
	moveq #5,%d4
.L1577:
	and.l #255,%d4
	move.l %d4,66(%sp)
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l #268435200,14676036
	move.l 28(%a5),58(%sp)
	move.l 24(%a5),%d5
	move.l %d5,-(%sp)
	move.l 62(%sp),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d1
	add.w #-38,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d5
	jne .L1587
	jsr (%a4)
	move.l 32(%a5),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	move.l %d7,-(%sp)
	move.l 62(%sp),-(%sp)
	pea 320.w
	pea 6.w
	clr.l -(%sp)
	move.l 4(%a5),-(%sp)
	move.l (%a5),-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	lea (48,%sp),%sp
	move.l 66(%sp),-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	pea 12.w
	moveq #15,%d1
	and.l %d0,%d1
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a1
	sub.w %d1,%a1
	move.l %a1,-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	pea 12(%a5)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1794:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L1766
	jra .L1438
.L1563:
	move.l 46(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1565
	tst.b %d0
	jeq .L1787
	cmp.b #3,62(%sp)
	jeq .L1788
	cmp.l 54(%sp),%d1
	jcs .L1580
	moveq #0,%d0
	clr.b 53(%sp)
.L1571:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1573:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1573
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1572:
	moveq #4,%d4
.L1790:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1575
	jra .L1574
.L1564:
	cmp.b #3,62(%sp)
	jeq .L1789
	cmp.l 54(%sp),%d1
	jcs .L1580
	move.l #-1073741824,%d0
	clr.b 53(%sp)
	moveq #4,%d4
	jra .L1790
.L1618:
	moveq #1,%d6
	move.w #2,%a3
	jra .L1431
.L1617:
	move.w #3,%a3
	jra .L1431
.L1781:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1620
	jra .L1782
.L1774:
	move.l %a6,%a0
	lea (%a3,%a6.l),%a1
	move.l %a3,%d0
.L1447:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1447
	bset #31,%d0
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jne .L1448
	jra .L1449
.L1785:
	moveq #6,%d0
	move.l %d0,54(%sp)
	move.b %d4,%d5
	addq.b #1,%d5
	move.b %d5,78(%sp)
	and.l #255,%d4
	move.l %d4,74(%sp)
	lea (10,%a3),%a3
	moveq #3,%d2
	move.w #3,%a6
	clr.b 53(%sp)
	move.l %d7,%a5
	jra .L1443
.L1788:
	cmp.l 74(%sp),%a0
	jeq .L1791
.L1579:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1582
	move.l %d1,%d3
.L1582:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1583:
	cmp.l %d1,%d3
	jeq .L1763
	cmp.l %d1,%d6
	jeq .L1608
	move.l 4(%a1),%d0
	jeq .L1762
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1763
.L1585:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1583
	move.l #536870912,%d0
	move.b #1,53(%sp)
.L1570:
	tst.l %d7
	jne .L1571
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1790
.L1784:
	jsr (%a4)
	move.l 32(%a3),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	move.l %d7,-(%sp)
	move.l 62(%sp),-(%sp)
	pea 320.w
	pea 6.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l 28(%a3),%d4
	moveq #15,%d5
	and.l %d0,%d5
	lea (48,%sp),%sp
	sne %d5
	ext.w %d5
	move.l %d0,%d2
	lsr.l #4,%d2
	move.w %d4,%d1
	moveq #15,%d0
	lsr.w %d0,%d1
	add.w %d4,%d1
	asr.w #1,%d1
	sub.w %d5,%d2
	cmp.w %d2,%d1
	jlt .L1792
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jgt .L1793
.L1606:
	tst.w %d2
	jle .L1610
	cmp.w #3,%d0
	jle .L1610
	move.l 12(%a3),66(%sp)
	move.l 24(%a3),%a5
	move.l %a5,-(%sp)
	move.l %d4,-(%sp)
	move.l 70(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,%d7
	move.w %d2,%a1
	add.w %d2,%a1
	move.w %a1,62(%sp)
	sub.w %a1,%d0
	move.w %d0,46(%sp)
	jsr (%a4)
	move.w #0,14676034
	moveq #-1,%d1
	move.l %d1,14676036
	moveq #44,%d0
	sub.w 62(%sp),%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	cmp.w #0,%a5
	jeq .L1610
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d7
	add.l 66(%sp),%d7
	move.w %d5,%d0
	lsl.w #6,%d0
	add.w #-192,%d0
	or.w %d2,%d0
	move.w %d0,46(%sp)
	moveq #0,%d5
.L1614:
	move.l %d5,%d2
	jsr (%a4)
	and.l #6,%d2
	addq.l #1,%d5
	tst.l %d2
	jne .L1660
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1614
	jra .L1610
.L1587:
	move.l %a6,-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 12(%a5),%d3
	add.l %d0,%d3
	moveq #0,%d4
	move.l %d7,82(%sp)
	move.l 58(%sp),%d7
	move.l %d2,58(%sp)
	move.b 53(%sp),%d2
.L1588:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1656
	move.w #778,%d0
.L1589:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1588
	move.l 82(%sp),%d7
	move.l 58(%sp),%d2
	jsr (%a4)
	move.l 32(%a5),%d3
	pea 528.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	jsr memset
	move.l %d7,-(%sp)
	move.l 62(%sp),-(%sp)
	pea 320.w
	pea 6.w
	clr.l -(%sp)
	move.l 4(%a5),-(%sp)
	move.l (%a5),-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	lea (48,%sp),%sp
	move.l 66(%sp),-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	pea 12.w
	moveq #15,%d1
	and.l %d0,%d1
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a1
	sub.w %d1,%a1
	move.l %a1,-(%sp)
	pea 44.w
	move.l %d3,-(%sp)
	pea 12(%a5)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1794
.L1789:
	cmp.l 74(%sp),%a0
	jne .L1579
	move.l #-536870912,%d0
	move.b #1,53(%sp)
	moveq #4,%d4
	jra .L1790
.L1479:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1479
	move.l %d5,%d1
	lsr.l #8,%d1
	and.l #511,%d1
	move.l %d0,%a0
	add.l %d0,%a0
	move.l %a0,%d5
	add.l %a0,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 70(%sp),%d1
	jhi .L1496
	move.l %d3,(%a3)
	move.w %d2,%d1
	and.w #7,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	sub.w %d1,%d0
	add.w %d0,%d0
	move.w %d0,66(%sp)
	move.w %d0,%d1
	add.w #57,%d1
	move.l %d2,%d0
	lsr.l #3,%d0
	neg.w %d0
	and.w #30,%d0
	move.w %d0,74(%sp)
	moveq #0,%d0
	move.w %d1,%d0
	move.w 74(%sp),%d3
	add.w #12,%d3
	move.w %d3,106(%sp)
	move.l %d0,%d5
	lsr.l #4,%d5
	moveq #28,%d6
	add.l %d6,%d0
	move.l %d0,%d3
	lsr.l #4,%d3
	sub.l %d5,%d3
	addq.l #1,%d3
	and.l #15,%d1
	moveq #0,%d6
	not.w %d6
	lsr.l %d1,%d6
	swap %d6
	clr.w %d6
	and.l #15,%d0
	move.l #-32768,%d1
	asr.l %d0,%d1
	or.w %d1,%d6
	move.l %d3,%d0
	add.l %d3,%d0
	move.l %d0,90(%sp)
	tst.b %d7
	jeq .L1480
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l %d6,14676036
	move.l 54(%sp),%a0
	move.l 28(%a0),%d7
	move.l 24(%a0),%d6
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	sub.l 90(%sp),%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d6
	jne .L1481
.L1490:
	move.w 66(%sp),%d3
	add.w #58,%d3
	moveq #0,%d4
	move.w %d3,%d4
	move.l %d4,%d5
	lsr.l #4,%d5
	moveq #26,%d0
	add.l %d0,%d4
	move.l %d4,%d6
	lsr.l #4,%d6
	sub.l %d5,%d6
	addq.l #1,%d6
	jsr (%a4)
	move.w #0,14676034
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
	move.l 28(%a0),%a5
	move.l 24(%a0),%d7
	move.l %d7,-(%sp)
	move.l %a5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d6,%a0
	add.l %d6,%a0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d7
	jne .L1795
.L1482:
	cmp.l 58(%sp),%d2
	jcc .L1496
	move.l 54(%sp),%a0
	move.l 36(%a0),%d3
	move.l 40(%a0),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1493
	move.l %d3,%a0
	moveq #0,%d0
	move.b 1(%a0),%d0
	mulu.w #68,%d0
	move.l %d0,%a0
	move.l 54(%sp),%a1
	add.l 44(%a1),%a0
	move.w %a6,%d0
	mulu.w #400,%d0
	moveq #4,%d4
	or.l %d4,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jhi .L1494
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1494
	add.l %d0,%d3
	jsr (%a4)
	pea 400.w
	move.l %d3,-(%sp)
	move.l 58(%sp),-(%sp)
	jsr memcpy
	move.l 62(%sp),152(%sp)
	move.l 58(%sp),156(%sp)
	moveq #2,%d4
	move.l %d4,160(%sp)
	moveq #20,%d5
	move.l %d5,164(%sp)
	jsr (%a4)
	move.w #4094,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #16,14676068
	move.w #16,14676066
	move.w #16,14676064
	move.w #0,14676070
	jsr (%a4)
	move.l #14676048,%a0
	move.l 62(%sp),(%a0)
	move.l #14676044,%a1
	move.l 106(%sp),(%a1)
	move.l #14676040,%a6
	move.l 98(%sp),(%a6)
	move.l #14676052,%a5
	move.l 58(%sp),(%a5)
	move.w #1282,14676056
	jsr (%a4)
	move.l #14676048,%a0
	move.l 110(%sp),(%a0)
	move.l #14676044,%a1
	move.l 114(%sp),(%a1)
	move.w #0,14676064
	move.l 58(%sp),(%a6)
	move.l 58(%sp),(%a5)
	move.w #1282,14676056
	move.w 86(%sp),%d0
	add.w #16,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.w 82(%sp),%d0
	add.w #61,%d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	pea 160(%sp)
	move.l 78(%sp),%a0
	pea 12(%a0)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1469
	jra .L1438
.L1795:
	move.l %d0,-(%sp)
	move.w 78(%sp),%d0
	add.w #13,%d0
	moveq #63,%d1
	and.l %d0,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 54(%sp),%a0
	move.l 12(%a0),%d4
	add.l %d0,%d4
	add.l %d5,%d5
	add.l %d5,%d4
	or.w #1728,%d6
	moveq #0,%d5
.L1491:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1628
.L1796:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jeq .L1482
.L1767:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jeq .L1796
.L1628:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jne .L1767
	jra .L1482
.L1481:
	move.l %d0,-(%sp)
	move.w 110(%sp),-(%sp)
	clr.w -(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 54(%sp),%a1
	move.l 12(%a1),%d4
	add.l %d0,%d4
	move.l %d5,%d0
	add.l %d5,%d0
	add.l %d0,%d4
	or.w #1856,%d3
	moveq #0,%d5
	move.w #1,%a5
.L1488:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1627
.L1797:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1490
.L1768:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1797
.L1627:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1768
	jra .L1490
.L1599:
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	move.l 70(%sp),%a1
	jsr (%a1)
	addq.l #8,%sp
	move.l 12(%a3),%d3
	add.l %d0,%d3
	moveq #0,%d4
	move.l %d7,66(%sp)
	move.l %d5,%d7
.L1602:
	move.l %d4,%d5
	addq.l #1,%d4
	jsr (%a4)
	tst.b %d2
	jeq .L1658
	and.l #7,%d5
	tst.l %d5
	jne .L1658
	move.w #1018,%d0
.L1603:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	cmp.l %a5,%d4
	jne .L1602
	move.l 66(%sp),%d7
	tst.l %d6
	jne .L1753
	jra .L1784
.L1775:
	move.l %d7,%a1
	move.l %d0,180(%a1)
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l %d7,%a0
	move.l 28(%a0),%d6
	move.l 24(%a0),%d5
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jne .L1451
.L1455:
	move.l %a3,-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1798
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
	jsr (%a4)
	move.l %d7,%a0
	move.l 32(%a0),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %a3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d6,-(%sp)
	move.l %d5,-(%sp)
	clr.l -(%sp)
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	pea 44.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	lea (48,%sp),%sp
	pea 5.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 12.w
	moveq #15,%d1
	and.l %d0,%d1
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d2,-(%sp)
	move.l %d7,%a1
	pea 12(%a1)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1810:
	move.l 14(%a5),%a3
	move.l 18(%a5),%a6
	move.l 22(%a5),94(%sp)
	move.l 26(%a5),54(%sp)
	move.l 30(%a5),98(%sp)
	move.l 34(%a5),66(%sp)
	move.l 38(%a5),102(%sp)
	move.l 42(%a5),%a5
	cmp.b #1,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,46(%sp)
	moveq #0,%d3
	move.b %d4,%d3
	move.l %d3,110(%sp)
	tst.b %d4
	seq %d2
	neg.b %d2
	and.b %d0,%d2
	move.l %d2,%d5
	moveq #29,%d6
	lsl.l %d6,%d5
	tst.b 50(%sp)
	jeq .L1799
.L1456:
	tst.b 74(%sp)
	seq %d3
	neg.b %d3
	cmp.w #0,%a6
	jne .L1458
	moveq #0,%d6
	jra .L1459
.L1624:
	move.l #-2147483648,%d3
	sub.l %a6,%a6
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1496
	jra .L1479
.L1780:
	tst.b %d7
	jeq .L1800
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1475
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1496
	jra .L1479
.L1625:
	move.l #256,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1470
.L1800:
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1801
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1496
	jra .L1479
.L1480:
	jsr (%a4)
	move.w #0,14676034
	move.w #-1,14676084
	move.l %d6,14676036
	move.l 54(%sp),%a1
	move.l 28(%a1),%a5
	move.l 24(%a1),%d7
	move.l %d7,-(%sp)
	move.l %a5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	sub.l 90(%sp),%d1
	move.w %d1,14676064
	move.w %d1,14676070
	tst.l %d7
	jeq .L1482
	move.l %d0,-(%sp)
	move.w 110(%sp),-(%sp)
	clr.w -(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l 54(%sp),%a0
	move.l 12(%a0),%d1
	add.l %d0,%d1
	move.l %d5,%d0
	add.l %d5,%d0
	move.l %d1,%d5
	add.l %d0,%d5
	or.w #1856,%d3
	move.w %d3,90(%sp)
	moveq #0,%d6
	move.l %d2,106(%sp)
	move.w 90(%sp),%d2
.L1486:
	jsr (%a4)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1626
	move.w #778,%d0
.L1487:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a5,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1486
	move.l 106(%sp),%d2
	jra .L1482
.L1626:
	move.w #1018,%d0
	jra .L1487
.L1656:
	move.w #1018,%d0
	jra .L1589
.L1658:
	move.w #778,%d0
	jra .L1603
.L1763:
	moveq #0,%d0
.L1762:
	clr.b 53(%sp)
	jra .L1570
.L1783:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1596:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1592
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1596
	jra .L1592
.L1580:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1584:
	move.l 4(%a0),%d0
	jeq .L1762
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1763
	cmp.l %d1,%d3
	jeq .L1763
	lea (10,%a0),%a0
	cmp.l %d1,%d6
	jeq .L1608
	addq.l #1,%d1
	jra .L1584
.L1526:
	move.l %d2,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1802
.L1533:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jeq .L1641
	clr.b %d3
.L1547:
	move.l 102(%sp),%a0
	lea (%a0,%a5.l),%a1
	move.l %a5,%d0
.L1549:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1548
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1549
	jra .L1548
.L1506:
	move.l %d2,%d3
	moveq #29,%d0
	lsl.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1803
.L1513:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jeq .L1526
	clr.b %d6
.L1527:
	move.l 98(%sp),%a0
	move.l 66(%sp),%a1
	add.l %a0,%a1
	move.l 66(%sp),%d0
.L1529:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1528
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1529
	jra .L1528
.L1457:
	bset #31,%d5
	move.l %d7,%a1
	cmp.l 184(%a1),%d5
	jne .L1804
.L1464:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jeq .L1506
	clr.b %d6
.L1507:
	move.l 94(%sp),%a0
	move.l 54(%sp),%a1
	add.l %a0,%a1
	move.l 54(%sp),%d0
.L1509:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1508
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1509
	jra .L1508
.L1787:
	move.l %a1,%a0
	add.l %d7,%a1
	move.l %d7,%d0
.L1567:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1567
	bset #31,%d0
	moveq #3,%d4
	clr.b 53(%sp)
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1575
	jra .L1574
.L1475:
	or.w #768,%d3
.L1477:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1805:
	cmp.l (%a3),%d3
	jeq .L1496
	jra .L1479
.L1801:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1805
.L1565:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1568:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1568
	move.b 53(%sp),%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1806
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1790
.L1643:
	moveq #0,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jne .L1550
	jra .L1551
.L1637:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1534
	jra .L1535
.L1641:
	moveq #0,%d0
	moveq #0,%d1
	clr.b %d3
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jne .L1550
	jra .L1551
.L1632:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1514
	jra .L1515
.L1622:
	moveq #0,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jne .L1465
	jra .L1466
.L1793:
	moveq #15,%d5
	jra .L1606
.L1792:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jle .L1606
	jra .L1793
.L1791:
	move.l #536870912,%d0
	move.b #1,53(%sp)
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
	jra .L1573
.L1776:
	addq.b #1,%d2
	move.b %d2,106(%sp)
	move.b #4,115(%sp)
	jra .L1467
.L1779:
	addq.b #1,%d2
	move.b #4,46(%sp)
	jra .L1552
.L1778:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,54(%sp)
	jra .L1536
.L1777:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,90(%sp)
	jra .L1516
.L1803:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1514
	jra .L1807
.L1804:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1465
	jra .L1808
.L1802:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1534
	jra .L1809
.L1806:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d4
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1575
	jra .L1574
.L1798:
	move.l #320,%d6
	moveq #0,%d5
	moveq #0,%d3
	jsr (%a4)
	move.l %d7,%a0
	move.l 32(%a0),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %a3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d6,-(%sp)
	move.l %d5,-(%sp)
	clr.l -(%sp)
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	pea 44.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	lea (48,%sp),%sp
	pea 5.w
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 12.w
	moveq #15,%d1
	and.l %d0,%d1
	sne %d1
	ext.w %d1
	lsr.l #4,%d0
	move.l %d0,%a0
	sub.w %d1,%a0
	move.l %a0,-(%sp)
	pea 44.w
	move.l %d2,-(%sp)
	move.l %d7,%a1
	pea 12(%a1)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1810
.L1451:
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1454:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1455
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1454
	jra .L1455
.L1629:
	move.w #1018,%d0
	jra .L1502
.L1634:
	move.w #1018,%d0
	jra .L1522
.L1639:
	move.w #1018,%d0
	jra .L1542
.L1645:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1557
	jra .L1559
.L1646:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1560
	jra .L1551
.L1630:
	move.w #3066,%d0
	jra .L1505
.L1635:
	move.w #3066,%d0
	jra .L1525
.L1640:
	move.w #3066,%d0
	jra .L1545
.L1660:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1614
	jra .L1610
.L1494:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1493:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1612:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1608:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1812:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1813
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	move.w #0,(%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1813
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1813
	lea 8(%a3,%d0.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1813
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1813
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
	jcc .L1813
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1813
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1813
	lea 28(%a3,%d0.l),%a5
	move.w %d1,(%a5)
	lea (17,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1813
	lea 32(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (19,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1813
	lea 36(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (21,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1813
	lea 40(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (23,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1813
	lea 44(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (25,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1813
	lea 48(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (27,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1813
	lea 52(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (29,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1813
	lea 56(%a3,%d0.l),%a0
	move.w %a1,(%a0)
	lea (31,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1813
	lea 60(%a3,%d0.l),%a0
	move.w #20992,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1813:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_CshLAcUJGhRMX_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_CshLAcUJGhRMX_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_CshLAcUJGhRMX_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0,%a0
.L1821:
.L1822:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1822
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1825
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1825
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
	lea f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1825
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1825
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
.L1825:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_CshLAcUJGhRMX_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_CshLAcUJGhRMX_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCshaX9814fGzs_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCshaX9814fGzs_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCshaX9814fGzs_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1830:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1831
	move.b 2(%a1),%d0
	jeq .L1829
	moveq #0,%d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	moveq #0,%d0
.L1834:
	cmp.l %a3,%a0
	jhi .L1856
	jeq .L1836
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1838
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1836
	cmp.b #63,%d1
	jhi .L1841
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1841
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1838
	cmp.b %d3,%d1
	jeq .L1838
.L1841:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1834
	clr.b %d0
.L1832:
.L1829:
	movem.l (%sp)+,#7180
	rts
.L1838:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1829
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1836:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1856:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1831:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCshaX9814fGzs_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCshaX9814fGzs_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game, @function
f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game:
	lea (-12,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 28(%sp),%a2
.L1858:
	moveq #3,%d0
	cmp.l 32(%sp),%d0
	jcc .L1859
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
	jeq .L1873
.L1868:
	move.l 24(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (12,%sp),%sp
	rts
.L1863:
.L1873:
	move.l 32(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1874
.L1861:
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L1868
	moveq #11,%d0
	cmp.l 32(%sp),%d0
	jcc .L1875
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
	jne .L1868
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.l %d0,12(%sp)
	move.w #32,%a0
	add.l %d0,%a0
	cmp.l 32(%sp),%a0
	jhi .L1868
	tst.l 12(%sp)
	jeq .L1869
	lea (32,%a2),%a1
	move.l %a1,8(%sp)
	move.l 12(%sp),%d2
	add.l %a1,%d2
	move.l %d2,16(%sp)
	move.l #-2128831035,%d0
.L1867:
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
	jne .L1867
.L1866:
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
	jne .L1868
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
.L1869:
	move.l #-2128831035,%d0
	jra .L1866
.L1875:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1859:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_32
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1874:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game, .-f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L1877:
	move.w 18(%sp),%d1
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jeq .L1879
.L1882:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1888:
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jne .L1882
.L1879:
	add.l 12(%sp),%d1
	move.l %d1,%a0
	move.l 900(%a0),%a1
	cmp.l 20(%sp),%a1
	jeq .L1883
	cmp.w #0,%a1
	sne %d2
	neg.b %d2
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1880:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b %d2,%d0
	jne .L1888
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d3
	cmp.l %d1,%d3
	jne .L1880
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1883:
	moveq #1,%d0
.L1878:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred:
	subq.l #4,%sp
	movem.l #14384,-(%sp)
	move.l 32(%sp),%d4
.L1890:
	move.w %d4,%d0
	muls.w #110,%d0
	move.l 28(%sp),%a0
	add.l %d0,%a0
	move.l 896(%a0),20(%sp)
	move.l 28(%sp),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a3
.L1891:
	cmp.l %d2,%d4
	jeq .L1894
	tst.l (%a2)
	jne .L1902
.L1894:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1891
.L1903:
	clr.b %d3
.L1893:
.L1889:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L1902:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L1894
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1889
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1891
	jra .L1903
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
.L1905:
	move.w %d4,%d0
	muls.w #110,%d0
	lea (%a3,%d0.l),%a0
	move.l 896(%a0),%d5
	move.b 2250(%a3),%d0
	cmp.b #8,%d0
	jhi .L1906
	tst.b %d0
	jeq .L1907
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1909:
	cmp.b 12(%a0),%d3
	jeq .L1910
.L1911:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L1909
.L1907:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	moveq #0,%d2
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a5
.L1913:
	cmp.l %d2,%d4
	jeq .L1915
	tst.l (%a2)
	jeq .L1915
	cmp.b #1,12(%a2)
	jeq .L1916
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L1915
.L1916:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L1915
	cmp.b 35(%sp),%d3
	jeq .L1936
.L1917:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L1904
.L1915:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1913
	clr.b %d0
.L1904:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1910:
	cmp.l 4(%a0),%d5
	jeq .L1911
	moveq #1,%d0
.L1912:
.L1937:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1936:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L1917
	cmp.b #7,%d0
	jeq .L1917
	moveq #1,%d0
	jra .L1937
.L1906:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready:
	subq.l #8,%sp
	move.l %a2,-(%sp)
.L1939:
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
	move.w .L1942(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&10
.L1942:
	.word .L1970-.L1942
	.word .L1950-.L1942
	.word .L1949-.L1942
	.word .L1948-.L1942
	.word .L1947-.L1942
	.word .L1946-.L1942
	.word .L1968-.L1942
	.word .L1944-.L1942
	.word .L1943-.L1942
	.word .L1941-.L1942
.L1962:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L1944:
	cmp.w #0,%a1
	sne %d0
	neg.b %d0
	move.b %d0,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1958:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b 8(%sp),%d0
	move.b %d0,7(%sp)
	jne .L1984
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L1958
.L1970:
	moveq #1,%d0
.L1951:
.L1938:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1968:
	clr.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1943:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1946:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1941:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1950:
	cmp.w #0,%a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1949:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L1985
	tst.b %d0
	jeq .L1970
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1957:
	cmp.l (%a0),%a1
	jeq .L1968
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L1957
	moveq #1,%d0
	jra .L1938
.L1948:
	move.l 8(%sp),%a0
	cmp.w #2,(%a0)
	jeq .L1970
	move.l 8(%sp),%a0
	cmp.l 20(%a0),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1947:
	move.l 8(%sp),%a2
	cmp.b #2,59(%a2)
	jeq .L1970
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
.L1984:
	muls.w #110,%d1
	add.l #800,%d1
	add.l 16(%sp),%d1
	move.l %d1,8(%sp)
	move.l %d1,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L1986
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L1962
	jhi .L1963
	cmp.b #2,%d1
	jeq .L1938
.L1960:
	move.b 7(%sp),%d0
.L1987:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1963:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L1960
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1986:
	clr.b 7(%sp)
	move.b 7(%sp),%d0
	jra .L1987
.L1985:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action:
	subq.l #4,%sp
	movem.l #8244,-(%sp)
	move.l 24(%sp),%a5
.L1989:
	lea (800,%a5),%a3
	move.w 30(%sp),%d0
	muls.w #110,%d0
	move.l 96(%a3,%d0.l),%d1
	lea (896,%a5),%a2
	move.l %a2,%a0
	moveq #0,%d2
.L1990:
	move.l (%a0),%d0
	jeq .L1991
	cmp.l %d1,%d0
	jeq .L1991
	cmp.b #1,12(%a0)
	jeq .L2011
.L1991:
	addq.l #1,%d2
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1990
.L2001:
	moveq #0,%d2
.L1992:
	move.b 2245(%a5),%d0
	cmp.b #7,%d0
	jhi .L1995
	and.l #255,%d0
	muls.w #74,%d0
	lea 16(%a5,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2003
	move.l 24(%a0),%d0
	cmp.l %d2,%d0
	jeq .L1996
	tst.l %d0
	jeq .L1996
.L2003:
	lea (18,%sp),%a0
.L1996:
	move.w #2,(%a0)
	movem.l (%sp)+,#11268
	addq.l #4,%sp
	rts
.L2011:
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2001
	muls.w #110,%d2
	move.l 96(%a3,%d2.l),%d2
	jeq .L1992
	sub.l %a3,%a3
.L1994:
	cmp.l 28(%sp),%a3
	jeq .L1998
	cmp.l (%a2),%d2
	jeq .L1999
.L1998:
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L1994
	jra .L1992
.L1999:
	move.l %a3,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L1994
	jra .L1992
.L1995:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_32
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
.L2013:
	moveq #23,%d0
	cmp.l %a1,%d0
	jcc .L2019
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
	jhi .L2016
	sub.l %d0,%a1
	moveq #3,%d1
	cmp.l %a1,%d1
	jcc .L2016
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
.L2019:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2016:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a1
	move.l 12(%sp),%a0
.L2021:
	moveq #17,%d0
	cmp.l 16(%sp),%d0
	jcc .L2027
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
	jhi .L2024
	move.l 16(%sp),%d2
	sub.l %d0,%d2
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L2024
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
.L2027:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2024:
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
.L2029:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2030
	move.b 1(%a5),%d3
	jne .L2040
	clr.b %d0
.L2031:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2040:
	moveq #0,%d6
	move.b %d3,%d6
	moveq #0,%d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a2
.L2033:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2035
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2033
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2035:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2030:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2042:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2043
	move.b 501(%a0),%d3
	moveq #0,%d0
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
	jeq .L2050
	move.b -8(%a5),%d0
.L2046:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2043:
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
.L2050:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2046
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2052:
	moveq #0,%d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2053
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2054:
	cmp.l %d0,%a1
	jeq .L2065
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2066
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2059
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2059
	cmp.b %d2,%d4
	jeq .L2067
.L2060:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2054
.L2053:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2067:
	moveq #0,%d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2060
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
.L2066:
	clr.w %d0
	clr.w %d1
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2059:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2065:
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
.L2069:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2075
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
	jhi .L2072
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2072
	moveq #0,%d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2075:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2072:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2077:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2078
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2078
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2078:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2083:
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
	jhi .L2084
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2085:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2086
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2087:
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2086:
	move.w %d0,%d1
	lsl.w #4,%d1
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2084:
	lsl.w #4,%d2
	jra .L2085
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.w 18(%sp),6(%sp)
.L2091:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2099
	move.b %d0,%d2
	addq.b #1,%d2
.L2095:
	add.b %d1,%d0
	and.l #31,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 6(%sp),2260(%a1)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L2099:
	cmp.b #31,%d1
	jhi .L2100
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
.L2100:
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
	move.l 52(%sp),%d1
.L2102:
	moveq #27,%d0
	cmp.l %d1,%d0
	jcc .L2108
	moveq #0,%d0
	move.b 26(%a0),%d0
	lsl.l #8,%d0
	or.b 27(%a0),%d0
	moveq #0,%d2
	move.b 59(%sp),%d2
	mulu.w #26,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2105
	sub.l %d0,%d1
	moveq #25,%d2
	cmp.l %d1,%d2
	jcc .L2105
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
.L2108:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2105:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
.L2110:
	moveq #29,%d0
	cmp.l 12(%sp),%d0
	jcc .L2116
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
	jhi .L2113
	move.l 12(%sp),%a1
	sub.l %d1,%a1
	moveq #5,%d2
	cmp.l %a1,%d2
	jcc .L2113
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
.L2116:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2113:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
	move.b 15(%sp),%d0
.L2118:
	cmp.b #7,%d0
	jhi .L2119
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2117
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2117
	cmp.b #3,%d1
	jeq .L2126
.L2121:
.L2117:
	moveq #1,%d0
	rts
.L2126:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
.L2119:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2128:
	move.b 2250(%a2),%d4
	moveq #0,%d2
	move.b %d4,%d2
	jeq .L2129
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,%a4
.L2132:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	moveq #0,%d0
.L2133:
	cmp.l (%a0),%d1
	jne .L2145
	tst.b %d6
	jne .L2169
.L2145:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2133
.L2146:
	cmp.l %d2,%d3
	jeq .L2129
.L2166:
.L2131:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2132
	pea g_anon_36683225439e53b7ed2c8edfda26a160_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2169:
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
	jne .L2166
.L2129:
	moveq #3,%d5
	cmp.l 2328(%a2),%d5
	jcc .L2134
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2127
	and.l #255,%d3
	lea (672,%a2),%a1
	lsl.l #4,%d2
	add.l %a1,%d2
	lea (16,%a2),%a2
	moveq #0,%d0
.L2137:
	tst.b %d4
	jne .L2170
	clr.b %d1
.L2138:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2171
	cmp.w #2,(%a2)
	jeq .L2172
	moveq #1,%d1
.L2143:
	cmp.b 72(%a2),%d1
	jeq .L2144
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2144:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2137
.L2127:
	movem.l (%sp)+,#7420
	rts
.L2170:
	move.l %a1,%a0
.L2139:
	btst #0,14(%a0)
	jeq .L2141
	moveq #0,%d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2173
.L2141:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2139
	clr.b %d1
	jra .L2138
.L2172:
	cmp.b #2,59(%a2)
	jeq .L2143
	move.b 58(%a2),%d1
	jra .L2143
.L2173:
	moveq #2,%d1
	jra .L2138
.L2171:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2134:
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
	move.l 16(%sp),%a0
	move.l 20(%sp),%d1
.L2175:
	cmp.l %d1,%a0
	jls .L2176
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a0,%d2
	jcc .L2176
	move.b (%a1,%d1.l),%d0
	move.b (%a1,%d2.l),%d2
	move.l %d1,%d3
	addq.l #2,%d3
	cmp.l %a0,%d3
	jcc .L2176
	addq.l #3,%d1
	cmp.l %a0,%d1
	jcc .L2176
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
.L2176:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on:
	lea (-36,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 90(%sp),76(%sp)
	move.w 94(%sp),78(%sp)
.L2181:
	move.l 84(%sp),%a0
	move.b 32(%a0),75(%sp)
	move.l 4(%a0),%a6
	jne .L2182
	cmp.w #0,%a6
	jeq .L2210
	move.l 84(%sp),%a0
	move.l (%a0),%a5
.L2194:
	move.l 84(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2196
.L2199:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2195:
.L2182:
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
.L2185:
	move.b 74(%sp),%d4
	addq.b #1,74(%sp)
	cmp.l %a0,%a6
	jls .L2186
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	lea (12,%sp),%sp
	tst.b %d2
	jne .L2211
.L2187:
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2185
.L2212:
.L2193:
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
	jeq .L2194
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2211:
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
.L2189:
	addq.l #1,%d5
	move.l %d6,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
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
	jeq .L2190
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
	jle .L2191
	cmp.l 46(%sp),%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2190:
	addq.l #4,%d6
	cmp.l 54(%sp),%d5
	jne .L2189
	move.l %d7,%a2
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2185
	jra .L2212
.L2191:
	cmp.l 46(%sp),%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2190
.L2196:
	move.l 84(%sp),%a1
	move.l 24(%a1),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a3
	lea f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,%a4
	move.w 76(%sp),%d6
	move.w 78(%sp),%d7
.L2197:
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
	jne .L2213
.L2198:
	addq.l #1,%d2
	addq.l #8,%a2
	cmp.l %d5,%d2
	jeq .L2199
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
	jeq .L2198
.L2213:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2186:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2210:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 92(%sp),%a0
	move.l 104(%sp),%a1
	move.w 98(%sp),56(%sp)
	move.w 102(%sp),58(%sp)
.L2215:
	move.l 28(%a0),46(%sp)
	jeq .L2224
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
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a4
	lea __mulsi3,%a2
.L2217:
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
	jsr f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along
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
	jeq .L2218
	cmp.l 68(%sp),%d5
	jeq .L2239
	jls .L2223
.L2218:
	tst.w 44(%sp)
	jeq .L2227
	cmp.l 50(%sp),%d5
	jeq .L2240
	jcc .L2223
.L2227:
	move.l %d5,50(%sp)
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
.L2221:
.L2223:
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2217
.L2241:
	move.l 88(%sp),%a2
	move.l 50(%sp),2(%a2)
	move.l 72(%sp),6(%a2)
	move.w 78(%sp),10(%a2)
	move.w 76(%sp),12(%a2)
.L2216:
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L2239:
	cmp.l 80(%sp),%d6
	jhi .L2218
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2217
	jra .L2241
.L2240:
	cmp.l 72(%sp),%d6
	jcc .L2223
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
	jra .L2223
.L2224:
	clr.w 44(%sp)
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map7nearest
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free:
	lea (-216,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 270(%sp),78(%sp)
	move.w 274(%sp),80(%sp)
	move.w 278(%sp),82(%sp)
	move.w 282(%sp),84(%sp)
.L2243:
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
	jlt .L2311
	move.l 54(%sp),%d1
.L2244:
	tst.l 66(%sp)
	jlt .L2312
	move.l 66(%sp),%d0
.L2245:
	move.l %d1,58(%sp)
	cmp.l %d1,%d0
	jls .L2246
	move.l %d0,58(%sp)
.L2246:
	moveq #3,%d1
	cmp.l 58(%sp),%d1
	jcs .L2247
.L2274:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2247:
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
	jeq .L2288
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2250
	move.w %d5,%d0
.L2250:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,50(%sp)
	cmp.w %d3,%d5
	jle .L2251
	move.w %d5,%d3
.L2251:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,88(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2252
	move.w %d4,%d0
.L2252:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,96(%sp)
	cmp.w %d2,%d4
	jle .L2253
	move.w %d4,%d2
.L2253:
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
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a3
	move.l %d7,%a2
	move.l %a6,%a5
.L2254:
	addq.b #1,86(%sp)
	cmp.l %a0,%a2
	jls .L2255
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
	jne .L2313
.L2256:
	move.l 62(%sp),%a0
	add.l 46(%sp),%a0
	move.b 87(%sp),%d0
	cmp.b 86(%sp),%d0
	jne .L2254
	moveq #32,%d1
	cmp.l 92(%sp),%d1
	jcs .L2279
	moveq #1,%d0
	cmp.l 92(%sp),%d0
	jcc .L2274
.L2249:
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
.L2275:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2276:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2282
.L2248:
.L2280:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2282
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2280
.L2282:
	cmp.l %d3,%d1
	jne .L2275
	move.l 132(%sp),%d3
	moveq #0,%d0
	move.w 94(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a4,%d4
	add.l %d0,%d4
	lea __mulsi3,%a3
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a4
	move.l 66(%sp),%d6
	move.l 58(%sp),%d5
	move.l 264(%sp),%d7
	move.w 78(%sp),%a5
	move.w 80(%sp),%a6
.L2277:
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jgt .L2314
.L2278:
	addq.l #4,%a2
	cmp.l %d4,%a2
	jeq .L2274
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jle .L2278
	jra .L2314
.L2312:
	move.l 74(%sp),%d0
	sub.l %a0,%d0
	jra .L2245
.L2311:
	move.l 70(%sp),%d1
	sub.l %a1,%d1
	jra .L2244
.L2288:
	moveq #2,%d0
	move.l %d0,92(%sp)
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
	jra .L2275
.L2313:
	move.w %d0,%d5
	clr.w %d0
	swap %d0
	move.l %d0,%a6
	move.l 62(%sp),%d6
	moveq #0,%d2
.L2258:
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
	jle .L2260
	move.w %d3,%d0
.L2260:
	move.w %d0,%a0
	cmp.l 50(%sp),%a0
	jlt .L2259
	move.w %d1,%d0
	cmp.w %d1,%d3
	jge .L2261
	move.w %d3,%d0
.L2261:
	move.w %d0,%a0
	cmp.l 88(%sp),%a0
	jgt .L2259
	move.w %d5,%d0
	cmp.w %d5,%d4
	jle .L2262
	move.w %d4,%d0
.L2262:
	move.w %d0,%a0
	cmp.l 96(%sp),%a0
	jlt .L2259
	move.w %d5,%d0
	cmp.w %d5,%d4
	jge .L2263
	move.w %d4,%d0
.L2263:
	move.w %d0,%a0
	cmp.l 124(%sp),%a0
	jgt .L2259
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
	jeq .L2264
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
	jlt .L2315
	move.l 112(%sp),%d1
	sub.l %d0,%d1
	move.l %d1,108(%sp)
	jmi .L2264
	cmp.l 128(%sp),%d1
	jgt .L2264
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
.L2283:
	tst.l %d1
	jlt .L2264
	cmp.l 128(%sp),%d1
	jhi .L2264
	cmp.l #65535,128(%sp)
	jhi .L2316
.L2270:
	moveq #31,%d0
	cmp.l 92(%sp),%d0
	jcs .L2272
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
.L2272:
	addq.l #1,92(%sp)
.L2264:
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
	jsr f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2317
.L2259:
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2258
	jra .L2256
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
	jsr f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along
	lea (24,%sp),%sp
	moveq #31,%d1
	cmp.l 92(%sp),%d1
	jcs .L2269
	move.w 94(%sp),%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (132,%sp),%a0
	move.l %d0,(%a0,%d1.l)
.L2269:
	addq.l #1,92(%sp)
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2258
	jra .L2256
.L2314:
	add.l %d3,%d2
	move.l %d2,%d2
	jpl .L2318
	addq.l #1,%d2
.L2318:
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
	jne .L2278
.L2279:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2315:
	sub.l 112(%sp),%d0
	move.l %d0,108(%sp)
	move.l 120(%sp),%d0
	sub.l 116(%sp),%d0
	move.l %d0,128(%sp)
	tst.l 108(%sp)
	jlt .L2264
	cmp.l 108(%sp),%d0
	jlt .L2264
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
	jra .L2283
.L2316:
	move.l 128(%sp),%d0
	move.l 108(%sp),%d1
.L2271:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L2271
	move.l %d0,128(%sp)
	move.l %d1,108(%sp)
	jra .L2270
.L2255:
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
	move.l 20(%sp),%a3
	move.l 24(%sp),%a2
.L2320:
	move.l (%a2),(%a3)
	move.w 4(%a2),4(%a3)
	clr.w (%a2)
	move.w (%a3),%d0
	btst #0,%d0
	jne .L2319
	move.b 18(%a2),%d0
	cmp.b #-1,%d0
	jeq .L2334
	move.b 19(%a2),15(%sp)
	moveq #0,%d1
	move.b %d0,%d1
	move.l %d1,10(%sp)
	cmp.b 15(%sp),%d0
	jne .L2335
	st %d0
.L2325:
	move.b %d0,18(%a2)
	move.l 10(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 28(%sp),%a0
	add.l 8(%a0),%d0
	move.l %d0,-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w %d1,2(%a3)
	move.w %d0,4(%a3)
	move.w #1,(%a3)
.L2327:
.L2321:
.L2319:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2334:
	move.w 6(%a2),%d0
	move.l 8(%a2),%d1
	clr.w 6(%a2)
	btst #0,%d0
	jeq .L2336
	move.w #1,(%a3)
	move.l %d1,2(%a3)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2335:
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
	jcc .L2328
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w %d1,2(%a3)
	move.w %d0,4(%a3)
	move.w #1,(%a3)
	jra .L2319
.L2336:
	move.l 12(%a2),(%a3)
	move.w 16(%a2),4(%a3)
	clr.w 12(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2328:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_21_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new:
	movem.l #15920,-(%sp)
	move.l 32(%sp),%a3
	move.l 36(%sp),%a2
	move.l 40(%sp),%d2
.L2338:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2345
	move.b (%a2),%d3
	add.b 1(%a2),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2345
	tst.b %d3
	jeq .L2344
	clr.b %d1
	move.w #4,%a1
.L2342:
	cmp.l %a1,%d2
	jls .L2343
	addq.b #1,%d1
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea 2(%a1,%a0.l),%a1
	cmp.b %d3,%d1
	jne .L2342
.L2341:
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
.L2344:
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
.L2345:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2343:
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
.L2349:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2355
	moveq #0,%d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	moveq #0,%d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2352
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2352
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
.L2355:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2352:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
.L2357:
	moveq #0,%d0
	move.b 18(%a5),%d0
	moveq #0,%d1
	move.b 19(%a5),%d1
	tst.b %d0
	jeq .L2358
	cmp.b #2,%d0
	jeq .L2359
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	st %d1
.L2361:
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
.L2359:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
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
.L2358:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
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
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 16(%sp),%a2
	move.l 20(%sp),%a0
	move.l 24(%sp),%a1
.L2366:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2374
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
	jhi .L2369
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2369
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
	jhi .L2371
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2371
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
.L2374:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2371:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2369:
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
	move.l 32(%sp),%d2
.L2376:
	moveq #25,%d0
	cmp.l %d2,%d0
	jcc .L2382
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
	jhi .L2379
	sub.l %d0,%d2
	moveq #13,%d1
	cmp.l %d2,%d1
	jcc .L2379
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
.L2382:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2379:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at:
	link.w %a5,#-20
	movem.l #14368,-(%sp)
	move.l 12(%a5),%d2
	move.l 20(%a5),%a2
.L2384:
	moveq #0,%d0
	move.b 19(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -4(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %d2,%d0
	jcc .L2385
	move.l 8(%a5),%a0
	move.b (%a0,%d0.l),%d4
	jeq .L2403
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a0
	sub.l %d0,%a0
	move.l 8(%a5),%a1
	add.l %d0,%a1
	moveq #0,%d1
	clr.l -18(%a5)
	move.w %a2,%a2
.L2390:
	cmp.l %a0,%d1
	jcc .L2389
	moveq #1,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2389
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
	jcc .L2389
	moveq #3,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2389
	cmp.l %d2,%a2
	jle .L2392
	addq.l #1,-18(%a5)
	addq.l #4,%d1
	cmp.l -18(%a5),%d4
	jne .L2390
	add.l %d4,%d4
	move.l %d4,%a2
	lea -2(%a2,%d4.l),%a2
	move.l %a2,%d0
	cmp.l %a0,%a2
	jcc .L2389
	moveq #1,%d1
	or.l %d0,%d1
	cmp.l %a0,%d1
	jcc .L2389
	move.b (%a1,%a2.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2383:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2403:
	move.l #256,%d0
.L2386:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2392:
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l -18(%a5)
	jeq .L2383
	move.l %d1,%d3
	subq.l #4,%d3
	cmp.l %a0,%d3
	jcc .L2389
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a0,%d4
	jcc .L2389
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
	jcc .L2389
	moveq #1,%d4
	or.l %d1,%d4
	cmp.l %a0,%d4
	jcc .L2389
	cmp.l %d2,%d3
	jge .L2383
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
.L2389:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2385:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers:
	link.w %a5,#-48
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-46(%a5)
	move.l 8(%a5),%a0
	move.b 15(%a5),%d1
	move.w 18(%a5),-34(%a5)
	move.w 22(%a5),-30(%a5)
.L2405:
	cmp.b #7,%d1
	jhi .L2416
	and.l #255,%d1
	move.w %d1,%d2
	muls.w #74,%d2
	lea 16(%a0,%d2.l),%a1
	move.l %a1,-42(%a5)
	move.b 70(%a1),-38(%a5)
	move.b -38(%a5),%d2
	cmp.b 2246(%a0),%d2
	jeq .L2422
.L2416:
	clr.w -42(%a5)
.L2406:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2422:
	move.l 2324(%a0),-26(%a5)
	move.l 2328(%a0),-22(%a5)
	move.l %d1,-(%sp)
	move.l -22(%a5),-(%sp)
	move.l -26(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -42(%a5),%a2
	move.w 62(%a2),-18(%a5)
	move.w -18(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -22(%a5),-(%sp)
	move.l -26(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,-26(%a5)
	moveq #0,%d0
	move.b -3(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	lea (24,%sp),%sp
	tst.l %d0
	jlt .L2423
	asr.l #4,%d0
	move.l %d0,-38(%a5)
	moveq #0,%d0
	move.b -2(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d0
	jlt .L2424
.L2408:
	asr.l #4,%d0
	move.l -42(%a5),%a2
	move.w 60(%a2),%a1
	move.w -18(%a5),%a0
	move.w -34(%a5),%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2409
	tst.w -34(%a5)
	jlt .L2417
	cmp.w #-2047,-30(%a5)
	jge .L2411
	move.l #-32768,%d1
	sub.l %a0,%d1
	move.l %d1,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	move.l #-32768,-42(%a5)
.L2412:
	move.l %d1,%a1
	add.l %d1,%a1
	cmp.l -38(%a5),%a1
	jgt .L2419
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
.L2426:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2409:
	move.w -34(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-34(%a5)
.L2410:
	cmp.w #-2047,-30(%a5)
	jlt .L2418
.L2425:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
.L2413:
	move.l -42(%a5),%a2
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l -34(%a5),%d1
	sub.l %a1,%d1
	jpl .L2412
	move.l %a1,%d1
	sub.l -34(%a5),%d1
	jra .L2412
.L2424:
	moveq #15,%d2
	add.l %d2,%d0
	jra .L2408
.L2423:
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
	jge .L2408
	jra .L2424
.L2418:
	move.l #-32768,-42(%a5)
	jra .L2413
.L2417:
	move.l #-32768,-34(%a5)
	cmp.w #-2047,-30(%a5)
	jlt .L2418
	jra .L2425
.L2419:
	clr.w -42(%a5)
	move.l -38(%a5),%d1
	asr.l #4,%d1
	asr.l #4,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	jra .L2426
.L2411:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	jra .L2412
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-56
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2428:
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
.L2429:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2495
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2434:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2472
	cmp.b #-1,%d0
	jeq .L2472
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2498
.L2432:
.L2472:
.L2433:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2434
.L2495:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2499
.L2435:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2500
	tst.b %d1
	jeq .L2446
	lea (1744,%a4),%a1
	and.l #255,%d1
	add.l %a1,%d1
	clr.b %d0
.L2444:
	addq.l #1,%a1
	cmp.b #31,%d0
	jhi .L2445
	and.l #255,%d0
	lea (%a3,%d0.l),%a0
	move.b -1(%a1),188(%a0)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2445:
	cmp.l %d1,%a1
	jne .L2444
.L2446:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2501
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2447:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2448:
	cmp.l %a0,%a1
	jeq .L2502
.L2452:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2503
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2452
.L2502:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2504
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2505
	tst.b %d3
	jne .L2506
.L2457:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2471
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
.L2503:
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
	jra .L2448
.L2471:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -96(%a5),#23804
	unlk %a5
	rts
.L2504:
	move.b -41(%a5),%d2
	btst #0,%d2
	jeq .L2507
.L2469:
	move.b #1,-41(%a5)
	jra .L2457
.L2499:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2435
	moveq #0,%d0
	move.b -2(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	add.l %d0,%a1
	lea 72(%a3,%d0.l),%a0
	move.l %d0,%d1
	moveq #64,%d2
	cmp.l %d0,%d2
	jhi .L2508
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
.L2439:
	addq.l #1,%d0
	cmp.l -40(%a5),%a0
	jeq .L2509
	btst #0,(%a2,%d0.l)
	jeq .L2510
	st %d1
.L2450:
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2439
.L2514:
	move.l %d2,%a3
	jra .L2435
.L2498:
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
	jhi .L2511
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
	jra .L2429
.L2507:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2462:
	tst.l (%a2)
	jne .L2512
.L2463:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2462
.L2513:
	clr.b -41(%a5)
	jra .L2457
.L2512:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2469
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2462
	jra .L2513
.L2506:
	lea (2196,%a4),%a2
	moveq #0,%d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2460:
	addq.l #1,%a2
	moveq #0,%d0
	move.b -1(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	cmp.b #15,%d2
	jhi .L2461
	and.l #255,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a0
	move.w -30(%a5),150(%a0)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2461:
	cmp.l %a2,%d3
	jne .L2460
	jra .L2457
.L2510:
	move.b (%a3,%d0.l),%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2439
	jra .L2514
.L2511:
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
	jra .L2429
.L2508:
	moveq #64,%d1
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
	jra .L2439
.L2500:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2509:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2505:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2501:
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
.L2516:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2517
	cmp.w #2,%d0
	jeq .L2518
	tst.w %d0
	jne .L2519
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2533
.L2519:
	clr.b %d0
.L2526:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2518:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2519
	cmp.b #-1,%d0
	jeq .L2519
	and.w #7,%d2
	muls.w #74,%d2
	move.l -18(%a5),%a0
	cmp.b 86(%a0,%d2.l),%d0
	seq %d0
	neg.b %d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2517:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
.L2533:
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
	jhi .L2519
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2519
	moveq #0,%d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2534
	add.l -18(%a5),%d0
	move.l %d0,%a0
	move.b 608(%a0),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2534:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2536:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2537
	tst.b %d0
	jne .L2733
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2542
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2539:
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
	jhi .L2634
.L2735:
	tst.b %d1
	jeq .L2634
	move.l #67174399,%d0
.L2535:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2537:
	cmp.w #179,-84(%a5)
	jgt .L2631
	tst.b %d0
	jne .L2631
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2542
	tst.b -118(%a5)
	jne .L2631
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2631
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2734
	move.w #-1,-100(%a5)
.L2573:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2596
	btst #0,502(%a2)
	jeq .L2730
.L2596:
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	btst #0,-71(%a5)
	jeq .L2730
	move.w -100(%a5),%d0
	lsr.w #8,%d0
	tst.b %d0
	jeq .L2598
	cmp.b #2,%d0
	jhi .L2599
.L2730:
	moveq #0,%d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2733:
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
	jls .L2735
.L2634:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2635
	tst.b %d0
	jeq .L2635
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2631:
	moveq #0,%d0
	not.w %d0
.L2540:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2635:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2636
	tst.b %d0
	jeq .L2636
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2636:
	tst.b -116(%a5)
	jeq .L2547
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2631
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2608
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2736
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2547:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2549
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2737
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2734:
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
	jls .L2633
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%a0
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2575
	moveq #64,%d1
.L2575:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (607,%a2),%a2
	move.l %a2,-92(%a5)
.L2576:
	and.l #255,%d1
	move.l %d1,%a1
.L2577:
	cmp.l %d0,%a1
	jeq .L2738
	move.l %d0,%d1
	addq.l #1,%d1
	move.l -92(%a5),%a2
	btst #0,(%a2,%d1.l)
	jeq .L2739
	cmp.l %a0,%d1
	jeq .L2574
	move.l %d1,%d0
	jra .L2577
.L2598:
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
	jlt .L2730
.L2599:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2633:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2574:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2581
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2573
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2583:
.L2584:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2585
	cmp.b -118(%a5),%d0
	jne .L2584
	jra .L2573
.L2549:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2553
	tst.b %d0
	jeq .L2553
	moveq #0,%d1
.L2551:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2542
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2600
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2585:
	cmp.b #7,-116(%a5)
	jhi .L2586
	moveq #0,%d0
	move.b -116(%a5),%d0
	move.w %d0,%d1
	muls.w #74,%d1
	move.l -110(%a5),%a2
	move.w 78(%a2,%d1.l),-98(%a5)
	move.w -94(%a5),%d2
	cmp.w -98(%a5),%d2
	jle .L2740
.L2590:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2591
	move.b -118(%a5),%d0
.L2591:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2584
	jra .L2573
.L2740:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	move.l -110(%a5),-(%sp)
	lea (-78,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	tst.w -78(%a5)
	jeq .L2590
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2590
.L2739:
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
	jge .L2592
	cmp.w %d2,%d0
	jgt .L2592
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2592
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2592
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2592
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2592:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2594
	move.b -119(%a5),%d0
.L2594:
	and.l #255,%d0
	move.l %d0,%a0
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2595
	moveq #64,%d1
.L2595:
	cmp.l -122(%a5),%a0
	jeq .L2574
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	jra .L2577
.L2600:
	add.l 8(%a5),%a0
	move.l #256,%d0
	or.b 188(%a0),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2553:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2637
	tst.b %d0
	jeq .L2637
	moveq #1,%d1
	jra .L2551
.L2737:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2741
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2742:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2608:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2741:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2535
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2742
.L2736:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2611
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2612
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2613
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2614
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2637:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2638
	tst.b %d0
	jeq .L2638
	moveq #2,%d1
	jra .L2551
.L2611:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2638:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2639
	tst.b %d0
	jeq .L2639
	moveq #3,%d1
	jra .L2551
.L2612:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2639:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2640
	tst.b %d0
	jeq .L2640
	moveq #4,%d1
	jra .L2551
.L2613:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2640:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2641
	tst.b %d0
	jeq .L2641
	moveq #5,%d1
	jra .L2551
.L2614:
	move.l #393215,%d0
.L2543:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2641:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2642
	tst.b %d0
	jeq .L2642
	moveq #6,%d1
	jra .L2551
.L2642:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2643
	tst.b %d0
	jeq .L2643
	moveq #7,%d1
	jra .L2551
.L2643:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2644
	tst.b %d0
	jeq .L2644
	moveq #8,%d1
	jra .L2551
.L2644:
	tst.b -106(%a5)
	jeq .L2645
	tst.b %d0
	jeq .L2645
	moveq #9,%d1
	jra .L2551
.L2645:
	tst.b -118(%a5)
	jeq .L2646
	tst.b %d0
	jeq .L2646
	moveq #10,%d1
	jra .L2551
.L2646:
	tst.b -116(%a5)
	jeq .L2647
	tst.b %d0
	jeq .L2647
	moveq #11,%d1
	jra .L2551
.L2647:
	tst.b -114(%a5)
	jeq .L2648
	tst.b %d0
	jeq .L2648
	moveq #12,%d1
	jra .L2551
.L2648:
	tst.b -102(%a5)
	jeq .L2649
	tst.b %d0
	jeq .L2649
	moveq #13,%d1
	jra .L2551
.L2649:
	tst.b -96(%a5)
	jeq .L2650
	tst.b %d0
	jeq .L2650
	moveq #14,%d1
	jra .L2551
.L2650:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2651
	tst.b %d0
	jeq .L2651
	moveq #15,%d1
	jra .L2551
.L2651:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2581:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2542:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2586:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2738:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553, @function
f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2744:
	move.l 12(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2745
	cmp.b #10,%d0
	jeq .L2745
.L2746:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2747
	move.l 12(%a5),%a0
	add.l %a2,%a0
	cmp.b #1,361(%a0)
	jeq .L2748
	moveq #0,%d0
.L2749:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2745:
	btst #0,-2(%a5)
	jeq .L2746
	move.l -16(%a5),%d1
	jra .L2746
.L2748:
	move.w 14(%a5),%a0
	add.l %a0,%a0
	add.l %a0,%a0
	move.l 104(%a2,%a0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2747:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_5_llvm_3359195370253076553
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553, .-f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553, @function
f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2759:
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
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2772
	clr.w %d0
.L2760:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2772:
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
	jeq .L2764
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2762
	moveq #0,%d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2763
.L2764:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2767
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
.L2765:
	cmp.b -21(%a5),%d5
	jne .L2766
	cmp.b -20(%a5),%d4
	jne .L2766
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2773
.L2766:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2764
.L2763:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2765
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2763
	jra .L2764
.L2773:
	move.l -52(%a5),-44(%a5)
	jra .L2764
.L2767:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2762:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553, .-f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553
	.section	.text.f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2775:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2777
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
	jcc .L2777
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2777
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
	jcc .L2777
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2777
	moveq #0,%d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2781
	cmp.l %a1,%d1
	jcs .L2781
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2777:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2781:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2785:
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
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,%d3
	tst.b %d2
	jeq .L2786
	moveq #0,%d4
	move.b %d2,%d4
.L2790:
	tst.l %d1
	jne .L2825
.L2792:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L2802:
.L2825:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2788:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L2826
.L2789:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L2792
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L2789
.L2826:
	sub.l %a1,%d1
	add.l %a1,%d3
	subq.l #1,%d4
	jne .L2790
.L2791:
.L2786:
	tst.l %d1
	jne .L2827
	tst.l %d3
	jeq .L2792
	move.w #60,10(%a2)
.L2798:
	move.b %d2,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L2827:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2795:
	cmp.b #12,(%a0)
	jeq .L2800
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d0,%a0
	jne .L2795
	move.l %d1,%a1
.L2796:
.L2800:
	tst.l %d3
	jeq .L2792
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
	jls .L2803
	moveq #60,%d0
.L2803:
	move.w %d0,10(%a2)
	jne .L2798
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L2829:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2830
	cmp.w #2,%d0
	jeq .L2831
	tst.w %d0
	jne .L2834
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L2833:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L2832:
	unlk %a5
	rts
.L2831:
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
	jra .L2832
.L2834:
	moveq #1,%d0
	moveq #0,%d1
	unlk %a5
	rts
.L2830:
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
	jra .L2832
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L2838:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L2839
	tst.b -154(%a5)
	jne .L2934
.L2839:
	btst #0,500(%a2)
	jne .L2935
	cmp.w #-1,%d3
	jeq .L2853
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2867
	cmp.w #2,%d0
	jeq .L2868
	tst.w %d0
	jne .L2869
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L2936
.L2870:
	cmp.b #-1,%d2
	jeq .L2877
	and.l #255,%d2
.L2873:
	move.l %d2,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -150(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -150(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L2888
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2875:
	moveq #0,%d1
.L2879:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2880
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2880:
	cmp.l %d0,%a0
	jne .L2879
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2881
	lea -84(%a5,%d1.l),%a0
.L2878:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2881:
	tst.l -178(%a5)
	jeq .L2853
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2883:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2884
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2884:
	cmp.l -190(%a5),%d0
	jne .L2883
.L2853:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L2935:
	moveq #0,%d0
	move.b 501(%a2),%d0
	move.l %d0,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -144(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -144(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L2937
	lea (-84,%a5),%a0
.L2843:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2863:
	tst.l -178(%a5)
	jeq .L2853
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2865:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2866
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2866:
	cmp.l -190(%a5),%d0
	jne .L2865
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L2934:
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
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.l 566(%a2),-162(%a5)
	move.l 570(%a2),-158(%a5)
	moveq #0,%d0
	move.w -138(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L2938
	lea (-84,%a5),%a0
.L2840:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2848:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L2849
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2851:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2852
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2852:
	cmp.l %d0,%a0
	jne .L2851
.L2849:
	cmp.w -180(%a5),%d3
	jeq .L2853
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2854
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L2931
.L2855:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2858
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2858:
	tst.l -178(%a5)
	jeq .L2853
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2859:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2860
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2860:
	cmp.l -190(%a5),%d0
	jne .L2859
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L2937:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d1
.L2861:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2862
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2862:
	cmp.l %d0,%a0
	jne .L2861
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2863
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2863
.L2868:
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
	jra .L2870
.L2854:
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L2858
.L2931:
	move.l %d0,%a0
	add.l %d1,%d0
.L2856:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2857
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2857:
	cmp.l %a0,%d0
	jne .L2856
	jra .L2855
.L2888:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2881
.L2867:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L2877
	move.b -151(%a5),%d2
	jra .L2870
.L2877:
	moveq #0,%d2
	jra .L2873
.L2936:
	cmp.b #-1,%d2
	jeq .L2869
	and.l #255,%d2
	move.l #65535,-(%sp)
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.w -92(%a5),%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L2873
.L2869:
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_24,%a0
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_24+5,%d0
	moveq #0,%d1
	jra .L2879
.L2938:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d2
.L2846:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2847
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2847:
	cmp.l %d0,%a0
	jne .L2846
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2848
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L2848
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a3
	move.b 63(%sp),%d5
	move.w 66(%sp),%a6
.L2940:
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	lea (12,%sp),%sp
	move.b %d0,47(%sp)
	move.l 2212(%a3),%d7
	move.l %d7,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a3)
	move.b 2250(%a3),%d3
	jeq .L2941
	and.l #255,%d3
	lea (684,%a3),%a2
	moveq #1,%d2
	moveq #0,%d4
	lea memmove,%a4
.L2942:
	cmp.b (%a2),%d5
	jeq .L2944
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L2945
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
.L2944:
	cmp.l %d3,%d2
	jeq .L2962
.L2943:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L2942
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2941:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L2959
	moveq #60,%d0
	move.l #672,%d3
.L2950:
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
.L2962:
	move.b %d4,%d3
	move.b %d4,2250(%a3)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%a1
	tst.l %d1
	jeq .L2946
.L2959:
	move.l %d0,%d2
	add.l %d1,%d2
	move.l %d0,%a0
	sub.l %a1,%a1
.L2947:
	cmp.b #12,(%a0)
	jeq .L2946
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d2,%a0
	jne .L2947
	move.l %d1,%a1
.L2946:
	cmp.b #7,%d3
	jhi .L2948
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
	jls .L2950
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
.L2948:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2945:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1192
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L2964:
	lea (-336,%a5),%a3
	move.l %a5,-1186(%a5)
	move.l %a3,%a0
.L2965:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1186(%a5),%a0
	jne .L2965
	btst #0,185(%a4)
	jne .L2966
	btst #0,834(%a4)
	jne .L3520
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L2974
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #1,%d3
	move.l %d3,-1122(%a5)
	lea (-336,%a5),%a0
	move.w #46,%a1
.L3272:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3312
	move.b 839(%a4),%d0
.L3000:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L2970
	tst.b %d1
	jeq .L3007
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3005:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3279
	and.l #255,%d0
	lsl.l #4,%d0
	add.l #368,%d0
	lea (%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1018(%a5)
	move.l 8(%a2),-1014(%a5)
	move.l 12(%a2),-1010(%a5)
.L3006:
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3005
.L3007:
	moveq #24,%d6
	cmp.l -1122(%a5),%d6
	jcs .L3521
	move.w 598(%a4),-1114(%a5)
	move.l 570(%a4),-1146(%a5)
	move.l 566(%a4),-1154(%a5)
	move.l 562(%a4),-1078(%a5)
	move.l 558(%a4),-1094(%a5)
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
	move.l -1094(%a5),-750(%a5)
	move.l -1078(%a5),-746(%a5)
	move.l -1154(%a5),-742(%a5)
	move.l -1146(%a5),-738(%a5)
	move.w -1114(%a5),-662(%a5)
	lea (-336,%a5),%a0
	move.l %a0,-734(%a5)
	move.l -1122(%a5),-730(%a5)
	move.l 538(%a4),-1138(%a5)
	lea (12,%sp),%sp
.L3008:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3008
	move.l %d0,-1086(%a5)
	move.l %a0,-1056(%a5)
	move.l 274(%a4),-1166(%a5)
	move.l -1166(%a5),%a3
	move.l 4252(%a3),%d6
	jne .L3009
	move.l -762(%a5),%a3
	moveq #4,%d0
	cmp.l %a3,%d0
	jcc .L3010
	move.l -766(%a5),-1182(%a5)
	move.l -1182(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3522
.L3009:
	move.l -1166(%a5),%a3
	clr.l 3608(%a3)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),-1098(%a5)
	clr.l -944(%a5)
	moveq #1,%d7
	move.l %d7,-940(%a5)
	moveq #2,%d0
	move.l %d0,-936(%a5)
	moveq #3,%d1
	move.l %d1,-932(%a5)
	move.b 70(%a4),%d0
	moveq #0,%d7
	move.b %d0,%d7
	cmp.b #4,%d0
	jhi .L2970
	lea (-944,%a5),%a3
	cmp.b #1,%d0
	jls .L3021
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3022:
	move.l %d5,%a0
	move.l %d4,%d3
.L3023:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3024
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3024
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3027
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3023
.L3027:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3022
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %a3,%d0
	move.l %d0,-1182(%a5)
	move.l -1166(%a5),%a0
	move.l 4252(%a0),-1162(%a5)
	jne .L3029
.L3028:
	lea f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3034:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%a3
	jne .L3034
.L3035:
	move.b 70(%a4),-1150(%a5)
	cmp.b #4,-1150(%a5)
	jhi .L2970
.L3031:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L2970
	tst.b %d0
	jeq .L3040
	moveq #0,%d4
	move.b -1150(%a5),%d4
	move.l %d4,-1082(%a5)
	move.l -1166(%a5),%a3
	move.l 3608(%a3),-1162(%a5)
	lea (136,%a4),%a3
	move.l %a3,-1186(%a5)
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %a3,%d0
	move.l %d0,-1134(%a5)
	move.l %d4,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a3
	move.l %a3,-1074(%a5)
	move.w -1114(%a5),%d2
	add.w #160,%d2
	move.w %d2,-1098(%a5)
	move.l -1166(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1130(%a5)
	move.l -1162(%a5),%d0
	lsl.l #4,%d0
	sub.l -1162(%a5),%d0
	add.l %d0,%d0
	add.l %a3,%d0
	move.l %d0,-1090(%a5)
	move.l 340(%a4),-1170(%a5)
	move.w -1114(%a5),%d2
	addq.w #2,%d2
	move.w %d2,-1142(%a5)
	move.w -1114(%a5),%d3
	add.w #320,%d3
	move.w %d3,-1106(%a5)
	move.w -1114(%a5),%d4
	add.w #316,%d4
	move.w %d4,-1102(%a5)
	move.l %a4,-1174(%a5)
.L3041:
	move.l -1186(%a5),%a3
	move.b 3(%a3),%d2
	moveq #0,%d0
	move.w (%a3),%d0
	move.l %d0,-(%sp)
	move.l -1146(%a5),-(%sp)
	move.l -1154(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1178(%a5)
	tst.b %d2
	jeq .L3042
	and.l #255,%d2
	move.l %d0,%d3
.L3046:
	tst.l %d1
	jne .L3523
.L3043:
.L3095:
.L3096:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3041
.L3556:
	move.l -1174(%a5),%a4
.L3040:
	tst.l -1122(%a5)
	jeq .L3134
	move.l -1122(%a5),%d0
	lsl.l #3,%d0
	sub.l -1122(%a5),%d0
	add.l %d0,%d0
	move.l #-336,%d3
	add.l %a5,%d3
	add.l %d0,%d3
	move.l %d3,-1146(%a5)
	move.w -1114(%a5),%d4
	add.w #320,%d4
	move.w %d4,-1154(%a5)
	move.l -1138(%a5),%a3
	move.l (%a3),%a6
	move.l 4(%a3),-1186(%a5)
	lea (-336,%a5),%a0
	move.l %a0,-1182(%a5)
	move.l -1186(%a5),-1150(%a5)
	move.l %a4,-1162(%a5)
.L3100:
	move.l -1182(%a5),%a1
	move.b 12(%a1),-1183(%a5)
	move.l (%a1),-1170(%a5)
	move.l 4(%a1),-1174(%a5)
	jeq .L3289
	move.l -1174(%a5),%d4
	move.l -1170(%a5),%d5
	sub.l %a3,%a3
	clr.l -1178(%a5)
.L3112:
	move.l %d5,%a1
	add.l %d4,%a1
	move.l %d5,%a0
	moveq #0,%d1
.L3102:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3524
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %a1,%a0
	jne .L3102
	move.l %d5,%a0
	move.l %d4,%d0
.L3101:
	moveq #1,%d1
	cmp.l -1150(%a5),%d1
	jcc .L3052
	move.b 1(%a6),%d3
	moveq #0,%d6
	move.b %d3,%d6
	move.l %d6,%a2
	move.b -1183(%a5),%d1
	muls.w %d3,%d1
	and.l #255,%d1
	mulu.w #13,%d1
	addq.l #4,%d1
	move.l -1150(%a5),%d7
	sub.l %d1,%d7
	mulu.w #13,%d6
	move.l %d6,%a4
.L3111:
	cmp.l -1150(%a5),%d1
	jhi .L3053
	cmp.l %a2,%d7
	jcs .L3056
	cmp.l %d7,%a4
	jhi .L3056
	tst.l %d0
	jne .L3525
.L3104:
	tst.b %d2
	jne .L3110
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3112
	move.l %d5,%a0
	jra .L3111
.L3520:
	btst #0,836(%a4)
	jne .L3526
	cmp.w #2,222(%a4)
	jeq .L3312
	clr.l -1122(%a5)
.L2971:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3000
	move.b %d1,%d0
	jra .L3000
.L3021:
	move.l %d7,%d1
	add.l %d7,%d1
	add.l %d1,%d1
	add.l %a3,%d1
	move.l %d1,-1182(%a5)
	move.l -1166(%a5),%a1
	move.l 4252(%a1),-1162(%a5)
	jeq .L3527
.L3029:
	move.w -1114(%a5),%d2
	add.w #320,%d2
	move.w %d2,-1106(%a5)
	move.l -766(%a5),-1186(%a5)
	move.l -762(%a5),-1134(%a5)
	move.l -1166(%a5),%a2
	lea (3612,%a2),%a2
	sub.l %a6,%a6
	clr.b %d0
	moveq #0,%d2
	move.l -1182(%a5),%d5
	move.l %a4,-1102(%a5)
	move.l -1166(%a5),%a4
.L3032:
	move.l (%a2),-1170(%a5)
	move.w 4(%a2),%d6
	move.w 6(%a2),-1142(%a5)
	move.w 8(%a2),%d3
	move.b 10(%a2),%d4
	move.b 11(%a2),-1150(%a5)
	move.b 12(%a2),-1178(%a5)
	move.b 13(%a2),-1130(%a5)
	move.b 14(%a2),-1182(%a5)
	move.b 15(%a2),-1174(%a5)
	cmp.w #0,%a6
	jeq .L3528
	tst.b %d0
	jne .L3117
	cmp.l %d5,%a3
	jeq .L3293
	move.l %a3,%a6
	addq.l #4,%a3
.L3117:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3118
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3121
.L3115:
	cmp.b #-1,%d4
	jeq .L3123
.L3530:
	cmp.b #63,%d4
	jhi .L3124
	and.l #255,%d4
	move.l -1102(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3124
	cmp.b #-1,-1150(%a5)
	jeq .L3123
	cmp.b -1150(%a5),%d0
	jeq .L3123
.L3124:
	addq.l #1,%d2
	cmp.l -1162(%a5),%d2
	jeq .L3529
.L3128:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4252(%a4),%d2
	jcs .L3032
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3121:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3296
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3118
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3121
.L3122:
.L3568:
	cmp.b #-1,%d4
	jne .L3530
.L3123:
	cmp.b #1,-1178(%a5)
	jls .L3297
	move.b -1130(%a5),%d0
	jne .L3127
	moveq #1,%d0
.L3127:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -1098(%a5),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	moveq #0,%d1
	move.b -1178(%a5),%d1
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
.L3126:
	moveq #15,%d0
	cmp.l -1134(%a5),%d0
	jcc .L3531
	move.l -1186(%a5),%a0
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
	move.l %d0,-1178(%a5)
	cmp.l -1134(%a5),%d0
	jhi .L3532
	moveq #0,%d0
	move.b -1182(%a5),%d0
	moveq #0,%d4
	move.b -1174(%a5),%d4
	move.w %d0,%d3
	mulu.w %d4,%d3
	mulu.w %d1,%d3
	move.l -1170(%a5),%a1
	add.l %d3,%a1
	move.l -1134(%a5),%d1
	sub.l -1178(%a5),%d1
	cmp.l %a1,%d1
	jcs .L3133
	move.l %d1,%a0
	sub.l %a1,%a0
	add.l %d0,%d0
	mulu.w %d4,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L3133
	clr.w %d1
	move.b -1182(%a5),%d1
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d1,%d0
	move.w %d6,%d3
	and.w #-16,%d3
	cmp.w -1106(%a5),%d3
	jge .L3124
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3124
	move.l 3608(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3124
	clr.w %d4
	move.b -1174(%a5),%d4
	move.w %a0,%a0
	move.l %a0,-1182(%a5)
	move.l %a0,%d3
	lsl.l #4,%d3
	move.l %d3,%a0
	sub.l -1182(%a5),%a0
	add.l %a0,%a0
	lea (2408,%a0),%a0
	move.w %d6,%d3
	asr.w #4,%d3
	move.w %d3,(%a4,%a0.l)
	move.w -1142(%a5),2(%a4,%a0.l)
	move.w %d0,4(%a4,%a0.l)
	move.w -1142(%a5),%d3
	add.w %d4,%d3
	move.w %d3,6(%a4,%a0.l)
	move.l -1178(%a5),%d0
	add.l %a1,%d0
	add.l -1186(%a5),%d0
	move.l %d0,8(%a4,%a0.l)
	move.w %d1,12(%a4,%a0.l)
	move.w %d4,14(%a4,%a0.l)
	move.w %d6,16(%a4,%a0.l)
	move.w -1142(%a5),18(%a4,%a0.l)
	move.b #2,20(%a4,%a0.l)
	move.l #1048576,22(%a4,%a0.l)
	clr.l 26(%a4,%a0.l)
	addq.l #1,3608(%a4)
	addq.l #1,%d2
	cmp.l -1162(%a5),%d2
	jne .L3128
.L3529:
	move.l -1102(%a5),%a4
	move.l %d5,-1182(%a5)
	cmp.w #0,%a6
	jeq .L3035
	lea f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3039:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jeq .L3035
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jne .L3039
	jra .L3035
.L3279:
	moveq #0,%d0
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3005
	jra .L3007
.L3180:
	move.b 21(%a6),-1066(%a5)
	move.l 8(%a6),%d2
	move.b %d5,%d7
	addq.b #1,%d7
	move.b %d7,-1102(%a5)
	clr.w %d1
	move.b %d7,%d1
	move.l %d2,%a1
	move.l 246(%a4),%a3
	lea (16,%a3),%a0
	move.l %a3,%d0
	add.l #1168,%d0
.L3184:
	cmp.l (%a0),%d2
	jeq .L3533
.L3226:
	lea (36,%a0),%a0
	cmp.l %a0,%d0
	jne .L3184
	move.l -1138(%a5),%a0
	move.l (%a0),%a3
	move.l 4(%a0),%d6
	tst.w %d3
	jne .L3228
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L3052
	move.b 1(%a3),%d0
	moveq #0,%d1
	move.b %d0,%d1
	muls.w %d5,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d6,%d0
	jhi .L3053
	move.l %d6,%a0
	sub.l %d0,%a0
	cmp.l %d1,%a0
	jcs .L3056
	mulu.w #13,%d1
	cmp.l %a0,%d1
	jhi .L3056
	moveq #0,%d1
	clr.l -1166(%a5)
	moveq #2,%d3
	move.l %d3,-1190(%a5)
	moveq #1,%d7
	move.l %d7,-1162(%a5)
.L3229:
	btst #0,%d5
	jeq .L3307
	moveq #9,%d0
	move.l %d0,-1090(%a5)
	move.l -1090(%a5),-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1074(%a5)
	move.w #16,%a0
	add.l %d0,%a0
	move.l %a0,-1082(%a5)
	move.l -1190(%a5),-(%sp)
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1150(%a5)
	add.l %d0,%d0
	moveq #2,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	pea 246(%a4)
	lea (-1024,%a5),%a0
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jne .L3534
.L3194:
	moveq #39,%d0
	cmp.l -1186(%a5),%d0
	jcs .L3247
	move.l (%a6),%d1
	move.l 4(%a6),%d2
	move.l %d1,(%a2)
	move.l %d2,4(%a2)
	move.l -340(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-1186(%a5)
	move.l %d2,-340(%a5)
.L3247:
	addq.l #1,344(%a4)
.L3179:
	lea (30,%a6),%a6
	addq.l #1,-1182(%a5)
	cmp.l -1154(%a5),%a6
	jne .L3169
	move.l -1040(%a5),-1102(%a5)
.L3168:
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1178(%a5),%a3
	move.l -1142(%a5),%a0
	move.l 3608(%a0),1200(%a3)
	move.l 3608(%a0),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3177
	move.l %d1,%d0
	lsl.l #4,%d0
	sub.l %d1,%d0
	move.l %d0,%a0
	pea (%a0,%d0.l)
	move.l -1134(%a5),-(%sp)
	move.l %a3,-(%sp)
	jsr memcpy
	move.l -1138(%a5),%a3
	move.l 8(%a3),%d0
	lea (12,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L3144
	move.l -1138(%a5),%a3
	btst #0,265(%a3)
	jeq .L3308
	move.b #40,-1182(%a5)
	move.w %d0,%d1
	muls.w #60,%d1
	move.l -1098(%a5),%a6
	add.l %d1,%a6
	muls.w #20,%d0
	move.l -1078(%a5),%a2
	add.l %d0,%a2
	cmp.l #320,4(%a2)
	shi %d1
	neg.b %d1
	cmp.w #-16,-1114(%a5)
	sne %d0
	neg.b %d0
	move.b %d1,%d6
	and.b %d0,%d6
	jeq .L3535
.L3249:
	move.l 16(%a2),%d5
	move.l 12(%a2),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d4
	add.w #-42,%d4
	move.l 56(%a6),%a1
	lea (1,%a1),%a0
	move.l 40(%a6),%d3
	move.l 36(%a6),%a3
	cmp.l %d3,%a0
	jcc .L3256
	move.w -1114(%a5),%d1
	neg.w %d1
	and.w #15,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	add.w %d1,%d0
	moveq #48,%d7
.L3262:
	move.l %a0,%d1
	add.l %a0,%d1
	lea (%a3,%d1.l),%a0
	move.w %d0,(%a0)
	move.l %a1,%d0
	addq.l #3,%d0
	cmp.l %d0,%d3
	jls .L3256
	lea 4(%a3,%d1.l),%a0
	move.w %d7,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3256
	lea 8(%a3,%d1.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3256
	lea 12(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	lea (9,%a1),%a0
	cmp.l %a0,%d3
	jls .L3256
	lea 16(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	moveq #11,%d7
	add.l %a1,%d7
	tst.l %d2
	jeq .L3255
	move.l (%a2),%d0
	tst.b %d6
	jne .L3257
	lea 24(%a3,%d1.l),%a0
	move.l %d7,%d1
.L3251:
	addq.l #1,-1102(%a5)
	cmp.l %d1,%d3
	jls .L3256
	lea (-4,%a0),%a2
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d4,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %a1,%d3
	jls .L3256
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d5,%d0
	cmp.l -1102(%a5),%d2
	jne .L3251
.L3255:
	move.l -1086(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l -1086(%a5),%d0
	lsl.l #3,%d0
	sub.l -1086(%a5),%d0
	lsl.l #3,%d0
	move.l -1086(%a5),%a2
	add.l %d0,%a2
	move.l -1056(%a5),%d5
	lsr.l #8,%d5
	and.l #511,%d5
	move.l -1048(%a5),%d4
	lsr.l #8,%d4
	and.l #511,%d4
	move.l -1170(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l -1170(%a5),%d0
	lsl.l #3,%d0
	sub.l -1170(%a5),%d0
	lsl.l #3,%d0
	add.l -1170(%a5),%d0
	move.l %d0,-1186(%a5)
	move.l -1044(%a5),%d6
	lsr.l #8,%d6
	and.l #511,%d6
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	move.l %d0,%d1
	add.l %d7,%d1
	cmp.l %d1,%d3
	jls .L3256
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
	move.l -1138(%a5),%a3
	move.l 44(%a3),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l 40(%a3),%d1
	jhi .L3253
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3253
	move.l -1138(%a5),%a3
	move.l 36(%a3),%d7
	addq.l #4,%d7
	move.l %d7,-888(%a5)
	lsr.l #1,%d0
	move.l %d0,-884(%a5)
	move.b -1182(%a5),-880(%a5)
	clr.l -896(%a5)
	clr.l -892(%a5)
	move.b #1,-879(%a5)
	pea -896(%a5)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3259:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d1
	move.l (%a0),%a0
	cmp.l %d0,%a0
	jne .L3259
	add.l -1052(%a5),%d0
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a0,%d2
	add.l %d0,%d2
	lsl.l #3,%d2
	sub.l %d0,%d2
	lsl.l #3,%d2
	add.l %d2,%d0
	add.l %d0,%d4
	move.l %d1,%d0
	lsr.l #8,%d0
	and.l #511,%d0
	add.l %d4,%d0
	sub.l %a2,%d0
	sub.l -1186(%a5),%d0
	sub.l %d5,%d0
	sub.l %d6,%d0
	move.l %d0,348(%a4)
.L2972:
.L3312:
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3528:
	tst.b %d0
	jne .L3115
	cmp.l %a3,%d5
	jeq .L3115
.L3120:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3118
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1102(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3295
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCshLAcUJGhRMX_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3120
	jra .L3115
.L3297:
	moveq #0,%d1
	jra .L3126
.L2966:
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_36,-336(%a5)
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
	jcc .L2974
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #2,%d2
	move.l %d2,-1122(%a5)
	lea (-322,%a5),%a0
	move.w #23,%a1
	jra .L3272
.L3293:
	sub.l %a6,%a6
	jra .L3115
.L3523:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	moveq #0,%d0
.L3044:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3536
.L3045:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3096
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3045
.L3536:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3046
	move.l %d3,-1178(%a5)
.L3042:
	tst.l %d1
	jne .L3537
.L3047:
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3281
.L3558:
	move.l %d1,%d4
	move.l -1178(%a5),%d5
	sub.l %a3,%a3
	clr.l -1182(%a5)
.L3065:
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
.L3050:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3538
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3050
	move.l %d5,%a0
	move.l %d4,%d0
.L3049:
	moveq #1,%d3
	cmp.l -1070(%a5),%d3
	jcc .L3052
	move.b 1(%a2),%d3
	moveq #0,%d7
	move.b %d3,%d7
	move.w %d7,%d6
	mulu.w #13,%d6
	move.l %d6,%a6
.L3064:
	moveq #3,%d6
	cmp.l -1070(%a5),%d6
	jcc .L3053
	cmp.l %a4,%d7
	jhi .L3056
	cmp.l %a4,%a6
	jhi .L3056
	tst.l %d0
	jne .L3539
.L3057:
	tst.b %d2
	jne .L3063
.L3550:
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3065
	move.l %d5,%a0
	jra .L3064
.L3110:
	moveq #14,%d7
	add.l %d7,-1182(%a5)
	move.l -1178(%a5),%d1
	addq.l #2,%d1
	moveq #15,%d0
	and.l %d1,%d0
	sne %d0
	ext.w %d0
	lsr.l #4,%d1
	move.l %d1,%a0
	sub.w %d0,%a0
	move.b -1183(%a5),%d0
	btst #0,%d0
	jeq .L3292
	moveq #9,%d2
.L3113:
	move.w -1176(%a5),%d0
	addq.w #2,%d0
	move.w %d0,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	move.l -1182(%a5),%a1
	move.w -6(%a1),%d1
	sub.w %d0,%d1
	move.w %d1,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %a0,%d0
	move.w %d1,%d3
	and.w #-16,%d3
	cmp.w -1154(%a5),%d3
	jge .L3114
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3114
	move.l -1166(%a5),%a0
	move.l 3608(%a0),%d3
	moveq #39,%d4
	cmp.l %d3,%d4
	jcs .L3114
	move.w %a3,%d5
	muls.w %d5,%d2
	add.w #14,%d2
	move.w %d2,%d4
	moveq #15,%d6
	lsr.w %d6,%d4
	add.w %d2,%d4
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
	add.l -1166(%a5),%a0
	move.w %d1,%d3
	asr.w #4,%d3
	move.w %d3,(%a0)
	move.w %a1,2(%a0)
	move.w %d0,4(%a0)
	add.w %a1,%d2
	move.w %d2,6(%a0)
	move.l -1170(%a5),8(%a0)
	move.w -1172(%a5),12(%a0)
	clr.w 14(%a0)
	move.w %d1,16(%a0)
	move.w %a1,18(%a0)
	move.b -1183(%a5),20(%a0)
	move.b #18,21(%a0)
	move.l #1048576,22(%a0)
	clr.l 26(%a0)
	move.l -1166(%a5),%a3
	addq.l #1,3608(%a3)
.L3114:
	move.l -1146(%a5),%d0
	cmp.l -1182(%a5),%d0
	jne .L3100
	move.l -1162(%a5),%a4
.L3134:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3134
	move.l %d0,-1052(%a5)
	move.l %a0,-1048(%a5)
.L3135:
	lea g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0,%a3
	move.l (%a3),-1102(%a5)
	tst.l -1102(%a5)
	jne .L3135
	move.l -1138(%a5),%a3
	move.l 8(%a3),%d5
.L3136:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3136
	move.l %d0,-1170(%a5)
	move.l %a0,-1044(%a5)
	move.l -766(%a5),%a3
	move.l -762(%a5),%a1
	moveq #2,%d0
	cmp.l %a1,%d0
	jcc .L3137
	move.b 2(%a3),%d2
	jeq .L3298
	and.l #255,%d2
	lea (16,%a3),%a0
	lea (-16,%a1),%a2
	moveq #0,%d1
	moveq #16,%d0
.L3140:
	cmp.l %d0,%a1
	jcs .L3540
	jeq .L3144
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3143
	moveq #1,%d4
	cmp.l %a2,%d4
	jcc .L3144
	cmp.b #63,%d3
	jhi .L3146
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3146
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3143
	cmp.b %d4,%d3
	jeq .L3143
.L3146:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	cmp.l %d2,%d1
	jne .L3140
.L3298:
	moveq #0,%d1
.L3138:
	moveq #7,%d7
	cmp.l %a1,%d7
	jcc .L2974
	moveq #0,%d0
	move.b 6(%a3),%d0
	lsl.l #8,%d0
	or.b 7(%a3),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L3149
	sub.l %d0,%a1
	moveq #63,%d1
	cmp.l %a1,%d1
	jcc .L3149
	add.l %d0,%a3
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3299
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1078(%a5),-(%sp)
	move.l -1094(%a5),-(%sp)
	pea -976(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -976(%a5),%d4
	moveq #0,%d0
	lea (16,%sp),%sp
.L3150:
	cmp.b #-1,%d2
	jeq .L3151
	moveq #0,%d6
	not.b %d6
	and.l %d2,%d6
	move.l %d6,-(%sp)
	move.l -1078(%a5),-(%sp)
	move.l -1094(%a5),-(%sp)
	pea -976(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -976(%a5),%d0
	lea (16,%sp),%sp
.L3151:
	move.l %a3,-870(%a5)
	moveq #32,%d7
	move.l %d7,-866(%a5)
	move.b %d3,-862(%a5)
	move.l %d4,-878(%a5)
	move.l %d0,-874(%a5)
	clr.b -861(%a5)
	moveq #1,%d0
	cmp.l %d5,%d0
	jcs .L3152
	move.w #48,%a3
	add.l -1138(%a5),%a3
	move.l %a3,-1098(%a5)
	pea -878(%a5)
	clr.l -(%sp)
	move.w %d5,%d0
	muls.w #60,%d0
	pea (%a3,%d0.l)
	jsr f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	lea (278,%a4),%a3
	move.l %a3,-1078(%a5)
	move.w %d5,%d0
	muls.w #20,%d0
	add.l %a3,%d0
	move.l %d0,-1146(%a5)
	move.l 274(%a4),-1142(%a5)
	move.w %d5,%d0
	muls.w #1204,%d0
	add.l -1142(%a5),%d0
	move.l %d0,-1178(%a5)
	clr.l -340(%a5)
	add.l #244,%d5
	move.b (%a4,%d5.l),%d0
	and.b #1,%d0
	clr.b (%a4,%d5.l)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L3541
	move.l -1146(%a5),%a3
	move.l 4(%a3),%d3
	move.l 330(%a4),%d2
	jeq .L3155
	lsr.l #4,%d3
	move.l %d2,-(%sp)
	pea 1024.w
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d4
	move.l 334(%a4),%d0
	move.l %d3,%d1
	add.l %d3,%d1
	move.w %d0,%d6
	sub.w %d1,%d6
	move.l -1146(%a5),%a3
	move.l 16(%a3),%a2
	move.w %a2,%d7
	sub.w %d1,%d7
	move.l 318(%a4),%d5
	lea __mulsi3,%a6
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,-1182(%a5)
	move.l -1146(%a5),%a0
	move.l (%a0),%a3
	move.l 12(%a0),-(%sp)
	move.l %a2,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,-1166(%a5)
	lsl.l #6,%d2
	move.l %d2,%a2
	moveq #63,%d2
	and.l %d3,%d2
	move.l %d2,-1186(%a5)
	moveq #0,%d2
	move.l -1102(%a5),-1174(%a5)
	move.l %a4,-1154(%a5)
	move.l -1182(%a5),%a4
.L3159:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l %d3,%d4
	jcc .L3160
	move.l %d4,%d3
.L3160:
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #2544,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d6,14676068
	move.w %d7,14676070
	move.l %a4,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	add.l %d5,%d0
	move.l %d0,14676048
	move.l -1166(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	add.l %a3,%d0
	move.l %d0,14676052
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	or.l -1186(%a5),%d0
	move.w %d0,14676056
	add.l %d3,%d2
	cmp.l #179,%d2
	jls .L3159
	move.l -1174(%a5),-1102(%a5)
	move.l -1154(%a5),%a4
	move.l -1178(%a5),%a3
	clr.l 1200(%a3)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	clr.l -1186(%a5)
.L3157:
	clr.l 344(%a4)
	move.l -1142(%a5),%a3
	move.l 3608(%a3),%d0
	jeq .L3168
	move.l %d0,%d1
	lsl.l #4,%d1
	sub.l %d0,%d1
	add.l %d1,%d1
	add.l -1134(%a5),%d1
	move.l %d1,-1154(%a5)
	move.l -1134(%a5),%a6
	clr.l -1182(%a5)
	lea (-660,%a5),%a3
	move.l %a3,-1174(%a5)
	move.l -1102(%a5),-1040(%a5)
.L3169:
	move.l -1186(%a5),%d0
	lsl.l #3,%d0
	move.l -1174(%a5),%a2
	add.l %d0,%a2
	tst.l -1186(%a5)
	jne .L3542
.L3173:
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3179
.L3176:
	move.w 12(%a6),%d3
	moveq #0,%d4
	move.w %d3,%d4
	move.b 20(%a6),%d5
	cmp.b #1,%d5
	jls .L3180
	cmp.b #3,%d5
	jeq .L3181
	cmp.b #4,%d5
	jeq .L3180
	move.l 8(%a6),%d2
	move.l 22(%a6),%d5
	move.l 26(%a6),%d6
	move.l %d5,-1162(%a5)
	move.l %d6,-1158(%a5)
	move.l %d5,%d6
	clr.w %d6
	moveq #0,%d5
	swap %d6
	move.l %d5,-1122(%a5)
	move.l %d6,-1118(%a5)
	move.w %d6,%d5
	move.w -1160(%a5),-1150(%a5)
	move.l -1158(%a5),%d6
	clr.w %d6
	swap %d6
	move.w %d6,-1058(%a5)
	move.l -1162(%a5),%d6
	move.l -1158(%a5),%d7
	move.b %d6,%d7
	lsr.l #8,%d6
	ror.l #8,%d7
	move.l %d6,-1130(%a5)
	move.l %d7,-1126(%a5)
	move.b %d7,%d1
	move.l %d2,%a3
	move.l 246(%a4),%a1
	lea (16,%a1),%a0
	move.l %a1,%d0
	add.l #1168,%d0
	move.w -1058(%a5),%d7
.L3182:
	cmp.l (%a0),%d2
	jeq .L3543
.L3185:
	lea (36,%a0),%a0
	cmp.l %d0,%a0
	jne .L3182
	move.w %d7,-1058(%a5)
	move.w 14(%a6),-1064(%a5)
	moveq #0,%d7
	move.w -1064(%a5),%d7
	move.l %d7,-1166(%a5)
	move.b -1123(%a5),%d6
	and.b #1,%d6
	move.b %d6,-1102(%a5)
	move.l -1122(%a5),%d0
	move.l -1118(%a5),%d1
	clr.l %d6
	moveq #16,%d7
	sub.l %d7,%d1
	subx.l %d6,%d0
	jeq .L3187
	move.w %d3,%d7
	lsl.w #4,%d7
	move.w %d7,-1094(%a5)
	move.w %d7,%d0
	subq.w #1,%d0
	add.w -1150(%a5),%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1150(%a5),%d6
	muls.w %d5,%d6
	move.w %d6,-1082(%a5)
	move.w %d6,%d1
	asr.w #4,%d1
	sub.w %d1,%d0
	addq.w #1,%d0
	move.w %d0,%d1
	and.w #15,%d1
	sne %d1
	ext.w %d1
	ext.l %d0
	lsr.l #4,%d0
	move.l %d0,%a3
	sub.w %d1,%a3
	move.l %a3,-1130(%a5)
	moveq #2,%d0
	cmp.l %a3,%d0
	jhi .L3544
	move.w -1064(%a5),%d0
	subq.w #1,%d0
	add.w -1058(%a5),%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1058(%a5),%d1
	muls.w %d5,%d1
	asr.w #4,%d1
	sub.w %d1,%d0
	addq.w #1,%d0
	move.w %d0,-1066(%a5)
	move.l -1130(%a5),%a3
	add.l %a3,%a3
	move.l %a3,-1090(%a5)
	move.l #__mulsi3,-1190(%a5)
	move.l %a3,-(%sp)
	move.w %d0,%a0
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	move.l %d1,-1122(%a5)
	move.l %d1,%a3
	pea (%a3,%d0.l)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3194
.L3575:
	cmp.w #6,%d3
	jhi .L3194
	cmp.w #72,-1064(%a5)
	jhi .L3194
	move.l -1034(%a5),%a3
	move.l -1122(%a5),-(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	move.l 266(%a4),-1074(%a5)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.l %d4,%d3
	add.l %d4,%d3
	move.l %d3,-1070(%a5)
	and.l #65535,%d4
	move.l %d4,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	add.l %d0,%d4
	add.l %d4,%d4
	move.l %d4,-1106(%a5)
	lea (12,%sp),%sp
	tst.b -1102(%a5)
	jeq .L3545
	tst.w -1064(%a5)
	jne .L3546
.L3302:
	moveq #0,%d6
.L3203:
	tst.w -1094(%a5)
	jne .L3547
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
.L3201:
	move.l %a3,%d0
.L3195:
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d4,%d0
	lsl.w #3,%d0
	move.w %d0,14676068
	move.w %d0,14676066
	move.w %d0,14676064
	move.w #0,14676070
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %a3,%d0
	move.l %d0,-1150(%a5)
	move.l -1166(%a5),%d5
	lsl.l #6,%d5
	or.w %d4,%d5
	moveq #0,%d3
	moveq #2,%d7
	move.l %d2,-1122(%a5)
	move.l -1090(%a5),%d2
.L3196:
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %a3,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d2,%d0
	add.l %a3,%d0
	move.l %d0,14676044
	subq.l #1,%d7
	jeq .L3197
.L3548:
	move.l -1150(%a5),14676040
	move.l %d6,14676052
	move.w %d5,14676056
	moveq #1,%d7
	moveq #3,%d3
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	move.l %a3,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d2,%d0
	add.l %a3,%d0
	move.l %d0,14676044
	subq.l #1,%d7
	jne .L3548
.L3197:
	move.l -1122(%a5),%d2
	move.w #0,14676064
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d5,14676056
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3198
	muls.w #36,%d0
	move.l 246(%a4),%a0
	move.l %d2,16(%a0,%d0.l)
	move.l -1162(%a5),%d2
	move.l -1158(%a5),%d3
	move.l %d2,28(%a0,%d0.l)
	move.l %d3,32(%a0,%d0.l)
	move.l %a3,(%a0,%d0.l)
	move.l %d6,4(%a0,%d0.l)
	move.l %d4,8(%a0,%d0.l)
	move.l -1166(%a5),12(%a0,%d0.l)
.L3186:
	move.l %a3,-992(%a5)
	move.l %d6,-988(%a5)
	move.l %d4,-984(%a5)
	move.l -1166(%a5),-980(%a5)
	moveq #0,%d0
	move.w 18(%a6),%d0
	move.l %d0,-(%sp)
	move.w 16(%a6),%d0
	move.l %d0,-(%sp)
	pea -992(%a5)
	move.l -1146(%a5),-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3194
.L3525:
	tst.b %d3
	jeq .L3105
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3107:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3290
	and.l #255,%d0
	add.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3107
.L3549:
	cmp.w #0,%a1
	jeq .L3104
	subq.l #1,%a1
	cmp.l -1178(%a5),%a1
	jls .L3104
	move.l %a1,-1178(%a5)
	jra .L3104
.L3543:
	cmp.b 18(%a0),%d1
	jne .L3185
	cmp.w 12(%a0),%d5
	jne .L3185
	move.w -1150(%a5),%d6
	cmp.w 14(%a0),%d6
	jne .L3185
	cmp.w 16(%a0),%d7
	jne .L3185
	move.l -16(%a0),%a3
	move.l -12(%a0),%d6
	move.l -8(%a0),%d4
	move.l -4(%a0),-1166(%a5)
	move.l %a3,-992(%a5)
	move.l %d6,-988(%a5)
	move.l %d4,-984(%a5)
	move.l -1166(%a5),-980(%a5)
	moveq #0,%d0
	move.w 18(%a6),%d0
	move.l %d0,-(%sp)
	move.w 16(%a6),%d0
	move.l %d0,-(%sp)
	pea -992(%a5)
	move.l -1146(%a5),-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3194
.L3542:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	move.l -1174(%a5),%a0
.L3174:
	cmp.w (%a0),%d0
	jle .L3175
	cmp.w 4(%a0),%d1
	jge .L3175
	cmp.w 2(%a0),%d2
	jle .L3175
	cmp.w 6(%a0),%d3
	jlt .L3176
.L3175:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3174
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3179
	jra .L3176
.L3290:
	move.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3107
	jra .L3549
.L3524:
	sub.l %d1,%d4
	move.l %d5,%a0
	add.l %d1,%d5
	clr.b %d2
	jra .L3101
.L3539:
	tst.b %d3
	jeq .L3105
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3060:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3282
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3060
.L3559:
	cmp.w #0,%a1
	jeq .L3057
	subq.l #1,%a1
	cmp.l -1182(%a5),%a1
	jls .L3057
	move.l %a1,-1182(%a5)
	tst.b %d2
	jeq .L3550
.L3063:
	tst.b -1150(%a5)
	jne .L3551
	move.w -1180(%a5),%d2
	addq.w #2,%d2
	move.w %d2,%d0
	moveq #15,%d3
	lsr.w %d3,%d0
	add.w %d2,%d0
	asr.w #1,%d0
	move.w -1098(%a5),%a0
	sub.w %d0,%a0
	move.w -1142(%a5),%d4
	cmp.w %a0,%d4
	jle .L3552
	move.w %a3,%d0
	muls.w #11,%d0
	move.w %d0,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d0,%d3
	move.w -1142(%a5),%d0
.L3076:
	move.l -1182(%a5),%d5
	addq.l #2,%d5
	moveq #15,%d2
	and.l %d5,%d2
	sne %d2
	ext.w %d2
	lsr.l #4,%d5
	move.l %d5,%a2
	sub.w %d2,%a2
	move.l -1166(%a5),%a3
	move.l 3608(%a3),%d2
	cmp.l -1162(%a5),%d2
	jcs .L3553
	move.l %d2,%d5
	lsl.l #4,%d5
	move.l %d5,%a1
	sub.l %d2,%a1
	add.l %a1,%a1
	add.l -1130(%a5),%a1
	cmp.l -1162(%a5),%d2
	jne .L3554
.L3083:
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jeq .L3287
.L3560:
	cmp.b 339(%a3),%d5
	jeq .L3288
	moveq #1,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3092
	move.w #339,%a0
	sub.l -1170(%a5),%a0
	moveq #1,%d7
	sub.l -1170(%a5),%d7
	move.l %d7,-1170(%a5)
.L3091:
	move.l -1174(%a5),%a3
	move.b %d5,(%a3,%a0.l)
	move.l -1170(%a5),340(%a3)
	move.w %d0,%d6
	add.w #15,%d6
	asr.w #4,%d6
	add.w %a2,%d6
	move.w %d0,%d5
	and.w #-16,%d5
	cmp.w -1106(%a5),%d5
	slt %d5
	neg.b %d5
	moveq #39,%d7
	cmp.l %d2,%d7
	scc %d2
	neg.b %d2
	and.b %d2,%d5
	jeq .L3096
	move.w %d6,%d2
	lsl.w #4,%d2
	cmp.w -1114(%a5),%d2
	jle .L3096
	tst.w %d3
	jle .L3555
	lea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_16,%a0
	move.l -1170(%a5),%a3
	move.b (%a0,%a3.l),21(%a1)
	move.w %d0,%d2
	asr.w #4,%d2
	move.w %d2,(%a1)
	move.w %d3,2(%a1)
	move.w %d6,4(%a1)
	add.w %d3,%d4
	move.w %d4,6(%a1)
	move.l -1178(%a5),8(%a1)
	move.w %d1,12(%a1)
	clr.w 14(%a1)
	move.w %d0,16(%a1)
	move.w %d3,18(%a1)
	clr.b 20(%a1)
	move.l #1048576,22(%a1)
	clr.l 26(%a1)
	move.l -1166(%a5),%a3
	addq.l #1,3608(%a3)
.L3561:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3041
	jra .L3556
.L3537:
	move.l -1178(%a5),%a1
	add.l %d1,%a1
	move.l -1178(%a5),%a0
	moveq #0,%d0
.L3048:
	cmp.b #12,(%a0)
	jeq .L3280
.L3557:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3047
	cmp.b #12,(%a0)
	jne .L3557
.L3280:
	move.l %d0,%d1
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3558
.L3281:
	move.l -1178(%a5),%a0
	clr.l -1182(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3049
.L3282:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3060
	jra .L3559
.L3538:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d2
	jra .L3049
.L3554:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %a2,%d5
	move.l -1090(%a5),%a0
.L3088:
	cmp.w (%a0),%d5
	jle .L3089
	cmp.w 4(%a0),%d6
	jge .L3089
	move.w %d3,%d7
	add.w %d4,%d7
	cmp.w 2(%a0),%d7
	jle .L3089
	cmp.w 6(%a0),%d3
	jge .L3089
	move.w 18(%a0),%d3
	sub.w %d4,%d3
.L3089:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L3088
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jne .L3560
.L3287:
	move.w #338,%a0
	clr.l -1170(%a5)
	jra .L3091
.L3555:
	moveq #1,%d3
	lea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_16,%a0
	move.l -1170(%a5),%a3
	move.b (%a0,%a3.l),21(%a1)
	move.w %d0,%d2
	asr.w #4,%d2
	move.w %d2,(%a1)
	move.w %d3,2(%a1)
	move.w %d6,4(%a1)
	add.w %d3,%d4
	move.w %d4,6(%a1)
	move.l -1178(%a5),8(%a1)
	move.w %d1,12(%a1)
	clr.w 14(%a1)
	move.w %d0,16(%a1)
	move.w %d3,18(%a1)
	clr.b 20(%a1)
	move.l #1048576,22(%a1)
	clr.l 26(%a1)
	move.l -1166(%a5),%a3
	addq.l #1,3608(%a3)
	jra .L3561
.L3292:
	moveq #11,%d2
	jra .L3113
.L3289:
	move.l -1170(%a5),%a0
	clr.l -1178(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3101
.L3533:
	tst.b 18(%a0)
	jne .L3226
	cmp.w #16,12(%a0)
	jne .L3226
	cmp.w 14(%a0),%d1
	jne .L3226
	cmp.w 16(%a0),%d3
	jne .L3226
	move.l -16(%a0),%d5
	move.l -12(%a0),%d3
	move.l -8(%a0),-1162(%a5)
	move.l -4(%a0),%a3
	move.l -1162(%a5),%d4
	add.l %d4,%d4
	move.l %d4,-1190(%a5)
.L3227:
	move.w 16(%a6),%d6
	moveq #0,%d4
	move.w 18(%a6),%d4
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.w %d6,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1146(%a5),-(%sp)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip,%a0
	jsr (%a0)
	lea (32,%sp),%sp
	moveq #0,%d0
	move.b -1066(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d4,-(%sp)
	addq.w #1,%d6
	move.w %d6,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l -1146(%a5),-(%sp)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3194
.L3552:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jge .L3074
	move.w -1142(%a5),%d0
.L3074:
	cmp.w %a0,%d0
	jle .L3075
	move.w %a0,%d0
.L3075:
	move.w %a3,%d2
	muls.w #11,%d2
	move.w %d2,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d2,%d3
	jra .L3076
.L3551:
	move.l -1186(%a5),%a0
	move.b 2(%a0),%d2
	move.l -1174(%a5),%a0
	addq.l #6,%a0
	moveq #0,%d0
	move.l -1074(%a5),%a1
.L3067:
	cmp.b 12(%a0),%d2
	jeq .L3562
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3067
	move.w -1098(%a5),%d3
	move.w #60,%a1
	move.w -1180(%a5),%d2
	addq.w #2,%d2
	move.w %d2,%d0
	moveq #15,%d5
	lsr.w %d5,%d0
	add.w %d2,%d0
	asr.w #1,%d0
	move.w %d3,%a0
	sub.w %d0,%a0
	move.w -1142(%a5),%d6
	cmp.w %a0,%d6
	jle .L3498
.L3570:
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
	move.w -1142(%a5),%d0
	move.w %d2,%a3
	add.w %d0,%a3
	moveq #-17,%d6
	sub.w %d5,%d6
	move.w %d6,%a4
	lea (-726,%a5),%a0
	move.w #10,%a1
	add.l -1174(%a5),%a1
	moveq #0,%d5
	move.l %d1,-1070(%a5)
	move.l -1082(%a5),%d6
.L3079:
	move.l (%a0),%a2
	cmp.w #0,%a2
	jeq .L3286
	moveq #5,%d1
	cmp.l 4(%a0),%d1
	jcc .L3073
	clr.w %d1
	move.b 5(%a2),%d1
.L3085:
	addq.l #1,%d5
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3086
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3086
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3097
	moveq #8,%d2
.L3098:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d3
	jge .L3086
	move.w %d3,%d2
	add.w %d4,%d2
	cmp.w %d7,%d2
	jle .L3086
	move.w %a4,%d3
	add.w %d7,%d3
.L3086:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d5
	jne .L3079
	move.l -1070(%a5),%d1
	jra .L3076
.L3286:
	moveq #50,%d1
	jra .L3085
.L3097:
	cmp.w #16,%d2
	jls .L3098
	moveq #16,%d2
	jra .L3098
.L3181:
	move.l 246(%a4),%a0
	lea (16,%a0),%a1
	move.l %a0,%d0
	add.l #1168,%d0
.L3183:
	cmp.l #g_anon_8b1e7af295ab72c60f9597e57c98ead2_9,(%a1)
	jeq .L3563
.L3224:
	lea (36,%a1),%a1
	cmp.l %d0,%a1
	jne .L3183
	pea 20.w
	pea 246(%a4)
	lea (-1030,%a5),%a0
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1029(%a5)
	jeq .L3194
	move.l -1028(%a5),%a0
	moveq #0,%d1
	move.w %d4,%d1
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsr.l #4,%d0
	move.l %d0,%a1
	moveq #15,%d2
	add.l %d0,%d2
	and.l #31,%d2
	moveq #-1,%d0
	move.l %d0,%d6
	lsr.l %d2,%d6
	not.l %d6
	moveq #16,%d2
	sub.l %a1,%d2
	and.l #31,%d2
	move.l %d0,%d5
	lsr.l %d2,%d5
	and.l %d6,%d5
	and.l #1431655764,%d5
	move.l %d5,(%a0)
	move.l %d1,%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l %d1,%a1
	add.l %a1,%a1
	move.l %a1,%d6
	lsr.l #5,%d6
	move.l %d6,%a1
	moveq #15,%d1
	add.l %d6,%d1
	moveq #31,%d7
	and.l %d7,%d1
	move.l %d0,%d6
	lsr.l %d1,%d6
	not.l %d6
	moveq #16,%d1
	sub.l %a1,%d1
	and.l %d7,%d1
	move.l %d0,%d2
	lsr.l %d1,%d2
	move.l %d6,%d1
	and.l %d2,%d1
	and.l #-1431655766,%d1
	move.l %d1,4(%a0)
	lsr.l #1,%d4
	move.l %d4,%a1
	moveq #15,%d2
	add.l %d4,%d2
	and.l %d7,%d2
	move.l %d0,%d4
	lsr.l %d2,%d4
	not.l %d4
	moveq #16,%d2
	sub.l %a1,%d2
	and.l %d7,%d2
	lsr.l %d2,%d0
	and.l %d4,%d0
	and.l #1431655764,%d0
	move.l %d0,8(%a0)
	move.l %d1,12(%a0)
	move.l %d5,16(%a0)
	move.l 262(%a4),%d0
	cmp.l %d0,%d7
	jcs .L3198
	muls.w #36,%d0
	move.l 246(%a4),%a1
	add.l %d0,%a1
	move.l #g_anon_8b1e7af295ab72c60f9597e57c98ead2_9,16(%a1)
	moveq #16,%d0
	swap %d0
	or.w %d3,%d0
	move.l %d0,28(%a1)
	clr.l 32(%a1)
	move.l %a0,(%a1)
	move.l %a0,4(%a1)
	moveq #2,%d0
	move.l %d0,8(%a1)
	moveq #5,%d1
	move.l %d1,12(%a1)
	moveq #4,%d1
	move.w #5,%a1
	moveq #2,%d0
.L3225:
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
	move.l -1146(%a5),-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3194
.L3563:
	tst.b 18(%a1)
	jne .L3224
	cmp.w #16,12(%a1)
	jne .L3224
	cmp.w 14(%a1),%d3
	jne .L3224
	tst.w 16(%a1)
	jne .L3224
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
	move.l -1146(%a5),-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3194
.L3288:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1170(%a5)
	jra .L3091
.L3299:
	moveq #0,%d4
	moveq #0,%d0
	jra .L3150
.L3541:
	move.l -1178(%a5),%a3
	move.l 1200(%a3),-1186(%a5)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	tst.l -1186(%a5)
	jeq .L3157
	move.l -1186(%a5),%d0
	lsl.l #4,%d0
	sub.l -1186(%a5),%d0
	add.l %d0,%d0
	add.l -1178(%a5),%d0
	move.l %d0,-1154(%a5)
	move.l 330(%a4),-1162(%a5)
	move.l 334(%a4),-1150(%a5)
	move.l 318(%a4),-1122(%a5)
	lea __mulsi3,%a6
	move.l -1150(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,-1090(%a5)
	move.l -1162(%a5),%d2
	lsl.l #6,%d2
	move.l %d2,-1130(%a5)
	moveq #0,%d7
	move.l -1178(%a5),%a3
	clr.l -1186(%a5)
	move.l %a4,-1082(%a5)
.L3158:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	move.l -1134(%a5),-(%sp)
	jsr f__RNvMs0_NtCshLAcUJGhRMX_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3162
	move.w (%a3),%a4
	move.w 2(%a3),%d6
	move.w 4(%a3),-1166(%a5)
	move.w 6(%a3),%d5
	move.w %a4,%d2
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3564
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3565
.L3164:
	asr.w #4,%d0
	cmp.w -1166(%a5),%d0
	jle .L3165
	move.w -1166(%a5),%d0
.L3165:
	move.w %d6,%d3
	jmi .L3566
	move.w %d5,%d1
	cmp.w #179,%d5
	jgt .L3300
.L3574:
	move.w %d5,-1174(%a5)
.L3167:
	cmp.w %d2,%d0
	jle .L3162
	cmp.w %d3,%d1
	jgt .L3567
.L3162:
	lea (30,%a3),%a3
	addq.l #1,%d7
	cmp.l -1154(%a5),%a3
	jne .L3158
	move.l -1082(%a5),%a4
	jra .L3157
.L3308:
	clr.b -1182(%a5)
	move.w %d0,%d1
	muls.w #60,%d1
	move.l -1098(%a5),%a6
	add.l %d1,%a6
	muls.w #20,%d0
	move.l -1078(%a5),%a2
	add.l %d0,%a2
	cmp.l #320,4(%a2)
	shi %d1
	neg.b %d1
	cmp.w #-16,-1114(%a5)
	sne %d0
	neg.b %d0
	move.b %d1,%d6
	and.b %d0,%d6
	jne .L3249
.L3535:
	move.l 16(%a2),%d5
	move.l 12(%a2),%d2
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.w %d0,%d4
	add.w #-40,%d4
	move.l 56(%a6),%a1
	lea (1,%a1),%a0
	move.l 40(%a6),%d3
	move.l 36(%a6),%a3
	cmp.l %a0,%d3
	jls .L3256
	moveq #56,%d7
	clr.w %d0
	jra .L3262
.L3307:
	moveq #11,%d7
	move.l %d7,-1090(%a5)
	move.l -1090(%a5),-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1074(%a5)
	move.w #16,%a0
	add.l %d0,%a0
	move.l %a0,-1082(%a5)
	move.l -1190(%a5),-(%sp)
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-1150(%a5)
	add.l %d0,%d0
	moveq #2,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	pea 246(%a4)
	lea (-1024,%a5),%a0
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jeq .L3194
	jra .L3534
.L3296:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3568
.L3562:
	lsl.l #4,%d0
	lea (-726,%a5),%a0
	lea (%a0,%d0.l),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L3569
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3073
	clr.w %d4
	move.b 5(%a0),%d4
.L3069:
	move.l -1174(%a5),%a1
	lea 6(%a1,%d0.l),%a0
	move.w 4(%a0),%d3
	move.w 6(%a0),%a1
	subq.w #3,%a1
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jhi .L3080
.L3582:
	moveq #8,%d0
.L3081:
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3583:
	move.w -1180(%a5),%d2
	addq.w #2,%d2
	move.w %d2,%d0
	moveq #15,%d5
	lsr.w %d5,%d0
	add.w %d2,%d0
	asr.w #1,%d0
	move.w %d3,%a0
	sub.w %d0,%a0
	move.w -1142(%a5),%d6
	cmp.w %a0,%d6
	jgt .L3570
.L3498:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jlt .L3571
	cmp.w %a0,%d0
	jgt .L3572
.L3078:
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
.L3576:
	move.w %d2,%a3
	add.w %d0,%a3
	moveq #-17,%d6
	sub.w %d5,%d6
	move.w %d6,%a4
	lea (-726,%a5),%a0
	move.w #10,%a1
	add.l -1174(%a5),%a1
	moveq #0,%d5
	move.l %d1,-1070(%a5)
	move.l -1082(%a5),%d6
	jra .L3079
.L3522:
	and.l #255,%d0
	move.l %d0,-1186(%a5)
	moveq #9,%d1
	cmp.l %a3,%d1
	jcc .L2974
	move.l -1182(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a3,%d0
	jhi .L3019
	move.w #16,%a6
	move.w #1,%a2
	move.l %d6,%a1
	move.l %a0,-1170(%a5)
	move.l %a4,-1174(%a5)
	move.l -1166(%a5),%a4
.L3017:
	move.l %a3,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3019
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3020
	move.l -1170(%a5),%a0
	add.l %d0,%a0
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
	move.l %d0,-1178(%a5)
	moveq #0,%d1
	move.b 8(%a0),%d1
	lsl.l #8,%d1
	or.b 9(%a0),%d1
	moveq #0,%d2
	move.b 6(%a0),%d2
	lsl.l #8,%d2
	or.b 7(%a0),%d2
	moveq #0,%d3
	move.b 4(%a0),%d3
	lsl.l #8,%d3
	or.b 5(%a0),%d3
	move.b 3(%a0),-1182(%a5)
	move.b 2(%a0),%d5
	move.b 1(%a0),%d7
	move.b (%a0),%d6
	move.w %a1,%d0
	ext.l %d0
	lsl.l #4,%d0
	add.l #3612,%d0
	or.b 15(%a0),%d4
	move.l %d4,(%a4,%d0.l)
	move.w %d3,4(%a4,%d0.l)
	move.w %d2,6(%a4,%d0.l)
	move.w %d1,8(%a4,%d0.l)
	move.b %d6,10(%a4,%d0.l)
	move.b %d7,11(%a4,%d0.l)
	move.b %d5,12(%a4,%d0.l)
	move.b -1182(%a5),13(%a4,%d0.l)
	move.w -1176(%a5),14(%a4,%d0.l)
	move.l 4252(%a4),%a1
	addq.l #1,%a1
	move.l %a1,4252(%a4)
.L3020:
	cmp.l -1186(%a5),%a2
	jeq .L3573
.L3018:
	addq.l #1,%a2
	move.l -1170(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	add.l %a6,%d0
	lea (16,%a6),%a6
	cmp.l %a3,%d0
	jls .L3017
.L3019:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3566:
	clr.w %d3
	move.w %d5,%d1
	cmp.w #179,%d5
	jle .L3574
.L3300:
	move.w #180,%d1
	move.w %d1,-1174(%a5)
	jra .L3167
.L3565:
	add.w #15,%d0
	jra .L3164
.L3564:
	clr.w %d2
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3164
	jra .L3565
.L3567:
	tst.l -1162(%a5)
	jeq .L3155
	sub.w %d2,%d0
	move.w %d0,-1180(%a5)
	move.w %d3,%a2
	move.l -1162(%a5),-(%sp)
	pea 1024.w
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d4
	move.w -1174(%a5),%d0
	sub.w %d3,%d0
	moveq #0,%d3
	move.w %d0,%d3
	add.l %a2,%d3
	move.w -1180(%a5),%d1
	add.l %d1,%d1
	move.w -1148(%a5),%a0
	sub.w %d1,%a0
	move.w %a0,-1040(%a5)
	move.l -1146(%a5),%a1
	move.l 16(%a1),%d0
	move.w %d0,%a0
	sub.w %d1,%a0
	move.w %a0,-1106(%a5)
	add.w %d2,%d2
	and.l #65535,%d2
	move.l -1122(%a5),%d1
	add.l %d2,%d1
	move.l %d1,-1094(%a5)
	move.l 12(%a1),-(%sp)
	move.l %d0,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,-1174(%a5)
	move.l -1146(%a5),%a0
	add.l (%a0),%d2
	move.w -1180(%a5),%d0
	and.w #63,%d0
	move.w %d0,-1180(%a5)
	move.l %a3,-1074(%a5)
	move.l %d7,-1070(%a5)
	move.w %a4,-1066(%a5)
	move.w %d6,-1064(%a5)
	move.w %d5,-1060(%a5)
	move.l -1130(%a5),%d5
	move.w -1106(%a5),%d6
	move.l -1094(%a5),%d7
	move.l %d2,%a3
	move.l -1090(%a5),%a4
.L3171:
	move.l %d3,%d2
	sub.l %a2,%d2
	cmp.l %d2,%d4
	jcc .L3172
	move.l %d4,%d2
.L3172:
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #2544,14676032
	move.w #0,14676034
	moveq #-1,%d1
	move.l %d1,14676036
	move.w -1040(%a5),14676068
	move.w %d6,14676070
	move.l %a4,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	add.l %d7,%d0
	move.l %d0,14676048
	move.l -1174(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	add.l %a3,%d0
	move.l %d0,14676052
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.w -1180(%a5),%d1
	or.l %d1,%d0
	move.w %d0,14676056
	add.l %d2,%a2
	cmp.l %d3,%a2
	jcs .L3171
	move.l -1074(%a5),%a3
	move.l -1070(%a5),%d7
	move.w -1064(%a5),%d6
	move.w -1060(%a5),%d5
	moveq #39,%d2
	cmp.l -1186(%a5),%d2
	jcs .L3162
	move.l %a5,%d1
	add.l #-660,%d1
	move.w -1184(%a5),%d0
	ext.l %d0
	lsl.l #3,%d0
	move.l %d1,%a0
	move.w -1066(%a5),(%a0,%d0.l)
	move.w %d6,2(%a0,%d0.l)
	move.w -1166(%a5),4(%a0,%d0.l)
	move.w %d5,6(%a0,%d0.l)
	move.l -340(%a5),%d3
	addq.l #1,%d3
	move.l %d3,-1186(%a5)
	move.l %d3,-340(%a5)
	jra .L3162
.L3257:
	move.w -1114(%a5),%a0
	moveq #15,%d4
	add.l %a0,%d4
	lsr.l #3,%d4
	and.l #536870910,%d4
	move.l %d0,%a0
	lea -2(%a0,%d4.l),%a0
	move.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l %d7,%d1
	jra .L3251
.L3544:
	moveq #2,%d6
	move.l %d6,-1130(%a5)
	move.w -1064(%a5),%d0
	subq.w #1,%d0
	add.w -1058(%a5),%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1058(%a5),%d1
	muls.w %d5,%d1
	asr.w #4,%d1
	sub.w %d1,%d0
	addq.w #1,%d0
	move.w %d0,-1066(%a5)
	move.l -1130(%a5),%a3
	add.l %a3,%a3
	move.l %a3,-1090(%a5)
	move.l #__mulsi3,-1190(%a5)
	move.l %a3,-(%sp)
	move.w %d0,%a0
	move.l %a0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	move.l %d1,-1122(%a5)
	move.l %d1,%a3
	pea (%a3,%d0.l)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3194
	jra .L3575
.L3527:
	tst.b %d0
	jne .L3028
	clr.b -1150(%a5)
	jra .L3031
.L3572:
	move.w %a0,%d0
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
	jra .L3576
.L3571:
	move.w -1142(%a5),%d0
	cmp.w %a0,%d0
	jle .L3078
	jra .L3572
.L3534:
	move.l -1022(%a5),-1094(%a5)
	move.l -1150(%a5),-(%sp)
	clr.l -(%sp)
	move.l -1094(%a5),-(%sp)
	jsr memset
	and.l #255,%d5
	move.l %d5,-1122(%a5)
	move.l -1190(%a5),-(%sp)
	move.l -1090(%a5),-(%sp)
	jsr __mulsi3
	move.l %d0,-1070(%a5)
	move.l -1190(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%d5
	add.l -1094(%a5),%d5
	lea (20,%sp),%sp
	clr.l -1130(%a5)
	move.l %d2,%d7
	move.l #f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,-1106(%a5)
	move.l %d4,-1064(%a5)
	move.l %d2,-1060(%a5)
	move.l %d4,%d2
	move.l %d5,%d4
.L3243:
	tst.l %d2
	jeq .L3508
	move.l %d7,%d0
	add.l %d2,%d0
	move.l %d7,%a0
	moveq #0,%d3
.L3245:
	move.l %d3,%d5
	addq.l #1,%d3
	cmp.b #10,(%a0)
	jeq .L3577
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L3245
.L3508:
	move.l %d2,%d3
	move.l -1064(%a5),%d4
	move.l -1060(%a5),%d2
	move.l %d3,-(%sp)
	move.l %d7,-(%sp)
	move.l -1122(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a0
	jsr (%a0)
	lea (16,%sp),%sp
	move.l %d3,(%sp)
	move.l %d7,-(%sp)
	move.l -1166(%a5),-(%sp)
	move.l -1166(%a5),%d1
	sub.l %d0,%d1
	lsr.l #1,%d1
	move.l %d1,-(%sp)
	move.l -1122(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1190(%a5),-(%sp)
	move.l -1130(%a5),-(%sp)
	move.l -1090(%a5),-(%sp)
	jsr __mulsi3
	addq.l #4,%sp
	move.l -1190(%a5),(%sp)
	move.l %d0,%a1
	pea 2(%a1)
	jsr __mulsi3
	addq.l #8,%sp
	move.l -1094(%a5),%a3
	pea (%a3,%d0.l)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	move.l -1150(%a5),%d3
	add.l %a3,%d3
	lea (36,%sp),%sp
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #0,14676068
	move.w #0,14676066
	move.w #0,14676064
	move.w #0,14676070
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.l #14676048,%a3
	move.l -1094(%a5),(%a3)
	move.l #14676044,%a0
	move.l -1094(%a5),(%a0)
	move.l #14676040,%a1
	move.l -1094(%a5),(%a1)
	move.l #14676052,%a0
	move.l %d3,(%a0)
	move.l -1082(%a5),%d5
	lsl.l #6,%d5
	move.l -1162(%a5),%d0
	or.l %d5,%d0
	move.l #14676056,%a1
	move.w %d0,(%a1)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.l %d3,(%a3)
	move.l -1190(%a5),%d0
	add.l %d3,%d0
	move.l #14676044,%a3
	move.l %d0,(%a3)
	move.l -1162(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	move.l #14676040,%a0
	move.l %d0,(%a0)
	move.l #14676052,%a1
	move.l %d3,(%a1)
	move.l %d5,%d0
	add.l #65408,%d0
	or.l -1162(%a5),%d0
	move.l #14676056,%a3
	move.w %d0,(%a3)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3198
	move.w #14,%a3
	add.l -1074(%a5),%a3
	move.l -1190(%a5),%d5
	add.l -1094(%a5),%d5
	muls.w #36,%d0
	move.l 246(%a4),%a0
	add.l %d0,%a0
	move.l %d2,16(%a0)
	swap %d4
	clr.w %d4
	moveq #16,%d0
	swap %d0
	or.b -1102(%a5),%d0
	move.l %d0,28(%a0)
	move.l %d4,32(%a0)
	move.l %d5,(%a0)
	move.l %d3,4(%a0)
	move.l -1162(%a5),8(%a0)
	move.l %a3,12(%a0)
	move.w 16(%a6),%d6
	moveq #0,%d4
	move.w 18(%a6),%d4
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.w %d6,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	move.l %d3,-(%sp)
	move.l -1146(%a5),-(%sp)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip,%a0
	jsr (%a0)
	lea (32,%sp),%sp
	moveq #0,%d0
	move.b -1066(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d4,-(%sp)
	addq.w #1,%d6
	move.w %d6,-(%sp)
	clr.w -(%sp)
	move.l %a3,-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l -1190(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l -1146(%a5),-(%sp)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3194
.L3526:
	moveq #0,%d0
	move.b 186(%a4),%d0
	move.l %d0,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -1006(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -994(%a5),%d6
	move.b %d6,%d2
	add.b -993(%a5),%d2
	move.b %d2,-1182(%a5)
	move.b 70(%a4),%d0
	lea (16,%sp),%sp
	cmp.b #4,%d0
	jhi .L2970
	lea (6,%a4),%a6
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a6,%d0
	move.w 598(%a4),-1186(%a5)
	move.w -1186(%a5),%d7
	add.w #320,%d7
	move.w %d7,-1178(%a5)
	move.b 187(%a4),%d7
	move.l 538(%a4),-1138(%a5)
	move.w -1186(%a5),%d2
	addq.w #2,%d2
	move.w %d2,-1162(%a5)
	move.w -1186(%a5),%d3
	add.w #318,%d3
	move.w %d3,-1142(%a5)
	move.l %a4,-1166(%a5)
	clr.l -1122(%a5)
	moveq #0,%d4
	move.b -1182(%a5),%d4
	move.l %d4,-1150(%a5)
	move.l %d0,-1130(%a5)
.L2975:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
.L2976:
.L3430:
	cmp.w #0,%a2
	jeq .L3276
	cmp.b -1182(%a5),%d6
	jcc .L3276
	moveq #0,%d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3578
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L2981:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3579
	cmp.b #-1,(%a0)
	jne .L2983
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L2981
	move.b -1182(%a5),%d6
.L2977:
.L3276:
	move.l %a6,%a2
.L2987:
	cmp.l -1130(%a5),%a6
	jeq .L3580
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3276
	move.l 558(%a4),%d4
	move.l 562(%a4),%d5
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -912(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.b -898(%a5),-1166(%a5)
	move.w 8(%a2),-1174(%a5)
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -928(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.w 4(%a2),%d4
	lea (32,%sp),%sp
	cmp.w -1186(%a5),%d4
	sgt %d0
	neg.b %d0
	cmp.w -1178(%a5),%d4
	slt %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L3276
	tst.b %d3
	jeq .L3276
	move.w -924(%a5),%d1
	moveq #0,%d0
	move.b -1166(%a5),%d0
	mulu.w -1174(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1166(%a5)
.L2986:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1170(%a5)
	move.l %d1,-1146(%a5)
	move.l -1138(%a5),%a0
	move.l (%a0),%d5
	move.l 4(%a0),-1174(%a5)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea 1.w
	move.l -1174(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l #f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,-1154(%a5)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	move.w -1162(%a5),%d3
	add.w %d0,%d3
	cmp.w %d3,%d4
	jlt .L2990
	move.w -1142(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L2991
	move.w %d3,%d1
.L2991:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L2990
	move.w %d4,%d3
.L2990:
	cmp.w #171,%d2
	jgt .L3277
	cmp.w #8,%d2
	jge .L2994
	moveq #8,%d2
.L2994:
	tst.l -1122(%a5)
	jne .L3581
.L2993:
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
.L3594:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
	jra .L3430
.L3569:
	moveq #50,%d4
	move.l -1174(%a5),%a1
	lea 6(%a1,%d0.l),%a0
	move.w 4(%a0),%d3
	move.w 6(%a0),%a1
	subq.w #3,%a1
	move.w 8(%a0),%d2
	addq.w #8,%d2
	move.w %d2,%d0
	lsr.w #4,%d0
	cmp.w #127,%d2
	jls .L3582
.L3080:
	cmp.w #16,%d0
	jls .L3081
	moveq #16,%d0
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3583
.L3143:
	moveq #2,%d6
	cmp.l %a2,%d6
	jcc .L3147
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #6,%d1
	jra .L3138
.L3577:
	sub.l %d3,%d2
	add.l %d7,%d3
	addq.l #1,-1130(%a5)
	move.l %d5,-(%sp)
	move.l %d7,-(%sp)
	move.l -1122(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a0
	jsr (%a0)
	lea (16,%sp),%sp
	move.l %d5,(%sp)
	move.l %d7,-(%sp)
	move.l -1166(%a5),-(%sp)
	move.l -1166(%a5),%d1
	sub.l %d0,%d1
	lsr.l #1,%d1
	move.l %d1,-(%sp)
	move.l -1122(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1190(%a5),-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	add.l -1070(%a5),%d4
	lea (36,%sp),%sp
	move.l %d3,%d7
	jra .L3243
.L3228:
	move.l %d2,%d3
	add.l %d4,%d3
	moveq #0,%d0
.L3230:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3584
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3230
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,-1166(%a5)
.L3234:
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
.L3239:
	move.l %d7,%a0
	moveq #0,%d0
.L3240:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3585
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3240
.L3509:
	move.l -1166(%a5),%d3
	addq.l #2,%d3
	moveq #15,%d0
	and.l %d3,%d0
	sne %d0
	ext.w %d0
	lsr.l #4,%d3
	move.l %d3,%a0
	sub.w %d0,%a0
	move.l %a0,-1162(%a5)
	move.l %a0,%d3
	add.l %a0,%d3
	move.l %d3,-1190(%a5)
	jra .L3229
.L3585:
	move.l -1162(%a5),%a1
	sub.l %d0,%a1
	move.l %d7,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l -1162(%a5),%d3
	add.l %d7,%d3
	cmp.l -1162(%a5),%d0
	jeq .L3509
	move.l %a0,%d7
	move.l %a1,-1162(%a5)
	move.l %d7,%a0
	moveq #0,%d0
	jra .L3240
.L3573:
	move.l %a1,%d6
	move.l -1174(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3009
	move.l -1166(%a5),%a3
	lea (3612,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-960,%d3
.L3012:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3013:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3015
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
	jne .L3013
.L3015:
	lea (16,%a3),%a3
	cmp.l %d6,%d4
	jeq .L3009
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3013
.L3187:
	move.l %d4,%d3
	add.l %d4,%d3
	move.l %d3,-1090(%a5)
	move.l #__mulsi3,-1190(%a5)
	move.l %d3,-(%sp)
	move.l -1166(%a5),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%a0
	tst.b -1102(%a5)
	jne .L3310
	cmp.l #2097151,%d2
	jhi .L3310
	move.l %d0,-(%sp)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3194
	move.l -1034(%a5),%d0
	clr.l -1122(%a5)
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w %d4,%d0
	lsl.w #3,%d0
	move.w %d0,14676068
	move.w %d0,14676066
	move.w %d0,14676064
	move.w #0,14676070
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %a3,%d0
	move.l %d0,-1150(%a5)
	move.l -1166(%a5),%d5
	lsl.l #6,%d5
	or.w %d4,%d5
	moveq #0,%d3
	moveq #2,%d7
	move.l %d2,-1122(%a5)
	move.l -1090(%a5),%d2
	jra .L3196
.L3295:
	move.l %a0,%a6
	jra .L3115
.L3584:
	move.l %d4,%d7
	sub.l %d0,%d7
	add.l %d2,%d0
	move.l %d0,-1150(%a5)
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,-1162(%a5)
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %d0,-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l #f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,-1106(%a5)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,-1166(%a5)
	tst.l %d7
	jne .L3586
.L3232:
	move.l %d7,-(%sp)
	move.l -1150(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	cmp.l -1166(%a5),%d0
	jls .L3234
.L3588:
	move.l %d0,-1166(%a5)
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
	jra .L3239
.L3580:
	cmp.w #2,222(%a4)
	jne .L2971
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3578:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L2981
.L3586:
	move.l %d3,%d1
	move.l -1150(%a5),-1130(%a5)
.L3233:
	move.l -1130(%a5),%a0
	moveq #0,%d0
.L3235:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3587
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3235
	move.l -1130(%a5),-1150(%a5)
	move.l %d7,-(%sp)
	move.l -1150(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	cmp.l -1166(%a5),%d0
	jls .L3234
	jra .L3588
.L3310:
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l %a0,%d0
	move.l %d0,-1122(%a5)
	pea (%a0,%d0.l)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3194
	move.l -1034(%a5),%a3
	moveq #0,%d0
	move.w -1164(%a5),%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	tst.b -1102(%a5)
	jeq .L3589
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr mirror
	lea (16,%sp),%sp
	move.l %a3,%d0
	jra .L3195
.L2983:
	move.b %d0,%d6
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -860(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -850(%a5),%d0
	move.w -1186(%a5),%d1
	lea (16,%sp),%sp
	cmp.w %d1,%d0
	jle .L2984
	move.w %d0,%d1
.L2984:
	add.w -846(%a5),%d0
	cmp.w -1178(%a5),%d0
	jle .L2985
	move.w -1178(%a5),%d0
.L2985:
	cmp.w %d1,%d0
	jle .L3430
	tst.b %d3
	jeq .L3430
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
	move.l %d1,-1110(%a5)
	clr.l -1114(%a5)
	move.l -1114(%a5),%d0
	move.l -1110(%a5),%d1
	swap %d0
	swap %d1
	move.w %d1,%d0
	clr.w %d1
	or.w -852(%a5),%d0
	move.l %d1,%d4
	move.w %d0,%d1
	clr.w %d4
	swap %d4
	jra .L2986
.L3589:
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	move.l %a3,%d0
	jra .L3195
.L3587:
	move.l %d7,%d1
	sub.l %d0,%d1
	move.l %d1,-1150(%a5)
	add.l -1130(%a5),%d0
	move.l %d0,-1122(%a5)
	move.l %a1,-(%sp)
	move.l -1130(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a0
	jsr (%a0)
	lea (20,%sp),%sp
	cmp.l -1166(%a5),%d0
	jls .L3237
	move.l %d0,-1166(%a5)
.L3237:
	move.l -1130(%a5),%d1
	add.l %d7,%d1
	tst.l -1150(%a5)
	jeq .L3305
	move.l -1150(%a5),%d7
	move.l -1122(%a5),-1130(%a5)
	move.l -1130(%a5),%a0
	moveq #0,%d0
	jra .L3235
.L3545:
	tst.w -1064(%a5)
	jeq .L3302
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3211:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3212:
	tst.l %d4
	jeq .L3304
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3590
	cmp.l %a1,%d3
	jeq .L3203
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3212
.L3547:
	move.w -1082(%a5),%d4
	asr.w #4,%d4
	move.w %d4,-1082(%a5)
	move.l %d6,%d0
	add.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	lsl.l #6,%d0
	move.l %d0,-1064(%a5)
	clr.w %d7
	move.w -1150(%a5),%d6
	addq.w #1,%d6
	move.w %d6,-1060(%a5)
	move.l %d2,-1166(%a5)
.L3214:
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
.L3217:
	move.w %d3,%d2
	addq.w #1,%d3
	move.w %d4,%a0
	move.w %d1,%d4
	asr.w #4,%d4
	add.w %d5,%d1
	move.w %d3,%d6
	and.w #15,%d6
	jeq .L3311
	cmp.w %a0,%d4
	jne .L3217
.L3311:
	move.w %d7,%a1
	move.l %a1,-1102(%a5)
	moveq #15,%d1
	and.l %d7,%d1
	sub.w -1082(%a5),%d0
	move.w %d0,%a0
	sub.l %d1,%a0
	move.l %a0,-1106(%a5)
	moveq #0,%d0
	not.w %d0
	lsr.l %d1,%d0
	move.w %d3,%d1
	sub.w %d7,%d1
	and.l #31,%d1
	move.l %d0,%d4
	lsr.l %d1,%d4
	not.l %d4
	and.l %d0,%d4
	move.w %a0,%d6
	and.w #15,%d6
	move.l %d4,%d7
	swap %d7
	clr.w %d7
	tst.w %d6
	jeq .L3219
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w %d6,%d0
	moveq #12,%d1
	lsl.w %d1,%d0
	or.w #3066,%d0
	move.w %d0,14676032
	move.w #0,14676034
	moveq #4,%d0
	moveq #2,%d4
	move.l %d7,14676036
	move.l -1070(%a5),%d1
	sub.l %d0,%d1
	move.w %d1,14676068
	move.l -1090(%a5),%d1
	sub.l %d0,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	move.l -1106(%a5),%d0
	asr.l #3,%d0
	and.w #65534,%d0
	add.l %a3,%d0
	move.l -1102(%a5),%d1
	lsr.l #3,%d1
	and.l #536870910,%d1
	add.l -1074(%a5),%d1
	move.l %d1,14676048
	move.l %d0,14676040
	move.l %d0,14676052
	or.l -1064(%a5),%d4
	move.w %d4,14676056
	cmp.w -1094(%a5),%d3
	jlt .L3591
.L3506:
	move.l -1166(%a5),%d2
.L3592:
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
	jra .L3201
.L3591:
	move.w -1150(%a5),%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	move.w %d3,%d7
.L3221:
	move.w %d0,%d1
	add.w %d5,%d0
	eor.w %d0,%d1
	cmp.w #15,%d1
	jhi .L3222
	addq.w #1,%d7
	cmp.w -1094(%a5),%d7
	jne .L3221
	move.l -1166(%a5),%d2
	jra .L3592
.L3222:
	cmp.w -1094(%a5),%d7
	jge .L3506
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
	jra .L3217
.L3219:
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait
	move.w #3066,14676032
	move.w #0,14676034
	or.l %d4,%d7
	moveq #2,%d0
	moveq #1,%d4
	move.l %d7,14676036
	move.l -1070(%a5),%d1
	sub.l %d0,%d1
	move.w %d1,14676068
	move.l -1090(%a5),%d1
	sub.l %d0,%d1
	move.w %d1,14676064
	move.w %d1,14676070
	move.l -1106(%a5),%d0
	asr.l #3,%d0
	and.w #65534,%d0
	add.l %a3,%d0
	move.l -1102(%a5),%d1
	lsr.l #3,%d1
	and.l #536870910,%d1
	add.l -1074(%a5),%d1
	move.l %d1,14676048
	move.l %d0,14676040
	move.l %d0,14676052
	or.l -1064(%a5),%d4
	move.w %d4,14676056
	cmp.w -1094(%a5),%d3
	jge .L3506
	jra .L3591
.L3305:
	move.l -1122(%a5),-1150(%a5)
	moveq #0,%d7
	move.l %d7,-(%sp)
	move.l -1150(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	cmp.l -1166(%a5),%d0
	jls .L3234
	jra .L3588
.L3546:
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3206:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3207:
	tst.l %d4
	jeq .L3303
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3593
	cmp.l %a1,%d3
	jeq .L3203
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3207
.L3590:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3215:
	move.l -1106(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr memcpy
	addq.l #1,%d6
	move.l %d4,%d1
	lea (12,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3223
	move.l -1166(%a5),%d1
.L3223:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3203
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3212
.L3304:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3215
.L3593:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3208:
	pea 5.w
	move.l -1070(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr mirror
	addq.l #1,%d6
	move.l %d4,%d1
	lea (16,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3210
	move.l -1166(%a5),%d1
.L3210:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3203
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3207
.L3303:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3208
.L3277:
	move.w #172,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3594
.L3581:
	addq.w #4,%d0
	move.w %d0,-1134(%a5)
.L2995:
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
.L2996:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3595
.L2997:
	move.l 4(%a2),-(%sp)
	move.l (%a2),-(%sp)
	pea 1.w
	move.l -1174(%a5),-(%sp)
	move.l -1106(%a5),-(%sp)
	move.l -1154(%a5),%a0
	jsr (%a0)
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	add.w -1134(%a5),%d0
	cmp.w %d0,%d4
	jge .L2998
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3596
.L2999:
	cmp.w #9,%d0
	jgt .L2998
	move.l -1106(%a5),%d5
	cmp.w #168,%d2
	jhi .L3597
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
	jra .L2996
.L2998:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L2993
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L2997
.L3595:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L2997
.L3596:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L2999
.L3597:
	addq.w #3,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3594
.L3147:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3579:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3137:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3540:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3105:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3144:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3198:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3149:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3152:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3155:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3531:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3532:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3133:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3053:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3056:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2974:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2970:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3521:
	pea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3010:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3118:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3024:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3553:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3092:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3073:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3052:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3177:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3256:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3253:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d4
.L3599:
	tst.l 68(%sp)
	jeq .L3598
	move.l 2240(%a1),%d3
	move.l 68(%sp),%d2
	add.l %a0,%d2
	move.l %d3,%d1
.L3607:
	addq.l #1,%a0
	cmp.l #1999,%d1
	jhi .L3608
	move.b -1(%a0),%d0
	cmp.b #32,%d0
	jcc .L3609
	moveq #32,%d0
.L3609:
	move.b %d0,(%a1,%d1.l)
	move.l 2240(%a1),%d1
	addq.l #1,%d1
	move.l %d1,2240(%a1)
.L3608:
	cmp.l %d2,%a0
	jne .L3607
	cmp.l %d1,%d3
	jcc .L3598
	move.l 2244(%a1),%d0
	moveq #39,%d2
	cmp.l %d0,%d2
	jcs .L3598
	move.l 60(%sp),%d6
	subq.l #4,%d6
	cmp.l #2000,%d1
	jhi .L3611
	move.l %d1,%a3
	sub.l %d3,%a3
	lea (%a1,%d3.l),%a0
	moveq #1,%d2
	cmp.l 60(%sp),%d2
	jcc .L3603
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	moveq #3,%d2
	cmp.l 60(%sp),%d2
	jcc .L3604
	cmp.l %d6,%d5
	jhi .L3612
.L3606:
	mulu.w #13,%d5
	cmp.l %d6,%d5
	jhi .L3612
	tst.b %d7
	jne .L3613
	cmp.w #0,%a3
	jne .L3637
.L3626:
	move.w #1,%a3
.L3614:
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
	jls .L3598
	moveq #39,%d3
	cmp.l %d0,%d3
	jcs .L3598
.L3610:
	cmp.l #2000,%d1
	jhi .L3611
	move.l %d1,%a3
	sub.l %d2,%a3
	lea (%a1,%d2.l),%a0
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	cmp.l %d6,%d5
	jhi .L3612
	move.l %d2,%d3
	jra .L3606
.L3598:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3613:
	cmp.w #0,%a3
	jeq .L3626
	add.l %a1,%d1
	move.l %d1,40(%sp)
	moveq #0,%d2
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3617:
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jhi .L3618
.L3639:
	lea (4,%a2),%a5
.L3619:
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jhi .L3638
.L3620:
	addq.l #1,%a0
	addq.l #1,%a4
	cmp.l 40(%sp),%a0
	jeq .L3614
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jls .L3639
.L3618:
	and.l #255,%d1
	lea 4(%a2,%d1.l),%a5
	cmp.b #32,%d5
	jne .L3619
	move.l %a4,44(%sp)
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jls .L3620
.L3638:
	tst.l 44(%sp)
	jne .L3621
	move.l %a4,44(%sp)
.L3621:
	move.l 44(%sp),%a3
	cmp.w #0,%a3
	jne .L3614
	move.w #1,%a3
	jra .L3614
.L3611:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_39_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3637:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3612:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3604:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3603:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 35(%sp),19(%sp)
.L3641:
	moveq #0,%d0
	move.b 27(%sp),%d0
	add.l %d0,%d0
	move.w .L3644(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3644:
	.word .L3640-.L3644
	.word .L3650-.L3644
	.word .L3649-.L3644
	.word .L3648-.L3644
	.word .L3647-.L3644
	.word .L3646-.L3644
	.word .L3640-.L3644
	.word .L3645-.L3644
	.word .L3640-.L3644
.L3643:
.L3640:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3646:
	pea 201.w
	pea 45.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_26_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_27_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_28_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_29_llvm_8383427009569282748,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
.L3645:
	pea 200.w
	pea 11.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_30_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_11_llvm_8383427009569282748,36(%sp)
.L3662:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
.L3650:
	tst.b 31(%sp)
	jeq .L3661
	pea 203.w
	pea 20.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_8_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_9_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3654:
	pea 206.w
	pea 11.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3663:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_11_llvm_8383427009569282748,36(%sp)
	jra .L3662
.L3649:
	pea 201.w
	pea 16.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_12_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_13_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_14_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3655
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_16_llvm_8383427009569282748,%d0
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
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_9_llvm_8383427009569282748,36(%sp)
.L3664:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
.L3648:
	pea 255.w
	pea 39.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_17_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_18_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_19_llvm_8383427009569282748,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
.L3647:
	pea 201.w
	pea 43.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_20_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_21_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_22_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_23_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_24_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_25_llvm_8383427009569282748,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add
.L3661:
	pea 200.w
	pea 5.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_7_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3663
.L3655:
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_15_llvm_8383427009569282748,%d0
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
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_9_llvm_8383427009569282748,36(%sp)
	jra .L3664
	.size	f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-540
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3666:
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
	jne .L3779
.L3668:
	movem.l -580(%a5),#23804
	unlk %a5
	rts
.L3779:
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
	jsr f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3669
	cmp.b #8,%d2
	jne .L3668
	pea 255.w
	pea 18.w
	pea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_21
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	lea (24,%sp),%sp
	moveq #2,%d0
	cmp.l 40(%a4),%d0
	jcc .L3670
	move.l 36(%a4),%a0
	move.b 2(%a0),%d4
	jeq .L3668
	and.l #255,%d4
	moveq #0,%d2
	lea f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,%a2
.L3673:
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
	jeq .L3668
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
	jne .L3673
	jra .L3668
.L3669:
	lea g__RNvNtCshaX9814fGzs_10amiga_game5check5RIGHT,%a2
	sub.l %a6,%a6
	clr.l -504(%a5)
.L3674:
	pea 14.w
	move.l %a6,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game5check5ASKED,%a0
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
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game5check5ASKED,%a0
	move.l (%a0),%d2
	tst.l %d2
	jeq .L3742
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
	jne .L3676
	moveq #-1,%d5
	cmp.l %d2,%d5
	jne .L3676
	move.l %d4,%d0
	add.l %d3,%d0
	lsl.l #5,%d4
	sub.l %d0,%d4
	moveq #1,%d0
	move.l %d0,-540(%a5)
	clr.l -536(%a5)
.L3677:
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
	jmi .L3682
.L3788:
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
	jlt .L3684
.L3789:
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
	jne .L3674
.L3790:
	moveq #0,%d3
	clr.l -536(%a5)
	move.l #memset,%d4
	lea (-160,%a5),%a0
	move.l %a0,-532(%a5)
	move.l %a4,-508(%a5)
.L3686:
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
.L3687:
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
.L3688:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3688
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l #160,%d0
	jhi .L3690
	cmp.l %d6,%d0
	jcs .L3690
	cmp.l -524(%a5),%d2
	jhi .L3780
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
.L3693:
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
	jne .L3694
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3693
.L3695:
	cmp.w #160,%a6
	jhi .L3781
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3782
.L3697:
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3687
.L3792:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3686
	move.l -508(%a5),%a4
	move.l -536(%a5),%d0
	add.l -504(%a5),%d0
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+220
	lea stack,%a0
	moveq #0,%d0
.L3689:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3783
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3689
	move.w #10240,%d0
.L3702:
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+222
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
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25,%a0
	moveq #0,%d1
.L3703:
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jne .L3704
.L3709:
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3784
.L3705:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3718
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	move.l 16(%a2),%d0
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 20(%a2),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_27,%a0
	moveq #0,%d1
.L3711:
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3712
.L3717:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3785
.L3713:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3718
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
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a2
	move.w 168(%a2),%d3
	move.w 152(%a2),%d1
	clr.l -260(%a5)
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_28,%a1
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_28+38,%d4
	lea (24,%sp),%sp
	moveq #0,%d0
.L3719:
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L3720
	lea (%a5,%d0.l),%a0
	move.b (%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3720:
	addq.l #1,%a1
	cmp.l %d4,%a1
	jne .L3719
	tst.w %d1
	jne .L3721
	moveq #1,%d1
.L3721:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	mulu.w #50,%d3
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3718
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w 184(%a2),%d1
	move.w g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+226,%d0
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_29,%a0
	moveq #0,%d1
.L3722:
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3723
.L3728:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3786
.L3724:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3718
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
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+222,%a0
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_33,-352(%a5)
	moveq #14,%d7
	move.l %d7,-348(%a5)
	moveq #0,%d0
	move.w %a0,%d0
	move.l %d0,-344(%a5)
	clr.l -260(%a5)
	lea (-376,%a5),%a2
	lea (36,%a2),%a6
	lea (28,%sp),%sp
.L3729:
	move.l 4(%a2),%d0
	jne .L3730
.L3734:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	lea (12,%a2),%a2
	addq.l #8,%sp
	cmp.l %a2,%a6
	jne .L3729
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3718
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+220,%d1
	move.w g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+224,%d0
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_34,%a0
	moveq #0,%d1
.L3735:
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3736
.L3741:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3787
.L3737:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3718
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
.L3742:
	clr.l -540(%a5)
	moveq #0,%d4
	moveq #32,%d7
	move.l %d7,-536(%a5)
.L3675:
	tst.l %d3
	jne .L3677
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
	jpl .L3788
.L3682:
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
	jge .L3789
.L3684:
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
	jne .L3674
	jra .L3790
.L3676:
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
	jeq .L3678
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
	jeq .L3679
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w %d3,%a0
	move.l %a0,-(%sp)
	jsr __modsi3
	addq.l #8,%sp
	add.l %d0,%d5
.L3679:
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
	jra .L3675
.L3678:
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
	jra .L3675
.L3782:
	move.l %a3,%d1
	add.l %d3,%d1
.L3698:
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jne .L3791
.L3699:
	addq.l #1,%a3
	cmp.l %d1,%a3
	jeq .L3697
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jeq .L3699
.L3791:
	addq.l #1,-536(%a5)
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3687
	jra .L3792
.L3694:
	addq.l #1,-536(%a5)
	jra .L3695
.L3783:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+222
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
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25,%a0
	moveq #0,%d1
	jra .L3703
.L3704:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3707:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3708
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3708:
	cmp.l %d1,%a0
	jne .L3707
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3705
.L3784:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jeq .L3709
	jra .L3704
.L3712:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3715:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3716
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3716:
	cmp.l %d1,%a0
	jne .L3715
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3713
.L3785:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3717
	jra .L3712
.L3723:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3726:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3727
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3727:
	cmp.l %d1,%a0
	jne .L3726
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3724
.L3786:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3728
	jra .L3723
.L3730:
	move.l (%a2),%a1
	move.l %a1,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3732:
	addq.l #1,%a1
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3733
	lea (%a5,%d0.l),%a0
	move.b -1(%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3733:
	cmp.l %d1,%a1
	jne .L3732
	jra .L3734
.L3736:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3739:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3740
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3740:
	cmp.l %d1,%a0
	jne .L3739
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3737
.L3787:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3741
	jra .L3736
.L3781:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3780:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3690:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3670:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3718:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L3794:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L3795
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L3795
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L3800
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
.L3795:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3800:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game:
	link.w %a5,#-48
	movem.l #14370,-(%sp)
	move.l 8(%a5),%a2
	move.b 19(%a5),%d4
.L3802:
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
	jeq .L3821
	move.l 74(%a2),%d0
	move.w #2,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
	cmp.l %d2,%d0
	jne .L3804
	move.b 73(%a2),%d0
.L3805:
	cmp.b #1,%d1
	jne .L3813
.L3823:
	cmp.b %d0,%d4
	jeq .L3822
.L3813:
	clr.w %d3
	move.b 94(%a2),%d3
	clr.b %d0
.L3808:
	move.w %d3,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+14
	movem.l -68(%a5),#17436
	unlk %a5
	rts
.L3821:
	move.w #2,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
.L3804:
	tst.l -48(%a5)
	jeq .L3806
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
	jne .L3806
	move.l -48(%a5),%a0
	move.l 32(%a0),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jne .L3810
	move.l -48(%a5),%a0
	move.w #5,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-20(%a5)
	lea (-20,%a5),%a0
	move.l -48(%a5),%a1
	move.l -20(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-24(%a5)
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
	moveq #4,%d0
	move.l %d0,-28(%a5)
	lea (-28,%a5),%a0
	move.l %a0,-44(%a5)
	move.l -48(%a5),%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	lea (-32,%a5),%a0
	move.l %a0,-40(%a5)
	move.l -48(%a5),%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3813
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
	jne .L3813
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #16896,44(%a0)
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
	jne .L3813
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #22528,44(%a0)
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
	jne .L3813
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
	jne .L3813
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #33792,44(%a0)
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
	jne .L3813
	move.l -48(%a5),%a0
	move.w #2,28(%a0)
	clr.b 30(%a0)
	move.l #39424,44(%a0)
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
	jne .L3813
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
	jne .L3813
	move.l 82(%a2),-(%sp)
	move.l 78(%a2),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	pea 512.w
	move.l -36(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	jsr f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game
	lea (28,%sp),%sp
	cmp.l #65535,%d0
	jhi .L3813
	move.l %d0,%d1
	lsr.l #8,%d1
	move.w %d0,72(%a2)
	move.l %d2,74(%a2)
	cmp.b #1,%d1
	jne .L3813
	jra .L3823
.L3806:
	move.w #0,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+4
.L3810:
	move.l -48(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	clr.w %d3
	move.b 94(%a2),%d3
	clr.b %d0
	jra .L3808
.L3822:
	move.b %d0,94(%a2)
	moveq #1,%d0
	move.w %d3,g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+14
	movem.l -68(%a5),#17436
	unlk %a5
	rts
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game:
	lea (-28,%sp),%sp
	movem.l #15414,-(%sp)
	move.l %a0,%a2
	move.l 64(%sp),%a5
	move.l 68(%sp),%a6
	move.b 83(%sp),%d2
.L3825:
	move.l 72(%sp),-(%sp)
	move.l 82(%a5),-(%sp)
	move.l 78(%a5),-(%sp)
	lea (56,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b 73(%sp),%d3
	moveq #0,%d0
	move.b %d3,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game
	lea (28,%sp),%sp
	tst.b %d0
	jeq .L3831
	move.l 44(%sp),%d4
	tst.b %d2
	jne .L3832
	move.l 48(%sp),32(%sp)
	btst #0,58(%sp)
	jeq .L3832
.L3827:
	moveq #0,%d5
	move.w 52(%sp),%d5
	move.l %d5,36(%sp)
	clr.w (%a5)
	clr.l 6(%a5)
	clr.b 10(%a5)
	pea 16.w
	move.l %a3,-(%sp)
	pea 12(%a5)
	jsr memcpy
	move.b #-2,28(%a5)
	move.l 88(%sp),30(%a5)
	move.l 44(%sp),34(%a5)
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
	move.l %d4,%d0
	and.l #511,%d0
	sne %d0
	ext.w %d0
	move.l %d4,%d2
	moveq #9,%d1
	lsr.l %d1,%d2
	move.l %d2,%a0
	sub.w %d0,%a0
	move.l %a0,%d2
	pea 11.w
	move.l %d5,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	moveq #11,%d1
	sub.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L3828
	move.l %d1,%d2
.L3828:
	move.l %d2,46(%a5)
	move.l %d2,%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	move.l %d0,%d1
	cmp.l %d0,%d4
	jcc .L3829
	move.l %d4,%d1
.L3829:
	move.l %d1,54(%a5)
	sub.l %d1,%d4
	move.l %d4,50(%a5)
	tst.l %d2
	jeq .L3830
	move.l 90(%a5),%d1
	add.l #512,%d1
	move.w #2,28(%a6)
	clr.b 30(%a6)
	move.l 36(%sp),%d4
	moveq #9,%d5
	lsl.l %d5,%d4
	move.l %d4,44(%a6)
	move.l %d1,40(%a6)
	move.l %d0,36(%a6)
	moveq #4,%d0
	move.l %d0,40(%sp)
	lea (40,%sp),%a0
	move.l %a6,%a1
	move.l 40(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
.L3830:
	add.l 36(%sp),%d2
	move.l %d2,42(%a5)
	st %d0
.L3826:
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#27708
	lea (28,%sp),%sp
	rts
.L3831:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#27708
	lea (28,%sp),%sp
	rts
.L3832:
	move.l %d4,32(%sp)
	moveq #1,%d2
	jra .L3827
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5begin_llvm_3359195370253076553,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5begin_llvm_3359195370253076553, @function
f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5begin_llvm_3359195370253076553:
	link.w %a5,#-24
	movem.l #12346,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L3840:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a4
	move.l 88(%a4),-(%sp)
	move.l 84(%a4),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%a0
	move.b -6(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #5,%d1
	jeq .L3841
	cmp.b #10,%d1
	jeq .L3841
	sub.l %a1,%a1
.L3842:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L3843
	move.w %d2,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a4
	lea 104(%a4,%d0.l),%a3
	tst.l (%a3)
	jeq .L3886
.L3845:
	move.l 8(%a5),%a6
	move.b #1,360(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a4
	move.l 24(%a4),-(%sp)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L3850
.L3887:
	move.b -17(%a5),-23(%a5)
.L3851:
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3841:
	move.b -2(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a1
	jeq .L3842
	move.l -16(%a5),%a0
	jra .L3842
.L3886:
	move.l %a0,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	cmp.b #8,%d1
	jeq .L3847
	cmp.b #9,%d1
	jeq .L3847
	move.l 12(%a5),%a4
	move.l 20(%a4),%a0
	move.l 16(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3848
	move.l 12(%a5),%a4
	move.l 12(%a4),%d1
	lea (%a0,%d0.l),%a6
	move.l %a6,20(%a4)
	tst.l %d1
	jeq .L3848
.L3883:
	move.l %d1,%d0
	add.l %a0,%d0
.L3852:
	move.l %d0,(%a3)
.L3888:
	move.l 8(%a5),%a6
	move.b #1,360(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),%a4
	move.l 24(%a4),-(%sp)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L3887
.L3850:
	move.l 8(%a5),%a6
	move.w #1,(%a6)
	move.l %d2,2(%a6)
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3847:
	move.l 12(%a5),%a4
	move.l 8(%a4),%a0
	move.l 4(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3853
	move.l 12(%a5),%a6
	move.l (%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,8(%a6)
	tst.l %d1
	jne .L3883
.L3853:
	move.l 12(%a5),%a4
	move.l 12(%a4),%d1
	cmp.l #2097151,%d1
	jhi .L3855
	move.l 20(%a4),%a0
	move.l 16(%a4),%d3
	sub.l %a0,%d3
	cmp.l %d0,%d3
	jcs .L3855
	add.l %a0,%d0
	move.l %d0,20(%a4)
	tst.l %d1
	jne .L3883
.L3855:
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
.L3848:
	move.l 12(%a5),%a6
	move.l 8(%a6),%a0
	move.l 4(%a6),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3855
	move.l 12(%a5),%a4
	move.l (%a4),%d1
	add.l %a0,%d0
	move.l %d0,8(%a4)
	tst.l %d1
	jeq .L3855
	move.l %d1,%d0
	add.l %a0,%d0
	move.l %d0,(%a3)
	jra .L3888
.L3843:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5begin_llvm_3359195370253076553, .-f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5begin_llvm_3359195370253076553
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-56(%a5)
.L3890:
	tst.w (%a2)
	jne .L3891
	move.l 84(%a2),-52(%a5)
	move.l 88(%a2),-48(%a5)
	moveq #9,%d0
	cmp.l -48(%a5),%d0
	jcc .L3892
	move.l -52(%a5),%a0
	move.b 9(%a0),%d0
	jne .L3939
.L3893:
	move.b 360(%a2),%d0
	and.b #1,%d0
	clr.b 360(%a2)
	tst.b %d0
	jne .L3940
.L3914:
.L3889:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L3939:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	lea (424,%a2),%a0
	move.l %a0,-60(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	clr.l -64(%a5)
.L3895:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L3941
.L3897:
	cmp.l %d2,%d1
	jeq .L3893
.L3896:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L3895
.L3902:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_4_llvm_3359195370253076553
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3941:
	tst.b -64(%a0)
	jne .L3897
	move.l %d2,-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L3915
	cmp.b #9,%d0
	jne .L3942
	btst #0,102(%a2)
	jeq .L3916
	move.b -5(%a5),%d0
	cmp.b 103(%a2),%d0
	jeq .L3917
.L3916:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L3898:
	move.l -64(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L3900
	move.b 102(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 103(%a2),-35(%a5)
	move.l -60(%a5),%a0
	add.l -64(%a5),%a0
	move.l %a0,-60(%a5)
.L3901:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L3902
	move.l -60(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-60(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L3943
.L3903:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L3901
.L3900:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 356(%a2),%d0
	jcs .L3889
	move.l %d2,-(%sp)
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5begin_llvm_3359195370253076553
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L3889
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L3912
	lea (%a2,%d2.l),%a0
	tst.b 361(%a0)
	jne .L3889
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L3909:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L3891:
	clr.l -(%sp)
	pea 1024.w
	move.l -56(%a5),%a0
	move.l 24(%a0),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L3889
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L3940:
	move.l -56(%a5),%a0
	move.l 24(%a0),8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
.L3942:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L3898
.L3943:
	move.l -60(%a5),%a0
	tst.b -64(%a0)
	jne .L3903
	move.l -64(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L3918
	cmp.b #9,%d0
	jne .L3919
	tst.b -36(%a5)
	jeq .L3921
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L3944
.L3921:
	moveq #3,%d0
.L3906:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L3903
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L3901
	jra .L3900
.L3917:
	clr.l -40(%a5)
	jra .L3898
.L3944:
	moveq #0,%d0
.L3904:
	cmp.l -40(%a5),%d0
	jge .L3906
	move.l -64(%a5),%d2
	jra .L3906
.L3915:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L3898
.L3919:
	moveq #2,%d0
	jra .L3904
.L3918:
	moveq #1,%d0
	jra .L3904
.L3912:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3892:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L3946:
	moveq #0,%d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L3947
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L3969
	move.l %a5,%d0
	add.l #361,%d0
	add.l 28(%sp),%d0
	move.l %d0,6(%sp)
.L3951:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L3952
	cmp.b #2,%d0
	jeq .L3953
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L3970
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5begin_llvm_3359195370253076553
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L3951
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	moveq #0,%d0
.L3961:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3947:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	moveq #0,%d0
	jra .L3961
.L3952:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553
	addq.l #8,%sp
	tst.l %d0
	jeq .L3971
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3953:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	moveq #0,%d0
	jra .L3961
.L3970:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),%a0
	move.l 24(%a0),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L3951
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	moveq #0,%d0
	jra .L3961
.L3971:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	moveq #0,%d0
	jra .L3961
.L3969:
	pea g_anon_cd0702fffb20c67eee7069a9d6442231_8_llvm_3359195370253076553
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L3973:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4free
	move.b %d0,%d3
	lea (20,%sp),%sp
	jeq .L4007
.L3972:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4007:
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
	jeq .L3972
	move.l 50(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 50(%sp),%d0
	jcc .L3975
	moveq #64,%d0
	move.l %d0,78(%sp)
.L3975:
	move.l 8(%a6),84(%sp)
	move.l (%a6),%a4
	move.l 4(%a6),%d4
	move.l %d2,74(%sp)
	lea (224,%sp),%a3
	move.l %d2,%a2
	moveq #0,%d6
	move.l 84(%sp),%d7
	sub.l %d2,%d7
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far,%a5
	move.l %a6,66(%sp)
	move.l %d7,%a6
	move.l 70(%sp),%d7
.L3976:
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
	jne .L3976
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
.L3977:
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
.L3974:
.L3978:
	cmp.l %d3,%d4
	jls .L3979
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L3979
	move.l (%a2),%d0
	addq.l #4,%a2
	moveq #0,%d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L3984
	cmp.l %d5,%d6
	jeq .L3982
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
	jcc .L3983
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L3984
.L3982:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4008
	cmp.b #1,%d0
	jeq .L3988
.L3984:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L3978
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 88(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L3977
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4008:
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
	jeq .L3987
	move.b #1,96(%sp,%d5.l)
.L3988:
	move.b (%a3),%d0
	jeq .L4009
	cmp.b #1,%d0
	jne .L3984
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3984
.L3987:
	move.b #2,96(%sp,%d5.l)
	jra .L3984
.L4009:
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
	jeq .L4010
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3984
.L4010:
	move.b #2,(%a3)
	jra .L3984
.L3979:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3983:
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
.L4012:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4032
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4014
.L4017:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4015:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4014:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4033
	clr.w -84(%a5)
.L4016:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4034
.L4024:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4018:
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
	jeq .L4021
	moveq #0,%d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4022:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L4015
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
	jne .L4022
.L4021:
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
.L4034:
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
	jne .L4015
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4018
.L4033:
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
	jeq .L4017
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
	jeq .L4024
	jra .L4034
.L4032:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4036:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4037
	move.l %d5,%d0
.L4037:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4035
	cmp.l %d0,%d4
	jcc .L4035
.L4040:
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a2,%d1
	add.l #2000,%d1
	add.l %d1,%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4041
.L4045:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	moveq #0,%d2
	move.w %a1,%d2
	moveq #0,%d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4042
	cmp.w #2000,%d1
	jhi .L4042
	cmp.l %d2,%d3
	jeq .L4057
	cmp.b #32,(%a2,%d2.l)
	jne .L4035
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4035
	cmp.l %d4,%d0
	jhi .L4045
.L4035:
	movem.l (%sp)+,#1084
	rts
.L4041:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4057:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_40_llvm_8383427009569282748
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4042:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_42_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748, .-f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear:
	lea (-28,%sp),%sp
	movem.l #8230,-(%sp)
.L4059:
	clr.l -(%sp)
	moveq #0,%d0
	move.b 59(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 60(%sp),-(%sp)
	lea (54,%sp),%a5
	move.l %a5,%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553
	lea (16,%sp),%sp
	btst #0,39(%sp)
	jne .L4081
.L4061:
.L4058:
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4081:
	move.l 40(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553
	addq.l #8,%sp
	move.l %d0,%a2
	move.l %d1,18(%sp)
	cmp.w #0,%a2
	jeq .L4058
	moveq #4,%d1
	move.l %d1,38(%sp)
	move.l 38(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4062
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4082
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
	jhi .L4083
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
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28,%d1
	jeq .L4070
	move.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4071
	sub.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+24,%d1
	sub.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+38,%a0
	cmp.w %a0,%d1
	jhi .L4084
	sub.l %a5,%a5
	lea (16,%a5),%a5
.L4065:
.L4068:
	tst.b %d0
	jeq .L4072
.L4085:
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
.L4069:
	add.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER,%a5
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
.L4062:
	moveq #4,%d0
	move.l %d0,34(%sp)
	lea (34,%sp),%a0
	move.l 34(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4070:
	move.w #16,%a5
	tst.b %d0
	jne .L4085
.L4072:
	moveq #2,%d0
	move.l #__udivsi3,30(%sp)
	add.l #g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER,%a5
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
	jra .L4062
.L4071:
	move.w #30,%a5
	jra .L4068
.L4084:
	move.w #14,%a5
	lea (16,%a5),%a5
	jra .L4068
.L4082:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4083:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4disk,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4disk, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4disk:
	subq.l #4,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 16(%sp),%a6
.L4087:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0
	move.l 534(%a6),%a5
	lea (12,%sp),%sp
	cmp.w #2,6(%a5)
	jeq .L4088
	tst.l 52(%a5)
	jeq .L4088
	cmp.b #-2,34(%a5)
	jeq .L4093
.L4088:
	move.b #1,360(%a5)
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L4093:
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
	jhi .L4090
	lea g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end,%a0
	moveq #31,%d1
	and.l %d0,%d1
	move.b (%a0,%d1.l),%d1
.L4089:
	move.b %d1,34(%a5)
	move.b %d0,35(%a5)
.L4094:
	move.b #1,360(%a5)
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L4090:
	moveq #3,%d1
	move.b %d1,34(%a5)
	move.b %d0,35(%a5)
	jra .L4094
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4disk, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4disk
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553:
	lea (-24,%sp),%sp
	movem.l #38,-(%sp)
	move.l 48(%sp),%a2
	move.l 52(%sp),%d1
.L4096:
	cmp.w #0,%a2
	jeq .L4109
	move.l 44(%sp),%a0
	move.l (%a0),12(%sp)
	move.l 4(%a0),16(%sp)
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
	move.l 12(%sp),40(%a2)
	move.l 16(%sp),36(%a2)
	moveq #4,%d0
	move.l %d0,24(%sp)
	lea (24,%sp),%a5
	move.l %a2,%a1
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,20(%sp)
	lea (20,%sp),%a0
	move.l %a2,%a1
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	not.b %d1
	and.l %d0,%d1
	move.l %d1,%a2
	cmp.b #28,%d0
	jeq .L4099
	moveq #29,%d1
	cmp.l %a2,%d1
	jeq .L4100
	cmp.w #0,%a2
	jne .L4101
	move.l 44(%sp),%a0
	move.l 8(%a0),-(%sp)
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game
	move.l 44(%sp),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L4102
	move.l 24(%sp),%a2
.L4102:
	neg.w %d0
	move.l 40(%sp),%a0
	move.w %d0,(%a0)
	move.l %a2,2(%a0)
	movem.l (%sp)+,#25600
	lea (24,%sp),%sp
	rts
.L4103:
.L4101:
	move.l 40(%sp),%a0
	clr.w (%a0)
	movem.l (%sp)+,#25600
	lea (24,%sp),%sp
	rts
.L4109:
	clr.b %d0
	clr.b %d1
	lsl.w #8,%d1
	move.b %d0,%d1
	move.l 40(%sp),%a0
	move.w %d1,2(%a0)
	move.w #2,(%a0)
.L4110:
	movem.l (%sp)+,#25600
	lea (24,%sp),%sp
	rts
.L4100:
	clr.b %d1
	lsl.w #8,%d1
	move.b %d0,%d1
	move.l 40(%sp),%a0
	move.w %d1,2(%a0)
	move.w #2,(%a0)
	jra .L4110
.L4099:
	moveq #1,%d1
	lsl.w #8,%d1
	move.b %d0,%d1
	move.l 40(%sp),%a0
	move.w %d1,2(%a0)
	move.w #2,(%a0)
	jra .L4110
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L4112:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCsiFtEXcKcduk_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (20,%sp),%sp
	cmp.l #65535,%d0
	jhi .L4119
	tst.b %d0
	seq %d0
	ext.w %d0
	ext.l %d0
	and.l %d0,%d1
	btst #0,%d1
	jne .L4131
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4116:
.L4131:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	move.w -6(%a5),-18(%a5)
	lea (16,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L4132
	move.w -4(%a5),%d0
.L4119:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L4135:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4132:
	move.l -4(%a5),-16(%a5)
	pea 1.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L4133
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L4121
	tst.b %d1
	jeq .L4128
	cmp.l -16(%a5),%a0
	jhi .L4125
.L4128:
	moveq #0,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
.L4134:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4121:
	tst.b %d1
	jne .L4125
	moveq #0,%d0
	clr.l -16(%a5)
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4134
.L4133:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L4135
.L4125:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4134
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	.section	.text.f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game, @function
f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game:
	link.w %a5,#-40
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L4137:
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	move.w -22(%a5),%d2
	move.b -20(%a5),-33(%a5)
	move.b -19(%a5),-29(%a5)
	lea (12,%sp),%sp
	cmp.w #2,%d2
	jeq .L4154
	btst #0,%d2
	jeq .L4155
	move.b -33(%a5),%d0
	or.b -29(%a5),%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L4143
.L4145:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	cmp.w #1,%d2
	jeq .L4144
.L4142:
	moveq #0,%d0
.L4147:
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
.L4146:
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L4154:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	cmp.b #-1,-33(%a5)
	jne .L4140
	move.b -29(%a5),%d0
	btst #0,%d0
	jeq .L4142
.L4144:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECshaX9814fGzs_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L4148
	move.l -4(%a5),-38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L4146
.L4155:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	moveq #0,%d0
	jra .L4147
.L4143:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L4145
	move.b -26(%a5),-33(%a5)
	move.b -25(%a5),-29(%a5)
	move.l 16(%a5),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
.L4140:
	move.b -33(%a5),1(%a2)
	move.b -29(%a5),2(%a2)
	moveq #1,%d0
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L4148:
	clr.l -38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L4146
	.size	f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game, .-f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game
	.section	.text.f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4157:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4158
	cmp.l %a1,%d0
	jcc .L4160
	move.b (%a0,%d0.l),%d3
.L4162:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4163:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4164
.L4169:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4165:
.L4158:
	cmp.l %a1,%d0
	jcs .L4161
.L4160:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4169
.L4164:
	btst #0,%d1
	jeq .L4170
.L4166:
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
.L4171:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4161:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4163
.L4170:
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
	jra .L4171
	.size	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, .-f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to:
	lea (-84,%sp),%sp
	movem.l #15422,-(%sp)
	move.l %a0,%d4
	move.l 124(%sp),%a0
	move.w 134(%sp),%a2
	move.w 138(%sp),%a3
	move.b 143(%sp),39(%sp)
	move.b 147(%sp),%d0
	move.w %d0,%a4
.L4173:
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
	jne .L4174
.L4188:
	clr.w %d0
.L4175:
	move.l %d4,%a0
	move.w %d0,(%a0)
	move.l %d5,2(%a0)
	move.l %d4,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4174:
	move.l 2324(%a0),%d2
	move.l 2328(%a0),%d3
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	lea (98,%sp),%a5
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w 110(%sp),%d0
	lea (16,%sp),%sp
	cmp.l %d3,%d0
	jhi .L4199
	sub.l %d0,%d3
	move.l %d3,-(%sp)
	move.l %d2,%a0
	pea (%a0,%d0.l)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	lea (36,%sp),%sp
	move.w %a4,%d0
	tst.b %d0
	jeq .L4177
	btst #0,79(%sp)
	jne .L4178
	btst #0,73(%sp)
	jne .L4200
	tst.w 66(%sp)
	jeq .L4187
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4186:
	cmp.w %a2,%d0
	jne .L4187
	cmp.w %a3,%d1
	jeq .L4177
.L4187:
	move.w #1,78(%sp)
	move.w %a2,80(%sp)
	move.w %a3,82(%sp)
.L4177:
	lea (46,%sp),%a2
	move.l 66(%sp),(%a2)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	lea (40,%sp),%a4
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next,%a3
.L4180:
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4181
	cmp.w 42(%sp),%d2
	jne .L4182
	cmp.w 44(%sp),%d3
	jeq .L4180
.L4182:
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
.L4181:
	move.w #2,(%a6)
	cmp.b #-1,39(%sp)
	jeq .L4188
	move.b 39(%sp),71(%a6)
	clr.w %d0
	jra .L4175
.L4178:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4186
.L4200:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4186
.L4199:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #15932,-(%sp)
	move.l 188(%sp),%a4
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4202:
	cmp.b #2,%d5
	jeq .L4229
	move.l 538(%a4),%d2
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_16,46(%sp)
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
	lea f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4205:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4205
	moveq #46,%d3
	add.l %sp,%d3
.L4206:
	move.l 530(%a4),%a3
	move.l 24(%a3),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	move.l 534(%a4),%d6
	addq.l #6,%d6
	addq.l #4,%sp
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game,%a4
.L4212:
	move.w #50,%a0
.L4214:
	move.l (%a5),%d1
.L4213:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4213
	subq.l #1,%a0
	cmp.w #0,%a0
	jne .L4214
	cmp.b #2,%d5
	jne .L4215
	move.l %d4,-(%sp)
	move.l 24(%a3),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a1
	lea (12,%sp),%sp
.L4216:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5parts4SEEN+24,%a0
	jne .L4216
	tst.b %d0
	jeq .L4212
.L4215:
	move.w #0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+254
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_17,36(%sp)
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
.L4217:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4217
	movem.l (%sp)+,#15484
	lea (148,%sp),%sp
	rts
.L4229:
	lea (100,%sp),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_14,%a0
	lea (12,%sp),%sp
	moveq #0,%d0
.L4204:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4207
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4207:
	addq.l #1,%a0
	cmp.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_14+12,%a0
	jne .L4204
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a3,-(%sp)
	jsr (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_15,%a0
	addq.l #8,%sp
.L4208:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4209
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4209:
	addq.l #1,%a0
	cmp.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_15+16,%a0
	jne .L4208
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4230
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
	lea f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4211:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4211
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+254
	move.l 530(%a4),%a3
	move.l 24(%a3),-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	move.l 534(%a4),%d6
	addq.l #6,%d6
	addq.l #4,%sp
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game,%a4
	jra .L4212
.L4230:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d2,-(%sp)
	move.b 19(%a5),%d0
	move.w 22(%a5),-168(%a5)
.L4232:
	cmp.b #7,%d0
	jhi .L4238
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
	jeq .L4238
	move.w -168(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,-163(%a5)
	jeq .L4234
	cmp.b #2,%d2
	jne .L4238
	cmp.b #7,-167(%a5)
	jhi .L4238
	move.w -168(%a5),%d2
	and.w #255,%d2
	mulu.w #74,%d2
	add.l %d2,%a0
	move.l %a0,-162(%a5)
	cmp.b 70(%a0),%d1
	jeq .L4305
.L4236:
.L4237:
.L4238:
	moveq #2,%d0
.L4239:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4234:
	move.l 12(%a5),%a0
	move.l 2324(%a0),-166(%a5)
	move.l 2328(%a0),-174(%a5)
	and.l #255,%d1
	move.l %d1,-(%sp)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	pea -114(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -102(%a5),%d0
	lea (16,%sp),%sp
	cmp.b -167(%a5),%d0
	jhi .L4238
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4238
	move.w -168(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	pea -60(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -60(%a5),%d1
	move.w -58(%a5),%d0
	move.w %d1,%a0
	lea (-2048,%a0),%a0
	lea (16,%sp),%sp
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4306
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4246:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4247
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4248:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4308:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4305:
	cmp.b -167(%a5),%d0
	jne .L4307
	move.l -146(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4312:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4247:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4308
.L4306:
	lsl.w #4,%d1
	jra .L4246
.L4307:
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,%d1
	lsl.l #3,%d1
	add.l %d0,%d1
	lsl.l #6,%d1
	move.l %d1,-142(%a5)
	move.l %d1,%d0
	jmi .L4309
.L4250:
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
	jlt .L4310
	move.l -146(%a5),%d1
.L4251:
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
	jgt .L4252
	move.l -174(%a5),%d1
	add.l %d1,%d1
	move.l -174(%a5),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jle .L4252
	move.w -132(%a5),%a1
	move.l %a1,-118(%a5)
	sub.l -126(%a5),%a1
	move.l %a1,-122(%a5)
	jmi .L4311
	move.l -122(%a5),%a1
.L4253:
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %a1,%d0
	cmp.l %d0,%d1
	jle .L4252
	move.w -162(%a5),%d2
	cmp.w -134(%a5),%d2
	jne .L4288
	move.w -132(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4288
	st -163(%a5)
.L4254:
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4320:
	clr.b %d0
	jra .L4312
.L4309:
	add.l #255,%d0
	jra .L4250
.L4252:
	move.l -154(%a5),-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -150(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -158(%a5),%d0
	jhi .L4313
	move.l -158(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -150(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -146(%a5)
	jlt .L4314
.L4262:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-67(%a5)
	jeq .L4263
	move.w -66(%a5),-174(%a5)
	move.w -64(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
.L4266:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -154(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-154(%a5)
	move.l -142(%a5),%d0
	jmi .L4315
.L4267:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jlt .L4316
.L4273:
	move.w -162(%a5),%d2
	cmp.w -174(%a5),%d2
	jne .L4289
	move.w -170(%a5),%d2
	cmp.w -158(%a5),%d2
	jne .L4289
	st -163(%a5)
.L4274:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4318:
	clr.b %d0
	jra .L4312
.L4315:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jge .L4273
	jra .L4316
.L4314:
	move.l -174(%a5),%d2
	neg.l %d2
	move.l %d2,-138(%a5)
	jra .L4262
.L4316:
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
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-87(%a5)
	jeq .L4269
	move.w -86(%a5),-134(%a5)
	move.w -84(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
.L4272:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -122(%a5),-(%sp)
	clr.w -(%sp)
	move.l -150(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	add.l -142(%a5),%d0
	cmp.l -154(%a5),%d0
	jge .L4273
	move.w -132(%a5),-158(%a5)
	move.w -134(%a5),-174(%a5)
	jra .L4273
.L4263:
	btst #0,-73(%a5)
	jeq .L4265
	move.w -72(%a5),-174(%a5)
	move.w -70(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4266
.L4289:
	move.w -174(%a5),%a1
	move.l -130(%a5),%d1
	sub.l %a1,%d1
	move.w -158(%a5),%a0
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4317
	tst.l %d0
	jlt .L4280
	cmp.l %d1,%d0
	jls .L4287
.L4278:
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
.L4319:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4318
.L4280:
	sub.l -126(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4278
.L4287:
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4318
.L4265:
	btst #0,-79(%a5)
	jeq .L4284
	move.w -78(%a5),-174(%a5)
	move.w -76(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4266
.L4310:
	move.l -130(%a5),%d1
	sub.l %a0,%d1
	jra .L4251
.L4284:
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-154(%a5)
	move.l -142(%a5),%d0
	jpl .L4267
	jra .L4315
.L4317:
	sub.l -130(%a5),%a1
	tst.l %d0
	jlt .L4277
	cmp.l %d0,%a1
	jcc .L4274
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4319
.L4269:
	btst #0,-93(%a5)
	jeq .L4271
	move.w -92(%a5),-134(%a5)
	move.w -90(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4272
.L4271:
	btst #0,-99(%a5)
	jeq .L4272
	move.w -98(%a5),-134(%a5)
	move.w -96(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4272
.L4311:
	move.l -126(%a5),%a1
	sub.l -118(%a5),%a1
	jra .L4253
.L4277:
	sub.l -126(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4274
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4319
.L4288:
	move.l -130(%a5),%d0
	sub.l %a0,%d0
	move.l -126(%a5),%d1
	sub.l -118(%a5),%d1
	tst.l %d0
	jlt .L4256
	move.l %d0,-146(%a5)
.L4256:
	tst.l %d1
	jlt .L4257
	move.l %d1,-122(%a5)
.L4257:
	move.l -146(%a5),%d2
	cmp.l -122(%a5),%d2
	jcc .L4258
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4320
.L4258:
	tst.l %d0
	jlt .L4254
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4320
.L4313:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval:
	lea (-44,%sp),%sp
	movem.l #14398,-(%sp)
	move.l 80(%sp),%a6
	move.l 88(%sp),%a2
.L4322:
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
	jls .L4336
	move.l (%a2),%a3
	sub.l %a5,%a5
	move.l #.L4328,%a4
.L4368:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4325
	cmp.b #8,%d0
	jhi .L4326
	and.l #255,%d0
	add.l %d0,%d0
	move.w (%a4,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4328:
	.word .L4325-.L4328
	.word .L4335-.L4328
	.word .L4334-.L4328
	.word .L4333-.L4328
	.word .L4332-.L4328
	.word .L4331-.L4328
	.word .L4330-.L4328
	.word .L4329-.L4328
	.word .L4327-.L4328
.L4325:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#31772
	lea (44,%sp),%sp
	rts
.L4329:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4336
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4385
.L4337:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4359
	move.w %a5,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea 44(%sp,%d1.l),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4358:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4368
.L4336:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4330:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4336
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4386
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a6,%d0.l),%d0
	addq.l #3,%d3
	move.l %d3,8(%a2)
	cmp.l %d1,%d2
	jls .L4336
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	jra .L4337
.L4334:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d3
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d1
	swap %d3
	clr.w %d3
	move.l %d3,%d0
	or.w %d1,%d0
	addq.l #8,%sp
	jra .L4337
.L4335:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4336
	move.b (%a3,%a0.l),%d0
	ext.w %d0
	ext.l %d0
	jra .L4337
.L4327:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d4
	cmp.l %d0,%d4
	jcs .L4387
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
	jhi .L4368
	jra .L4336
.L4332:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4336
	moveq #0,%d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4337
.L4331:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4336
	move.b (%a3,%a0.l),%d1
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L4388
	lea (%a6,%d0.l),%a0
	moveq #0,%d0
	move.b 1680(%a0),%d0
	jra .L4337
.L4333:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4336
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4389
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea (%a6,%d0.l),%a0
	move.l 1776(%a0),%d0
	jra .L4337
.L4326:
	lea (-2,%a5),%a0
	moveq #7,%d3
	cmp.l %a0,%d3
	jcs .L4380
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
	jhi .L4349
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4351(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4351:
	.word .L4357-.L4351
	.word .L4356-.L4351
	.word .L4355-.L4351
	.word .L4354-.L4351
	.word .L4353-.L4351
	.word .L4352-.L4351
	.word .L4350-.L4351
.L4385:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	moveq #0,%d0
	move.b %d1,%d0
	jra .L4337
.L4352:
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
	jhi .L4368
	jra .L4336
.L4350:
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
	jmi .L4382
.L4363:
	subq.l #1,%a5
.L4390:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4368
	jra .L4336
.L4357:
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
	jhi .L4368
	jra .L4336
.L4356:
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
	jhi .L4368
	jra .L4336
.L4355:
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
	jhi .L4368
	jra .L4336
.L4354:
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
	jhi .L4368
	jra .L4336
.L4353:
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
	jhi .L4368
	jra .L4336
.L4349:
	move.l %d3,%d0
	sub.l %a1,%d0
	move.l %a1,%d4
	eor.l %d3,%d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	eor.l %d0,%d4
	not.l %d4
	and.l 40(%sp),%d4
	jpl .L4363
.L4382:
	move.l %d3,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4390
.L4380:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4359:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4389:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4388:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4387:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4386:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-940
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4392:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d2
	jeq .L4481
	lea (2341,%a0),%a1
	clr.b -909(%a5)
	clr.b -910(%a5)
	clr.b %d5
	move.l #-552,%d3
	add.l %a5,%d3
	move.l %d3,-894(%a5)
.L4394:
	move.b 2340(%a0),%d1
	cmp.b #31,%d1
	jhi .L4395
	moveq #0,%d0
	move.b %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w 2260(%a2),%d3
	moveq #0,%d0
	move.b 2260(%a2),%d0
	addq.b #1,%d1
	and.b #31,%d1
	move.b %d1,2340(%a0)
	subq.b #1,%d2
	move.b %d2,(%a1)
	cmp.b #-1,%d0
	jeq .L4396
	cmp.b #1,%d0
	jls .L4398
	move.b %d3,%d4
	subq.b #2,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4401(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4401:
	.word .L4405-.L4401
	.word .L4404-.L4401
	.word .L4398-.L4401
	.word .L4403-.L4401
	.word .L4402-.L4401
	.word .L4400-.L4401
.L4398:
	move.w %d3,504(%a6)
.L4411:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4394
.L4396:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -910(%a5)
	jeq .L4391
	tst.b -909(%a5)
	jeq .L4544
.L4393:
.L4391:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4402:
	btst #0,502(%a6)
	jeq .L4411
	cmp.b 503(%a6),%d3
	jne .L4411
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4394
	jra .L4396
.L4403:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4413
	tst.b %d0
	jne .L4545
.L4495:
	moveq #0,%d0
.L4478:
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
.L4562:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4394
	jra .L4396
.L4404:
	move.l 534(%a6),%d2
	moveq #0,%d3
	move.b %d4,%d3
	cmp.b #-1,%d4
	jne .L4546
	move.b #1,-909(%a5)
.L4409:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4559:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4394
	jra .L4396
.L4405:
	cmp.w #2,222(%a6)
	jeq .L4418
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4547
.L4418:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4408
	cmp.b 498(%a6),%d4
	jne .L4408
.L4419:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4413
	tst.b %d0
	jne .L4548
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4473
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4475
.L4494:
	moveq #0,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4564:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4394
	jra .L4396
.L4400:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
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
	move.b 2341(%a0),%d2
	jne .L4394
	jra .L4396
.L4408:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_CshLAcUJGhRMX_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),-890(%a5)
	move.w %d4,%d0
	lsl.w #8,%d0
	or.w #255,%d0
	move.w %d0,-912(%a5)
	moveq #0,%d3
	move.b %d4,%d3
	move.l %d3,-920(%a5)
	lea (16,%sp),%sp
	move.b %d4,-899(%a5)
.L4420:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -920(%a5),-(%sp)
	pea 6.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -828(%a5)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need
	move.l -828(%a5),-936(%a5)
	lea (24,%sp),%sp
	jeq .L4549
	move.l -824(%a5),-924(%a5)
	moveq #1,%d0
	cmp.l -924(%a5),%d0
	jcc .L4473
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4255,%d0
	jls .L4425
	move.l -936(%a5),%a2
	moveq #0,%d0
	move.b (%a2),%d0
	lsl.l #8,%d0
	or.b 1(%a2),%d0
	move.l 578(%a6),-932(%a5)
	move.l %d1,%a1
	lea (4256,%a1),%a1
	move.l %a1,586(%a6)
	tst.l -932(%a5)
	jeq .L4425
	and.l #65535,%d0
	move.l %d0,-928(%a5)
	add.l -932(%a5),%d1
	move.l %d1,-908(%a5)
	move.l %d1,%a2
	clr.l 1200(%a2)
	clr.l 2404(%a2)
	clr.l 3608(%a2)
	clr.l 4252(%a2)
	moveq #15,%d1
	add.l %d0,%d1
	move.l %d1,%d0
	lsr.l #3,%d0
	and.l #16382,%d0
	move.l %d0,-916(%a5)
	move.w -914(%a5),%d0
	mulu.w #900,%d0
	sub.l %a1,%a0
	cmp.l %d0,%a0
	jcs .L4425
	move.l 578(%a6),%a4
	add.l %a1,%d0
	move.l %d0,586(%a6)
	cmp.w #0,%a4
	jeq .L4425
	lsr.l #4,%d1
	move.w %d1,%d7
	mulu.w #1800,%d7
	add.l #1808,%d7
	move.l 582(%a6),%a0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l %d7,%d2
	jcs .L4425
	move.l %d0,%d6
	add.l %d7,%d6
	move.l %a0,%d2
	sub.l %d6,%d2
	cmp.l %d7,%d2
	jcs .L4550
	add.l %d6,%d7
	move.l %a0,%d2
	sub.l %d7,%d2
	cmp.l #4319,%d2
	jls .L4551
	move.l %d7,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1151,%d2
	jls .L4552
	move.l %d7,%d3
	add.l #5472,%d3
	sub.l %d3,%a0
	cmp.w #28671,%a0
	jhi .L4483
	cmp.w #24575,%a0
	jhi .L4484
	cmp.w #20479,%a0
	jhi .L4485
	cmp.w #16383,%a0
	jhi .L4486
	cmp.w #12287,%a0
	jhi .L4487
	cmp.w #8191,%a0
	jls .L4553
	move.l #8192,%d5
	move.w #13664,%a0
.L4434:
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d6.l),%a1
	move.l %a1,%d4
	move.l %a4,%d6
	add.l %d7,%d6
	lea (%a4,%a2.l),%a2
	add.l %a0,%d7
	move.l %d7,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	lea memset,%a3
	jsr (%a3)
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr (%a3)
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr (%a3)
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr (%a3)
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr (%a3)
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr (%a3)
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr (%a3)
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr (%a3)
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr (%a3)
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr (%a3)
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr (%a3)
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr (%a3)
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr (%a3)
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr (%a3)
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr (%a3)
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr (%a3)
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr (%a3)
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr (%a3)
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr (%a3)
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr (%a3)
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr (%a3)
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr (%a3)
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr (%a3)
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr (%a3)
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr (%a3)
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr (%a3)
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr (%a3)
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr (%a3)
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr (%a3)
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr (%a3)
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr (%a3)
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr (%a3)
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d3,%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%a1
.L4435:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4435
	move.b -899(%a5),-2(%a5)
	move.l -936(%a5),-148(%a5)
	move.l -924(%a5),-144(%a5)
	moveq #1,%d3
	move.l %d3,-140(%a5)
	clr.l -136(%a5)
	move.w #257,-256(%a5)
	move.b %d1,-254(%a5)
	clr.w %d0
	swap %d0
	move.b %d0,-253(%a5)
	move.w %a2,-252(%a5)
	move.l %a4,-250(%a5)
	move.l %d5,-246(%a5)
	clr.l -242(%a5)
	clr.l -238(%a5)
	move.l %d6,-234(%a5)
	clr.l -230(%a5)
	move.l -908(%a5),-226(%a5)
	move.l -932(%a5),-222(%a5)
	move.l -928(%a5),-218(%a5)
	move.l #180,-214(%a5)
	moveq #5,%d5
	move.l %d5,-210(%a5)
	move.l %d2,-206(%a5)
	move.l %d4,-202(%a5)
	move.l -928(%a5),-198(%a5)
	move.l #180,-194(%a5)
	moveq #5,%d6
	move.l %d6,-190(%a5)
	move.l %d2,-186(%a5)
	move.l -904(%a5),-182(%a5)
	move.l -928(%a5),-178(%a5)
	move.l #180,-174(%a5)
	moveq #5,%d7
	move.l %d7,-170(%a5)
	move.l -916(%a5),-166(%a5)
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
	moveq #3,%d1
	cmp.l 562(%a6),%d1
	jcc .L4436
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),-932(%a5)
	tst.b %d0
	jne .L4554
	moveq #84,%d7
	add.l -932(%a5),%d7
	moveq #88,%d6
	add.l -932(%a5),%d6
	move.l #f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game,-898(%a5)
.L4442:
	pea 1.w
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %d6,%a0
	move.l (%a0),-(%sp)
	move.l %d7,%a1
	move.l (%a1),-(%sp)
	lea (-880,%a5),%a0
	move.l -898(%a5),%a2
	jsr (%a2)
	move.w -880(%a5),%d5
	lea (20,%sp),%sp
	jeq .L4443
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
	jcs .L4425
	move.l 578(%a6),%d0
	add.l %a0,%d1
	move.l %d1,586(%a6)
	tst.l %d0
	jeq .L4425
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
.L4443:
	move.l %a6,-(%sp)
	move.l -924(%a5),-(%sp)
	move.l -936(%a5),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCshaX9814fGzs_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	move.b %d0,-936(%a5)
	move.l -904(%a5),-770(%a5)
	move.l -928(%a5),-766(%a5)
	move.l #180,-762(%a5)
	moveq #5,%d1
	move.l %d1,-758(%a5)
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
	seq %d3
	move.b %d3,-916(%a5)
	moveq #0,%d1
	moveq #1,%d3
	moveq #1,%d2
	move.l %d2,-932(%a5)
	moveq #0,%d0
	move.l -932(%a5),-908(%a5)
	cmp.w #2,%d3
	jeq .L4446
.L4558:
	muls.w #22,%d0
	lea (-772,%a5),%a1
	lea (%a1,%d0.l),%a0
	move.l 2(%a0),-924(%a5)
	move.l 10(%a0),%d6
	move.l 14(%a0),-932(%a5)
	move.l 18(%a0),%d4
	move.l %d1,%d7
	addq.l #1,%d7
	move.l %d7,-684(%a5)
	move.l 534(%a6),%a2
	move.l 530(%a6),%a3
	tst.l %d1
	jeq .L4447
	move.b -916(%a5),%d3
	neg.b %d3
.L4448:
	moveq #0,%d2
	move.b %d3,%d2
	move.l %d2,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %a2,-(%sp)
	lea (-874,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553
	lea (16,%sp),%sp
	btst #0,-873(%a5)
	jeq .L4489
	move.l -872(%a5),-928(%a5)
	lea __mulsi3,%a4
	move.l -932(%a5),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	addq.l #4,%sp
	move.l %d4,(%sp)
	move.l %d0,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%d6
	move.l -928(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -798(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -794(%a5),%d4
	lea (16,%sp),%sp
	cmp.l %d6,%d4
	jhi .L4490
	move.l %d2,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -844(%a5)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need
	move.l -844(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4555
	move.l -840(%a5),%d1
	btst #0,-784(%a5)
	jne .L4556
	cmp.l %d4,%d1
	jne .L4457
	move.l %d4,-(%sp)
	move.l %d0,-(%sp)
	move.l -924(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4458:
	moveq #3,%d0
	cmp.l %d7,%d0
	jeq .L4557
	move.b %d3,-5(%a5,%d7.l)
	moveq #2,%d1
	cmp.l -908(%a5),%d1
	jeq .L4446
	move.w -750(%a5),%d3
	moveq #1,%d0
	move.l %d1,-908(%a5)
	tst.w %d3
	jeq .L4446
	move.l %d7,%d1
	cmp.w #2,%d3
	jne .L4558
.L4446:
	move.b -899(%a5),%d4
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
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d1
	sub.l -890(%a5),%d1
	moveq #7,%d0
	and.l %d4,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a0
	move.w %d1,184(%a0)
	lea (24,%sp),%sp
	jra .L4419
.L4546:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-856,%a5),%a0
	lea f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-855(%a5)
	jeq .L4409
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
	or.b %d4,-909(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4559
.L4549:
	move.b -824(%a5),%d0
	move.b -823(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4423:
	cmp.b #2,%d1
	jne .L4560
.L4456:
	moveq #0,%d1
	move.b %d0,%d1
.L4449:
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4420
.L4481:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4545:
	and.l #255,%d0
	add.l #188,%d0
	add.l %a6,%d0
	lea (188,%a6),%a0
.L4479:
	cmp.b (%a0),%d4
	jeq .L4561
.L4480:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4495
	cmp.b (%a0),%d4
	jne .L4480
.L4561:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
	jra .L4562
.L4547:
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7picture,%a2
.L4417:
	cmp.b #56,%d0
	jls .L4421
	moveq #56,%d0
.L4421:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4418
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4417
	jra .L4418
.L4548:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4470:
	cmp.b 12(%a0),%d0
	jeq .L4563
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4470
	clr.w %d1
.L4472:
	move.l 352(%a6),%a0
	moveq #1,%d3
	cmp.l 356(%a6),%d3
	jcc .L4473
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4475
	cmp.w #159,%d1
	jle .L4494
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4477
	move.l %d1,%d0
.L4477:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4564
.L4483:
	move.l #28672,%d5
	move.l #34144,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d6.l),%a1
	move.l %a1,%d4
	move.l %a4,%d6
	add.l %d7,%d6
	lea (%a4,%a2.l),%a2
	add.l %a0,%d7
	move.l %d7,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	lea memset,%a3
	jsr (%a3)
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr (%a3)
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr (%a3)
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr (%a3)
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr (%a3)
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr (%a3)
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr (%a3)
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr (%a3)
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr (%a3)
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr (%a3)
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr (%a3)
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr (%a3)
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr (%a3)
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr (%a3)
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr (%a3)
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr (%a3)
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr (%a3)
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr (%a3)
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr (%a3)
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr (%a3)
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr (%a3)
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr (%a3)
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr (%a3)
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr (%a3)
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr (%a3)
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr (%a3)
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr (%a3)
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr (%a3)
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr (%a3)
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr (%a3)
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr (%a3)
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr (%a3)
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d3,%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%a1
	jra .L4435
.L4544:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4486:
	move.l #16384,%d5
	move.w #21856,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d6.l),%a1
	move.l %a1,%d4
	move.l %a4,%d6
	add.l %d7,%d6
	lea (%a4,%a2.l),%a2
	add.l %a0,%d7
	move.l %d7,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	lea memset,%a3
	jsr (%a3)
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr (%a3)
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr (%a3)
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr (%a3)
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr (%a3)
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr (%a3)
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr (%a3)
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr (%a3)
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr (%a3)
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr (%a3)
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr (%a3)
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr (%a3)
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr (%a3)
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr (%a3)
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr (%a3)
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr (%a3)
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr (%a3)
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr (%a3)
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr (%a3)
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr (%a3)
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr (%a3)
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr (%a3)
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr (%a3)
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr (%a3)
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr (%a3)
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr (%a3)
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr (%a3)
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr (%a3)
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr (%a3)
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr (%a3)
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr (%a3)
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr (%a3)
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d3,%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%a1
	jra .L4435
.L4447:
	move.b -936(%a5),%d3
	jra .L4448
.L4563:
	move.w 4(%a0),%d1
	jra .L4472
.L4554:
	cmp.b #8,%d0
	jls .L4439
	moveq #8,%d0
.L4439:
	and.l #255,%d0
	move.l %d0,-908(%a5)
	moveq #0,%d3
	move.w #84,%a3
	add.l -932(%a5),%a3
	move.w #88,%a2
	add.l -932(%a5),%a2
	move.l #f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game,-898(%a5)
	move.l -932(%a5),-940(%a5)
	move.l %a6,-932(%a5)
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game,%a6
.L4440:
	move.w -912(%a5),-812(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	moveq #0,%d0
.L4441:
	move.l %a3,%d7
	move.l %a2,%d6
	lea (%a5,%d0.l),%a0
	moveq #0,%d2
	move.b -812(%a0),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l (%a2),-(%sp)
	move.l (%a3),-(%sp)
	lea (-862,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	tst.w -862(%a5)
	jne .L4565
.L4466:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4491
.L4567:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -908(%a5),%d3
	jne .L4440
	move.l -932(%a5),%a6
	jra .L4442
.L4565:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l -932(%a5),%a2
	move.l 530(%a2),-(%sp)
	move.l -940(%a5),-(%sp)
	pea -836(%a5)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need
	move.l -836(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4566
	move.l -832(%a5),4(%a4)
	move.l %d0,(%a4)
	moveq #1,%d0
	move.l %d0,8(%a4)
	clr.l 12(%a4)
	move.l -932(%a5),%a2
	move.l 534(%a2),-940(%a5)
	move.w #84,%a3
	add.l -940(%a5),%a3
	move.l %a3,%d7
	move.w #88,%a2
	add.l -940(%a5),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4567
.L4491:
	moveq #1,%d4
	move.l %a3,%d7
	move.l %a2,%d6
	lea (%a5,%d0.l),%a0
	moveq #0,%d2
	move.b -812(%a0),%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l (%a2),-(%sp)
	move.l (%a3),-(%sp)
	lea (-862,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	tst.w -862(%a5)
	jeq .L4466
	jra .L4565
.L4556:
	clr.l -804(%a5)
	clr.b -800(%a5)
	clr.w -810(%a5)
	pea 1.w
	move.l %d4,-(%sp)
	move.l -924(%a5),-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea -810(%a5)
	lea (-868,%a5),%a0
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	cmp.w #1,-868(%a5)
	jeq .L4458
	move.b -886(%a5),-885(%a5)
	move.b -886(%a5),-900(%a5)
	moveq #3,%d0
	moveq #0,%d1
	move.b %d0,%d1
	jra .L4449
.L4484:
	move.l #24576,%d5
	move.w #30048,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d6.l),%a1
	move.l %a1,%d4
	move.l %a4,%d6
	add.l %d7,%d6
	lea (%a4,%a2.l),%a2
	add.l %a0,%d7
	move.l %d7,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	lea memset,%a3
	jsr (%a3)
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr (%a3)
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr (%a3)
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr (%a3)
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr (%a3)
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr (%a3)
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr (%a3)
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr (%a3)
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr (%a3)
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr (%a3)
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr (%a3)
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr (%a3)
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr (%a3)
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr (%a3)
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr (%a3)
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr (%a3)
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr (%a3)
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr (%a3)
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr (%a3)
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr (%a3)
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr (%a3)
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr (%a3)
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr (%a3)
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr (%a3)
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr (%a3)
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr (%a3)
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr (%a3)
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr (%a3)
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr (%a3)
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr (%a3)
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr (%a3)
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr (%a3)
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d3,%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%a1
	jra .L4435
.L4485:
	move.l #20480,%d5
	move.w #25952,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d6.l),%a1
	move.l %a1,%d4
	move.l %a4,%d6
	add.l %d7,%d6
	lea (%a4,%a2.l),%a2
	add.l %a0,%d7
	move.l %d7,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	lea memset,%a3
	jsr (%a3)
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr (%a3)
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr (%a3)
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr (%a3)
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr (%a3)
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr (%a3)
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr (%a3)
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr (%a3)
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr (%a3)
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr (%a3)
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr (%a3)
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr (%a3)
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr (%a3)
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr (%a3)
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr (%a3)
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr (%a3)
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr (%a3)
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr (%a3)
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr (%a3)
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr (%a3)
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr (%a3)
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr (%a3)
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr (%a3)
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr (%a3)
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr (%a3)
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr (%a3)
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr (%a3)
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr (%a3)
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr (%a3)
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr (%a3)
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr (%a3)
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr (%a3)
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d3,%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%a1
	jra .L4435
.L4487:
	move.l #12288,%d5
	move.w #17760,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d6.l),%a1
	move.l %a1,%d4
	move.l %a4,%d6
	add.l %d7,%d6
	lea (%a4,%a2.l),%a2
	add.l %a0,%d7
	move.l %d7,586(%a6)
	pea 28.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	lea memset,%a3
	jsr (%a3)
	move.l #1048576,28(%a2)
	clr.l 32(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 36(%a2)
	jsr (%a3)
	move.l #1048576,64(%a2)
	clr.l 68(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 72(%a2)
	jsr (%a3)
	move.l #1048576,100(%a2)
	clr.l 104(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 108(%a2)
	jsr (%a3)
	move.l #1048576,136(%a2)
	clr.l 140(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 144(%a2)
	jsr (%a3)
	move.l #1048576,172(%a2)
	clr.l 176(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 180(%a2)
	jsr (%a3)
	move.l #1048576,208(%a2)
	clr.l 212(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 216(%a2)
	jsr (%a3)
	move.l #1048576,244(%a2)
	clr.l 248(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 252(%a2)
	jsr (%a3)
	move.l #1048576,280(%a2)
	clr.l 284(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 288(%a2)
	jsr (%a3)
	move.l #1048576,316(%a2)
	clr.l 320(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 324(%a2)
	jsr (%a3)
	move.l #1048576,352(%a2)
	clr.l 356(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 360(%a2)
	jsr (%a3)
	move.l #1048576,388(%a2)
	clr.l 392(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 396(%a2)
	jsr (%a3)
	move.l #1048576,424(%a2)
	clr.l 428(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 432(%a2)
	jsr (%a3)
	move.l #1048576,460(%a2)
	clr.l 464(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 468(%a2)
	jsr (%a3)
	move.l #1048576,496(%a2)
	clr.l 500(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 504(%a2)
	jsr (%a3)
	move.l #1048576,532(%a2)
	clr.l 536(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 540(%a2)
	jsr (%a3)
	move.l #1048576,568(%a2)
	clr.l 572(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 576(%a2)
	jsr (%a3)
	move.l #1048576,604(%a2)
	clr.l 608(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 612(%a2)
	jsr (%a3)
	move.l #1048576,640(%a2)
	clr.l 644(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 648(%a2)
	jsr (%a3)
	move.l #1048576,676(%a2)
	clr.l 680(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 684(%a2)
	jsr (%a3)
	move.l #1048576,712(%a2)
	clr.l 716(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 720(%a2)
	jsr (%a3)
	move.l #1048576,748(%a2)
	clr.l 752(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 756(%a2)
	jsr (%a3)
	move.l #1048576,784(%a2)
	clr.l 788(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 792(%a2)
	jsr (%a3)
	move.l #1048576,820(%a2)
	clr.l 824(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 828(%a2)
	jsr (%a3)
	move.l #1048576,856(%a2)
	clr.l 860(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 864(%a2)
	jsr (%a3)
	move.l #1048576,892(%a2)
	clr.l 896(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 900(%a2)
	jsr (%a3)
	move.l #1048576,928(%a2)
	clr.l 932(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 936(%a2)
	jsr (%a3)
	move.l #1048576,964(%a2)
	clr.l 968(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 972(%a2)
	jsr (%a3)
	move.l #1048576,1000(%a2)
	clr.l 1004(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1008(%a2)
	jsr (%a3)
	move.l #1048576,1036(%a2)
	clr.l 1040(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1044(%a2)
	jsr (%a3)
	move.l #1048576,1072(%a2)
	clr.l 1076(%a2)
	lea (36,%sp),%sp
	pea 28.w
	clr.l -(%sp)
	pea 1080(%a2)
	jsr (%a3)
	move.l #1048576,1108(%a2)
	clr.l 1112(%a2)
	pea 28.w
	clr.l -(%sp)
	pea 1116(%a2)
	jsr (%a3)
	move.l #1048576,1144(%a2)
	clr.l 1148(%a2)
	add.l %d3,%a4
	move.l %a2,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %a2,%d0
	and.l #16777215,%d0
	lea (-680,%a5),%a0
	lea (24,%sp),%sp
	move.l -894(%a5),%a1
	jra .L4435
.L4425:
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4566:
	move.l %a2,%a6
	move.b -832(%a5),%d0
	move.b -831(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4456
.L4560:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -900(%a5),%d2
	or.w %d0,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4555:
	move.b -840(%a5),%d0
	jne .L4534
	lea f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4step_llvm_3359195370253076553,%a4
.L4451:
	tst.w (%a2)
	jeq .L4568
	pea 1.w
	pea 11264.w
	move.l 24(%a3),-(%sp)
	move.l %a2,-(%sp)
	lea (-884,%a5),%a0
	jsr (%a4)
	move.b -884(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4451
	move.b -883(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4456
	jra .L4560
.L4568:
	move.b #1,360(%a2)
	move.l 24(%a3),%d2
	clr.l -(%sp)
	move.l -924(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea 6(%a2)
	lea (-882,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCshaX9814fGzs_10amiga_game
	move.b -882(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4536
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCshaX9814fGzs_10amiga_game,%a3
.L4460:
	pea 1.w
	pea 11264.w
	move.l %d2,-(%sp)
	pea 6(%a2)
	jsr (%a3)
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4463
	btst #0,%d0
	jeq .L4460
	jra .L4458
.L4463:
	move.b %d0,-900(%a5)
	and.l #65535,%d1
	move.b %d0,-885(%a5)
	move.b %d0,-886(%a5)
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4420
.L4550:
	move.l %d6,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4552:
	move.l %a2,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4551:
	move.l %d7,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4490:
	move.b -885(%a5),-900(%a5)
	moveq #3,%d1
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4420
.L4489:
	move.w #256,%d2
.L4427:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4553:
	move.l %d3,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4534:
	move.b -839(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4456
	jra .L4560
.L4536:
	move.b -881(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4456
	jra .L4560
.L4557:
	pea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4436:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4457:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
.L4395:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4413:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4475:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4473:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news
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
	jeq .L4570
	cmp.l %d1,%d0
	jcc .L4882
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4572:
	cmp.l %d1,%a0
	jcs .L4575
.L4891:
	clr.b %d2
.L4576:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4584
.L4583:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4585:
	move.b (%a2,%a1.l),(%a0)
.L4582:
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
	jcc .L4586
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L4883
	tst.b %d0
	jeq .L4646
	and.l #255,%d0
	mulu.w #74,%d0
	lea 16(%a3,%d0.l),%a2
	move.l %a2,-28(%a5)
	move.w #16,%a2
	add.l %d6,%a2
	move.l %a5,%d3
	subq.l #4,%d3
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a4
	move.l %a5,%d7
	subq.l #8,%d7
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l %d6,-20(%a5)
	move.l 12(%a5),-32(%a5)
.L4592:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4593
	cmp.l %a0,%d0
	jcc .L4884
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
.L4856:
	cmp.l %a0,%d1
	jcc .L4600
.L4598:
	move.b (%a1,%d1.l),71(%a2)
.L4599:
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
	jeq .L4604
.L4893:
	cmp.l %d1,%d0
	jcc .L4857
	move.b (%a0,%d0.l),72(%a2)
.L4608:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4606:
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
	jeq .L4609
	cmp.l %a0,%d0
	jcc .L4858
	move.b (%a1,%d0.l),%d1
.L4613:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4611:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4614
	move.w #2,(%a2)
.L4615:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4633
	cmp.l %a0,%d0
	jcc .L4859
	move.b (%a1,%d0.l),%d1
.L4637:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4635:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4638
	move.b #2,59(%a2)
.L4639:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4592
.L4910:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4646:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L4885
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4647
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d3
	add.l #1744,%d3
	and.l #255,%d0
	add.l #1679,%d0
	move.l %d0,%d2
	add.l %d6,%d2
	move.l 12(%a5),-32(%a5)
.L4650:
	move.l -32(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%d1
	move.l 10(%a3),%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4886
	cmp.l %d1,%d0
	jcc .L4873
	move.b (%a0,%d0.l),(%a2)
.L4775:
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
.L4773:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jeq .L4887
.L4849:
.L4649:
	addq.l #1,%a2
	cmp.l %a2,%d3
	jne .L4650
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4570:
	cmp.l %d1,%d0
	jcc .L4888
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4572
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L4889
.L4577:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L4890
	cmp.l %a0,%a1
	jcs .L4583
.L4584:
	clr.b %d2
	jra .L4582
.L4888:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4577
.L4889:
	cmp.l %a1,%d1
	jls .L4584
	clr.b %d2
.L4581:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4582
.L4882:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L4891
.L4575:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4583
	jra .L4584
.L4593:
	cmp.l %a0,%d0
	jcc .L4892
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L4856
	cmp.l %a0,%d1
	jcs .L4603
.L4600:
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
	jne .L4893
.L4604:
	cmp.l %d1,%d0
	jcc .L4857
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4606
.L4873:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jne .L4849
.L4887:
	move.l %a6,12(%a5)
.L4647:
	pea 32.w
	move.l %d6,%a6
	pea 2248(%a6)
	move.l 12(%a5),-(%sp)
	move.l #f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count,%d2
	move.l %d2,%a0
	jsr (%a0)
	move.b 2248(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #32,%d0
	jhi .L4894
	tst.b %d0
	jeq .L4654
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4895
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4655:
	cmp.l %a0,%d1
	jls .L4896
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4655
.L4861:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
.L4654:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d0
	cmp.b #64,%d0
	jhi .L4665
	tst.b %d0
	jeq .L4670
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a2,%d4
	add.l %d0,%d4
	move.l %a5,%d3
	subq.l #4,%d3
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4669:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d3,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4669
	move.l -32(%a5),12(%a5)
.L4670:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L4897
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L4898
	tst.b %d0
	jeq .L4673
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4899
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4674:
	cmp.l %a0,%d1
	jls .L4900
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4674
.L4862:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4673:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L4901
	move.l 16(%a5),%a2
	moveq #0,%d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4685
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4902
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4686:
	cmp.l %a0,%d1
	jls .L4903
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4686
.L4863:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4685:
	move.l %d6,%a0
	pea 2192(%a0)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	jsr (%a3)
	move.l %d6,%a2
	lea (896,%a2),%a2
	move.l %d6,%d7
	add.l #1776,%d7
	addq.l #8,%sp
	move.l %d6,-32(%a5)
	move.l 12(%a5),-20(%a5)
	move.l %a3,%d4
.L4696:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a1
	jsr (%a1)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4697
.L4762:
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4696
.L4918:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L4904
	cmp.l %a0,%d0
	jcc .L4864
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4704:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4702:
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
	move.w (%a2),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jeq .L4705
.L4923:
	cmp.l %a0,%d0
	jcc .L4905
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L4865
.L4710:
	move.b (%a1,%d1.l),%d3
.L4711:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jne .L4715
.L4920:
	move.l %d6,%a0
	clr.w (%a0)
.L4716:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L4906
	tst.b %d0
	jeq .L4720
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4907
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4721:
	cmp.l %a0,%d1
	jls .L4908
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4721
.L4867:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4720:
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
	jhi .L4731
	tst.b %d3
	jeq .L4746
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
.L4735:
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
	jeq .L4736
	cmp.l %d1,%d0
	jcc .L4868
	move.b (%a0,%d0.l),(%a3)
.L4740:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4738:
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
	jeq .L4741
	cmp.l %d1,%d0
	jcc .L4869
	move.b (%a0,%d0.l),(%a6)
.L4745:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4743:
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
	jne .L4735
.L4922:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4746:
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
	jeq .L4909
	cmp.l %a0,%d1
	jcs .L4747
	clr.b %d0
	clr.b %d2
.L4748:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4886:
	cmp.l %d1,%d0
	jcc .L4873
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
	jra .L4773
.L4892:
	cmp.l %a0,%d1
	jcc .L4600
	clr.b %d2
.L4603:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4599
.L4638:
	lea (46,%a2),%a0
	moveq #59,%d2
	add.l %a2,%d2
	cmp.b #2,%d4
	jeq .L4825
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4640:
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
	jeq .L4641
	cmp.l %d1,%d0
	jcc .L4860
	move.b (%a0,%d0.l),58(%a2)
.L4645:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4643:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
.L4915:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4592
	jra .L4910
.L4859:
	clr.b %d2
	jra .L4635
.L4633:
	cmp.l %a0,%d0
	jcc .L4859
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	jra .L4635
.L4614:
	cmp.w #2,%d2
	jeq .L4911
.L4616:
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
	jeq .L4617
.L4913:
	cmp.l %d1,%d0
	jcc .L4912
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4623
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4624:
	move.b (%a0,%a1.l),18(%a2)
.L4628:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4632
	move.b (%a0,%a1.l),19(%a2)
.L4631:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	jra .L4615
.L4911:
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
	jne .L4913
.L4617:
	cmp.l %d1,%d0
	jcc .L4914
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4626
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4627:
	move.b 18(%a2),(%a0,%a1.l)
.L4629:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4632
	move.b 19(%a2),(%a0,%a1.l)
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	jra .L4615
.L4858:
	clr.b %d4
	jra .L4611
.L4609:
	cmp.l %a0,%d0
	jcc .L4858
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4611
.L4857:
	clr.b %d1
	jra .L4606
.L4632:
	clr.b %d2
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	jra .L4615
.L4860:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	jra .L4915
.L4641:
	cmp.l %d1,%d0
	jcc .L4860
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4643
.L4884:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4600
	clr.b %d2
	move.b (%a1,%d1.l),71(%a2)
	jra .L4599
.L4697:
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
	jeq .L4916
	cmp.l %a0,%d0
	jcc .L4917
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
.L4871:
	cmp.l %a0,%d1
	jcc .L4757
.L4755:
	move.b (%a1,%d1.l),8(%a2)
.L4756:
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
	jhi .L4761
	tst.b %d0
	jeq .L4762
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
	move.l %d4,-24(%a5)
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,%a2
.L4764:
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
	jeq .L4765
	cmp.l %d1,%d0
	jcc .L4872
	move.b (%a1,%d0.l),(%a3)
.L4769:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4767:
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
	jne .L4764
.L4921:
	move.l %d7,%a2
	move.l -28(%a5),%d7
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4696
	jra .L4918
.L4916:
	cmp.l %a0,%d0
	jcc .L4919
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L4871
	cmp.l %a0,%d1
	jcs .L4760
.L4757:
	clr.b %d3
	jra .L4756
.L4905:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4787
.L4865:
	move.b %d4,%d3
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jeq .L4920
.L4715:
	btst #0,%d4
	jeq .L4717
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4718:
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
	jra .L4716
.L4872:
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
	jne .L4764
	jra .L4921
.L4765:
	cmp.l %d1,%d0
	jcc .L4872
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4767
.L4869:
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
	jne .L4735
	jra .L4922
.L4741:
	cmp.l %d1,%d0
	jcc .L4869
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4743
.L4868:
	clr.b %d1
	jra .L4738
.L4736:
	cmp.l %d1,%d0
	jcc .L4868
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4738
.L4919:
	cmp.l %a0,%d1
	jcc .L4757
	clr.b %d3
.L4760:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4756
.L4903:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4852
	clr.b %d3
	jra .L4686
.L4896:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4850
	clr.b %d3
	jra .L4655
.L4900:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4851
	clr.b %d3
	jra .L4674
.L4908:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4853
	clr.b %d3
	jra .L4721
.L4917:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4757
	clr.b %d3
	move.b (%a1,%d1.l),8(%a2)
	jra .L4756
.L4626:
	clr.b %d2
	jra .L4629
.L4914:
	cmp.l %d1,%a1
	jcc .L4626
	clr.b %d2
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4629
.L4912:
	cmp.l %d1,%a1
	jcc .L4623
	clr.b %d2
	move.b (%a0,%a1.l),18(%a2)
	jra .L4628
.L4623:
	clr.b %d2
	jra .L4628
.L4864:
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
	move.w (%a2),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jne .L4923
.L4705:
	cmp.l %a0,%d0
	jcc .L4924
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
	jeq .L4925
	cmp.l %a0,%d1
	jcs .L4710
.L4866:
	clr.b %d5
	jra .L4711
.L4904:
	cmp.l %a0,%d0
	jcc .L4864
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4702
.L4909:
	cmp.l %a0,%d1
	jcs .L4749
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4825:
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
	jra .L4640
.L4747:
	move.b (%a1,%d1.l),2251(%a6)
.L4750:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L4926:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4851:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4673
.L4749:
	move.b 2251(%a6),(%a1,%d1.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L4926
.L4717:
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
	jra .L4716
.L4852:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4685
.L4850:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
	jra .L4654
.L4853:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4720
.L4924:
	move.w (%a6),%d4
	move.b %d4,%d3
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4711
.L4714:
	move.b %d3,(%a1,%d1.l)
	jra .L4711
.L4787:
	clr.b %d5
	move.b (%a1,%d1.l),%d3
	jra .L4711
.L4925:
	cmp.l %a0,%d1
	jcc .L4866
	move.b %d3,(%a1,%d1.l)
	jra .L4711
.L4890:
	cmp.l %a0,%a1
	jcc .L4584
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4582
.L4907:
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4722:
	cmp.l %a0,%d1
	jls .L4927
.L4725:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4867
	cmp.l %a0,%d1
	jhi .L4725
.L4927:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4853
	clr.b %d3
	jra .L4722
.L4895:
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4656:
	cmp.l %a0,%d1
	jls .L4928
.L4659:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4861
	cmp.l %a0,%d1
	jhi .L4659
.L4928:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4850
	clr.b %d3
	jra .L4656
.L4902:
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4687:
	cmp.l %a0,%d1
	jls .L4929
.L4690:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4863
	cmp.l %a0,%d1
	jhi .L4690
.L4929:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4852
	clr.b %d3
	jra .L4687
.L4899:
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4675:
	cmp.l %a0,%d1
	jls .L4930
.L4678:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4862
	cmp.l %a0,%d1
	jhi .L4678
.L4930:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4851
	clr.b %d3
	jra .L4675
.L4731:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4761:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4906:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4586:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4883:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4665:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4897:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4898:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4901:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4885:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4894:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-112
	movem.l #8242,-(%sp)
.L4932:
	move.l 8(%a5),%a0
	btst #0,834(%a0)
	jeq .L4933
	btst #0,185(%a0)
	jeq .L4934
.L4933:
	move.l 8(%a5),%a0
	moveq #-1,%d0
	move.l %d0,818(%a0)
	clr.l 814(%a0)
	moveq #11,%d1
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_10,%a0
	move.w #2,%a6
	moveq #0,%d0
	add.l %a0,%d1
.L4939:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L4940
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4940:
	cmp.l %d1,%a0
	jne .L4939
.L4941:
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a6,%d2
	jeq .L4931
	move.w #1,%a6
	add.l %a0,%d1
	jra .L4939
.L4934:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4disk
	clr.l -(%sp)
	move.l 8(%a5),%a1
	move.l 530(%a1),%a0
	move.l 24(%a0),-(%sp)
	move.l 534(%a1),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5017
.L4936:
	move.l 8(%a5),%a0
	move.l 554(%a0),%a3
	move.l %a0,%a1
	move.l 530(%a0),%a0
	move.l 24(%a0),%a2
	move.l %a2,-(%sp)
	pea 542(%a1)
	pea -58(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	move.w -58(%a5),-108(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-108(%a5)
	jeq .L5018
.L5014:
	move.l -56(%a5),-102(%a5)
	move.l -52(%a5),-106(%a5)
	cmp.w #0,%a2
	jeq .L4948
	move.w #15,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d0
	move.l %d0,-68(%a5)
	lea (-68,%a5),%a0
	move.l %a2,%a1
	move.l -68(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-72(%a5)
	lea (-72,%a5),%a0
	move.l %a2,%a1
	move.l -72(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4948
	tst.l 32(%a2)
	jne .L4949
.L4948:
	move.w -108(%a5),%d2
	btst #0,%d2
	jne .L4946
	moveq #1,%d2
	move.l %d2,-92(%a5)
	clr.l -98(%a5)
.L4947:
	move.l 8(%a5),%a0
	move.l 546(%a0),-106(%a5)
	moveq #31,%d0
	cmp.l -106(%a5),%d0
	jcc .L5019
	move.l 8(%a5),%a0
	move.l 542(%a0),%a6
	clr.l -38(%a5)
	move.b #1,-34(%a5)
	clr.w -48(%a5)
	lea (32,%a6),%a1
	move.l %a1,-46(%a5)
	moveq #-32,%d0
	add.l -106(%a5),%d0
	move.l %d0,-42(%a5)
	move.l 2328(%a3),-(%sp)
	move.l 2324(%a3),-(%sp)
	pea -48(%a5)
	move.l %a3,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L4975
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5020
.L4952:
	lea (32,%a0),%a1
	cmp.l -106(%a5),%a1
	jhi .L5021
	tst.l %d0
	jeq .L4975
	move.w %a0,-94(%a5)
	lea (32,%a6),%a3
	add.l %a6,%a1
	move.l %a1,-102(%a5)
	move.l #-2128831035,-110(%a5)
.L4954:
	move.b (%a3),%d0
	addq.l #1,%a3
	and.l #255,%d0
	move.l #16777619,-(%sp)
	move.l -110(%a5),%d2
	eor.l %d0,%d2
	move.l %d2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-110(%a5)
	cmp.l -102(%a5),%a3
	jne .L4954
.L4951:
	move.l 8(%a5),%a0
	move.l 550(%a0),%a3
	pea 24.w
	clr.l -(%sp)
	pea 8(%a6)
	jsr memset
	move.b #83,(%a6)
	move.b #65,1(%a6)
	move.b #86,2(%a6)
	move.b #69,3(%a6)
	clr.b 4(%a6)
	move.b #3,5(%a6)
	move.w -94(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a6)
	move.b -93(%a5),7(%a6)
	moveq #8,%d0
	move.l %d0,-24(%a5)
	move.l %a3,-20(%a5)
	moveq #12,%d1
	move.l %d1,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d2
	move.l %d2,-8(%a5)
	move.l -110(%a5),-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
.L4955:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -106(%a5),%d1
	jhi .L4977
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L4977
	move.l 4(%a0),%d1
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	move.b %d2,(%a6,%d0.l)
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	move.b %d2,1(%a6,%d0.l)
	move.l %d1,%d2
	lsr.l #8,%d2
	move.b %d2,2(%a6,%d0.l)
	move.b %d1,3(%a6,%d0.l)
	addq.l #8,%a0
	cmp.l %a5,%a0
	jne .L4955
	cmp.w #0,%a2
	jeq .L4958
	move.w #3,28(%a2)
	clr.b 30(%a2)
	move.l -98(%a5),%d0
	add.l %d0,%d0
	add.l -98(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l -98(%a5),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	add.l #889856,%d0
	move.l %d0,44(%a2)
	move.l %a6,40(%a2)
	move.l -106(%a5),36(%a2)
	moveq #4,%d1
	move.l %d1,-76(%a5)
	lea (-76,%a5),%a0
	move.l %a2,%a1
	move.l -76(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d2
	move.l %d2,-80(%a5)
	lea (-80,%a5),%a0
	move.l %a2,%a1
	move.l -80(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4949
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L4958
	tst.l %d1
	jne .L4964
	move.w #4,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d2
	move.l %d2,-84(%a5)
	lea (-84,%a5),%a0
	move.l %a2,%a1
	move.l -84(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-88(%a5)
	lea (-88,%a5),%a0
	move.l %a2,%a1
	move.l -88(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4949
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L4958
	tst.l %d1
	jne .L4964
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk6forget
	move.l -98(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l 8(%a5),%a0
	pea 542(%a0)
	pea -64(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	move.w -64(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L5022
	btst #0,%d0
	jeq .L4964
	move.l -92(%a5),%d2
	cmp.l -62(%a5),%d2
	jne .L4964
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
.L4943:
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_9,%a0
	moveq #0,%d0
.L4971:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4972
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4972:
	addq.l #1,%a0
	cmp.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_9+6,%a0
	jne .L4971
.L4973:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
.L4942:
.L4931:
	movem.l -128(%a5),#19460
	unlk %a5
	rts
.L5017:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a0
	move.l 554(%a0),%a3
	move.l %a0,%a1
	move.l 530(%a0),%a0
	move.l 24(%a0),%a2
	move.l %a2,-(%sp)
	pea 542(%a1)
	pea -58(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCshaX9814fGzs_10amiga_game_llvm_3359195370253076553
	move.w -58(%a5),-108(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-108(%a5)
	jne .L5014
	jra .L5018
.L4975:
	clr.w -94(%a5)
	move.l #-2128831035,-110(%a5)
	move.l 8(%a5),%a0
	move.l 550(%a0),%a3
	pea 24.w
	clr.l -(%sp)
	pea 8(%a6)
	jsr memset
	move.b #83,(%a6)
	move.b #65,1(%a6)
	move.b #86,2(%a6)
	move.b #69,3(%a6)
	clr.b 4(%a6)
	move.b #3,5(%a6)
	move.w -94(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a6)
	move.b -93(%a5),7(%a6)
	moveq #8,%d0
	move.l %d0,-24(%a5)
	move.l %a3,-20(%a5)
	moveq #12,%d1
	move.l %d1,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d2
	move.l %d2,-8(%a5)
	move.l -110(%a5),-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
	jra .L4955
.L4946:
	moveq #1,%d2
	sub.l -102(%a5),%d2
	move.l %d2,-98(%a5)
	move.l -106(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-92(%a5)
	jra .L4947
.L5018:
	move.b -56(%a5),%d0
	move.w %d0,%a3
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	move.w %a3,%d1
	cmp.b #-1,%d1
	jeq .L4943
	moveq #0,%d0
	move.b %d1,%d0
	lsl.l #3,%d0
	move.l %d0,%a3
	add.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51,%a3
.L4944:
	move.l (%a3),%a6
	move.l 4(%a3),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #11,%d1
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_10,%a0
	moveq #0,%d0
.L4967:
	tst.l %d1
	jne .L5023
.L4968:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L4973
.L4976:
	move.w #1,%a2
	move.l %a3,%d1
	move.l %a6,%a0
	jeq .L4968
	jra .L5023
.L5020:
	move.w #5600,%a0
	jra .L4952
.L5023:
	add.l %a0,%d1
.L4969:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L4970
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4970:
	cmp.l %d1,%a0
	jne .L4969
	moveq #1,%d1
	cmp.l %a2,%d1
	jne .L4976
	jra .L4973
.L4949:
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51+8,%a3
.L4963:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
.L5024:
	move.l (%a3),%a6
	move.l 4(%a3),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #11,%d1
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_10,%a0
	moveq #0,%d0
	jra .L4967
.L4964:
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51+24,%a3
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	jra .L5024
.L4958:
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51,%a3
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	jra .L5024
.L5022:
	moveq #0,%d0
	move.b -62(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a3
	add.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51,%a3
	move.l %a2,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk5motor
	addq.l #4,%sp
	jra .L5024
.L5019:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4977:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_34_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5021:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_35_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-768
	movem.l #16186,-(%sp)
.L5026:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5174
.L5027:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d4
	move.l 8(%a5),%a3
	cmp.w 518(%a3),%d2
	jne .L5029
	cmp.w 520(%a3),%d3
	jeq .L5175
.L5029:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d5,%a0
	move.l 8(%a5),%a3
	move.b 838(%a3),%d5
	subq.b #4,%d5
	cmp.b #2,%d5
	jhi .L5036
	moveq #3,%d5
	cmp.l %d1,%d5
	jne .L5036
	moveq #0,%d1
.L5036:
	move.l 8(%a5),%a3
	move.b %d1,516(%a3)
	move.w %a0,%d1
	move.b %d1,517(%a3)
	move.w %d2,518(%a3)
	move.w %d3,520(%a3)
	move.w 598(%a3),522(%a3)
	moveq #10,%d2
	add.l %d4,%d2
	move.l %d2,524(%a3)
	move.w %d0,528(%a3)
.L5030:
	move.l 8(%a5),%a3
	move.b 148(%a3),%d0
	cmp.b #3,%d0
	jhi .L5032
	tst.b %d0
	jeq .L5121
	move.l 8(%a5),%a3
	tst.b 838(%a3)
	jne .L5121
	move.b 632(%a3),%d2
	cmp.b #16,%d2
	jhi .L5032
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5034
.L5121:
	moveq #1,%d2
.L5034:
	move.l 8(%a5),%a3
	moveq #0,%d0
	move.b 516(%a3),%d0
	add.l %d0,%d0
	move.w .L5039(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5039:
	.word .L5042-.L5039
	.word .L5040-.L5039
	.word .L5042-.L5039
	.word .L5041-.L5039
	.word .L5040-.L5039
	.word .L5038-.L5039
	.word .L5038-.L5039
.L5174:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCshaX9814fGzs_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5027
	btst #0,%d2
	jeq .L5027
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-762(%a5)
.L5031:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5031
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5027
.L5040:
	move.l 8(%a5),%a3
	move.b 185(%a3),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5043:
.L5045:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a3
	move.b 184(%a3),%d0
	move.w %d0,%a0
	move.b 838(%a3),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jeq .L5124
.L5184:
	tst.b %d1
	jne .L5124
	move.b 632(%a3),%d0
	cmp.b #16,%d0
	jhi .L5032
	tst.b %d0
	sne %d0
	neg.b %d0
.L5046:
	move.b %d0,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.b 516(%a3),%d3
	move.b 517(%a3),%d4
	move.l (%a2),%a3
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jeq .L5176
.L5047:
	tst.b %d1
	jeq .L5048
.L5180:
	cmp.b #8,%d1
	jne .L5049
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5177
	move.l 36(%a0),%a1
	moveq #0,%d0
	move.b 2(%a1),%d0
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_21,-420(%a5)
	moveq #18,%d2
	move.l %d2,-416(%a5)
	move.l %d0,-412(%a5)
	move.b #3,-422(%a5)
	and.l #255,%d4
	move.l %d4,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -422(%a5)
	move.l %a0,-(%sp)
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5055:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d4
	addq.l #4,%sp
	cmp.b #3,%d4
	jhi .L5032
	move.b 186(%a2),%d3
	move.w 598(%a2),-758(%a5)
	move.w 518(%a2),-750(%a5)
	move.w 520(%a2),%a3
	move.b 184(%a2),-767(%a5)
	move.b -767(%a5),%d5
	add.b %d5,%d5
	tst.b %d4
	sne %d4
	neg.b %d4
	move.l 554(%a2),%a6
	btst #0,2244(%a6)
	jeq .L5091
.L5093:
	clr.w %d2
.L5092:
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jne .L5128
.L5182:
	tst.b 221(%a2)
	sne %d1
	ext.w %d1
	neg.w %d1
	lsl.w #3,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-768(%a5)
	move.b -768(%a5),%d0
	lsl.b #4,%d0
	or.b %d5,%d0
	or.b %d4,%d0
	and.w #255,%d0
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d1
	move.w %d1,%a0
	move.b 632(%a2),%d2
	tst.b %d1
	jne .L5097
.L5183:
	cmp.b #16,%d2
	jhi .L5032
	tst.b %d2
	jeq .L5129
	or.w #32,%d0
	sub.l %a4,%a4
.L5099:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),-762(%a5)
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,-766(%a5)
	btst #0,500(%a2)
	jeq .L5130
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5100:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5131
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5101:
	move.l 8(%a5),%a1
	move.b 220(%a1),%d1
	cmp.b #32,%d1
	jhi .L5032
	move.b 70(%a1),%d5
	cmp.b #4,%d5
	jhi .L5032
	moveq #9,%d4
	move.l %d4,-240(%a5)
	move.w %d3,-236(%a5)
	moveq #10,%d6
	move.l %d6,-234(%a5)
	move.w -758(%a5),-230(%a5)
	moveq #11,%d7
	move.l %d7,-228(%a5)
	move.w -750(%a5),-224(%a5)
	moveq #12,%d3
	move.l %d3,-222(%a5)
	move.w %a3,-218(%a5)
	moveq #13,%d4
	move.l %d4,-216(%a5)
	move.w %d0,-212(%a5)
	moveq #14,%d6
	move.l %d6,-210(%a5)
	move.w -762(%a5),-206(%a5)
	moveq #15,%d7
	move.l %d7,-204(%a5)
	move.w %a4,-200(%a5)
	moveq #49,%d0
	move.l %d0,-198(%a5)
	move.w -766(%a5),-194(%a5)
	moveq #56,%d3
	move.l %d3,-192(%a5)
	move.w %a6,-188(%a5)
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
	clr.w %d0
	move.b %d5,%d0
	move.w %d0,-170(%a5)
	lea (-240,%a5),%a2
	lea (-168,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5102:
	move.w 4(%a2),%d3
	move.l (%a2),%d0
	moveq #127,%d4
	cmp.l %d0,%d4
	jcc .L5103
	moveq #127,%d0
.L5103:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a1
	move.w %d3,(%a1)
	addq.l #6,%a2
	cmp.l %a3,%a2
	jne .L5102
	move.l -762(%a5),8(%a5)
	tst.b %d1
	jeq .L5107
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-762(%a5)
.L5106:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5106
	move.l -762(%a5),8(%a5)
.L5107:
	move.w %a0,%d0
	or.b %d2,%d0
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a2
	moveq #0,%d2
.L5105:
	tst.b %d0
	jne .L5178
	move.l 8(%a5),-762(%a5)
.L5108:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5108
.L5170:
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d4
	cmp.b #4,%d4
	jhi .L5032
	tst.b %d4
	jeq .L5112
	addq.l #6,%a2
	and.l #255,%d4
	lsl.l #4,%d4
	add.l %a2,%d4
	move.l #g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5113:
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
.L5114:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5114
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d4
	jne .L5113
	move.l -762(%a5),8(%a5)
.L5112:
	move.w g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+16,%d0
	and.w #31,%d0
	jne .L5115
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	move.l %d0,-734(%a5)
	moveq #12,%d1
	add.l %d0,%d1
	move.l %d1,-730(%a5)
	moveq #100,%d1
	moveq #0,%d0
	move.l %a2,-762(%a5)
.L5116:
	move.l %d0,%d4
	addq.l #4,%d4
	lea (%a5,%d0.l),%a0
	move.l -734(%a0),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d3
	sub.l 8(%a0),%d3
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5117:
	move.l %d3,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d0
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d1,%a0
	moveq #127,%d6
	cmp.l %d1,%d6
	jcc .L5118
	move.w #127,%a0
.L5118:
	move.w %a0,%a0
	add.l %a0,%a0
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a0
	move.w %d5,(%a0)
	move.w %d0,%d5
	move.l %d1,%d0
	addq.l #1,%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5119
	moveq #127,%d0
.L5119:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a0
	move.w %d5,(%a0)
	addq.l #2,%d1
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5179
	moveq #2,%d2
	jra .L5117
.L5176:
	move.l (%a2),%d0
	moveq #100,%d5
	add.l %d0,%d5
	move.l %d5,818(%a1)
	tst.b %d1
	jne .L5180
.L5048:
	move.l 8(%a5),%a1
	move.b 632(%a1),%d0
	cmp.b #16,%d0
	jhi .L5032
	tst.b %d0
	jne .L5049
	move.w %a0,%d0
	or.b 185(%a1),%d0
	btst #0,%d0
	jeq .L5054
	cmp.l %a3,%d2
	jhi .L5054
	move.l 8(%a5),%a3
	move.l 538(%a3),%d4
	move.l %d4,%a0
	move.b 264(%a0),%d2
	move.b #1,265(%a0)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	cmp.b #1,%d2
	jhi .L5181
	move.l 8(%a5),-762(%a5)
.L5068:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5068
.L5189:
	move.l -762(%a5),8(%a5)
	jsr (%a6)
	move.l (%a3),%a6
	jsr -462(%a6)
	jra .L5055
.L5091:
	move.l %a6,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5093
	lea (896,%a6),%a2
	move.l %a6,%d2
	add.l #1776,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a4
	move.l 8(%a5),-762(%a5)
.L5094:
	tst.l (%a2)
	jeq .L5095
	cmp.b #1,12(%a2)
	jeq .L5127
	pea -96(%a2)
	jsr (%a4)
	addq.l #4,%sp
	tst.b %d0
	jne .L5127
.L5095:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L5094
	move.l -762(%a5),8(%a5)
	move.b 2245(%a6),%d0
	cmp.b #7,%d0
	jhi .L5093
	and.l #255,%d0
	muls.w #74,%d0
	cmp.w #2,16(%a6,%d0.l)
	sne %d2
	ext.w %d2
	neg.w %d2
	add.w %d2,%d2
	add.w %d2,%d2
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jeq .L5182
.L5128:
	moveq #8,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-768(%a5)
	move.b -768(%a5),%d0
	lsl.b #4,%d0
	or.b %d5,%d0
	or.b %d4,%d0
	and.w #255,%d0
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d1
	move.w %d1,%a0
	move.b 632(%a2),%d2
	tst.b %d1
	jeq .L5183
.L5097:
	or.w #32,%d0
	move.b %d1,%d4
	and.w #255,%d4
	move.w %d4,%a4
	cmp.b #16,%d2
	jls .L5099
.L5032:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5042:
	move.l 8(%a5),%a3
	cmp.w #-1,528(%a3)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a3
	move.b 184(%a3),%d0
	move.w %d0,%a0
	move.b 838(%a3),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jne .L5184
.L5124:
	moveq #1,%d0
	move.b %d0,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.b 516(%a3),%d3
	move.b 517(%a3),%d4
	move.l (%a2),%a3
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jne .L5047
	jra .L5176
.L5038:
	moveq #0,%d0
	move.b %d2,%d0
	jra .L5045
.L5179:
	moveq #4,%d0
	subq.l #8,%d4
	jne .L5116
	move.l -762(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+216
	move.w %d1,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+218
.L5115:
	movem.l -808(%a5),#23804
	unlk %a5
	rts
.L5049:
	cmp.l %a3,%d2
	jhi .L5059
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-762(%a5)
.L5060:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5060
	move.l -762(%a5),8(%a5)
	move.l 2248(%a3),%d2
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748,%a6
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d5
	sub.l %d2,%d5
	move.l %d5,-762(%a5)
	cmp.l %d2,%d0
	jls .L5090
	move.l -762(%a5),%a1
	moveq #6,%d1
	cmp.l %a1,%d1
	jcc .L5083
	move.w #6,%a1
.L5083:
	moveq #39,%d5
	cmp.l %d2,%d5
	jcs .L5125
	moveq #40,%d1
	sub.l %d2,%d1
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea (2000,%a3),%a0
	add.l %d0,%a0
	move.l %d2,%d5
	add.l %a1,%d5
	move.l %d1,%a1
	add.l %d2,%a1
	move.l 8(%a5),-766(%a5)
	move.l %d6,-758(%a5)
	move.l %d7,-754(%a5)
.L5085:
	moveq #39,%d6
	cmp.l %d2,%d6
	jcs .L5086
	move.w (%a0),%a4
	move.w 2(%a0),%d6
	moveq #0,%d0
	move.w %a4,%d0
	moveq #0,%d1
	move.w %d6,%d1
	cmp.w %a4,%d6
	jcs .L5087
	cmp.w #2000,%d6
	jhi .L5087
	sub.l %d0,%d1
	add.l %a3,%d0
	cmp.l %a1,%d2
	jeq .L5185
	cmp.b #-1,4(%a0)
	sne %d6
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	neg.b %d6
	move.b %d6,8(%a2)
	addq.l #1,%d2
	addq.l #6,%a0
	lea (10,%a2),%a2
	cmp.l %d5,%d2
	jne .L5085
	move.l -766(%a5),8(%a5)
.L5090:
	lea (-308,%a5),%a2
	pea 60.w
	pea -368(%a5)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l 8(%a5),%a0
	move.l 538(%a0),%d5
	lea (12,%sp),%sp
	moveq #6,%d0
	cmp.l -762(%a5),%d0
	jcs .L5186
	move.l 2248(%a3),%d2
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l 2244(%a3),%d0
	scs %d1
	ext.w %d1
	neg.w %d1
	tst.l %d2
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #8,%d0
	move.l %a2,-526(%a5)
	move.l -762(%a5),-522(%a5)
	or.w %d0,%d1
	move.w %d1,-528(%a5)
	move.b #2,-530(%a5)
	and.l #255,%d4
	move.l %d4,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -530(%a5)
	move.l %d5,-(%sp)
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5055
.L5131:
	sub.l %a2,%a2
	jra .L5101
.L5130:
	sub.l %a6,%a6
	jra .L5100
.L5178:
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748,%a6
	move.l 8(%a5),-762(%a5)
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5132
.L5187:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5044
	ext.l %d3
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d3
	add.l %d3,%d3
	lea (%a3,%d3.l),%a0
	clr.w %d0
	move.b 2004(%a0),%d0
.L5109:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5170
.L5173:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5187
.L5132:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5173
	jra .L5170
.L5059:
	move.l 8(%a5),%a3
	move.l 538(%a3),%d1
	move.l 814(%a3),%d0
	moveq #80,%d2
	cmp.l %d0,%d2
	jcs .L5061
	move.l %a6,-726(%a5)
	move.l %d0,-722(%a5)
	clr.b -718(%a5)
	lea (-726,%a5),%a0
	move.l %a0,-472(%a5)
	moveq #1,%d0
	move.l %d0,-468(%a5)
	clr.w -474(%a5)
	move.b #2,-476(%a5)
	and.l #255,%d4
	move.l %d4,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -476(%a5)
	move.l %d1,-(%sp)
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5055
.L5129:
	sub.l %a4,%a4
	jra .L5099
.L5175:
	move.w 522(%a3),%d0
	cmp.w 598(%a3),%d0
	jne .L5029
	cmp.l 524(%a3),%d4
	jcs .L5030
	jra .L5029
.L5041:
	move.l 8(%a5),%a0
	move.l 574(%a0),%a3
	move.l 2248(%a3),%d0
	moveq #0,%d3
	move.b 517(%a0),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5122
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5044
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
	jra .L5045
.L5054:
	move.l 8(%a5),%a1
	move.b 148(%a1),%d0
	cmp.b #3,%d0
	jhi .L5032
	tst.b %d0
	jne .L5063
	move.l 8(%a5),%a0
	moveq #0,%d0
	move.w 528(%a0),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	lea (-84,%a5),%a4
	move.l %a4,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5064:
	cmp.l %a3,%d2
	jhi .L5069
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5061
	tst.l %d0
	jne .L5072
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5072
	lea (646,%a2),%a6
.L5069:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a2
	move.l 558(%a2),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a2),%d0
	jcc .L5073
	lea (-696,%a5),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a4
	move.l 8(%a5),-762(%a5)
.L5074:
	moveq #0,%d0
	move.b 1(%a3),%d0
	cmp.l %d2,%d0
	jhi .L5075
	moveq #1,%d0
	moveq #0,%d1
.L5076:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d2
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d2,%d0
	jne .L5074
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
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #32,%d0
	jhi .L5032
	move.l %d1,%d0
	jne .L5077
	moveq #1,%d0
.L5077:
	subq.l #1,%d0
	move.l 8(%a5),%a3
	move.l 642(%a3),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5078
	move.l %a0,%d0
.L5078:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5188
	move.l 8(%a5),%a3
	move.l 538(%a3),%a1
	move.l -88(%a5),%a0
	moveq #80,%d2
	cmp.l %a0,%d2
	jcs .L5061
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
	move.w 500(%a3),-584(%a5)
	move.l %d0,%a0
	lea (188,%a0),%a0
	add.l %a3,%a0
	move.l %a0,-538(%a5)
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
	move.w 502(%a3),-580(%a5)
	and.l #255,%d4
	move.l %d4,-(%sp)
	and.l #255,%d3
	move.l %d3,-(%sp)
	pea -584(%a5)
	move.l %a1,-(%sp)
	jsr f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5055
.L5075:
	move.l %d2,-(%sp)
	move.l -762(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -748(%a5)
	jsr (%a4)
	moveq #0,%d0
	move.w -748(%a5),%d0
	move.l %d0,-(%sp)
	move.l -762(%a5),%a1
	move.l 570(%a1),-(%sp)
	move.l 566(%a1),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	jra .L5076
.L5125:
	moveq #0,%d1
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea (2000,%a3),%a0
	add.l %d0,%a0
	move.l %d2,%d5
	add.l %a1,%d5
	move.l %d1,%a1
	add.l %d2,%a1
	move.l 8(%a5),-766(%a5)
	move.l %d6,-758(%a5)
	move.l %d7,-754(%a5)
	jra .L5085
.L5063:
	lea (-84,%a5),%a4
	pea 84.w
	clr.l -(%sp)
	move.l %a4,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5064
.L5122:
	moveq #0,%d0
	jra .L5045
.L5072:
	move.l %a4,%a6
	jra .L5069
.L5181:
	jsr (%a6)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l %d4,%a0
	move.l 28(%a0),%d5
	move.l 24(%a0),%a4
	move.l %a4,-(%sp)
	move.l %d5,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	cmp.w #0,%a4
	jeq .L5067
	move.l %d4,%a0
	move.l 12(%a0),%d2
	moveq #0,%d3
	move.l 8(%a5),-762(%a5)
.L5066:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d5,%d2
	cmp.l %a4,%d3
	jne .L5066
	move.l -762(%a5),8(%a5)
.L5067:
	move.l %d4,%a1
	clr.b 264(%a1)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a1)
	jsr memset
	lea (12,%sp),%sp
	move.l 8(%a5),-762(%a5)
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5068
	jra .L5189
.L5127:
	move.l -762(%a5),8(%a5)
	moveq #4,%d2
	jra .L5092
.L5087:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_42_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5086:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5177:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5044:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5186:
	pea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5188:
	pea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5073:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5185:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_43_llvm_8383427009569282748
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5061:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-516
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5191:
	lea (608,%a2),%a4
	move.l %a4,-494(%a5)
	lea (2032,%a2),%a4
	move.l %a4,-490(%a5)
	lea (1744,%a2),%a4
	move.l %a4,-498(%a5)
	move.w #20000,%a4
	clr.b %d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,%a3
	moveq #0,%d7
	move.l %a2,-486(%a5)
.L5193:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
.L5194:
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jls .L5195
	tst.w %d5
	jne .L5200
.L5196:
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5195
.L5205:
	move.l %d4,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %d4,%d2
	jeq .L5513
	move.l 110(%a2),%d0
	cmp.l %d7,%d0
	jls .L5753
	lea (110,%a2),%a2
	move.l %d4,%d6
	move.l %d1,%d4
.L5200:
	moveq #7,%d1
	cmp.l %d6,%d1
	jcs .L5197
	move.w %d6,%d1
	muls.w #110,%d1
	move.l -486(%a5),%a0
	add.l %d1,%a0
.L5202:
	cmp.l 896(%a0),%d0
	jcc .L5754
	moveq #1,%d5
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5205
.L5195:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5194
.L5756:
	move.l %d6,%d4
	tst.w %d5
	jne .L5203
	moveq #0,%d7
	tst.b %d3
	jne .L5755
.L5724:
	move.l -486(%a5),%a2
.L5208:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5753:
	move.l %d4,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %d4,%d6
	jeq .L5516
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %d4,%d6
	move.l %d1,%d4
	cmp.l %d7,%d0
	jhi .L5200
	moveq #1,%d5
.L5757:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5194
	jra .L5756
.L5754:
	addq.l #1,%d4
	moveq #8,%d5
	cmp.l %d4,%d5
	jeq .L5515
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jhi .L5202
	moveq #1,%d5
	jra .L5757
.L5755:
	clr.b %d3
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5194
.L5513:
	moveq #7,%d4
	moveq #1,%d5
.L5206:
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
	jne .L5758
	btst #0,%d0
	jne .L5724
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5759
.L5505:
	clr.l 96(%a6)
.L5218:
	clr.w %d0
	cmp.w %a4,%d0
	jeq .L5724
	moveq #1,%d3
.L5192:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5194
.L5516:
	move.l %d4,%d6
	moveq #1,%d5
.L5203:
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5206
.L5760:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5515:
	move.l %d6,%d4
	moveq #1,%d5
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5206
	jra .L5760
.L5759:
	move.l -486(%a5),%a2
	st 2247(%a2)
	clr.l 96(%a6)
	jra .L5218
.L5758:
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
.L5210:
	move.b 105(%a6),%d6
	move.b %d3,%d4
	tst.b %d6
	jne .L5721
	tst.b %d3
	jne .L5722
	tst.w %d7
	jeq .L5761
	moveq #0,%d1
	move.b %d2,%d1
	move.l %d1,%d5
	subq.l #1,%d5
	move.l %d5,-474(%a5)
	cmp.b #24,%d2
	jhi .L5762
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
	move.w .L5226(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5226:
	.word .L5231-.L5226
	.word .L5230-.L5226
	.word .L5229-.L5226
	.word .L5228-.L5226
	.word .L5227-.L5226
	.word .L5225-.L5226
.L5227:
	moveq #0,%d0
	not.b %d0
	and.l %d5,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -54(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	lsr.w #8,%d5
	move.b %d5,-486(%a5)
	move.b -30(%a5),%d6
	move.w -50(%a5),%d1
	move.w -48(%a5),%d0
	move.w %d1,%d3
	add.w #-2048,%d3
	lea (16,%sp),%sp
	cmp.w #-4097,%d3
	jhi .L5763
	not.w %d1
	moveq #15,%d5
	asr.w %d5,%d1
	add.w #-32768,%d1
	move.w %d1,-464(%a5)
.L5255:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5256
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
	move.w %d0,-482(%a5)
.L5257:
	move.b -29(%a5),%d5
.L5254:
	cmp.b #7,-486(%a5)
	jhi .L5243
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
	jeq .L5764
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5272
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
.L5247:
.L5244:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
.L5721:
	move.w %d7,%a4
	move.l -216(%a5),%d7
	move.l -212(%a5),%d6
	move.l -502(%a5),-486(%a5)
.L5211:
	tst.b %d4
	jne .L5724
	tst.b 107(%a6)
	jne .L5218
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jne .L5505
	jra .L5759
.L5228:
	and.l #65535,%d5
	move.l -502(%a5),%a2
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d5,%a1
	addq.l #1,%a1
	cmp.l %d0,%d5
	jcc .L5239
	move.b (%a0,%d5.l),-486(%a5)
	move.l %d5,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5239
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d5
	move.l %d5,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5239
	move.b (%a0,%d1.l),%d5
	pea -136(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d3,-464(%a5)
	move.w %d0,-482(%a5)
	addq.l #4,%sp
	jra .L5254
.L5229:
	move.l -502(%a5),%a2
	move.w 10(%a2),%d5
	moveq #0,%d6
	move.w %d5,%d6
	move.l %d6,-482(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5765
	move.l -502(%a5),%a4
	move.w 12(%a4),-466(%a5)
	cmp.w #-1,-466(%a5)
	jeq .L5251
	move.w -466(%a5),-(%sp)
	clr.w -(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5251
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5537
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
	jeq .L5737
.L5469:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5733
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5733
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5230:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	and.l #255,%d5
	move.l %d5,-(%sp)
	move.l %a4,-(%sp)
	move.l %d3,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	move.b -459(%a5),%d4
	btst #2,%d4
	jeq .L5766
	tst.b %d0
	jne .L5767
.L5248:
	move.b %d2,%d5
	subq.b #1,%d5
	move.b 107(%a6),%d2
	cmp.b %d5,%d2
	jls .L5732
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
	jne .L5426
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5231:
	tst.w %d5
	jne .L5768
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
	jeq .L5244
	move.l %d5,%d0
	move.l %d6,%d1
	move.w %d5,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5244
	move.l %d6,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5244
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
.L5805:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5225:
	move.b %d5,-486(%a5)
	move.w %d5,%d0
	and.w #255,%d0
	cmp.b #7,%d5
	jhi .L5243
	mulu.w #74,%d0
	move.l -502(%a5),%a0
	lea 16(%a0,%d0.l),%a2
	lea (70,%a2),%a1
	move.l %a1,-454(%a5)
	move.b 70(%a2),%d6
	cmp.b #-1,%d6
	jeq .L5769
	move.l -502(%a5),%a1
	cmp.b 2246(%a1),%d6
	jne .L5520
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5770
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
	jne .L5523
	move.b %d5,2245(%a4)
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
.L5735:
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5776:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5767:
	move.l %d0,%d4
	lsr.l #8,%d4
	move.l %d4,-482(%a5)
	cmp.b #2,108(%a6)
	seq %d1
	neg.b %d1
	move.b %d0,-486(%a5)
	cmp.b #16,%d0
	jls .L5249
	move.b #16,-486(%a5)
.L5249:
	moveq #0,%d4
	lea (-156,%a5),%a2
	and.l #255,%d1
	move.l %d1,-466(%a5)
.L5250:
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a4,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	btst #0,-150(%a5)
	jeq .L5423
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
	jeq .L5423
.L5430:
	addq.b #1,%d6
	cmp.b -486(%a5),%d6
	jeq .L5431
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	jra .L5250
.L5423:
	move.w -154(%a5),%d0
	jne .L5771
.L5429:
	moveq #15,%d0
	cmp.l %d4,%d0
	jcs .L5433
	move.l -502(%a5),%a0
	add.l %d4,%a0
	move.b %d6,2196(%a0)
	addq.l #1,%d4
	jra .L5430
.L5771:
	move.l %d3,-124(%a5)
	move.l %a4,-120(%a5)
	and.l #65535,%d0
	move.l %d0,-116(%a5)
	pea -124(%a5)
	move.l -466(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	lea (12,%sp),%sp
	tst.l %d0
	jne .L5429
	jra .L5430
.L5765:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d2,%d0
	jcc .L5537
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
	jne .L5469
.L5737:
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
.L5778:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5521:
	move.b %d6,-449(%a5)
.L5278:
	move.l -514(%a5),%d1
	move.l -510(%a5),%d2
	move.w %d1,%d2
	clr.w %d1
	swap %d2
	swap %d1
	move.l %d1,%a0
	move.l %d2,%a1
	cmp.l 96(%a6),%a1
	jne .L5283
	move.l -510(%a5),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l -474(%a5),%d1
	jcs .L5283
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5283:
	tst.b %d0
	jne .L5281
	move.l -502(%a5),%a4
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
.L5285:
	tst.b %d4
	jeq .L5735
.L5286:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
.L5287:
	cmp.l %d3,%d2
	jeq .L5288
	tst.l (%a2)
	jeq .L5288
	cmp.b #2,12(%a2)
	jeq .L5772
.L5288:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5287
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5773
.L5291:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	move.l -502(%a5),%a2
	move.l 2192(%a2),%d1
	moveq #31,%d2
	and.l %d6,%d2
	moveq #1,%d0
	lsl.l %d2,%d0
	move.l %d1,%d2
	and.l %d0,%d2
	addq.l #8,%sp
	jne .L5526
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a4),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a4)
	lea (24,%sp),%sp
	lea (896,%a4),%a0
	move.l -220(%a5),%a1
.L5293:
	tst.l (%a0)
	jeq .L5774
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5293
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5294
	move.b #2,2342(%a2)
.L5294:
	moveq #0,%d0
.L5296:
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #7,904(%a4)
.L5733:
	move.b 107(%a6),%d2
.L5732:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5764:
	move.l -502(%a5),%a0
	cmp.b 2246(%a0),%d6
	jne .L5519
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5727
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
	jeq .L5727
	clr.b %d4
	move.b %d6,-449(%a5)
	move.b %d5,-443(%a5)
	move.b %d6,-444(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d0
	jra .L5278
.L5772:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5288
.L5773:
	move.l -478(%a5),%a4
	move.b #3,908(%a4)
	jra .L5291
.L5519:
	move.b %d6,-444(%a5)
	moveq #1,%d4
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5267
.L5268:
	move.b -459(%a5),%d3
	btst #2,%d3
	jne .L5270
	move.l -478(%a5),%a0
	add.l %a4,%a0
	or.b #4,802(%a0)
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5270
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -84(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -78(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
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
	jne .L5210
	jra .L5721
.L5267:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5268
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
	jne .L5210
	jra .L5721
.L5270:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5273
	tst.b %d4
	jne .L5775
	move.l -502(%a5),%a2
	move.b -486(%a5),2245(%a2)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
.L5781:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
	jra .L5287
.L5272:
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
	jne .L5521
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
	jra .L5776
.L5763:
	lsl.w #4,%d1
	move.w %d1,-464(%a5)
	jra .L5255
.L5256:
	lsl.w #4,%d0
	move.w %d0,-482(%a5)
	move.b -29(%a5),%d5
	jra .L5254
.L5768:
	move.l -502(%a5),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-482(%a5)
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,-506(%a5)
	move.l %a4,-148(%a5)
	move.l -482(%a5),-144(%a5)
	cmp.l -482(%a5),%d0
	jcc .L5239
	move.l -506(%a5),%d0
	move.b (%a4,%d0.l),-462(%a5)
	cmp.b #31,-462(%a5)
	jls .L5298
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
	jeq .L5732
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5732
	move.l %d5,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5732
.L5427:
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5743:
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5526:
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a4),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a4)
	lea (24,%sp),%sp
	lea (896,%a4),%a0
	move.l -220(%a5),%a1
	jra .L5293
.L5251:
	move.l -502(%a5),%a2
	move.b 14(%a2),%d6
	move.w %d5,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5435
	move.b 2245(%a2),-462(%a5)
	cmp.b #7,-462(%a5)
	jhi .L5436
	move.w %d5,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5437
	clr.w -432(%a5)
	clr.w -438(%a5)
.L5438:
	moveq #0,%d0
	move.b -462(%a5),%d0
	move.l %d0,-454(%a5)
	move.w -452(%a5),%d0
	muls.w #74,%d0
	move.l -502(%a5),%a4
	lea 16(%a4,%d0.l),%a2
	move.w (%a4),%d0
	btst #0,%d0
	jeq .L5440
	move.w 60(%a2),%d0
	move.b 15(%a4),%d1
	move.w %d1,%a0
	cmp.w 2(%a4),%d0
	jne .L5441
	move.w 62(%a2),%d1
	cmp.w 4(%a4),%d1
	jeq .L5777
.L5441:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5446
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5244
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
	jne .L5469
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
	jra .L5778
.L5777:
	move.w -432(%a5),%d3
	cmp.w 6(%a4),%d3
	jne .L5444
	move.w -438(%a5),%d4
	cmp.w 8(%a4),%d4
	jne .L5444
.L5442:
	move.w #512,%d4
	cmp.w %a1,%d4
	jeq .L5779
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5468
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
	jne .L5463
.L5468:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jne .L5471
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.w #255,%d5
	jhi .L5484
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5484
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d5,%d0
	jhi .L5484
	move.b %d5,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5484
	cmp.w #63,%d5
	jhi .L5479
	move.l -494(%a5),%a4
	move.l -482(%a5),%d0
	btst #0,(%a4,%d0.l)
	jeq .L5780
.L5484:
	cmp.b #-1,%d6
	jeq .L5718
.L5730:
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5483:
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5731:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
.L5498:
	btst #0,%d1
	jne .L5539
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5733
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5239
	cmp.l %d0,%d2
	jls .L5239
	move.b (%a2,%d0.l),%d0
	jeq .L5735
	move.b (%a2,%d3.l),%d1
	moveq #0,%d4
	move.b %d1,%d4
	move.l %d4,%a0
	jmi .L5502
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
	jls .L5368
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5368
	clr.w %d0
	move.b (%a2,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a2,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5486:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5734:
	move.l %d0,-(%sp)
.L5741:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
.L5810:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5727:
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
	jra .L5776
.L5766:
	move.b -459(%a5),%d2
	or.b #4,%d2
	move.b %d2,2(%a2)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5741
.L5520:
	move.b -443(%a5),%d5
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5268
	jra .L5267
.L5769:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5277
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5537:
	clr.b %d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5770:
	move.l -502(%a5),%a4
	move.b %d5,2245(%a4)
	move.b 107(%a6),%d2
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5298:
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
	move.w .L5303(%pc,%d0.l),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5303:
	.word .L5301-.L5303
	.word .L5330-.L5303
	.word .L5329-.L5303
	.word .L5329-.L5303
	.word .L5328-.L5303
	.word .L5327-.L5303
	.word .L5326-.L5303
	.word .L5325-.L5303
	.word .L5324-.L5303
	.word .L5323-.L5303
	.word .L5322-.L5303
	.word .L5321-.L5303
	.word .L5321-.L5303
	.word .L5320-.L5303
	.word .L5319-.L5303
	.word .L5318-.L5303
	.word .L5317-.L5303
	.word .L5316-.L5303
	.word .L5316-.L5303
	.word .L5315-.L5303
	.word .L5314-.L5303
	.word .L5313-.L5303
	.word .L5312-.L5303
	.word .L5311-.L5303
	.word .L5310-.L5303
	.word .L5309-.L5303
	.word .L5308-.L5303
	.word .L5307-.L5303
	.word .L5306-.L5303
	.word .L5305-.L5303
	.word .L5304-.L5303
	.word .L5302-.L5303
.L5273:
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
	jne .L5524
	tst.b %d4
	jne .L5525
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	jra .L5781
.L5774:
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
	jra .L5733
.L5761:
	move.l -458(%a5),%d4
	move.l %a6,%a4
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5220
	move.b #1,2342(%a2)
.L5220:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5208
	tst.b 107(%a4)
	jne .L5208
	move.l -478(%a5),%a0
	cmp.b #2,908(%a0)
	jeq .L5504
	clr.l 96(%a4)
.L5782:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5504:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5782
.L5431:
	tst.l %d4
	jeq .L5248
	move.l -502(%a5),%a2
	move.b %d4,2249(%a2)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #6,904(%a4)
.L5739:
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5722:
	move.l -502(%a5),%a2
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5277:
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
	jeq .L5279
	move.b -430(%a5),%d5
	move.w -440(%a5),-482(%a5)
	move.w -442(%a5),-464(%a5)
	clr.b %d0
	jra .L5278
.L5440:
	move.l -482(%a5),-(%sp)
	move.l -454(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5447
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	btst #0,-167(%a5)
	jeq .L5783
	move.l -166(%a5),%a0
	move.w (%a2),%d0
	cmp.w #2,%d0
	jeq .L5535
	btst #0,13(%a2)
	jne .L5784
	btst #0,7(%a2)
	jeq .L5467
	move.w 8(%a2),%d0
	move.w 10(%a2),%d1
.L5466:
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
.L5464:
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
.L5790:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5426:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5540
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcc .L5427
.L5540:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5525:
	move.b -444(%a5),-449(%a5)
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
.L5281:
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
	jne .L5286
	jra .L5735
.L5435:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5470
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
	jeq .L5470
.L5463:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5468
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5468
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
	jra .L5468
.L5779:
	cmp.b -462(%a5),%d5
	jeq .L5454
	move.w %d5,%d3
	and.w #255,%d3
	cmp.b #7,%d5
	jhi .L5455
	mulu.w #74,%d3
	move.l -502(%a5),%a4
	move.w 78(%a4,%d3.l),%a0
	move.w 76(%a4,%d3.l),%a1
	cmp.w %a1,%d0
	jne .L5456
	cmp.w %a0,%d1
	jne .L5456
	move.b 71(%a2),-483(%a5)
.L5461:
	move.b -483(%a5),71(%a2)
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5470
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
	jne .L5463
.L5470:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jeq .L5785
.L5471:
	cmp.b #-1,%d6
	jeq .L5786
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	moveq #0,%d3
	move.b %d6,%d3
	move.l %d3,-474(%a5)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5493:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5499
.L5539:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5734
.L5499:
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
	jra .L5731
.L5785:
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.b #-1,%d6
	jne .L5730
.L5718:
	cmp.b #-1,%d4
	jeq .L5787
	move.b %d4,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	jra .L5483
.L5524:
	move.b -444(%a5),-449(%a5)
	move.b %d4,%d0
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d4
	jra .L5278
.L5775:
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
	jra .L5781
.L5523:
	move.b -443(%a5),%d5
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	clr.b %d0
	jra .L5278
.L5437:
	move.w %d5,%d0
	and.w #255,%d0
	move.w %d5,%d1
	and.w #248,%d1
	jne .L5439
	mulu.w #74,%d0
	move.l -502(%a5),%a2
	move.w 76(%a2,%d0.l),-432(%a5)
	move.w 78(%a2,%d0.l),-438(%a5)
	jra .L5438
.L5444:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5442
.L5446:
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
	jeq .L5788
	move.l -478(%a5),%a2
	move.l -486(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #3,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5447:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5468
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
	jeq .L5468
	jra .L5463
.L5279:
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5786:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5789
	move.b 1(%a2),%d6
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	tst.b %d6
	jne .L5719
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	clr.b %d6
	clr.l -474(%a5)
.L5793:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5539
	jra .L5499
.L5783:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5468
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
	jeq .L5468
	jra .L5463
.L5788:
	cmp.b #2,%d1
	jeq .L5440
	cmp.w %a1,%d4
	jls .L5440
	move.l -478(%a5),%a2
	move.l -506(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5784:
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
	jra .L5464
.L5535:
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
	jra .L5790
.L5780:
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5484
	cmp.b #1,%d6
	jeq .L5481
	cmp.b #-1,%d6
	jne .L5730
	cmp.b #-1,%d4
	jeq .L5487
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jeq .L5487
	move.b %d4,%d6
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5731
.L5467:
	btst #0,%d0
	jeq .L5535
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
	jra .L5464
.L5481:
	move.l #65535,-(%sp)
	pea 1.w
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5483
.L5487:
	move.l -502(%a5),%a2
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d5,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5734
.L5302:
	clr.b 107(%a6)
	move.l -502(%a5),%d0
	add.l #1776,%d0
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5357:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5357
	move.l -502(%a5),%a2
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5409:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -494(%a5),%a0
	jne .L5409
	move.l -502(%a5),%a4
	move.w 2238(%a4),2240(%a4)
	move.b #1,2244(%a4)
	clr.w 2252(%a4)
	pea 1792.w
	move.l %a4,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5454:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5470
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
	jne .L5463
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jne .L5471
	jra .L5785
.L5456:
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
	jlt .L5791
.L5458:
	tst.l %d1
	jlt .L5792
	move.l %d1,%a0
.L5459:
	cmp.l %d0,%a0
	jls .L5460
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-483(%a5)
	jra .L5461
.L5791:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5458
.L5792:
	sub.l %d4,%a0
	jra .L5459
.L5460:
	cmp.w #0,%a4
	jlt .L5461
	move.b #3,-483(%a5)
	jra .L5461
.L5719:
	and.l #255,%d6
	moveq #0,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5490:
	move.l %d3,-474(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5491
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5494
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
	jne .L5494
.L5491:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5490
	moveq #0,%d3
.L5495:
.L5496:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5497
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5495
	clr.b %d6
	clr.l -474(%a5)
	jra .L5793
.L5494:
	move.b %d3,%d6
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea (-200,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5539
	jra .L5499
.L5497:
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
	jne .L5539
	jra .L5499
.L5787:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5731
.L5304:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	lea (%a6,%a0.l),%a1
	move.l -474(%a5),%d0
.L5356:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5406
	tst.b -1(%a1)
	jeq .L5407
.L5406:
	subq.l #4,%a1
	cmp.l %a6,%a1
	jeq .L5530
	subq.l #1,%d0
	jra .L5356
.L5407:
	move.l %d0,-474(%a5)
	cmp.b %d2,%d0
	jcs .L5531
	move.b 107(%a6),%d2
.L5794:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5530:
	move.b -483(%a5),%d2
	moveq #0,%d1
.L5408:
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
	jeq .L5244
	move.l -470(%a5),%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l %d6,%d1
	jhi .L5244
	move.l -474(%a5),%d0
	move.l -470(%a5),%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5244
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5794
.L5531:
	move.b %d0,%d2
	jra .L5408
.L5305:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.b %d2
	jne .L5402
	move.l -502(%a5),%a4
	clr.w 2240(%a4)
	move.l -466(%a5),2228(%a4)
	tst.w %d0
	jeq .L5729
	move.l -502(%a5),%a4
	tst.w 2238(%a4)
	jne .L5405
	move.w #16384,2238(%a4)
.L5405:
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
.L5403:
	move.l -502(%a5),%a2
	move.w %d0,(%a2,%d1.l)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #5,904(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5796:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5306:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,%a4
	jsr (%a4)
	move.w %d0,%d2
	move.l %d3,-(%sp)
	jsr (%a4)
	move.w -138(%a5),(%a2)
	addq.l #8,%sp
	cmp.w #-32768,%d2
	jeq .L5795
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5399
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-416(%a5)
.L5400:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5401
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-414(%a5)
	move.w -418(%a5),%d0
.L5353:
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
.L5797:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5307:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d1
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	cmp.b 2251(%a4),%d1
	jeq .L5743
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
.L5806:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5402:
	move.l -502(%a5),%a2
	move.w #16384,2240(%a2)
	move.l -466(%a5),2228(%a2)
	tst.w %d0
	jne .L5405
	move.w #16384,%d0
.L5729:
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
	jra .L5796
.L5399:
	lsl.w #4,%d2
	move.w %d2,-416(%a5)
	jra .L5400
.L5795:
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
	jra .L5797
.L5401:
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
	jra .L5797
.L5308:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	tst.w 2252(%a4)
	jne .L5743
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5309:
	addq.w #1,%d5
	move.w %d5,(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
.L5800:
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5310:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5798
.L5395:
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	moveq #0,%d0
	move.b %d2,%d0
	swap %d0
	clr.w %d0
	moveq #1,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (28,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5311:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5798:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5395
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.w #8,904(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5312:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d3
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
.L5391:
	cmp.l -458(%a5),%d2
	jeq .L5392
	tst.l (%a2)
	jeq .L5392
	cmp.b 10(%a2),%d3
	jeq .L5799
.L5392:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5391
	cmp.b 106(%a6),%d3
	jne .L5733
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5800
.L5799:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5392
.L5313:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%d1
	add.l #1776,%d1
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5389:
	tst.l (%a0)
	jeq .L5390
	cmp.b 10(%a0),%d2
	jeq .L5733
.L5390:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5389
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -502(%a5),%a4
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	pea 3.w
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (16,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5314:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5801
.L5345:
	move.w -138(%a5),(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	swap %d2
	clr.w %d2
	or.w #512,%d2
	move.l %d2,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (20,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5315:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.w %d0
	jne .L5344
	moveq #1,%d0
.L5344:
	and.l #65535,%d0
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #1,904(%a4)
	move.b 107(%a6),%d2
	jra .L5732
.L5801:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5345
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #8,904(%a4)
	move.b 107(%a6),%d2
	jra .L5732
.L5316:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5387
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
	jra .L5776
.L5317:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5239
	cmp.l -482(%a5),%d0
	jcc .L5239
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5386
	move.l -502(%a5),%a0
	add.l %d0,%a0
	move.b %d2,1680(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5324:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	moveq #0,%d0
	move.b -454(%a5),%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	move.w -138(%a5),(%a2)
	lea (12,%sp),%sp
	cmp.b #63,%d2
	jhi .L5381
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
	jra .L5776
.L5320:
	addq.w #8,%d5
	move.w %d5,(%a2)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5741
.L5328:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5239
	cmp.l -482(%a5),%d0
	jcc .L5239
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d1
	jhi .L5365
	moveq #0,%d0
	move.b %d1,%d0
	muls.w #74,%d0
	move.l -502(%a5),%a2
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5802
	move.b %d2,44(%a0)
	move.b 107(%a6),%d2
	jra .L5732
.L5329:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%a0
	jcc .L5239
	move.b (%a4,%a0.l),%d3
	cmp.b #2,-462(%a5)
	jeq .L5803
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.w -180(%a5),-434(%a5)
	move.w -178(%a5),-428(%a5)
	move.b -176(%a5),-429(%a5)
	move.w %d4,(%a2)
	move.b -175(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #2,%d0
	jeq .L5364
.L5363:
	cmp.b #7,%d2
	jhi .L5410
	moveq #0,%d1
	move.b %d2,%d1
	move.w %d1,%d4
	muls.w #74,%d4
	move.l -502(%a5),%a4
	cmp.b #-1,86(%a4,%d4.l)
	jeq .L5364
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	move.w -174(%a5),%d0
	and.w #1,%d0
	and.l %d0,%d3
	lea (28,%sp),%sp
	btst #0,%d3
	jeq .L5733
	move.l -478(%a5),%a4
	move.l -172(%a5),900(%a4)
	move.b %d2,904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	jra .L5732
.L5802:
	move.b %d2,71(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5330:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	moveq #0,%d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-438(%a5)
	jeq .L5360
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5804
.L5360:
	move.w -138(%a5),(%a2)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (16,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5301:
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
	jeq .L5244
	move.l %d1,%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l -474(%a5),%d6
	jcs .L5244
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5244
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5805
.L5804:
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5360
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.b %d2,904(%a2)
	move.b #9,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5364:
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5739
	move.l -502(%a5),%a4
	move.b #3,2342(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5803:
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d4,-434(%a5)
	move.w %d0,-428(%a5)
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	st -429(%a5)
	moveq #1,%d0
	jra .L5363
.L5326:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jne .L5735
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5739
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5806
.L5327:
	move.l -506(%a5),%d1
	addq.l #2,%d1
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d4
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%d1
	jcc .L5239
	move.b (%a4,%d1.l),%d3
	cmp.l -482(%a5),%d0
	jcc .L5239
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
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	moveq #0,%d0
	move.w -60(%a5),%d0
	moveq #0,%d1
	move.b %d3,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	lea (16,%sp),%sp
	cmp.l -482(%a5),%d0
	jcc .L5368
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l -482(%a5),%d1
	jcc .L5368
	move.b (%a4,%d0.l),%d0
	move.b (%a4,%d1.l),%d1
	cmp.b #7,%d4
	jhi .L5370
	lsl.w #8,%d0
	and.w #255,%d1
	or.w %d1,%d0
	muls.w #74,%d5
	move.l -502(%a5),%a2
	move.w #2,16(%a2,%d5.l)
	clr.w 80(%a2,%d5.l)
	tst.b %d3
	jeq .L5807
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
	jeq .L5735
	move.l -478(%a5),%a2
	move.l %d2,900(%a2)
	move.b %d4,904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5325:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5808
	tst.b %d0
	jeq .L5735
	and.l #255,%d0
	move.l -498(%a5),%d3
	add.l %d0,%d3
	move.l -498(%a5),%a0
	moveq #0,%d1
.L5377:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5809
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L5377
	move.b 107(%a6),%d2
	jra .L5732
.L5318:
	cmp.l -482(%a5),%d6
	jcc .L5239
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5810
.L5807:
	move.l %d2,62(%a2,%d5.l)
	move.l -466(%a5),66(%a2,%d5.l)
	clr.w 70(%a2,%d5.l)
	move.w %d0,72(%a2,%d5.l)
	move.w #2,74(%a2,%d5.l)
	move.b 107(%a6),%d2
	jra .L5732
.L5322:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %d3,-(%sp)
	moveq #0,%d0
	move.b -454(%a5),%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	lea (16,%sp),%sp
	tst.l %d0
	jne .L5811
	move.w -138(%a5),(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5776
.L5323:
	move.l %d6,-140(%a5)
	move.l %a5,%d2
	add.l #-148,%d2
	move.l %d2,-(%sp)
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,%a4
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	move.w -138(%a5),(%a2)
	lea (20,%sp),%sp
	tst.l %d0
	jne .L5338
	move.w %d4,%d3
.L5338:
	swap %d3
	clr.w %d3
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5810
.L5319:
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d0
	jhi .L5385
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
	jne .L5210
	jra .L5721
.L5321:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5239
	move.b (%a4,%d6.l),%d2
	moveq #0,%d3
	move.b %d2,%d3
	move.l -506(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-474(%a5)
	cmp.l -482(%a5),%a0
	jcc .L5239
	move.b (%a4,%a0.l),%d4
	moveq #0,%d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -472(%a5),%d0
	move.w %d0,(%a2)
	tst.b %d2
	jlt .L5382
	move.l -490(%a5),%a2
	add.l %d3,%a2
	move.b (%a2),%d5
	cmp.b #11,-462(%a5)
	jeq .L5812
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
	jls .L5417
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5418
	moveq #1,%d0
.L5418:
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
	jeq .L5420
	cmp.b -466(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-483(%a5)
.L5420:
	move.l -502(%a5),%a0
	move.l %d2,2216(%a0)
	move.l %d3,2220(%a0)
	add.b -483(%a5),%d0
.L5416:
	move.b %d0,%d1
	addq.b #1,%d1
	move.b %d1,(%a2)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -474(%a5),%d0
	cmp.l -482(%a5),%d0
	jcc .L5368
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -482(%a5),%a0
	jcc .L5368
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5810
.L5809:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5813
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
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (20,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5210
	jra .L5721
.L5811:
	swap %d2
	clr.w %d2
	move.l %d2,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5810
.L5417:
	tst.b %d4
	jne .L5421
	moveq #1,%d4
.L5421:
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
	jra .L5416
.L5812:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5416
	move.b %d5,%d0
	jra .L5416
.L5382:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5455:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5387:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5813:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5370:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5381:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5385:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5243:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5789:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5436:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5439:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5239:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5479:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5197:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5808:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5386:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5365:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5410:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5762:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5433:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5368:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5502:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin:
	lea (-28,%sp),%sp
	movem.l #15422,-(%sp)
	move.l 68(%sp),%a2
	move.l 72(%sp),%a5
	move.l 76(%sp),%d3
	move.l 88(%sp),%d4
	move.l 92(%sp),%d5
.L5815:
	move.l %a5,2324(%a2)
	move.l %d3,2328(%a2)
	move.l 80(%sp),2332(%a2)
	move.l 84(%sp),2336(%a2)
	pea 2252.w
	pea g_anon_36683225439e53b7ed2c8edfda26a160_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	lea (12,%sp),%sp
	tst.l %d3
	jeq .L5848
	move.b (%a5),2245(%a2)
	move.l %d4,2216(%a2)
	move.l %d5,2220(%a2)
	moveq #2,%d0
	cmp.l %d3,%d0
	jcc .L5817
	move.b 2(%a5),%d1
	jne .L5849
	moveq #6,%d2
	cmp.l %d3,%d2
	jcc .L5850
	move.b 6(%a5),%d4
	jne .L5834
	moveq #13,%d2
	cmp.l %d3,%d2
	jcc .L5823
.L5833:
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn
	lea (16,%sp),%sp
	move.l %a2,68(%sp)
	movem.l (%sp)+,#31804
	lea (28,%sp),%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
.L5853:
	move.b 6(%a5),%d4
	jeq .L5833
.L5834:
	and.l #255,%d4
	moveq #0,%d2
	moveq #38,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object,%a6
	lea (1679,%a2),%a4
	lea (607,%a2),%a3
.L5831:
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d2,%d0
	jeq .L5851
	addq.l #1,%d2
	move.b 59(%sp),(%a4,%d2.l)
	move.b 60(%sp),%d0
	and.b #1,%d0
	move.b %d0,(%a3,%d2.l)
	cmp.l %d4,%d2
	jne .L5831
	moveq #13,%d2
	cmp.l %d3,%d2
	jcs .L5833
	jra .L5823
.L5849:
	and.l #255,%d1
	subq.l #1,%d1
	moveq #63,%d0
	cmp.l %d1,%d0
	jcs .L5852
.L5822:
	moveq #19,%d2
	cmp.l %d3,%d2
	jcc .L5823
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	cmp.l %d3,%d0
	jhi .L5828
	lea (1776,%a2),%a0
	and.l #65535,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (1780,%a2),%a1
	add.l %d1,%a1
.L5827:
	move.l %d3,%d1
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L5828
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
	jeq .L5853
.L5826:
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	add.l #-1776,%d0
	sub.l %a2,%d0
	add.l %a0,%d0
	cmp.l %d3,%d0
	jls .L5827
.L5828:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5852:
	moveq #63,%d1
	jra .L5822
.L5851:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5823:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5850:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5817:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5848:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5855:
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
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-52
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L5858:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4disk
	clr.l -(%sp)
	move.l 8(%a5),%a1
	move.l 530(%a1),%a0
	move.l 24(%a0),-(%sp)
	move.l 534(%a1),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCshaX9814fGzs_10amiga_game
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5910
.L5859:
	move.l 8(%a5),%a1
	move.l 530(%a1),%a0
	move.l 24(%a0),-(%sp)
	pea 542(%a1)
	pea -26(%a5)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L5860
	moveq #0,%d0
	move.b -25(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51,%a0
	move.l (%a0),-50(%a5)
	move.l 4(%a0),-46(%a5)
	move.l 8(%a5),%a0
	moveq #-1,%d2
	move.l %d2,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #12,%d1
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_5,%a0
	moveq #0,%d0
.L5861:
	tst.l %d1
	jne .L5911
.L5864:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L5867
	move.w #1,%a2
	move.l -46(%a5),%d1
	move.l -50(%a5),%a0
	jeq .L5864
	jra .L5911
.L5860:
	move.l -24(%a5),-50(%a5)
	jeq .L5912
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
	jne .L5913
.L5869:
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
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L5867:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	move.l -60(%a5),%d2
	move.l -56(%a5),%a2
	unlk %a5
	rts
.L5910:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L5859
.L5911:
	add.l %a0,%d1
.L5865:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5866
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5866:
	cmp.l %d1,%a0
	jne .L5865
	jra .L5864
.L5912:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #12,%d1
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_5,%a0
	move.w #2,%a2
	moveq #0,%d0
	add.l %a0,%d1
.L5877:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5878
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5878:
	cmp.l %d1,%a0
	jne .L5877
.L5879:
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a2,%d2
	jeq .L5867
	move.w #1,%a2
	add.l %a0,%d1
	jra .L5877
.L5913:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L5869
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L5870
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a0
	cmp.b 3(%a0),%d1
	jcc .L5869
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L5872
	move.l -46(%a5),%a0
	cmp.b 5(%a0),%d0
	jcs .L5874
	cmp.b #-1,%d0
	jne .L5869
.L5874:
	move.b 2251(%a2),-50(%a5)
	cmp.b #-1,%d0
	jeq .L5875
	move.l #512,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5875:
	cmp.b #-1,-50(%a5)
	jeq .L5876
	move.l #256,%d2
	or.b -50(%a5),%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5876:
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
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_8,%a0
	moveq #0,%d0
.L5881:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L5882
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5882:
	addq.l #1,%a0
	cmp.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_8+7,%a0
	jne .L5881
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	move.l -60(%a5),%d2
	move.l -56(%a5),%a2
	unlk %a5
	rts
.L5872:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5870:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5915:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L5918(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L5918:
	.word .L5926-.L5918
	.word .L5925-.L5918
	.word .L5924-.L5918
	.word .L5923-.L5918
	.word .L5922-.L5918
	.word .L5921-.L5918
	.word .L5920-.L5918
	.word .L5919-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
	.word .L5914-.L5918
.L5925:
	btst #0,185(%a2)
	jeq .L5937
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L5917:
.L5914:
	move.l (%sp)+,%a2
	rts
.L5919:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
.L5926:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin
.L5924:
	btst #0,185(%a2)
	jeq .L5938
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save
.L5923:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4load
.L5922:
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
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
.L5921:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
.L5920:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
.L5937:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L5914
.L5938:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-220
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
	move.w 14(%a5),-190(%a5)
.L5940:
	moveq #3,%d0
	cmp.l 2328(%a6),%d0
	jcc .L5941
	move.l 2324(%a6),%a0
	move.b 3(%a0),%d0
	jeq .L5942
	and.l #255,%d0
	subq.l #1,%d0
	move.l %d0,-180(%a5)
	clr.l -194(%a5)
	move.w -190(%a5),%d1
	not.w %d1
	move.w %d1,-176(%a5)
	move.l %a6,-174(%a5)
	lea (16,%a6),%a6
.L5944:
	move.w -190(%a5),%d1
	add.w %d1,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L5947
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -176(%a5),%d1
	jls .L5970
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L5947
	move.b #2,59(%a6)
.L5947:
	cmp.w #2,(%a6)
	jeq .L5974
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6045
.L5974:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jeq .L6046
.L6038:
.L5945:
	addq.l #1,-194(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -194(%a5),%d0
	jne .L5944
	pea g_anon_36683225439e53b7ed2c8edfda26a160_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6045:
	move.l -174(%a5),%a0
	move.l 2324(%a0),-210(%a5)
	move.l 2328(%a0),%a4
	move.l -194(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -124(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.w -118(%a5),%d2
	lea (16,%sp),%sp
	jne .L6047
	move.l #3840,-166(%a5)
	move.l #15360,%d2
.L5976:
	and.l #255,%d3
	move.l %d3,-188(%a5)
	moveq #0,%d0
	move.w -12(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	moveq #26,%d1
	cmp.l %d0,%d1
	jle .L5977
	moveq #26,%d0
.L5977:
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
	jeq .L6007
	move.w -32(%a5),%d1
	move.l -36(%a5),%d0
	add.l %d0,-220(%a5)
	move.w -46(%a5),%d3
	move.w -44(%a5),%d5
	move.w -42(%a5),%d7
	move.w -40(%a5),-212(%a5)
.L5982:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jhi .L6048
.L6005:
	sub.l %d0,-220(%a5)
	add.w %d7,%d3
	move.w %d3,-14(%a5)
	add.w -212(%a5),%d5
	move.w %d5,-12(%a5)
	clr.w -38(%a5)
.L6007:
	move.l -188(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a4,%d0
	jhi .L5998
	move.l %a4,%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -210(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	move.w -182(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),-182(%a5)
	lea (24,%sp),%sp
	move.w -182(%a5),%d0
	btst #0,%d0
	jeq .L5981
	move.w -14(%a5),%d4
	move.w -12(%a5),%d6
	move.l %a4,-216(%a5)
	move.w -182(%a5),%d2
	move.l %a6,-170(%a5)
.L5983:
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
	jne .L6011
	cmp.w %d6,%d5
	jne .L6011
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
.L5991:
	move.l %d7,%d1
	lsr.l #2,%d7
	cmp.l %d1,%d0
	jcs .L5991
	move.w %a3,%a1
	move.w %a2,-212(%a5)
	tst.l %d1
	jne .L6049
	clr.w -38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a3,-42(%a5)
	move.w %a2,-40(%a5)
.L5996:
	move.w %d4,-14(%a5)
	move.w %d6,-12(%a5)
	move.l -188(%a5),-(%sp)
	move.l -216(%a5),-(%sp)
	move.l -210(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -130(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -216(%a5),%d0
	jhi .L5998
	move.l -216(%a5),%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -210(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	move.w %d2,-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),%d2
	lea (24,%sp),%sp
	btst #0,%d2
	jne .L5983
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
.L5981:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6001
	move.b %d0,-3(%a5)
.L6001:
	move.w #2,-74(%a5)
.L6006:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6061:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jne .L6038
.L6046:
	move.l -174(%a5),%a6
.L5942:
	move.b 2250(%a6),%d5
	jeq .L5948
	and.l #255,%d5
	lea (682,%a6),%a2
	moveq #0,%d3
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -190(%a5),%d6
.L5949:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6050
	move.w %d6,%d1
.L5950:
	move.w (%a2),%d0
	jeq .L5966
.L6052:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L5967
	move.w %d0,%a0
.L5967:
	move.w %d0,%a1
	sub.w %a0,%a1
	move.w %a1,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6051
.L5968:
	tst.w %d2
	jeq .L5966
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6052
.L5966:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L5949
.L5948:
	move.l %a6,-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	moveq #0,%d2
	move.w -190(%a5),%d2
	lea (900,%a6),%a0
	move.l %a6,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L5951:
	cmp.b #1,5(%a0)
	jeq .L6053
.L5952:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5951
.L6055:
	move.w 2238(%a6),%d1
	move.w 2240(%a6),%a0
	cmp.w %a0,%d1
	jeq .L5961
	moveq #0,%d0
	move.w 2242(%a6),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6054
	cmp.w %a0,%d1
	jcc .L5956
.L6057:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6039
.L5958:
	move.w %a0,2238(%a6)
.L5961:
	btst #0,2244(%a6)
	jeq .L5962
	move.l %a6,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L5963:
.L5970:
	add.w -190(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L5947
	cmp.w 56(%a6),%d1
	jcs .L5947
	move.b #2,59(%a6)
	jra .L5947
.L6051:
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L5968
.L6053:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L5953
	moveq #0,%d0
	move.l %d0,(%a0)
.L6056:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5951
	jra .L6055
.L5953:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6056
.L5962:
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L6047:
	and.l #65535,%d2
	move.l %d2,%d0
	lsr.l #2,%d0
	move.l %d0,-166(%a5)
	jra .L5976
.L5956:
	cmp.w %d1,%d0
	jcc .L5958
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L5958
.L6039:
	move.w %d1,%a0
	move.w %a0,2238(%a6)
	jra .L5961
.L6054:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L5956
	jra .L6057
.L6011:
	cmp.w #0,%a3
	jlt .L5986
	cmp.w #0,%a2
	jlt .L6058
	cmp.l %a3,%a2
	jls .L6040
.L5988:
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
.L6063:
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
	jra .L5991
.L6058:
	move.l -202(%a5),%d0
	sub.l %a4,%d0
	cmp.l %a3,%d0
	jhi .L5988
.L6040:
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
	jra .L5991
.L6049:
	moveq #0,%d7
.L5995:
	move.l %d1,%a0
	add.l %d7,%a0
	lsr.l #1,%d7
	cmp.l %a0,%d0
	jcs .L5993
	add.l %d1,%d7
	sub.l %a0,%d0
.L5993:
	lsr.l #2,%d1
	jne .L5995
.L5994:
	move.w %d7,-38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a1,-42(%a5)
	move.w -212(%a5),-40(%a5)
	tst.w %d7
	jeq .L5996
	move.w %d7,%d4
	move.l %a6,%d6
	move.l %a4,-162(%a5)
	move.l -216(%a5),%a4
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
	move.l %d7,%d2
	move.w %a1,%d7
	cmp.b #1,-195(%a5)
	jls .L6059
	cmp.w #0,%a3
	jlt .L6060
.L6003:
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
.L6065:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jls .L6005
.L6048:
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
	jra .L6061
.L5986:
	move.l -206(%a5),%d0
	sub.l %a6,%d0
	cmp.w #0,%a2
	jlt .L6062
	cmp.l %a2,%d0
	jcs .L5988
.L6010:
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
	jra .L5991
.L6062:
	move.l -202(%a5),%d1
	sub.l %a4,%d1
	cmp.l %d0,%d1
	jls .L6010
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
	jra .L6063
.L6059:
	cmp.w #0,%a2
	jlt .L6064
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
.L6066:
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
	jra .L6065
.L6060:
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
	jra .L6065
.L6064:
	move.l -202(%a5),%a2
	sub.l -162(%a5),%a2
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
	jra .L6066
.L5998:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6050:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5941:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6068:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6070
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6071
	subq.w #2,%d0
	and.l #65535,%d0
	add.l %d0,%d0
	move.w .L6074(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6074:
	.word .L6078-.L6074
	.word .L6077-.L6074
	.word .L6076-.L6074
	.word .L6075-.L6074
	.word .L6073-.L6074
.L6073:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6104:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6281
.L6105:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6104
.L6070:
	clr.b %d0
.L6178:
.L6067:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6071:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6282
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6087:
	tst.l (%a2)
	jne .L6283
.L6088:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6087
	cmp.w #-1,-66(%a5)
	jeq .L6284
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6285
.L6121:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6124
.L6125:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6070
.L6123:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6070
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6070
.L6120:
	move.l %a3,%a2
	moveq #0,%d4
.L6126:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6127
	cmp.b #1,12(%a2)
	jeq .L6286
.L6127:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6126
	cmp.b #7,%d2
	jhi .L6287
	and.l #255,%d2
	muls.w #74,%d2
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d2.l)
	tst.b -52(%a5)
	jne .L6130
	st -60(%a5)
.L6130:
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
.L6131:
	tst.l (%a3)
	jeq .L6288
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6131
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6070
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6067
.L6283:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6088
	clr.b %d0
	jra .L6067
.L6075:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6084
	tst.b %d0
	jeq .L6289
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
.L6095:
	move.l 4(%a2),%a1
	cmp.w #0,%a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	moveq #0,%d0
.L6096:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6290
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6096
.L6100:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6095
	clr.b %d2
.L6098:
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6101:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6102
	tst.b %d2
	jne .L6139
.L6140:
	btst #0,10(%a3)
	jne .L6186
	cmp.l -68(%a5),%a2
	jeq .L6146
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6102
	addq.l #1,%a2
	jra .L6140
.L6076:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6070
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6291
	cmp.b %d3,%d0
	jls .L6070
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
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6choice
	move.b -10(%a5),-65(%a5)
	lea (20,%sp),%sp
	move.b -65(%a5),%d5
	btst #0,%d5
	jne .L6292
.L6135:
	moveq #7,%d3
	cmp.l %d4,%d3
	jcs .L6136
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
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	lea (12,%sp),%sp
	move.b -65(%a5),%d5
	btst #1,%d5
	jne .L6138
	moveq #0,%d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6138:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6297:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6077:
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
	jra .L6087
.L6078:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6079:
	tst.l (%a2)
	jne .L6293
.L6085:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6079
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	moveq #0,%d3
.L6115:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6114
	cmp.b #1,12(%a3)
	jeq .L6294
.L6114:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6115
	cmp.b #7,%d2
	jhi .L6295
	and.l #255,%d2
	move.w %d2,%d0
	muls.w #74,%d0
	move.l 8(%a5),%a4
	lea 16(%a4,%d0.l),%a3
	move.w #2,(%a3)
	move.w %d4,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6296
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6175:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6176
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
.L6177:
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jeq .L6070
.L6274:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6297
.L6293:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6085
	clr.b %d0
	jra .L6067
.L6281:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6105
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6106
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
.L6108:
	move.l (%a2),%a3
	cmp.w #0,%a3
	jne .L6298
.L6111:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6108
.L6106:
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
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,%a3
	move.l 8(%a5),%d2
	add.l #608,%d2
	move.w #96,%a2
	add.l 8(%a5),%a2
.L6148:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6152
	cmp.w #-20537,%d3
	jhi .L6152
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6154:
	cmp.w #2,(%a0)
	jeq .L6155
	cmp.w #5,%d4
	jls .L6155
	moveq #5,%d4
.L6155:
	cmp.b #2,59(%a0)
	jeq .L6157
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6157
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6157
	move.w %d1,%d4
.L6157:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6154
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6084
	tst.b %d1
	jne .L6299
	move.w #800,%a1
.L6167:
	lea (%a2,%a1.l),%a0
.L6162:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6163
	cmp.b #1,9(%a0)
	jeq .L6300
.L6163:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6162
.L6166:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6168
	move.w 2242(%a4),%d1
	jeq .L6168
	cmp.w %a1,%d0
	jls .L6169
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6170:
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
	jls .L6168
	move.w %a0,%d4
.L6168:
	tst.w %d4
	jne .L6174
	moveq #1,%d4
.L6174:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6148
.L6152:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6138
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6138
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6138
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6297
.L6294:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6114
.L6296:
	lsl.w #4,%d4
	jra .L6175
.L6141:
	cmp.l (%a0),%d1
	jne .L6144
	move.w %a1,%d5
	tst.b %d5
	jne .L6301
.L6144:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6141
	cmp.l -68(%a5),%a2
	jeq .L6146
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6102
.L6147:
	move.l %a2,%d4
	move.l %d0,%a2
.L6139:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	moveq #0,%d0
	jra .L6141
.L6301:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6186
	pea (%a0,%d0.l)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6186
	cmp.l -68(%a5),%a2
	jeq .L6146
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6147
.L6102:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6285:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6121
.L6122:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6070
	cmp.w #-1,-44(%a5)
	jne .L6302
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6126
.L6124:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6125
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6070
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6123
.L6289:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6067
.L6286:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6127
.L6298:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6111
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6303
	jcc .L6111
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6304:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6108
	jra .L6106
.L6300:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6164
	moveq #50,%d1
.L6164:
	cmp.w %d4,%d1
	jcc .L6165
	move.w %d1,%d4
.L6165:
	cmp.w #1680,%a1
	jeq .L6166
	lea (%a2,%a1.l),%a0
	jra .L6162
.L6299:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6160:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6161
	move.w %a1,%d4
.L6161:
	cmp.l %a0,%d1
	jne .L6160
	move.w #800,%a1
	jra .L6167
.L6292:
	move.l -64(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk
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
	jra .L6135
.L6290:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6098
	pea (%a0,%d0.l)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6100
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6101
.L6146:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6070
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6297
.L6186:
	move.l %d4,%d0
	move.l %a2,%d4
.L6142:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6101
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6297
.L6284:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6070
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6126
.L6176:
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
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jne .L6274
	jra .L6070
.L6282:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6087
.L6288:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6070
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6297
.L6169:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6170
.L6303:
	cmp.b -64(%a5),%d0
	jcc .L6111
	move.b %d0,-64(%a5)
	jra .L6304
.L6302:
	move.w -44(%a5),-66(%a5)
	jra .L6123
.L6287:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6291:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6136:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6084:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6295:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6306:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6307
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6312
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6312:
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
.L6309:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6307:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6314:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5order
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
	jeq .L6315
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6315:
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
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6320:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6528
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6529
.L6326:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6338
	cmp.b #2,%d1
	jne .L6530
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6531
	tst.b %d0
	jeq .L6360
	cmp.b #1,%d0
	jne .L6532
	cmp.b #68,%d1
	jhi .L6364
	cmp.b #66,%d1
	jhi .L6347
	cmp.b #55,%d1
	jeq .L6366
	cmp.b #64,%d1
	jne .L6319
.L6347:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6452
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row
.L6529:
	tst.b %d0
	jne .L6328
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6337
	tst.b %d1
	jeq .L6326
.L6328:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6319:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6528:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6319
	cmp.b #2,%d0
	jne .L6533
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6534
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6319
.L6330:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6335
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6319
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6530:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	tst.l %d0
	jne .L6342
	cmp.w #179,-38(%a5)
	jgt .L6342
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6347
	cmp.b #7,%d0
	jeq .L6348
	tst.b %d0
	jne .L6498
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6319
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6319
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6337
	tst.b %d0
	jne .L6424
	btst #0,184(%a2)
	jne .L6535
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6536
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6537
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6437:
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
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6552:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6533:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6319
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
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6444
	moveq #39,%d3
	cmp.l -34(%a5),%d3
	jcs .L6333
	move.w -32(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
	add.b #76,%d0
	jra .L6330
.L6338:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6498
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6356
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6356
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6441
	cmp.w #-1,%d0
	jeq .L6441
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6356:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6325:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6498:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6501
.L6445:
	moveq #7,%d0
.L6358:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6540:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6342:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6351
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6352
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6353
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6538
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6539
	tst.b %d0
	jeq .L6387
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6441
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6337
	tst.b %d0
	jeq .L6319
.L6441:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play9next_line
.L6539:
	tst.b %d0
	jne .L6445
.L6501:
	move.l -42(%a5),%a2
.L6518:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6540
.L6532:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6319
	and.l #255,%d1
	add.l %d1,%d1
	move.w .L6368(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6368:
	.word .L6366-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6367-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6367-.L6368
	.word .L6367-.L6368
	.word .L6369-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6319-.L6368
	.word .L6367-.L6368
.L6352:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6399
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6337
	tst.b %d0
	jne .L6399
	btst #0,184(%a2)
	jne .L6441
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	moveq #0,%d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6337
	cmp.l %d0,%d1
	jls .L6319
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6348:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5begin
.L6364:
	cmp.b #95,%d1
	jne .L6319
.L6365:
.L6367:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6518
.L6523:
	moveq #7,%d0
	jra .L6358
.L6366:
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
.L6369:
	cmp.b #7,%d0
	jeq .L6319
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6523
	jra .L6518
.L6534:
	clr.b %d0
	jra .L6330
.L6360:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6319
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6370
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L6372(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6372:
	.word .L6378-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6377-.L6372
	.word .L6370-.L6372
	.word .L6441-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6441-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6375-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6374-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6373-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6370-.L6372
	.word .L6371-.L6372
.L6370:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6319
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6337
	tst.b %d0
	jne .L6388
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play11choose_verb
.L6371:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
.L6373:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4load
.L6374:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4save
.L6375:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6541
.L6380:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6386
	btst #0,500(%a2)
	jeq .L6387
.L6386:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6376:
.L6383:
.L6541:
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
	jeq .L6380
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6387:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6377:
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
	jeq .L6446
	lea g_anon_a5be2e36f8eb05802d6bb79047e33e46_15_llvm_8383427009569282748,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
.L6384:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6385
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6385:
	cmp.l %d1,%a0
	jne .L6384
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6378:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6531:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
.L6452:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row
.L6538:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6441
	tst.b 838(%a2)
	jne .L6441
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6337
	tst.b %d2
	jne .L6441
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6542
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play11choose_verb
.L6353:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6449
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6333
	move.w -26(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
.L6391:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6543
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6402
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6544
.L6409:
	cmp.w #3,%d1
	jgt .L6402
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6545
.L6410:
	cmp.w #3,%d1
	jgt .L6402
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6544:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6409
.L6545:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6410
.L6351:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6397
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6337
	tst.b %d0
	jne .L6397
	btst #0,184(%a2)
	jne .L6441
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6412
	moveq #16,%d0
.L6412:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6397:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6451
	moveq #0,%d0
.L6414:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6414
.L6413:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6546:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6399:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3end_llvm_8383427009569282748
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6319
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6546
.L6444:
	moveq #75,%d0
.L6332:
	jra .L6330
.L6543:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6403:
	cmp.b (%a0),%d0
	jeq .L6547
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6403
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6451:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6546
.L6402:
	cmp.b #-1,%d0
	jeq .L6319
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6514:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6553:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6449:
	st %d0
	jra .L6391
.L6424:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6319
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6319
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6548
.L6427:
	cmp.w #3,%d0
	jgt .L6319
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6549
.L6428:
	cmp.w #3,%d0
	jgt .L6319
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
.L6548:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6427
.L6549:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6428
.L6547:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6542:
	subq.l #2,%d0
	jne .L6319
	cmp.w #-1,-32(%a5)
	jeq .L6319
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6550
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6551
.L6418:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6551:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6419
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6418
.L6419:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6446:
	lea g_anon_a5be2e36f8eb05802d6bb79047e33e46_16_llvm_8383427009569282748,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
	jra .L6384
.L6535:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6319
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6430:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6431
.L6434:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6319
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6434
.L6431:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6434
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_c7c6ed9e64444180570fa4ede5a06f5e_22,%a0
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_22+19,%d1
	moveq #0,%d0
.L6438:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6439
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6439:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6438
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6537:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6552
.L6388:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6514
.L6536:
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
	jra .L6553
.L6550:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6337:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6335:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6333:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5press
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
.L6555:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6556:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6556
	lea g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a0
	moveq #0,%d1
.L6557:
	move.w %d1,-3472(%a5)
	move.w -3472(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6557
	moveq #4,%d5
	move.l %d5,-3426(%a5)
	move.l %a5,%d0
	add.l #-3426,%d0
	lea g_anon_1b642d10b30f146ce396de6f0dfa267d_5,%a1
	moveq #0,%d0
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
	cmp.w #0,%a0
	jeq .L6558
.L6559:
	cmp.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6560
	cmp.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6558
.L6560:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6558
	move.l %d0,%a0
	jra .L6559
.L6558:
	move.l %d3,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3494(%a5)
	btst #1,15(%a1)
	jne .L6561
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6562
.L6563:
	cmp.w #0,%a1
	jne .L6566
	move.l %a0,%a1
.L6564:
.L6565:
	move.l (%a0),%a0
	cmp.w #0,%a0
	jeq .L6562
.L6566:
	move.l 4(%a0),%d5
	cmp.l 4(%a1),%d5
	jls .L6565
	move.l %a0,%a1
	jra .L6565
.L6562:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L6834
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
	jeq .L6561
.L6568:
	and.w #65528,%d3
	tst.l -3498(%a5)
	jeq .L6569
	add.l #-12288,%d3
	move.l %d3,-3494(%a5)
.L6569:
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
	jne .L6570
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
	jcs .L6835
	add.l #-12288,%d0
	move.l %d0,-3498(%a5)
	moveq #4,%d0
	move.l %d0,-3450(%a5)
	move.l %a5,%d0
	add.l #-3450,%d0
	move.l -3498(%a5),%d0
	moveq #0,%d1
	move.l -3450(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
.L6570:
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
	moveq #0,%d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7REQUEST,%a1
	moveq #0,%d1
	move.l -3470(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6572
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
.L6572:
	tst.l -3502(%a5)
	jeq .L6711
	move.l -3502(%a5),-3310(%a5)
	move.l -3494(%a5),-3306(%a5)
	move.l %a4,-3298(%a5)
	move.l -3498(%a5),-3294(%a5)
	move.l %d2,-3286(%a5)
	cmp.l #12287,-3494(%a5)
	jls .L6711
	move.l -3502(%a5),%d5
	add.l #6144,%d5
	move.l %d5,-3484(%a5)
	move.l #12288,-3302(%a5)
	pea 2.w
	move.l -3502(%a5),-(%sp)
	pea 2.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCsiFtEXcKcduk_10amiga_bare5parts9read_well
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jne .L6711
	cmp.l #1023,-3498(%a5)
	jls .L6711
	move.l #1024,-3290(%a5)
	cmp.w #0,%a4
	jeq .L6711
	pea 1024.w
	move.l -3502(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr memcpy
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 1(%a4),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a4),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a4),%d0
	lea (12,%sp),%sp
	cmp.l #1195462228,%d0
	jne .L6711
	moveq #0,%d0
	move.b 4(%a4),%d0
	lsl.l #8,%d0
	or.b 5(%a4),%d0
	cmp.w #3,%d0
	jne .L6711
	cmp.b #63,9(%a4)
	jhi .L6711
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
.L6574:
	move.l -3538(%a5),%d3
	moveq #0,%d4
	move.b 9(%a4),%d4
	cmp.l %d4,%d3
	jcc .L6575
	move.l %d3,%d4
.L6575:
	tst.l %d4
	jne .L6836
.L6578:
	move.l -3530(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3530(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3538(%a5)
	move.l -3542(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3542(%a5)
	move.l -3530(%a5),%a0
	cmp.l -3510(%a5),%a0
	jne .L6574
.L6838:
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
	lea f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4need,%a4
	jsr (%a4)
	move.l -3376(%a5),%d2
	lea (24,%sp),%sp
	jeq .L6711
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
	cmp.w #0,%a2
	jeq .L6711
	move.l -3306(%a5),%d4
	move.l -3302(%a5),%d3
	move.l %d4,%d0
	sub.l %d3,%d0
	cmp.l #14399,%d0
	jhi .L6837
.L6573:
.L6710:
.L6711:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6561:
	clr.l -3498(%a5)
	sub.l %a4,%a4
	jra .L6569
.L6836:
	clr.l %d6
	clr.l %d7
	moveq #0,%d2
	lea (-2300,%a5),%a0
	move.l %a0,-3518(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a3
	lea (-2566,%a5),%a1
	move.l %a1,-3522(%a5)
	lea (-3096,%a5),%a0
	move.l %a0,-3526(%a5)
	lea (-3164,%a5),%a2
	move.l %d4,-3514(%a5)
.L6577:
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
	jne .L6731
	move.w %a6,%d1
	cmp.b %d1,%d4
	jeq .L6717
.L6731:
	addq.l #1,%d2
	move.l -3542(%a5),%d5
	or.l %d6,%d5
	move.l %d5,-3228(%a5)
	move.l -3538(%a5),%d0
	or.l %d7,%d0
	move.l %d0,-3224(%a5)
	lea (-3228,%a5),%a0
	move.l %a0,-3546(%a5)
	lea (-1328,%a5),%a6
.L6580:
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
	jne .L6580
	moveq #1,%d0
	add.l #0,%d7
	addx.l %d0,%d6
	cmp.l -3514(%a5),%d2
	jne .L6577
	move.l -3530(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3530(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3538(%a5)
	move.l -3542(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3542(%a5)
	move.l -3530(%a5),%a0
	cmp.l -3510(%a5),%a0
	jne .L6574
	jra .L6838
.L6717:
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
	move.l -3530(%a5),%a0
	cmp.l -3510(%a5),%a0
	jne .L6574
	jra .L6838
.L6837:
	move.l -3310(%a5),%d6
	jeq .L6711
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
	jls .L6711
	add.l %d6,%d0
	move.l %d0,-3534(%a5)
	move.l %d3,%a3
	lea (14984,%a3),%a3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.w #135,%a6
	jls .L6839
	sub.l %a3,%d4
	moveq #79,%d0
	cmp.l %d4,%d0
	jcc .L6711
	add.l #15064,%d3
	move.l %d3,-3302(%a5)
	add.l %d6,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 68(%a2),%d0
	move.b %d0,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_0
	move.b 69(%a2),%d0
	move.b %d0,g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_1
	move.l (%a0),%a0
	moveq #0,%d1
	move.b 72(%a2),%d1
	lsl.l #8,%d1
	or.b 73(%a2),%d1
	moveq #0,%d0
	move.b 74(%a2),%d0
	lsl.l #8,%d0
	or.b 75(%a2),%d0
	lea (4,%a0),%a1
	move.w %d1,(%a1)
	lea (6,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 76(%a2),%d1
	lsl.l #8,%d1
	or.b 77(%a2),%d1
	moveq #0,%d0
	move.b 78(%a2),%d0
	lsl.l #8,%d0
	or.b 79(%a2),%d0
	lea (8,%a0),%a1
	move.w %d1,(%a1)
	lea (10,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 80(%a2),%d1
	lsl.l #8,%d1
	or.b 81(%a2),%d1
	moveq #0,%d0
	move.b 82(%a2),%d0
	lsl.l #8,%d0
	or.b 83(%a2),%d0
	lea (12,%a0),%a1
	move.w %d1,(%a1)
	lea (14,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 84(%a2),%d1
	lsl.l #8,%d1
	or.b 85(%a2),%d1
	moveq #0,%d0
	move.b 86(%a2),%d0
	lsl.l #8,%d0
	or.b 87(%a2),%d0
	lea (16,%a0),%a1
	move.w %d1,(%a1)
	lea (18,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 88(%a2),%d1
	lsl.l #8,%d1
	or.b 89(%a2),%d1
	moveq #0,%d0
	move.b 90(%a2),%d0
	lsl.l #8,%d0
	or.b 91(%a2),%d0
	lea (20,%a0),%a1
	move.w %d1,(%a1)
	lea (22,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 92(%a2),%d1
	lsl.l #8,%d1
	or.b 93(%a2),%d1
	moveq #0,%d0
	move.b 94(%a2),%d0
	lsl.l #8,%d0
	or.b 95(%a2),%d0
	lea (24,%a0),%a1
	move.w %d1,(%a1)
	lea (26,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 96(%a2),%d1
	lsl.l #8,%d1
	or.b 97(%a2),%d1
	moveq #0,%d0
	move.b 98(%a2),%d0
	lsl.l #8,%d0
	or.b 99(%a2),%d0
	lea (28,%a0),%a1
	move.w %d1,(%a1)
	lea (30,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 100(%a2),%d1
	lsl.l #8,%d1
	or.b 101(%a2),%d1
	moveq #0,%d0
	move.b 102(%a2),%d0
	lsl.l #8,%d0
	or.b 103(%a2),%d0
	lea (32,%a0),%a1
	move.w %d1,(%a1)
	lea (34,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 104(%a2),%d1
	lsl.l #8,%d1
	or.b 105(%a2),%d1
	moveq #0,%d0
	move.b 106(%a2),%d0
	lsl.l #8,%d0
	or.b 107(%a2),%d0
	lea (36,%a0),%a1
	move.w %d1,(%a1)
	lea (38,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 108(%a2),%d1
	lsl.l #8,%d1
	or.b 109(%a2),%d1
	moveq #0,%d0
	move.b 110(%a2),%d0
	lsl.l #8,%d0
	or.b 111(%a2),%d0
	lea (40,%a0),%a1
	move.w %d1,(%a1)
	lea (42,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 112(%a2),%d1
	lsl.l #8,%d1
	or.b 113(%a2),%d1
	moveq #0,%d0
	move.b 114(%a2),%d0
	lsl.l #8,%d0
	or.b 115(%a2),%d0
	lea (44,%a0),%a1
	move.w %d1,(%a1)
	lea (46,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 116(%a2),%d1
	lsl.l #8,%d1
	or.b 117(%a2),%d1
	moveq #0,%d0
	move.b 118(%a2),%d0
	lsl.l #8,%d0
	or.b 119(%a2),%d0
	lea (48,%a0),%a1
	move.w %d1,(%a1)
	lea (50,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 120(%a2),%d1
	lsl.l #8,%d1
	or.b 121(%a2),%d1
	moveq #0,%d0
	move.b 122(%a2),%d0
	lsl.l #8,%d0
	or.b 123(%a2),%d0
	lea (52,%a0),%a1
	move.w %d1,(%a1)
	lea (54,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 124(%a2),%d1
	lsl.l #8,%d1
	or.b 125(%a2),%d1
	moveq #0,%d0
	move.b 126(%a2),%d0
	lsl.l #8,%d0
	or.b 127(%a2),%d0
	lea (56,%a0),%a1
	move.w %d1,(%a1)
	lea (58,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 128(%a2),%d1
	lsl.l #8,%d1
	or.b 129(%a2),%d1
	moveq #0,%d0
	move.b 130(%a2),%d0
	lsl.l #8,%d0
	or.b 131(%a2),%d0
	lea (60,%a0),%a1
	move.w %d1,(%a1)
	lea (62,%a0),%a1
	move.w %d0,(%a1)
	moveq #0,%d1
	move.b 132(%a2),%d1
	lsl.l #8,%d1
	or.b 133(%a2),%d1
	moveq #0,%d0
	move.b 134(%a2),%d0
	lsl.l #8,%d0
	or.b 135(%a2),%d0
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
	jsr f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-2283(%a5)
	jeq .L6711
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
	jsr f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-3079(%a5)
	jeq .L6711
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
	moveq #64,%d2
	move.l %d2,-796(%a5)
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
	lea f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -812(%a5),-3542(%a5)
	move.l -816(%a5),%d3
	move.l %d3,-(%sp)
	move.l -3542(%a5),-(%sp)
	jsr __mulsi3
	move.w #-40,%a0
	add.l %d0,%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (20,%sp),%sp
	tst.l %d3
	jeq .L6589
	move.l -828(%a5),%d2
	moveq #0,%d7
.L6588:
	addq.l #1,%d7
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l -3542(%a5),%d2
	cmp.l %d3,%d7
	jne .L6588
.L6589:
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
	lea (-3228,%a5),%a0
	move.l %a0,-3530(%a5)
	pea -3228(%a5)
	pea 1.w
	move.l -3506(%a5),%a1
	pea 48(%a1)
	lea f__RNvMs_NtCscXyGWT8FOp7_17amiga_bare_screen6copperINtB4_4ListNtCshLAcUJGhRMX_12amiga_screen6LayoutE7coloursBX_,%a2
	jsr (%a2)
	move.l %d2,-3220(%a5)
	moveq #32,%d0
	move.l %d0,-3216(%a5)
	clr.l -3228(%a5)
	clr.l -3224(%a5)
	move.w #1,-3212(%a5)
	pea -3228(%a5)
	pea 1.w
	move.l -3506(%a5),%a0
	pea 108(%a0)
	jsr (%a2)
	lea (32,%sp),%sp
	move.l -3506(%a5),(%sp)
	jsr f__RNvMs0_CshLAcUJGhRMX_12amiga_screenNtB5_6Screen4dark
	move.l -756(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCscXyGWT8FOp7_17amiga_bare_screen14vertical_blank,g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0
	pea 266.w
	move.l -3506(%a5),-(%sp)
	pea -2832(%a5)
	jsr memcpy
	move.w -840(%a5),%a2
	move.b -575(%a5),%d3
	lea (16,%sp),%sp
	cmp.b #2,%d3
	jeq .L6711
	pea 263.w
	pea -2830(%a5)
	move.l %d6,-(%sp)
	jsr memcpy
	move.w -1816(%a5),%d2
	move.w -1814(%a5),%d7
	pea 484.w
	pea -1812(%a5)
	move.l %d4,-(%sp)
	jsr memcpy
	lea (24,%sp),%sp
	cmp.w #2,%d2
	jeq .L6711
	pea 484.w
	move.l %d4,-(%sp)
	pea -1324(%a5)
	jsr memcpy
	pea 263.w
	move.l %d6,-(%sp)
	pea -2564(%a5)
	jsr memcpy
	move.w %d2,-1328(%a5)
	move.w %d7,-1326(%a5)
	move.w %a2,-2566(%a5)
	move.b %d3,-2301(%a5)
	move.w #255,14676126
	moveq #4,%d3
	move.l %d3,-3164(%a5)
	move.l -3526(%a5),%d2
	move.l -3164(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
	move.l -3506(%a5),%a0
	clr.l (%a0)
	clr.l 4(%a0)
	moveq #1,%d4
	move.l %d4,8(%a0)
	clr.l 12(%a0)
	clr.l 16(%a0)
	clr.l 20(%a0)
	clr.l 24(%a0)
	clr.l 28(%a0)
	clr.l 32(%a0)
	clr.w 36(%a0)
	clr.l -802(%a5)
	clr.l -798(%a5)
	moveq #1,%d6
	move.l %d6,-794(%a5)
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
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d1
	move.l %d1,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d2
	move.l %d2,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+46
	pea 152.w
	move.l %a0,-(%sp)
	pea g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d3
	move.l %d3,-3228(%a5)
	move.l -3530(%a5),%d2
	move.l -3228(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1
	move.l -1244(%a5),%a2
	move.l -1240(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d0
	cmp.l %d4,%d0
	jcc .L6590
	move.b 9(%a2),%d6
	move.l -3306(%a5),-3534(%a5)
	move.l -3302(%a5),-3542(%a5)
	tst.b %d6
	jne .L6840
	moveq #0,%d0
	sub.l %a6,%a6
.L6591:
	move.l -3310(%a5),%d6
	move.l -3542(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3302(%a5)
	tst.l %d6
	jeq .L6598
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	pea -3360(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -3534(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jls .L6598
	move.l -3542(%a5),%d3
	add.l %d6,%d3
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,-3539(%a5)
	move.l %d3,%d7
	and.l #16777215,%d7
	move.l -3360(%a5),-3534(%a5)
	move.l %d2,%d1
	add.l #5632,%d1
	move.l %d1,-3302(%a5)
	lea (-3228,%a5),%a2
	moveq #0,%d4
.L6599:
	pea 16.w
	pea .LC0
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d4
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d0
	cmp.l %d4,%d0
	jne .L6599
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
	pea -3228(%a5)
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
	move.l -3534(%a5),-290(%a5)
	move.b -3539(%a5),-262(%a5)
	clr.w %d7
	swap %d7
	move.b %d7,-261(%a5)
	move.w %d3,-260(%a5)
	move.l %a6,-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCshaX9814fGzs_10amiga_game4play4GAME,-286(%a5)
	moveq #1,%d6
	move.l %d6,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d7
	move.l %d7,-274(%a5)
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
	move.l #g__RNvNtCshaX9814fGzs_10amiga_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_c7c6ed9e64444180570fa4ede5a06f5e_17,-3336(%a5)
	moveq #35,%d1
	move.l %d1,-3332(%a5)
	clr.b -3328(%a5)
	lea (-3336,%a5),%a0
	move.l %a0,-3278(%a5)
	moveq #1,%d2
	move.l %d2,-3274(%a5)
	clr.w -3280(%a5)
	move.b #2,-3282(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d3
	add.l #-3282,%d3
	lea f__RNvMs_NtCshLAcUJGhRMX_12amiga_screen5boardNtB6_6Screen5board,%a2
	move.l -3488(%a5),%d4
.L6600:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6600
	move.l %a5,%d4
	add.l #-3336,%d4
	move.l %a5,%d6
	add.l #-3344,%d6
	lea f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game,%a6
	move.l %a5,%d7
	add.l #-3368,%d7
.L6601:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d4,-(%sp)
	jsr (%a4)
	move.l -3336(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jeq .L6841
.L6602:
	move.l -3332(%a5),%d2
	move.l %a2,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3344(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6842
	move.l %d0,-274(%a5)
	move.l -3340(%a5),-270(%a5)
	tst.l %d2
	jeq .L6843
	moveq #0,%d2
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
	jeq .L6609
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d7,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	tst.l -3368(%a5)
	jeq .L6844
.L6609:
	moveq #2,%d0
	cmp.l -2526(%a5),%d0
	jcc .L6845
	move.l -2530(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L6846
.L6613:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jeq .L6847
.L6611:
	moveq #4,%d0
	move.l %d0,-3164(%a5)
	move.l -3526(%a5),%d5
	move.l -3164(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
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
	moveq #1,%d7
	move.l %d7,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+30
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
	moveq #4,%d0
	move.l %d0,-3228(%a5)
	move.l -3530(%a5),%d5
	move.l -3228(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l -3506(%a5),-(%sp)
	jsr memset
	and.l #255,%d2
	lea g_switch_table_amiga_main_9,%a0
	moveq #0,%d1
	move.b (%a0,%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6681
	lsl.l #2,%d2
	lea g_switch_table_amiga_main,%a0
	move.l (%a0,%d2.l),%a0
	add.l %a0,%d1
	moveq #0,%d0
.L6684:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6685
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6685:
	cmp.l %d1,%a0
	jne .L6684
.L6681:
	move.l -760(%a5),%d0
	lea g_anon_a5be2e36f8eb05802d6bb79047e33e46_50,%a0
.L6686:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6687
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6687:
	cmp.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_50+6,%a0
	jne .L6686
	move.l -3494(%a5),-(%sp)
	move.l -3506(%a5),-(%sp)
	lea (f__RNvMNtCshaX9814fGzs_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_a5be2e36f8eb05802d6bb79047e33e46_51,%a0
.L6688:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6689
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6689:
	cmp.l #g_anon_a5be2e36f8eb05802d6bb79047e33e46_51+8,%a0
	jne .L6688
	move.l -3498(%a5),-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L6848
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -2538(%a5),%d3
	move.l -2542(%a5),%d4
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6695
	move.l -2554(%a5),%d2
	moveq #0,%d5
.L6694:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d3,%d2
	cmp.l %d4,%d5
	jne .L6694
.L6695:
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
	jne .L6849
	moveq #4,%d2
.L6692:
	move.l %d2,%d6
	lsr.l #4,%d6
	addq.l #1,%d6
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	and.l #15,%d2
	move.l #-32768,%d0
	asr.l %d2,%d0
	and.l #268435455,%d0
	move.l %d0,14676036
	move.l %d6,%d1
	add.l %d6,%d1
	move.l %d7,%d0
	sub.l %d1,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6702
	move.l %d7,%d2
	add.l %d7,%d2
	add.l -2554(%a5),%d2
	or.w #768,%d6
	moveq #0,%d5
.L6701:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d3,%d2
	cmp.l %d4,%d5
	jne .L6701
.L6702:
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
	pea 44.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCscXyGWT8FOp7_17amiga_bare_screen4text4draw
	moveq #15,%d6
	and.l %d0,%d6
	lea (48,%sp),%sp
	sne %d6
	ext.w %d6
	lsr.l #4,%d0
	move.w %d3,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d3,%d1
	asr.w #1,%d1
	move.w %d0,%d5
	sub.w %d6,%d5
	cmp.w %d5,%d1
	jge .L6698
	move.w %d1,%d5
.L6698:
	move.l -2546(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6699
	moveq #14,%d0
.L6699:
	move.w %d0,%d6
	tst.w %d5
	jle .L6706
	cmp.w #2,%d1
	jle .L6706
	move.l -2554(%a5),%a4
	move.w %d5,%a2
	add.w %d5,%a2
	sub.w %a2,%d7
	jsr (%a3)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %a2,%d0
	move.w %d0,14676068
	move.w %d7,14676064
	move.w %d7,14676070
	tst.l %d4
	jeq .L6706
	move.l %d4,-(%sp)
	move.l %d3,%a0
	pea (%a0,%d3.l)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d0,%a4
	move.w %d6,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	or.w %d5,%d0
	move.w %d0,%a2
	moveq #0,%d6
.L6707:
	move.l %d6,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L6850
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d2,14676048
	move.l %a4,14676052
	move.w %a2,14676056
	add.l %d3,%a4
	cmp.l %d4,%d6
	jne .L6707
.L6706:
	jsr (%a3)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
.L6705:
	move.l (%a2),%d1
.L6709:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6709
	move.l (%a2),%d1
	jra .L6709
.L6835:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3498(%a5)
	moveq #4,%d0
	move.l %d0,-3450(%a5)
	move.l %a5,%d0
	add.l #-3450,%d0
	move.l -3498(%a5),%d0
	moveq #0,%d1
	move.l -3450(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
	jra .L6570
.L6834:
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
	jne .L6568
	jra .L6561
.L6844:
	moveq #0,%d2
	move.b -3364(%a5),%d2
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	moveq #0,%d0
	move.b -3363(%a5),%d0
	swap %d0
	clr.w %d0
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	clr.w %d0
	swap %d0
.L6603:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6610
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %d5,-(%sp)
	pea -1328(%a5)
	move.l %d4,-(%sp)
	jsr (%a4)
	move.l -3336(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jne .L6602
.L6841:
	move.b -3332(%a5),%d2
	move.b -3331(%a5),%d0
	jra .L6603
.L6846:
	pea 8.w
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3414,%d2
	move.l #f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press,-3542(%a5)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle,%a6
.L6614:
	move.l %d2,-(%sp)
	move.l -3542(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3414(%a5)
	jne .L6615
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d4
	clr.b -332(%a5)
	tst.b %d0
	jne .L6851
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	jra .L6614
.L6840:
	and.l #255,%d6
	moveq #0,%d2
	sub.l %a6,%a6
	move.l #f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,-3522(%a5)
	move.l %a5,%d7
	add.l #-3326,%d7
.L6593:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	move.l %d7,-(%sp)
	move.l -3522(%a5),%a0
	jsr (%a0)
	lea (16,%sp),%sp
	cmp.b #5,-3316(%a5)
	jne .L6594
	tst.b -3314(%a5)
	jeq .L6852
.L6594:
	cmp.l %d6,%d2
	jne .L6593
.L6597:
	move.l %a6,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -3534(%a5),%d1
	sub.l -3542(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6591
.L6598:
	clr.b %d2
	jra .L6611
.L6849:
	cmp.l #316,%d0
	jls .L6696
	move.l #316,%d0
.L6696:
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6692
.L6852:
	pea 900.w
	move.l -3322(%a5),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d3
	lsl.l #3,%d3
	pea 1.w
	moveq #0,%d0
	move.b -3315(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	lea (-3396,%a5),%a0
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCshaX9814fGzs_10amiga_game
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
	tst.w -3396(%a5)
	jne .L6853
	moveq #0,%d0
.L6595:
	add.l %a1,%d0
	cmp.l %a6,%d0
	jls .L6594
	move.l %d0,%a6
	jra .L6594
.L6850:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d2,14676048
	move.l %a4,14676052
	move.w %a2,14676056
	add.l %d3,%a4
	cmp.l %d4,%d6
	jne .L6707
	jra .L6706
.L6853:
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	move.l %d3,%d1
	lsl.l #8,%d1
	add.l %d1,%d3
	add.l %d3,%d0
	jra .L6595
.L6842:
	move.b -3340(%a5),%d2
	move.b -3339(%a5),%d0
	jra .L6603
.L6615:
	move.l %d2,-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6614
.L6610:
	cmp.b #-1,%d2
	jne .L6611
	jra .L6609
.L6851:
	move.l -306(%a5),%d6
	move.l -310(%a5),%d5
	moveq #0,%d2
	move.b %d4,%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l %a5,%d7
	add.l #-3352,%d7
	move.l %d7,-(%sp)
	jsr (%a4)
	move.l -3352(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6854
.L6620:
	move.l %d0,-274(%a5)
	move.l -3348(%a5),-270(%a5)
	and.w #255,%d4
	move.w %d4,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+252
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
.L6856:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6611
	jra .L6847
.L6854:
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4wait,%a2
.L6619:
	move.b -3348(%a5),%d0
	cmp.b #1,%d0
	jls .L6855
	moveq #0,%d1
	move.b -3347(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -3506(%a5),-(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a4)
	move.l -3352(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6619
	move.l %d0,-274(%a5)
	move.l -3348(%a5),-270(%a5)
	and.w #255,%d4
	move.w %d4,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+252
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
	jra .L6856
.L6847:
	move.l -306(%a5),%a2
	cmp.w #2,6(%a2)
	jeq .L6624
	tst.l 52(%a2)
	jeq .L6624
	cmp.b #-2,34(%a2)
	jeq .L6857
.L6624:
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 24(%a0),-(%sp)
	pea -298(%a5)
	move.l %d3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game
	lea (12,%sp),%sp
	tst.l -3280(%a5)
	sne %d0
	neg.b %d0
	move.b -3282(%a5),%d1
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
	jsr f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press,-3542(%a5)
	move.l -3506(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3534(%a5)
	lea (-3418,%a5),%a1
	move.l %a1,-3522(%a5)
	lea (-3422,%a5),%a0
	move.l %a0,-3518(%a5)
	move.l -3506(%a5),%a4
.L6626:
	pea -3408(%a5)
	move.l -3542(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-3408(%a5)
	jne .L6627
	move.l %a4,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6629
	move.l (%a2),%d4
	move.l -18(%a5),%d6
	move.l %d4,%d3
	sub.l %d6,%d3
	moveq #10,%d0
	cmp.l %d3,%d0
	jcc .L6631
	moveq #10,%d3
.L6631:
	move.l %d4,-18(%a5)
	cmp.l %d4,%d6
	jne .L6721
.L6640:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6633
	and.b #1,%d0
.L6634:
	jeq .L6645
.L6776:
	move.b -2(%a5),%d0
.L6644:
	tst.b %d0
	jne .L6645
	move.l %d4,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L6858
.L6645:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6646
	and.w #255,%d0
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+224
.L6646:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6647
	tst.b %d0
	jne .L6859
.L6648:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jeq .L6654
	move.w -838(%a5),%d2
	clr.l -3514(%a5)
.L6653:
	cmp.w #2,-618(%a5)
	jeq .L6724
	move.l -488(%a5),%a0
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L6860
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L6861
.L6655:
	cmp.w #159,%d2
	jle .L6725
	and.l #65535,%d2
	move.l %d2,%a0
	lea (-160,%a0),%a0
	add.l #-320,%d0
	cmp.l %d0,%a0
	jcc .L6658
	move.l %a0,%d0
.L6658:
	move.l %d0,%d2
	lsl.l #8,%d2
	move.l -246(%a5),%d7
	cmp.l %d4,%d6
	jne .L6862
.L6659:
	move.l %d7,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d5
	jne .L6662
	move.l -3514(%a5),%a0
	cmp.b #1,13(%a0)
	jne .L6662
	tst.b -2(%a5)
	jne .L6662
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,%a0
	move.w 152(%a0),%d0
	add.w %d3,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6662:
	move.l -306(%a5),%a0
	move.w -336(%a5),102(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6663
	or.b %d3,%d0
	jne .L6664
.L6665:
	btst #0,-656(%a5)
	jne .L6669
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6647
	tst.b %d2
	jne .L6863
	move.b -2(%a5),%d2
	jne .L6678
	moveq #0,%d3
.L6712:
	move.b -208(%a5),%d1
	cmp.b #16,%d1
	jhi .L6647
	add.l %d3,%d3
	cmp.b %d2,%d1
	jeq .L6864
.L6674:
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
	jne .L6677
.L6680:
	move.l (%a2),%a0
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6678:
	move.l %a4,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6626
.L6855:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6611
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3506(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6611
	jra .L6847
.L6857:
	move.l -310(%a5),%a0
	move.l 24(%a0),%a1
	moveq #4,%d4
	move.l %d4,-3282(%a5)
	move.l -3282(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	cmp.b #29,%d0
	jhi .L6720
	lea g_switch_table__RNvMNtCsiFtEXcKcduk_10amiga_bare4diskNtB2_4Disk3end,%a0
	moveq #31,%d1
	and.l %d0,%d1
	move.b (%a0,%d1.l),%d1
.L6625:
	move.b %d1,34(%a2)
	move.b %d0,35(%a2)
.L6870:
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 24(%a0),-(%sp)
	pea -298(%a5)
	move.l %d3,-(%sp)
	jsr f__RNvMNtCsiFtEXcKcduk_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCshaX9814fGzs_10amiga_game
	lea (12,%sp),%sp
	tst.l -3280(%a5)
	sne %d0
	neg.b %d0
	move.b -3282(%a5),%d1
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
	jsr f__RINvNtCshaX9814fGzs_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsiFtEXcKcduk_10amiga_bare5input5press,-3542(%a5)
	move.l -3506(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3534(%a5)
	lea (-3418,%a5),%a1
	move.l %a1,-3522(%a5)
	lea (-3422,%a5),%a0
	move.l %a0,-3518(%a5)
	move.l -3506(%a5),%a4
	jra .L6626
.L6721:
	moveq #0,%d2
	move.b -655(%a5),%d5
	and.b #1,%d5
.L6632:
	addq.l #1,%d2
	move.b -1(%a5),%d0
	tst.b %d5
	jeq .L6722
.L6866:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6723
.L6867:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L6865
.L6637:
	cmp.l %d3,%d2
	jcc .L6640
	addq.l #1,%d2
	move.b -1(%a5),%d0
	tst.b %d5
	jne .L6866
.L6722:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L6867
.L6723:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6637
.L6865:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	move.l %a4,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6629
	btst #0,%d0
	jne .L6640
	cmp.l %d3,%d2
	jcc .L6640
	move.b -655(%a5),%d5
	and.b #1,%d5
	jra .L6632
.L6859:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a0
	move.b -653(%a5),%d0
	lea (6,%a4),%a1
	move.l %a1,-3514(%a5)
.L6650:
	move.l -3514(%a5),%a1
	cmp.b 12(%a1),%d0
	jeq .L6868
	moveq #16,%d1
	add.l %d1,-3514(%a5)
	cmp.l -3514(%a5),%a0
	jne .L6650
	jra .L6648
.L6724:
	move.l #320,%d0
	jra .L6655
.L6633:
	move.b %d0,%d2
	and.b #1,%d2
	move.l %a4,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6645
	tst.b %d2
	jne .L6776
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6644
.L6627:
	pea -3408(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6626
.L6654:
	move.w -242(%a5),%d2
	add.w #160,%d2
	clr.l -3514(%a5)
	moveq #1,%d5
	jra .L6653
.L6862:
	tst.w %d1
	jne .L6726
	moveq #22,%d6
	moveq #0,%d4
.L6661:
	addq.l #1,%d4
	move.l %d6,-(%sp)
	move.l %d2,%d1
	sub.l %d7,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	asr.l #8,%d0
	add.l %d0,%d7
	cmp.l %d3,%d4
	jne .L6661
	move.l %d7,-246(%a5)
	jra .L6659
.L6669:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6678
	move.b -658(%a5),%d2
	moveq #0,%d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6712
.L6647:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6725:
	moveq #0,%d2
	move.l -246(%a5),%d7
	cmp.l %d4,%d6
	jeq .L6659
	jra .L6862
.L6663:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6665
.L6664:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L6869
	moveq #0,%d2
	clr.b %d3
.L6667:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3418(%a5)
	move.l -3522(%a5),%d5
	move.l -3418(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8
	move.l -3476(%a5),g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3422(%a5)
	move.l -3518(%a5),%d2
	move.l -3422(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6665
.L6726:
	moveq #11,%d6
	moveq #0,%d4
	jra .L6661
.L6629:
	move.b %d1,%d2
	jra .L6611
.L6869:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3390,%a5),%a0
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4find_llvm_3359195370253076553
	lea (16,%sp),%sp
	btst #0,-3389(%a5)
	jeq .L6665
	move.l -3388(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store5bytes_llvm_3359195370253076553
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6665
	move.l %d1,-3476(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3418(%a5)
	move.l -3522(%a5),%d5
	move.l -3418(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+8
	move.l -3476(%a5),g__RNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3422(%a5)
	move.l -3518(%a5),%d2
	move.l -3422(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6665
.L6863:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6678
	moveq #0,%d3
	move.b %d2,%d3
	jra .L6712
.L6864:
	tst.l %d3
	jeq .L6678
	lea (150,%a4),%a0
	moveq #0,%d0
.L6675:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6674
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6675
	move.l %a4,-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCshaX9814fGzs_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6626
.L6677:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a0
	move.l %a0,-3514(%a5)
	clr.b %d4
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,%a6
.L6679:
	addq.l #2,-3514(%a5)
	move.l -302(%a5),%d5
	move.l -3514(%a5),%a1
	moveq #0,%d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #0,%d2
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
	cmp.l -3514(%a5),%d3
	jeq .L6680
	addq.l #2,-3514(%a5)
	move.l -302(%a5),%d5
	move.l -3514(%a5),%a1
	moveq #0,%d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #0,%d2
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
	cmp.l -3514(%a5),%d3
	jne .L6679
	jra .L6680
.L6868:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jne .L6652
	move.w 4(%a1),%d2
	jra .L6653
.L6858:
	move.b #7,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),-3514(%a5)
	move.l -3514(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
	move.l -302(%a5),%d2
	move.l %d2,%d5
	addq.l #4,%d5
	pea 200.w
	pea 11.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_30_llvm_8383427009569282748
	move.l %d5,%a1
	move.l (%a1),-(%sp)
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l -3514(%a5),-(%sp)
	lea f__RNvMNtCshaX9814fGzs_10amiga_game4rowsNtB2_4Rows3add,%a6
	jsr (%a6)
	pea 207.w
	pea 15.w
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_11_llvm_8383427009569282748
	move.l %d5,%a1
	move.l (%a1),-(%sp)
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l -3514(%a5),-(%sp)
	jsr (%a6)
	lea (48,%sp),%sp
	jra .L6645
.L6652:
	move.w -838(%a5),%d2
	clr.b %d5
	jra .L6653
.L6720:
	moveq #3,%d1
	move.b %d1,34(%a2)
	move.b %d0,35(%a2)
	jra .L6870
.L6861:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L6860:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6845:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6843:
	pea g_anon_1b642d10b30f146ce396de6f0dfa267d_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6848:
	pea g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6590:
	pea g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6839:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	amiga_main, .-amiga_main
	.section	.text.input_events,"ax",@progbits
	.align	2
	.globl	input_events
	.type	input_events, @function
input_events:
	subq.l #8,%sp
	movem.l #12326,-(%sp)
	move.l 32(%sp),%a5
.L6872:
	cmp.w #0,%a5
	jeq .L6871
.L6874:
	cmp.b #1,4(%a5)
	jeq .L6883
.L6875:
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6874
.L6871:
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L6883:
	tst.b 7(%a5)
	jmi .L6875
	btst #1,8(%a5)
	jne .L6875
	moveq #4,%d1
	move.l %d1,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6876
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d0
	move.l %d0,%a6
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lsl.l #2,%d0
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %d2,(%a2)
	move.b %d1,(%a1)
.L6876:
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6874
	jra .L6871
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12344,-(%sp)
.L6885:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a0
	move.l %d0,%d2
	sub.l %d1,%d2
	ext.w %d2
	lea (%a0,%d2.w),%a0
	cmp.w #0,%a0
	jlt .L6903
	cmp.w #319,%a0
	jls .L6887
	move.w #319,%a0
.L6887:
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	ext.w %d0
	move.l %d2,%a4
	lea (%a4,%d0.w),%a3
	move.l %a3,%d2
	jmi .L6904
	cmp.w #255,%a3
	jls .L6889
	moveq #0,%d2
	not.b %d2
.L6889:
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
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L6891
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d0
	move.b %d0,%d2
	addq.b #1,%d2
	and.b #15,%d2
	move.b g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,20(%sp)
	cmp.b 20(%sp),%d2
	jeq .L6891
	and.l #255,%d0
	move.l %d0,%a3
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lsl.l #2,%d0
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a4
	move.l %d3,(%a4)
	move.b %d2,(%a2)
.L6891:
	move.w %a1,%d0
	and.b %d0,%d1
	jeq .L6894
	lea g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsiFtEXcKcduk_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6894
	and.l #255,%d0
	move.l %d0,%a2
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lsl.l #2,%d0
	add.l #g__RNvNtCsiFtEXcKcduk_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %a0,(%a2)
	move.b %d1,(%a1)
.L6894:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L6896
	jsr f__RNvCscXyGWT8FOp7_17amiga_bare_screen14vertical_blank
.L6896:
	move.l g__RNvNtCsiFtEXcKcduk_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L6884
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	jra f__RNvYNCNvNtCsiJveZ26Q5aA_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L6897:
.L6884:
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	rts
.L6904:
	moveq #0,%d2
	jra .L6889
.L6903:
	sub.l %a0,%a0
	jra .L6887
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
.L6906:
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
.L6909:
	btst #5,%d0
	jne .L6910
	tst.l %d0
	jne .L6917
	move.l %d1,%d0
	move.l %a0,%d1
.L6911:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6910:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	moveq #0,%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6917:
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
	lea (-16,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 60(%sp),%d5
	move.l 68(%sp),%d4
.L6919:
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
.L6922:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L6928
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jlt .L6929
.L6924:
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
	jmi .L6930
.L6921:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6930:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6929:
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
	jpl .L6921
	jra .L6930
.L6928:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jge .L6924
	jra .L6929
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
.L6932:
	btst #5,%d0
	jne .L6933
	tst.l %d0
	jne .L6940
	move.l %d1,%d0
	move.l %a0,%d1
.L6934:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6933:
	and.l #31,%d0
	lsr.l %d0,%d1
	moveq #0,%d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6940:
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
.L6942:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L6948
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L6949
.L6944:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L6950
.L6941:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6950:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6949:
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
	jge .L6941
	jra .L6950
.L6948:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L6944
	jra .L6949
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L6952:
	btst #5,%d1
	jne .L6953
	tst.l %d1
	jne .L6960
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L6954:
	move.l (%sp)+,%d2
	rts
.L6953:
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
.L6960:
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
.L6962:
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
	.section	.rodata.g_anon_d8eda730c1b4c9d655022ac10473df74_6,"a"
	.align	2
	.type	g_anon_d8eda730c1b4c9d655022ac10473df74_6, @object
	.size	g_anon_d8eda730c1b4c9d655022ac10473df74_6, 16
g_anon_d8eda730c1b4c9d655022ac10473df74_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_d8eda730c1b4c9d655022ac10473df74_4,"a"
	.align	2
	.type	g_anon_d8eda730c1b4c9d655022ac10473df74_4, @object
	.size	g_anon_d8eda730c1b4c9d655022ac10473df74_4, 16
g_anon_d8eda730c1b4c9d655022ac10473df74_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_d8eda730c1b4c9d655022ac10473df74_3,"a"
	.align	2
	.type	g_anon_d8eda730c1b4c9d655022ac10473df74_3, @object
	.size	g_anon_d8eda730c1b4c9d655022ac10473df74_3, 16
g_anon_d8eda730c1b4c9d655022ac10473df74_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCscXyGWT8FOp7_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0, 4
g__RNvCscXyGWT8FOp7_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_8b1e7af295ab72c60f9597e57c98ead2_9,"a"
	.align	2
	.type	g_anon_8b1e7af295ab72c60f9597e57c98ead2_9, @object
	.size	g_anon_8b1e7af295ab72c60f9597e57c98ead2_9, 20
g_anon_8b1e7af295ab72c60f9597e57c98ead2_9:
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
	.section	.rodata.g_anon_8b1e7af295ab72c60f9597e57c98ead2_7,"a"
	.type	g_anon_8b1e7af295ab72c60f9597e57c98ead2_7, @object
	.size	g_anon_8b1e7af295ab72c60f9597e57c98ead2_7, 1
g_anon_8b1e7af295ab72c60f9597e57c98ead2_7:
	.ascii	">"
	.section	.rodata.g_anon_8b1e7af295ab72c60f9597e57c98ead2_6,"a"
	.type	g_anon_8b1e7af295ab72c60f9597e57c98ead2_6, @object
	.size	g_anon_8b1e7af295ab72c60f9597e57c98ead2_6, 1
g_anon_8b1e7af295ab72c60f9597e57c98ead2_6:
	.ascii	"<"
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_21,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_21, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_21, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_20,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_20, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_20, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_19,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_19, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_19, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_16,"a"
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_16, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_16, 2
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_15,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_15, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_15, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_14,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_14, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_14, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_13,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_13, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_13, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_11,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_11, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_11, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_8,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_8, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_8, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_6,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_6, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_6, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_4,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_4, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_4, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_3,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_3, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_3, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_6ebd7fd1adefbfd281b3bc845bd68666_1,"a"
	.align	2
	.type	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_1, @object
	.size	g_anon_6ebd7fd1adefbfd281b3bc845bd68666_1, 16
g_anon_6ebd7fd1adefbfd281b3bc845bd68666_1:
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
	.long	g_anon_a5be2e36f8eb05802d6bb79047e33e46_46
	.long	g_anon_a5be2e36f8eb05802d6bb79047e33e46_47
	.long	g_anon_a5be2e36f8eb05802d6bb79047e33e46_48
	.long	g_anon_a5be2e36f8eb05802d6bb79047e33e46_49
	.section	.bss.g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553,"aw",@nobits
	.align	2
	.type	g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553, @object
	.size	g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553, 256
g__RNvNtCshaX9814fGzs_10amiga_game4told4TOLD_llvm_3359195370253076553:
	.zero	256
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_51,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_51, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_51, 8
g_anon_a5be2e36f8eb05802d6bb79047e33e46_51:
	.ascii	", other "
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_50,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_50, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_50, 6
g_anon_a5be2e36f8eb05802d6bb79047e33e46_50:
	.ascii	" Chip "
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_49,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_49, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_49, 25
g_anon_a5be2e36f8eb05802d6bb79047e33e46_49:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_48,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_48, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_48, 27
g_anon_a5be2e36f8eb05802d6bb79047e33e46_48:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_47,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_47, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_47, 34
g_anon_a5be2e36f8eb05802d6bb79047e33e46_47:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_46,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_46, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_46, 18
g_anon_a5be2e36f8eb05802d6bb79047e33e46_46:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_43_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_43_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_43_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_43_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_42_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_42_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_42_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_42_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_41_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_40_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_40_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_40_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_40_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_39_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_39_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_39_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_39_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_37_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_35_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_35_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_35_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_35_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_34_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_34_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_34_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_34_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_32,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_32, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_32, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_32:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_31_llvm_8383427009569282748,"a"
	.align	2
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_31_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_31_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_31_llvm_8383427009569282748:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_30_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_30_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_30_llvm_8383427009569282748, 11
g_anon_a5be2e36f8eb05802d6bb79047e33e46_30_llvm_8383427009569282748:
	.ascii	"Begin again"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_29_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_29_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_29_llvm_8383427009569282748, 20
g_anon_a5be2e36f8eb05802d6bb79047e33e46_29_llvm_8383427009569282748:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_28_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_28_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_28_llvm_8383427009569282748, 41
g_anon_a5be2e36f8eb05802d6bb79047e33e46_28_llvm_8383427009569282748:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_27_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_27_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_27_llvm_8383427009569282748, 39
g_anon_a5be2e36f8eb05802d6bb79047e33e46_27_llvm_8383427009569282748:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_26_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_26_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_26_llvm_8383427009569282748, 45
g_anon_a5be2e36f8eb05802d6bb79047e33e46_26_llvm_8383427009569282748:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_25_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_25_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_25_llvm_8383427009569282748, 48
g_anon_a5be2e36f8eb05802d6bb79047e33e46_25_llvm_8383427009569282748:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_24_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_24_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_24_llvm_8383427009569282748, 38
g_anon_a5be2e36f8eb05802d6bb79047e33e46_24_llvm_8383427009569282748:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_23_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_23_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_23_llvm_8383427009569282748, 47
g_anon_a5be2e36f8eb05802d6bb79047e33e46_23_llvm_8383427009569282748:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_22_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_22_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_22_llvm_8383427009569282748, 48
g_anon_a5be2e36f8eb05802d6bb79047e33e46_22_llvm_8383427009569282748:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_21_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_21_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_21_llvm_8383427009569282748, 45
g_anon_a5be2e36f8eb05802d6bb79047e33e46_21_llvm_8383427009569282748:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_20_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_20_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_20_llvm_8383427009569282748, 43
g_anon_a5be2e36f8eb05802d6bb79047e33e46_20_llvm_8383427009569282748:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_19_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_19_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_19_llvm_8383427009569282748, 15
g_anon_a5be2e36f8eb05802d6bb79047e33e46_19_llvm_8383427009569282748:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_18_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_18_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_18_llvm_8383427009569282748, 9
g_anon_a5be2e36f8eb05802d6bb79047e33e46_18_llvm_8383427009569282748:
	.ascii	"No, go on"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_17_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_17_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_17_llvm_8383427009569282748, 39
g_anon_a5be2e36f8eb05802d6bb79047e33e46_17_llvm_8383427009569282748:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_16_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_16_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_16_llvm_8383427009569282748, 8
g_anon_a5be2e36f8eb05802d6bb79047e33e46_16_llvm_8383427009569282748:
	.ascii	"Sound on"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_15_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_15_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_15_llvm_8383427009569282748, 9
g_anon_a5be2e36f8eb05802d6bb79047e33e46_15_llvm_8383427009569282748:
	.ascii	"Sound off"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_14_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_14_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_14_llvm_8383427009569282748, 4
g_anon_a5be2e36f8eb05802d6bb79047e33e46_14_llvm_8383427009569282748:
	.ascii	"Load"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_13_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_13_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_13_llvm_8383427009569282748, 4
g_anon_a5be2e36f8eb05802d6bb79047e33e46_13_llvm_8383427009569282748:
	.ascii	"Save"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_12_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_12_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_12_llvm_8383427009569282748, 16
g_anon_a5be2e36f8eb05802d6bb79047e33e46_12_llvm_8383427009569282748:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_11_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_11_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_11_llvm_8383427009569282748, 15
g_anon_a5be2e36f8eb05802d6bb79047e33e46_11_llvm_8383427009569282748:
	.ascii	"About this game"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748, 11
g_anon_a5be2e36f8eb05802d6bb79047e33e46_10_llvm_8383427009569282748:
	.ascii	"How to play"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_9_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_9_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_9_llvm_8383427009569282748, 10
g_anon_a5be2e36f8eb05802d6bb79047e33e46_9_llvm_8383427009569282748:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_8_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_8_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_8_llvm_8383427009569282748, 20
g_anon_a5be2e36f8eb05802d6bb79047e33e46_8_llvm_8383427009569282748:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_a5be2e36f8eb05802d6bb79047e33e46_7_llvm_8383427009569282748,"a"
	.type	g_anon_a5be2e36f8eb05802d6bb79047e33e46_7_llvm_8383427009569282748, @object
	.size	g_anon_a5be2e36f8eb05802d6bb79047e33e46_7_llvm_8383427009569282748, 5
g_anon_a5be2e36f8eb05802d6bb79047e33e46_7_llvm_8383427009569282748:
	.ascii	"Begin"
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_15,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_15, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_15, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_12_llvm_3359195370253076553,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_12_llvm_3359195370253076553, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_12_llvm_3359195370253076553, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_12_llvm_3359195370253076553:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\266"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_10,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_10, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_10, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"q"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_9_llvm_3359195370253076553,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_9_llvm_3359195370253076553, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_9_llvm_3359195370253076553, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_9_llvm_3359195370253076553:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\203"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_8_llvm_3359195370253076553,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_8_llvm_3359195370253076553, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_8_llvm_3359195370253076553, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_8_llvm_3359195370253076553:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\221"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_7,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_7, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_7, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\315"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_6,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_6, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_6, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"N"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_5_llvm_3359195370253076553,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_5_llvm_3359195370253076553, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_5_llvm_3359195370253076553, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_5_llvm_3359195370253076553:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"`"
	.zero	3
	.section	.rodata.g_anon_cd0702fffb20c67eee7069a9d6442231_4_llvm_3359195370253076553,"a"
	.align	2
	.type	g_anon_cd0702fffb20c67eee7069a9d6442231_4_llvm_3359195370253076553, @object
	.size	g_anon_cd0702fffb20c67eee7069a9d6442231_4_llvm_3359195370253076553, 16
g_anon_cd0702fffb20c67eee7069a9d6442231_4_llvm_3359195370253076553:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"R"
	.zero	3
	.section	.rodata.g__RNvNtCshaX9814fGzs_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCshaX9814fGzs_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCshaX9814fGzs_10amiga_game5check5RIGHT, 784
g__RNvNtCshaX9814fGzs_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCshaX9814fGzs_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCshaX9814fGzs_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCshaX9814fGzs_10amiga_game5check5ASKED, 56
g__RNvNtCshaX9814fGzs_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCshaX9814fGzs_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCshaX9814fGzs_10amiga_game4play4GAME, @object
	.size	g__RNvNtCshaX9814fGzs_10amiga_game4play4GAME, 2344
g__RNvNtCshaX9814fGzs_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51,"a"
	.align	2
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51, 32
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_51:
	.long	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_49
	.zero	3
	.ascii	"!"
	.long	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_50,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_50, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_50, 23
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_49,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_49, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_49, 33
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_48,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_48, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_48, 22
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_47,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_47, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_47, 30
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_39,"a"
	.align	2
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_39, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_39, 16
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_37,"a"
	.align	2
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_37, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_37, 16
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_36,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_36, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_36, 7
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_36:
	.ascii	"The End"
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_35,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_35, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_35, 22
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_34,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_34, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_34, 12
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_33,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_33, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_33, 14
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_32,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_32, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_32, 4
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_32:
	.ascii	" of "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_31,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_31, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_31, 17
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_30,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_30, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_30, 12
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_29,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_29, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_29, 25
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_28,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_28, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_28, 38
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_27,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_27, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_27, 14
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_26,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_26, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_26, 9
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_26:
	.ascii	" free of "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25, 13
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_24,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_24, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_24, 5
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_22,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_22, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_22, 19
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_21,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_21, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_21, 18
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_20,"a"
	.align	2
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_20, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_20, 16
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_19,"a"
	.align	2
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_19, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_19, 16
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_17,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_17, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_17, 35
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_16,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_16, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_16, 46
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_15,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_15, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_15, 16
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_14,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_14, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_14, 12
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_11,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_11, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_11, 18
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_10,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_10, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_10, 11
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_9,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_9, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_9, 6
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_8,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_8, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_8, 7
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_6,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_6, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_6, 23
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_c7c6ed9e64444180570fa4ede5a06f5e_5,"a"
	.type	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_5, @object
	.size	g_anon_c7c6ed9e64444180570fa4ede5a06f5e_5, 12
g_anon_c7c6ed9e64444180570fa4ede5a06f5e_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCshaX9814fGzs_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCshaX9814fGzs_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCshaX9814fGzs_10amiga_game4play4ROWS, 2252
g__RNvNtCshaX9814fGzs_10amiga_game4play4ROWS:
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
