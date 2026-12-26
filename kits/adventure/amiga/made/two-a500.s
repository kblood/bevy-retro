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
	move.l 16(%sp),%a0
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
	move.b (%a2),6(%sp)
	lsl.l #2,%d1
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES,%d1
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
	.size	f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press, .-f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press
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
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a5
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
	ext.w %d1
	ext.l %d1
	neg.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	move.l (%a0,%d1.l),%a5
	cmp.w #0,%a5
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
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
.L90:
	move.b %d1,(%a2)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L92:
	clr.b %d1
	move.b %d1,(%a2)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L98:
	move.l 32(%a5),%d0
	st %d1
	move.b %d1,(%a2)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25604
	addq.l #8,%sp
	rts
.L94:
	clr.b %d1
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	jra .L90
.L93:
	moveq #1,%d1
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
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
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a5
	cmp.w #0,%a5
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
	moveq #0,%d1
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
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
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
	lea g_switch_table__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end,%a0
	moveq #31,%d1
	and.l %d0,%d1
	move.b (%a0,%d1.l),%d1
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
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a5
	cmp.w #0,%a5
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
	lea g_switch_table__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well,%a0
	move.b (%a0,%d0.l),%d0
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
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a5
	cmp.w #0,%a5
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
	moveq #0,%d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes, .-f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk7changes
	.section	.text.f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, @function
f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_:
	lea (-20,%sp),%sp
	movem.l #15904,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%a2
	move.l 56(%sp),%d1
.L147:
	move.l 1200(%a0),%d5
	cmp.l %d5,%d1
	jcc .L148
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
	jeq .L149
.L213:
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
.L150:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jls .L185
.L168:
	move.b %d4,%d2
	subq.b #2,%d2
.L159:
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jeq .L217
.L162:
	cmp.w 16(%a0),%d1
	jeq .L218
.L165:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L162
.L186:
	clr.b %d2
.L146:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L148:
	tst.l %d5
	jeq .L186
	move.w 16(%a2),%d1
	move.w 18(%a2),%d0
	move.l 8(%a2),%d3
	move.w 12(%a2),28(%sp)
	move.w 14(%a2),30(%sp)
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	jra .L150
.L218:
	cmp.w 18(%a0),%d0
	jne .L165
	cmp.l 8(%a0),%d3
	jne .L165
	move.w 28(%sp),%d4
	cmp.w 12(%a0),%d4
	jne .L165
	move.w 30(%sp),%d6
	cmp.w 14(%a0),%d6
	jne .L165
	move.b 20(%a0),%d4
	cmp.b #1,%d4
	jls .L165
	subq.b #2,%d4
	cmp.b %d2,%d4
	jne .L165
	move.b 42(%sp),%d4
	cmp.b 28(%a0),%d4
	jne .L165
	cmp.w 22(%a0),%d5
	jne .L165
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L165
	move.w 32(%sp),%d4
	cmp.w 26(%a0),%d4
	jne .L165
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L165
	move.w 36(%sp),%d4
	cmp.w 2(%a0),%d4
	jne .L165
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L165
	move.w 40(%sp),%d4
	cmp.w 6(%a0),%d4
	jne .L165
.L187:
	moveq #1,%d2
.L151:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L185:
	moveq #2,%d2
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jne .L162
.L217:
	move.b 21(%a2),43(%sp)
.L163:
	cmp.w 16(%a0),%d1
	jeq .L219
.L164:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jeq .L186
.L216:
	cmp.w 16(%a0),%d1
	jne .L164
.L219:
	cmp.w 18(%a0),%d0
	jne .L164
	cmp.l 8(%a0),%d3
	jne .L164
	move.w 28(%sp),%d6
	cmp.w 12(%a0),%d6
	jne .L164
	move.w 30(%sp),%d2
	cmp.w 14(%a0),%d2
	jne .L164
	move.b 20(%a0),%d2
	cmp.b #1,%d2
	jhi .L164
	move.b 43(%sp),%d6
	cmp.b 21(%a0),%d6
	seq %d6
	neg.b %d6
	cmp.b %d2,%d4
	seq %d2
	neg.b %d2
	and.b %d6,%d2
	jeq .L164
	move.b 42(%sp),%d6
	cmp.b 28(%a0),%d6
	jne .L164
	cmp.w 22(%a0),%d5
	jne .L164
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L164
	move.w 32(%sp),%d6
	cmp.w 26(%a0),%d6
	jne .L164
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L164
	move.w 36(%sp),%d6
	cmp.w 2(%a0),%d6
	jne .L164
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L164
	move.w 40(%sp),%d6
	cmp.w 6(%a0),%d6
	jeq .L146
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L216
	jra .L186
.L149:
	cmp.w 18(%a1),%d0
	jne .L213
	cmp.l 8(%a1),%d3
	jne .L213
	move.w 28(%sp),%d2
	cmp.w 12(%a1),%d2
	jne .L213
	move.w 30(%sp),%d4
	cmp.w 14(%a1),%d4
	jne .L213
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	move.b 20(%a1),%d2
	cmp.b #1,%d2
	jls .L220
	cmp.b #1,%d4
	jls .L221
	cmp.b %d2,%d4
	jeq .L222
.L208:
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
	jne .L162
	jra .L217
.L221:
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
	jne .L162
	jra .L217
.L220:
	cmp.b #1,%d4
	jls .L154
	cmp.b #4,%d4
	jne .L208
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L159
.L222:
	cmp.b #4,%d2
	jeq .L154
	move.b 42(%sp),%d6
	cmp.b 28(%a1),%d6
	jne .L208
	move.w 22(%a2),%d1
	cmp.w 22(%a1),%d1
	jeq .L169
	move.l %d5,%d1
	lsl.l #4,%d1
	sub.l %d5,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a1
	move.w 26(%sp),%d1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L159
.L154:
	move.b 21(%a1),%d6
	cmp.b 21(%a2),%d6
	jne .L183
	cmp.b %d2,%d4
	jne .L183
.L161:
	move.b 42(%sp),%d1
	cmp.b 28(%a1),%d1
	jeq .L223
.L183:
	move.w 26(%sp),%d1
.L224:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jhi .L168
	jra .L185
.L223:
	move.w 22(%a2),%d2
	cmp.w 22(%a1),%d2
	jne .L183
.L169:
	move.w 24(%a2),%d6
	cmp.w 24(%a1),%d6
	jne .L183
	move.w 26(%a2),%d1
	cmp.w 26(%a1),%d1
	jne .L183
	move.w (%a2),%d2
	cmp.w (%a1),%d2
	jne .L183
	move.w 2(%a2),%d6
	cmp.w 2(%a1),%d6
	jne .L183
	move.w 4(%a2),%d1
	cmp.w 4(%a1),%d1
	jne .L183
	move.w 6(%a2),%d2
	cmp.w 6(%a1),%d2
	jeq .L187
	move.w 26(%sp),%d1
	jra .L224
	.size	f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, .-f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	.section	.text.f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait, @function
f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait:
.L226:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L225
	move.w #-31744,14676118
.L228:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L228
	move.w #1024,14676118
.L227:
.L225:
	rts
	.size	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait, .-f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw, @function
f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw:
	lea (-36,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 82(%sp),%d6
	move.w 86(%sp),%d7
.L236:
	move.l 76(%sp),%a2
	move.l 8(%a2),%d4
	move.w %d6,%d0
	asr.w #4,%d0
	and.w #15,%d6
	move.w %d0,%d5
	add.w %d4,%d5
	cmp.w #-1,%d0
	jlt .L252
	clr.w 46(%sp)
	move.w #-1,%a1
.L237:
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
	jge .L238
	move.w %d1,%a0
.L238:
	subq.w #1,%d0
	move.w %d0,%d3
	sub.w %a1,%d3
	cmp.w %a0,%d3
	jge .L235
	move.w %d7,%d1
	neg.w %d1
	move.w %d1,38(%sp)
	jmi .L253
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jlt .L254
.L241:
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L235
.L255:
	moveq #12,%d1
	lsl.w %d1,%d6
	cmp.w %a0,%d5
	jge .L246
	move.l #-65536,60(%sp)
.L243:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jeq .L235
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
.L244:
	addq.l #1,%d5
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	move.l %d3,14676040
	move.l %d4,14676044
	move.l 38(%sp),14676048
	move.l %d3,14676052
	move.w %d6,14676056
	add.l %d7,%d4
	add.l %d2,%d3
	cmp.l 34(%sp),%d5
	jne .L244
.L235:
	movem.l (%sp)+,#3324
	lea (36,%sp),%sp
	rts
.L254:
	move.w %d1,42(%sp)
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L235
	jra .L255
.L253:
	clr.w 38(%sp)
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jge .L241
	jra .L254
.L252:
	move.w %d0,%d3
	not.w %d3
	move.w %d3,46(%sp)
	move.w %d0,%a1
	jra .L237
.L246:
	moveq #-1,%d1
	move.l %d1,60(%sp)
	jra .L243
	.size	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw, .-f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip, @function
f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip:
	lea (-36,%sp),%sp
	movem.l #16160,-(%sp)
	move.w 90(%sp),%d2
	move.w 94(%sp),%d7
	move.b 99(%sp),29(%sp)
.L257:
	move.w %d2,%d4
	asr.w #4,%d4
	and.w #15,%d2
	move.w %d4,%d6
	add.w 82(%sp),%d6
	cmp.w #-1,%d4
	jlt .L275
	clr.w 42(%sp)
	move.w #-1,%a1
.L258:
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
	jge .L259
	move.w %d0,%d1
.L259:
	move.w %d4,%d0
	subq.w #1,%d0
	move.w %d0,%d4
	sub.w %a1,%d4
	cmp.w %d1,%d4
	jge .L256
	move.w %d7,%d5
	neg.w %d5
	move.w %d5,34(%sp)
	jmi .L276
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jgt .L277
.L262:
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L256
.L278:
	cmp.w %d1,%d6
	jge .L268
	move.l #-65536,56(%sp)
.L264:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	move.w #0,14676034
	move.l 56(%sp),14676036
	move.l 76(%sp),%d0
	sub.l %d6,%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	tst.l 30(%sp)
	jeq .L256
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
.L265:
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L269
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
	jne .L265
.L256:
	movem.l (%sp)+,#1276
	lea (36,%sp),%sp
	rts
.L277:
	move.w %a0,40(%sp)
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L256
	jra .L278
.L276:
	clr.w 34(%sp)
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jle .L262
	jra .L277
.L275:
	move.w %d4,%d5
	not.w %d5
	move.w %d5,42(%sp)
	move.w %d4,%a1
	jra .L258
.L268:
	moveq #-1,%d5
	move.l %d5,56(%sp)
	jra .L264
.L269:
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
	jne .L265
	jra .L256
	.size	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip, .-f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L280:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L315
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L282
	clr.l 12(%a2)
	move.l %d1,%d0
	moveq #0,%d2
.L282:
	move.l (%a2),%a0
	cmp.l 20(%a0),%d0
	jls .L283
	cmp.l 24(%a0),%d2
	jcc .L283
	clr.l 16(%a0)
.L283:
	cmp.l 56(%a0),%d0
	jls .L284
	cmp.l 60(%a0),%d2
	jcc .L284
	clr.l 52(%a0)
.L284:
	cmp.l 92(%a0),%d0
	jls .L285
	cmp.l 96(%a0),%d2
	jcc .L285
	clr.l 88(%a0)
.L285:
	cmp.l 128(%a0),%d0
	jls .L286
	cmp.l 132(%a0),%d2
	jcc .L286
	clr.l 124(%a0)
.L286:
	cmp.l 164(%a0),%d0
	jls .L287
	cmp.l 168(%a0),%d2
	jcc .L287
	clr.l 160(%a0)
.L287:
	cmp.l 200(%a0),%d0
	jls .L288
	cmp.l 204(%a0),%d2
	jcc .L288
	clr.l 196(%a0)
.L288:
	cmp.l 236(%a0),%d0
	jls .L289
	cmp.l 240(%a0),%d2
	jcc .L289
	clr.l 232(%a0)
.L289:
	cmp.l 272(%a0),%d0
	jls .L290
	cmp.l 276(%a0),%d2
	jcc .L290
	clr.l 268(%a0)
.L290:
	cmp.l 308(%a0),%d0
	jls .L291
	cmp.l 312(%a0),%d2
	jcc .L291
	clr.l 304(%a0)
.L291:
	cmp.l 344(%a0),%d0
	jls .L292
	cmp.l 348(%a0),%d2
	jcc .L292
	clr.l 340(%a0)
.L292:
	cmp.l 380(%a0),%d0
	jls .L293
	cmp.l 384(%a0),%d2
	jcc .L293
	clr.l 376(%a0)
.L293:
	cmp.l 416(%a0),%d0
	jls .L294
	cmp.l 420(%a0),%d2
	jcc .L294
	clr.l 412(%a0)
.L294:
	cmp.l 452(%a0),%d0
	jls .L295
	cmp.l 456(%a0),%d2
	jcc .L295
	clr.l 448(%a0)
.L295:
	cmp.l 488(%a0),%d0
	jls .L296
	cmp.l 492(%a0),%d2
	jcc .L296
	clr.l 484(%a0)
.L296:
	cmp.l 524(%a0),%d0
	jls .L297
	cmp.l 528(%a0),%d2
	jcc .L297
	clr.l 520(%a0)
.L297:
	cmp.l 560(%a0),%d0
	jls .L298
	cmp.l 564(%a0),%d2
	jcc .L298
	clr.l 556(%a0)
.L298:
	cmp.l 596(%a0),%d0
	jls .L299
	cmp.l 600(%a0),%d2
	jcc .L299
	clr.l 592(%a0)
.L299:
	cmp.l 632(%a0),%d0
	jls .L300
	cmp.l 636(%a0),%d2
	jcc .L300
	clr.l 628(%a0)
.L300:
	cmp.l 668(%a0),%d0
	jls .L301
	cmp.l 672(%a0),%d2
	jcc .L301
	clr.l 664(%a0)
.L301:
	cmp.l 704(%a0),%d0
	jls .L302
	cmp.l 708(%a0),%d2
	jcc .L302
	clr.l 700(%a0)
.L302:
	cmp.l 740(%a0),%d0
	jls .L303
	cmp.l 744(%a0),%d2
	jcc .L303
	clr.l 736(%a0)
.L303:
	cmp.l 776(%a0),%d0
	jls .L304
	cmp.l 780(%a0),%d2
	jcc .L304
	clr.l 772(%a0)
.L304:
	cmp.l 812(%a0),%d0
	jls .L305
	cmp.l 816(%a0),%d2
	jcc .L305
	clr.l 808(%a0)
.L305:
	cmp.l 848(%a0),%d0
	jls .L306
	cmp.l 852(%a0),%d2
	jcc .L306
	clr.l 844(%a0)
.L306:
	cmp.l 884(%a0),%d0
	jls .L307
	cmp.l 888(%a0),%d2
	jcc .L307
	clr.l 880(%a0)
.L307:
	cmp.l 920(%a0),%d0
	jls .L308
	cmp.l 924(%a0),%d2
	jcc .L308
	clr.l 916(%a0)
.L308:
	cmp.l 956(%a0),%d0
	jls .L309
	cmp.l 960(%a0),%d2
	jcc .L309
	clr.l 952(%a0)
.L309:
	cmp.l 992(%a0),%d0
	jls .L310
	cmp.l 996(%a0),%d2
	jcc .L310
	clr.l 988(%a0)
.L310:
	cmp.l 1028(%a0),%d0
	jls .L311
	cmp.l 1032(%a0),%d2
	jcc .L311
	clr.l 1024(%a0)
.L311:
	cmp.l 1064(%a0),%d0
	jls .L312
	cmp.l 1068(%a0),%d2
	jcc .L312
	clr.l 1060(%a0)
.L312:
	cmp.l 1100(%a0),%d0
	jls .L313
	cmp.l 1104(%a0),%d2
	jcc .L313
	clr.l 1096(%a0)
.L313:
	cmp.l 1136(%a0),%d0
	jls .L314
	cmp.l 1140(%a0),%d2
	jcc .L314
	clr.l 1132(%a0)
.L314:
	move.l 16(%a2),%d1
	addq.l #1,%d1
	and.l #31,%d1
	move.l %d1,16(%a2)
	muls.w #36,%d1
	move.l %d2,20(%a0,%d1.l)
	move.l %d0,24(%a0,%d1.l)
	move.l %d0,12(%a2)
	addq.l #1,24(%a2)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L281:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L315:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L319:
	pea g_anon_080386068a02ce1a00e276dde7e53482_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow, @function
f__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d2
.L321:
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
	move.w %d3,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d2
	jne .L322
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+38
.L322:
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
.L326:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L327
	cmp.l %d2,%d1
	jcc .L329
	move.b (%a1,%d1.l),%d0
.L331:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L332:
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
.L327:
	cmp.l %d2,%d1
	jcs .L330
.L329:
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
.L330:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L332
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L336:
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
	jne .L337
.L338:
	cmp.l %a5,%d0
	jcc .L354
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L345
.L343:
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
.L355:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L343
.L344:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L337:
	cmp.l %a5,%d0
	jcc .L355
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L344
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
.L354:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L343
.L345:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L338
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L357:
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
	jne .L358
.L359:
	cmp.l %d1,%a0
	jcc .L374
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L359
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L375:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L367
	clr.b %d2
.L358:
	cmp.l %d1,%a0
	jcc .L375
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L358
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L374:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L367
	clr.b %d2
	jra .L359
.L367:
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
.L377:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L378
	cmp.l %d0,%d1
	jcc .L380
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L382:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L383:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L376
	clr.b (%a1)
	clr.b 14(%a0)
.L384:
.L376:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L378:
	cmp.l %d0,%d1
	jcs .L381
.L380:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L383
.L381:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L383
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L388:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCscSwgVOk8hjQ_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCscSwgVOk8hjQ_17amiga_bare_screen14vertical_blank, @function
f__RNvCscSwgVOk8hjQ_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L390:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L393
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
.L391:
	move.l g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L389
	move.l %d0,14676096
	move.w #0,14676104
	moveq #0,%d0
	move.l %d0,g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0
.L392:
.L389:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L393:
	clr.w %d0
	clr.w %d2
	jra .L391
	.size	f__RNvCscSwgVOk8hjQ_17amiga_bare_screen14vertical_blank, .-f__RNvCscSwgVOk8hjQ_17amiga_bare_screen14vertical_blank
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
.L400:
	move.l %d2,%d7
	moveq #0,%d6
	move.l %d7,40(%sp)
	move.l %d5,%a3
	move.l %d4,%a1
	sub.l %a0,%a0
	tst.l %d5
	jeq .L401
	cmp.w #0,%a0
	jne .L401
	cmp.w #0,%a1
	jne .L401
	move.l %d3,44(%sp)
	move.l %d6,%d0
	or.l %d7,%d0
	jne .L443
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
.L404:
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L401:
	move.l %d6,%d1
	or.l %d7,%d1
	jeq .L423
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcs .L423
	cmp.w #0,%a0
	jne .L451
	cmp.w #0,%a1
	jeq .L424
.L451:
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
	jlt .L406
.L450:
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
.L408:
	move.l %d2,%d0
	move.l %d3,%d1
	sub.l %d7,%d1
	subx.l %d6,%d0
	jmi .L411
	move.l %a1,%d2
	move.l %a0,%d3
	or.l %d3,%d2
	move.l %d2,%a1
	move.l %d4,%d2
	move.l %d5,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L444
	move.l %d0,%d2
	move.l %d1,%d3
.L411:
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %a0,%d0
	lsr.l #1,%d0
	move.l %d0,%a0
	jra .L408
.L443:
	cmp.l 40(%sp),%d5
	jls .L445
	move.l %d7,-(%sp)
	jsr __clzsi2
	move.l %d0,%d7
	move.l %d5,(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	cmp.l %d0,%d7
	jeq .L446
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
	jlt .L417
	move.l %d5,%d0
	move.l %a1,%d6
	lsl.l %d6,%d0
	moveq #0,%d1
	clr.l 40(%sp)
.L419:
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	move.l %d6,%d4
	move.l %d7,%d5
	tst.l %d4
	jlt .L422
	move.l %a0,%d6
	or.l %d6,40(%sp)
	clr.l %d6
	moveq #-1,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L447
	move.l %d4,%d2
	move.l %d5,%d3
.L422:
	lsr.l #1,%d0
	roxr.l #1,%d1
	move.l %a0,%d7
	lsr.l #1,%d7
	move.l %d7,%a0
	jra .L419
.L423:
	moveq #0,%d6
	clr.l 40(%sp)
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L445:
	cmp.l 40(%sp),%d5
	jeq .L448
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
	jls .L415
	move.l 48(%sp),%d2
	move.l 44(%sp),%d3
	move.l %d4,%d0
	move.l %d5,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L404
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
.L420:
	move.l %d2,%d4
	move.l %d3,%d5
	move.l 32(%sp),%d7
	sub.l 36(%sp),%d5
	subx.l %d7,%d4
	move.l %d4,52(%sp)
	move.l %d5,56(%sp)
	tst.l %d4
	jlt .L421
	move.l %a0,%d0
	or.l %d0,40(%sp)
	clr.l %d0
	moveq #-1,%d1
	sub.l %d1,%d5
	subx.l %d0,%d4
	jls .L449
	move.l 52(%sp),%d2
	move.l 56(%sp),%d3
.L421:
	move.l 32(%sp),%d4
	move.l 36(%sp),%d5
	lsr.l #1,%d4
	roxr.l #1,%d5
	move.l %d4,32(%sp)
	move.l %d5,36(%sp)
	move.l %a0,%d5
	lsr.l #1,%d5
	move.l %d5,%a0
	jra .L420
.L424:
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
	jge .L450
.L406:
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
	jra .L408
.L446:
	move.l #-2147483648,%a0
	moveq #31,%d6
.L417:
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
	jra .L419
.L444:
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
.L447:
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
.L415:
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
.L448:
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
.L449:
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
.L453:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L454:
	tst.l (%a0)
	jeq .L461
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L454
	tst.b 2342(%a1)
	jne .L455
	move.b #2,2342(%a1)
.L455:
	moveq #0,%d0
.L457:
	addq.l #4,%sp
	rts
.L461:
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
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_12_llvm_9155027622243813452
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
.L465:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L507
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	moveq #0,%d0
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
	moveq #0,%d4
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
	moveq #0,%d7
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
	moveq #0,%d2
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
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L511:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481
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
.L513:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L514
	tst.b %d1
	jeq .L515
	and.l #255,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (%a1,%d1.l),%a0
	moveq #0,%d0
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
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point:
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
	move.l 538(%a0),%a1
	move.l 40(%a1),%d1
	mulu.w #68,%d0
	addq.l #4,%d0
	move.l %d0,%a0
	add.l 44(%a1),%a0
	cmp.l %d1,%a0
	jhi .L529
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L529
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L533
.L531:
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
	moveq #0,%d0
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
	moveq #0,%d0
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
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game, @function
f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game:
	subq.l #4,%sp
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a5
.L538:
	cmp.l #511,24(%sp)
	jls .L539
	pea 512.w
	move.l %a5,-(%sp)
	pea 2.w
	move.l 28(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read
	move.b 26(%sp),%d0
	lea (16,%sp),%sp
	cmp.b #1,%d0
	jeq .L544
	cmp.b #-1,%d0
	jeq .L541
	tst.b %d0
	jeq .L545
	moveq #3,%d1
.L540:
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
.L543:
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L541:
	move.w #0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	move.w 30(%sp),%a0
	moveq #0,%d0
	move.b (%a5),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 1(%a5),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a5),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a5),%d0
	cmp.l #1195462228,%d0
	jeq .L549
.L542:
	move.w #-1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+12
	moveq #0,%d0
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L545:
	moveq #1,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L543
.L544:
	moveq #2,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L543
.L549:
	moveq #0,%d0
	move.b 4(%a5),%d0
	lsl.l #8,%d0
	or.b 5(%a5),%d0
	cmp.w #3,%d0
	jne .L542
	move.b 7(%a5),9(%sp)
	moveq #0,%d1
	move.b 7(%a5),%d1
	lsl.l #8,%d1
	or.b 8(%a5),%d1
	ror.w #8,%d1
	moveq #0,%d0
	move.b 12(%a5),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	move.l %d0,%d2
	moveq #0,%d0
	move.b 13(%a5),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d2
	moveq #0,%d0
	move.b 14(%a5),%d0
	lsl.l #8,%d0
	or.l %d2,%d0
	or.b 15(%a5),%d0
	move.w %d1,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+10
	move.w 30(%sp),g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+12
	cmp.l 28(%sp),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	lsl.l #8,%d0
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L539:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_31_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game, .-f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	move.l %d2,-(%sp)
.L551:
	move.w 30(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	move.l 24(%sp),%a1
	add.l %d0,%a1
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L552
	tst.b %d1
	jeq .L550
	moveq #0,%d0
	move.b %d1,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	lea (%a1,%a0.l),%a0
.L555:
	subq.l #1,%d0
	cmp.b #1,-1(%a0)
	jeq .L570
	subq.l #4,%a0
	cmp.l %a1,%a0
	jne .L555
.L554:
.L550:
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L570:
	cmp.b %d1,%d0
	jcc .L550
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
	jeq .L550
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
	jne .L550
	move.l 16(%sp),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l %d0,%d1
	jcs .L550
	clr.w 2252(%a0)
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L552:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds:
	movem.l #15872,-(%sp)
	move.b 31(%sp),%d5
.L572:
	move.l 24(%sp),%a0
	move.b 2248(%a0),%d0
	moveq #0,%d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L573
	cmp.b #7,%d0
	jhi .L595
	tst.b %d0
	jne .L596
	movem.l (%sp)+,#124
	rts
.L595:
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
.L578:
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
	jne .L579
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L578
.L579:
	cmp.l %a1,%d4
	jeq .L586
	sub.l %a1,%d4
	sub.l %a0,%a0
	lea (1744,%a1),%a1
	add.l 24(%sp),%a1
.L580:
	cmp.b (%a1,%a0.l),%d5
	jeq .L587
	addq.l #1,%a0
	cmp.l %d4,%a0
	jne .L580
.L586:
	clr.b %d0
	movem.l (%sp)+,#124
	rts
.L596:
	move.l 24(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 24(%sp),%d1
.L581:
	cmp.b (%a0),%d5
	jeq .L587
.L597:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L586
	cmp.b (%a0),%d5
	jne .L597
.L587:
	moveq #1,%d0
.L576:
.L582:
	movem.l (%sp)+,#124
	rts
.L573:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L599:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L600
	tst.b %d0
	jeq .L598
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a0,%d1
	add.l %d0,%d1
.L603:
	move.b 2(%a0),%d0
	and.b #6,%d0
	jne .L606
	cmp.b #1,3(%a0)
	jeq .L606
	addq.l #4,%a0
	cmp.l %d1,%a0
	jne .L603
.L598:
	rts
.L606:
	moveq #1,%d0
.L601:
	rts
.L600:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L612:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d0
.L613:
	tst.l (%a0)
	jeq .L614
	cmp.b #6,9(%a0)
	jeq .L615
.L614:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L613
.L620:
	clr.w %d0
.L616:
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L615:
	move.w %d0,%d1
	muls.w #110,%d1
	add.l #800,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	move.b 107(%a0),%d2
	cmp.b #24,%d2
	jhi .L617
	moveq #0,%d1
	move.b %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l %d1,%a0
	tst.b %d2
	jeq .L620
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L620
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L617:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L625:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L637
	move.b 9(%a1),%d0
	jeq .L633
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L638
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L638:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	moveq #0,%d1
.L628:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L639
.L629:
	cmp.l %d1,%d0
	jeq .L633
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L628
.L633:
	clr.w %d0
	moveq #0,%d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L639:
	cmp.b (%a1),%d4
	jne .L629
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L629
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L637:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L641:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L643
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L643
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
.L643:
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
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L648:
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
	jcc .L658
	cmp.l %a4,%a5
	jne .L648
	pea g_anon_080386068a02ce1a00e276dde7e53482_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L658:
	move.l 80(%a2),%d0
	move.l %a5,%a0
.L650:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L652
	move.b (%a0),(%a2,%d0.l)
	move.l 80(%a2),%d0
	addq.l #1,%d0
	move.l %d0,80(%a2)
.L652:
	addq.l #1,%a0
	cmp.l %a0,%d3
	jne .L650
	movem.l (%sp)+,#15372
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L660:
	move.b 2250(%a3),%d3
	jeq .L661
	moveq #0,%d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a4
.L662:
	tst.w (%a2)
	jeq .L664
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L666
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
.L664:
	cmp.l %d4,%d2
	jeq .L661
.L663:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L662
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L661:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L666:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L676:
	move.w 42(%sp),%d0
	muls.w #110,%d0
	move.l %d0,%d1
	add.l #800,%d1
	lea (%a3,%d1.l),%a0
	tst.b 107(%a0)
	jeq .L678
	clr.b 107(%a0)
	move.l 2252(%a3),%d4
	move.l 2256(%a3),%d5
	move.l %d4,%d2
	and.l #65536,%d2
	moveq #0,%d3
	move.l %d2,%d1
	or.l %d3,%d1
	jne .L700
.L678:
	lea (%a3,%d0.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L680
	moveq #0,%d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a5
.L681:
	cmp.l (%a2),%d4
	jeq .L683
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L684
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
.L683:
	cmp.l %d5,%d2
	jeq .L680
.L682:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L681
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L680:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L685:
	cmp.b #2,(%a0)
	jeq .L686
	cmp.l -9(%a0),%d4
	jeq .L701
.L686:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L685
.L704:
	cmp.l 2228(%a3),%d4
	jne .L687
	tst.w 2240(%a3)
	jeq .L687
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L687:
	cmp.l 2224(%a3),%d4
	jeq .L702
.L688:
	cmp.b #2,908(%a4)
	jeq .L703
.L689:
.L675:
	movem.l (%sp)+,#15420
	rts
.L701:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L685
	jra .L704
.L703:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L702:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L675
	jra .L703
.L700:
	move.w %d4,%d5
	swap %d5
	cmp.l 96(%a0),%d5
	jne .L678
	clr.w 2252(%a3)
	jra .L678
.L684:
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
.L706:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L705
	move.w 2(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	lea (%a0,%d0.l),%a1
	move.b 107(%a1),%d0
	cmp.b #23,%d0
	jls .L708
	tst.b 2342(%a0)
	jne .L709
	move.b #2,2342(%a0)
.L709:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
.L708:
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d1,(%a1,%d0.l)
	addq.b #1,107(%a1)
.L707:
.L705:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw, @function
f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw:
	movem.l #16184,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%d1
	move.l 60(%sp),%a3
	move.l 64(%sp),%d4
	move.b 59(%sp),%d0
.L716:
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L717
	move.b 1(%a0),%d3
	moveq #0,%d5
	move.b %d3,%d5
	muls.w %d3,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d1,%d0
	jhi .L742
	sub.l %d0,%d1
	cmp.l %d5,%d1
	jcs .L721
	move.w %d5,%d2
	mulu.w #13,%d2
	cmp.l %d1,%d2
	jhi .L721
	tst.l 72(%sp)
	jeq .L722
	lea (%a0,%d0.l),%a4
	move.l 72(%sp),%d6
	add.l 68(%sp),%d6
	move.l 68(%sp),%a2
	tst.b %d3
	jeq .L743
.L724:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L725
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %d4,%a0
	jhi .L722
	tst.b %d0
	jne .L744
.L727:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L724
.L722:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L744:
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
	jne .L724
	jra .L722
.L725:
	moveq #0,%d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d0,%d4
	jcs .L722
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L724
	jra .L722
.L717:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L743:
	pea g_anon_080386068a02ce1a00e276dde7e53482_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L721:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L742:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw, .-f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
	.section	.text.f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15928,-(%sp)
	move.l 64(%sp),%a3
	move.w 70(%sp),%d5
	move.b 75(%sp),%d4
.L746:
	cmp.b #4,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a3),%d3
	jeq .L747
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L748:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L748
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
	jhi .L747
	move.l %d3,168(%a3)
	cmp.b #4,%d4
	jeq .L942
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a2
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
	jne .L943
.L754:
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
	jne .L758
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
	jne .L944
.L759:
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
	jne .L945
.L747:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jne .L946
.L776:
	cmp.l #-2147483648,172(%a3)
	jeq .L783
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L781:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L781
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
	jls .L947
.L783:
	move.l 176(%a3),%d0
	btst #0,%d5
	jeq .L792
.L953:
	cmp.b #6,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	or.l #-2147483646,%d3
	cmp.l %d3,%d0
	jeq .L745
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L794:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L794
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
	jhi .L745
	move.l %d3,176(%a3)
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d4
	jeq .L948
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
	jeq .L808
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
.L806:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	tst.l %d2
	jne .L844
	move.w #1018,%d0
.L807:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L806
	move.l %a3,%a2
	move.l %d4,%a3
.L808:
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L803
	move.w %d1,%d2
.L803:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L804
	moveq #71,%d5
.L804:
	cmp.w #19,%d2
	jle .L745
	cmp.w #59,%d1
	jgt .L949
.L745:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L946:
	cmp.b #5,%d4
	seq %d3
	neg.b %d3
	move.l #-2147483646,%d6
	or.b %d3,%d6
.L777:
	cmp.l 172(%a3),%d6
	jeq .L783
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L787:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L787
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
	jhi .L783
	move.l %d6,172(%a3)
	tst.b %d3
	jeq .L950
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a2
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
	jne .L816
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jlt .L951
.L817:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L952
.L818:
	cmp.w #19,%d0
	jle .L783
	cmp.w #44,%d1
	jle .L783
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
	jeq .L783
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
.L833:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L851
	move.w #2826,%d0
.L834:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d4,14676056
	add.l %d3,%a4
	addq.l #1,%d2
	cmp.l %a2,%d2
	jne .L833
	move.l 50(%sp),%a3
	move.b %d5,%d4
	move.w 54(%sp),%d5
	move.l 176(%a3),%d0
	btst #0,%d5
	jne .L953
.L792:
	cmp.l #-2147483648,%d0
	jeq .L745
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
.L795:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L795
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
	jhi .L745
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L745
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	moveq #0,%d2
.L796:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L745
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L796
	jra .L745
.L947:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L783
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
.L791:
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jeq .L783
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jne .L791
	jra .L783
.L943:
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
.L751:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d5,%d0
	jne .L837
	move.w #778,%d0
.L752:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #1858,14676056
	add.l %d4,%d2
	addq.l #1,%d3
	cmp.l %d6,%d3
	jne .L751
	move.w %a4,%d5
	move.w %a3,%d4
	move.l 46(%sp),%a3
	move.l 34(%sp),%a4
.L753:
	cmp.b #4,%d4
	jne .L754
.L836:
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
	jeq .L771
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
.L769:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L841
	move.w #778,%d0
.L770:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d4,%d3
	jne .L769
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L771:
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
	jeq .L756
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
.L774:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L842
	move.w #778,%d0
.L775:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d3,%a2
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L774
	move.l %a3,%a2
	move.l %d4,%a3
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L756:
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
	jeq .L772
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
.L778:
	jsr (%a3)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L843
	move.w #778,%d0
.L779:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %a2,%d3
	jne .L778
	move.l 42(%sp),%a3
.L772:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L776
	move.l #-2147483646,%d6
	clr.b %d3
	jra .L777
.L944:
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	lsl.l #3,%d1
	move.l 12(%a3),%a0
	add.l %d0,%a0
	lea 38(%a0,%d1.l),%a0
	moveq #0,%d3
	move.l %a3,42(%sp)
	move.l %a2,%a3
	move.l %a0,%a2
	move.l 34(%sp),%d6
	move.l %a4,34(%sp)
	move.w %d5,%a4
	move.b %d4,%d5
	move.l %d2,%d4
.L765:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L954
	move.w #778,%d0
.L766:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d4,%d3
	jne .L765
	move.b %d5,%d4
	move.w %a4,%d5
	move.l %a3,%a2
	move.l 42(%sp),%a3
	move.l 34(%sp),%a4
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
	jeq .L747
	jra .L945
.L758:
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
.L761:
	move.l %d6,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #2,%d2
	jeq .L955
	move.w #778,%d0
.L762:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d4,%d3
	cmp.l %d5,%d6
	jne .L761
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
	jeq .L759
	jra .L944
.L945:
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
.L767:
	move.l %a4,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%a4
	subq.l #2,%d2
	jeq .L956
	move.w #778,%d0
.L768:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d6,%d3
	cmp.l %a2,%a4
	jne .L767
	move.l 34(%sp),%a3
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L776
	jra .L946
.L837:
	move.w #1018,%d0
	jra .L752
.L954:
	move.w #1018,%d0
	jra .L766
.L956:
	move.w #1018,%d0
	jra .L768
.L955:
	move.w #1018,%d0
	jra .L762
.L842:
	move.w #1018,%d0
	jra .L775
.L843:
	move.w #1018,%d0
	jra .L779
.L841:
	move.w #1018,%d0
	jra .L770
.L844:
	move.w #778,%d0
	jra .L807
.L942:
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L836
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
	jra .L751
.L950:
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a2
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
	jne .L820
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),42(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 50(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jlt .L957
.L821:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L958
.L822:
	cmp.w #19,%d3
	jle .L783
	cmp.w #44,%d1
	jle .L783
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
	jeq .L783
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
.L828:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L959
	move.w #2826,%d0
.L829:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d5,14676056
	add.l %a2,%a4
	cmp.l %d4,%d3
	jne .L828
	move.l 50(%sp),%a3
	move.w 54(%sp),%d5
	move.b 59(%sp),%d4
	jra .L783
.L948:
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
	jne .L798
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jlt .L960
.L799:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L961
.L800:
	cmp.w #19,%d2
	jle .L745
.L964:
	cmp.w #59,%d1
	jle .L745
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
	jeq .L745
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
.L814:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L847
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L814
.L967:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L958:
	moveq #56,%d2
	jra .L822
.L957:
	move.w %d1,%d3
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L822
	jra .L958
.L820:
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
	move.l %a2,%a3
	lea (36,%a0),%a2
	move.l 42(%sp),%d3
	move.l %a4,42(%sp)
	move.w %d5,%a4
	move.b %d4,%d5
	move.l %d2,%d4
.L824:
	move.l %d6,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L848
	move.w #1018,%d0
.L825:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d3,%a2
	cmp.l %d4,%d6
	jne .L824
	move.b %d5,%d4
	move.w %a4,%d5
	move.l %a3,%a2
	move.l 46(%sp),%a3
	move.l 42(%sp),%a4
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),42(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 50(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L821
	jra .L957
.L952:
	moveq #56,%d2
	jra .L818
.L951:
	move.w %d1,%d0
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L818
	jra .L952
.L816:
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
	move.l %a2,%a3
	lea (36,%a0),%a2
	move.l 42(%sp),%d3
	move.l %a4,42(%sp)
	move.w %d5,%a4
	move.b %d4,%d5
	move.l %d2,%d4
.L830:
	move.l %d6,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #1,%d2
	jeq .L962
	move.w #778,%d0
.L831:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d3,%a2
	cmp.l %d4,%d6
	jne .L830
	move.b %d5,%d4
	move.w %a4,%d5
	move.l %a3,%a2
	move.l 46(%sp),%a3
	move.l 42(%sp),%a4
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L817
	jra .L951
.L949:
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
	jeq .L745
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
.L809:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L963
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L809
.L966:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L961:
	moveq #71,%d5
	cmp.w #19,%d2
	jgt .L964
	jra .L745
.L960:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L800
	jra .L961
.L798:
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
.L811:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L965
	move.w #778,%d0
.L812:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L811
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
	pea g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L799
	jra .L960
.L848:
	move.w #778,%d0
	jra .L825
.L962:
	move.w #1018,%d0
	jra .L831
.L965:
	move.w #1018,%d0
	jra .L812
.L851:
	move.w #3066,%d0
	jra .L834
.L963:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L809
	jra .L966
.L959:
	move.w #3066,%d0
	jra .L829
.L847:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L814
	jra .L967
	.size	f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE3newBX_:
	subq.l #4,%sp
	movem.l #15920,-(%sp)
	move.l 36(%sp),%a3
	move.l 40(%sp),%a0
	move.l 52(%sp),%d0
.L969:
	move.l 8(%a0),%d1
	move.l 4(%a0),%a1
	sub.l %d1,%a1
	cmp.w #519,%a1
	jls .L970
	move.l (%a0),%a1
	move.l %d1,%d2
	add.l #520,%d2
	move.l %d2,8(%a0)
	cmp.w #0,%a1
	jeq .L970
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
	jne .L992
	move.w #-7887,308(%a2)
	move.w #-2,310(%a2)
	move.w #154,%a1
	move.w #156,%a0
	move.l %a2,%d1
	add.l #308,%d1
.L974:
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
.L975:
	move.w %d5,%a1
	add.w %d0,%a1
	move.w %a1,(%a0)
	lea (2,%a0),%a1
	move.w #0,(%a1)
	move.l %d0,%d3
	addq.l #2,%d0
	moveq #31,%d6
	cmp.l %d1,%d6
	jeq .L993
.L979:
	addq.l #1,%d1
	addq.l #4,%a0
	cmp.l %d4,%d1
	jne .L975
.L977:
	pea g_anon_49561d5744c8d52677516c3946be3f42_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L970:
	move.b #2,17(%a3)
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L973:
.L992:
	move.l 44(%sp),%a0
	move.l (%a0),%d1
	lea (308,%a2),%a0
	moveq #0,%d3
	moveq #101,%d0
	not.b %d0
.L976:
	move.w %d0,%a1
	lea (70,%a1),%a1
	move.w %a1,(%a0)
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	move.w %d5,2(%a0)
	cmp.l #258,%d0
	jeq .L977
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
	jeq .L994
	move.l %a1,%d0
	jra .L976
.L993:
	cmp.l #257,%d3
	jhi .L977
	ext.l %d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	move.w #-7631,(%a0)
	lea 2(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #255,%d3
	jhi .L977
	lea 4(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 6(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #253,%d3
	jhi .L977
	lea 8(%a2,%d0.l),%a0
	move.w #-7375,(%a0)
	lea 10(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #251,%d3
	jhi .L977
	lea 12(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 14(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #249,%d3
	jhi .L977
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
	jhi .L977
	lea 20(%a2,%d0.l),%a0
	move.w #256,(%a0)
	lea 22(%a2,%d0.l),%a0
	move.w %d1,(%a0)
	cmp.l #245,%d3
	jhi .L977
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
.L994:
	cmp.l #255,%d0
	jhi .L977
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
	jhi .L977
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
	jra .L975
	.size	f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_:
	lea (-24,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 64(%sp),%a3
	move.l 72(%sp),%a2
	move.b 71(%sp),%d7
.L996:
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
	jne .L997
	cmp.b %d6,%d1
	jne .L997
	cmp.b %d5,%d0
	jne .L997
	cmp.l %d4,%a1
	jne .L997
	move.l 42(%sp),%d3
	move.l 46(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L995
.L997:
	move.l %a1,%d5
	add.l %a1,%d5
	cmp.b #63,%d1
	jhi .L1021
	moveq #64,%d6
	sub.b %d1,%d6
	clr.w %d3
	move.b %d6,%d3
.L999:
	move.l %d5,%d1
	and.l #2147483646,%d1
	jeq .L995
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
	jeq .L1000
	cmp.b #64,%d6
	jeq .L1040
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
.L1007:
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
	jeq .L1008
	move.w %d5,%d0
	lsl.w #8,%d0
	and.w #240,%d6
	or.w %d6,%d0
.L1009:
	move.l 50(%sp),%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L1006
	or.w %d4,%d0
	move.w %d0,(%a2)
	addq.l #2,%a0
	addq.l #1,%d1
	addq.l #4,%a2
	cmp.l %d1,%a1
	jne .L1007
.L995:
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L1021:
	clr.w %d3
	clr.b %d6
	jra .L999
.L1000:
	cmp.b #64,%d6
	jeq .L1041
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
.L1014:
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jeq .L1023
.L1042:
	moveq #21,%d1
	cmp.l %a1,%d1
	jne .L1016
	lea (4,%a2),%a1
.L1015:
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
.L1019:
	lsl.w #8,%d5
	move.w %d0,%d4
	and.w #240,%d4
	or.w %d4,%d5
	and.w #15,%d0
.L1020:
	move.l 50(%sp),%a1
	add.l %a0,%a1
	cmp.l %d2,%a1
	jcc .L1006
	or.w %d5,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l 38(%sp),%d6
	jeq .L995
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jne .L1042
.L1023:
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
	jra .L1019
.L1008:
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
	jra .L1009
.L1016:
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
	jne .L1019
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
	jra .L1020
.L1040:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a2
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
	add.l %a0,%d1
.L1005:
	move.l %a0,%d0
	add.l %d4,%d0
	cmp.l %d2,%d0
	jcc .L1006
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
	jne .L1005
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L1041:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a3
	lsr.l #1,%d1
	sub.l %a1,%a1
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
.L1010:
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L1022
.L1043:
	moveq #21,%d5
	cmp.l %d0,%d5
	jne .L1012
	move.l %a2,%d0
	addq.l #4,%d0
.L1011:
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
.L1013:
	move.l %d4,%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L1006
	lsl.w #8,%d0
	and.w #255,%d3
	or.w %d3,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l %a1,%d1
	jeq .L995
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jne .L1043
.L1022:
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
	jra .L1013
.L1012:
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 1(%a0),%d3
	move.b (%a0),%d0
	and.b #15,%d0
	jra .L1013
.L1006:
	pea g_anon_49561d5744c8d52677516c3946be3f42_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1045:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1046
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1046
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1049
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1049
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
.L1046:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1049:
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
.L1053:
	tst.w 20(%a5)
	jne .L1052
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
.L1056:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1073
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1074
	moveq #1,%d2
.L1058:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1061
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
	jhi .L1075
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1061
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1061
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1063
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1061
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
	jhi .L1063
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1068
	sub.l %a0,%a0
.L1064:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1065
	moveq #1,%d0
.L1065:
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
	jeq .L1056
.L1055:
.L1052:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1068:
	move.w %d1,%a0
	jra .L1064
.L1074:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1058
.L1073:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1063:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1075:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1061:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-48,%sp),%sp
	movem.l #16190,-(%sp)
.L1077:
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1221
	cmp.w #1,%d0
	jls .L1222
	subq.w #1,%d0
.L1084:
	move.w %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1080:
	cmp.w #0,%a2
	jeq .L1086
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d6
	cmp.l %d3,%d6
	jcc .L1087
	move.b 3(%a2),%d7
	moveq #0,%d0
	move.b %d7,%d0
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1223
	moveq #0,%d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1090
	subq.l #1,%d0
	move.l %d0,46(%sp)
	moveq #3,%d7
	cmp.l %d0,%d7
	jcc .L1103
	moveq #3,%d0
	move.l %d0,46(%sp)
.L1103:
	moveq #0,%d7
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea (52,%sp),%a6
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1104:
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
	jne .L1105
	move.b 33(%a5),%d0
	jeq .L1107
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1110
	move.b %d6,34(%a5)
.L1107:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1224
.L1113:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1104
.L1216:
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1090:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
.L1086:
	move.l #3,76(%sp)
	move.l #2,80(%sp)
	clr.l 84(%sp)
	clr.l 88(%sp)
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d5
	clr.w 50(%sp)
	moveq #0,%d3
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50,%a5
.L1114:
	lea (14,%a1),%a0
	move.w 12(%a1),%d4
	jne .L1117
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1116
	subq.l #1,%d3
	jeq .L1116
	move.w 26(%a1),%d4
	jeq .L1116
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d3
.L1118:
	move.l 76(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d6
	lsl.l %d0,%d6
	move.w 8(%a0),%d0
	cmp.w %d4,%d0
	jcc .L1153
.L1231:
	tst.w %d0
	jeq .L1153
	cmp.w #1,%d0
	jeq .L1225
	cmp.w 10(%a0),%d0
	jeq .L1226
.L1144:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d6,%d5
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1116
.L1115:
	moveq #2,%d4
	cmp.l %d3,%d4
	jne .L1114
.L1116:
	tst.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	jeq .L1119
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50,%a0
	moveq #0,%d0
.L1120:
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1122:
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
	jne .L1123
	move.l -26(%a0),%a2
	cmp.w #0,%a2
	jeq .L1123
	btst #0,-3(%a0)
	jeq .L1124
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1227
	or.w %d3,%d2
.L1123:
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1122
.L1119:
	tst.w %d2
	jeq .L1121
	move.w %d2,14676118
.L1121:
	tst.w 50(%sp)
	jeq .L1135
	move.w 50(%sp),%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1135:
	not.w %d2
	and.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%d2
	or.w 50(%sp),%d2
	move.w %d2,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (48,%sp),%sp
	rts
.L1222:
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28.l
	jne .L1228
	tst.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42.l
	jne .L1229
.L1085:
	move.l %d1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1080
.L1226:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1217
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
	jhi .L1151
	tst.l %d0
	jeq .L1230
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a4
	add.l #14676128,%a4
	move.l %a2,(%a4)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1144
.L1117:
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
	jcs .L1231
.L1153:
	or.w %d6,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1232
	muls.w #38,%d1
	move.b #1,35(%a5,%d1.l)
	move.w 8(%a0),%d0
	jeq .L1144
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1144
.L1225:
	move.l (%a0),%a4
	lea (4,%a0),%a2
	move.l (%a2),%a6
	moveq #3,%d4
	cmp.l %a6,%d4
	jcc .L1217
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
	jhi .L1151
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
	jcc .L1217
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
	jcc .L1233
	move.l (%a0),%a2
	clr.w %d0
	move.b 4(%a2),%d0
	add.l #14676136,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	or.w %d6,50(%sp)
	move.w 8(%a0),%d0
	jra .L1144
.L1223:
	tst.b %d7
	jeq .L1090
	move.l %d0,%d5
	moveq #4,%d7
	cmp.l %d5,%d7
	jcc .L1092
	moveq #4,%d5
.L1092:
	lea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+70,%a3
	moveq #0,%d4
	lea f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1093:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1094
.L1235:
	move.b 13(%a3),%d0
	jeq .L1096
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1099
	move.b %d6,14(%a3)
.L1096:
	move.w (%a3),%d0
	jeq .L1234
.L1102:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1216
.L1220:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1235
.L1094:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,12(%a3)
	cmp.b #1,%d0
	jne .L1097
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1236:
	move.w (%a3),%d0
	jne .L1102
	jra .L1234
.L1221:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1084
	moveq #64,%d0
	move.w %d0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1080
.L1229:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1080
.L1228:
	and.w #-9,%d2
	tst.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42.l
	jeq .L1085
	jra .L1229
.L1234:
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
	jne .L1220
	jra .L1216
.L1224:
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs72vKQVpbjfI_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1104
	jra .L1216
.L1097:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1236
.L1105:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1108
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1237:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1113
	jra .L1224
.L1099:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1101
	move.w #256,%d0
.L1101:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1236
.L1108:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1237
.L1124:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1238
	lea (36,%a1),%a4
.L1129:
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
	btst #0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1130
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1130:
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
.L1133:
	btst #0,(%a3)
	jeq .L1134
	clr.b (%a3)
	or.w %d3,50(%sp)
.L1134:
	cmp.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1119
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1122
.L1227:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1129
.L1238:
.L1128:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+203
	jne .L1239
.L1132:
	cmp.w %d1,%d7
	jeq .L1133
.L1242:
	lsl.l #4,%d4
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
	jra .L1133
.L1110:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1240
	add.w #-256,%d0
.L1241:
	move.w %d0,24(%a5)
	jra .L1237
.L1240:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1241
.L1239:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1133
	jra .L1242
.L1232:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1233:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1087:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1230:
	pea g_anon_6a15deff02a8a00bb5977fbcb75cb005_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1217:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1151:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1244:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1245
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1243
	btst #0,184(%a0)
	jeq .L1251
.L1246:
.L1243:
	move.l (%sp)+,%d2
	rts
.L1251:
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
.L1245:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1253:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1254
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
	jeq .L1255
	moveq #0,%d1
.L1256:
	cmp.l %a0,%d0
	jls .L1260
	addq.l #1,%d1
	moveq #0,%d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1256
.L1255:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1261
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1270
	moveq #0,%d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1261
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1254:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1270:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1261:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1260:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5count:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
.L1272:
	moveq #9,%d0
	cmp.l 94(%a2),%d0
	jcc .L1273
	move.l 90(%a2),%a0
	move.b 9(%a0),%d0
	jne .L1287
	sub.l %a2,%a2
	sub.l %a3,%a3
.L1274:
	move.l %a3,%d0
	move.l %a2,%d1
	movem.l (%sp)+,#3084
	rts
.L1287:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L1288
	lea (430,%a2),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	sub.l %a3,%a3
	move.l #-431,%d3
	sub.l %a2,%d3
.L1277:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	lea (%a0,%d3.l),%a2
	cmp.l %d1,%a2
	jeq .L1289
.L1278:
	cmp.l %a0,%d2
	jne .L1277
.L1290:
	sub.l %a2,%a2
.L1279:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jeq .L1274
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jne .L1279
	jra .L1274
.L1289:
	cmp.b #1,-64(%a0)
	seq %d1
	ext.w %d1
	sub.w %d1,%a3
	cmp.l %a0,%d2
	jne .L1277
	jra .L1290
.L1273:
	pea g_anon_49561d5744c8d52677516c3946be3f42_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1288:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_4_llvm_9155027622243813452
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5count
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
.L1292:
	move.b (%a0),%d0
	jeq .L1298
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	moveq #0,%d0
.L1294:
	cmp.l %a2,%d1
	jhi .L1296
	cmp.l %d0,%d3
	jeq .L1296
	cmp.b (%a0),%d2
	jeq .L1302
.L1297:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1294
.L1298:
	clr.w %d0
.L1293:
	move.l 28(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1052
	addq.l #8,%sp
	rts
.L1302:
	cmp.b 1(%a0),%d4
	jne .L1297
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
.L1296:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person:
	lea (-36,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 80(%sp),%a0
	move.l 84(%sp),%d1
.L1304:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1305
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
	jhi .L1345
	cmp.l %d1,%d3
	jls .L1305
	cmp.w #0,%a5
	jeq .L1303
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a1),%d2
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1346
	cmp.w #16,%d3
	jhi .L1347
.L1312:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1348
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
	jle .L1314
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w 46(%sp),%d7
	jle .L1314
	move.l 76(%sp),%a1
	move.l 3608(%a1),%a0
	moveq #39,%d6
	cmp.l %a0,%d6
	jcs .L1314
	move.b 4(%a5),%d7
	move.w %d7,%a1
	cmp.b #30,%d7
	jls .L1315
	move.w #30,%a1
.L1315:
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
.L1314:
	tst.b (%a5)
	jne .L1349
.L1310:
.L1303:
	movem.l (%sp)+,#11516
	lea (36,%sp),%sp
	rts
.L1347:
	moveq #16,%d3
	jra .L1312
.L1346:
	moveq #8,%d3
	jra .L1312
.L1349:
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
	jeq .L1350
.L1317:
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
.L1320:
	move.w %a0,%d1
	cmp.b #1,%d1
	jeq .L1351
.L1321:
	moveq #0,%d1
	move.w 10(%a2),%d1
	move.w #16,%a2
.L1322:
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %a2,%d6
	lsr.l %d6,%d0
	move.b 60(%sp),%d1
	jne .L1323
	moveq #1,%d1
.L1323:
	tst.b 38(%sp)
	jne .L1324
	and.l #255,%d1
	subq.l #1,%d1
	cmp.l %d1,%d0
	jcc .L1326
	move.l %d0,%d1
.L1326:
	move.l %d2,%d0
	subq.l #6,%d0
	moveq #1,%d7
	cmp.l %d0,%d7
	jcc .L1330
	moveq #0,%d0
	move.b 6(%a5),%d0
	lsl.l #8,%d0
	or.b 7(%a5),%d0
	add.l 48(%sp),%d0
	add.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L1328
	move.b (%a5,%d1.l),%d1
	and.l #255,%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1330
	moveq #0,%d0
	move.b 8(%a5),%d0
	lsl.l #8,%d0
	or.b 9(%a5),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1332
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d7
	cmp.l %d1,%d7
	jcc .L1332
	moveq #15,%d1
	cmp.l %d2,%d1
	jcc .L1352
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
	jhi .L1353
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
	jhi .L1336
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
	jhi .L1336
	move.b 5(%a0),%d0
	ext.w %d0
	move.b 4(%a0),%d7
	ext.w %d7
	move.w %d7,%a0
	clr.w %d6
	move.b 38(%sp),%d6
	move.w %d6,38(%sp)
	cmp.b #2,54(%sp)
	jeq .L1354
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
	jhi .L1340
.L1356:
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
	jls .L1338
	move.w #2,%a1
.L1338:
	move.w %d4,%d5
	and.w #-16,%d5
	cmp.w 52(%sp),%d5
	jge .L1303
	move.w %d4,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %d5,%a1
	move.w %a1,%d5
	lsl.w #4,%d5
	cmp.w 46(%sp),%d5
	jle .L1303
	move.l 76(%sp),%a3
	move.l 3608(%a3),%d5
	moveq #39,%d6
	cmp.l %d5,%d6
	jcs .L1303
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
.L1351:
	move.l (%a2),%d1
	lsr.l #4,%d1
	move.w #20,%a2
	jra .L1322
.L1350:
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
	jne .L1317
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1317
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1317
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1355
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
	jne .L1321
	jra .L1351
.L1354:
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
	jls .L1356
.L1340:
	move.w 38(%sp),%a1
	move.w %d2,60(%sp)
	jra .L1338
.L1324:
	and.w #255,%d1
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	move.l %d0,%d1
	swap %d1
	and.l #65535,%d1
	jra .L1326
.L1305:
	pea g_anon_49561d5744c8d52677516c3946be3f42_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1355:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1336:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1353:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1348:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1345:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1352:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1332:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1328:
	pea g_anon_49561d5744c8d52677516c3946be3f42_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1330:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d2
.L1358:
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1359
	move.b 1(%a2),%d3
	moveq #0,%d4
	move.b %d3,%d4
	muls.w %d3,%d2
	and.l #255,%d2
	mulu.w #13,%d2
	addq.l #4,%d2
	cmp.l %d1,%d2
	jhi .L1377
	sub.l %d2,%d1
	cmp.l %d4,%d1
	jcs .L1363
	mulu.w #13,%d4
	cmp.l %d1,%d4
	jhi .L1363
	tst.l %d0
	jeq .L1364
	tst.b %d3
	jeq .L1378
	move.l 32(%sp),%a0
	move.l %a0,%d4
	add.l %d0,%d4
	sub.l %a1,%a1
.L1367:
	move.b (%a0),%d1
	addq.l #1,%a0
	add.b #-32,%d1
	cmp.b %d3,%d1
	jcc .L1369
	and.l #255,%d1
	add.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1367
.L1380:
	cmp.w #0,%a1
	jeq .L1379
	move.l %a1,%d0
	subq.l #1,%d0
.L1364:
	movem.l (%sp)+,#1052
	rts
.L1369:
	move.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1367
	jra .L1380
.L1379:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1364
.L1378:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1363:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1377:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1359:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board:
	lea (-112,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 160(%sp),%d7
	move.l 164(%sp),%a5
	move.b 171(%sp),62(%sp)
.L1382:
	move.b 175(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1568
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1569
	cmp.l %d6,%d1
	jne .L1570
	move.l %d7,%a0
	cmp.b #1,264(%a0)
	seq %d0
	neg.b %d0
	move.w %d0,%a3
.L1383:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.l %d7,%a1
	move.b %d0,265(%a1)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a4
	jsr (%a4)
	move.w %a3,%d0
	move.l %d7,%a0
	cmp.b 264(%a0),%d0
	jeq .L1384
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
	jeq .L1387
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1386:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a6,%d2
	cmp.l %a2,%d3
	jne .L1386
.L1387:
	move.w %a3,%d0
	move.l %d7,%a0
	move.b %d0,264(%a0)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a0)
	jsr memset
	lea (12,%sp),%sp
.L1384:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
.L1388:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1388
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
	jeq .L1389
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1390
	subq.l #1,%d6
	jeq .L1391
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	cmp.w #0,%a3
	jne .L1726
	move.l #-2147483648,%d0
.L1392:
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jeq .L1401
.L1400:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1400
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
	jls .L1727
.L1401:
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
	jne .L1408
.L1751:
	cmp.w #0,%a6
	jeq .L1409
	clr.b %d3
.L1410:
	move.l %a3,%a0
	lea (%a6,%a3.l),%a1
	move.l %a6,%d6
.L1412:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1412
.L1411:
	tst.b %d3
	jeq .L1574
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jeq .L1418
.L1417:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1417
.L1760:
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
	jhi .L1418
	move.l %d7,%a1
	move.l %d5,184(%a1)
	tst.b %d3
	jeq .L1728
	move.b #5,106(%sp)
	move.b #1,115(%sp)
.L1419:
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
	jeq .L1455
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
.L1453:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1581
	move.w #778,%d0
.L1454:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1453
	move.l 116(%sp),%a3
	move.w %a6,%d4
	move.l 120(%sp),%a6
.L1455:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L1450
	move.w %d1,%d3
.L1450:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #25,%d0
	jle .L1451
	move.w #26,%a3
.L1451:
	tst.w %d3
	jle .L1418
	cmp.w #14,%d0
	jle .L1418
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
	jeq .L1418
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
.L1456:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1582
	move.w #2826,%d0
.L1457:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1456
	move.l 90(%sp),%a5
	move.l 86(%sp),%d7
.L1418:
	tst.b 50(%sp)
	jeq .L1416
	cmp.b #1,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jne .L1459
	moveq #0,%d0
.L1460:
	tst.b %d6
	jeq .L1584
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jeq .L1467
.L1466:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1466
.L1759:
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
	jhi .L1467
	move.l %d7,%a1
	move.l %d3,188(%a1)
	tst.b %d6
	jeq .L1729
	move.w #5,%a6
	move.b #1,90(%sp)
.L1468:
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
	jeq .L1475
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
.L1473:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1586
	move.w #778,%d0
.L1474:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1473
	move.w %a6,%d4
.L1475:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L1470
	move.w %d1,%d3
.L1470:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #40,%d0
	jle .L1471
	move.w #41,%a3
.L1471:
	tst.w %d3
	jle .L1467
	cmp.w #29,%d0
	jle .L1467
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
	jeq .L1467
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
.L1476:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1587
	move.w #2826,%d0
.L1477:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1476
	move.l 86(%sp),%a5
	move.l 54(%sp),%d7
.L1467:
	tst.b 50(%sp)
	jeq .L1465
	cmp.b #2,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jne .L1479
	moveq #0,%d0
.L1480:
	tst.b %d6
	jeq .L1589
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jeq .L1487
.L1486:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1486
.L1761:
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
	jhi .L1487
	move.l %d7,%a1
	move.l %d3,192(%a1)
	tst.b %d6
	jeq .L1730
	move.w #5,%a6
	move.b #1,54(%sp)
.L1488:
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
	jeq .L1495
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
.L1493:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1591
	move.w #778,%d0
.L1494:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1493
	move.w %a6,%d4
.L1495:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L1490
	move.w %d1,%d3
.L1490:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #55,%d0
	jle .L1491
	move.w #56,%a3
.L1491:
	tst.w %d3
	jle .L1487
	cmp.w #44,%d0
	jle .L1487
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
	jeq .L1487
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
.L1496:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1592
	move.w #2826,%d0
.L1497:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1496
	move.l 86(%sp),%a5
	move.l 66(%sp),%d7
.L1487:
	tst.b 50(%sp)
	jeq .L1485
	cmp.b #3,74(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jne .L1499
	moveq #0,%d0
.L1500:
	tst.b %d3
	jeq .L1595
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jeq .L1503
.L1502:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1502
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
	jhi .L1503
	move.l %d7,%a1
	move.l %d4,196(%a1)
	tst.b %d3
	jeq .L1731
	moveq #5,%d2
	move.b #1,46(%sp)
.L1504:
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
	jeq .L1511
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	move.l %d7,%a1
	add.l 12(%a1),%d3
	moveq #0,%d4
.L1509:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1597
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1509
.L1511:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L1506
	move.w %d1,%d3
.L1506:
	move.l %d7,%a0
	move.l 20(%a0),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1507
	moveq #71,%d6
.L1507:
	tst.w %d3
	jle .L1503
	cmp.w #59,%d0
	jle .L1503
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
	jeq .L1503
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
.L1512:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1598
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1512
.L1503:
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
.L1421:
	cmp.l 58(%sp),%d2
	jcc .L1576
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 114(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a6
	cmp.b #2,62(%sp)
	jeq .L1732
	tst.b %d7
	jeq .L1577
	move.l #768,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1422:
	cmp.l (%a3),%d3
	jne .L1431
.L1448:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1421
.L1390:
	jsr (%a4)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (112,%sp),%sp
	rts
.L1568:
	moveq #0,%d6
	move.w #1,%a3
	jra .L1383
.L1389:
	move.l 2(%a5),46(%sp)
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1733
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1734
.L1572:
	move.l #-2147483648,%d1
.L1397:
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
.L1547:
	lea (%a3,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1550
.L1562:
	cmp.l 50(%sp),%d6
	jeq .L1390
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
	jne .L1735
	moveq #0,%d4
.L1544:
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
	jeq .L1562
	jra .L1550
.L1734:
	move.l 46(%sp),%a0
	lea (%a0,%d3.l),%a1
	move.l %d3,%d1
.L1546:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1546
	bset #31,%d1
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
	jra .L1547
.L1550:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1550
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
	jhi .L1562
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
	jne .L1551
	tst.l %d6
	jeq .L1736
.L1705:
	move.l 40(%a3),%d1
	jeq .L1560
	moveq #2,%d3
	cmp.l %d1,%d3
	jcc .L1564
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
	jhi .L1446
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1446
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1562
.L1391:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 70(%sp),-(%sp)
	moveq #0,%d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1737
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
.L1395:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcc .L1599
.L1738:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),46(%sp)
	move.l -6(%a3),%d7
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d7
	jne .L1515
	tst.b %d0
	jne .L1516
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b 53(%sp)
.L1514:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jne .L1526
.L1527:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jeq .L1390
.L1718:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcs .L1738
.L1599:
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
	jeq .L1527
.L1526:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1526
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
	jhi .L1527
	move.l %d0,(%a1)
	tst.b 53(%sp)
	jeq .L1529
	moveq #5,%d4
.L1529:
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
	jne .L1539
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1746:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L1718
	jra .L1390
.L1515:
	move.l 46(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1517
	tst.b %d0
	jeq .L1739
	cmp.b #3,62(%sp)
	jeq .L1740
	cmp.l 54(%sp),%d1
	jcs .L1532
	moveq #0,%d0
	clr.b 53(%sp)
.L1523:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1525:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1525
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1524:
	moveq #4,%d4
.L1742:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1527
	jra .L1526
.L1516:
	cmp.b #3,62(%sp)
	jeq .L1741
	cmp.l 54(%sp),%d1
	jcs .L1532
	move.l #-1073741824,%d0
	clr.b 53(%sp)
	moveq #4,%d4
	jra .L1742
.L1570:
	moveq #1,%d6
	move.w #2,%a3
	jra .L1383
.L1569:
	move.w #3,%a3
	jra .L1383
.L1733:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1572
	jra .L1734
.L1726:
	move.l %a6,%a0
	lea (%a3,%a6.l),%a1
	move.l %a3,%d0
.L1399:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1399
	bset #31,%d0
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jne .L1400
	jra .L1401
.L1737:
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
	jra .L1395
.L1740:
	cmp.l 74(%sp),%a0
	jeq .L1743
.L1531:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1534
	move.l %d1,%d3
.L1534:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1535:
	cmp.l %d1,%d3
	jeq .L1715
	cmp.l %d1,%d6
	jeq .L1560
	move.l 4(%a1),%d0
	jeq .L1714
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1715
.L1537:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1535
	move.l #536870912,%d0
	move.b #1,53(%sp)
.L1522:
	tst.l %d7
	jne .L1523
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1742
.L1736:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jlt .L1744
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jgt .L1745
.L1558:
	tst.w %d2
	jle .L1562
	cmp.w #3,%d0
	jle .L1562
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
	jeq .L1562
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
.L1566:
	move.l %d5,%d2
	jsr (%a4)
	and.l #6,%d2
	addq.l #1,%d5
	tst.l %d2
	jne .L1612
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1566
	jra .L1562
.L1539:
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
.L1540:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1608
	move.w #778,%d0
.L1541:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1540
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1746
.L1741:
	cmp.l 74(%sp),%a0
	jne .L1531
	move.l #-536870912,%d0
	move.b #1,53(%sp)
	moveq #4,%d4
	jra .L1742
.L1431:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1431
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
	jhi .L1448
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
	jeq .L1432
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
	jne .L1433
.L1442:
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
	jne .L1747
.L1434:
	cmp.l 58(%sp),%d2
	jcc .L1448
	move.l 54(%sp),%a0
	move.l 36(%a0),%d3
	move.l 40(%a0),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1445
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
	jhi .L1446
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1446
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1421
	jra .L1390
.L1747:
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
.L1443:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1580
.L1748:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jeq .L1434
.L1719:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jeq .L1748
.L1580:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jne .L1719
	jra .L1434
.L1433:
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
.L1440:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1579
.L1749:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1442
.L1720:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1749
.L1579:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1720
	jra .L1442
.L1551:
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
.L1554:
	move.l %d4,%d5
	addq.l #1,%d4
	jsr (%a4)
	tst.b %d2
	jeq .L1610
	and.l #7,%d5
	tst.l %d5
	jne .L1610
	move.w #1018,%d0
.L1555:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	cmp.l %a5,%d4
	jne .L1554
	move.l 66(%sp),%d7
	tst.l %d6
	jne .L1705
	jra .L1736
.L1727:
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
	jne .L1403
.L1407:
	move.l %a3,-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1750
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1762:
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
	jeq .L1751
.L1408:
	tst.b 74(%sp)
	seq %d3
	neg.b %d3
	cmp.w #0,%a6
	jne .L1410
	moveq #0,%d6
	jra .L1411
.L1576:
	move.l #-2147483648,%d3
	sub.l %a6,%a6
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1448
	jra .L1431
.L1732:
	tst.b %d7
	jeq .L1752
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1427
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1448
	jra .L1431
.L1577:
	move.l #256,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1422
.L1752:
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1753
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1448
	jra .L1431
.L1432:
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
	jeq .L1434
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
.L1438:
	jsr (%a4)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1578
	move.w #778,%d0
.L1439:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a5,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1438
	move.l 106(%sp),%d2
	jra .L1434
.L1578:
	move.w #1018,%d0
	jra .L1439
.L1608:
	move.w #1018,%d0
	jra .L1541
.L1610:
	move.w #778,%d0
	jra .L1555
.L1715:
	moveq #0,%d0
.L1714:
	clr.b 53(%sp)
	jra .L1522
.L1735:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1548:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1544
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1548
	jra .L1544
.L1532:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1536:
	move.l 4(%a0),%d0
	jeq .L1714
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1715
	cmp.l %d1,%d3
	jeq .L1715
	lea (10,%a0),%a0
	cmp.l %d1,%d6
	jeq .L1560
	addq.l #1,%d1
	jra .L1536
.L1478:
	move.l %d2,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1754
.L1485:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jeq .L1593
	clr.b %d3
.L1499:
	move.l 102(%sp),%a0
	lea (%a0,%a5.l),%a1
	move.l %a5,%d0
.L1501:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1500
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1501
	jra .L1500
.L1458:
	move.l %d2,%d3
	moveq #29,%d0
	lsl.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1755
.L1465:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jeq .L1478
	clr.b %d6
.L1479:
	move.l 98(%sp),%a0
	move.l 66(%sp),%a1
	add.l %a0,%a1
	move.l 66(%sp),%d0
.L1481:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1480
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1481
	jra .L1480
.L1409:
	bset #31,%d5
	move.l %d7,%a1
	cmp.l 184(%a1),%d5
	jne .L1756
.L1416:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jeq .L1458
	clr.b %d6
.L1459:
	move.l 94(%sp),%a0
	move.l 54(%sp),%a1
	add.l %a0,%a1
	move.l 54(%sp),%d0
.L1461:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1460
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1461
	jra .L1460
.L1739:
	move.l %a1,%a0
	add.l %d7,%a1
	move.l %d7,%d0
.L1519:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1519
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
	jeq .L1527
	jra .L1526
.L1427:
	or.w #768,%d3
.L1429:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1757:
	cmp.l (%a3),%d3
	jeq .L1448
	jra .L1431
.L1753:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1757
.L1517:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1520:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1520
	move.b 53(%sp),%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1758
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1742
.L1595:
	moveq #0,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jne .L1502
	jra .L1503
.L1589:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1486
	jra .L1487
.L1593:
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
	jne .L1502
	jra .L1503
.L1584:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1466
	jra .L1467
.L1574:
	moveq #0,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jne .L1417
	jra .L1418
.L1745:
	moveq #15,%d5
	jra .L1558
.L1744:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jle .L1558
	jra .L1745
.L1743:
	move.l #536870912,%d0
	move.b #1,53(%sp)
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
	jra .L1525
.L1728:
	addq.b #1,%d2
	move.b %d2,106(%sp)
	move.b #4,115(%sp)
	jra .L1419
.L1731:
	addq.b #1,%d2
	move.b #4,46(%sp)
	jra .L1504
.L1730:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,54(%sp)
	jra .L1488
.L1729:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,90(%sp)
	jra .L1468
.L1755:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1466
	jra .L1759
.L1756:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1417
	jra .L1760
.L1754:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1486
	jra .L1761
.L1758:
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
	jeq .L1527
	jra .L1526
.L1750:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1762
.L1403:
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1406:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1407
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1406
	jra .L1407
.L1581:
	move.w #1018,%d0
	jra .L1454
.L1586:
	move.w #1018,%d0
	jra .L1474
.L1591:
	move.w #1018,%d0
	jra .L1494
.L1597:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1509
	jra .L1511
.L1598:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1512
	jra .L1503
.L1582:
	move.w #3066,%d0
	jra .L1457
.L1587:
	move.w #3066,%d0
	jra .L1477
.L1592:
	move.w #3066,%d0
	jra .L1497
.L1612:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1566
	jra .L1562
.L1446:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1445:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1564:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1560:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1764:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1765
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	move.w #0,(%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1765
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1765
	lea 8(%a3,%d0.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1765
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1765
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
	jcc .L1765
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1765
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1765
	lea 28(%a3,%d0.l),%a5
	move.w %d1,(%a5)
	lea (17,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1765
	lea 32(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (19,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1765
	lea 36(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (21,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1765
	lea 40(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (23,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1765
	lea 44(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (25,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1765
	lea 48(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (27,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1765
	lea 52(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (29,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1765
	lea 56(%a3,%d0.l),%a0
	move.w %a1,(%a0)
	lea (31,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1765
	lea 60(%a3,%d0.l),%a0
	move.w #20992,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1765:
	pea g_anon_49561d5744c8d52677516c3946be3f42_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_Csl0fMY5Ezxl9_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_Csl0fMY5Ezxl9_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_Csl0fMY5Ezxl9_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0,%a0
.L1773:
.L1774:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1774
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1777
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1777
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
	lea f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1777
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1777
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
.L1777:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_Csl0fMY5Ezxl9_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_Csl0fMY5Ezxl9_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs0JnHbfify7U_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs0JnHbfify7U_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs0JnHbfify7U_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1782:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1783
	move.b 2(%a1),%d0
	jeq .L1781
	moveq #0,%d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	moveq #0,%d0
.L1786:
	cmp.l %a3,%a0
	jhi .L1808
	jeq .L1788
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1790
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1788
	cmp.b #63,%d1
	jhi .L1793
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1793
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1790
	cmp.b %d3,%d1
	jeq .L1790
.L1793:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1786
	clr.b %d0
.L1784:
.L1781:
	movem.l (%sp)+,#7180
	rts
.L1790:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1781
	pea g_anon_49561d5744c8d52677516c3946be3f42_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1788:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1808:
	pea g_anon_49561d5744c8d52677516c3946be3f42_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1783:
	pea g_anon_49561d5744c8d52677516c3946be3f42_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs0JnHbfify7U_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs0JnHbfify7U_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask:
	subq.l #4,%sp
	movem.l #14374,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%a6
.L1810:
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
	jcc .L1811
	move.l %d1,%a5
.L1811:
	move.l %a5,46(%a2)
	move.l %a5,%d1
	moveq #9,%d0
	lsl.l %d0,%d1
	move.l %d3,%d0
	cmp.l %d3,%d1
	jcc .L1812
	move.l %d1,%d0
.L1812:
	move.l %d0,54(%a2)
	sub.l %d0,%d3
	move.l %d3,50(%a2)
	cmp.w #0,%a5
	jeq .L1813
	move.l 58(%a2),%a0
	moveq #1,%d0
	sub.l %a0,%d0
	moveq #1,%d3
	cmp.l %a0,%d3
	jcs .L1814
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
.L1813:
	add.l %a5,%d2
	move.l %d2,42(%a2)
	movem.l (%sp)+,#25628
	addq.l #4,%sp
	rts
.L1814:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask, .-f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs0JnHbfify7U_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs0JnHbfify7U_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs0JnHbfify7U_10amiga_game:
	lea (-36,%sp),%sp
	movem.l #15398,-(%sp)
	move.l 68(%sp),%a5
	move.b 83(%sp),%d0
	move.w %d0,%a6
.L1821:
	moveq #0,%d0
	move.b 101(%a5),%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,(%a5)
	jeq .L1847
	lea (92,%a5),%a2
	move.l %a2,36(%sp)
	move.l 66(%a5),32(%sp)
	move.l 62(%a5),%d3
	move.l 32(%sp),%d2
	sub.l %d3,%d2
	move.l 46(%a5),%d4
	seq %d1
	neg.b %d1
	cmp.l #511,%d2
	jhi .L1823
	tst.b %d1
	jne .L1823
	move.b 70(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a0
	cmp.l 32(%sp),%d3
	sne %d0
	ext.w %d0
	ext.l %d0
	move.l %a0,%d5
	and.l %d5,%d0
	btst #0,%d0
	jne .L1823
	move.b 28(%a5),%d1
	move.w %a6,%d0
	tst.b %d0
	jne .L1829
	cmp.b #-2,%d1
	jeq .L1871
	move.l 58(%a5),28(%sp)
	moveq #1,%d5
	sub.l 28(%sp),%d5
	move.l %d5,40(%sp)
	moveq #1,%d0
	cmp.l 28(%sp),%d0
	jcs .L1832
	move.w 42(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),44(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1845:
	cmp.b #-1,%d1
	jeq .L1834
.L1835:
	move.l %d4,-(%sp)
	move.l 48(%sp),%a0
	pea 512(%a0)
	move.l 42(%a5),%d0
	sub.l %d4,%d0
	move.l %d0,-(%sp)
	move.l 84(%sp),-(%sp)
	jsr f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L1836
	cmp.b #-1,%d0
	jeq .L1834
	move.w #768,%d2
	move.l 46(%a5),%d4
.L1837:
	tst.l %d4
	jeq .L1843
	cmp.b #-2,28(%a5)
	jeq .L1872
.L1843:
	move.w #2,(%a5)
.L1820:
	move.w %d2,%d0
	movem.l (%sp)+,#25660
	lea (36,%sp),%sp
	rts
.L1823:
	move.l 58(%a5),%d0
	moveq #1,%d5
	cmp.l %d0,%d5
	jcs .L1825
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),%d0
	add.l %d3,%d0
	move.l %d0,32(%sp)
	move.l %d2,%a6
	cmp.l 76(%sp),%d2
	jhi .L1873
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 76(%sp),%d2
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jeq .L1874
.L1827:
	move.l 38(%a5),%d0
	lea (%a6,%d0.l),%a2
	move.l %a2,28(%sp)
	cmp.l %d0,%a2
	jcs .L1848
	cmp.l %a0,%a2
	jls .L1875
.L1848:
	move.w #768,%d2
	jra .L1837
.L1873:
	move.l 76(%sp),%a6
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 76(%sp),%d2
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jne .L1827
	jra .L1874
.L1847:
	move.w #-255,%d2
.L1822:
	move.w %d2,%d0
	movem.l (%sp)+,#25660
	lea (36,%sp),%sp
	rts
.L1874:
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	move.l %a1,-(%sp)
	move.l %a6,-(%sp)
	move.l 48(%sp),-(%sp)
	move.l %a5,-(%sp)
	lea (82,%sp),%a0
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,59(%sp)
	jne .L1840
	move.l 46(%a5),%d4
	move.w #768,%d2
	jra .L1837
.L1875:
	move.l %a6,-(%sp)
	move.l 36(%sp),-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l 40(%sp),38(%a5)
	lea (12,%sp),%sp
.L1841:
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jne .L1876
.L1838:
	move.w #-256,%d2
.L1877:
	move.w %d2,%d0
	movem.l (%sp)+,#25660
	lea (36,%sp),%sp
	rts
.L1876:
	move.l 46(%a5),%d4
	move.w #-255,%d2
	jra .L1837
.L1872:
	move.l 72(%sp),-(%sp)
	lea (52,%sp),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	addq.l #4,%sp
	move.w #2,(%a5)
	jra .L1820
.L1829:
	move.l 58(%a5),28(%sp)
	moveq #1,%d5
	sub.l 28(%sp),%d5
	move.l %d5,40(%sp)
	moveq #1,%d0
	cmp.l 28(%sp),%d0
	jcs .L1832
	move.w %d5,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),44(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d1
	jne .L1845
	move.l 72(%sp),%a2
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
	tst.b %d0
	jne .L1835
.L1834:
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 32(%sp),%d4
	move.w 30(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	add.l (%a2,%d0.l),%d3
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l 52(%sp),%a0
	pea (%a0,%d4.l)
	jsr memcpy
	move.l %d4,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 52(%sp),58(%a5)
	move.l %a2,-(%sp)
	move.l 88(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsgYLzP5Ilkd8_10amiga_bare5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	move.w #-256,%d2
	jra .L1877
.L1840:
	move.l 60(%sp),%a6
	move.l 62(%a5),%d3
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jeq .L1838
	jra .L1876
.L1871:
	move.l 72(%sp),%a2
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
	jsr -468(%a6)
	tst.l %d0
	jeq .L1838
	move.l 58(%a5),28(%sp)
	moveq #1,%d5
	sub.l 28(%sp),%d5
	move.l %d5,40(%sp)
	moveq #1,%d0
	cmp.l 28(%sp),%d0
	jcs .L1832
	move.w 42(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 36(%sp),%a2
	move.l (%a2,%d0.l),44(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 72(%sp),%a2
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
	tst.b %d0
	jeq .L1834
	jra .L1835
.L1836:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d4
	jra .L1837
.L1825:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1832:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs0JnHbfify7U_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs0JnHbfify7U_10amiga_game
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1879:
	moveq #0,%d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	moveq #24,%d0
	add.l 24(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs0JnHbfify7U_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1889
	move.b %d0,7(%sp)
.L1883:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1881:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1889:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1885
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1884
	add.l %d0,%a0
	move.b #1,367(%a0)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1881
.L1885:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1884:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_9_llvm_9155027622243813452
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452, .-f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452
	.section	.text.f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game, @function
f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game:
	lea (-12,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 28(%sp),%a2
.L1891:
	moveq #3,%d0
	cmp.l 32(%sp),%d0
	jcc .L1892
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
	jeq .L1906
.L1901:
	move.l 24(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (12,%sp),%sp
	rts
.L1896:
.L1906:
	move.l 32(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1907
.L1894:
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L1901
	moveq #11,%d0
	cmp.l 32(%sp),%d0
	jcc .L1908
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
	jne .L1901
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.l %d0,12(%sp)
	move.w #32,%a0
	add.l %d0,%a0
	cmp.l 32(%sp),%a0
	jhi .L1901
	tst.l 12(%sp)
	jeq .L1902
	lea (32,%a2),%a1
	move.l %a1,8(%sp)
	move.l 12(%sp),%d2
	add.l %a1,%d2
	move.l %d2,16(%sp)
	move.l #-2128831035,%d0
.L1900:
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
	jne .L1900
.L1899:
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
	jne .L1901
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
.L1902:
	move.l #-2128831035,%d0
	jra .L1899
.L1908:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1892:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_32
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1907:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game, .-f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452:
	link.w %a5,#-24
	move.l 20(%a5),%d1
.L1910:
	move.l 12(%a5),%a0
	move.l (%a0),-22(%a5)
	move.l 4(%a0),-18(%a5)
	move.l -18(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	sub.l %d1,%a0
	pea 1738(%a0)
	move.l 16(%a5),-(%sp)
	lea (-14,%a5),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk4read
	move.b -14(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #3,%d0
	jeq .L1911
	cmp.b #-1,%d0
	jne .L1912
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -18(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game
	move.l -8(%a5),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L1913
	move.l -12(%a5),%d1
.L1913:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	unlk %a5
	rts
.L1914:
.L1912:
	move.l 8(%a5),%a0
	move.b %d0,2(%a0)
	move.b -13(%a5),3(%a0)
	move.w #2,(%a0)
	unlk %a5
	rts
.L1911:
	move.l 8(%a5),%a0
	clr.w (%a0)
	unlk %a5
	rts
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L1919:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (20,%sp),%sp
	cmp.l #65535,%d0
	jhi .L1926
	tst.b %d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	and.l %d1,%d0
	jne .L1938
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L1923:
.L1938:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	move.w -6(%a5),-18(%a5)
	lea (16,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L1939
	move.w -4(%a5),%d0
.L1926:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L1942:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L1939:
	move.l -4(%a5),-16(%a5)
	pea 1.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L1940
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L1928
	tst.b %d1
	jeq .L1935
	cmp.l -16(%a5),%a0
	jhi .L1932
.L1935:
	moveq #0,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
.L1941:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L1928:
	tst.b %d1
	jne .L1932
	moveq #0,%d0
	clr.l -16(%a5)
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L1941
.L1940:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L1942
.L1932:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L1941
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game:
	link.w %a5,#-40
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L1944:
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	move.w -22(%a5),%d2
	move.b -20(%a5),-33(%a5)
	move.b -19(%a5),-29(%a5)
	lea (12,%sp),%sp
	cmp.w #2,%d2
	jeq .L1961
	btst #0,%d2
	jeq .L1962
	move.b -33(%a5),%d0
	or.b -29(%a5),%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L1950
.L1952:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	cmp.w #1,%d2
	jeq .L1951
.L1949:
	moveq #0,%d0
.L1954:
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
.L1953:
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L1961:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	cmp.b #-1,-33(%a5)
	jne .L1947
	move.b -29(%a5),%d0
	btst #0,%d0
	jeq .L1949
.L1951:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L1955
	move.l -4(%a5),-38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L1953
.L1962:
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	moveq #0,%d0
	jra .L1954
.L1950:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L1952
	move.b -26(%a5),-33(%a5)
	move.b -25(%a5),-29(%a5)
	move.l 16(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L1947:
	move.b -33(%a5),1(%a2)
	move.b -29(%a5),2(%a2)
	moveq #1,%d0
	move.b %d0,(%a2)
	move.l -48(%a5),%d2
	move.l -44(%a5),%a2
	unlk %a5
	rts
.L1955:
	clr.l -38(%a5)
	move.l %d0,2(%a2)
	move.l -38(%a5),6(%a2)
	clr.b %d0
	jra .L1953
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L1964:
	move.w 18(%sp),%d1
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jeq .L1966
.L1969:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1975:
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jne .L1969
.L1966:
	add.l 12(%sp),%d1
	move.l %d1,%a0
	move.l 900(%a0),%a1
	cmp.l 20(%sp),%a1
	jeq .L1970
	cmp.w #0,%a1
	sne %d2
	neg.b %d2
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1967:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b %d2,%d0
	jne .L1975
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d3
	cmp.l %d1,%d3
	jne .L1967
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1970:
	moveq #1,%d0
.L1965:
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
.L1977:
	move.w %d4,%d0
	muls.w #110,%d0
	move.l 28(%sp),%a0
	add.l %d0,%a0
	move.l 896(%a0),20(%sp)
	move.l 28(%sp),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a3
.L1978:
	cmp.l %d2,%d4
	jeq .L1981
	tst.l (%a2)
	jne .L1989
.L1981:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1978
.L1990:
	clr.b %d3
.L1980:
.L1976:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L1989:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L1981
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1976
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1978
	jra .L1990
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
.L1992:
	move.w %d4,%d0
	muls.w #110,%d0
	lea (%a3,%d0.l),%a0
	move.l 896(%a0),%d5
	move.b 2250(%a3),%d0
	cmp.b #8,%d0
	jhi .L1993
	tst.b %d0
	jeq .L1994
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1996:
	cmp.b 12(%a0),%d3
	jeq .L1997
.L1998:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L1996
.L1994:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	moveq #0,%d2
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a5
.L2000:
	cmp.l %d2,%d4
	jeq .L2002
	tst.l (%a2)
	jeq .L2002
	cmp.b #1,12(%a2)
	jeq .L2003
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2002
.L2003:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2002
	cmp.b 35(%sp),%d3
	jeq .L2023
.L2004:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L1991
.L2002:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2000
	clr.b %d0
.L1991:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1997:
	cmp.l 4(%a0),%d5
	jeq .L1998
	moveq #1,%d0
.L1999:
.L2024:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2023:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2004
	cmp.b #7,%d0
	jeq .L2004
	moveq #1,%d0
	jra .L2024
.L1993:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready:
	subq.l #8,%sp
	move.l %a2,-(%sp)
.L2026:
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
	move.w .L2029(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&10
.L2029:
	.word .L2057-.L2029
	.word .L2037-.L2029
	.word .L2036-.L2029
	.word .L2035-.L2029
	.word .L2034-.L2029
	.word .L2033-.L2029
	.word .L2055-.L2029
	.word .L2031-.L2029
	.word .L2030-.L2029
	.word .L2028-.L2029
.L2049:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2031:
	cmp.w #0,%a1
	sne %d0
	neg.b %d0
	move.b %d0,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L2045:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b 8(%sp),%d0
	move.b %d0,7(%sp)
	jne .L2071
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2045
.L2057:
	moveq #1,%d0
.L2038:
.L2025:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2055:
	clr.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2030:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2033:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2028:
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
.L2037:
	cmp.w #0,%a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2036:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2072
	tst.b %d0
	jeq .L2057
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2044:
	cmp.l (%a0),%a1
	jeq .L2055
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2044
	moveq #1,%d0
	jra .L2025
.L2035:
	move.l 8(%sp),%a0
	cmp.w #2,(%a0)
	jeq .L2057
	move.l 8(%sp),%a0
	cmp.l 20(%a0),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2034:
	move.l 8(%sp),%a2
	cmp.b #2,59(%a2)
	jeq .L2057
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
.L2071:
	muls.w #110,%d1
	add.l #800,%d1
	add.l 16(%sp),%d1
	move.l %d1,8(%sp)
	move.l %d1,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2073
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2049
	jhi .L2050
	cmp.b #2,%d1
	jeq .L2025
.L2047:
	move.b 7(%sp),%d0
.L2074:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2050:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2047
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2073:
	clr.b 7(%sp)
	move.b 7(%sp),%d0
	jra .L2074
.L2072:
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
.L2076:
	lea (800,%a5),%a3
	move.w 30(%sp),%d0
	muls.w #110,%d0
	move.l 96(%a3,%d0.l),%d1
	lea (896,%a5),%a2
	move.l %a2,%a0
	moveq #0,%d2
.L2077:
	move.l (%a0),%d0
	jeq .L2078
	cmp.l %d1,%d0
	jeq .L2078
	cmp.b #1,12(%a0)
	jeq .L2098
.L2078:
	addq.l #1,%d2
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2077
.L2088:
	moveq #0,%d2
.L2079:
	move.b 2245(%a5),%d0
	cmp.b #7,%d0
	jhi .L2082
	and.l #255,%d0
	muls.w #74,%d0
	lea 16(%a5,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2090
	move.l 24(%a0),%d0
	cmp.l %d2,%d0
	jeq .L2083
	tst.l %d0
	jeq .L2083
.L2090:
	lea (18,%sp),%a0
.L2083:
	move.w #2,(%a0)
	movem.l (%sp)+,#11268
	addq.l #4,%sp
	rts
.L2098:
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2088
	muls.w #110,%d2
	move.l 96(%a3,%d2.l),%d2
	jeq .L2079
	sub.l %a3,%a3
.L2081:
	cmp.l 28(%sp),%a3
	jeq .L2085
	cmp.l (%a2),%d2
	jeq .L2086
.L2085:
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2081
	jra .L2079
.L2086:
	move.l %a3,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2081
	jra .L2079
.L2082:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_32
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
.L2100:
	moveq #23,%d0
	cmp.l %a1,%d0
	jcc .L2106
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
	jhi .L2103
	sub.l %d0,%a1
	moveq #3,%d1
	cmp.l %a1,%d1
	jcc .L2103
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
.L2106:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2103:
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
.L2108:
	moveq #17,%d0
	cmp.l 16(%sp),%d0
	jcc .L2114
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
	jhi .L2111
	move.l 16(%sp),%d2
	sub.l %d0,%d2
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L2111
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
.L2114:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2111:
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
.L2116:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2117
	move.b 1(%a5),%d3
	jne .L2127
	clr.b %d0
.L2118:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2127:
	moveq #0,%d6
	move.b %d3,%d6
	moveq #0,%d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a2
.L2120:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2122
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2120
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2122:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2117:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2129:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2130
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
	jeq .L2137
	move.b -8(%a5),%d0
.L2133:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2130:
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
.L2137:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2133
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2139:
	moveq #0,%d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2140
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2141:
	cmp.l %d0,%a1
	jeq .L2152
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2153
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2146
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2146
	cmp.b %d2,%d4
	jeq .L2154
.L2147:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2141
.L2140:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2154:
	moveq #0,%d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2147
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
.L2153:
	clr.w %d0
	clr.w %d1
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2146:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2152:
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
.L2156:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2162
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
	jhi .L2159
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2159
	moveq #0,%d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2162:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2159:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2164:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2165
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2165
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2165:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2170:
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
	jhi .L2171
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2172:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2173
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2174:
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2173:
	move.w %d0,%d1
	lsl.w #4,%d1
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2171:
	lsl.w #4,%d2
	jra .L2172
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.w 18(%sp),6(%sp)
.L2178:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2186
	move.b %d0,%d2
	addq.b #1,%d2
.L2182:
	add.b %d1,%d0
	and.l #31,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 6(%sp),2260(%a1)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L2186:
	cmp.b #31,%d1
	jhi .L2187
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
.L2187:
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
.L2189:
	moveq #27,%d0
	cmp.l %d1,%d0
	jcc .L2195
	moveq #0,%d0
	move.b 26(%a0),%d0
	lsl.l #8,%d0
	or.b 27(%a0),%d0
	moveq #0,%d2
	move.b 59(%sp),%d2
	mulu.w #26,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2192
	sub.l %d0,%d1
	moveq #25,%d2
	cmp.l %d1,%d2
	jcc .L2192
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
.L2195:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2192:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
.L2197:
	moveq #29,%d0
	cmp.l 12(%sp),%d0
	jcc .L2203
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
	jhi .L2200
	move.l 12(%sp),%a1
	sub.l %d1,%a1
	moveq #5,%d2
	cmp.l %a1,%d2
	jcc .L2200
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
.L2203:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2200:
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
.L2205:
	cmp.b #7,%d0
	jhi .L2206
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2204
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2204
	cmp.b #3,%d1
	jeq .L2213
.L2208:
.L2204:
	moveq #1,%d0
	rts
.L2213:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
.L2206:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2215:
	move.b 2250(%a2),%d4
	moveq #0,%d2
	move.b %d4,%d2
	jeq .L2216
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,%a4
.L2219:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	moveq #0,%d0
.L2220:
	cmp.l (%a0),%d1
	jne .L2232
	tst.b %d6
	jne .L2256
.L2232:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2220
.L2233:
	cmp.l %d2,%d3
	jeq .L2216
.L2253:
.L2218:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2219
	pea g_anon_36683225439e53b7ed2c8edfda26a160_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2256:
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
	jne .L2253
.L2216:
	moveq #3,%d5
	cmp.l 2328(%a2),%d5
	jcc .L2221
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2214
	and.l #255,%d3
	lea (672,%a2),%a1
	lsl.l #4,%d2
	add.l %a1,%d2
	lea (16,%a2),%a2
	moveq #0,%d0
.L2224:
	tst.b %d4
	jne .L2257
	clr.b %d1
.L2225:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2258
	cmp.w #2,(%a2)
	jeq .L2259
	moveq #1,%d1
.L2230:
	cmp.b 72(%a2),%d1
	jeq .L2231
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2231:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2224
.L2214:
	movem.l (%sp)+,#7420
	rts
.L2257:
	move.l %a1,%a0
.L2226:
	btst #0,14(%a0)
	jeq .L2228
	moveq #0,%d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2260
.L2228:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2226
	clr.b %d1
	jra .L2225
.L2259:
	cmp.b #2,59(%a2)
	jeq .L2230
	move.b 58(%a2),%d1
	jra .L2230
.L2260:
	moveq #2,%d1
	jra .L2225
.L2258:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2221:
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
.L2262:
	cmp.l %d1,%a0
	jls .L2263
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a0,%d2
	jcc .L2263
	move.b (%a1,%d1.l),%d0
	move.b (%a1,%d2.l),%d2
	move.l %d1,%d3
	addq.l #2,%d3
	cmp.l %a0,%d3
	jcc .L2263
	addq.l #3,%d1
	cmp.l %a0,%d1
	jcc .L2263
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
.L2263:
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
.L2268:
	move.l 84(%sp),%a0
	move.b 32(%a0),75(%sp)
	move.l 4(%a0),%a6
	jne .L2269
	cmp.w #0,%a6
	jeq .L2297
	move.l 84(%sp),%a0
	move.l (%a0),%a5
.L2281:
	move.l 84(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2283
.L2286:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2282:
.L2269:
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
.L2272:
	move.b 74(%sp),%d4
	addq.b #1,74(%sp)
	cmp.l %a0,%a6
	jls .L2273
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
	jne .L2298
.L2274:
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2272
.L2299:
.L2280:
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
	jeq .L2281
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2298:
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
.L2276:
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
	jeq .L2277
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
	jle .L2278
	cmp.l 46(%sp),%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2277:
	addq.l #4,%d6
	cmp.l 54(%sp),%d5
	jne .L2276
	move.l %d7,%a2
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2272
	jra .L2299
.L2278:
	cmp.l 46(%sp),%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2277
.L2283:
	move.l 84(%sp),%a1
	move.l 24(%a1),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a3
	lea f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,%a4
	move.w 76(%sp),%d6
	move.w 78(%sp),%d7
.L2284:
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
	jne .L2300
.L2285:
	addq.l #1,%d2
	addq.l #8,%a2
	cmp.l %d5,%d2
	jeq .L2286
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
	jeq .L2285
.L2300:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2273:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2297:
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
.L2302:
	move.l 28(%a0),46(%sp)
	jeq .L2311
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
.L2304:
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
	jeq .L2305
	cmp.l 68(%sp),%d5
	jeq .L2326
	jls .L2310
.L2305:
	tst.w 44(%sp)
	jeq .L2314
	cmp.l 50(%sp),%d5
	jeq .L2327
	jcc .L2310
.L2314:
	move.l %d5,50(%sp)
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
.L2308:
.L2310:
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2304
.L2328:
	move.l 88(%sp),%a2
	move.l 50(%sp),2(%a2)
	move.l 72(%sp),6(%a2)
	move.w 78(%sp),10(%a2)
	move.w 76(%sp),12(%a2)
.L2303:
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L2326:
	cmp.l 80(%sp),%d6
	jhi .L2305
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2304
	jra .L2328
.L2327:
	cmp.l 72(%sp),%d6
	jcc .L2310
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
	jra .L2310
.L2311:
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
.L2330:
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
	jlt .L2398
	move.l 54(%sp),%d1
.L2331:
	tst.l 66(%sp)
	jlt .L2399
	move.l 66(%sp),%d0
.L2332:
	move.l %d1,58(%sp)
	cmp.l %d1,%d0
	jls .L2333
	move.l %d0,58(%sp)
.L2333:
	moveq #3,%d1
	cmp.l 58(%sp),%d1
	jcs .L2334
.L2361:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2334:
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
	jeq .L2375
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2337
	move.w %d5,%d0
.L2337:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,50(%sp)
	cmp.w %d3,%d5
	jle .L2338
	move.w %d5,%d3
.L2338:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,88(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2339
	move.w %d4,%d0
.L2339:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,96(%sp)
	cmp.w %d2,%d4
	jle .L2340
	move.w %d4,%d2
.L2340:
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
.L2341:
	addq.b #1,86(%sp)
	cmp.l %a0,%a2
	jls .L2342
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
	jne .L2400
.L2343:
	move.l 62(%sp),%a0
	add.l 46(%sp),%a0
	move.b 87(%sp),%d0
	cmp.b 86(%sp),%d0
	jne .L2341
	moveq #32,%d1
	cmp.l 92(%sp),%d1
	jcs .L2366
	moveq #1,%d0
	cmp.l 92(%sp),%d0
	jcc .L2361
.L2336:
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
.L2362:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2363:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2369
.L2335:
.L2367:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2369
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2367
.L2369:
	cmp.l %d3,%d1
	jne .L2362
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
.L2364:
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jgt .L2401
.L2365:
	addq.l #4,%a2
	cmp.l %d4,%a2
	jeq .L2361
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jle .L2365
	jra .L2401
.L2399:
	move.l 74(%sp),%d0
	sub.l %a0,%d0
	jra .L2332
.L2398:
	move.l 70(%sp),%d1
	sub.l %a1,%d1
	jra .L2331
.L2375:
	moveq #2,%d0
	move.l %d0,92(%sp)
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
	jra .L2362
.L2400:
	move.w %d0,%d5
	clr.w %d0
	swap %d0
	move.l %d0,%a6
	move.l 62(%sp),%d6
	moveq #0,%d2
.L2345:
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
	jle .L2347
	move.w %d3,%d0
.L2347:
	move.w %d0,%a0
	cmp.l 50(%sp),%a0
	jlt .L2346
	move.w %d1,%d0
	cmp.w %d1,%d3
	jge .L2348
	move.w %d3,%d0
.L2348:
	move.w %d0,%a0
	cmp.l 88(%sp),%a0
	jgt .L2346
	move.w %d5,%d0
	cmp.w %d5,%d4
	jle .L2349
	move.w %d4,%d0
.L2349:
	move.w %d0,%a0
	cmp.l 96(%sp),%a0
	jlt .L2346
	move.w %d5,%d0
	cmp.w %d5,%d4
	jge .L2350
	move.w %d4,%d0
.L2350:
	move.w %d0,%a0
	cmp.l 124(%sp),%a0
	jgt .L2346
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
	jeq .L2351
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
	jlt .L2402
	move.l 112(%sp),%d1
	sub.l %d0,%d1
	move.l %d1,108(%sp)
	jmi .L2351
	cmp.l 128(%sp),%d1
	jgt .L2351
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
.L2370:
	tst.l %d1
	jlt .L2351
	cmp.l 128(%sp),%d1
	jhi .L2351
	cmp.l #65535,128(%sp)
	jhi .L2403
.L2357:
	moveq #31,%d0
	cmp.l 92(%sp),%d0
	jcs .L2359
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
.L2359:
	addq.l #1,92(%sp)
.L2351:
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
	jne .L2404
.L2346:
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2345
	jra .L2343
.L2404:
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
	jcs .L2356
	move.w 94(%sp),%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (132,%sp),%a0
	move.l %d0,(%a0,%d1.l)
.L2356:
	addq.l #1,92(%sp)
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2345
	jra .L2343
.L2401:
	add.l %d3,%d2
	move.l %d2,%d2
	jpl .L2405
	addq.l #1,%d2
.L2405:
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
	jne .L2365
.L2366:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2402:
	sub.l 112(%sp),%d0
	move.l %d0,108(%sp)
	move.l 120(%sp),%d0
	sub.l 116(%sp),%d0
	move.l %d0,128(%sp)
	tst.l 108(%sp)
	jlt .L2351
	cmp.l 108(%sp),%d0
	jlt .L2351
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
	jra .L2370
.L2403:
	move.l 128(%sp),%d0
	move.l 108(%sp),%d1
.L2358:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L2358
	move.l %d0,128(%sp)
	move.l %d1,108(%sp)
	jra .L2357
.L2342:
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
.L2407:
	move.l (%a2),(%a3)
	move.w 4(%a2),4(%a3)
	clr.w (%a2)
	move.w (%a3),%d0
	btst #0,%d0
	jne .L2406
	move.b 18(%a2),%d0
	cmp.b #-1,%d0
	jeq .L2421
	move.b 19(%a2),15(%sp)
	moveq #0,%d1
	move.b %d0,%d1
	move.l %d1,10(%sp)
	cmp.b 15(%sp),%d0
	jne .L2422
	st %d0
.L2412:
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
.L2414:
.L2408:
.L2406:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2421:
	move.w 6(%a2),%d0
	move.l 8(%a2),%d1
	clr.w 6(%a2)
	btst #0,%d0
	jeq .L2423
	move.w #1,(%a3)
	move.l %d1,2(%a3)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2422:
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
	jcc .L2415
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
	jra .L2406
.L2423:
	move.l 12(%a2),(%a3)
	move.w 16(%a2),4(%a3)
	clr.w 12(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2415:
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
.L2425:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2432
	move.b (%a2),%d3
	add.b 1(%a2),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2432
	tst.b %d3
	jeq .L2431
	clr.b %d1
	move.w #4,%a1
.L2429:
	cmp.l %a1,%d2
	jls .L2430
	addq.b #1,%d1
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea 2(%a1,%a0.l),%a1
	cmp.b %d3,%d1
	jne .L2429
.L2428:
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
.L2431:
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
.L2432:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2430:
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
.L2436:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2442
	moveq #0,%d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	moveq #0,%d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2439
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2439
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
.L2442:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2439:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
.L2444:
	moveq #0,%d0
	move.b 18(%a5),%d0
	moveq #0,%d1
	move.b 19(%a5),%d1
	tst.b %d0
	jeq .L2445
	cmp.b #2,%d0
	jeq .L2446
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	st %d1
.L2448:
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
.L2446:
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
.L2445:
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
.L2453:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2461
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
	jhi .L2456
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2456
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
	jhi .L2458
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2458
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
.L2461:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2458:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2456:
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
.L2463:
	moveq #25,%d0
	cmp.l %d2,%d0
	jcc .L2469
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
	jhi .L2466
	sub.l %d0,%d2
	moveq #13,%d1
	cmp.l %d2,%d1
	jcc .L2466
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
.L2469:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2466:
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
.L2471:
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
	jcc .L2472
	move.l 8(%a5),%a0
	move.b (%a0,%d0.l),%d4
	jeq .L2490
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a0
	sub.l %d0,%a0
	move.l 8(%a5),%a1
	add.l %d0,%a1
	moveq #0,%d1
	clr.l -18(%a5)
	move.w %a2,%a2
.L2477:
	cmp.l %a0,%d1
	jcc .L2476
	moveq #1,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2476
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
	jcc .L2476
	moveq #3,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2476
	cmp.l %d2,%a2
	jle .L2479
	addq.l #1,-18(%a5)
	addq.l #4,%d1
	cmp.l -18(%a5),%d4
	jne .L2477
	add.l %d4,%d4
	move.l %d4,%a2
	lea -2(%a2,%d4.l),%a2
	move.l %a2,%d0
	cmp.l %a0,%a2
	jcc .L2476
	moveq #1,%d1
	or.l %d0,%d1
	cmp.l %a0,%d1
	jcc .L2476
	move.b (%a1,%a2.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2470:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2490:
	move.l #256,%d0
.L2473:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2479:
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l -18(%a5)
	jeq .L2470
	move.l %d1,%d3
	subq.l #4,%d3
	cmp.l %a0,%d3
	jcc .L2476
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a0,%d4
	jcc .L2476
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
	jcc .L2476
	moveq #1,%d4
	or.l %d1,%d4
	cmp.l %a0,%d4
	jcc .L2476
	cmp.l %d2,%d3
	jge .L2470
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
.L2476:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2472:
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
.L2492:
	cmp.b #7,%d1
	jhi .L2503
	and.l #255,%d1
	move.w %d1,%d2
	muls.w #74,%d2
	lea 16(%a0,%d2.l),%a1
	move.l %a1,-42(%a5)
	move.b 70(%a1),-38(%a5)
	move.b -38(%a5),%d2
	cmp.b 2246(%a0),%d2
	jeq .L2509
.L2503:
	clr.w -42(%a5)
.L2493:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2509:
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
	jlt .L2510
	asr.l #4,%d0
	move.l %d0,-38(%a5)
	moveq #0,%d0
	move.b -2(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d0
	jlt .L2511
.L2495:
	asr.l #4,%d0
	move.l -42(%a5),%a2
	move.w 60(%a2),%a1
	move.w -18(%a5),%a0
	move.w -34(%a5),%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2496
	tst.w -34(%a5)
	jlt .L2504
	cmp.w #-2047,-30(%a5)
	jge .L2498
	move.l #-32768,%d1
	sub.l %a0,%d1
	move.l %d1,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	move.l #-32768,-42(%a5)
.L2499:
	move.l %d1,%a1
	add.l %d1,%a1
	cmp.l -38(%a5),%a1
	jgt .L2506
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
.L2513:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2496:
	move.w -34(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-34(%a5)
.L2497:
	cmp.w #-2047,-30(%a5)
	jlt .L2505
.L2512:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
.L2500:
	move.l -42(%a5),%a2
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l -34(%a5),%d1
	sub.l %a1,%d1
	jpl .L2499
	move.l %a1,%d1
	sub.l -34(%a5),%d1
	jra .L2499
.L2511:
	moveq #15,%d2
	add.l %d2,%d0
	jra .L2495
.L2510:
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
	jge .L2495
	jra .L2511
.L2505:
	move.l #-32768,-42(%a5)
	jra .L2500
.L2504:
	move.l #-32768,-34(%a5)
	cmp.w #-2047,-30(%a5)
	jlt .L2505
	jra .L2512
.L2506:
	clr.w -42(%a5)
	move.l -38(%a5),%d1
	asr.l #4,%d1
	asr.l #4,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	jra .L2513
.L2498:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	jra .L2499
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-56
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2515:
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
.L2516:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2582
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2521:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2559
	cmp.b #-1,%d0
	jeq .L2559
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2585
.L2519:
.L2559:
.L2520:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2521
.L2582:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2586
.L2522:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2587
	tst.b %d1
	jeq .L2533
	lea (1744,%a4),%a1
	and.l #255,%d1
	add.l %a1,%d1
	clr.b %d0
.L2531:
	addq.l #1,%a1
	cmp.b #31,%d0
	jhi .L2532
	and.l #255,%d0
	lea (%a3,%d0.l),%a0
	move.b -1(%a1),188(%a0)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2532:
	cmp.l %d1,%a1
	jne .L2531
.L2533:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2588
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2534:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2535:
	cmp.l %a0,%a1
	jeq .L2589
.L2539:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2590
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2539
.L2589:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2591
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2592
	tst.b %d3
	jne .L2593
.L2544:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2558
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
.L2590:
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
	jra .L2535
.L2558:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -96(%a5),#23804
	unlk %a5
	rts
.L2591:
	move.b -41(%a5),%d2
	btst #0,%d2
	jeq .L2594
.L2556:
	move.b #1,-41(%a5)
	jra .L2544
.L2586:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2522
	moveq #0,%d0
	move.b -2(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	add.l %d0,%a1
	lea 72(%a3,%d0.l),%a0
	move.l %d0,%d1
	moveq #64,%d2
	cmp.l %d0,%d2
	jhi .L2595
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
.L2526:
	addq.l #1,%d0
	cmp.l -40(%a5),%a0
	jeq .L2596
	btst #0,(%a2,%d0.l)
	jeq .L2597
	st %d1
.L2537:
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2526
.L2601:
	move.l %d2,%a3
	jra .L2522
.L2585:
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
	jhi .L2598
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
	jra .L2516
.L2594:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2549:
	tst.l (%a2)
	jne .L2599
.L2550:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2549
.L2600:
	clr.b -41(%a5)
	jra .L2544
.L2599:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2556
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2549
	jra .L2600
.L2593:
	lea (2196,%a4),%a2
	moveq #0,%d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2547:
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
	jhi .L2548
	and.l #255,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a0
	move.w -30(%a5),150(%a0)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2548:
	cmp.l %a2,%d3
	jne .L2547
	jra .L2544
.L2597:
	move.b (%a3,%d0.l),%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2526
	jra .L2601
.L2598:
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
	jra .L2516
.L2595:
	moveq #64,%d1
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
	jra .L2526
.L2587:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2596:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2592:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2588:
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
	and.w #7,%d2
	muls.w #74,%d2
	move.l -18(%a5),%a0
	cmp.b 86(%a0,%d2.l),%d0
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
	moveq #0,%d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2621
	add.l -18(%a5),%d0
	move.l %d0,%a0
	move.b 608(%a0),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2621:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under:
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
	jne .L2820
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
.L2822:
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
	jne .L2821
	move.w #-1,-100(%a5)
.L2660:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2683
	btst #0,502(%a2)
	jeq .L2817
.L2683:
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
	jeq .L2817
	move.w -100(%a5),%d0
	lsr.w #8,%d0
	tst.b %d0
	jeq .L2685
	cmp.b #2,%d0
	jhi .L2686
.L2817:
	moveq #0,%d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2820:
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
	jls .L2822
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
	jhi .L2823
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
	jcs .L2824
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2821:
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
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%a0
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2662
	moveq #64,%d1
.L2662:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (607,%a2),%a2
	move.l %a2,-92(%a5)
.L2663:
	and.l #255,%d1
	move.l %d1,%a1
.L2664:
	cmp.l %d0,%a1
	jeq .L2825
	move.l %d0,%d1
	addq.l #1,%d1
	move.l -92(%a5),%a2
	btst #0,(%a2,%d1.l)
	jeq .L2826
	cmp.l %a0,%d1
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
	jlt .L2817
.L2686:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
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
	moveq #0,%d1
.L2638:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	moveq #0,%d2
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
.L2672:
	cmp.b #7,-116(%a5)
	jhi .L2673
	moveq #0,%d0
	move.b -116(%a5),%d0
	move.w %d0,%d1
	muls.w #74,%d1
	move.l -110(%a5),%a2
	move.w 78(%a2,%d1.l),-98(%a5)
	move.w -94(%a5),%d2
	cmp.w -98(%a5),%d2
	jle .L2827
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
.L2827:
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
	jeq .L2677
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2677
.L2826:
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
	move.l %d0,%a0
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2682
	moveq #64,%d1
.L2682:
	cmp.l -122(%a5),%a0
	jeq .L2661
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	jra .L2664
.L2687:
	add.l 8(%a5),%a0
	move.l #256,%d0
	or.b 188(%a0),%d0
	or.l %d1,%d0
	bset #25,%d0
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
.L2824:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2828
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2829:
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
.L2828:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2622
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2829
.L2823:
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
.L2629:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2673:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2825:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2831:
	move.l 12(%a5),-(%sp)
	move.l 94(%a2),-(%sp)
	move.l 90(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2832
	cmp.b #10,%d0
	jeq .L2832
.L2833:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2834
	move.l 12(%a5),%a0
	add.l %a2,%a0
	cmp.b #1,367(%a0)
	jeq .L2835
	moveq #0,%d0
.L2836:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2832:
	btst #0,-2(%a5)
	jeq .L2833
	move.l -16(%a5),%d1
	jra .L2833
.L2835:
	move.w 14(%a5),%a0
	add.l %a0,%a0
	add.l %a0,%a0
	move.l 110(%a2,%a0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2834:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_5_llvm_9155027622243813452
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452, .-f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2846:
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
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2859
	clr.w %d0
.L2847:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2859:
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
	jeq .L2851
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2849
	moveq #0,%d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2850
.L2851:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2854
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
.L2852:
	cmp.b -21(%a5),%d5
	jne .L2853
	cmp.b -20(%a5),%d4
	jne .L2853
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2860
.L2853:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2851
.L2850:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2852
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2850
	jra .L2851
.L2860:
	move.l -52(%a5),-44(%a5)
	jra .L2851
.L2854:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2849:
	pea g_anon_49561d5744c8d52677516c3946be3f42_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452, .-f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452
	.section	.text.f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2862:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2864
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
	jcc .L2864
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2864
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
	jcc .L2864
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2864
	moveq #0,%d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2868
	cmp.l %a1,%d1
	jcs .L2868
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2864:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2868:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2872:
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
	jeq .L2873
	moveq #0,%d4
	move.b %d2,%d4
.L2877:
	tst.l %d1
	jne .L2912
.L2879:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L2889:
.L2912:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2875:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L2913
.L2876:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L2879
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L2876
.L2913:
	sub.l %a1,%d1
	add.l %a1,%d3
	subq.l #1,%d4
	jne .L2877
.L2878:
.L2873:
	tst.l %d1
	jne .L2914
	tst.l %d3
	jeq .L2879
	move.w #60,10(%a2)
.L2885:
	move.b %d2,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L2914:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2882:
	cmp.b #12,(%a0)
	jeq .L2887
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d0,%a0
	jne .L2882
	move.l %d1,%a1
.L2883:
.L2887:
	tst.l %d3
	jeq .L2879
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
	jls .L2890
	moveq #60,%d0
.L2890:
	move.w %d0,10(%a2)
	jne .L2885
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L2916:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2917
	cmp.w #2,%d0
	jeq .L2918
	tst.w %d0
	jne .L2921
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L2920:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L2919:
	unlk %a5
	rts
.L2918:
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
	jra .L2919
.L2921:
	moveq #1,%d0
	moveq #0,%d1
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
	jra .L2919
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L2925:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L2926
	tst.b -154(%a5)
	jne .L3021
.L2926:
	btst #0,500(%a2)
	jne .L3022
	cmp.w #-1,%d3
	jeq .L2940
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2954
	cmp.w #2,%d0
	jeq .L2955
	tst.w %d0
	jne .L2956
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3023
.L2957:
	cmp.b #-1,%d2
	jeq .L2964
	and.l #255,%d2
.L2960:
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
	jeq .L2975
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2962:
	moveq #0,%d1
.L2966:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2967
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2967:
	cmp.l %d0,%a0
	jne .L2966
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2968
	lea -84(%a5,%d1.l),%a0
.L2965:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2968:
	tst.l -178(%a5)
	jeq .L2940
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2970:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2971
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2971:
	cmp.l -190(%a5),%d0
	jne .L2970
.L2940:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3022:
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
	jne .L3024
	lea (-84,%a5),%a0
.L2930:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2950:
	tst.l -178(%a5)
	jeq .L2940
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2952:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2953
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2953:
	cmp.l -190(%a5),%d0
	jne .L2952
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3021:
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
	jne .L3025
	lea (-84,%a5),%a0
.L2927:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2935:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L2936
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2938:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2939
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2939:
	cmp.l %d0,%a0
	jne .L2938
.L2936:
	cmp.w -180(%a5),%d3
	jeq .L2940
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2941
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
	jne .L3018
.L2942:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2945
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2945:
	tst.l -178(%a5)
	jeq .L2940
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2946:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2947
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2947:
	cmp.l -190(%a5),%d0
	jne .L2946
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3024:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d1
.L2948:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2949
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2949:
	cmp.l %d0,%a0
	jne .L2948
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2950
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2950
.L2955:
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
	jra .L2957
.L2941:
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
	jeq .L2945
.L3018:
	move.l %d0,%a0
	add.l %d1,%d0
.L2943:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2944
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2944:
	cmp.l %a0,%d0
	jne .L2943
	jra .L2942
.L2975:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2968
.L2954:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L2964
	move.b -151(%a5),%d2
	jra .L2957
.L2964:
	moveq #0,%d2
	jra .L2960
.L3023:
	cmp.b #-1,%d2
	jeq .L2956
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
	jne .L2960
.L2956:
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_24,%a0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_24+5,%d0
	moveq #0,%d1
	jra .L2966
.L3025:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d2
.L2933:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2934
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2934:
	cmp.l %d0,%a0
	jne .L2933
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2935
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L2935
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a3
	move.b 63(%sp),%d5
	move.w 66(%sp),%a6
.L3027:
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
	jeq .L3028
	and.l #255,%d3
	lea (684,%a3),%a2
	moveq #1,%d2
	moveq #0,%d4
	lea memmove,%a4
.L3029:
	cmp.b (%a2),%d5
	jeq .L3031
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3032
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
.L3031:
	cmp.l %d3,%d2
	jeq .L3049
.L3030:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3029
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3028:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3046
	moveq #60,%d0
	move.l #672,%d3
.L3037:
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
.L3049:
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
	jeq .L3033
.L3046:
	move.l %d0,%d2
	add.l %d1,%d2
	move.l %d0,%a0
	sub.l %a1,%a1
.L3034:
	cmp.b #12,(%a0)
	jeq .L3033
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d2,%a0
	jne .L3034
	move.l %d1,%a1
.L3033:
	cmp.b #7,%d3
	jhi .L3035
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
	jls .L3037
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
.L3035:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3032:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1192
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3051:
	lea (-336,%a5),%a3
	move.l %a5,-1186(%a5)
	move.l %a3,%a0
.L3052:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1186(%a5),%a0
	jne .L3052
	btst #0,185(%a4)
	jne .L3053
	btst #0,834(%a4)
	jne .L3607
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3061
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
.L3359:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3399
	move.b 839(%a4),%d0
.L3087:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3057
	tst.b %d1
	jeq .L3094
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3092:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3366
	and.l #255,%d0
	lsl.l #4,%d0
	add.l #368,%d0
	lea (%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1018(%a5)
	move.l 8(%a2),-1014(%a5)
	move.l 12(%a2),-1010(%a5)
.L3093:
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3092
.L3094:
	moveq #24,%d6
	cmp.l -1122(%a5),%d6
	jcs .L3608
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
.L3095:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3095
	move.l %d0,-1086(%a5)
	move.l %a0,-1056(%a5)
	move.l 274(%a4),-1166(%a5)
	move.l -1166(%a5),%a3
	move.l 4252(%a3),%d6
	jne .L3096
	move.l -762(%a5),%a3
	moveq #4,%d0
	cmp.l %a3,%d0
	jcc .L3097
	move.l -766(%a5),-1182(%a5)
	move.l -1182(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3609
.L3096:
	move.l -1166(%a5),%a3
	clr.l 3608(%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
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
	jhi .L3057
	lea (-944,%a5),%a3
	cmp.b #1,%d0
	jls .L3108
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3109:
	move.l %d5,%a0
	move.l %d4,%d3
.L3110:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3111
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3111
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3114
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3110
.L3114:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3109
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %a3,%d0
	move.l %d0,-1182(%a5)
	move.l -1166(%a5),%a0
	move.l 4252(%a0),-1162(%a5)
	jne .L3116
.L3115:
	lea f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3121:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%a3
	jne .L3121
.L3122:
	move.b 70(%a4),-1150(%a5)
	cmp.b #4,-1150(%a5)
	jhi .L3057
.L3118:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3057
	tst.b %d0
	jeq .L3127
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
.L3128:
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
	jeq .L3129
	and.l #255,%d2
	move.l %d0,%d3
.L3133:
	tst.l %d1
	jne .L3610
.L3130:
.L3182:
.L3183:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3128
.L3643:
	move.l -1174(%a5),%a4
.L3127:
	tst.l -1122(%a5)
	jeq .L3221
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
.L3187:
	move.l -1182(%a5),%a1
	move.b 12(%a1),-1183(%a5)
	move.l (%a1),-1170(%a5)
	move.l 4(%a1),-1174(%a5)
	jeq .L3376
	move.l -1174(%a5),%d4
	move.l -1170(%a5),%d5
	sub.l %a3,%a3
	clr.l -1178(%a5)
.L3199:
	move.l %d5,%a1
	add.l %d4,%a1
	move.l %d5,%a0
	moveq #0,%d1
.L3189:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3611
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %a1,%a0
	jne .L3189
	move.l %d5,%a0
	move.l %d4,%d0
.L3188:
	moveq #1,%d1
	cmp.l -1150(%a5),%d1
	jcc .L3139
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
.L3198:
	cmp.l -1150(%a5),%d1
	jhi .L3140
	cmp.l %a2,%d7
	jcs .L3143
	cmp.l %d7,%a4
	jhi .L3143
	tst.l %d0
	jne .L3612
.L3191:
	tst.b %d2
	jne .L3197
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3199
	move.l %d5,%a0
	jra .L3198
.L3607:
	btst #0,836(%a4)
	jne .L3613
	cmp.w #2,222(%a4)
	jeq .L3399
	clr.l -1122(%a5)
.L3058:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3087
	move.b %d1,%d0
	jra .L3087
.L3108:
	move.l %d7,%d1
	add.l %d7,%d1
	add.l %d1,%d1
	add.l %a3,%d1
	move.l %d1,-1182(%a5)
	move.l -1166(%a5),%a1
	move.l 4252(%a1),-1162(%a5)
	jeq .L3614
.L3116:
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
.L3119:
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
	jeq .L3615
	tst.b %d0
	jne .L3204
	cmp.l %d5,%a3
	jeq .L3380
	move.l %a3,%a6
	addq.l #4,%a3
.L3204:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3205
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3208
.L3202:
	cmp.b #-1,%d4
	jeq .L3210
.L3617:
	cmp.b #63,%d4
	jhi .L3211
	and.l #255,%d4
	move.l -1102(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3211
	cmp.b #-1,-1150(%a5)
	jeq .L3210
	cmp.b -1150(%a5),%d0
	jeq .L3210
.L3211:
	addq.l #1,%d2
	cmp.l -1162(%a5),%d2
	jeq .L3616
.L3215:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4252(%a4),%d2
	jcs .L3119
	pea g_anon_49561d5744c8d52677516c3946be3f42_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3208:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3383
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3205
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3208
.L3209:
.L3655:
	cmp.b #-1,%d4
	jne .L3617
.L3210:
	cmp.b #1,-1178(%a5)
	jls .L3384
	move.b -1130(%a5),%d0
	jne .L3214
	moveq #1,%d0
.L3214:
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
.L3213:
	moveq #15,%d0
	cmp.l -1134(%a5),%d0
	jcc .L3618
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
	jhi .L3619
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
	jcs .L3220
	move.l %d1,%a0
	sub.l %a1,%a0
	add.l %d0,%d0
	mulu.w %d4,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L3220
	clr.w %d1
	move.b -1182(%a5),%d1
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d1,%d0
	move.w %d6,%d3
	and.w #-16,%d3
	cmp.w -1106(%a5),%d3
	jge .L3211
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3211
	move.l 3608(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3211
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
	jne .L3215
.L3616:
	move.l -1102(%a5),%a4
	move.l %d5,-1182(%a5)
	cmp.w #0,%a6
	jeq .L3122
	lea f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3126:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jeq .L3122
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jne .L3126
	jra .L3122
.L3366:
	moveq #0,%d0
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3092
	jra .L3094
.L3267:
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
.L3271:
	cmp.l (%a0),%d2
	jeq .L3620
.L3313:
	lea (36,%a0),%a0
	cmp.l %a0,%d0
	jne .L3271
	move.l -1138(%a5),%a0
	move.l (%a0),%a3
	move.l 4(%a0),%d6
	tst.w %d3
	jne .L3315
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L3139
	move.b 1(%a3),%d0
	moveq #0,%d1
	move.b %d0,%d1
	muls.w %d5,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d6,%d0
	jhi .L3140
	move.l %d6,%a0
	sub.l %d0,%a0
	cmp.l %d1,%a0
	jcs .L3143
	mulu.w #13,%d1
	cmp.l %a0,%d1
	jhi .L3143
	moveq #0,%d1
	clr.l -1166(%a5)
	moveq #2,%d3
	move.l %d3,-1190(%a5)
	moveq #1,%d7
	move.l %d7,-1162(%a5)
.L3316:
	btst #0,%d5
	jeq .L3394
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jne .L3621
.L3281:
	moveq #39,%d0
	cmp.l -1186(%a5),%d0
	jcs .L3334
	move.l (%a6),%d1
	move.l 4(%a6),%d2
	move.l %d1,(%a2)
	move.l %d2,4(%a2)
	move.l -340(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-1186(%a5)
	move.l %d2,-340(%a5)
.L3334:
	addq.l #1,344(%a4)
.L3266:
	lea (30,%a6),%a6
	addq.l #1,-1182(%a5)
	cmp.l -1154(%a5),%a6
	jne .L3256
	move.l -1040(%a5),-1102(%a5)
.L3255:
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1178(%a5),%a3
	move.l -1142(%a5),%a0
	move.l 3608(%a0),1200(%a3)
	move.l 3608(%a0),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3264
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
	jcs .L3231
	move.l -1138(%a5),%a3
	btst #0,265(%a3)
	jeq .L3395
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
	jeq .L3622
.L3336:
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
	jcc .L3343
	move.w -1114(%a5),%d1
	neg.w %d1
	and.w #15,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	add.w %d1,%d0
	moveq #48,%d7
.L3349:
	move.l %a0,%d1
	add.l %a0,%d1
	lea (%a3,%d1.l),%a0
	move.w %d0,(%a0)
	move.l %a1,%d0
	addq.l #3,%d0
	cmp.l %d0,%d3
	jls .L3343
	lea 4(%a3,%d1.l),%a0
	move.w %d7,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3343
	lea 8(%a3,%d1.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3343
	lea 12(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	lea (9,%a1),%a0
	cmp.l %a0,%d3
	jls .L3343
	lea 16(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	moveq #11,%d7
	add.l %a1,%d7
	tst.l %d2
	jeq .L3342
	move.l (%a2),%d0
	tst.b %d6
	jne .L3344
	lea 24(%a3,%d1.l),%a0
	move.l %d7,%d1
.L3338:
	addq.l #1,-1102(%a5)
	cmp.l %d1,%d3
	jls .L3343
	lea (-4,%a0),%a2
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d4,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %a1,%d3
	jls .L3343
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d5,%d0
	cmp.l -1102(%a5),%d2
	jne .L3338
.L3342:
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
	jls .L3343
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
	jhi .L3340
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3340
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
	jsr f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3346:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d1
	move.l (%a0),%a0
	cmp.l %d0,%a0
	jne .L3346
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
.L3059:
.L3399:
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3615:
	tst.b %d0
	jne .L3202
	cmp.l %a3,%d5
	jeq .L3202
.L3207:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3205
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1102(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3382
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCsl0fMY5Ezxl9_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3207
	jra .L3202
.L3384:
	moveq #0,%d1
	jra .L3213
.L3053:
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_36,-336(%a5)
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
	jcc .L3061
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
	jra .L3359
.L3380:
	sub.l %a6,%a6
	jra .L3202
.L3610:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	moveq #0,%d0
.L3131:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3623
.L3132:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3183
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3132
.L3623:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3133
	move.l %d3,-1178(%a5)
.L3129:
	tst.l %d1
	jne .L3624
.L3134:
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3368
.L3645:
	move.l %d1,%d4
	move.l -1178(%a5),%d5
	sub.l %a3,%a3
	clr.l -1182(%a5)
.L3152:
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
.L3137:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3625
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3137
	move.l %d5,%a0
	move.l %d4,%d0
.L3136:
	moveq #1,%d3
	cmp.l -1070(%a5),%d3
	jcc .L3139
	move.b 1(%a2),%d3
	moveq #0,%d7
	move.b %d3,%d7
	move.w %d7,%d6
	mulu.w #13,%d6
	move.l %d6,%a6
.L3151:
	moveq #3,%d6
	cmp.l -1070(%a5),%d6
	jcc .L3140
	cmp.l %a4,%d7
	jhi .L3143
	cmp.l %a4,%a6
	jhi .L3143
	tst.l %d0
	jne .L3626
.L3144:
	tst.b %d2
	jne .L3150
.L3637:
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3152
	move.l %d5,%a0
	jra .L3151
.L3197:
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
	jeq .L3379
	moveq #9,%d2
.L3200:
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
	jge .L3201
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3201
	move.l -1166(%a5),%a0
	move.l 3608(%a0),%d3
	moveq #39,%d4
	cmp.l %d3,%d4
	jcs .L3201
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
.L3201:
	move.l -1146(%a5),%d0
	cmp.l -1182(%a5),%d0
	jne .L3187
	move.l -1162(%a5),%a4
.L3221:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3221
	move.l %d0,-1052(%a5)
	move.l %a0,-1048(%a5)
.L3222:
	lea g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0,%a3
	move.l (%a3),-1102(%a5)
	tst.l -1102(%a5)
	jne .L3222
	move.l -1138(%a5),%a3
	move.l 8(%a3),%d5
.L3223:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3223
	move.l %d0,-1170(%a5)
	move.l %a0,-1044(%a5)
	move.l -766(%a5),%a3
	move.l -762(%a5),%a1
	moveq #2,%d0
	cmp.l %a1,%d0
	jcc .L3224
	move.b 2(%a3),%d2
	jeq .L3385
	and.l #255,%d2
	lea (16,%a3),%a0
	lea (-16,%a1),%a2
	moveq #0,%d1
	moveq #16,%d0
.L3227:
	cmp.l %d0,%a1
	jcs .L3627
	jeq .L3231
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3230
	moveq #1,%d4
	cmp.l %a2,%d4
	jcc .L3231
	cmp.b #63,%d3
	jhi .L3233
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3233
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3230
	cmp.b %d4,%d3
	jeq .L3230
.L3233:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	cmp.l %d2,%d1
	jne .L3227
.L3385:
	moveq #0,%d1
.L3225:
	moveq #7,%d7
	cmp.l %a1,%d7
	jcc .L3061
	moveq #0,%d0
	move.b 6(%a3),%d0
	lsl.l #8,%d0
	or.b 7(%a3),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L3236
	sub.l %d0,%a1
	moveq #63,%d1
	cmp.l %a1,%d1
	jcc .L3236
	add.l %d0,%a3
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3386
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1078(%a5),-(%sp)
	move.l -1094(%a5),-(%sp)
	pea -976(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -976(%a5),%d4
	moveq #0,%d0
	lea (16,%sp),%sp
.L3237:
	cmp.b #-1,%d2
	jeq .L3238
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
.L3238:
	move.l %a3,-870(%a5)
	moveq #32,%d7
	move.l %d7,-866(%a5)
	move.b %d3,-862(%a5)
	move.l %d4,-878(%a5)
	move.l %d0,-874(%a5)
	clr.b -861(%a5)
	moveq #1,%d0
	cmp.l %d5,%d0
	jcs .L3239
	move.w #48,%a3
	add.l -1138(%a5),%a3
	move.l %a3,-1098(%a5)
	pea -878(%a5)
	clr.l -(%sp)
	move.w %d5,%d0
	muls.w #60,%d0
	pea (%a3,%d0.l)
	jsr f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jeq .L3628
	move.l -1146(%a5),%a3
	move.l 4(%a3),%d3
	move.l 330(%a4),%d2
	jeq .L3242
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
.L3246:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l %d3,%d4
	jcc .L3247
	move.l %d4,%d3
.L3247:
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jls .L3246
	move.l -1174(%a5),-1102(%a5)
	move.l -1154(%a5),%a4
	move.l -1178(%a5),%a3
	clr.l 1200(%a3)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	clr.l -1186(%a5)
.L3244:
	clr.l 344(%a4)
	move.l -1142(%a5),%a3
	move.l 3608(%a3),%d0
	jeq .L3255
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
.L3256:
	move.l -1186(%a5),%d0
	lsl.l #3,%d0
	move.l -1174(%a5),%a2
	add.l %d0,%a2
	tst.l -1186(%a5)
	jne .L3629
.L3260:
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3266
.L3263:
	move.w 12(%a6),%d3
	moveq #0,%d4
	move.w %d3,%d4
	move.b 20(%a6),%d5
	cmp.b #1,%d5
	jls .L3267
	cmp.b #3,%d5
	jeq .L3268
	cmp.b #4,%d5
	jeq .L3267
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
.L3269:
	cmp.l (%a0),%d2
	jeq .L3630
.L3272:
	lea (36,%a0),%a0
	cmp.l %d0,%a0
	jne .L3269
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
	jeq .L3274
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
	jhi .L3631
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3281
.L3662:
	cmp.w #6,%d3
	jhi .L3281
	cmp.w #72,-1064(%a5)
	jhi .L3281
	move.l -1034(%a5),%a3
	move.l -1122(%a5),-(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	move.l 266(%a4),-1074(%a5)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jeq .L3632
	tst.w -1064(%a5)
	jne .L3633
.L3389:
	moveq #0,%d6
.L3290:
	tst.w -1094(%a5)
	jne .L3634
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
.L3288:
	move.l %a3,%d0
.L3282:
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
.L3283:
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jeq .L3284
.L3635:
	move.l -1150(%a5),14676040
	move.l %d6,14676052
	move.w %d5,14676056
	moveq #1,%d7
	moveq #3,%d3
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jne .L3635
.L3284:
	move.l -1122(%a5),%d2
	move.w #0,14676064
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d5,14676056
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3285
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
.L3273:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3281
.L3612:
	tst.b %d3
	jeq .L3192
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3194:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3377
	and.l #255,%d0
	add.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3194
.L3636:
	cmp.w #0,%a1
	jeq .L3191
	subq.l #1,%a1
	cmp.l -1178(%a5),%a1
	jls .L3191
	move.l %a1,-1178(%a5)
	jra .L3191
.L3630:
	cmp.b 18(%a0),%d1
	jne .L3272
	cmp.w 12(%a0),%d5
	jne .L3272
	move.w -1150(%a5),%d6
	cmp.w 14(%a0),%d6
	jne .L3272
	cmp.w 16(%a0),%d7
	jne .L3272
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3281
.L3629:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	move.l -1174(%a5),%a0
.L3261:
	cmp.w (%a0),%d0
	jle .L3262
	cmp.w 4(%a0),%d1
	jge .L3262
	cmp.w 2(%a0),%d2
	jle .L3262
	cmp.w 6(%a0),%d3
	jlt .L3263
.L3262:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3261
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3266
	jra .L3263
.L3377:
	move.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3194
	jra .L3636
.L3611:
	sub.l %d1,%d4
	move.l %d5,%a0
	add.l %d1,%d5
	clr.b %d2
	jra .L3188
.L3626:
	tst.b %d3
	jeq .L3192
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3147:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3369
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3147
.L3646:
	cmp.w #0,%a1
	jeq .L3144
	subq.l #1,%a1
	cmp.l -1182(%a5),%a1
	jls .L3144
	move.l %a1,-1182(%a5)
	tst.b %d2
	jeq .L3637
.L3150:
	tst.b -1150(%a5)
	jne .L3638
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
	jle .L3639
	move.w %a3,%d0
	muls.w #11,%d0
	move.w %d0,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d0,%d3
	move.w -1142(%a5),%d0
.L3163:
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
	jcs .L3640
	move.l %d2,%d5
	lsl.l #4,%d5
	move.l %d5,%a1
	sub.l %d2,%a1
	add.l %a1,%a1
	add.l -1130(%a5),%a1
	cmp.l -1162(%a5),%d2
	jne .L3641
.L3170:
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jeq .L3374
.L3647:
	cmp.b 339(%a3),%d5
	jeq .L3375
	moveq #1,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3179
	move.w #339,%a0
	sub.l -1170(%a5),%a0
	moveq #1,%d7
	sub.l -1170(%a5),%d7
	move.l %d7,-1170(%a5)
.L3178:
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
	jeq .L3183
	move.w %d6,%d2
	lsl.w #4,%d2
	cmp.w -1114(%a5),%d2
	jle .L3183
	tst.w %d3
	jle .L3642
	lea g_anon_49561d5744c8d52677516c3946be3f42_16,%a0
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
.L3648:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3128
	jra .L3643
.L3624:
	move.l -1178(%a5),%a1
	add.l %d1,%a1
	move.l -1178(%a5),%a0
	moveq #0,%d0
.L3135:
	cmp.b #12,(%a0)
	jeq .L3367
.L3644:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3134
	cmp.b #12,(%a0)
	jne .L3644
.L3367:
	move.l %d0,%d1
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3645
.L3368:
	move.l -1178(%a5),%a0
	clr.l -1182(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3136
.L3369:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3147
	jra .L3646
.L3625:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d2
	jra .L3136
.L3641:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %a2,%d5
	move.l -1090(%a5),%a0
.L3175:
	cmp.w (%a0),%d5
	jle .L3176
	cmp.w 4(%a0),%d6
	jge .L3176
	move.w %d3,%d7
	add.w %d4,%d7
	cmp.w 2(%a0),%d7
	jle .L3176
	cmp.w 6(%a0),%d3
	jge .L3176
	move.w 18(%a0),%d3
	sub.w %d4,%d3
.L3176:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L3175
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jne .L3647
.L3374:
	move.w #338,%a0
	clr.l -1170(%a5)
	jra .L3178
.L3642:
	moveq #1,%d3
	lea g_anon_49561d5744c8d52677516c3946be3f42_16,%a0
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
	jra .L3648
.L3379:
	moveq #11,%d2
	jra .L3200
.L3376:
	move.l -1170(%a5),%a0
	clr.l -1178(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3188
.L3620:
	tst.b 18(%a0)
	jne .L3313
	cmp.w #16,12(%a0)
	jne .L3313
	cmp.w 14(%a0),%d1
	jne .L3313
	cmp.w 16(%a0),%d3
	jne .L3313
	move.l -16(%a0),%d5
	move.l -12(%a0),%d3
	move.l -8(%a0),-1162(%a5)
	move.l -4(%a0),%a3
	move.l -1162(%a5),%d4
	add.l %d4,%d4
	move.l %d4,-1190(%a5)
.L3314:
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
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip,%a0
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
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3281
.L3639:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jge .L3161
	move.w -1142(%a5),%d0
.L3161:
	cmp.w %a0,%d0
	jle .L3162
	move.w %a0,%d0
.L3162:
	move.w %a3,%d2
	muls.w #11,%d2
	move.w %d2,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d2,%d3
	jra .L3163
.L3638:
	move.l -1186(%a5),%a0
	move.b 2(%a0),%d2
	move.l -1174(%a5),%a0
	addq.l #6,%a0
	moveq #0,%d0
	move.l -1074(%a5),%a1
.L3154:
	cmp.b 12(%a0),%d2
	jeq .L3649
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3154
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
	jle .L3585
.L3657:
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
.L3166:
	move.l (%a0),%a2
	cmp.w #0,%a2
	jeq .L3373
	moveq #5,%d1
	cmp.l 4(%a0),%d1
	jcc .L3160
	clr.w %d1
	move.b 5(%a2),%d1
.L3172:
	addq.l #1,%d5
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3173
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3173
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3184
	moveq #8,%d2
.L3185:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d3
	jge .L3173
	move.w %d3,%d2
	add.w %d4,%d2
	cmp.w %d7,%d2
	jle .L3173
	move.w %a4,%d3
	add.w %d7,%d3
.L3173:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d5
	jne .L3166
	move.l -1070(%a5),%d1
	jra .L3163
.L3373:
	moveq #50,%d1
	jra .L3172
.L3184:
	cmp.w #16,%d2
	jls .L3185
	moveq #16,%d2
	jra .L3185
.L3268:
	move.l 246(%a4),%a0
	lea (16,%a0),%a1
	move.l %a0,%d0
	add.l #1168,%d0
.L3270:
	cmp.l #g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_9,(%a1)
	jeq .L3650
.L3311:
	lea (36,%a1),%a1
	cmp.l %d0,%a1
	jne .L3270
	pea 20.w
	pea 246(%a4)
	lea (-1030,%a5),%a0
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1029(%a5)
	jeq .L3281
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
	jcs .L3285
	muls.w #36,%d0
	move.l 246(%a4),%a1
	add.l %d0,%a1
	move.l #g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_9,16(%a1)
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
.L3312:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3281
.L3650:
	tst.b 18(%a1)
	jne .L3311
	cmp.w #16,12(%a1)
	jne .L3311
	cmp.w 14(%a1),%d3
	jne .L3311
	tst.w 16(%a1)
	jne .L3311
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3281
.L3375:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1170(%a5)
	jra .L3178
.L3386:
	moveq #0,%d4
	moveq #0,%d0
	jra .L3237
.L3628:
	move.l -1178(%a5),%a3
	move.l 1200(%a3),-1186(%a5)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	tst.l -1186(%a5)
	jeq .L3244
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
.L3245:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	move.l -1134(%a5),-(%sp)
	jsr f__RNvMs0_NtCsl0fMY5Ezxl9_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3249
	move.w (%a3),%a4
	move.w 2(%a3),%d6
	move.w 4(%a3),-1166(%a5)
	move.w 6(%a3),%d5
	move.w %a4,%d2
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3651
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3652
.L3251:
	asr.w #4,%d0
	cmp.w -1166(%a5),%d0
	jle .L3252
	move.w -1166(%a5),%d0
.L3252:
	move.w %d6,%d3
	jmi .L3653
	move.w %d5,%d1
	cmp.w #179,%d5
	jgt .L3387
.L3661:
	move.w %d5,-1174(%a5)
.L3254:
	cmp.w %d2,%d0
	jle .L3249
	cmp.w %d3,%d1
	jgt .L3654
.L3249:
	lea (30,%a3),%a3
	addq.l #1,%d7
	cmp.l -1154(%a5),%a3
	jne .L3245
	move.l -1082(%a5),%a4
	jra .L3244
.L3395:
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
	jne .L3336
.L3622:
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
	jls .L3343
	moveq #56,%d7
	clr.w %d0
	jra .L3349
.L3394:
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jeq .L3281
	jra .L3621
.L3383:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3655
.L3649:
	lsl.l #4,%d0
	lea (-726,%a5),%a0
	lea (%a0,%d0.l),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L3656
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3160
	clr.w %d4
	move.b 5(%a0),%d4
.L3156:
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
	jhi .L3167
.L3669:
	moveq #8,%d0
.L3168:
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3670:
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
	jgt .L3657
.L3585:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jlt .L3658
	cmp.w %a0,%d0
	jgt .L3659
.L3165:
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
.L3663:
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
	jra .L3166
.L3609:
	and.l #255,%d0
	move.l %d0,-1186(%a5)
	moveq #9,%d1
	cmp.l %a3,%d1
	jcc .L3061
	move.l -1182(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a3,%d0
	jhi .L3106
	move.w #16,%a6
	move.w #1,%a2
	move.l %d6,%a1
	move.l %a0,-1170(%a5)
	move.l %a4,-1174(%a5)
	move.l -1166(%a5),%a4
.L3104:
	move.l %a3,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3106
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3107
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
.L3107:
	cmp.l -1186(%a5),%a2
	jeq .L3660
.L3105:
	addq.l #1,%a2
	move.l -1170(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	add.l %a6,%d0
	lea (16,%a6),%a6
	cmp.l %a3,%d0
	jls .L3104
.L3106:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3653:
	clr.w %d3
	move.w %d5,%d1
	cmp.w #179,%d5
	jle .L3661
.L3387:
	move.w #180,%d1
	move.w %d1,-1174(%a5)
	jra .L3254
.L3652:
	add.w #15,%d0
	jra .L3251
.L3651:
	clr.w %d2
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3251
	jra .L3652
.L3654:
	tst.l -1162(%a5)
	jeq .L3242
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
.L3258:
	move.l %d3,%d2
	sub.l %a2,%d2
	cmp.l %d2,%d4
	jcc .L3259
	move.l %d4,%d2
.L3259:
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jcs .L3258
	move.l -1074(%a5),%a3
	move.l -1070(%a5),%d7
	move.w -1064(%a5),%d6
	move.w -1060(%a5),%d5
	moveq #39,%d2
	cmp.l -1186(%a5),%d2
	jcs .L3249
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
	jra .L3249
.L3344:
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
	jra .L3338
.L3631:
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3281
	jra .L3662
.L3614:
	tst.b %d0
	jne .L3115
	clr.b -1150(%a5)
	jra .L3118
.L3659:
	move.w %a0,%d0
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
	jra .L3663
.L3658:
	move.w -1142(%a5),%d0
	cmp.w %a0,%d0
	jle .L3165
	jra .L3659
.L3621:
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
.L3330:
	tst.l %d2
	jeq .L3595
	move.l %d7,%d0
	add.l %d2,%d0
	move.l %d7,%a0
	moveq #0,%d3
.L3332:
	move.l %d3,%d5
	addq.l #1,%d3
	cmp.b #10,(%a0)
	jeq .L3664
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L3332
.L3595:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
	move.l -1150(%a5),%d3
	add.l %a3,%d3
	lea (36,%sp),%sp
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #0,14676068
	move.w #0,14676066
	move.w #0,14676064
	move.w #0,14676070
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3285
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
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip,%a0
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
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3281
.L3613:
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
	jhi .L3057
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
.L3062:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
.L3063:
.L3517:
	cmp.w #0,%a2
	jeq .L3363
	cmp.b -1182(%a5),%d6
	jcc .L3363
	moveq #0,%d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3665
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3068:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3666
	cmp.b #-1,(%a0)
	jne .L3070
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3068
	move.b -1182(%a5),%d6
.L3064:
.L3363:
	move.l %a6,%a2
.L3074:
	cmp.l -1130(%a5),%a6
	jeq .L3667
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3363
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
	jeq .L3363
	tst.b %d3
	jeq .L3363
	move.w -924(%a5),%d1
	moveq #0,%d0
	move.b -1166(%a5),%d0
	mulu.w -1174(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1166(%a5)
.L3073:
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
	jlt .L3077
	move.w -1142(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3078
	move.w %d3,%d1
.L3078:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3077
	move.w %d4,%d3
.L3077:
	cmp.w #171,%d2
	jgt .L3364
	cmp.w #8,%d2
	jge .L3081
	moveq #8,%d2
.L3081:
	tst.l -1122(%a5)
	jne .L3668
.L3080:
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
.L3681:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
	jra .L3517
.L3656:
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
	jls .L3669
.L3167:
	cmp.w #16,%d0
	jls .L3168
	moveq #16,%d0
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3670
.L3230:
	moveq #2,%d6
	cmp.l %a2,%d6
	jcc .L3234
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #6,%d1
	jra .L3225
.L3664:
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
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
	add.l -1070(%a5),%d4
	lea (36,%sp),%sp
	move.l %d3,%d7
	jra .L3330
.L3315:
	move.l %d2,%d3
	add.l %d4,%d3
	moveq #0,%d0
.L3317:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3671
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3317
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
.L3321:
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
.L3326:
	move.l %d7,%a0
	moveq #0,%d0
.L3327:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3672
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3327
.L3596:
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
	jra .L3316
.L3672:
	move.l -1162(%a5),%a1
	sub.l %d0,%a1
	move.l %d7,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l -1162(%a5),%d3
	add.l %d7,%d3
	cmp.l -1162(%a5),%d0
	jeq .L3596
	move.l %a0,%d7
	move.l %a1,-1162(%a5)
	move.l %d7,%a0
	moveq #0,%d0
	jra .L3327
.L3660:
	move.l %a1,%d6
	move.l -1174(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3096
	move.l -1166(%a5),%a3
	lea (3612,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-960,%d3
.L3099:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3100:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3102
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
	jne .L3100
.L3102:
	lea (16,%a3),%a3
	cmp.l %d6,%d4
	jeq .L3096
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3100
.L3274:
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
	jne .L3397
	cmp.l #2097151,%d2
	jhi .L3397
	move.l %d0,-(%sp)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3281
	move.l -1034(%a5),%d0
	clr.l -1122(%a5)
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jra .L3283
.L3382:
	move.l %a0,%a6
	jra .L3202
.L3671:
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
	jne .L3673
.L3319:
	move.l %d7,-(%sp)
	move.l -1150(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	cmp.l -1166(%a5),%d0
	jls .L3321
.L3675:
	move.l %d0,-1166(%a5)
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
	jra .L3326
.L3667:
	cmp.w #2,222(%a4)
	jne .L3058
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3665:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3068
.L3673:
	move.l %d3,%d1
	move.l -1150(%a5),-1130(%a5)
.L3320:
	move.l -1130(%a5),%a0
	moveq #0,%d0
.L3322:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3674
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3322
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
	jls .L3321
	jra .L3675
.L3397:
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l %a0,%d0
	move.l %d0,-1122(%a5)
	pea (%a0,%d0.l)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3281
	move.l -1034(%a5),%a3
	moveq #0,%d0
	move.w -1164(%a5),%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	tst.b -1102(%a5)
	jeq .L3676
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr mirror
	lea (16,%sp),%sp
	move.l %a3,%d0
	jra .L3282
.L3070:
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
	jle .L3071
	move.w %d0,%d1
.L3071:
	add.w -846(%a5),%d0
	cmp.w -1178(%a5),%d0
	jle .L3072
	move.w -1178(%a5),%d0
.L3072:
	cmp.w %d1,%d0
	jle .L3517
	tst.b %d3
	jeq .L3517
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
	jra .L3073
.L3676:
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
	jra .L3282
.L3674:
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
	jls .L3324
	move.l %d0,-1166(%a5)
.L3324:
	move.l -1130(%a5),%d1
	add.l %d7,%d1
	tst.l -1150(%a5)
	jeq .L3392
	move.l -1150(%a5),%d7
	move.l -1122(%a5),-1130(%a5)
	move.l -1130(%a5),%a0
	moveq #0,%d0
	jra .L3322
.L3632:
	tst.w -1064(%a5)
	jeq .L3389
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3298:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3299:
	tst.l %d4
	jeq .L3391
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3677
	cmp.l %a1,%d3
	jeq .L3290
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3299
.L3634:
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
.L3301:
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
.L3304:
	move.w %d3,%d2
	addq.w #1,%d3
	move.w %d4,%a0
	move.w %d1,%d4
	asr.w #4,%d4
	add.w %d5,%d1
	move.w %d3,%d6
	and.w #15,%d6
	jeq .L3398
	cmp.w %a0,%d4
	jne .L3304
.L3398:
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
	jeq .L3306
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jlt .L3678
.L3593:
	move.l -1166(%a5),%d2
.L3679:
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
	jra .L3288
.L3678:
	move.w -1150(%a5),%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	move.w %d3,%d7
.L3308:
	move.w %d0,%d1
	add.w %d5,%d0
	eor.w %d0,%d1
	cmp.w #15,%d1
	jhi .L3309
	addq.w #1,%d7
	cmp.w -1094(%a5),%d7
	jne .L3308
	move.l -1166(%a5),%d2
	jra .L3679
.L3309:
	cmp.w -1094(%a5),%d7
	jge .L3593
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
	jra .L3304
.L3306:
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait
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
	jge .L3593
	jra .L3678
.L3392:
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
	jls .L3321
	jra .L3675
.L3633:
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3293:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3294:
	tst.l %d4
	jeq .L3390
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3680
	cmp.l %a1,%d3
	jeq .L3290
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3294
.L3677:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3302:
	move.l -1106(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr memcpy
	addq.l #1,%d6
	move.l %d4,%d1
	lea (12,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3310
	move.l -1166(%a5),%d1
.L3310:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3290
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3299
.L3391:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3302
.L3680:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3295:
	pea 5.w
	move.l -1070(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr mirror
	addq.l #1,%d6
	move.l %d4,%d1
	lea (16,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3297
	move.l -1166(%a5),%d1
.L3297:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3290
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3294
.L3390:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3295
.L3364:
	move.w #172,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3681
.L3668:
	addq.w #4,%d0
	move.w %d0,-1134(%a5)
.L3082:
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
.L3083:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3682
.L3084:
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
	jge .L3085
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3683
.L3086:
	cmp.w #9,%d0
	jgt .L3085
	move.l -1106(%a5),%d5
	cmp.w #168,%d2
	jhi .L3684
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
	jra .L3083
.L3085:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3080
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3084
.L3682:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3084
.L3683:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3086
.L3684:
	addq.w #3,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3681
.L3234:
	pea g_anon_49561d5744c8d52677516c3946be3f42_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3666:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3224:
	pea g_anon_49561d5744c8d52677516c3946be3f42_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3627:
	pea g_anon_49561d5744c8d52677516c3946be3f42_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3192:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3231:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3285:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3236:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3239:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3242:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3618:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3619:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3220:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3140:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3143:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3061:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3057:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3608:
	pea g_anon_f24d462d7c0dbbb1d056761fdec02186_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3097:
	pea g_anon_49561d5744c8d52677516c3946be3f42_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3205:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3111:
	pea g_anon_49561d5744c8d52677516c3946be3f42_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3640:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3179:
	pea g_anon_49561d5744c8d52677516c3946be3f42_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3160:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3139:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3264:
	pea g_anon_49561d5744c8d52677516c3946be3f42_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3343:
	pea g_anon_49561d5744c8d52677516c3946be3f42_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3340:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d4
.L3686:
	tst.l 68(%sp)
	jeq .L3685
	move.l 2240(%a1),%d3
	move.l 68(%sp),%d2
	add.l %a0,%d2
	move.l %d3,%d1
.L3694:
	addq.l #1,%a0
	cmp.l #1999,%d1
	jhi .L3695
	move.b -1(%a0),%d0
	cmp.b #32,%d0
	jcc .L3696
	moveq #32,%d0
.L3696:
	move.b %d0,(%a1,%d1.l)
	move.l 2240(%a1),%d1
	addq.l #1,%d1
	move.l %d1,2240(%a1)
.L3695:
	cmp.l %d2,%a0
	jne .L3694
	cmp.l %d1,%d3
	jcc .L3685
	move.l 2244(%a1),%d0
	moveq #39,%d2
	cmp.l %d0,%d2
	jcs .L3685
	move.l 60(%sp),%d6
	subq.l #4,%d6
	cmp.l #2000,%d1
	jhi .L3698
	move.l %d1,%a3
	sub.l %d3,%a3
	lea (%a1,%d3.l),%a0
	moveq #1,%d2
	cmp.l 60(%sp),%d2
	jcc .L3690
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	moveq #3,%d2
	cmp.l 60(%sp),%d2
	jcc .L3691
	cmp.l %d6,%d5
	jhi .L3699
.L3693:
	mulu.w #13,%d5
	cmp.l %d6,%d5
	jhi .L3699
	tst.b %d7
	jne .L3700
	cmp.w #0,%a3
	jne .L3724
.L3713:
	move.w #1,%a3
.L3701:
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
	jls .L3685
	moveq #39,%d3
	cmp.l %d0,%d3
	jcs .L3685
.L3697:
	cmp.l #2000,%d1
	jhi .L3698
	move.l %d1,%a3
	sub.l %d2,%a3
	lea (%a1,%d2.l),%a0
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	cmp.l %d6,%d5
	jhi .L3699
	move.l %d2,%d3
	jra .L3693
.L3685:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3700:
	cmp.w #0,%a3
	jeq .L3713
	add.l %a1,%d1
	move.l %d1,40(%sp)
	moveq #0,%d2
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3704:
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jhi .L3705
.L3726:
	lea (4,%a2),%a5
.L3706:
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jhi .L3725
.L3707:
	addq.l #1,%a0
	addq.l #1,%a4
	cmp.l 40(%sp),%a0
	jeq .L3701
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jls .L3726
.L3705:
	and.l #255,%d1
	lea 4(%a2,%d1.l),%a5
	cmp.b #32,%d5
	jne .L3706
	move.l %a4,44(%sp)
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jls .L3707
.L3725:
	tst.l 44(%sp)
	jne .L3708
	move.l %a4,44(%sp)
.L3708:
	move.l 44(%sp),%a3
	cmp.w #0,%a3
	jne .L3701
	move.w #1,%a3
	jra .L3701
.L3698:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_39_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3724:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3699:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3691:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3690:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 35(%sp),19(%sp)
.L3728:
	moveq #0,%d0
	move.b 27(%sp),%d0
	add.l %d0,%d0
	move.w .L3731(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3731:
	.word .L3727-.L3731
	.word .L3737-.L3731
	.word .L3736-.L3731
	.word .L3735-.L3731
	.word .L3734-.L3731
	.word .L3733-.L3731
	.word .L3727-.L3731
	.word .L3732-.L3731
	.word .L3727-.L3731
.L3730:
.L3727:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3733:
	pea 201.w
	pea 45.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_26_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_27_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_28_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_29_llvm_11859364935115470481,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
.L3732:
	pea 200.w
	pea 11.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_30_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_11_llvm_11859364935115470481,36(%sp)
.L3749:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
.L3737:
	tst.b 31(%sp)
	jeq .L3748
	pea 203.w
	pea 20.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_8_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_9_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3741:
	pea 206.w
	pea 11.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3750:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_11_llvm_11859364935115470481,36(%sp)
	jra .L3749
.L3736:
	pea 201.w
	pea 16.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_12_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_13_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_14_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3742
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_16_llvm_11859364935115470481,%d0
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
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_9_llvm_11859364935115470481,36(%sp)
.L3751:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
.L3735:
	pea 255.w
	pea 39.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_17_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_18_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_19_llvm_11859364935115470481,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
.L3734:
	pea 201.w
	pea 43.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_20_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_21_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_22_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_23_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_24_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_25_llvm_11859364935115470481,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add
.L3748:
	pea 200.w
	pea 5.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_7_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3750
.L3742:
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_15_llvm_11859364935115470481,%d0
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
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_9_llvm_11859364935115470481,36(%sp)
	jra .L3751
	.size	f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-540
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3753:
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
	jne .L3866
.L3755:
	movem.l -580(%a5),#23804
	unlk %a5
	rts
.L3866:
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
	jsr f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3756
	cmp.b #8,%d2
	jne .L3755
	pea 255.w
	pea 18.w
	pea g_anon_f24d462d7c0dbbb1d056761fdec02186_21
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	lea (24,%sp),%sp
	moveq #2,%d0
	cmp.l 40(%a4),%d0
	jcc .L3757
	move.l 36(%a4),%a0
	move.b 2(%a0),%d4
	jeq .L3755
	and.l #255,%d4
	moveq #0,%d2
	lea f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,%a2
.L3760:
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
	jeq .L3755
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
	jne .L3760
	jra .L3755
.L3756:
	lea g__RNvNtCs0JnHbfify7U_10amiga_game5check5RIGHT,%a2
	sub.l %a6,%a6
	clr.l -504(%a5)
.L3761:
	pea 14.w
	move.l %a6,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game5check5ASKED,%a0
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
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game5check5ASKED,%a0
	move.l (%a0),%d2
	tst.l %d2
	jeq .L3829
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
	jne .L3763
	moveq #-1,%d5
	cmp.l %d2,%d5
	jne .L3763
	move.l %d4,%d0
	add.l %d3,%d0
	lsl.l #5,%d4
	sub.l %d0,%d4
	moveq #1,%d0
	move.l %d0,-540(%a5)
	clr.l -536(%a5)
.L3764:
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
	jmi .L3769
.L3875:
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
	jlt .L3771
.L3876:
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
	jne .L3761
.L3877:
	moveq #0,%d3
	clr.l -536(%a5)
	move.l #memset,%d4
	lea (-160,%a5),%a0
	move.l %a0,-532(%a5)
	move.l %a4,-508(%a5)
.L3773:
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
.L3774:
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
.L3775:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3775
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l #160,%d0
	jhi .L3777
	cmp.l %d6,%d0
	jcs .L3777
	cmp.l -524(%a5),%d2
	jhi .L3867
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
.L3780:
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
	jne .L3781
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3780
.L3782:
	cmp.w #160,%a6
	jhi .L3868
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3869
.L3784:
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3774
.L3879:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3773
	move.l -508(%a5),%a4
	move.l -536(%a5),%d0
	add.l -504(%a5),%d0
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+220
	lea stack,%a0
	moveq #0,%d0
.L3776:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3870
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3776
	move.w #10240,%d0
.L3789:
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+222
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
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_25,%a0
	moveq #0,%d1
.L3790:
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jne .L3791
.L3796:
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3871
.L3792:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3805
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	move.l 16(%a2),%d0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 20(%a2),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_27,%a0
	moveq #0,%d1
.L3798:
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3799
.L3804:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3872
.L3800:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3805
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
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a2
	move.w 168(%a2),%d3
	move.w 152(%a2),%d1
	clr.l -260(%a5)
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_28,%a1
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_28+38,%d4
	lea (24,%sp),%sp
	moveq #0,%d0
.L3806:
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L3807
	lea (%a5,%d0.l),%a0
	move.b (%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3807:
	addq.l #1,%a1
	cmp.l %d4,%a1
	jne .L3806
	tst.w %d1
	jne .L3808
	moveq #1,%d1
.L3808:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	mulu.w #50,%d3
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3805
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w 184(%a2),%d1
	move.w g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+226,%d0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_29,%a0
	moveq #0,%d1
.L3809:
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3810
.L3815:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3873
.L3811:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3805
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
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+222,%a0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_33,-352(%a5)
	moveq #14,%d7
	move.l %d7,-348(%a5)
	moveq #0,%d0
	move.w %a0,%d0
	move.l %d0,-344(%a5)
	clr.l -260(%a5)
	lea (-376,%a5),%a2
	lea (36,%a2),%a6
	lea (28,%sp),%sp
.L3816:
	move.l 4(%a2),%d0
	jne .L3817
.L3821:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	lea (12,%a2),%a2
	addq.l #8,%sp
	cmp.l %a2,%a6
	jne .L3816
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3805
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+220,%d1
	move.w g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+224,%d0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_34,%a0
	moveq #0,%d1
.L3822:
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3823
.L3828:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3874
.L3824:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3805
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
.L3829:
	clr.l -540(%a5)
	moveq #0,%d4
	moveq #32,%d7
	move.l %d7,-536(%a5)
.L3762:
	tst.l %d3
	jne .L3764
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
	jpl .L3875
.L3769:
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
	jge .L3876
.L3771:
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
	jne .L3761
	jra .L3877
.L3763:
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
	jeq .L3765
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
	jeq .L3766
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w %d3,%a0
	move.l %a0,-(%sp)
	jsr __modsi3
	addq.l #8,%sp
	add.l %d0,%d5
.L3766:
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
	jra .L3762
.L3765:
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
	jra .L3762
.L3869:
	move.l %a3,%d1
	add.l %d3,%d1
.L3785:
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jne .L3878
.L3786:
	addq.l #1,%a3
	cmp.l %d1,%a3
	jeq .L3784
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jeq .L3786
.L3878:
	addq.l #1,-536(%a5)
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3774
	jra .L3879
.L3781:
	addq.l #1,-536(%a5)
	jra .L3782
.L3870:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+222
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
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 8(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_25,%a0
	moveq #0,%d1
	jra .L3790
.L3791:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3794:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3795
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3795:
	cmp.l %d1,%a0
	jne .L3794
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3792
.L3871:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jeq .L3796
	jra .L3791
.L3799:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3802:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3803
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3803:
	cmp.l %d1,%a0
	jne .L3802
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3800
.L3872:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3804
	jra .L3799
.L3810:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3813:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3814
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3814:
	cmp.l %d1,%a0
	jne .L3813
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3811
.L3873:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3815
	jra .L3810
.L3817:
	move.l (%a2),%a1
	move.l %a1,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3819:
	addq.l #1,%a1
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3820
	lea (%a5,%d0.l),%a0
	move.b -1(%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3820:
	cmp.l %d1,%a1
	jne .L3819
	jra .L3821
.L3823:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3826:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3827
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3827:
	cmp.l %d1,%a0
	jne .L3826
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3824
.L3874:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3828
	jra .L3823
.L3868:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3867:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3777:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3757:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3805:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L3881:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L3882
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L3882
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L3887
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
.L3882:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3887:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game:
	link.w %a5,#-52
	movem.l #15418,-(%sp)
	move.b 19(%a5),%d5
.L3889:
	move.w g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+16
	clr.w %d3
	move.b %d5,%d3
	move.w %d3,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN
	moveq #2,%d4
	lea f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select,%a3
	move.w %d3,-38(%a5)
	moveq #0,%d3
	move.l 12(%a5),-50(%a5)
.L3890:
	move.l %d3,-(%sp)
	move.l -50(%a5),-(%sp)
	jsr (%a3)
	move.b %d0,%d2
	addq.l #8,%sp
	jne .L3916
.L3896:
	moveq #1,%d3
	cmp.l %d4,%d3
	jne .L3902
	move.l -50(%a5),%a0
	clr.b 8(%a0)
	move.l 8(%a5),%a0
	clr.w %d3
	move.b 100(%a0),%d3
	clr.b %d2
.L3894:
	move.w %d3,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+14
	move.b %d2,%d0
	movem.l -84(%a5),#23612
	unlk %a5
	rts
.L3916:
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
	jeq .L3892
	cmp.l 2(%a0),%a4
	jeq .L3917
.L3892:
	move.w #2,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
	move.l -50(%a5),%a0
	tst.b 8(%a0)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l (%a0,%d0.l),%a2
	cmp.w #0,%a2
	jeq .L3898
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
	jne .L3898
	move.l 32(%a2),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jne .L3900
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
	jne .L3896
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
	jne .L3896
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
	jne .L3896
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
	jne .L3896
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
	jne .L3896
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
	jne .L3896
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
	jne .L3896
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
	jne .L3896
	move.l 8(%a5),%a0
	move.l 88(%a0),-(%sp)
	move.l 84(%a0),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	pea 512.w
	move.l -36(%a5),-(%sp)
	move.l -50(%a5),-(%sp)
	jsr f__RINvNtCsgYLzP5Ilkd8_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs0JnHbfify7U_10amiga_game
	lea (28,%sp),%sp
	cmp.l #65535,%d0
	jhi .L3896
	move.l %d0,%d1
	lsr.l #8,%d1
	move.l %d3,%a0
	move.w %d0,(%a0)
	move.l %a4,2(%a0)
.L3897:
	cmp.b #1,%d1
	jne .L3896
	move.l %d3,%a0
	cmp.b 1(%a0),%d5
	jne .L3896
	move.w -38(%a5),%d3
	move.l 8(%a5),%a0
	move.b %d5,100(%a0)
	move.w %d3,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+14
	move.b %d2,%d0
	movem.l -84(%a5),#23612
	unlk %a5
	rts
.L3902:
	moveq #1,%d4
	move.l %d3,-(%sp)
	move.l -50(%a5),-(%sp)
	jsr (%a3)
	move.b %d0,%d2
	addq.l #8,%sp
	jeq .L3896
	jra .L3916
.L3898:
	move.w #0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
.L3900:
	move.l -50(%a5),-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L3896
.L3917:
	move.w #2,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+4
	jra .L3897
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game
	.section	.text.f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game, @function
f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game:
	lea (-32,%sp),%sp
	movem.l #8244,-(%sp)
	move.l %a0,%a2
	move.l 52(%sp),%a5
	move.b 71(%sp),18(%sp)
.L3919:
	move.l 60(%sp),-(%sp)
	move.l 88(%a5),-(%sp)
	move.l 84(%a5),-(%sp)
	lea (44,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b 61(%sp),%d2
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game
	lea (28,%sp),%sp
	tst.b %d0
	jeq .L3922
	move.l 32(%sp),22(%sp)
	tst.b 18(%sp)
	jne .L3923
	move.l 36(%sp),18(%sp)
	clr.b 27(%sp)
	btst #0,46(%sp)
	jeq .L3923
	moveq #0,%d0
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
.L3920:
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3922:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3923:
	move.l 22(%sp),18(%sp)
	move.b #1,27(%sp)
	moveq #0,%d0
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
	jra .L3920
	.size	f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game, .-f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5begin_llvm_9155027622243813452,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5begin_llvm_9155027622243813452, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5begin_llvm_9155027622243813452:
	link.w %a5,#-24
	movem.l #12346,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L3928:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a4
	move.l 94(%a4),-(%sp)
	move.l 90(%a4),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%a0
	move.b -6(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #5,%d1
	jeq .L3929
	cmp.b #10,%d1
	jeq .L3929
	sub.l %a1,%a1
.L3930:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L3931
	move.w %d2,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a4
	lea 110(%a4,%d0.l),%a3
	tst.l (%a3)
	jeq .L3974
.L3933:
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
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L3938
.L3975:
	move.b -17(%a5),-23(%a5)
.L3939:
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3929:
	move.b -2(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a1
	jeq .L3930
	move.l -16(%a5),%a0
	jra .L3930
.L3974:
	move.l %a0,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	cmp.b #8,%d1
	jeq .L3935
	cmp.b #9,%d1
	jeq .L3935
	move.l 12(%a5),%a4
	move.l 20(%a4),%a0
	move.l 16(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3936
	move.l 12(%a5),%a4
	move.l 12(%a4),%d1
	lea (%a0,%d0.l),%a6
	move.l %a6,20(%a4)
	tst.l %d1
	jeq .L3936
.L3971:
	move.l %d1,%d0
	add.l %a0,%d0
.L3940:
	move.l %d0,(%a3)
.L3976:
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
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L3975
.L3938:
	move.l 8(%a5),%a6
	move.w #1,(%a6)
	move.l %d2,2(%a6)
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3935:
	move.l 12(%a5),%a4
	move.l 8(%a4),%a0
	move.l 4(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3941
	move.l 12(%a5),%a6
	move.l (%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,8(%a6)
	tst.l %d1
	jne .L3971
.L3941:
	move.l 12(%a5),%a4
	move.l 12(%a4),%d1
	cmp.l #2097151,%d1
	jhi .L3943
	move.l 20(%a4),%a0
	move.l 16(%a4),%d3
	sub.l %a0,%d3
	cmp.l %d0,%d3
	jcs .L3943
	add.l %a0,%d0
	move.l %d0,20(%a4)
	tst.l %d1
	jne .L3971
.L3943:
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
.L3936:
	move.l 12(%a5),%a6
	move.l 8(%a6),%a0
	move.l 4(%a6),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3943
	move.l 12(%a5),%a4
	move.l (%a4),%d1
	add.l %a0,%d0
	move.l %d0,8(%a4)
	tst.l %d1
	jeq .L3943
	move.l %d1,%d0
	add.l %a0,%d0
	move.l %d0,(%a3)
	jra .L3976
.L3931:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5begin_llvm_9155027622243813452, .-f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5begin_llvm_9155027622243813452
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-56(%a5)
.L3978:
	tst.w (%a2)
	jne .L3979
	move.l 90(%a2),-52(%a5)
	move.l 94(%a2),-48(%a5)
	moveq #9,%d0
	cmp.l -48(%a5),%d0
	jcc .L3980
	move.l -52(%a5),%a0
	move.b 9(%a0),%d0
	jne .L4027
.L3981:
	move.b 366(%a2),%d0
	and.b #1,%d0
	clr.b 366(%a2)
	tst.b %d0
	jne .L4028
.L4002:
.L3977:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4027:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	lea (430,%a2),%a0
	move.l %a0,-60(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	clr.l -64(%a5)
.L3983:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L4029
.L3985:
	cmp.l %d2,%d1
	jeq .L3981
.L3984:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L3983
.L3990:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_4_llvm_9155027622243813452
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4029:
	tst.b -64(%a0)
	jne .L3985
	move.l %d2,-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4003
	cmp.b #9,%d0
	jne .L4030
	btst #0,108(%a2)
	jeq .L4004
	move.b -5(%a5),%d0
	cmp.b 109(%a2),%d0
	jeq .L4005
.L4004:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L3986:
	move.l -64(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L3988
	move.b 108(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 109(%a2),-35(%a5)
	move.l -60(%a5),%a0
	add.l -64(%a5),%a0
	move.l %a0,-60(%a5)
.L3989:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L3990
	move.l -60(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-60(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L4031
.L3991:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L3989
.L3988:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 362(%a2),%d0
	jcs .L3977
	move.l %d2,-(%sp)
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5begin_llvm_9155027622243813452
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L3977
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L4000
	lea (%a2,%d2.l),%a0
	tst.b 367(%a0)
	jne .L3977
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
.L3997:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L3979:
	clr.l -(%sp)
	pea 1024.w
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L3977
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,362(%a2)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4028:
	moveq #24,%d0
	add.l -56(%a5),%d0
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
.L4030:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L3986
.L4031:
	move.l -60(%a5),%a0
	tst.b -64(%a0)
	jne .L3991
	move.l -64(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4006
	cmp.b #9,%d0
	jne .L4007
	tst.b -36(%a5)
	jeq .L4009
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L4032
.L4009:
	moveq #3,%d0
.L3994:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L3991
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L3989
	jra .L3988
.L4005:
	clr.l -40(%a5)
	jra .L3986
.L4032:
	moveq #0,%d0
.L3992:
	cmp.l -40(%a5),%d0
	jge .L3994
	move.l -64(%a5),%d2
	jra .L3994
.L4003:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L3986
.L4007:
	moveq #2,%d0
	jra .L3992
.L4006:
	moveq #1,%d0
	jra .L3992
.L4000:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3980:
	pea g_anon_49561d5744c8d52677516c3946be3f42_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L4034:
	moveq #0,%d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L4035
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4057
	move.l %a5,%d0
	add.l #367,%d0
	add.l 28(%sp),%d0
	move.l %d0,6(%sp)
.L4039:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L4040
	cmp.b #2,%d0
	jeq .L4041
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4058
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5begin_llvm_9155027622243813452
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L4039
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	moveq #0,%d0
.L4049:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4035:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	moveq #0,%d0
	jra .L4049
.L4040:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452
	addq.l #8,%sp
	tst.l %d0
	jeq .L4059
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4041:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	moveq #0,%d0
	jra .L4049
.L4058:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L4039
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	moveq #0,%d0
	jra .L4049
.L4059:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	moveq #0,%d0
	jra .L4049
.L4057:
	pea g_anon_7ed985ab143fc8e6d6085619c29c0d9b_8_llvm_9155027622243813452
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4061:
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
	jeq .L4095
.L4060:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4095:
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
	jeq .L4060
	move.l 50(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 50(%sp),%d0
	jcc .L4063
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4063:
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
.L4064:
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
	jne .L4064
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
.L4065:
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
.L4062:
.L4066:
	cmp.l %d3,%d4
	jls .L4067
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4067
	move.l (%a2),%d0
	addq.l #4,%a2
	moveq #0,%d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4072
	cmp.l %d5,%d6
	jeq .L4070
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
	jcc .L4071
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4072
.L4070:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4096
	cmp.b #1,%d0
	jeq .L4076
.L4072:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4066
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 88(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4065
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4096:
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
	jeq .L4075
	move.b #1,96(%sp,%d5.l)
.L4076:
	move.b (%a3),%d0
	jeq .L4097
	cmp.b #1,%d0
	jne .L4072
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4072
.L4075:
	move.b #2,96(%sp,%d5.l)
	jra .L4072
.L4097:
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
	jeq .L4098
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4072
.L4098:
	move.b #2,(%a3)
	jra .L4072
.L4067:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4071:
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
.L4100:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4120
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4102
.L4105:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4103:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4102:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4121
	clr.w -84(%a5)
.L4104:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4122
.L4112:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4106:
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
	jeq .L4109
	moveq #0,%d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4110:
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
	jne .L4103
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
	jne .L4110
.L4109:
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
.L4122:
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
	jne .L4103
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4106
.L4121:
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
	jeq .L4105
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
	jeq .L4112
	jra .L4122
.L4120:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4124:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4125
	move.l %d5,%d0
.L4125:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4123
	cmp.l %d0,%d4
	jcc .L4123
.L4128:
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a2,%d1
	add.l #2000,%d1
	add.l %d1,%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4129
.L4133:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	moveq #0,%d2
	move.w %a1,%d2
	moveq #0,%d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4130
	cmp.w #2000,%d1
	jhi .L4130
	cmp.l %d2,%d3
	jeq .L4145
	cmp.b #32,(%a2,%d2.l)
	jne .L4123
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4123
	cmp.l %d4,%d0
	jhi .L4133
.L4123:
	movem.l (%sp)+,#1084
	rts
.L4129:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4145:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_40_llvm_11859364935115470481
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4130:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_42_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear:
	lea (-28,%sp),%sp
	movem.l #8230,-(%sp)
.L4147:
	clr.l -(%sp)
	moveq #0,%d0
	move.b 59(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 60(%sp),-(%sp)
	lea (54,%sp),%a5
	move.l %a5,%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452
	lea (16,%sp),%sp
	btst #0,39(%sp)
	jne .L4169
.L4149:
.L4146:
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4169:
	move.l 40(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452
	addq.l #8,%sp
	move.l %d0,%a2
	move.l %d1,18(%sp)
	cmp.w #0,%a2
	jeq .L4146
	moveq #4,%d1
	move.l %d1,38(%sp)
	move.l 38(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4150
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4170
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
	jhi .L4171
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
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+28,%d1
	jeq .L4158
	move.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+42,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4159
	sub.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+24,%d1
	sub.w g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+38,%a0
	cmp.w %a0,%d1
	jhi .L4172
	sub.l %a5,%a5
	lea (16,%a5),%a5
.L4153:
.L4156:
	tst.b %d0
	jeq .L4160
.L4173:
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
.L4157:
	add.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER,%a5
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
.L4150:
	moveq #4,%d0
	move.l %d0,34(%sp)
	lea (34,%sp),%a0
	move.l 34(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4158:
	move.w #16,%a5
	tst.b %d0
	jne .L4173
.L4160:
	moveq #2,%d0
	move.l #__udivsi3,30(%sp)
	add.l #g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER,%a5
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
	jra .L4150
.L4159:
	move.w #30,%a5
	jra .L4156
.L4172:
	move.w #14,%a5
	lea (16,%a5),%a5
	jra .L4156
.L4170:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4171:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4175:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4176
	cmp.l %a1,%d0
	jcc .L4178
	move.b (%a0,%d0.l),%d3
.L4180:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4181:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4182
.L4187:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4183:
.L4176:
	cmp.l %a1,%d0
	jcs .L4179
.L4178:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4187
.L4182:
	btst #0,%d1
	jeq .L4188
.L4184:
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
.L4189:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4179:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4181
.L4188:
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
	jra .L4189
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
.L4191:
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
	jne .L4192
.L4206:
	clr.w %d0
.L4193:
	move.l %d4,%a0
	move.w %d0,(%a0)
	move.l %d5,2(%a0)
	move.l %d4,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4192:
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
	jhi .L4217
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
	jeq .L4195
	btst #0,79(%sp)
	jne .L4196
	btst #0,73(%sp)
	jne .L4218
	tst.w 66(%sp)
	jeq .L4205
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4204:
	cmp.w %a2,%d0
	jne .L4205
	cmp.w %a3,%d1
	jeq .L4195
.L4205:
	move.w #1,78(%sp)
	move.w %a2,80(%sp)
	move.w %a3,82(%sp)
.L4195:
	lea (46,%sp),%a2
	move.l 66(%sp),(%a2)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	lea (40,%sp),%a4
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next,%a3
.L4198:
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4199
	cmp.w 42(%sp),%d2
	jne .L4200
	cmp.w 44(%sp),%d3
	jeq .L4198
.L4200:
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
.L4199:
	move.w #2,(%a6)
	cmp.b #-1,39(%sp)
	jeq .L4206
	move.b 39(%sp),71(%a6)
	clr.w %d0
	jra .L4193
.L4196:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4204
.L4218:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4204
.L4217:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 188(%sp),%a3
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4220:
	cmp.b #2,%d5
	jeq .L4247
	move.l 538(%a3),%d2
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_16,46(%sp)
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
	lea f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4223:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4223
	moveq #46,%d3
	add.l %sp,%d3
.L4224:
	moveq #24,%d6
	add.l 530(%a3),%d6
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	move.l 534(%a3),%d7
	addq.l #6,%d7
	addq.l #4,%sp
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game,%a3
.L4230:
	move.w #50,%a0
.L4232:
	move.l (%a5),%d1
.L4231:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4231
	subq.l #1,%a0
	cmp.w #0,%a0
	jne .L4232
	cmp.b #2,%d5
	jne .L4233
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a1
	lea (12,%sp),%sp
.L4234:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts4SEEN+24,%a0
	jne .L4234
	tst.b %d0
	jeq .L4230
.L4233:
	move.w #0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+254
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_17,36(%sp)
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
.L4235:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4235
	movem.l (%sp)+,#11516
	lea (148,%sp),%sp
	rts
.L4247:
	lea (100,%sp),%a5
	pea 84.w
	clr.l -(%sp)
	move.l %a5,-(%sp)
	jsr memset
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_14,%a0
	lea (12,%sp),%sp
	moveq #0,%d0
.L4222:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4225
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4225:
	addq.l #1,%a0
	cmp.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_14+12,%a0
	jne .L4222
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a5,-(%sp)
	jsr (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_15,%a0
	addq.l #8,%sp
.L4226:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4227
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4227:
	addq.l #1,%a0
	cmp.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_15+16,%a0
	jne .L4226
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4248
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
	lea f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4229:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4229
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+254
	moveq #24,%d6
	add.l 530(%a3),%d6
	move.l %d6,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	move.l 534(%a3),%d7
	addq.l #6,%d7
	addq.l #4,%sp
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game,%a3
	jra .L4230
.L4248:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d2,-(%sp)
	move.b 19(%a5),%d0
	move.w 22(%a5),-168(%a5)
.L4250:
	cmp.b #7,%d0
	jhi .L4256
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
	jeq .L4256
	move.w -168(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,-163(%a5)
	jeq .L4252
	cmp.b #2,%d2
	jne .L4256
	cmp.b #7,-167(%a5)
	jhi .L4256
	move.w -168(%a5),%d2
	and.w #255,%d2
	mulu.w #74,%d2
	add.l %d2,%a0
	move.l %a0,-162(%a5)
	cmp.b 70(%a0),%d1
	jeq .L4323
.L4254:
.L4255:
.L4256:
	moveq #2,%d0
.L4257:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4252:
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
	jhi .L4256
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4256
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
	jcs .L4324
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4264:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4265
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4266:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4326:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4323:
	cmp.b -167(%a5),%d0
	jne .L4325
	move.l -146(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4330:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4265:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4326
.L4324:
	lsl.w #4,%d1
	jra .L4264
.L4325:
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
	jmi .L4327
.L4268:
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
	jlt .L4328
	move.l -146(%a5),%d1
.L4269:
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
	jgt .L4270
	move.l -174(%a5),%d1
	add.l %d1,%d1
	move.l -174(%a5),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jle .L4270
	move.w -132(%a5),%a1
	move.l %a1,-118(%a5)
	sub.l -126(%a5),%a1
	move.l %a1,-122(%a5)
	jmi .L4329
	move.l -122(%a5),%a1
.L4271:
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %a1,%d0
	cmp.l %d0,%d1
	jle .L4270
	move.w -162(%a5),%d2
	cmp.w -134(%a5),%d2
	jne .L4306
	move.w -132(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4306
	st -163(%a5)
.L4272:
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4338:
	clr.b %d0
	jra .L4330
.L4327:
	add.l #255,%d0
	jra .L4268
.L4270:
	move.l -154(%a5),-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -150(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -158(%a5),%d0
	jhi .L4331
	move.l -158(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -150(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -146(%a5)
	jlt .L4332
.L4280:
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
	jeq .L4281
	move.w -66(%a5),-174(%a5)
	move.w -64(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
.L4284:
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
	jmi .L4333
.L4285:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jlt .L4334
.L4291:
	move.w -162(%a5),%d2
	cmp.w -174(%a5),%d2
	jne .L4307
	move.w -170(%a5),%d2
	cmp.w -158(%a5),%d2
	jne .L4307
	st -163(%a5)
.L4292:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4336:
	clr.b %d0
	jra .L4330
.L4333:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jge .L4291
	jra .L4334
.L4332:
	move.l -174(%a5),%d2
	neg.l %d2
	move.l %d2,-138(%a5)
	jra .L4280
.L4334:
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
	jeq .L4287
	move.w -86(%a5),-134(%a5)
	move.w -84(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
.L4290:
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
	jge .L4291
	move.w -132(%a5),-158(%a5)
	move.w -134(%a5),-174(%a5)
	jra .L4291
.L4281:
	btst #0,-73(%a5)
	jeq .L4283
	move.w -72(%a5),-174(%a5)
	move.w -70(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4284
.L4307:
	move.w -174(%a5),%a1
	move.l -130(%a5),%d1
	sub.l %a1,%d1
	move.w -158(%a5),%a0
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4335
	tst.l %d0
	jlt .L4298
	cmp.l %d1,%d0
	jls .L4305
.L4296:
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
.L4337:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4336
.L4298:
	sub.l -126(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4296
.L4305:
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4336
.L4283:
	btst #0,-79(%a5)
	jeq .L4302
	move.w -78(%a5),-174(%a5)
	move.w -76(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4284
.L4328:
	move.l -130(%a5),%d1
	sub.l %a0,%d1
	jra .L4269
.L4302:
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
	jpl .L4285
	jra .L4333
.L4335:
	sub.l -130(%a5),%a1
	tst.l %d0
	jlt .L4295
	cmp.l %d0,%a1
	jcc .L4292
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4337
.L4287:
	btst #0,-93(%a5)
	jeq .L4289
	move.w -92(%a5),-134(%a5)
	move.w -90(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4290
.L4289:
	btst #0,-99(%a5)
	jeq .L4290
	move.w -98(%a5),-134(%a5)
	move.w -96(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4290
.L4329:
	move.l -126(%a5),%a1
	sub.l -118(%a5),%a1
	jra .L4271
.L4295:
	sub.l -126(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4292
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4337
.L4306:
	move.l -130(%a5),%d0
	sub.l %a0,%d0
	move.l -126(%a5),%d1
	sub.l -118(%a5),%d1
	tst.l %d0
	jlt .L4274
	move.l %d0,-146(%a5)
.L4274:
	tst.l %d1
	jlt .L4275
	move.l %d1,-122(%a5)
.L4275:
	move.l -146(%a5),%d2
	cmp.l -122(%a5),%d2
	jcc .L4276
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4338
.L4276:
	tst.l %d0
	jlt .L4272
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4338
.L4331:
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
.L4340:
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
	jls .L4354
	move.l (%a2),%a3
	sub.l %a5,%a5
	move.l #.L4346,%a4
.L4386:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4343
	cmp.b #8,%d0
	jhi .L4344
	and.l #255,%d0
	add.l %d0,%d0
	move.w (%a4,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4346:
	.word .L4343-.L4346
	.word .L4353-.L4346
	.word .L4352-.L4346
	.word .L4351-.L4346
	.word .L4350-.L4346
	.word .L4349-.L4346
	.word .L4348-.L4346
	.word .L4347-.L4346
	.word .L4345-.L4346
.L4343:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#31772
	lea (44,%sp),%sp
	rts
.L4347:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4354
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4403
.L4355:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4377
	move.w %a5,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea 44(%sp,%d1.l),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4376:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4386
.L4354:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4348:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4354
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4404
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a6,%d0.l),%d0
	addq.l #3,%d3
	move.l %d3,8(%a2)
	cmp.l %d1,%d2
	jls .L4354
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	jra .L4355
.L4352:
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
	jra .L4355
.L4353:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4354
	move.b (%a3,%a0.l),%d0
	ext.w %d0
	ext.l %d0
	jra .L4355
.L4345:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d4
	cmp.l %d0,%d4
	jcs .L4405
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
	jhi .L4386
	jra .L4354
.L4350:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4354
	moveq #0,%d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4355
.L4349:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4354
	move.b (%a3,%a0.l),%d1
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L4406
	lea (%a6,%d0.l),%a0
	moveq #0,%d0
	move.b 1680(%a0),%d0
	jra .L4355
.L4351:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4354
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4407
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea (%a6,%d0.l),%a0
	move.l 1776(%a0),%d0
	jra .L4355
.L4344:
	lea (-2,%a5),%a0
	moveq #7,%d3
	cmp.l %a0,%d3
	jcs .L4398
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
	jhi .L4367
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4369(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4369:
	.word .L4375-.L4369
	.word .L4374-.L4369
	.word .L4373-.L4369
	.word .L4372-.L4369
	.word .L4371-.L4369
	.word .L4370-.L4369
	.word .L4368-.L4369
.L4403:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	moveq #0,%d0
	move.b %d1,%d0
	jra .L4355
.L4370:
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
	jhi .L4386
	jra .L4354
.L4368:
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
	jmi .L4400
.L4381:
	subq.l #1,%a5
.L4408:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4386
	jra .L4354
.L4375:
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
	jhi .L4386
	jra .L4354
.L4374:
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
	jhi .L4386
	jra .L4354
.L4373:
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
	jhi .L4386
	jra .L4354
.L4372:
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
	jhi .L4386
	jra .L4354
.L4371:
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
	jhi .L4386
	jra .L4354
.L4367:
	move.l %d3,%d0
	sub.l %a1,%d0
	move.l %a1,%d4
	eor.l %d3,%d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	eor.l %d0,%d4
	not.l %d4
	and.l 40(%sp),%d4
	jpl .L4381
.L4400:
	move.l %d3,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4408
.L4398:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4377:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4407:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4406:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4405:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4404:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-940
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4410:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d2
	jeq .L4499
	lea (2341,%a0),%a1
	clr.b -909(%a5)
	clr.b -910(%a5)
	clr.b %d5
	move.l #-552,%d3
	add.l %a5,%d3
	move.l %d3,-894(%a5)
.L4412:
	move.b 2340(%a0),%d1
	cmp.b #31,%d1
	jhi .L4413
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
	jeq .L4414
	cmp.b #1,%d0
	jls .L4416
	move.b %d3,%d4
	subq.b #2,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4419(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4419:
	.word .L4423-.L4419
	.word .L4422-.L4419
	.word .L4416-.L4419
	.word .L4421-.L4419
	.word .L4420-.L4419
	.word .L4418-.L4419
.L4416:
	move.w %d3,504(%a6)
.L4429:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4412
.L4414:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -910(%a5)
	jeq .L4409
	tst.b -909(%a5)
	jeq .L4562
.L4411:
.L4409:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4420:
	btst #0,502(%a6)
	jeq .L4429
	cmp.b 503(%a6),%d3
	jne .L4429
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4412
	jra .L4414
.L4421:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4431
	tst.b %d0
	jne .L4563
.L4513:
	moveq #0,%d0
.L4496:
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
.L4580:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4412
	jra .L4414
.L4422:
	move.l 534(%a6),%d2
	moveq #0,%d3
	move.b %d4,%d3
	cmp.b #-1,%d4
	jne .L4564
	move.b #1,-909(%a5)
.L4427:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4577:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4412
	jra .L4414
.L4423:
	cmp.w #2,222(%a6)
	jeq .L4436
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4565
.L4436:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4426
	cmp.b 498(%a6),%d4
	jne .L4426
.L4437:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4431
	tst.b %d0
	jne .L4566
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4491
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4493
.L4512:
	moveq #0,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4582:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4412
	jra .L4414
.L4418:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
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
	jne .L4412
	jra .L4414
.L4426:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_Csl0fMY5Ezxl9_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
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
.L4438:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -920(%a5),-(%sp)
	pea 6.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -828(%a5)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need
	move.l -828(%a5),-936(%a5)
	lea (24,%sp),%sp
	jeq .L4567
	move.l -824(%a5),-924(%a5)
	moveq #1,%d0
	cmp.l -924(%a5),%d0
	jcc .L4491
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4255,%d0
	jls .L4443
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
	jeq .L4443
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
	jcs .L4443
	move.l 578(%a6),%a4
	add.l %a1,%d0
	move.l %d0,586(%a6)
	cmp.w #0,%a4
	jeq .L4443
	lsr.l #4,%d1
	move.w %d1,%d7
	mulu.w #1800,%d7
	add.l #1808,%d7
	move.l 582(%a6),%a0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l %d7,%d2
	jcs .L4443
	move.l %d0,%d6
	add.l %d7,%d6
	move.l %a0,%d2
	sub.l %d6,%d2
	cmp.l %d7,%d2
	jcs .L4568
	add.l %d6,%d7
	move.l %a0,%d2
	sub.l %d7,%d2
	cmp.l #4319,%d2
	jls .L4569
	move.l %d7,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1151,%d2
	jls .L4570
	move.l %d7,%d3
	add.l #5472,%d3
	sub.l %d3,%a0
	cmp.w #28671,%a0
	jhi .L4501
	cmp.w #24575,%a0
	jhi .L4502
	cmp.w #20479,%a0
	jhi .L4503
	cmp.w #16383,%a0
	jhi .L4504
	cmp.w #12287,%a0
	jhi .L4505
	cmp.w #8191,%a0
	jls .L4571
	move.l #8192,%d5
	move.w #13664,%a0
.L4452:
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
.L4453:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4453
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
	jcc .L4454
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),-932(%a5)
	tst.b %d0
	jne .L4572
	moveq #90,%d7
	add.l -932(%a5),%d7
	moveq #94,%d6
	add.l -932(%a5),%d6
	move.l #f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game,-898(%a5)
.L4460:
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
	jeq .L4461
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
	jcs .L4443
	move.l 578(%a6),%d0
	add.l %a0,%d1
	move.l %d1,586(%a6)
	tst.l %d0
	jeq .L4443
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
.L4461:
	move.l %a6,-(%sp)
	move.l -924(%a5),-(%sp)
	move.l -936(%a5),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs0JnHbfify7U_10amiga_game4playNtBX_4Play4show0EBZ_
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
	jeq .L4464
.L4576:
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
	jeq .L4465
	move.b -916(%a5),%d3
	neg.b %d3
.L4466:
	moveq #0,%d2
	move.b %d3,%d2
	move.l %d2,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %a2,-(%sp)
	lea (-874,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452
	lea (16,%sp),%sp
	btst #0,-873(%a5)
	jeq .L4507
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
	move.l 94(%a2),-(%sp)
	move.l 90(%a2),-(%sp)
	pea -798(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -794(%a5),%d4
	lea (16,%sp),%sp
	cmp.l %d6,%d4
	jhi .L4508
	move.l %d2,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -844(%a5)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need
	move.l -844(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4573
	move.l -840(%a5),%d1
	btst #0,-784(%a5)
	jne .L4574
	cmp.l %d4,%d1
	jne .L4475
	move.l %d4,-(%sp)
	move.l %d0,-(%sp)
	move.l -924(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4476:
	moveq #3,%d0
	cmp.l %d7,%d0
	jeq .L4575
	move.b %d3,-5(%a5,%d7.l)
	moveq #2,%d1
	cmp.l -908(%a5),%d1
	jeq .L4464
	move.w -750(%a5),%d3
	moveq #1,%d0
	move.l %d1,-908(%a5)
	tst.w %d3
	jeq .L4464
	move.l %d7,%d1
	cmp.w #2,%d3
	jne .L4576
.L4464:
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
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d1
	sub.l -890(%a5),%d1
	moveq #7,%d0
	and.l %d4,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a0
	move.w %d1,184(%a0)
	lea (24,%sp),%sp
	jra .L4437
.L4564:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-856,%a5),%a0
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-855(%a5)
	jeq .L4427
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
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4577
.L4567:
	move.b -824(%a5),%d0
	move.b -823(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4441:
	cmp.b #2,%d1
	jne .L4578
.L4474:
	moveq #0,%d1
	move.b %d0,%d1
.L4467:
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4438
.L4499:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4563:
	and.l #255,%d0
	add.l #188,%d0
	add.l %a6,%d0
	lea (188,%a6),%a0
.L4497:
	cmp.b (%a0),%d4
	jeq .L4579
.L4498:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4513
	cmp.b (%a0),%d4
	jne .L4498
.L4579:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
	jra .L4580
.L4565:
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7picture,%a2
.L4435:
	cmp.b #56,%d0
	jls .L4439
	moveq #56,%d0
.L4439:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4436
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4435
	jra .L4436
.L4566:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4488:
	cmp.b 12(%a0),%d0
	jeq .L4581
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4488
	clr.w %d1
.L4490:
	move.l 352(%a6),%a0
	moveq #1,%d3
	cmp.l 356(%a6),%d3
	jcc .L4491
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4493
	cmp.w #159,%d1
	jle .L4512
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4495
	move.l %d1,%d0
.L4495:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4582
.L4501:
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
	jra .L4453
.L4562:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4504:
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
	jra .L4453
.L4465:
	move.b -936(%a5),%d3
	jra .L4466
.L4581:
	move.w 4(%a0),%d1
	jra .L4490
.L4572:
	cmp.b #8,%d0
	jls .L4457
	moveq #8,%d0
.L4457:
	and.l #255,%d0
	move.l %d0,-908(%a5)
	moveq #0,%d3
	move.w #90,%a3
	add.l -932(%a5),%a3
	move.w #94,%a2
	add.l -932(%a5),%a2
	move.l #f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game,-898(%a5)
	move.l -932(%a5),-940(%a5)
	move.l %a6,-932(%a5)
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game,%a6
.L4458:
	move.w -912(%a5),-812(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	moveq #0,%d0
.L4459:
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
	jne .L4583
.L4484:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4509
.L4585:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -908(%a5),%d3
	jne .L4458
	move.l -932(%a5),%a6
	jra .L4460
.L4583:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l -932(%a5),%a2
	move.l 530(%a2),-(%sp)
	move.l -940(%a5),-(%sp)
	pea -836(%a5)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need
	move.l -836(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4584
	move.l -832(%a5),4(%a4)
	move.l %d0,(%a4)
	moveq #1,%d0
	move.l %d0,8(%a4)
	clr.l 12(%a4)
	move.l -932(%a5),%a2
	move.l 534(%a2),-940(%a5)
	move.w #90,%a3
	add.l -940(%a5),%a3
	move.l %a3,%d7
	move.w #94,%a2
	add.l -940(%a5),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4585
.L4509:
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
	jeq .L4484
	jra .L4583
.L4574:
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
	jeq .L4476
	move.b -886(%a5),-885(%a5)
	move.b -886(%a5),-900(%a5)
	moveq #3,%d0
	moveq #0,%d1
	move.b %d0,%d1
	jra .L4467
.L4502:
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
	jra .L4453
.L4503:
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
	jra .L4453
.L4505:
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
	jra .L4453
.L4443:
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4584:
	move.l %a2,%a6
	move.b -832(%a5),%d0
	move.b -831(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4474
.L4578:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -900(%a5),%d2
	or.w %d0,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4573:
	move.b -840(%a5),%d0
	jne .L4552
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4step_llvm_9155027622243813452,%a4
.L4469:
	tst.w (%a2)
	jeq .L4586
	pea 1.w
	pea 11264.w
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	lea (-884,%a5),%a0
	jsr (%a4)
	move.b -884(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4469
	move.b -883(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4474
	jra .L4578
.L4586:
	move.b #1,366(%a2)
	lea (24,%a3),%a3
	clr.l -(%sp)
	move.l -924(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	move.l %a3,-(%sp)
	pea 6(%a2)
	lea (-882,%a5),%a0
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs0JnHbfify7U_10amiga_game
	move.b -882(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4554
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs0JnHbfify7U_10amiga_game,%a4
.L4478:
	pea 1.w
	pea 11264.w
	move.l %a3,-(%sp)
	pea 6(%a2)
	jsr (%a4)
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4481
	btst #0,%d0
	jeq .L4478
	jra .L4476
.L4481:
	move.b %d0,-900(%a5)
	and.l #65535,%d1
	move.b %d0,-885(%a5)
	move.b %d0,-886(%a5)
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4438
.L4568:
	move.l %d6,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4570:
	move.l %a2,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4569:
	move.l %d7,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4508:
	move.b -885(%a5),-900(%a5)
	moveq #3,%d1
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4438
.L4507:
	move.w #256,%d2
.L4445:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4571:
	move.l %d3,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4552:
	move.b -839(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4474
	jra .L4578
.L4554:
	move.b -881(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4474
	jra .L4578
.L4575:
	pea g_anon_f24d462d7c0dbbb1d056761fdec02186_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4454:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4475:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
.L4413:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4431:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4493:
	pea g_anon_49561d5744c8d52677516c3946be3f42_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4491:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news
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
	jeq .L4588
	cmp.l %d1,%d0
	jcc .L4900
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4590:
	cmp.l %d1,%a0
	jcs .L4593
.L4909:
	clr.b %d2
.L4594:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4602
.L4601:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4603:
	move.b (%a2,%a1.l),(%a0)
.L4600:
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
	jcc .L4604
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L4901
	tst.b %d0
	jeq .L4664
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
.L4610:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4611
	cmp.l %a0,%d0
	jcc .L4902
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
.L4874:
	cmp.l %a0,%d1
	jcc .L4618
.L4616:
	move.b (%a1,%d1.l),71(%a2)
.L4617:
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
	jeq .L4622
.L4911:
	cmp.l %d1,%d0
	jcc .L4875
	move.b (%a0,%d0.l),72(%a2)
.L4626:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4624:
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
	jeq .L4627
	cmp.l %a0,%d0
	jcc .L4876
	move.b (%a1,%d0.l),%d1
.L4631:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4629:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4632
	move.w #2,(%a2)
.L4633:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4651
	cmp.l %a0,%d0
	jcc .L4877
	move.b (%a1,%d0.l),%d1
.L4655:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4653:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4656
	move.b #2,59(%a2)
.L4657:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4610
.L4928:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4664:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L4903
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4665
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d3
	add.l #1744,%d3
	and.l #255,%d0
	add.l #1679,%d0
	move.l %d0,%d2
	add.l %d6,%d2
	move.l 12(%a5),-32(%a5)
.L4668:
	move.l -32(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%d1
	move.l 10(%a3),%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4904
	cmp.l %d1,%d0
	jcc .L4891
	move.b (%a0,%d0.l),(%a2)
.L4793:
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
.L4791:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jeq .L4905
.L4867:
.L4667:
	addq.l #1,%a2
	cmp.l %a2,%d3
	jne .L4668
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4588:
	cmp.l %d1,%d0
	jcc .L4906
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4590
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L4907
.L4595:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L4908
	cmp.l %a0,%a1
	jcs .L4601
.L4602:
	clr.b %d2
	jra .L4600
.L4906:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4595
.L4907:
	cmp.l %a1,%d1
	jls .L4602
	clr.b %d2
.L4599:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4600
.L4900:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L4909
.L4593:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4601
	jra .L4602
.L4611:
	cmp.l %a0,%d0
	jcc .L4910
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L4874
	cmp.l %a0,%d1
	jcs .L4621
.L4618:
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
	jne .L4911
.L4622:
	cmp.l %d1,%d0
	jcc .L4875
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4624
.L4891:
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
	jne .L4867
.L4905:
	move.l %a6,12(%a5)
.L4665:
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
	jhi .L4912
	tst.b %d0
	jeq .L4672
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4913
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4673:
	cmp.l %a0,%d1
	jls .L4914
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4673
.L4879:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
.L4672:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d0
	cmp.b #64,%d0
	jhi .L4683
	tst.b %d0
	jeq .L4688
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
.L4687:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d3,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4687
	move.l -32(%a5),12(%a5)
.L4688:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L4915
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L4916
	tst.b %d0
	jeq .L4691
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4917
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4692:
	cmp.l %a0,%d1
	jls .L4918
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4692
.L4880:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4691:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L4919
	move.l 16(%a5),%a2
	moveq #0,%d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4703
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4920
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4704:
	cmp.l %a0,%d1
	jls .L4921
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4704
.L4881:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4703:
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
.L4714:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a1
	jsr (%a1)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4715
.L4780:
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4714
.L4936:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L4922
	cmp.l %a0,%d0
	jcc .L4882
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4722:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4720:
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
	jeq .L4723
.L4941:
	cmp.l %a0,%d0
	jcc .L4923
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L4883
.L4728:
	move.b (%a1,%d1.l),%d3
.L4729:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jne .L4733
.L4938:
	move.l %d6,%a0
	clr.w (%a0)
.L4734:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L4924
	tst.b %d0
	jeq .L4738
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4925
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4739:
	cmp.l %a0,%d1
	jls .L4926
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4739
.L4885:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4738:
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
	jhi .L4749
	tst.b %d3
	jeq .L4764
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
.L4753:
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
	jeq .L4754
	cmp.l %d1,%d0
	jcc .L4886
	move.b (%a0,%d0.l),(%a3)
.L4758:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4756:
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
	jeq .L4759
	cmp.l %d1,%d0
	jcc .L4887
	move.b (%a0,%d0.l),(%a6)
.L4763:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4761:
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
	jne .L4753
.L4940:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4764:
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
	jeq .L4927
	cmp.l %a0,%d1
	jcs .L4765
	clr.b %d0
	clr.b %d2
.L4766:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4904:
	cmp.l %d1,%d0
	jcc .L4891
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
	jra .L4791
.L4910:
	cmp.l %a0,%d1
	jcc .L4618
	clr.b %d2
.L4621:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4617
.L4656:
	lea (46,%a2),%a0
	moveq #59,%d2
	add.l %a2,%d2
	cmp.b #2,%d4
	jeq .L4843
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4658:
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
	jeq .L4659
	cmp.l %d1,%d0
	jcc .L4878
	move.b (%a0,%d0.l),58(%a2)
.L4663:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4661:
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
.L4933:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4610
	jra .L4928
.L4877:
	clr.b %d2
	jra .L4653
.L4651:
	cmp.l %a0,%d0
	jcc .L4877
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	jra .L4653
.L4632:
	cmp.w #2,%d2
	jeq .L4929
.L4634:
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
	jeq .L4635
.L4931:
	cmp.l %d1,%d0
	jcc .L4930
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4641
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4642:
	move.b (%a0,%a1.l),18(%a2)
.L4646:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4650
	move.b (%a0,%a1.l),19(%a2)
.L4649:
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
	jra .L4633
.L4929:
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
	jne .L4931
.L4635:
	cmp.l %d1,%d0
	jcc .L4932
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4644
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4645:
	move.b 18(%a2),(%a0,%a1.l)
.L4647:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4650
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
	jra .L4633
.L4876:
	clr.b %d4
	jra .L4629
.L4627:
	cmp.l %a0,%d0
	jcc .L4876
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4629
.L4875:
	clr.b %d1
	jra .L4624
.L4650:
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
	jra .L4633
.L4878:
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
	jra .L4933
.L4659:
	cmp.l %d1,%d0
	jcc .L4878
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4661
.L4902:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4618
	clr.b %d2
	move.b (%a1,%d1.l),71(%a2)
	jra .L4617
.L4715:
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
	jeq .L4934
	cmp.l %a0,%d0
	jcc .L4935
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
.L4889:
	cmp.l %a0,%d1
	jcc .L4775
.L4773:
	move.b (%a1,%d1.l),8(%a2)
.L4774:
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
	jhi .L4779
	tst.b %d0
	jeq .L4780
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
.L4782:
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
	jeq .L4783
	cmp.l %d1,%d0
	jcc .L4890
	move.b (%a1,%d0.l),(%a3)
.L4787:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4785:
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
	jne .L4782
.L4939:
	move.l %d7,%a2
	move.l -28(%a5),%d7
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4714
	jra .L4936
.L4934:
	cmp.l %a0,%d0
	jcc .L4937
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L4889
	cmp.l %a0,%d1
	jcs .L4778
.L4775:
	clr.b %d3
	jra .L4774
.L4923:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4805
.L4883:
	move.b %d4,%d3
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jeq .L4938
.L4733:
	btst #0,%d4
	jeq .L4735
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4736:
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
	jra .L4734
.L4890:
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
	jne .L4782
	jra .L4939
.L4783:
	cmp.l %d1,%d0
	jcc .L4890
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4785
.L4887:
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
	jne .L4753
	jra .L4940
.L4759:
	cmp.l %d1,%d0
	jcc .L4887
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4761
.L4886:
	clr.b %d1
	jra .L4756
.L4754:
	cmp.l %d1,%d0
	jcc .L4886
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4756
.L4937:
	cmp.l %a0,%d1
	jcc .L4775
	clr.b %d3
.L4778:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4774
.L4921:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4870
	clr.b %d3
	jra .L4704
.L4914:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4868
	clr.b %d3
	jra .L4673
.L4918:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4869
	clr.b %d3
	jra .L4692
.L4926:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4871
	clr.b %d3
	jra .L4739
.L4935:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4775
	clr.b %d3
	move.b (%a1,%d1.l),8(%a2)
	jra .L4774
.L4644:
	clr.b %d2
	jra .L4647
.L4932:
	cmp.l %d1,%a1
	jcc .L4644
	clr.b %d2
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4647
.L4930:
	cmp.l %d1,%a1
	jcc .L4641
	clr.b %d2
	move.b (%a0,%a1.l),18(%a2)
	jra .L4646
.L4641:
	clr.b %d2
	jra .L4646
.L4882:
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
	jne .L4941
.L4723:
	cmp.l %a0,%d0
	jcc .L4942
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
	jeq .L4943
	cmp.l %a0,%d1
	jcs .L4728
.L4884:
	clr.b %d5
	jra .L4729
.L4922:
	cmp.l %a0,%d0
	jcc .L4882
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4720
.L4927:
	cmp.l %a0,%d1
	jcs .L4767
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4843:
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
	jra .L4658
.L4765:
	move.b (%a1,%d1.l),2251(%a6)
.L4768:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L4944:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4869:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4691
.L4767:
	move.b 2251(%a6),(%a1,%d1.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L4944
.L4735:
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
	jra .L4734
.L4870:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4703
.L4868:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
	jra .L4672
.L4871:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4738
.L4942:
	move.w (%a6),%d4
	move.b %d4,%d3
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4729
.L4732:
	move.b %d3,(%a1,%d1.l)
	jra .L4729
.L4805:
	clr.b %d5
	move.b (%a1,%d1.l),%d3
	jra .L4729
.L4943:
	cmp.l %a0,%d1
	jcc .L4884
	move.b %d3,(%a1,%d1.l)
	jra .L4729
.L4908:
	cmp.l %a0,%a1
	jcc .L4602
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4600
.L4925:
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4740:
	cmp.l %a0,%d1
	jls .L4945
.L4743:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4885
	cmp.l %a0,%d1
	jhi .L4743
.L4945:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4871
	clr.b %d3
	jra .L4740
.L4913:
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4674:
	cmp.l %a0,%d1
	jls .L4946
.L4677:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4879
	cmp.l %a0,%d1
	jhi .L4677
.L4946:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4868
	clr.b %d3
	jra .L4674
.L4920:
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4705:
	cmp.l %a0,%d1
	jls .L4947
.L4708:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4881
	cmp.l %a0,%d1
	jhi .L4708
.L4947:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4870
	clr.b %d3
	jra .L4705
.L4917:
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4693:
	cmp.l %a0,%d1
	jls .L4948
.L4696:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4880
	cmp.l %a0,%d1
	jhi .L4696
.L4948:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4869
	clr.b %d3
	jra .L4693
.L4749:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4779:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4924:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4604:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4901:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4683:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4915:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4916:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4919:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4903:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4912:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-116
	movem.l #8242,-(%sp)
.L4950:
	move.l 8(%a5),%a0
	btst #0,834(%a0)
	jeq .L4951
	btst #0,185(%a0)
	jeq .L4952
.L4951:
	move.l 8(%a5),%a0
	moveq #-1,%d0
	move.l %d0,818(%a0)
	clr.l 814(%a0)
	moveq #11,%d1
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_10,%a0
	move.w #2,%a2
	moveq #0,%d0
	add.l %a0,%d1
.L4958:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L4959
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4959:
	cmp.l %d1,%a0
	jne .L4958
.L4960:
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a2,%d2
	jeq .L4949
	move.w #1,%a2
	add.l %a0,%d1
	jra .L4958
.L4952:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a1
	move.l 534(%a1),%a2
	move.l 530(%a1),-106(%a5)
	moveq #0,%d0
	move.b 107(%a2),%d0
	move.l %d0,-(%sp)
	move.l -106(%a5),%a0
	pea 24(%a0)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	lea (20,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L4954
	tst.l 52(%a2)
	jeq .L4954
	cmp.b #-2,34(%a2)
	jeq .L5034
.L4954:
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a0
	add.l 530(%a0),%d0
	move.l %d0,-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5035
.L4955:
	move.l 8(%a5),%a0
	move.l 554(%a0),%a2
	move.l -106(%a5),%a1
	pea 24(%a1)
	pea 542(%a0)
	pea -58(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	move.w -58(%a5),-112(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-112(%a5)
	jeq .L5036
.L5031:
	move.l -56(%a5),-102(%a5)
	move.l -52(%a5),-110(%a5)
	move.l -106(%a5),%a0
	tst.b 32(%a0)
	sne %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 24(%a0,%d0.l),%a3
	cmp.w #0,%a3
	jeq .L4967
	move.w #15,28(%a3)
	clr.b 30(%a3)
	clr.l 44(%a3)
	clr.l 40(%a3)
	clr.l 36(%a3)
	moveq #4,%d0
	move.l %d0,-68(%a5)
	lea (-68,%a5),%a0
	move.l %a3,%a1
	move.l -68(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-72(%a5)
	lea (-72,%a5),%a0
	move.l %a3,%a1
	move.l -72(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4967
	tst.l 32(%a3)
	jne .L4968
.L4967:
	move.w -112(%a5),%d2
	btst #0,%d2
	jne .L4965
	moveq #1,%d2
	move.l %d2,-92(%a5)
	clr.l -98(%a5)
.L4966:
	move.l 8(%a5),%a0
	move.l 546(%a0),-110(%a5)
	moveq #31,%d0
	cmp.l -110(%a5),%d0
	jcc .L5037
	move.l 8(%a5),%a0
	move.l 542(%a0),%a6
	clr.l -38(%a5)
	move.b #1,-34(%a5)
	clr.w -48(%a5)
	lea (32,%a6),%a1
	move.l %a1,-46(%a5)
	moveq #-32,%d0
	add.l -110(%a5),%d0
	move.l %d0,-42(%a5)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -48(%a5)
	move.l %a2,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L4994
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5038
.L4971:
	lea (32,%a0),%a1
	cmp.l -110(%a5),%a1
	jhi .L5039
	tst.l %d0
	jeq .L4994
	move.w %a0,-94(%a5)
	lea (32,%a6),%a2
	add.l %a6,%a1
	move.l %a1,-102(%a5)
	move.l #-2128831035,-114(%a5)
.L4973:
	move.b (%a2),%d0
	addq.l #1,%a2
	and.l #255,%d0
	move.l #16777619,-(%sp)
	move.l -114(%a5),%d2
	eor.l %d0,%d2
	move.l %d2,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,-114(%a5)
	cmp.l -102(%a5),%a2
	jne .L4973
.L4970:
	move.l 8(%a5),%a0
	move.l 550(%a0),%a2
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
	move.l %a2,-20(%a5)
	moveq #12,%d1
	move.l %d1,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d2
	move.l %d2,-8(%a5)
	move.l -114(%a5),-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
.L4974:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -110(%a5),%d1
	jhi .L4996
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L4996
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
	jne .L4974
	cmp.w #0,%a3
	jeq .L4977
	move.w #3,28(%a3)
	clr.b 30(%a3)
	move.l -98(%a5),%d0
	add.l %d0,%d0
	add.l -98(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l -98(%a5),%d0
	moveq #9,%d1
	lsl.l %d1,%d0
	add.l #889856,%d0
	move.l %d0,44(%a3)
	move.l %a6,40(%a3)
	move.l -110(%a5),36(%a3)
	moveq #4,%d1
	move.l %d1,-76(%a5)
	lea (-76,%a5),%a0
	move.l %a3,%a1
	move.l -76(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d2
	move.l %d2,-80(%a5)
	lea (-80,%a5),%a0
	move.l %a3,%a1
	move.l -80(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4968
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L4977
	tst.l %d1
	jne .L4983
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
	moveq #4,%d0
	move.l %d0,-88(%a5)
	lea (-88,%a5),%a0
	move.l %a3,%a1
	move.l -88(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4968
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L4977
	tst.l %d1
	jne .L4983
	move.l -106(%a5),%a0
	pea 24(%a0)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6forget
	move.l -98(%a5),-(%sp)
	move.l -106(%a5),%a1
	pea 24(%a1)
	move.l 8(%a5),%a0
	pea 542(%a0)
	pea -64(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	move.w -64(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L5040
	btst #0,%d0
	jeq .L4983
	move.l -92(%a5),%d2
	cmp.l -62(%a5),%d2
	jne .L4983
	move.l -106(%a5),%a0
	pea 24(%a0)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L4962:
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_9,%a0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_9+6,%d1
	moveq #0,%d0
.L4990:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L4991
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4991:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L4990
.L4992:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
.L4961:
.L4949:
	movem.l -132(%a5),#19460
	unlk %a5
	rts
.L5035:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a0
	move.l 554(%a0),%a2
	move.l -106(%a5),%a1
	pea 24(%a1)
	pea 542(%a0)
	pea -58(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs0JnHbfify7U_10amiga_game_llvm_9155027622243813452
	move.w -58(%a5),-112(%a5)
	lea (12,%sp),%sp
	cmp.w #2,-112(%a5)
	jne .L5031
	jra .L5036
.L4994:
	clr.w -94(%a5)
	move.l #-2128831035,-114(%a5)
	move.l 8(%a5),%a0
	move.l 550(%a0),%a2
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
	move.l %a2,-20(%a5)
	moveq #12,%d1
	move.l %d1,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d2
	move.l %d2,-8(%a5)
	move.l -114(%a5),-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
	jra .L4974
.L4965:
	moveq #1,%d2
	sub.l -102(%a5),%d2
	move.l %d2,-98(%a5)
	move.l -110(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-92(%a5)
	jra .L4966
.L5036:
	move.b -56(%a5),%d0
	move.w %d0,%a2
	move.l -106(%a5),%a0
	pea 24(%a0)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	move.w %a2,%d0
	cmp.b #-1,%d0
	jeq .L4962
	and.l #255,%d0
	lsl.l #3,%d0
	move.l %d0,%a2
	add.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_51,%a2
.L4963:
	move.l (%a2),%a6
	move.l 4(%a2),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #11,%d1
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_10,%a0
	moveq #0,%d0
.L4986:
	tst.l %d1
	jne .L5041
.L4987:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L4992
.L4995:
	move.w #1,%a2
	move.l %a3,%d1
	move.l %a6,%a0
	jeq .L4987
	jra .L5041
.L5038:
	move.w #5600,%a0
	jra .L4971
.L5041:
	add.l %a0,%d1
.L4988:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L4989
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4989:
	cmp.l %d1,%a0
	jne .L4988
	moveq #1,%d1
	cmp.l %a2,%d1
	jne .L4995
	jra .L4992
.L4968:
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_51+8,%a2
.L4982:
	move.l -106(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
.L5042:
	move.l (%a2),%a6
	move.l 4(%a2),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #11,%d1
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_10,%a0
	moveq #0,%d0
	jra .L4986
.L4983:
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_51+24,%a2
	move.l -106(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5042
.L5034:
	move.l -106(%a5),%a1
	pea 24(%a1)
	lea (-32,%a5),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	move.w -32(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a0
	add.l 530(%a0),%d0
	move.l %d0,-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4955
	jra .L5035
.L4977:
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_51,%a2
	move.l -106(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5042
.L5040:
	moveq #0,%d0
	move.b -62(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a2
	add.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_51,%a2
	move.l -106(%a5),%a1
	pea 24(%a1)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk5motor
	addq.l #4,%sp
	jra .L5042
.L5037:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4996:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_34_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5039:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_35_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-768
	movem.l #16186,-(%sp)
.L5044:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5192
.L5045:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d4
	move.l 8(%a5),%a3
	cmp.w 518(%a3),%d2
	jne .L5047
	cmp.w 520(%a3),%d3
	jeq .L5193
.L5047:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under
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
	jhi .L5054
	moveq #3,%d5
	cmp.l %d1,%d5
	jne .L5054
	moveq #0,%d1
.L5054:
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
.L5048:
	move.l 8(%a5),%a3
	move.b 148(%a3),%d0
	cmp.b #3,%d0
	jhi .L5050
	tst.b %d0
	jeq .L5139
	move.l 8(%a5),%a3
	tst.b 838(%a3)
	jne .L5139
	move.b 632(%a3),%d2
	cmp.b #16,%d2
	jhi .L5050
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5052
.L5139:
	moveq #1,%d2
.L5052:
	move.l 8(%a5),%a3
	moveq #0,%d0
	move.b 516(%a3),%d0
	add.l %d0,%d0
	move.w .L5057(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5057:
	.word .L5060-.L5057
	.word .L5058-.L5057
	.word .L5060-.L5057
	.word .L5059-.L5057
	.word .L5058-.L5057
	.word .L5056-.L5057
	.word .L5056-.L5057
.L5192:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs0JnHbfify7U_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5045
	btst #0,%d2
	jeq .L5045
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-762(%a5)
.L5049:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5049
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5045
.L5058:
	move.l 8(%a5),%a3
	move.b 185(%a3),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5061:
.L5063:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a3
	move.b 184(%a3),%d0
	move.w %d0,%a0
	move.b 838(%a3),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jeq .L5142
.L5202:
	tst.b %d1
	jne .L5142
	move.b 632(%a3),%d0
	cmp.b #16,%d0
	jhi .L5050
	tst.b %d0
	sne %d0
	neg.b %d0
.L5064:
	move.b %d0,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.b 516(%a3),%d3
	move.b 517(%a3),%d4
	move.l (%a2),%a3
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jeq .L5194
.L5065:
	tst.b %d1
	jeq .L5066
.L5198:
	cmp.b #8,%d1
	jne .L5067
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5195
	move.l 36(%a0),%a1
	moveq #0,%d0
	move.b 2(%a1),%d0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_21,-420(%a5)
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5073:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d4
	addq.l #4,%sp
	cmp.b #3,%d4
	jhi .L5050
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
	jeq .L5109
.L5111:
	clr.w %d2
.L5110:
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jne .L5146
.L5200:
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
	jne .L5115
.L5201:
	cmp.b #16,%d2
	jhi .L5050
	tst.b %d2
	jeq .L5147
	or.w #32,%d0
	sub.l %a4,%a4
.L5117:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),-762(%a5)
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,-766(%a5)
	btst #0,500(%a2)
	jeq .L5148
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5118:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5149
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5119:
	move.l 8(%a5),%a1
	move.b 220(%a1),%d1
	cmp.b #32,%d1
	jhi .L5050
	move.b 70(%a1),%d5
	cmp.b #4,%d5
	jhi .L5050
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
.L5120:
	move.w 4(%a2),%d3
	move.l (%a2),%d0
	moveq #127,%d4
	cmp.l %d0,%d4
	jcc .L5121
	moveq #127,%d0
.L5121:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a1
	move.w %d3,(%a1)
	addq.l #6,%a2
	cmp.l %a3,%a2
	jne .L5120
	move.l -762(%a5),8(%a5)
	tst.b %d1
	jeq .L5125
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-762(%a5)
.L5124:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5124
	move.l -762(%a5),8(%a5)
.L5125:
	move.w %a0,%d0
	or.b %d2,%d0
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a2
	moveq #0,%d2
.L5123:
	tst.b %d0
	jne .L5196
	move.l 8(%a5),-762(%a5)
.L5126:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5126
.L5188:
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d4
	cmp.b #4,%d4
	jhi .L5050
	tst.b %d4
	jeq .L5130
	addq.l #6,%a2
	and.l #255,%d4
	lsl.l #4,%d4
	add.l %a2,%d4
	move.l #g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5131:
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
.L5132:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5132
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d4
	jne .L5131
	move.l -762(%a5),8(%a5)
.L5130:
	move.w g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+16,%d0
	and.w #31,%d0
	jne .L5133
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	move.l %d0,-734(%a5)
	moveq #12,%d1
	add.l %d0,%d1
	move.l %d1,-730(%a5)
	moveq #100,%d1
	moveq #0,%d0
	move.l %a2,-762(%a5)
.L5134:
	move.l %d0,%d4
	addq.l #4,%d4
	lea (%a5,%d0.l),%a0
	move.l -734(%a0),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d3
	sub.l 8(%a0),%d3
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5135:
	move.l %d3,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d0
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d1,%a0
	moveq #127,%d6
	cmp.l %d1,%d6
	jcc .L5136
	move.w #127,%a0
.L5136:
	move.w %a0,%a0
	add.l %a0,%a0
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a0
	move.w %d5,(%a0)
	move.w %d0,%d5
	move.l %d1,%d0
	addq.l #1,%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5137
	moveq #127,%d0
.L5137:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a0
	move.w %d5,(%a0)
	addq.l #2,%d1
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5197
	moveq #2,%d2
	jra .L5135
.L5194:
	move.l (%a2),%d0
	moveq #100,%d5
	add.l %d0,%d5
	move.l %d5,818(%a1)
	tst.b %d1
	jne .L5198
.L5066:
	move.l 8(%a5),%a1
	move.b 632(%a1),%d0
	cmp.b #16,%d0
	jhi .L5050
	tst.b %d0
	jne .L5067
	move.w %a0,%d0
	or.b 185(%a1),%d0
	btst #0,%d0
	jeq .L5072
	cmp.l %a3,%d2
	jhi .L5072
	move.l 8(%a5),%a3
	move.l 538(%a3),%d4
	move.l %d4,%a0
	move.b 264(%a0),%d2
	move.b #1,265(%a0)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	cmp.b #1,%d2
	jhi .L5199
	move.l 8(%a5),-762(%a5)
.L5086:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5086
.L5207:
	move.l -762(%a5),8(%a5)
	jsr (%a6)
	move.l (%a3),%a6
	jsr -462(%a6)
	jra .L5073
.L5109:
	move.l %a6,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5111
	lea (896,%a6),%a2
	move.l %a6,%d2
	add.l #1776,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a4
	move.l 8(%a5),-762(%a5)
.L5112:
	tst.l (%a2)
	jeq .L5113
	cmp.b #1,12(%a2)
	jeq .L5145
	pea -96(%a2)
	jsr (%a4)
	addq.l #4,%sp
	tst.b %d0
	jne .L5145
.L5113:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L5112
	move.l -762(%a5),8(%a5)
	move.b 2245(%a6),%d0
	cmp.b #7,%d0
	jhi .L5111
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
	jeq .L5200
.L5146:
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
	jeq .L5201
.L5115:
	or.w #32,%d0
	move.b %d1,%d4
	and.w #255,%d4
	move.w %d4,%a4
	cmp.b #16,%d2
	jls .L5117
.L5050:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5060:
	move.l 8(%a5),%a3
	cmp.w #-1,528(%a3)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a3
	move.b 184(%a3),%d0
	move.w %d0,%a0
	move.b 838(%a3),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jne .L5202
.L5142:
	moveq #1,%d0
	move.b %d0,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.b 516(%a3),%d3
	move.b 517(%a3),%d4
	move.l (%a2),%a3
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jne .L5065
	jra .L5194
.L5056:
	moveq #0,%d0
	move.b %d2,%d0
	jra .L5063
.L5197:
	moveq #4,%d0
	subq.l #8,%d4
	jne .L5134
	move.l -762(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+216
	move.w %d1,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+218
.L5133:
	movem.l -808(%a5),#23804
	unlk %a5
	rts
.L5067:
	cmp.l %a3,%d2
	jhi .L5077
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-762(%a5)
.L5078:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5078
	move.l -762(%a5),8(%a5)
	move.l 2248(%a3),%d2
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481,%a6
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d5
	sub.l %d2,%d5
	move.l %d5,-762(%a5)
	cmp.l %d2,%d0
	jls .L5108
	move.l -762(%a5),%a1
	moveq #6,%d1
	cmp.l %a1,%d1
	jcc .L5101
	move.w #6,%a1
.L5101:
	moveq #39,%d5
	cmp.l %d2,%d5
	jcs .L5143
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
.L5103:
	moveq #39,%d6
	cmp.l %d2,%d6
	jcs .L5104
	move.w (%a0),%a4
	move.w 2(%a0),%d6
	moveq #0,%d0
	move.w %a4,%d0
	moveq #0,%d1
	move.w %d6,%d1
	cmp.w %a4,%d6
	jcs .L5105
	cmp.w #2000,%d6
	jhi .L5105
	sub.l %d0,%d1
	add.l %a3,%d0
	cmp.l %a1,%d2
	jeq .L5203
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
	jne .L5103
	move.l -766(%a5),8(%a5)
.L5108:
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
	jcs .L5204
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5073
.L5149:
	sub.l %a2,%a2
	jra .L5119
.L5148:
	sub.l %a6,%a6
	jra .L5118
.L5196:
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481,%a6
	move.l 8(%a5),-762(%a5)
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5150
.L5205:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5062
	ext.l %d3
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d3
	add.l %d3,%d3
	lea (%a3,%d3.l),%a0
	clr.w %d0
	move.b 2004(%a0),%d0
.L5127:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5188
.L5191:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5205
.L5150:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5191
	jra .L5188
.L5077:
	move.l 8(%a5),%a3
	move.l 538(%a3),%d1
	move.l 814(%a3),%d0
	moveq #80,%d2
	cmp.l %d0,%d2
	jcs .L5079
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5073
.L5147:
	sub.l %a4,%a4
	jra .L5117
.L5193:
	move.w 522(%a3),%d0
	cmp.w 598(%a3),%d0
	jne .L5047
	cmp.l 524(%a3),%d4
	jcs .L5048
	jra .L5047
.L5059:
	move.l 8(%a5),%a0
	move.l 574(%a0),%a3
	move.l 2248(%a3),%d0
	moveq #0,%d3
	move.b 517(%a0),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5140
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5062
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
	jra .L5063
.L5072:
	move.l 8(%a5),%a1
	move.b 148(%a1),%d0
	cmp.b #3,%d0
	jhi .L5050
	tst.b %d0
	jne .L5081
	move.l 8(%a5),%a0
	moveq #0,%d0
	move.w 528(%a0),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	lea (-84,%a5),%a4
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5082:
	cmp.l %a3,%d2
	jhi .L5087
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5079
	tst.l %d0
	jne .L5090
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5090
	lea (646,%a2),%a6
.L5087:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a2
	move.l 558(%a2),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a2),%d0
	jcc .L5091
	lea (-696,%a5),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a4
	move.l 8(%a5),-762(%a5)
.L5092:
	moveq #0,%d0
	move.b 1(%a3),%d0
	cmp.l %d2,%d0
	jhi .L5093
	moveq #1,%d0
	moveq #0,%d1
.L5094:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d2
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d2,%d0
	jne .L5092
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
	jhi .L5050
	move.l %d1,%d0
	jne .L5095
	moveq #1,%d0
.L5095:
	subq.l #1,%d0
	move.l 8(%a5),%a3
	move.l 642(%a3),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5096
	move.l %a0,%d0
.L5096:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5206
	move.l 8(%a5),%a3
	move.l 538(%a3),%a1
	move.l -88(%a5),%a0
	moveq #80,%d2
	cmp.l %a0,%d2
	jcs .L5079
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
	jsr f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5073
.L5093:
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
	jra .L5094
.L5143:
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
	jra .L5103
.L5081:
	lea (-84,%a5),%a4
	pea 84.w
	clr.l -(%sp)
	move.l %a4,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5082
.L5140:
	moveq #0,%d0
	jra .L5063
.L5090:
	move.l %a4,%a6
	jra .L5087
.L5199:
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
	jeq .L5085
	move.l %d4,%a0
	move.l 12(%a0),%d2
	moveq #0,%d3
	move.l 8(%a5),-762(%a5)
.L5084:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d5,%d2
	cmp.l %a4,%d3
	jne .L5084
	move.l -762(%a5),8(%a5)
.L5085:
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
	jne .L5086
	jra .L5207
.L5145:
	move.l -762(%a5),8(%a5)
	moveq #4,%d2
	jra .L5110
.L5105:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_42_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5104:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5195:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5062:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5204:
	pea g_anon_f24d462d7c0dbbb1d056761fdec02186_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5206:
	pea g_anon_f24d462d7c0dbbb1d056761fdec02186_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5091:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5203:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_43_llvm_11859364935115470481
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5079:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-516
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5209:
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
.L5211:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
.L5212:
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jls .L5213
	tst.w %d5
	jne .L5218
.L5214:
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5213
.L5223:
	move.l %d4,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %d4,%d2
	jeq .L5531
	move.l 110(%a2),%d0
	cmp.l %d7,%d0
	jls .L5771
	lea (110,%a2),%a2
	move.l %d4,%d6
	move.l %d1,%d4
.L5218:
	moveq #7,%d1
	cmp.l %d6,%d1
	jcs .L5215
	move.w %d6,%d1
	muls.w #110,%d1
	move.l -486(%a5),%a0
	add.l %d1,%a0
.L5220:
	cmp.l 896(%a0),%d0
	jcc .L5772
	moveq #1,%d5
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5223
.L5213:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5212
.L5774:
	move.l %d6,%d4
	tst.w %d5
	jne .L5221
	moveq #0,%d7
	tst.b %d3
	jne .L5773
.L5742:
	move.l -486(%a5),%a2
.L5226:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5771:
	move.l %d4,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %d4,%d6
	jeq .L5534
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %d4,%d6
	move.l %d1,%d4
	cmp.l %d7,%d0
	jhi .L5218
	moveq #1,%d5
.L5775:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5212
	jra .L5774
.L5772:
	addq.l #1,%d4
	moveq #8,%d5
	cmp.l %d4,%d5
	jeq .L5533
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jhi .L5220
	moveq #1,%d5
	jra .L5775
.L5773:
	clr.b %d3
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5212
.L5531:
	moveq #7,%d4
	moveq #1,%d5
.L5224:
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
	jne .L5776
	btst #0,%d0
	jne .L5742
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5777
.L5523:
	clr.l 96(%a6)
.L5236:
	clr.w %d0
	cmp.w %a4,%d0
	jeq .L5742
	moveq #1,%d3
.L5210:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5212
.L5534:
	move.l %d4,%d6
	moveq #1,%d5
.L5221:
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5224
.L5778:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5533:
	move.l %d6,%d4
	moveq #1,%d5
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5224
	jra .L5778
.L5777:
	move.l -486(%a5),%a2
	st 2247(%a2)
	clr.l 96(%a6)
	jra .L5236
.L5776:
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
.L5228:
	move.b 105(%a6),%d6
	move.b %d3,%d4
	tst.b %d6
	jne .L5739
	tst.b %d3
	jne .L5740
	tst.w %d7
	jeq .L5779
	moveq #0,%d1
	move.b %d2,%d1
	move.l %d1,%d5
	subq.l #1,%d5
	move.l %d5,-474(%a5)
	cmp.b #24,%d2
	jhi .L5780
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
	move.w .L5244(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5244:
	.word .L5249-.L5244
	.word .L5248-.L5244
	.word .L5247-.L5244
	.word .L5246-.L5244
	.word .L5245-.L5244
	.word .L5243-.L5244
.L5245:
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
	jhi .L5781
	not.w %d1
	moveq #15,%d5
	asr.w %d5,%d1
	add.w #-32768,%d1
	move.w %d1,-464(%a5)
.L5273:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5274
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
	move.w %d0,-482(%a5)
.L5275:
	move.b -29(%a5),%d5
.L5272:
	cmp.b #7,-486(%a5)
	jhi .L5261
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
	jeq .L5782
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5290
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
.L5265:
.L5262:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
.L5739:
	move.w %d7,%a4
	move.l -216(%a5),%d7
	move.l -212(%a5),%d6
	move.l -502(%a5),-486(%a5)
.L5229:
	tst.b %d4
	jne .L5742
	tst.b 107(%a6)
	jne .L5236
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jne .L5523
	jra .L5777
.L5246:
	and.l #65535,%d5
	move.l -502(%a5),%a2
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d5,%a1
	addq.l #1,%a1
	cmp.l %d0,%d5
	jcc .L5257
	move.b (%a0,%d5.l),-486(%a5)
	move.l %d5,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5257
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d5
	move.l %d5,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5257
	move.b (%a0,%d1.l),%d5
	pea -136(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d3,-464(%a5)
	move.w %d0,-482(%a5)
	addq.l #4,%sp
	jra .L5272
.L5247:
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
	jeq .L5783
	move.l -502(%a5),%a4
	move.w 12(%a4),-466(%a5)
	cmp.w #-1,-466(%a5)
	jeq .L5269
	move.w -466(%a5),-(%sp)
	clr.w -(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5269
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5555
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
	jeq .L5755
.L5487:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5751
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5751
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5248:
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
	jeq .L5784
	tst.b %d0
	jne .L5785
.L5266:
	move.b %d2,%d5
	subq.b #1,%d5
	move.b 107(%a6),%d2
	cmp.b %d5,%d2
	jls .L5750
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
	jne .L5444
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5249:
	tst.w %d5
	jne .L5786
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
	jeq .L5262
	move.l %d5,%d0
	move.l %d6,%d1
	move.w %d5,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5262
	move.l %d6,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5262
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
.L5823:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5243:
	move.b %d5,-486(%a5)
	move.w %d5,%d0
	and.w #255,%d0
	cmp.b #7,%d5
	jhi .L5261
	mulu.w #74,%d0
	move.l -502(%a5),%a0
	lea 16(%a0,%d0.l),%a2
	lea (70,%a2),%a1
	move.l %a1,-454(%a5)
	move.b 70(%a2),%d6
	cmp.b #-1,%d6
	jeq .L5787
	move.l -502(%a5),%a1
	cmp.b 2246(%a1),%d6
	jne .L5538
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5788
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
	jne .L5541
	move.b %d5,2245(%a4)
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
.L5753:
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5794:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5785:
	move.l %d0,%d4
	lsr.l #8,%d4
	move.l %d4,-482(%a5)
	cmp.b #2,108(%a6)
	seq %d1
	neg.b %d1
	move.b %d0,-486(%a5)
	cmp.b #16,%d0
	jls .L5267
	move.b #16,-486(%a5)
.L5267:
	moveq #0,%d4
	lea (-156,%a5),%a2
	and.l #255,%d1
	move.l %d1,-466(%a5)
.L5268:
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
	jeq .L5441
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
	jeq .L5441
.L5448:
	addq.b #1,%d6
	cmp.b -486(%a5),%d6
	jeq .L5449
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	jra .L5268
.L5441:
	move.w -154(%a5),%d0
	jne .L5789
.L5447:
	moveq #15,%d0
	cmp.l %d4,%d0
	jcs .L5451
	move.l -502(%a5),%a0
	add.l %d4,%a0
	move.b %d6,2196(%a0)
	addq.l #1,%d4
	jra .L5448
.L5789:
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
	jne .L5447
	jra .L5448
.L5783:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d2,%d0
	jcc .L5555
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
	jne .L5487
.L5755:
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
.L5796:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5539:
	move.b %d6,-449(%a5)
.L5296:
	move.l -514(%a5),%d1
	move.l -510(%a5),%d2
	move.w %d1,%d2
	clr.w %d1
	swap %d2
	swap %d1
	move.l %d1,%a0
	move.l %d2,%a1
	cmp.l 96(%a6),%a1
	jne .L5301
	move.l -510(%a5),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l -474(%a5),%d1
	jcs .L5301
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5301:
	tst.b %d0
	jne .L5299
	move.l -502(%a5),%a4
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
.L5303:
	tst.b %d4
	jeq .L5753
.L5304:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
.L5305:
	cmp.l %d3,%d2
	jeq .L5306
	tst.l (%a2)
	jeq .L5306
	cmp.b #2,12(%a2)
	jeq .L5790
.L5306:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5305
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5791
.L5309:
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
	jne .L5544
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
.L5311:
	tst.l (%a0)
	jeq .L5792
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5311
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5312
	move.b #2,2342(%a2)
.L5312:
	moveq #0,%d0
.L5314:
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #7,904(%a4)
.L5751:
	move.b 107(%a6),%d2
.L5750:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5782:
	move.l -502(%a5),%a0
	cmp.b 2246(%a0),%d6
	jne .L5537
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5745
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
	jeq .L5745
	clr.b %d4
	move.b %d6,-449(%a5)
	move.b %d5,-443(%a5)
	move.b %d6,-444(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d0
	jra .L5296
.L5790:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5306
.L5791:
	move.l -478(%a5),%a4
	move.b #3,908(%a4)
	jra .L5309
.L5537:
	move.b %d6,-444(%a5)
	moveq #1,%d4
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5285
.L5286:
	move.b -459(%a5),%d3
	btst #2,%d3
	jne .L5288
	move.l -478(%a5),%a0
	add.l %a4,%a0
	or.b #4,802(%a0)
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5288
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
	jne .L5228
	jra .L5739
.L5285:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5286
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
	jne .L5228
	jra .L5739
.L5288:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5291
	tst.b %d4
	jne .L5793
	move.l -502(%a5),%a2
	move.b -486(%a5),2245(%a2)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
.L5799:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
	jra .L5305
.L5290:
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
	jne .L5539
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
	jra .L5794
.L5781:
	lsl.w #4,%d1
	move.w %d1,-464(%a5)
	jra .L5273
.L5274:
	lsl.w #4,%d0
	move.w %d0,-482(%a5)
	move.b -29(%a5),%d5
	jra .L5272
.L5786:
	move.l -502(%a5),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-482(%a5)
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,-506(%a5)
	move.l %a4,-148(%a5)
	move.l -482(%a5),-144(%a5)
	cmp.l -482(%a5),%d0
	jcc .L5257
	move.l -506(%a5),%d0
	move.b (%a4,%d0.l),-462(%a5)
	cmp.b #31,-462(%a5)
	jls .L5316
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
	jeq .L5750
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5750
	move.l %d5,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5750
.L5445:
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5761:
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5544:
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
	jra .L5311
.L5269:
	move.l -502(%a5),%a2
	move.b 14(%a2),%d6
	move.w %d5,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5453
	move.b 2245(%a2),-462(%a5)
	cmp.b #7,-462(%a5)
	jhi .L5454
	move.w %d5,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5455
	clr.w -432(%a5)
	clr.w -438(%a5)
.L5456:
	moveq #0,%d0
	move.b -462(%a5),%d0
	move.l %d0,-454(%a5)
	move.w -452(%a5),%d0
	muls.w #74,%d0
	move.l -502(%a5),%a4
	lea 16(%a4,%d0.l),%a2
	move.w (%a4),%d0
	btst #0,%d0
	jeq .L5458
	move.w 60(%a2),%d0
	move.b 15(%a4),%d1
	move.w %d1,%a0
	cmp.w 2(%a4),%d0
	jne .L5459
	move.w 62(%a2),%d1
	cmp.w 4(%a4),%d1
	jeq .L5795
.L5459:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5464
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5262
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
	jne .L5487
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
	jra .L5796
.L5795:
	move.w -432(%a5),%d3
	cmp.w 6(%a4),%d3
	jne .L5462
	move.w -438(%a5),%d4
	cmp.w 8(%a4),%d4
	jne .L5462
.L5460:
	move.w #512,%d4
	cmp.w %a1,%d4
	jeq .L5797
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5486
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
	jne .L5481
.L5486:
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
	jne .L5489
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.w #255,%d5
	jhi .L5502
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5502
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d5,%d0
	jhi .L5502
	move.b %d5,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5502
	cmp.w #63,%d5
	jhi .L5497
	move.l -494(%a5),%a4
	move.l -482(%a5),%d0
	btst #0,(%a4,%d0.l)
	jeq .L5798
.L5502:
	cmp.b #-1,%d6
	jeq .L5736
.L5748:
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5501:
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5749:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
.L5516:
	btst #0,%d1
	jne .L5557
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5751
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5257
	cmp.l %d0,%d2
	jls .L5257
	move.b (%a2,%d0.l),%d0
	jeq .L5753
	move.b (%a2,%d3.l),%d1
	moveq #0,%d4
	move.b %d1,%d4
	move.l %d4,%a0
	jmi .L5520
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
	jls .L5386
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5386
	clr.w %d0
	move.b (%a2,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a2,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5504:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5752:
	move.l %d0,-(%sp)
.L5759:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
.L5828:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5745:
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
	jra .L5794
.L5784:
	move.b -459(%a5),%d2
	or.b #4,%d2
	move.b %d2,2(%a2)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5759
.L5538:
	move.b -443(%a5),%d5
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5286
	jra .L5285
.L5787:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5295
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5555:
	clr.b %d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5788:
	move.l -502(%a5),%a4
	move.b %d5,2245(%a4)
	move.b 107(%a6),%d2
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5316:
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
	move.w .L5321(%pc,%d0.l),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5321:
	.word .L5319-.L5321
	.word .L5348-.L5321
	.word .L5347-.L5321
	.word .L5347-.L5321
	.word .L5346-.L5321
	.word .L5345-.L5321
	.word .L5344-.L5321
	.word .L5343-.L5321
	.word .L5342-.L5321
	.word .L5341-.L5321
	.word .L5340-.L5321
	.word .L5339-.L5321
	.word .L5339-.L5321
	.word .L5338-.L5321
	.word .L5337-.L5321
	.word .L5336-.L5321
	.word .L5335-.L5321
	.word .L5334-.L5321
	.word .L5334-.L5321
	.word .L5333-.L5321
	.word .L5332-.L5321
	.word .L5331-.L5321
	.word .L5330-.L5321
	.word .L5329-.L5321
	.word .L5328-.L5321
	.word .L5327-.L5321
	.word .L5326-.L5321
	.word .L5325-.L5321
	.word .L5324-.L5321
	.word .L5323-.L5321
	.word .L5322-.L5321
	.word .L5320-.L5321
.L5291:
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
	jne .L5542
	tst.b %d4
	jne .L5543
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	jra .L5799
.L5792:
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
	jra .L5751
.L5779:
	move.l -458(%a5),%d4
	move.l %a6,%a4
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5238
	move.b #1,2342(%a2)
.L5238:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5226
	tst.b 107(%a4)
	jne .L5226
	move.l -478(%a5),%a0
	cmp.b #2,908(%a0)
	jeq .L5522
	clr.l 96(%a4)
.L5800:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5522:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5800
.L5449:
	tst.l %d4
	jeq .L5266
	move.l -502(%a5),%a2
	move.b %d4,2249(%a2)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #6,904(%a4)
.L5757:
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5740:
	move.l -502(%a5),%a2
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5295:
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
	jeq .L5297
	move.b -430(%a5),%d5
	move.w -440(%a5),-482(%a5)
	move.w -442(%a5),-464(%a5)
	clr.b %d0
	jra .L5296
.L5458:
	move.l -482(%a5),-(%sp)
	move.l -454(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5465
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
	jeq .L5801
	move.l -166(%a5),%a0
	move.w (%a2),%d0
	cmp.w #2,%d0
	jeq .L5553
	btst #0,13(%a2)
	jne .L5802
	btst #0,7(%a2)
	jeq .L5485
	move.w 8(%a2),%d0
	move.w 10(%a2),%d1
.L5484:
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
.L5482:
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
.L5808:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5444:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5558
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcc .L5445
.L5558:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5543:
	move.b -444(%a5),-449(%a5)
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
.L5299:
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
	jne .L5304
	jra .L5753
.L5453:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5488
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
	jeq .L5488
.L5481:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5486
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5486
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
	jra .L5486
.L5797:
	cmp.b -462(%a5),%d5
	jeq .L5472
	move.w %d5,%d3
	and.w #255,%d3
	cmp.b #7,%d5
	jhi .L5473
	mulu.w #74,%d3
	move.l -502(%a5),%a4
	move.w 78(%a4,%d3.l),%a0
	move.w 76(%a4,%d3.l),%a1
	cmp.w %a1,%d0
	jne .L5474
	cmp.w %a0,%d1
	jne .L5474
	move.b 71(%a2),-483(%a5)
.L5479:
	move.b -483(%a5),71(%a2)
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5488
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
	jne .L5481
.L5488:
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
	jeq .L5803
.L5489:
	cmp.b #-1,%d6
	jeq .L5804
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	moveq #0,%d3
	move.b %d6,%d3
	move.l %d3,-474(%a5)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5511:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5517
.L5557:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5752
.L5517:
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
	jra .L5749
.L5803:
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.b #-1,%d6
	jne .L5748
.L5736:
	cmp.b #-1,%d4
	jeq .L5805
	move.b %d4,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	jra .L5501
.L5542:
	move.b -444(%a5),-449(%a5)
	move.b %d4,%d0
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d4
	jra .L5296
.L5793:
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
	jra .L5799
.L5541:
	move.b -443(%a5),%d5
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	clr.b %d0
	jra .L5296
.L5455:
	move.w %d5,%d0
	and.w #255,%d0
	move.w %d5,%d1
	and.w #248,%d1
	jne .L5457
	mulu.w #74,%d0
	move.l -502(%a5),%a2
	move.w 76(%a2,%d0.l),-432(%a5)
	move.w 78(%a2,%d0.l),-438(%a5)
	jra .L5456
.L5462:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5460
.L5464:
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
	jeq .L5806
	move.l -478(%a5),%a2
	move.l -486(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #3,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5465:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5486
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
	jeq .L5486
	jra .L5481
.L5297:
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5804:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5807
	move.b 1(%a2),%d6
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	tst.b %d6
	jne .L5737
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	clr.b %d6
	clr.l -474(%a5)
.L5811:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5557
	jra .L5517
.L5801:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5486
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
	jeq .L5486
	jra .L5481
.L5806:
	cmp.b #2,%d1
	jeq .L5458
	cmp.w %a1,%d4
	jls .L5458
	move.l -478(%a5),%a2
	move.l -506(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5802:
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
	jra .L5482
.L5553:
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
	jra .L5808
.L5798:
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5502
	cmp.b #1,%d6
	jeq .L5499
	cmp.b #-1,%d6
	jne .L5748
	cmp.b #-1,%d4
	jeq .L5505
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
	jeq .L5505
	move.b %d4,%d6
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5749
.L5485:
	btst #0,%d0
	jeq .L5553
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
	jra .L5482
.L5499:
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
	jne .L5501
.L5505:
	move.l -502(%a5),%a2
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d5,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5752
.L5320:
	clr.b 107(%a6)
	move.l -502(%a5),%d0
	add.l #1776,%d0
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5375:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5375
	move.l -502(%a5),%a2
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5427:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -494(%a5),%a0
	jne .L5427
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
	jne .L5228
	jra .L5739
.L5472:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5488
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
	jne .L5481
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
	jne .L5489
	jra .L5803
.L5474:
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
	jlt .L5809
.L5476:
	tst.l %d1
	jlt .L5810
	move.l %d1,%a0
.L5477:
	cmp.l %d0,%a0
	jls .L5478
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-483(%a5)
	jra .L5479
.L5809:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5476
.L5810:
	sub.l %d4,%a0
	jra .L5477
.L5478:
	cmp.w #0,%a4
	jlt .L5479
	move.b #3,-483(%a5)
	jra .L5479
.L5737:
	and.l #255,%d6
	moveq #0,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5508:
	move.l %d3,-474(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5509
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5512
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
	jne .L5512
.L5509:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5508
	moveq #0,%d3
.L5513:
.L5514:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5515
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5513
	clr.b %d6
	clr.l -474(%a5)
	jra .L5811
.L5512:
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
	jne .L5557
	jra .L5517
.L5515:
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
	jne .L5557
	jra .L5517
.L5805:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5749
.L5322:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	lea (%a6,%a0.l),%a1
	move.l -474(%a5),%d0
.L5374:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5424
	tst.b -1(%a1)
	jeq .L5425
.L5424:
	subq.l #4,%a1
	cmp.l %a6,%a1
	jeq .L5548
	subq.l #1,%d0
	jra .L5374
.L5425:
	move.l %d0,-474(%a5)
	cmp.b %d2,%d0
	jcs .L5549
	move.b 107(%a6),%d2
.L5812:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5548:
	move.b -483(%a5),%d2
	moveq #0,%d1
.L5426:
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
	jeq .L5262
	move.l -470(%a5),%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l %d6,%d1
	jhi .L5262
	move.l -474(%a5),%d0
	move.l -470(%a5),%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5262
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5812
.L5549:
	move.b %d0,%d2
	jra .L5426
.L5323:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.b %d2
	jne .L5420
	move.l -502(%a5),%a4
	clr.w 2240(%a4)
	move.l -466(%a5),2228(%a4)
	tst.w %d0
	jeq .L5747
	move.l -502(%a5),%a4
	tst.w 2238(%a4)
	jne .L5423
	move.w #16384,2238(%a4)
.L5423:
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
.L5421:
	move.l -502(%a5),%a2
	move.w %d0,(%a2,%d1.l)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #5,904(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5814:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5324:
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
	jeq .L5813
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5417
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-416(%a5)
.L5418:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5419
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-414(%a5)
	move.w -418(%a5),%d0
.L5371:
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
.L5815:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5325:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d1
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	cmp.b 2251(%a4),%d1
	jeq .L5761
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
.L5824:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5420:
	move.l -502(%a5),%a2
	move.w #16384,2240(%a2)
	move.l -466(%a5),2228(%a2)
	tst.w %d0
	jne .L5423
	move.w #16384,%d0
.L5747:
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
	jra .L5814
.L5417:
	lsl.w #4,%d2
	move.w %d2,-416(%a5)
	jra .L5418
.L5813:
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
	jra .L5815
.L5419:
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
	jra .L5815
.L5326:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	tst.w 2252(%a4)
	jne .L5761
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
	jne .L5228
	jra .L5739
.L5327:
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
.L5818:
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5328:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5816
.L5413:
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
	jne .L5228
	jra .L5739
.L5329:
	cmp.l -482(%a5),%d6
	jcc .L5257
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
	jne .L5228
	jra .L5739
.L5816:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5413
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.w #8,904(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5330:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d3
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
.L5409:
	cmp.l -458(%a5),%d2
	jeq .L5410
	tst.l (%a2)
	jeq .L5410
	cmp.b 10(%a2),%d3
	jeq .L5817
.L5410:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5409
	cmp.b 106(%a6),%d3
	jne .L5751
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5818
.L5817:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5410
.L5331:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%d1
	add.l #1776,%d1
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5407:
	tst.l (%a0)
	jeq .L5408
	cmp.b 10(%a0),%d2
	jeq .L5751
.L5408:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5407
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
	jne .L5228
	jra .L5739
.L5332:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5819
.L5363:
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
	jne .L5228
	jra .L5739
.L5333:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.w %d0
	jne .L5362
	moveq #1,%d0
.L5362:
	and.l #65535,%d0
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #1,904(%a4)
	move.b 107(%a6),%d2
	jra .L5750
.L5819:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5363
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #8,904(%a4)
	move.b 107(%a6),%d2
	jra .L5750
.L5334:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5405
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
	jra .L5794
.L5335:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5257
	cmp.l -482(%a5),%d0
	jcc .L5257
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5404
	move.l -502(%a5),%a0
	add.l %d0,%a0
	move.b %d2,1680(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5342:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5257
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
	jhi .L5399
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
	jra .L5794
.L5338:
	addq.w #8,%d5
	move.w %d5,(%a2)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5759
.L5346:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5257
	cmp.l -482(%a5),%d0
	jcc .L5257
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d1
	jhi .L5383
	moveq #0,%d0
	move.b %d1,%d0
	muls.w #74,%d0
	move.l -502(%a5),%a2
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5820
	move.b %d2,44(%a0)
	move.b 107(%a6),%d2
	jra .L5750
.L5347:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d2
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%a0
	jcc .L5257
	move.b (%a4,%a0.l),%d3
	cmp.b #2,-462(%a5)
	jeq .L5821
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
	jeq .L5382
.L5381:
	cmp.b #7,%d2
	jhi .L5428
	moveq #0,%d1
	move.b %d2,%d1
	move.w %d1,%d4
	muls.w #74,%d4
	move.l -502(%a5),%a4
	cmp.b #-1,86(%a4,%d4.l)
	jeq .L5382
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
	jeq .L5751
	move.l -478(%a5),%a4
	move.l -172(%a5),900(%a4)
	move.b %d2,904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	jra .L5750
.L5820:
	move.b %d2,71(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5348:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	moveq #0,%d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-438(%a5)
	jeq .L5378
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5822
.L5378:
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
	jne .L5228
	jra .L5739
.L5319:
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
	jeq .L5262
	move.l %d1,%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l -474(%a5),%d6
	jcs .L5262
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5262
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5823
.L5822:
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5378
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.b %d2,904(%a2)
	move.b #9,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5382:
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5757
	move.l -502(%a5),%a4
	move.b #3,2342(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5228
	jra .L5739
.L5821:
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
	jra .L5381
.L5344:
	cmp.l -482(%a5),%d6
	jcc .L5257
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
	jne .L5753
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5757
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
	jra .L5824
.L5345:
	move.l -506(%a5),%d1
	addq.l #2,%d1
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d4
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%d1
	jcc .L5257
	move.b (%a4,%d1.l),%d3
	cmp.l -482(%a5),%d0
	jcc .L5257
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
	jcc .L5386
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l -482(%a5),%d1
	jcc .L5386
	move.b (%a4,%d0.l),%d0
	move.b (%a4,%d1.l),%d1
	cmp.b #7,%d4
	jhi .L5388
	lsl.w #8,%d0
	and.w #255,%d1
	or.w %d1,%d0
	muls.w #74,%d5
	move.l -502(%a5),%a2
	move.w #2,16(%a2,%d5.l)
	clr.w 80(%a2,%d5.l)
	tst.b %d3
	jeq .L5825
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
	jeq .L5753
	move.l -478(%a5),%a2
	move.l %d2,900(%a2)
	move.b %d4,904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5343:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5826
	tst.b %d0
	jeq .L5753
	and.l #255,%d0
	move.l -498(%a5),%d3
	add.l %d0,%d3
	move.l -498(%a5),%a0
	moveq #0,%d1
.L5395:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5827
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L5395
	move.b 107(%a6),%d2
	jra .L5750
.L5336:
	cmp.l -482(%a5),%d6
	jcc .L5257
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
	jra .L5828
.L5825:
	move.l %d2,62(%a2,%d5.l)
	move.l -466(%a5),66(%a2,%d5.l)
	clr.w 70(%a2,%d5.l)
	move.w %d0,72(%a2,%d5.l)
	move.w #2,74(%a2,%d5.l)
	move.b 107(%a6),%d2
	jra .L5750
.L5340:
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
	jne .L5829
	move.w -138(%a5),(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5794
.L5341:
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
	jne .L5356
	move.w %d4,%d3
.L5356:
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
	jra .L5828
.L5337:
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d0
	jhi .L5403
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
	jne .L5228
	jra .L5739
.L5339:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5257
	move.b (%a4,%d6.l),%d2
	moveq #0,%d3
	move.b %d2,%d3
	move.l -506(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-474(%a5)
	cmp.l -482(%a5),%a0
	jcc .L5257
	move.b (%a4,%a0.l),%d4
	moveq #0,%d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -472(%a5),%d0
	move.w %d0,(%a2)
	tst.b %d2
	jlt .L5400
	move.l -490(%a5),%a2
	add.l %d3,%a2
	move.b (%a2),%d5
	cmp.b #11,-462(%a5)
	jeq .L5830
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
	jls .L5435
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5436
	moveq #1,%d0
.L5436:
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
	jeq .L5438
	cmp.b -466(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-483(%a5)
.L5438:
	move.l -502(%a5),%a0
	move.l %d2,2216(%a0)
	move.l %d3,2220(%a0)
	add.b -483(%a5),%d0
.L5434:
	move.b %d0,%d1
	addq.b #1,%d1
	move.b %d1,(%a2)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -474(%a5),%d0
	cmp.l -482(%a5),%d0
	jcc .L5386
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -482(%a5),%a0
	jcc .L5386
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
	jra .L5828
.L5827:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5831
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
	jne .L5228
	jra .L5739
.L5829:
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
	jra .L5828
.L5435:
	tst.b %d4
	jne .L5439
	moveq #1,%d4
.L5439:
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
	jra .L5434
.L5830:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5434
	move.b %d5,%d0
	jra .L5434
.L5400:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5473:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5405:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5831:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5388:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5399:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5403:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5261:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5807:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5454:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5457:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5257:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5497:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5215:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5826:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5404:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5383:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5428:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5780:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5451:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5386:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5520:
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
.L5833:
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
	jeq .L5866
	move.b (%a5),2245(%a2)
	move.l %d4,2216(%a2)
	move.l %d5,2220(%a2)
	moveq #2,%d0
	cmp.l %d3,%d0
	jcc .L5835
	move.b 2(%a5),%d1
	jne .L5867
	moveq #6,%d2
	cmp.l %d3,%d2
	jcc .L5868
	move.b 6(%a5),%d4
	jne .L5852
	moveq #13,%d2
	cmp.l %d3,%d2
	jcc .L5841
.L5851:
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
.L5871:
	move.b 6(%a5),%d4
	jeq .L5851
.L5852:
	and.l #255,%d4
	moveq #0,%d2
	moveq #38,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object,%a6
	lea (1679,%a2),%a4
	lea (607,%a2),%a3
.L5849:
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d2,%d0
	jeq .L5869
	addq.l #1,%d2
	move.b 59(%sp),(%a4,%d2.l)
	move.b 60(%sp),%d0
	and.b #1,%d0
	move.b %d0,(%a3,%d2.l)
	cmp.l %d4,%d2
	jne .L5849
	moveq #13,%d2
	cmp.l %d3,%d2
	jcs .L5851
	jra .L5841
.L5867:
	and.l #255,%d1
	subq.l #1,%d1
	moveq #63,%d0
	cmp.l %d1,%d0
	jcs .L5870
.L5840:
	moveq #19,%d2
	cmp.l %d3,%d2
	jcc .L5841
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	cmp.l %d3,%d0
	jhi .L5846
	lea (1776,%a2),%a0
	and.l #65535,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (1780,%a2),%a1
	add.l %d1,%a1
.L5845:
	move.l %d3,%d1
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L5846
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
	jeq .L5871
.L5844:
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	add.l #-1776,%d0
	sub.l %a2,%d0
	add.l %a0,%d0
	cmp.l %d3,%d0
	jls .L5845
.L5846:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5870:
	moveq #63,%d1
	jra .L5840
.L5869:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5841:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5868:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5835:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5866:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5873:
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
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #12320,-(%sp)
.L5876:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a0
	move.l 534(%a0),%a2
	moveq #24,%d2
	add.l 530(%a0),%d2
	moveq #0,%d0
	move.b 107(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	lea (20,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L5877
	tst.l 52(%a2)
	jeq .L5877
	cmp.b #-2,34(%a2)
	jeq .L5927
.L5877:
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a0
	add.l 530(%a0),%d0
	move.l %d0,-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5928
.L5878:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a0
	pea 542(%a0)
	pea -26(%a5)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L5879
	moveq #0,%d0
	move.b -25(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_51,%a0
	move.l (%a0),-46(%a5)
	move.l 4(%a0),%a2
	move.l 8(%a5),%a0
	moveq #-1,%d2
	move.l %d2,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #12,%d1
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_5,%a0
	moveq #0,%d0
.L5880:
	tst.l %d1
	jne .L5929
.L5883:
	subq.l #1,%d2
	jeq .L5886
	moveq #1,%d2
	move.l %a2,%d1
	move.l -46(%a5),%a0
	jeq .L5883
	jra .L5929
.L5879:
	move.l -24(%a5),%d2
	jeq .L5930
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
	move.l %d2,-14(%a5)
	move.l -30(%a5),-10(%a5)
	move.l -42(%a5),-(%sp)
	move.l -46(%a5),-(%sp)
	pea -16(%a5)
	move.l %a2,-(%sp)
	jsr (f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (28,%sp),%sp
	tst.b %d0
	jne .L5931
.L5888:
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
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L5886:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#1036
	unlk %a5
	rts
.L5928:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L5878
.L5929:
	add.l %a0,%d1
.L5884:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L5885
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5885:
	cmp.l %d1,%a0
	jne .L5884
	jra .L5883
.L5930:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #12,%d1
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_5,%a0
	moveq #2,%d2
	moveq #0,%d0
	add.l %a0,%d1
.L5896:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L5897
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5897:
	cmp.l %d1,%a0
	jne .L5896
.L5898:
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_6,%a0
	moveq #23,%d1
	subq.l #1,%d2
	jeq .L5886
	moveq #1,%d2
	add.l %a0,%d1
	jra .L5896
.L5931:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L5888
	moveq #3,%d3
	cmp.l -42(%a5),%d3
	jcc .L5889
	move.b 2245(%a2),%d0
	move.l -46(%a5),%a0
	cmp.b 3(%a0),%d0
	jcc .L5888
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L5891
	move.l -46(%a5),%a0
	cmp.b 5(%a0),%d0
	jcs .L5893
	cmp.b #-1,%d0
	jne .L5888
.L5893:
	move.b 2251(%a2),%d2
	cmp.b #-1,%d0
	jeq .L5894
	move.l #512,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5894:
	cmp.b #-1,%d2
	jeq .L5895
	move.l #256,%d3
	or.b %d2,%d3
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5895:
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
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_8,%a0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_8+7,%d1
	moveq #0,%d0
.L5900:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5901
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5901:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L5900
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#1036
	unlk %a5
	rts
.L5927:
	move.l %d2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	move.w -16(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,366(%a2)
	clr.l -(%sp)
	moveq #24,%d0
	move.l 8(%a5),%a0
	add.l 530(%a0),%d0
	move.l %d0,-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs0JnHbfify7U_10amiga_game
	lea (12,%sp),%sp
	tst.b %d0
	jne .L5878
	jra .L5928
.L5891:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5889:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5933:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L5936(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L5936:
	.word .L5944-.L5936
	.word .L5943-.L5936
	.word .L5942-.L5936
	.word .L5941-.L5936
	.word .L5940-.L5936
	.word .L5939-.L5936
	.word .L5938-.L5936
	.word .L5937-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
	.word .L5932-.L5936
.L5943:
	btst #0,185(%a2)
	jeq .L5955
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L5935:
.L5932:
	move.l (%sp)+,%a2
	rts
.L5937:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
.L5944:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin
.L5942:
	btst #0,185(%a2)
	jeq .L5956
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save
.L5941:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4load
.L5940:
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
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
.L5939:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
.L5938:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
.L5955:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L5932
.L5956:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-220
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
	move.w 14(%a5),-190(%a5)
.L5958:
	moveq #3,%d0
	cmp.l 2328(%a6),%d0
	jcc .L5959
	move.l 2324(%a6),%a0
	move.b 3(%a0),%d0
	jeq .L5960
	and.l #255,%d0
	subq.l #1,%d0
	move.l %d0,-180(%a5)
	clr.l -194(%a5)
	move.w -190(%a5),%d1
	not.w %d1
	move.w %d1,-176(%a5)
	move.l %a6,-174(%a5)
	lea (16,%a6),%a6
.L5962:
	move.w -190(%a5),%d1
	add.w %d1,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L5965
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -176(%a5),%d1
	jls .L5988
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L5965
	move.b #2,59(%a6)
.L5965:
	cmp.w #2,(%a6)
	jeq .L5992
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6063
.L5992:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jeq .L6064
.L6056:
.L5963:
	addq.l #1,-194(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -194(%a5),%d0
	jne .L5962
	pea g_anon_36683225439e53b7ed2c8edfda26a160_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6063:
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
	jne .L6065
	move.l #3840,-166(%a5)
	move.l #15360,%d2
.L5994:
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
	jle .L5995
	moveq #26,%d0
.L5995:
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
	jeq .L6025
	move.w -32(%a5),%d1
	move.l -36(%a5),%d0
	add.l %d0,-220(%a5)
	move.w -46(%a5),%d3
	move.w -44(%a5),%d5
	move.w -42(%a5),%d7
	move.w -40(%a5),-212(%a5)
.L6000:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jhi .L6066
.L6023:
	sub.l %d0,-220(%a5)
	add.w %d7,%d3
	move.w %d3,-14(%a5)
	add.w -212(%a5),%d5
	move.w %d5,-12(%a5)
	clr.w -38(%a5)
.L6025:
	move.l -188(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a4,%d0
	jhi .L6016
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
	jeq .L5999
	move.w -14(%a5),%d4
	move.w -12(%a5),%d6
	move.l %a4,-216(%a5)
	move.w -182(%a5),%d2
	move.l %a6,-170(%a5)
.L6001:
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
	jne .L6029
	cmp.w %d6,%d5
	jne .L6029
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
.L6009:
	move.l %d7,%d1
	lsr.l #2,%d7
	cmp.l %d1,%d0
	jcs .L6009
	move.w %a3,%a1
	move.w %a2,-212(%a5)
	tst.l %d1
	jne .L6067
	clr.w -38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a3,-42(%a5)
	move.w %a2,-40(%a5)
.L6014:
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
	jhi .L6016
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
	jne .L6001
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
.L5999:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6019
	move.b %d0,-3(%a5)
.L6019:
	move.w #2,-74(%a5)
.L6024:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6079:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jne .L6056
.L6064:
	move.l -174(%a5),%a6
.L5960:
	move.b 2250(%a6),%d5
	jeq .L5966
	and.l #255,%d5
	lea (682,%a6),%a2
	moveq #0,%d3
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -190(%a5),%d6
.L5967:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6068
	move.w %d6,%d1
.L5968:
	move.w (%a2),%d0
	jeq .L5984
.L6070:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L5985
	move.w %d0,%a0
.L5985:
	move.w %d0,%a1
	sub.w %a0,%a1
	move.w %a1,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6069
.L5986:
	tst.w %d2
	jeq .L5984
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6070
.L5984:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L5967
.L5966:
	move.l %a6,-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	moveq #0,%d2
	move.w -190(%a5),%d2
	lea (900,%a6),%a0
	move.l %a6,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L5969:
	cmp.b #1,5(%a0)
	jeq .L6071
.L5970:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5969
.L6073:
	move.w 2238(%a6),%d1
	move.w 2240(%a6),%a0
	cmp.w %a0,%d1
	jeq .L5979
	moveq #0,%d0
	move.w 2242(%a6),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6072
	cmp.w %a0,%d1
	jcc .L5974
.L6075:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6057
.L5976:
	move.w %a0,2238(%a6)
.L5979:
	btst #0,2244(%a6)
	jeq .L5980
	move.l %a6,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L5981:
.L5988:
	add.w -190(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L5965
	cmp.w 56(%a6),%d1
	jcs .L5965
	move.b #2,59(%a6)
	jra .L5965
.L6069:
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L5986
.L6071:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L5971
	moveq #0,%d0
	move.l %d0,(%a0)
.L6074:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5969
	jra .L6073
.L5971:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6074
.L5980:
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L6065:
	and.l #65535,%d2
	move.l %d2,%d0
	lsr.l #2,%d0
	move.l %d0,-166(%a5)
	jra .L5994
.L5974:
	cmp.w %d1,%d0
	jcc .L5976
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L5976
.L6057:
	move.w %d1,%a0
	move.w %a0,2238(%a6)
	jra .L5979
.L6072:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L5974
	jra .L6075
.L6029:
	cmp.w #0,%a3
	jlt .L6004
	cmp.w #0,%a2
	jlt .L6076
	cmp.l %a3,%a2
	jls .L6058
.L6006:
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
.L6081:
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
	jra .L6009
.L6076:
	move.l -202(%a5),%d0
	sub.l %a4,%d0
	cmp.l %a3,%d0
	jhi .L6006
.L6058:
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
	jra .L6009
.L6067:
	moveq #0,%d7
.L6013:
	move.l %d1,%a0
	add.l %d7,%a0
	lsr.l #1,%d7
	cmp.l %a0,%d0
	jcs .L6011
	add.l %d1,%d7
	sub.l %a0,%d0
.L6011:
	lsr.l #2,%d1
	jne .L6013
.L6012:
	move.w %d7,-38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a1,-42(%a5)
	move.w -212(%a5),-40(%a5)
	tst.w %d7
	jeq .L6014
	move.w %d7,%d4
	move.l %a6,%d6
	move.l %a4,-162(%a5)
	move.l -216(%a5),%a4
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
	move.l %d7,%d2
	move.w %a1,%d7
	cmp.b #1,-195(%a5)
	jls .L6077
	cmp.w #0,%a3
	jlt .L6078
.L6021:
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
.L6083:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jls .L6023
.L6066:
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
	jra .L6079
.L6004:
	move.l -206(%a5),%d0
	sub.l %a6,%d0
	cmp.w #0,%a2
	jlt .L6080
	cmp.l %a2,%d0
	jcs .L6006
.L6028:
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
	jra .L6009
.L6080:
	move.l -202(%a5),%d1
	sub.l %a4,%d1
	cmp.l %d0,%d1
	jls .L6028
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
	jra .L6081
.L6077:
	cmp.w #0,%a2
	jlt .L6082
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
.L6084:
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
	jra .L6083
.L6078:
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
	jra .L6083
.L6082:
	move.l -202(%a5),%a2
	sub.l -162(%a5),%a2
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
	jra .L6084
.L6016:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6068:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5959:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6086:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6088
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6089
	subq.w #2,%d0
	and.l #65535,%d0
	add.l %d0,%d0
	move.w .L6092(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6092:
	.word .L6096-.L6092
	.word .L6095-.L6092
	.word .L6094-.L6092
	.word .L6093-.L6092
	.word .L6091-.L6092
.L6091:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6122:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6299
.L6123:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6122
.L6088:
	clr.b %d0
.L6196:
.L6085:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6089:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6300
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6105:
	tst.l (%a2)
	jne .L6301
.L6106:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6105
	cmp.w #-1,-66(%a5)
	jeq .L6302
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6303
.L6139:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6142
.L6143:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6088
.L6141:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6088
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6088
.L6138:
	move.l %a3,%a2
	moveq #0,%d4
.L6144:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6145
	cmp.b #1,12(%a2)
	jeq .L6304
.L6145:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6144
	cmp.b #7,%d2
	jhi .L6305
	and.l #255,%d2
	muls.w #74,%d2
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d2.l)
	tst.b -52(%a5)
	jne .L6148
	st -60(%a5)
.L6148:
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
.L6149:
	tst.l (%a3)
	jeq .L6306
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6149
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6088
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6085
.L6301:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6106
	clr.b %d0
	jra .L6085
.L6093:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6102
	tst.b %d0
	jeq .L6307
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
.L6113:
	move.l 4(%a2),%a1
	cmp.w #0,%a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	moveq #0,%d0
.L6114:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6308
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6114
.L6118:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6113
	clr.b %d2
.L6116:
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6119:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6120
	tst.b %d2
	jne .L6157
.L6158:
	btst #0,10(%a3)
	jne .L6204
	cmp.l -68(%a5),%a2
	jeq .L6164
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6120
	addq.l #1,%a2
	jra .L6158
.L6094:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6088
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6309
	cmp.b %d3,%d0
	jls .L6088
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
	jne .L6310
.L6153:
	moveq #7,%d3
	cmp.l %d4,%d3
	jcs .L6154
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
	jne .L6156
	moveq #0,%d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6156:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6315:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6095:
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
	jra .L6105
.L6096:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6097:
	tst.l (%a2)
	jne .L6311
.L6103:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6097
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	moveq #0,%d3
.L6133:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6132
	cmp.b #1,12(%a3)
	jeq .L6312
.L6132:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6133
	cmp.b #7,%d2
	jhi .L6313
	and.l #255,%d2
	move.w %d2,%d0
	muls.w #74,%d0
	move.l 8(%a5),%a4
	lea 16(%a4,%d0.l),%a3
	move.w #2,(%a3)
	move.w %d4,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6314
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6193:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6194
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
.L6195:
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
	jeq .L6088
.L6292:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6315
.L6311:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6103
	clr.b %d0
	jra .L6085
.L6299:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6123
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6124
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
.L6126:
	move.l (%a2),%a3
	cmp.w #0,%a3
	jne .L6316
.L6129:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6126
.L6124:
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
.L6166:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6170
	cmp.w #-20537,%d3
	jhi .L6170
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6172:
	cmp.w #2,(%a0)
	jeq .L6173
	cmp.w #5,%d4
	jls .L6173
	moveq #5,%d4
.L6173:
	cmp.b #2,59(%a0)
	jeq .L6175
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6175
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6175
	move.w %d1,%d4
.L6175:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6172
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6102
	tst.b %d1
	jne .L6317
	move.w #800,%a1
.L6185:
	lea (%a2,%a1.l),%a0
.L6180:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6181
	cmp.b #1,9(%a0)
	jeq .L6318
.L6181:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6180
.L6184:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6186
	move.w 2242(%a4),%d1
	jeq .L6186
	cmp.w %a1,%d0
	jls .L6187
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6188:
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
	jls .L6186
	move.w %a0,%d4
.L6186:
	tst.w %d4
	jne .L6192
	moveq #1,%d4
.L6192:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6166
.L6170:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6156
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6156
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6156
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6315
.L6312:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6132
.L6314:
	lsl.w #4,%d4
	jra .L6193
.L6159:
	cmp.l (%a0),%d1
	jne .L6162
	move.w %a1,%d5
	tst.b %d5
	jne .L6319
.L6162:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6159
	cmp.l -68(%a5),%a2
	jeq .L6164
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6120
.L6165:
	move.l %a2,%d4
	move.l %d0,%a2
.L6157:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	moveq #0,%d0
	jra .L6159
.L6319:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6204
	pea (%a0,%d0.l)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6204
	cmp.l -68(%a5),%a2
	jeq .L6164
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6165
.L6120:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6303:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6139
.L6140:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6088
	cmp.w #-1,-44(%a5)
	jne .L6320
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6144
.L6142:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6143
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6088
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6141
.L6307:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6085
.L6304:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6145
.L6316:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6129
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6321
	jcc .L6129
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6322:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6126
	jra .L6124
.L6318:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6182
	moveq #50,%d1
.L6182:
	cmp.w %d4,%d1
	jcc .L6183
	move.w %d1,%d4
.L6183:
	cmp.w #1680,%a1
	jeq .L6184
	lea (%a2,%a1.l),%a0
	jra .L6180
.L6317:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6178:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6179
	move.w %a1,%d4
.L6179:
	cmp.l %a0,%d1
	jne .L6178
	move.w #800,%a1
	jra .L6185
.L6310:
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
	jra .L6153
.L6308:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6116
	pea (%a0,%d0.l)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6118
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6119
.L6164:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6088
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6315
.L6204:
	move.l %d4,%d0
	move.l %a2,%d4
.L6160:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6119
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6315
.L6302:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6088
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6144
.L6194:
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
	jne .L6292
	jra .L6088
.L6300:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6105
.L6306:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6088
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6315
.L6187:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6188
.L6321:
	cmp.b -64(%a5),%d0
	jcc .L6129
	move.b %d0,-64(%a5)
	jra .L6322
.L6320:
	move.w -44(%a5),-66(%a5)
	jra .L6141
.L6305:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6309:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6154:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6102:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6313:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6324:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6325
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6330
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6330:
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
.L6327:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6325:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6332:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5order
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
	jeq .L6333
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6333:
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
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6338:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6546
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6547
.L6344:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6356
	cmp.b #2,%d1
	jne .L6548
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6549
	tst.b %d0
	jeq .L6378
	cmp.b #1,%d0
	jne .L6550
	cmp.b #68,%d1
	jhi .L6382
	cmp.b #66,%d1
	jhi .L6365
	cmp.b #55,%d1
	jeq .L6384
	cmp.b #64,%d1
	jne .L6337
.L6365:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6470
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row
.L6547:
	tst.b %d0
	jne .L6346
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6355
	tst.b %d1
	jeq .L6344
.L6346:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6337:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6546:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6337
	cmp.b #2,%d0
	jne .L6551
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6552
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6337
.L6348:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6353
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6337
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6548:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	tst.l %d0
	jne .L6360
	cmp.w #179,-38(%a5)
	jgt .L6360
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6365
	cmp.b #7,%d0
	jeq .L6366
	tst.b %d0
	jne .L6516
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6337
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6337
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6355
	tst.b %d0
	jne .L6442
	btst #0,184(%a2)
	jne .L6553
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6554
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6555
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6455:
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
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6570:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6551:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6337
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
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6462
	moveq #39,%d3
	cmp.l -34(%a5),%d3
	jcs .L6351
	move.w -32(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
	add.b #76,%d0
	jra .L6348
.L6356:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6516
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6374
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6374
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6459
	cmp.w #-1,%d0
	jeq .L6459
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6374:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6343:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6516:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6519
.L6463:
	moveq #7,%d0
.L6376:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6558:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6360:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6369
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6370
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6371
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6556
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6557
	tst.b %d0
	jeq .L6405
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6459
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6355
	tst.b %d0
	jeq .L6337
.L6459:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play9next_line
.L6557:
	tst.b %d0
	jne .L6463
.L6519:
	move.l -42(%a5),%a2
.L6536:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6558
.L6550:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6337
	and.l #255,%d1
	add.l %d1,%d1
	move.w .L6386(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6386:
	.word .L6384-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6385-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6385-.L6386
	.word .L6385-.L6386
	.word .L6387-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6337-.L6386
	.word .L6385-.L6386
.L6370:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6417
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6355
	tst.b %d0
	jne .L6417
	btst #0,184(%a2)
	jne .L6459
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	moveq #0,%d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6355
	cmp.l %d0,%d1
	jls .L6337
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6366:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5begin
.L6382:
	cmp.b #95,%d1
	jne .L6337
.L6383:
.L6385:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6536
.L6541:
	moveq #7,%d0
	jra .L6376
.L6384:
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
.L6387:
	cmp.b #7,%d0
	jeq .L6337
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6541
	jra .L6536
.L6552:
	clr.b %d0
	jra .L6348
.L6378:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6337
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6388
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L6390(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6390:
	.word .L6396-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6395-.L6390
	.word .L6388-.L6390
	.word .L6459-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6459-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6393-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6392-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6391-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6388-.L6390
	.word .L6389-.L6390
.L6388:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6337
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6355
	tst.b %d0
	jne .L6406
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play11choose_verb
.L6389:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
.L6391:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4load
.L6392:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4save
.L6393:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6559
.L6398:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6404
	btst #0,500(%a2)
	jeq .L6405
.L6404:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6394:
.L6401:
.L6559:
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
	jeq .L6398
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6405:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6395:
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
	jeq .L6464
	lea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_15_llvm_11859364935115470481,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
.L6402:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6403
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6403:
	cmp.l %d1,%a0
	jne .L6402
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6396:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6549:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
.L6470:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row
.L6556:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6459
	tst.b 838(%a2)
	jne .L6459
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6355
	tst.b %d2
	jne .L6459
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6560
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play11choose_verb
.L6371:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6467
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6351
	move.w -26(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
.L6409:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6561
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6420
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6562
.L6427:
	cmp.w #3,%d1
	jgt .L6420
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6563
.L6428:
	cmp.w #3,%d1
	jgt .L6420
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6562:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6427
.L6563:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6428
.L6369:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6415
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6355
	tst.b %d0
	jne .L6415
	btst #0,184(%a2)
	jne .L6459
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6430
	moveq #16,%d0
.L6430:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6415:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6469
	moveq #0,%d0
.L6432:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6432
.L6431:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6564:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6417:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3end_llvm_11859364935115470481
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6337
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6564
.L6462:
	moveq #75,%d0
.L6350:
	jra .L6348
.L6561:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6421:
	cmp.b (%a0),%d0
	jeq .L6565
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6421
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6469:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6564
.L6420:
	cmp.b #-1,%d0
	jeq .L6337
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6532:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6571:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6467:
	st %d0
	jra .L6409
.L6442:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6337
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6337
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6566
.L6445:
	cmp.w #3,%d0
	jgt .L6337
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6567
.L6446:
	cmp.w #3,%d0
	jgt .L6337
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
.L6566:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6445
.L6567:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6446
.L6565:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6560:
	subq.l #2,%d0
	jne .L6337
	cmp.w #-1,-32(%a5)
	jeq .L6337
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6568
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6569
.L6436:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6569:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6437
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6436
.L6437:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6464:
	lea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_16_llvm_11859364935115470481,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
	jra .L6402
.L6553:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6337
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6448:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6449
.L6452:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6337
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6452
.L6449:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6452
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_f24d462d7c0dbbb1d056761fdec02186_22,%a0
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_22+19,%d1
	moveq #0,%d0
.L6456:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6457
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6457:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6456
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6555:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6570
.L6406:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6532
.L6554:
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
	jra .L6571
.L6568:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6355:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6353:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6351:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5press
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
.L6573:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6574:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6574
	lea g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a0
	moveq #0,%d1
.L6575:
	move.w %d1,-3496(%a5)
	move.w -3496(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6575
	moveq #4,%d1
	move.l %d1,-3450(%a5)
	move.l %a5,%d0
	add.l #-3450,%d0
	lea g_anon_1f49ad2485b713d6666c69e87817fa99_6,%a1
	moveq #0,%d0
	move.l -3450(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d2
	move.l %d2,-3454(%a5)
	move.l %a5,%d0
	add.l #-3454,%d0
	move.l #131074,%d1
	move.l -3454(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	move.l %d0,%d2
	moveq #4,%d3
	move.l %d3,-3458(%a5)
	move.l %a5,%d0
	add.l #-3458,%d0
	move.l -3458(%a5),%a0
	move.l (%a0),%a0
	move.l 322(%a0),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6576
.L6577:
	cmp.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6578
	cmp.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6576
.L6578:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6576
	move.l %d0,%a0
	jra .L6577
.L6576:
	move.l %d2,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3518(%a5)
	btst #1,15(%a1)
	jne .L6579
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6580
.L6581:
	cmp.w #0,%a1
	jne .L6584
	move.l %a0,%a1
.L6582:
.L6583:
	move.l (%a0),%a0
	cmp.w #0,%a0
	jeq .L6580
.L6584:
	move.l 4(%a0),%d5
	cmp.l 4(%a1),%d5
	jls .L6583
	move.l %a0,%a1
	jra .L6583
.L6580:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L6850
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3522(%a5)
	moveq #4,%d0
	move.l %d0,-3462(%a5)
	move.l %a5,%d0
	add.l #-3462,%d0
	move.l %d5,%d0
	move.l -3462(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jeq .L6579
.L6586:
	and.w #65528,%d2
	tst.l -3522(%a5)
	jeq .L6587
	add.l #-12288,%d2
	move.l %d2,-3518(%a5)
.L6587:
	moveq #4,%d7
	move.l %d7,-3466(%a5)
	move.l %a5,%d0
	add.l #-3466,%d0
	move.l -3518(%a5),%d0
	moveq #2,%d1
	move.l -3466(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,-3526(%a5)
	tst.l -3522(%a5)
	jne .L6588
	moveq #4,%d6
	move.l %d6,-3470(%a5)
	move.l %a5,%d0
	add.l #-3470,%d0
	moveq #2,%d1
	swap %d1
	move.l -3470(%a5),%a0
	move.l (%a0),%a6
	jsr -216(%a6)
	and.w #65528,%d0
	cmp.l #12288,%d0
	jcs .L6851
	add.l #-12288,%d0
	move.l %d0,-3522(%a5)
	moveq #4,%d5
	move.l %d5,-3474(%a5)
	move.l %a5,%d0
	add.l #-3474,%d0
	move.l -3522(%a5),%d0
	moveq #0,%d1
	move.l -3474(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
.L6588:
	moveq #4,%d1
	move.l %d1,-3478(%a5)
	move.l %a5,%d0
	add.l #-3478,%d0
	moveq #5,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time6SERVER,%a1
	move.l -3478(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0
	moveq #4,%d2
	move.l %d2,-3486(%a5)
	move.l %a5,%d0
	add.l #-3486,%d0
	moveq #-1,%d0
	move.l -3486(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4PORT+15
	moveq #4,%d3
	move.l %d3,-3490(%a5)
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
	moveq #4,%d4
	move.l %d4,-3494(%a5)
	move.l %a5,%d0
	add.l #-3494,%d0
	lea g_anon_1f49ad2485b713d6666c69e87817fa99_9,%a0
	moveq #0,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST,%a1
	moveq #0,%d1
	move.l -3494(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6590
	move.w #9,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST+28
	move.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7HANDLER,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST+40
	moveq #4,%d0
	move.l %d0,-3482(%a5)
	move.l %a5,%d0
	add.l #-3482,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7REQUEST,%a1
	move.l -3482(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6590:
	tst.l -3526(%a5)
	jeq .L6728
	move.l -3526(%a5),-3334(%a5)
	move.l -3518(%a5),-3330(%a5)
	move.l %a4,-3322(%a5)
	move.l -3522(%a5),-3318(%a5)
	clr.l -3314(%a5)
	move.l 8(%a5),-3310(%a5)
	clr.l -3306(%a5)
	clr.w -3302(%a5)
	cmp.l #12287,-3518(%a5)
	jls .L6728
	move.l -3526(%a5),%d2
	add.l #6144,%d2
	move.l %d2,-3508(%a5)
	move.l #12288,-3326(%a5)
	pea 2.w
	move.l -3526(%a5),-(%sp)
	pea 2.w
	pea -3310(%a5)
	jsr f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5parts9read_well
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jne .L6728
	cmp.l #1023,-3522(%a5)
	jls .L6728
	move.l #1024,-3314(%a5)
	cmp.w #0,%a4
	jeq .L6728
	pea 1024.w
	move.l -3526(%a5),-(%sp)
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
	jne .L6728
	moveq #0,%d0
	move.b 4(%a4),%d0
	lsl.l #8,%d0
	or.b 5(%a4),%d0
	cmp.w #3,%d0
	jne .L6728
	cmp.b #63,9(%a4)
	jhi .L6728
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
.L6592:
	move.l -3562(%a5),%d3
	moveq #0,%d4
	move.b 9(%a4),%d4
	cmp.l %d4,%d3
	jcc .L6593
	move.l %d3,%d4
.L6593:
	tst.l %d4
	jne .L6852
.L6596:
	move.l -3554(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3554(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3562(%a5)
	move.l -3566(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3566(%a5)
	move.l -3554(%a5),%a0
	cmp.l -3534(%a5),%a0
	jne .L6592
.L6854:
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
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4need,%a4
	jsr (%a4)
	move.l -3400(%a5),%d2
	lea (24,%sp),%sp
	jeq .L6728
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
	cmp.w #0,%a2
	jeq .L6728
	move.l -3330(%a5),%d4
	move.l -3326(%a5),%d3
	move.l %d4,%d0
	sub.l %d3,%d0
	cmp.l #14399,%d0
	jhi .L6853
.L6591:
.L6727:
.L6728:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6579:
	clr.l -3522(%a5)
	sub.l %a4,%a4
	jra .L6587
.L6852:
	clr.l %d6
	clr.l %d7
	moveq #0,%d2
	lea (-2318,%a5),%a0
	move.l %a0,-3542(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a3
	lea (-2584,%a5),%a1
	move.l %a1,-3546(%a5)
	lea (-3114,%a5),%a0
	move.l %a0,-3550(%a5)
	lea (-3182,%a5),%a2
	move.l %d4,-3538(%a5)
.L6595:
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
	jne .L6747
	move.w %a6,%d1
	cmp.b %d1,%d4
	jeq .L6734
.L6747:
	addq.l #1,%d2
	move.l -3566(%a5),%d5
	or.l %d6,%d5
	move.l %d5,-3246(%a5)
	move.l -3562(%a5),%d0
	or.l %d7,%d0
	move.l %d0,-3242(%a5)
	lea (-3246,%a5),%a0
	move.l %a0,-3570(%a5)
	lea (-1334,%a5),%a6
.L6598:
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
	jne .L6598
	moveq #1,%d0
	add.l #0,%d7
	addx.l %d0,%d6
	cmp.l -3538(%a5),%d2
	jne .L6595
	move.l -3554(%a5),%a0
	move.b %d3,(%a0)
	addq.l #1,-3554(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-3562(%a5)
	move.l -3566(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-3566(%a5)
	move.l -3554(%a5),%a0
	cmp.l -3534(%a5),%a0
	jne .L6592
	jra .L6854
.L6734:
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
	move.l -3554(%a5),%a0
	cmp.l -3534(%a5),%a0
	jne .L6592
	jra .L6854
.L6853:
	move.l -3334(%a5),%d5
	jeq .L6728
	move.l -3404(%a5),%a6
	move.l %d3,%d0
	add.l #14400,%d0
	move.l %d5,%d1
	add.l %d3,%d1
	move.l %d1,-3566(%a5)
	move.l %d1,-3182(%a5)
	move.l #320,-3178(%a5)
	moveq #72,%d7
	move.l %d7,-3174(%a5)
	moveq #5,%d1
	move.l %d1,-3170(%a5)
	moveq #40,%d7
	move.l %d7,-3166(%a5)
	move.l %d4,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6728
	add.l %d5,%d0
	move.l %d0,-3558(%a5)
	move.l %d3,%a3
	lea (14984,%a3),%a3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.w #135,%a6
	jls .L6855
	sub.l %a3,%d4
	moveq #79,%d0
	cmp.l %d4,%d0
	jcc .L6728
	add.l #15064,%d3
	move.l %d3,-3326(%a5)
	add.l %d5,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 68(%a2),%d0
	move.b %d0,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_0
	move.b 69(%a2),%d0
	move.b %d0,g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_1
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
	lea (-3182,%a5),%a0
	move.l %a0,-3550(%a5)
	pea -3182(%a5)
	pea -3334(%a5)
	move.l %a5,%d4
	add.l #-2318,%d4
	move.l %d4,-(%sp)
	jsr f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-2301(%a5)
	jeq .L6728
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
	jsr f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE3newBX_
	lea (32,%sp),%sp
	cmp.b #2,-3097(%a5)
	jeq .L6728
	pea 60.w
	move.l %d5,-(%sp)
	pea -1274(%a5)
	jsr memcpy
	move.l %a5,%d7
	add.l #-1334,%d7
	pea 60.w
	move.l -3512(%a5),-(%sp)
	move.l %d7,-(%sp)
	jsr memcpy
	pea 120.w
	move.l %d7,-(%sp)
	pea -792(%a5)
	jsr memcpy
	moveq #1,%d0
	move.l %d0,-832(%a5)
	move.l -3566(%a5),-828(%a5)
	move.l #320,-824(%a5)
	moveq #72,%d1
	move.l %d1,-820(%a5)
	moveq #5,%d3
	move.l %d3,-816(%a5)
	moveq #40,%d0
	move.l %d0,-812(%a5)
	move.l %d2,-840(%a5)
	move.l %d6,-836(%a5)
	move.l %a2,-804(%a5)
	move.l %a6,-800(%a5)
	moveq #64,%d1
	move.l %d1,-796(%a5)
	move.l -3558(%a5),-808(%a5)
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
	lea f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -812(%a5),-3566(%a5)
	move.l -816(%a5),%d3
	move.l %d3,-(%sp)
	move.l -3566(%a5),-(%sp)
	jsr __mulsi3
	move.w #-40,%a0
	add.l %d0,%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (20,%sp),%sp
	tst.l %d3
	jeq .L6607
	move.l -828(%a5),%d2
	moveq #0,%d6
.L6606:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l -3566(%a5),%d2
	cmp.l %d3,%d6
	jne .L6606
.L6607:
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
	moveq #32,%d3
	move.l %d3,-3234(%a5)
	clr.l -3246(%a5)
	clr.l -3242(%a5)
	move.w #1,-3230(%a5)
	lea (-3246,%a5),%a0
	move.l %a0,-3554(%a5)
	pea -3246(%a5)
	pea 1.w
	move.l -3530(%a5),%a1
	pea 48(%a1)
	lea f__RNvMs_NtCscSwgVOk8hjQ_17amiga_bare_screen6copperINtB4_4ListNtCsl0fMY5Ezxl9_12amiga_screen6LayoutE7coloursBX_,%a2
	jsr (%a2)
	move.l %d2,-3238(%a5)
	moveq #32,%d6
	move.l %d6,-3234(%a5)
	clr.l -3246(%a5)
	clr.l -3242(%a5)
	move.w #1,-3230(%a5)
	pea -3246(%a5)
	pea 1.w
	move.l -3530(%a5),%a0
	pea 108(%a0)
	jsr (%a2)
	lea (32,%sp),%sp
	move.l -3530(%a5),(%sp)
	jsr f__RNvMs0_Csl0fMY5Ezxl9_12amiga_screenNtB5_6Screen4dark
	move.l -756(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCscSwgVOk8hjQ_17amiga_bare_screen14vertical_blank,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0
	pea 266.w
	move.l -3530(%a5),-(%sp)
	pea -2850(%a5)
	jsr memcpy
	move.w -840(%a5),%a2
	move.b -575(%a5),%d3
	lea (16,%sp),%sp
	cmp.b #2,%d3
	jeq .L6728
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
	jeq .L6728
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
	moveq #4,%d1
	move.l %d1,-3182(%a5)
	move.l -3550(%a5),%d2
	move.l -3182(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
	move.l -3530(%a5),%a0
	clr.l (%a0)
	clr.l 4(%a0)
	moveq #1,%d2
	move.l %d2,8(%a0)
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
	pea 152.w
	move.l %a0,-(%sp)
	pea g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3246(%a5)
	move.l -3554(%a5),%d2
	move.l -3246(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1
	move.l -1244(%a5),%a2
	move.l -1240(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d5
	cmp.l %d4,%d5
	jcc .L6608
	move.b 9(%a2),%d5
	move.l -3330(%a5),-3558(%a5)
	move.l -3326(%a5),-3566(%a5)
	tst.b %d5
	jne .L6856
	moveq #0,%d0
	sub.l %a6,%a6
.L6609:
	move.l -3334(%a5),%d5
	move.l -3566(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3326(%a5)
	tst.l %d5
	jeq .L6616
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	pea -3384(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -3558(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jls .L6616
	move.l -3566(%a5),%d3
	add.l %d5,%d3
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,-3563(%a5)
	move.l %d3,%d6
	and.l #16777215,%d6
	move.l -3384(%a5),-3558(%a5)
	move.l %d2,%d1
	add.l #5632,%d1
	move.l %d1,-3326(%a5)
	lea (-3246,%a5),%a2
	moveq #0,%d4
.L6617:
	pea 16.w
	pea .LC0
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d4
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d0
	cmp.l %d4,%d0
	jne .L6617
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
	pea -3246(%a5)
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
	move.l #g__RNvNtCs0JnHbfify7U_10amiga_game4play4GAME,-286(%a5)
	moveq #1,%d3
	move.l %d3,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d4
	move.l %d4,-274(%a5)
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
	move.l #g__RNvNtCs0JnHbfify7U_10amiga_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_f24d462d7c0dbbb1d056761fdec02186_17,-3360(%a5)
	moveq #35,%d6
	move.l %d6,-3356(%a5)
	clr.b -3352(%a5)
	lea (-3360,%a5),%a0
	move.l %a0,-3296(%a5)
	moveq #1,%d0
	move.l %d0,-3292(%a5)
	clr.w -3298(%a5)
	move.b #2,-3300(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3300,%d4
	lea f__RNvMs_NtCsl0fMY5Ezxl9_12amiga_screen5boardNtB6_6Screen5board,%a2
	move.l -3512(%a5),%d3
.L6618:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6618
	move.l %a5,%d3
	add.l #-3360,%d3
	move.l %a5,%d5
	add.l #-3368,%d5
	lea f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game,%a6
	move.l %a5,%d6
	add.l #-3392,%d6
.L6619:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3334(%a5)
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3360(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jeq .L6857
.L6620:
	move.l -3356(%a5),%d2
	move.l %a2,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	pea -3334(%a5)
	move.l %d7,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a4)
	move.l -3368(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6858
	move.l %d0,-274(%a5)
	move.l -3364(%a5),-270(%a5)
	tst.l %d2
	jeq .L6859
	moveq #0,%d2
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
	jeq .L6627
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	pea -3334(%a5)
	move.l %d7,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	tst.l -3392(%a5)
	jeq .L6860
.L6627:
	moveq #2,%d0
	cmp.l -2544(%a5),%d0
	jcc .L6861
	move.l -2548(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L6862
.L6631:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jeq .L6863
.L6629:
	moveq #4,%d0
	move.l %d0,-3182(%a5)
	move.l -3550(%a5),%d5
	move.l -3182(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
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
	moveq #1,%d7
	move.l %d7,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+30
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
	moveq #4,%d0
	move.l %d0,-3246(%a5)
	move.l -3554(%a5),%d5
	move.l -3246(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l -3530(%a5),-(%sp)
	jsr memset
	and.l #255,%d2
	lea g_switch_table_amiga_main_9,%a0
	moveq #0,%d1
	move.b (%a0,%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6698
	lsl.l #2,%d2
	lea g_switch_table_amiga_main,%a0
	move.l (%a0,%d2.l),%a0
	add.l %a0,%d1
	moveq #0,%d0
.L6701:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6702
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6702:
	cmp.l %d1,%a0
	jne .L6701
.L6698:
	move.l -760(%a5),%d0
	lea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_50,%a0
.L6703:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6704
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6704:
	cmp.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_50+6,%a0
	jne .L6703
	move.l -3518(%a5),-(%sp)
	move.l -3530(%a5),-(%sp)
	lea (f__RNvMNtCs0JnHbfify7U_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_51,%a0
.L6705:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6706
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6706:
	cmp.l #g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_51+8,%a0
	jne .L6705
	move.l -3522(%a5),-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L6864
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -2556(%a5),%d3
	move.l -2560(%a5),%d4
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6712
	move.l -2572(%a5),%d2
	moveq #0,%d5
.L6711:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d3,%d2
	cmp.l %d4,%d5
	jne .L6711
.L6712:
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
	jne .L6865
	moveq #4,%d2
.L6709:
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
	jeq .L6719
	move.l %d7,%d2
	add.l %d7,%d2
	add.l -2572(%a5),%d2
	or.w #768,%d6
	moveq #0,%d5
.L6718:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d3,%d2
	cmp.l %d4,%d5
	jne .L6718
.L6719:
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
	pea 44.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen4text4draw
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
	jge .L6715
	move.w %d1,%d5
.L6715:
	move.l -2564(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6716
	moveq #14,%d0
.L6716:
	move.w %d0,%d6
	tst.w %d5
	jle .L6723
	cmp.w #2,%d1
	jle .L6723
	move.l -2572(%a5),%a4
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
	jeq .L6723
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
.L6724:
	move.l %d6,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L6866
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d2,14676048
	move.l %a4,14676052
	move.w %a2,14676056
	add.l %d3,%a4
	cmp.l %d4,%d6
	jne .L6724
.L6723:
	jsr (%a3)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
.L6722:
	move.l (%a2),%d1
.L6726:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6726
	move.l (%a2),%d1
	jra .L6726
.L6851:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3522(%a5)
	moveq #4,%d5
	move.l %d5,-3474(%a5)
	move.l %a5,%d0
	add.l #-3474,%d0
	move.l -3522(%a5),%d0
	moveq #0,%d1
	move.l -3474(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
	jra .L6588
.L6850:
	move.l #4096,%d0
	add.l #-4096,%d0
	moveq #-8,%d5
	and.l %d0,%d5
	move.l %d5,-3522(%a5)
	moveq #4,%d0
	move.l %d0,-3462(%a5)
	move.l %a5,%d0
	add.l #-3462,%d0
	move.l %d5,%d0
	move.l -3462(%a5),%a0
	move.l (%a0),%a6
	jsr -204(%a6)
	move.l %d0,%a4
	tst.l %d0
	jne .L6586
	jra .L6579
.L6860:
	moveq #0,%d2
	move.b -3388(%a5),%d2
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	moveq #0,%d0
	move.b -3387(%a5),%d0
	swap %d0
	clr.w %d0
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	clr.w %d0
	swap %d0
.L6621:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6628
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3334(%a5)
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3360(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jne .L6620
.L6857:
	move.b -3356(%a5),%d2
	move.b -3355(%a5),%d0
	jra .L6621
.L6862:
	pea 8.w
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3438,%d2
	move.l #f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press,-3566(%a5)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle,%a6
.L6632:
	move.l %d2,-(%sp)
	move.l -3566(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3438(%a5)
	jne .L6633
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L6867
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	jra .L6632
.L6856:
	and.l #255,%d5
	moveq #0,%d2
	sub.l %a6,%a6
	move.l #f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,-3546(%a5)
	move.l %a5,%d6
	add.l #-3350,%d6
.L6611:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	move.l %d6,-(%sp)
	move.l -3546(%a5),%a0
	jsr (%a0)
	lea (16,%sp),%sp
	cmp.b #5,-3340(%a5)
	jne .L6612
	tst.b -3338(%a5)
	jeq .L6868
.L6612:
	cmp.l %d5,%d2
	jne .L6611
.L6615:
	move.l %a6,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -3558(%a5),%d1
	sub.l -3566(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6609
.L6616:
	clr.b %d2
	jra .L6629
.L6865:
	cmp.l #316,%d0
	jls .L6713
	move.l #316,%d0
.L6713:
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6709
.L6868:
	pea 900.w
	move.l -3346(%a5),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d3
	lsl.l #3,%d3
	pea 1.w
	moveq #0,%d0
	move.b -3339(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	lea (-3420,%a5),%a0
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs0JnHbfify7U_10amiga_game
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
	tst.w -3420(%a5)
	jne .L6869
	moveq #0,%d0
.L6613:
	add.l %a1,%d0
	cmp.l %a6,%d0
	jls .L6612
	move.l %d0,%a6
	jra .L6612
.L6866:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d2,14676048
	move.l %a4,14676052
	move.w %a2,14676056
	add.l %d3,%a4
	cmp.l %d4,%d6
	jne .L6724
	jra .L6723
.L6869:
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	move.l %d3,%d1
	lsl.l #8,%d1
	add.l %d1,%d3
	add.l %d3,%d0
	jra .L6613
.L6858:
	move.b -3364(%a5),%d2
	move.b -3363(%a5),%d0
	jra .L6621
.L6633:
	move.l %d2,-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6632
.L6628:
	cmp.b #-1,%d2
	jne .L6629
	jra .L6627
.L6867:
	move.l -306(%a5),%d6
	move.l -310(%a5),%d5
	moveq #0,%d2
	move.b %d3,%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l %a5,%d7
	add.l #-3376,%d7
	move.l %d7,-(%sp)
	jsr (%a4)
	move.l -3376(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6870
.L6638:
	move.l %d0,-274(%a5)
	move.l -3372(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+252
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
.L6872:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6629
	jra .L6863
.L6870:
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4wait,%a2
.L6637:
	move.b -3372(%a5),%d0
	cmp.b #1,%d0
	jls .L6871
	moveq #0,%d1
	move.b -3371(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -3530(%a5),-(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a4)
	move.l -3376(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6637
	move.l %d0,-274(%a5)
	move.l -3372(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+252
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
	jra .L6872
.L6863:
	move.l -306(%a5),%a2
	moveq #24,%d2
	add.l -310(%a5),%d2
	moveq #0,%d0
	move.b 107(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk6select
	addq.l #8,%sp
	cmp.w #2,6(%a2)
	jeq .L6642
	tst.l 52(%a2)
	jeq .L6642
	cmp.b #-2,34(%a2)
	jeq .L6873
.L6642:
	move.b #1,366(%a2)
	moveq #24,%d0
	add.l -310(%a5),%d0
	move.l %d0,-(%sp)
	pea -298(%a5)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game
	lea (12,%sp),%sp
	tst.l -3298(%a5)
	sne %d0
	neg.b %d0
	move.b -3300(%a5),%d1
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
	jsr f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press,-3566(%a5)
	move.l -3530(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3558(%a5)
	lea (-3442,%a5),%a1
	move.l %a1,-3546(%a5)
	lea (-3446,%a5),%a0
	move.l %a0,-3542(%a5)
	move.l -3530(%a5),%a4
.L6643:
	pea -3432(%a5)
	move.l -3566(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-3432(%a5)
	jne .L6644
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6646
	move.l (%a2),%d4
	move.l -18(%a5),%d6
	move.l %d4,%d3
	sub.l %d6,%d3
	moveq #10,%d0
	cmp.l %d3,%d0
	jcc .L6648
	moveq #10,%d3
.L6648:
	move.l %d4,-18(%a5)
	cmp.l %d4,%d6
	jne .L6737
.L6657:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6650
	and.b #1,%d0
.L6651:
	jeq .L6662
.L6792:
	move.b -2(%a5),%d0
.L6661:
	tst.b %d0
	jne .L6662
	move.l %d4,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L6874
.L6662:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6663
	and.w #255,%d0
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+224
.L6663:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6664
	tst.b %d0
	jne .L6875
.L6665:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jeq .L6671
	move.w -838(%a5),%d2
	clr.l -3538(%a5)
.L6670:
	cmp.w #2,-618(%a5)
	jeq .L6740
	move.l -488(%a5),%a0
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L6876
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L6877
.L6672:
	cmp.w #159,%d2
	jle .L6741
	and.l #65535,%d2
	move.l %d2,%a0
	lea (-160,%a0),%a0
	add.l #-320,%d0
	cmp.l %d0,%a0
	jcc .L6675
	move.l %a0,%d0
.L6675:
	move.l %d0,%d2
	lsl.l #8,%d2
	move.l -246(%a5),%d7
	cmp.l %d4,%d6
	jne .L6878
.L6676:
	move.l %d7,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d5
	jne .L6679
	move.l -3538(%a5),%a0
	cmp.b #1,13(%a0)
	jne .L6679
	tst.b -2(%a5)
	jne .L6679
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,%a0
	move.w 152(%a0),%d0
	add.w %d3,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6679:
	move.l -306(%a5),%a0
	move.w -336(%a5),108(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6680
	or.b %d3,%d0
	jne .L6681
.L6682:
	btst #0,-656(%a5)
	jne .L6686
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6664
	tst.b %d2
	jne .L6879
	move.b -2(%a5),%d2
	jne .L6695
	moveq #0,%d3
.L6729:
	move.b -208(%a5),%d1
	cmp.b #16,%d1
	jhi .L6664
	add.l %d3,%d3
	cmp.b %d2,%d1
	jeq .L6880
.L6691:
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
	jne .L6694
.L6697:
	move.l (%a2),%a0
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6695:
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6643
.L6871:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6629
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3530(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6629
	jra .L6863
.L6873:
	move.l %d2,-(%sp)
	move.l %d4,%a0
	jsr f__RNvMs_NtCsgYLzP5Ilkd8_10amiga_bare4diskNtB4_4Disk3end
	move.w -3300(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,366(%a2)
	moveq #24,%d0
	add.l -310(%a5),%d0
	move.l %d0,-(%sp)
	pea -298(%a5)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCsgYLzP5Ilkd8_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs0JnHbfify7U_10amiga_game
	lea (12,%sp),%sp
	tst.l -3298(%a5)
	sne %d0
	neg.b %d0
	move.b -3300(%a5),%d1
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
	jsr f__RINvNtCs0JnHbfify7U_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5press,-3566(%a5)
	move.l -3530(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-3558(%a5)
	lea (-3442,%a5),%a1
	move.l %a1,-3546(%a5)
	lea (-3446,%a5),%a0
	move.l %a0,-3542(%a5)
	move.l -3530(%a5),%a4
	jra .L6643
.L6737:
	moveq #0,%d2
	move.b -655(%a5),%d5
	and.b #1,%d5
.L6649:
	addq.l #1,%d2
	move.b -1(%a5),%d0
	tst.b %d5
	jeq .L6738
.L6882:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6739
.L6883:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L6881
.L6654:
	cmp.l %d3,%d2
	jcc .L6657
	addq.l #1,%d2
	move.b -1(%a5),%d0
	tst.b %d5
	jne .L6882
.L6738:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L6883
.L6739:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6654
.L6881:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6646
	btst #0,%d0
	jne .L6657
	cmp.l %d3,%d2
	jcc .L6657
	move.b -655(%a5),%d5
	and.b #1,%d5
	jra .L6649
.L6875:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a0
	move.b -653(%a5),%d0
	lea (6,%a4),%a1
	move.l %a1,-3538(%a5)
.L6667:
	move.l -3538(%a5),%a1
	cmp.b 12(%a1),%d0
	jeq .L6884
	moveq #16,%d1
	add.l %d1,-3538(%a5)
	cmp.l -3538(%a5),%a0
	jne .L6667
	jra .L6665
.L6644:
	pea -3432(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6643
.L6740:
	move.l #320,%d0
	jra .L6672
.L6671:
	move.w -242(%a5),%d2
	add.w #160,%d2
	clr.l -3538(%a5)
	moveq #1,%d5
	jra .L6670
.L6650:
	move.b %d0,%d2
	and.b #1,%d2
	move.l %a4,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6662
	tst.b %d2
	jne .L6792
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6661
.L6878:
	tst.w %d1
	jne .L6742
	moveq #22,%d6
	moveq #0,%d4
.L6678:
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
	jne .L6678
	move.l %d7,-246(%a5)
	jra .L6676
.L6686:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6695
	move.b -658(%a5),%d2
	moveq #0,%d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6729
.L6664:
	pea g_anon_49561d5744c8d52677516c3946be3f42_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6680:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6682
.L6681:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L6885
	moveq #0,%d2
	clr.b %d3
.L6684:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3442(%a5)
	move.l -3546(%a5),%d5
	move.l -3442(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8
	move.l -3500(%a5),g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3446(%a5)
	move.l -3542(%a5),%d2
	move.l -3446(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6682
.L6741:
	moveq #0,%d2
	move.l -246(%a5),%d7
	cmp.l %d4,%d6
	jeq .L6676
	jra .L6878
.L6742:
	moveq #11,%d6
	moveq #0,%d4
	jra .L6678
.L6885:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3414,%a5),%a0
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4find_llvm_9155027622243813452
	lea (16,%sp),%sp
	btst #0,-3413(%a5)
	jeq .L6682
	move.l -3412(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store5bytes_llvm_9155027622243813452
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6682
	move.l %d1,-3500(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3442(%a5)
	move.l -3546(%a5),%d5
	move.l -3442(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+8
	move.l -3500(%a5),g__RNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3446(%a5)
	move.l -3542(%a5),%d2
	move.l -3446(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6682
.L6879:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6695
	moveq #0,%d3
	move.b %d2,%d3
	jra .L6729
.L6880:
	tst.l %d3
	jeq .L6695
	lea (150,%a4),%a0
	moveq #0,%d0
.L6692:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6691
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6692
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs0JnHbfify7U_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6643
.L6694:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a0
	move.l %a0,-3538(%a5)
	clr.b %d4
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,%a6
.L6696:
	addq.l #2,-3538(%a5)
	move.l -302(%a5),%d5
	move.l -3538(%a5),%a1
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
	cmp.l -3538(%a5),%d3
	jeq .L6697
	addq.l #2,-3538(%a5)
	move.l -302(%a5),%d5
	move.l -3538(%a5),%a1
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
	cmp.l -3538(%a5),%d3
	jne .L6696
	jra .L6697
.L6874:
	move.b #7,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),-3538(%a5)
	move.l -3538(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
	move.l -302(%a5),%d2
	move.l %d2,%d5
	addq.l #4,%d5
	pea 200.w
	pea 11.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_30_llvm_11859364935115470481
	move.l %d5,%a1
	move.l (%a1),-(%sp)
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l -3538(%a5),-(%sp)
	lea f__RNvMNtCs0JnHbfify7U_10amiga_game4rowsNtB2_4Rows3add,%a6
	jsr (%a6)
	pea 207.w
	pea 15.w
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_11_llvm_11859364935115470481
	move.l %d5,%a1
	move.l (%a1),-(%sp)
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l -3538(%a5),-(%sp)
	jsr (%a6)
	lea (48,%sp),%sp
	jra .L6662
.L6646:
	move.b %d1,%d2
	jra .L6629
.L6884:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jne .L6669
	move.w 4(%a1),%d2
	jra .L6670
.L6669:
	move.w -838(%a5),%d2
	clr.b %d5
	jra .L6670
.L6877:
	pea g_anon_49561d5744c8d52677516c3946be3f42_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L6876:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6861:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6859:
	pea g_anon_1f49ad2485b713d6666c69e87817fa99_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6864:
	pea g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6608:
	pea g_anon_49561d5744c8d52677516c3946be3f42_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6855:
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
.L6887:
	cmp.w #0,%a5
	jeq .L6886
.L6889:
	cmp.b #1,4(%a5)
	jeq .L6898
.L6890:
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6889
.L6886:
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L6898:
	tst.b 7(%a5)
	jmi .L6890
	btst #1,8(%a5)
	jne .L6890
	moveq #4,%d1
	move.l %d1,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6891
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d0
	move.l %d0,%a6
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lsl.l #2,%d0
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %d2,(%a2)
	move.b %d1,(%a1)
.L6891:
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6889
	jra .L6886
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12344,-(%sp)
.L6900:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a0
	move.l %d0,%d2
	sub.l %d1,%d2
	ext.w %d2
	lea (%a0,%d2.w),%a0
	cmp.w #0,%a0
	jlt .L6918
	cmp.w #319,%a0
	jls .L6902
	move.w #319,%a0
.L6902:
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	ext.w %d0
	move.l %d2,%a4
	lea (%a4,%d0.w),%a3
	move.l %a3,%d2
	jmi .L6919
	cmp.w #255,%a3
	jls .L6904
	moveq #0,%d2
	not.b %d2
.L6904:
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
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L6906
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d0
	move.b %d0,%d2
	addq.b #1,%d2
	and.b #15,%d2
	move.b g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,20(%sp)
	cmp.b 20(%sp),%d2
	jeq .L6906
	and.l #255,%d0
	move.l %d0,%a3
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lsl.l #2,%d0
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a4
	move.l %d3,(%a4)
	move.b %d2,(%a2)
.L6906:
	move.w %a1,%d0
	and.b %d0,%d1
	jeq .L6909
	lea g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6909
	and.l #255,%d0
	move.l %d0,%a2
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lsl.l #2,%d0
	add.l #g__RNvNtCsgYLzP5Ilkd8_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %a0,(%a2)
	move.b %d1,(%a1)
.L6909:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L6911
	jsr f__RNvCscSwgVOk8hjQ_17amiga_bare_screen14vertical_blank
.L6911:
	move.l g__RNvNtCsgYLzP5Ilkd8_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L6899
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	jra f__RNvYNCNvNtCs72vKQVpbjfI_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L6912:
.L6899:
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	rts
.L6919:
	moveq #0,%d2
	jra .L6904
.L6918:
	sub.l %a0,%a0
	jra .L6902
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
.L6921:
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
.L6924:
	btst #5,%d0
	jne .L6925
	tst.l %d0
	jne .L6932
	move.l %d1,%d0
	move.l %a0,%d1
.L6926:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6925:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	moveq #0,%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6932:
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
.L6934:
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
.L6937:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L6943
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jlt .L6944
.L6939:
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
	jmi .L6945
.L6936:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6945:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6944:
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
	jpl .L6936
	jra .L6945
.L6943:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jge .L6939
	jra .L6944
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
.L6947:
	btst #5,%d0
	jne .L6948
	tst.l %d0
	jne .L6955
	move.l %d1,%d0
	move.l %a0,%d1
.L6949:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6948:
	and.l #31,%d0
	lsr.l %d0,%d1
	moveq #0,%d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6955:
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
.L6957:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L6963
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L6964
.L6959:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L6965
.L6956:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6965:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6964:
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
	jge .L6956
	jra .L6965
.L6963:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L6959
	jra .L6964
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L6967:
	btst #5,%d1
	jne .L6968
	tst.l %d1
	jne .L6975
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L6969:
	move.l (%sp)+,%d2
	rts
.L6968:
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
.L6975:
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
.L6977:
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
	.section	.rodata.g_anon_080386068a02ce1a00e276dde7e53482_6,"a"
	.align	2
	.type	g_anon_080386068a02ce1a00e276dde7e53482_6, @object
	.size	g_anon_080386068a02ce1a00e276dde7e53482_6, 16
g_anon_080386068a02ce1a00e276dde7e53482_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_080386068a02ce1a00e276dde7e53482_4,"a"
	.align	2
	.type	g_anon_080386068a02ce1a00e276dde7e53482_4, @object
	.size	g_anon_080386068a02ce1a00e276dde7e53482_4, 16
g_anon_080386068a02ce1a00e276dde7e53482_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_080386068a02ce1a00e276dde7e53482_3,"a"
	.align	2
	.type	g_anon_080386068a02ce1a00e276dde7e53482_3, @object
	.size	g_anon_080386068a02ce1a00e276dde7e53482_3, 16
g_anon_080386068a02ce1a00e276dde7e53482_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCscSwgVOk8hjQ_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0, 4
g__RNvCscSwgVOk8hjQ_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_9,"a"
	.align	2
	.type	g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_9, @object
	.size	g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_9, 20
g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_9:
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
	.section	.rodata.g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_7,"a"
	.type	g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_7, @object
	.size	g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_7, 1
g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_7:
	.ascii	">"
	.section	.rodata.g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6,"a"
	.type	g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6, @object
	.size	g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6, 1
g_anon_e7814ff8f9943c93aecf9e1f3c8123b3_6:
	.ascii	"<"
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_21,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_21, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_21, 16
g_anon_49561d5744c8d52677516c3946be3f42_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_20,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_20, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_20, 16
g_anon_49561d5744c8d52677516c3946be3f42_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_19,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_19, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_19, 16
g_anon_49561d5744c8d52677516c3946be3f42_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_16,"a"
	.type	g_anon_49561d5744c8d52677516c3946be3f42_16, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_16, 2
g_anon_49561d5744c8d52677516c3946be3f42_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_15,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_15, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_15, 16
g_anon_49561d5744c8d52677516c3946be3f42_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_14,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_14, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_14, 16
g_anon_49561d5744c8d52677516c3946be3f42_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_13,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_13, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_13, 16
g_anon_49561d5744c8d52677516c3946be3f42_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_12,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_12, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_12, 16
g_anon_49561d5744c8d52677516c3946be3f42_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_11,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_11, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_11, 16
g_anon_49561d5744c8d52677516c3946be3f42_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_9,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_9, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_9, 16
g_anon_49561d5744c8d52677516c3946be3f42_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_8,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_8, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_8, 16
g_anon_49561d5744c8d52677516c3946be3f42_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_6,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_6, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_6, 16
g_anon_49561d5744c8d52677516c3946be3f42_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_4,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_4, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_4, 16
g_anon_49561d5744c8d52677516c3946be3f42_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_3,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_3, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_3, 16
g_anon_49561d5744c8d52677516c3946be3f42_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_49561d5744c8d52677516c3946be3f42_1,"a"
	.align	2
	.type	g_anon_49561d5744c8d52677516c3946be3f42_1, @object
	.size	g_anon_49561d5744c8d52677516c3946be3f42_1, 16
g_anon_49561d5744c8d52677516c3946be3f42_1:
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
	.long	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_46
	.long	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_47
	.long	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_48
	.long	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_49
	.section	.bss.g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452,"aw",@nobits
	.align	2
	.type	g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452, @object
	.size	g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452, 256
g__RNvNtCs0JnHbfify7U_10amiga_game4told4TOLD_llvm_9155027622243813452:
	.zero	256
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_51,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_51, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_51, 8
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_51:
	.ascii	", other "
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_50,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_50, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_50, 6
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_50:
	.ascii	" Chip "
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_49,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_49, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_49, 25
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_49:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_48,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_48, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_48, 27
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_48:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_47,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_47, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_47, 34
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_47:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_46,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_46, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_46, 18
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_46:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_43_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_43_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_43_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_43_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_42_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_42_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_42_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_42_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_41_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_40_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_40_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_40_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_40_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_39_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_39_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_39_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_39_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_37_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_35_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_35_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_35_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_35_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_34_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_34_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_34_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_34_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_32,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_32, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_32, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_32:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_31_llvm_11859364935115470481,"a"
	.align	2
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_31_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_31_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_31_llvm_11859364935115470481:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_30_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_30_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_30_llvm_11859364935115470481, 11
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_30_llvm_11859364935115470481:
	.ascii	"Begin again"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_29_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_29_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_29_llvm_11859364935115470481, 20
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_29_llvm_11859364935115470481:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_28_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_28_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_28_llvm_11859364935115470481, 41
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_28_llvm_11859364935115470481:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_27_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_27_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_27_llvm_11859364935115470481, 39
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_27_llvm_11859364935115470481:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_26_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_26_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_26_llvm_11859364935115470481, 45
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_26_llvm_11859364935115470481:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_25_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_25_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_25_llvm_11859364935115470481, 48
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_25_llvm_11859364935115470481:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_24_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_24_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_24_llvm_11859364935115470481, 38
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_24_llvm_11859364935115470481:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_23_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_23_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_23_llvm_11859364935115470481, 47
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_23_llvm_11859364935115470481:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_22_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_22_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_22_llvm_11859364935115470481, 48
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_22_llvm_11859364935115470481:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_21_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_21_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_21_llvm_11859364935115470481, 45
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_21_llvm_11859364935115470481:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_20_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_20_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_20_llvm_11859364935115470481, 43
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_20_llvm_11859364935115470481:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_19_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_19_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_19_llvm_11859364935115470481, 15
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_19_llvm_11859364935115470481:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_18_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_18_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_18_llvm_11859364935115470481, 9
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_18_llvm_11859364935115470481:
	.ascii	"No, go on"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_17_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_17_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_17_llvm_11859364935115470481, 39
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_17_llvm_11859364935115470481:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_16_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_16_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_16_llvm_11859364935115470481, 8
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_16_llvm_11859364935115470481:
	.ascii	"Sound on"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_15_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_15_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_15_llvm_11859364935115470481, 9
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_15_llvm_11859364935115470481:
	.ascii	"Sound off"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_14_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_14_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_14_llvm_11859364935115470481, 4
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_14_llvm_11859364935115470481:
	.ascii	"Load"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_13_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_13_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_13_llvm_11859364935115470481, 4
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_13_llvm_11859364935115470481:
	.ascii	"Save"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_12_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_12_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_12_llvm_11859364935115470481, 16
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_12_llvm_11859364935115470481:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_11_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_11_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_11_llvm_11859364935115470481, 15
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_11_llvm_11859364935115470481:
	.ascii	"About this game"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481, 11
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_10_llvm_11859364935115470481:
	.ascii	"How to play"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_9_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_9_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_9_llvm_11859364935115470481, 10
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_9_llvm_11859364935115470481:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_8_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_8_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_8_llvm_11859364935115470481, 20
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_8_llvm_11859364935115470481:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_7_llvm_11859364935115470481,"a"
	.type	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_7_llvm_11859364935115470481, @object
	.size	g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_7_llvm_11859364935115470481, 5
g_anon_ff34da26b4a1de643f7e9fd8d4dc933e_7_llvm_11859364935115470481:
	.ascii	"Begin"
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_15,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_15, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_15, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_12_llvm_9155027622243813452,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_12_llvm_9155027622243813452, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_12_llvm_9155027622243813452, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_12_llvm_9155027622243813452:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\266"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_10,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_10, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_10, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"q"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_9_llvm_9155027622243813452,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_9_llvm_9155027622243813452, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_9_llvm_9155027622243813452, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_9_llvm_9155027622243813452:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\203"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_8_llvm_9155027622243813452,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_8_llvm_9155027622243813452, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_8_llvm_9155027622243813452, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_8_llvm_9155027622243813452:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\221"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_7,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_7, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_7, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\315"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_6,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_6, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_6, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"N"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_5_llvm_9155027622243813452,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_5_llvm_9155027622243813452, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_5_llvm_9155027622243813452, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_5_llvm_9155027622243813452:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"`"
	.zero	3
	.section	.rodata.g_anon_7ed985ab143fc8e6d6085619c29c0d9b_4_llvm_9155027622243813452,"a"
	.align	2
	.type	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_4_llvm_9155027622243813452, @object
	.size	g_anon_7ed985ab143fc8e6d6085619c29c0d9b_4_llvm_9155027622243813452, 16
g_anon_7ed985ab143fc8e6d6085619c29c0d9b_4_llvm_9155027622243813452:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"R"
	.zero	3
	.section	.rodata.g__RNvNtCs0JnHbfify7U_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCs0JnHbfify7U_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCs0JnHbfify7U_10amiga_game5check5RIGHT, 784
g__RNvNtCs0JnHbfify7U_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCs0JnHbfify7U_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCs0JnHbfify7U_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCs0JnHbfify7U_10amiga_game5check5ASKED, 56
g__RNvNtCs0JnHbfify7U_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCs0JnHbfify7U_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCs0JnHbfify7U_10amiga_game4play4GAME, @object
	.size	g__RNvNtCs0JnHbfify7U_10amiga_game4play4GAME, 2344
g__RNvNtCs0JnHbfify7U_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_51,"a"
	.align	2
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_51, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_51, 32
g_anon_f24d462d7c0dbbb1d056761fdec02186_51:
	.long	g_anon_f24d462d7c0dbbb1d056761fdec02186_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_f24d462d7c0dbbb1d056761fdec02186_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_f24d462d7c0dbbb1d056761fdec02186_49
	.zero	3
	.ascii	"!"
	.long	g_anon_f24d462d7c0dbbb1d056761fdec02186_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_50,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_50, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_50, 23
g_anon_f24d462d7c0dbbb1d056761fdec02186_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_49,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_49, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_49, 33
g_anon_f24d462d7c0dbbb1d056761fdec02186_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_48,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_48, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_48, 22
g_anon_f24d462d7c0dbbb1d056761fdec02186_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_47,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_47, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_47, 30
g_anon_f24d462d7c0dbbb1d056761fdec02186_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_39,"a"
	.align	2
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_39, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_39, 16
g_anon_f24d462d7c0dbbb1d056761fdec02186_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_37,"a"
	.align	2
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_37, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_37, 16
g_anon_f24d462d7c0dbbb1d056761fdec02186_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_36,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_36, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_36, 7
g_anon_f24d462d7c0dbbb1d056761fdec02186_36:
	.ascii	"The End"
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_35,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_35, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_35, 22
g_anon_f24d462d7c0dbbb1d056761fdec02186_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_34,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_34, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_34, 12
g_anon_f24d462d7c0dbbb1d056761fdec02186_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_33,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_33, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_33, 14
g_anon_f24d462d7c0dbbb1d056761fdec02186_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_32,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_32, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_32, 4
g_anon_f24d462d7c0dbbb1d056761fdec02186_32:
	.ascii	" of "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_31,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_31, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_31, 17
g_anon_f24d462d7c0dbbb1d056761fdec02186_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_30,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_30, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_30, 12
g_anon_f24d462d7c0dbbb1d056761fdec02186_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_29,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_29, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_29, 25
g_anon_f24d462d7c0dbbb1d056761fdec02186_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_28,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_28, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_28, 38
g_anon_f24d462d7c0dbbb1d056761fdec02186_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_27,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_27, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_27, 14
g_anon_f24d462d7c0dbbb1d056761fdec02186_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_26,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_26, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_26, 9
g_anon_f24d462d7c0dbbb1d056761fdec02186_26:
	.ascii	" free of "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_25,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_25, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_25, 13
g_anon_f24d462d7c0dbbb1d056761fdec02186_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_24,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_24, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_24, 5
g_anon_f24d462d7c0dbbb1d056761fdec02186_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_22,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_22, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_22, 19
g_anon_f24d462d7c0dbbb1d056761fdec02186_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_21,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_21, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_21, 18
g_anon_f24d462d7c0dbbb1d056761fdec02186_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_20,"a"
	.align	2
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_20, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_20, 16
g_anon_f24d462d7c0dbbb1d056761fdec02186_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_19,"a"
	.align	2
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_19, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_19, 16
g_anon_f24d462d7c0dbbb1d056761fdec02186_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_17,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_17, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_17, 35
g_anon_f24d462d7c0dbbb1d056761fdec02186_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_16,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_16, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_16, 46
g_anon_f24d462d7c0dbbb1d056761fdec02186_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_15,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_15, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_15, 16
g_anon_f24d462d7c0dbbb1d056761fdec02186_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_14,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_14, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_14, 12
g_anon_f24d462d7c0dbbb1d056761fdec02186_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_11,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_11, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_11, 18
g_anon_f24d462d7c0dbbb1d056761fdec02186_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_10,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_10, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_10, 11
g_anon_f24d462d7c0dbbb1d056761fdec02186_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_9,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_9, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_9, 6
g_anon_f24d462d7c0dbbb1d056761fdec02186_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_8,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_8, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_8, 7
g_anon_f24d462d7c0dbbb1d056761fdec02186_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_6,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_6, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_6, 23
g_anon_f24d462d7c0dbbb1d056761fdec02186_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_f24d462d7c0dbbb1d056761fdec02186_5,"a"
	.type	g_anon_f24d462d7c0dbbb1d056761fdec02186_5, @object
	.size	g_anon_f24d462d7c0dbbb1d056761fdec02186_5, 12
g_anon_f24d462d7c0dbbb1d056761fdec02186_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCs0JnHbfify7U_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCs0JnHbfify7U_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCs0JnHbfify7U_10amiga_game4play4ROWS, 2252
g__RNvNtCs0JnHbfify7U_10amiga_game4play4ROWS:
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
