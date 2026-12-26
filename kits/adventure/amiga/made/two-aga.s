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
	.section	.text.f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press, @function
f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a0
.L12:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,%a1
	move.b (%a1),%d0
	move.b g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,%d1
	cmp.b %d0,%d1
	jeq .L20
	moveq #15,%d1
	and.l %d0,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,%a2
	move.b (%a2),10(%sp)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES(%d1.l*4),%a2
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
	.size	f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press, .-f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press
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
	.section	.text.f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor, @function
f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a0
.L81:
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a5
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
	.size	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor, .-f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	.section	.text.f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read, @function
f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read:
	subq.l #8,%sp
	movem.l #8230,-(%sp)
	move.l %a0,%a2
	move.l 28(%sp),%a0
.L89:
	tst.b 8(%a0)
	sne %d1
	extb.l %d1
	neg.l %d1
	lsl.l #2,%d1
	move.l (%a0,%d1.l),%a5
	tst.l %a5
	jeq .L92
	move.w #2,28(%a5)
	clr.b 30(%a5)
	move.l 32(%sp),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	move.l %d0,44(%a5)
	move.l 36(%sp),40(%a5)
	move.l 40(%sp),36(%a5)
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
	not.b %d1
	and.l %d0,%d1
	cmp.b #28,%d0
	jeq .L93
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L94
	tst.l %d1
	jeq .L98
	moveq #3,%d1
.L91:
	moveq #24,%d2
	lsl.l %d2,%d0
.L90:
	move.b %d1,(%a2)
	moveq #24,%d1
	lsr.l %d1,%d0
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L92:
	clr.b %d1
	move.b %d1,(%a2)
	moveq #24,%d1
	lsr.l %d1,%d0
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L98:
	move.l 32(%a5),%d0
	st %d1
	move.b %d1,(%a2)
	moveq #24,%d1
	lsr.l %d1,%d0
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L94:
	clr.b %d1
	moveq #24,%d2
	lsl.l %d2,%d0
	jra .L90
.L93:
	moveq #1,%d1
	moveq #24,%d2
	lsl.l %d2,%d0
	jra .L90
	.size	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read, .-f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read
	.section	.text.f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget, @function
f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a0
.L100:
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a5
	tst.l %a5
	jeq .L99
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
.L101:
.L99:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget, .-f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget
	.section	.text.f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select, @function
f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select:
	lea (-12,%sp),%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.b 31(%sp),%d0
	move.w %d0,%a5
.L108:
	jeq .L109
	cmp.b #1,%d0
	jeq .L118
.L110:
	clr.b %d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	lea (12,%sp),%sp
	rts
.L118:
	move.l 24(%sp),%a0
	tst.l 4(%a0)
	jeq .L119
.L109:
	move.w %a5,%d0
	move.l 24(%sp),%a0
	move.b %d0,8(%a0)
	moveq #1,%d0
.L112:
.L120:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	lea (12,%sp),%sp
	rts
.L119:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	moveq #-1,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT+15
	moveq #4,%d1
	move.l %d1,12(%sp)
	moveq #12,%d0
	add.l %sp,%d0
	sub.l %a1,%a1
	move.l 12(%sp),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT+16
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT+24,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT+20
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT+20,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT+28
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk6DRIVE1+14
	moveq #4,%d0
	move.l %d0,8(%sp)
	lea (8,%sp),%a0
	lea g_anon_1f49ad2485b713d6666c69e87817fa99_5,%a0
	moveq #1,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk6DRIVE1,%a1
	clr.l %d1
	move.l 8(%sp),%a6
	move.l (%a6),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L110
	move.l 24(%sp),%a0
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk6DRIVE1,4(%a0)
	move.w %a5,%d0
	move.l 24(%sp),%a0
	move.b %d0,8(%a0)
	moveq #1,%d0
	jra .L120
	.size	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select, .-f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	.section	.text.f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end, @function
f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end:
	subq.l #4,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l %a0,%a5
	move.l 16(%sp),%a0
.L122:
	tst.b 9(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a1
	moveq #4,%d0
	move.l %d0,8(%sp)
	move.l %sp,%d0
	addq.l #8,%d0
	move.l 8(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	cmp.b #29,%d0
	jhi .L124
	moveq #31,%d1
	and.l %d0,%d1
	move.b g_switch_table__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end(%d1.l),%d1
.L123:
	move.b %d1,(%a5)
	move.b %d0,1(%a5)
	move.l %a5,%d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
.L124:
	moveq #3,%d1
	move.b %d1,(%a5)
	move.b %d0,1(%a5)
	move.l %a5,%d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end, .-f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	.section	.text.f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well,"ax",@progbits
	.align	2
	.type	f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well, @function
f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well:
	subq.l #8,%sp
	movem.l #15366,-(%sp)
	move.l 36(%sp),%a0
.L128:
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a5
	tst.l %a5
	jeq .L132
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
	jeq .L131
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
	jeq .L131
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
	jhi .L133
	and.l #31,%d0
	move.b g_switch_table__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well(%d0.l),%d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L131:
	st %d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L132:
	clr.b %d0
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
.L133:
	moveq #3,%d0
.L129:
	movem.l (%sp)+,#24636
	addq.l #8,%sp
	rts
	.size	f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well, .-f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well
	.section	.text.f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes, @function
f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a0
.L140:
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a5
	tst.l %a5
	jeq .L143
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
	jne .L143
	move.l 32(%a5),%d0
.L142:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
.L143:
	clr.l %d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes, .-f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes
	.section	.text.f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait, @function
f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait:
.L147:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L146
	move.w #-31744,14676118
.L149:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L149
	move.w #1024,14676118
.L148:
.L146:
	rts
	.size	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait, .-f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw, @function
f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw:
	lea (-44,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 90(%sp),%d5
	move.w 94(%sp),%d6
.L157:
	move.l 84(%sp),%a3
	move.l 12(%a3),%d3
	move.w %d5,%d0
	asr.w #4,%d0
	and.w #15,%d5
	move.w %d0,%d4
	add.w %d3,%d4
	cmp.w #-1,%d0
	jlt .L192
	clr.w 48(%sp)
	move.w #-1,%a1
.L158:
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
	jge .L159
	move.w %d1,%a0
.L159:
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	move.w %a2,%d1
	cmp.w %a0,%d1
	jge .L156
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,40(%sp)
	jmi .L193
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jlt .L194
.L162:
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L156
.L196:
	moveq #12,%d1
	lsl.w %d1,%d5
	cmp.w %a0,%d4
	jge .L167
	move.l #-65536,68(%sp)
.L164:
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jeq .L156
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jne .L195
.L156:
	movem.l (%sp)+,#3324
	lea (44,%sp),%sp
	rts
.L194:
	move.w %d1,44(%sp)
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L156
	jra .L196
.L193:
	clr.w 40(%sp)
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jge .L162
	jra .L194
.L192:
	move.w %d0,%d7
	not.w %d7
	move.w %d7,48(%sp)
	move.w %d0,%a1
	jra .L158
.L167:
	moveq #-1,%d1
	move.l %d1,68(%sp)
	jra .L164
.L195:
	add.l %d2,%a2
	add.l 60(%sp),%d0
	move.l %d0,36(%sp)
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jeq .L156
	add.l %d2,%a2
	move.l 60(%sp),%d7
	add.l 36(%sp),%d7
	move.l %d7,36(%sp)
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jeq .L156
	add.l %d2,%a2
	move.l 60(%sp),%d1
	add.l %d7,%d1
	move.l %d1,36(%sp)
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jeq .L156
	add.l %d2,%a2
	move.l %a2,44(%sp)
	move.l 36(%sp),%a2
	add.l 60(%sp),%a2
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jeq .L156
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jeq .L156
	moveq #6,%d4
	move.l 32(%sp),%d6
.L165:
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jeq .L156
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jne .L165
	jra .L156
	.size	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw, .-f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip, @function
f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip:
	lea (-28,%sp),%sp
	movem.l #16160,-(%sp)
	move.l 60(%sp),%a0
	move.w 82(%sp),%d2
	move.w 86(%sp),%d6
	move.b 91(%sp),%d4
.L198:
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,%a2
	and.w #15,%d2
	move.w %d0,%d5
	add.w 74(%sp),%d5
	moveq #-1,%d1
	cmp.w %d0,%d1
	jgt .L216
	clr.w 38(%sp)
	move.w #-1,%a1
.L199:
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
	jge .L200
	move.w %d0,%d1
.L200:
	move.w %a2,%d0
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	cmp.w %a2,%d1
	jle .L197
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,28(%sp)
	jmi .L217
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jlt .L218
.L203:
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L197
.L219:
	cmp.w %d1,%d5
	jge .L209
	move.l #-65536,48(%sp)
.L205:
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	clr.w 14676034
	move.l 48(%sp),14676036
	move.l 68(%sp),%d0
	sub.l %d5,%d0
	move.w %d0,14676068
	move.w 42(%sp),14676064
	move.w 42(%sp),14676070
	tst.l 32(%sp)
	jeq .L197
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
.L206:
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L210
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
	jne .L206
.L197:
	movem.l (%sp)+,#1276
	lea (28,%sp),%sp
	rts
.L218:
	move.w %d7,36(%sp)
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L197
	jra .L219
.L217:
	clr.w 28(%sp)
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jge .L203
	jra .L218
.L216:
	not.w %d0
	move.w %d0,38(%sp)
	move.w %a2,%a1
	jra .L199
.L209:
	moveq #-1,%d5
	move.l %d5,48(%sp)
	jra .L205
.L210:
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
	jne .L206
	jra .L197
	.size	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip, .-f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L221:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L256
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L223
	clr.l 12(%a2)
	move.l %d1,%d0
	clr.l %d2
.L223:
	move.l (%a2),%a0
	cmp.l 4(%a0),%d0
	jls .L224
	cmp.l 8(%a0),%d2
	jcc .L224
	clr.l (%a0)
.L224:
	cmp.l 44(%a0),%d0
	jls .L225
	cmp.l 48(%a0),%d2
	jcc .L225
	clr.l 40(%a0)
.L225:
	cmp.l 84(%a0),%d0
	jls .L226
	cmp.l 88(%a0),%d2
	jcc .L226
	clr.l 80(%a0)
.L226:
	cmp.l 124(%a0),%d0
	jls .L227
	cmp.l 128(%a0),%d2
	jcc .L227
	clr.l 120(%a0)
.L227:
	cmp.l 164(%a0),%d0
	jls .L228
	cmp.l 168(%a0),%d2
	jcc .L228
	clr.l 160(%a0)
.L228:
	cmp.l 204(%a0),%d0
	jls .L229
	cmp.l 208(%a0),%d2
	jcc .L229
	clr.l 200(%a0)
.L229:
	cmp.l 244(%a0),%d0
	jls .L230
	cmp.l 248(%a0),%d2
	jcc .L230
	clr.l 240(%a0)
.L230:
	cmp.l 284(%a0),%d0
	jls .L231
	cmp.l 288(%a0),%d2
	jcc .L231
	clr.l 280(%a0)
.L231:
	cmp.l 324(%a0),%d0
	jls .L232
	cmp.l 328(%a0),%d2
	jcc .L232
	clr.l 320(%a0)
.L232:
	cmp.l 364(%a0),%d0
	jls .L233
	cmp.l 368(%a0),%d2
	jcc .L233
	clr.l 360(%a0)
.L233:
	cmp.l 404(%a0),%d0
	jls .L234
	cmp.l 408(%a0),%d2
	jcc .L234
	clr.l 400(%a0)
.L234:
	cmp.l 444(%a0),%d0
	jls .L235
	cmp.l 448(%a0),%d2
	jcc .L235
	clr.l 440(%a0)
.L235:
	cmp.l 484(%a0),%d0
	jls .L236
	cmp.l 488(%a0),%d2
	jcc .L236
	clr.l 480(%a0)
.L236:
	cmp.l 524(%a0),%d0
	jls .L237
	cmp.l 528(%a0),%d2
	jcc .L237
	clr.l 520(%a0)
.L237:
	cmp.l 564(%a0),%d0
	jls .L238
	cmp.l 568(%a0),%d2
	jcc .L238
	clr.l 560(%a0)
.L238:
	cmp.l 604(%a0),%d0
	jls .L239
	cmp.l 608(%a0),%d2
	jcc .L239
	clr.l 600(%a0)
.L239:
	cmp.l 644(%a0),%d0
	jls .L240
	cmp.l 648(%a0),%d2
	jcc .L240
	clr.l 640(%a0)
.L240:
	cmp.l 684(%a0),%d0
	jls .L241
	cmp.l 688(%a0),%d2
	jcc .L241
	clr.l 680(%a0)
.L241:
	cmp.l 724(%a0),%d0
	jls .L242
	cmp.l 728(%a0),%d2
	jcc .L242
	clr.l 720(%a0)
.L242:
	cmp.l 764(%a0),%d0
	jls .L243
	cmp.l 768(%a0),%d2
	jcc .L243
	clr.l 760(%a0)
.L243:
	cmp.l 804(%a0),%d0
	jls .L244
	cmp.l 808(%a0),%d2
	jcc .L244
	clr.l 800(%a0)
.L244:
	cmp.l 844(%a0),%d0
	jls .L245
	cmp.l 848(%a0),%d2
	jcc .L245
	clr.l 840(%a0)
.L245:
	cmp.l 884(%a0),%d0
	jls .L246
	cmp.l 888(%a0),%d2
	jcc .L246
	clr.l 880(%a0)
.L246:
	cmp.l 924(%a0),%d0
	jls .L247
	cmp.l 928(%a0),%d2
	jcc .L247
	clr.l 920(%a0)
.L247:
	cmp.l 964(%a0),%d0
	jls .L248
	cmp.l 968(%a0),%d2
	jcc .L248
	clr.l 960(%a0)
.L248:
	cmp.l 1004(%a0),%d0
	jls .L249
	cmp.l 1008(%a0),%d2
	jcc .L249
	clr.l 1000(%a0)
.L249:
	cmp.l 1044(%a0),%d0
	jls .L250
	cmp.l 1048(%a0),%d2
	jcc .L250
	clr.l 1040(%a0)
.L250:
	cmp.l 1084(%a0),%d0
	jls .L251
	cmp.l 1088(%a0),%d2
	jcc .L251
	clr.l 1080(%a0)
.L251:
	cmp.l 1124(%a0),%d0
	jls .L252
	cmp.l 1128(%a0),%d2
	jcc .L252
	clr.l 1120(%a0)
.L252:
	cmp.l 1164(%a0),%d0
	jls .L253
	cmp.l 1168(%a0),%d2
	jcc .L253
	clr.l 1160(%a0)
.L253:
	cmp.l 1204(%a0),%d0
	jls .L254
	cmp.l 1208(%a0),%d2
	jcc .L254
	clr.l 1200(%a0)
.L254:
	cmp.l 1244(%a0),%d0
	jls .L255
	cmp.l 1248(%a0),%d2
	jcc .L255
	clr.l 1240(%a0)
.L255:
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L222:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L256:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L260:
	pea g_anon_9307476c0dbb75cea7340b25aff143b4_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow, @function
f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d3
.L262:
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
	move.w %d2,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d3
	jne .L263
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+38
.L263:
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
	.size	f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow, .-f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
.L267:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L268
	cmp.l %d2,%d1
	jcc .L270
	move.b (%a1,%d1.l),%d0
.L272:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L273:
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
.L268:
	cmp.l %d2,%d1
	jcs .L271
.L270:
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
.L271:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L273
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L277:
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
	jne .L278
.L279:
	cmp.l %a5,%d0
	jcc .L295
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L286
.L284:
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
.L296:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L284
.L285:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L278:
	cmp.l %a5,%d0
	jcc .L296
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L285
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
.L295:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L284
.L286:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L279
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L298:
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
	jne .L299
.L300:
	cmp.l %d1,%a0
	jcc .L315
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L300
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L316:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L308
	clr.b %d2
.L299:
	cmp.l %d1,%a0
	jcc .L316
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L299
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L315:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L308
	clr.b %d2
	jra .L300
.L308:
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
.L318:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L319
	cmp.l %d0,%d1
	jcc .L321
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L323:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L324:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L317
	clr.b (%a1)
	clr.b 14(%a0)
.L325:
.L317:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L319:
	cmp.l %d0,%d1
	jcs .L322
.L321:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L324
.L322:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L324
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L329:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCsbnNKuJ2XZo4_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCsbnNKuJ2XZo4_17amiga_bare_screen14vertical_blank, @function
f__RNvCsbnNKuJ2XZo4_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L331:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L334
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
.L332:
	move.l g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L330
	move.l %d0,14676096
	clr.w 14676104
	clr.l g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0
.L333:
.L330:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L334:
	clr.w %d0
	clr.w %d2
	jra .L332
	.size	f__RNvCsbnNKuJ2XZo4_17amiga_bare_screen14vertical_blank, .-f__RNvCsbnNKuJ2XZo4_17amiga_bare_screen14vertical_blank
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
.L341:
	move.l %d0,%d3
	clr.l %d2
	move.l %d3,%a5
	move.l %a1,%d6
	move.l %a0,%d5
	clr.l %d4
	tst.l %a1
	jeq .L342
	move.l %d4,%d7
	or.l %d5,%d7
	jne .L342
	move.l %d2,%d4
	or.l %d3,%d4
	jne .L384
	move.l %d1,%d7
	divul.l %d6,%d6:%d7
	sub.l %a4,%a4
	move.l %d6,%d1
	clr.l %d0
.L345:
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L342:
	move.l %d2,%d6
	or.l %d3,%d6
	jeq .L364
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L364
	bfffo %d5{#0:#0},%d2
	move.l %a5,%d4
	bfffo %d4{#0:#0},%d3
	sub.l %d3,%d2
	moveq #63,%d3
	and.l %d2,%d3
	moveq #-32,%d6
	add.l %d3,%d6
	jmi .L347
	move.l %a1,%d4
	lsl.l %d6,%d4
	clr.l %d5
	and.l #31,%d2
	moveq #1,%d6
	lsl.l %d2,%d6
	clr.l %d7
.L349:
	move.l %d0,%d2
	move.l %d1,%d3
	sub.l %d5,%d3
	subx.l %d4,%d2
	jmi .L352
	or.l %d6,%d7
	move.l %a0,%d0
	move.l %a1,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L385
	move.l %d2,%d0
	move.l %d3,%d1
.L352:
	lsr.l #1,%d4
	roxr.l #1,%d5
	lsr.l #1,%d6
	jra .L349
.L384:
	cmp.l %d3,%a1
	jls .L386
	bfffo %d3{#0:#0},%d2
	bfffo %d6{#0:#0},%d3
	cmp.l %d3,%d2
	jeq .L387
	moveq #32,%d4
	add.l %d4,%d3
	sub.l %d2,%d3
	moveq #31,%d2
	and.l %d3,%d2
	moveq #1,%d7
	lsl.l %d2,%d7
	moveq #-32,%d2
	add.l %d3,%d2
	jmi .L358
	move.l %a1,%d5
	lsl.l %d2,%d5
	move.l %d5,%a4
	sub.l %a5,%a5
	clr.l 36(%sp)
.L360:
	move.l %d0,%d4
	move.l %d1,%d5
	move.l %a4,%d2
	sub.l %a5,%d5
	subx.l %d2,%d4
	move.l %d4,%d2
	move.l %d5,%d3
	tst.l %d2
	jlt .L363
	or.l %d7,36(%sp)
	clr.l %d4
	moveq #-1,%d5
	sub.l %d3,%d5
	subx.l %d2,%d4
	jcc .L388
	move.l %d2,%d0
	move.l %d3,%d1
.L363:
	move.l %a4,%d2
	move.l %a5,%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,%a4
	move.l %d3,%a5
	lsr.l #1,%d7
	jra .L360
.L364:
	sub.l %a4,%a4
	clr.l %d7
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L386:
	cmp.l %d3,%a1
	jeq .L389
	move.l %d3,%d7
	divul.l %d6,%d2:%d7
	move.l %d7,%a4
	clr.l %d7
	cmp.l #65535,%a1
	jls .L356
	move.l %d2,%d0
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L345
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
.L361:
	move.l %d0,%d2
	move.l %d1,%d3
	move.l 40(%sp),%d4
	sub.l 44(%sp),%d3
	subx.l %d4,%d2
	move.l %d2,%a0
	move.l %d3,%a1
	tst.l %d2
	jlt .L362
	move.l %a5,%d5
	or.l %d5,%d7
	clr.l %d4
	moveq #-1,%d5
	sub.l %d5,%d3
	subx.l %d4,%d2
	jls .L390
	move.l %a0,%d0
	move.l %a1,%d1
.L362:
	move.l 40(%sp),%d2
	move.l 44(%sp),%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,40(%sp)
	move.l %d3,44(%sp)
	move.l %a5,%d3
	lsr.l #1,%d3
	move.l %d3,%a5
	jra .L361
.L347:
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
	jra .L349
.L387:
	move.l #-2147483648,%d7
	moveq #31,%d3
.L358:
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
	jra .L360
.L385:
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
.L388:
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
.L356:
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
.L389:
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
.L390:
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
	.section	.text.f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready7smaller,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready7smaller, @function
f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready7smaller:
	lea (-16,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 80(%sp),%d4
	move.l 84(%sp),%a3
.L392:
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a6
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
	jeq .L393
	tst.l %d4
	jne .L439
.L394:
	move.w 78(%sp),%d0
	lsl.w #4,%d0
	move.w %d0,%a2
	clr.w %d1
	cmp.w %d0,%d1
	jge .L391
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
.L405:
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
.L408:
	move.w %d2,%d4
	addq.w #1,%d2
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	bftst %d2{#28:#4}
	jeq .L419
	cmp.w %a0,%d1
	jne .L408
.L419:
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
	jne .L410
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
	jlt .L440
.L391:
	movem.l (%sp)+,#31996
	lea (16,%sp),%sp
	rts
.L440:
	add.w %a5,%d4
	muls.w %d5,%d4
	move.w %d2,%d7
.L412:
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jhi .L413
.L441:
	addq.w #1,%d7
	cmp.w %a2,%d7
	jge .L391
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jls .L441
.L413:
	cmp.w %a2,%d7
	jge .L391
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
	jra .L408
.L410:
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
	jge .L391
	jra .L440
.L393:
	tst.l %d4
	jeq .L394
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea memcpy,%a5
.L402:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L403:
	tst.l %d2
	jeq .L417
.L443:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L442
	cmp.l %a1,%d1
	jeq .L418
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L443
.L417:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L406:
	move.l %d7,-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (12,%sp),%sp
	cmp.l %d2,%d4
	jls .L414
	move.l %d4,%a1
.L414:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jhi .L402
.L418:
	move.l %a4,%d4
	jra .L394
.L439:
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea mirror,%a5
.L397:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L398:
	tst.l %d2
	jeq .L415
.L445:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L444
	cmp.l %a1,%d1
	jeq .L418
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L445
.L415:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L399:
	move.l 72(%sp),-(%sp)
	move.l 60(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (16,%sp),%sp
	cmp.l %d2,%d4
	jls .L401
	move.l %d4,%a1
.L401:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jls .L418
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	jra .L398
.L444:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L399
.L442:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L406
	.size	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready7smaller, .-f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready7smaller
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L447:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L448:
	tst.l (%a0)
	jeq .L455
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L448
	tst.b 2342(%a1)
	jne .L449
	move.b #2,2342(%a1)
.L449:
	clr.l %d0
.L451:
	addq.l #4,%sp
	rts
.L455:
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
	.section	.text.f__RNvXsj_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq,"ax",@progbits
	.align	2
	.type	f__RNvXsj_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, @function
f__RNvXsj_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%a0
.L457:
	move.w 20(%a0),%d0
	cmp.w 20(%a1),%d0
	jeq .L470
.L466:
	clr.b %d0
.L458:
.L456:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L470:
	move.w 22(%a0),%d1
	cmp.w 22(%a1),%d1
	jne .L466
	move.l 8(%a1),%d2
	cmp.l 8(%a0),%d2
	jne .L466
	move.l 12(%a1),%d1
	cmp.l 12(%a0),%d1
	sne %d0
	neg.b %d0
	tst.b %d0
	jne .L466
	move.w 16(%a0),%d2
	cmp.w 16(%a1),%d2
	jne .L456
	move.w 18(%a0),%d1
	cmp.w 18(%a1),%d1
	jne .L456
	move.b 24(%a1),%d1
	move.b 24(%a0),6(%sp)
	cmp.b #1,%d1
	jls .L471
	cmp.b #1,6(%sp)
	jls .L456
	cmp.b 6(%sp),%d1
	jne .L456
	cmp.b #4,%d1
	jeq .L460
.L461:
	move.b 32(%a1),%d1
	cmp.b 32(%a0),%d1
	jne .L456
	move.w 26(%a0),%d2
	cmp.w 26(%a1),%d2
	jne .L456
	move.w 28(%a0),%d1
	cmp.w 28(%a1),%d1
	jne .L456
	move.w 30(%a0),%d2
	cmp.w 30(%a1),%d2
	jne .L456
	move.w (%a0),%d1
	cmp.w (%a1),%d1
	jne .L456
	move.w 2(%a0),%d2
	cmp.w 2(%a1),%d2
	jne .L456
	move.w 4(%a0),%d1
	cmp.w 4(%a1),%d1
	jne .L456
	move.w 6(%a0),%d2
	cmp.w 6(%a1),%d2
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L471:
	cmp.b #1,6(%sp)
	jhi .L456
.L460:
	move.b 25(%a1),%d2
	cmp.b 25(%a0),%d2
	seq %d2
	neg.b %d2
	cmp.b 6(%sp),%d1
	seq %d1
	neg.b %d1
	and.b %d2,%d1
	jne .L461
	clr.b %d0
	jra .L456
	.size	f__RNvXsj_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, .-f__RNvXsj_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_13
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
.L475:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L517
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	clr.l %d0
.L480:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L481
	move.l %a4,%d4
.L481:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L492
	cmp.l %d7,%a5
	jcs .L492
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L483
	cmp.l %d6,%d2
	jhi .L483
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
	jeq .L487
	cmp.l %d6,%d2
	jeq .L518
	cmp.l %d5,%a4
	jcs .L503
.L491:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L492
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L519
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L492
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L492
.L496:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L498:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L498
	move.l %d7,%d1
	add.l %d3,%d1
.L497:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L499:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L505
	tst.b 47(%sp)
	jeq .L503
.L505:
	cmp.l %d6,%d2
	jcc .L492
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L485
	and.l #255,%d5
	jra .L480
.L519:
	cmp.l %d6,%d2
	jcc .L492
	moveq #15,%d3
.L494:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	clr.l %d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L495
	cmp.l %d6,%d2
	jcs .L494
.L492:
	clr.w %d0
.L477:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L487:
	cmp.l %d5,%a4
	jcs .L503
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L503
.L490:
	cmp.l %d6,%d2
	jcs .L491
	clr.w %d0
	jra .L477
.L485:
	cmp.l %d6,%d0
	jeq .L492
	moveq #15,%d5
.L486:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	clr.l %d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L480
	cmp.l %d6,%d0
	jne .L486
	clr.w %d0
	jra .L477
.L495:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L492
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L492
	move.l %d7,%d1
	tst.l %d3
	jne .L496
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L499
.L517:
	clr.l %d2
	jra .L499
.L503:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L518:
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
.L483:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L521:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743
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
.L523:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L524
	tst.b %d1
	jeq .L525
	and.l #255,%d1
	lsl.l #2,%d1
	lea (%a1,%d1.l),%a0
	clr.l %d0
.L527:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L528
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L527
.L525:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L528:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L524:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
	move.b 31(%sp),%d2
.L536:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L537
	cmp.b 514(%a0),%d2
	jeq .L535
.L537:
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
	jhi .L539
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L539
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L543
.L541:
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
	jne .L541
.L535:
	movem.l (%sp)+,#3084
	rts
.L543:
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
	jeq .L535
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
	jne .L543
	jra .L535
.L539:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game, @function
f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game:
	subq.l #4,%sp
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a5
.L548:
	cmp.l #511,24(%sp)
	jls .L549
	pea 512.w
	move.l %a5,-(%sp)
	pea 2.w
	move.l 28(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read
	move.b 26(%sp),%d0
	lea (16,%sp),%sp
	cmp.b #1,%d0
	jeq .L554
	cmp.b #-1,%d0
	jeq .L551
	tst.b %d0
	jeq .L555
	moveq #3,%d1
.L550:
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
.L553:
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L551:
	clr.w g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	move.w 30(%sp),%a0
	clr.l %d0
	move.b (%a5),%d0
	moveq #24,%d1
	lsl.l %d1,%d0
	clr.l %d1
	move.b 1(%a5),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	clr.l %d0
	move.b 2(%a5),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a5),%d0
	cmp.l #1195462228,%d0
	jeq .L559
.L552:
	move.w #-1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+12
	clr.l %d0
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L555:
	moveq #1,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L553
.L554:
	moveq #2,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L553
.L559:
	clr.l %d0
	move.b 4(%a5),%d0
	lsl.l #8,%d0
	or.b 5(%a5),%d0
	cmp.w #3,%d0
	jne .L552
	move.b 7(%a5),9(%sp)
	clr.l %d1
	move.b 7(%a5),%d1
	lsl.l #8,%d1
	or.b 8(%a5),%d1
	ror.w #8,%d1
	clr.l %d0
	move.b 12(%a5),%d0
	moveq #24,%d2
	lsl.l %d2,%d0
	move.l %d0,%d2
	clr.l %d0
	move.b 13(%a5),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	clr.l %d0
	move.b 14(%a5),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 15(%a5),%d0
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+10
	move.w 30(%sp),g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+12
	cmp.l 28(%sp),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	lsl.l #8,%d0
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L549:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_31_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game, .-f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	movem.l #12320,-(%sp)
.L561:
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
	jhi .L562
	tst.b %d2
	jeq .L560
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d0
	lsl.l #2,%d0
	lea (%a2,%d0.l),%a0
.L565:
	subq.l #1,%d1
	cmp.b #1,-1(%a0)
	jeq .L580
	subq.l #4,%a0
	cmp.l %a2,%a0
	jne .L565
.L564:
.L560:
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L580:
	cmp.b %d2,%d1
	jcc .L560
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
	jne .L581
	tst.l %a1
	jeq .L560
.L581:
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
	jne .L560
	move.l 16(%sp),%d3
	bfextu %d3{#16:#8},%d0
	cmp.l %d1,%d0
	jcs .L560
	move.l 32(%sp),%a0
	clr.w 2252(%a0)
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L562:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds:
	movem.l #15904,-(%sp)
	move.b 35(%sp),%d5
.L583:
	move.l 28(%sp),%a0
	move.b 2248(%a0),%d0
	clr.l %d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L584
	cmp.b #7,%d0
	jhi .L606
	tst.b %d0
	jne .L607
	movem.l (%sp)+,#1148
	rts
.L606:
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
.L589:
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
	jne .L590
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L589
.L590:
	cmp.l %a1,%d4
	jeq .L597
	sub.l %a1,%d4
	move.l 28(%sp),%a2
	lea 1744(%a2,%a1.l),%a0
	move.l #-1744,%d1
	sub.l %a2,%d1
	sub.l %a1,%d1
.L591:
	cmp.b (%a0),%d5
	jeq .L598
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jne .L591
.L597:
	clr.b %d0
	movem.l (%sp)+,#1148
	rts
.L607:
	move.l 28(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 28(%sp),%d1
.L592:
	cmp.b (%a0),%d5
	jeq .L598
.L608:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L597
	cmp.b (%a0),%d5
	jne .L608
.L598:
	moveq #1,%d0
.L587:
.L593:
	movem.l (%sp)+,#1148
	rts
.L584:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L610:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L611
	tst.b %d0
	jeq .L609
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
.L614:
	move.b 2(%a0),%d1
	and.b #6,%d1
	jne .L617
	cmp.b #1,3(%a0)
	jeq .L617
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L614
	clr.b %d0
.L609:
	rts
.L617:
	moveq #1,%d0
.L612:
	rts
.L611:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L623:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d0
.L624:
	tst.l (%a0)
	jeq .L625
	cmp.b #6,9(%a0)
	jeq .L626
.L625:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L624
.L631:
	clr.w %d0
.L627:
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L626:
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
	jhi .L628
	clr.l %d2
	move.b %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%a0
	tst.b %d1
	jeq .L631
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L631
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L628:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L636:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L648
	move.b 9(%a1),%d0
	jeq .L644
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L649
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L649:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	clr.l %d1
.L639:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L650
.L640:
	cmp.l %d1,%d0
	jeq .L644
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L639
.L644:
	clr.w %d0
	clr.l %d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L650:
	cmp.b (%a1),%d4
	jne .L640
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L640
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L648:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L652:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L654
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L654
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
.L654:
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
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L659:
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
	jcc .L669
	cmp.l %a2,%a0
	jne .L659
	pea g_anon_9307476c0dbb75cea7340b25aff143b4_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L669:
	move.l 80(%a5),%d0
	move.l %a0,%a1
.L661:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L663
	move.b (%a1),(%a5,%d0.l)
	move.l 80(%a5),%d0
	addq.l #1,%d0
	move.l %d0,80(%a5)
.L663:
	addq.l #1,%a1
	cmp.l %a1,%d3
	jne .L661
	movem.l (%sp)+,#9228
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0,"ax",@progbits
	.align	2
	.type	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0, @function
f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0:
	movem.l #16184,-(%sp)
	move.l 44(%sp),%a4
	move.l 48(%sp),%d1
	move.l 56(%sp),%a3
	move.l 60(%sp),%d5
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L671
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
	jhi .L696
	sub.l %a0,%d1
	cmp.l %d6,%d1
	jcs .L675
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	lsl.l #2,%d0
	add.l %d6,%d0
	cmp.l %d1,%d0
	jhi .L675
	tst.l 68(%sp)
	jeq .L676
	add.l %a0,%a4
	move.l 68(%sp),%d4
	add.l 64(%sp),%d4
	move.l 64(%sp),%a2
	tst.b %d3
	jeq .L697
.L678:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L679
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %a0,%d5
	jcs .L676
	tst.b %d0
	jne .L698
.L681:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L678
.L676:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L698:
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
	jne .L678
	jra .L676
.L679:
	clr.l %d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d5,%d0
	jhi .L676
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L678
	jra .L676
.L671:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L697:
	pea g_anon_9307476c0dbb75cea7340b25aff143b4_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L675:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L696:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0, .-f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0
	.section	.text.f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15920,-(%sp)
	move.l 60(%sp),%a3
	move.w 66(%sp),%d3
	move.b 71(%sp),%d2
.L700:
	cmp.b #4,%d2
	seq %d0
	extb.l %d0
	neg.l %d0
	move.l %d0,%d4
	bset #31,%d4
	cmp.l 168(%a3),%d4
	jeq .L701
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L702:
	move.l (%a0),%d0
	move.l 14675972,%d5
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L702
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
	jhi .L701
	move.l %d4,168(%a3)
	cmp.b #4,%d2
	jeq .L895
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a2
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
	jne .L896
.L708:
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
	jne .L712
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
	jne .L897
.L713:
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
	jne .L898
.L701:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jne .L899
.L730:
	cmp.l #-2147483648,172(%a3)
	jeq .L737
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L735:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L735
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
	jls .L900
.L737:
	move.l 176(%a3),%d0
	btst #0,%d3
	jeq .L746
.L906:
	cmp.b #6,%d2
	seq %d4
	extb.l %d4
	neg.l %d4
	or.l #-2147483646,%d4
	cmp.l %d4,%d0
	jeq .L699
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L748:
	move.l (%a0),%d0
	move.l 14675972,%d3
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L748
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
	jhi .L699
	move.l %d4,176(%a3)
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d2
	jeq .L901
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
	jeq .L762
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
.L760:
	move.l %d2,%d3
	addq.l #1,%d2
	jsr (%a3)
	bftst %d3{#29:#3}
	jne .L798
	move.w #1018,%d0
.L761:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d2
	jne .L760
	move.l %a3,%a2
	move.l %d4,%a3
.L762:
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_1b3fd3f66a65e098a248dcf45b50ad11_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L757
	move.w %d1,%d0
.L757:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L758
	moveq #71,%d5
.L758:
	cmp.w #19,%d0
	jle .L699
	cmp.w #59,%d1
	jgt .L902
.L699:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L899:
	cmp.b #5,%d2
	seq %d5
	neg.b %d5
	move.l #-2147483646,%d6
	or.b %d5,%d6
.L731:
	cmp.l 172(%a3),%d6
	jeq .L737
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L741:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L741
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
	jhi .L737
	move.l %d6,172(%a3)
	tst.b %d5
	jeq .L903
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a2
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
	jne .L770
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L904
.L771:
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jgt .L905
.L772:
	cmp.w #19,%d0
	jle .L737
	cmp.w #44,%d1
	jle .L737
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
	jeq .L737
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
.L787:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L805
	move.w #2826,%d0
.L788:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d6,14676048
	move.l %a2,14676052
	move.w %d3,14676056
	add.l %d4,%a2
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L787
	move.l 40(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	move.l 176(%a3),%d0
	btst #0,%d3
	jne .L906
.L746:
	cmp.l #-2147483648,%d0
	jeq .L699
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L749:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L749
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
	jhi .L699
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L699
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	clr.l %d2
.L750:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L699
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L750
	jra .L699
.L900:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L737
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
.L745:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d4,%a2
	cmp.l %d5,%d6
	jne .L745
	move.l 40(%sp),%a3
	jra .L737
.L896:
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
.L705:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d3,%d0
	jne .L791
	move.w #778,%d0
.L706:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #1858,14676056
	add.l %d2,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L705
	move.w 44(%sp),%d3
	move.w %a3,%d2
	move.l 40(%sp),%a3
.L707:
	cmp.b #4,%d2
	jne .L708
.L790:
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
	jeq .L725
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
.L723:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L795
	move.w #778,%d0
.L724:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L723
	move.b %d3,%d2
	move.w 36(%sp),%d3
.L725:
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
	jeq .L710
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
.L728:
	jsr (%a3)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L796
	move.w #778,%d0
.L729:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d5,%a2
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L728
	move.l %a3,%a2
	move.l 36(%sp),%a3
.L710:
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
	jeq .L726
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
.L732:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L797
	move.w #778,%d0
.L733:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %a2,%d5
	jne .L732
	move.l 36(%sp),%a3
.L726:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L730
	move.l #-2147483646,%d6
	clr.b %d5
	jra .L731
.L897:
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
.L719:
	move.l %d5,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d5
	subq.l #2,%d4
	jeq .L907
	move.w #778,%d0
.L720:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
	jne .L719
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
	jeq .L701
	jra .L898
.L712:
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
.L715:
	move.l %d6,%d4
	jsr (%a2)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L908
	move.w #778,%d0
.L716:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %d2,%d5
	cmp.l %d3,%d6
	jne .L715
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
	jeq .L713
	jra .L897
.L898:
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
.L721:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L909
	move.w #778,%d0
.L722:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %a2,%d5
	cmp.l %d2,%d6
	jne .L721
	move.l 36(%sp),%a3
	move.b %d3,%d2
	move.w 40(%sp),%d3
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L730
	jra .L899
.L791:
	move.w #1018,%d0
	jra .L706
.L909:
	move.w #1018,%d0
	jra .L722
.L908:
	move.w #1018,%d0
	jra .L716
.L907:
	move.w #1018,%d0
	jra .L720
.L795:
	move.w #1018,%d0
	jra .L724
.L796:
	move.w #1018,%d0
	jra .L729
.L797:
	move.w #1018,%d0
	jra .L733
.L798:
	move.w #778,%d0
	jra .L761
.L895:
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L790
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
	jra .L705
.L903:
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a2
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
	jne .L774
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L910
.L775:
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jgt .L911
.L776:
	cmp.w #19,%d0
	jle .L737
	cmp.w #44,%d1
	jle .L737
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
	jeq .L737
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
.L782:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L912
	move.w #2826,%d0
.L783:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d5,14676048
	move.l %a2,14676052
	move.w 40(%sp),14676056
	add.l %d2,%a2
	cmp.l %d3,%d6
	jne .L782
	move.l 48(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	jra .L737
.L901:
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
	jne .L752
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_1b3fd3f66a65e098a248dcf45b50ad11_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L913
.L753:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L914
.L754:
	cmp.w #19,%d0
	jle .L699
.L917:
	cmp.w #59,%d1
	jle .L699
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
	jeq .L699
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
.L768:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L801
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L768
.L920:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L911:
	moveq #56,%d4
	jra .L776
.L910:
	move.w %d1,%d0
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jle .L776
	jra .L911
.L774:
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
.L778:
	move.l %d5,%d4
	addq.l #1,%d5
	jsr (%a3)
	bftst %d4{#29:#3}
	jne .L802
	move.w #1018,%d0
.L779:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
	jne .L778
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
	pea g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L775
	jra .L910
.L905:
	moveq #56,%d5
	move.l %d5,40(%sp)
	jra .L772
.L904:
	move.w %d1,%d0
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jle .L772
	jra .L905
.L770:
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
.L784:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #1,%d4
	jeq .L915
	move.w #778,%d0
.L785:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d5,%a2
	cmp.l %d2,%d6
	jne .L784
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
	pea g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L771
	jra .L904
.L902:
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
	jeq .L699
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
.L763:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L916
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L763
.L919:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L914:
	moveq #71,%d5
	cmp.w #19,%d0
	jgt .L917
	jra .L699
.L913:
	move.w %d1,%d0
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L754
	jra .L914
.L752:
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
.L765:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L918
	move.w #778,%d0
.L766:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L765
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
	pea g_anon_1b3fd3f66a65e098a248dcf45b50ad11_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L753
	jra .L913
.L802:
	move.w #778,%d0
	jra .L779
.L915:
	move.w #1018,%d0
	jra .L785
.L918:
	move.w #1018,%d0
	jra .L766
.L805:
	move.w #3066,%d0
	jra .L788
.L916:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L763
	jra .L919
.L912:
	move.w #3066,%d0
	jra .L783
.L801:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L768
	jra .L920
	.size	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L922:
	move.b 2250(%a3),%d3
	jeq .L923
	clr.l %d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a4
.L924:
	tst.w (%a2)
	jeq .L926
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L928
	pea 16.w
	pea -10(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L926:
	cmp.l %d4,%d2
	jeq .L923
.L925:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L924
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L923:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L928:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L938:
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
	jeq .L940
	clr.b 907(%a3,%d4.l)
	move.l 2252(%a3),%d2
	move.l 2256(%a3),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	clr.l %d1
	move.l %d0,%d4
	or.l %d1,%d4
	jne .L962
.L940:
	lea (%a3,%a4.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L942
	clr.l %d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a5
.L943:
	cmp.l (%a2),%d4
	jeq .L945
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L946
	pea 16.w
	pea -4(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a5)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L945:
	cmp.l %d5,%d2
	jeq .L942
.L944:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L943
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L942:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L947:
	cmp.b #2,(%a0)
	jeq .L948
	cmp.l -9(%a0),%d4
	jeq .L963
.L948:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L947
.L966:
	cmp.l 2228(%a3),%d4
	jne .L949
	tst.w 2240(%a3)
	jeq .L949
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L949:
	cmp.l 2224(%a3),%d4
	jeq .L964
.L950:
	cmp.b #2,908(%a4)
	jeq .L965
.L951:
.L937:
	movem.l (%sp)+,#15420
	rts
.L963:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L947
	jra .L966
.L965:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L964:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L937
	jra .L965
.L962:
	move.w %d2,%d3
	swap %d3
	cmp.l 896(%a3,%a4.l),%d3
	jne .L940
	clr.w 2252(%a3)
	jra .L940
.L946:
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
.L968:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L967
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
	jls .L970
	tst.b 2342(%a0)
	jne .L971
	move.b #2,2342(%a0)
.L971:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
.L970:
	and.l #255,%d0
	move.l %d1,(%a1,%d0.l*4)
	addq.b #1,107(%a1)
.L969:
.L967:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a4
	move.l 76(%sp),%a2
	move.b 75(%sp),54(%sp)
.L978:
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
	jeq .L1005
.L979:
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L992
.L1006:
	moveq #64,%d3
	sub.b %d6,%d3
	move.b %d3,55(%sp)
	clr.w %d4
	move.b %d3,%d4
	move.w %d4,52(%sp)
.L981:
	and.l #2147483644,%d1
	jeq .L977
	lsl.l #2,%d2
	move.l 48(%a4,%d2.l),%a5
	addq.l #2,%a5
	move.l 40(%a4),%a3
	move.l 36(%a4),%a4
	tst.b 54(%sp)
	jeq .L993
	move.w #71,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
.L983:
	move.l %a0,%a2
	addq.l #4,%a0
	moveq #20,%d5
	cmp.l %d4,%d5
	jeq .L994
	moveq #21,%d6
	cmp.l %d4,%d6
	jne .L985
	moveq #1,%d0
.L984:
	tst.b 54(%sp)
	jne .L986
.L1007:
	lsl.l #2,%d0
	move.l 60(%sp),%a2
	move.l (%a2,%d0.l),%d3
	bfextu %d3{#8:#8},%d2
.L987:
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
.L988:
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
	jcc .L989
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
	jcc .L989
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
	jne .L983
.L977:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L992:
	clr.w 52(%sp)
	clr.b 55(%sp)
	jra .L981
.L1005:
	move.w %a3,%d6
	cmp.b %d6,%d5
	jne .L979
	cmp.b %d7,%d0
	jne .L979
	cmp.l %a5,%d1
	jne .L979
	move.l 44(%sp),%d3
	move.l 48(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L977
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L992
	jra .L1006
.L993:
	move.w #67,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
	jra .L983
.L994:
	clr.l %d0
	tst.b 54(%sp)
	jeq .L1007
.L986:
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
.L991:
	cmp.b #64,55(%sp)
	jeq .L987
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
	jra .L988
.L985:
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
	jeq .L991
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
	jra .L988
.L989:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE12colour_movesBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE12colour_movesBX_, @function
f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE12colour_movesBX_:
	movem.l #8248,-(%sp)
	move.l 20(%sp),%a3
	move.b 31(%sp),%d1
.L1009:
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
	jls .L1010
	move.l 36(%a3),%a2
	move.l %d1,%d2
	add.l %d2,%d2
	lea (%a2,%d2.l),%a0
	move.w #262,(%a0)
	move.l %d1,%a4
	addq.l #1,%a4
	cmp.l %a1,%a4
	jcc .L1010
	lea 2(%a2,%d2.l),%a2
	move.w %d0,(%a2)
	addq.l #6,%a0
	move.w #66,%a4
	add.l %d1,%a4
	move.l %d1,%d0
	addq.l #2,%d0
	move.w #382,%d2
	sub.w %d1,%d2
.L1012:
	cmp.l %d0,%a1
	jls .L1010
	lea (-2,%a0),%a2
	move.w %d2,%d1
	add.w %d0,%d1
	move.w %d1,(%a2)
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l %a1,%d1
	jcc .L1010
	clr.w (%a0)
	addq.l #2,%d0
	move.l %d0,44(%a3)
	addq.l #4,%a0
	cmp.l %d0,%a4
	jne .L1012
	movem.l (%sp)+,#7172
	rts
.L1010:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE12colour_movesBX_, .-f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE12colour_movesBX_
	.section	.text.f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE3newBX_:
	link.w %a5,#-68
	movem.l #15408,-(%sp)
	move.l 12(%a5),%a0
	move.l 24(%a5),%d2
.L1017:
	move.l 8(%a0),%d0
	move.l 4(%a0),%d1
	sub.l %d0,%d1
	cmp.l #2839,%d1
	jls .L1018
	move.l (%a0),%d1
	move.l %d0,%d3
	add.l #2840,%d3
	move.l %d3,8(%a0)
	tst.l %d1
	jeq .L1018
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
	jcc .L1022
	move.l -24(%a5),%a0
	move.w #268,4(%a0)
	subq.l #3,%d0
	jeq .L1022
	move.w #17,6(%a0)
	move.l -20(%a5),%d0
	moveq #4,%d1
	cmp.l %d0,%d1
	jcc .L1022
	move.l -24(%a5),%a0
	move.w #142,8(%a0)
	subq.l #5,%d0
	jeq .L1022
	move.w #11393,10(%a0)
	move.l -20(%a5),%d0
	moveq #6,%d4
	cmp.l %d0,%d4
	jcc .L1022
	move.l -24(%a5),%a0
	move.w #144,12(%a0)
	subq.l #7,%d0
	jeq .L1022
	move.w #11457,14(%a0)
	move.l -20(%a5),%d0
	moveq #8,%d3
	cmp.l %d0,%d3
	jcc .L1022
	move.l -24(%a5),%a0
	move.w #260,16(%a0)
	moveq #9,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w #36,18(%a0)
	move.l -20(%a5),%d0
	moveq #10,%d1
	cmp.l %d0,%d1
	jcc .L1022
	move.l -24(%a5),%a0
	move.w #256,20(%a0)
	moveq #11,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #512,22(%a0)
	move.l -20(%a5),%d0
	move.l -24(%a5),%a0
	move.l 20(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #12,%d4
	cmp.l %d0,%d4
	jcc .L1022
	move.w #288,24(%a0)
	moveq #13,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w %d1,26(%a0)
	moveq #14,%d1
	cmp.l %d0,%d1
	jeq .L1022
	move.w #290,28(%a0)
	moveq #15,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w 22(%a5),30(%a0)
	move.l %d2,%d3
	clr.w %d3
	swap %d3
	move.w %d3,%d1
	moveq #16,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w #292,32(%a0)
	moveq #17,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %d3,34(%a0)
	moveq #18,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #294,36(%a0)
	moveq #19,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %d2,%a1
	move.w %d2,38(%a0)
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #296,40(%a0)
	moveq #21,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %d1,42(%a0)
	moveq #22,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #298,44(%a0)
	moveq #23,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %d2,46(%a0)
	moveq #24,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #300,48(%a0)
	moveq #25,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %d1,50(%a0)
	moveq #26,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #302,52(%a0)
	moveq #27,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %d2,54(%a0)
	moveq #28,%d2
	cmp.l %d0,%d2
	jeq .L1022
	move.w #304,56(%a0)
	moveq #29,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w %d1,58(%a0)
	moveq #30,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w #306,60(%a0)
	moveq #31,%d2
	cmp.l %d0,%d2
	jeq .L1022
	move.w %a1,62(%a0)
	moveq #32,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #308,64(%a0)
	moveq #33,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %d1,66(%a0)
	moveq #34,%d2
	cmp.l %d0,%d2
	jeq .L1022
	move.w #310,68(%a0)
	moveq #35,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w %a1,70(%a0)
	moveq #36,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w #312,72(%a0)
	moveq #37,%d2
	cmp.l %d0,%d2
	jeq .L1022
	move.w %d1,74(%a0)
	moveq #38,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w #314,76(%a0)
	moveq #39,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w %a1,78(%a0)
	moveq #40,%d2
	cmp.l %d0,%d2
	jeq .L1022
	move.w #316,80(%a0)
	moveq #41,%d3
	cmp.l %d0,%d3
	jeq .L1022
	move.w %d1,82(%a0)
	moveq #42,%d4
	cmp.l %d0,%d4
	jeq .L1022
	move.w #318,84(%a0)
	moveq #43,%d1
	cmp.l %d0,%d1
	jeq .L1022
	move.w %a1,86(%a0)
	moveq #44,%d0
	move.l %d0,-16(%a5)
	moveq #44,%d1
	move.l %d1,-12(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea -60(%a5)
	lea f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE12colour_movesBX_,%a2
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
	jls .L1022
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #258,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 2(%a1,%d0.l),%a3
	clr.w (%a3)
	move.l %a0,%d2
	addq.l #2,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 4(%a1,%d0.l),%a3
	move.w #146,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 6(%a1,%d0.l),%a3
	move.w #56,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 8(%a1,%d0.l),%a3
	move.w #148,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 10(%a1,%d0.l),%a3
	move.w #184,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 12(%a1,%d0.l),%a3
	move.w #264,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 14(%a1,%d0.l),%a3
	clr.w (%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 16(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (9,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 18(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	move.l -24(%a5),%a1
	lea (10,%a0),%a3
	cmp.l %a3,%d1
	jls .L1022
	lea 20(%a1,%d0.l),%a3
	move.w #224,(%a3)
	lea (11,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 22(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (12,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 24(%a1,%d0.l),%a3
	move.w #226,(%a3)
	lea (13,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 26(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (14,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 28(%a1,%d0.l),%a3
	move.w #228,(%a3)
	lea (15,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 30(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (16,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 32(%a1,%d0.l),%a3
	move.w #230,(%a3)
	lea (17,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 34(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (18,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 36(%a1,%d0.l),%a3
	move.w #232,(%a3)
	lea (19,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 38(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (20,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 40(%a1,%d0.l),%a3
	move.w #234,(%a3)
	lea (21,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 42(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (22,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 44(%a1,%d0.l),%a3
	move.w #236,(%a3)
	lea (23,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 46(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (24,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 48(%a1,%d0.l),%a3
	move.w #238,(%a3)
	lea (25,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 50(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (26,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 52(%a1,%d0.l),%a3
	move.w #240,(%a3)
	lea (27,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 54(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (28,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 56(%a1,%d0.l),%a3
	move.w #242,(%a3)
	lea (29,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 58(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (30,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 60(%a1,%d0.l),%a3
	move.w #244,(%a3)
	lea (31,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 62(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (32,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 64(%a1,%d0.l),%a3
	move.w #246,(%a3)
	lea (33,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 66(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (34,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 68(%a1,%d0.l),%a3
	move.w #248,(%a3)
	lea (35,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 70(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (36,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 72(%a1,%d0.l),%a3
	move.w #250,(%a3)
	lea (37,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 74(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (38,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 76(%a1,%d0.l),%a3
	move.w #252,(%a3)
	lea (39,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 78(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (40,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 80(%a1,%d0.l),%a3
	move.w #254,(%a3)
	lea (41,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 82(%a1,%d0.l),%a1
	clr.w (%a1)
	lea (42,%a0),%a1
	move.l %a1,-16(%a5)
	move.l -20(%a5),%d1
	cmp.l %a1,%d1
	jls .L1022
	move.l -24(%a5),%a1
	lea 84(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (43,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 86(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (44,%a0),%a1
	cmp.l %a1,%d1
	jls .L1022
	move.l -24(%a5),%a1
	lea 88(%a1,%d0.l),%a3
	move.w #-8191,(%a3)
	lea (45,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 90(%a1,%d0.l),%a1
	move.w #-256,(%a1)
	move.l -20(%a5),%d1
	lea (46,%a0),%a1
	cmp.l %a1,%d1
	jls .L1022
	move.l -24(%a5),%a1
	lea 92(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (47,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 94(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (48,%a0),%a1
	cmp.l %a1,%d1
	jls .L1022
	move.l -24(%a5),%a1
	lea 96(%a1,%d0.l),%a3
	move.w #-8143,(%a3)
	lea (49,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 98(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	lea (50,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 100(%a1,%d0.l),%a3
	move.w #272,(%a3)
	lea (51,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 102(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (52,%a0),%a1
	cmp.l %a1,%d1
	jls .L1022
	move.l -24(%a5),%a1
	lea 104(%a1,%d0.l),%a3
	move.w #258,(%a3)
	lea (53,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 106(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (54,%a0),%a1
	cmp.l %a1,%d1
	jls .L1022
	move.l -24(%a5),%a1
	lea 108(%a1,%d0.l),%a3
	move.w #146,(%a3)
	lea (55,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
	lea 110(%a1,%d0.l),%a1
	move.w #56,(%a1)
	move.l -20(%a5),%d1
	lea (56,%a0),%a1
	cmp.l %a1,%d1
	jls .L1022
	move.l -24(%a5),%a1
	lea 112(%a1,%d0.l),%a3
	move.w #148,(%a3)
	lea (57,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1022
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
	jls .L1022
	move.l -24(%a5),%a1
	lea 116(%a1,%d0.l),%a3
	move.w #264,(%a3)
	lea (59,%a0),%a3
	cmp.l %d2,%a3
	jcc .L1022
	lea 118(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	move.l -20(%a5),%d2
	lea (60,%a0),%a1
	cmp.l %a1,%d2
	jls .L1022
	move.l -24(%a5),%a1
	lea 120(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (61,%a0),%a3
	cmp.l %d2,%a3
	jcc .L1022
	lea 122(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	tst.l %d3
	jne .L1140
	lea (62,%a0),%a0
.L1025:
	move.l -20(%a5),%d1
	cmp.l %a0,%d1
	jls .L1022
	move.l -24(%a5),%a1
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #-7887,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 2(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
	lea 4(%a1,%d0.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1022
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
	jls .L1022
	move.l -24(%a5),%a0
	move.l %d0,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a3
	move.w #-7631,(%a3)
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1022
	lea 2(%a0,%d1.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1022
	lea 4(%a0,%d1.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1022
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
	jls .L1022
	move.l -24(%a5),%a0
	move.l %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w #-7375,(%a2)
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1022
	lea 2(%a0,%d0.l),%a2
	move.w #-2,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1022
	lea 4(%a0,%d0.l),%a2
	move.w #272,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1022
	lea 6(%a0,%d0.l),%a0
	clr.w (%a0)
	move.l -20(%a5),%a1
	move.l %d1,%a0
	addq.l #4,%a0
	cmp.l %a0,%a1
	jls .L1022
	move.l -24(%a5),%a0
	lea 8(%a0,%d0.l),%a2
	move.w #-7167,(%a2)
	addq.l #2,%d2
	cmp.l %a1,%d2
	jcc .L1022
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
	jls .L1022
	move.l -24(%a5),%a0
	lea 12(%a0,%d0.l),%a2
	move.w #256,(%a2)
	move.l %d1,%d2
	addq.l #7,%d2
	cmp.l %a1,%d2
	jcc .L1022
	lea 14(%a0,%d0.l),%a0
	move.w %d3,(%a0)
	addq.l #8,%d1
	move.l %d1,-16(%a5)
	cmp.l -20(%a5),%d1
	jcc .L1022
	move.w #16,%a0
	add.l %d0,%a0
	add.l -24(%a5),%a0
	move.w #-1,(%a0)
	move.l -16(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-16(%a5)
	cmp.l -20(%a5),%d0
	jcc .L1022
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
.L1021:
.L1018:
	move.l 8(%a5),%a0
	move.b #2,17(%a0)
	movem.l -92(%a5),#3132
	unlk %a5
	rts
.L1140:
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
.L1026:
	addq.l #1,%d4
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	cmp.l %d2,%a0
	jcc .L1022
	lea (-6,%a1),%a3
	move.w -64(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L1022
	lea (-4,%a1),%a3
	move.w %d5,(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L1022
	lea (-2,%a1),%a3
	move.w -62(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L1022
	move.w %d1,(%a1)
	addq.l #4,%a0
	add.l -68(%a5),%d1
	addq.l #8,%a1
	cmp.l %d3,%d4
	jne .L1026
	jra .L1025
.L1022:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1142:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1143
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1143
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1146
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1146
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
.L1143:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1146:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_8
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note
	.section	.text.f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes, @function
f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a5
	move.l 72(%sp),%a2
	move.l 76(%sp),%d3
.L1150:
	tst.w 20(%a5)
	jne .L1149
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
.L1153:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1170
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1171
	moveq #1,%d2
.L1155:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1158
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
	jhi .L1172
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1158
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1158
	clr.l %d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1160
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1158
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
	jhi .L1160
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1165
	sub.l %a0,%a0
.L1161:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1162
	moveq #1,%d0
.L1162:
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
	jeq .L1153
.L1152:
.L1149:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1165:
	move.w %d1,%a0
	jra .L1161
.L1171:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1155
.L1170:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1160:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1172:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1158:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
.L1174:
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1318
	cmp.w #1,%d0
	jls .L1319
	subq.w #1,%d0
.L1181:
	move.w %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1177:
	tst.l %a2
	jeq .L1183
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d1
	cmp.l %d3,%d1
	jcc .L1184
	move.b 3(%a2),%d7
	clr.l %d0
	move.b %d7,%d0
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1320
	clr.l %d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1187
	move.l %d0,%a3
	subq.l #1,%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1200
	move.w #3,%a3
.L1200:
	sub.l %a6,%a6
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1201:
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
	jne .L1202
	move.b 33(%a5),%d0
	jeq .L1204
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1207
	move.b %d6,34(%a5)
.L1204:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1321
.L1210:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1201
.L1313:
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1187:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
.L1183:
	move.l #3,68(%sp)
	move.l #2,72(%sp)
	clr.l 76(%sp)
	clr.l 80(%sp)
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d4
	sub.l %a6,%a6
	clr.l %d6
.L1211:
	lea (14,%a1),%a0
	move.w 12(%a1),%d3
	jne .L1214
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1213
	subq.l #1,%d6
	jeq .L1213
	move.w 26(%a1),%d3
	jeq .L1213
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d6
.L1215:
	move.l 68(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d7
	lsl.l %d0,%d7
	move.w 8(%a0),%d0
	cmp.w %d3,%d0
	jcc .L1250
.L1328:
	tst.w %d0
	jeq .L1250
	cmp.w #1,%d0
	jeq .L1322
	cmp.w 10(%a0),%d0
	jeq .L1323
.L1241:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d7,%d4
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1213
.L1212:
	moveq #2,%d1
	cmp.l %d6,%d1
	jne .L1211
.L1213:
	tst.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	jeq .L1216
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50,%a0
	clr.l %d0
.L1217:
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1219:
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
	jne .L1220
	move.l -26(%a0),%a2
	tst.l %a2
	jeq .L1220
	btst #0,-3(%a0)
	jeq .L1221
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1324
	or.w %d3,%d2
.L1220:
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1219
.L1216:
	tst.w %d2
	jeq .L1218
	move.w %d2,14676118
.L1218:
	clr.w %d3
	cmp.w %a6,%d3
	jeq .L1232
	move.w %a6,%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1232:
	not.w %d2
	and.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%d2
	move.w %a6,%d0
	or.w %d2,%d0
	move.w %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L1319:
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28
	jne .L1325
	tst.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42
	jne .L1326
.L1182:
	move.l %d1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1177
.L1323:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1314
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
	jhi .L1248
	tst.l %d0
	jeq .L1327
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a3
	add.l #14676128,%a3
	move.l %a2,(%a3)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1241
.L1214:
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
	jcs .L1328
.L1250:
	or.w %d7,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1329
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.b #1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+85(%d0.l*2)
	move.w 8(%a0),%d0
	jeq .L1241
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1241
.L1322:
	move.l (%a0),%a3
	lea (4,%a0),%a2
	move.l (%a2),%a4
	moveq #3,%d3
	cmp.l %a4,%d3
	jcc .L1314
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
	jhi .L1248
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
	jcc .L1314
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
	jcc .L1330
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
	jra .L1241
.L1320:
	tst.b %d7
	jeq .L1187
	move.l %d0,%d5
	moveq #4,%d6
	cmp.l %d5,%d6
	jcc .L1189
	moveq #4,%d5
.L1189:
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+70,%a3
	clr.l %d4
	lea f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1190:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1191
.L1332:
	move.b 13(%a3),%d0
	jeq .L1193
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1196
	move.b %d6,14(%a3)
.L1193:
	move.w (%a3),%d0
	jeq .L1331
.L1199:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1313
.L1317:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1332
.L1191:
	move.b %d0,%d7
	subq.b #1,%d7
	move.b %d7,12(%a3)
	cmp.b #1,%d0
	jne .L1194
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1333:
	move.w (%a3),%d0
	jne .L1199
	jra .L1331
.L1318:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1181
	moveq #64,%d0
	move.w %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1177
.L1326:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1177
.L1325:
	and.w #-9,%d2
	tst.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42
	jeq .L1182
	jra .L1326
.L1331:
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
	jne .L1317
	jra .L1313
.L1321:
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1201
	jra .L1313
.L1194:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1333
.L1202:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1205
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1334:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1210
	jra .L1321
.L1196:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1198
	move.w #256,%d0
.L1198:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1333
.L1205:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1334
.L1221:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1335
	lea (36,%a1),%a4
.L1226:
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
	btst #0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1227
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1227:
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
.L1230:
	btst #0,(%a3)
	jeq .L1231
	clr.b (%a3)
	move.w %a6,%d1
	or.w %d3,%d1
	move.w %d1,%a6
.L1231:
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1216
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1219
.L1324:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1226
.L1335:
.L1225:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+203
	jne .L1336
.L1229:
	cmp.w %d1,%d7
	jeq .L1230
.L1339:
	lsl.l #4,%d6
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
	jra .L1230
.L1207:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1337
	add.w #-256,%d0
.L1338:
	move.w %d0,24(%a5)
	jra .L1334
.L1337:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1338
.L1336:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1230
	jra .L1339
.L1329:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1330:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1184:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1327:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1314:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1248:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1341:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1342
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1340
	btst #0,184(%a0)
	jeq .L1348
.L1343:
.L1340:
	move.l (%sp)+,%d2
	rts
.L1348:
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
.L1342:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1350:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1351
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
	jeq .L1352
	clr.l %d1
.L1353:
	cmp.l %a0,%d0
	jls .L1357
	addq.l #1,%d1
	clr.l %d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1353
.L1352:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1358
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1367
	clr.l %d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1358
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1351:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1367:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1358:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1357:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5count:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%d0
.L1369:
	moveq #9,%d1
	move.l %d0,%a0
	cmp.l 94(%a0),%d1
	jcc .L1370
	move.l %d0,%a1
	move.l 90(%a0),%a0
	move.b 9(%a0),%d1
	jne .L1384
	clr.l %d1
	clr.l %d4
.L1371:
	move.l %d4,%d0
	movem.l (%sp)+,#28
	rts
.L1384:
	clr.l %d2
	move.b %d1,%d2
	cmp.b #63,%d1
	jhi .L1385
	lea (430,%a1),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	clr.l %d4
	move.l #-431,%d3
	sub.l %d0,%d3
.L1374:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	move.l %d3,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jeq .L1386
.L1375:
	cmp.l %a0,%d2
	jne .L1374
.L1387:
	clr.l %d1
.L1376:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jeq .L1371
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jne .L1376
	jra .L1371
.L1386:
	cmp.b #1,-64(%a0)
	seq %d1
	extb.l %d1
	sub.l %d1,%d4
	cmp.l %a0,%d2
	jne .L1374
	jra .L1387
.L1370:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1385:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_4_llvm_17885846601119351849
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5count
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
.L1389:
	move.b (%a0),%d0
	jeq .L1395
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	clr.l %d0
.L1391:
	cmp.l %a2,%d1
	jhi .L1393
	cmp.l %d0,%d3
	jeq .L1393
	cmp.b (%a0),%d2
	jeq .L1399
.L1394:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1391
.L1395:
	clr.w %d0
.L1390:
	move.l 32(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1084
	addq.l #8,%sp
	rts
.L1399:
	cmp.b 1(%a0),%d4
	jne .L1394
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
.L1393:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person:
	link.w %a5,#-40
	movem.l #16176,-(%sp)
	move.l 12(%a5),%a1
	move.l 16(%a5),%d1
.L1401:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1402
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
	jhi .L1449
	cmp.l %d1,%d3
	jls .L1402
	tst.l -40(%a5)
	jeq .L1400
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a0),%d2
	move.l 8(%a0),-22(%a5)
	move.l 12(%a0),-32(%a5)
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1450
	cmp.w #16,%d3
	jhi .L1451
.L1409:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1452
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
	jle .L1411
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1411
	move.l 8(%a5),%a0
	move.l 4088(%a0),-36(%a5)
	moveq #39,%d6
	cmp.l -36(%a5),%d6
	jcs .L1411
	move.l -40(%a5),%a3
	move.b 4(%a3),%d7
	move.w %d7,%a0
	cmp.b #30,%d7
	jls .L1412
	move.w #30,%a0
.L1412:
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
.L1411:
	move.l -40(%a5),%a3
	tst.b (%a3)
	jne .L1453
.L1407:
.L1400:
	movem.l -72(%a5),#3324
	unlk %a5
	rts
.L1451:
	moveq #16,%d3
	jra .L1409
.L1450:
	moveq #8,%d3
	jra .L1409
.L1453:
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
	jeq .L1454
.L1414:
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
.L1417:
	move.w %a1,%d6
	cmp.b #1,%d6
	jeq .L1455
.L1418:
	clr.l %d6
	move.w 10(%a2),%d6
	move.l %d6,%a1
	move.w #16,%a2
.L1419:
	move.l %a1,%d7
	muls.l -36(%a5),%d7
	move.l %a2,%d6
	lsr.l %d6,%d7
	move.l %d7,%a1
	tst.b %d0
	jne .L1420
	moveq #1,%d0
.L1420:
	tst.b %d1
	jne .L1421
	and.l #255,%d0
	subq.l #1,%d0
	cmp.l %d0,%a1
	jcc .L1423
	move.l %a1,%d0
.L1423:
	move.l %d2,%d1
	subq.l #6,%d1
	moveq #1,%d6
	cmp.l %d1,%d6
	jcc .L1427
	move.l -40(%a5),%a3
	clr.l %d1
	move.b 6(%a3),%d1
	lsl.l #8,%d1
	or.b 7(%a3),%d1
	add.l %a0,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jcc .L1425
	clr.l %d1
	move.b (%a3,%d0.l),%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1427
	move.l -40(%a5),%a3
	clr.l %d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1429
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d6
	cmp.l %d1,%d6
	jcc .L1429
	moveq #15,%d7
	cmp.l %d2,%d7
	jcc .L1456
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
	jhi .L1457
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
	jhi .L1433
	move.l -32(%a5),%d6
	sub.l -36(%a5),%d6
	move.l %d1,%d7
	add.l %d7,%d7
	move.l %d7,%a0
	add.l %d1,%a0
	cmp.l %d6,%a0
	jhi .L1433
	cmp.l %a1,%d0
	jhi .L1435
	move.l %a1,%a0
	sub.l %d0,%a0
	move.l %d1,%d6
	lsl.l #2,%d6
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l %a0,%a1
	jhi .L1435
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
	jeq .L1458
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
	jhi .L1441
.L1460:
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
	jls .L1439
	moveq #2,%d1
.L1439:
	move.w %d4,%d6
	and.w #-16,%d6
	cmp.w -26(%a5),%d6
	jge .L1400
	move.w %d4,%a1
	lea (15,%a1),%a1
	move.w %a1,%d6
	asr.w #4,%d6
	add.w %d6,%d1
	move.w %d1,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1400
	move.l 8(%a5),%a3
	move.l 4088(%a3),%a1
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L1400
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
.L1455:
	move.l (%a2),%a1
	move.l %a1,%d7
	lsr.l #4,%d7
	move.l %d7,%a1
	move.w #20,%a2
	jra .L1419
.L1454:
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
	jne .L1414
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1414
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1414
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1459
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
	jne .L1418
	jra .L1455
.L1458:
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
	jls .L1460
.L1441:
	move.w -32(%a5),%d1
	move.w %a0,%d5
	jra .L1439
.L1421:
	and.w #255,%d0
	move.w %a1,%d7
	and.l #0xFFFF,%d7
	divu.w %d0,%d7
	move.l %d7,%d0
	swap %d0
	and.l #65535,%d0
	jra .L1423
.L1433:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1457:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1459:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1435:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1402:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1452:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1449:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1456:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1429:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1425:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1427:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person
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
.L1462:
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L1463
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
	jhi .L1481
	sub.l %a3,%a1
	cmp.l %d2,%a1
	jcs .L1467
	move.l %d2,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	move.l %a0,%d3
	lsl.l #2,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	cmp.l %a1,%a0
	jhi .L1467
	tst.l %d0
	jeq .L1468
	tst.b %d1
	jeq .L1482
	move.l 32(%sp),%a0
	move.l %a0,%d2
	add.l %d0,%d2
	sub.l %a1,%a1
.L1471:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d1,%d0
	jcc .L1473
	and.l #255,%d0
	add.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1471
.L1484:
	tst.l %a1
	jeq .L1483
	move.l %a1,%d0
	subq.l #1,%d0
.L1468:
	movem.l (%sp)+,#3084
	rts
.L1473:
	move.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1471
	jra .L1484
.L1483:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1468
.L1482:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1467:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1481:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1463:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board:
	lea (-116,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 164(%sp),%a4
	move.l 168(%sp),%a5
	move.b 175(%sp),62(%sp)
.L1486:
	move.b 179(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1672
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1673
	cmp.l %d6,%d1
	jne .L1674
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1487:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1488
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
	jeq .L1491
	move.l 12(%a4),%d2
	clr.l %d3
.L1490:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a3,%d2
	cmp.l %d7,%d3
	jne .L1490
.L1491:
	move.w %a2,%d3
	move.b %d3,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1488:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
.L1492:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1492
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
	jeq .L1493
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1494
	subq.l #1,%d6
	jeq .L1495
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	tst.l %d7
	jne .L1830
	move.l #-2147483648,%d0
.L1496:
	cmp.l 180(%a4),%d0
	jeq .L1505
.L1504:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1504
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
	jls .L1831
.L1505:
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
	jne .L1512
.L1855:
	tst.l 54(%sp)
	jeq .L1513
	clr.b %d3
.L1514:
	move.l %a3,%a0
	move.l 54(%sp),%a1
	add.l %a3,%a1
	move.l 54(%sp),%d6
.L1516:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1516
.L1515:
	tst.b %d3
	jeq .L1678
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jeq .L1522
.L1521:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1521
.L1864:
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
	jhi .L1522
	move.l %d5,184(%a4)
	tst.b %d3
	jeq .L1832
	move.w #5,%a5
	move.b #1,108(%sp)
.L1523:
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
	jeq .L1559
	move.l %d1,%d3
	add.l %d3,%d3
	add.l %d1,%d3
	lsl.l #2,%d3
	add.l 12(%a4),%d3
	clr.l %d5
	move.b %d4,%d0
	move.w %a5,%d4
	move.w %d0,%a5
.L1557:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1685
	move.w #778,%d0
.L1558:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1557
	move.w %a5,%d4
.L1559:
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1554
	move.w %d1,%d3
.L1554:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #25,%d7
	jle .L1555
	moveq #26,%d7
.L1555:
	tst.w %d3
	jle .L1522
	cmp.w #14,%d0
	jle .L1522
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
	jeq .L1522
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
.L1560:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 108(%sp),%d0
	jne .L1686
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1560
.L1522:
	tst.b 50(%sp)
	jeq .L1520
	cmp.b #1,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jne .L1563
	clr.l %d0
.L1564:
	tst.b %d6
	jeq .L1688
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jeq .L1571
.L1570:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1570
.L1863:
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
	jhi .L1571
	move.l %d3,188(%a4)
	tst.b %d6
	jeq .L1833
	moveq #5,%d2
	move.b #1,54(%sp)
.L1572:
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
	jeq .L1579
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #2,%d3
	sub.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1577:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1690
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1577
.L1579:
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1574
	move.w %d1,%d3
.L1574:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #40,%d7
	jle .L1575
	moveq #41,%d7
.L1575:
	tst.w %d3
	jle .L1571
	cmp.w #29,%d0
	jle .L1571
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
	jeq .L1571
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
.L1580:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1691
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1580
.L1571:
	tst.b 50(%sp)
	jeq .L1569
	cmp.b #2,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jne .L1583
	clr.l %d0
.L1584:
	tst.b %d6
	jeq .L1693
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jeq .L1591
.L1590:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1590
.L1865:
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
	jhi .L1591
	move.l %d3,192(%a4)
	tst.b %d6
	jeq .L1834
	moveq #5,%d2
	move.b #1,54(%sp)
.L1592:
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
	jeq .L1599
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	add.l %d3,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1597:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1695
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1597
.L1599:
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1594
	move.w %d1,%d3
.L1594:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #55,%d7
	jle .L1595
	moveq #56,%d7
.L1595:
	tst.w %d3
	jle .L1591
	cmp.w #44,%d0
	jle .L1591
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
	jeq .L1591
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
.L1600:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1696
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1600
.L1591:
	tst.b 50(%sp)
	jeq .L1589
	cmp.b #3,92(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jne .L1603
	clr.l %d0
.L1604:
	tst.b %d3
	jeq .L1699
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jeq .L1607
.L1606:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1606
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
	jhi .L1607
	move.l %d4,196(%a4)
	tst.b %d3
	jeq .L1835
	moveq #5,%d2
	move.w #1,%a3
.L1608:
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
	jeq .L1615
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1613:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1701
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1613
.L1615:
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1610
	move.w %d1,%d3
.L1610:
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1611
	moveq #71,%d6
.L1611:
	tst.w %d3
	jle .L1607
	cmp.w #59,%d0
	jle .L1607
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
	jeq .L1607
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
.L1616:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1702
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1616
.L1607:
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
.L1525:
	cmp.l 58(%sp),%d2
	jcc .L1680
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 87(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a5
	cmp.b #2,62(%sp)
	jeq .L1836
	tst.b %d7
	jeq .L1681
	move.l #768,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1526:
	cmp.l (%a3),%d3
	jne .L1535
.L1552:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1525
.L1494:
	jsr (%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (116,%sp),%sp
	rts
.L1672:
	clr.l %d6
	move.w #1,%a2
	jra .L1487
.L1493:
	move.l 2(%a5),%d7
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1837
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1838
.L1676:
	move.l #-2147483648,%d1
.L1501:
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
.L1651:
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1654
.L1666:
	cmp.l 50(%sp),%a5
	jeq .L1494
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
	jne .L1839
	clr.l %d4
.L1648:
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
	jeq .L1666
	jra .L1654
.L1838:
	move.l %d7,%a0
	move.l %d3,%a1
	add.l %d7,%a1
	move.l %d3,%d1
.L1650:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1650
	bset #31,%d1
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
	jra .L1651
.L1654:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1654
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
	jhi .L1666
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
	jne .L1655
	tst.l %a5
	jeq .L1840
.L1809:
	move.l 40(%a4),%a0
	tst.l %a0
	jeq .L1664
	moveq #2,%d0
	cmp.l %a0,%d0
	jcc .L1668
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
	jhi .L1550
	sub.l %d0,%a0
	cmp.w #399,%a0
	jls .L1550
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1666
.L1495:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 66(%sp),-(%sp)
	clr.l %d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1841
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
.L1499:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcc .L1703
.L1842:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),50(%sp)
	move.l -6(%a3),%d6
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d6
	jne .L1619
	tst.b %d0
	jne .L1620
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b %d7
.L1618:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jne .L1630
.L1631:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jeq .L1494
.L1822:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcs .L1842
.L1703:
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.l %d6
	moveq #1,%d3
	move.l %d3,50(%sp)
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1631
.L1630:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1630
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
	jhi .L1631
	move.l %d0,(%a1)
	tst.b %d7
	jeq .L1633
	moveq #5,%d4
.L1633:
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
	jne .L1643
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1850:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jne .L1822
	jra .L1494
.L1619:
	move.l 50(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1621
	tst.b %d0
	jeq .L1843
	cmp.b #3,62(%sp)
	jeq .L1844
	cmp.l 54(%sp),%d1
	jcs .L1636
	clr.l %d0
	clr.b %d7
.L1627:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1629:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1629
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1628:
	moveq #4,%d4
.L1846:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1631
	jra .L1630
.L1620:
	cmp.b #3,62(%sp)
	jeq .L1845
	cmp.l 54(%sp),%d1
	jcs .L1636
	move.l #-1073741824,%d0
	clr.b %d7
	moveq #4,%d4
	jra .L1846
.L1674:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1487
.L1673:
	move.w #3,%a2
	jra .L1487
.L1837:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1676
	jra .L1838
.L1830:
	move.l %a3,%a0
	lea (%a3,%d7.l),%a1
	move.l %d7,%d0
.L1503:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1503
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1504
	jra .L1505
.L1841:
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
	jra .L1499
.L1844:
	cmp.l 74(%sp),%a0
	jeq .L1847
.L1635:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1638
	move.l %d1,%d3
.L1638:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1639:
	cmp.l %d1,%d3
	jeq .L1819
	cmp.l %d1,%a5
	jeq .L1664
	move.l 4(%a1),%d0
	jeq .L1818
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1819
.L1641:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1639
	move.l #536870912,%d0
	moveq #1,%d7
.L1626:
	tst.l %d6
	jne .L1627
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1846
.L1840:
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L1848
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jgt .L1849
.L1662:
	tst.w %d2
	jle .L1666
	cmp.w #3,%d0
	jle .L1666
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
	jeq .L1666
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
.L1670:
	move.l %d6,%d2
	jsr (%a6)
	and.l #6,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L1716
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1670
	jra .L1666
.L1643:
	muls.l 46(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,82(%sp)
	move.l 58(%sp),%d6
.L1644:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1712
	move.w #778,%d0
.L1645:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1644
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1850
.L1845:
	cmp.l 74(%sp),%a0
	jne .L1635
	move.l #-536870912,%d0
	moveq #1,%d7
	moveq #4,%d4
	jra .L1846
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
	jhi .L1552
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
	jeq .L1536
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
	jne .L1537
.L1546:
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
	jne .L1851
.L1538:
	cmp.l 58(%sp),%d2
	jcc .L1552
	move.l 54(%sp),%a1
	move.l 36(%a1),%d3
	move.l 40(%a1),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1549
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
	jhi .L1550
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1550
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1525
	jra .L1494
.L1851:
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
.L1547:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jne .L1684
.L1852:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jeq .L1538
.L1823:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jeq .L1852
.L1684:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jne .L1823
	jra .L1538
.L1537:
	move.l 108(%sp),%d0
	muls.l %d1,%d0
	move.l 54(%sp),%a1
	add.l 12(%a1),%d0
	move.l %d5,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	or.w #1856,%d3
	clr.l %d5
.L1544:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1683
.L1853:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1546
.L1824:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1853
.L1683:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1824
	jra .L1546
.L1655:
	muls.l %d7,%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,62(%sp)
.L1658:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr (%a6)
	tst.b %d2
	jeq .L1714
	bftst %d6{#29:#3}
	jne .L1714
	move.w #1018,%d0
.L1659:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jne .L1658
	move.l 62(%sp),%d6
	tst.l %a5
	jne .L1809
	jra .L1840
.L1831:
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
	jne .L1507
.L1511:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1854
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1866:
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
	jeq .L1855
.L1512:
	tst.b 92(%sp)
	seq %d3
	neg.b %d3
	tst.l 54(%sp)
	jne .L1514
	clr.l %d6
	jra .L1515
.L1680:
	move.l #-2147483648,%d3
	sub.l %a5,%a5
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1552
	jra .L1535
.L1836:
	tst.b %d7
	jeq .L1856
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1531
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1552
	jra .L1535
.L1681:
	move.l #256,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1526
.L1856:
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1857
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1552
	jra .L1535
.L1536:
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
	jeq .L1538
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
.L1542:
	jsr (%a6)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1682
	move.w #778,%d0
.L1543:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a4,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1542
	move.l 108(%sp),%d2
	jra .L1538
.L1682:
	move.w #1018,%d0
	jra .L1543
.L1712:
	move.w #1018,%d0
	jra .L1645
.L1714:
	move.w #778,%d0
	jra .L1659
.L1819:
	clr.l %d0
.L1818:
	clr.b %d7
	jra .L1626
.L1839:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1652:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1648
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1652
	jra .L1648
.L1636:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1640:
	move.l 4(%a0),%d0
	jeq .L1818
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1819
	cmp.l %d1,%d3
	jeq .L1819
	lea (10,%a0),%a0
	cmp.l %d1,%a5
	jeq .L1664
	addq.l #1,%d1
	jra .L1640
.L1582:
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1858
.L1589:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jeq .L1697
	clr.b %d3
.L1603:
	move.l 96(%sp),%a0
	move.l 88(%sp),%a1
	add.l %a0,%a1
	move.l 88(%sp),%d0
.L1605:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1604
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1605
	jra .L1604
.L1562:
	move.l %d2,%d3
	moveq #29,%d6
	lsl.l %d6,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1859
.L1569:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jeq .L1582
	clr.b %d6
.L1583:
	move.l 104(%sp),%a0
	move.l 74(%sp),%a1
	add.l %a0,%a1
	move.l 74(%sp),%d0
.L1585:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1584
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1585
	jra .L1584
.L1513:
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1860
.L1520:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jeq .L1562
	clr.b %d6
.L1563:
	move.l 100(%sp),%a0
	move.l 70(%sp),%a1
	add.l %a0,%a1
	move.l 70(%sp),%d0
.L1565:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1564
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1565
	jra .L1564
.L1843:
	move.l %a1,%a0
	add.l %d6,%a1
	move.l %d6,%d0
.L1623:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1623
	bset #31,%d0
	moveq #3,%d4
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1631
	jra .L1630
.L1531:
	or.w #768,%d3
.L1533:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1861:
	cmp.l (%a3),%d3
	jeq .L1552
	jra .L1535
.L1857:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1861
.L1621:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1624:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1624
	move.l %d7,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1862
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1846
.L1699:
	clr.l %d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jne .L1606
	jra .L1607
.L1693:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1590
	jra .L1591
.L1697:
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
	jne .L1606
	jra .L1607
.L1688:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1570
	jra .L1571
.L1678:
	clr.l %d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1521
	jra .L1522
.L1849:
	moveq #15,%d6
	jra .L1662
.L1848:
	move.w %d1,%d2
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jle .L1662
	jra .L1849
.L1847:
	move.l #536870912,%d0
	moveq #1,%d7
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
	jra .L1629
.L1832:
	addq.b #1,%d2
	move.w %d2,%a5
	move.b #4,108(%sp)
	jra .L1523
.L1835:
	addq.b #1,%d2
	move.w #4,%a3
	jra .L1608
.L1834:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1592
.L1833:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1572
.L1859:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1570
	jra .L1863
.L1860:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1521
	jra .L1864
.L1858:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1590
	jra .L1865
.L1862:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d4
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1631
	jra .L1630
.L1854:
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
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1866
.L1507:
	move.l 12(%a4),%d2
	clr.l %d3
.L1510:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1511
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1510
	jra .L1511
.L1685:
	move.w #1018,%d0
	jra .L1558
.L1690:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1577
	jra .L1579
.L1695:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1597
	jra .L1599
.L1701:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1613
	jra .L1615
.L1702:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1616
	jra .L1607
.L1686:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1560
	jra .L1522
.L1691:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1580
	jra .L1571
.L1696:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1600
	jra .L1591
.L1716:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1670
	jra .L1666
.L1550:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1549:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1668:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1664:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1868:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1869
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	clr.w (%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1869
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1869
	lea 8(%a3,%d0.l),%a0
	move.w #184,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1869
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1869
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
	jcc .L1869
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1869
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1869
	lea 28(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (17,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 32(%a3,%d0.l),%a1
	move.w %d3,(%a1)
	lea (19,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 36(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (21,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 40(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (23,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 44(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (25,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 48(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (27,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 52(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (29,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 56(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (31,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 60(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (33,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 64(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (35,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 68(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (37,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 72(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (39,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 76(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (41,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1869
	lea 80(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (43,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1869
	lea 84(%a3,%d0.l),%a0
	move.w #528,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1869:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_Cs1MRObbqTAFL_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_Cs1MRObbqTAFL_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_Cs1MRObbqTAFL_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0,%a0
.L1877:
.L1878:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1878
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1881
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1881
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
	lea f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1881
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1881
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
.L1881:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_Cs1MRObbqTAFL_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_Cs1MRObbqTAFL_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs9kgpBBzXmUg_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs9kgpBBzXmUg_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs9kgpBBzXmUg_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1886:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1887
	move.b 2(%a1),%d0
	jeq .L1885
	clr.l %d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	clr.l %d0
.L1890:
	cmp.l %a3,%a0
	jhi .L1912
	jeq .L1892
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1894
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1892
	cmp.b #63,%d1
	jhi .L1897
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1897
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1894
	cmp.b %d3,%d1
	jeq .L1894
.L1897:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1890
	clr.b %d0
.L1888:
.L1885:
	movem.l (%sp)+,#7180
	rts
.L1894:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1885
	pea g_anon_be884acf35dfe641d931bbd3279c4220_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1892:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1912:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1887:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs9kgpBBzXmUg_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs9kgpBBzXmUg_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask:
	subq.l #4,%sp
	movem.l #12326,-(%sp)
	move.l 28(%sp),%a2
	move.l 32(%sp),%a1
.L1914:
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
	jcc .L1915
	move.l %d0,%a5
.L1915:
	move.l %a5,46(%a2)
	move.l %a5,%d0
	moveq #9,%d3
	lsl.l %d3,%d0
	move.l %d0,%a0
	move.l %d1,%d0
	cmp.l %d1,%a0
	jcc .L1916
	move.l %a0,%d0
.L1916:
	move.l %d0,54(%a2)
	sub.l %d0,%d1
	move.l %d1,50(%a2)
	tst.l %a5
	jeq .L1917
	move.l 58(%a2),%d1
	moveq #1,%d0
	sub.l %d1,%d0
	moveq #1,%d3
	cmp.l %d1,%d3
	jcs .L1918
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
.L1917:
	add.l %a5,%d2
	move.l %d2,42(%a2)
	movem.l (%sp)+,#25612
	addq.l #4,%sp
	rts
.L1918:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask, .-f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs9kgpBBzXmUg_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs9kgpBBzXmUg_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs9kgpBBzXmUg_10amiga_game:
	lea (-36,%sp),%sp
	movem.l #15366,-(%sp)
	move.l 64(%sp),%a5
	move.b 79(%sp),%d0
	move.w %d0,%a6
.L1925:
	clr.l %d0
	move.b 101(%a5),%d0
	move.l %d0,-(%sp)
	move.l 72(%sp),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,(%a5)
	jeq .L1951
	lea (92,%a5),%a0
	move.l %a0,32(%sp)
	move.l 66(%a5),28(%sp)
	move.l 62(%a5),%d2
	move.l 28(%sp),%d4
	sub.l %d2,%d4
	move.l 46(%a5),%d3
	seq %d1
	neg.b %d1
	cmp.l #511,%d4
	jhi .L1927
	tst.b %d1
	jne .L1927
	move.b 70(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a0
	cmp.l 28(%sp),%d2
	sne %d0
	extb.l %d0
	move.l %a0,%d5
	and.l %d5,%d0
	btst #0,%d0
	jne .L1927
	move.b 28(%a5),%d0
	move.w %a6,%d1
	tst.b %d1
	jne .L1933
	cmp.b #-2,%d0
	jeq .L1975
	move.l 58(%a5),24(%sp)
	moveq #1,%d5
	sub.l 24(%sp),%d5
	move.l %d5,36(%sp)
	moveq #1,%d1
	cmp.l 24(%sp),%d1
	jcs .L1936
	move.w 38(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 32(%sp),%a0
	move.l (%a0,%d1.l),40(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1949:
	cmp.b #-1,%d0
	jeq .L1938
.L1939:
	move.l %d3,-(%sp)
	move.l 44(%sp),%a0
	pea 512(%a0)
	move.l 42(%a5),%d0
	sub.l %d3,%d0
	move.l %d0,-(%sp)
	move.l 80(%sp),-(%sp)
	jsr f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L1940
	cmp.b #-1,%d0
	jeq .L1938
	move.w #768,%d2
	move.l 46(%a5),%d3
.L1941:
	tst.l %d3
	jeq .L1947
	cmp.b #-2,28(%a5)
	jeq .L1976
.L1947:
	move.w #2,(%a5)
.L1924:
	move.w %d2,%d0
	movem.l (%sp)+,#24636
	lea (36,%sp),%sp
	rts
.L1927:
	move.l 58(%a5),%d0
	moveq #1,%d5
	cmp.l %d0,%d5
	jcs .L1929
	ext.l %d0
	lsl.l #2,%d0
	move.l 32(%sp),%a0
	move.l (%a0,%d0.l),%d0
	add.l %d2,%d0
	move.l %d0,28(%sp)
	move.l %d4,%a6
	cmp.l 72(%sp),%d4
	jhi .L1977
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 72(%sp),%d4
	sls %d0
	neg.b %d0
	and.b %d1,%d0
	move.b %d0,24(%sp)
	btst #0,70(%a5)
	jeq .L1978
.L1931:
	move.l 38(%a5),%d0
	move.l %a6,%d4
	add.l %d0,%d4
	cmp.l %d0,%d4
	jcs .L1952
	cmp.l %a0,%d4
	jls .L1979
.L1952:
	move.w #768,%d2
	jra .L1941
.L1977:
	move.l 72(%sp),%a6
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 72(%sp),%d4
	sls %d0
	neg.b %d0
	and.b %d1,%d0
	move.b %d0,24(%sp)
	btst #0,70(%a5)
	jne .L1931
	jra .L1978
.L1951:
	move.w #-255,%d2
.L1926:
	move.w %d2,%d0
	movem.l (%sp)+,#24636
	lea (36,%sp),%sp
	rts
.L1978:
	clr.l %d0
	move.b 24(%sp),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	move.l %a1,-(%sp)
	move.l %a6,-(%sp)
	move.l 44(%sp),-(%sp)
	move.l %a5,-(%sp)
	lea (78,%sp),%a0
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,55(%sp)
	jne .L1944
	move.l 46(%a5),%d3
	move.w #768,%d2
	jra .L1941
.L1979:
	move.l %a6,-(%sp)
	move.l 32(%sp),-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l %d4,38(%a5)
	lea (12,%sp),%sp
.L1945:
	add.l %a6,%d2
	move.l %d2,62(%a5)
	tst.b 24(%sp)
	jne .L1980
.L1942:
	move.w #-256,%d2
.L1981:
	move.w %d2,%d0
	movem.l (%sp)+,#24636
	lea (36,%sp),%sp
	rts
.L1980:
	move.l 46(%a5),%d3
	move.w #-255,%d2
	jra .L1941
.L1976:
	move.l 68(%sp),-(%sp)
	lea (48,%sp),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	addq.l #4,%sp
	move.w #2,(%a5)
	jra .L1924
.L1933:
	move.l 58(%a5),24(%sp)
	moveq #1,%d5
	sub.l 24(%sp),%d5
	move.l %d5,36(%sp)
	moveq #1,%d1
	cmp.l 24(%sp),%d1
	jcs .L1936
	move.w %d5,%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 32(%sp),%a0
	move.l (%a0,%d1.l),40(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d0
	jne .L1949
	move.l 68(%sp),%a0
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
	tst.b %d0
	jne .L1939
.L1938:
	move.l %d2,%d3
	add.l #512,%d3
	sub.l 28(%sp),%d3
	move.w 26(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 32(%sp),%a0
	add.l (%a0,%d0.l),%d2
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	move.l 48(%sp),%a0
	pea (%a0,%d3.l)
	jsr memcpy
	move.l %d3,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 48(%sp),58(%a5)
	move.l 44(%sp),-(%sp)
	move.l 84(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	move.w #-256,%d2
	jra .L1981
.L1944:
	move.l 56(%sp),%a6
	move.l 62(%a5),%d2
	add.l %a6,%d2
	move.l %d2,62(%a5)
	tst.b 24(%sp)
	jeq .L1942
	jra .L1980
.L1975:
	move.l 68(%sp),%a0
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
	jsr -468(%a6)
	tst.l %d0
	jeq .L1942
	move.l 58(%a5),24(%sp)
	moveq #1,%d5
	sub.l 24(%sp),%d5
	move.l %d5,36(%sp)
	moveq #1,%d0
	cmp.l 24(%sp),%d0
	jcs .L1936
	move.w 38(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 32(%sp),%a0
	move.l (%a0,%d0.l),40(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 68(%sp),%a0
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
	tst.b %d0
	jeq .L1938
	jra .L1939
.L1940:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d3
	jra .L1941
.L1929:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1936:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs9kgpBBzXmUg_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs9kgpBBzXmUg_10amiga_game
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1983:
	clr.l %d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	moveq #24,%d0
	add.l 24(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs9kgpBBzXmUg_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1993
	move.b %d0,7(%sp)
.L1987:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1985:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1993:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1989
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1988
	move.b #1,367(%a0,%d0.l)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1985
.L1989:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1988:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_9_llvm_17885846601119351849
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849
	.section	.text.f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game, @function
f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a0
.L1995:
	moveq #3,%d0
	cmp.l 28(%sp),%d0
	jcc .L1996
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
	jeq .L2010
.L2005:
	move.l 20(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2000:
.L2010:
	move.l 28(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2011
.L1998:
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L2005
	moveq #11,%d0
	cmp.l 28(%sp),%d0
	jcc .L2012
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
	jne .L2005
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.b 7(%a0),%d0
	move.l %d0,12(%sp)
	move.w #32,%a1
	add.l %d0,%a1
	cmp.l 28(%sp),%a1
	jhi .L2005
	tst.l 12(%sp)
	jeq .L2006
	lea (32,%a0),%a1
	move.l 12(%sp),%d0
	add.l %a1,%d0
	move.l %d0,8(%sp)
	move.l #-2128831035,%d0
.L2004:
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
	jne .L2004
.L2003:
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
	jne .L2005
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
.L2006:
	move.l #-2128831035,%d0
	jra .L2003
.L2012:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1996:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_32
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2011:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game, .-f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849:
	link.w %a5,#-24
	move.l 20(%a5),%d1
.L2014:
	move.l 12(%a5),%a0
	move.l (%a0),-22(%a5)
	move.l 4(%a0),-18(%a5)
	move.l -18(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	move.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.l %d0,%a0
	pea 1738(%a0)
	move.l 16(%a5),-(%sp)
	lea (-14,%a5),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read
	move.b -14(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #3,%d0
	jeq .L2015
	cmp.b #-1,%d0
	jne .L2016
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -18(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game
	move.l -8(%a5),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L2017
	move.l -12(%a5),%d1
.L2017:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	unlk %a5
	rts
.L2018:
.L2016:
	move.l 8(%a5),%a0
	move.b %d0,2(%a0)
	move.b -13(%a5),3(%a0)
	move.w #2,(%a0)
	unlk %a5
	rts
.L2015:
	move.l 8(%a5),%a0
	clr.w (%a0)
	unlk %a5
	rts
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L2023:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (20,%sp),%sp
	cmp.l #65535,%d0
	jhi .L2030
	tst.b %d0
	seq %d0
	extb.l %d0
	neg.l %d0
	and.l %d1,%d0
	jne .L2042
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2027:
.L2042:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	move.w -6(%a5),-18(%a5)
	lea (16,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L2043
	move.w -4(%a5),%d0
.L2030:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L2046:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2043:
	move.l -4(%a5),-16(%a5)
	pea 1.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L2044
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L2032
	tst.b %d1
	jeq .L2039
	cmp.l -16(%a5),%a0
	jhi .L2036
.L2039:
	clr.l %d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
.L2045:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2032:
	tst.b %d1
	jne .L2036
	clr.l %d0
	clr.l -16(%a5)
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L2045
.L2044:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L2046
.L2036:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L2045
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game:
	link.w %a5,#-40
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L2048:
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	move.w -22(%a5),%d2
	move.b -20(%a5),-33(%a5)
	move.b -19(%a5),-29(%a5)
	lea (12,%sp),%sp
	cmp.w #2,%d2
	jeq .L2065
	btst #0,%d2
	jeq .L2066
	move.b -33(%a5),%d0
	or.b -29(%a5),%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L2054
.L2056:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	cmp.w #1,%d2
	jeq .L2055
.L2053:
	clr.l %d0
.L2058:
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
.L2057:
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L2065:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	cmp.b #-1,-33(%a5)
	jne .L2051
	move.b -29(%a5),%d0
	btst #0,%d0
	jeq .L2053
.L2055:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L2059
	move.l -4(%a5),-38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L2057
.L2066:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	clr.l %d0
	jra .L2058
.L2054:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L2056
	move.b -26(%a5),-33(%a5)
	move.b -25(%a5),-29(%a5)
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L2051:
	move.b -33(%a5),1(%a2)
	move.b -29(%a5),2(%a2)
	moveq #1,%d0
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L2059:
	clr.l -38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L2057
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
.L2068:
	move.w 22(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jeq .L2070
.L2073:
	clr.b %d0
	movem.l (%sp)+,#28
	rts
.L2079:
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jne .L2073
.L2070:
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 900(%a1,%d0.l),%d2
	cmp.l 24(%sp),%d2
	jeq .L2074
	tst.l %d2
	sne %d3
	neg.b %d3
	lea (896,%a1),%a0
	clr.l %d1
.L2071:
	cmp.l (%a0),%d2
	seq %d0
	neg.b %d0
	and.b %d3,%d0
	jne .L2079
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d4
	cmp.l %d1,%d4
	jne .L2071
	movem.l (%sp)+,#28
	rts
.L2074:
	moveq #1,%d0
.L2069:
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
.L2081:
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
.L2082:
	cmp.l %d2,%d4
	jeq .L2085
	tst.l (%a2)
	jne .L2093
.L2085:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2082
.L2094:
	clr.b %d3
.L2084:
.L2080:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L2093:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L2085
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L2080
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2082
	jra .L2094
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
.L2096:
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
	jhi .L2097
	tst.b %d0
	jeq .L2098
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2100:
	cmp.b 12(%a0),%d3
	jeq .L2101
.L2102:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L2100
.L2098:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	clr.l %d2
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a5
.L2104:
	cmp.l %d2,%d4
	jeq .L2106
	tst.l (%a2)
	jeq .L2106
	cmp.b #1,12(%a2)
	jeq .L2107
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2106
.L2107:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2106
	cmp.b 35(%sp),%d3
	jeq .L2127
.L2108:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L2095
.L2106:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2104
	clr.b %d0
.L2095:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2101:
	cmp.l 4(%a0),%d5
	jeq .L2102
	moveq #1,%d0
.L2103:
.L2128:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2127:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2108
	cmp.b #7,%d0
	jeq .L2108
	moveq #1,%d0
	jra .L2128
.L2097:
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
.L2130:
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
	move.w .L2133(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&10
.L2133:
	.word .L2161-.L2133
	.word .L2141-.L2133
	.word .L2140-.L2133
	.word .L2139-.L2133
	.word .L2138-.L2133
	.word .L2137-.L2133
	.word .L2159-.L2133
	.word .L2135-.L2133
	.word .L2134-.L2133
	.word .L2132-.L2133
.L2153:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2135:
	tst.l %a1
	sne %d2
	neg.b %d2
	move.b %d2,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d1
.L2149:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	move.b 8(%sp),%d2
	and.b %d0,%d2
	jne .L2175
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2149
.L2161:
	moveq #1,%d0
.L2142:
.L2129:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2159:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2134:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2137:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2132:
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
.L2141:
	tst.l %a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2140:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2176
	tst.b %d0
	jeq .L2161
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2148:
	cmp.l (%a0),%a1
	jeq .L2159
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2148
	moveq #1,%d0
	jra .L2129
.L2139:
	cmp.w #2,(%a2)
	jeq .L2161
	cmp.l 20(%a2),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2138:
	cmp.b #2,59(%a2)
	jeq .L2161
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
.L2175:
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
	jne .L2177
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2153
	jhi .L2154
	cmp.b #2,%d1
	jeq .L2129
.L2151:
	move.b %d2,%d0
.L2178:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2154:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2151
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2177:
	clr.b %d2
	move.b %d2,%d0
	jra .L2178
.L2176:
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
.L2180:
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
.L2181:
	move.l (%a0),%d0
	jeq .L2182
	cmp.l %d1,%d0
	jeq .L2182
	cmp.b #1,12(%a0)
	jeq .L2202
.L2182:
	addq.l #1,%a5
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %a5,%d0
	jne .L2181
.L2192:
	sub.l %a5,%a5
.L2183:
	move.b 2245(%a2),%d1
	cmp.b #7,%d1
	jhi .L2186
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2194
	move.l 24(%a0),%d0
	cmp.l %a5,%d0
	jeq .L2187
	tst.l %d0
	jeq .L2187
.L2194:
	lea (18,%sp),%a0
.L2187:
	move.w #2,(%a0)
	movem.l (%sp)+,#11264
	addq.l #8,%sp
	rts
.L2202:
	move.l %d1,-(%sp)
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2192
	move.w %a5,%a5
	move.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	add.l %d0,%d0
	move.l 896(%a2,%d0.l),%a5
	tst.l %a5
	jeq .L2183
	clr.l 14(%sp)
.L2185:
	move.l 14(%sp),%d0
	cmp.l 28(%sp),%d0
	jeq .L2189
	cmp.l (%a3),%a5
	jeq .L2190
.L2189:
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2185
	jra .L2183
.L2190:
	move.l 14(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2185
	jra .L2183
.L2186:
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
.L2204:
	moveq #23,%d0
	cmp.l %d1,%d0
	jcc .L2210
	clr.l %d0
	move.b 22(%a0),%d0
	lsl.l #8,%d0
	or.b 23(%a0),%d0
	clr.l %d2
	move.b 19(%sp),%d2
	lsl.l #2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2207
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L2207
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
.L2210:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2207:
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
.L2212:
	moveq #17,%d0
	cmp.l %d1,%d0
	jcc .L2218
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
	jhi .L2215
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2215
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
.L2218:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2215:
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
.L2220:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2221
	move.b 1(%a5),%d3
	jne .L2231
	clr.b %d0
.L2222:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2231:
	clr.l %d6
	move.b %d3,%d6
	clr.l %d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a2
.L2224:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2226
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2224
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2226:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2221:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2233:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2234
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
	jeq .L2241
	move.b -8(%a5),%d0
.L2237:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2234:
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
.L2241:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2237
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2243:
	clr.l %d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2244
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2245:
	cmp.l %d0,%a1
	jeq .L2256
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2257
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2250
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2250
	cmp.b %d2,%d4
	jeq .L2258
.L2251:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2245
.L2244:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2258:
	clr.l %d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2251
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
.L2257:
	clr.w %d2
	clr.w %d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2250:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2256:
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
.L2260:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2266
	clr.l %d1
	move.b 30(%a0),%d1
	lsl.l #8,%d1
	or.b 31(%a0),%d1
	clr.l %d2
	move.b 19(%sp),%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	jhi .L2263
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2263
	clr.l %d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2266:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2263:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2268:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2269
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2269
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2269:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2274:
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
	jhi .L2275
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2276:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2277
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2278:
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2277:
	move.w %d0,%d1
	lsl.w #4,%d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2275:
	lsl.w #4,%d2
	jra .L2276
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.w 14(%sp),%a1
.L2282:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2290
	move.b %d0,%d2
	addq.b #1,%d2
.L2286:
	add.b %d1,%d0
	and.l #31,%d0
	move.w %a1,2260(%a0,%d0.l*2)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	rts
.L2290:
	cmp.b #31,%d1
	jhi .L2291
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
.L2291:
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
.L2293:
	moveq #27,%d0
	cmp.l %d2,%d0
	jcc .L2299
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
	jhi .L2296
	sub.l %d0,%d2
	moveq #25,%d1
	cmp.l %d2,%d1
	jcc .L2296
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
.L2299:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2296:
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
.L2301:
	moveq #29,%d1
	cmp.l %d0,%d1
	jcc .L2307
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
	jhi .L2304
	sub.l %d1,%d0
	moveq #5,%d2
	cmp.l %d0,%d2
	jcc .L2304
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
.L2307:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2304:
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
.L2309:
	cmp.b #7,%d1
	jhi .L2310
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2308
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2308
	cmp.b #3,%d1
	jeq .L2317
.L2312:
.L2308:
	moveq #1,%d0
	rts
.L2317:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
.L2310:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2319:
	move.b 2250(%a2),%d4
	clr.l %d2
	move.b %d4,%d2
	jeq .L2320
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,%a4
.L2323:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	clr.l %d0
.L2324:
	cmp.l (%a0),%d1
	jne .L2336
	tst.b %d6
	jne .L2360
.L2336:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2324
.L2337:
	cmp.l %d2,%d3
	jeq .L2320
.L2357:
.L2322:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2323
	pea g_anon_36683225439e53b7ed2c8edfda26a160_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2360:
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
	jne .L2357
.L2320:
	moveq #3,%d6
	cmp.l 2328(%a2),%d6
	jcc .L2325
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2318
	and.l #255,%d3
	move.l %a2,%d5
	add.l #672,%d5
	lsl.l #4,%d2
	add.l %d5,%d2
	lea (16,%a2),%a2
	clr.l %d0
.L2328:
	tst.b %d4
	jne .L2361
	clr.b %d1
.L2329:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2362
	cmp.w #2,(%a2)
	jeq .L2363
	moveq #1,%d1
.L2334:
	cmp.b 72(%a2),%d1
	jeq .L2335
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2335:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2328
.L2318:
	movem.l (%sp)+,#7420
	rts
.L2361:
	move.l %d5,%a0
.L2330:
	btst #0,14(%a0)
	jeq .L2332
	clr.l %d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2364
.L2332:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2330
	clr.b %d1
	jra .L2329
.L2363:
	cmp.b #2,59(%a2)
	jeq .L2334
	move.b 58(%a2),%d1
	jra .L2334
.L2364:
	moveq #2,%d1
	jra .L2329
.L2362:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2325:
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
.L2366:
	cmp.l %d0,%d1
	jls .L2367
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L2367
	move.b (%a1,%d0.l),%d3
	move.w %d3,%a0
	move.b (%a1,%d2.l),%d2
	move.l %d0,%d3
	addq.l #2,%d3
	cmp.l %d1,%d3
	jcc .L2367
	addq.l #3,%d0
	cmp.l %d1,%d0
	jcc .L2367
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
.L2367:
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
.L2372:
	move.l 80(%sp),%a0
	move.b 32(%a0),67(%sp)
	move.l 4(%a0),%d6
	tst.b 67(%sp)
	jne .L2373
	tst.l %d6
	jeq .L2401
	move.l 80(%sp),%a0
	move.l (%a0),%a2
.L2385:
	move.l 80(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2387
.L2390:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2386:
.L2373:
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
.L2376:
	move.b 66(%sp),%d3
	addq.b #1,66(%sp)
	cmp.l %a0,%d6
	jls .L2377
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
	jne .L2402
.L2378:
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2376
.L2403:
.L2384:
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
	jeq .L2385
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2402:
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
.L2380:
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
	jeq .L2381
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
	jle .L2382
	cmp.l %a6,%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2381:
	addq.l #4,%d4
	cmp.l %a4,%d3
	jne .L2380
	move.l %d7,%a6
	move.l 68(%sp),%a4
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2376
	jra .L2403
.L2382:
	cmp.l %a6,%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2381
.L2387:
	move.l 80(%sp),%a1
	move.l 24(%a1),%a3
	clr.l %d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a4
	lea f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,%a5
	move.w 72(%sp),%d7
	move.w 74(%sp),%a6
.L2388:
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
	jne .L2404
.L2389:
	addq.l #1,%d2
	addq.l #8,%a3
	cmp.l %d5,%d2
	jeq .L2390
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
	jeq .L2389
.L2404:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2377:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2401:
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
.L2406:
	move.l 28(%a0),46(%sp)
	jeq .L2415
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
.L2408:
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
	jeq .L2409
	cmp.l 60(%sp),%d2
	jeq .L2430
	jls .L2414
.L2409:
	tst.w 44(%sp)
	jeq .L2418
	cmp.l 50(%sp),%d2
	jeq .L2431
	jcc .L2414
.L2418:
	move.l %d2,50(%sp)
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
.L2412:
.L2414:
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2408
.L2432:
	move.l 80(%sp),%a1
	move.l 50(%sp),2(%a1)
	move.l 64(%sp),6(%a1)
	move.w 70(%sp),10(%a1)
	move.w 68(%sp),12(%a1)
.L2407:
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2430:
	cmp.l 72(%sp),%d6
	jhi .L2409
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2408
	jra .L2432
.L2431:
	cmp.l 64(%sp),%d6
	jcc .L2414
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
	jra .L2414
.L2415:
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
.L2434:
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
	jlt .L2502
	move.l 66(%sp),%d1
.L2435:
	tst.l 70(%sp)
	jlt .L2503
	move.l 70(%sp),%d0
.L2436:
	move.l %d1,%d7
	cmp.l %d1,%d0
	jls .L2437
	move.l %d0,%d7
.L2437:
	moveq #3,%d1
	cmp.l %d7,%d1
	jcs .L2438
.L2465:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2438:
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
	jeq .L2479
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2441
	move.w %d5,%d0
.L2441:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,58(%sp)
	cmp.w %d3,%d5
	jle .L2442
	move.w %d5,%d3
.L2442:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,92(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2443
	move.w %d4,%d0
.L2443:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,100(%sp)
	cmp.w %d2,%d4
	jle .L2444
	move.w %d4,%d2
.L2444:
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
.L2445:
	addq.b #1,90(%sp)
	cmp.l %a0,%a6
	jls .L2446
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
	jne .L2504
.L2447:
	move.l 62(%sp),%a0
	add.l 54(%sp),%a0
	move.b 91(%sp),%d4
	cmp.b 90(%sp),%d4
	jne .L2445
	move.l 124(%sp),%d7
	moveq #32,%d0
	cmp.l 96(%sp),%d0
	jcs .L2470
	moveq #1,%d1
	cmp.l 96(%sp),%d1
	jcc .L2465
.L2440:
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
.L2466:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2467:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2473
.L2439:
.L2471:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2473
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2471
.L2473:
	cmp.l %d3,%d1
	jne .L2466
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
.L2468:
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jgt .L2505
.L2469:
	addq.l #4,%a2
	cmp.l %d3,%a2
	jeq .L2465
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jle .L2469
	jra .L2505
.L2503:
	move.l 78(%sp),%d0
	sub.l %a0,%d0
	jra .L2436
.L2502:
	move.l 74(%sp),%d1
	sub.l %a1,%d1
	jra .L2435
.L2479:
	moveq #2,%d0
	move.l %d0,96(%sp)
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
	jra .L2466
.L2504:
	move.w %d0,%d5
	bfextu %d0{#0:#16},%d2
	move.l 62(%sp),%d4
	sub.l %a2,%a2
.L2449:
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
	jle .L2451
	move.w %d3,%d0
.L2451:
	move.w %d0,%a0
	cmp.l 58(%sp),%a0
	jlt .L2450
	move.w %d2,%d0
	cmp.w %d2,%d3
	jge .L2452
	move.w %d3,%d0
.L2452:
	move.w %d0,%a0
	cmp.l 92(%sp),%a0
	jgt .L2450
	move.w %d5,%d0
	cmp.w %d5,%d6
	jle .L2453
	move.w %d6,%d0
.L2453:
	move.w %d0,%a0
	cmp.l 100(%sp),%a0
	jlt .L2450
	move.w %d5,%d0
	cmp.w %d5,%d6
	jge .L2454
	move.w %d6,%d0
.L2454:
	move.w %d0,%a0
	cmp.l 116(%sp),%a0
	jgt .L2450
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
	jeq .L2455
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
	jlt .L2506
	move.l %d1,%a1
	sub.l 108(%sp),%a1
	tst.l %a1
	jlt .L2455
	cmp.l 46(%sp),%a1
	jgt .L2455
	move.l 70(%sp),%d0
	muls.l 104(%sp),%d0
	move.l 66(%sp),%d1
	muls.l 120(%sp),%d1
	sub.l %d1,%d0
.L2474:
	tst.l %d0
	jlt .L2455
	cmp.l 46(%sp),%d0
	jhi .L2455
	cmp.l #65535,46(%sp)
	jhi .L2507
.L2461:
	moveq #31,%d0
	cmp.l 96(%sp),%d0
	jcs .L2463
	move.l %a1,%d0
	moveq #14,%d1
	lsl.l %d1,%d0
	divu.l 46(%sp),%d0
	move.w 98(%sp),%a1
	move.l %d0,128(%sp,%a1.l*4)
.L2463:
	addq.l #1,96(%sp)
.L2455:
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
	jne .L2508
.L2450:
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2449
	jra .L2447
.L2508:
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
	jcs .L2460
	move.w 98(%sp),%a0
	move.l %d0,128(%sp,%a0.l*4)
.L2460:
	addq.l #1,96(%sp)
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2449
	jra .L2447
.L2505:
	add.l %d2,%d0
	move.l %d0,%d0
	jpl .L2509
	addq.l #1,%d0
.L2509:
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
	jne .L2469
.L2470:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2506:
	move.l %d0,%a1
	sub.l %d1,%a1
	sub.l 112(%sp),%a0
	move.l %a0,46(%sp)
	tst.l %a1
	jlt .L2455
	cmp.l %a1,%a0
	jlt .L2455
	move.l 66(%sp),%d0
	muls.l 120(%sp),%d0
	move.l 70(%sp),%d1
	muls.l 104(%sp),%d1
	sub.l %d1,%d0
	jra .L2474
.L2507:
	move.l 46(%sp),%d1
	move.l %a1,%d0
.L2462:
	lsr.l #1,%d0
	move.l %d1,%a0
	lsr.l #1,%d1
	cmp.l #131071,%a0
	jhi .L2462
	move.l %d1,46(%sp)
	move.l %d0,%a1
	jra .L2461
.L2446:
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
.L2511:
	move.l (%a0),(%a2)
	move.w 4(%a0),4(%a2)
	clr.w (%a0)
	move.w (%a2),%d0
	btst #0,%d0
	jne .L2510
	move.b 18(%a0),%d0
	cmp.b #-1,%d0
	jeq .L2525
	move.b 19(%a0),11(%sp)
	clr.l %d1
	move.b %d0,%d1
	cmp.b 11(%sp),%d0
	jne .L2526
	st %d0
.L2516:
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
.L2518:
.L2512:
.L2510:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2525:
	move.w 6(%a0),%d0
	move.l 8(%a0),%d1
	clr.w 6(%a0)
	btst #0,%d0
	jeq .L2527
	move.w #1,(%a2)
	move.l %d1,2(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2526:
	move.l %d1,%d0
	muls.l 12(%a1),%d0
	move.l %d0,12(%sp)
	clr.l %d0
	move.b 11(%sp),%d0
	add.l 16(%a1),%d0
	add.l 12(%sp),%d0
	cmp.l 4(%a1),%d0
	jcc .L2519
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
	jra .L2510
.L2527:
	move.l 12(%a0),(%a2)
	move.w 16(%a0),4(%a2)
	clr.w 12(%a0)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2519:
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
.L2529:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2536
	move.b (%a1),%d3
	add.b 1(%a1),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2536
	tst.b %d3
	jeq .L2535
	clr.b %d1
	move.w #4,%a0
.L2533:
	cmp.l %a0,%d2
	jls .L2534
	addq.b #1,%d1
	clr.l %d0
	move.b (%a1,%a0.l),%d0
	lsl.l #2,%d0
	lea 2(%a0,%d0.l),%a0
	cmp.b %d3,%d1
	jne .L2533
.L2532:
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
.L2535:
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
.L2536:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2534:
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
.L2540:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2546
	clr.l %d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	clr.l %d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2543
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2543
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
.L2546:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2543:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
	move.w 18(%a5),%d0
.L2548:
	bfextu %d0{#16:#8},%d1
	move.l %d1,%a0
	clr.l %d1
	move.b %d0,%d1
	bftst %d0{#16:#8}
	jeq .L2549
	move.w %a0,%d0
	cmp.b #2,%d0
	jeq .L2550
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	move.w %d0,%d1
	move.w #-1,%a0
.L2552:
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
.L2550:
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
.L2549:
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
.L2557:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2565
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
	jhi .L2560
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2560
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
	jhi .L2562
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2562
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
.L2565:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2562:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2560:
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
.L2567:
	moveq #25,%d0
	cmp.l %d1,%d0
	jcc .L2573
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
	jhi .L2570
	sub.l %d0,%d1
	moveq #13,%d2
	cmp.l %d1,%d2
	jcc .L2570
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
.L2573:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2570:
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
.L2575:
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
	jcc .L2576
	move.l 8(%a5),%a3
	move.b (%a3,%d0.l),%d4
	jeq .L2594
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a1
	sub.l %d0,%a1
	add.l 8(%a5),%d0
	move.l %d0,-18(%a5)
	clr.l %d2
	sub.l %a0,%a0
	move.w %a2,%a2
.L2581:
	cmp.l %a1,%d2
	jcc .L2580
	moveq #1,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2580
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
	jcc .L2580
	moveq #3,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2580
	cmp.l %d1,%a2
	jle .L2583
	addq.l #1,%a0
	addq.l #4,%d2
	cmp.l %d4,%a0
	jne .L2581
	lsl.l #2,%d4
	subq.l #2,%d4
	cmp.l %a1,%d4
	jcc .L2580
	moveq #1,%d1
	or.l %d4,%d1
	cmp.l %a1,%d1
	jcc .L2580
	move.l -18(%a5),%a0
	clr.w %d0
	move.b (%a0,%d4.l),%d0
	lsl.w #8,%d0
	move.b (%a0,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2574:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2594:
	move.l #256,%d0
.L2577:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2583:
	move.l -18(%a5),%a3
	move.b (%a3,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a3,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l %a0
	jeq .L2574
	move.l %d2,%d3
	subq.l #4,%d3
	cmp.l %a1,%d3
	jcc .L2580
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a1,%d4
	jcc .L2580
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
	jcc .L2580
	moveq #1,%d4
	or.l %d2,%d4
	cmp.l %a1,%d4
	jcc .L2580
	cmp.l %d1,%d3
	jge .L2574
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
.L2580:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2576:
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
.L2596:
	cmp.b #7,%d1
	jhi .L2607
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
	jeq .L2613
.L2607:
	clr.w %d1
.L2597:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2613:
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
	jlt .L2614
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jlt .L2615
.L2599:
	asr.l #4,%d0
	move.l %d0,-40(%a5)
	move.l -36(%a5),%a2
	move.w 60(%a2),%a2
	move.l %a2,-36(%a5)
	move.w -18(%a5),%a0
	move.w -32(%a5),%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L2600
	tst.w -32(%a5)
	jlt .L2608
	cmp.w #-2047,-28(%a5)
	jge .L2602
	move.l #-32768,%d0
	sub.l %a0,%d0
	move.l %d0,-28(%a5)
	move.l #32767,%d1
	sub.l %a2,%d1
	move.l #-32768,%d0
.L2603:
	add.l %d1,%d1
	cmp.l %a1,%d1
	jgt .L2610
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
.L2617:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2600:
	move.w -32(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-32(%a5)
.L2601:
	cmp.w #-2047,-28(%a5)
	jlt .L2609
.L2616:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
.L2604:
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l -32(%a5),%d1
	sub.l -36(%a5),%d1
	jpl .L2603
	move.l -36(%a5),%d1
	sub.l -32(%a5),%d1
	jra .L2603
.L2615:
	moveq #15,%d1
	add.l %d1,%d0
	jra .L2599
.L2614:
	moveq #15,%d2
	add.l %d2,%d1
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jge .L2599
	jra .L2615
.L2609:
	move.l #-32768,%d0
	jra .L2604
.L2608:
	move.l #-32768,-32(%a5)
	cmp.w #-2047,-28(%a5)
	jlt .L2609
	jra .L2616
.L2610:
	clr.w %d1
	move.l %a1,%d2
	asr.l #4,%d2
	move.l -40(%a5),%d0
	asr.l #4,%d0
	muls.l %d0,%d2
	move.l %d2,%a1
	jra .L2617
.L2602:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l #32767,%d1
	sub.l -36(%a5),%d1
	jra .L2603
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-52
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2619:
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
.L2620:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2686
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2625:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2663
	cmp.b #-1,%d0
	jeq .L2663
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2689
.L2623:
.L2663:
.L2624:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2625
.L2686:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2690
.L2626:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2691
	tst.b %d1
	jeq .L2637
	lea (1744,%a4),%a0
	and.l #255,%d1
	add.l %a0,%d1
	clr.b %d0
.L2635:
	addq.l #1,%a0
	cmp.b #31,%d0
	jhi .L2636
	and.l #255,%d0
	move.b -1(%a0),188(%a3,%d0.l)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2636:
	cmp.l %d1,%a0
	jne .L2635
.L2637:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2692
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2638:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2639:
	cmp.l %a0,%a1
	jeq .L2693
.L2643:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2694
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2643
.L2693:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2695
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2696
	tst.b %d3
	jne .L2697
.L2648:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2662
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
.L2694:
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
	jra .L2639
.L2662:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -92(%a5),#23804
	unlk %a5
	rts
.L2695:
	move.b -41(%a5),%d0
	btst #0,%d0
	jeq .L2698
.L2660:
	move.b #1,-41(%a5)
	jra .L2648
.L2690:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2626
	clr.l %d2
	move.b -2(%a5),%d2
	and.l #255,%d1
	add.l %d2,%d1
	lea 72(%a3,%d2.l),%a1
	lea 608(%a4,%d2.l),%a0
	moveq #64,%d0
	cmp.l %d2,%d0
	jhi .L2699
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
.L2630:
	cmp.l %a0,%a2
	jeq .L2700
	move.b (%a0),%d0
	addq.l #1,%a0
	btst #0,%d0
	jeq .L2701
	st %d0
.L2641:
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2630
	jra .L2626
.L2689:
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
	jhi .L2702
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
	jra .L2620
.L2698:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2653:
	tst.l (%a2)
	jne .L2703
.L2654:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2653
.L2704:
	clr.b -41(%a5)
	jra .L2648
.L2703:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2660
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2653
	jra .L2704
.L2697:
	lea (2196,%a4),%a2
	clr.l %d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2651:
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
	jhi .L2652
	and.l #255,%d2
	move.w -30(%a5),150(%a3,%d2.l*2)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2652:
	cmp.l %a2,%d3
	jne .L2651
	jra .L2648
.L2701:
	move.b 1071(%a0),%d0
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2630
	jra .L2626
.L2702:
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
	jra .L2620
.L2699:
	moveq #64,%d2
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
	jra .L2630
.L2691:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2700:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2696:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2692:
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
.L2706:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2707
	cmp.w #2,%d0
	jeq .L2708
	tst.w %d0
	jne .L2709
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2723
.L2709:
	clr.b %d0
.L2716:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2708:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2709
	cmp.b #-1,%d0
	jeq .L2709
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
.L2707:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
.L2723:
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
	jhi .L2709
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2709
	clr.l %d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2724
	move.l -18(%a5),%a0
	move.b 608(%a0,%d0.l),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2724:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2726:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2727
	tst.b %d0
	jne .L2922
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2732
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2729:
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
	jhi .L2824
.L2924:
	tst.b %d1
	jeq .L2824
	move.l #67174399,%d0
.L2725:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2727:
	cmp.w #179,-84(%a5)
	jgt .L2821
	tst.b %d0
	jne .L2821
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2732
	tst.b -118(%a5)
	jne .L2821
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2821
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2923
	move.w #-1,-100(%a5)
.L2763:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2786
	btst #0,502(%a2)
	jeq .L2919
.L2786:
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
	jeq .L2919
	move.w -100(%a5),%d2
	bfextu %d2{#16:#8},%d0
	bftst %d2{#16:#8}
	jeq .L2788
	cmp.b #2,%d0
	jhi .L2789
	clr.l %d0
	move.w %d2,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2922:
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
	jls .L2924
.L2824:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2825
	tst.b %d0
	jeq .L2825
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2821:
	moveq #0,%d0
	not.w %d0
.L2730:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2825:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2826
	tst.b %d0
	jeq .L2826
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2826:
	tst.b -116(%a5)
	jeq .L2737
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2821
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2798
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2925
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2737:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2739
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2926
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2923:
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
	jls .L2823
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%a1
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2765
	moveq #64,%d1
.L2765:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (608,%a2),%a2
	move.l %a2,-92(%a5)
.L2766:
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
.L2767:
	cmp.l -88(%a5),%d0
	jeq .L2927
	move.l %d0,%d1
	addq.l #1,%d1
	btst #0,(%a0)
	jeq .L2928
	addq.l #1,%a0
	cmp.l %a1,%d1
	jeq .L2764
	move.l %d1,%d0
	jra .L2767
.L2788:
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
	jge .L2789
.L2919:
	clr.l %d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2823:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2764:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2771
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2763
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2773:
.L2774:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2775
	cmp.b -118(%a5),%d0
	jne .L2774
	jra .L2763
.L2739:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2743
	tst.b %d0
	jeq .L2743
	clr.l %d1
.L2741:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	clr.l %d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2732
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2790
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2928:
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
	jge .L2782
	cmp.w %d2,%d0
	jgt .L2782
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2782
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2782
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2782
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2782:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2784
	move.b -119(%a5),%d0
.L2784:
	and.l #255,%d0
	move.l %d0,%a1
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2785
	moveq #64,%d1
.L2785:
	cmp.l -122(%a5),%a1
	jeq .L2764
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
	jra .L2767
.L2775:
	cmp.b #7,-116(%a5)
	jhi .L2776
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
	jle .L2929
.L2780:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2781
	move.b -118(%a5),%d0
.L2781:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2774
	jra .L2763
.L2929:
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
	jeq .L2780
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2780
.L2789:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2926:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2930
	moveq #24,%d0
	lsl.l %d0,%d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2931:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2798:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2743:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2827
	tst.b %d0
	jeq .L2827
	moveq #1,%d1
	jra .L2741
.L2790:
	move.l #256,%d0
	move.l 8(%a5),%a2
	or.b 188(%a2,%a0.l),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2930:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2725
	moveq #24,%d2
	lsl.l %d2,%d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2931
.L2925:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2801
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2802
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2803
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2804
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2827:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2828
	tst.b %d0
	jeq .L2828
	moveq #2,%d1
	jra .L2741
.L2801:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2828:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2829
	tst.b %d0
	jeq .L2829
	moveq #3,%d1
	jra .L2741
.L2802:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2829:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2830
	tst.b %d0
	jeq .L2830
	moveq #4,%d1
	jra .L2741
.L2803:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2830:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2831
	tst.b %d0
	jeq .L2831
	moveq #5,%d1
	jra .L2741
.L2804:
	move.l #393215,%d0
.L2733:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2831:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2832
	tst.b %d0
	jeq .L2832
	moveq #6,%d1
	jra .L2741
.L2832:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2833
	tst.b %d0
	jeq .L2833
	moveq #7,%d1
	jra .L2741
.L2833:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2834
	tst.b %d0
	jeq .L2834
	moveq #8,%d1
	jra .L2741
.L2834:
	tst.b -106(%a5)
	jeq .L2835
	tst.b %d0
	jeq .L2835
	moveq #9,%d1
	jra .L2741
.L2835:
	tst.b -118(%a5)
	jeq .L2836
	tst.b %d0
	jeq .L2836
	moveq #10,%d1
	jra .L2741
.L2836:
	tst.b -116(%a5)
	jeq .L2837
	tst.b %d0
	jeq .L2837
	moveq #11,%d1
	jra .L2741
.L2837:
	tst.b -114(%a5)
	jeq .L2838
	tst.b %d0
	jeq .L2838
	moveq #12,%d1
	jra .L2741
.L2838:
	tst.b -102(%a5)
	jeq .L2839
	tst.b %d0
	jeq .L2839
	moveq #13,%d1
	jra .L2741
.L2839:
	tst.b -96(%a5)
	jeq .L2840
	tst.b %d0
	jeq .L2840
	moveq #14,%d1
	jra .L2741
.L2840:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2841
	tst.b %d0
	jeq .L2841
	moveq #15,%d1
	jra .L2741
.L2841:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2771:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2927:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2776:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2732:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2933:
	move.l 12(%a5),-(%sp)
	move.l 94(%a2),-(%sp)
	move.l 90(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2934
	cmp.b #10,%d0
	jeq .L2934
.L2935:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2936
	move.l 12(%a5),%a0
	cmp.b #1,367(%a2,%a0.l)
	jeq .L2937
	clr.l %d0
.L2938:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2934:
	btst #0,-2(%a5)
	jeq .L2935
	move.l -16(%a5),%d1
	jra .L2935
.L2937:
	move.w 14(%a5),%a0
	move.l %a0,%d0
	lsl.l #2,%d0
	move.l 110(%a2,%d0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2936:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_5_llvm_17885846601119351849
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2948:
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
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2961
	clr.w %d0
.L2949:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2961:
	move.l -36(%a5),-44(%a5)
	move.l 8(%a5),%a0
	move.b 106(%a0),-39(%a5)
	move.l -44(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -16(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a4
	jsr (%a4)
	lea (16,%sp),%sp
	move.b -39(%a5),%d0
	cmp.b -3(%a5),%d0
	jeq .L2953
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2951
	clr.l %d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2952
.L2953:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2956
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
.L2954:
	cmp.b -21(%a5),%d5
	jne .L2955
	cmp.b -20(%a5),%d4
	jne .L2955
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2962
.L2955:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2953
.L2952:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2954
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2952
	jra .L2953
.L2962:
	move.l -52(%a5),-44(%a5)
	jra .L2953
.L2956:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2951:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849
	.section	.text.f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2964:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2966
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
	jcc .L2966
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2966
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
	jcc .L2966
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2966
	clr.l %d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2970
	cmp.l %a1,%d1
	jcs .L2970
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2966:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2970:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2974:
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
	jeq .L2975
	clr.l %d4
	move.b %d3,%d4
.L2979:
	tst.l %d1
	jne .L3014
.L2981:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L2991:
.L3014:
	move.l %d2,%d0
	add.l %d1,%d0
	move.l %d2,%a0
	sub.l %a1,%a1
.L2977:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L3015
.L2978:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L2981
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L2978
.L3015:
	sub.l %a1,%d1
	add.l %a1,%d2
	subq.l #1,%d4
	jne .L2979
.L2980:
.L2975:
	tst.l %d1
	jne .L3016
	tst.l %d2
	jeq .L2981
	move.w #60,10(%a2)
.L2987:
	move.b %d3,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L3016:
	move.l %d2,%a1
	add.l %d1,%a1
	move.l %d2,%a0
	clr.l %d0
.L2984:
	cmp.b #12,(%a0)
	jeq .L2989
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L2984
	move.l %d1,%d0
.L2985:
.L2989:
	tst.l %d2
	jeq .L2981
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
	jls .L2992
	moveq #60,%d0
.L2992:
	move.w %d0,10(%a2)
	jne .L2987
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L3018:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3019
	cmp.w #2,%d0
	jeq .L3020
	tst.w %d0
	jne .L3023
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L3022:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L3021:
	unlk %a5
	rts
.L3020:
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
	jra .L3021
.L3023:
	moveq #1,%d0
	clr.l %d1
	unlk %a5
	rts
.L3019:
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
	jra .L3021
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L3027:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L3028
	tst.b -154(%a5)
	jne .L3123
.L3028:
	btst #0,500(%a2)
	jne .L3124
	cmp.w #-1,%d3
	jeq .L3042
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3056
	cmp.w #2,%d0
	jeq .L3057
	tst.w %d0
	jne .L3058
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3125
.L3059:
	cmp.b #-1,%d2
	jeq .L3066
	and.l #255,%d2
.L3062:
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
	jeq .L3077
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3064:
	clr.l %d1
.L3068:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3069
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3069:
	cmp.l %d0,%a0
	jne .L3068
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3070
	lea -84(%a5,%d1.l),%a0
.L3067:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3070:
	tst.l -178(%a5)
	jeq .L3042
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3072:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3073
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3073:
	cmp.l -190(%a5),%d0
	jne .L3072
.L3042:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3124:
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
	jne .L3126
	lea (-84,%a5),%a0
.L3032:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3052:
	tst.l -178(%a5)
	jeq .L3042
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3054:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3055
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3055:
	cmp.l -190(%a5),%d0
	jne .L3054
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3123:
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
	jne .L3127
	lea (-84,%a5),%a0
.L3029:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3037:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L3038
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3040:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3041
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3041:
	cmp.l %d0,%a0
	jne .L3040
.L3038:
	cmp.w -180(%a5),%d3
	jeq .L3042
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3043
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
	jne .L3120
.L3044:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3047
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3047:
	tst.l -178(%a5)
	jeq .L3042
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3048:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3049
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3049:
	cmp.l -190(%a5),%d0
	jne .L3048
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3126:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d1
.L3050:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3051
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3051:
	cmp.l %d0,%a0
	jne .L3050
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3052
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3052
.L3057:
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
	jra .L3059
.L3043:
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
	jeq .L3047
.L3120:
	move.l %d0,%a0
	add.l %d1,%d0
.L3045:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3046
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3046:
	cmp.l %a0,%d0
	jne .L3045
	jra .L3044
.L3077:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3070
.L3056:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L3066
	move.b -151(%a5),%d2
	jra .L3059
.L3066:
	clr.l %d2
	jra .L3062
.L3125:
	cmp.b #-1,%d2
	jeq .L3058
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
	jne .L3062
.L3058:
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_24,%a0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_24+5,%d0
	clr.l %d1
	jra .L3068
.L3127:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d2
.L3035:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3036
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3036:
	cmp.l %d0,%a0
	jne .L3035
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3037
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L3037
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a2
	move.b 63(%sp),%d6
	move.w 66(%sp),%a6
.L3129:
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
	jeq .L3130
	and.l #255,%d3
	lea (684,%a2),%a3
	moveq #1,%d2
	clr.l %d4
	lea memmove,%a4
.L3131:
	cmp.b (%a3),%d6
	jeq .L3133
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3134
	pea 16.w
	pea -12(%a3)
	move.w %d4,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a2,%d0.l)
	jsr (%a4)
	addq.l #1,%d4
	lea (12,%sp),%sp
.L3133:
	cmp.l %d3,%d2
	jeq .L3151
.L3132:
	addq.l #1,%d2
	lea (16,%a3),%a3
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3131
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3130:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3148
	moveq #60,%d0
	move.l #672,%d3
.L3139:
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
.L3151:
	move.b %d4,%d3
	move.b %d4,2250(%a2)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%d2
	jeq .L3135
.L3148:
	move.l %d0,%a1
	add.l %d1,%a1
	move.l %d0,%a0
	clr.l %d2
.L3136:
	cmp.b #12,(%a0)
	jeq .L3135
	addq.l #1,%a0
	addq.l #1,%d2
	cmp.l %a1,%a0
	jne .L3136
	move.l %d1,%d2
.L3135:
	cmp.b #7,%d3
	jhi .L3137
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
	jls .L3139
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
.L3137:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3134:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1244
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3153:
	lea (-336,%a5),%a3
	move.l %a5,-1230(%a5)
	move.l %a3,%a0
.L3154:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1230(%a5),%a0
	jne .L3154
	btst #0,185(%a4)
	jne .L3155
	btst #0,834(%a4)
	jne .L3741
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3163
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
.L3471:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3507
	move.b 839(%a4),%d0
.L3189:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3159
	tst.b %d1
	jeq .L3196
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3194:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3478
	and.l #255,%d0
	lsl.l #4,%d0
	lea 368(%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1022(%a5)
	move.l 8(%a2),-1018(%a5)
	move.l 12(%a2),-1014(%a5)
.L3195:
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3194
.L3196:
	moveq #24,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3742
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
.L3197:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3197
	move.l %d0,-1126(%a5)
	move.l %a0,-1090(%a5)
	move.l 274(%a4),-1202(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),%d5
	jne .L3198
	move.l -762(%a5),%a6
	moveq #4,%d0
	cmp.l %a6,%d0
	jcc .L3199
	move.l -766(%a5),-1230(%a5)
	move.l -1230(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3743
.L3198:
	move.l -1202(%a5),%a2
	clr.l 4088(%a2)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a3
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
	jhi .L3159
	lea (-964,%a5),%a3
	cmp.b #1,%d0
	jls .L3210
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3211:
	move.l %d5,%a0
	move.l %d4,%d3
.L3212:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3213
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3213
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3216
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3212
.L3216:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3211
	move.l %d7,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	move.l %d0,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jne .L3218
.L3217:
	lea f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3223:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%a3
	jne .L3223
.L3224:
	move.b 70(%a4),-1186(%a5)
	cmp.b #4,-1186(%a5)
	jhi .L3159
.L3220:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3159
	tst.b %d0
	jeq .L3229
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
.L3230:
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
	jeq .L3231
	and.l #255,%d2
	move.l %d0,%d3
.L3235:
	tst.l %d1
	jne .L3744
.L3232:
.L3284:
.L3285:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3230
.L3778:
	move.l -1218(%a5),%a4
.L3229:
	tst.l -1170(%a5)
	jeq .L3331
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
.L3289:
	move.l -1226(%a5),%a0
	move.b 12(%a0),-1227(%a5)
	move.l (%a0),-1210(%a5)
	move.l 4(%a0),-1218(%a5)
	jeq .L3488
	move.l -1218(%a5),%d4
	move.l -1210(%a5),%d5
	sub.l %a3,%a3
	clr.l -1222(%a5)
.L3301:
	move.l %d5,%d2
	add.l %d4,%d2
	move.l %d5,%a0
	sub.l %a1,%a1
.L3291:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3745
	addq.l #1,%a0
	moveq #1,%d1
	cmp.l %d2,%a0
	jne .L3291
	move.l %d5,%a0
	move.l %d4,%d0
.L3290:
	moveq #1,%d2
	cmp.l -1194(%a5),%d2
	jcc .L3241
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
.L3300:
	cmp.l -1194(%a5),%a2
	jhi .L3242
	cmp.l %a4,%d7
	jcs .L3245
	cmp.l %d7,%d2
	jhi .L3245
	tst.l %d0
	jne .L3746
.L3293:
	tst.b %d1
	jne .L3299
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d1
	tst.l %d4
	jne .L3301
	move.l %d5,%a0
	jra .L3300
.L3741:
	btst #0,836(%a4)
	jne .L3747
	cmp.w #2,222(%a4)
	jeq .L3507
	clr.l -1170(%a5)
.L3160:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3189
	move.b %d1,%d0
	jra .L3189
.L3210:
	move.l %d7,%d1
	lsl.l #2,%d1
	add.l %a3,%d1
	move.l %d1,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jeq .L3748
.L3218:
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
.L3221:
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
	jeq .L3749
	tst.b %d0
	jne .L3306
	cmp.l %d5,%a3
	jeq .L3492
	move.l %a3,%a6
	addq.l #4,%a3
.L3306:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3307
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3310
.L3304:
	cmp.b #-1,%d4
	jeq .L3312
.L3751:
	cmp.b #63,%d4
	jhi .L3313
	and.l #255,%d4
	move.l -1130(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3313
	cmp.b #-1,-1186(%a5)
	jeq .L3312
	cmp.b -1186(%a5),%d0
	jeq .L3312
.L3313:
	addq.l #1,%d2
	cmp.l -1178(%a5),%d2
	jeq .L3750
.L3317:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4732(%a4),%d2
	jcs .L3221
	pea g_anon_be884acf35dfe641d931bbd3279c4220_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3310:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3495
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3307
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3310
.L3311:
.L3786:
	cmp.b #-1,%d4
	jne .L3751
.L3312:
	cmp.b #1,-1218(%a5)
	jls .L3496
	move.b -1162(%a5),%d0
	jne .L3316
	moveq #1,%d0
.L3316:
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
.L3315:
	moveq #3,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3319
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 3(%a0),%d0
	moveq #10,%d1
	lsl.l %d1,%d0
	move.l %d0,-1218(%a5)
	cmp.l -1166(%a5),%d0
	jhi .L3752
	move.l -1166(%a5),%a0
	sub.l -1218(%a5),%a0
	moveq #15,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3753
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
	jhi .L3754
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
	jhi .L3323
	move.l %a0,%d4
	sub.l %a1,%d4
	move.l %d0,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d0,%a0
	cmp.l %d4,%a0
	jhi .L3323
	cmp.l -1206(%a5),%d1
	jhi .L3328
	move.l -1206(%a5),%a0
	sub.l %d1,%a0
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	cmp.l %a0,%d3
	jhi .L3328
	clr.w %d3
	move.b -1226(%a5),%d3
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d3,%d0
	move.w %d6,%d4
	and.w #-16,%d4
	cmp.w -1146(%a5),%d4
	jge .L3313
	move.w %d0,%d4
	lsl.w #4,%d4
	cmp.w -1158(%a5),%d4
	jle .L3313
	move.l 4088(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3313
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
	jne .L3317
.L3750:
	move.l -1130(%a5),%a4
	move.l %d5,-1226(%a5)
	tst.l %a6
	jeq .L3224
	lea f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3228:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jeq .L3224
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jne .L3228
	jra .L3224
.L3478:
	clr.l %d0
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3194
	jra .L3196
.L3393:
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
.L3397:
	cmp.l (%a0),%d2
	jeq .L3755
.L3415:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3397
	move.l -1174(%a5),%a3
	move.l (%a3),-1170(%a5)
	move.l 4(%a3),-1218(%a5)
	tst.w %d3
	jne .L3417
	moveq #1,%d0
	cmp.l -1218(%a5),%d0
	jcc .L3241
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
	jhi .L3242
	move.l -1218(%a5),%d1
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L3245
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	cmp.l %d1,%d0
	jhi .L3245
	clr.l %d1
	clr.l -1134(%a5)
	moveq #2,%d5
	move.l %d5,-1194(%a5)
	moveq #1,%d0
	move.l %d0,-1166(%a5)
.L3418:
	btst #0,%d6
	jeq .L3501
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jne .L3756
.L3407:
	moveq #39,%d2
	cmp.l %d7,%d2
	jcs .L3448
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a2)
	move.l %d4,4(%a2)
	move.l -340(%a5),%d7
	addq.l #1,%d7
	move.l %d7,-340(%a5)
.L3448:
	move.l -1222(%a5),%a2
	addq.l #1,344(%a2)
.L3386:
	lea (34,%a6),%a6
	addq.l #1,-1230(%a5)
	moveq #34,%d4
	add.l %d4,-1226(%a5)
	cmp.l -1186(%a5),%a6
	jne .L3370
	move.l -1060(%a5),%d7
	move.l -1222(%a5),%a4
.L3369:
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1202(%a5),%a2
	move.l -1206(%a5),%a3
	move.l 4088(%a3),1360(%a2)
	move.l 4088(%a3),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3383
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
	jcs .L3341
	move.l -1174(%a5),%a3
	btst #0,265(%a3)
	jeq .L3505
	move.b #40,-1226(%a5)
.L3449:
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
	jeq .L3506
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
.L3450:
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
	jls .L3451
	add.l %d1,%d1
	lea (%a3,%d1.l),%a1
	move.w %d6,(%a1)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L3451
	lea 4(%a3,%d1.l),%a1
	move.w -1222(%a5),(%a1)
	move.l %a0,%d0
	addq.l #5,%d0
	cmp.l %d2,%d0
	jcc .L3451
	lea 8(%a3,%d1.l),%a1
	move.w #184,(%a1)
	addq.l #2,%d0
	cmp.l %d2,%d0
	jcc .L3451
	lea 12(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (9,%a0),%a1
	cmp.l %d2,%a1
	jcc .L3451
	lea 16(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (11,%a0),%a0
	move.l %a0,-1222(%a5)
	tst.l %d3
	jeq .L3457
	tst.b %d5
	jeq .L3757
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
.L3453:
	addq.l #1,%d7
	cmp.l %d2,%d1
	jcc .L3451
	lea (-4,%a0),%a2
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.w %d5,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %d2,%a1
	jcc .L3451
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d4,%d0
	cmp.l %d3,%d7
	jne .L3453
.L3457:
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
	jcc .L3451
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
	jhi .L3455
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3455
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
	jsr f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3460:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3460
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
.L3161:
.L3507:
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3749:
	tst.b %d0
	jne .L3304
	cmp.l %a3,%d5
	jeq .L3304
.L3309:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3307
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1130(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3494
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3309
	jra .L3304
.L3496:
	clr.l %d4
	jra .L3315
.L3155:
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_36,-336(%a5)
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
	jcc .L3163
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
	jra .L3471
.L3492:
	sub.l %a6,%a6
	jra .L3304
.L3744:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	clr.l %d0
.L3233:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3758
.L3234:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3285
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3234
.L3758:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3235
	move.l %d3,-1222(%a5)
.L3231:
	tst.l %d1
	jne .L3759
.L3236:
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3480
.L3780:
	move.l %d1,%d5
	move.l -1222(%a5),%d6
	sub.l %a3,%a3
	clr.l -1226(%a5)
.L3254:
	move.l %d6,%d3
	add.l %d5,%d3
	move.l %d6,%a0
	sub.l %a1,%a1
.L3239:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3760
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3239
	move.l %d6,%a0
	move.l %d5,%d0
.L3238:
	moveq #1,%d3
	cmp.l -1118(%a5),%d3
	jcc .L3241
	move.b 1(%a2),%d4
	clr.l %d7
	move.b %d4,%d7
	move.l %d7,%a6
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d7,%d3
	lsl.l #2,%d3
	add.l %d7,%d3
.L3253:
	moveq #3,%d7
	cmp.l -1118(%a5),%d7
	jcc .L3242
	cmp.l %a4,%a6
	jhi .L3245
	cmp.l %a4,%d3
	jhi .L3245
	tst.l %d0
	jne .L3761
.L3246:
	tst.b %d2
	jne .L3252
.L3772:
	addq.w #1,%a3
	move.l %d5,%d0
	moveq #1,%d2
	tst.l %d5
	jne .L3254
	move.l %d6,%a0
	jra .L3253
.L3299:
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
	jeq .L3491
	moveq #9,%d2
.L3302:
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
	jge .L3303
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1158(%a5),%d3
	jle .L3303
	move.l -1202(%a5),%a2
	move.l 4088(%a2),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3303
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
.L3303:
	move.l -1206(%a5),%d0
	cmp.l -1226(%a5),%d0
	jne .L3289
	move.l -1182(%a5),%a4
.L3331:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3331
	move.l %d0,-1086(%a5)
	move.l %a0,-1082(%a5)
.L3332:
	lea g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0,%a2
	move.l (%a2),%d7
	tst.l %d7
	jne .L3332
	move.l -1174(%a5),%a3
	move.l 8(%a3),%d5
.L3333:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3333
	move.l %d0,-1162(%a5)
	move.l %a0,-1078(%a5)
	move.l -766(%a5),%a0
	move.l -762(%a5),%a2
	moveq #2,%d0
	cmp.l %a2,%d0
	jcc .L3334
	move.b 2(%a0),%d2
	jeq .L3335
	and.l #255,%d2
	lea (16,%a0),%a0
	lea (-16,%a2),%a1
	clr.l %d1
	moveq #16,%d0
.L3337:
	cmp.l %d0,%a2
	jcs .L3762
	jeq .L3341
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3340
	moveq #1,%d4
	cmp.l %a1,%d4
	jcc .L3341
	cmp.b #63,%d3
	jhi .L3343
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3343
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3340
	cmp.b %d4,%d3
	jeq .L3340
.L3343:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a1
	cmp.l %d2,%d1
	jne .L3337
.L3335:
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	clr.l %d6
.L3347:
	cmp.l #1023,%d1
	jls .L3345
	add.l %a0,%d6
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3497
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -996(%a5),%d4
	clr.l %d0
	lea (16,%sp),%sp
.L3348:
	cmp.b #-1,%d2
	jeq .L3349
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
.L3349:
	move.l %d6,-890(%a5)
	move.l #256,-886(%a5)
	move.b %d3,-882(%a5)
	move.l %d4,-898(%a5)
	move.l %d0,-894(%a5)
	clr.b -881(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3350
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
	jsr f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jeq .L3763
	move.l -1178(%a5),%a3
	move.l 4(%a3),%d5
	move.l 330(%a4),%d4
	jeq .L3353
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
.L3357:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l -1222(%a5),%d3
	jls .L3358
	move.l -1222(%a5),%d3
.L3358:
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jls .L3357
	move.l -1226(%a5),%d7
	move.l -1230(%a5),%a4
	move.l -1202(%a5),%a2
	clr.l 1360(%a2)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	clr.l -1210(%a5)
.L3355:
	clr.l 344(%a4)
	move.l -1206(%a5),%a2
	move.l 4088(%a2),%d0
	jeq .L3369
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
.L3370:
	move.l %d7,%d0
	lsl.l #3,%d0
	lea -660(%a5,%d0.l),%a2
	tst.l %d7
	jne .L3764
.L3379:
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jls .L3385
.L3769:
	move.l %a6,-(%sp)
	move.l -1226(%a5),-(%sp)
	jsr f__RNvXsj_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jne .L3386
.L3387:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.w 20(%a6),%d1
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
.L3388:
	cmp.w 20(%a0),%d1
	jeq .L3765
.L3389:
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3388
.L3382:
	move.w 16(%a6),%d3
	clr.l %d4
	move.w %d3,%d4
	move.l %d4,-1210(%a5)
	cmp.b #1,%d6
	jls .L3393
	cmp.b #3,%d6
	jeq .L3394
	cmp.b #4,%d6
	jeq .L3393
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
.L3395:
	cmp.l (%a0),%d2
	jeq .L3766
.L3398:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3395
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
	jeq .L3400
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
	jhi .L3767
.L3401:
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3407
	cmp.w #6,%d3
	jhi .L3407
	moveq #72,%d0
	cmp.w %a3,%d0
	jcs .L3407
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
	lea f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready7smaller,%a3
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
.L3408:
	lsl.w #3,%d3
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
.L3409:
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jeq .L3410
.L3768:
	move.l %a4,14676040
	move.l -1218(%a5),14676052
	move.w %a3,14676056
	moveq #1,%d5
	moveq #3,%d3
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jne .L3768
.L3410:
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
	jcs .L3411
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
.L3399:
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3407
.L3746:
	tst.b %d3
	jeq .L3294
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3296:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3489
	and.l #255,%d0
	add.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3296
.L3771:
	tst.l %a1
	jeq .L3293
	subq.l #1,%a1
	cmp.l -1222(%a5),%a1
	jls .L3293
	move.l %a1,-1222(%a5)
	jra .L3293
.L3764:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3380:
	cmp.w (%a0),%d0
	jle .L3381
	cmp.w 4(%a0),%d1
	jge .L3381
	cmp.w 2(%a0),%d2
	jle .L3381
	cmp.w 6(%a0),%d3
	jlt .L3728
.L3381:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3380
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jhi .L3769
.L3385:
	tst.l %d2
	jne .L3387
.L3728:
	move.b 24(%a6),%d6
	jra .L3382
.L3765:
	move.w 22(%a6),%d2
	cmp.w 22(%a0),%d2
	jne .L3389
	move.l 8(%a0),%d3
	cmp.l 8(%a6),%d3
	jne .L3389
	move.l 12(%a0),%d4
	cmp.l 12(%a6),%d4
	sne %d2
	neg.b %d2
	tst.b %d2
	jne .L3389
	move.w 16(%a6),%d5
	cmp.w 16(%a0),%d5
	jne .L3389
	move.w 18(%a6),%d2
	cmp.w 18(%a0),%d2
	jne .L3389
	move.b 24(%a0),%d2
	cmp.b #1,%d2
	jls .L3770
	cmp.b #1,%d6
	jls .L3389
	cmp.b %d2,%d6
	jne .L3389
	cmp.b #4,%d6
	jeq .L3391
.L3392:
	move.b 32(%a0),%d4
	cmp.b 32(%a6),%d4
	jne .L3389
	move.w 26(%a6),%d5
	cmp.w 26(%a0),%d5
	jne .L3389
	move.w 28(%a6),%d2
	cmp.w 28(%a0),%d2
	jne .L3389
	move.w 30(%a6),%d3
	cmp.w 30(%a0),%d3
	jne .L3389
	move.w (%a6),%d4
	cmp.w (%a0),%d4
	jne .L3389
	move.w 2(%a6),%d5
	cmp.w 2(%a0),%d5
	jne .L3389
	move.w 4(%a6),%d2
	cmp.w 4(%a0),%d2
	jne .L3389
	move.w 6(%a6),%d3
	cmp.w 6(%a0),%d3
	jeq .L3386
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3388
	jra .L3382
.L3766:
	cmp.b 38(%a0),%d1
	jne .L3398
	cmp.w 32(%a0),%d5
	jne .L3398
	cmp.w 34(%a0),%d6
	jne .L3398
	move.w 36(%a0),%d3
	cmp.w %a1,%d3
	jne .L3398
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3407
.L3489:
	move.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3296
	jra .L3771
.L3745:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d1
	jra .L3290
.L3761:
	tst.b %d4
	jeq .L3294
	move.l %a0,%d7
	add.l %d0,%d7
	sub.l %a1,%a1
.L3249:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3481
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3249
.L3781:
	tst.l %a1
	jeq .L3246
	subq.l #1,%a1
	cmp.l -1226(%a5),%a1
	jls .L3246
	move.l %a1,-1226(%a5)
	tst.b %d2
	jeq .L3772
.L3252:
	tst.b -1186(%a5)
	jne .L3773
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
	jle .L3774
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
.L3265:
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
	jcs .L3775
	move.l %d2,%d3
	lsl.l #4,%d3
	move.l %d3,%a1
	add.l %d2,%a1
	move.l %a1,%d3
	add.l %d3,%d3
	move.l %d3,%a1
	add.l -1162(%a5),%a1
	cmp.l -1206(%a5),%d2
	jne .L3776
.L3272:
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jeq .L3486
.L3782:
	cmp.b 339(%a3),%d3
	jeq .L3487
	moveq #1,%d6
	cmp.l -1210(%a5),%d6
	jcs .L3281
	move.w #339,%a0
	sub.l -1210(%a5),%a0
	moveq #1,%d7
	sub.l -1210(%a5),%d7
	move.l %d7,-1210(%a5)
.L3280:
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
	jeq .L3285
	move.w %a2,%d2
	lsl.w #4,%d2
	cmp.w -1158(%a5),%d2
	jle .L3285
	tst.w %d4
	jle .L3777
	move.l -1210(%a5),%a3
	move.b g_anon_be884acf35dfe641d931bbd3279c4220_16(%a3),25(%a1)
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
.L3783:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3230
	jra .L3778
.L3759:
	move.l -1222(%a5),%a1
	add.l %d1,%a1
	move.l -1222(%a5),%a0
	clr.l %d0
.L3237:
	cmp.b #12,(%a0)
	jeq .L3479
.L3779:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3236
	cmp.b #12,(%a0)
	jne .L3779
.L3479:
	move.l %d0,%d1
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3780
.L3480:
	move.l -1222(%a5),%a0
	clr.l -1226(%a5)
	clr.l %d0
	clr.l %d5
	move.l %a0,%d6
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3238
.L3481:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3249
	jra .L3781
.L3760:
	sub.l %a1,%d5
	move.l %d6,%a0
	add.l %a1,%d6
	clr.b %d2
	jra .L3238
.L3776:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d3
	add.w #15,%d3
	asr.w #4,%d3
	add.w %a2,%d3
	move.l -1146(%a5),%a0
.L3277:
	cmp.w (%a0),%d3
	jle .L3278
	cmp.w 4(%a0),%d6
	jge .L3278
	move.w %d4,%d7
	add.w %d5,%d7
	cmp.w 2(%a0),%d7
	jle .L3278
	cmp.w 6(%a0),%d4
	jge .L3278
	move.w 22(%a0),%d4
	sub.w %d5,%d4
.L3278:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3277
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jne .L3782
.L3486:
	move.w #338,%a0
	clr.l -1210(%a5)
	jra .L3280
.L3777:
	moveq #1,%d4
	move.l -1210(%a5),%a3
	move.b g_anon_be884acf35dfe641d931bbd3279c4220_16(%a3),25(%a1)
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
	jra .L3783
.L3491:
	moveq #11,%d2
	jra .L3302
.L3488:
	move.l -1210(%a5),%a0
	clr.l -1222(%a5)
	clr.l %d0
	clr.l %d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d1
	jra .L3290
.L3755:
	tst.b 38(%a0)
	jne .L3415
	cmp.w #16,32(%a0)
	jne .L3415
	cmp.w 34(%a0),%d1
	jne .L3415
	cmp.w 36(%a0),%d3
	jne .L3415
	move.l 12(%a0),%d4
	move.l 20(%a0),%d3
	move.l 24(%a0),-1166(%a5)
	move.l 28(%a0),%a3
	move.l -1166(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1194(%a5)
.L3416:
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
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip,%a4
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
	jra .L3407
.L3774:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jge .L3263
	move.w -1178(%a5),%d0
.L3263:
	cmp.w %a0,%d0
	jle .L3264
	move.w %a0,%d0
.L3264:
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
	jra .L3265
.L3394:
	move.l -1222(%a5),%a3
	move.l 246(%a3),%a1
	move.l %a1,%d0
	add.l #1280,%d0
.L3396:
	cmp.l #g_anon_1b3fd3f66a65e098a248dcf45b50ad11_9,(%a1)
	jeq .L3784
.L3413:
	lea (40,%a1),%a1
	cmp.l %d0,%a1
	jne .L3396
	pea 20.w
	move.l -1138(%a5),-(%sp)
	lea (-1050,%a5),%a0
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1049(%a5)
	jeq .L3407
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
	jcs .L3411
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l 246(%a3),%a1
	add.l %d0,%a1
	move.l #g_anon_1b3fd3f66a65e098a248dcf45b50ad11_9,(%a1)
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
.L3414:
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3407
.L3784:
	tst.b 38(%a1)
	jne .L3413
	cmp.w #16,32(%a1)
	jne .L3413
	cmp.w 34(%a1),%d3
	jne .L3413
	tst.w 36(%a1)
	jne .L3413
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3407
.L3773:
	move.l -1230(%a5),%a2
	move.b 2(%a2),%d2
	move.l -1218(%a5),%a0
	addq.l #6,%a0
	clr.l %d0
	move.l -1122(%a5),%a1
.L3256:
	cmp.b 12(%a0),%d2
	jeq .L3785
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3256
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
	jle .L3718
.L3788:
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
.L3268:
	move.l (%a0),%a2
	tst.l %a2
	jeq .L3485
	moveq #5,%d7
	cmp.l 4(%a0),%d7
	jcc .L3262
	clr.w %d1
	move.b 5(%a2),%d1
.L3274:
	addq.l #1,%d3
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3275
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3275
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3286
	moveq #8,%d2
.L3287:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d4
	jge .L3275
	move.w %d4,%d2
	add.w %d5,%d2
	cmp.w %d7,%d2
	jle .L3275
	move.w %a4,%d4
	add.w %d7,%d4
.L3275:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d3
	jne .L3268
	move.l -1118(%a5),%d1
	jra .L3265
.L3485:
	moveq #50,%d1
	jra .L3274
.L3286:
	cmp.w #16,%d2
	jls .L3287
	moveq #16,%d2
	jra .L3287
.L3501:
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jeq .L3407
	jra .L3756
.L3487:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1210(%a5)
	jra .L3280
.L3497:
	clr.l %d4
	clr.l %d0
	jra .L3348
.L3506:
	clr.l -1230(%a5)
	move.w #56,-1222(%a5)
	clr.w %d6
	jra .L3450
.L3505:
	clr.b -1226(%a5)
	jra .L3449
.L3763:
	move.l -1202(%a5),%a2
	move.l 1360(%a2),-1210(%a5)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	tst.l -1210(%a5)
	jeq .L3355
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
.L3356:
	move.l -1206(%a5),%a0
	move.l 4088(%a0),%d2
	cmp.l %a3,%d2
	jls .L3359
	move.l %a2,-(%sp)
	move.l -1122(%a5),-(%sp)
	jsr f__RNvXsj_NtCs1MRObbqTAFL_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jeq .L3360
.L3368:
	lea (34,%a2),%a2
	addq.l #1,%a3
	moveq #34,%d6
	add.l %d6,-1122(%a5)
	cmp.l -1198(%a5),%a2
	jne .L3356
	move.l -1142(%a5),%d7
	move.l -1138(%a5),%a4
	jra .L3355
.L3400:
	move.l -1210(%a5),%d6
	add.l %d6,%d6
	move.l -1198(%a5),%d5
	muls.l %d6,%d5
	move.l %d5,%a3
	move.l -1170(%a5),-1182(%a5)
	move.l -1182(%a5),%d0
	or.l %d2,%d0
	cmp.l #2097151,%d0
	jhi .L3406
	move.b -1187(%a5),%d0
	and.b #1,%d0
	jne .L3406
	move.l %d5,-(%sp)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3407
	move.l -1054(%a5),-1218(%a5)
	lsl.w #3,%d3
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jra .L3409
.L3495:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3786
.L3785:
	lsl.l #4,%d0
	lea -726(%a5,%d0.l),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L3787
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3262
	clr.w %d3
	move.b 5(%a0),%d3
.L3258:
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
	jhi .L3269
.L3809:
	moveq #8,%d0
.L3270:
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3810:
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
	jgt .L3788
.L3718:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jlt .L3789
	cmp.w %a0,%d0
	jgt .L3790
.L3267:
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
.L3802:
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
	jra .L3268
.L3417:
	move.l -1210(%a5),%d3
	add.l %d2,%d3
	clr.l %d0
.L3419:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3791
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3419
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
.L3423:
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
.L3428:
	move.l %d4,%a0
	clr.l %d0
.L3429:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3792
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3429
.L3729:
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
	jra .L3418
.L3767:
	moveq #2,%d4
	move.l %d4,-1194(%a5)
	jra .L3401
.L3743:
	and.l #255,%d0
	move.l %d0,%a2
	moveq #9,%d1
	cmp.l %a6,%d1
	jcc .L3163
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a6,%d0
	jhi .L3208
	moveq #1,%d6
	move.l %d5,%a1
	move.l -1202(%a5),%a3
	move.l %a0,-1218(%a5)
	move.l %a4,-1222(%a5)
.L3206:
	move.l %a6,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3208
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3209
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
.L3209:
	cmp.l %a2,%d6
	jeq .L3793
.L3207:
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
	jls .L3206
.L3208:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3359:
	tst.l %d2
	jeq .L3362
.L3360:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	move.l -1206(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.w 20(%a2),%d0
	move.l -1118(%a5),%a0
.L3363:
	cmp.w 20(%a0),%d0
	jeq .L3794
.L3364:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3363
.L3362:
	move.w (%a2),%a4
	move.w 2(%a2),%d7
	move.w 4(%a2),-1218(%a5)
	move.w 6(%a2),%d6
	move.w %a4,%d1
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3795
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3796
.L3372:
	asr.w #4,%d0
	cmp.w -1218(%a5),%d0
	jle .L3373
	move.w -1218(%a5),%d0
.L3373:
	move.w %d7,%a0
	tst.w %d7
	jlt .L3797
	move.w %d6,%a1
	cmp.w #179,%d6
	jgt .L3498
.L3799:
	move.w %d6,%d3
.L3375:
	cmp.w %d1,%d0
	jle .L3368
	move.w %a1,%d2
	cmp.w %a0,%d2
	jle .L3368
	tst.l -1182(%a5)
	jeq .L3353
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
.L3377:
	move.l %d4,%d3
	sub.l %d2,%d3
	cmp.l %d3,%d5
	jcc .L3378
	move.l %d5,%d3
.L3378:
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jcs .L3377
	move.l %a3,%a2
	move.l %a4,%a3
	move.w -1146(%a5),%a4
	move.w -1134(%a5),%d7
	move.w -1130(%a5),%d6
	move.l -1166(%a5),-1122(%a5)
	moveq #39,%d2
	cmp.l -1210(%a5),%d2
	jcs .L3368
	move.w -1208(%a5),%d4
	move.w %a4,-660(%a5,%d4.w*8)
	move.w %d7,-658(%a5,%d4.w*8)
	move.w -1218(%a5),-656(%a5,%d4.w*8)
	move.w %d6,-654(%a5,%d4.w*8)
	move.l -340(%a5),%d5
	addq.l #1,%d5
	move.l %d5,-1210(%a5)
	move.l %d5,-340(%a5)
	jra .L3368
.L3794:
	move.w 22(%a2),%d1
	cmp.w 22(%a0),%d1
	jne .L3364
	move.l 8(%a0),%d2
	cmp.l 8(%a2),%d2
	jne .L3364
	move.l 12(%a0),%d3
	cmp.l 12(%a2),%d3
	sne %d1
	neg.b %d1
	tst.b %d1
	jne .L3364
	move.w 16(%a2),%d4
	cmp.w 16(%a0),%d4
	jne .L3364
	move.w 18(%a2),%d5
	cmp.w 18(%a0),%d5
	jne .L3364
	move.b 24(%a0),%d2
	move.b 24(%a2),%d1
	cmp.b #1,%d2
	jls .L3798
	cmp.b #1,%d1
	jls .L3364
	cmp.b %d2,%d1
	jne .L3364
	cmp.b #4,%d2
	jeq .L3366
.L3367:
	move.b 32(%a0),%d7
	cmp.b 32(%a2),%d7
	jne .L3364
	move.w 26(%a2),%d1
	cmp.w 26(%a0),%d1
	jne .L3364
	move.w 28(%a2),%d2
	cmp.w 28(%a0),%d2
	jne .L3364
	move.w 30(%a2),%d3
	cmp.w 30(%a0),%d3
	jne .L3364
	move.w (%a2),%d4
	cmp.w (%a0),%d4
	jne .L3364
	move.w 2(%a2),%d5
	cmp.w 2(%a0),%d5
	jne .L3364
	move.w 4(%a2),%d6
	cmp.w 4(%a0),%d6
	jne .L3364
	move.w 6(%a2),%d7
	cmp.w 6(%a0),%d7
	jeq .L3368
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3363
	jra .L3362
.L3796:
	add.w #15,%d0
	jra .L3372
.L3797:
	sub.l %a0,%a0
	move.w %d6,%a1
	cmp.w #179,%d6
	jle .L3799
.L3498:
	move.w #180,%a1
	move.w %a1,%d3
	jra .L3375
.L3795:
	clr.w %d1
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3372
	jra .L3796
.L3757:
	clr.l %d0
	move.l -1230(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1222(%a5),%d1
	jra .L3453
.L3748:
	tst.b %d0
	jne .L3217
	clr.b -1186(%a5)
	jra .L3220
.L3756:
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
	jeq .L3502
	move.l %d2,-1182(%a5)
	move.l -1210(%a5),-1198(%a5)
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
.L3433:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3800
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3433
	move.l -1182(%a5),%a1
	move.b -1146(%a5),-1142(%a5)
	move.l -1198(%a5),%d0
.L3432:
	moveq #1,%d1
	cmp.l -1218(%a5),%d1
	jcc .L3241
	move.l %d7,-1098(%a5)
	move.l %d2,-1094(%a5)
.L3437:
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
	jhi .L3242
	move.l %a3,%a0
	sub.l -1234(%a5),%a0
	cmp.l %d7,%a0
	jcs .L3245
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %a0,%d1
	jhi .L3245
	tst.l %d0
	jne .L3435
.L3444:
	tst.b -1142(%a5)
	jne .L3436
	move.l -1074(%a5),%d2
	add.l %d2,-1150(%a5)
	move.l -1198(%a5),%d0
	jeq .L3801
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
	jra .L3433
.L3790:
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
	jra .L3802
.L3789:
	move.w -1178(%a5),%d0
	cmp.w %a0,%d0
	jle .L3267
	jra .L3790
.L3435:
	move.l -1234(%a5),%a3
	add.l -1170(%a5),%a3
	move.l %a3,-1234(%a5)
	tst.b %d4
	jeq .L3294
	move.l %a1,%a3
	move.l %a1,%d5
	add.l %d0,%d5
	move.l %a1,%a0
	sub.l %a1,%a1
.L3440:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3504
	and.l #255,%d0
	move.l -1234(%a5),%a4
	add.l %d0,%a4
.L3439:
	clr.l %d0
	move.b (%a4),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d5,%a0
	jne .L3440
	move.l -1134(%a5),%d0
	addq.l #1,%d0
	tst.l %a1
	jne .L3441
	move.w #1,%a1
.L3441:
	sub.l %a1,%d0
	lsr.l #1,%d0
	move.l %d0,%a4
	move.l -1134(%a5),%d2
	move.l %d7,-1242(%a5)
.L3442:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3443
.L3804:
	clr.l %d1
	move.b %d0,%d1
	move.l -1234(%a5),%a0
	clr.l %d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d2,%a0
	jhi .L3444
	tst.b %d0
	jne .L3803
.L3446:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jeq .L3444
.L3735:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcs .L3804
.L3443:
	move.l -1234(%a5),%a1
	clr.l %d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d2,%d0
	jhi .L3444
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L3735
	jra .L3444
.L3436:
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1130(%a5),%d3
	add.l -1122(%a5),%d3
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	clr.w 14676068
	clr.w 14676066
	clr.w 14676064
	clr.w 14676070
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	move.l -1222(%a5),%a3
	move.l 262(%a3),%d1
	moveq #31,%d0
	cmp.l %d1,%d0
	jcs .L3411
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
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit5strip,%a4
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
	jra .L3407
.L3803:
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
	jne .L3735
	jra .L3444
.L3747:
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
	jhi .L3159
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
.L3164:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
.L3165:
.L3640:
	tst.l %a2
	jeq .L3475
	cmp.b -1226(%a5),%d6
	jcc .L3475
	clr.l %d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3805
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3170:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3806
	cmp.b #-1,(%a0)
	jne .L3172
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3170
	move.b -1226(%a5),%d6
.L3166:
.L3475:
	move.l %a6,%a2
.L3176:
	cmp.l -1166(%a5),%a6
	jeq .L3807
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3475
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
	jeq .L3475
	tst.b %d3
	jeq .L3475
	move.w -944(%a5),%d1
	clr.l %d0
	move.b -1202(%a5),%d0
	mulu.w -1218(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1202(%a5)
.L3175:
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
	jlt .L3179
	move.w -1178(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3180
	move.w %d3,%d1
.L3180:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3179
	move.w %d4,%d3
.L3179:
	cmp.w #171,%d2
	jgt .L3476
	cmp.w #8,%d2
	jge .L3183
	moveq #8,%d2
.L3183:
	tst.l -1170(%a5)
	jne .L3808
.L3182:
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
.L3814:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
	jra .L3640
.L3787:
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
	jls .L3809
.L3269:
	cmp.w #16,%d0
	jls .L3270
	moveq #16,%d0
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3810
.L3340:
	moveq #2,%d6
	cmp.l %a1,%d6
	jcc .L3344
	clr.l %d6
	move.b 2(%a0),%d6
	moveq #10,%d0
	lsl.l %d0,%d6
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	cmp.l %d6,%d1
	jcs .L3345
	sub.l %d6,%d1
	jra .L3347
.L3504:
	move.l -1234(%a5),%a4
	jra .L3439
.L3800:
	sub.l %d1,-1198(%a5)
	move.l -1182(%a5),%a1
	add.l %d1,-1182(%a5)
	clr.b -1142(%a5)
	jra .L3432
.L3801:
	move.b -1146(%a5),-1142(%a5)
	move.l -1182(%a5),%a1
	jra .L3437
.L3792:
	move.l %d5,%a1
	sub.l %d0,%a1
	move.l %d4,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d4,%d3
	add.l %d5,%d3
	cmp.l %d5,%d0
	jeq .L3729
	move.l %a0,%d4
	move.l %a1,%d5
	move.l %d4,%a0
	clr.l %d0
	jra .L3429
.L3793:
	move.l %a1,%d5
	move.l -1222(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3198
	move.l -1202(%a5),%a3
	lea (4092,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-980,%d3
.L3201:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3202:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3204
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
	jne .L3202
.L3204:
	lea (16,%a3),%a3
	cmp.l %d5,%d4
	jeq .L3198
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3202
.L3791:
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
	jne .L3811
.L3421:
	move.l -1198(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %a4,-1134(%a5)
	cmp.l %a4,%d0
	jls .L3423
	move.l %d0,-1134(%a5)
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
	jra .L3428
.L3494:
	move.l %a0,%a6
	jra .L3304
.L3807:
	cmp.w #2,222(%a4)
	jne .L3160
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3811:
	move.l %d3,%d1
	move.l -1198(%a5),-1194(%a5)
.L3422:
	move.l %d5,%a0
	clr.l %d0
.L3424:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3812
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3424
	move.l -1194(%a5),-1198(%a5)
	jra .L3421
.L3805:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3170
.L3172:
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
	jle .L3173
	move.w %d0,%d1
.L3173:
	add.w -846(%a5),%d0
	cmp.w -1222(%a5),%d0
	jle .L3174
	move.w -1222(%a5),%d0
.L3174:
	cmp.w %d1,%d0
	jle .L3640
	tst.b %d3
	jeq .L3640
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
	jra .L3175
.L3502:
	move.l %d2,%a1
	move.b -1146(%a5),-1142(%a5)
	clr.l %d0
	move.l %d2,-1182(%a5)
	clr.l -1198(%a5)
	jra .L3432
.L3812:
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
	jls .L3426
	move.l %d0,%a4
.L3426:
	move.l -1194(%a5),%d1
	add.l %d5,%d1
	tst.l -1198(%a5)
	jeq .L3499
	move.l -1198(%a5),-1194(%a5)
	move.l -1182(%a5),%d5
	move.l %d5,%a0
	clr.l %d0
	jra .L3424
.L3770:
	cmp.b #1,%d6
	jhi .L3389
.L3391:
	move.b 25(%a0),%d3
	cmp.b 25(%a6),%d3
	jne .L3389
	cmp.b %d2,%d6
	jeq .L3392
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3388
	jra .L3382
.L3499:
	move.l -1182(%a5),%d5
	clr.l -1198(%a5)
	jra .L3421
.L3406:
	move.l %a3,%d5
	lsl.l #3,%d5
	pea (%a3,%d5.l)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3407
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
	jne .L3813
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jra .L3409
.L3813:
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
	jsr f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait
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
	jra .L3409
.L3798:
	cmp.b #1,%d1
	jhi .L3364
.L3366:
	move.b 25(%a0),%d6
	cmp.b 25(%a2),%d6
	jne .L3364
	cmp.b %d2,%d1
	jeq .L3367
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3363
	jra .L3362
.L3476:
	move.w #172,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3814
.L3808:
	addq.w #4,%d0
	move.w %d0,-1194(%a5)
.L3184:
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
.L3185:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3815
.L3186:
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
	jge .L3187
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3816
.L3188:
	cmp.w #9,%d0
	jgt .L3187
	move.l -1162(%a5),%d5
	cmp.w #168,%d2
	jhi .L3817
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
	jra .L3185
.L3187:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3182
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3186
.L3815:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3186
.L3816:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3188
.L3817:
	addq.w #3,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3814
.L3806:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3344:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3241:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3242:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3163:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3159:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3742:
	pea g_anon_d12fdf528c26742e781a5f49e28bfe27_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3199:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3383:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3451:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3353:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3213:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3775:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3281:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3345:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3350:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3411:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3262:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3455:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3328:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3752:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3753:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3754:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3323:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3319:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3307:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3341:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3245:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3294:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3334:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3762:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d3
.L3819:
	tst.l 68(%sp)
	jeq .L3818
	move.l 2240(%a1),%d2
	move.l 68(%sp),%d4
	add.l %a0,%d4
	move.l %d2,%d0
.L3827:
	addq.l #1,%a0
	cmp.l #1999,%d0
	jhi .L3828
	move.b -1(%a0),%d1
	cmp.b #32,%d1
	jcc .L3829
	moveq #32,%d1
.L3829:
	move.b %d1,(%a1,%d0.l)
	move.l 2240(%a1),%d0
	addq.l #1,%d0
	move.l %d0,2240(%a1)
.L3828:
	cmp.l %d4,%a0
	jne .L3827
	cmp.l %d0,%d2
	jcc .L3818
	move.l 2244(%a1),%a0
	moveq #39,%d1
	cmp.l %a0,%d1
	jcs .L3818
	move.l 60(%sp),%d4
	subq.l #4,%d4
	cmp.l #2000,%d0
	jhi .L3831
	move.l %d0,%d6
	sub.l %d2,%d6
	lea (%a1,%d2.l),%a3
	moveq #1,%d1
	cmp.l 60(%sp),%d1
	jcc .L3823
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d1
	cmp.l 60(%sp),%d1
	jcc .L3824
	cmp.l %d4,%d7
	jhi .L3832
.L3826:
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %d4,%d1
	jhi .L3832
	tst.b %d5
	jne .L3833
	tst.l %d6
	jne .L3857
.L3846:
	moveq #1,%d6
.L3834:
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
	jls .L3818
	moveq #39,%d2
	cmp.l %a0,%d2
	jcs .L3818
.L3830:
	cmp.l #2000,%d0
	jhi .L3831
	move.l %d0,%d6
	sub.l %d1,%d6
	lea (%a1,%d1.l),%a3
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	cmp.l %d4,%d7
	jhi .L3832
	move.l %d1,%d2
	jra .L3826
.L3818:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3833:
	tst.l %d6
	jeq .L3846
	add.l %a1,%d0
	move.l %d0,40(%sp)
	clr.l %d1
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3837:
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jhi .L3838
.L3859:
	lea (4,%a2),%a5
.L3839:
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jhi .L3858
.L3840:
	addq.l #1,%a3
	addq.l #1,%a4
	cmp.l 40(%sp),%a3
	jeq .L3834
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jls .L3859
.L3838:
	and.l #255,%d0
	lea 4(%a2,%d0.l),%a5
	cmp.b #32,%d7
	jne .L3839
	move.l %a4,44(%sp)
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jls .L3840
.L3858:
	tst.l 44(%sp)
	jne .L3841
	move.l %a4,44(%sp)
.L3841:
	move.l 44(%sp),%d6
	jne .L3834
	moveq #1,%d6
	jra .L3834
.L3831:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_39_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3857:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3832:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3824:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3823:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 35(%sp),19(%sp)
.L3861:
	clr.l %d0
	move.b 27(%sp),%d0
	move.w .L3864(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3864:
	.word .L3860-.L3864
	.word .L3870-.L3864
	.word .L3869-.L3864
	.word .L3868-.L3864
	.word .L3867-.L3864
	.word .L3866-.L3864
	.word .L3860-.L3864
	.word .L3865-.L3864
	.word .L3860-.L3864
.L3863:
.L3860:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3866:
	pea 201.w
	pea 45.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_26_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_27_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_28_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_29_llvm_5884253546991895743,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
.L3865:
	pea 200.w
	pea 11.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_30_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_11_llvm_5884253546991895743,36(%sp)
.L3882:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
.L3870:
	tst.b 31(%sp)
	jeq .L3881
	pea 203.w
	pea 20.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_8_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_9_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3874:
	pea 206.w
	pea 11.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3883:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_11_llvm_5884253546991895743,36(%sp)
	jra .L3882
.L3869:
	pea 201.w
	pea 16.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_12_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_13_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_14_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3875
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_16_llvm_5884253546991895743,%d0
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
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_9_llvm_5884253546991895743,36(%sp)
.L3884:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
.L3868:
	pea 255.w
	pea 39.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_17_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_18_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_19_llvm_5884253546991895743,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
.L3867:
	pea 201.w
	pea 43.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_20_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_21_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_22_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_23_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_24_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_25_llvm_5884253546991895743,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add
.L3881:
	pea 200.w
	pea 5.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_7_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3883
.L3875:
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_15_llvm_5884253546991895743,%d0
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
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_9_llvm_5884253546991895743,36(%sp)
	jra .L3884
	.size	f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-524
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3886:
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
	jne .L3999
.L3888:
	movem.l -564(%a5),#23804
	unlk %a5
	rts
.L3999:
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
	jsr f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3889
	cmp.b #8,%d2
	jne .L3888
	pea 255.w
	pea 18.w
	pea g_anon_d12fdf528c26742e781a5f49e28bfe27_21
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	lea (24,%sp),%sp
	moveq #2,%d0
	move.l -504(%a5),%a0
	cmp.l 40(%a0),%d0
	jcc .L3890
	move.l 36(%a0),%a0
	move.b 2(%a0),%d5
	jeq .L3888
	and.l #255,%d5
	clr.l %d3
	lea f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,%a3
	move.l -504(%a5),%a4
.L3893:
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
	jeq .L3888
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
	jne .L3893
	jra .L3888
.L3889:
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5RIGHT,%a4
	sub.l %a3,%a3
	clr.l -496(%a5)
.L3894:
	move.l %a3,%d1
	lsr.l #1,%d1
	mulu.l #2454267027,%d0:%d1
	bfexts %d0{#14:#16},%d0
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5ASKED(%d0.l*4),%a0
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
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5ASKED(%d0.l*4),%a0
	move.l (%a0),%d3
	tst.l %d3
	jeq .L3962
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
	jne .L3896
	moveq #-1,%d4
	cmp.l %d3,%d4
	jne .L3896
	move.l %d0,%d1
	add.l %d2,%d1
	lsl.l #5,%d0
	move.l %d0,%d5
	sub.l %d1,%d5
	moveq #1,%d7
	move.l %d7,-524(%a5)
	clr.l -520(%a5)
.L3897:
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
	jmi .L3902
.L4008:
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
	jmi .L3904
.L4009:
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
	jne .L3894
.L4010:
	clr.l %d3
	clr.l %d5
	lea (-160,%a5),%a3
	lea memset,%a6
	lea (-160,%a5),%a0
	move.l %a0,-520(%a5)
.L3906:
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
.L3907:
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
.L3908:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3908
	move.l %d3,%d0
	add.l %d4,%d0
	cmp.l #160,%d0
	jhi .L3910
	cmp.l %d4,%d0
	jcs .L3910
	cmp.l -516(%a5),%d2
	jhi .L4000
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
.L3913:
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
	jne .L3914
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3913
.L3915:
	cmp.w #160,%a1
	jhi .L4001
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L4002
.L3917:
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3907
.L4012:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3906
	move.l -496(%a5),%d0
	add.l %d5,%d0
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+220
	lea stack,%a0
	clr.l %d0
.L3909:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L4003
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3909
	move.w #10240,%d0
.L3922:
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 4(%a4),%d0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_25,%a0
	clr.l %d1
	lea (f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
.L3923:
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3924
.L3929:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4004
.L3925:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3938
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	move.l 16(%a4),%d0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 20(%a4),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_27,%a0
	clr.l %d1
.L3931:
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3932
.L3937:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4005
.L3933:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3938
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
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849(%d0.l*2),%a4
	move.w 168(%a4),%d3
	move.w 152(%a4),%d1
	clr.l -260(%a5)
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_28,%a0
	lea (24,%sp),%sp
	clr.l %d0
.L3939:
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3940
	move.b (%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3940:
	addq.l #1,%a0
	cmp.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_28+38,%a0
	jne .L3939
	and.l #65535,%d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	tst.w %d1
	jne .L3941
	moveq #1,%d1
.L3941:
	and.l #65535,%d1
	divu.l %d1,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3938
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
	move.w g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+226,%d0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_29,%a0
	clr.l %d1
.L3942:
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3943
.L3948:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4006
.L3944:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3938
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
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+222,%a0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_33,-352(%a5)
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
.L3949:
	move.l 4(%a4),%d0
	jne .L3950
.L3954:
	move.l 8(%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	lea (12,%a4),%a4
	addq.l #8,%sp
	cmp.l -520(%a5),%a4
	jne .L3949
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3938
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.w g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+220,%d1
	move.w g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+224,%d0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_34,%a0
	clr.l %d1
.L3955:
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3956
.L3961:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4007
.L3957:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3938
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
.L3962:
	clr.l -524(%a5)
	clr.l %d5
	moveq #32,%d6
	move.l %d6,-520(%a5)
.L3895:
	tst.l %d2
	jne .L3897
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
	jpl .L4008
.L3902:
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
	jpl .L4009
.L3904:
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
	jne .L3894
	jra .L4010
.L3896:
	move.l %d2,%d1
	divs.l %d3,%d1
	add.l %d1,%d0
	move.l %d0,%d5
	lsl.l #5,%d5
	sub.l %d0,%d5
	move.w %d2,%d0
	moveq #-1,%d4
	cmp.l %d3,%d4
	jeq .L3898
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
	jeq .L3899
	move.w %d2,%a0
	ext.l %d1
	move.l %a0,%d4
	divsl.l %d1,%d1:%d4
	add.l %d1,%d0
.L3899:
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
	jra .L3895
.L3898:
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
	jra .L3895
.L4002:
	move.l %a4,%d1
	add.l %d3,%d1
.L3918:
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jne .L4011
.L3919:
	addq.l #1,%a4
	cmp.l %d1,%a4
	jeq .L3917
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jeq .L3919
.L4011:
	addq.l #1,%d5
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3907
	jra .L4012
.L3914:
	addq.l #1,%d5
	jra .L3915
.L4003:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 4(%a4),%d0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_25,%a0
	clr.l %d1
	lea (f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
	jra .L3923
.L3924:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3927:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3928
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3928:
	cmp.l %d1,%a0
	jne .L3927
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3925
.L4004:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3929
	jra .L3924
.L3932:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3935:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3936
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3936:
	cmp.l %d1,%a0
	jne .L3935
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3933
.L4005:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3937
	jra .L3932
.L3943:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3946:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3947
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3947:
	cmp.l %d1,%a0
	jne .L3946
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3944
.L4006:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3948
	jra .L3943
.L3950:
	move.l (%a4),%a0
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3952:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3953
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3953:
	cmp.l %d1,%a0
	jne .L3952
	jra .L3954
.L3956:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3959:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3960
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3960:
	cmp.l %d1,%a0
	jne .L3959
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3957
.L4007:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3961
	jra .L3956
.L4001:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4000:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3910:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3890:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3938:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L4014:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L4015
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L4015
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L4020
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
.L4015:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4020:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game:
	link.w %a5,#-52
	movem.l #15418,-(%sp)
	move.b 19(%a5),%d5
.L4022:
	move.w g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+16
	clr.w %d3
	move.b %d5,%d3
	move.w %d3,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN
	moveq #2,%d4
	lea f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select,%a3
	move.w %d3,-38(%a5)
	clr.l %d3
	move.l 12(%a5),-50(%a5)
.L4023:
	move.l %d3,-(%sp)
	move.l -50(%a5),-(%sp)
	jsr (%a3)
	move.b %d0,%d2
	addq.l #8,%sp
	jne .L4049
.L4029:
	moveq #1,%d3
	cmp.l %d4,%d3
	jne .L4035
	move.l -50(%a5),%a0
	clr.b 8(%a0)
	move.l 8(%a5),%a0
	clr.w %d3
	move.b 100(%a0),%d3
	clr.b %d2
.L4027:
	move.w %d3,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+14
	move.b %d2,%d0
	movem.l -84(%a5),#23612
	unlk %a5
	rts
.L4049:
	move.l -50(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes
	move.l %d0,%a4
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+2
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a0
	lea 72(%a0,%d0.l),%a0
	move.l %a0,%d3
	move.b (%a0),%d1
	addq.l #4,%sp
	cmp.b #2,%d1
	jeq .L4025
	cmp.l 2(%a0),%a4
	jeq .L4050
.L4025:
	move.w #2,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
	move.l -50(%a5),%a0
	tst.b 8(%a0)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l (%a0,%d0.l),%a2
	tst.l %a2
	jeq .L4031
	move.w #14,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d0
	move.l %d0,-12(%a5)
	lea (-12,%a5),%a0
	move.l %a2,%a1
	move.l -12(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-16(%a5)
	lea (-16,%a5),%a0
	move.l %a2,%a1
	move.l -16(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4031
	move.l 32(%a2),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jne .L4033
	move.w #5,28(%a2)
	clr.b 30(%a2)
	clr.l 44(%a2)
	clr.l 40(%a2)
	clr.l 36(%a2)
	moveq #4,%d0
	move.l %d0,-20(%a5)
	lea (-20,%a5),%a0
	move.l %a2,%a1
	move.l -20(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-24(%a5)
	lea (-24,%a5),%a0
	move.l %a2,%a1
	move.l -24(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+18
	move.l 8(%a5),%a0
	move.l 92(%a0),-36(%a5)
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #5632,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	lea (-28,%a5),%a0
	move.l %a0,-46(%a5)
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	lea (-32,%a5),%a0
	move.l %a0,-42(%a5)
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #11264,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -46(%a5),%a0
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -42(%a5),%a0
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #16896,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -46(%a5),%a0
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -42(%a5),%a0
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #22528,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -46(%a5),%a0
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -42(%a5),%a0
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #28160,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -46(%a5),%a0
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -42(%a5),%a0
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #33792,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -46(%a5),%a0
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -42(%a5),%a0
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #39424,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -46(%a5),%a0
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -42(%a5),%a0
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.w #2,28(%a2)
	clr.b 30(%a2)
	move.l #45056,44(%a2)
	move.l -36(%a5),40(%a2)
	move.l #512,36(%a2)
	moveq #4,%d0
	move.l %d0,-28(%a5)
	move.l -46(%a5),%a0
	move.l %a2,%a1
	move.l -28(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-32(%a5)
	move.l -42(%a5),%a0
	move.l %a2,%a1
	move.l -32(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4029
	move.l 8(%a5),%a0
	move.l 88(%a0),-(%sp)
	move.l 84(%a0),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	pea 512.w
	move.l -36(%a5),-(%sp)
	move.l -50(%a5),-(%sp)
	jsr f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs9kgpBBzXmUg_10amiga_game
	lea (28,%sp),%sp
	cmp.l #65535,%d0
	jhi .L4029
	bfextu %d0{#16:#8},%d1
	move.l %d3,%a0
	move.w %d0,(%a0)
	move.l %a4,2(%a0)
.L4030:
	cmp.b #1,%d1
	jne .L4029
	move.l %d3,%a0
	cmp.b 1(%a0),%d5
	jne .L4029
	move.w -38(%a5),%d3
	move.l 8(%a5),%a0
	move.b %d5,100(%a0)
	move.w %d3,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+14
	move.b %d2,%d0
	movem.l -84(%a5),#23612
	unlk %a5
	rts
.L4035:
	moveq #1,%d4
	move.l %d3,-(%sp)
	move.l -50(%a5),-(%sp)
	jsr (%a3)
	move.b %d0,%d2
	addq.l #8,%sp
	jeq .L4029
	jra .L4049
.L4031:
	clr.w g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
.L4033:
	move.l -50(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L4029
.L4050:
	move.w #2,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
	jra .L4030
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game:
	lea (-32,%sp),%sp
	movem.l #8244,-(%sp)
	move.l %a0,%a2
	move.l 52(%sp),%a5
	move.b 71(%sp),18(%sp)
.L4052:
	move.l 60(%sp),-(%sp)
	move.l 88(%a5),-(%sp)
	move.l 84(%a5),-(%sp)
	lea (44,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b 61(%sp),%d2
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game
	lea (28,%sp),%sp
	tst.b %d0
	jeq .L4055
	move.l 32(%sp),22(%sp)
	tst.b 18(%sp)
	jne .L4056
	move.l 36(%sp),18(%sp)
	clr.b 27(%sp)
	btst #0,46(%sp)
	jeq .L4056
	clr.l %d0
	move.w 40(%sp),%d0
	move.l %d0,28(%sp)
	move.l 56(%sp),%a0
	move.b 8(%a0),101(%a5)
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
	pea 92(%a5)
	move.l 84(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask
	lea (36,%sp),%sp
	st %d0
.L4053:
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L4055:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L4056:
	move.l 22(%sp),18(%sp)
	move.b #1,27(%sp)
	clr.l %d0
	move.w 40(%sp),%d0
	move.l %d0,28(%sp)
	move.l 56(%sp),%a0
	move.b 8(%a0),101(%a5)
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
	pea 92(%a5)
	move.l 84(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask
	lea (36,%sp),%sp
	st %d0
	jra .L4053
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5begin_llvm_17885846601119351849,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5begin_llvm_17885846601119351849, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5begin_llvm_17885846601119351849:
	link.w %a5,#-28
	movem.l #12336,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L4061:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a3
	move.l 94(%a3),-(%sp)
	move.l 90(%a3),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L4062
	cmp.b #10,%d0
	jeq .L4062
	sub.l %a1,%a1
.L4063:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L4064
	move.w %d2,%d3
	move.l 8(%a5),%a3
	lea 110(%a3,%d3.w*4),%a0
	tst.l (%a0)
	jeq .L4107
.L4066:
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
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4071
.L4108:
	move.b -17(%a5),-27(%a5)
.L4072:
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L4062:
	move.b -2(%a5),%d3
	and.b #1,%d3
	move.w %d3,%a1
	jeq .L4063
	move.l -16(%a5),%d1
	jra .L4063
.L4107:
	addq.l #7,%d1
	and.w #65528,%d1
	cmp.b #8,%d0
	jeq .L4068
	cmp.b #9,%d0
	jeq .L4068
	move.l 12(%a5),%a3
	move.l 20(%a3),-26(%a5)
	move.l 16(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L4069
	move.l 12(%a5),%a3
	move.l 12(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,20(%a3)
	tst.l %d0
	jeq .L4069
.L4104:
	add.l -26(%a5),%d0
.L4073:
	move.l %d0,(%a0)
.L4109:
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
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4108
.L4071:
	move.l 8(%a5),%a3
	move.w #1,(%a3)
	move.l %d2,2(%a3)
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L4068:
	move.l 12(%a5),%a3
	move.l 8(%a3),-26(%a5)
	move.l 4(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L4074
	move.l 12(%a5),%a3
	move.l (%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,8(%a3)
	tst.l %d0
	jne .L4104
.L4074:
	move.l 12(%a5),%a3
	move.l 12(%a3),%d0
	cmp.l #2097151,%d0
	jhi .L4076
	move.l 20(%a3),-26(%a5)
	move.l 16(%a3),%d3
	sub.l -26(%a5),%d3
	cmp.l %d1,%d3
	jcs .L4076
	add.l -26(%a5),%d1
	move.l %d1,20(%a3)
	tst.l %d0
	jne .L4104
.L4076:
	move.l 8(%a5),%a3
	move.b #2,367(%a3,%d2.l)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L4069:
	move.l 12(%a5),%a3
	move.l 8(%a3),-26(%a5)
	move.l 4(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L4076
	move.l 12(%a5),%a3
	move.l (%a3),%d0
	add.l -26(%a5),%d1
	move.l %d1,8(%a3)
	tst.l %d0
	jeq .L4076
	add.l -26(%a5),%d0
	move.l %d0,(%a0)
	jra .L4109
.L4064:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5begin_llvm_17885846601119351849, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5begin_llvm_17885846601119351849
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-60(%a5)
.L4111:
	tst.w (%a2)
	jne .L4112
	move.l 90(%a2),-56(%a5)
	move.l 94(%a2),-52(%a5)
	moveq #9,%d0
	cmp.l -52(%a5),%d0
	jcc .L4113
	move.l -56(%a5),%a0
	move.b 9(%a0),%d0
	jne .L4160
.L4114:
	move.b 366(%a2),%d0
	and.b #1,%d0
	clr.b 366(%a2)
	tst.b %d0
	jne .L4161
.L4135:
.L4110:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4160:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	lea (430,%a2),%a0
	clr.l -64(%a5)
.L4116:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L4162
.L4118:
	cmp.l %d2,%d1
	jeq .L4114
.L4117:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L4116
.L4123:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_4_llvm_17885846601119351849
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4162:
	tst.b -64(%a0)
	jne .L4118
	move.l %d2,-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4136
	cmp.b #9,%d0
	jne .L4163
	btst #0,108(%a2)
	jeq .L4137
	move.b -5(%a5),%d0
	cmp.b 109(%a2),%d0
	jeq .L4138
.L4137:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L4119:
	move.l -64(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L4121
	move.b 108(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 109(%a2),-35(%a5)
	lea 430(%a2,%a0.l),%a0
	move.l %a0,-48(%a5)
.L4122:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L4123
	move.l -48(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-48(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L4164
.L4124:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4122
.L4121:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 362(%a2),%d0
	jcs .L4110
	move.l %d2,-(%sp)
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5begin_llvm_17885846601119351849
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L4110
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L4133
	tst.b 367(%a2,%d2.l)
	jne .L4110
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
.L4130:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4112:
	clr.l -(%sp)
	pea 1024.w
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L4110
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4161:
	moveq #24,%d0
	add.l -60(%a5),%d0
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
.L4163:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L4119
.L4164:
	move.l -48(%a5),%a0
	tst.b -64(%a0)
	jne .L4124
	move.l -64(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4139
	cmp.b #9,%d0
	jne .L4140
	tst.b -36(%a5)
	jeq .L4142
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L4165
.L4142:
	moveq #3,%d0
.L4127:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L4124
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4122
	jra .L4121
.L4138:
	clr.l -40(%a5)
	jra .L4119
.L4165:
	clr.l %d0
.L4125:
	cmp.l -40(%a5),%d0
	jge .L4127
	move.l -64(%a5),%d2
	jra .L4127
.L4136:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L4119
.L4140:
	moveq #2,%d0
	jra .L4125
.L4139:
	moveq #1,%d0
	jra .L4125
.L4133:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4113:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L4167:
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L4168
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4190
	move.l 28(%sp),%a0
	lea 367(%a0,%a5.l),%a0
	move.l %a0,6(%sp)
.L4172:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L4173
	cmp.b #2,%d0
	jeq .L4174
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4191
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5begin_llvm_17885846601119351849
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L4172
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	clr.l %d0
.L4182:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4168:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	clr.l %d0
	jra .L4182
.L4173:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849
	addq.l #8,%sp
	tst.l %d0
	jeq .L4192
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4174:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	clr.l %d0
	jra .L4182
.L4191:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L4172
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	clr.l %d0
	jra .L4182
.L4192:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	clr.l %d0
	jra .L4182
.L4190:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_8_llvm_17885846601119351849
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both:
	link.w %a5,#-20
	movem.l #15392,-(%sp)
	move.w 22(%a5),%d2
.L4194:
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
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need,%a2
	jsr (%a2)
	move.l -8(%a5),%d5
	lea (24,%sp),%sp
	jeq .L4200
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
	jeq .L4201
	move.l %d5,(%a0)
	move.l -20(%a5),4(%a0)
	move.l %d0,8(%a0)
	move.l -12(%a5),12(%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4196:
.L4200:
	move.l 8(%a5),%a0
	move.w -4(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4201:
	move.w -12(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store6unpack_llvm_17885846601119351849,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store6unpack_llvm_17885846601119351849, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store6unpack_llvm_17885846601119351849:
	link.w %a5,#-68
	movem.l #14336,-(%sp)
	move.l %a0,-66(%a5)
.L4203:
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
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849
	lea (16,%sp),%sp
	btst #0,-47(%a5)
	jne .L4226
	moveq #1,%d1
	clr.b -61(%a5)
.L4204:
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4226:
	move.l -46(%a5),-56(%a5)
	move.l -56(%a5),-(%sp)
	move.l 8(%a5),%a0
	move.l 94(%a0),-(%sp)
	move.l 90(%a0),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),-60(%a5)
	lea (16,%sp),%sp
	move.l -60(%a5),%a1
	cmp.l 32(%a5),%a1
	jls .L4227
	moveq #3,%d1
.L4231:
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4227:
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -36(%a5)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need
	move.l -36(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4228
	move.l -32(%a5),%d1
	btst #0,-2(%a5)
	jne .L4229
	cmp.l -60(%a5),%d1
	jne .L4211
	move.l -60(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l 28(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4210:
	st %d1
.L4232:
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4228:
	move.b -32(%a5),%d1
	jeq .L4206
	move.b -31(%a5),-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4206:
	move.l 8(%a5),%a0
	tst.w (%a0)
	jeq .L4230
	pea 1.w
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-52,%a5),%a0
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4step_llvm_17885846601119351849,%a1
	jsr (%a1)
	move.b -52(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4206
	move.b -51(%a5),-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4229:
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
	jeq .L4210
	moveq #3,%d1
	jra .L4231
.L4230:
	move.b #1,366(%a0)
	clr.l -(%sp)
	move.l 28(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	move.l 12(%a5),%a1
	pea 24(%a1)
	pea 6(%a0)
	lea (-50,%a5),%a0
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs9kgpBBzXmUg_10amiga_game
	move.b -50(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4213
	move.b -49(%a5),-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4213:
	pea 1.w
	pea 11264.w
	move.l 12(%a5),%a0
	pea 24(%a0)
	move.l 8(%a5),%a1
	pea 6(%a1)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs9kgpBBzXmUg_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4214
	btst #0,%d0
	jeq .L4213
	st %d1
	jra .L4232
.L4214:
	move.b %d0,-61(%a5)
	move.l -66(%a5),%a1
	move.b %d1,(%a1)
	move.b -61(%a5),1(%a1)
	move.l %a1,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4211:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store6unpack_llvm_17885846601119351849, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store6unpack_llvm_17885846601119351849
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4234:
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
	jeq .L4268
.L4233:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4268:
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
	jeq .L4233
	move.l 82(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 82(%sp),%d0
	jcc .L4236
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4236:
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
.L4237:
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
	jne .L4237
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
.L4238:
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
.L4235:
.L4239:
	cmp.l %d3,%d4
	jls .L4240
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4240
	move.l (%a2),%d0
	addq.l #4,%a2
	clr.l %d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4245
	cmp.l %d5,%d6
	jeq .L4243
	move.l %d5,%d1
	muls.l 12(%a6),%d1
	add.l 16(%a6),%d1
	moveq #0,%d0
	not.b %d0
	and.l %d6,%d0
	add.l %d1,%d0
	cmp.l 4(%a6),%d0
	jcc .L4244
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4245
.L4243:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4269
	cmp.b #1,%d0
	jeq .L4249
.L4245:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4239
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 82(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4238
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4269:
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
	jeq .L4248
	move.b #1,96(%sp,%d5.l)
.L4249:
	move.b (%a3),%d0
	jeq .L4270
	cmp.b #1,%d0
	jne .L4245
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4245
.L4248:
	move.b #2,96(%sp,%d5.l)
	jra .L4245
.L4270:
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
	jeq .L4271
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4245
.L4271:
	move.b #2,(%a3)
	jra .L4245
.L4240:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4244:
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
.L4273:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4293
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4275
.L4278:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4276:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4275:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4294
	clr.w -84(%a5)
.L4277:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4295
.L4285:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4279:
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
	jeq .L4282
	clr.l %d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4283:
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
	jne .L4276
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
	jne .L4283
.L4282:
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
.L4295:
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
	jne .L4276
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4279
.L4294:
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
	jeq .L4278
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
	jeq .L4285
	jra .L4295
.L4293:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4297:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4298
	move.l %d5,%d0
.L4298:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4296
	cmp.l %d0,%d4
	jcc .L4296
.L4301:
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	lea 2000(%a2,%d1.l),%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4302
.L4306:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	clr.l %d2
	move.w %a1,%d2
	clr.l %d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4303
	cmp.w #2000,%d1
	jhi .L4303
	cmp.l %d2,%d3
	jeq .L4318
	cmp.b #32,(%a2,%d2.l)
	jne .L4296
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4296
	cmp.l %d4,%d0
	jhi .L4306
.L4296:
	movem.l (%sp)+,#1084
	rts
.L4302:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4318:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_40_llvm_5884253546991895743
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4303:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_42_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear:
	lea (-16,%sp),%sp
	movem.l #12294,-(%sp)
.L4320:
	clr.l -(%sp)
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 48(%sp),-(%sp)
	lea (42,%sp),%a6
	move.l %a6,%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849
	lea (16,%sp),%sp
	btst #0,27(%sp)
	jne .L4342
.L4322:
.L4319:
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4342:
	move.l 28(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,18(%sp)
	tst.l %a5
	jeq .L4319
	moveq #4,%d1
	move.l %d1,26(%sp)
	move.l 26(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4323
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4343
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
	jhi .L4344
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
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4331
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42,%a6
	cmp.w %a6,%d2
	jeq .L4332
	sub.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+24,%a0
	sub.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+38,%a6
	move.w %a6,%d3
	cmp.w %a0,%d3
	jcs .L4345
	sub.l %a0,%a0
	lea (16,%a0),%a0
.L4326:
.L4329:
	move.w %a1,%d2
	tst.b %d2
	jeq .L4333
.L4346:
	move.l %d0,%d3
	muls.l %d1,%d3
	mulu.l #3968460647,%d2:%d3
	moveq #12,%d3
	lsr.l %d3,%d2
	move.l %d2,%a1
	addq.w #3,%a1
.L4330:
	move.l %a5,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12(%a0)
.L4323:
	moveq #4,%d0
	move.l %d0,22(%sp)
	lea (22,%sp),%a0
	move.l 22(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4331:
	move.w #16,%a0
	move.w %a1,%d2
	tst.b %d2
	jne .L4346
.L4333:
	move.w #2,%a1
	move.l %a5,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12(%a0)
	jra .L4323
.L4332:
	move.w #30,%a0
	jra .L4329
.L4345:
	move.w #14,%a0
	lea (16,%a0),%a0
	jra .L4329
.L4343:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4344:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4348:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4349
	cmp.l %a1,%d0
	jcc .L4351
	move.b (%a0,%d0.l),%d3
.L4353:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4354:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4355
.L4360:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4356:
.L4349:
	cmp.l %a1,%d0
	jcs .L4352
.L4351:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4360
.L4355:
	btst #0,%d1
	jeq .L4361
.L4357:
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
.L4362:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4352:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4354
.L4361:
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
	jra .L4362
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
.L4364:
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
	jne .L4365
.L4379:
	clr.w %d0
.L4366:
	move.w %d0,(%a5)
	move.l %d2,2(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4365:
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
	jhi .L4390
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
	jeq .L4368
	btst #0,79(%sp)
	jne .L4369
	btst #0,73(%sp)
	jne .L4391
	tst.w 66(%sp)
	jeq .L4378
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4377:
	cmp.w %a6,%d0
	jne .L4378
	cmp.w 36(%sp),%d1
	jeq .L4368
.L4378:
	move.w #1,78(%sp)
	move.w %a6,80(%sp)
	move.w 36(%sp),82(%sp)
.L4368:
	lea (46,%sp),%a3
	move.l 66(%sp),(%a3)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	moveq #40,%d5
	add.l %sp,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next,%a6
.L4371:
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4372
	cmp.w 42(%sp),%d3
	jne .L4373
	cmp.w 44(%sp),%d4
	jeq .L4371
.L4373:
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
.L4372:
	move.w #2,(%a4)
	cmp.b #-1,39(%sp)
	jeq .L4379
	move.b 39(%sp),71(%a4)
	clr.w %d0
	jra .L4366
.L4369:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4377
.L4391:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4377
.L4390:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 188(%sp),%a3
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4393:
	cmp.b #2,%d5
	jeq .L4420
	move.l 538(%a3),%d2
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_16,46(%sp)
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
	lea f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4396:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4396
	moveq #46,%d3
	add.l %sp,%d3
.L4397:
	moveq #24,%d6
	add.l 530(%a3),%d6
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	move.l 534(%a3),%d7
	addq.l #6,%d7
	addq.l #4,%sp
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game,%a3
.L4403:
	move.w #50,%a0
.L4405:
	move.l (%a5),%d1
.L4404:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4404
	subq.l #1,%a0
	tst.l %a0
	jne .L4405
	cmp.b #2,%d5
	jne .L4406
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849,%a1
	lea (12,%sp),%sp
.L4407:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+24,%a0
	jne .L4407
	tst.b %d0
	jeq .L4403
.L4406:
	clr.w g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+254
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_17,36(%sp)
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
.L4408:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4408
	movem.l (%sp)+,#11516
	lea (148,%sp),%sp
	rts
.L4420:
	lea (100,%sp),%a5
	pea 84.w
	clr.l -(%sp)
	move.l %a5,-(%sp)
	jsr memset
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_14,%a0
	lea (12,%sp),%sp
	clr.l %d0
.L4395:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4398
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4398:
	addq.l #1,%a0
	cmp.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_14+12,%a0
	jne .L4395
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a5,-(%sp)
	jsr (f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_15,%a0
	addq.l #8,%sp
.L4399:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4400
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4400:
	addq.l #1,%a0
	cmp.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_15+16,%a0
	jne .L4399
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4421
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
	lea f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4402:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4402
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+254
	moveq #24,%d6
	add.l 530(%a3),%d6
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	move.l 534(%a3),%d7
	addq.l #6,%d7
	addq.l #4,%sp
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game,%a3
	jra .L4403
.L4421:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.b 19(%a5),%d1
	move.w 22(%a5),-168(%a5)
.L4423:
	cmp.b #7,%d1
	jhi .L4429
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
	jeq .L4429
	move.w -168(%a5),%d3
	bfextu %d3{#16:#8},%d2
	move.b %d2,-159(%a5)
	bftst %d3{#16:#8}
	jeq .L4425
	cmp.b #2,%d2
	jne .L4429
	cmp.b #7,-167(%a5)
	jhi .L4429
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
	jeq .L4496
.L4427:
.L4428:
.L4429:
	moveq #2,%d0
.L4430:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4425:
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
	jhi .L4429
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4429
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
	jcs .L4497
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4437:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d3
	cmp.w %a0,%d3
	jcs .L4438
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4439:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4499:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4496:
	cmp.b -167(%a5),%d1
	jne .L4498
	move.l -142(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4503:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4438:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4499
.L4497:
	lsl.w #4,%d1
	jra .L4437
.L4498:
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
	jmi .L4500
.L4441:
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
	jlt .L4501
	move.l -142(%a5),%d1
.L4442:
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l -166(%a5),%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l -166(%a5),%a1
	cmp.l %d0,%a1
	jgt .L4443
	add.l %d1,%d1
	move.l -166(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l -166(%a5),%a1
	cmp.l %d1,%a1
	jle .L4443
	move.w -128(%a5),%a1
	move.l %a1,%d3
	sub.l -122(%a5),%d3
	move.l %d3,-118(%a5)
	jmi .L4502
	move.l -118(%a5),%d1
.L4444:
	move.l %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%d1
	cmp.l %d1,%d0
	jle .L4443
	move.w -158(%a5),%d3
	cmp.w -130(%a5),%d3
	jne .L4479
	move.w -128(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4479
	st -159(%a5)
.L4445:
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4511:
	clr.b %d0
	jra .L4503
.L4500:
	add.l #255,%d0
	jra .L4441
.L4443:
	move.l -150(%a5),-(%sp)
	move.l -154(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -154(%a5),%d0
	jhi .L4504
	move.l -154(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -146(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -142(%a5)
	jlt .L4505
.L4453:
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
	jeq .L4454
	move.w -66(%a5),-166(%a5)
	move.w -64(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
.L4457:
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
	jmi .L4506
.L4458:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jlt .L4507
.L4464:
	move.w -158(%a5),%d2
	cmp.w -166(%a5),%d2
	jne .L4480
	move.w -170(%a5),%d3
	cmp.w -154(%a5),%d3
	jne .L4480
	st -159(%a5)
.L4465:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4509:
	clr.b %d0
	jra .L4503
.L4506:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jge .L4464
	jra .L4507
.L4505:
	move.l -166(%a5),%d2
	neg.l %d2
	move.l %d2,-134(%a5)
	jra .L4453
.L4507:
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
	jeq .L4460
	move.w -86(%a5),-130(%a5)
	move.w -84(%a5),-128(%a5)
	clr.l %d3
	move.w -128(%a5),%d3
	move.l %d3,-146(%a5)
	clr.l %d2
	move.w -130(%a5),%d2
	move.l %d2,-142(%a5)
.L4463:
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
	jge .L4464
	move.w -128(%a5),-154(%a5)
	move.w -130(%a5),-166(%a5)
	jra .L4464
.L4454:
	btst #0,-73(%a5)
	jeq .L4456
	move.w -72(%a5),-166(%a5)
	move.w -70(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4457
.L4480:
	move.w -166(%a5),%a1
	move.l -126(%a5),%d1
	sub.l %a1,%d1
	move.w -154(%a5),%a0
	move.l -122(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4508
	tst.l %d0
	jlt .L4471
	cmp.l %d1,%d0
	jls .L4478
.L4469:
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
.L4510:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4509
.L4471:
	sub.l -122(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4469
.L4478:
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4509
.L4456:
	btst #0,-79(%a5)
	jeq .L4475
	move.w -78(%a5),-166(%a5)
	move.w -76(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4457
.L4501:
	move.l -126(%a5),%d1
	sub.l %a0,%d1
	jra .L4442
.L4475:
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
	jpl .L4458
	jra .L4506
.L4508:
	sub.l -126(%a5),%a1
	tst.l %d0
	jlt .L4468
	cmp.l %d0,%a1
	jcc .L4465
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4510
.L4460:
	btst #0,-93(%a5)
	jeq .L4462
	move.w -92(%a5),-130(%a5)
	move.w -90(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4463
.L4462:
	btst #0,-99(%a5)
	jeq .L4463
	move.w -98(%a5),-130(%a5)
	move.w -96(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4463
.L4502:
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	jra .L4444
.L4468:
	sub.l -122(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4465
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4510
.L4479:
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	tst.l %d0
	jlt .L4447
	move.l %d0,-142(%a5)
.L4447:
	tst.l %d1
	jlt .L4448
	move.l %d1,-118(%a5)
.L4448:
	move.l -142(%a5),%d3
	cmp.l -118(%a5),%d3
	jcc .L4449
	bfextu %d1{#0:#1},%d1
	move.b %d1,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4511
.L4449:
	tst.l %d0
	jlt .L4445
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4511
.L4504:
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
.L4513:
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
	jls .L4527
	move.l (%a2),%a3
	sub.l %a5,%a5
.L4559:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4516
	cmp.b #8,%d0
	jhi .L4517
	and.l #255,%d0
	move.w .L4519(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4519:
	.word .L4516-.L4519
	.word .L4526-.L4519
	.word .L4525-.L4519
	.word .L4524-.L4519
	.word .L4523-.L4519
	.word .L4522-.L4519
	.word .L4521-.L4519
	.word .L4520-.L4519
	.word .L4518-.L4519
.L4516:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#15388
	lea (48,%sp),%sp
	rts
.L4520:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4527
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4576
.L4528:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4550
	lea 44(%sp,%a5.w*4),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4549:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4559
.L4527:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4521:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4527
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4577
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
	jls .L4527
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	jra .L4528
.L4525:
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
	jra .L4528
.L4526:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4527
	move.b (%a3,%a0.l),%d0
	extb.l %d0
	jra .L4528
.L4518:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d3
	cmp.l %d0,%d3
	jcs .L4578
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
	jhi .L4559
	jra .L4527
.L4523:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4527
	clr.l %d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4528
.L4522:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4527
	move.b (%a3,%a0.l),%d0
	clr.l %d1
	move.b %d0,%d1
	cmp.b #63,%d0
	jhi .L4579
	clr.l %d0
	move.b 1680(%a4,%d1.l),%d0
	jra .L4528
.L4524:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4527
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4580
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 1776(%a4,%d0.l),%d0
	jra .L4528
.L4517:
	lea (-2,%a5),%a0
	moveq #7,%d4
	cmp.l %a0,%d4
	jcs .L4571
	lea 44(%sp,%a0.w*4),%a0
	move.l (%a0),30(%sp)
	move.w %a5,%d3
	ext.l %d3
	lsl.l #2,%d3
	move.l 40(%sp,%d3.l),%d3
	add.b #-9,%d0
	cmp.b #6,%d0
	jhi .L4540
	and.l #255,%d0
	move.w .L4542(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4542:
	.word .L4548-.L4542
	.word .L4547-.L4542
	.word .L4546-.L4542
	.word .L4545-.L4542
	.word .L4544-.L4542
	.word .L4543-.L4542
	.word .L4541-.L4542
.L4576:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	clr.l %d0
	move.b %d1,%d0
	jra .L4528
.L4543:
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
	jhi .L4559
	jra .L4527
.L4541:
	move.l 30(%sp),%d0
	add.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d4
	and.l %d4,%d3
	jmi .L4573
.L4554:
	subq.l #1,%a5
.L4581:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4559
	jra .L4527
.L4548:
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
	jhi .L4559
	jra .L4527
.L4547:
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
	jhi .L4559
	jra .L4527
.L4546:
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
	jhi .L4559
	jra .L4527
.L4545:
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
	jhi .L4559
	jra .L4527
.L4544:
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
	jhi .L4559
	jra .L4527
.L4540:
	move.l 30(%sp),%d0
	sub.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d3
	and.l %d4,%d3
	jpl .L4554
.L4573:
	move.l 30(%sp),%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4581
.L4571:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4550:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4580:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4579:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4578:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4577:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-928
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4583:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4670
	lea (2341,%a0),%a1
	clr.b -884(%a5)
	clr.b -891(%a5)
	clr.b %d5
.L4585:
	move.b 2340(%a0),%d0
	cmp.b #31,%d0
	jhi .L4586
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
	jeq .L4587
	cmp.b #1,%d7
	jls .L4589
	move.b %d2,%d6
	subq.b #2,%d7
	clr.l %d0
	move.b %d7,%d0
	move.w .L4592(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4592:
	.word .L4596-.L4592
	.word .L4595-.L4592
	.word .L4589-.L4592
	.word .L4594-.L4592
	.word .L4593-.L4592
	.word .L4591-.L4592
.L4589:
	move.w %d2,504(%a6)
.L4602:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4585
.L4587:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -891(%a5)
	jeq .L4582
	tst.b -884(%a5)
	jeq .L4750
.L4584:
.L4582:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4593:
	btst #0,502(%a6)
	jeq .L4602
	cmp.b 503(%a6),%d2
	jne .L4602
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4585
	jra .L4587
.L4594:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4604
	tst.b %d0
	jne .L4751
.L4692:
	clr.l %d0
.L4667:
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
.L4766:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4585
	jra .L4587
.L4595:
	move.l 534(%a6),%d2
	clr.l %d3
	move.b %d6,%d3
	cmp.b #-1,%d6
	jne .L4752
	move.b #1,-884(%a5)
.L4600:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4764:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4585
	jra .L4587
.L4596:
	cmp.w #2,222(%a6)
	jeq .L4609
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4753
.L4609:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4599
	cmp.b 498(%a6),%d6
	jne .L4599
.L4610:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4604
	tst.b %d0
	jne .L4754
	move.l 352(%a6),%a0
	moveq #1,%d2
	cmp.l 356(%a6),%d2
	jcc .L4662
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4664
.L4691:
	clr.l %d0
	move.l %d0,594(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4768:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4585
	jra .L4587
.L4591:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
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
	jne .L4585
	jra .L4587
.L4599:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_Cs1MRObbqTAFL_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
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
.L4611:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jeq .L4755
.L4613:
	move.l -794(%a5),-904(%a5)
	moveq #1,%d4
	cmp.l -904(%a5),%d4
	jcc .L4662
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4735,%d0
	jls .L4616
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
	jeq .L4616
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
	jcs .L4616
	move.l 578(%a6),%a4
	add.l %a1,%d1
	move.l %d1,586(%a6)
	tst.l %a4
	jeq .L4616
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
	jcs .L4616
	move.l %d1,%d3
	add.l %d0,%d3
	move.l %a0,%d2
	sub.l %d3,%d2
	cmp.l %d0,%d2
	jcs .L4756
	add.l %d3,%d0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l #4319,%d2
	jls .L4757
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1279,%d2
	jls .L4758
	move.l %d0,%d4
	add.l #5600,%d4
	sub.l %d4,%a0
	cmp.l #57343,%a0
	jhi .L4672
	cmp.l #53247,%a0
	jhi .L4673
	cmp.l #49151,%a0
	jhi .L4674
	cmp.l #45055,%a0
	jhi .L4675
	cmp.l #40959,%a0
	jhi .L4676
	cmp.l #36863,%a0
	jhi .L4677
	cmp.w #32767,%a0
	jhi .L4678
	cmp.w #28671,%a0
	jhi .L4679
	cmp.w #24575,%a0
	jhi .L4680
	cmp.w #20479,%a0
	jhi .L4681
	cmp.w #16383,%a0
	jhi .L4682
	cmp.w #12287,%a0
	jhi .L4683
	cmp.w #8191,%a0
	jls .L4759
	move.l #8192,-900(%a5)
	move.w #13792,%a0
.L4620:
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
.L4621:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L4621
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
	jcc .L4622
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4760
	moveq #90,%d7
	add.l %d2,%d7
	moveq #94,%d6
	add.l %d2,%d6
	move.l #f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game,-928(%a5)
.L4628:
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
	jeq .L4629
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
	jcs .L4616
	move.l 578(%a6),%d0
	add.l %a0,%d2
	move.l %d2,586(%a6)
	tst.l %d0
	jeq .L4616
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
.L4629:
	move.l %a6,-(%sp)
	move.l -904(%a5),-(%sp)
	move.l -924(%a5),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs9kgpBBzXmUg_10amiga_game4playNtBX_4Play4show0EBZ_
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
.L4653:
	cmp.w #2,%d0
	jeq .L4630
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
	jeq .L4631
	move.b -908(%a5),%d6
	neg.b %d6
.L4632:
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
	jhi .L4761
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
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store6unpack_llvm_17885846601119351849,%a2
	jsr (%a2)
	move.b -852(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4762
	move.b -851(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4614:
	cmp.b #2,%d1
	jne .L4763
.L4637:
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
.L4777:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jne .L4613
.L4755:
	move.b -794(%a5),%d0
	move.b -793(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4637
	jra .L4763
.L4752:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-836,%a5),%a0
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-835(%a5)
	jeq .L4600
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
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4764
.L4670:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4751:
	and.l #255,%d0
	lea 188(%a6,%d0.l),%a1
	lea (188,%a6),%a0
.L4668:
	cmp.b (%a0),%d6
	jeq .L4765
.L4669:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L4692
	cmp.b (%a0),%d6
	jne .L4669
.L4765:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
	jra .L4766
.L4753:
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7picture,%a2
.L4608:
	cmp.b #56,%d0
	jls .L4612
	moveq #56,%d0
.L4612:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4609
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4608
	jra .L4609
.L4754:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4659:
	cmp.b 12(%a0),%d0
	jeq .L4767
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4659
	clr.w %d1
.L4661:
	move.l 352(%a6),%a0
	moveq #1,%d4
	cmp.l 356(%a6),%d4
	jcc .L4662
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4664
	cmp.w #159,%d1
	jle .L4691
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4666
	move.l %d1,%d0
.L4666:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4768
.L4750:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4674:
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
	jra .L4621
.L4630:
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
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	sub.l -882(%a5),%d0
	and.l #7,%d6
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849(%d6.l*2),%a0
	move.w %d0,184(%a0)
	lea (24,%sp),%sp
	jra .L4610
.L4631:
	move.b -920(%a5),%d6
	jra .L4632
.L4767:
	move.w 4(%a0),%d1
	jra .L4661
.L4760:
	cmp.b #8,%d0
	jls .L4625
	moveq #8,%d0
.L4625:
	and.l #255,%d0
	move.l %d0,-900(%a5)
	clr.l %d3
	move.w #90,%a3
	add.l %d2,%a3
	move.w #94,%a2
	add.l %d2,%a2
	move.l #f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game,-928(%a5)
	move.l %a6,-920(%a5)
	move.l %d2,%a6
.L4626:
	move.w -890(%a5),-816(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	clr.l %d0
.L4627:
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
	jne .L4769
.L4654:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4688
.L4771:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -900(%a5),%d3
	jne .L4626
	move.l -920(%a5),%a6
	jra .L4628
.L4769:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 1804.w
	move.l -920(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -814(%a5)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both
	move.l -814(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4770
	move.l -810(%a5),%a0
	move.l -806(%a5),%d1
	move.l -802(%a5),12(%a4)
	move.l %d0,(%a4)
	move.l %a0,4(%a4)
	move.l %d1,8(%a4)
	move.l -920(%a5),%a1
	move.l 534(%a1),%a6
	lea (90,%a6),%a3
	move.l %a3,%d7
	lea (94,%a6),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4771
.L4688:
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
	jeq .L4654
	jra .L4769
.L4672:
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
	jra .L4621
.L4673:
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
	jra .L4621
.L4756:
	move.l %d3,586(%a6)
.L4616:
	clr.w %d0
.L4656:
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
.L4773:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4762:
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
	jeq .L4772
	move.b -849(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4637
	jra .L4763
.L4770:
	move.l -920(%a5),%a6
	move.b -810(%a5),%d0
	move.b -809(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4637
	jra .L4763
.L4675:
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
	jra .L4621
.L4679:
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
	jra .L4621
.L4763:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
	jra .L4773
.L4758:
	move.l %a2,586(%a6)
	clr.w %d0
	jra .L4656
.L4676:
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
	jra .L4621
.L4772:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	sub.l %d3,%d0
	lsl.l #3,%d0
	cmp.l -864(%a5),%d0
	jhi .L4686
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
	jcs .L4686
	move.l %d3,%d1
	add.l %d1,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-904(%a5)
	tst.l %d4
	jeq .L4774
	move.l -864(%a5),%d4
	cmp.l -904(%a5),%d4
	jcs .L4644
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
	jeq .L4643
	cmp.l %d4,%d0
	jcc .L4775
.L4644:
	moveq #3,%d0
	cmp.l %d5,%d0
	jeq .L4776
	move.b %d6,-5(%a5,%d5.l)
	moveq #2,%d0
	cmp.l -928(%a5),%d0
	jeq .L4630
	move.w -750(%a5),%d0
	moveq #1,%d2
	moveq #2,%d1
	move.l %d1,-928(%a5)
	tst.w %d0
	jeq .L4630
	move.l %d5,%d1
	jra .L4653
.L4677:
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
	jra .L4621
.L4678:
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
	jra .L4621
.L4686:
	move.b -877(%a5),-883(%a5)
	moveq #3,%d0
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4777
.L4680:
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
	jra .L4621
.L4757:
	move.l %d0,586(%a6)
	clr.w %d0
	jra .L4656
.L4681:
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
	jra .L4621
.L4683:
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
	jra .L4621
.L4682:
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
	jra .L4621
.L4643:
	move.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-872(%a5)
	move.l -864(%a5),%d2
	divu.l -904(%a5),%d2
	move.l %d2,-864(%a5)
	cmp.l #180,%d2
	jls .L4645
	move.l #180,-864(%a5)
.L4645:
	move.l %a3,%d2
	sub.l %a4,%d2
	move.l -916(%a5),-876(%a5)
	clr.l -888(%a5)
	move.w %d7,-868(%a5)
	move.l -900(%a5),%a0
	move.l %d5,-900(%a5)
	move.l %a6,-856(%a5)
	move.l %d2,%a6
.L4646:
	addq.l #1,-888(%a5)
	move.l -860(%a5),%d4
	move.l -876(%a5),%d2
	move.l %a0,%a2
	move.l -904(%a5),%d3
	move.l -872(%a5),%d5
	move.l %a0,%d7
	add.l %d0,%d7
.L4647:
	move.l %d7,%d0
	sub.l %a2,%d0
	move.l %a2,%a0
	tst.l %d2
	jeq .L4648
	cmp.l %d5,%a4
	jhi .L4648
	sub.l %a4,%d5
	move.l %d2,%d1
	add.l %a4,%d2
.L4652:
	cmp.l %d0,%a3
	jhi .L4650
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
	jra .L4647
.L4648:
	cmp.l %d3,%a4
	jhi .L4650
	sub.l %a4,%d3
	move.l %d4,%d1
	add.l %a4,%d4
	clr.l %d2
	jra .L4652
.L4650:
	move.l -872(%a5),%d4
	add.l %d4,-876(%a5)
	move.l -904(%a5),%d2
	add.l %d2,-860(%a5)
	move.l -864(%a5),%d4
	cmp.l -888(%a5),%d4
	jhi .L4646
	move.w -868(%a5),%d7
	move.l -900(%a5),%d5
	move.l -856(%a5),%a6
	jra .L4644
.L4759:
	move.l %d4,586(%a6)
	clr.w %d0
	jra .L4656
.L4622:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4776:
	pea g_anon_d12fdf528c26742e781a5f49e28bfe27_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4775:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4774:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_16
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4761:
	pea g_anon_c28dc44b9b209dce12edc1df90368a23_12_llvm_17885846601119351849
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4664:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4586:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4662:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4604:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news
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
	jeq .L4779
	cmp.l %d1,%d0
	jcc .L5091
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4781:
	cmp.l %d1,%a0
	jcs .L4784
.L5100:
	clr.b %d2
.L4785:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4793
.L4792:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4794:
	move.b (%a2,%a1.l),(%a0)
.L4791:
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
	jcc .L4795
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L5092
	tst.b %d0
	jeq .L4855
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
.L4801:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4802
	cmp.l %a0,%d0
	jcc .L5093
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
.L5073:
	cmp.l %a0,%d1
	jcc .L4809
.L4807:
	move.b (%a1,%d1.l),71(%a2)
.L4808:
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
	jeq .L4813
.L5102:
	cmp.l %d1,%d0
	jcc .L5074
	move.b (%a0,%d0.l),72(%a2)
.L4817:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4815:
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
	jeq .L4818
	cmp.l %a0,%d0
	jcc .L5075
	move.b (%a1,%d0.l),%d1
.L4822:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4820:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4823
	move.w #2,(%a2)
.L4824:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4842
	cmp.l %a0,%d0
	jcc .L5076
	move.b (%a1,%d0.l),%d1
.L4846:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4844:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4847
	move.b #2,59(%a2)
.L4848:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4801
.L5106:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4855:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L5094
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4856
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d2
	add.l #1744,%d2
	and.l #255,%d0
	move.l %d6,%a6
	lea 1679(%a6,%d0.l),%a3
	move.l 12(%a5),-32(%a5)
.L4859:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L5095
	cmp.l %d1,%d0
	jcc .L5086
	move.b (%a0,%d0.l),(%a2)
.L4984:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4982:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jeq .L5096
.L5054:
.L4858:
	addq.l #1,%a2
	cmp.l %d2,%a2
	jne .L4859
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4779:
	cmp.l %d1,%d0
	jcc .L5097
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4781
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L5098
.L4786:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L5099
	cmp.l %a0,%a1
	jcs .L4792
.L4793:
	clr.b %d2
	jra .L4791
.L5097:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4786
.L5098:
	cmp.l %a1,%d1
	jls .L4793
	clr.b %d2
.L4790:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4791
.L5091:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L5100
.L4784:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4792
	jra .L4793
.L4802:
	cmp.l %a0,%d0
	jcc .L5101
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L5073
	cmp.l %a0,%d1
	jcs .L4812
.L4809:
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
	jne .L5102
.L4813:
	cmp.l %d1,%d0
	jcc .L5074
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4815
.L5086:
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
	jne .L5054
.L5096:
	move.l %a6,12(%a5)
.L4856:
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
	jhi .L5103
	tst.b %d0
	jeq .L4863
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
	jeq .L5104
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4864:
	cmp.l %d1,%d0
	jcc .L5105
.L4866:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5056
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4866
.L5105:
	cmp.l %a1,%a0
	jeq .L5058
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4864
.L5095:
	cmp.l %d1,%d0
	jcc .L5086
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4982
.L5101:
	cmp.l %a0,%d1
	jcc .L4809
	clr.b %d3
.L4812:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4808
.L4847:
	lea (46,%a2),%a0
	moveq #59,%d3
	add.l %a2,%d3
	cmp.b #2,%d4
	jeq .L5030
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4849:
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
	jeq .L4850
	cmp.l %d1,%d0
	jcc .L5077
	move.b (%a0,%d0.l),58(%a2)
.L4854:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4852:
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
.L5111:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4801
	jra .L5106
.L5076:
	clr.b %d3
	jra .L4844
.L4842:
	cmp.l %a0,%d0
	jcc .L5076
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	jra .L4844
.L4823:
	cmp.w #2,%d3
	jeq .L5107
.L4825:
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
	jeq .L4826
.L5109:
	cmp.l %d1,%d0
	jcc .L5108
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4832
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4833:
	move.b (%a0,%a1.l),18(%a2)
.L4837:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4841
	move.b (%a0,%a1.l),19(%a2)
.L4840:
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
	jra .L4824
.L5107:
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
	jne .L5109
.L4826:
	cmp.l %d1,%d0
	jcc .L5110
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4835
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4836:
	move.b 18(%a2),(%a0,%a1.l)
.L4838:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4841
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
	jra .L4824
.L5075:
	clr.b %d4
	jra .L4820
.L4818:
	cmp.l %a0,%d0
	jcc .L5075
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4820
.L5074:
	clr.b %d1
	jra .L4815
.L4841:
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
	jra .L4824
.L5077:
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
	jra .L5111
.L4850:
	cmp.l %d1,%d0
	jcc .L5077
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4852
.L5093:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4809
	clr.b %d3
	move.b (%a1,%d1.l),71(%a2)
	jra .L4808
.L5058:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4863:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d4
	cmp.b #64,%d4
	jhi .L4874
	tst.b %d4
	jeq .L4879
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d4
	lsl.l #2,%d4
	add.l %a2,%d4
	move.l %a5,%d2
	subq.l #4,%d2
	lea f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4878:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d2,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4878
	move.l -32(%a5),12(%a5)
.L4879:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L5112
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L5113
	tst.b %d0
	jeq .L4882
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
	jeq .L5114
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4883:
	cmp.l %d1,%d0
	jcc .L5115
.L4885:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5060
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4885
.L5115:
	cmp.l %a1,%a0
	jeq .L5062
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4883
.L5060:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4882:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L5116
	move.l 16(%a5),%a2
	clr.l %d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4894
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
	jeq .L5117
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4895:
	cmp.l %d1,%d0
	jcc .L5118
.L4897:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5064
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4897
.L5118:
	cmp.l %a1,%a0
	jeq .L5066
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4895
.L5064:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4894:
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
.L4905:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4906
.L4971:
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4905
.L5126:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L5119
	cmp.l %a0,%d0
	jcc .L5078
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4913:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4911:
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
	jeq .L4914
.L5132:
	cmp.l %a0,%d0
	jcc .L5120
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L5079
.L4919:
	move.b (%a1,%d1.l),%d2
.L4920:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jne .L4924
.L5128:
	move.l %d6,%a0
	clr.w (%a0)
.L4925:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d3,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L5121
	tst.b %d0
	jeq .L4929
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
	jeq .L5122
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4930:
	cmp.l %d1,%d0
	jcc .L5123
.L4932:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5068
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4932
.L5123:
	cmp.l %a1,%a0
	jeq .L5070
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4930
.L4906:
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
	jeq .L5124
	cmp.l %a0,%d0
	jcc .L5125
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
.L5084:
	cmp.l %a0,%d1
	jcc .L4966
.L4964:
	move.b (%a1,%d1.l),8(%a2)
.L4965:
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
	jhi .L4970
	tst.b %d0
	jeq .L4971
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
.L4973:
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
	jeq .L4974
	cmp.l %d1,%d0
	jcc .L5085
	move.b (%a1,%d0.l),(%a3)
.L4978:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4976:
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
	jne .L4973
.L5129:
	move.l -28(%a5),%a2
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4905
	jra .L5126
.L5124:
	cmp.l %a0,%d0
	jcc .L5127
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L5084
	cmp.l %a0,%d1
	jcs .L4969
.L4966:
	clr.b %d2
	jra .L4965
.L5120:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4993
.L5079:
	move.b %d4,%d2
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jeq .L5128
.L4924:
	btst #0,%d4
	jeq .L4926
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4927:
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
	jra .L4925
.L5085:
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
	jne .L4973
	jra .L5129
.L4974:
	cmp.l %d1,%d0
	jcc .L5085
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4976
.L5127:
	cmp.l %a0,%d1
	jcc .L4966
	clr.b %d2
.L4969:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4965
.L5068:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
.L4929:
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
	jhi .L4940
	tst.b %d3
	jeq .L4955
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
.L4944:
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
	jeq .L4945
	cmp.l %d1,%d0
	jcc .L5081
	move.b (%a0,%d0.l),(%a3)
.L4949:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4947:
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
	jeq .L4950
	cmp.l %d1,%d0
	jcc .L5082
	move.b (%a0,%d0.l),(%a6)
.L4954:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4952:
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
	jne .L4944
.L5131:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4955:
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
	jeq .L5130
	cmp.l %a0,%d1
	jcs .L4956
	clr.b %d0
	clr.b %d2
.L4957:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5082:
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
	jne .L4944
	jra .L5131
.L4950:
	cmp.l %d1,%d0
	jcc .L5082
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4952
.L5081:
	clr.b %d1
	jra .L4947
.L4945:
	cmp.l %d1,%d0
	jcc .L5081
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4947
.L5125:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4966
	clr.b %d2
	move.b (%a1,%d1.l),8(%a2)
	jra .L4965
.L4835:
	clr.b %d3
	jra .L4838
.L5110:
	cmp.l %d1,%a1
	jcc .L4835
	clr.b %d3
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4838
.L5108:
	cmp.l %d1,%a1
	jcc .L4832
	clr.b %d3
	move.b (%a0,%a1.l),18(%a2)
	jra .L4837
.L4832:
	clr.b %d3
	jra .L4837
.L5130:
	cmp.l %a0,%d1
	jcs .L4958
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5078:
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
	jne .L5132
.L4914:
	cmp.l %a0,%d0
	jcc .L5133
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
	jeq .L5134
	cmp.l %a0,%d1
	jcs .L4919
.L5080:
	clr.b %d5
	jra .L4920
.L5119:
	cmp.l %a0,%d0
	jcc .L5078
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4911
.L5030:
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
	jra .L4849
.L5070:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
	jra .L4929
.L4926:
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
	jra .L4925
.L5066:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4894
.L4958:
	move.b 2251(%a6),(%a1,%d1.l)
.L4959:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L5135:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5056:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4863
.L5062:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4882
.L4956:
	move.b (%a1,%d1.l),2251(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L5135
.L5133:
	move.w (%a6),%d4
	move.b %d4,%d2
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4920
.L4923:
	move.b %d2,(%a1,%d1.l)
	jra .L4920
.L4993:
	clr.b %d5
	move.b (%a1,%d1.l),%d2
	jra .L4920
.L5134:
	cmp.l %a0,%d1
	jcc .L5080
	move.b %d2,(%a1,%d1.l)
	jra .L4920
.L5099:
	cmp.l %a0,%a1
	jcc .L4793
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4791
.L5122:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4931:
	cmp.l %d1,%d0
	jcc .L5136
.L4934:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5068
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4934
.L5136:
	cmp.l %a1,%a0
	jeq .L5070
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4931
.L5104:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4865:
	cmp.l %d1,%d0
	jcc .L5137
.L4868:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5056
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4868
.L5137:
	cmp.l %a1,%a0
	jeq .L5058
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4865
.L5117:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4896:
	cmp.l %d1,%d0
	jcc .L5138
.L4899:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5064
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4899
.L5138:
	cmp.l %a1,%a0
	jeq .L5066
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4896
.L5114:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4884:
	cmp.l %d1,%d0
	jcc .L5139
.L4887:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5060
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4887
.L5139:
	cmp.l %a1,%a0
	jeq .L5062
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4884
.L4940:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4970:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5121:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4795:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5092:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4874:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5112:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5113:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5116:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5094:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5103:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-112
	movem.l #12346,-(%sp)
.L5141:
	move.l 8(%a5),%a2
	btst #0,834(%a2)
	jeq .L5142
	btst #0,185(%a2)
	jeq .L5143
.L5142:
	move.l 8(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	moveq #11,%d1
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_10,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L5149:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5150
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5150:
	cmp.l %d1,%a0
	jne .L5149
.L5151:
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L5140
	move.w #1,%a1
	add.l %a0,%d1
	jra .L5149
.L5143:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.l 534(%a4),%a2
	move.l 530(%a4),-108(%a5)
	clr.l %d0
	move.b 107(%a2),%d0
	move.l %d0,-(%sp)
	move.l -108(%a5),%a4
	pea 24(%a4)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	lea (20,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L5145
	tst.l 52(%a2)
	jeq .L5145
	cmp.b #-2,34(%a2)
	jeq .L5225
.L5145:
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a2
	add.l 530(%a2),%d0
	move.l %d0,-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5226
.L5146:
	move.l 8(%a5),%a2
	move.l 554(%a2),-104(%a5)
	move.l -108(%a5),%a4
	pea 24(%a4)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	move.w -58(%a5),%a2
	lea (12,%sp),%sp
	moveq #2,%d0
	cmp.w %a2,%d0
	jeq .L5227
.L5222:
	move.l -56(%a5),-100(%a5)
	move.l -52(%a5),-112(%a5)
	move.l -108(%a5),%a4
	tst.b 32(%a4)
	sne %d0
	extb.l %d0
	neg.l %d0
	lsl.l #2,%d0
	move.l 24(%a4,%d0.l),%a3
	tst.l %a3
	jeq .L5158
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
	jne .L5158
	tst.l 32(%a3)
	jne .L5159
.L5158:
	move.l %a2,%d0
	btst #0,%d0
	jne .L5156
	moveq #1,%d3
	move.l %d3,-100(%a5)
	clr.l -96(%a5)
.L5157:
	move.l 8(%a5),%a2
	move.l 546(%a2),-112(%a5)
	moveq #31,%d0
	cmp.l -112(%a5),%d0
	jcc .L5228
	move.l 8(%a5),%a4
	move.l 542(%a4),%a2
	clr.l -38(%a5)
	move.b #1,-34(%a5)
	clr.w -48(%a5)
	lea (32,%a2),%a0
	move.l %a0,-46(%a5)
	moveq #-32,%d0
	add.l -112(%a5),%d0
	move.l %d0,-42(%a5)
	move.l -104(%a5),%a4
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -48(%a5)
	move.l %a4,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5185
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5229
.L5162:
	lea (32,%a0),%a1
	cmp.l -112(%a5),%a1
	jhi .L5230
	tst.l %d0
	jeq .L5185
	move.w %a0,-104(%a5)
	lea (32,%a2),%a0
	add.l %a2,%a1
	move.l #-2128831035,%a6
.L5164:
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
	jne .L5164
.L5161:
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
.L5165:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -112(%a5),%d1
	jhi .L5187
	moveq #-5,%d3
	cmp.l %d0,%d3
	jcs .L5187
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
	jne .L5165
	tst.l %a3
	jeq .L5168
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
	move.l -112(%a5),36(%a3)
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
	jeq .L5159
	moveq #29,%d0
	cmp.l %d1,%d0
	jeq .L5168
	tst.l %d1
	jne .L5174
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
	jeq .L5159
	moveq #29,%d3
	cmp.l %d1,%d3
	jeq .L5168
	tst.l %d1
	jne .L5174
	move.l -108(%a5),%a2
	pea 24(%a2)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget
	move.l -96(%a5),-(%sp)
	pea 24(%a2)
	move.l 8(%a5),%a4
	pea 542(%a4)
	pea -64(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	move.w -64(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L5231
	btst #0,%d0
	jeq .L5174
	move.l -100(%a5),%d2
	cmp.l -62(%a5),%d2
	jne .L5174
	move.l -108(%a5),%a2
	pea 24(%a2)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L5153:
	move.l 8(%a5),%a4
	move.b #1,835(%a4)
	moveq #-1,%d0
	move.l %d0,818(%a4)
	clr.l 814(%a4)
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_9,%a0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_9+6,%d1
	clr.l %d0
.L5181:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5182
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5182:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L5181
.L5183:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
.L5152:
.L5140:
	movem.l -136(%a5),#23564
	unlk %a5
	rts
.L5226:
	clr.l -(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a2
	move.l 554(%a2),-104(%a5)
	move.l -108(%a5),%a4
	pea 24(%a4)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs9kgpBBzXmUg_10amiga_game_llvm_17885846601119351849
	move.w -58(%a5),%a2
	lea (12,%sp),%sp
	moveq #2,%d0
	cmp.w %a2,%d0
	jne .L5222
	jra .L5227
.L5185:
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
	jra .L5165
.L5156:
	moveq #1,%d2
	sub.l -100(%a5),%d2
	move.l %d2,-96(%a5)
	move.l -112(%a5),%d3
	addq.l #1,%d3
	move.l %d3,-100(%a5)
	jra .L5157
.L5227:
	move.b -56(%a5),%d3
	move.l -108(%a5),%a4
	pea 24(%a4)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	cmp.b #-1,%d3
	jeq .L5153
	clr.l %d0
	move.b %d3,%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_51(%d0.l*8),%a2
.L5154:
	move.l (%a2),%a3
	move.l 4(%a2),%a2
	move.l 8(%a5),%a4
	moveq #-1,%d1
	move.l %d1,818(%a4)
	clr.l 814(%a4)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_10,%a0
	clr.l %d0
.L5177:
	tst.l %d1
	jne .L5232
.L5178:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L5183
.L5186:
	move.w #1,%a1
	move.l %a2,%d1
	move.l %a3,%a0
	jeq .L5178
	jra .L5232
.L5229:
	move.w #5600,%a0
	jra .L5162
.L5232:
	add.l %a0,%d1
.L5179:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5180
	move.l 8(%a5),%a4
	move.b -1(%a0),734(%a4,%d0.l)
	move.l 814(%a4),%d0
	addq.l #1,%d0
	move.l %d0,814(%a4)
.L5180:
	cmp.l %d1,%a0
	jne .L5179
	moveq #1,%d1
	cmp.l %a1,%d1
	jne .L5186
	jra .L5183
.L5159:
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_51+8,%a2
.L5173:
	move.l -108(%a5),%a4
	pea 24(%a4)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L5233:
	move.l (%a2),%a3
	move.l 4(%a2),%a2
	move.l 8(%a5),%a4
	moveq #-1,%d1
	move.l %d1,818(%a4)
	clr.l 814(%a4)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_10,%a0
	clr.l %d0
	jra .L5177
.L5174:
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_51+24,%a2
	move.l -108(%a5),%a4
	pea 24(%a4)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5233
.L5225:
	pea 24(%a4)
	lea (-32,%a5),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	move.w -32(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a2
	add.l 530(%a2),%d0
	move.l %d0,-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jne .L5146
	jra .L5226
.L5168:
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_51,%a2
	move.l -108(%a5),%a4
	pea 24(%a4)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5233
.L5231:
	clr.l %d0
	move.b -62(%a5),%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_51(%d0.l*8),%a2
	move.l -108(%a5),%a4
	pea 24(%a4)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5233
.L5228:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5187:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_34_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5230:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_35_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-768
	movem.l #16186,-(%sp)
.L5235:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5383
.L5236:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%a3
	move.l 8(%a5),%a4
	cmp.w 518(%a4),%d2
	jne .L5238
	cmp.w 520(%a4),%d3
	jeq .L5384
.L5238:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under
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
	jhi .L5245
	moveq #3,%d6
	cmp.l %d1,%d6
	jne .L5245
	clr.l %d1
.L5245:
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
.L5239:
	move.l 8(%a5),%a4
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L5241
	tst.b %d0
	jeq .L5330
	move.l 8(%a5),%a4
	tst.b 838(%a4)
	jne .L5330
	move.b 632(%a4),%d2
	cmp.b #16,%d2
	jhi .L5241
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5243
.L5330:
	moveq #1,%d2
.L5243:
	move.l 8(%a5),%a4
	clr.l %d0
	move.b 516(%a4),%d0
	move.w .L5248(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5248:
	.word .L5251-.L5248
	.word .L5249-.L5248
	.word .L5251-.L5248
	.word .L5250-.L5248
	.word .L5249-.L5248
	.word .L5247-.L5248
	.word .L5247-.L5248
.L5383:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs9kgpBBzXmUg_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5236
	btst #0,%d2
	jeq .L5236
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-762(%a5)
.L5240:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5240
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5236
.L5249:
	move.l 8(%a5),%a4
	move.b 185(%a4),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5252:
.L5254:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d0
	move.w %d0,%a0
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jeq .L5333
.L5393:
	tst.b %d1
	jne .L5333
	move.b 632(%a4),%d0
	cmp.b #16,%d0
	jhi .L5241
	tst.b %d0
	sne %d0
	neg.b %d0
.L5255:
	move.b %d0,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d3
	move.b 517(%a4),-754(%a5)
	move.l (%a2),%a4
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jeq .L5385
.L5256:
	tst.b %d1
	jeq .L5257
.L5389:
	cmp.b #8,%d1
	jne .L5258
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5386
	move.l 36(%a0),%a1
	clr.l %d0
	move.b 2(%a1),%d0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_21,-420(%a5)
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5264:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d0
	addq.l #4,%sp
	cmp.b #3,%d0
	jhi .L5241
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
	jeq .L5300
.L5302:
	sub.l %a0,%a0
.L5301:
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jne .L5337
.L5391:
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
	jne .L5306
.L5392:
	cmp.b #16,%d2
	jhi .L5241
	tst.b %d2
	jeq .L5338
	or.w #32,%d0
	clr.w -762(%a5)
.L5308:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),-766(%a5)
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,%a3
	btst #0,500(%a2)
	jeq .L5339
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5309:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5340
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5310:
	move.l 8(%a5),%a1
	move.b 220(%a1),%d1
	cmp.b #32,%d1
	jhi .L5241
	move.b 70(%a1),%d6
	cmp.b #4,%d6
	jhi .L5241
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
.L5311:
	move.w 4(%a1),%d3
	move.l (%a1),%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5312
	moveq #127,%d0
.L5312:
	ext.l %d0
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849(%d0.l*2),%a2
	move.w %d3,(%a2)
	addq.l #6,%a1
	cmp.l %a3,%a1
	jne .L5311
	move.l -762(%a5),8(%a5)
	tst.b %d1
	jeq .L5316
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-762(%a5)
.L5315:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5315
	move.l -762(%a5),8(%a5)
.L5316:
	move.w %a0,%d0
	or.b %d2,%d0
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849,%a2
	clr.l %d2
.L5314:
	tst.b %d0
	jne .L5387
	move.l 8(%a5),-762(%a5)
.L5317:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5317
.L5379:
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d0
	cmp.b #4,%d0
	jhi .L5241
	tst.b %d0
	jeq .L5321
	addq.l #6,%a2
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a2,%d0.l),%a4
	move.l #g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5322:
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
.L5323:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5323
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%a4
	jne .L5322
	move.l -762(%a5),8(%a5)
.L5321:
	move.w g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+16,%d0
	bftst %d0{#27:#5}
	jne .L5324
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	move.l %d0,-734(%a5)
	moveq #12,%d1
	add.l %d0,%d1
	move.l %d1,-730(%a5)
	moveq #100,%d0
	clr.l %d1
	move.l %a2,-762(%a5)
.L5325:
	move.l %d1,%d4
	addq.l #4,%d4
	move.l -734(%a5,%d1.l),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d5
	sub.l 8(%a0),%d5
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5326:
	move.l %d5,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d1
	bfextu %d1{#0:#16},%d3
	move.l %d0,%a0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5327
	move.w #127,%a0
.L5327:
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849(%a0.w*2),%a0
	move.w %d3,(%a0)
	move.l %d0,%a0
	addq.l #1,%a0
	moveq #127,%d7
	cmp.l %a0,%d7
	jcc .L5328
	move.w #127,%a0
.L5328:
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849(%a0.w*2),%a0
	move.w %d1,(%a0)
	addq.l #2,%d0
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5388
	moveq #2,%d2
	jra .L5326
.L5385:
	move.l (%a2),%d0
	moveq #100,%d6
	add.l %d0,%d6
	move.l %d6,818(%a1)
	tst.b %d1
	jne .L5389
.L5257:
	move.l 8(%a5),%a1
	move.b 632(%a1),%d0
	cmp.b #16,%d0
	jhi .L5241
	tst.b %d0
	jne .L5258
	move.w %a0,%d0
	or.b 185(%a1),%d0
	btst #0,%d0
	jeq .L5263
	cmp.l %a4,%d2
	jhi .L5263
	move.l 8(%a5),%a4
	move.l 538(%a4),%a3
	move.b 264(%a3),%d2
	move.b #1,265(%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a4
	jsr (%a4)
	cmp.b #1,%d2
	jhi .L5390
	move.l 8(%a5),-762(%a5)
.L5277:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5277
.L5398:
	move.l -762(%a5),8(%a5)
	jsr (%a4)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	jra .L5264
.L5300:
	move.l %a3,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5302
	lea (896,%a3),%a2
	lea (1776,%a3),%a6
	move.l 8(%a5),-762(%a5)
.L5303:
	tst.l (%a2)
	jeq .L5304
	cmp.b #1,12(%a2)
	jeq .L5336
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5336
.L5304:
	lea (110,%a2),%a2
	cmp.l %a6,%a2
	jne .L5303
	move.l -762(%a5),8(%a5)
	move.b 2245(%a3),%d1
	cmp.b #7,%d1
	jhi .L5302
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
	jeq .L5391
.L5337:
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
	jeq .L5392
.L5306:
	or.w #32,%d0
	move.b %d6,%d7
	and.w #255,%d7
	move.w %d7,-762(%a5)
	cmp.b #16,%d2
	jls .L5308
.L5241:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5251:
	move.l 8(%a5),%a4
	cmp.w #-1,528(%a4)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d0
	move.w %d0,%a0
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jne .L5393
.L5333:
	moveq #1,%d0
	move.b %d0,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d3
	move.b 517(%a4),-754(%a5)
	move.l (%a2),%a4
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jne .L5256
	jra .L5385
.L5247:
	clr.l %d0
	move.b %d2,%d0
	jra .L5254
.L5388:
	moveq #4,%d1
	subq.l #8,%d4
	jne .L5325
	move.l -762(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+216
	move.w %d1,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+218
.L5324:
	movem.l -808(%a5),#23804
	unlk %a5
	rts
.L5258:
	cmp.l %a4,%d2
	jhi .L5268
	move.l 8(%a5),%a2
	move.l 574(%a2),%a4
	lea (-368,%a5),%a3
	move.l %a3,%a2
	lea (60,%a3),%a1
	move.l %a3,%a0
	move.l 8(%a5),-762(%a5)
.L5269:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5269
	move.l -762(%a5),8(%a5)
	move.l 2248(%a4),%d2
	move.l %d2,-(%sp)
	move.l %a4,-(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743,%a6
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d6
	sub.l %d2,%d6
	move.l %d6,-752(%a5)
	cmp.l %d2,%d0
	jls .L5299
	move.l -752(%a5),%a1
	moveq #6,%d1
	cmp.l %a1,%d1
	jcc .L5292
	move.w #6,%a1
.L5292:
	moveq #39,%d6
	cmp.l %d2,%d6
	jcs .L5334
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
.L5294:
	moveq #39,%d7
	cmp.l %d2,%d7
	jcs .L5295
	move.w (%a0),%d4
	move.w 2(%a0),%d7
	clr.l %d0
	move.w %d4,%d0
	clr.l %d1
	move.w %d7,%d1
	cmp.w %d4,%d7
	jcs .L5296
	cmp.w #2000,%d7
	jhi .L5296
	sub.l %d0,%d1
	add.l %a4,%d0
	cmp.l %a1,%d2
	jeq .L5394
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
	jne .L5294
	move.l -766(%a5),8(%a5)
.L5299:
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
	jcs .L5395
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5264
.L5340:
	sub.l %a2,%a2
	jra .L5310
.L5339:
	sub.l %a6,%a6
	jra .L5309
.L5387:
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743,%a6
	move.l 8(%a5),-762(%a5)
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5341
.L5396:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5253
	ext.l %d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.b 2004(%a3,%d0.l),%d0
	and.w #255,%d0
.L5318:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5379
.L5382:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5396
.L5341:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5382
	jra .L5379
.L5268:
	move.l 8(%a5),%a4
	move.l 538(%a4),%d1
	move.l 814(%a4),%d0
	moveq #80,%d2
	cmp.l %d0,%d2
	jcs .L5270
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5264
.L5338:
	clr.w -762(%a5)
	jra .L5308
.L5384:
	move.w 522(%a4),%d0
	cmp.w 598(%a4),%d0
	jne .L5238
	cmp.l 524(%a4),%a3
	jcs .L5239
	jra .L5238
.L5250:
	move.l 8(%a5),%a4
	move.l 574(%a4),%a3
	move.l 2248(%a3),%d0
	clr.l %d3
	move.b 517(%a4),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5331
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5253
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
	jra .L5254
.L5263:
	move.l 8(%a5),%a1
	move.b 148(%a1),%d0
	cmp.b #3,%d0
	jhi .L5241
	tst.b %d0
	jne .L5272
	move.l 8(%a5),%a0
	clr.l %d0
	move.w 528(%a0),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	lea (-84,%a5),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5273:
	cmp.l %a4,%d2
	jhi .L5278
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5270
	tst.l %d0
	jne .L5281
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5281
	lea (646,%a2),%a6
.L5278:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a2
	move.l 558(%a2),%a4
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a2),%d0
	jcc .L5282
	lea (-696,%a5),%a2
	clr.l %d2
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a3
	move.l 8(%a5),-762(%a5)
.L5283:
	clr.l %d0
	move.b 1(%a4),%d0
	cmp.l %d2,%d0
	jhi .L5284
	moveq #1,%d0
	clr.l %d1
.L5285:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d2
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d2,%d0
	jne .L5283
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
	jhi .L5241
	move.l %d1,%d0
	jne .L5286
	moveq #1,%d0
.L5286:
	subq.l #1,%d0
	move.l 8(%a5),%a4
	move.l 642(%a4),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5287
	move.l %a0,%d0
.L5287:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5397
	move.l 8(%a5),%a4
	move.l 538(%a4),%a1
	move.l -88(%a5),%a0
	moveq #80,%d2
	cmp.l %a0,%d2
	jcs .L5270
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
	jsr f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5264
.L5284:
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
	jra .L5285
.L5334:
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
	jra .L5294
.L5272:
	lea (-84,%a5),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5273
.L5331:
	clr.l %d0
	jra .L5254
.L5281:
	move.l %a3,%a6
	jra .L5278
.L5390:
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
	jeq .L5276
	move.l 12(%a3),%d2
	clr.l %d3
	move.l 8(%a5),-762(%a5)
.L5275:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d6,%d2
	cmp.l %a6,%d3
	jne .L5275
	move.l -762(%a5),8(%a5)
.L5276:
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
	jne .L5277
	jra .L5398
.L5336:
	move.l -762(%a5),8(%a5)
	move.w #4,%a0
	jra .L5301
.L5296:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_42_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5295:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5386:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5253:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5395:
	pea g_anon_d12fdf528c26742e781a5f49e28bfe27_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5397:
	pea g_anon_d12fdf528c26742e781a5f49e28bfe27_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5282:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5394:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_43_llvm_5884253546991895743
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5270:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-484
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5400:
	lea (608,%a2),%a6
	move.l %a6,-476(%a5)
	move.w #20000,%d4
	clr.b %d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,%a3
	sub.l %a4,%a4
	move.l %d6,-212(%a5)
	move.l %a2,%d7
.L5402:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
.L5403:
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jls .L5404
	tst.w %d6
	jne .L5409
.L5405:
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5404
.L5414:
	move.l %a6,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %a6,%d2
	jeq .L5722
	move.l 110(%a2),%d0
	cmp.l %a4,%d0
	jls .L5969
	lea (110,%a2),%a2
	move.l %a6,-212(%a5)
	move.l %d1,%a6
.L5409:
	moveq #7,%d1
	cmp.l -212(%a5),%d1
	jcs .L5406
	move.w -210(%a5),%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	add.l %d1,%d1
	move.l %d7,%a0
.L5411:
	cmp.l 896(%a0,%d1.l),%d0
	jcc .L5970
	move.l %a0,%d7
	moveq #1,%d6
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5414
.L5404:
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5403
.L5972:
	move.l -212(%a5),%a6
	tst.w %d6
	jne .L5412
	sub.l %a4,%a4
	tst.b %d3
	jne .L5971
.L5933:
	move.l %d7,%a2
.L5417:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5969:
	move.l %a6,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %a6,%d6
	jeq .L5725
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %a6,-212(%a5)
	move.l %d1,%a6
	cmp.l %a4,%d0
	jhi .L5409
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5403
	jra .L5972
.L5970:
	addq.l #1,%a6
	moveq #8,%d5
	cmp.l %a6,%d5
	jeq .L5724
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jhi .L5411
	move.l %a0,%d7
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5403
	jra .L5972
.L5971:
	clr.b %d3
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5403
.L5722:
	move.w #7,%a6
	moveq #1,%d6
.L5415:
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
	jne .L5973
	btst #0,%d0
	jne .L5933
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5974
.L5714:
	move.l -444(%a5),%a6
	clr.l 96(%a6)
.L5427:
	tst.w %d4
	jeq .L5933
	moveq #1,%d3
.L5401:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5403
.L5725:
	move.l %a6,-212(%a5)
	moveq #1,%d6
.L5412:
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5415
.L5975:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5724:
	move.l %a0,%d7
	move.l -212(%a5),%a6
	moveq #1,%d6
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5415
	jra .L5975
.L5974:
	move.l %d7,%a0
	st 2247(%a0)
	move.l -444(%a5),%a6
	clr.l 96(%a6)
	jra .L5427
.L5973:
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
.L5419:
	move.b 105(%a4),%d6
	move.b %d5,%d3
	tst.b %d6
	jne .L5930
	tst.b %d5
	jne .L5417
	tst.w %d7
	jeq .L5976
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d4
	subq.l #1,%d4
	move.l %d4,-460(%a5)
	cmp.b #24,%d2
	jhi .L5977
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
	move.w .L5435(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5435:
	.word .L5440-.L5435
	.word .L5439-.L5435
	.word .L5438-.L5435
	.word .L5437-.L5435
	.word .L5436-.L5435
	.word .L5434-.L5435
.L5436:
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
	jhi .L5978
	not.w %d1
	moveq #15,%d4
	asr.w %d4,%d1
	add.w #-32768,%d1
	move.w %d1,-454(%a5)
.L5464:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5465
	not.w %d0
	moveq #15,%d5
	asr.w %d5,%d0
	add.w #-32768,%d0
	move.w %d0,-468(%a5)
.L5466:
	move.b -29(%a5),%d4
.L5463:
	cmp.b #7,-469(%a5)
	jhi .L5452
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
	jeq .L5979
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5481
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
.L5456:
.L5453:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
.L5930:
	move.l -216(%a5),%a4
	move.w %d7,%d4
	move.l %a2,%d7
.L5420:
	tst.b %d3
	jne .L5933
	move.l -444(%a5),%a6
	tst.b 107(%a6)
	jne .L5427
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jne .L5714
	jra .L5974
.L5437:
	and.l #65535,%d4
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d4,%a1
	addq.l #1,%a1
	cmp.l %d0,%d4
	jcc .L5448
	move.b (%a0,%d4.l),-469(%a5)
	move.l %d4,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5448
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d4
	move.l %d4,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5448
	move.b (%a0,%d1.l),%d4
	pea -136(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d5
	move.w %d5,-454(%a5)
	move.w %d0,-468(%a5)
	addq.l #4,%sp
	jra .L5463
.L5438:
	move.w 10(%a2),%d4
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-468(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5980
	move.w 12(%a2),-456(%a5)
	cmp.w #-1,-456(%a5)
	jeq .L5460
	move.w -456(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5460
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5746
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-228(%a5)
	clr.l -224(%a5)
	move.l -228(%a5),%d4
	or.l -224(%a5),%d4
	jeq .L5945
.L5678:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5942
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5942
.L5715:
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5992:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5439:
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
	jeq .L5981
	tst.b %d0
	jne .L5982
.L5457:
	move.b %d2,%d4
	subq.b #1,%d4
	move.b 107(%a4),%d2
	cmp.b %d4,%d2
	jls .L5941
	move.b %d4,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-308(%a5)
	clr.l -304(%a5)
	move.l -308(%a5),%d1
	or.l -304(%a5),%d1
	jeq .L5749
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5749
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcc .L5715
.L5749:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d4,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5434:
	move.b %d4,-469(%a5)
	move.w %d4,%d1
	and.w #255,%d1
	cmp.b #7,%d4
	jhi .L5452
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
	jeq .L5983
	cmp.b 2246(%a2),%d6
	jne .L5729
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5984
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-364(%a5)
	clr.l -360(%a5)
	move.l -364(%a5),%d1
	or.l -360(%a5),%d1
	jne .L5732
	move.b %d4,2245(%a2)
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
.L5942:
	move.b 107(%a4),%d2
.L5941:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5440:
	tst.w %d4
	jne .L5985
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
	jeq .L5453
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %a0,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5453
	move.l %a1,%d1
	bfextu %d1{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5453
	clr.w 2252(%a2)
.L5955:
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5982:
	bfextu %d0{#16:#8},%d4
	move.b %d4,-465(%a5)
	cmp.b #2,108(%a4)
	seq %d1
	neg.b %d1
	move.b %d0,-472(%a5)
	cmp.b #16,%d0
	jls .L5458
	move.b #16,-472(%a5)
.L5458:
	clr.l %d4
	and.l #255,%d1
	move.l %d1,-456(%a5)
.L5459:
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
	jeq .L5632
	move.b -465(%a5),%d0
	add.b %d6,%d0
	bfextu %d0{#24:#5},%d1
	move.l %d1,%a0
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.b 2160(%a2,%a0.l),%d1
	jeq .L5632
.L5639:
	addq.b #1,%d6
	cmp.b -472(%a5),%d6
	jeq .L5640
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	jra .L5459
.L5632:
	move.w -154(%a5),%d0
	jne .L5986
.L5638:
	moveq #15,%d3
	cmp.l %d4,%d3
	jcs .L5642
	move.b %d6,2196(%a2,%d4.l)
	addq.l #1,%d4
	jra .L5639
.L5986:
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
	jne .L5638
	jra .L5639
.L5980:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d2,%d0
	jcc .L5746
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d6
	and.l #65536,%d6
	move.l %d6,-260(%a5)
	clr.l -256(%a5)
	move.l -260(%a5),%d1
	or.l -256(%a5),%d1
	jne .L5678
.L5945:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
.L5994:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5979:
	cmp.b 2246(%a2),%d6
	jne .L5728
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5935
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-372(%a5)
	clr.l -368(%a5)
	move.l -372(%a5),%d3
	or.l -368(%a5),%d3
	jeq .L5935
	clr.b %d3
	move.b %d6,-435(%a5)
	move.b %d4,-429(%a5)
	move.b %d6,-430(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d0
.L5487:
	move.l %a0,%d1
	move.l %a1,%d2
	move.w %a0,%d2
	swap %d2
	cmp.l 96(%a4),%d2
	jne .L5492
	move.l %a1,%d2
	bfextu %d2{#16:#8},%d1
	cmp.l -460(%a5),%d1
	jcs .L5492
	clr.w 2252(%a2)
.L5492:
	tst.b %d0
	jne .L5490
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
.L5494:
	tst.b %d3
	jeq .L5942
.L5495:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
.L5496:
	cmp.l %d3,%d2
	jeq .L5497
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5497
	move.l -472(%a5),%a6
	cmp.b #2,12(%a6)
	jeq .L5987
.L5497:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5496
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5988
.L5500:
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
	jne .L5735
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
.L5502:
	tst.l (%a0)
	jeq .L5989
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5502
	tst.b 2342(%a2)
	jne .L5503
	move.b #2,2342(%a2)
.L5503:
	clr.l %d0
.L5505:
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #7,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L5997:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5987:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5497
.L5988:
	move.l -464(%a5),%a6
	move.b #3,908(%a6)
	jra .L5500
.L5728:
	move.b %d6,-430(%a5)
	moveq #1,%d3
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5476
.L5477:
	move.b -449(%a5),%d5
	btst #2,%d5
	jne .L5479
	move.l -464(%a5),%a0
	or.b #4,802(%a0,%a6.l)
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5479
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
	jne .L5419
	jra .L5930
.L5476:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5477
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
	jne .L5419
	jra .L5930
.L5479:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5482
	tst.b %d3
	jne .L5990
.L5936:
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
.L5991:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
	jra .L5496
.L5990:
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
	jra .L5991
.L5465:
	lsl.w #4,%d0
	move.w %d0,-468(%a5)
	move.b -29(%a5),%d4
	jra .L5463
.L5978:
	lsl.w #4,%d1
	move.w %d1,-454(%a5)
	jra .L5464
.L5481:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d1
	and.l #65536,%d1
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d2
	or.l -384(%a5),%d2
	jne .L5730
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
	jra .L5941
.L5985:
	move.l 2324(%a2),%a6
	move.l 2328(%a2),-468(%a5)
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-480(%a5)
	move.l %a6,-148(%a5)
	move.l -468(%a5),-144(%a5)
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.l -480(%a5),%d6
	move.b (%a6,%d6.l),-452(%a5)
	cmp.b #31,-452(%a5)
	jls .L5507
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
	jeq .L5941
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5941
	bfextu %d5{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5941
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L5992
.L5935:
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
	jra .L5941
.L5735:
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
	jra .L5502
.L5460:
	move.b 14(%a2),%d6
	move.w %d4,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5644
	move.b 2245(%a2),-452(%a5)
	cmp.b #7,-452(%a5)
	jhi .L5645
	move.w %d4,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5646
	clr.w -424(%a5)
	clr.w -440(%a5)
.L5647:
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
	jeq .L5649
	move.w 60(%a6),%d0
	move.b 15(%a2),%d1
	move.w %d1,%a0
	cmp.w 2(%a2),%d0
	jne .L5650
	move.w 62(%a6),%d1
	cmp.w 4(%a2),%d1
	jeq .L5993
.L5650:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5655
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5453
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-244(%a5)
	clr.l -240(%a5)
	move.l -244(%a5),%d4
	or.l -240(%a5),%d4
	jne .L5678
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
	jra .L5994
.L5993:
	move.w -424(%a5),%d3
	cmp.w 6(%a2),%d3
	jne .L5653
	move.w -440(%a5),%d5
	cmp.w 8(%a2),%d5
	jne .L5653
.L5651:
	move.w #512,%d5
	cmp.w %a1,%d5
	jeq .L5995
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5677
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-268(%a5)
	clr.l -264(%a5)
	move.l -268(%a5),%d5
	or.l -264(%a5),%d5
	jne .L5672
.L5677:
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
	jne .L5680
	bfextu %d0{#16:#8},%d5
	cmp.w #255,%d4
	jhi .L5693
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5693
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d4,%d0
	jhi .L5693
	move.b %d4,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5693
	cmp.w #63,%d4
	jhi .L5688
	move.l -476(%a5),%a6
	move.l -468(%a5),%d0
	btst #0,(%a6,%d0.l)
	jeq .L5996
.L5693:
	cmp.b #-1,%d6
	jeq .L5927
.L5939:
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5692:
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5940:
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	bfextu %d0{#0:#16},%d1
.L5707:
	btst #0,%d1
	jne .L5748
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5942
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5448
	cmp.l %d0,%d2
	jls .L5448
	move.l -452(%a5),%a6
	move.b (%a6,%d0.l),%d0
	jeq .L5942
	move.l -452(%a5),%a6
	move.b (%a6,%d3.l),%d1
	clr.l %d4
	move.b %d1,%d4
	jmi .L5711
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
	jls .L5577
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5577
	move.l -452(%a5),%a6
	clr.w %d0
	move.b (%a6,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a6,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5695:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5943:
	move.l %d0,-(%sp)
.L5950:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
.L6015:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5981:
	move.b -449(%a5),%d2
	or.b #4,%d2
	move.l -404(%a5),%a6
	move.b %d2,2(%a6)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5950
.L5729:
	move.b -429(%a5),%d4
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5477
	jra .L5476
.L5983:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5486
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5746:
	clr.b %d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5730:
	move.b %d6,-435(%a5)
	jra .L5487
.L5984:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5507:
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
	move.w .L5512(%pc,%a1.l*2),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5512:
	.word .L5510-.L5512
	.word .L5539-.L5512
	.word .L5538-.L5512
	.word .L5538-.L5512
	.word .L5537-.L5512
	.word .L5536-.L5512
	.word .L5535-.L5512
	.word .L5534-.L5512
	.word .L5533-.L5512
	.word .L5532-.L5512
	.word .L5531-.L5512
	.word .L5530-.L5512
	.word .L5530-.L5512
	.word .L5529-.L5512
	.word .L5528-.L5512
	.word .L5527-.L5512
	.word .L5526-.L5512
	.word .L5525-.L5512
	.word .L5525-.L5512
	.word .L5524-.L5512
	.word .L5523-.L5512
	.word .L5522-.L5512
	.word .L5521-.L5512
	.word .L5520-.L5512
	.word .L5519-.L5512
	.word .L5518-.L5512
	.word .L5517-.L5512
	.word .L5516-.L5512
	.word .L5515-.L5512
	.word .L5514-.L5512
	.word .L5513-.L5512
	.word .L5511-.L5512
.L5482:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-356(%a5)
	clr.l -352(%a5)
	move.l -356(%a5),%d5
	or.l -352(%a5),%d5
	jne .L5733
	tst.b %d3
	jeq .L5936
	move.b -430(%a5),-435(%a5)
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
.L5490:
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
	jne .L5495
	jra .L5942
.L5989:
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
	jra .L5997
.L5976:
	move.l -448(%a5),%d4
	tst.b 2342(%a2)
	jne .L5429
	move.b #1,2342(%a2)
.L5429:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5417
	tst.b 107(%a4)
	jne .L5417
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5713
	clr.l 96(%a4)
.L5998:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5713:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5998
.L5486:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-380(%a5)
	clr.l -376(%a5)
	move.l -380(%a5),%d1
	or.l -376(%a5),%d1
	jeq .L5488
	move.b -418(%a5),%d4
	move.w -426(%a5),-468(%a5)
	move.w -428(%a5),-454(%a5)
	clr.b %d0
	jra .L5487
.L5640:
	tst.l %d4
	jeq .L5457
	move.b %d4,2249(%a2)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #6,904(%a6)
	move.b 107(%a4),%d2
	jra .L5941
.L5649:
	move.l -468(%a5),-(%sp)
	move.l -404(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5656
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
	jeq .L5999
	move.l -166(%a5),%a0
	move.l -480(%a5),%a6
	move.w (%a6),%d0
	cmp.w #2,%d0
	jeq .L5744
	btst #0,13(%a6)
	jne .L6000
	move.l -480(%a5),%a6
	btst #0,7(%a6)
	jeq .L5676
	move.w 8(%a6),%d0
	move.w 10(%a6),%d1
.L5675:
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
.L5673:
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
.L5948:
	move.b -452(%a5),904(%a6)
.L5953:
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6028:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5644:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5679
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-236(%a5)
	clr.l -232(%a5)
	move.l -236(%a5),%d0
	or.l -232(%a5),%d0
	jeq .L5679
.L5672:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5677
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5677
	clr.w 2252(%a2)
	jra .L5677
.L5679:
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
	jeq .L5720
.L5680:
	cmp.b #-1,%d6
	jeq .L6001
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	clr.l %d3
	move.b %d6,%d3
	move.l %d3,-460(%a5)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5702:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5708
.L5748:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5943
.L5708:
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
	jra .L5940
.L5995:
	cmp.b -452(%a5),%d4
	jeq .L5663
	move.w %d4,%d5
	and.w #255,%d5
	cmp.b #7,%d4
	jhi .L5664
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
	jne .L5665
	cmp.w %a0,%d1
	jne .L5665
	move.l -480(%a5),%a6
	move.b 71(%a6),-469(%a5)
.L5670:
	move.l -480(%a5),%a6
	move.b -469(%a5),71(%a6)
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5671
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-300(%a5)
	clr.l -296(%a5)
	move.l -300(%a5),%d1
	or.l -296(%a5),%d1
	jne .L5672
.L5671:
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
	jne .L5680
.L5720:
	bfextu %d0{#16:#8},%d5
	cmp.b #-1,%d6
	jne .L5939
.L5927:
	cmp.b #-1,%d5
	jeq .L6002
	move.b %d5,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	jra .L5692
.L5733:
	move.b -430(%a5),-435(%a5)
	move.b %d3,%d0
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d3
	jra .L5487
.L5732:
	move.b -429(%a5),%d4
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	clr.b %d0
	jra .L5487
.L6001:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L6003
	move.l -452(%a5),%a6
	move.b 1(%a6),%d6
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	tst.b %d6
	jne .L5928
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	clr.b %d6
	clr.l -460(%a5)
.L6005:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5748
	jra .L5708
.L5653:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5651
.L5655:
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
	jeq .L6004
	move.l -464(%a5),%a6
	move.l -472(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	jra .L5953
.L5646:
	move.w %d4,%d1
	and.w #255,%d1
	move.w %d4,%d0
	and.w #248,%d0
	jne .L5648
	and.l #65535,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.w 76(%a2,%d0.l),-424(%a5)
	move.w 78(%a2,%d0.l),-440(%a5)
	jra .L5647
.L5488:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	jra .L5941
.L5656:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5677
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-276(%a5)
	clr.l -272(%a5)
	move.l -276(%a5),%d0
	or.l -272(%a5),%d0
	jeq .L5677
	jra .L5672
.L6004:
	cmp.b #2,%d1
	jeq .L5649
	cmp.w %a1,%d5
	jls .L5649
	move.l -464(%a5),%a6
	move.l -484(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6019:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5999:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5677
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-284(%a5)
	clr.l -280(%a5)
	move.l -284(%a5),%d1
	or.l -280(%a5),%d1
	jeq .L5677
	jra .L5672
.L5928:
	and.l #255,%d6
	clr.l %d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
.L5699:
	move.l %d3,-460(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5700
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5703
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
	jne .L5703
.L5700:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5699
	clr.l %d3
.L5704:
.L5705:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5706
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5704
	clr.b %d6
	clr.l -460(%a5)
	jra .L6005
.L5703:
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
	jne .L5748
	jra .L5708
.L5706:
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
	jne .L5748
	jra .L5708
.L5996:
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5693
	cmp.b #1,%d6
	jeq .L5690
	cmp.b #-1,%d6
	jne .L5939
	cmp.b #-1,%d5
	jeq .L5696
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
	jeq .L5696
	move.b %d5,%d6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5940
.L5513:
	lsl.l #2,%d1
	lea (%a4,%d1.l),%a1
	move.l -460(%a5),%d0
.L5565:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5615
	tst.b -1(%a1)
	jeq .L5616
.L5615:
	subq.l #4,%a1
	cmp.l %a4,%a1
	jeq .L5739
	subq.l #1,%d0
	jra .L5565
.L5616:
	move.l %d0,-460(%a5)
	cmp.b %d2,%d0
	jcc .L5955
	move.b %d0,%d2
.L5617:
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
	jeq .L5453
	move.l %a1,%d6
	bfextu %d6{#16:#8},%d4
	cmp.l %d4,%d1
	jhi .L5453
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jne .L5453
.L6022:
	clr.w 2252(%a2)
	jra .L5955
.L5739:
	move.b -469(%a5),%d2
	clr.l %d1
	jra .L5617
.L5514:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.b %d2
	jne .L5611
	clr.w 2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jeq .L5938
	tst.w 2238(%a2)
	jne .L5614
	move.w #16384,2238(%a2)
.L5614:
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
.L5612:
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6006:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5611:
	move.w #16384,2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jne .L5614
	move.w #16384,%d0
.L5938:
	move.l #2238,%d1
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6006
.L5517:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	tst.w 2252(%a2)
	jne .L5942
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
.L5947:
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
.L6007:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5518:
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
	jra .L6007
.L5515:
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
	jeq .L6008
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5608
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-400(%a5)
.L5609:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5610
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-398(%a5)
	move.w -406(%a5),%d1
.L5562:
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
.L6009:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5516:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b 2251(%a2),%d1
	jeq .L5942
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
	jra .L5947
.L5608:
	lsl.w #4,%d2
	move.w %d2,-400(%a5)
	jra .L5609
.L6008:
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
	jra .L6009
.L5521:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d3
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
.L5600:
	cmp.l -448(%a5),%d2
	jeq .L5601
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5601
	move.l -472(%a5),%a6
	cmp.b 10(%a6),%d3
	jeq .L6010
.L5601:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5600
	cmp.b 106(%a4),%d3
	jne .L5942
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L6007
.L5690:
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
	jne .L5692
.L5696:
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d4,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5943
.L5610:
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
	jra .L6009
.L5519:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6011
.L5604:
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
	jne .L5419
	jra .L5930
.L5520:
	cmp.l -468(%a5),%d6
	jcc .L5448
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
	jra .L5950
.L6011:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5604
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6013:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5523:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6012
.L5554:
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
.L6030:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5524:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.w %d0
	jne .L5553
	moveq #1,%d0
.L5553:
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
	jne .L5419
	jra .L5930
.L5522:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l %a2,%d1
	add.l #1776,%d1
	lea (896,%a2),%a0
.L5598:
	tst.l (%a0)
	jeq .L5599
	cmp.b 10(%a0),%d2
	jeq .L5942
.L5599:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5598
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
.L6021:
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L6012:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5554
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6013
.L6010:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5601
.L5525:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5596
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
	jne .L5419
	jra .L5930
.L5526:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5448
	cmp.l -468(%a5),%d0
	jcc .L5448
	move.b (%a6,%d6.l),%d1
	move.b (%a6,%d0.l),%d2
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5595
	move.b %d2,1680(%a2,%d0.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5511:
	clr.b 107(%a4)
	move.l %a2,%d0
	add.l #1776,%d0
	lea (896,%a2),%a0
.L5566:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5566
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5618:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -476(%a5),%a0
	jne .L5618
	move.w 2238(%a2),2240(%a2)
	move.b #1,2244(%a2)
	clr.w 2252(%a2)
	pea 1792.w
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	jra .L5947
.L5533:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5448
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
	jhi .L5590
	and.l #255,%d2
	move.l %d0,1776(%a2,%d2.l*4)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5529:
	addq.w #8,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5950
.L5530:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d2
	clr.l %d3
	move.b %d2,%d3
	move.l -480(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-456(%a5)
	cmp.l -468(%a5),%a0
	jcc .L5448
	move.b (%a6,%a0.l),%d4
	clr.l %d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -454(%a5),%d0
	move.l -404(%a5),%a0
	move.w %d0,(%a0)
	tst.b %d2
	jlt .L5591
	lea 2032(%a2,%d3.l),%a1
	move.l %a1,-460(%a5)
	move.b (%a1),%d5
	cmp.b #11,-452(%a5)
	jeq .L6014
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
	jls .L5626
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5627
	moveq #1,%d0
.L5627:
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
	jeq .L5629
	cmp.b -452(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-469(%a5)
.L5629:
	move.l %d2,2216(%a2)
	move.l %d3,2220(%a2)
	add.b -469(%a5),%d0
.L5625:
	move.b %d0,%d1
	addq.b #1,%d1
	move.l -460(%a5),%a0
	move.b %d1,(%a0)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -456(%a5),%d0
	cmp.l -468(%a5),%d0
	jcc .L5577
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5577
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
	jra .L6015
.L5531:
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
	jne .L6016
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5532:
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
	jne .L5547
	move.w %d4,%d3
.L5547:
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
	jra .L6015
.L6016:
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
	jra .L6015
.L5626:
	tst.b %d4
	jne .L5630
	moveq #1,%d4
.L5630:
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
	jra .L5625
.L6014:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5625
	move.b %d5,%d0
	jra .L5625
.L5527:
	cmp.l -468(%a5),%d6
	jcc .L5448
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
	jra .L6015
.L5528:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d1
	jhi .L5594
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
	jne .L5419
	jra .L5930
.L5537:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5448
	cmp.l -468(%a5),%d0
	jcc .L5448
	move.b (%a6,%d6.l),%d2
	move.b (%a6,%d0.l),%d1
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d2
	jhi .L5574
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L6017
	move.b %d1,44(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L5535:
	cmp.l -468(%a5),%d6
	jcc .L5448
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
	jne .L5942
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5942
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
	jra .L5947
.L5536:
	move.l -480(%a5),%d1
	addq.l #2,%d1
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d6
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%d1
	jcc .L5448
	move.b (%a6,%d1.l),%d5
	cmp.l -468(%a5),%d0
	jcc .L5448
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
	jcc .L5577
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5577
	move.b (%a6,%d0.l),%d1
	move.b (%a6,%a0.l),%d0
	cmp.b #7,%d6
	jhi .L5579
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
	jeq .L6018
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
	jeq .L5942
	move.l -464(%a5),%a6
	move.l %d3,900(%a6)
	move.b %d6,904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6019
.L5539:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	clr.l %d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-424(%a5)
	jeq .L5569
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6020
.L5569:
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
	jra .L6021
.L5510:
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
	jeq .L5453
	bfextu %d1{#16:#8},%d4
	cmp.l -460(%a5),%d4
	jcs .L5453
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jeq .L6022
	jra .L5453
.L6002:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5940
.L6000:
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
	jra .L5673
.L5744:
	clr.w %d0
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
	jra .L5948
.L5676:
	btst #0,%d0
	jeq .L5744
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
	jra .L5673
.L5665:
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
	jlt .L6023
.L5667:
	tst.l %d1
	jlt .L6024
	move.l %d1,%a0
.L5668:
	cmp.l %d0,%a0
	jls .L5669
	bfextu %d1{#0:#1},%d1
	move.b %d1,-469(%a5)
	jra .L5670
.L6023:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5667
.L6024:
	sub.l %d5,%a0
	jra .L5668
.L5669:
	tst.l %a6
	jlt .L5670
	move.b #3,-469(%a5)
	jra .L5670
.L5663:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5671
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-252(%a5)
	clr.l -248(%a5)
	move.l -252(%a5),%d0
	or.l -248(%a5),%d0
	jne .L5672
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
	jne .L5680
	jra .L5720
.L5534:
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L6025
	tst.b %d0
	jeq .L5942
	and.l #255,%d0
	lea 1744(%a2,%d0.l),%a0
	move.l %a0,-472(%a5)
	lea (1744,%a2),%a0
	clr.l %d1
.L5586:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L6026
	addq.l #1,%a0
	cmp.l -472(%a5),%a0
	jne .L5586
	move.b 107(%a4),%d2
	jra .L5941
.L6020:
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5569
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
	jne .L5419
	jra .L5930
.L5538:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5448
	move.b (%a6,%d6.l),%d2
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%a0
	jcc .L5448
	move.b (%a6,%a0.l),%d3
	cmp.b #2,-452(%a5)
	jeq .L6027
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
	jeq .L5573
.L5572:
	cmp.b #7,%d2
	jhi .L5619
	clr.l %d4
	move.b %d2,%d4
	move.l %d4,%d0
	lsl.l #3,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	cmp.b #-1,86(%a2,%d0.l)
	jeq .L5573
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
	jeq .L5942
	move.l -464(%a5),%a6
	move.l -172(%a5),900(%a6)
	move.b %d2,904(%a6)
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6028
.L6018:
	move.l %d3,46(%a0)
	move.l -456(%a5),50(%a0)
	clr.w 54(%a0)
	move.w %d1,56(%a0)
	move.w #2,58(%a0)
	move.b 107(%a4),%d2
	jra .L5941
.L6017:
	move.b %d1,71(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L6026:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L6029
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
	jra .L6030
.L5573:
	tst.b 2342(%a2)
	jne .L5942
	move.b #3,2342(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5419
	jra .L5930
.L6027:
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
	jra .L5572
.L5619:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5579:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6029:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5574:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5664:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5688:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5596:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5591:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5977:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5406:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5645:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5590:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5642:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5648:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5448:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5595:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6025:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5594:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5452:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6003:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5577:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5711:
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
.L6032:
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
	jeq .L6065
	move.b (%a5),2245(%a2)
	move.l %d3,2216(%a2)
	move.l %d4,2220(%a2)
	moveq #2,%d0
	cmp.l %d2,%d0
	jcc .L6034
	move.b 2(%a5),%d0
	jne .L6066
	moveq #6,%d1
	cmp.l %d2,%d1
	jcc .L6067
	move.b 6(%a5),%d4
	jne .L6051
	moveq #13,%d0
	cmp.l %d2,%d0
	jcc .L6040
.L6050:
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
.L6070:
	move.b 6(%a5),%d4
	jeq .L6050
.L6051:
	and.l #255,%d4
	lea (608,%a2),%a3
	clr.l %d3
	lea (34,%sp),%a6
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object,%a4
.L6048:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d3,%d0
	jeq .L6068
	addq.l #1,%d3
	move.b 55(%sp),1072(%a3)
	move.b 56(%sp),%d1
	and.b #1,%d1
	move.b %d1,(%a3)
	addq.l #1,%a3
	cmp.l %d4,%d3
	jne .L6048
	moveq #13,%d0
	cmp.l %d2,%d0
	jcs .L6050
	jra .L6040
.L6066:
	and.l #255,%d0
	subq.l #1,%d0
	moveq #63,%d1
	cmp.l %d0,%d1
	jcs .L6069
.L6039:
	moveq #19,%d1
	cmp.l %d2,%d1
	jcc .L6040
	clr.l %d1
	move.b 18(%a5),%d1
	lsl.l #8,%d1
	or.b 19(%a5),%d1
	move.l %d1,%a0
	cmp.l %d2,%d1
	jhi .L6045
	lea (1776,%a2),%a1
	and.l #65535,%d0
	lsl.l #2,%d0
	lea 1780(%a2,%d0.l),%a3
.L6044:
	move.l %d2,%d0
	sub.l %a0,%d0
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L6045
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
	jeq .L6070
.L6043:
	clr.l %d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	move.l %a1,%a0
	sub.l %a2,%a0
	lea -1776(%a0,%d0.l),%a0
	cmp.l %d2,%a0
	jls .L6044
.L6045:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6069:
	moveq #63,%d0
	jra .L6039
.L6068:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6040:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6067:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6034:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6065:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6072:
	move.l 830(%a2),%d0
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d1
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
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #12336,-(%sp)
.L6075:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.l 534(%a3),%a2
	moveq #24,%d2
	add.l 530(%a3),%d2
	clr.l %d0
	move.b 107(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	lea (20,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L6076
	tst.l 52(%a2)
	jeq .L6076
	cmp.b #-2,34(%a2)
	jeq .L6126
.L6076:
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a2
	add.l 530(%a2),%d0
	move.l %d0,-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L6127
.L6077:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L6078
	clr.l %d0
	move.b -25(%a5),%d0
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_51(%d0.l*8),%a0
	move.l (%a0),%a2
	move.l 4(%a0),%d2
	move.l 8(%a5),%a3
	moveq #-1,%d3
	move.l %d3,818(%a3)
	clr.l 814(%a3)
	move.w #2,%a1
	moveq #12,%d1
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_5,%a0
	clr.l %d0
.L6079:
	tst.l %d1
	jne .L6128
.L6082:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L6085
	move.w #1,%a1
	move.l %d2,%d1
	move.l %a2,%a0
	jeq .L6082
	jra .L6128
.L6078:
	move.l -24(%a5),%d2
	jeq .L6129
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
	move.l %d2,-14(%a5)
	move.l -30(%a5),-10(%a5)
	move.l -42(%a5),-(%sp)
	move.l -46(%a5),-(%sp)
	pea -16(%a5)
	move.l %a2,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (28,%sp),%sp
	tst.b %d0
	jne .L6130
.L6087:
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
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L6085:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#3084
	unlk %a5
	rts
.L6127:
	clr.l -(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L6077
.L6128:
	add.l %a0,%d1
.L6083:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L6084
	move.l 8(%a5),%a3
	move.b -1(%a0),734(%a3,%d0.l)
	move.l 814(%a3),%d0
	addq.l #1,%d0
	move.l %d0,814(%a3)
.L6084:
	cmp.l %d1,%a0
	jne .L6083
	jra .L6082
.L6129:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	moveq #12,%d1
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_5,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L6095:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6096
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6096:
	cmp.l %d1,%a0
	jne .L6095
.L6097:
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L6085
	move.w #1,%a1
	add.l %a0,%d1
	jra .L6095
.L6130:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L6087
	moveq #3,%d3
	cmp.l -42(%a5),%d3
	jcc .L6088
	move.b 2245(%a2),%d0
	move.l -46(%a5),%a3
	cmp.b 3(%a3),%d0
	jcc .L6087
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L6090
	move.l -46(%a5),%a3
	cmp.b 5(%a3),%d0
	jcs .L6092
	cmp.b #-1,%d0
	jne .L6087
.L6092:
	move.b 2251(%a2),%d2
	cmp.b #-1,%d0
	jeq .L6093
	move.l #512,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6093:
	cmp.b #-1,%d2
	jeq .L6094
	move.l #256,%d3
	or.b %d2,%d3
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6094:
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
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_8,%a0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_8+7,%d1
	clr.l %d0
.L6099:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6100
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6100:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6099
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#3084
	unlk %a5
	rts
.L6126:
	move.l %d2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	move.w -16(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a2
	add.l 530(%a2),%d0
	move.l %d0,-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs9kgpBBzXmUg_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jne .L6077
	jra .L6127
.L6090:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6088:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6132:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	move.w .L6135(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L6135:
	.word .L6143-.L6135
	.word .L6142-.L6135
	.word .L6141-.L6135
	.word .L6140-.L6135
	.word .L6139-.L6135
	.word .L6138-.L6135
	.word .L6137-.L6135
	.word .L6136-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
	.word .L6131-.L6135
.L6142:
	btst #0,185(%a2)
	jeq .L6154
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6134:
.L6131:
	move.l (%sp)+,%a2
	rts
.L6136:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
.L6143:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin
.L6141:
	btst #0,185(%a2)
	jeq .L6155
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save
.L6140:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4load
.L6139:
	move.b 837(%a2),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	moveq #2,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
.L6138:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
.L6137:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
.L6154:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6131
.L6155:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-216
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.w 14(%a5),-182(%a5)
.L6157:
	moveq #3,%d0
	cmp.l 2328(%a4),%d0
	jcc .L6158
	move.l 2324(%a4),%a0
	move.b 3(%a0),%d0
	jeq .L6159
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
.L6161:
	move.w -182(%a5),%d2
	add.w %d2,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L6164
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -172(%a5),%d1
	jls .L6187
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L6164
	move.b #2,59(%a6)
.L6164:
	cmp.w #2,(%a6)
	jeq .L6191
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6262
.L6191:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jeq .L6263
.L6255:
.L6162:
	addq.l #1,-190(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -190(%a5),%d0
	jne .L6161
	pea g_anon_36683225439e53b7ed2c8edfda26a160_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6262:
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
	jne .L6264
	move.l #3840,-162(%a5)
	move.l #15360,%d2
.L6193:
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
	jle .L6194
	moveq #26,%d0
.L6194:
	muls.l %d2,%d0
	mulu.l #1374389535,%d1:%d0
	lsr.l #8,%d1
	muls.l -180(%a5),%d1
	move.l %d1,-210(%a5)
	move.w -38(%a5),%d0
	jeq .L6224
	move.w -32(%a5),%d1
	move.l -36(%a5),%d2
	add.l %d2,-210(%a5)
	move.w -46(%a5),%a1
	move.w -44(%a5),%d6
	move.w -42(%a5),-202(%a5)
	move.w -40(%a5),-200(%a5)
.L6199:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jhi .L6265
.L6222:
	sub.l %d2,-210(%a5)
	add.w -202(%a5),%a1
	move.w %a1,-14(%a5)
	add.w -200(%a5),%d6
	move.w %d6,-12(%a5)
	clr.w -38(%a5)
.L6224:
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6215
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
	jeq .L6198
	move.w -14(%a5),%d5
	move.w -12(%a5),%d7
	move.l %a2,-198(%a5)
	move.l %a6,-166(%a5)
.L6200:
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
	jne .L6228
	cmp.w %d7,%d6
	jne .L6228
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
.L6208:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L6208
	move.w %d3,-202(%a5)
	move.w %d4,-200(%a5)
	tst.l %d0
	jne .L6266
	clr.w -38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w %d3,-42(%a5)
	move.w %d4,-40(%a5)
.L6213:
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
	jhi .L6215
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
	jne .L6200
	move.l -166(%a5),%a6
.L6198:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6218
	move.b %d0,-3(%a5)
.L6218:
	move.w #2,-74(%a5)
.L6223:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6278:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jne .L6255
.L6263:
	move.l -170(%a5),%a4
.L6159:
	move.b 2250(%a4),%d5
	jeq .L6165
	and.l #255,%d5
	lea (682,%a4),%a2
	clr.l %d3
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -182(%a5),%d6
.L6166:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6267
	move.w %d6,%d1
.L6167:
	move.w (%a2),%d0
	jeq .L6183
.L6269:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L6184
	move.w %d0,%a0
.L6184:
	move.w %d0,%d2
	sub.w %a0,%d2
	move.w %d2,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6268
.L6185:
	tst.w %d2
	jeq .L6183
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6269
.L6183:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L6166
.L6165:
	move.l %a4,-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	clr.l %d2
	move.w -182(%a5),%d2
	lea (900,%a4),%a0
	move.l %a4,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L6168:
	cmp.b #1,5(%a0)
	jeq .L6270
.L6169:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6168
.L6272:
	move.w 2238(%a4),%d1
	move.w 2240(%a4),%a0
	cmp.w %a0,%d1
	jeq .L6178
	clr.l %d0
	move.w 2242(%a4),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6271
	cmp.w %a0,%d1
	jcc .L6173
.L6274:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6256
.L6175:
	move.w %a0,2238(%a4)
.L6178:
	btst #0,2244(%a4)
	jeq .L6179
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6180:
.L6187:
	add.w -182(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L6164
	cmp.w 56(%a6),%d1
	jcs .L6164
	move.b #2,59(%a6)
	jra .L6164
.L6268:
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6185
.L6270:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L6170
	clr.l %d0
	move.l %d0,(%a0)
.L6273:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6168
	jra .L6272
.L6170:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6273
.L6179:
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6264:
	clr.l %d2
	move.w %d0,%d2
	bfextu %d0{#16:#14},%d0
	move.l %d0,-162(%a5)
	jra .L6193
.L6173:
	cmp.w %d1,%d0
	jcc .L6175
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L6175
.L6256:
	move.w %d1,%a0
	move.w %a0,2238(%a4)
	jra .L6178
.L6271:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L6173
	jra .L6274
.L6228:
	tst.l %d3
	jlt .L6203
	tst.l %d4
	jlt .L6275
	cmp.l %d3,%d4
	jls .L6257
.L6205:
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
.L6280:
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
	jra .L6208
.L6275:
	move.l %a2,%d0
	sub.l -214(%a5),%d0
	cmp.l %d3,%d0
	jhi .L6205
.L6257:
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
	jra .L6208
.L6266:
	clr.l %d2
.L6212:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d2
	cmp.l %a0,%d1
	jcs .L6210
	add.l %d0,%d2
	sub.l %a0,%d1
.L6210:
	lsr.l #2,%d0
	jne .L6212
.L6211:
	move.w %d2,%d0
	move.w %d2,-38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w -202(%a5),-42(%a5)
	move.w -200(%a5),-40(%a5)
	tst.w %d2
	jeq .L6213
	move.l %a6,%a0
	move.l %a2,%d1
	move.l -198(%a5),%a2
	move.l -166(%a5),%a6
	cmp.b #1,-191(%a5)
	jls .L6276
	tst.l %d3
	jlt .L6277
.L6220:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
.L6282:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jls .L6222
.L6265:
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
	jra .L6278
.L6203:
	move.l %a6,%d0
	sub.l %a4,%d0
	tst.l %d4
	jlt .L6279
	cmp.l %d4,%d0
	jcs .L6205
.L6227:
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
	jra .L6208
.L6279:
	move.l %a2,%d1
	sub.l -214(%a5),%d1
	cmp.l %d0,%d1
	jls .L6227
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
	jra .L6280
.L6276:
	tst.l %d4
	jlt .L6281
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
.L6283:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
	jra .L6282
.L6277:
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
	jra .L6282
.L6281:
	move.l %d1,%d4
	sub.l -214(%a5),%d4
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
	jra .L6283
.L6215:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6267:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6158:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6285:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6287
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6288
	subq.w #2,%d0
	and.l #65535,%d0
	move.w .L6291(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6291:
	.word .L6295-.L6291
	.word .L6294-.L6291
	.word .L6293-.L6291
	.word .L6292-.L6291
	.word .L6290-.L6291
.L6290:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6321:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6498
.L6322:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6321
.L6287:
	clr.b %d0
.L6395:
.L6284:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6288:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6499
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6304:
	tst.l (%a2)
	jne .L6500
.L6305:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6304
	cmp.w #-1,-66(%a5)
	jeq .L6501
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6502
.L6338:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6341
.L6342:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6287
.L6340:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6287
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6287
.L6337:
	move.l %a3,%a2
	clr.l %d4
.L6343:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6344
	cmp.b #1,12(%a2)
	jeq .L6503
.L6344:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6343
	cmp.b #7,%d2
	jhi .L6504
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d0.l*2)
	tst.b -52(%a5)
	jne .L6347
	st -60(%a5)
.L6347:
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
.L6348:
	tst.l (%a3)
	jeq .L6505
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6348
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6287
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6284
.L6500:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6305
	clr.b %d0
	jra .L6284
.L6292:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6301
	tst.b %d0
	jeq .L6506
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
.L6312:
	move.l 4(%a2),%a1
	tst.l %a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	clr.l %d0
.L6313:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6507
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6313
.L6317:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6312
	clr.b %d2
.L6315:
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6318:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6319
	tst.b %d2
	jne .L6356
.L6357:
	btst #0,10(%a3)
	jne .L6403
	cmp.l -68(%a5),%a2
	jeq .L6363
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6319
	addq.l #1,%a2
	jra .L6357
.L6293:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6287
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6508
	cmp.b %d3,%d0
	jls .L6287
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
	jne .L6509
.L6352:
	moveq #7,%d5
	cmp.l %d4,%d5
	jcs .L6353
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
	jne .L6355
	clr.l %d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6355:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6514:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6294:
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
	jra .L6304
.L6295:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6296:
	tst.l (%a2)
	jne .L6510
.L6302:
	lea (110,%a2),%a2
	cmp.l %a2,%d3
	jne .L6296
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	clr.l %d3
.L6332:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6331
	cmp.b #1,12(%a3)
	jeq .L6511
.L6331:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6332
	cmp.b #7,%d2
	jhi .L6512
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
	jhi .L6513
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6392:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6393
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L6394:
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
	jeq .L6287
.L6491:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6514
.L6510:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6302
	clr.b %d0
	jra .L6284
.L6498:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6322
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6323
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
.L6325:
	move.l (%a2),%a3
	tst.l %a3
	jne .L6515
.L6328:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6325
.L6323:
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
.L6365:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6369
	cmp.w #-20537,%d3
	jhi .L6369
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6371:
	cmp.w #2,(%a0)
	jeq .L6372
	cmp.w #5,%d4
	jls .L6372
	moveq #5,%d4
.L6372:
	cmp.b #2,59(%a0)
	jeq .L6374
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6374
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6374
	move.w %d1,%d4
.L6374:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6371
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6301
	tst.b %d1
	jne .L6516
	move.w #800,%a1
.L6384:
	lea (%a2,%a1.l),%a0
.L6379:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6380
	cmp.b #1,9(%a0)
	jeq .L6517
.L6380:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6379
.L6383:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6385
	move.w 2242(%a4),%d1
	jeq .L6385
	cmp.w %a1,%d0
	jls .L6386
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6387:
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
	jls .L6385
	move.w %a0,%d4
.L6385:
	tst.w %d4
	jne .L6391
	moveq #1,%d4
.L6391:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6365
.L6369:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6355
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6355
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6355
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6514
.L6511:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6331
.L6513:
	lsl.w #4,%d4
	jra .L6392
.L6358:
	cmp.l (%a0),%d1
	jne .L6361
	move.w %a1,%d5
	tst.b %d5
	jne .L6518
.L6361:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6358
	cmp.l -68(%a5),%a2
	jeq .L6363
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6319
.L6364:
	move.l %a2,%d4
	move.l %d0,%a2
.L6356:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	clr.l %d0
	jra .L6358
.L6518:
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
	jeq .L6403
	move.l %a0,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6403
	cmp.l -68(%a5),%a2
	jeq .L6363
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6364
.L6319:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6502:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6338
.L6339:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6287
	cmp.w #-1,-44(%a5)
	jne .L6519
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	clr.l %d4
	jra .L6343
.L6341:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6342
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6287
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6340
.L6506:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6284
.L6503:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6344
.L6515:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6328
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6520
	jcc .L6328
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6521:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6325
	jra .L6323
.L6517:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6381
	moveq #50,%d1
.L6381:
	cmp.w %d4,%d1
	jcc .L6382
	move.w %d1,%d4
.L6382:
	cmp.w #1680,%a1
	jeq .L6383
	lea (%a2,%a1.l),%a0
	jra .L6379
.L6516:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6377:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6378
	move.w %a1,%d4
.L6378:
	cmp.l %a0,%d1
	jne .L6377
	move.w #800,%a1
	jra .L6384
.L6509:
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
	jra .L6352
.L6507:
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
	jeq .L6315
	move.l %a0,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6317
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6318
.L6363:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6287
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6514
.L6403:
	move.l %d4,%d0
	move.l %a2,%d4
.L6359:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6318
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6514
.L6501:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6287
	move.l %a3,%a2
	clr.l %d4
	jra .L6343
.L6393:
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
	jne .L6491
	jra .L6287
.L6499:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6304
.L6505:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6287
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6514
.L6386:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6387
.L6520:
	cmp.b -64(%a5),%d0
	jcc .L6328
	move.b %d0,-64(%a5)
	jra .L6521
.L6519:
	move.w -44(%a5),-66(%a5)
	jra .L6340
.L6504:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6508:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6353:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6301:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6512:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6523:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6524
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6529
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6529:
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
.L6526:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6524:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6531:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5order
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d6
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
	jeq .L6532
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6532:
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
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6537:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6745
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6746
.L6543:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6555
	cmp.b #2,%d1
	jne .L6747
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6748
	tst.b %d0
	jeq .L6577
	cmp.b #1,%d0
	jne .L6749
	cmp.b #68,%d1
	jhi .L6581
	cmp.b #66,%d1
	jhi .L6564
	cmp.b #55,%d1
	jeq .L6583
	cmp.b #64,%d1
	jne .L6536
.L6564:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6669
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row
.L6746:
	tst.b %d0
	jne .L6545
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6554
	tst.b %d1
	jeq .L6543
.L6545:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6536:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6745:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6536
	cmp.b #2,%d0
	jne .L6750
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6751
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6536
.L6547:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6552
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6536
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6747:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	moveq #24,%d1
	lsr.l %d1,%d0
	jne .L6559
	cmp.w #179,-38(%a5)
	jgt .L6559
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6564
	cmp.b #7,%d0
	jeq .L6565
	tst.b %d0
	jne .L6715
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6536
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6536
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6554
	tst.b %d0
	jne .L6641
	btst #0,184(%a2)
	jne .L6752
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6753
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6754
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6654:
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
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6769:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6750:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6536
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),%a0
	bfextu %d0{#8:#8},%d1
	add.l %a0,%d1
	move.l %d1,-34(%a5)
	move.l %a0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6661
	moveq #39,%d0
	cmp.l -34(%a5),%d0
	jcs .L6550
	move.w -32(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
	add.b #76,%d0
	jra .L6547
.L6555:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6715
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6573
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6573
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6658
	cmp.w #-1,%d0
	jeq .L6658
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6573:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6542:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6715:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6718
.L6662:
	moveq #7,%d0
.L6575:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6757:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6559:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6568
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6569
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6570
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6755
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6756
	tst.b %d0
	jeq .L6604
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6658
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6554
	tst.b %d0
	jeq .L6536
.L6658:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play9next_line
.L6756:
	tst.b %d0
	jne .L6662
.L6718:
	move.l -42(%a5),%a2
.L6735:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6757
.L6749:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6536
	and.l #255,%d1
	move.w .L6585(%pc,%d1.l*2),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6585:
	.word .L6583-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6584-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6584-.L6585
	.word .L6584-.L6585
	.word .L6586-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6536-.L6585
	.word .L6584-.L6585
.L6569:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6616
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6554
	tst.b %d0
	jne .L6616
	btst #0,184(%a2)
	jne .L6658
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	clr.l %d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6554
	cmp.l %d0,%d1
	jls .L6536
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6565:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5begin
.L6581:
	cmp.b #95,%d1
	jne .L6536
.L6582:
.L6584:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6735
.L6740:
	moveq #7,%d0
	jra .L6575
.L6583:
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
	jra f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow
.L6586:
	cmp.b #7,%d0
	jeq .L6536
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6740
	jra .L6735
.L6751:
	clr.b %d0
	jra .L6547
.L6577:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6536
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6587
	and.l #255,%d0
	move.w .L6589(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6589:
	.word .L6595-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6594-.L6589
	.word .L6587-.L6589
	.word .L6658-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6658-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6592-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6591-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6590-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6587-.L6589
	.word .L6588-.L6589
.L6587:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6536
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6554
	tst.b %d0
	jne .L6605
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play11choose_verb
.L6588:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
.L6590:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4load
.L6591:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4save
.L6592:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6758
.L6597:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6603
	btst #0,500(%a2)
	jeq .L6604
.L6603:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6593:
.L6600:
.L6758:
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
	jeq .L6597
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6604:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6594:
	move.l -42(%a5),%a2
	move.b 837(%a2),%d2
	and.b #1,%d2
	move.b %d2,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	tst.b %d2
	jeq .L6663
	lea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_15_llvm_5884253546991895743,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
.L6601:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6602
	move.l -42(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6602:
	cmp.l %d1,%a0
	jne .L6601
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6595:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6748:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
.L6669:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row
.L6755:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6658
	tst.b 838(%a2)
	jne .L6658
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6554
	tst.b %d2
	jne .L6658
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6759
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play11choose_verb
.L6570:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6666
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6550
	move.w -26(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
.L6608:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6760
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6619
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6761
.L6626:
	cmp.w #3,%d1
	jgt .L6619
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6762
.L6627:
	cmp.w #3,%d1
	jgt .L6619
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6761:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6626
.L6762:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6627
.L6568:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6614
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6554
	tst.b %d0
	jne .L6614
	btst #0,184(%a2)
	jne .L6658
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6629
	moveq #16,%d0
.L6629:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6614:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6668
	clr.l %d0
.L6631:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6631
.L6630:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6763:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6616:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3end_llvm_5884253546991895743
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6536
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6763
.L6661:
	moveq #75,%d0
.L6549:
	jra .L6547
.L6760:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6620:
	cmp.b (%a0),%d0
	jeq .L6764
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6620
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6668:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6763
.L6619:
	cmp.b #-1,%d0
	jeq .L6536
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6731:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6770:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6666:
	st %d0
	jra .L6608
.L6641:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6536
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6536
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6765
.L6644:
	cmp.w #3,%d0
	jgt .L6536
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6766
.L6645:
	cmp.w #3,%d0
	jgt .L6536
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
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
.L6765:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6644
.L6766:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6645
.L6764:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6759:
	subq.l #2,%d0
	jne .L6536
	cmp.w #-1,-32(%a5)
	jeq .L6536
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6767
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6768
.L6635:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6768:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6636
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6635
.L6636:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6663:
	lea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_16_llvm_5884253546991895743,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
	jra .L6601
.L6752:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6536
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6647:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6648
.L6651:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6536
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6651
.L6648:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6651
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_d12fdf528c26742e781a5f49e28bfe27_22,%a0
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_22+19,%d1
	clr.l %d0
.L6655:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6656
	move.l -42(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6656:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6655
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6754:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6769
.L6605:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6731
.L6753:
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
	jra .L6770
.L6767:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6554:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6552:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6550:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5press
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
	link.w %a5,#-3572
	movem.l #16186,-(%sp)
.L6772:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6773:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6773
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849,%a0
	clr.l %d1
.L6774:
	move.w %d1,-3496(%a5)
	move.w -3496(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6774
	moveq #4,%d4
	move.l %d4,-3450(%a5)
	move.l %a5,%d0
	add.l #-3450,%d0
	lea g_anon_1f49ad2485b713d6666c69e87817fa99_6,%a1
	clr.l %d0
	move.l -3450(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d5
	move.l %d5,-3454(%a5)
	move.l %a5,%d0
	add.l #-3454,%d0
	move.l #131074,%d1
	move.l -3454(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d2
	moveq #4,%d6
	move.l %d6,-3458(%a5)
	move.l %a5,%d0
	add.l #-3458,%d0
	move.l -3458(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6775
.L6776:
	cmp.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6777
	cmp.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6775
.L6777:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6775
	move.l %d0,%a0
	jra .L6776
.L6775:
	move.l %d2,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3518(%a5)
	btst #1,15(%a1)
	jne .L6778
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6779
.L6780:
	tst.l %a1
	jne .L6783
	move.l %a0,%a1
.L6781:
.L6782:
	move.l (%a0),%a0
	tst.l %a0
	jeq .L6779
.L6783:
	move.l 4(%a0),%d5
	cmp.l 4(%a1),%d5
	jls .L6782
	move.l %a0,%a1
	jra .L6782
.L6779:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L7056
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3522(%a5)
	moveq #4,%d3
	move.l %d3,-3462(%a5)
	move.l %a5,%d0
	add.l #-3462,%d0
	move.l %d5,%d0
	move.l -3462(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jeq .L6778
.L6785:
	and.w #65528,%d2
	tst.l -3522(%a5)
	jeq .L6786
	add.l #-12288,%d2
	move.l %d2,-3518(%a5)
.L6786:
	moveq #4,%d1
	move.l %d1,-3466(%a5)
	move.l %a5,%d0
	add.l #-3466,%d0
	move.l -3518(%a5),%d0
	moveq #2,%d1
	move.l -3466(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3526(%a5)
	tst.l -3522(%a5)
	jne .L6787
	moveq #4,%d0
	move.l %d0,-3470(%a5)
	move.l %a5,%d0
	add.l #-3470,%d0
	moveq #2,%d1
	swap %d1
	move.l -3470(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	and.w #65528,%d0
	cmp.l #12288,%d0
	jcs .L7057
	add.l #-12288,%d0
	move.l %d0,-3522(%a5)
	moveq #4,%d7
	move.l %d7,-3474(%a5)
	move.l %a5,%d0
	add.l #-3474,%d0
	move.l -3522(%a5),%d0
	clr.l %d1
	move.l -3474(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
.L6787:
	moveq #4,%d3
	move.l %d3,-3478(%a5)
	move.l %a5,%d0
	add.l #-3478,%d0
	moveq #5,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time6SERVER,%a1
	move.l -3478(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0
	moveq #4,%d4
	move.l %d4,-3486(%a5)
	move.l %a5,%d0
	add.l #-3486,%d0
	moveq #-1,%d0
	move.l -3486(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT+15
	moveq #4,%d5
	move.l %d5,-3490(%a5)
	move.l %a5,%d0
	add.l #-3490,%d0
	sub.l %a1,%a1
	move.l -3490(%a5),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT+16
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT+24,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT+20
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT+20,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT+28
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST+14
	moveq #4,%d6
	move.l %d6,-3494(%a5)
	move.l %a5,%d0
	add.l #-3494,%d0
	lea g_anon_1f49ad2485b713d6666c69e87817fa99_9,%a0
	clr.l %d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST,%a1
	clr.l %d1
	move.l -3494(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6789
	move.w #9,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST+28
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7HANDLER,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST+40
	moveq #4,%d2
	move.l %d2,-3482(%a5)
	move.l %a5,%d0
	add.l #-3482,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST,%a1
	move.l -3482(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6789:
	tst.l -3526(%a5)
	jeq .L6927
	move.l -3526(%a5),-3334(%a5)
	move.l -3518(%a5),-3330(%a5)
	move.l %a4,-3322(%a5)
	move.l -3522(%a5),-3318(%a5)
	clr.l -3314(%a5)
	move.l 8(%a5),-3310(%a5)
	clr.l -3306(%a5)
	clr.w -3302(%a5)
	cmp.l #12287,-3518(%a5)
	jls .L6927
	move.l -3526(%a5),%d2
	add.l #6144,%d2
	move.l %d2,-3508(%a5)
	move.l #12288,-3326(%a5)
	pea 2.w
	move.l -3526(%a5),-(%sp)
	pea 4.w
	pea -3310(%a5)
	jsr f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jne .L6927
	cmp.l #1023,-3522(%a5)
	jls .L6927
	move.l #1024,-3314(%a5)
	tst.l %a4
	jeq .L6927
	pea 1024.w
	move.l -3526(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr memcpy
	clr.l %d0
	move.b (%a4),%d0
	moveq #24,%d5
	lsl.l %d5,%d0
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
	jne .L6927
	clr.l %d0
	move.b 4(%a4),%d0
	lsl.l #8,%d0
	or.b 5(%a4),%d0
	cmp.w #3,%d0
	jne .L6927
	cmp.b #63,9(%a4)
	jhi .L6927
	move.b 7(%a4),-3513(%a5)
	pea -3310(%a5)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes
	move.l %d0,-3504(%a5)
	lea (-840,%a5),%a0
	move.l %a0,-3530(%a5)
	move.l %a0,-3554(%a5)
	lea (63,%a0),%a1
	move.l %a1,-3534(%a5)
	addq.l #4,%sp
	clr.l -3566(%a5)
	clr.l -3562(%a5)
	move.l #-3238,%d2
	add.l %a5,%d2
	move.l %d2,-3558(%a5)
.L6791:
	move.l -3562(%a5),%d3
	clr.l %d4
	move.b 9(%a4),%d4
	cmp.l %d4,%d3
	jcc .L6792
	move.l %d3,%d4
.L6792:
	tst.l %d4
	jne .L7058
.L6795:
	move.l -3554(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3554(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3562(%a5)
	move.l -3566(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3566(%a5)
	move.l -3534(%a5),%a0
	cmp.l -3554(%a5),%a0
	jne .L6791
.L7060:
	move.w #2,-1822(%a5)
	clr.b -1819(%a5)
	move.b #1,-1750(%a5)
	move.b -3513(%a5),-1749(%a5)
	move.l -3504(%a5),-1748(%a5)
	move.b #2,-1744(%a5)
	move.l %a4,-1738(%a5)
	move.l #1024,-1734(%a5)
	move.l -3526(%a5),-1730(%a5)
	move.l -3508(%a5),-1726(%a5)
	move.b -3513(%a5),-1722(%a5)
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
	move.l -3530(%a5),-(%sp)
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
	pea -3334(%a5)
	pea -1828(%a5)
	pea -3400(%a5)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4need,%a4
	jsr (%a4)
	move.l -3400(%a5),%d2
	lea (24,%sp),%sp
	jeq .L6927
	move.l -3396(%a5),%d6
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	pea -3334(%a5)
	pea -1828(%a5)
	pea -3408(%a5)
	jsr (%a4)
	move.l -3408(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L6927
	move.l -3330(%a5),%d4
	move.l -3326(%a5),%d3
	move.l %d4,%d0
	sub.l %d3,%d0
	cmp.l #14399,%d0
	jhi .L7059
.L6790:
.L6926:
.L6927:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6778:
	clr.l -3522(%a5)
	sub.l %a4,%a4
	jra .L6786
.L7058:
	clr.l %d6
	clr.l %d7
	clr.l %d2
	lea (-2318,%a5),%a0
	move.l %a0,-3542(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a3
	lea (-2584,%a5),%a1
	move.l %a1,-3546(%a5)
	lea (-3114,%a5),%a0
	move.l %a0,-3550(%a5)
	lea (-3182,%a5),%a2
	move.l %d4,-3538(%a5)
.L6794:
	move.l %d2,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -3542(%a5),-(%sp)
	jsr (%a3)
	move.b -2305(%a5),%d0
	move.w %d0,%a6
	move.l %d2,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -3546(%a5),-(%sp)
	jsr (%a3)
	move.w -2576(%a5),%d5
	lea (28,%sp),%sp
	move.l %d3,(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	pea -2850(%a5)
	jsr (%a3)
	move.b -2837(%a5),%d4
	move.l %d3,-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l -3550(%a5),-(%sp)
	jsr (%a3)
	lea (32,%sp),%sp
	cmp.w -3106(%a5),%d5
	jne .L6946
	move.w %a6,%d1
	cmp.b %d1,%d4
	jeq .L6933
.L6946:
	addq.l #1,%d2
	move.l %d6,%d5
	or.l -3566(%a5),%d5
	move.l %d5,-3246(%a5)
	move.l %d7,%d0
	or.l -3562(%a5),%d0
	move.l %d0,-3242(%a5)
	lea (-3246,%a5),%a0
	move.l %a0,-3570(%a5)
	lea (-1334,%a5),%a6
.L6797:
	addq.l #4,-3570(%a5)
	move.l -3570(%a5),%a1
	move.l -4(%a1),-(%sp)
	pea 1024.w
	move.l %a4,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a3)
	move.l (%a2),(%a6)
	move.l 4(%a2),4(%a6)
	move.l 8(%a2),8(%a6)
	move.l 12(%a2),12(%a6)
	lea (-1318,%a5),%a6
	lea (16,%sp),%sp
	move.l -3570(%a5),%a1
	cmp.l -3558(%a5),%a1
	jne .L6797
	moveq #1,%d0
	add.l #0,%d7
	addx.l %d0,%d6
	cmp.l -3538(%a5),%d2
	jne .L6794
	move.l -3554(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3554(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3562(%a5)
	move.l -3566(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3566(%a5)
	move.l -3534(%a5),%a0
	cmp.l -3554(%a5),%a0
	jne .L6791
	jra .L7060
.L6933:
	move.l %d2,%d3
	move.l -3554(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3554(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3562(%a5)
	move.l -3566(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3566(%a5)
	move.l -3534(%a5),%a0
	cmp.l -3554(%a5),%a0
	jne .L6791
	jra .L7060
.L7059:
	move.l -3334(%a5),%d5
	jeq .L6927
	move.l -3404(%a5),%d7
	move.l %d3,%d0
	add.l #14400,%d0
	move.l %d5,%a6
	add.l %d3,%a6
	move.l %a6,-3182(%a5)
	move.l #320,-3178(%a5)
	moveq #72,%d1
	move.l %d1,-3174(%a5)
	moveq #5,%d1
	move.l %d1,-3170(%a5)
	moveq #40,%d1
	move.l %d1,-3166(%a5)
	move.l %d4,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6927
	add.l %d5,%d0
	move.l %d0,-3566(%a5)
	move.l %d3,%a3
	lea (14984,%a3),%a3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.l #199,%d7
	jls .L7061
	sub.l %a3,%d4
	moveq #79,%d0
	cmp.l %d4,%d0
	jcc .L6927
	add.l #15064,%d3
	move.l %d3,-3326(%a5)
	add.l %d5,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 132(%a2),%d0
	move.b %d0,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_0
	move.b 133(%a2),%d0
	move.b %d0,g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_1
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
	lea (-3182,%a5),%a0
	move.l %a0,-3554(%a5)
	pea -3182(%a5)
	pea -3334(%a5)
	move.l %a5,%d4
	add.l #-2318,%d4
	move.l %d4,-(%sp)
	jsr f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-2301(%a5)
	jeq .L6927
	lea (-2584,%a5),%a1
	move.l %a1,-3512(%a5)
	pea 60.w
	move.l %d4,-(%sp)
	move.l %a1,-(%sp)
	jsr memcpy
	pea 72(%a3)
	move.l %a3,-(%sp)
	pea -3182(%a5)
	pea -3334(%a5)
	move.l %a5,%d5
	add.l #-3114,%d5
	move.l %d5,-(%sp)
	jsr f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-3097(%a5)
	jeq .L6927
	pea 60.w
	move.l %d5,-(%sp)
	pea -1274(%a5)
	jsr memcpy
	pea 60.w
	move.l -3512(%a5),-(%sp)
	pea -1334(%a5)
	jsr memcpy
	pea 120.w
	pea -1334(%a5)
	pea -792(%a5)
	jsr memcpy
	moveq #1,%d1
	move.l %d1,-832(%a5)
	move.l %a6,-828(%a5)
	move.l #320,-824(%a5)
	moveq #72,%d3
	move.l %d3,-820(%a5)
	moveq #5,%d0
	move.l %d0,-816(%a5)
	moveq #40,%d1
	move.l %d1,-812(%a5)
	move.l %d2,-840(%a5)
	move.l %d6,-836(%a5)
	move.l %a2,-804(%a5)
	move.l %d7,-800(%a5)
	move.l #128,-796(%a5)
	move.l -3566(%a5),-808(%a5)
	lea (36,%sp),%sp
	pea 98.w
	clr.l -(%sp)
	move.l -3530(%a5),%a0
	pea 168(%a0)
	jsr memset
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	sub.l %a1,%a1
	jsr -222(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -812(%a5),%d7
	move.l -816(%a5),%d3
	move.l %d7,%d1
	muls.l %d3,%d1
	move.l %d1,%a0
	lea (-40,%a0),%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (12,%sp),%sp
	tst.l %d3
	jeq .L6806
	move.l -828(%a5),%d2
	clr.l %d6
.L6805:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d7,%d2
	cmp.l %d3,%d6
	jne .L6805
.L6806:
	jsr (%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	move.l -3530(%a5),%a1
	pea 168(%a1)
	jsr memset
	move.l %a2,%d2
	addq.l #4,%d2
	move.l %d2,-3238(%a5)
	moveq #32,%d6
	move.l %d6,-3234(%a5)
	clr.l -3246(%a5)
	clr.l -3242(%a5)
	move.w #1,-3230(%a5)
	move.l %a5,%d7
	add.l #-3246,%d7
	move.l %d7,-(%sp)
	pea 1.w
	move.l -3530(%a5),%a0
	pea 48(%a0)
	lea f__RNvMs_NtCsbnNKuJ2XZo4_17amiga_bare_screen6copperINtB4_4ListNtCs1MRObbqTAFL_12amiga_screen6LayoutE7coloursBX_,%a2
	jsr (%a2)
	move.l %d2,-3238(%a5)
	moveq #32,%d0
	move.l %d0,-3234(%a5)
	clr.l -3246(%a5)
	clr.l -3242(%a5)
	move.w #1,-3230(%a5)
	move.l %d7,-(%sp)
	pea 1.w
	move.l -3530(%a5),%a0
	pea 108(%a0)
	jsr (%a2)
	lea (32,%sp),%sp
	move.l -3530(%a5),(%sp)
	jsr f__RNvMs0_Cs1MRObbqTAFL_12amiga_screenNtB5_6Screen4dark
	move.l -756(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCsbnNKuJ2XZo4_17amiga_bare_screen14vertical_blank,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0
	pea 266.w
	move.l -3530(%a5),-(%sp)
	pea -2850(%a5)
	jsr memcpy
	move.w -840(%a5),%a2
	move.b -575(%a5),%d3
	lea (16,%sp),%sp
	cmp.b #2,%d3
	jeq .L6927
	pea 263.w
	pea -2848(%a5)
	move.l %d5,-(%sp)
	jsr memcpy
	move.w -1828(%a5),%d2
	move.w -1826(%a5),%d6
	pea 490.w
	pea -1824(%a5)
	move.l %d4,-(%sp)
	jsr memcpy
	lea (24,%sp),%sp
	cmp.w #2,%d2
	jeq .L6927
	pea 490.w
	move.l %d4,-(%sp)
	pea -1330(%a5)
	jsr memcpy
	pea 263.w
	move.l %d5,-(%sp)
	pea -2582(%a5)
	jsr memcpy
	move.w %d2,-1334(%a5)
	move.w %d6,-1332(%a5)
	move.w %a2,-2584(%a5)
	move.b %d3,-2319(%a5)
	move.w #255,14676126
	moveq #4,%d3
	move.l %d3,-3182(%a5)
	move.l -3554(%a5),%d2
	move.l -3182(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	move.l -3530(%a5),%a0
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
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d1
	move.l %d1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d2
	move.l %d2,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	pea 152.w
	move.l %a0,-(%sp)
	pea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d3
	move.l %d3,-3246(%a5)
	move.l -3246(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1
	move.l -1244(%a5),%a2
	move.l -1240(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d2
	cmp.l %d4,%d2
	jcc .L6807
	move.b 9(%a2),%d5
	move.l -3330(%a5),-3558(%a5)
	move.l -3326(%a5),-3566(%a5)
	tst.b %d5
	jne .L7062
	clr.l %d0
	sub.l %a6,%a6
.L6808:
	move.l -3334(%a5),%d5
	move.l -3566(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3326(%a5)
	tst.l %d5
	jeq .L6815
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	pea -3392(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -3558(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jls .L6815
	move.l -3566(%a5),%d3
	add.l %d5,%d3
	bfextu %d3{#0:#8},%d0
	move.b %d0,-3563(%a5)
	move.l %d3,%d6
	and.l #16777215,%d6
	move.l -3392(%a5),-3558(%a5)
	move.l %d2,%d1
	add.l #5632,%d1
	move.l %d1,-3326(%a5)
	move.l %d7,%a2
	clr.l %d4
.L6816:
	pea 16.w
	pea .LC0
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d4
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d0
	cmp.l %d4,%d0
	jne .L6816
	pea 32.w
	clr.l -(%sp)
	move.l -3530(%a5),%a0
	pea 188(%a0)
	jsr memset
	pea 12.w
	clr.l -(%sp)
	move.l -3530(%a5),%a1
	pea 136(%a1)
	jsr memset
	pea 64.w
	move.l %d7,-(%sp)
	pea -3178(%a5)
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
	lea (-3334,%a5),%a0
	move.l %a0,-310(%a5)
	lea (-1334,%a5),%a1
	move.l %a1,-306(%a5)
	lea (-2584,%a5),%a0
	move.l %a0,-302(%a5)
	add.l %d2,%d5
	move.l %d5,-298(%a5)
	clr.w -294(%a5)
	move.w #5632,-292(%a5)
	move.l -3558(%a5),-290(%a5)
	move.b -3563(%a5),-262(%a5)
	clr.w %d6
	swap %d6
	move.b %d6,-261(%a5)
	move.w %d3,-260(%a5)
	move.l %a6,-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4GAME,-286(%a5)
	moveq #1,%d5
	move.l %d5,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d6
	move.l %d6,-274(%a5)
	clr.l -270(%a5)
	clr.w -840(%a5)
	lea (36,%sp),%sp
	pea 68.w
	pea -3182(%a5)
	pea -838(%a5)
	jsr memcpy
	clr.b -770(%a5)
	pea 64.w
	pea 255.w
	move.l -3530(%a5),%a0
	pea 72(%a0)
	jsr memset
	clr.b -692(%a5)
	pea 33.w
	clr.l -(%sp)
	move.l -3530(%a5),%a1
	pea 150(%a1)
	jsr memset
	clr.l -656(%a5)
	clr.w -620(%a5)
	move.w #2,-618(%a5)
	clr.l -246(%a5)
	clr.w -242(%a5)
	move.w #64,-2(%a5)
	clr.w -6(%a5)
	move.l #g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_d12fdf528c26742e781a5f49e28bfe27_17,-3360(%a5)
	moveq #35,%d1
	move.l %d1,-3356(%a5)
	clr.b -3352(%a5)
	lea (-3360,%a5),%a0
	move.l %a0,-3296(%a5)
	moveq #1,%d2
	move.l %d2,-3292(%a5)
	clr.w -3298(%a5)
	move.b #2,-3300(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3300,%d4
	lea f__RNvMs_NtCs1MRObbqTAFL_12amiga_screen5boardNtB6_6Screen5board,%a2
	move.l -3512(%a5),%d3
.L6817:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6817
	move.l %a5,%d3
	add.l #-3368,%d3
	move.l %a5,%d5
	add.l #-3376,%d5
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game,%a6
.L6818:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3334(%a5)
	pea -1334(%a5)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3368(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L7063
.L6819:
	move.l -3364(%a5),%d2
	move.l %a2,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	pea -3334(%a5)
	pea -1334(%a5)
	move.l %d5,-(%sp)
	jsr (%a4)
	move.l -3376(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7064
	move.l %d0,-274(%a5)
	move.l -3372(%a5),-270(%a5)
	tst.l %d2
	jeq .L7065
	clr.l %d2
	move.b (%a2),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1240(%a5),-(%sp)
	move.l -1244(%a5),-(%sp)
	lea (-3426,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	tst.w -3426(%a5)
	jeq .L6826
	pea 255.w
	move.l %d2,-(%sp)
	pea 1804.w
	pea -3334(%a5)
	pea -1334(%a5)
	move.l %d4,-(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4both,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.l -3300(%a5)
	jne .L6826
	move.b -3296(%a5),%d2
	move.b -3295(%a5),%d0
.L6820:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6827
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3334(%a5)
	pea -1334(%a5)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3368(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jne .L6819
.L7063:
	move.b -3364(%a5),%d2
	move.b -3363(%a5),%d0
	jra .L6820
.L7057:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3522(%a5)
	moveq #4,%d7
	move.l %d7,-3474(%a5)
	move.l %a5,%d0
	add.l #-3474,%d0
	move.l -3522(%a5),%d0
	clr.l %d1
	move.l -3474(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
	jra .L6787
.L7056:
	move.l #4096,%d0
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3522(%a5)
	moveq #4,%d3
	move.l %d3,-3462(%a5)
	move.l %a5,%d0
	add.l #-3462,%d0
	move.l %d5,%d0
	move.l -3462(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jne .L6785
	jra .L6778
.L7062:
	and.l #255,%d5
	clr.l %d2
	sub.l %a6,%a6
	move.l #f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,-3550(%a5)
	move.l %a5,%d6
	add.l #-3350,%d6
.L6810:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	move.l %d6,-(%sp)
	move.l -3550(%a5),%a0
	jsr (%a0)
	lea (16,%sp),%sp
	cmp.b #5,-3340(%a5)
	jne .L6811
	tst.b -3338(%a5)
	jeq .L7066
.L6811:
	cmp.l %d5,%d2
	jne .L6810
.L6814:
	move.l %a6,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -3558(%a5),%d1
	sub.l -3566(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6808
.L6815:
	clr.b %d2
.L6828:
	moveq #4,%d0
	move.l %d0,-3182(%a5)
	move.l -3554(%a5),%d5
	move.l -3182(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	move.l -3530(%a5),%a0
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
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d6
	move.l %d6,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d0
	move.l %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	lea (-840,%a5),%a0
	move.l %a0,-3530(%a5)
	pea 152.w
	move.l %a0,-(%sp)
	pea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3246(%a5)
	move.l -3246(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l -3530(%a5),-(%sp)
	jsr memset
	and.l #255,%d2
	clr.l %d1
	move.b g_switch_table_amiga_main_9(%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6897
	lsl.l #2,%d2
	move.l g_switch_table_amiga_main(%d2.l),%a0
	add.l %a0,%d1
	clr.l %d0
.L6900:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6901
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6901:
	cmp.l %d1,%a0
	jne .L6900
.L6897:
	move.l -760(%a5),%d0
	lea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_50,%a0
.L6902:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6903
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6903:
	cmp.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_50+6,%a0
	jne .L6902
	move.l -3518(%a5),-(%sp)
	move.l -3530(%a5),-(%sp)
	lea (f__RNvMNtCs9kgpBBzXmUg_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_51,%a0
.L6904:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6905
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6905:
	cmp.l #g_anon_e1c333fbab7628a8e7c3cfb74086b03d_51+8,%a0
	jne .L6904
	move.l -3522(%a5),-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L7067
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -2556(%a5),%d4
	move.l -2560(%a5),%d3
	move.l %d4,%d7
	muls.l %d3,%d7
	move.w %d7,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L6911
	move.l -2572(%a5),%d2
	clr.l %d5
.L6910:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6910
.L6911:
	jsr (%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	move.l -3512(%a5),%a1
	pea 168(%a1)
	jsr memset
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	move.l -2584(%a5),%a4
	move.l -2580(%a5),-3566(%a5)
	move.l %a2,-(%sp)
	move.l -3530(%a5),-(%sp)
	clr.l -(%sp)
	move.l -3566(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (32,%sp),%sp
	tst.l %d0
	jne .L7068
	moveq #4,%d2
.L6908:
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
	jeq .L6918
	move.l %d7,%d2
	add.l %d2,%d2
	add.l -2572(%a5),%d2
	or.w #768,%d6
	clr.l %d5
.L6917:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6917
.L6918:
	jsr (%a3)
	move.l -2552(%a5),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %a2,-(%sp)
	move.l -3530(%a5),-(%sp)
	pea 320.w
	pea 4.w
	clr.l -(%sp)
	move.l -3566(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L6914
	move.w %d1,%d5
.L6914:
	move.l -2564(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6915
	moveq #14,%d0
.L6915:
	move.w %d0,%a2
	tst.w %d5
	jle .L6922
	cmp.w #2,%d1
	jle .L6922
	move.l -2572(%a5),%a4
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
	jeq .L6922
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
.L6923:
	move.l %d7,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d7
	subq.l #2,%d5
	jeq .L7069
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d4,%d6
	cmp.l %d3,%d7
	jne .L6923
.L6922:
	jsr (%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
.L6921:
	move.l (%a2),%d1
.L6925:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6925
	move.l (%a2),%d1
	jra .L6925
.L7069:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %a2,14676056
	add.l %d4,%d6
	cmp.l %d3,%d7
	jne .L6923
	jra .L6922
.L7068:
	cmp.l #316,%d0
	jls .L6912
	move.l #316,%d0
.L6912:
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6908
.L7066:
	move.l -3346(%a5),%d0
	mulu.l #2443359173,%d3:%d0
	moveq #9,%d0
	lsr.l %d0,%d3
	lsl.l #3,%d3
	pea 1.w
	clr.l %d0
	move.b -3339(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	lea (-3420,%a5),%a0
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs9kgpBBzXmUg_10amiga_game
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
	tst.w -3420(%a5)
	jne .L7070
	clr.l %d0
.L6812:
	move.l %d0,%a1
	lea 90800(%a1,%d1.l),%a0
	cmp.l %a6,%a0
	jls .L6811
	move.l %a0,%a6
	jra .L6811
.L7070:
	move.l %d0,%d3
	add.l %d3,%d3
	add.l %d0,%d3
	move.l %d3,%d0
	lsl.l #4,%d0
	sub.l %d3,%d0
	lsl.l #8,%d0
	jra .L6812
.L7064:
	move.b -3372(%a5),%d2
	move.b -3371(%a5),%d0
	jra .L6820
.L6827:
	cmp.b #-1,%d2
	jne .L6828
.L6826:
	moveq #2,%d0
	cmp.l -2544(%a5),%d0
	jcc .L7071
	move.l -2548(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L7072
.L6830:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6828
	move.l -306(%a5),%a2
	moveq #24,%d2
	add.l -310(%a5),%d2
	clr.l %d0
	move.b 107(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,6(%a2)
	jeq .L7049
	tst.l 52(%a2)
	jeq .L7049
	cmp.b #-2,34(%a2)
	jeq .L7036
.L7049:
	move.l %a5,%d2
	add.l #-3360,%d2
.L6841:
	move.b #1,366(%a2)
	moveq #24,%d0
	add.l -310(%a5),%d0
	move.l %d0,-(%sp)
	pea -298(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game
	lea (12,%sp),%sp
	tst.l -3358(%a5)
	sne %d0
	neg.b %d0
	move.b -3360(%a5),%d1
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
	jsr f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press,-3566(%a5)
	move.l -3530(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3558(%a5)
	lea (-3442,%a5),%a1
	move.l %a1,-3550(%a5)
	lea (-3446,%a5),%a0
	move.l %a0,-3546(%a5)
	move.l -3530(%a5),%a4
.L6842:
	pea -3432(%a5)
	move.l -3566(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-3432(%a5)
	jne .L6843
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6845
	move.l (%a2),%d3
	move.l -18(%a5),%d4
	move.l %d3,%d2
	sub.l %d4,%d2
	moveq #10,%d0
	cmp.l %d2,%d0
	jcc .L6847
	moveq #10,%d2
.L6847:
	move.l %d3,-18(%a5)
	cmp.l %d3,%d4
	jne .L6936
.L6856:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6849
	and.b #1,%d0
.L6850:
	jeq .L6861
.L6994:
	move.b -2(%a5),%d0
.L6860:
	tst.b %d0
	jne .L6861
	move.l %d3,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L7073
.L6861:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6862
	and.w #255,%d0
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+224
.L6862:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6863
	tst.b %d0
	jne .L7074
.L6864:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jeq .L6870
	move.w -838(%a5),%d6
	sub.l %a0,%a0
.L6869:
	cmp.w #2,-618(%a5)
	jeq .L6939
	move.l -488(%a5),%a1
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L7075
	clr.l %d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	cmp.l #319,%d0
	jls .L7076
.L6871:
	cmp.w #159,%d6
	jle .L6940
	and.l #65535,%d6
	move.l %d6,%a1
	lea (-160,%a1),%a1
	add.l #-320,%d0
	cmp.l %d0,%a1
	jcc .L6874
	move.l %a1,%d0
.L6874:
	lsl.l #8,%d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jne .L7077
.L6875:
	move.l %a1,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d5
	jne .L6878
	cmp.b #1,13(%a0)
	jne .L6878
	tst.b -2(%a5)
	jne .L6878
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	lea g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849(%d0.l*2),%a0
	move.w 152(%a0),%d0
	add.w %d2,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6878:
	move.l -306(%a5),%a0
	move.w -336(%a5),108(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6879
	or.b %d3,%d0
	jne .L6880
.L6881:
	btst #0,-656(%a5)
	jne .L6885
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6863
	tst.b %d2
	jne .L7078
	move.b -2(%a5),%d2
	jne .L6894
	clr.l %d3
.L6928:
	move.b -208(%a5),%d0
	cmp.b #16,%d0
	jhi .L6863
	add.l %d3,%d3
	cmp.b %d2,%d0
	jeq .L7079
.L6890:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -3558(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6893
.L6896:
	move.l (%a2),%a0
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6894:
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6842
.L7072:
	pea 8.w
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3438,%d2
	move.l #f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press,-3566(%a5)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle,%a6
.L6831:
	move.l %d2,-(%sp)
	move.l -3566(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-3438(%a5)
	jne .L6832
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L7080
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	jra .L6831
.L6832:
	move.l %d2,-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6831
.L7080:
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
	add.l #-3384,%d6
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3384(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7081
.L6837:
	move.l %d0,-274(%a5)
	move.l -3380(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+252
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
	jra .L6830
.L7081:
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4wait,%a2
.L6836:
	move.b -3380(%a5),%d0
	cmp.b #1,%d0
	jls .L7082
	clr.l %d1
	move.b -3379(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	move.l -3384(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6836
	move.l %d0,-274(%a5)
	move.l -3380(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+252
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
	jra .L6830
.L7036:
	move.l %d2,-(%sp)
	move.l %a5,%d2
	add.l #-3360,%d2
	move.l %d2,%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	move.w -3360(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,366(%a2)
	moveq #24,%d0
	add.l -310(%a5),%d0
	move.l %d0,-(%sp)
	pea -298(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs9kgpBBzXmUg_10amiga_game
	lea (12,%sp),%sp
	tst.l -3358(%a5)
	sne %d0
	neg.b %d0
	move.b -3360(%a5),%d1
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
	jsr f__RINvNtCs9kgpBBzXmUg_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press,-3566(%a5)
	move.l -3530(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3558(%a5)
	lea (-3442,%a5),%a1
	move.l %a1,-3550(%a5)
	lea (-3446,%a5),%a0
	move.l %a0,-3546(%a5)
	move.l -3530(%a5),%a4
	jra .L6842
.L7082:
	clr.l %d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6828
	jra .L6830
.L6936:
	clr.l %d5
	move.b -655(%a5),%d6
	and.b #1,%d6
.L6848:
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jeq .L6937
.L7084:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6938
.L7085:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L7083
.L6853:
	cmp.l %d2,%d5
	jcc .L6856
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jne .L7084
.L6937:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L7085
.L6938:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6853
.L7083:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6845
	btst #0,%d0
	jne .L6856
	cmp.l %d2,%d5
	jcc .L6856
	move.b -655(%a5),%d6
	and.b #1,%d6
	jra .L6848
.L7074:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a1
	move.b -653(%a5),%d0
	lea (6,%a4),%a0
.L6866:
	cmp.b 12(%a0),%d0
	jeq .L7086
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L6866
	jra .L6864
.L6843:
	pea -3432(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6842
.L6939:
	move.l #320,%d0
	jra .L6871
.L6870:
	move.w -242(%a5),%d6
	add.w #160,%d6
	sub.l %a0,%a0
	moveq #1,%d5
	jra .L6869
.L6849:
	move.b %d0,%d5
	and.b #1,%d5
	move.l %a4,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6861
	tst.b %d5
	jne .L6994
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6860
.L7077:
	tst.w %d1
	jne .L6941
	moveq #22,%d4
	clr.l %d3
.L6877:
	addq.l #1,%d3
	move.l %d0,%d1
	sub.l %a1,%d1
	muls.l %d4,%d1
	asr.l #8,%d1
	add.l %d1,%a1
	cmp.l %d2,%d3
	jne .L6877
	move.l %a1,-246(%a5)
	jra .L6875
.L6885:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6894
	move.b -658(%a5),%d2
	clr.l %d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6928
.L6863:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6879:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6881
.L6880:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L7087
	clr.l %d2
	clr.b %d3
.L6883:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3442(%a5)
	move.l -3550(%a5),%d5
	move.l -3442(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8
	move.l -3500(%a5),g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3446(%a5)
	move.l -3546(%a5),%d2
	move.l -3446(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6881
.L6940:
	clr.l %d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jeq .L6875
	jra .L7077
.L6941:
	moveq #11,%d4
	clr.l %d3
	jra .L6877
.L7087:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3414,%a5),%a0
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4find_llvm_17885846601119351849
	lea (16,%sp),%sp
	btst #0,-3413(%a5)
	jeq .L6881
	move.l -3412(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store5bytes_llvm_17885846601119351849
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6881
	move.l %d1,-3500(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d3
	move.l %d3,-3442(%a5)
	move.l -3550(%a5),%d5
	move.l -3442(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8
	move.l -3500(%a5),g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d4
	move.l %d4,-3446(%a5)
	move.l -3546(%a5),%d2
	move.l -3446(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6881
.L7078:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6894
	clr.l %d3
	move.b %d2,%d3
	jra .L6928
.L7079:
	tst.l %d3
	jeq .L6894
	lea (150,%a4),%a0
	clr.l %d0
.L6891:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6890
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6891
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs9kgpBBzXmUg_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6842
.L6893:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a0
	move.l %a0,-3542(%a5)
	clr.b %d4
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,%a6
.L6895:
	addq.l #2,-3542(%a5)
	move.l -302(%a5),%d5
	move.l -3542(%a5),%a1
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
	cmp.l -3542(%a5),%d3
	jeq .L6896
	addq.l #2,-3542(%a5)
	move.l -302(%a5),%d5
	move.l -3542(%a5),%a1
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
	cmp.l -3542(%a5),%d3
	jne .L6895
	jra .L6896
.L7073:
	move.b #7,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),-3542(%a5)
	move.l -3542(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
	move.l -302(%a5),%d5
	move.l %d5,%d6
	addq.l #4,%d6
	pea 200.w
	pea 11.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_30_llvm_5884253546991895743
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l -3542(%a5),-(%sp)
	lea f__RNvMNtCs9kgpBBzXmUg_10amiga_game4rowsNtB2_4Rows3add,%a6
	jsr (%a6)
	pea 207.w
	pea 15.w
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_11_llvm_5884253546991895743
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l -3542(%a5),-(%sp)
	jsr (%a6)
	lea (48,%sp),%sp
	jra .L6861
.L6845:
	move.b %d1,%d2
	jra .L6828
.L7086:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jne .L6868
	move.w 4(%a0),%d6
	jra .L6869
.L6868:
	move.w -838(%a5),%d6
	clr.b %d5
	jra .L6869
.L7076:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L7075:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7065:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7067:
	pea g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6807:
	pea g_anon_be884acf35dfe641d931bbd3279c4220_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7071:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7061:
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
.L7089:
	tst.l %a5
	jeq .L7088
.L7091:
	cmp.b #1,4(%a5)
	jeq .L7100
.L7092:
	move.l (%a5),%a5
	tst.l %a5
	jne .L7091
.L7088:
	movem.l (%sp)+,#24588
	addq.l #8,%sp
	rts
.L7100:
	tst.b 7(%a5)
	jmi .L7092
	btst #1,8(%a5)
	jne .L7092
	moveq #4,%d1
	move.l %d1,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7093
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d1
	move.l %d1,%a6
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES(%d1.l*4),%a6
	move.l %d2,(%a6)
	move.b %d0,(%a1)
.L7093:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	tst.l %a5
	jne .L7091
	jra .L7088
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12336,-(%sp)
.L7102:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a1
	move.l %d0,%d2
	sub.l %d1,%d2
	extb.l %d2
	lea (%a1,%d2.l),%a0
	tst.l %a0
	jlt .L7120
	cmp.w #319,%a0
	jls .L7104
	move.w #319,%a0
.L7104:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	extb.l %d0
	add.l %d2,%d0
	jmi .L7121
	cmp.l #255,%d0
	jls .L7106
	moveq #0,%d0
	not.b %d0
.L7106:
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
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L7108
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,16(%sp)
	cmp.b 16(%sp),%d0
	jeq .L7108
	and.l #255,%d1
	move.l %d1,%a3
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES(%d1.l*4),%a3
	move.l %d3,(%a3)
	move.b %d0,(%a2)
.L7108:
	move.w %a1,%d0
	and.b %d0,%d2
	jeq .L7111
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7111
	and.l #255,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES(%d1.l*4),%a2
	move.l %a0,(%a2)
	move.b %d0,(%a1)
.L7111:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L7113
	jsr f__RNvCsbnNKuJ2XZo4_17amiga_bare_screen14vertical_blank
.L7113:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L7101
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	jra f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L7114:
.L7101:
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	rts
.L7121:
	clr.l %d0
	jra .L7106
.L7120:
	sub.l %a0,%a0
	jra .L7104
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
.L7123:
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
.L7126:
	btst #5,%d0
	jne .L7127
	tst.l %d0
	jne .L7134
	move.l %d1,%d0
	move.l %a0,%d1
.L7128:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7127:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	clr.l %d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7134:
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
.L7136:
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
.L7139:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L7145
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jlt .L7146
.L7141:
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
	jmi .L7147
.L7138:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7147:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7146:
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
	jpl .L7138
	jra .L7147
.L7145:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jge .L7141
	jra .L7146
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
.L7149:
	btst #5,%d0
	jne .L7150
	tst.l %d0
	jne .L7157
	move.l %d1,%d0
	move.l %a0,%d1
.L7151:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7150:
	and.l #31,%d0
	lsr.l %d0,%d1
	clr.l %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7157:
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
.L7159:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L7165
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L7166
.L7161:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L7167
.L7158:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7167:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7166:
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
	jge .L7158
	jra .L7167
.L7165:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L7161
	jra .L7166
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L7169:
	btst #5,%d1
	jne .L7170
	tst.l %d1
	jne .L7177
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L7171:
	move.l (%sp)+,%d2
	rts
.L7170:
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
.L7177:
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
.L7179:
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
	.section	.rodata.g_switch_table__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well,"a"
	.type	g_switch_table__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well, @object
	.size	g_switch_table__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well, 30
g_switch_table__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well:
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
	.section	.rodata.g_switch_table__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end,"a"
	.type	g_switch_table__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end, @object
	.size	g_switch_table__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end, 30
g_switch_table__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end:
	.string	"\377\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003\001"
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_11,"a"
	.align	2
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_11, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_11, 16
g_anon_1f49ad2485b713d6666c69e87817fa99_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7HANDLER,"aw"
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7HANDLER, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7HANDLER, 22
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7HANDLER:
	.zero	8
	.ascii	"\002d"
	.long	g_anon_1f49ad2485b713d6666c69e87817fa99_8
	.zero	4
	.long	input_stub
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_9,"a"
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_9, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_9, 13
g_anon_1f49ad2485b713d6666c69e87817fa99_9:
	.string	"input.device"
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time6SERVER,"aw"
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time6SERVER, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time6SERVER, 22
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time6SERVER:
	.zero	8
	.ascii	"\002\n"
	.long	g_anon_1f49ad2485b713d6666c69e87817fa99_8
	.zero	4
	.long	vertical_blank_stub
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_8,"a"
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_8, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_8, 7
g_anon_1f49ad2485b713d6666c69e87817fa99_8:
	.string	"gannet"
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_6,"a"
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_6, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_6, 17
g_anon_1f49ad2485b713d6666c69e87817fa99_6:
	.string	"graphics.library"
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_5,"a"
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_5, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_5, 17
g_anon_1f49ad2485b713d6666c69e87817fa99_5:
	.string	"trackdisk.device"
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_4,"a"
	.align	2
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_4, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_4, 16
g_anon_1f49ad2485b713d6666c69e87817fa99_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\004"
	.zero	3
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_2,"a"
	.align	2
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_2, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_2, 16
g_anon_1f49ad2485b713d6666c69e87817fa99_2:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\026"
	.zero	3
	.section	.rodata.g_anon_1f49ad2485b713d6666c69e87817fa99_1,"a"
	.align	2
	.type	g_anon_1f49ad2485b713d6666c69e87817fa99_1, @object
	.size	g_anon_1f49ad2485b713d6666c69e87817fa99_1, 16
g_anon_1f49ad2485b713d6666c69e87817fa99_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\371"
	.zero	3
	.section	.rodata.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE,"a"
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE, 1
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE:
	.ascii	"\001"
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN,"aw",@nobits
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN, 24
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN:
	.zero	24
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0,"aw",@nobits
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0, 2
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0:
	.zero	2
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST,"aw"
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST, 48
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7BUTTONS_0,"aw",@nobits
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7BUTTONS_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7BUTTONS_0, 1
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7BUTTONS_0:
	.zero	1
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES,"aw",@nobits
	.align	4
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES, 64
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES:
	.zero	64
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,"aw",@nobits
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS, 16
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS:
	.zero	16
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,"aw",@nobits
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0, 1
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0:
	.zero	1
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT,"aw"
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT, 34
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,"aw",@nobits
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0, 1
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0:
	.zero	1
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,"aw"
	.align	4
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0, 4
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0:
	.zero	3
	.ascii	"d"
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,"aw"
	.align	4
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0, 4
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0:
	.zero	3
	.ascii	"\240"
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0, 4
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0:
	.zero	4
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1,"aw",@nobits
	.align	4
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1, 4
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1:
	.zero	4
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0, 4
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0:
	.zero	4
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk6DRIVE1,"aw"
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk6DRIVE1, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk6DRIVE1, 48
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk6DRIVE1:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.data.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT,"aw"
	.align	2
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT, 34
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4disk11DRIVE1_PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0, @object
	.size	g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0, 4
g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0:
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
	.section	.rodata.g_anon_9307476c0dbb75cea7340b25aff143b4_6,"a"
	.align	2
	.type	g_anon_9307476c0dbb75cea7340b25aff143b4_6, @object
	.size	g_anon_9307476c0dbb75cea7340b25aff143b4_6, 16
g_anon_9307476c0dbb75cea7340b25aff143b4_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_9307476c0dbb75cea7340b25aff143b4_4,"a"
	.align	2
	.type	g_anon_9307476c0dbb75cea7340b25aff143b4_4, @object
	.size	g_anon_9307476c0dbb75cea7340b25aff143b4_4, 16
g_anon_9307476c0dbb75cea7340b25aff143b4_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_9307476c0dbb75cea7340b25aff143b4_3,"a"
	.align	2
	.type	g_anon_9307476c0dbb75cea7340b25aff143b4_3, @object
	.size	g_anon_9307476c0dbb75cea7340b25aff143b4_3, 16
g_anon_9307476c0dbb75cea7340b25aff143b4_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCsbnNKuJ2XZo4_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0, 4
g__RNvCsbnNKuJ2XZo4_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_1b3fd3f66a65e098a248dcf45b50ad11_9,"a"
	.align	2
	.type	g_anon_1b3fd3f66a65e098a248dcf45b50ad11_9, @object
	.size	g_anon_1b3fd3f66a65e098a248dcf45b50ad11_9, 20
g_anon_1b3fd3f66a65e098a248dcf45b50ad11_9:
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
	.section	.rodata.g_anon_1b3fd3f66a65e098a248dcf45b50ad11_7,"a"
	.type	g_anon_1b3fd3f66a65e098a248dcf45b50ad11_7, @object
	.size	g_anon_1b3fd3f66a65e098a248dcf45b50ad11_7, 1
g_anon_1b3fd3f66a65e098a248dcf45b50ad11_7:
	.ascii	">"
	.section	.rodata.g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6,"a"
	.type	g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6, @object
	.size	g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6, 1
g_anon_1b3fd3f66a65e098a248dcf45b50ad11_6:
	.ascii	"<"
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_21,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_21, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_21, 16
g_anon_be884acf35dfe641d931bbd3279c4220_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_20,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_20, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_20, 16
g_anon_be884acf35dfe641d931bbd3279c4220_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_19,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_19, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_19, 16
g_anon_be884acf35dfe641d931bbd3279c4220_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_16,"a"
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_16, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_16, 2
g_anon_be884acf35dfe641d931bbd3279c4220_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_15,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_15, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_15, 16
g_anon_be884acf35dfe641d931bbd3279c4220_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_14,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_14, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_14, 16
g_anon_be884acf35dfe641d931bbd3279c4220_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_13,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_13, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_13, 16
g_anon_be884acf35dfe641d931bbd3279c4220_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_12,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_12, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_12, 16
g_anon_be884acf35dfe641d931bbd3279c4220_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_11,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_11, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_11, 16
g_anon_be884acf35dfe641d931bbd3279c4220_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_9,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_9, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_9, 16
g_anon_be884acf35dfe641d931bbd3279c4220_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_8,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_8, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_8, 16
g_anon_be884acf35dfe641d931bbd3279c4220_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_6,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_6, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_6, 16
g_anon_be884acf35dfe641d931bbd3279c4220_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_4,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_4, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_4, 16
g_anon_be884acf35dfe641d931bbd3279c4220_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_3,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_3, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_3, 16
g_anon_be884acf35dfe641d931bbd3279c4220_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_be884acf35dfe641d931bbd3279c4220_1,"a"
	.align	2
	.type	g_anon_be884acf35dfe641d931bbd3279c4220_1, @object
	.size	g_anon_be884acf35dfe641d931bbd3279c4220_1, 16
g_anon_be884acf35dfe641d931bbd3279c4220_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"a"
	.zero	3
	.section	.data.g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER,"aw"
	.align	4
	.type	g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER, @object
	.size	g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER, 204
g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER:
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
	.section	.rodata.g_anon_6a15deff02a8a00bb5977fbcb75cb005_7,"a"
	.align	2
	.type	g_anon_6a15deff02a8a00bb5977fbcb75cb005_7, @object
	.size	g_anon_6a15deff02a8a00bb5977fbcb75cb005_7, 16
g_anon_6a15deff02a8a00bb5977fbcb75cb005_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"@"
	.zero	3
	.section	.rodata.g_anon_6a15deff02a8a00bb5977fbcb75cb005_5,"a"
	.align	2
	.type	g_anon_6a15deff02a8a00bb5977fbcb75cb005_5, @object
	.size	g_anon_6a15deff02a8a00bb5977fbcb75cb005_5, 16
g_anon_6a15deff02a8a00bb5977fbcb75cb005_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\331"
	.zero	3
	.section	.rodata.g_anon_6a15deff02a8a00bb5977fbcb75cb005_4,"a"
	.align	2
	.type	g_anon_6a15deff02a8a00bb5977fbcb75cb005_4, @object
	.size	g_anon_6a15deff02a8a00bb5977fbcb75cb005_4, 16
g_anon_6a15deff02a8a00bb5977fbcb75cb005_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\345"
	.zero	3
	.section	.rodata.g_anon_6a15deff02a8a00bb5977fbcb75cb005_3,"a"
	.align	2
	.type	g_anon_6a15deff02a8a00bb5977fbcb75cb005_3, @object
	.size	g_anon_6a15deff02a8a00bb5977fbcb75cb005_3, 16
g_anon_6a15deff02a8a00bb5977fbcb75cb005_3:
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
	.long	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_46
	.long	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_47
	.long	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_48
	.long	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_49
	.section	.bss.g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849,"aw",@nobits
	.align	2
	.type	g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849, @object
	.size	g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849, 256
g__RNvNtCs9kgpBBzXmUg_10amiga_game4told4TOLD_llvm_17885846601119351849:
	.zero	256
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_51,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_51, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_51, 8
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_51:
	.ascii	", other "
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_50,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_50, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_50, 6
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_50:
	.ascii	" Chip "
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_49,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_49, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_49, 25
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_49:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_48,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_48, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_48, 27
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_48:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_47,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_47, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_47, 34
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_47:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_46,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_46, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_46, 18
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_46:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_43_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_43_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_43_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_43_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_42_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_42_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_42_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_42_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_41_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_40_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_40_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_40_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_40_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_39_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_39_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_39_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_39_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_37_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_35_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_35_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_35_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_35_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_34_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_34_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_34_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_34_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_32,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_32, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_32, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_32:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_31_llvm_5884253546991895743,"a"
	.align	2
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_31_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_31_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_31_llvm_5884253546991895743:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_30_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_30_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_30_llvm_5884253546991895743, 11
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_30_llvm_5884253546991895743:
	.ascii	"Begin again"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_29_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_29_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_29_llvm_5884253546991895743, 20
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_29_llvm_5884253546991895743:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_28_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_28_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_28_llvm_5884253546991895743, 41
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_28_llvm_5884253546991895743:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_27_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_27_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_27_llvm_5884253546991895743, 39
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_27_llvm_5884253546991895743:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_26_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_26_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_26_llvm_5884253546991895743, 45
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_26_llvm_5884253546991895743:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_25_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_25_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_25_llvm_5884253546991895743, 48
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_25_llvm_5884253546991895743:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_24_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_24_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_24_llvm_5884253546991895743, 38
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_24_llvm_5884253546991895743:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_23_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_23_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_23_llvm_5884253546991895743, 47
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_23_llvm_5884253546991895743:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_22_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_22_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_22_llvm_5884253546991895743, 48
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_22_llvm_5884253546991895743:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_21_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_21_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_21_llvm_5884253546991895743, 45
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_21_llvm_5884253546991895743:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_20_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_20_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_20_llvm_5884253546991895743, 43
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_20_llvm_5884253546991895743:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_19_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_19_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_19_llvm_5884253546991895743, 15
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_19_llvm_5884253546991895743:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_18_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_18_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_18_llvm_5884253546991895743, 9
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_18_llvm_5884253546991895743:
	.ascii	"No, go on"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_17_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_17_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_17_llvm_5884253546991895743, 39
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_17_llvm_5884253546991895743:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_16_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_16_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_16_llvm_5884253546991895743, 8
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_16_llvm_5884253546991895743:
	.ascii	"Sound on"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_15_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_15_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_15_llvm_5884253546991895743, 9
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_15_llvm_5884253546991895743:
	.ascii	"Sound off"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_14_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_14_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_14_llvm_5884253546991895743, 4
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_14_llvm_5884253546991895743:
	.ascii	"Load"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_13_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_13_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_13_llvm_5884253546991895743, 4
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_13_llvm_5884253546991895743:
	.ascii	"Save"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_12_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_12_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_12_llvm_5884253546991895743, 16
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_12_llvm_5884253546991895743:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_11_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_11_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_11_llvm_5884253546991895743, 15
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_11_llvm_5884253546991895743:
	.ascii	"About this game"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743, 11
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_10_llvm_5884253546991895743:
	.ascii	"How to play"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_9_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_9_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_9_llvm_5884253546991895743, 10
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_9_llvm_5884253546991895743:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_8_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_8_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_8_llvm_5884253546991895743, 20
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_8_llvm_5884253546991895743:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_e1c333fbab7628a8e7c3cfb74086b03d_7_llvm_5884253546991895743,"a"
	.type	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_7_llvm_5884253546991895743, @object
	.size	g_anon_e1c333fbab7628a8e7c3cfb74086b03d_7_llvm_5884253546991895743, 5
g_anon_e1c333fbab7628a8e7c3cfb74086b03d_7_llvm_5884253546991895743:
	.ascii	"Begin"
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_17,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_17, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_17, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_13,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_13, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_13, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\266"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_12_llvm_17885846601119351849,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_12_llvm_17885846601119351849, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_12_llvm_17885846601119351849, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_12_llvm_17885846601119351849:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\246"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_10,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_10, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_10, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"q"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_9_llvm_17885846601119351849,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_9_llvm_17885846601119351849, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_9_llvm_17885846601119351849, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_9_llvm_17885846601119351849:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\203"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_8_llvm_17885846601119351849,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_8_llvm_17885846601119351849, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_8_llvm_17885846601119351849, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_8_llvm_17885846601119351849:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\221"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_7,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_7, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_7, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\315"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_6,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_6, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_6, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"N"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_5_llvm_17885846601119351849,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_5_llvm_17885846601119351849, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_5_llvm_17885846601119351849, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_5_llvm_17885846601119351849:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"`"
	.zero	3
	.section	.rodata.g_anon_c28dc44b9b209dce12edc1df90368a23_4_llvm_17885846601119351849,"a"
	.align	2
	.type	g_anon_c28dc44b9b209dce12edc1df90368a23_4_llvm_17885846601119351849, @object
	.size	g_anon_c28dc44b9b209dce12edc1df90368a23_4_llvm_17885846601119351849, 16
g_anon_c28dc44b9b209dce12edc1df90368a23_4_llvm_17885846601119351849:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"R"
	.zero	3
	.section	.rodata.g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5RIGHT, 784
g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5ASKED, 56
g__RNvNtCs9kgpBBzXmUg_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4GAME, @object
	.size	g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4GAME, 2344
g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_51,"a"
	.align	2
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_51, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_51, 32
g_anon_d12fdf528c26742e781a5f49e28bfe27_51:
	.long	g_anon_d12fdf528c26742e781a5f49e28bfe27_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_d12fdf528c26742e781a5f49e28bfe27_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_d12fdf528c26742e781a5f49e28bfe27_49
	.zero	3
	.ascii	"!"
	.long	g_anon_d12fdf528c26742e781a5f49e28bfe27_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_50,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_50, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_50, 23
g_anon_d12fdf528c26742e781a5f49e28bfe27_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_49,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_49, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_49, 33
g_anon_d12fdf528c26742e781a5f49e28bfe27_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_48,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_48, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_48, 22
g_anon_d12fdf528c26742e781a5f49e28bfe27_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_47,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_47, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_47, 30
g_anon_d12fdf528c26742e781a5f49e28bfe27_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_39,"a"
	.align	2
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_39, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_39, 16
g_anon_d12fdf528c26742e781a5f49e28bfe27_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_37,"a"
	.align	2
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_37, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_37, 16
g_anon_d12fdf528c26742e781a5f49e28bfe27_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_36,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_36, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_36, 7
g_anon_d12fdf528c26742e781a5f49e28bfe27_36:
	.ascii	"The End"
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_35,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_35, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_35, 22
g_anon_d12fdf528c26742e781a5f49e28bfe27_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_34,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_34, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_34, 12
g_anon_d12fdf528c26742e781a5f49e28bfe27_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_33,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_33, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_33, 14
g_anon_d12fdf528c26742e781a5f49e28bfe27_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_32,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_32, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_32, 4
g_anon_d12fdf528c26742e781a5f49e28bfe27_32:
	.ascii	" of "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_31,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_31, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_31, 17
g_anon_d12fdf528c26742e781a5f49e28bfe27_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_30,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_30, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_30, 12
g_anon_d12fdf528c26742e781a5f49e28bfe27_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_29,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_29, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_29, 25
g_anon_d12fdf528c26742e781a5f49e28bfe27_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_28,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_28, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_28, 38
g_anon_d12fdf528c26742e781a5f49e28bfe27_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_27,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_27, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_27, 14
g_anon_d12fdf528c26742e781a5f49e28bfe27_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_26,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_26, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_26, 9
g_anon_d12fdf528c26742e781a5f49e28bfe27_26:
	.ascii	" free of "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_25,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_25, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_25, 13
g_anon_d12fdf528c26742e781a5f49e28bfe27_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_24,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_24, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_24, 5
g_anon_d12fdf528c26742e781a5f49e28bfe27_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_22,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_22, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_22, 19
g_anon_d12fdf528c26742e781a5f49e28bfe27_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_21,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_21, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_21, 18
g_anon_d12fdf528c26742e781a5f49e28bfe27_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_20,"a"
	.align	2
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_20, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_20, 16
g_anon_d12fdf528c26742e781a5f49e28bfe27_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_19,"a"
	.align	2
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_19, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_19, 16
g_anon_d12fdf528c26742e781a5f49e28bfe27_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_17,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_17, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_17, 35
g_anon_d12fdf528c26742e781a5f49e28bfe27_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_16,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_16, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_16, 46
g_anon_d12fdf528c26742e781a5f49e28bfe27_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_15,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_15, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_15, 16
g_anon_d12fdf528c26742e781a5f49e28bfe27_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_14,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_14, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_14, 12
g_anon_d12fdf528c26742e781a5f49e28bfe27_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_11,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_11, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_11, 18
g_anon_d12fdf528c26742e781a5f49e28bfe27_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_10,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_10, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_10, 11
g_anon_d12fdf528c26742e781a5f49e28bfe27_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_9,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_9, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_9, 6
g_anon_d12fdf528c26742e781a5f49e28bfe27_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_8,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_8, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_8, 7
g_anon_d12fdf528c26742e781a5f49e28bfe27_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_6,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_6, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_6, 23
g_anon_d12fdf528c26742e781a5f49e28bfe27_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_d12fdf528c26742e781a5f49e28bfe27_5,"a"
	.type	g_anon_d12fdf528c26742e781a5f49e28bfe27_5, @object
	.size	g_anon_d12fdf528c26742e781a5f49e28bfe27_5, 12
g_anon_d12fdf528c26742e781a5f49e28bfe27_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4ROWS, 2252
g__RNvNtCs9kgpBBzXmUg_10amiga_game4play4ROWS:
	.zero	2252
	.globl	__umoddi3
	.globl	__udivdi3
