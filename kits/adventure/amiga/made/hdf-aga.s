| Made by make.py from sources with this stamp: 8b0a6bdffe3cb2e35b960588bd2a8b35cb89b0eeac0b1c9e8ba9c97bdf50f621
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
	.section	.text.f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press,"ax",@progbits
	.align	2
	.type	f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press, @function
f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 20(%sp),%a0
.L12:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,%a1
	move.b (%a1),%d0
	move.b g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,%d1
	cmp.b %d0,%d1
	jeq .L20
	moveq #15,%d1
	and.l %d0,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,%a2
	move.b (%a2),10(%sp)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES(%d1.l*4),%a2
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
	.size	f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press, .-f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far:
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
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	.section	.text.f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near, @function
f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near:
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
	.size	f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near, .-f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near
	.section	.text.f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along, @function
f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along:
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
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_35
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along, .-f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read:
	subq.l #8,%sp
	movem.l #12326,-(%sp)
	move.l %a0,%a2
	move.l 36(%sp),%a5
.L81:
	tst.l 32(%sp)
	jne .L82
	tst.l %a5
	jeq .L97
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
	jeq .L90
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L91
	tst.l %d1
	jne .L92
	move.l 32(%a5),%d0
	st %d2
.L83:
	bfextu %d0{#0:#8},%d1
.L88:
	move.b %d2,(%a2)
	move.b %d1,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L82:
	move.l 40(%sp),%d2
	moveq #9,%d0
	lsl.l %d0,%d2
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a5
	move.l (%a5),%a6
	move.l 32(%sp),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L86
	move.l (%a5),%a6
	move.l 32(%sp),%d1
	move.l 44(%sp),%d2
	move.l 48(%sp),%d3
	jsr -42(%a6)
	cmp.l %d3,%d0
	jeq .L93
.L86:
	moveq #3,%d2
	st %d1
	move.b %d2,(%a2)
	move.b %d1,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L97:
	clr.b %d2
	bfextu %d0{#0:#8},%d1
	jra .L88
.L93:
	st %d2
	st %d1
	move.b %d2,(%a2)
	move.b %d1,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L91:
	clr.b %d2
.L87:
	moveq #24,%d1
	lsl.l %d1,%d0
.L98:
	bfextu %d0{#0:#8},%d1
	jra .L88
.L90:
	moveq #1,%d2
	moveq #24,%d1
	lsl.l %d1,%d0
	jra .L98
.L92:
	moveq #3,%d2
	moveq #24,%d1
	lsl.l %d1,%d0
	jra .L98
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end:
	subq.l #8,%sp
	movem.l #8198,-(%sp)
	move.l %a0,%a5
	move.l 24(%sp),%a0
.L100:
	tst.l 2(%a0)
	jne .L101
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
	jeq .L104
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L105
	tst.l %d1
	jeq .L106
	move.b %d0,15(%sp)
	moveq #3,%d0
.L102:
	move.b %d0,(%a5)
	move.b 15(%sp),1(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
.L101:
	move.b (%a0),%d0
	move.b 1(%a0),15(%sp)
	move.b %d0,(%a5)
	move.b 15(%sp),1(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
.L106:
	st %d0
	move.b %d0,(%a5)
	move.b 15(%sp),1(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
.L104:
	moveq #1,%d0
	move.b #28,15(%sp)
	move.b %d0,(%a5)
	move.b 15(%sp),1(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
.L105:
	clr.b %d0
	move.b #29,15(%sp)
	move.b %d0,(%a5)
	move.b 15(%sp),1(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#24580
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 24(%sp),%a5
.L111:
	tst.l 20(%sp)
	jne .L114
	tst.l %a5
	jeq .L114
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
	jne .L114
	move.l 32(%a5),%d0
.L113:
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
.L114:
	clr.l %d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes
	.section	.text.f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait, @function
f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait:
.L121:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L120
	move.w #-31744,14676118
.L123:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L123
	move.w #1024,14676118
.L122:
.L120:
	rts
	.size	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait, .-f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw, @function
f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw:
	lea (-44,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 90(%sp),%d5
	move.w 94(%sp),%d6
.L131:
	move.l 84(%sp),%a3
	move.l 12(%a3),%d3
	move.w %d5,%d0
	asr.w #4,%d0
	and.w #15,%d5
	move.w %d0,%d4
	add.w %d3,%d4
	cmp.w #-1,%d0
	jlt .L166
	clr.w 48(%sp)
	move.w #-1,%a1
.L132:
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
	jge .L133
	move.w %d1,%a0
.L133:
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	move.w %a2,%d1
	cmp.w %a0,%d1
	jge .L130
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,40(%sp)
	jmi .L167
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jlt .L168
.L136:
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L130
.L170:
	moveq #12,%d1
	lsl.w %d1,%d5
	cmp.w %a0,%d4
	jge .L141
	move.l #-65536,68(%sp)
.L138:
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jeq .L130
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jne .L169
.L130:
	movem.l (%sp)+,#3324
	lea (44,%sp),%sp
	rts
.L168:
	move.w %d1,44(%sp)
	add.w 40(%sp),%d6
	cmp.w 44(%sp),%d6
	jge .L130
	jra .L170
.L167:
	clr.w 40(%sp)
	move.l 80(%sp),%a3
	move.l 8(%a3),%d1
	move.w %d6,%d7
	move.l 84(%sp),%a3
	add.w 18(%a3),%d7
	move.w %d7,44(%sp)
	cmp.w %d7,%d1
	jge .L136
	jra .L168
.L166:
	move.w %d0,%d7
	not.w %d7
	move.w %d7,48(%sp)
	move.w %d0,%a1
	jra .L132
.L141:
	moveq #-1,%d1
	move.l %d1,68(%sp)
	jra .L138
.L169:
	add.l %d2,%a2
	add.l 60(%sp),%d0
	move.l %d0,36(%sp)
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jeq .L130
	add.l %d2,%a2
	move.l 60(%sp),%d7
	add.l 36(%sp),%d7
	move.l %d7,36(%sp)
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jeq .L130
	add.l %d2,%a2
	move.l 60(%sp),%d1
	add.l %d7,%d1
	move.l %d1,36(%sp)
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jeq .L130
	add.l %d2,%a2
	move.l %a2,44(%sp)
	move.l 36(%sp),%a2
	add.l 60(%sp),%a2
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jeq .L130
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jeq .L130
	moveq #6,%d4
	move.l 32(%sp),%d6
.L139:
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jeq .L130
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	addq.l #1,%d4
	add.l %d2,%d3
	add.l 60(%sp),%a2
	move.l %d3,14676040
	move.l %a2,14676044
	move.l %d5,14676048
	move.l %d3,14676052
	move.w 56(%sp),14676056
	cmp.l %d6,%d4
	jne .L139
	jra .L130
	.size	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw, .-f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip, @function
f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip:
	lea (-28,%sp),%sp
	movem.l #16160,-(%sp)
	move.l 60(%sp),%a0
	move.w 82(%sp),%d2
	move.w 86(%sp),%d6
	move.b 91(%sp),%d4
.L172:
	move.w %d2,%d0
	asr.w #4,%d0
	move.w %d0,%a2
	and.w #15,%d2
	move.w %d0,%d5
	add.w 74(%sp),%d5
	moveq #-1,%d1
	cmp.w %d0,%d1
	jgt .L190
	clr.w 38(%sp)
	move.w #-1,%a1
.L173:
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
	jge .L174
	move.w %d0,%d1
.L174:
	move.w %a2,%d0
	subq.w #1,%d0
	move.w %d0,%a2
	sub.w %a1,%a2
	cmp.w %a2,%d1
	jle .L171
	move.w %d6,%d7
	neg.w %d7
	move.w %d7,28(%sp)
	jmi .L191
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jlt .L192
.L177:
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L171
.L193:
	cmp.w %d1,%d5
	jge .L183
	move.l #-65536,48(%sp)
.L179:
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	clr.w 14676034
	move.l 48(%sp),14676036
	move.l 68(%sp),%d0
	sub.l %d5,%d0
	move.w %d0,14676068
	move.w 42(%sp),14676064
	move.w 42(%sp),14676070
	tst.l 32(%sp)
	jeq .L171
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
.L180:
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L184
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
	jne .L180
.L171:
	movem.l (%sp)+,#1276
	lea (28,%sp),%sp
	rts
.L192:
	move.w %d7,36(%sp)
	move.w 28(%sp),%d7
	add.w %d6,%d7
	cmp.w 36(%sp),%d7
	jge .L171
	jra .L193
.L191:
	clr.w 28(%sp)
	move.w %d6,%d7
	add.w 78(%sp),%d7
	move.w 10(%a0),36(%sp)
	cmp.w 36(%sp),%d7
	jge .L177
	jra .L192
.L190:
	not.w %d0
	move.w %d0,38(%sp)
	move.w %a2,%a1
	jra .L173
.L183:
	moveq #-1,%d5
	move.l %d5,48(%sp)
	jra .L179
.L184:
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
	jne .L180
	jra .L171
	.size	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip, .-f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L195:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L230
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L197
	clr.l 12(%a2)
	move.l %d1,%d0
	clr.l %d2
.L197:
	move.l (%a2),%a0
	cmp.l 4(%a0),%d0
	jls .L198
	cmp.l 8(%a0),%d2
	jcc .L198
	clr.l (%a0)
.L198:
	cmp.l 44(%a0),%d0
	jls .L199
	cmp.l 48(%a0),%d2
	jcc .L199
	clr.l 40(%a0)
.L199:
	cmp.l 84(%a0),%d0
	jls .L200
	cmp.l 88(%a0),%d2
	jcc .L200
	clr.l 80(%a0)
.L200:
	cmp.l 124(%a0),%d0
	jls .L201
	cmp.l 128(%a0),%d2
	jcc .L201
	clr.l 120(%a0)
.L201:
	cmp.l 164(%a0),%d0
	jls .L202
	cmp.l 168(%a0),%d2
	jcc .L202
	clr.l 160(%a0)
.L202:
	cmp.l 204(%a0),%d0
	jls .L203
	cmp.l 208(%a0),%d2
	jcc .L203
	clr.l 200(%a0)
.L203:
	cmp.l 244(%a0),%d0
	jls .L204
	cmp.l 248(%a0),%d2
	jcc .L204
	clr.l 240(%a0)
.L204:
	cmp.l 284(%a0),%d0
	jls .L205
	cmp.l 288(%a0),%d2
	jcc .L205
	clr.l 280(%a0)
.L205:
	cmp.l 324(%a0),%d0
	jls .L206
	cmp.l 328(%a0),%d2
	jcc .L206
	clr.l 320(%a0)
.L206:
	cmp.l 364(%a0),%d0
	jls .L207
	cmp.l 368(%a0),%d2
	jcc .L207
	clr.l 360(%a0)
.L207:
	cmp.l 404(%a0),%d0
	jls .L208
	cmp.l 408(%a0),%d2
	jcc .L208
	clr.l 400(%a0)
.L208:
	cmp.l 444(%a0),%d0
	jls .L209
	cmp.l 448(%a0),%d2
	jcc .L209
	clr.l 440(%a0)
.L209:
	cmp.l 484(%a0),%d0
	jls .L210
	cmp.l 488(%a0),%d2
	jcc .L210
	clr.l 480(%a0)
.L210:
	cmp.l 524(%a0),%d0
	jls .L211
	cmp.l 528(%a0),%d2
	jcc .L211
	clr.l 520(%a0)
.L211:
	cmp.l 564(%a0),%d0
	jls .L212
	cmp.l 568(%a0),%d2
	jcc .L212
	clr.l 560(%a0)
.L212:
	cmp.l 604(%a0),%d0
	jls .L213
	cmp.l 608(%a0),%d2
	jcc .L213
	clr.l 600(%a0)
.L213:
	cmp.l 644(%a0),%d0
	jls .L214
	cmp.l 648(%a0),%d2
	jcc .L214
	clr.l 640(%a0)
.L214:
	cmp.l 684(%a0),%d0
	jls .L215
	cmp.l 688(%a0),%d2
	jcc .L215
	clr.l 680(%a0)
.L215:
	cmp.l 724(%a0),%d0
	jls .L216
	cmp.l 728(%a0),%d2
	jcc .L216
	clr.l 720(%a0)
.L216:
	cmp.l 764(%a0),%d0
	jls .L217
	cmp.l 768(%a0),%d2
	jcc .L217
	clr.l 760(%a0)
.L217:
	cmp.l 804(%a0),%d0
	jls .L218
	cmp.l 808(%a0),%d2
	jcc .L218
	clr.l 800(%a0)
.L218:
	cmp.l 844(%a0),%d0
	jls .L219
	cmp.l 848(%a0),%d2
	jcc .L219
	clr.l 840(%a0)
.L219:
	cmp.l 884(%a0),%d0
	jls .L220
	cmp.l 888(%a0),%d2
	jcc .L220
	clr.l 880(%a0)
.L220:
	cmp.l 924(%a0),%d0
	jls .L221
	cmp.l 928(%a0),%d2
	jcc .L221
	clr.l 920(%a0)
.L221:
	cmp.l 964(%a0),%d0
	jls .L222
	cmp.l 968(%a0),%d2
	jcc .L222
	clr.l 960(%a0)
.L222:
	cmp.l 1004(%a0),%d0
	jls .L223
	cmp.l 1008(%a0),%d2
	jcc .L223
	clr.l 1000(%a0)
.L223:
	cmp.l 1044(%a0),%d0
	jls .L224
	cmp.l 1048(%a0),%d2
	jcc .L224
	clr.l 1040(%a0)
.L224:
	cmp.l 1084(%a0),%d0
	jls .L225
	cmp.l 1088(%a0),%d2
	jcc .L225
	clr.l 1080(%a0)
.L225:
	cmp.l 1124(%a0),%d0
	jls .L226
	cmp.l 1128(%a0),%d2
	jcc .L226
	clr.l 1120(%a0)
.L226:
	cmp.l 1164(%a0),%d0
	jls .L227
	cmp.l 1168(%a0),%d2
	jcc .L227
	clr.l 1160(%a0)
.L227:
	cmp.l 1204(%a0),%d0
	jls .L228
	cmp.l 1208(%a0),%d2
	jcc .L228
	clr.l 1200(%a0)
.L228:
	cmp.l 1244(%a0),%d0
	jls .L229
	cmp.l 1248(%a0),%d2
	jcc .L229
	clr.l 1240(%a0)
.L229:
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L196:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L230:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L234:
	pea g_anon_cfb94703de702e45fb8a761777b8c46e_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow, @function
f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d3
.L236:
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
	move.w %d2,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d3
	jne .L237
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+38
.L237:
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
	.size	f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow, .-f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow
	.section	.text.f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes, @function
f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
.L241:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L242
	cmp.l %d2,%d1
	jcc .L244
	move.b (%a1,%d1.l),%d0
.L246:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L247:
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
.L242:
	cmp.l %d2,%d1
	jcs .L245
.L244:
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
.L245:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L247
	.size	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L251:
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
	jne .L252
.L253:
	cmp.l %a5,%d0
	jcc .L269
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L260
.L258:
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
.L270:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L258
.L259:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L252:
	cmp.l %a5,%d0
	jcc .L270
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L259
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
.L269:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L258
.L260:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L253
	.size	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L272:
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
	jne .L273
.L274:
	cmp.l %d1,%a0
	jcc .L289
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L274
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L290:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L282
	clr.b %d2
.L273:
	cmp.l %d1,%a0
	jcc .L290
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L273
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L289:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L282
	clr.b %d2
	jra .L274
.L282:
	clr.b %d2
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
	.size	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long, .-f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long
	.section	.text.f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count, @function
f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.l 16(%sp),%a1
.L292:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L293
	cmp.l %d0,%d1
	jcc .L295
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L297:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L298:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L291
	clr.b (%a1)
	clr.b 14(%a0)
.L299:
.L291:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L293:
	cmp.l %d0,%d1
	jcs .L296
.L295:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L298
.L296:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L298
	.size	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L303:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_24
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCskdadVmJdeA6_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCskdadVmJdeA6_17amiga_bare_screen14vertical_blank, @function
f__RNvCskdadVmJdeA6_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L305:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L308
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
.L306:
	move.l g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L304
	move.l %d0,14676096
	clr.w 14676104
	clr.l g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0
.L307:
.L304:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L308:
	clr.w %d0
	clr.w %d2
	jra .L306
	.size	f__RNvCskdadVmJdeA6_17amiga_bare_screen14vertical_blank, .-f__RNvCskdadVmJdeA6_17amiga_bare_screen14vertical_blank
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
.L315:
	move.l %d0,%d3
	clr.l %d2
	move.l %d3,%a5
	move.l %a1,%d6
	move.l %a0,%d5
	clr.l %d4
	tst.l %a1
	jeq .L316
	move.l %d4,%d7
	or.l %d5,%d7
	jne .L316
	move.l %d2,%d4
	or.l %d3,%d4
	jne .L358
	move.l %d1,%d7
	divul.l %d6,%d6:%d7
	sub.l %a4,%a4
	move.l %d6,%d1
	clr.l %d0
.L319:
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L316:
	move.l %d2,%d6
	or.l %d3,%d6
	jeq .L338
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L338
	bfffo %d5{#0:#0},%d2
	move.l %a5,%d4
	bfffo %d4{#0:#0},%d3
	sub.l %d3,%d2
	moveq #63,%d3
	and.l %d2,%d3
	moveq #-32,%d6
	add.l %d3,%d6
	jmi .L321
	move.l %a1,%d4
	lsl.l %d6,%d4
	clr.l %d5
	and.l #31,%d2
	moveq #1,%d6
	lsl.l %d2,%d6
	clr.l %d7
.L323:
	move.l %d0,%d2
	move.l %d1,%d3
	sub.l %d5,%d3
	subx.l %d4,%d2
	jmi .L326
	or.l %d6,%d7
	move.l %a0,%d0
	move.l %a1,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L359
	move.l %d2,%d0
	move.l %d3,%d1
.L326:
	lsr.l #1,%d4
	roxr.l #1,%d5
	lsr.l #1,%d6
	jra .L323
.L358:
	cmp.l %d3,%a1
	jls .L360
	bfffo %d3{#0:#0},%d2
	bfffo %d6{#0:#0},%d3
	cmp.l %d3,%d2
	jeq .L361
	moveq #32,%d4
	add.l %d4,%d3
	sub.l %d2,%d3
	moveq #31,%d2
	and.l %d3,%d2
	moveq #1,%d7
	lsl.l %d2,%d7
	moveq #-32,%d2
	add.l %d3,%d2
	jmi .L332
	move.l %a1,%d5
	lsl.l %d2,%d5
	move.l %d5,%a4
	sub.l %a5,%a5
	clr.l 36(%sp)
.L334:
	move.l %d0,%d4
	move.l %d1,%d5
	move.l %a4,%d2
	sub.l %a5,%d5
	subx.l %d2,%d4
	move.l %d4,%d2
	move.l %d5,%d3
	tst.l %d2
	jlt .L337
	or.l %d7,36(%sp)
	clr.l %d4
	moveq #-1,%d5
	sub.l %d3,%d5
	subx.l %d2,%d4
	jcc .L362
	move.l %d2,%d0
	move.l %d3,%d1
.L337:
	move.l %a4,%d2
	move.l %a5,%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,%a4
	move.l %d3,%a5
	lsr.l #1,%d7
	jra .L334
.L338:
	sub.l %a4,%a4
	clr.l %d7
	move.l %a4,(%a2)
	move.l %d7,4(%a2)
	move.l %d0,8(%a2)
	move.l %d1,12(%a2)
	movem.l (%sp)+,#13564
	lea (12,%sp),%sp
	rts
.L360:
	cmp.l %d3,%a1
	jeq .L363
	move.l %d3,%d7
	divul.l %d6,%d2:%d7
	move.l %d7,%a4
	clr.l %d7
	cmp.l #65535,%a1
	jls .L330
	move.l %d2,%d0
	move.l %a0,%d2
	move.l %a1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L319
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
.L335:
	move.l %d0,%d2
	move.l %d1,%d3
	move.l 40(%sp),%d4
	sub.l 44(%sp),%d3
	subx.l %d4,%d2
	move.l %d2,%a0
	move.l %d3,%a1
	tst.l %d2
	jlt .L336
	move.l %a5,%d5
	or.l %d5,%d7
	clr.l %d4
	moveq #-1,%d5
	sub.l %d5,%d3
	subx.l %d4,%d2
	jls .L364
	move.l %a0,%d0
	move.l %a1,%d1
.L336:
	move.l 40(%sp),%d2
	move.l 44(%sp),%d3
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,40(%sp)
	move.l %d3,44(%sp)
	move.l %a5,%d3
	lsr.l #1,%d3
	move.l %d3,%a5
	jra .L335
.L321:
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
	jra .L323
.L361:
	move.l #-2147483648,%d7
	moveq #31,%d3
.L332:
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
	jra .L334
.L359:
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
.L362:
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
.L330:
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
.L363:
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
.L364:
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
	.section	.text.f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready7smaller,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready7smaller, @function
f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready7smaller:
	lea (-16,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 80(%sp),%d4
	move.l 84(%sp),%a3
.L366:
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a6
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
	jeq .L367
	tst.l %d4
	jne .L413
.L368:
	move.w 78(%sp),%d0
	lsl.w #4,%d0
	move.w %d0,%a2
	clr.w %d1
	cmp.w %d0,%d1
	jge .L365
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
.L379:
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
.L382:
	move.w %d2,%d4
	addq.w #1,%d2
	move.w %d1,%a0
	move.w %d0,%d1
	asr.w #4,%d1
	add.w %d5,%d0
	bftst %d2{#28:#4}
	jeq .L393
	cmp.w %a0,%d1
	jne .L382
.L393:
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
	jne .L384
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
	jlt .L414
.L365:
	movem.l (%sp)+,#31996
	lea (16,%sp),%sp
	rts
.L414:
	add.w %a5,%d4
	muls.w %d5,%d4
	move.w %d2,%d7
.L386:
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jhi .L387
.L415:
	addq.w #1,%d7
	cmp.w %a2,%d7
	jge .L365
	move.w %d4,%d0
	add.w %d5,%d4
	eor.w %d4,%d0
	cmp.w #15,%d0
	jls .L415
.L387:
	cmp.w %a2,%d7
	jge .L365
	move.w %d7,%d3
	add.w %a5,%d3
	muls.w %d5,%d3
	asr.w #4,%d3
	move.w %a3,%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	move.w %d3,%d1
	move.w %d7,%d2
	jra .L382
.L384:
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
	jge .L365
	jra .L414
.L367:
	tst.l %d4
	jeq .L368
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea memcpy,%a5
.L376:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L377:
	tst.l %d2
	jeq .L391
.L417:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L416
	cmp.l %a1,%d1
	jeq .L392
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L417
.L391:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L380:
	move.l %d7,-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (12,%sp),%sp
	cmp.l %d2,%d4
	jls .L388
	move.l %d4,%a1
.L388:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jhi .L376
.L392:
	move.l %a4,%d4
	jra .L368
.L413:
	move.l 64(%sp),%a2
	move.l %d4,%a1
	clr.l %d2
	sub.l %a4,%a4
	subq.w #1,%d6
	lea mirror,%a5
.L371:
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
.L372:
	tst.l %d2
	jeq .L389
.L419:
	move.l %d2,%d1
	addq.l #1,%d1
	move.w %d5,%d3
	add.w %d0,%d3
	eor.w %d3,%d0
	cmp.w #15,%d0
	jhi .L418
	cmp.l %a1,%d1
	jeq .L392
	move.w %d3,%d0
	move.l %d1,%d2
	jne .L419
.L389:
	move.l 68(%sp),%d0
	moveq #1,%d2
.L373:
	move.l 72(%sp),-(%sp)
	move.l 60(%sp),-(%sp)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a5)
	addq.l #1,%a4
	move.l %d2,%a1
	lea (16,%sp),%sp
	cmp.l %d2,%d4
	jls .L375
	move.l %d4,%a1
.L375:
	add.l %d7,%a2
	cmp.l %d2,%d4
	jls .L392
	move.w %d6,%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	jra .L372
.L418:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L373
.L416:
	move.l %d2,%d0
	muls.l %d7,%d0
	add.l 68(%sp),%d0
	move.l %d1,%d2
	jra .L380
	.size	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready7smaller, .-f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready7smaller
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn:
	subq.l #4,%sp
	move.l 8(%sp),%a1
	move.b 15(%sp),2(%sp)
	move.b 19(%sp),3(%sp)
.L421:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L422:
	tst.l (%a0)
	jeq .L429
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L422
	tst.b 2342(%a1)
	jne .L423
	move.b #2,2342(%a1)
.L423:
	clr.l %d0
.L425:
	addq.l #4,%sp
	rts
.L429:
	move.l %d0,(%a0)
	move.b 2(%sp),12(%a0)
	move.b 3(%sp),10(%a0)
	move.b #1,11(%a0)
	clr.l 4(%a0)
	clr.w 8(%a0)
	move.l 20(%sp),-96(%a0)
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0:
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
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0:
	subq.l #8,%sp
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	move.l 20(%sp),%a5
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
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0
	.section	.text.f__RNvXsj_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq,"ax",@progbits
	.align	2
	.type	f__RNvXsj_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, @function
f__RNvXsj_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%a0
.L435:
	move.w 20(%a0),%d0
	cmp.w 20(%a1),%d0
	jeq .L448
.L444:
	clr.b %d0
.L436:
.L434:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L448:
	move.w 22(%a0),%d1
	cmp.w 22(%a1),%d1
	jne .L444
	move.l 8(%a1),%d2
	cmp.l 8(%a0),%d2
	jne .L444
	move.l 12(%a1),%d1
	cmp.l 12(%a0),%d1
	sne %d0
	neg.b %d0
	tst.b %d0
	jne .L444
	move.w 16(%a0),%d2
	cmp.w 16(%a1),%d2
	jne .L434
	move.w 18(%a0),%d1
	cmp.w 18(%a1),%d1
	jne .L434
	move.b 24(%a1),%d1
	move.b 24(%a0),6(%sp)
	cmp.b #1,%d1
	jls .L449
	cmp.b #1,6(%sp)
	jls .L434
	cmp.b 6(%sp),%d1
	jne .L434
	cmp.b #4,%d1
	jeq .L438
.L439:
	move.b 32(%a1),%d1
	cmp.b 32(%a0),%d1
	jne .L434
	move.w 26(%a0),%d2
	cmp.w 26(%a1),%d2
	jne .L434
	move.w 28(%a0),%d1
	cmp.w 28(%a1),%d1
	jne .L434
	move.w 30(%a0),%d2
	cmp.w 30(%a1),%d2
	jne .L434
	move.w (%a0),%d1
	cmp.w (%a1),%d1
	jne .L434
	move.w 2(%a0),%d2
	cmp.w 2(%a1),%d2
	jne .L434
	move.w 4(%a0),%d1
	cmp.w 4(%a1),%d1
	jne .L434
	move.w 6(%a0),%d2
	cmp.w 6(%a1),%d2
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L449:
	cmp.b #1,6(%sp)
	jhi .L434
.L438:
	move.b 25(%a1),%d2
	cmp.b 25(%a0),%d2
	seq %d2
	neg.b %d2
	cmp.b 6(%sp),%d1
	seq %d1
	neg.b %d1
	and.b %d2,%d1
	jne .L439
	clr.b %d0
	jra .L434
	.size	f__RNvXsj_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq, .-f__RNvXsj_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_13
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, .-f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0, @function
f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0:
	move.l 4(%sp),-(%sp)
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0, .-f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0
	.section	.text.f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed, @function
f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed:
	subq.l #8,%sp
	movem.l #16190,-(%sp)
	move.l %a0,48(%sp)
	move.l 56(%sp),%a2
	move.l 60(%sp),%a3
	move.l 64(%sp),%d6
	move.l 68(%sp),%a6
	move.l 72(%sp),%a5
	move.b 79(%sp),47(%sp)
.L453:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L495
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	clr.l %d0
.L458:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L459
	move.l %a4,%d4
.L459:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L470
	cmp.l %d7,%a5
	jcs .L470
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L461
	cmp.l %d6,%d2
	jhi .L461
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
	jeq .L465
	cmp.l %d6,%d2
	jeq .L496
	cmp.l %d5,%a4
	jcs .L481
.L469:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L470
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L497
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L470
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L470
.L474:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L476:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L476
	move.l %d7,%d1
	add.l %d3,%d1
.L475:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L477:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L483
	tst.b 47(%sp)
	jeq .L481
.L483:
	cmp.l %d6,%d2
	jcc .L470
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L463
	and.l #255,%d5
	jra .L458
.L497:
	cmp.l %d6,%d2
	jcc .L470
	moveq #15,%d3
.L472:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	clr.l %d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L473
	cmp.l %d6,%d2
	jcs .L472
.L470:
	clr.w %d0
.L455:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L465:
	cmp.l %d5,%a4
	jcs .L481
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L481
.L468:
	cmp.l %d6,%d2
	jcs .L469
	clr.w %d0
	jra .L455
.L463:
	cmp.l %d6,%d0
	jeq .L470
	moveq #15,%d5
.L464:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	clr.l %d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L458
	cmp.l %d6,%d0
	jne .L464
	clr.w %d0
	jra .L455
.L473:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L470
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L470
	move.l %d7,%d1
	tst.l %d3
	jne .L474
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L477
.L495:
	clr.l %d2
	jra .L477
.L481:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L496:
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
.L461:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L499:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, .-f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
	move.l 12(%sp),%a1
.L501:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L502
	tst.b %d1
	jeq .L503
	and.l #255,%d1
	lsl.l #2,%d1
	lea (%a1,%d1.l),%a0
	clr.l %d0
.L505:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L506
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L505
.L503:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L506:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L502:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
	move.b 31(%sp),%d2
.L514:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L515
	cmp.b 514(%a0),%d2
	jeq .L513
.L515:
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
	jhi .L517
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L517
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L521
.L519:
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
	jne .L519
.L513:
	movem.l (%sp)+,#3084
	rts
.L521:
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
	jeq .L513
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
	jne .L521
	jra .L513
.L517:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game, @function
f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game:
	subq.l #4,%sp
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a5
.L526:
	cmp.l #511,28(%sp)
	jls .L527
	pea 512.w
	move.l %a5,-(%sp)
	pea 2.w
	move.l 32(%sp),-(%sp)
	move.l 32(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read
	move.b 30(%sp),%d0
	lea (20,%sp),%sp
	cmp.b #1,%d0
	jeq .L532
	cmp.b #-1,%d0
	jeq .L529
	tst.b %d0
	jeq .L533
	moveq #3,%d1
.L528:
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
.L531:
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L529:
	clr.w g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	move.w 34(%sp),%a0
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
	jeq .L537
.L530:
	move.w #-1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+12
	clr.l %d0
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L533:
	moveq #1,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L531
.L532:
	moveq #2,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L531
.L537:
	clr.l %d0
	move.b 4(%a5),%d0
	lsl.l #8,%d0
	or.b 5(%a5),%d0
	cmp.w #3,%d0
	jne .L530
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
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+10
	move.w 34(%sp),g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+12
	cmp.l 32(%sp),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	lsl.l #8,%d0
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L527:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_11_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game, .-f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	movem.l #12320,-(%sp)
.L539:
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
	jhi .L540
	tst.b %d2
	jeq .L538
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d0
	lsl.l #2,%d0
	lea (%a2,%d0.l),%a0
.L543:
	subq.l #1,%d1
	cmp.b #1,-1(%a0)
	jeq .L558
	subq.l #4,%a0
	cmp.l %a2,%a0
	jne .L543
.L542:
.L538:
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L558:
	cmp.b %d2,%d1
	jcc .L538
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
	jne .L559
	tst.l %a1
	jeq .L538
.L559:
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
	jne .L538
	move.l 16(%sp),%d3
	bfextu %d3{#16:#8},%d0
	cmp.l %d1,%d0
	jcs .L538
	move.l 32(%sp),%a0
	clr.w 2252(%a0)
	movem.l (%sp)+,#1036
	lea (16,%sp),%sp
	rts
.L540:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds:
	movem.l #15904,-(%sp)
	move.b 35(%sp),%d5
.L561:
	move.l 28(%sp),%a0
	move.b 2248(%a0),%d0
	clr.l %d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L562
	cmp.b #7,%d0
	jhi .L584
	tst.b %d0
	jne .L585
	movem.l (%sp)+,#1148
	rts
.L584:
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
.L567:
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
	jne .L568
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L567
.L568:
	cmp.l %a1,%d4
	jeq .L575
	sub.l %a1,%d4
	move.l 28(%sp),%a2
	lea 1744(%a2,%a1.l),%a0
	move.l #-1744,%d1
	sub.l %a2,%d1
	sub.l %a1,%d1
.L569:
	cmp.b (%a0),%d5
	jeq .L576
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jne .L569
.L575:
	clr.b %d0
	movem.l (%sp)+,#1148
	rts
.L585:
	move.l 28(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 28(%sp),%d1
.L570:
	cmp.b (%a0),%d5
	jeq .L576
.L586:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L575
	cmp.b (%a0),%d5
	jne .L586
.L576:
	moveq #1,%d0
.L565:
.L571:
	movem.l (%sp)+,#1148
	rts
.L562:
	pea g_anon_b85215ae8d6b7898386600af2b578148_19_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L588:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L589
	tst.b %d0
	jeq .L587
	and.l #255,%d0
	lsl.l #2,%d0
	add.l %a0,%d0
.L592:
	move.b 2(%a0),%d1
	and.b #6,%d1
	jne .L595
	cmp.b #1,3(%a0)
	jeq .L595
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L592
	clr.b %d0
.L587:
	rts
.L595:
	moveq #1,%d0
.L590:
	rts
.L589:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L601:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d0
.L602:
	tst.l (%a0)
	jeq .L603
	cmp.b #6,9(%a0)
	jeq .L604
.L603:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L602
.L609:
	clr.w %d0
.L605:
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L604:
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
	jhi .L606
	clr.l %d2
	move.b %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%a0
	tst.b %d1
	jeq .L609
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L609
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a1
	move.w %d0,(%a1)
	move.l (%sp)+,%d2
	rts
.L606:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L614:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L626
	move.b 9(%a1),%d0
	jeq .L622
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L627
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L627:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	clr.l %d1
.L617:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L628
.L618:
	cmp.l %d1,%d0
	jeq .L622
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L617
.L622:
	clr.w %d0
	clr.l %d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L628:
	cmp.b (%a1),%d4
	jne .L618
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L618
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L626:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game
	.section	.text.f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L630:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L632
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L632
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
.L632:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part, .-f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	.section	.text.unlikely.f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0, @function
f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0:
	move.l 4(%sp),-(%sp)
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0, .-f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L637:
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
	jcc .L647
	cmp.l %a2,%a0
	jne .L637
	pea g_anon_cfb94703de702e45fb8a761777b8c46e_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L647:
	move.l 80(%a5),%d0
	move.l %a0,%a1
.L639:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L641
	move.b (%a1),(%a5,%d0.l)
	move.l 80(%a5),%d0
	addq.l #1,%d0
	move.l %d0,80(%a5)
.L641:
	addq.l #1,%a1
	cmp.l %a1,%d3
	jne .L639
	movem.l (%sp)+,#9228
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0,"ax",@progbits
	.align	2
	.type	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0, @function
f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0:
	movem.l #16184,-(%sp)
	move.l 44(%sp),%a4
	move.l 48(%sp),%d1
	move.l 56(%sp),%a3
	move.l 60(%sp),%d5
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L649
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
	jhi .L674
	sub.l %a0,%d1
	cmp.l %d6,%d1
	jcs .L653
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	lsl.l #2,%d0
	add.l %d6,%d0
	cmp.l %d1,%d0
	jhi .L653
	tst.l 68(%sp)
	jeq .L654
	add.l %a0,%a4
	move.l 68(%sp),%d4
	add.l 64(%sp),%d4
	move.l 64(%sp),%a2
	tst.b %d3
	jeq .L675
.L656:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L657
	clr.l %d1
	move.b %d0,%d1
	clr.l %d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %a0,%d5
	jcs .L654
	tst.b %d0
	jne .L676
.L659:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L656
.L654:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L676:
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
	jne .L656
	jra .L654
.L657:
	clr.l %d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d5,%d0
	jhi .L654
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d4,%a2
	jne .L656
	jra .L654
.L649:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L675:
	pea g_anon_cfb94703de702e45fb8a761777b8c46e_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L653:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L674:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0, .-f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0
	.section	.text.f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15920,-(%sp)
	move.l 60(%sp),%a3
	move.w 66(%sp),%d3
	move.b 71(%sp),%d2
.L678:
	cmp.b #4,%d2
	seq %d0
	extb.l %d0
	neg.l %d0
	move.l %d0,%d4
	bset #31,%d4
	cmp.l 168(%a3),%d4
	jeq .L679
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L680:
	move.l (%a0),%d0
	move.l 14675972,%d5
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L680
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
	jhi .L679
	move.l %d4,168(%a3)
	cmp.b #4,%d2
	jeq .L873
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a2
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
	jne .L874
.L686:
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
	jne .L690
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
	jne .L875
.L691:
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
	jne .L876
.L679:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jne .L877
.L708:
	cmp.l #-2147483648,172(%a3)
	jeq .L715
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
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
	jls .L878
.L715:
	move.l 176(%a3),%d0
	btst #0,%d3
	jeq .L724
.L884:
	cmp.b #6,%d2
	seq %d4
	extb.l %d4
	neg.l %d4
	or.l #-2147483646,%d4
	cmp.l %d4,%d0
	jeq .L677
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L726:
	move.l (%a0),%d0
	move.l 14675972,%d3
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L726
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
	jhi .L677
	move.l %d4,176(%a3)
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d2
	jeq .L879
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
	jeq .L740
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
.L738:
	move.l %d2,%d3
	addq.l #1,%d2
	jsr (%a3)
	bftst %d3{#29:#3}
	jne .L776
	move.w #1018,%d0
.L739:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d2
	jne .L738
	move.l %a3,%a2
	move.l %d4,%a3
.L740:
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_b17fcb1caff01693d2f26842e91d1d4b_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L735
	move.w %d1,%d0
.L735:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L736
	moveq #71,%d5
.L736:
	cmp.w #19,%d0
	jle .L677
	cmp.w #59,%d1
	jgt .L880
.L677:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L877:
	cmp.b #5,%d2
	seq %d5
	neg.b %d5
	move.l #-2147483646,%d6
	or.b %d5,%d6
.L709:
	cmp.l 172(%a3),%d6
	jeq .L715
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L719:
	move.l (%a0),%d0
	move.l 14675972,%d4
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L719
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
	jhi .L715
	move.l %d6,172(%a3)
	tst.b %d5
	jeq .L881
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a2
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
	jne .L748
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_b17fcb1caff01693d2f26842e91d1d4b_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L882
.L749:
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jgt .L883
.L750:
	cmp.w #19,%d0
	jle .L715
	cmp.w #44,%d1
	jle .L715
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
	jeq .L715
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
.L765:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L783
	move.w #2826,%d0
.L766:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d6,14676048
	move.l %a2,14676052
	move.w %d3,14676056
	add.l %d4,%a2
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L765
	move.l 40(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	move.l 176(%a3),%d0
	btst #0,%d3
	jne .L884
.L724:
	cmp.l #-2147483648,%d0
	jeq .L677
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L727:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L727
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
	jhi .L677
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L677
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	clr.l %d2
.L728:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L677
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L728
	jra .L677
.L878:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L715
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
.L723:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d4,%a2
	cmp.l %d5,%d6
	jne .L723
	move.l 40(%sp),%a3
	jra .L715
.L874:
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
.L683:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d3,%d0
	jne .L769
	move.w #778,%d0
.L684:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #1858,14676056
	add.l %d2,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L683
	move.w 44(%sp),%d3
	move.w %a3,%d2
	move.l 40(%sp),%a3
.L685:
	cmp.b #4,%d2
	jne .L686
.L768:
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
	jeq .L703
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
.L701:
	jsr (%a2)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L773
	move.w #778,%d0
.L702:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %d2,%d5
	jne .L701
	move.b %d3,%d2
	move.w 36(%sp),%d3
.L703:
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
	jeq .L688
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
.L706:
	jsr (%a3)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L774
	move.w #778,%d0
.L707:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d5,%a2
	addq.l #1,%d4
	cmp.l %d6,%d4
	jne .L706
	move.l %a3,%a2
	move.l 36(%sp),%a3
.L688:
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
	jeq .L704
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
.L710:
	jsr (%a3)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L775
	move.w #778,%d0
.L711:
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #129,14676056
	add.l %d6,%d4
	addq.l #1,%d5
	cmp.l %a2,%d5
	jne .L710
	move.l 36(%sp),%a3
.L704:
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L708
	move.l #-2147483646,%d6
	clr.b %d5
	jra .L709
.L875:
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
.L697:
	move.l %d5,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d5
	subq.l #2,%d4
	jeq .L885
	move.w #778,%d0
.L698:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
	jne .L697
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
	jeq .L679
	jra .L876
.L690:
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
.L693:
	move.l %d6,%d4
	jsr (%a2)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L886
	move.w #778,%d0
.L694:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %d2,%d5
	cmp.l %d3,%d6
	jne .L693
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
	jeq .L691
	jra .L875
.L876:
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
.L699:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L887
	move.w #778,%d0
.L700:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w #129,14676056
	add.l %a2,%d5
	cmp.l %d2,%d6
	jne .L699
	move.l 36(%sp),%a3
	move.b %d3,%d2
	move.w 40(%sp),%d3
	lea (32,%a3),%a0
	move.l %a0,28(%sp)
	btst #8,%d3
	jeq .L708
	jra .L877
.L769:
	move.w #1018,%d0
	jra .L684
.L887:
	move.w #1018,%d0
	jra .L700
.L886:
	move.w #1018,%d0
	jra .L694
.L885:
	move.w #1018,%d0
	jra .L698
.L773:
	move.w #1018,%d0
	jra .L702
.L774:
	move.w #1018,%d0
	jra .L707
.L775:
	move.w #1018,%d0
	jra .L711
.L776:
	move.w #778,%d0
	jra .L739
.L873:
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L768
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
	jra .L683
.L881:
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a2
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
	jne .L752
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),36(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 44(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_b17fcb1caff01693d2f26842e91d1d4b_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L888
.L753:
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jgt .L889
.L754:
	cmp.w #19,%d0
	jle .L715
	cmp.w #44,%d1
	jle .L715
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
	jeq .L715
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
.L760:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #2,%d4
	jeq .L890
	move.w #2826,%d0
.L761:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %d5,14676048
	move.l %a2,14676052
	move.w 40(%sp),14676056
	add.l %d2,%a2
	cmp.l %d3,%d6
	jne .L760
	move.l 48(%sp),%a3
	move.w 52(%sp),%d3
	move.b 44(%sp),%d2
	jra .L715
.L879:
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
	jne .L730
	jsr (%a2)
	move.l 28(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_b17fcb1caff01693d2f26842e91d1d4b_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L891
.L731:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L892
.L732:
	cmp.w #19,%d0
	jle .L677
.L895:
	cmp.w #59,%d1
	jle .L677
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
	jeq .L677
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
.L746:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L779
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L746
.L898:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L889:
	moveq #56,%d4
	jra .L754
.L888:
	move.w %d1,%d0
	move.l 20(%a3),%d4
	move.w %d4,%d1
	cmp.w #55,%d4
	jle .L754
	jra .L889
.L752:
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
.L756:
	move.l %d5,%d4
	addq.l #1,%d5
	jsr (%a3)
	bftst %d4{#29:#3}
	jne .L780
	move.w #1018,%d0
.L757:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d2,%d5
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
	pea g_anon_b17fcb1caff01693d2f26842e91d1d4b_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L753
	jra .L888
.L883:
	moveq #56,%d5
	move.l %d5,40(%sp)
	jra .L750
.L882:
	move.w %d1,%d0
	move.l 20(%a3),40(%sp)
	move.w 42(%sp),%d1
	cmp.w #55,%d1
	jle .L750
	jra .L883
.L748:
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
.L762:
	move.l %d6,%d4
	jsr (%a3)
	and.l #7,%d4
	addq.l #1,%d6
	subq.l #1,%d4
	jeq .L893
	move.w #778,%d0
.L763:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d5,%a2
	cmp.l %d2,%d6
	jne .L762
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
	pea g_anon_b17fcb1caff01693d2f26842e91d1d4b_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l 76(%sp),-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L749
	jra .L882
.L880:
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
	jeq .L677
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
.L741:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L894
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L741
.L897:
	movem.l (%sp)+,#3196
	lea (28,%sp),%sp
	rts
.L892:
	moveq #71,%d5
	cmp.w #19,%d0
	jgt .L895
	jra .L677
.L891:
	move.w %d1,%d0
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L732
	jra .L892
.L730:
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
.L743:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L896
	move.w #778,%d0
.L744:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L743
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
	pea g_anon_b17fcb1caff01693d2f26842e91d1d4b_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	move.l %d4,-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L731
	jra .L891
.L780:
	move.w #778,%d0
	jra .L757
.L893:
	move.w #1018,%d0
	jra .L763
.L896:
	move.w #1018,%d0
	jra .L744
.L783:
	move.w #3066,%d0
	jra .L766
.L894:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L741
	jra .L897
.L890:
	move.w #3066,%d0
	jra .L761
.L779:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w 32(%sp),14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L746
	jra .L898
	.size	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L900:
	move.b 2250(%a3),%d3
	jeq .L901
	clr.l %d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a4
.L902:
	tst.w (%a2)
	jeq .L904
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L906
	pea 16.w
	pea -10(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a4)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L904:
	cmp.l %d4,%d2
	jeq .L901
.L903:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L902
	pea g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L901:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L906:
	pea g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L916:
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
	jeq .L918
	clr.b 907(%a3,%d4.l)
	move.l 2252(%a3),%d2
	move.l 2256(%a3),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	clr.l %d1
	move.l %d0,%d4
	or.l %d1,%d4
	jne .L940
.L918:
	lea (%a3,%a4.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L920
	clr.l %d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	clr.l %d3
	lea memmove,%a5
.L921:
	cmp.l (%a2),%d4
	jeq .L923
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L924
	pea 16.w
	pea -4(%a2)
	move.w %d3,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a3,%d0.l)
	jsr (%a5)
	addq.l #1,%d3
	lea (12,%sp),%sp
.L923:
	cmp.l %d5,%d2
	jeq .L920
.L922:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L921
	pea g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L920:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L925:
	cmp.b #2,(%a0)
	jeq .L926
	cmp.l -9(%a0),%d4
	jeq .L941
.L926:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L925
.L944:
	cmp.l 2228(%a3),%d4
	jne .L927
	tst.w 2240(%a3)
	jeq .L927
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L927:
	cmp.l 2224(%a3),%d4
	jeq .L942
.L928:
	cmp.b #2,908(%a4)
	jeq .L943
.L929:
.L915:
	movem.l (%sp)+,#15420
	rts
.L941:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L925
	jra .L944
.L943:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L942:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L915
	jra .L943
.L940:
	move.w %d2,%d3
	swap %d3
	cmp.l 896(%a3,%a4.l),%d3
	jne .L918
	clr.w 2252(%a3)
	jra .L918
.L924:
	pea g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push:
	subq.l #4,%sp
	move.l 8(%sp),%a0
	move.l 12(%sp),(%sp)
	move.l 16(%sp),%d1
.L946:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L945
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
	jls .L948
	tst.b 2342(%a0)
	jne .L949
	move.b #2,2342(%a0)
.L949:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
.L948:
	and.l #255,%d0
	move.l %d1,(%a1,%d0.l*4)
	addq.b #1,107(%a1)
.L947:
.L945:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a4
	move.l 76(%sp),%a2
	move.b 75(%sp),54(%sp)
.L956:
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
	jeq .L983
.L957:
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L970
.L984:
	moveq #64,%d3
	sub.b %d6,%d3
	move.b %d3,55(%sp)
	clr.w %d4
	move.b %d3,%d4
	move.w %d4,52(%sp)
.L959:
	and.l #2147483644,%d1
	jeq .L955
	lsl.l #2,%d2
	move.l 48(%a4,%d2.l),%a5
	addq.l #2,%a5
	move.l 40(%a4),%a3
	move.l 36(%a4),%a4
	tst.b 54(%sp)
	jeq .L971
	move.w #71,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
.L961:
	move.l %a0,%a2
	addq.l #4,%a0
	moveq #20,%d5
	cmp.l %d4,%d5
	jeq .L972
	moveq #21,%d6
	cmp.l %d4,%d6
	jne .L963
	moveq #1,%d0
.L962:
	tst.b 54(%sp)
	jne .L964
.L985:
	lsl.l #2,%d0
	move.l 60(%sp),%a2
	move.l (%a2,%d0.l),%d3
	bfextu %d3{#8:#8},%d2
.L965:
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
.L966:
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
	jcc .L967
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
	jcc .L967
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
	jne .L961
.L955:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L970:
	clr.w 52(%sp)
	clr.b 55(%sp)
	jra .L959
.L983:
	move.w %a3,%d6
	cmp.b %d6,%d5
	jne .L957
	cmp.b %d7,%d0
	jne .L957
	cmp.l %a5,%d1
	jne .L957
	move.l 44(%sp),%d3
	move.l 48(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L955
	lsl.l #2,%d1
	move.w %a1,%d6
	cmp.b #63,%d6
	jhi .L970
	jra .L984
.L971:
	move.w #67,%a6
	and.b #1,%d0
	and.l #255,%d0
	move.l %d0,56(%sp)
	lsr.l #2,%d1
	move.l %d1,%a1
	clr.l %d4
	move.l %a2,60(%sp)
	jra .L961
.L972:
	clr.l %d0
	tst.b 54(%sp)
	jeq .L985
.L964:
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
.L969:
	cmp.b #64,55(%sp)
	jeq .L965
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
	jra .L966
.L963:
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
	jeq .L969
	move.w %d3,%d1
	lsr.w #8,%d1
	and.w #255,%d3
	jra .L966
.L967:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE12colour_movesBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE12colour_movesBX_, @function
f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE12colour_movesBX_:
	movem.l #8248,-(%sp)
	move.l 20(%sp),%a3
	move.b 31(%sp),%d1
.L987:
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
	jls .L988
	move.l 36(%a3),%a2
	move.l %d1,%d2
	add.l %d2,%d2
	lea (%a2,%d2.l),%a0
	move.w #262,(%a0)
	move.l %d1,%a4
	addq.l #1,%a4
	cmp.l %a1,%a4
	jcc .L988
	lea 2(%a2,%d2.l),%a2
	move.w %d0,(%a2)
	addq.l #6,%a0
	move.w #66,%a4
	add.l %d1,%a4
	move.l %d1,%d0
	addq.l #2,%d0
	move.w #382,%d2
	sub.w %d1,%d2
.L990:
	cmp.l %d0,%a1
	jls .L988
	lea (-2,%a0),%a2
	move.w %d2,%d1
	add.w %d0,%d1
	move.w %d1,(%a2)
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l %a1,%d1
	jcc .L988
	clr.w (%a0)
	addq.l #2,%d0
	move.l %d0,44(%a3)
	addq.l #4,%a0
	cmp.l %d0,%a4
	jne .L990
	movem.l (%sp)+,#7172
	rts
.L988:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE12colour_movesBX_, .-f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE12colour_movesBX_
	.section	.text.f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE3newBX_:
	link.w %a5,#-68
	movem.l #15408,-(%sp)
	move.l 12(%a5),%a0
	move.l 24(%a5),%d2
.L995:
	move.l 8(%a0),%d0
	move.l 4(%a0),%d1
	sub.l %d0,%d1
	cmp.l #2839,%d1
	jls .L996
	move.l (%a0),%d1
	move.l %d0,%d3
	add.l #2840,%d3
	move.l %d3,8(%a0)
	tst.l %d1
	jeq .L996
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
	jcc .L1000
	move.l -24(%a5),%a0
	move.w #268,4(%a0)
	subq.l #3,%d0
	jeq .L1000
	move.w #17,6(%a0)
	move.l -20(%a5),%d0
	moveq #4,%d1
	cmp.l %d0,%d1
	jcc .L1000
	move.l -24(%a5),%a0
	move.w #142,8(%a0)
	subq.l #5,%d0
	jeq .L1000
	move.w #11393,10(%a0)
	move.l -20(%a5),%d0
	moveq #6,%d4
	cmp.l %d0,%d4
	jcc .L1000
	move.l -24(%a5),%a0
	move.w #144,12(%a0)
	subq.l #7,%d0
	jeq .L1000
	move.w #11457,14(%a0)
	move.l -20(%a5),%d0
	moveq #8,%d3
	cmp.l %d0,%d3
	jcc .L1000
	move.l -24(%a5),%a0
	move.w #260,16(%a0)
	moveq #9,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w #36,18(%a0)
	move.l -20(%a5),%d0
	moveq #10,%d1
	cmp.l %d0,%d1
	jcc .L1000
	move.l -24(%a5),%a0
	move.w #256,20(%a0)
	moveq #11,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #512,22(%a0)
	move.l -20(%a5),%d0
	move.l -24(%a5),%a0
	move.l 20(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #12,%d4
	cmp.l %d0,%d4
	jcc .L1000
	move.w #288,24(%a0)
	moveq #13,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w %d1,26(%a0)
	moveq #14,%d1
	cmp.l %d0,%d1
	jeq .L1000
	move.w #290,28(%a0)
	moveq #15,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w 22(%a5),30(%a0)
	move.l %d2,%d3
	clr.w %d3
	swap %d3
	move.w %d3,%d1
	moveq #16,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w #292,32(%a0)
	moveq #17,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %d3,34(%a0)
	moveq #18,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #294,36(%a0)
	moveq #19,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %d2,%a1
	move.w %d2,38(%a0)
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #296,40(%a0)
	moveq #21,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %d1,42(%a0)
	moveq #22,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #298,44(%a0)
	moveq #23,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %d2,46(%a0)
	moveq #24,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #300,48(%a0)
	moveq #25,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %d1,50(%a0)
	moveq #26,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #302,52(%a0)
	moveq #27,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %d2,54(%a0)
	moveq #28,%d2
	cmp.l %d0,%d2
	jeq .L1000
	move.w #304,56(%a0)
	moveq #29,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w %d1,58(%a0)
	moveq #30,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w #306,60(%a0)
	moveq #31,%d2
	cmp.l %d0,%d2
	jeq .L1000
	move.w %a1,62(%a0)
	moveq #32,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #308,64(%a0)
	moveq #33,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %d1,66(%a0)
	moveq #34,%d2
	cmp.l %d0,%d2
	jeq .L1000
	move.w #310,68(%a0)
	moveq #35,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w %a1,70(%a0)
	moveq #36,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w #312,72(%a0)
	moveq #37,%d2
	cmp.l %d0,%d2
	jeq .L1000
	move.w %d1,74(%a0)
	moveq #38,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w #314,76(%a0)
	moveq #39,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w %a1,78(%a0)
	moveq #40,%d2
	cmp.l %d0,%d2
	jeq .L1000
	move.w #316,80(%a0)
	moveq #41,%d3
	cmp.l %d0,%d3
	jeq .L1000
	move.w %d1,82(%a0)
	moveq #42,%d4
	cmp.l %d0,%d4
	jeq .L1000
	move.w #318,84(%a0)
	moveq #43,%d1
	cmp.l %d0,%d1
	jeq .L1000
	move.w %a1,86(%a0)
	moveq #44,%d0
	move.l %d0,-16(%a5)
	moveq #44,%d1
	move.l %d1,-12(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea -60(%a5)
	lea f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE12colour_movesBX_,%a2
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
	jls .L1000
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #258,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 2(%a1,%d0.l),%a3
	clr.w (%a3)
	move.l %a0,%d2
	addq.l #2,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 4(%a1,%d0.l),%a3
	move.w #146,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 6(%a1,%d0.l),%a3
	move.w #56,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 8(%a1,%d0.l),%a3
	move.w #148,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 10(%a1,%d0.l),%a3
	move.w #184,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 12(%a1,%d0.l),%a3
	move.w #264,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 14(%a1,%d0.l),%a3
	clr.w (%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 16(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (9,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 18(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	move.l -24(%a5),%a1
	lea (10,%a0),%a3
	cmp.l %a3,%d1
	jls .L1000
	lea 20(%a1,%d0.l),%a3
	move.w #224,(%a3)
	lea (11,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 22(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (12,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 24(%a1,%d0.l),%a3
	move.w #226,(%a3)
	lea (13,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 26(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (14,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 28(%a1,%d0.l),%a3
	move.w #228,(%a3)
	lea (15,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 30(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (16,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 32(%a1,%d0.l),%a3
	move.w #230,(%a3)
	lea (17,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 34(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (18,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 36(%a1,%d0.l),%a3
	move.w #232,(%a3)
	lea (19,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 38(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (20,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 40(%a1,%d0.l),%a3
	move.w #234,(%a3)
	lea (21,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 42(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (22,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 44(%a1,%d0.l),%a3
	move.w #236,(%a3)
	lea (23,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 46(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (24,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 48(%a1,%d0.l),%a3
	move.w #238,(%a3)
	lea (25,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 50(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (26,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 52(%a1,%d0.l),%a3
	move.w #240,(%a3)
	lea (27,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 54(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (28,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 56(%a1,%d0.l),%a3
	move.w #242,(%a3)
	lea (29,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 58(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (30,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 60(%a1,%d0.l),%a3
	move.w #244,(%a3)
	lea (31,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 62(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (32,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 64(%a1,%d0.l),%a3
	move.w #246,(%a3)
	lea (33,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 66(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (34,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 68(%a1,%d0.l),%a3
	move.w #248,(%a3)
	lea (35,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 70(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (36,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 72(%a1,%d0.l),%a3
	move.w #250,(%a3)
	lea (37,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 74(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (38,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 76(%a1,%d0.l),%a3
	move.w #252,(%a3)
	lea (39,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 78(%a1,%d0.l),%a3
	clr.w (%a3)
	lea (40,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 80(%a1,%d0.l),%a3
	move.w #254,(%a3)
	lea (41,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 82(%a1,%d0.l),%a1
	clr.w (%a1)
	lea (42,%a0),%a1
	move.l %a1,-16(%a5)
	move.l -20(%a5),%d1
	cmp.l %a1,%d1
	jls .L1000
	move.l -24(%a5),%a1
	lea 84(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (43,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 86(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (44,%a0),%a1
	cmp.l %a1,%d1
	jls .L1000
	move.l -24(%a5),%a1
	lea 88(%a1,%d0.l),%a3
	move.w #-8191,(%a3)
	lea (45,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 90(%a1,%d0.l),%a1
	move.w #-256,(%a1)
	move.l -20(%a5),%d1
	lea (46,%a0),%a1
	cmp.l %a1,%d1
	jls .L1000
	move.l -24(%a5),%a1
	lea 92(%a1,%d0.l),%a3
	move.w #256,(%a3)
	lea (47,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 94(%a1,%d0.l),%a1
	move.w #512,(%a1)
	move.l -20(%a5),%d1
	lea (48,%a0),%a1
	cmp.l %a1,%d1
	jls .L1000
	move.l -24(%a5),%a1
	lea 96(%a1,%d0.l),%a3
	move.w #-8143,(%a3)
	lea (49,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 98(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	lea (50,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 100(%a1,%d0.l),%a3
	move.w #272,(%a3)
	lea (51,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 102(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (52,%a0),%a1
	cmp.l %a1,%d1
	jls .L1000
	move.l -24(%a5),%a1
	lea 104(%a1,%d0.l),%a3
	move.w #258,(%a3)
	lea (53,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 106(%a1,%d0.l),%a1
	clr.w (%a1)
	move.l -20(%a5),%d1
	lea (54,%a0),%a1
	cmp.l %a1,%d1
	jls .L1000
	move.l -24(%a5),%a1
	lea 108(%a1,%d0.l),%a3
	move.w #146,(%a3)
	lea (55,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
	lea 110(%a1,%d0.l),%a1
	move.w #56,(%a1)
	move.l -20(%a5),%d1
	lea (56,%a0),%a1
	cmp.l %a1,%d1
	jls .L1000
	move.l -24(%a5),%a1
	lea 112(%a1,%d0.l),%a3
	move.w #148,(%a3)
	lea (57,%a0),%a3
	cmp.l %d1,%a3
	jcc .L1000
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
	jls .L1000
	move.l -24(%a5),%a1
	lea 116(%a1,%d0.l),%a3
	move.w #264,(%a3)
	lea (59,%a0),%a3
	cmp.l %d2,%a3
	jcc .L1000
	lea 118(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	move.l -20(%a5),%d2
	lea (60,%a0),%a1
	cmp.l %a1,%d2
	jls .L1000
	move.l -24(%a5),%a1
	lea 120(%a1,%d0.l),%a3
	move.w #266,(%a3)
	lea (61,%a0),%a3
	cmp.l %d2,%a3
	jcc .L1000
	lea 122(%a1,%d0.l),%a1
	move.w %d1,(%a1)
	tst.l %d3
	jne .L1118
	lea (62,%a0),%a0
.L1003:
	move.l -20(%a5),%d1
	cmp.l %a0,%d1
	jls .L1000
	move.l -24(%a5),%a1
	move.l %a0,%d0
	add.l %d0,%d0
	lea (%a1,%d0.l),%a3
	move.w #-7887,(%a3)
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 2(%a1,%d0.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
	lea 4(%a1,%d0.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L1000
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
	jls .L1000
	move.l -24(%a5),%a0
	move.l %d0,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a3
	move.w #-7631,(%a3)
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1000
	lea 2(%a0,%d1.l),%a3
	move.w #-2,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1000
	lea 4(%a0,%d1.l),%a3
	move.w #272,(%a3)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1000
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
	jls .L1000
	move.l -24(%a5),%a0
	move.l %d1,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a2
	move.w #-7375,(%a2)
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1000
	lea 2(%a0,%d0.l),%a2
	move.w #-2,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1000
	lea 4(%a0,%d0.l),%a2
	move.w #272,(%a2)
	addq.l #1,%d2
	cmp.l %a1,%d2
	jcc .L1000
	lea 6(%a0,%d0.l),%a0
	clr.w (%a0)
	move.l -20(%a5),%a1
	move.l %d1,%a0
	addq.l #4,%a0
	cmp.l %a0,%a1
	jls .L1000
	move.l -24(%a5),%a0
	lea 8(%a0,%d0.l),%a2
	move.w #-7167,(%a2)
	addq.l #2,%d2
	cmp.l %a1,%d2
	jcc .L1000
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
	jls .L1000
	move.l -24(%a5),%a0
	lea 12(%a0,%d0.l),%a2
	move.w #256,(%a2)
	move.l %d1,%d2
	addq.l #7,%d2
	cmp.l %a1,%d2
	jcc .L1000
	lea 14(%a0,%d0.l),%a0
	move.w %d3,(%a0)
	addq.l #8,%d1
	move.l %d1,-16(%a5)
	cmp.l -20(%a5),%d1
	jcc .L1000
	move.w #16,%a0
	add.l %d0,%a0
	add.l -24(%a5),%a0
	move.w #-1,(%a0)
	move.l -16(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-16(%a5)
	cmp.l -20(%a5),%d0
	jcc .L1000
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
.L999:
.L996:
	move.l 8(%a5),%a0
	move.b #2,17(%a0)
	movem.l -92(%a5),#3132
	unlk %a5
	rts
.L1118:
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
.L1004:
	addq.l #1,%d4
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	cmp.l %d2,%a0
	jcc .L1000
	lea (-6,%a1),%a3
	move.w -64(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L1000
	lea (-4,%a1),%a3
	move.w %d5,(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jcc .L1000
	lea (-2,%a1),%a3
	move.w -62(%a5),%d0
	add.w %a0,%d0
	move.w %d0,(%a3)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L1000
	move.w %d1,(%a1)
	addq.l #4,%a0
	add.l -68(%a5),%d1
	addq.l #8,%a1
	cmp.l %d3,%d4
	jne .L1004
	jra .L1003
.L1000:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1120:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1121
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1121
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1124
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1124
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
.L1121:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1124:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_8
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note, .-f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note
	.section	.text.f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes, @function
f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes:
	lea (-20,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 68(%sp),%a5
	move.l 72(%sp),%a2
	move.l 76(%sp),%d3
.L1128:
	tst.w 20(%a5)
	jne .L1127
	move.l 12(%a5),%d2
	move.b 35(%a5),%d5
	move.l 16(%a5),%d4
	move.w 2(%a5),%a0
	move.l (%a5),%d0
	move.l 4(%a5),%d1
	move.l %d3,%d6
	subq.l #4,%d6
	move.l %d6,52(%sp)
	lea f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note,%a3
	move.l %d4,44(%sp)
.L1131:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1148
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1149
	moveq #1,%d2
.L1133:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1136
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
	jhi .L1150
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1136
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1136
	clr.l %d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1138
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1136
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
	jhi .L1138
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1143
	sub.l %a0,%a0
.L1139:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1140
	moveq #1,%d0
.L1140:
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
	jeq .L1131
.L1130:
.L1127:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1143:
	move.w %d1,%a0
	jra .L1139
.L1149:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1133
.L1148:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1138:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1150:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1136:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
.L1152:
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1296
	cmp.w #1,%d0
	jls .L1297
	subq.w #1,%d0
.L1159:
	move.w %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1155:
	tst.l %a2
	jeq .L1161
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d1
	cmp.l %d3,%d1
	jcc .L1162
	move.b 3(%a2),%d7
	clr.l %d0
	move.b %d7,%d0
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1298
	clr.l %d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1165
	move.l %d0,%a3
	subq.l #1,%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1178
	move.w #3,%a3
.L1178:
	sub.l %a6,%a6
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1179:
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
	jne .L1180
	move.b 33(%a5),%d0
	jeq .L1182
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1185
	move.b %d6,34(%a5)
.L1182:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1299
.L1188:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1179
.L1291:
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1165:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
.L1161:
	move.l #3,68(%sp)
	move.l #2,72(%sp)
	clr.l 76(%sp)
	clr.l 80(%sp)
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d4
	sub.l %a6,%a6
	clr.l %d6
.L1189:
	lea (14,%a1),%a0
	move.w 12(%a1),%d3
	jne .L1192
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1191
	subq.l #1,%d6
	jeq .L1191
	move.w 26(%a1),%d3
	jeq .L1191
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d6
.L1193:
	move.l 68(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d7
	lsl.l %d0,%d7
	move.w 8(%a0),%d0
	cmp.w %d3,%d0
	jcc .L1228
.L1306:
	tst.w %d0
	jeq .L1228
	cmp.w #1,%d0
	jeq .L1300
	cmp.w 10(%a0),%d0
	jeq .L1301
.L1219:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d7,%d4
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1191
.L1190:
	moveq #2,%d1
	cmp.l %d6,%d1
	jne .L1189
.L1191:
	tst.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	jeq .L1194
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50,%a0
	clr.l %d0
.L1195:
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1197:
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
	jne .L1198
	move.l -26(%a0),%a2
	tst.l %a2
	jeq .L1198
	btst #0,-3(%a0)
	jeq .L1199
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1302
	or.w %d3,%d2
.L1198:
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1197
.L1194:
	tst.w %d2
	jeq .L1196
	move.w %d2,14676118
.L1196:
	clr.w %d3
	cmp.w %a6,%d3
	jeq .L1210
	move.w %a6,%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1210:
	not.w %d2
	and.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%d2
	move.w %a6,%d0
	or.w %d2,%d0
	move.w %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L1297:
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28
	jne .L1303
	tst.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42
	jne .L1304
.L1160:
	move.l %d1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1155
.L1301:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1292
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
	jhi .L1226
	tst.l %d0
	jeq .L1305
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a3
	add.l #14676128,%a3
	move.l %a2,(%a3)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1219
.L1192:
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
	jcs .L1306
.L1228:
	or.w %d7,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1307
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	sub.l %d1,%d0
	move.b #1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+85(%d0.l*2)
	move.w 8(%a0),%d0
	jeq .L1219
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1219
.L1300:
	move.l (%a0),%a3
	lea (4,%a0),%a2
	move.l (%a2),%a4
	moveq #3,%d3
	cmp.l %a4,%d3
	jcc .L1292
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
	jhi .L1226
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
	jcc .L1292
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
	jcc .L1308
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
	jra .L1219
.L1298:
	tst.b %d7
	jeq .L1165
	move.l %d0,%d5
	moveq #4,%d6
	cmp.l %d5,%d6
	jcc .L1167
	moveq #4,%d5
.L1167:
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+70,%a3
	clr.l %d4
	lea f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1168:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1169
.L1310:
	move.b 13(%a3),%d0
	jeq .L1171
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1174
	move.b %d6,14(%a3)
.L1171:
	move.w (%a3),%d0
	jeq .L1309
.L1177:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1291
.L1295:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1310
.L1169:
	move.b %d0,%d7
	subq.b #1,%d7
	move.b %d7,12(%a3)
	cmp.b #1,%d0
	jne .L1172
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1311:
	move.w (%a3),%d0
	jne .L1177
	jra .L1309
.L1296:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1159
	moveq #64,%d0
	move.w %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1155
.L1304:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d0
	move.l %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d3
	move.l %d3,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d4
	move.l %d4,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d5
	move.l %d5,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1155
.L1303:
	and.w #-9,%d2
	tst.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42
	jeq .L1160
	jra .L1304
.L1309:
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
	jne .L1295
	jra .L1291
.L1299:
	move.l %d7,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l %d7,%a3
	jne .L1179
	jra .L1291
.L1172:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1311
.L1180:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1183
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1312:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1188
	jra .L1299
.L1174:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1176
	move.w #256,%d0
.L1176:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1311
.L1183:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1312
.L1199:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1313
	lea (36,%a1),%a4
.L1204:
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
	btst #0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1205
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1205:
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
.L1208:
	btst #0,(%a3)
	jeq .L1209
	clr.b (%a3)
	move.w %a6,%d1
	or.w %d3,%d1
	move.w %d1,%a6
.L1209:
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1194
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1197
.L1302:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1204
.L1313:
.L1203:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+203
	jne .L1314
.L1207:
	cmp.w %d1,%d7
	jeq .L1208
.L1317:
	lsl.l #4,%d6
	move.w %d1,30(%a1)
	add.l #14676136,%d6
	move.l %d6,%a1
	move.w %d1,(%a1)
	jra .L1208
.L1185:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1315
	add.w #-256,%d0
.L1316:
	move.w %d0,24(%a5)
	jra .L1312
.L1315:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1316
.L1314:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1208
	jra .L1317
.L1307:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1308:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1162:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1305:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1292:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1226:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1319:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1320
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1318
	btst #0,184(%a0)
	jeq .L1326
.L1321:
.L1318:
	move.l (%sp)+,%d2
	rts
.L1326:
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
.L1320:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1328:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1329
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
	jeq .L1330
	clr.l %d1
.L1331:
	cmp.l %a0,%d0
	jls .L1335
	addq.l #1,%d1
	clr.l %d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1331
.L1330:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1336
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1345
	clr.l %d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1336
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1329:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1345:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1336:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1335:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5count:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%d0
.L1347:
	moveq #9,%d1
	move.l %d0,%a0
	cmp.l 88(%a0),%d1
	jcc .L1348
	move.l %d0,%a1
	move.l 84(%a0),%a0
	move.b 9(%a0),%d1
	jne .L1362
	clr.l %d1
	clr.l %d4
.L1349:
	move.l %d4,%d0
	movem.l (%sp)+,#28
	rts
.L1362:
	clr.l %d2
	move.b %d1,%d2
	cmp.b #63,%d1
	jhi .L1363
	lea (424,%a1),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	clr.l %d4
	move.l #-425,%d3
	sub.l %d0,%d3
.L1352:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	move.l %d3,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jeq .L1364
.L1353:
	cmp.l %a0,%d2
	jne .L1352
.L1365:
	clr.l %d1
.L1354:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jeq .L1349
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	extb.l %d0
	sub.l %d0,%d1
	cmp.l %a1,%d2
	jne .L1354
	jra .L1349
.L1364:
	cmp.b #1,-64(%a0)
	seq %d1
	extb.l %d1
	sub.l %d1,%d4
	cmp.l %a0,%d2
	jne .L1352
	jra .L1365
.L1348:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1363:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_3_llvm_2143226206423218491
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5count
	.section	.text.f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find, @function
f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find:
	subq.l #8,%sp
	movem.l #15392,-(%sp)
	move.l 36(%sp),%a0
	move.l 40(%sp),%a2
	move.b 47(%sp),%d2
	move.b 51(%sp),%d4
.L1367:
	move.b (%a0),%d0
	jeq .L1373
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	clr.l %d0
.L1369:
	cmp.l %a2,%d1
	jhi .L1371
	cmp.l %d0,%d3
	jeq .L1371
	cmp.b (%a0),%d2
	jeq .L1377
.L1372:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1369
.L1373:
	clr.w %d0
.L1368:
	move.l 32(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1084
	addq.l #8,%sp
	rts
.L1377:
	cmp.b 1(%a0),%d4
	jne .L1372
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
.L1371:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person:
	link.w %a5,#-40
	movem.l #16176,-(%sp)
	move.l 12(%a5),%a1
	move.l 16(%a5),%d1
.L1379:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1380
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
	jhi .L1427
	cmp.l %d1,%d3
	jls .L1380
	tst.l -40(%a5)
	jeq .L1378
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a0),%d2
	move.l 8(%a0),-22(%a5)
	move.l 12(%a0),-32(%a5)
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1428
	cmp.w #16,%d3
	jhi .L1429
.L1387:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1430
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
	jle .L1389
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1389
	move.l 8(%a5),%a0
	move.l 4088(%a0),-36(%a5)
	moveq #39,%d6
	cmp.l -36(%a5),%d6
	jcs .L1389
	move.l -40(%a5),%a3
	move.b 4(%a3),%d7
	move.w %d7,%a0
	cmp.b #30,%d7
	jls .L1390
	move.w #30,%a0
.L1390:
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
.L1389:
	move.l -40(%a5),%a3
	tst.b (%a3)
	jne .L1431
.L1385:
.L1378:
	movem.l -72(%a5),#3324
	unlk %a5
	rts
.L1429:
	moveq #16,%d3
	jra .L1387
.L1428:
	moveq #8,%d3
	jra .L1387
.L1431:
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
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jeq .L1432
.L1392:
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
.L1395:
	move.w %a1,%d6
	cmp.b #1,%d6
	jeq .L1433
.L1396:
	clr.l %d6
	move.w 10(%a2),%d6
	move.l %d6,%a1
	move.w #16,%a2
.L1397:
	move.l %a1,%d7
	muls.l -36(%a5),%d7
	move.l %a2,%d6
	lsr.l %d6,%d7
	move.l %d7,%a1
	tst.b %d0
	jne .L1398
	moveq #1,%d0
.L1398:
	tst.b %d1
	jne .L1399
	and.l #255,%d0
	subq.l #1,%d0
	cmp.l %d0,%a1
	jcc .L1401
	move.l %a1,%d0
.L1401:
	move.l %d2,%d1
	subq.l #6,%d1
	moveq #1,%d6
	cmp.l %d1,%d6
	jcc .L1405
	move.l -40(%a5),%a3
	clr.l %d1
	move.b 6(%a3),%d1
	lsl.l #8,%d1
	or.b 7(%a3),%d1
	add.l %a0,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jcc .L1403
	clr.l %d1
	move.b (%a3,%d0.l),%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1405
	move.l -40(%a5),%a3
	clr.l %d0
	move.b 8(%a3),%d0
	lsl.l #8,%d0
	or.b 9(%a3),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1407
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d6
	cmp.l %d1,%d6
	jcc .L1407
	moveq #15,%d7
	cmp.l %d2,%d7
	jcc .L1434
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
	jhi .L1435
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
	jhi .L1411
	move.l -32(%a5),%d6
	sub.l -36(%a5),%d6
	move.l %d1,%d7
	add.l %d7,%d7
	move.l %d7,%a0
	add.l %d1,%a0
	cmp.l %d6,%a0
	jhi .L1411
	cmp.l %a1,%d0
	jhi .L1413
	move.l %a1,%a0
	sub.l %d0,%a0
	move.l %d1,%d6
	lsl.l #2,%d6
	move.l %d6,%a1
	add.l %d1,%a1
	cmp.l %a0,%a1
	jhi .L1413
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
	jeq .L1436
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
	jhi .L1419
.L1438:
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
	jls .L1417
	moveq #2,%d1
.L1417:
	move.w %d4,%d6
	and.w #-16,%d6
	cmp.w -26(%a5),%d6
	jge .L1378
	move.w %d4,%a1
	lea (15,%a1),%a1
	move.w %a1,%d6
	asr.w #4,%d6
	add.w %d6,%d1
	move.w %d1,%d7
	lsl.w #4,%d7
	cmp.w -28(%a5),%d7
	jle .L1378
	move.l 8(%a5),%a3
	move.l 4088(%a3),%a1
	moveq #39,%d6
	cmp.l %a1,%d6
	jcs .L1378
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
.L1433:
	move.l (%a2),%a1
	move.l %a1,%d7
	lsr.l #4,%d7
	move.l %d7,%a1
	move.w #20,%a2
	jra .L1397
.L1432:
	moveq #0,%d1
	not.b %d1
	and.l -36(%a5),%d1
	move.l %d1,-(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1392
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1392
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	pea -10(%a5)
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,-9(%a5)
	jne .L1392
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1437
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
	jne .L1396
	jra .L1433
.L1436:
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
	jls .L1438
.L1419:
	move.w -32(%a5),%d1
	move.w %a0,%d5
	jra .L1417
.L1399:
	and.w #255,%d0
	move.w %a1,%d7
	and.l #0xFFFF,%d7
	divu.w %d0,%d7
	move.l %d7,%d0
	swap %d0
	and.l #65535,%d0
	jra .L1401
.L1411:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1435:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1437:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1413:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1380:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1430:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1427:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1434:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1407:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1403:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1405:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%a1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d1
	move.w %d1,%a0
.L1440:
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L1441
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
	jhi .L1459
	sub.l %a3,%a1
	cmp.l %d2,%a1
	jcs .L1445
	move.l %d2,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	move.l %a0,%d3
	lsl.l #2,%d3
	move.l %d3,%a0
	add.l %d2,%a0
	cmp.l %a1,%a0
	jhi .L1445
	tst.l %d0
	jeq .L1446
	tst.b %d1
	jeq .L1460
	move.l 32(%sp),%a0
	move.l %a0,%d2
	add.l %d0,%d2
	sub.l %a1,%a1
.L1449:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d1,%d0
	jcc .L1451
	and.l #255,%d0
	add.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1449
.L1462:
	tst.l %a1
	jeq .L1461
	move.l %a1,%d0
	subq.l #1,%d0
.L1446:
	movem.l (%sp)+,#3084
	rts
.L1451:
	move.l %a3,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d2
	jne .L1449
	jra .L1462
.L1461:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1446
.L1460:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1445:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1459:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1441:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board:
	lea (-116,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 164(%sp),%a4
	move.l 168(%sp),%a5
	move.b 175(%sp),62(%sp)
.L1464:
	move.b 179(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1650
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1651
	cmp.l %d6,%d1
	jne .L1652
	cmp.b #1,264(%a4)
	seq %d0
	neg.b %d0
	move.w %d0,%a2
.L1465:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.b %d0,265(%a4)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	move.w %a2,%d0
	cmp.b 264(%a4),%d0
	jeq .L1466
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
	jeq .L1469
	move.l 12(%a4),%d2
	clr.l %d3
.L1468:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a3,%d2
	cmp.l %d7,%d3
	jne .L1468
.L1469:
	move.w %a2,%d3
	move.b %d3,264(%a4)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea (12,%sp),%sp
.L1466:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
.L1470:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1470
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
	jeq .L1471
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1472
	subq.l #1,%d6
	jeq .L1473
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
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	tst.l %d7
	jne .L1808
	move.l #-2147483648,%d0
.L1474:
	cmp.l 180(%a4),%d0
	jeq .L1483
.L1482:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1482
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
	jls .L1809
.L1483:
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
	jne .L1490
.L1833:
	tst.l 54(%sp)
	jeq .L1491
	clr.b %d3
.L1492:
	move.l %a3,%a0
	move.l 54(%sp),%a1
	add.l %a3,%a1
	move.l 54(%sp),%d6
.L1494:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1494
.L1493:
	tst.b %d3
	jeq .L1656
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jeq .L1500
.L1499:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1499
.L1842:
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
	jhi .L1500
	move.l %d5,184(%a4)
	tst.b %d3
	jeq .L1810
	move.w #5,%a5
	move.b #1,108(%sp)
.L1501:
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
	jeq .L1537
	move.l %d1,%d3
	add.l %d3,%d3
	add.l %d1,%d3
	lsl.l #2,%d3
	add.l 12(%a4),%d3
	clr.l %d5
	move.b %d4,%d0
	move.w %a5,%d4
	move.w %d0,%a5
.L1535:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1663
	move.w #778,%d0
.L1536:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1535
	move.w %a5,%d4
.L1537:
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1532
	move.w %d1,%d3
.L1532:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #25,%d7
	jle .L1533
	moveq #26,%d7
.L1533:
	tst.w %d3
	jle .L1500
	cmp.w #14,%d0
	jle .L1500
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
	jeq .L1500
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
.L1538:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 108(%sp),%d0
	jne .L1664
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1538
.L1500:
	tst.b 50(%sp)
	jeq .L1498
	cmp.b #1,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jne .L1541
	clr.l %d0
.L1542:
	tst.b %d6
	jeq .L1666
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jeq .L1549
.L1548:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1548
.L1841:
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
	jhi .L1549
	move.l %d3,188(%a4)
	tst.b %d6
	jeq .L1811
	moveq #5,%d2
	move.b #1,54(%sp)
.L1550:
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
	jeq .L1557
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #2,%d3
	sub.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1555:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1668
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1555
.L1557:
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1552
	move.w %d1,%d3
.L1552:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #40,%d7
	jle .L1553
	moveq #41,%d7
.L1553:
	tst.w %d3
	jle .L1549
	cmp.w #29,%d0
	jle .L1549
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
	jeq .L1549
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
.L1558:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1669
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1558
.L1549:
	tst.b 50(%sp)
	jeq .L1547
	cmp.b #2,92(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jne .L1561
	clr.l %d0
.L1562:
	tst.b %d6
	jeq .L1671
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jeq .L1569
.L1568:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1568
.L1843:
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
	jhi .L1569
	move.l %d3,192(%a4)
	tst.b %d6
	jeq .L1812
	moveq #5,%d2
	move.b #1,54(%sp)
.L1570:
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
	jeq .L1577
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	add.l %d3,%d3
	add.l 12(%a4),%d3
	clr.l %d5
.L1575:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1673
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1575
.L1577:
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1572
	move.w %d1,%d3
.L1572:
	move.l 20(%a4),%d7
	move.w %d7,%d0
	cmp.w #55,%d7
	jle .L1573
	moveq #56,%d7
.L1573:
	tst.w %d3
	jle .L1569
	cmp.w #44,%d0
	jle .L1569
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
	jeq .L1569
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
.L1578:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b 54(%sp),%d0
	jne .L1674
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1578
.L1569:
	tst.b 50(%sp)
	jeq .L1567
	cmp.b #3,92(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jne .L1581
	clr.l %d0
.L1582:
	tst.b %d3
	jeq .L1677
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jeq .L1585
.L1584:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1584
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
	jhi .L1585
	move.l %d4,196(%a4)
	tst.b %d3
	jeq .L1813
	moveq #5,%d2
	move.w #1,%a3
.L1586:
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
	jeq .L1593
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	add.l 12(%a4),%d3
	clr.l %d4
.L1591:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1679
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1591
.L1593:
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L1588
	move.w %d1,%d3
.L1588:
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1589
	moveq #71,%d6
.L1589:
	tst.w %d3
	jle .L1585
	cmp.w #59,%d0
	jle .L1585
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
	jeq .L1585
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
.L1594:
	jsr (%a6)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1680
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1594
.L1585:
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
.L1503:
	cmp.l 58(%sp),%d2
	jcc .L1658
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 87(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a5
	cmp.b #2,62(%sp)
	jeq .L1814
	tst.b %d7
	jeq .L1659
	move.l #768,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1504:
	cmp.l (%a3),%d3
	jne .L1513
.L1530:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1503
.L1472:
	jsr (%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (116,%sp),%sp
	rts
.L1650:
	clr.l %d6
	move.w #1,%a2
	jra .L1465
.L1471:
	move.l 2(%a5),%d7
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1815
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1816
.L1654:
	move.l #-2147483648,%d1
.L1479:
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
.L1629:
	lea (%a4,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1632
.L1644:
	cmp.l 50(%sp),%a5
	jeq .L1472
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
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language
	addq.l #8,%sp
	move.l %d0,46(%sp)
	move.l %d1,%d6
	jne .L1817
	clr.l %d4
.L1626:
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
	jeq .L1644
	jra .L1632
.L1816:
	move.l %d7,%a0
	move.l %d3,%a1
	add.l %d7,%a1
	move.l %d3,%d1
.L1628:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1628
	bset #31,%d1
	sub.l %a5,%a5
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,46(%sp)
	moveq #3,%d7
	move.l %d3,%d6
	jra .L1629
.L1632:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1632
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
	jhi .L1644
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
	jne .L1633
	tst.l %a5
	jeq .L1818
.L1787:
	move.l 40(%a4),%a0
	tst.l %a0
	jeq .L1642
	moveq #2,%d0
	cmp.l %a0,%d0
	jcc .L1646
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
	jhi .L1528
	sub.l %d0,%a0
	cmp.w #399,%a0
	jls .L1528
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1644
.L1473:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 66(%sp),-(%sp)
	clr.l %d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1819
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
.L1477:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcc .L1681
.L1820:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),50(%sp)
	move.l -6(%a3),%d6
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d6
	jne .L1597
	tst.b %d0
	jne .L1598
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b %d7
.L1596:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jne .L1608
.L1609:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jeq .L1472
.L1800:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %a5,%a0
	jcs .L1820
.L1681:
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.l %d6
	moveq #1,%d3
	move.l %d3,50(%sp)
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1609
.L1608:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1608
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
	jhi .L1609
	move.l %d0,(%a1)
	tst.b %d7
	jeq .L1611
	moveq #5,%d4
.L1611:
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
	jne .L1621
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1828:
	moveq #11,%d3
	add.l %d3,46(%sp)
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d4
	cmp.l %d2,%d4
	jne .L1800
	jra .L1472
.L1597:
	move.l 50(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1599
	tst.b %d0
	jeq .L1821
	cmp.b #3,62(%sp)
	jeq .L1822
	cmp.l 54(%sp),%d1
	jcs .L1614
	clr.l %d0
	clr.b %d7
.L1605:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1607:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1607
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1606:
	moveq #4,%d4
.L1824:
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1609
	jra .L1608
.L1598:
	cmp.b #3,62(%sp)
	jeq .L1823
	cmp.l 54(%sp),%d1
	jcs .L1614
	move.l #-1073741824,%d0
	clr.b %d7
	moveq #4,%d4
	jra .L1824
.L1652:
	moveq #1,%d6
	move.w #2,%a2
	jra .L1465
.L1651:
	move.w #3,%a2
	jra .L1465
.L1815:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1654
	jra .L1816
.L1808:
	move.l %a3,%a0
	lea (%a3,%d7.l),%a1
	move.l %d7,%d0
.L1481:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1481
	bset #31,%d0
	cmp.l 180(%a4),%d0
	jne .L1482
	jra .L1483
.L1819:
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
	jra .L1477
.L1822:
	cmp.l 74(%sp),%a0
	jeq .L1825
.L1613:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1616
	move.l %d1,%d3
.L1616:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1617:
	cmp.l %d1,%d3
	jeq .L1797
	cmp.l %d1,%a5
	jeq .L1642
	move.l 4(%a1),%d0
	jeq .L1796
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1797
.L1619:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1617
	move.l #536870912,%d0
	moveq #1,%d7
.L1604:
	tst.l %d6
	jne .L1605
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1824
.L1818:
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jlt .L1826
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jgt .L1827
.L1640:
	tst.w %d2
	jle .L1644
	cmp.w #3,%d0
	jle .L1644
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
	jeq .L1644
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
.L1648:
	move.l %d6,%d2
	jsr (%a6)
	and.l #6,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L1694
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1648
	jra .L1644
.L1621:
	muls.l 46(%sp),%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,82(%sp)
	move.l 58(%sp),%d6
.L1622:
	jsr (%a6)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1690
	move.w #778,%d0
.L1623:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1622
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1828
.L1823:
	cmp.l 74(%sp),%a0
	jne .L1613
	move.l #-536870912,%d0
	moveq #1,%d7
	moveq #4,%d4
	jra .L1824
.L1513:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1513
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
	jhi .L1530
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
	jeq .L1514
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
	jne .L1515
.L1524:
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
	jne .L1829
.L1516:
	cmp.l 58(%sp),%d2
	jcc .L1530
	move.l 54(%sp),%a1
	move.l 36(%a1),%d3
	move.l 40(%a1),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1527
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
	jhi .L1528
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1528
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1503
	jra .L1472
.L1829:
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
.L1525:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jne .L1662
.L1830:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jeq .L1516
.L1801:
	move.l %d4,%d7
	addq.l #1,%d4
	jsr (%a6)
	bftst %d7{#29:#3}
	jeq .L1830
.L1662:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w %d5,14676056
	add.l %a4,%d3
	cmp.l %d6,%d4
	jne .L1801
	jra .L1516
.L1515:
	move.l 108(%sp),%d0
	muls.l %d1,%d0
	move.l 54(%sp),%a1
	add.l 12(%a1),%d0
	move.l %d5,%d4
	add.l %d4,%d4
	add.l %d0,%d4
	or.w #1856,%d3
	clr.l %d5
.L1522:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1661
.L1831:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1524
.L1802:
	jsr (%a6)
	moveq #7,%d1
	and.l %d5,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1831
.L1661:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1802
	jra .L1524
.L1633:
	muls.l %d7,%d3
	add.l 12(%a4),%d3
	clr.l %d4
	move.l %d6,62(%sp)
.L1636:
	move.l %d4,%d6
	addq.l #1,%d4
	jsr (%a6)
	tst.b %d2
	jeq .L1692
	bftst %d6{#29:#3}
	jne .L1692
	move.w #1018,%d0
.L1637:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %a3,%d3
	cmp.l %d5,%d4
	jne .L1636
	move.l 62(%sp),%d6
	tst.l %a5
	jne .L1787
	jra .L1818
.L1809:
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
	jne .L1485
.L1489:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	clr.l -(%sp)
	move.l 4(%a4),-(%sp)
	move.l (%a4),-(%sp)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1832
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1844:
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
	jeq .L1833
.L1490:
	tst.b 92(%sp)
	seq %d3
	neg.b %d3
	tst.l 54(%sp)
	jne .L1492
	clr.l %d6
	jra .L1493
.L1658:
	move.l #-2147483648,%d3
	sub.l %a5,%a5
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1530
	jra .L1513
.L1814:
	tst.b %d7
	jeq .L1834
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1509
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1530
	jra .L1513
.L1659:
	move.l #256,%d3
	move.l %a5,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1504
.L1834:
	move.l %d0,%d3
	cmp.l 112(%sp),%d2
	jeq .L1835
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1530
	jra .L1513
.L1514:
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
	jeq .L1516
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
.L1520:
	jsr (%a6)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1660
	move.w #778,%d0
.L1521:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a4,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1520
	move.l 108(%sp),%d2
	jra .L1516
.L1660:
	move.w #1018,%d0
	jra .L1521
.L1690:
	move.w #1018,%d0
	jra .L1623
.L1692:
	move.w #778,%d0
	jra .L1637
.L1797:
	clr.l %d0
.L1796:
	clr.b %d7
	jra .L1604
.L1817:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1630:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1626
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1630
	jra .L1626
.L1614:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1618:
	move.l 4(%a0),%d0
	jeq .L1796
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1797
	cmp.l %d1,%d3
	jeq .L1797
	lea (10,%a0),%a0
	cmp.l %d1,%a5
	jeq .L1642
	addq.l #1,%d1
	jra .L1618
.L1560:
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1836
.L1567:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 88(%sp)
	jeq .L1675
	clr.b %d3
.L1581:
	move.l 96(%sp),%a0
	move.l 88(%sp),%a1
	add.l %a0,%a1
	move.l 88(%sp),%d0
.L1583:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1582
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1583
	jra .L1582
.L1540:
	move.l %d2,%d3
	moveq #29,%d6
	lsl.l %d6,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1837
.L1547:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 74(%sp)
	jeq .L1560
	clr.b %d6
.L1561:
	move.l 104(%sp),%a0
	move.l 74(%sp),%a1
	add.l %a0,%a1
	move.l 74(%sp),%d0
.L1563:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1562
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1563
	jra .L1562
.L1491:
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1838
.L1498:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 70(%sp)
	jeq .L1540
	clr.b %d6
.L1541:
	move.l 100(%sp),%a0
	move.l 70(%sp),%a1
	add.l %a0,%a1
	move.l 70(%sp),%d0
.L1543:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1542
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1543
	jra .L1542
.L1821:
	move.l %a1,%a0
	add.l %d6,%a1
	move.l %d6,%d0
.L1601:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1601
	bset #31,%d0
	moveq #3,%d4
	clr.b %d7
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1609
	jra .L1608
.L1509:
	or.w #768,%d3
.L1511:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1839:
	cmp.l (%a3),%d3
	jeq .L1530
	jra .L1513
.L1835:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1839
.L1599:
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
.L1602:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1602
	move.l %d7,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1840
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1824
.L1677:
	clr.l %d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	cmp.l 196(%a4),%d4
	jne .L1584
	jra .L1585
.L1671:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 192(%a4),%d3
	jne .L1568
	jra .L1569
.L1675:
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
	jne .L1584
	jra .L1585
.L1666:
	clr.l %d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	cmp.l 188(%a4),%d3
	jne .L1548
	jra .L1549
.L1656:
	clr.l %d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	cmp.l 184(%a4),%d5
	jne .L1499
	jra .L1500
.L1827:
	moveq #15,%d6
	jra .L1640
.L1826:
	move.w %d1,%d2
	move.l 20(%a4),%d6
	move.w %d6,%d0
	cmp.w #14,%d6
	jle .L1640
	jra .L1827
.L1825:
	move.l #536870912,%d0
	moveq #1,%d7
	move.l 50(%sp),%a0
	lea (%a0,%d6.l),%a1
	move.l %d6,%d4
	jra .L1607
.L1810:
	addq.b #1,%d2
	move.w %d2,%a5
	move.b #4,108(%sp)
	jra .L1501
.L1813:
	addq.b #1,%d2
	move.w #4,%a3
	jra .L1586
.L1812:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1570
.L1811:
	addq.b #1,%d2
	move.b #4,54(%sp)
	jra .L1550
.L1837:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1548
	jra .L1841
.L1838:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1499
	jra .L1842
.L1836:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1568
	jra .L1843
.L1840:
	eor.l %d4,%d3
	move.l %d3,%d0
	bset #31,%d0
	moveq #3,%d4
	move.w %d2,%d1
	lea 168(%a4,%d1.w*4),%a1
	cmp.l (%a1),%d0
	jeq .L1609
	jra .L1608
.L1832:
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
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1844
.L1485:
	move.l 12(%a4),%d2
	clr.l %d3
.L1488:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1489
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1488
	jra .L1489
.L1663:
	move.w #1018,%d0
	jra .L1536
.L1668:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1555
	jra .L1557
.L1673:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d7,%d3
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1575
	jra .L1577
.L1679:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1591
	jra .L1593
.L1680:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d7,%d3
	jne .L1594
	jra .L1585
.L1664:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1538
	jra .L1500
.L1669:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1558
	jra .L1549
.L1674:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1578
	jra .L1569
.L1694:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d3,14676048
	move.l %d4,14676052
	move.w %a3,14676056
	add.l %d5,%d4
	cmp.l 46(%sp),%d6
	jne .L1648
	jra .L1644
.L1528:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1527:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1646:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1642:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1846:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1847
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	clr.w (%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1847
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1847
	lea 8(%a3,%d0.l),%a0
	move.w #184,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1847
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1847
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
	jcc .L1847
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1847
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1847
	lea 28(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (17,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 32(%a3,%d0.l),%a1
	move.w %d3,(%a1)
	lea (19,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 36(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (21,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 40(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (23,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 44(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (25,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 48(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (27,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 52(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (29,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 56(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (31,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 60(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (33,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 64(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (35,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 68(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (37,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 72(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (39,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 76(%a3,%d0.l),%a1
	move.w %d1,(%a1)
	lea (41,%a2),%a1
	cmp.l %d2,%a1
	jcc .L1847
	lea 80(%a3,%d0.l),%a1
	move.w %a0,(%a1)
	lea (43,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1847
	lea 84(%a3,%d0.l),%a0
	move.w #528,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1847:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_Cs9qjySF9MFrb_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_Cs9qjySF9MFrb_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_Cs9qjySF9MFrb_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0,%a0
.L1855:
.L1856:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1856
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1859
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1859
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
	lea f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1859
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1859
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
.L1859:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_Cs9qjySF9MFrb_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_Cs9qjySF9MFrb_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCslx27IpcXU2u_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCslx27IpcXU2u_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCslx27IpcXU2u_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1864:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1865
	move.b 2(%a1),%d0
	jeq .L1863
	clr.l %d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	clr.l %d0
.L1868:
	cmp.l %a3,%a0
	jhi .L1890
	jeq .L1870
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1872
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1870
	cmp.b #63,%d1
	jhi .L1875
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1875
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1872
	cmp.b %d3,%d1
	jeq .L1872
.L1875:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1868
	clr.b %d0
.L1866:
.L1863:
	movem.l (%sp)+,#7180
	rts
.L1872:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1863
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1870:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1890:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1865:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCslx27IpcXU2u_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCslx27IpcXU2u_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask:
	lea (-12,%sp),%sp
	movem.l #15398,-(%sp)
	move.l 44(%sp),%a2
.L1892:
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
	jcc .L1893
	move.l %d0,%a5
.L1893:
	move.l %a5,46(%a2)
	move.l %a5,%d5
	moveq #9,%d2
	lsl.l %d2,%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L1894
	move.l %d5,%d0
.L1894:
	move.l %d0,54(%a2)
	sub.l %d0,%d1
	move.l %d1,50(%a2)
	tst.l %a5
	jeq .L1895
	move.l 58(%a2),%d1
	moveq #1,%d0
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d1,%d2
	jcs .L1896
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
	jne .L1909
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
.L1895:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1909:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1901
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	move.l 32(%sp),%d2
	move.l %d5,%d3
	jsr -42(%a6)
	cmp.l %d5,%d0
	jeq .L1910
.L1901:
	moveq #3,%d0
.L1900:
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
.L1911:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1910:
	st %d0
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1911
.L1896:
	pea g_anon_b134764aafe064465c6579578ae6381b_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask, .-f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCslx27IpcXU2u_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCslx27IpcXU2u_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCslx27IpcXU2u_10amiga_game:
	lea (-56,%sp),%sp
	movem.l #14374,-(%sp)
	move.l 84(%sp),%a5
.L1913:
	cmp.w #2,(%a5)
	jeq .L1942
	lea (86,%a5),%a2
	move.l %a2,38(%sp)
	move.l 66(%a5),34(%sp)
	move.l 62(%a5),%d3
	move.l 34(%sp),%d2
	sub.l %d3,%d2
	move.l 46(%a5),%d4
	seq %d1
	neg.b %d1
	move.b %d1,30(%sp)
	cmp.l #511,%d2
	jhi .L1915
	tst.b %d1
	jne .L1915
	move.b 70(%a5),%d0
	and.b #1,%d0
	cmp.l 34(%sp),%d3
	sne %d1
	extb.l %d1
	and.l %d0,%d1
	btst #0,%d1
	jne .L1915
	move.b 28(%a5),%d0
	tst.b 99(%sp)
	jne .L1921
	cmp.b #-2,%d0
	jeq .L1969
	move.l 58(%a5),26(%sp)
	moveq #1,%d1
	cmp.l 26(%sp),%d1
	jcs .L1925
	move.l 26(%sp),%d1
	eor.w #1,%d1
	move.l %d1,46(%sp)
	move.w 48(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 38(%sp),%a2
	move.l (%a2,%d1.l),58(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1927:
	cmp.b #-1,%d0
	jeq .L1929
	move.l 88(%sp),%a1
	move.l 2(%a1),30(%sp)
	move.l 6(%a1),42(%sp)
.L1930:
	move.l 58(%sp),%a2
	lea (512,%a2),%a2
	move.l %a2,50(%sp)
	move.l 42(%a5),%d0
	sub.l %d4,%d0
	move.l %d0,54(%sp)
	moveq #9,%d1
	lsl.l %d1,%d4
	move.w #3,%a6
	move.l %d2,%d0
	move.l %d3,%d2
	move.l %d0,%d3
.L1931:
	move.l %d4,-(%sp)
	move.l 54(%sp),-(%sp)
	move.l 62(%sp),-(%sp)
	move.l 54(%sp),-(%sp)
	move.l 46(%sp),-(%sp)
	lea (84,%sp),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read
	move.b 84(%sp),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1965
	subq.l #1,%a6
	tst.l %a6
	jne .L1931
	tst.b %d0
	jeq .L1932
	move.w #768,%d2
	move.l 46(%a5),%d4
.L1933:
	tst.l %d4
	jeq .L1939
	cmp.b #-2,28(%a5)
	jeq .L1970
.L1939:
	move.w #2,(%a5)
.L1912:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1915:
	move.l 58(%a5),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcs .L1917
	ext.l %d1
	lsl.l #2,%d1
	move.l 38(%sp),%a2
	move.l (%a2,%d1.l),%a0
	add.l %d3,%a0
	move.l %d2,%a6
	cmp.l 92(%sp),%d2
	jhi .L1971
	move.l 30(%a5),%a1
	move.l 34(%a5),%d1
	cmp.l 92(%sp),%d2
	sls %d0
	neg.b %d0
	move.b 30(%sp),%d2
	and.b %d0,%d2
	btst #0,70(%a5)
	jeq .L1972
.L1919:
	move.l 38(%a5),%d0
	lea (%a6,%d0.l),%a2
	move.l %a2,26(%sp)
	cmp.l %d0,%a2
	jcs .L1943
	cmp.l %d1,%a2
	jls .L1973
.L1943:
	move.w #768,%d2
	jra .L1933
.L1971:
	move.l 92(%sp),%a6
	move.l 30(%a5),%a1
	move.l 34(%a5),%d1
	cmp.l 92(%sp),%d2
	sls %d0
	neg.b %d0
	move.b 30(%sp),%d2
	and.b %d0,%d2
	btst #0,70(%a5)
	jne .L1919
	jra .L1972
.L1942:
	move.w #-255,%d2
.L1914:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1972:
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a1,-(%sp)
	move.l %a6,-(%sp)
	move.l %a0,-(%sp)
	move.l %a5,-(%sp)
	lea (98,%sp),%a0
	jsr f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,75(%sp)
	jne .L1936
	move.l 46(%a5),%d4
	move.w #768,%d2
	jra .L1933
.L1973:
	move.l %a6,-(%sp)
	move.l %a0,-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l 38(%sp),38(%a5)
	lea (12,%sp),%sp
.L1937:
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jne .L1974
.L1934:
	move.w #-256,%d2
.L1975:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1974:
	move.l 46(%a5),%d4
	move.w #-255,%d2
	jra .L1933
.L1970:
	move.l 88(%sp),-(%sp)
	lea (66,%sp),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	addq.l #4,%sp
	move.w #2,(%a5)
	jra .L1912
.L1965:
	move.l %d3,%d0
	move.l %d2,%d3
	move.l %d0,%d2
.L1929:
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 34(%sp),%d4
	move.w 28(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 38(%sp),%a2
	add.l (%a2,%d0.l),%d3
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l 66(%sp),%a0
	pea (%a0,%d4.l)
	jsr memcpy
	move.l %d4,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 58(%sp),58(%a5)
	move.l %a2,-(%sp)
	move.l 104(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask
	lea (24,%sp),%sp
.L1976:
	move.w #-256,%d2
	jra .L1975
.L1936:
	move.l 76(%sp),%a6
	move.l 62(%a5),%d3
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jeq .L1934
	jra .L1974
.L1921:
	move.l 58(%a5),26(%sp)
	moveq #1,%d1
	sub.l 26(%sp),%d1
	move.l %d1,46(%sp)
	moveq #1,%d1
	cmp.l 26(%sp),%d1
	jcs .L1925
	move.w 48(%sp),%d1
	ext.l %d1
	lsl.l #2,%d1
	move.l 38(%sp),%a2
	move.l (%a2,%d1.l),58(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d0
	jne .L1927
	move.l 88(%sp),%a0
	move.l 2(%a0),30(%sp)
	jne .L1928
.L1977:
	move.l 6(%a0),42(%sp)
	moveq #4,%d0
	move.l %d0,66(%sp)
	lea (66,%sp),%a0
	move.l 42(%sp),%a1
	move.l 66(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1930
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 34(%sp),%d4
	move.w 28(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 38(%sp),%a2
	add.l (%a2,%d0.l),%d3
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l 66(%sp),%a0
	pea (%a0,%d4.l)
	jsr memcpy
	move.l %d4,62(%a5)
	move.l 54(%a5),%d0
	add.l #512,%d0
	move.l %d0,66(%a5)
	move.l 58(%sp),58(%a5)
	move.l %a2,-(%sp)
	move.l 104(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask
	lea (24,%sp),%sp
	jra .L1976
.L1928:
	move.l 88(%sp),%a0
	move.b (%a0),%d0
	jra .L1927
.L1969:
	move.l 88(%sp),%a0
	tst.l 2(%a0)
	jne .L1924
	move.l 88(%sp),%a0
	move.l 6(%a0),%a1
	moveq #4,%d1
	move.l %d1,70(%sp)
	lea (70,%sp),%a0
	move.l 70(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1934
.L1924:
	move.l 58(%a5),26(%sp)
	moveq #1,%d0
	sub.l 26(%sp),%d0
	move.l %d0,46(%sp)
	moveq #1,%d1
	cmp.l 26(%sp),%d1
	jcs .L1925
	move.w 48(%sp),%d0
	ext.l %d0
	lsl.l #2,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),58(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 88(%sp),%a0
	move.l 2(%a0),30(%sp)
	jne .L1928
	jra .L1977
.L1932:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d4
	jra .L1933
.L1917:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1925:
	pea g_anon_b134764aafe064465c6579578ae6381b_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCslx27IpcXU2u_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCslx27IpcXU2u_10amiga_game
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1979:
	clr.l %d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCslx27IpcXU2u_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1989
	move.b %d0,7(%sp)
.L1983:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1981:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1989:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1985
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1984
	move.b #1,361(%a0,%d0.l)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1981
.L1985:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1984:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_9_llvm_2143226206423218491
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491
	.section	.text.f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game, @function
f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game:
	subq.l #8,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a0
.L1991:
	moveq #3,%d0
	cmp.l 28(%sp),%d0
	jcc .L1992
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
	jeq .L2006
.L2001:
	move.l 20(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1996:
.L2006:
	move.l 28(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2007
.L1994:
	clr.l %d0
	move.b 4(%a0),%d0
	lsl.l #8,%d0
	or.b 5(%a0),%d0
	cmp.w #3,%d0
	jne .L2001
	moveq #11,%d0
	cmp.l 28(%sp),%d0
	jcc .L2008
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
	jne .L2001
	clr.l %d0
	move.b 6(%a0),%d0
	lsl.l #8,%d0
	or.b 7(%a0),%d0
	move.l %d0,12(%sp)
	move.w #32,%a1
	add.l %d0,%a1
	cmp.l 28(%sp),%a1
	jhi .L2001
	tst.l 12(%sp)
	jeq .L2002
	lea (32,%a0),%a1
	move.l 12(%sp),%d0
	add.l %a1,%d0
	move.l %d0,8(%sp)
	move.l #-2128831035,%d0
.L2000:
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
	jne .L2000
.L1999:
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
	jne .L2001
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
.L2002:
	move.l #-2128831035,%d0
	jra .L1999
.L2008:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1992:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2007:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game, .-f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491:
	link.w %a5,#-24
	move.l 24(%a5),%d1
.L2010:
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
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	lea (-14,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read
	move.b -14(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #3,%d0
	jeq .L2011
	cmp.b #-1,%d0
	jne .L2012
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -18(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game
	move.l -8(%a5),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L2013
	move.l -12(%a5),%d1
.L2013:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	unlk %a5
	rts
.L2014:
.L2012:
	move.l 8(%a5),%a0
	move.b %d0,2(%a0)
	move.b -13(%a5),3(%a0)
	move.w #2,(%a0)
	unlk %a5
	rts
.L2011:
	move.l 8(%a5),%a0
	clr.w (%a0)
	unlk %a5
	rts
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L2019:
	tst.l 16(%a5)
	jne .L2020
	tst.l 20(%a5)
	jeq .L2020
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0)
	addq.l #4,%sp
.L2020:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (20,%sp),%sp
	cmp.l #65535,%d0
	jhi .L2027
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
.L2024:
.L2042:
	clr.l -(%sp)
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	move.w -6(%a5),-18(%a5)
	lea (20,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L2043
	move.w -4(%a5),%d0
.L2027:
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
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	move.w -12(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L2044
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L2029
	tst.b %d1
	jeq .L2039
	cmp.l -16(%a5),%a0
	jhi .L2033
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
.L2029:
	tst.b %d1
	jne .L2033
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
.L2033:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L2045
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game:
	link.w %a5,#-36
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L2048:
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	move.w -22(%a5),%d2
	move.b -20(%a5),-34(%a5)
	move.b -19(%a5),-33(%a5)
	lea (16,%sp),%sp
	cmp.w #2,%d2
	jeq .L2085
	btst #0,%d2
	jeq .L2086
	move.b -34(%a5),%d0
	or.b -33(%a5),%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L2058
.L2062:
	cmp.w #1,%d2
	seq %d2
	neg.b %d2
	tst.l 16(%a5)
	jne .L2063
	tst.l 20(%a5)
	jeq .L2063
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L2063:
	tst.b %d2
	jne .L2087
.L2057:
	clr.l %d0
.L2055:
	move.l %d0,2(%a2)
	move.l -32(%a5),6(%a2)
	clr.b %d0
.L2065:
	move.b %d0,(%a2)
	move.l -44(%a5),%d2
	move.l -40(%a5),%a2
	unlk %a5
	rts
.L2086:
	tst.l 16(%a5)
	jne .L2057
	tst.l 20(%a5)
	jeq .L2057
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	clr.l %d0
	jra .L2055
.L2087:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L2066
	move.l -4(%a5),-32(%a5)
	move.l %d0,2(%a2)
	move.l -32(%a5),6(%a2)
	clr.b %d0
	jra .L2065
.L2085:
	tst.l 16(%a5)
	jne .L2050
	tst.l 20(%a5)
	jeq .L2050
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L2050:
	cmp.b #-1,-34(%a5)
	jeq .L2088
.L2052:
	move.b -34(%a5),1(%a2)
	move.b -33(%a5),2(%a2)
	moveq #1,%d0
.L2089:
	move.b %d0,(%a2)
	move.l -44(%a5),%d2
	move.l -40(%a5),%a2
	unlk %a5
	rts
.L2058:
	clr.l -(%sp)
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	lea (20,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L2062
	move.b -26(%a5),-34(%a5)
	move.b -25(%a5),-33(%a5)
	tst.l 16(%a5)
	jne .L2052
	tst.l 20(%a5)
	jeq .L2052
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	move.b -34(%a5),1(%a2)
	move.b -33(%a5),2(%a2)
	moveq #1,%d0
	jra .L2089
.L2088:
	move.b -33(%a5),%d2
	and.b #1,%d2
	jeq .L2057
	jra .L2087
.L2066:
	clr.l -32(%a5)
	move.l %d0,2(%a2)
	move.l -32(%a5),6(%a2)
	clr.b %d0
	jra .L2065
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
.L2091:
	move.w 22(%sp),%d1
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jeq .L2093
.L2096:
	clr.b %d0
	movem.l (%sp)+,#28
	rts
.L2102:
	ext.l %d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	cmp.b #7,905(%a1,%d0.l)
	jne .L2096
.L2093:
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l 900(%a1,%d0.l),%d2
	cmp.l 24(%sp),%d2
	jeq .L2097
	tst.l %d2
	sne %d3
	neg.b %d3
	lea (896,%a1),%a0
	clr.l %d1
.L2094:
	cmp.l (%a0),%d2
	seq %d0
	neg.b %d0
	and.b %d3,%d0
	jne .L2102
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d4
	cmp.l %d1,%d4
	jne .L2094
	movem.l (%sp)+,#28
	rts
.L2097:
	moveq #1,%d0
.L2092:
	movem.l (%sp)+,#28
	rts
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred:
	subq.l #4,%sp
	movem.l #14384,-(%sp)
	move.l 32(%sp),%d4
.L2104:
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
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,%a3
.L2105:
	cmp.l %d2,%d4
	jeq .L2108
	tst.l (%a2)
	jne .L2116
.L2108:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2105
.L2117:
	clr.b %d3
.L2107:
.L2103:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L2116:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L2108
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L2103
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2105
	jra .L2117
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed:
	subq.l #4,%sp
	movem.l #15420,-(%sp)
	move.l 40(%sp),%a3
	move.l 44(%sp),%d4
	move.b 51(%sp),%d3
.L2119:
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
	jhi .L2120
	tst.b %d0
	jeq .L2121
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2123:
	cmp.b 12(%a0),%d3
	jeq .L2124
.L2125:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L2123
.L2121:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	clr.l %d2
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,%a5
.L2127:
	cmp.l %d2,%d4
	jeq .L2129
	tst.l (%a2)
	jeq .L2129
	cmp.b #1,12(%a2)
	jeq .L2130
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2129
.L2130:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2129
	cmp.b 35(%sp),%d3
	jeq .L2150
.L2131:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L2118
.L2129:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2127
	clr.b %d0
.L2118:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2124:
	cmp.l 4(%a0),%d5
	jeq .L2125
	moveq #1,%d0
.L2126:
.L2151:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2150:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2131
	cmp.b #7,%d0
	jeq .L2131
	moveq #1,%d0
	jra .L2151
.L2120:
	pea g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2153:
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
	move.w .L2156(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&10
.L2156:
	.word .L2184-.L2156
	.word .L2164-.L2156
	.word .L2163-.L2156
	.word .L2162-.L2156
	.word .L2161-.L2156
	.word .L2160-.L2156
	.word .L2182-.L2156
	.word .L2158-.L2156
	.word .L2157-.L2156
	.word .L2155-.L2156
.L2176:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2158:
	tst.l %a1
	sne %d2
	neg.b %d2
	move.b %d2,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	clr.l %d1
.L2172:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	move.b 8(%sp),%d2
	and.b %d0,%d2
	jne .L2198
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2172
.L2184:
	moveq #1,%d0
.L2165:
.L2152:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2182:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2157:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2160:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2155:
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	eor.b #1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2164:
	tst.l %a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2163:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2199
	tst.b %d0
	jeq .L2184
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2171:
	cmp.l (%a0),%a1
	jeq .L2182
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2171
	moveq #1,%d0
	jra .L2152
.L2162:
	cmp.w #2,(%a2)
	jeq .L2184
	cmp.l 20(%a2),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2161:
	cmp.b #2,59(%a2)
	jeq .L2184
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
.L2198:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2200
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2176
	jhi .L2177
	cmp.b #2,%d1
	jeq .L2152
.L2174:
	move.b %d2,%d0
.L2201:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2177:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2174
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L2200:
	clr.b %d2
	move.b %d2,%d0
	jra .L2201
.L2199:
	pea g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action:
	subq.l #8,%sp
	movem.l #52,-(%sp)
	move.l 24(%sp),%a2
.L2203:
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
.L2204:
	move.l (%a0),%d0
	jeq .L2205
	cmp.l %d1,%d0
	jeq .L2205
	cmp.b #1,12(%a0)
	jeq .L2225
.L2205:
	addq.l #1,%a5
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %a5,%d0
	jne .L2204
.L2215:
	sub.l %a5,%a5
.L2206:
	move.b 2245(%a2),%d1
	cmp.b #7,%d1
	jhi .L2209
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2217
	move.l 24(%a0),%d0
	cmp.l %a5,%d0
	jeq .L2210
	tst.l %d0
	jeq .L2210
.L2217:
	lea (18,%sp),%a0
.L2210:
	move.w #2,(%a0)
	movem.l (%sp)+,#11264
	addq.l #8,%sp
	rts
.L2225:
	move.l %d1,-(%sp)
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2215
	move.w %a5,%a5
	move.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	lsl.l #3,%d0
	sub.l %a5,%d0
	add.l %d0,%d0
	move.l 896(%a2,%d0.l),%a5
	tst.l %a5
	jeq .L2206
	clr.l 14(%sp)
.L2208:
	move.l 14(%sp),%d0
	cmp.l 28(%sp),%d0
	jeq .L2212
	cmp.l (%a3),%a5
	jeq .L2213
.L2212:
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2208
	jra .L2206
.L2213:
	move.l 14(%sp),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	addq.l #1,14(%sp)
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l 14(%sp),%d0
	jne .L2208
	jra .L2206
.L2209:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_32
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d1
.L2227:
	moveq #23,%d0
	cmp.l %d1,%d0
	jcc .L2233
	clr.l %d0
	move.b 22(%a0),%d0
	lsl.l #8,%d0
	or.b 23(%a0),%d0
	clr.l %d2
	move.b 19(%sp),%d2
	lsl.l #2,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2230
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L2230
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
.L2233:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2230:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a2
	move.l 20(%sp),%a0
	move.l 24(%sp),%d1
.L2235:
	moveq #17,%d0
	cmp.l %d1,%d0
	jcc .L2241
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
	jhi .L2238
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2238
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
.L2241:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2238:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining:
	subq.l #8,%sp
	movem.l #15924,-(%sp)
	move.l %a0,%a3
	move.l 44(%sp),%a5
	move.l 48(%sp),%d4
.L2243:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2244
	move.b 1(%a5),%d3
	jne .L2254
	clr.b %d0
.L2245:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2254:
	clr.l %d6
	move.b %d3,%d6
	clr.l %d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb,%a2
.L2247:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2249
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2247
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2249:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2244:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2256:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2257
	move.b 501(%a0),%d3
	clr.l %d0
	move.b %d3,%d0
	move.l %d0,-(%sp)
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -6(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	cmp.w #-1,-12(%a5)
	jeq .L2264
	move.b -8(%a5),%d0
.L2260:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2257:
	move.l 8(%a5),%a1
	move.l 554(%a1),%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	lea (-10,%a5),%a0
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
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
.L2264:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2260
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2266:
	clr.l %d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2267
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2268:
	cmp.l %d0,%a1
	jeq .L2279
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2280
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2273
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2273
	cmp.b %d2,%d4
	jeq .L2281
.L2274:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2268
.L2267:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2281:
	clr.l %d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2274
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
.L2280:
	clr.w %d2
	clr.w %d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2273:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2279:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L2283:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2289
	clr.l %d1
	move.b 30(%a0),%d1
	lsl.l #8,%d1
	or.b 31(%a0),%d1
	clr.l %d2
	move.b 19(%sp),%d2
	add.l %d2,%d2
	add.l %d2,%d1
	cmp.l %d0,%d1
	jhi .L2286
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2286
	clr.l %d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2289:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2286:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2291:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2292
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2292
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2292:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2297:
	move.l 12(%sp),-(%sp)
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word,%a2
	jsr (%a2)
	move.w %d0,%d2
	move.l 16(%sp),-(%sp)
	jsr (%a2)
	move.w %d2,%d1
	add.w #-2048,%d1
	addq.l #8,%sp
	cmp.w #-4097,%d1
	jhi .L2298
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2299:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2300
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2301:
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2300:
	move.w %d0,%d1
	lsl.w #4,%d1
	clr.l %d0
	bfins %d2,%d0{#0:#16}
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2298:
	lsl.w #4,%d2
	jra .L2299
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.w 14(%sp),%a1
.L2305:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2313
	move.b %d0,%d2
	addq.b #1,%d2
.L2309:
	add.b %d1,%d0
	and.l #31,%d0
	move.w %a1,2260(%a0,%d0.l*2)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	rts
.L2313:
	cmp.b #31,%d1
	jhi .L2314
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
.L2314:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object:
	lea (-16,%sp),%sp
	movem.l #16128,-(%sp)
	move.l 44(%sp),%a1
	move.l 48(%sp),%a0
	move.l 52(%sp),%d2
.L2316:
	moveq #27,%d0
	cmp.l %d2,%d0
	jcc .L2322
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
	jhi .L2319
	sub.l %d0,%d2
	moveq #25,%d1
	cmp.l %d2,%d1
	jcc .L2319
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
.L2322:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2319:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.l 16(%sp),%d0
.L2324:
	moveq #29,%d1
	cmp.l %d0,%d1
	jcc .L2330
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
	jhi .L2327
	sub.l %d1,%d0
	moveq #5,%d2
	cmp.l %d0,%d2
	jcc .L2327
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
.L2330:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2327:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
	move.b 15(%sp),%d1
.L2332:
	cmp.b #7,%d1
	jhi .L2333
	and.l #255,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2331
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2331
	cmp.b #3,%d1
	jeq .L2340
.L2335:
.L2331:
	moveq #1,%d0
	rts
.L2340:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
.L2333:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2342:
	move.b 2250(%a2),%d4
	clr.l %d2
	move.b %d4,%d2
	jeq .L2343
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard,%a4
.L2346:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	clr.l %d0
.L2347:
	cmp.l (%a0),%d1
	jne .L2359
	tst.b %d6
	jne .L2383
.L2359:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2347
.L2360:
	cmp.l %d2,%d3
	jeq .L2343
.L2380:
.L2345:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2346
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2383:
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
	jne .L2380
.L2343:
	moveq #3,%d6
	cmp.l 2328(%a2),%d6
	jcc .L2348
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2341
	and.l #255,%d3
	move.l %a2,%d5
	add.l #672,%d5
	lsl.l #4,%d2
	add.l %d5,%d2
	lea (16,%a2),%a2
	clr.l %d0
.L2351:
	tst.b %d4
	jne .L2384
	clr.b %d1
.L2352:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2385
	cmp.w #2,(%a2)
	jeq .L2386
	moveq #1,%d1
.L2357:
	cmp.b 72(%a2),%d1
	jeq .L2358
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2358:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2351
.L2341:
	movem.l (%sp)+,#7420
	rts
.L2384:
	move.l %d5,%a0
.L2353:
	btst #0,14(%a0)
	jeq .L2355
	clr.l %d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2387
.L2355:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2353
	clr.b %d1
	jra .L2352
.L2386:
	cmp.b #2,59(%a2)
	jeq .L2357
	move.b 58(%a2),%d1
	jra .L2357
.L2387:
	moveq #2,%d1
	jra .L2352
.L2385:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2348:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a1
	move.l 16(%sp),%d1
	move.l 20(%sp),%d0
.L2389:
	cmp.l %d0,%d1
	jls .L2390
	move.l %d0,%d2
	addq.l #1,%d2
	cmp.l %d1,%d2
	jcc .L2390
	move.b (%a1,%d0.l),%d3
	move.w %d3,%a0
	move.b (%a1,%d2.l),%d2
	move.l %d0,%d3
	addq.l #2,%d3
	cmp.l %d1,%d3
	jcc .L2390
	addq.l #3,%d0
	cmp.l %d1,%d0
	jcc .L2390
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
.L2390:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on:
	lea (-32,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 86(%sp),72(%sp)
	move.w 90(%sp),74(%sp)
.L2395:
	move.l 80(%sp),%a0
	move.b 32(%a0),67(%sp)
	move.l 4(%a0),%d6
	tst.b 67(%sp)
	jne .L2396
	tst.l %d6
	jeq .L2424
	move.l 80(%sp),%a0
	move.l (%a0),%a2
.L2408:
	move.l 80(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2410
.L2413:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2409:
.L2396:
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
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,%a5
.L2399:
	move.b 66(%sp),%d3
	addq.b #1,66(%sp)
	cmp.l %a0,%d6
	jls .L2400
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
	jne .L2425
.L2401:
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2399
.L2426:
.L2407:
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
	jeq .L2408
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2425:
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
.L2403:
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
	jeq .L2404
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
	jle .L2405
	cmp.l %a6,%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2404:
	addq.l #4,%d4
	cmp.l %a4,%d3
	jne .L2403
	move.l %d7,%a6
	move.l 68(%sp),%a4
	move.l 50(%sp),%a0
	add.l %a4,%a0
	move.b 67(%sp),%d2
	cmp.b 66(%sp),%d2
	jne .L2399
	jra .L2426
.L2405:
	cmp.l %a6,%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 54(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2404
.L2410:
	move.l 80(%sp),%a1
	move.l 24(%a1),%a3
	clr.l %d2
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,%a4
	lea f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near,%a5
	move.w 72(%sp),%d7
	move.w 74(%sp),%a6
.L2411:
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
	jne .L2427
.L2412:
	addq.l #1,%d2
	addq.l #8,%a3
	cmp.l %d5,%d2
	jeq .L2413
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
	jeq .L2412
.L2427:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2400:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2424:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_16
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest:
	lea (-32,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 84(%sp),%a0
	move.l 96(%sp),%a1
	move.w 90(%sp),56(%sp)
	move.w 94(%sp),58(%sp)
.L2429:
	move.l 28(%a0),46(%sp)
	jeq .L2438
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
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,%a3
.L2431:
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
	jsr f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along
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
	jeq .L2432
	cmp.l 60(%sp),%d2
	jeq .L2453
	jls .L2437
.L2432:
	tst.w 44(%sp)
	jeq .L2441
	cmp.l 50(%sp),%d2
	jeq .L2454
	jcc .L2437
.L2441:
	move.l %d2,50(%sp)
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
.L2435:
.L2437:
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2431
.L2455:
	move.l 80(%sp),%a1
	move.l 50(%sp),2(%a1)
	move.l 64(%sp),6(%a1)
	move.w 70(%sp),10(%a1)
	move.w 68(%sp),12(%a1)
.L2430:
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
.L2453:
	cmp.l 72(%sp),%d6
	jhi .L2432
	addq.l #1,%d6
	addq.l #8,%a2
	cmp.l 46(%sp),%d6
	jne .L2431
	jra .L2455
.L2454:
	cmp.l 64(%sp),%d6
	jcc .L2437
	move.l %d6,64(%sp)
	move.w %d1,70(%sp)
	move.w %d0,68(%sp)
	move.w #1,44(%sp)
	jra .L2437
.L2438:
	clr.w 44(%sp)
	move.l 80(%sp),%a0
	move.w 44(%sp),(%a0)
	movem.l (%sp)+,#31996
	lea (32,%sp),%sp
	rts
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free:
	lea (-212,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 266(%sp),82(%sp)
	move.w 270(%sp),84(%sp)
	move.w 274(%sp),86(%sp)
	move.w 278(%sp),88(%sp)
.L2457:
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
	jlt .L2525
	move.l 66(%sp),%d1
.L2458:
	tst.l 70(%sp)
	jlt .L2526
	move.l 70(%sp),%d0
.L2459:
	move.l %d1,%d7
	cmp.l %d1,%d0
	jls .L2460
	move.l %d0,%d7
.L2460:
	moveq #3,%d1
	cmp.l %d7,%d1
	jcs .L2461
.L2488:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2461:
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
	jeq .L2502
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2464
	move.w %d5,%d0
.L2464:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,58(%sp)
	cmp.w %d3,%d5
	jle .L2465
	move.w %d5,%d3
.L2465:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,92(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2466
	move.w %d4,%d0
.L2466:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,100(%sp)
	cmp.w %d2,%d4
	jle .L2467
	move.w %d4,%d2
.L2467:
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
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,%a3
	move.l %d7,124(%sp)
	move.l %a6,%a5
	move.l %a2,%a6
.L2468:
	addq.b #1,90(%sp)
	cmp.l %a0,%a6
	jls .L2469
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
	jne .L2527
.L2470:
	move.l 62(%sp),%a0
	add.l 54(%sp),%a0
	move.b 91(%sp),%d4
	cmp.b 90(%sp),%d4
	jne .L2468
	move.l 124(%sp),%d7
	moveq #32,%d0
	cmp.l 96(%sp),%d0
	jcs .L2493
	moveq #1,%d1
	cmp.l 96(%sp),%d1
	jcc .L2488
.L2463:
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
.L2489:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2490:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2496
.L2462:
.L2494:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2496
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2494
.L2496:
	cmp.l %d3,%d1
	jne .L2489
	move.l 128(%sp),%d2
	clr.l %d3
	move.w 98(%sp),%d3
	lsl.l #2,%d3
	add.l %a4,%d3
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on,%a3
	move.l 66(%sp),%a6
	move.l 70(%sp),%d5
	move.l 260(%sp),%d6
	move.w 82(%sp),%a4
	move.w 84(%sp),%a5
.L2491:
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jgt .L2528
.L2492:
	addq.l #4,%a2
	cmp.l %d3,%a2
	jeq .L2488
	move.l %d2,%d0
	move.l (%a2),%d2
	move.l %d2,%d1
	sub.l %d0,%d1
	muls.l %d7,%d1
	cmp.l #65536,%d1
	jle .L2492
	jra .L2528
.L2526:
	move.l 78(%sp),%d0
	sub.l %a0,%d0
	jra .L2459
.L2525:
	move.l 74(%sp),%d1
	sub.l %a1,%d1
	jra .L2458
.L2502:
	moveq #2,%d0
	move.l %d0,96(%sp)
	lea (132,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 96(%sp),%d3
	jra .L2489
.L2527:
	move.w %d0,%d5
	bfextu %d0{#0:#16},%d2
	move.l 62(%sp),%d4
	sub.l %a2,%a2
.L2472:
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
	jle .L2474
	move.w %d3,%d0
.L2474:
	move.w %d0,%a0
	cmp.l 58(%sp),%a0
	jlt .L2473
	move.w %d2,%d0
	cmp.w %d2,%d3
	jge .L2475
	move.w %d3,%d0
.L2475:
	move.w %d0,%a0
	cmp.l 92(%sp),%a0
	jgt .L2473
	move.w %d5,%d0
	cmp.w %d5,%d6
	jle .L2476
	move.w %d6,%d0
.L2476:
	move.w %d0,%a0
	cmp.l 100(%sp),%a0
	jlt .L2473
	move.w %d5,%d0
	cmp.w %d5,%d6
	jge .L2477
	move.w %d6,%d0
.L2477:
	move.w %d0,%a0
	cmp.l 116(%sp),%a0
	jgt .L2473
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
	jeq .L2478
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
	jlt .L2529
	move.l %d1,%a1
	sub.l 108(%sp),%a1
	tst.l %a1
	jlt .L2478
	cmp.l 46(%sp),%a1
	jgt .L2478
	move.l 70(%sp),%d0
	muls.l 104(%sp),%d0
	move.l 66(%sp),%d1
	muls.l 120(%sp),%d1
	sub.l %d1,%d0
.L2497:
	tst.l %d0
	jlt .L2478
	cmp.l 46(%sp),%d0
	jhi .L2478
	cmp.l #65535,46(%sp)
	jhi .L2530
.L2484:
	moveq #31,%d0
	cmp.l 96(%sp),%d0
	jcs .L2486
	move.l %a1,%d0
	moveq #14,%d1
	lsl.l %d1,%d0
	divu.l 46(%sp),%d0
	move.w 98(%sp),%a1
	move.l %d0,128(%sp,%a1.l*4)
.L2486:
	addq.l #1,96(%sp)
.L2478:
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
	jsr f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2531
.L2473:
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2472
	jra .L2470
.L2531:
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
	jsr f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along
	lea (24,%sp),%sp
	moveq #31,%d1
	cmp.l 96(%sp),%d1
	jcs .L2483
	move.w 98(%sp),%a0
	move.l %d0,128(%sp,%a0.l*4)
.L2483:
	addq.l #1,96(%sp)
	addq.l #4,%d4
	cmp.l %d7,%a2
	jne .L2472
	jra .L2470
.L2528:
	add.l %d2,%d0
	move.l %d0,%d0
	jpl .L2532
	addq.l #1,%d0
.L2532:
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
	jne .L2492
.L2493:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (212,%sp),%sp
	rts
.L2529:
	move.l %d0,%a1
	sub.l %d1,%a1
	sub.l 112(%sp),%a0
	move.l %a0,46(%sp)
	tst.l %a1
	jlt .L2478
	cmp.l %a1,%a0
	jlt .L2478
	move.l 66(%sp),%d0
	muls.l 120(%sp),%d0
	move.l 70(%sp),%d1
	muls.l 104(%sp),%d1
	sub.l %d1,%d0
	jra .L2497
.L2530:
	move.l 46(%sp),%d1
	move.l %a1,%d0
.L2485:
	lsr.l #1,%d0
	move.l %d1,%a0
	lsr.l #1,%d1
	cmp.l #131071,%a0
	jhi .L2485
	move.l %d1,46(%sp)
	move.l %d0,%a1
	jra .L2484
.L2469:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next:
	subq.l #8,%sp
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%a0
	move.l 28(%sp),%a1
.L2534:
	move.l (%a0),(%a2)
	move.w 4(%a0),4(%a2)
	clr.w (%a0)
	move.w (%a2),%d0
	btst #0,%d0
	jne .L2533
	move.b 18(%a0),%d0
	cmp.b #-1,%d0
	jeq .L2548
	move.b 19(%a0),11(%sp)
	clr.l %d1
	move.b %d0,%d1
	cmp.b 11(%sp),%d0
	jne .L2549
	st %d0
.L2539:
	move.b %d0,18(%a0)
	lsl.l #2,%d1
	add.l 8(%a1),%d1
	move.l %d1,-(%sp)
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d1
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	move.w #1,(%a2)
.L2541:
.L2535:
.L2533:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2548:
	move.w 6(%a0),%d0
	move.l 8(%a0),%d1
	clr.w 6(%a0)
	btst #0,%d0
	jeq .L2550
	move.w #1,(%a2)
	move.l %d1,2(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2549:
	move.l %d1,%d0
	muls.l 12(%a1),%d0
	move.l %d0,12(%sp)
	clr.l %d0
	move.b 11(%sp),%d0
	add.l 16(%a1),%d0
	add.l 12(%sp),%d0
	cmp.l 4(%a1),%d0
	jcc .L2542
	move.l (%a1),%a3
	move.b (%a3,%d0.l),%d0
	move.b %d0,18(%a0)
	lsl.l #2,%d1
	add.l 8(%a1),%d1
	move.l %d1,-(%sp)
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d1
	move.w %d1,2(%a2)
	move.w %d0,4(%a2)
	move.w #1,(%a2)
	jra .L2533
.L2550:
	move.l 12(%a0),(%a2)
	move.w 16(%a0),4(%a2)
	clr.w 12(%a0)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2542:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_14_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new:
	movem.l #16160,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%a1
	move.l 40(%sp),%d2
.L2552:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2559
	move.b (%a1),%d3
	add.b 1(%a1),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2559
	tst.b %d3
	jeq .L2558
	clr.b %d1
	move.w #4,%a0
.L2556:
	cmp.l %a0,%d2
	jls .L2557
	addq.b #1,%d1
	clr.l %d0
	move.b (%a1,%a0.l),%d0
	lsl.l #2,%d0
	lea 2(%a0,%d0.l),%a0
	cmp.b %d3,%d1
	jne .L2556
.L2555:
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
.L2558:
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
.L2559:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_12_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2557:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_13_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor:
	movem.l #15872,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a0
	move.l 32(%sp),%d1
.L2563:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2569
	clr.l %d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	clr.l %d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2566
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2566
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
.L2569:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2566:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
	move.w 18(%a5),%d0
.L2571:
	bfextu %d0{#16:#8},%d1
	move.l %d1,%a0
	clr.l %d1
	move.b %d0,%d1
	bftst %d0{#16:#8}
	jeq .L2572
	move.w %a0,%d0
	cmp.b #2,%d0
	jeq .L2573
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	move.w %d0,%d1
	move.w #-1,%a0
.L2575:
	clr.l %d0
	bfins %d1,%d0{#0:#16}
	move.l %a0,%d1
	bfins %d1,%d0{#16:#8}
	unlk %a5
	rts
.L2573:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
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
.L2572:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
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
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a2
	move.l 16(%sp),%a0
	move.l 20(%sp),%a1
.L2580:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2588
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
	jhi .L2583
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2583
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
	jhi .L2585
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2585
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
.L2588:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2585:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2583:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room:
	movem.l #15872,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a0
	move.l 32(%sp),%d1
.L2590:
	moveq #25,%d0
	cmp.l %d1,%d0
	jcc .L2596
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
	jhi .L2593
	sub.l %d0,%d1
	moveq #13,%d2
	cmp.l %d1,%d2
	jcc .L2593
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
.L2596:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2593:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at:
	link.w %a5,#-20
	movem.l #14384,-(%sp)
	move.l 12(%a5),%d2
	move.l 20(%a5),%a2
.L2598:
	clr.l %d0
	move.b 19(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -4(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %d2,%d0
	jcc .L2599
	move.l 8(%a5),%a3
	move.b (%a3,%d0.l),%d4
	jeq .L2617
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a1
	sub.l %d0,%a1
	add.l 8(%a5),%d0
	move.l %d0,-18(%a5)
	clr.l %d2
	sub.l %a0,%a0
	move.w %a2,%a2
.L2604:
	cmp.l %a1,%d2
	jcc .L2603
	moveq #1,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2603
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
	jcc .L2603
	moveq #3,%d0
	or.l %d2,%d0
	cmp.l %a1,%d0
	jcc .L2603
	cmp.l %d1,%a2
	jle .L2606
	addq.l #1,%a0
	addq.l #4,%d2
	cmp.l %d4,%a0
	jne .L2604
	lsl.l #2,%d4
	subq.l #2,%d4
	cmp.l %a1,%d4
	jcc .L2603
	moveq #1,%d1
	or.l %d4,%d1
	cmp.l %a1,%d1
	jcc .L2603
	move.l -18(%a5),%a0
	clr.w %d0
	move.b (%a0,%d4.l),%d0
	lsl.w #8,%d0
	move.b (%a0,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2597:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2617:
	move.l #256,%d0
.L2600:
	movem.l -40(%a5),#3100
	unlk %a5
	rts
.L2606:
	move.l -18(%a5),%a3
	move.b (%a3,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a3,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l %a0
	jeq .L2597
	move.l %d2,%d3
	subq.l #4,%d3
	cmp.l %a1,%d3
	jcc .L2603
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a1,%d4
	jcc .L2603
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
	jcc .L2603
	moveq #1,%d4
	or.l %d2,%d4
	cmp.l %a1,%d4
	jcc .L2603
	cmp.l %d1,%d3
	jge .L2597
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
.L2603:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2599:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers:
	link.w %a5,#-44
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-44(%a5)
	move.b 15(%a5),%d1
	move.w 18(%a5),-32(%a5)
	move.w 22(%a5),-28(%a5)
.L2619:
	cmp.b #7,%d1
	jhi .L2630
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
	jeq .L2636
.L2630:
	clr.w %d1
.L2620:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2636:
	move.l 2324(%a2),-22(%a5)
	move.l 2328(%a2),-40(%a5)
	move.l %a0,-(%sp)
	move.l -40(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.l -36(%a5),%a2
	move.w 62(%a2),-18(%a5)
	move.w -18(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -40(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	clr.l %d1
	move.b -3(%a5),%d1
	muls.l %d0,%d1
	lea (32,%sp),%sp
	tst.l %d1
	jlt .L2637
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jlt .L2638
.L2622:
	asr.l #4,%d0
	move.l %d0,-40(%a5)
	move.l -36(%a5),%a2
	move.w 60(%a2),%a2
	move.l %a2,-36(%a5)
	move.w -18(%a5),%a0
	move.w -32(%a5),%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L2623
	tst.w -32(%a5)
	jlt .L2631
	cmp.w #-2047,-28(%a5)
	jge .L2625
	move.l #-32768,%d0
	sub.l %a0,%d0
	move.l %d0,-28(%a5)
	move.l #32767,%d1
	sub.l %a2,%d1
	move.l #-32768,%d0
.L2626:
	add.l %d1,%d1
	cmp.l %a1,%d1
	jgt .L2633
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
.L2640:
	move.l -44(%a5),%a2
	move.w %d1,(%a2)
	move.l %a1,2(%a2)
	move.l %a2,%d0
	move.l -52(%a5),%d2
	move.l -48(%a5),%a2
	unlk %a5
	rts
.L2623:
	move.w -32(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-32(%a5)
.L2624:
	cmp.w #-2047,-28(%a5)
	jlt .L2632
.L2639:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
.L2627:
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l -32(%a5),%d1
	sub.l -36(%a5),%d1
	jpl .L2626
	move.l -36(%a5),%d1
	sub.l -32(%a5),%d1
	jra .L2626
.L2638:
	moveq #15,%d1
	add.l %d1,%d0
	jra .L2622
.L2637:
	moveq #15,%d2
	add.l %d2,%d1
	asr.l #4,%d1
	move.l %d1,%a1
	clr.l %d1
	move.b -2(%a5),%d1
	muls.l %d1,%d0
	tst.l %d0
	jge .L2622
	jra .L2638
.L2632:
	move.l #-32768,%d0
	jra .L2627
.L2631:
	move.l #-32768,-32(%a5)
	cmp.w #-2047,-28(%a5)
	jlt .L2632
	jra .L2639
.L2633:
	clr.w %d1
	move.l %a1,%d2
	asr.l #4,%d2
	move.l -40(%a5),%d0
	asr.l #4,%d0
	muls.l %d0,%d2
	move.l %d2,%a1
	jra .L2640
.L2625:
	move.w -28(%a5),%d0
	lsl.w #4,%d0
	ext.l %d0
	move.l %d0,%d1
	sub.l %a0,%d1
	move.l %d1,-28(%a5)
	move.l #32767,%d1
	sub.l -36(%a5),%d1
	jra .L2626
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-52
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2642:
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
.L2643:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2709
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2648:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2686
	cmp.b #-1,%d0
	jeq .L2686
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2712
.L2646:
.L2686:
.L2647:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2648
.L2709:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2713
.L2649:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2714
	tst.b %d1
	jeq .L2660
	lea (1744,%a4),%a0
	and.l #255,%d1
	add.l %a0,%d1
	clr.b %d0
.L2658:
	addq.l #1,%a0
	cmp.b #31,%d0
	jhi .L2659
	and.l #255,%d0
	move.b -1(%a0),188(%a3,%d0.l)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2659:
	cmp.l %d1,%a0
	jne .L2658
.L2660:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2715
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2661:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2662:
	cmp.l %a0,%a1
	jeq .L2716
.L2666:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2717
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2666
.L2716:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2718
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2719
	tst.b %d3
	jne .L2720
.L2671:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2685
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
.L2717:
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
	jra .L2662
.L2685:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -92(%a5),#23804
	unlk %a5
	rts
.L2718:
	move.b -41(%a5),%d0
	btst #0,%d0
	jeq .L2721
.L2683:
	move.b #1,-41(%a5)
	jra .L2671
.L2713:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2649
	clr.l %d2
	move.b -2(%a5),%d2
	and.l #255,%d1
	add.l %d2,%d1
	lea 72(%a3,%d2.l),%a1
	lea 608(%a4,%d2.l),%a0
	moveq #64,%d0
	cmp.l %d2,%d0
	jhi .L2722
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
.L2653:
	cmp.l %a0,%a2
	jeq .L2723
	move.b (%a0),%d0
	addq.l #1,%a0
	btst #0,%d0
	jeq .L2724
	st %d0
.L2664:
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2653
	jra .L2649
.L2712:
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
	jhi .L2725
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
	jra .L2643
.L2721:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2676:
	tst.l (%a2)
	jne .L2726
.L2677:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2676
.L2727:
	clr.b -41(%a5)
	jra .L2671
.L2726:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2683
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2676
	jra .L2727
.L2720:
	lea (2196,%a4),%a2
	clr.l %d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2674:
	addq.l #1,%a2
	clr.l %d0
	move.b -1(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	cmp.b #15,%d2
	jhi .L2675
	and.l #255,%d2
	move.w -30(%a5),150(%a3,%d2.l*2)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2675:
	cmp.l %a2,%d3
	jne .L2674
	jra .L2671
.L2724:
	move.b 1071(%a0),%d0
	move.b %d0,(%a1)
	addq.l #1,%a1
	move.l %d2,%d0
	add.l %a0,%d0
	cmp.l %d1,%d0
	jcs .L2653
	jra .L2649
.L2725:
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
	jra .L2643
.L2722:
	moveq #64,%d2
	lea 608(%a4,%d2.l),%a2
	move.l #-608,%d2
	sub.l %a4,%d2
	jra .L2653
.L2714:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2723:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_13_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2719:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2715:
	pea g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find:
	link.w %a5,#-20
	move.l %d2,-(%sp)
	move.l 8(%a5),-18(%a5)
	move.w 14(%a5),%d2
.L2729:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2730
	cmp.w #2,%d0
	jeq .L2731
	tst.w %d0
	jne .L2732
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2746
.L2732:
	clr.b %d0
.L2739:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2731:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2732
	cmp.b #-1,%d0
	jeq .L2732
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
.L2730:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
.L2746:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -18(%a5),%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -2(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d2,%d0
	jhi .L2732
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2732
	clr.l %d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2747
	move.l -18(%a5),%a0
	move.b 608(%a0,%d0.l),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2747:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2749:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2750
	tst.b %d0
	jne .L2945
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2755
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2752:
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
	jhi .L2847
.L2947:
	tst.b %d1
	jeq .L2847
	move.l #67174399,%d0
.L2748:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2750:
	cmp.w #179,-84(%a5)
	jgt .L2844
	tst.b %d0
	jne .L2844
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2755
	tst.b -118(%a5)
	jne .L2844
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2844
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2946
	move.w #-1,-100(%a5)
.L2786:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2809
	btst #0,502(%a2)
	jeq .L2942
.L2809:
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	btst #0,-71(%a5)
	jeq .L2942
	move.w -100(%a5),%d2
	bfextu %d2{#16:#8},%d0
	bftst %d2{#16:#8}
	jeq .L2811
	cmp.b #2,%d0
	jhi .L2812
	clr.l %d0
	move.w %d2,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2945:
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
	jls .L2947
.L2847:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2848
	tst.b %d0
	jeq .L2848
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2844:
	moveq #0,%d0
	not.w %d0
.L2753:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2848:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2849
	tst.b %d0
	jeq .L2849
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2849:
	tst.b -116(%a5)
	jeq .L2760
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2844
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2821
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2948
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2760:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2762
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2949
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2946:
	move.l 2324(%a2),-114(%a5)
	move.l 2328(%a2),-106(%a5)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -106(%a5),-(%sp)
	move.l -114(%a5),-(%sp)
	pea -66(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -54(%a5),%d1
	move.b %d1,%d2
	add.b -53(%a5),%d2
	move.b %d2,-98(%a5)
	lea (16,%sp),%sp
	cmp.b %d1,%d2
	jls .L2846
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,%a1
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2788
	moveq #64,%d1
.L2788:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (608,%a2),%a2
	move.l %a2,-92(%a5)
.L2789:
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
.L2790:
	cmp.l -88(%a5),%d0
	jeq .L2950
	move.l %d0,%d1
	addq.l #1,%d1
	btst #0,(%a0)
	jeq .L2951
	addq.l #1,%a0
	cmp.l %a1,%d1
	jeq .L2787
	move.l %d1,%d0
	jra .L2790
.L2811:
	move.l -70(%a5),-114(%a5)
	move.w -100(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -110(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -52(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -38(%a5),%d0
	muls.w -36(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -114(%a5),%d0
	jge .L2812
.L2942:
	clr.l %d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2846:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2787:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2794
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2786
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2796:
.L2797:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2798
	cmp.b -118(%a5),%d0
	jne .L2797
	jra .L2786
.L2762:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2766
	tst.b %d0
	jeq .L2766
	clr.l %d1
.L2764:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	clr.l %d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2755
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2813
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2951:
	move.l %d1,-122(%a5)
	moveq #0,%d2
	not.b %d2
	and.l %d0,%d2
	move.l %d2,-88(%a5)
	move.l %d2,-(%sp)
	move.l -106(%a5),-(%sp)
	move.l -114(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -12(%a5),%d1
	move.w -16(%a5),%d0
	move.w %d1,%a0
	add.w %d0,%a0
	lea (16,%sp),%sp
	move.w -96(%a5),%d2
	cmp.w %a0,%d2
	jge .L2805
	cmp.w %d2,%d0
	jgt .L2805
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2805
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2805
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2805
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2805:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2807
	move.b -119(%a5),%d0
.L2807:
	and.l #255,%d0
	move.l %d0,%a1
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2808
	moveq #64,%d1
.L2808:
	cmp.l -122(%a5),%a1
	jeq .L2787
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l -92(%a5),%a0
	add.l %d0,%a0
	move.l %d1,-88(%a5)
	jra .L2790
.L2798:
	cmp.b #7,-116(%a5)
	jhi .L2799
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
	jle .L2952
.L2803:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2804
	move.b -118(%a5),%d0
.L2804:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2797
	jra .L2786
.L2952:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a0,-(%sp)
	move.l -110(%a5),-(%sp)
	lea (-78,%a5),%a0
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	tst.w -78(%a5)
	jeq .L2803
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2803
.L2812:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2949:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2953
	moveq #24,%d0
	lsl.l %d0,%d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2954:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2821:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2766:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2850
	tst.b %d0
	jeq .L2850
	moveq #1,%d1
	jra .L2764
.L2813:
	move.l #256,%d0
	move.l 8(%a5),%a2
	or.b 188(%a2,%a0.l),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2953:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2748
	moveq #24,%d2
	lsl.l %d2,%d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2954
.L2948:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2824
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2825
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2826
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2827
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2850:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2851
	tst.b %d0
	jeq .L2851
	moveq #2,%d1
	jra .L2764
.L2824:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2851:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2852
	tst.b %d0
	jeq .L2852
	moveq #3,%d1
	jra .L2764
.L2825:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2852:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2853
	tst.b %d0
	jeq .L2853
	moveq #4,%d1
	jra .L2764
.L2826:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2853:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2854
	tst.b %d0
	jeq .L2854
	moveq #5,%d1
	jra .L2764
.L2827:
	move.l #393215,%d0
.L2756:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2854:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2855
	tst.b %d0
	jeq .L2855
	moveq #6,%d1
	jra .L2764
.L2855:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2856
	tst.b %d0
	jeq .L2856
	moveq #7,%d1
	jra .L2764
.L2856:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2857
	tst.b %d0
	jeq .L2857
	moveq #8,%d1
	jra .L2764
.L2857:
	tst.b -106(%a5)
	jeq .L2858
	tst.b %d0
	jeq .L2858
	moveq #9,%d1
	jra .L2764
.L2858:
	tst.b -118(%a5)
	jeq .L2859
	tst.b %d0
	jeq .L2859
	moveq #10,%d1
	jra .L2764
.L2859:
	tst.b -116(%a5)
	jeq .L2860
	tst.b %d0
	jeq .L2860
	moveq #11,%d1
	jra .L2764
.L2860:
	tst.b -114(%a5)
	jeq .L2861
	tst.b %d0
	jeq .L2861
	moveq #12,%d1
	jra .L2764
.L2861:
	tst.b -102(%a5)
	jeq .L2862
	tst.b %d0
	jeq .L2862
	moveq #13,%d1
	jra .L2764
.L2862:
	tst.b -96(%a5)
	jeq .L2863
	tst.b %d0
	jeq .L2863
	moveq #14,%d1
	jra .L2764
.L2863:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2864
	tst.b %d0
	jeq .L2864
	moveq #15,%d1
	jra .L2764
.L2864:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2794:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2950:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2799:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2755:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2956:
	move.l 12(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2957
	cmp.b #10,%d0
	jeq .L2957
.L2958:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2959
	move.l 12(%a5),%a0
	cmp.b #1,361(%a2,%a0.l)
	jeq .L2960
	clr.l %d0
.L2961:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2957:
	btst #0,-2(%a5)
	jeq .L2958
	move.l -16(%a5),%d1
	jra .L2958
.L2960:
	move.w 14(%a5),%a0
	move.l %a0,%d0
	lsl.l #2,%d0
	move.l 104(%a2,%d0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2959:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2971:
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
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2984
	clr.w %d0
.L2972:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2984:
	move.l -36(%a5),-44(%a5)
	move.l 8(%a5),%a0
	move.b 100(%a0),-39(%a5)
	move.l -44(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -16(%a5)
	lea f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part,%a4
	jsr (%a4)
	lea (16,%sp),%sp
	move.b -39(%a5),%d0
	cmp.b -3(%a5),%d0
	jeq .L2976
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2974
	clr.l %d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2975
.L2976:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2979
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
.L2977:
	cmp.b -21(%a5),%d5
	jne .L2978
	cmp.b -20(%a5),%d4
	jne .L2978
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2985
.L2978:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2976
.L2975:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2977
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2975
	jra .L2976
.L2985:
	move.l -52(%a5),-44(%a5)
	jra .L2976
.L2979:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2974:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491
	.section	.text.f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2987:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2989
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
	jcc .L2989
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2989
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
	jcc .L2989
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2989
	clr.l %d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2993
	cmp.l %a1,%d1
	jcs .L2993
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2989:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2993:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2997:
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
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,%d2
	tst.b %d3
	jeq .L2998
	clr.l %d4
	move.b %d3,%d4
.L3002:
	tst.l %d1
	jne .L3037
.L3004:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L3014:
.L3037:
	move.l %d2,%d0
	add.l %d1,%d0
	move.l %d2,%a0
	sub.l %a1,%a1
.L3000:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L3038
.L3001:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L3004
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L3001
.L3038:
	sub.l %a1,%d1
	add.l %a1,%d2
	subq.l #1,%d4
	jne .L3002
.L3003:
.L2998:
	tst.l %d1
	jne .L3039
	tst.l %d2
	jeq .L3004
	move.w #60,10(%a2)
.L3010:
	move.b %d3,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L3039:
	move.l %d2,%a1
	add.l %d1,%a1
	move.l %d2,%a0
	clr.l %d0
.L3007:
	cmp.b #12,(%a0)
	jeq .L3012
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3007
	move.l %d1,%d0
.L3008:
.L3012:
	tst.l %d2
	jeq .L3004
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
	jls .L3015
	moveq #60,%d0
.L3015:
	move.w %d0,10(%a2)
	jne .L3010
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L3041:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3042
	cmp.w #2,%d0
	jeq .L3043
	tst.w %d0
	jne .L3046
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L3045:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L3044:
	unlk %a5
	rts
.L3043:
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.w -38(%a5),%d0
	lea (16,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	jra .L3044
.L3046:
	moveq #1,%d0
	clr.l %d1
	unlk %a5
	rts
.L3042:
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	clr.w %d0
	swap %d0
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	jra .L3044
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L3050:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L3051
	tst.b -154(%a5)
	jne .L3146
.L3051:
	btst #0,500(%a2)
	jne .L3147
	cmp.w #-1,%d3
	jeq .L3065
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L3079
	cmp.w #2,%d0
	jeq .L3080
	tst.w %d0
	jne .L3081
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3148
.L3082:
	cmp.b #-1,%d2
	jeq .L3089
	and.l #255,%d2
.L3085:
	move.l %d2,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -150(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -150(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L3100
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L3087:
	clr.l %d1
.L3091:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3092
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3092:
	cmp.l %d0,%a0
	jne .L3091
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3093
	lea -84(%a5,%d1.l),%a0
.L3090:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3093:
	tst.l -178(%a5)
	jeq .L3065
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3095:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3096
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3096:
	cmp.l -190(%a5),%d0
	jne .L3095
.L3065:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3147:
	clr.l %d0
	move.b 501(%a2),%d0
	move.l %d0,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -144(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -144(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3149
	lea (-84,%a5),%a0
.L3055:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3075:
	tst.l -178(%a5)
	jeq .L3065
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3077:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3078
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3078:
	cmp.l -190(%a5),%d0
	jne .L3077
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3146:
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
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	move.l 566(%a2),-162(%a5)
	move.l 570(%a2),-158(%a5)
	clr.l %d0
	move.w -138(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3150
	lea (-84,%a5),%a0
.L3052:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3060:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L3061
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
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
.L3061:
	cmp.w -180(%a5),%d3
	jeq .L3065
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3066
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3143
.L3067:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3070
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3070:
	tst.l -178(%a5)
	jeq .L3065
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L3071:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3072
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3072:
	cmp.l -190(%a5),%d0
	jne .L3071
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3149:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d1
.L3073:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L3074
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L3074:
	cmp.l %d0,%a0
	jne .L3073
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L3075
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3075
.L3080:
	moveq #0,%d0
	not.b %d0
	and.l %d3,%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -126(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.b -114(%a5),%d2
	lea (16,%sp),%sp
	jra .L3082
.L3066:
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	clr.l %d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L3070
.L3143:
	move.l %d0,%a0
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
	cmp.l %a0,%d0
	jne .L3068
	jra .L3067
.L3100:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L3093
.L3079:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L3089
	move.b -151(%a5),%d2
	jra .L3082
.L3089:
	clr.l %d2
	jra .L3085
.L3148:
	cmp.b #-1,%d2
	jeq .L3081
	and.l #255,%d2
	move.l #65535,-(%sp)
	move.l %d2,-(%sp)
	clr.l %d0
	move.w -92(%a5),%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L3085
.L3081:
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_24,%a0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_24+5,%d0
	clr.l %d1
	jra .L3091
.L3150:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	clr.l %d2
.L3058:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L3059
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L3059:
	cmp.l %d0,%a0
	jne .L3058
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L3060
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L3060
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a2
	move.b 63(%sp),%d6
	move.w 66(%sp),%a6
.L3152:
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard
	lea (12,%sp),%sp
	move.b %d0,47(%sp)
	move.l 2212(%a2),%d7
	move.l %d7,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a2)
	move.b 2250(%a2),%d3
	jeq .L3153
	and.l #255,%d3
	lea (684,%a2),%a3
	moveq #1,%d2
	clr.l %d4
	lea memmove,%a4
.L3154:
	cmp.b (%a3),%d6
	jeq .L3156
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3157
	pea 16.w
	pea -12(%a3)
	move.w %d4,%d0
	ext.l %d0
	lsl.l #4,%d0
	pea 672(%a2,%d0.l)
	jsr (%a4)
	addq.l #1,%d4
	lea (12,%sp),%sp
.L3156:
	cmp.l %d3,%d2
	jeq .L3174
.L3155:
	addq.l #1,%d2
	lea (16,%a3),%a3
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3154
	pea g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3153:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3171
	moveq #60,%d0
	move.l #672,%d3
.L3162:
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
.L3174:
	move.b %d4,%d3
	move.b %d4,2250(%a2)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a2),-(%sp)
	move.l 2332(%a2),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%d2
	jeq .L3158
.L3171:
	move.l %d0,%a1
	add.l %d1,%a1
	move.l %d0,%a0
	clr.l %d2
.L3159:
	cmp.b #12,(%a0)
	jeq .L3158
	addq.l #1,%a0
	addq.l #1,%d2
	cmp.l %a1,%a0
	jne .L3159
	move.l %d1,%d2
.L3158:
	cmp.b #7,%d3
	jhi .L3160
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
	jls .L3162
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
.L3160:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3157:
	pea g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1244
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3176:
	lea (-336,%a5),%a3
	move.l %a5,-1230(%a5)
	move.l %a3,%a0
.L3177:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1230(%a5),%a0
	jne .L3177
	btst #0,185(%a4)
	jne .L3178
	btst #0,834(%a4)
	jne .L3764
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3186
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #1,%d3
	move.l %d3,-1170(%a5)
	lea (-336,%a5),%a0
	move.w #46,%a1
.L3494:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3530
	move.b 839(%a4),%d0
.L3212:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3182
	tst.b %d1
	jeq .L3219
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3217:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3501
	and.l #255,%d0
	lsl.l #4,%d0
	lea 368(%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1022(%a5)
	move.l 8(%a2),-1018(%a5)
	move.l 12(%a2),-1014(%a5)
.L3218:
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3217
.L3219:
	moveq #24,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3765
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
.L3220:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3220
	move.l %d0,-1126(%a5)
	move.l %a0,-1090(%a5)
	move.l 274(%a4),-1202(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),%d5
	jne .L3221
	move.l -762(%a5),%a6
	moveq #4,%d0
	cmp.l %a6,%d0
	jcc .L3222
	move.l -766(%a5),-1230(%a5)
	move.l -1230(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3766
.L3221:
	move.l -1202(%a5),%a2
	clr.l 4088(%a2)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a3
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
	jhi .L3182
	lea (-964,%a5),%a3
	cmp.b #1,%d0
	jls .L3233
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3234:
	move.l %d5,%a0
	move.l %d4,%d3
.L3235:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3236
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3236
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3239
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3235
.L3239:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3234
	move.l %d7,%d0
	lsl.l #2,%d0
	add.l %a3,%d0
	move.l %d0,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jne .L3241
.L3240:
	lea f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3246:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%a3
	jne .L3246
.L3247:
	move.b 70(%a4),-1186(%a5)
	cmp.b #4,-1186(%a5)
	jhi .L3182
.L3243:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3182
	tst.b %d0
	jeq .L3252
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
.L3253:
	move.l -1230(%a5),%a2
	move.b 3(%a2),%d2
	clr.l %d0
	move.w (%a2),%d0
	move.l %d0,-(%sp)
	move.l -1198(%a5),-(%sp)
	move.l -1182(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1222(%a5)
	tst.b %d2
	jeq .L3254
	and.l #255,%d2
	move.l %d0,%d3
.L3258:
	tst.l %d1
	jne .L3767
.L3255:
.L3307:
.L3308:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3253
.L3801:
	move.l -1218(%a5),%a4
.L3252:
	tst.l -1170(%a5)
	jeq .L3354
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
.L3312:
	move.l -1226(%a5),%a0
	move.b 12(%a0),-1227(%a5)
	move.l (%a0),-1210(%a5)
	move.l 4(%a0),-1218(%a5)
	jeq .L3511
	move.l -1218(%a5),%d4
	move.l -1210(%a5),%d5
	sub.l %a3,%a3
	clr.l -1222(%a5)
.L3324:
	move.l %d5,%d2
	add.l %d4,%d2
	move.l %d5,%a0
	sub.l %a1,%a1
.L3314:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3768
	addq.l #1,%a0
	moveq #1,%d1
	cmp.l %d2,%a0
	jne .L3314
	move.l %d5,%a0
	move.l %d4,%d0
.L3313:
	moveq #1,%d2
	cmp.l -1194(%a5),%d2
	jcc .L3264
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
.L3323:
	cmp.l -1194(%a5),%a2
	jhi .L3265
	cmp.l %a4,%d7
	jcs .L3268
	cmp.l %d7,%d2
	jhi .L3268
	tst.l %d0
	jne .L3769
.L3316:
	tst.b %d1
	jne .L3322
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d1
	tst.l %d4
	jne .L3324
	move.l %d5,%a0
	jra .L3323
.L3764:
	btst #0,836(%a4)
	jne .L3770
	cmp.w #2,222(%a4)
	jeq .L3530
	clr.l -1170(%a5)
.L3183:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3212
	move.b %d1,%d0
	jra .L3212
.L3233:
	move.l %d7,%d1
	lsl.l #2,%d1
	add.l %a3,%d1
	move.l %d1,-1226(%a5)
	move.l -1202(%a5),%a2
	move.l 4732(%a2),-1178(%a5)
	jeq .L3771
.L3241:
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
.L3244:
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
	jeq .L3772
	tst.b %d0
	jne .L3329
	cmp.l %d5,%a3
	jeq .L3515
	move.l %a3,%a6
	addq.l #4,%a3
.L3329:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3330
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3333
.L3327:
	cmp.b #-1,%d4
	jeq .L3335
.L3774:
	cmp.b #63,%d4
	jhi .L3336
	and.l #255,%d4
	move.l -1130(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3336
	cmp.b #-1,-1186(%a5)
	jeq .L3335
	cmp.b -1186(%a5),%d0
	jeq .L3335
.L3336:
	addq.l #1,%d2
	cmp.l -1178(%a5),%d2
	jeq .L3773
.L3340:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4732(%a4),%d2
	jcs .L3244
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3333:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3518
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3330
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1130(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3333
.L3334:
.L3809:
	cmp.b #-1,%d4
	jne .L3774
.L3335:
	cmp.b #1,-1218(%a5)
	jls .L3519
	move.b -1162(%a5),%d0
	jne .L3339
	moveq #1,%d0
.L3339:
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
.L3338:
	moveq #3,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3342
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 3(%a0),%d0
	moveq #10,%d1
	lsl.l %d1,%d0
	move.l %d0,-1218(%a5)
	cmp.l -1166(%a5),%d0
	jhi .L3775
	move.l -1166(%a5),%a0
	sub.l -1218(%a5),%a0
	moveq #15,%d0
	cmp.l -1222(%a5),%d0
	jcc .L3776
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
	jhi .L3777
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
	jhi .L3346
	move.l %a0,%d4
	sub.l %a1,%d4
	move.l %d0,%d3
	add.l %d3,%d3
	move.l %d3,%a0
	add.l %d0,%a0
	cmp.l %d4,%a0
	jhi .L3346
	cmp.l -1206(%a5),%d1
	jhi .L3351
	move.l -1206(%a5),%a0
	sub.l %d1,%a0
	move.l %d0,%d3
	lsl.l #2,%d3
	add.l %d0,%d3
	cmp.l %a0,%d3
	jhi .L3351
	clr.w %d3
	move.b -1226(%a5),%d3
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d3,%d0
	move.w %d6,%d4
	and.w #-16,%d4
	cmp.w -1146(%a5),%d4
	jge .L3336
	move.w %d0,%d4
	lsl.w #4,%d4
	cmp.w -1158(%a5),%d4
	jle .L3336
	move.l 4088(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3336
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
	jne .L3340
.L3773:
	move.l -1130(%a5),%a4
	move.l %d5,-1226(%a5)
	tst.l %a6
	jeq .L3247
	lea f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1202(%a5),%d2
.L3251:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jeq .L3247
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1226(%a5),%d0
	jne .L3251
	jra .L3247
.L3501:
	clr.l %d0
	move.l %d0,(%a0)
	move.l -1022(%a5),4(%a0)
	move.l -1018(%a5),8(%a0)
	move.l -1014(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3217
	jra .L3219
.L3416:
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
.L3420:
	cmp.l (%a0),%d2
	jeq .L3778
.L3438:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3420
	move.l -1174(%a5),%a3
	move.l (%a3),-1170(%a5)
	move.l 4(%a3),-1218(%a5)
	tst.w %d3
	jne .L3440
	moveq #1,%d0
	cmp.l -1218(%a5),%d0
	jcc .L3264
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
	jhi .L3265
	move.l -1218(%a5),%d1
	sub.l %a0,%d1
	cmp.l %d3,%d1
	jcs .L3268
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #2,%d0
	add.l %d3,%d0
	cmp.l %d1,%d0
	jhi .L3268
	clr.l %d1
	clr.l -1134(%a5)
	moveq #2,%d5
	move.l %d5,-1194(%a5)
	moveq #1,%d0
	move.l %d0,-1166(%a5)
.L3441:
	btst #0,%d6
	jeq .L3524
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
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jne .L3779
.L3430:
	moveq #39,%d2
	cmp.l %d7,%d2
	jcs .L3471
	move.l (%a6),%d3
	move.l 4(%a6),%d4
	move.l %d3,(%a2)
	move.l %d4,4(%a2)
	move.l -340(%a5),%d7
	addq.l #1,%d7
	move.l %d7,-340(%a5)
.L3471:
	move.l -1222(%a5),%a2
	addq.l #1,344(%a2)
.L3409:
	lea (34,%a6),%a6
	addq.l #1,-1230(%a5)
	moveq #34,%d4
	add.l %d4,-1226(%a5)
	cmp.l -1186(%a5),%a6
	jne .L3393
	move.l -1060(%a5),%d7
	move.l -1222(%a5),%a4
.L3392:
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1202(%a5),%a2
	move.l -1206(%a5),%a3
	move.l 4088(%a3),1360(%a2)
	move.l 4088(%a3),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3406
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
	jcs .L3364
	move.l -1174(%a5),%a3
	btst #0,265(%a3)
	jeq .L3528
	move.b #40,-1226(%a5)
.L3472:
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
	jeq .L3529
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
.L3473:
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
	jls .L3474
	add.l %d1,%d1
	lea (%a3,%d1.l),%a1
	move.w %d6,(%a1)
	move.l %a0,%d0
	addq.l #3,%d0
	cmp.l %d2,%d0
	jcc .L3474
	lea 4(%a3,%d1.l),%a1
	move.w -1222(%a5),(%a1)
	move.l %a0,%d0
	addq.l #5,%d0
	cmp.l %d2,%d0
	jcc .L3474
	lea 8(%a3,%d1.l),%a1
	move.w #184,(%a1)
	addq.l #2,%d0
	cmp.l %d2,%d0
	jcc .L3474
	lea 12(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (9,%a0),%a1
	cmp.l %d2,%a1
	jcc .L3474
	lea 16(%a3,%d1.l),%a1
	move.w -1216(%a5),(%a1)
	lea (11,%a0),%a0
	move.l %a0,-1222(%a5)
	tst.l %d3
	jeq .L3480
	tst.b %d5
	jeq .L3780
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
.L3476:
	addq.l #1,%d7
	cmp.l %d2,%d1
	jcc .L3474
	lea (-4,%a0),%a2
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.w %d5,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %d2,%a1
	jcc .L3474
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d4,%d0
	cmp.l %d3,%d7
	jne .L3476
.L3480:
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
	jcc .L3474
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
	jhi .L3478
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3478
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
	jsr f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3483:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L3483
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
.L3184:
.L3530:
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3772:
	tst.b %d0
	jne .L3327
	cmp.l %a3,%d5
	jeq .L3327
.L3332:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3330
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1130(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3517
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3332
	jra .L3327
.L3519:
	clr.l %d4
	jra .L3338
.L3178:
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_36,-336(%a5)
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
	jcc .L3186
	clr.l %d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #2,%d2
	move.l %d2,-1170(%a5)
	lea (-322,%a5),%a0
	move.w #23,%a1
	jra .L3494
.L3515:
	sub.l %a6,%a6
	jra .L3327
.L3767:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	clr.l %d0
.L3256:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3781
.L3257:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3308
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3257
.L3781:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3258
	move.l %d3,-1222(%a5)
.L3254:
	tst.l %d1
	jne .L3782
.L3259:
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3503
.L3803:
	move.l %d1,%d5
	move.l -1222(%a5),%d6
	sub.l %a3,%a3
	clr.l -1226(%a5)
.L3277:
	move.l %d6,%d3
	add.l %d5,%d3
	move.l %d6,%a0
	sub.l %a1,%a1
.L3262:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3783
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3262
	move.l %d6,%a0
	move.l %d5,%d0
.L3261:
	moveq #1,%d3
	cmp.l -1118(%a5),%d3
	jcc .L3264
	move.b 1(%a2),%d4
	clr.l %d7
	move.b %d4,%d7
	move.l %d7,%a6
	move.l %d7,%d3
	add.l %d3,%d3
	add.l %d7,%d3
	lsl.l #2,%d3
	add.l %d7,%d3
.L3276:
	moveq #3,%d7
	cmp.l -1118(%a5),%d7
	jcc .L3265
	cmp.l %a4,%a6
	jhi .L3268
	cmp.l %a4,%d3
	jhi .L3268
	tst.l %d0
	jne .L3784
.L3269:
	tst.b %d2
	jne .L3275
.L3795:
	addq.w #1,%a3
	move.l %d5,%d0
	moveq #1,%d2
	tst.l %d5
	jne .L3277
	move.l %d6,%a0
	jra .L3276
.L3322:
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
	jeq .L3514
	moveq #9,%d2
.L3325:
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
	jge .L3326
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1158(%a5),%d3
	jle .L3326
	move.l -1202(%a5),%a2
	move.l 4088(%a2),%a0
	moveq #39,%d3
	cmp.l %a0,%d3
	jcs .L3326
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
.L3326:
	move.l -1206(%a5),%d0
	cmp.l -1226(%a5),%d0
	jne .L3312
	move.l -1182(%a5),%a4
.L3354:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3354
	move.l %d0,-1086(%a5)
	move.l %a0,-1082(%a5)
.L3355:
	lea g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0,%a2
	move.l (%a2),%d7
	tst.l %d7
	jne .L3355
	move.l -1174(%a5),%a3
	move.l 8(%a3),%d5
.L3356:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3356
	move.l %d0,-1162(%a5)
	move.l %a0,-1078(%a5)
	move.l -766(%a5),%a0
	move.l -762(%a5),%a2
	moveq #2,%d0
	cmp.l %a2,%d0
	jcc .L3357
	move.b 2(%a0),%d2
	jeq .L3358
	and.l #255,%d2
	lea (16,%a0),%a0
	lea (-16,%a2),%a1
	clr.l %d1
	moveq #16,%d0
.L3360:
	cmp.l %d0,%a2
	jcs .L3785
	jeq .L3364
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3363
	moveq #1,%d4
	cmp.l %a1,%d4
	jcc .L3364
	cmp.b #63,%d3
	jhi .L3366
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3366
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3363
	cmp.b %d4,%d3
	jeq .L3363
.L3366:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a1
	cmp.l %d2,%d1
	jne .L3360
.L3358:
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	clr.l %d6
.L3370:
	cmp.l #1023,%d1
	jls .L3368
	add.l %a0,%d6
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3520
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.l -996(%a5),%d4
	clr.l %d0
	lea (16,%sp),%sp
.L3371:
	cmp.b #-1,%d2
	jeq .L3372
	moveq #0,%d1
	not.b %d1
	and.l %d2,%d1
	move.l %d1,-(%sp)
	move.l -1142(%a5),-(%sp)
	move.l -1138(%a5),-(%sp)
	pea -996(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.l -996(%a5),%d0
	lea (16,%sp),%sp
.L3372:
	move.l %d6,-890(%a5)
	move.l #256,-886(%a5)
	move.b %d3,-882(%a5)
	move.l %d4,-898(%a5)
	move.l %d0,-894(%a5)
	clr.b -881(%a5)
	moveq #1,%d2
	cmp.l %d5,%d2
	jcs .L3373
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
	jsr f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jeq .L3786
	move.l -1178(%a5),%a3
	move.l 4(%a3),%d5
	move.l 330(%a4),%d4
	jeq .L3376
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
.L3380:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l -1222(%a5),%d3
	jls .L3381
	move.l -1222(%a5),%d3
.L3381:
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jls .L3380
	move.l -1226(%a5),%d7
	move.l -1230(%a5),%a4
	move.l -1202(%a5),%a2
	clr.l 1360(%a2)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	clr.l -1210(%a5)
.L3378:
	clr.l 344(%a4)
	move.l -1206(%a5),%a2
	move.l 4088(%a2),%d0
	jeq .L3392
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
.L3393:
	move.l %d7,%d0
	lsl.l #3,%d0
	lea -660(%a5,%d0.l),%a2
	tst.l %d7
	jne .L3787
.L3402:
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jls .L3408
.L3792:
	move.l %a6,-(%sp)
	move.l -1226(%a5),-(%sp)
	jsr f__RNvXsj_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jne .L3409
.L3410:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l -1202(%a5),%d0
	move.w 20(%a6),%d1
	move.l -1202(%a5),%a0
	move.b 24(%a6),%d6
.L3411:
	cmp.w 20(%a0),%d1
	jeq .L3788
.L3412:
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3411
.L3405:
	move.w 16(%a6),%d3
	clr.l %d4
	move.w %d3,%d4
	move.l %d4,-1210(%a5)
	cmp.b #1,%d6
	jls .L3416
	cmp.b #3,%d6
	jeq .L3417
	cmp.b #4,%d6
	jeq .L3416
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
.L3418:
	cmp.l (%a0),%d2
	jeq .L3789
.L3421:
	lea (40,%a0),%a0
	cmp.l %a0,%d0
	jne .L3418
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
	jeq .L3423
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
	jhi .L3790
.L3424:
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
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3430
	cmp.w #6,%d3
	jhi .L3430
	moveq #72,%d0
	cmp.w %a3,%d0
	jcs .L3430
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
	lea f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready7smaller,%a3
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
.L3431:
	lsl.w #3,%d3
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
.L3432:
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jeq .L3433
.L3791:
	move.l %a4,14676040
	move.l -1218(%a5),14676052
	move.w %a3,14676056
	moveq #1,%d5
	moveq #3,%d3
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	move.l %d3,%d0
	muls.l %d6,%d0
	move.l %d4,%d1
	add.l %d0,%d1
	move.l %d1,14676048
	add.l %d6,%d0
	add.l %d4,%d0
	move.l %d0,14676044
	subq.l #1,%d5
	jne .L3791
.L3433:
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
	jcs .L3434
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
.L3422:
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3430
.L3769:
	tst.b %d3
	jeq .L3317
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3319:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3512
	and.l #255,%d0
	add.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3319
.L3794:
	tst.l %a1
	jeq .L3316
	subq.l #1,%a1
	cmp.l -1222(%a5),%a1
	jls .L3316
	move.l %a1,-1222(%a5)
	jra .L3316
.L3787:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	lea (-660,%a5),%a0
.L3403:
	cmp.w (%a0),%d0
	jle .L3404
	cmp.w 4(%a0),%d1
	jge .L3404
	cmp.w 2(%a0),%d2
	jle .L3404
	cmp.w 6(%a0),%d3
	jlt .L3751
.L3404:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3403
	move.l -1202(%a5),%a3
	move.l 1360(%a3),%d2
	cmp.l -1230(%a5),%d2
	jhi .L3792
.L3408:
	tst.l %d2
	jne .L3410
.L3751:
	move.b 24(%a6),%d6
	jra .L3405
.L3788:
	move.w 22(%a6),%d2
	cmp.w 22(%a0),%d2
	jne .L3412
	move.l 8(%a0),%d3
	cmp.l 8(%a6),%d3
	jne .L3412
	move.l 12(%a0),%d4
	cmp.l 12(%a6),%d4
	sne %d2
	neg.b %d2
	tst.b %d2
	jne .L3412
	move.w 16(%a6),%d5
	cmp.w 16(%a0),%d5
	jne .L3412
	move.w 18(%a6),%d2
	cmp.w 18(%a0),%d2
	jne .L3412
	move.b 24(%a0),%d2
	cmp.b #1,%d2
	jls .L3793
	cmp.b #1,%d6
	jls .L3412
	cmp.b %d2,%d6
	jne .L3412
	cmp.b #4,%d6
	jeq .L3414
.L3415:
	move.b 32(%a0),%d4
	cmp.b 32(%a6),%d4
	jne .L3412
	move.w 26(%a6),%d5
	cmp.w 26(%a0),%d5
	jne .L3412
	move.w 28(%a6),%d2
	cmp.w 28(%a0),%d2
	jne .L3412
	move.w 30(%a6),%d3
	cmp.w 30(%a0),%d3
	jne .L3412
	move.w (%a6),%d4
	cmp.w (%a0),%d4
	jne .L3412
	move.w 2(%a6),%d5
	cmp.w 2(%a0),%d5
	jne .L3412
	move.w 4(%a6),%d2
	cmp.w 4(%a0),%d2
	jne .L3412
	move.w 6(%a6),%d3
	cmp.w 6(%a0),%d3
	jeq .L3409
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3411
	jra .L3405
.L3789:
	cmp.b 38(%a0),%d1
	jne .L3421
	cmp.w 32(%a0),%d5
	jne .L3421
	cmp.w 34(%a0),%d6
	jne .L3421
	move.w 36(%a0),%d3
	cmp.w %a1,%d3
	jne .L3421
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3430
.L3512:
	move.l %a2,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3319
	jra .L3794
.L3768:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d1
	jra .L3313
.L3784:
	tst.b %d4
	jeq .L3317
	move.l %a0,%d7
	add.l %d0,%d7
	sub.l %a1,%a1
.L3272:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3504
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3272
.L3804:
	tst.l %a1
	jeq .L3269
	subq.l #1,%a1
	cmp.l -1226(%a5),%a1
	jls .L3269
	move.l %a1,-1226(%a5)
	tst.b %d2
	jeq .L3795
.L3275:
	tst.b -1186(%a5)
	jne .L3796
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
	jle .L3797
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
.L3288:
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
	jcs .L3798
	move.l %d2,%d3
	lsl.l #4,%d3
	move.l %d3,%a1
	add.l %d2,%a1
	move.l %a1,%d3
	add.l %d3,%d3
	move.l %d3,%a1
	add.l -1162(%a5),%a1
	cmp.l -1206(%a5),%d2
	jne .L3799
.L3295:
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jeq .L3509
.L3805:
	cmp.b 339(%a3),%d3
	jeq .L3510
	moveq #1,%d6
	cmp.l -1210(%a5),%d6
	jcs .L3304
	move.w #339,%a0
	sub.l -1210(%a5),%a0
	moveq #1,%d7
	sub.l -1210(%a5),%d7
	move.l %d7,-1210(%a5)
.L3303:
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
	jeq .L3308
	move.w %a2,%d2
	lsl.w #4,%d2
	cmp.w -1158(%a5),%d2
	jle .L3308
	tst.w %d4
	jle .L3800
	move.l -1210(%a5),%a3
	move.b g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_16(%a3),25(%a1)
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
.L3806:
	addq.l #4,-1230(%a5)
	move.l -1194(%a5),%a3
	cmp.l -1230(%a5),%a3
	jne .L3253
	jra .L3801
.L3782:
	move.l -1222(%a5),%a1
	add.l %d1,%a1
	move.l -1222(%a5),%a0
	clr.l %d0
.L3260:
	cmp.b #12,(%a0)
	jeq .L3502
.L3802:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3259
	cmp.b #12,(%a0)
	jne .L3802
.L3502:
	move.l %d0,%d1
	move.l -1174(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1118(%a5)
	move.l -1118(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3803
.L3503:
	move.l -1222(%a5),%a0
	clr.l -1226(%a5)
	clr.l %d0
	clr.l %d5
	move.l %a0,%d6
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3261
.L3504:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d7,%a0
	jne .L3272
	jra .L3804
.L3783:
	sub.l %a1,%d5
	move.l %d6,%a0
	add.l %a1,%d6
	clr.b %d2
	jra .L3261
.L3799:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d3
	add.w #15,%d3
	asr.w #4,%d3
	add.w %a2,%d3
	move.l -1146(%a5),%a0
.L3300:
	cmp.w (%a0),%d3
	jle .L3301
	cmp.w 4(%a0),%d6
	jge .L3301
	move.w %d4,%d7
	add.w %d5,%d7
	cmp.w 2(%a0),%d7
	jle .L3301
	cmp.w 6(%a0),%d4
	jge .L3301
	move.w 22(%a0),%d4
	sub.w %d5,%d4
.L3301:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3300
	move.l -1230(%a5),%a3
	move.b 2(%a3),%d3
	move.l -1218(%a5),%a3
	cmp.b 338(%a3),%d3
	jne .L3805
.L3509:
	move.w #338,%a0
	clr.l -1210(%a5)
	jra .L3303
.L3800:
	moveq #1,%d4
	move.l -1210(%a5),%a3
	move.b g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_16(%a3),25(%a1)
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
	jra .L3806
.L3514:
	moveq #11,%d2
	jra .L3325
.L3511:
	move.l -1210(%a5),%a0
	clr.l -1222(%a5)
	clr.l %d0
	clr.l %d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d1
	jra .L3313
.L3778:
	tst.b 38(%a0)
	jne .L3438
	cmp.w #16,32(%a0)
	jne .L3438
	cmp.w 34(%a0),%d1
	jne .L3438
	cmp.w 36(%a0),%d3
	jne .L3438
	move.l 12(%a0),%d4
	move.l 20(%a0),%d3
	move.l 24(%a0),-1166(%a5)
	move.l 28(%a0),%a3
	move.l -1166(%a5),%d5
	add.l %d5,%d5
	move.l %d5,-1194(%a5)
.L3439:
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
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip,%a4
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
	jra .L3430
.L3797:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jge .L3286
	move.w -1178(%a5),%d0
.L3286:
	cmp.w %a0,%d0
	jle .L3287
	move.w %a0,%d0
.L3287:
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
	jra .L3288
.L3417:
	move.l -1222(%a5),%a3
	move.l 246(%a3),%a1
	move.l %a1,%d0
	add.l #1280,%d0
.L3419:
	cmp.l #g_anon_b17fcb1caff01693d2f26842e91d1d4b_9,(%a1)
	jeq .L3807
.L3436:
	lea (40,%a1),%a1
	cmp.l %d0,%a1
	jne .L3419
	pea 20.w
	move.l -1138(%a5),-(%sp)
	lea (-1050,%a5),%a0
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1049(%a5)
	jeq .L3430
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
	jcs .L3434
	ext.l %d1
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l 246(%a3),%a1
	add.l %d0,%a1
	move.l #g_anon_b17fcb1caff01693d2f26842e91d1d4b_9,(%a1)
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
.L3437:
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3430
.L3807:
	tst.b 38(%a1)
	jne .L3436
	cmp.w #16,32(%a1)
	jne .L3436
	cmp.w 34(%a1),%d3
	jne .L3436
	tst.w 36(%a1)
	jne .L3436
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3430
.L3796:
	move.l -1230(%a5),%a2
	move.b 2(%a2),%d2
	move.l -1218(%a5),%a0
	addq.l #6,%a0
	clr.l %d0
	move.l -1122(%a5),%a1
.L3279:
	cmp.b 12(%a0),%d2
	jeq .L3808
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3279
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
	jle .L3741
.L3811:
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
.L3291:
	move.l (%a0),%a2
	tst.l %a2
	jeq .L3508
	moveq #5,%d7
	cmp.l 4(%a0),%d7
	jcc .L3285
	clr.w %d1
	move.b 5(%a2),%d1
.L3297:
	addq.l #1,%d3
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3298
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3298
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3309
	moveq #8,%d2
.L3310:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d4
	jge .L3298
	move.w %d4,%d2
	add.w %d5,%d2
	cmp.w %d7,%d2
	jle .L3298
	move.w %a4,%d4
	add.w %d7,%d4
.L3298:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d3
	jne .L3291
	move.l -1118(%a5),%d1
	jra .L3288
.L3508:
	moveq #50,%d1
	jra .L3297
.L3309:
	cmp.w #16,%d2
	jls .L3310
	moveq #16,%d2
	jra .L3310
.L3524:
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
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place
	move.b -1043(%a5),%d4
	and.b #1,%d4
	move.b %d4,-1146(%a5)
	addq.l #8,%sp
	jeq .L3430
	jra .L3779
.L3510:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1210(%a5)
	jra .L3303
.L3520:
	clr.l %d4
	clr.l %d0
	jra .L3371
.L3529:
	clr.l -1230(%a5)
	move.w #56,-1222(%a5)
	clr.w %d6
	jra .L3473
.L3528:
	clr.b -1226(%a5)
	jra .L3472
.L3786:
	move.l -1202(%a5),%a2
	move.l 1360(%a2),-1210(%a5)
	move.l -1206(%a5),%a3
	lea (2728,%a3),%a3
	move.l %a3,-1118(%a5)
	tst.l -1210(%a5)
	jeq .L3378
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
.L3379:
	move.l -1206(%a5),%a0
	move.l 4088(%a0),%d2
	cmp.l %a3,%d2
	jls .L3382
	move.l %a2,-(%sp)
	move.l -1122(%a5),-(%sp)
	jsr f__RNvXsj_NtCs9qjySF9MFrb_12amiga_screen5stageNtB5_5PieceNtNtCsjCkq0JRU0h2_4core3cmp9PartialEq2eq
	addq.l #8,%sp
	tst.b %d0
	jeq .L3383
.L3391:
	lea (34,%a2),%a2
	addq.l #1,%a3
	moveq #34,%d6
	add.l %d6,-1122(%a5)
	cmp.l -1198(%a5),%a2
	jne .L3379
	move.l -1142(%a5),%d7
	move.l -1138(%a5),%a4
	jra .L3378
.L3423:
	move.l -1210(%a5),%d6
	add.l %d6,%d6
	move.l -1198(%a5),%d5
	muls.l %d6,%d5
	move.l %d5,%a3
	move.l -1170(%a5),-1182(%a5)
	move.l -1182(%a5),%d0
	or.l %d2,%d0
	cmp.l #2097151,%d0
	jhi .L3429
	move.b -1187(%a5),%d0
	and.b #1,%d0
	jne .L3429
	move.l %d5,-(%sp)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3430
	move.l -1054(%a5),-1218(%a5)
	lsl.w #3,%d3
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jra .L3432
.L3518:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3809
.L3808:
	lsl.l #4,%d0
	lea -726(%a5,%d0.l),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L3810
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3285
	clr.w %d3
	move.b 5(%a0),%d3
.L3281:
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
	jhi .L3292
.L3832:
	moveq #8,%d0
.L3293:
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3833:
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
	jgt .L3811
.L3741:
	move.w -1134(%a5),%d0
	sub.w -1224(%a5),%d0
	cmp.w -1178(%a5),%d0
	jlt .L3812
	cmp.w %a0,%d0
	jgt .L3813
.L3290:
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
.L3825:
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
	jra .L3291
.L3440:
	move.l -1210(%a5),%d3
	add.l %d2,%d3
	clr.l %d0
.L3442:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3814
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3442
	move.l -1210(%a5),-(%sp)
	move.l %d2,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,-1134(%a5)
.L3446:
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
.L3451:
	move.l %d4,%a0
	clr.l %d0
.L3452:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3815
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3452
.L3752:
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
	jra .L3441
.L3790:
	moveq #2,%d4
	move.l %d4,-1194(%a5)
	jra .L3424
.L3766:
	and.l #255,%d0
	move.l %d0,%a2
	moveq #9,%d1
	cmp.l %a6,%d1
	jcc .L3186
	move.l -1230(%a5),%a0
	clr.l %d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a6,%d0
	jhi .L3231
	moveq #1,%d6
	move.l %d5,%a1
	move.l -1202(%a5),%a3
	move.l %a0,-1218(%a5)
	move.l %a4,-1222(%a5)
.L3229:
	move.l %a6,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3231
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3232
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
.L3232:
	cmp.l %a2,%d6
	jeq .L3816
.L3230:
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
	jls .L3229
.L3231:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3382:
	tst.l %d2
	jeq .L3385
.L3383:
	move.l %d2,%d0
	lsl.l #4,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	move.l -1206(%a5),%a0
	lea 2728(%a0,%d0.l),%a1
	move.w 20(%a2),%d0
	move.l -1118(%a5),%a0
.L3386:
	cmp.w 20(%a0),%d0
	jeq .L3817
.L3387:
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3386
.L3385:
	move.w (%a2),%a4
	move.w 2(%a2),%d7
	move.w 4(%a2),-1218(%a5)
	move.w 6(%a2),%d6
	move.w %a4,%d1
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3818
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3819
.L3395:
	asr.w #4,%d0
	cmp.w -1218(%a5),%d0
	jle .L3396
	move.w -1218(%a5),%d0
.L3396:
	move.w %d7,%a0
	tst.w %d7
	jlt .L3820
	move.w %d6,%a1
	cmp.w #179,%d6
	jgt .L3521
.L3822:
	move.w %d6,%d3
.L3398:
	cmp.w %d1,%d0
	jle .L3391
	move.w %a1,%d2
	cmp.w %a0,%d2
	jle .L3391
	tst.l -1182(%a5)
	jeq .L3376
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
.L3400:
	move.l %d4,%d3
	sub.l %d2,%d3
	cmp.l %d3,%d5
	jcc .L3401
	move.l %d5,%d3
.L3401:
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jcs .L3400
	move.l %a3,%a2
	move.l %a4,%a3
	move.w -1146(%a5),%a4
	move.w -1134(%a5),%d7
	move.w -1130(%a5),%d6
	move.l -1166(%a5),-1122(%a5)
	moveq #39,%d2
	cmp.l -1210(%a5),%d2
	jcs .L3391
	move.w -1208(%a5),%d4
	move.w %a4,-660(%a5,%d4.w*8)
	move.w %d7,-658(%a5,%d4.w*8)
	move.w -1218(%a5),-656(%a5,%d4.w*8)
	move.w %d6,-654(%a5,%d4.w*8)
	move.l -340(%a5),%d5
	addq.l #1,%d5
	move.l %d5,-1210(%a5)
	move.l %d5,-340(%a5)
	jra .L3391
.L3817:
	move.w 22(%a2),%d1
	cmp.w 22(%a0),%d1
	jne .L3387
	move.l 8(%a0),%d2
	cmp.l 8(%a2),%d2
	jne .L3387
	move.l 12(%a0),%d3
	cmp.l 12(%a2),%d3
	sne %d1
	neg.b %d1
	tst.b %d1
	jne .L3387
	move.w 16(%a2),%d4
	cmp.w 16(%a0),%d4
	jne .L3387
	move.w 18(%a2),%d5
	cmp.w 18(%a0),%d5
	jne .L3387
	move.b 24(%a0),%d2
	move.b 24(%a2),%d1
	cmp.b #1,%d2
	jls .L3821
	cmp.b #1,%d1
	jls .L3387
	cmp.b %d2,%d1
	jne .L3387
	cmp.b #4,%d2
	jeq .L3389
.L3390:
	move.b 32(%a0),%d7
	cmp.b 32(%a2),%d7
	jne .L3387
	move.w 26(%a2),%d1
	cmp.w 26(%a0),%d1
	jne .L3387
	move.w 28(%a2),%d2
	cmp.w 28(%a0),%d2
	jne .L3387
	move.w 30(%a2),%d3
	cmp.w 30(%a0),%d3
	jne .L3387
	move.w (%a2),%d4
	cmp.w (%a0),%d4
	jne .L3387
	move.w 2(%a2),%d5
	cmp.w 2(%a0),%d5
	jne .L3387
	move.w 4(%a2),%d6
	cmp.w 4(%a0),%d6
	jne .L3387
	move.w 6(%a2),%d7
	cmp.w 6(%a0),%d7
	jeq .L3391
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3386
	jra .L3385
.L3819:
	add.w #15,%d0
	jra .L3395
.L3820:
	sub.l %a0,%a0
	move.w %d6,%a1
	cmp.w #179,%d6
	jle .L3822
.L3521:
	move.w #180,%a1
	move.w %a1,%d3
	jra .L3398
.L3818:
	clr.w %d1
	move.l -1178(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3395
	jra .L3819
.L3780:
	clr.l %d0
	move.l -1230(%a5),%a0
	add.l (%a2),%a0
	add.l %a0,%d0
	lea 24(%a3,%d1.l),%a0
	move.l -1222(%a5),%d1
	jra .L3476
.L3771:
	tst.b %d0
	jne .L3240
	clr.b -1186(%a5)
	jra .L3243
.L3779:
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
	jeq .L3525
	move.l %d2,-1182(%a5)
	move.l -1210(%a5),-1198(%a5)
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
.L3456:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3823
	addq.l #1,%a0
	cmp.l %a1,%a0
	jne .L3456
	move.l -1182(%a5),%a1
	move.b -1146(%a5),-1142(%a5)
	move.l -1198(%a5),%d0
.L3455:
	moveq #1,%d1
	cmp.l -1218(%a5),%d1
	jcc .L3264
	move.l %d7,-1098(%a5)
	move.l %d2,-1094(%a5)
.L3460:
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
	jhi .L3265
	move.l %a3,%a0
	sub.l -1234(%a5),%a0
	cmp.l %d7,%a0
	jcs .L3268
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %a0,%d1
	jhi .L3268
	tst.l %d0
	jne .L3458
.L3467:
	tst.b -1142(%a5)
	jne .L3459
	move.l -1074(%a5),%d2
	add.l %d2,-1150(%a5)
	move.l -1198(%a5),%d0
	jeq .L3824
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1182(%a5),%a1
	add.l -1198(%a5),%a1
	move.l -1182(%a5),%a0
	clr.l %d1
	jra .L3456
.L3813:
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
	jra .L3825
.L3812:
	move.w -1178(%a5),%d0
	cmp.w %a0,%d0
	jle .L3290
	jra .L3813
.L3458:
	move.l -1234(%a5),%a3
	add.l -1170(%a5),%a3
	move.l %a3,-1234(%a5)
	tst.b %d4
	jeq .L3317
	move.l %a1,%a3
	move.l %a1,%d5
	add.l %d0,%d5
	move.l %a1,%a0
	sub.l %a1,%a1
.L3463:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3527
	and.l #255,%d0
	move.l -1234(%a5),%a4
	add.l %d0,%a4
.L3462:
	clr.l %d0
	move.b (%a4),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d5,%a0
	jne .L3463
	move.l -1134(%a5),%d0
	addq.l #1,%d0
	tst.l %a1
	jne .L3464
	move.w #1,%a1
.L3464:
	sub.l %a1,%d0
	lsr.l #1,%d0
	move.l %d0,%a4
	move.l -1134(%a5),%d2
	move.l %d7,-1242(%a5)
.L3465:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcc .L3466
.L3827:
	clr.l %d1
	move.b %d0,%d1
	move.l -1234(%a5),%a0
	clr.l %d3
	move.b (%a0,%d1.l),%d3
	lea (%a4,%d3.l),%a0
	cmp.l %d2,%a0
	jhi .L3467
	tst.b %d0
	jne .L3826
.L3469:
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jeq .L3467
.L3758:
	move.b (%a3),%d0
	add.b #-32,%d0
	cmp.b %d4,%d0
	jcs .L3827
.L3466:
	move.l -1234(%a5),%a1
	clr.l %d3
	move.b (%a1),%d3
	move.l %a4,%d0
	add.l %d3,%d0
	cmp.l %d2,%d0
	jhi .L3467
	addq.l #1,%a3
	lea 1(%a4,%d3.l),%a4
	cmp.l %d5,%a3
	jne .L3758
	jra .L3467
.L3459:
	move.l -1098(%a5),%d7
	move.l -1094(%a5),%d2
	move.l -1130(%a5),%d3
	add.l -1122(%a5),%d3
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	clr.w 14676068
	clr.w 14676066
	clr.w 14676064
	clr.w 14676070
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	clr.w 14676034
	move.l -1222(%a5),%a3
	move.l 262(%a3),%d1
	moveq #31,%d0
	cmp.l %d1,%d0
	jcs .L3434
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
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit5strip,%a4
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
	jra .L3430
.L3826:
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
	jne .L3758
	jra .L3467
.L3770:
	clr.l %d0
	move.b 186(%a4),%d0
	move.l %d0,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -1010(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -998(%a5),%d6
	move.b %d6,%d2
	add.b -997(%a5),%d2
	move.b %d2,-1226(%a5)
	move.b 70(%a4),%d0
	lea (16,%sp),%sp
	cmp.b #4,%d0
	jhi .L3182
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
.L3187:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
.L3188:
.L3663:
	tst.l %a2
	jeq .L3498
	cmp.b -1226(%a5),%d6
	jcc .L3498
	clr.l %d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3828
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3193:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3829
	cmp.b #-1,(%a0)
	jne .L3195
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3193
	move.b -1226(%a5),%d6
.L3189:
.L3498:
	move.l %a6,%a2
.L3199:
	cmp.l -1166(%a5),%a6
	jeq .L3830
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3498
	move.l 558(%a4),%d4
	move.l 562(%a4),%d5
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -932(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.b -918(%a5),-1202(%a5)
	move.w 8(%a2),-1218(%a5)
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -948(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.w 4(%a2),%d4
	lea (32,%sp),%sp
	cmp.w -1230(%a5),%d4
	sgt %d0
	neg.b %d0
	cmp.w -1222(%a5),%d4
	slt %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L3498
	tst.b %d3
	jeq .L3498
	move.w -944(%a5),%d1
	clr.l %d0
	move.b -1202(%a5),%d0
	mulu.w -1218(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1202(%a5)
.L3198:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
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
	move.l #f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width,-1198(%a5)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	move.w -1182(%a5),%d3
	add.w %d0,%d3
	cmp.w %d3,%d4
	jlt .L3202
	move.w -1178(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3203
	move.w %d3,%d1
.L3203:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3202
	move.w %d4,%d3
.L3202:
	cmp.w #171,%d2
	jgt .L3499
	cmp.w #8,%d2
	jge .L3206
	moveq #8,%d2
.L3206:
	tst.l -1170(%a5)
	jne .L3831
.L3205:
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
.L3837:
	moveq #24,%d4
	cmp.l -1170(%a5),%d4
	sne %d3
	neg.b %d3
	move.l -1202(%a5),%a2
	move.l -1186(%a5),%d2
	jra .L3663
.L3810:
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
	jls .L3832
.L3292:
	cmp.w #16,%d0
	jls .L3293
	moveq #16,%d0
	muls.w %d3,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3833
.L3363:
	moveq #2,%d6
	cmp.l %a1,%d6
	jcc .L3367
	clr.l %d6
	move.b 2(%a0),%d6
	moveq #10,%d0
	lsl.l %d0,%d6
	move.l -758(%a5),%a0
	move.l -754(%a5),%d1
	cmp.l %d6,%d1
	jcs .L3368
	sub.l %d6,%d1
	jra .L3370
.L3527:
	move.l -1234(%a5),%a4
	jra .L3462
.L3823:
	sub.l %d1,-1198(%a5)
	move.l -1182(%a5),%a1
	add.l %d1,-1182(%a5)
	clr.b -1142(%a5)
	jra .L3455
.L3824:
	move.b -1146(%a5),-1142(%a5)
	move.l -1182(%a5),%a1
	jra .L3460
.L3815:
	move.l %d5,%a1
	sub.l %d0,%a1
	move.l %d4,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l %d4,%d3
	add.l %d5,%d3
	cmp.l %d5,%d0
	jeq .L3752
	move.l %a0,%d4
	move.l %a1,%d5
	move.l %d4,%a0
	clr.l %d0
	jra .L3452
.L3816:
	move.l %a1,%d5
	move.l -1222(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3221
	move.l -1202(%a5),%a3
	lea (4092,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-980,%d3
.L3224:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3225:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3227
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
	jne .L3225
.L3227:
	lea (16,%a3),%a3
	cmp.l %d5,%d4
	jeq .L3221
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3225
.L3814:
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
	lea f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width,%a3
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %d0,%a4
	tst.l -1198(%a5)
	jne .L3834
.L3444:
	move.l -1198(%a5),-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l -1218(%a5),-(%sp)
	move.l -1170(%a5),-(%sp)
	jsr (%a3)
	lea (20,%sp),%sp
	move.l %a4,-1134(%a5)
	cmp.l %a4,%d0
	jls .L3446
	move.l %d0,-1134(%a5)
	clr.l %d1
	move.l %d2,%d4
	move.l -1210(%a5),%d5
	jra .L3451
.L3517:
	move.l %a0,%a6
	jra .L3327
.L3830:
	cmp.w #2,222(%a4)
	jne .L3183
	movem.l -1284(%a5),#23804
	unlk %a5
	rts
.L3834:
	move.l %d3,%d1
	move.l -1198(%a5),-1194(%a5)
.L3445:
	move.l %d5,%a0
	clr.l %d0
.L3447:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3835
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3447
	move.l -1194(%a5),-1198(%a5)
	jra .L3444
.L3828:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3193
.L3195:
	move.b %d0,%d6
	moveq #0,%d5
	not.b %d5
	and.l %d1,%d5
	move.l %d5,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -860(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -850(%a5),%d0
	move.w -1230(%a5),%d1
	lea (16,%sp),%sp
	cmp.w %d1,%d0
	jle .L3196
	move.w %d0,%d1
.L3196:
	add.w -846(%a5),%d0
	cmp.w -1222(%a5),%d0
	jle .L3197
	move.w -1222(%a5),%d0
.L3197:
	cmp.w %d1,%d0
	jle .L3663
	tst.b %d3
	jeq .L3663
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
	jra .L3198
.L3525:
	move.l %d2,%a1
	move.b -1146(%a5),-1142(%a5)
	clr.l %d0
	move.l %d2,-1182(%a5)
	clr.l -1198(%a5)
	jra .L3455
.L3835:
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
	jls .L3449
	move.l %d0,%a4
.L3449:
	move.l -1194(%a5),%d1
	add.l %d5,%d1
	tst.l -1198(%a5)
	jeq .L3522
	move.l -1198(%a5),-1194(%a5)
	move.l -1182(%a5),%d5
	move.l %d5,%a0
	clr.l %d0
	jra .L3447
.L3793:
	cmp.b #1,%d6
	jhi .L3412
.L3414:
	move.b 25(%a0),%d3
	cmp.b 25(%a6),%d3
	jne .L3412
	cmp.b %d2,%d6
	jeq .L3415
	lea (34,%a0),%a0
	cmp.l %d0,%a0
	jne .L3411
	jra .L3405
.L3522:
	move.l -1182(%a5),%d5
	clr.l -1198(%a5)
	jra .L3444
.L3429:
	move.l %a3,%d5
	lsl.l #3,%d5
	pea (%a3,%d5.l)
	move.l -1138(%a5),-(%sp)
	lea (-1056,%a5),%a0
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1055(%a5)
	jeq .L3430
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
	jne .L3836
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jra .L3432
.L3836:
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
	jsr f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait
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
	jra .L3432
.L3821:
	cmp.b #1,%d1
	jhi .L3387
.L3389:
	move.b 25(%a0),%d6
	cmp.b 25(%a2),%d6
	jne .L3387
	cmp.b %d2,%d1
	jeq .L3390
	lea (34,%a0),%a0
	cmp.l %a1,%a0
	jne .L3386
	jra .L3385
.L3499:
	move.w #172,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3837
.L3831:
	addq.w #4,%d0
	move.w %d0,-1194(%a5)
.L3207:
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
.L3208:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3838
.L3209:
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
	jge .L3210
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3839
.L3211:
	cmp.w #9,%d0
	jgt .L3210
	move.l -1162(%a5),%d5
	cmp.w #168,%d2
	jhi .L3840
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1162(%a5)
	jra .L3208
.L3210:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3205
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3209
.L3838:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3209
.L3839:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3211
.L3840:
	addq.w #3,%d2
	move.l -1210(%a5),(%a3)
	move.l -1206(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1170(%a5)
	lea (14,%a3),%a3
	jra .L3837
.L3829:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3367:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3264:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3265:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3186:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3182:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3765:
	pea g_anon_c39e5bc931c081e48198910bf7f72f7f_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3222:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3406:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3474:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3376:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3236:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3798:
	pea g_anon_b134764aafe064465c6579578ae6381b_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3304:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3368:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3373:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3434:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3285:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3478:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3351:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3775:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3776:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3777:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3346:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3342:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3330:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3364:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3268:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3317:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3357:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3785:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d3
.L3842:
	tst.l 68(%sp)
	jeq .L3841
	move.l 2240(%a1),%d2
	move.l 68(%sp),%d4
	add.l %a0,%d4
	move.l %d2,%d0
.L3850:
	addq.l #1,%a0
	cmp.l #1999,%d0
	jhi .L3851
	move.b -1(%a0),%d1
	cmp.b #32,%d1
	jcc .L3852
	moveq #32,%d1
.L3852:
	move.b %d1,(%a1,%d0.l)
	move.l 2240(%a1),%d0
	addq.l #1,%d0
	move.l %d0,2240(%a1)
.L3851:
	cmp.l %d4,%a0
	jne .L3850
	cmp.l %d0,%d2
	jcc .L3841
	move.l 2244(%a1),%a0
	moveq #39,%d1
	cmp.l %a0,%d1
	jcs .L3841
	move.l 60(%sp),%d4
	subq.l #4,%d4
	cmp.l #2000,%d0
	jhi .L3854
	move.l %d0,%d6
	sub.l %d2,%d6
	lea (%a1,%d2.l),%a3
	moveq #1,%d1
	cmp.l 60(%sp),%d1
	jcc .L3846
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	moveq #3,%d1
	cmp.l 60(%sp),%d1
	jcc .L3847
	cmp.l %d4,%d7
	jhi .L3855
.L3849:
	move.l %d7,%d1
	add.l %d1,%d1
	add.l %d7,%d1
	lsl.l #2,%d1
	add.l %d7,%d1
	cmp.l %d4,%d1
	jhi .L3855
	tst.b %d5
	jne .L3856
	tst.l %d6
	jne .L3880
.L3869:
	moveq #1,%d6
.L3857:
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
	jls .L3841
	moveq #39,%d2
	cmp.l %a0,%d2
	jcs .L3841
.L3853:
	cmp.l #2000,%d0
	jhi .L3854
	move.l %d0,%d6
	sub.l %d1,%d6
	lea (%a1,%d1.l),%a3
	move.b 1(%a2),%d5
	clr.l %d7
	move.b %d5,%d7
	cmp.l %d4,%d7
	jhi .L3855
	move.l %d1,%d2
	jra .L3849
.L3841:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3856:
	tst.l %d6
	jeq .L3869
	add.l %a1,%d0
	move.l %d0,40(%sp)
	clr.l %d1
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3860:
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jhi .L3861
.L3882:
	lea (4,%a2),%a5
.L3862:
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jhi .L3881
.L3863:
	addq.l #1,%a3
	addq.l #1,%a4
	cmp.l 40(%sp),%a3
	jeq .L3857
	move.b (%a3),%d7
	move.b %d7,%d0
	add.b #-32,%d0
	cmp.b %d0,%d5
	jls .L3882
.L3861:
	and.l #255,%d0
	lea 4(%a2,%d0.l),%a5
	cmp.b #32,%d7
	jne .L3862
	move.l %a4,44(%sp)
	clr.l %d0
	move.b (%a5),%d0
	move.l %d1,%a5
	lea 1(%a5,%d0.l),%a5
	move.l %a5,%d1
	cmp.w #289,%a5
	jls .L3863
.L3881:
	tst.l 44(%sp)
	jne .L3864
	move.l %a4,44(%sp)
.L3864:
	move.l 44(%sp),%d6
	jne .L3857
	moveq #1,%d6
	jra .L3857
.L3854:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_42_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3880:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3855:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3847:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3846:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 31(%sp),18(%sp)
	move.b 35(%sp),19(%sp)
.L3884:
	clr.l %d0
	move.b 27(%sp),%d0
	move.w .L3887(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3887:
	.word .L3883-.L3887
	.word .L3893-.L3887
	.word .L3892-.L3887
	.word .L3891-.L3887
	.word .L3890-.L3887
	.word .L3889-.L3887
	.word .L3883-.L3887
	.word .L3888-.L3887
	.word .L3883-.L3887
.L3886:
.L3883:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3889:
	pea 201.w
	pea 45.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_34_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_35_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_36_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_37_llvm_8907648313213695846,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
.L3888:
	pea 200.w
	pea 11.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_38_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_19_llvm_8907648313213695846,36(%sp)
.L3905:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
.L3893:
	pea 255.w
	pea 29.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_13_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 255.w
	pea 37.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_14_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	tst.b 18(%sp)
	jeq .L3904
	pea 203.w
	pea 20.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_16_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_17_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3897:
	pea 206.w
	pea 11.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3906:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_19_llvm_8907648313213695846,36(%sp)
	jra .L3905
.L3892:
	pea 201.w
	pea 16.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_20_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_21_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_22_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3898
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_24_llvm_8907648313213695846,%d0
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
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_17_llvm_8907648313213695846,36(%sp)
.L3907:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
.L3891:
	pea 255.w
	pea 39.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_25_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_26_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_27_llvm_8907648313213695846,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
.L3890:
	pea 201.w
	pea 43.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_28_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_29_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_30_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_31_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_32_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_33_llvm_8907648313213695846,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add
.L3904:
	pea 200.w
	pea 5.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_15_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3906
.L3898:
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_23_llvm_8907648313213695846,%d0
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
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_7aa7cc063bac28b70059e676a9c053e2_17_llvm_8907648313213695846,36(%sp)
	jra .L3907
	.size	f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-524
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3909:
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
	jne .L4022
.L3911:
	movem.l -564(%a5),#23804
	unlk %a5
	rts
.L4022:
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
	jsr f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3912
	cmp.b #8,%d2
	jne .L3911
	pea 255.w
	pea 18.w
	pea g_anon_c39e5bc931c081e48198910bf7f72f7f_21
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	lea (24,%sp),%sp
	moveq #2,%d0
	move.l -504(%a5),%a0
	cmp.l 40(%a0),%d0
	jcc .L3913
	move.l 36(%a0),%a0
	move.b 2(%a0),%d5
	jeq .L3911
	and.l #255,%d5
	clr.l %d3
	lea f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language,%a3
	move.l -504(%a5),%a4
.L3916:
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
	jeq .L3911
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
	jne .L3916
	jra .L3911
.L3912:
	lea g__RNvNtCslx27IpcXU2u_10amiga_game5check5RIGHT,%a4
	sub.l %a3,%a3
	clr.l -496(%a5)
.L3917:
	move.l %a3,%d1
	lsr.l #1,%d1
	mulu.l #2454267027,%d0:%d1
	bfexts %d0{#14:#16},%d0
	lea g__RNvNtCslx27IpcXU2u_10amiga_game5check5ASKED(%d0.l*4),%a0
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
	lea g__RNvNtCslx27IpcXU2u_10amiga_game5check5ASKED(%d0.l*4),%a0
	move.l (%a0),%d3
	tst.l %d3
	jeq .L3985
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
	jne .L3919
	moveq #-1,%d4
	cmp.l %d3,%d4
	jne .L3919
	move.l %d0,%d1
	add.l %d2,%d1
	lsl.l #5,%d0
	move.l %d0,%d5
	sub.l %d1,%d5
	moveq #1,%d7
	move.l %d7,-524(%a5)
	clr.l -520(%a5)
.L3920:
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
	jmi .L3925
.L4031:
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
	jmi .L3927
.L4032:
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
	jne .L3917
.L4033:
	clr.l %d3
	clr.l %d5
	lea (-160,%a5),%a3
	lea memset,%a6
	lea (-160,%a5),%a0
	move.l %a0,-520(%a5)
.L3929:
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
.L3930:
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
.L3931:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3931
	move.l %d3,%d0
	add.l %d4,%d0
	cmp.l #160,%d0
	jhi .L3933
	cmp.l %d4,%d0
	jcs .L3933
	cmp.l -516(%a5),%d2
	jhi .L4023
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
.L3936:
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
	jne .L3937
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3936
.L3938:
	cmp.w #160,%a1
	jhi .L4024
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L4025
.L3940:
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3930
.L4035:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3929
	move.l -496(%a5),%d0
	add.l %d5,%d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+220
	lea stack,%a0
	clr.l %d0
.L3932:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L4026
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3932
	move.w #10240,%d0
.L3945:
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 14(%a4),%d0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_25,%a0
	clr.l %d1
	lea (f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
.L3946:
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3947
.L3952:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4027
.L3948:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3961
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,%a2
	jsr (%a2)
	move.l 26(%a4),%d0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 30(%a4),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_27,%a0
	clr.l %d1
.L3954:
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3955
.L3960:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4028
.L3956:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3961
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
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846(%d0.l*2),%a4
	move.w 168(%a4),%d3
	move.w 152(%a4),%d1
	clr.l -260(%a5)
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_28,%a0
	lea (24,%sp),%sp
	clr.l %d0
.L3962:
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3963
	move.b (%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3963:
	addq.l #1,%a0
	cmp.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_28+38,%a0
	jne .L3962
	and.l #65535,%d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	tst.w %d1
	jne .L3964
	moveq #1,%d1
.L3964:
	and.l #65535,%d1
	divu.l %d1,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3961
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
	move.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+226,%d0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_29,%a0
	clr.l %d1
.L3965:
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3966
.L3971:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4029
.L3967:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3961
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
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+222,%a0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_33,-352(%a5)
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
.L3972:
	move.l 4(%a4),%d0
	jne .L3973
.L3977:
	move.l 8(%a4),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	lea (12,%a4),%a4
	addq.l #8,%sp
	cmp.l -520(%a5),%a4
	jne .L3972
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3961
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -500(%a5),%a0
	move.l (%a0),-(%sp)
	move.l -504(%a5),%a1
	move.l (%a1),-(%sp)
	move.l -508(%a5),-(%sp)
	jsr (%a2)
	move.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+220,%d1
	move.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+224,%d0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_34,%a0
	clr.l %d1
.L3978:
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jne .L3979
.L3984:
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L4030
.L3980:
	move.l -260(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3961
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
.L3985:
	clr.l -524(%a5)
	clr.l %d5
	moveq #32,%d6
	move.l %d6,-520(%a5)
.L3918:
	tst.l %d2
	jne .L3920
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
	jpl .L4031
.L3925:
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
	jpl .L4032
.L3927:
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
	jne .L3917
	jra .L4033
.L3919:
	move.l %d2,%d1
	divs.l %d3,%d1
	add.l %d1,%d0
	move.l %d0,%d5
	lsl.l #5,%d5
	sub.l %d0,%d5
	move.w %d2,%d0
	moveq #-1,%d4
	cmp.l %d3,%d4
	jeq .L3921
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
	jeq .L3922
	move.w %d2,%a0
	ext.l %d1
	move.l %a0,%d4
	divsl.l %d1,%d1:%d4
	add.l %d1,%d0
.L3922:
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
	jra .L3918
.L3921:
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
	jra .L3918
.L4025:
	move.l %a4,%d1
	add.l %d3,%d1
.L3941:
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jne .L4034
.L3942:
	addq.l #1,%a4
	cmp.l %d1,%a4
	jeq .L3940
	move.b (%a4),%d0
	cmp.b %d0,%d3
	jeq .L3942
.L4034:
	addq.l #1,%d5
	addq.l #8,-492(%a5)
	move.l -520(%a5),%a1
	cmp.l -492(%a5),%a1
	jne .L3930
	jra .L4035
.L3937:
	addq.l #1,%d5
	jra .L3938
.L4026:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a6)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a4
	move.l 14(%a4),%d0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a4),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_25,%a0
	clr.l %d1
	lea (f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0),%a3
	jra .L3946
.L3947:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3950:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3951
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3951:
	cmp.l %d1,%a0
	jne .L3950
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3948
.L4027:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -400(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3952
	jra .L3947
.L3955:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3958:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3959
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3959:
	cmp.l %d1,%a0
	jne .L3958
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3956
.L4028:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -424(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3960
	jra .L3955
.L3966:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3969:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3970
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3970:
	cmp.l %d1,%a0
	jne .L3969
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3967
.L4029:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -448(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3971
	jra .L3966
.L3973:
	move.l (%a4),%a0
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3975:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3976
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3976:
	cmp.l %d1,%a0
	jne .L3975
	jra .L3977
.L3979:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3982:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3983
	move.b -1(%a0),-340(%a5,%d0.l)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3983:
	cmp.l %d1,%a0
	jne .L3982
	move.l 8(%a1),-(%sp)
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3980
.L4030:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea -472(%a5,%d1.l),%a1
	tst.l %d0
	jeq .L3984
	jra .L3979
.L4024:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4023:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3933:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3913:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3961:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L4037:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L4038
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L4038
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L4043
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
.L4038:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4043:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game:
	link.w %a5,#-48
	movem.l #14370,-(%sp)
	move.l 8(%a5),%a2
	move.b 23(%a5),%d3
.L4045:
	move.w g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+16
	clr.w %d2
	move.b %d3,%d2
	move.w %d2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes
	move.l %d0,-48(%a5)
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+2
	move.b 72(%a2),%d1
	addq.l #8,%sp
	cmp.b #2,%d1
	jeq .L4065
	move.l 74(%a2),%d0
	move.w #2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
	cmp.l -48(%a5),%d0
	jne .L4047
	move.b 73(%a2),%d0
.L4048:
	cmp.b #1,%d1
	jne .L4058
.L4068:
	cmp.b %d0,%d3
	jeq .L4066
.L4058:
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
.L4051:
	move.w %d2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+14
	movem.l -68(%a5),#17436
	unlk %a5
	rts
.L4065:
	move.w #2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
.L4047:
	tst.l 12(%a5)
	jne .L4060
	tst.l 16(%a5)
	jeq .L4067
	move.l 16(%a5),%a0
	move.w #14,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d4
	move.l %d4,-12(%a5)
	lea (-12,%a5),%a0
	move.l 16(%a5),%a1
	move.l -12(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-16(%a5)
	lea (-16,%a5),%a0
	move.l 16(%a5),%a1
	move.l -16(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L4055
	move.l 16(%a5),%a0
	move.l 32(%a0),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jne .L4057
	move.l 16(%a5),%a0
	move.w #5,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-20(%a5)
	lea (-20,%a5),%a0
	move.l 16(%a5),%a1
	move.l -20(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-24(%a5)
	lea (-24,%a5),%a0
	move.l 16(%a5),%a1
	move.l -24(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	sne %d0
	ext.w %d0
	neg.w %d0
.L4054:
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+18
	move.l 86(%a2),-44(%a5)
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 11.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-40,%a5),%a0
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-40(%a5)
	jne .L4058
.L4069:
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 22.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-38,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-38(%a5)
	jne .L4058
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 33.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-36,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-36(%a5)
	jne .L4058
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 44.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-34,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-34(%a5)
	jne .L4058
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 55.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-32,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-32(%a5)
	jne .L4058
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 66.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-30,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-30(%a5)
	jne .L4058
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 77.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-28,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-28(%a5)
	jne .L4058
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 88.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-26,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-26(%a5)
	jne .L4058
	move.l 82(%a2),-(%sp)
	move.l 78(%a2),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	pea 512.w
	move.l -44(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	jsr f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECslx27IpcXU2u_10amiga_game
	lea (32,%sp),%sp
	cmp.l #65535,%d0
	jhi .L4058
	bfextu %d0{#16:#8},%d1
	move.w %d0,72(%a2)
	move.l -48(%a5),74(%a2)
	cmp.b #1,%d1
	jne .L4058
	jra .L4068
.L4060:
	move.w #1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
	clr.w %d0
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+18
	move.l 86(%a2),-44(%a5)
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 11.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-40,%a5),%a0
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-40(%a5)
	jne .L4058
	jra .L4069
.L4066:
	move.b %d0,94(%a2)
	moveq #1,%d0
	move.w %d2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+14
	movem.l -68(%a5),#17436
	unlk %a5
	rts
.L4067:
	clr.w g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L4051
.L4055:
	clr.w g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
.L4057:
	move.l 16(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L4051
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game:
	lea (-32,%sp),%sp
	movem.l #8244,-(%sp)
	move.l %a0,%a2
	move.l 52(%sp),%a5
	move.b 71(%sp),18(%sp)
.L4071:
	move.l 60(%sp),-(%sp)
	move.l 82(%a5),-(%sp)
	move.l 78(%a5),-(%sp)
	lea (44,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.b 61(%sp),%d2
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L4074
	move.l 32(%sp),22(%sp)
	tst.b 18(%sp)
	jne .L4075
	move.l 36(%sp),18(%sp)
	clr.b 27(%sp)
	btst #0,46(%sp)
	jeq .L4075
	clr.l %d0
	move.w 40(%sp),%d0
	move.l %d0,28(%sp)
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
	pea 86(%a5)
	move.l 84(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask
	lea (36,%sp),%sp
	st %d0
.L4072:
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L4074:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L4075:
	move.l 22(%sp),18(%sp)
	move.b #1,27(%sp)
	clr.l %d0
	move.w 40(%sp),%d0
	move.l %d0,28(%sp)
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
	pea 86(%a5)
	move.l 84(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask
	lea (36,%sp),%sp
	st %d0
	jra .L4072
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5begin_llvm_2143226206423218491,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5begin_llvm_2143226206423218491, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5begin_llvm_2143226206423218491:
	link.w %a5,#-28
	movem.l #12336,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L4080:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a3
	move.l 88(%a3),-(%sp)
	move.l 84(%a3),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L4081
	cmp.b #10,%d0
	jeq .L4081
	sub.l %a1,%a1
.L4082:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L4083
	move.w %d2,%d3
	move.l 8(%a5),%a3
	lea 104(%a3,%d3.w*4),%a0
	tst.l (%a0)
	jeq .L4126
.L4085:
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
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4090
.L4127:
	move.b -17(%a5),-27(%a5)
.L4091:
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L4081:
	move.b -2(%a5),%d3
	and.b #1,%d3
	move.w %d3,%a1
	jeq .L4082
	move.l -16(%a5),%d1
	jra .L4082
.L4126:
	addq.l #7,%d1
	and.w #65528,%d1
	cmp.b #8,%d0
	jeq .L4087
	cmp.b #9,%d0
	jeq .L4087
	move.l 12(%a5),%a3
	move.l 30(%a3),-26(%a5)
	move.l 26(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L4088
	move.l 12(%a5),%a3
	move.l 22(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,30(%a3)
	tst.l %d0
	jeq .L4088
.L4123:
	add.l -26(%a5),%d0
.L4092:
	move.l %d0,(%a0)
.L4128:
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
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4127
.L4090:
	move.l 8(%a5),%a3
	move.w #1,(%a3)
	move.l %d2,2(%a3)
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L4087:
	move.l 12(%a5),%a3
	move.l 18(%a3),-26(%a5)
	move.l 14(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L4093
	move.l 12(%a5),%a3
	move.l 10(%a3),%d0
	move.l -26(%a5),%d3
	add.l %d1,%d3
	move.l %d3,18(%a3)
	tst.l %d0
	jne .L4123
.L4093:
	move.l 12(%a5),%a3
	move.l 22(%a3),%d0
	cmp.l #2097151,%d0
	jhi .L4095
	move.l 30(%a3),-26(%a5)
	move.l 26(%a3),%d3
	sub.l -26(%a5),%d3
	cmp.l %d1,%d3
	jcs .L4095
	add.l -26(%a5),%d1
	move.l %d1,30(%a3)
	tst.l %d0
	jne .L4123
.L4095:
	move.l 8(%a5),%a3
	move.b #2,361(%a3,%d2.l)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -27(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -44(%a5),#3084
	unlk %a5
	rts
.L4088:
	move.l 12(%a5),%a3
	move.l 18(%a3),-26(%a5)
	move.l 14(%a3),%d0
	sub.l -26(%a5),%d0
	cmp.l %d1,%d0
	jcs .L4095
	move.l 12(%a5),%a3
	move.l 10(%a3),%d0
	add.l -26(%a5),%d1
	move.l %d1,18(%a3)
	tst.l %d0
	jeq .L4095
	add.l -26(%a5),%d0
	move.l %d0,(%a0)
	jra .L4128
.L4083:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5begin_llvm_2143226206423218491, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5begin_llvm_2143226206423218491
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-60(%a5)
.L4130:
	tst.w (%a2)
	jne .L4131
	move.l 84(%a2),-56(%a5)
	move.l 88(%a2),-52(%a5)
	moveq #9,%d0
	cmp.l -52(%a5),%d0
	jcc .L4132
	move.l -56(%a5),%a0
	move.b 9(%a0),%d0
	jne .L4182
.L4133:
	move.b 360(%a2),%d0
	and.b #1,%d0
	clr.b 360(%a2)
	tst.b %d0
	jeq .L4129
	move.l -60(%a5),%a0
	tst.l 2(%a0)
	jne .L4129
	move.l 6(%a0),%d0
	jeq .L4129
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
.L4131:
	clr.l -(%sp)
	pea 1024.w
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L4129
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L4154:
.L4129:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4182:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	lea (424,%a2),%a0
	clr.l -64(%a5)
.L4135:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L4183
.L4137:
	cmp.l %d2,%d1
	jeq .L4133
.L4136:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L4135
.L4142:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_3_llvm_2143226206423218491
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4183:
	tst.b -64(%a0)
	jne .L4137
	move.l %d2,-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4155
	cmp.b #9,%d0
	jne .L4184
	btst #0,102(%a2)
	jeq .L4156
	move.b -5(%a5),%d0
	cmp.b 103(%a2),%d0
	jeq .L4157
.L4156:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L4138:
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jls .L4140
	move.b 102(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 103(%a2),-35(%a5)
	move.l -64(%a5),%a0
	lea 424(%a2,%a0.l),%a0
	move.l %a0,-48(%a5)
.L4141:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L4142
	move.l -48(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-48(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L4185
.L4143:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4141
.L4140:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 356(%a2),%d0
	jcs .L4129
	move.l %d2,-(%sp)
	move.l -60(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5begin_llvm_2143226206423218491
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L4129
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L4152
	tst.b 361(%a2,%d2.l)
	jne .L4129
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L4149:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4184:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L4138
.L4185:
	move.l -48(%a5),%a0
	tst.b -64(%a0)
	jne .L4143
	move.l -64(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4158
	cmp.b #9,%d0
	jne .L4159
	tst.b -36(%a5)
	jeq .L4161
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L4186
.L4161:
	moveq #3,%d0
.L4146:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L4143
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4141
	jra .L4140
.L4157:
	clr.l -40(%a5)
	jra .L4138
.L4186:
	clr.l %d0
.L4144:
	cmp.l -40(%a5),%d0
	jge .L4146
	move.l -64(%a5),%d2
	jra .L4146
.L4155:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L4138
.L4159:
	moveq #2,%d0
	jra .L4144
.L4158:
	moveq #1,%d0
	jra .L4144
.L4152:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4132:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L4188:
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L4189
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4211
	move.l 28(%sp),%a0
	lea 361(%a0,%a5.l),%a0
	move.l %a0,6(%sp)
.L4193:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L4194
	cmp.b #2,%d0
	jeq .L4195
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4212
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5begin_llvm_2143226206423218491
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L4193
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	clr.l %d0
.L4203:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4189:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	clr.l %d0
	jra .L4203
.L4194:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491
	addq.l #8,%sp
	tst.l %d0
	jeq .L4213
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4195:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	clr.l %d0
	jra .L4203
.L4212:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L4193
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	clr.l %d0
	jra .L4203
.L4213:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	clr.l %d0
	jra .L4203
.L4211:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_8_llvm_2143226206423218491
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both:
	link.w %a5,#-20
	movem.l #15392,-(%sp)
	move.w 22(%a5),%d2
.L4215:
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
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need,%a2
	jsr (%a2)
	move.l -8(%a5),%d5
	lea (24,%sp),%sp
	jeq .L4221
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
	jeq .L4222
	move.l %d5,(%a0)
	move.l -20(%a5),4(%a0)
	move.l %d0,8(%a0)
	move.l -12(%a5),12(%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4217:
.L4221:
	move.l 8(%a5),%a0
	move.w -4(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
.L4222:
	move.w -12(%a5),4(%a0)
	clr.l (%a0)
	movem.l -40(%a5),#1084
	unlk %a5
	rts
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store6unpack_llvm_2143226206423218491,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store6unpack_llvm_2143226206423218491, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store6unpack_llvm_2143226206423218491:
	link.w %a5,#-68
	movem.l #14336,-(%sp)
	move.l %a0,-66(%a5)
.L4224:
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
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491
	lea (16,%sp),%sp
	btst #0,-47(%a5)
	jne .L4247
	moveq #1,%d1
	clr.b -61(%a5)
.L4225:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4247:
	move.l -46(%a5),-56(%a5)
	move.l -56(%a5),-(%sp)
	move.l 8(%a5),%a0
	move.l 88(%a0),-(%sp)
	move.l 84(%a0),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),-60(%a5)
	lea (16,%sp),%sp
	move.l -60(%a5),%a1
	cmp.l 32(%a5),%a1
	jls .L4248
	moveq #3,%d1
.L4252:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4248:
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -36(%a5)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need
	move.l -36(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4249
	move.l -32(%a5),%d1
	btst #0,-2(%a5)
	jne .L4250
	cmp.l -60(%a5),%d1
	jne .L4232
	move.l -60(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l 28(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4231:
	st %d1
.L4253:
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4249:
	move.b -32(%a5),%d1
	jeq .L4227
	move.b -31(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4227:
	move.l 8(%a5),%a0
	tst.w (%a0)
	jeq .L4251
	pea 1.w
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	lea (-52,%a5),%a0
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4step_llvm_2143226206423218491,%a1
	jsr (%a1)
	move.b -52(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4227
	move.b -51(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4250:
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
	jsr f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	cmp.w #1,-42(%a5)
	jeq .L4231
	moveq #3,%d1
	jra .L4252
.L4251:
	move.b #1,360(%a0)
	clr.l -(%sp)
	move.l 28(%a5),-(%sp)
	move.l -56(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a0)
	lea (-50,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCslx27IpcXU2u_10amiga_game
	move.b -50(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #-1,%d1
	jeq .L4234
	move.b -49(%a5),-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4234:
	pea 1.w
	pea 11264.w
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCslx27IpcXU2u_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4235
	btst #0,%d0
	jeq .L4234
	st %d1
	jra .L4253
.L4235:
	move.b %d0,-61(%a5)
	move.l -66(%a5),%a0
	move.b %d1,(%a0)
	move.b -61(%a5),1(%a0)
	move.l %a0,%d0
	movem.l -80(%a5),#28
	unlk %a5
	rts
.L4232:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store6unpack_llvm_2143226206423218491, .-f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store6unpack_llvm_2143226206423218491
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4255:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free
	move.b %d0,%d3
	lea (20,%sp),%sp
	jeq .L4289
.L4254:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4289:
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
	jeq .L4254
	move.l 82(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 82(%sp),%d0
	jcc .L4257
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4257:
	move.l 8(%a6),88(%sp)
	move.l (%a6),%a4
	move.l 4(%a6),%d4
	move.l %d2,74(%sp)
	lea (224,%sp),%a3
	move.l %d2,%a2
	clr.l %d6
	move.l 88(%sp),%d7
	sub.l %d2,%d7
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far,%a5
	move.l %a6,50(%sp)
	move.l %d7,%a6
	move.l 70(%sp),%d7
.L4258:
	addq.l #1,%d6
	pea (%a6,%a2.l)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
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
	jne .L4258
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
.L4259:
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
.L4256:
.L4260:
	cmp.l %d3,%d4
	jls .L4261
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4261
	move.l (%a2),%d0
	addq.l #4,%a2
	clr.l %d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4266
	cmp.l %d5,%d6
	jeq .L4264
	move.l %d5,%d1
	muls.l 12(%a6),%d1
	add.l 16(%a6),%d1
	moveq #0,%d0
	not.b %d0
	and.l %d6,%d0
	add.l %d1,%d0
	cmp.l 4(%a6),%d0
	jcc .L4265
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4266
.L4264:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4290
	cmp.b #1,%d0
	jeq .L4270
.L4266:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4260
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 82(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4259
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4290:
	move.l 74(%sp),-(%sp)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	lea (12,%sp),%sp
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.w %d0
	swap %d0
	move.l %d0,-(%sp)
	move.l 78(%sp),-(%sp)
	move.l 66(%sp),-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free
	lea (20,%sp),%sp
	tst.b %d0
	jeq .L4269
	move.b #1,96(%sp,%d5.l)
.L4270:
	move.b (%a3),%d0
	jeq .L4291
	cmp.b #1,%d0
	jne .L4266
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4266
.L4269:
	move.b #2,96(%sp,%d5.l)
	jra .L4266
.L4291:
	move.l 92(%sp),%a0
	pea (%a0,%a2.l)
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free
	lea (20,%sp),%sp
	tst.b %d0
	jeq .L4292
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 87(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4266
.L4292:
	move.b #2,(%a3)
	jra .L4266
.L4261:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4265:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_14_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route:
	link.w %a5,#-96
	movem.l #14368,-(%sp)
	move.w 18(%a5),-92(%a5)
	move.w 22(%a5),-88(%a5)
	move.w 26(%a5),%d3
	move.w 30(%a5),%d4
.L4294:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4314
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4296
.L4299:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4297:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4296:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4315
	clr.w -84(%a5)
.L4298:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4316
.L4306:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4300:
	clr.w -68(%a5)
	clr.w -48(%a5)
	pea -68(%a5)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	pea -48(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest
	move.w -48(%a5),%d2
	lea (20,%sp),%sp
	btst #0,%d2
	jeq .L4303
	clr.l %d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4304:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L4297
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest
	move.w -48(%a5),%d2
	lea (20,%sp),%sp
	btst #0,%d2
	jne .L4304
.L4303:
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
.L4316:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L4297
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4300
.L4315:
	clr.w -58(%a5)
	pea -58(%a5)
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest
	lea (20,%sp),%sp
	btst #0,-33(%a5)
	jeq .L4299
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
	jeq .L4306
	jra .L4316
.L4314:
	pea g_anon_b85215ae8d6b7898386600af2b578148_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4318:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4319
	move.l %d5,%d0
.L4319:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4317
	cmp.l %d0,%d4
	jcc .L4317
.L4322:
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	lea 2000(%a2,%d1.l),%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4323
.L4327:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	clr.l %d2
	move.w %a1,%d2
	clr.l %d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4324
	cmp.w #2000,%d1
	jhi .L4324
	cmp.l %d2,%d3
	jeq .L4339
	cmp.b #32,(%a2,%d2.l)
	jne .L4317
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4317
	cmp.l %d4,%d0
	jhi .L4327
.L4317:
	movem.l (%sp)+,#1084
	rts
.L4323:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4339:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_43_llvm_8907648313213695846
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4324:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_45_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear:
	lea (-16,%sp),%sp
	movem.l #12294,-(%sp)
.L4341:
	clr.l -(%sp)
	clr.l %d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 48(%sp),-(%sp)
	lea (42,%sp),%a6
	move.l %a6,%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491
	lea (16,%sp),%sp
	btst #0,27(%sp)
	jne .L4363
.L4343:
.L4340:
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4363:
	move.l 28(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491
	addq.l #8,%sp
	move.l %d0,%a5
	move.l %d1,18(%sp)
	tst.l %a5
	jeq .L4340
	moveq #4,%d1
	move.l %d1,26(%sp)
	move.l 26(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4344
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4364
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
	jhi .L4365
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
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4352
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42,%a6
	cmp.w %a6,%d2
	jeq .L4353
	sub.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+24,%a0
	sub.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+38,%a6
	move.w %a6,%d3
	cmp.w %a0,%d3
	jcs .L4366
	sub.l %a0,%a0
	lea (16,%a0),%a0
.L4347:
.L4350:
	move.w %a1,%d2
	tst.b %d2
	jeq .L4354
.L4367:
	move.l %d0,%d3
	muls.l %d1,%d3
	mulu.l #3968460647,%d2:%d3
	moveq #12,%d3
	lsr.l %d3,%d2
	move.l %d2,%a1
	addq.w #3,%a1
.L4351:
	move.l %a5,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12(%a0)
.L4344:
	moveq #4,%d0
	move.l %d0,22(%sp)
	lea (22,%sp),%a0
	move.l 22(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#24588
	lea (16,%sp),%sp
	rts
.L4352:
	move.w #16,%a0
	move.w %a1,%d2
	tst.b %d2
	jne .L4367
.L4354:
	move.w #2,%a1
	move.l %a5,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER(%a0)
	move.l 18(%sp),g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4(%a0)
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8(%a0)
	move.w %a1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+10(%a0)
	addq.l #1,%d1
	muls.l %d0,%d1
	mulu.l #3968460647,%d0:%d1
	moveq #12,%d1
	lsr.l %d1,%d0
	addq.w #3,%d0
	move.w %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12(%a0)
	jra .L4344
.L4353:
	move.w #30,%a0
	jra .L4350
.L4366:
	move.w #14,%a0
	lea (16,%a0),%a0
	jra .L4350
.L4364:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4365:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4369:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4370
	cmp.l %a1,%d0
	jcc .L4372
	move.b (%a0,%d0.l),%d3
.L4374:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4375:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4376
.L4381:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4377:
.L4370:
	cmp.l %a1,%d0
	jcs .L4373
.L4372:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4381
.L4376:
	btst #0,%d1
	jeq .L4382
.L4378:
	move.w 4(%a2),-8(%a5)
	move.w 2(%a2),-2(%a5)
	pea -2(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a0
	jsr (%a0)
	move.w -2(%a5),-6(%a5)
	move.w -8(%a5),-4(%a5)
	pea -4(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a1
	jsr (%a1)
	move.w -6(%a5),2(%a2)
	move.w -4(%a5),4(%a2)
	lea (16,%sp),%sp
.L4383:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4373:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4375
.L4382:
	move.w #1,(%a2)
	clr.w 2(%a2)
	clr.w 4(%a2)
	move.w 4(%a2),-8(%a5)
	move.w 2(%a2),-2(%a5)
	pea -2(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a0
	jsr (%a0)
	move.w -2(%a5),-6(%a5)
	move.w -8(%a5),-4(%a5)
	pea -4(%a5)
	move.l 8(%a5),-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a1
	jsr (%a1)
	move.w -6(%a5),2(%a2)
	move.w -4(%a5),4(%a2)
	lea (16,%sp),%sp
	jra .L4383
	.size	f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, .-f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to:
	lea (-84,%sp),%sp
	movem.l #15422,-(%sp)
	move.l %a0,%a5
	move.l 124(%sp),%a0
	move.w 134(%sp),%a6
	move.w 138(%sp),36(%sp)
	move.b 143(%sp),39(%sp)
	move.b 147(%sp),%d5
.L4385:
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
	jne .L4386
.L4400:
	clr.w %d0
.L4387:
	move.w %d0,(%a5)
	move.l %d2,2(%a5)
	move.l %a5,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4386:
	move.l 2324(%a0),%a3
	move.l 2328(%a0),%d3
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	lea (98,%sp),%a2
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w 110(%sp),%d0
	lea (16,%sp),%sp
	cmp.l %d3,%d0
	jhi .L4411
	sub.l %d0,%d3
	move.l %d3,-(%sp)
	pea (%a3,%d0.l)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	lea (36,%sp),%sp
	tst.b %d5
	jeq .L4389
	btst #0,79(%sp)
	jne .L4390
	btst #0,73(%sp)
	jne .L4412
	tst.w 66(%sp)
	jeq .L4399
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4398:
	cmp.w %a6,%d0
	jne .L4399
	cmp.w 36(%sp),%d1
	jeq .L4389
.L4399:
	move.w #1,78(%sp)
	move.w %a6,80(%sp)
	move.w 36(%sp),82(%sp)
.L4389:
	lea (46,%sp),%a3
	move.l 66(%sp),(%a3)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	moveq #40,%d5
	add.l %sp,%d5
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next,%a6
.L4392:
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4393
	cmp.w 42(%sp),%d3
	jne .L4394
	cmp.w 44(%sp),%d4
	jeq .L4392
.L4394:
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
.L4393:
	move.w #2,(%a4)
	cmp.b #-1,39(%sp)
	jeq .L4400
	move.b 39(%sp),71(%a4)
	clr.w %d0
	jra .L4387
.L4390:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4398
.L4412:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4398
.L4411:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #15934,-(%sp)
	move.l 192(%sp),%a5
	move.b 199(%sp),%d5
	move.b 203(%sp),%d4
.L4414:
	cmp.b #2,%d5
	jeq .L4445
	move.l 538(%a5),%d2
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_16,50(%sp)
	moveq #46,%d6
	move.l %d6,54(%sp)
	clr.b 58(%sp)
	moveq #50,%d1
	add.l %sp,%d1
	move.l %d1,108(%sp)
	moveq #1,%d0
	move.l %d0,112(%sp)
	clr.w 106(%sp)
	move.b #2,104(%sp)
	moveq #12,%d3
	lea (104,%sp),%a3
	lea f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4417:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4417
	moveq #50,%d3
	add.l %sp,%d3
.L4418:
	move.l 530(%a5),%a4
	addq.l #2,%a4
	move.l 530(%a5),%a3
	addq.l #6,%a3
	tst.l (%a4)
	jne .L4424
	move.l (%a3),%d0
	jeq .L4424
	move.l %d0,-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L4424:
	move.l 534(%a5),%d6
	addq.l #6,%d6
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game,%a6
.L4425:
	move.w #50,%a0
.L4427:
	move.l (%a5),%d1
.L4426:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4426
	subq.l #1,%a0
	tst.l %a0
	jne .L4427
	cmp.b #2,%d5
	jne .L4428
	move.l %d4,-(%sp)
	move.l (%a3),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846,%a1
	lea (16,%sp),%sp
.L4429:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+24,%a0
	jne .L4429
	tst.b %d0
	jeq .L4425
.L4428:
	clr.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+254
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_17,40(%sp)
	moveq #35,%d0
	move.l %d0,44(%sp)
	clr.b 48(%sp)
	moveq #40,%d1
	add.l %sp,%d1
	move.l %d1,54(%sp)
	moveq #1,%d1
	move.l %d1,58(%sp)
	clr.w 52(%sp)
	move.b #2,50(%sp)
	moveq #12,%d4
.L4430:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4430
	movem.l (%sp)+,#31868
	lea (148,%sp),%sp
	rts
.L4445:
	lea (104,%sp),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_14,%a0
	lea (12,%sp),%sp
	clr.l %d0
.L4416:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4419
	move.b (%a0),104(%sp,%d0.l)
	move.l 184(%sp),%d0
	addq.l #1,%d0
	move.l %d0,184(%sp)
.L4419:
	addq.l #1,%a0
	cmp.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_14+12,%a0
	jne .L4416
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a3,-(%sp)
	jsr (f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 192(%sp),%d0
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_15,%a0
	addq.l #8,%sp
.L4420:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4421
	move.b (%a0),104(%sp,%d0.l)
	move.l 184(%sp),%d0
	addq.l #1,%d0
	move.l %d0,184(%sp)
.L4421:
	addq.l #1,%a0
	cmp.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_15+16,%a0
	jne .L4420
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4446
	move.l 538(%a5),%d2
	lea (104,%sp),%a0
	move.l %a0,40(%sp)
	move.l %d0,44(%sp)
	clr.b 48(%sp)
	moveq #40,%d0
	add.l %sp,%d0
	move.l %d0,54(%sp)
	moveq #1,%d3
	move.l %d3,58(%sp)
	clr.w 52(%sp)
	move.b #2,50(%sp)
	moveq #12,%d6
	lea f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #50,%d3
	add.l %sp,%d3
.L4423:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4423
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+254
	jra .L4418
.L4446:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L4448:
	move.l 530(%a2),%a0
	clr.l -(%sp)
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCslx27IpcXU2u_10amiga_game
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L4452
.L4449:
	move.l (%sp)+,%a2
	rts
.L4452:
	clr.l -(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l (%sp)+,%a2
	rts
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.b 19(%a5),%d1
	move.w 22(%a5),-168(%a5)
.L4454:
	cmp.b #7,%d1
	jhi .L4460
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
	jeq .L4460
	move.w -168(%a5),%d3
	bfextu %d3{#16:#8},%d2
	move.b %d2,-159(%a5)
	bftst %d3{#16:#8}
	jeq .L4456
	cmp.b #2,%d2
	jne .L4460
	cmp.b #7,-167(%a5)
	jhi .L4460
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
	jeq .L4527
.L4458:
.L4459:
.L4460:
	moveq #2,%d0
.L4461:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4456:
	move.l 12(%a5),%a0
	move.l 2324(%a0),-162(%a5)
	move.l 2328(%a0),-166(%a5)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	pea -114(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -102(%a5),%d0
	lea (16,%sp),%sp
	cmp.b -167(%a5),%d0
	jhi .L4460
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4460
	move.w -168(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	pea -60(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -60(%a5),%d1
	move.w -58(%a5),%d0
	move.w %d1,%a0
	lea (-2048,%a0),%a0
	lea (16,%sp),%sp
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4528
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4468:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d3
	cmp.w %a0,%d3
	jcs .L4469
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4470:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4530:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4527:
	cmp.b -167(%a5),%d1
	jne .L4529
	move.l -142(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4534:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -184(%a5),%d2
	move.l -180(%a5),%d3
	unlk %a5
	rts
.L4469:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4530
.L4528:
	lsl.w #4,%d1
	jra .L4468
.L4529:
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,%a1
	lea (%a1,%d0.l*8),%a1
	move.l %a1,%d0
	lsl.l #6,%d0
	move.l %d0,-138(%a5)
	jmi .L4531
.L4472:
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
	jlt .L4532
	move.l -142(%a5),%d1
.L4473:
	move.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l -166(%a5),%d2
	lsl.l #3,%d2
	move.l %d2,%a1
	sub.l -166(%a5),%a1
	cmp.l %d0,%a1
	jgt .L4474
	add.l %d1,%d1
	move.l -166(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l -166(%a5),%a1
	cmp.l %d1,%a1
	jle .L4474
	move.w -128(%a5),%a1
	move.l %a1,%d3
	sub.l -122(%a5),%d3
	move.l %d3,-118(%a5)
	jmi .L4533
	move.l -118(%a5),%d1
.L4475:
	move.l %d1,%d2
	lsl.l #2,%d2
	add.l %d2,%d1
	cmp.l %d1,%d0
	jle .L4474
	move.w -158(%a5),%d3
	cmp.w -130(%a5),%d3
	jne .L4510
	move.w -128(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4510
	st -159(%a5)
.L4476:
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4542:
	clr.b %d0
	jra .L4534
.L4531:
	add.l #255,%d0
	jra .L4472
.L4474:
	move.l -150(%a5),-(%sp)
	move.l -154(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -154(%a5),%d0
	jhi .L4535
	move.l -154(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -146(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -142(%a5)
	jlt .L4536
.L4484:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-67(%a5)
	jeq .L4485
	move.w -66(%a5),-166(%a5)
	move.w -64(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
.L4488:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -150(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-150(%a5)
	move.l -138(%a5),%d0
	jmi .L4537
.L4489:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jlt .L4538
.L4495:
	move.w -158(%a5),%d2
	cmp.w -166(%a5),%d2
	jne .L4511
	move.w -170(%a5),%d3
	cmp.w -154(%a5),%d3
	jne .L4511
	st -159(%a5)
.L4496:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
.L4540:
	clr.b %d0
	jra .L4534
.L4537:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-138(%a5)
	cmp.l -150(%a5),%d0
	jge .L4495
	jra .L4538
.L4536:
	move.l -166(%a5),%d2
	neg.l %d2
	move.l %d2,-134(%a5)
	jra .L4484
.L4538:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-87(%a5)
	jeq .L4491
	move.w -86(%a5),-130(%a5)
	move.w -84(%a5),-128(%a5)
	clr.l %d3
	move.w -128(%a5),%d3
	move.l %d3,-146(%a5)
	clr.l %d2
	move.w -130(%a5),%d2
	move.l %d2,-142(%a5)
.L4494:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -118(%a5),-(%sp)
	clr.w -(%sp)
	move.l -146(%a5),-(%sp)
	move.l -142(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	add.l -138(%a5),%d0
	cmp.l -150(%a5),%d0
	jge .L4495
	move.w -128(%a5),-154(%a5)
	move.w -130(%a5),-166(%a5)
	jra .L4495
.L4485:
	btst #0,-73(%a5)
	jeq .L4487
	move.w -72(%a5),-166(%a5)
	move.w -70(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4488
.L4511:
	move.w -166(%a5),%a1
	move.l -126(%a5),%d1
	sub.l %a1,%d1
	move.w -154(%a5),%a0
	move.l -122(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4539
	tst.l %d0
	jlt .L4502
	cmp.l %d1,%d0
	jls .L4509
.L4500:
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
.L4541:
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4540
.L4502:
	sub.l -122(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4500
.L4509:
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -166(%a5),(%a0)
	move.w -154(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4540
.L4487:
	btst #0,-79(%a5)
	jeq .L4506
	move.w -78(%a5),-166(%a5)
	move.w -76(%a5),-154(%a5)
	clr.l %d1
	move.w -154(%a5),%d1
	clr.l %d0
	move.w -166(%a5),%d0
	jra .L4488
.L4532:
	move.l -126(%a5),%d1
	sub.l %a0,%d1
	jra .L4473
.L4506:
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-150(%a5)
	move.l -138(%a5),%d0
	jpl .L4489
	jra .L4537
.L4539:
	sub.l -126(%a5),%a1
	tst.l %d0
	jlt .L4499
	cmp.l %d0,%a1
	jcc .L4496
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4541
.L4491:
	btst #0,-93(%a5)
	jeq .L4493
	move.w -92(%a5),-130(%a5)
	move.w -90(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4494
.L4493:
	btst #0,-99(%a5)
	jeq .L4494
	move.w -98(%a5),-130(%a5)
	move.w -96(%a5),-128(%a5)
	clr.l %d2
	move.w -128(%a5),%d2
	move.l %d2,-146(%a5)
	clr.l %d3
	move.w -130(%a5),%d3
	move.l %d3,-142(%a5)
	jra .L4494
.L4533:
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	jra .L4475
.L4499:
	sub.l -122(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4496
	bfextu %d0{#0:#1},%d0
	move.b %d0,-159(%a5)
	jra .L4541
.L4510:
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	move.l -122(%a5),%d1
	sub.l %a1,%d1
	tst.l %d0
	jlt .L4478
	move.l %d0,-142(%a5)
.L4478:
	tst.l %d1
	jlt .L4479
	move.l %d1,-118(%a5)
.L4479:
	move.l -142(%a5),%d3
	cmp.l -118(%a5),%d3
	jcc .L4480
	bfextu %d1{#0:#1},%d1
	move.b %d1,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4542
.L4480:
	tst.l %d0
	jlt .L4476
	move.b #3,-159(%a5)
	move.l 8(%a5),%a0
	move.w -130(%a5),(%a0)
	move.w -128(%a5),2(%a0)
	move.b -159(%a5),4(%a0)
	jra .L4542
.L4535:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval:
	lea (-48,%sp),%sp
	movem.l #14396,-(%sp)
	move.l 80(%sp),%a4
	move.l 88(%sp),%a2
.L4544:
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
	jls .L4558
	move.l (%a2),%a3
	sub.l %a5,%a5
.L4590:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4547
	cmp.b #8,%d0
	jhi .L4548
	and.l #255,%d0
	move.w .L4550(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4550:
	.word .L4547-.L4550
	.word .L4557-.L4550
	.word .L4556-.L4550
	.word .L4555-.L4550
	.word .L4554-.L4550
	.word .L4553-.L4550
	.word .L4552-.L4550
	.word .L4551-.L4550
	.word .L4549-.L4550
.L4547:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#15388
	lea (48,%sp),%sp
	rts
.L4551:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4558
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4607
.L4559:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4581
	lea 44(%sp,%a5.w*4),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4580:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4590
.L4558:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4552:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4558
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4608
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
	jls .L4558
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	extb.l %d0
	neg.l %d0
	jra .L4559
.L4556:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,36(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d3
	move.w 40(%sp),%d0
	swap %d0
	clr.w %d0
	or.w %d3,%d0
	addq.l #8,%sp
	jra .L4559
.L4557:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4558
	move.b (%a3,%a0.l),%d0
	extb.l %d0
	jra .L4559
.L4549:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d3
	cmp.l %d0,%d3
	jcs .L4609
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
	jhi .L4590
	jra .L4558
.L4554:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4558
	clr.l %d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4559
.L4553:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4558
	move.b (%a3,%a0.l),%d0
	clr.l %d1
	move.b %d0,%d1
	cmp.b #63,%d0
	jhi .L4610
	clr.l %d0
	move.b 1680(%a4,%d1.l),%d0
	jra .L4559
.L4555:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4558
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4611
	and.l #255,%d0
	lsl.l #2,%d0
	move.l 1776(%a4,%d0.l),%d0
	jra .L4559
.L4548:
	lea (-2,%a5),%a0
	moveq #7,%d4
	cmp.l %a0,%d4
	jcs .L4602
	lea 44(%sp,%a0.w*4),%a0
	move.l (%a0),30(%sp)
	move.w %a5,%d3
	ext.l %d3
	lsl.l #2,%d3
	move.l 40(%sp,%d3.l),%d3
	add.b #-9,%d0
	cmp.b #6,%d0
	jhi .L4571
	and.l #255,%d0
	move.w .L4573(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4573:
	.word .L4579-.L4573
	.word .L4578-.L4573
	.word .L4577-.L4573
	.word .L4576-.L4573
	.word .L4575-.L4573
	.word .L4574-.L4573
	.word .L4572-.L4573
.L4607:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	clr.l %d0
	move.b %d1,%d0
	jra .L4559
.L4574:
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
	jhi .L4590
	jra .L4558
.L4572:
	move.l 30(%sp),%d0
	add.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d4
	and.l %d4,%d3
	jmi .L4604
.L4585:
	subq.l #1,%a5
.L4612:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4590
	jra .L4558
.L4579:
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
	jhi .L4590
	jra .L4558
.L4578:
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
	jhi .L4590
	jra .L4558
.L4577:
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
	jhi .L4590
	jra .L4558
.L4576:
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
	jhi .L4590
	jra .L4558
.L4575:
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
	jhi .L4590
	jra .L4558
.L4571:
	move.l 30(%sp),%d0
	sub.l %d3,%d0
	move.l 30(%sp),%d4
	eor.l %d3,%d4
	eor.l %d0,%d3
	not.l %d3
	and.l %d4,%d3
	jpl .L4585
.L4604:
	move.l 30(%sp),%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4612
.L4602:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4581:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4611:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4610:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4609:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4608:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-928
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4614:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d3
	jeq .L4701
	lea (2341,%a0),%a1
	clr.b -884(%a5)
	clr.b -891(%a5)
	clr.b %d5
.L4616:
	move.b 2340(%a0),%d0
	cmp.b #31,%d0
	jhi .L4617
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
	jeq .L4618
	cmp.b #1,%d7
	jls .L4620
	move.b %d2,%d6
	subq.b #2,%d7
	clr.l %d0
	move.b %d7,%d0
	move.w .L4623(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4623:
	.word .L4627-.L4623
	.word .L4626-.L4623
	.word .L4620-.L4623
	.word .L4625-.L4623
	.word .L4624-.L4623
	.word .L4622-.L4623
.L4620:
	move.w %d2,504(%a6)
.L4633:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4616
.L4618:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -891(%a5)
	jeq .L4613
	tst.b -884(%a5)
	jeq .L4781
.L4615:
.L4613:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4624:
	btst #0,502(%a6)
	jeq .L4633
	cmp.b 503(%a6),%d2
	jne .L4633
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4616
	jra .L4618
.L4625:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4635
	tst.b %d0
	jne .L4782
.L4723:
	clr.l %d0
.L4698:
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
.L4797:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4616
	jra .L4618
.L4626:
	move.l 534(%a6),%d2
	clr.l %d3
	move.b %d6,%d3
	cmp.b #-1,%d6
	jne .L4783
	move.b #1,-884(%a5)
.L4631:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4795:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4616
	jra .L4618
.L4627:
	cmp.w #2,222(%a6)
	jeq .L4640
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4784
.L4640:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4630
	cmp.b 498(%a6),%d6
	jne .L4630
.L4641:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4635
	tst.b %d0
	jne .L4785
	move.l 352(%a6),%a0
	moveq #1,%d2
	cmp.l 356(%a6),%d2
	jcc .L4693
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4695
.L4722:
	clr.l %d0
	move.l %d0,594(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4799:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d3
	jne .L4616
	jra .L4618
.L4622:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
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
	jne .L4616
	jra .L4618
.L4630:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_Cs9qjySF9MFrb_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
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
.L4642:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jeq .L4786
.L4644:
	move.l -794(%a5),-904(%a5)
	moveq #1,%d4
	cmp.l -904(%a5),%d4
	jcc .L4693
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4735,%d0
	jls .L4647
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
	jeq .L4647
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
	jcs .L4647
	move.l 578(%a6),%a4
	add.l %a1,%d1
	move.l %d1,586(%a6)
	tst.l %a4
	jeq .L4647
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
	jcs .L4647
	move.l %d1,%d3
	add.l %d0,%d3
	move.l %a0,%d2
	sub.l %d3,%d2
	cmp.l %d0,%d2
	jcs .L4787
	add.l %d3,%d0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l #4319,%d2
	jls .L4788
	move.l %d0,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1279,%d2
	jls .L4789
	move.l %d0,%d4
	add.l #5600,%d4
	sub.l %d4,%a0
	cmp.l #57343,%a0
	jhi .L4703
	cmp.l #53247,%a0
	jhi .L4704
	cmp.l #49151,%a0
	jhi .L4705
	cmp.l #45055,%a0
	jhi .L4706
	cmp.l #40959,%a0
	jhi .L4707
	cmp.l #36863,%a0
	jhi .L4708
	cmp.w #32767,%a0
	jhi .L4709
	cmp.w #28671,%a0
	jhi .L4710
	cmp.w #24575,%a0
	jhi .L4711
	cmp.w #20479,%a0
	jhi .L4712
	cmp.w #16383,%a0
	jhi .L4713
	cmp.w #12287,%a0
	jhi .L4714
	cmp.w #8191,%a0
	jls .L4790
	move.l #8192,-900(%a5)
	move.w #13792,%a0
.L4651:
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
.L4652:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L4652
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
	jcc .L4653
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),%d2
	tst.b %d0
	jne .L4791
	moveq #84,%d7
	add.l %d2,%d7
	moveq #88,%d6
	add.l %d2,%d6
	move.l #f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game,-928(%a5)
.L4659:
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
	jeq .L4660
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
	jcs .L4647
	move.l 578(%a6),%d0
	add.l %a0,%d2
	move.l %d2,586(%a6)
	tst.l %d0
	jeq .L4647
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
.L4660:
	move.l %a6,-(%sp)
	move.l -904(%a5),-(%sp)
	move.l -924(%a5),-(%sp)
	jsr f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCslx27IpcXU2u_10amiga_game4playNtBX_4Play4show0EBZ_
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
.L4684:
	cmp.w #2,%d0
	jeq .L4661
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
	jeq .L4662
	move.b -908(%a5),%d6
	neg.b %d6
.L4663:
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
	jhi .L4792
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
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store6unpack_llvm_2143226206423218491,%a2
	jsr (%a2)
	move.b -852(%a5),%d0
	lea (28,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4793
	move.b -851(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4645:
	cmp.b #2,%d1
	jne .L4794
.L4668:
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
.L4808:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -896(%a5),-(%sp)
	pea 1547.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -798(%a5)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both
	move.l -798(%a5),-924(%a5)
	lea (24,%sp),%sp
	jne .L4644
.L4786:
	move.b -794(%a5),%d0
	move.b -793(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4668
	jra .L4794
.L4783:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-836,%a5),%a0
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-835(%a5)
	jeq .L4631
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
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4795
.L4701:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4782:
	and.l #255,%d0
	lea 188(%a6,%d0.l),%a1
	lea (188,%a6),%a0
.L4699:
	cmp.b (%a0),%d6
	jeq .L4796
.L4700:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L4723
	cmp.b (%a0),%d6
	jne .L4700
.L4796:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-891(%a5)
	jra .L4797
.L4784:
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7picture,%a2
.L4639:
	cmp.b #56,%d0
	jls .L4643
	moveq #56,%d0
.L4643:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4640
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4639
	jra .L4640
.L4785:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4690:
	cmp.b 12(%a0),%d0
	jeq .L4798
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4690
	clr.w %d1
.L4692:
	move.l 352(%a6),%a0
	moveq #1,%d4
	cmp.l 356(%a6),%d4
	jcc .L4693
	clr.l %d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4695
	cmp.w #159,%d1
	jle .L4722
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4697
	move.l %d1,%d0
.L4697:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4799
.L4781:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4705:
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
	jra .L4652
.L4661:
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
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	sub.l -882(%a5),%d0
	and.l #7,%d6
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846(%d6.l*2),%a0
	move.w %d0,184(%a0)
	lea (24,%sp),%sp
	jra .L4641
.L4662:
	move.b -920(%a5),%d6
	jra .L4663
.L4798:
	move.w 4(%a0),%d1
	jra .L4692
.L4791:
	cmp.b #8,%d0
	jls .L4656
	moveq #8,%d0
.L4656:
	and.l #255,%d0
	move.l %d0,-900(%a5)
	clr.l %d3
	move.w #84,%a3
	add.l %d2,%a3
	move.w #88,%a2
	add.l %d2,%a2
	move.l #f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game,-928(%a5)
	move.l %a6,-920(%a5)
	move.l %d2,%a6
.L4657:
	move.w -890(%a5),-816(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	clr.l %d0
.L4658:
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
	jne .L4800
.L4685:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4719
.L4802:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -900(%a5),%d3
	jne .L4657
	move.l -920(%a5),%a6
	jra .L4659
.L4800:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 1804.w
	move.l -920(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l %a6,-(%sp)
	pea -814(%a5)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both
	move.l -814(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4801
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
	jeq .L4802
.L4719:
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
	jeq .L4685
	jra .L4800
.L4703:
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
	jra .L4652
.L4704:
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
	jra .L4652
.L4787:
	move.l %d3,586(%a6)
.L4647:
	clr.w %d0
.L4687:
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
.L4804:
	move.w %d2,%d0
	movem.l -968(%a5),#23804
	unlk %a5
	rts
.L4793:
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
	jeq .L4803
	move.b -849(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4668
	jra .L4794
.L4801:
	move.l -920(%a5),%a6
	move.b -810(%a5),%d0
	move.b -809(%a5),-883(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4668
	jra .L4794
.L4706:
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
	jra .L4652
.L4710:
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
	jra .L4652
.L4794:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -883(%a5),%d2
	or.w %d0,%d2
	jra .L4804
.L4789:
	move.l %a2,586(%a6)
	clr.w %d0
	jra .L4687
.L4707:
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
	jra .L4652
.L4803:
	move.l %d3,%d0
	lsl.l #4,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	sub.l %d3,%d0
	lsl.l #3,%d0
	cmp.l -864(%a5),%d0
	jhi .L4717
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
	jcs .L4717
	move.l %d3,%d1
	add.l %d1,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-904(%a5)
	tst.l %d4
	jeq .L4805
	move.l -864(%a5),%d4
	cmp.l -904(%a5),%d4
	jcs .L4675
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
	jeq .L4674
	cmp.l %d4,%d0
	jcc .L4806
.L4675:
	moveq #3,%d0
	cmp.l %d5,%d0
	jeq .L4807
	move.b %d6,-5(%a5,%d5.l)
	moveq #2,%d0
	cmp.l -928(%a5),%d0
	jeq .L4661
	move.w -750(%a5),%d0
	moveq #1,%d2
	moveq #2,%d1
	move.l %d1,-928(%a5)
	tst.w %d0
	jeq .L4661
	move.l %d5,%d1
	jra .L4684
.L4708:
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
	jra .L4652
.L4709:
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
	jra .L4652
.L4717:
	move.b -877(%a5),-883(%a5)
	moveq #3,%d0
	clr.l %d1
	move.b -883(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4808
.L4711:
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
	jra .L4652
.L4788:
	move.l %d0,586(%a6)
	clr.w %d0
	jra .L4687
.L4712:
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
	jra .L4652
.L4714:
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
	jra .L4652
.L4713:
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
	jra .L4652
.L4674:
	move.l %d3,%d1
	lsl.l #2,%d1
	add.l %d3,%d1
	add.l %d1,%d1
	move.l %d1,-872(%a5)
	move.l -864(%a5),%d2
	divu.l -904(%a5),%d2
	move.l %d2,-864(%a5)
	cmp.l #180,%d2
	jls .L4676
	move.l #180,-864(%a5)
.L4676:
	move.l %a3,%d2
	sub.l %a4,%d2
	move.l -916(%a5),-876(%a5)
	clr.l -888(%a5)
	move.w %d7,-868(%a5)
	move.l -900(%a5),%a0
	move.l %d5,-900(%a5)
	move.l %a6,-856(%a5)
	move.l %d2,%a6
.L4677:
	addq.l #1,-888(%a5)
	move.l -860(%a5),%d4
	move.l -876(%a5),%d2
	move.l %a0,%a2
	move.l -904(%a5),%d3
	move.l -872(%a5),%d5
	move.l %a0,%d7
	add.l %d0,%d7
.L4678:
	move.l %d7,%d0
	sub.l %a2,%d0
	move.l %a2,%a0
	tst.l %d2
	jeq .L4679
	cmp.l %d5,%a4
	jhi .L4679
	sub.l %a4,%d5
	move.l %d2,%d1
	add.l %a4,%d2
.L4683:
	cmp.l %d0,%a3
	jhi .L4681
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
	jra .L4678
.L4679:
	cmp.l %d3,%a4
	jhi .L4681
	sub.l %a4,%d3
	move.l %d4,%d1
	add.l %a4,%d4
	clr.l %d2
	jra .L4683
.L4681:
	move.l -872(%a5),%d4
	add.l %d4,-876(%a5)
	move.l -904(%a5),%d2
	add.l %d2,-860(%a5)
	move.l -864(%a5),%d4
	cmp.l -888(%a5),%d4
	jhi .L4677
	move.w -868(%a5),%d7
	move.l -900(%a5),%d5
	move.l -856(%a5),%a6
	jra .L4675
.L4790:
	move.l %d4,586(%a6)
	clr.w %d0
	jra .L4687
.L4653:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4807:
	pea g_anon_c39e5bc931c081e48198910bf7f72f7f_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4806:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4805:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_16
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4792:
	pea g_anon_c950179177cb2c4e1074135315d88e9f_12_llvm_2143226206423218491
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4695:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4617:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4693:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4635:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news
	.section	.text.f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0, @function
f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0:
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
	jeq .L4810
	cmp.l %d1,%d0
	jcc .L5122
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4812:
	cmp.l %d1,%a0
	jcs .L4815
.L5131:
	clr.b %d2
.L4816:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4824
.L4823:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4825:
	move.b (%a2,%a1.l),(%a0)
.L4822:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #3,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a3
	pea 2244(%a3)
	move.l %a2,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	moveq #3,%d0
	cmp.l 20(%a5),%d0
	jcc .L4826
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L5123
	tst.b %d0
	jeq .L4886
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
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a4
	move.l %a5,%d7
	subq.l #8,%d7
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l %d6,-20(%a5)
	move.l 12(%a5),-32(%a5)
.L4832:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4833
	cmp.l %a0,%d0
	jcc .L5124
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
.L5104:
	cmp.l %a0,%d1
	jcc .L4840
.L4838:
	move.b (%a1,%d1.l),71(%a2)
.L4839:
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
	jeq .L4844
.L5133:
	cmp.l %d1,%d0
	jcc .L5105
	move.b (%a0,%d0.l),72(%a2)
.L4848:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4846:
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
	jeq .L4849
	cmp.l %a0,%d0
	jcc .L5106
	move.b (%a1,%d0.l),%d1
.L4853:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4851:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4854
	move.w #2,(%a2)
.L4855:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L4873
	cmp.l %a0,%d0
	jcc .L5107
	move.b (%a1,%d0.l),%d1
.L4877:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4875:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4878
	move.b #2,59(%a2)
.L4879:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4832
.L5137:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4886:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L5125
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4887
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d2
	add.l #1744,%d2
	and.l #255,%d0
	move.l %d6,%a6
	lea 1679(%a6,%d0.l),%a3
	move.l 12(%a5),-32(%a5)
.L4890:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a0
	move.l 6(%a6),%d1
	move.l 10(%a6),%d0
	move.w (%a6),%d3
	btst #0,%d3
	jeq .L5126
	cmp.l %d1,%d0
	jcc .L5117
	move.b (%a0,%d0.l),(%a2)
.L5015:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L5013:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jeq .L5127
.L5085:
.L4889:
	addq.l #1,%a2
	cmp.l %d2,%a2
	jne .L4890
	pea g_anon_b85215ae8d6b7898386600af2b578148_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4810:
	cmp.l %d1,%d0
	jcc .L5128
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4812
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L5129
.L4817:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L5130
	cmp.l %a0,%a1
	jcs .L4823
.L4824:
	clr.b %d2
	jra .L4822
.L5128:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4817
.L5129:
	cmp.l %a1,%d1
	jls .L4824
	clr.b %d2
.L4821:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4822
.L5122:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L5131
.L4815:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4823
	jra .L4824
.L4833:
	cmp.l %a0,%d0
	jcc .L5132
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d3
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L5104
	cmp.l %a0,%d1
	jcs .L4843
.L4840:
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
	jne .L5133
.L4844:
	cmp.l %d1,%d0
	jcc .L5105
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4846
.L5117:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%a3
	jne .L5085
.L5127:
	move.l %a6,12(%a5)
.L4887:
	pea 32.w
	move.l %d6,%a0
	pea 2248(%a0)
	move.l 12(%a5),-(%sp)
	move.l #f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count,%d3
	move.l %d3,%a1
	jsr (%a1)
	move.l %d6,%a2
	move.b 2248(%a2),%d0
	lea (12,%sp),%sp
	cmp.b #32,%d0
	jhi .L5134
	tst.b %d0
	jeq .L4894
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
	jeq .L5135
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4895:
	cmp.l %d1,%d0
	jcc .L5136
.L4897:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5087
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4897
.L5136:
	cmp.l %a1,%a0
	jeq .L5089
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4895
.L5126:
	cmp.l %d1,%d0
	jcc .L5117
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L5013
.L5132:
	cmp.l %a0,%d1
	jcc .L4840
	clr.b %d3
.L4843:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4839
.L4878:
	lea (46,%a2),%a0
	moveq #59,%d3
	add.l %a2,%d3
	cmp.b #2,%d4
	jeq .L5061
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4880:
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
	jeq .L4881
	cmp.l %d1,%d0
	jcc .L5108
	move.b (%a0,%d0.l),58(%a2)
.L4885:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4883:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
.L5142:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4832
	jra .L5137
.L5107:
	clr.b %d3
	jra .L4875
.L4873:
	cmp.l %a0,%d0
	jcc .L5107
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
	jra .L4875
.L4854:
	cmp.w #2,%d3
	jeq .L5138
.L4856:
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
	jeq .L4857
.L5140:
	cmp.l %d1,%d0
	jcc .L5139
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4863
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4864:
	move.b (%a0,%a1.l),18(%a2)
.L4868:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4872
	move.b (%a0,%a1.l),19(%a2)
.L4871:
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jra .L4855
.L5138:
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
	jne .L5140
.L4857:
	cmp.l %d1,%d0
	jcc .L5141
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4866
	move.l -32(%a5),%a6
	move.b 14(%a6),%d3
.L4867:
	move.b 18(%a2),(%a0,%a1.l)
.L4869:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4872
	move.b 19(%a2),(%a0,%a1.l)
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jra .L4855
.L5106:
	clr.b %d4
	jra .L4851
.L4849:
	cmp.l %a0,%d0
	jcc .L5106
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4851
.L5105:
	clr.b %d1
	jra .L4846
.L4872:
	clr.b %d3
	move.l -32(%a5),%a6
	move.b %d3,14(%a6)
	addq.l #3,%d0
	move.l %d0,10(%a6)
	move.l %a2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 6(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	pea 12(%a2)
	move.l %a6,-(%sp)
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jra .L4855
.L5108:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	jra .L5142
.L4881:
	cmp.l %d1,%d0
	jcc .L5108
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4883
.L5124:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4840
	clr.b %d3
	move.b (%a1,%d1.l),71(%a2)
	jra .L4839
.L5089:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4894:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d4
	cmp.b #64,%d4
	jhi .L4905
	tst.b %d4
	jeq .L4910
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d4
	lsl.l #2,%d4
	add.l %a2,%d4
	move.l %a5,%d2
	subq.l #4,%d2
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4909:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d2,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4909
	move.l -32(%a5),12(%a5)
.L4910:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L5143
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L5144
	tst.b %d0
	jeq .L4913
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
	jeq .L5145
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4914:
	cmp.l %d1,%d0
	jcc .L5146
.L4916:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5091
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4916
.L5146:
	cmp.l %a1,%a0
	jeq .L5093
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4914
.L5091:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4913:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L5147
	move.l 16(%a5),%a2
	clr.l %d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4925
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
	jeq .L5148
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4926:
	cmp.l %d1,%d0
	jcc .L5149
.L4928:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5095
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4928
.L5149:
	cmp.l %a1,%a0
	jeq .L5097
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4926
.L5095:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
.L4925:
	move.l %d6,%a6
	pea 2192(%a6)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,%a3
	jsr (%a3)
	lea (896,%a6),%a2
	move.l %d6,%d7
	add.l #1776,%d7
	addq.l #8,%sp
	move.l %d6,-32(%a5)
	move.l 12(%a5),-20(%a5)
	move.l %a3,%d4
.L4936:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4937
.L5002:
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4936
.L5157:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L5150
	cmp.l %a0,%d0
	jcc .L5109
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4944:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4942:
	move.l 12(%a5),%a2
	move.b %d1,14(%a2)
	addq.l #1,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a6
	pea 10(%a6)
	move.l %a2,-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a4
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
	jeq .L4945
.L5163:
	cmp.l %a0,%d0
	jcc .L5151
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L5110
.L4950:
	move.b (%a1,%d1.l),%d2
.L4951:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jne .L4955
.L5159:
	move.l %d6,%a0
	clr.w (%a0)
.L4956:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d3,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L5152
	tst.b %d0
	jeq .L4960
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
	jeq .L5153
	move.l %d4,%d0
	move.l 12(%a5),-32(%a5)
.L4961:
	cmp.l %d1,%d0
	jcc .L5154
.L4963:
	move.b (%a2,%d0.l),-1(%a0)
	cmp.l %a1,%a0
	jeq .L5099
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4963
.L5154:
	cmp.l %a1,%a0
	jeq .L5101
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4961
.L4937:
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
	jeq .L5155
	cmp.l %a0,%d0
	jcc .L5156
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
.L5115:
	cmp.l %a0,%d1
	jcc .L4997
.L4995:
	move.b (%a1,%d1.l),8(%a2)
.L4996:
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
	jhi .L5001
	tst.b %d0
	jeq .L5002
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
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a2
.L5004:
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
	jeq .L5005
	cmp.l %d1,%d0
	jcc .L5116
	move.b (%a1,%d0.l),(%a3)
.L5009:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L5007:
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
	jne .L5004
.L5160:
	move.l -28(%a5),%a2
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %a2,%d7
	jne .L4936
	jra .L5157
.L5155:
	cmp.l %a0,%d0
	jcc .L5158
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d2
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L5115
	cmp.l %a0,%d1
	jcs .L5000
.L4997:
	clr.b %d2
	jra .L4996
.L5151:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L5024
.L5110:
	move.b %d4,%d2
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d2
	jeq .L5159
.L4955:
	btst #0,%d4
	jeq .L4957
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4958:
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
	jra .L4956
.L5116:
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
	jne .L5004
	jra .L5160
.L5005:
	cmp.l %d1,%d0
	jcc .L5116
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L5007
.L5158:
	cmp.l %a0,%d1
	jcc .L4997
	clr.b %d2
.L5000:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4996
.L5099:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
.L4960:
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
	jhi .L4971
	tst.b %d3
	jeq .L4986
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
.L4975:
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
	jeq .L4976
	cmp.l %d1,%d0
	jcc .L5112
	move.b (%a0,%d0.l),(%a3)
.L4980:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4978:
	move.l -32(%a5),%a1
	move.b %d1,14(%a1)
	addq.l #1,%d0
	move.l %d0,10(%a1)
	pea -2(%a2)
	move.l %a1,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	move.l -32(%a5),%a1
	move.l 2(%a1),%a0
	move.l 6(%a1),%d1
	move.l 10(%a1),%d0
	move.w (%a1),%d4
	addq.l #8,%sp
	btst #0,%d4
	jeq .L4981
	cmp.l %d1,%d0
	jcc .L5113
	move.b (%a0,%d0.l),(%a6)
.L4985:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4983:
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
	jne .L4975
.L5162:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4986:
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
	jsr f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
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
	jeq .L5161
	cmp.l %a0,%d1
	jcs .L4987
	clr.b %d0
	clr.b %d2
.L4988:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5113:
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
	jne .L4975
	jra .L5162
.L4981:
	cmp.l %d1,%d0
	jcc .L5113
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4983
.L5112:
	clr.b %d1
	jra .L4978
.L4976:
	cmp.l %d1,%d0
	jcc .L5112
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4978
.L5156:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4997
	clr.b %d2
	move.b (%a1,%d1.l),8(%a2)
	jra .L4996
.L4866:
	clr.b %d3
	jra .L4869
.L5141:
	cmp.l %d1,%a1
	jcc .L4866
	clr.b %d3
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4869
.L5139:
	cmp.l %d1,%a1
	jcc .L4863
	clr.b %d3
	move.b (%a0,%a1.l),18(%a2)
	jra .L4868
.L4863:
	clr.b %d3
	jra .L4868
.L5161:
	cmp.l %a0,%d1
	jcs .L4989
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5109:
	clr.b %d1
	move.l 12(%a5),%a2
	move.b %d1,14(%a2)
	addq.l #1,%d0
	move.l %d0,10(%a2)
	move.l %d6,%a6
	pea 10(%a6)
	move.l %a2,-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a4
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
	jne .L5163
.L4945:
	cmp.l %a0,%d0
	jcc .L5164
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
	jeq .L5165
	cmp.l %a0,%d1
	jcs .L4950
.L5111:
	clr.b %d5
	jra .L4951
.L5150:
	cmp.l %a0,%d0
	jcc .L5109
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4942
.L5061:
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
	jra .L4880
.L5101:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2196(%a1,%d4.l),%a6
	move.l %a6,10(%a2)
	jra .L4960
.L4957:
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
	jra .L4956
.L5097:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2160(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4925
.L4989:
	move.b 2251(%a6),(%a1,%d1.l)
.L4990:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L5166:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L5087:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -1744(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4894
.L5093:
	move.l -32(%a5),12(%a5)
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	sub.l %d6,%d4
	lea -2032(%a1,%d4.l),%a3
	move.l %a3,10(%a2)
	jra .L4913
.L4987:
	move.b (%a1,%d1.l),2251(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L5166
.L5164:
	move.w (%a6),%d4
	move.b %d4,%d2
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4951
.L4954:
	move.b %d2,(%a1,%d1.l)
	jra .L4951
.L5024:
	clr.b %d5
	move.b (%a1,%d1.l),%d2
	jra .L4951
.L5165:
	cmp.l %a0,%d1
	jcc .L5111
	move.b %d2,(%a1,%d1.l)
	jra .L4951
.L5130:
	cmp.l %a0,%a1
	jcc .L4824
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4822
.L5153:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4962:
	cmp.l %d1,%d0
	jcc .L5167
.L4965:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5099
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4965
.L5167:
	cmp.l %a1,%a0
	jeq .L5101
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4962
.L5135:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4896:
	cmp.l %d1,%d0
	jcc .L5168
.L4899:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5087
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4899
.L5168:
	cmp.l %a1,%a0
	jeq .L5089
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4896
.L5148:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4927:
	cmp.l %d1,%d0
	jcc .L5169
.L4930:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5095
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4930
.L5169:
	cmp.l %a1,%a0
	jeq .L5097
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4927
.L5145:
	move.l %d4,%d0
	move.l %a6,-32(%a5)
.L4915:
	cmp.l %d1,%d0
	jcc .L5170
.L4918:
	move.b -1(%a0),(%a2,%d0.l)
	cmp.l %a1,%a0
	jeq .L5091
	addq.l #1,%d0
	addq.l #1,%a0
	cmp.l %d1,%d0
	jcs .L4918
.L5170:
	cmp.l %a1,%a0
	jeq .L5093
	addq.l #1,%d0
	addq.l #1,%a0
	clr.b %d2
	jra .L4915
.L4971:
	pea g_anon_b85215ae8d6b7898386600af2b578148_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5001:
	pea g_anon_b85215ae8d6b7898386600af2b578148_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5152:
	pea g_anon_b85215ae8d6b7898386600af2b578148_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4826:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5123:
	pea g_anon_b85215ae8d6b7898386600af2b578148_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4905:
	pea g_anon_b85215ae8d6b7898386600af2b578148_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5143:
	pea g_anon_b85215ae8d6b7898386600af2b578148_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5144:
	pea g_anon_b85215ae8d6b7898386600af2b578148_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5147:
	pea g_anon_b85215ae8d6b7898386600af2b578148_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5125:
	pea g_anon_b134764aafe064465c6579578ae6381b_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5134:
	pea g_anon_b85215ae8d6b7898386600af2b578148_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-108
	movem.l #14370,-(%sp)
.L5172:
	move.l 8(%a5),%a2
	btst #0,834(%a2)
	jeq .L5173
	btst #0,185(%a2)
	jeq .L5174
.L5173:
	move.l 8(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	moveq #11,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_10,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L5179:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5180
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5180:
	cmp.l %d1,%a0
	jne .L5179
.L5181:
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_11,%a0
	moveq #18,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L5171
	move.w #1,%a1
	add.l %a0,%d1
	jra .L5179
.L5174:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a0
	move.l 534(%a0),%a2
	move.l 530(%a0),%a6
	lea (12,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L5176
	tst.l 52(%a2)
	jeq .L5176
	cmp.b #-2,34(%a2)
	jeq .L5266
.L5176:
	move.b #1,360(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk
	move.l 8(%a5),%a2
	move.l 554(%a2),%d2
	move.l 2(%a6),-100(%a5)
	move.l 6(%a6),-108(%a5)
	move.l -108(%a5),-(%sp)
	move.l -100(%a5),-(%sp)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	move.w -58(%a5),%d3
	lea (20,%sp),%sp
	cmp.w #2,%d3
	jeq .L5267
.L5262:
	move.l -56(%a5),%a2
	move.l -52(%a5),-104(%a5)
	tst.l -100(%a5)
	jne .L5186
	tst.l -108(%a5)
	jeq .L5186
	move.l -108(%a5),%a0
	move.w #15,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d1
	move.l %d1,-68(%a5)
	lea (-68,%a5),%a0
	move.l -108(%a5),%a1
	move.l -68(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d4
	move.l %d4,-72(%a5)
	lea (-72,%a5),%a0
	move.l -108(%a5),%a1
	move.l -72(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L5268
.L5186:
	btst #0,%d3
	jeq .L5218
	moveq #1,%d4
	sub.l %a2,%d4
	move.l %d4,-96(%a5)
	move.l -104(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-92(%a5)
.L5188:
	move.l 8(%a5),%a2
	move.l 546(%a2),-104(%a5)
	moveq #31,%d0
	cmp.l -104(%a5),%d0
	jcc .L5269
	move.l 8(%a5),%a0
	move.l 542(%a0),%a2
	clr.l -38(%a5)
	move.b #1,-34(%a5)
	clr.w -48(%a5)
	lea (32,%a2),%a1
	move.l %a1,-46(%a5)
	moveq #-32,%d0
	add.l -104(%a5),%d0
	move.l %d0,-42(%a5)
	move.l %d2,%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	pea -48(%a5)
	move.l %d2,-(%sp)
	jsr (f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5220
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5270
.L5191:
	lea (32,%a0),%a1
	cmp.l -104(%a5),%a1
	jhi .L5271
	tst.l %d0
	jeq .L5220
	move.w %a0,%d3
	lea (32,%a2),%a0
	move.l %a1,%d1
	add.l %a2,%d1
	move.l #-2128831035,%d2
.L5193:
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
	jne .L5193
.L5190:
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
	moveq #8,%d1
	move.l %d1,-24(%a5)
	move.l %a6,-20(%a5)
	moveq #12,%d3
	move.l %d3,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d4
	move.l %d4,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
.L5194:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -104(%a5),%d1
	jhi .L5225
	moveq #-5,%d4
	cmp.l %d0,%d4
	jcs .L5225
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
	jne .L5194
	move.l -96(%a5),%d0
	add.l %d0,%d0
	add.l -96(%a5),%d0
	lsl.l #2,%d0
	sub.l -96(%a5),%d0
	move.l %d0,%d2
	add.l #1738,%d2
	tst.l -100(%a5)
	jeq .L5197
	moveq #9,%d4
	lsl.l %d4,%d2
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -100(%a5),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L5206
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -100(%a5),%d1
	move.l %a2,%d2
	move.l -104(%a5),%d3
	jsr -48(%a6)
	cmp.l %d3,%d0
	jeq .L5205
.L5206:
	moveq #23,%d3
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_50,%d2
.L5185:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_10,%a0
	clr.l %d0
.L5211:
	tst.l %d1
	jne .L5272
.L5212:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L5217
	move.w #1,%a1
	move.l %d3,%d1
	move.l %d2,%a0
	jeq .L5212
	jra .L5272
.L5267:
	move.b -56(%a5),%d2
	tst.l -100(%a5)
	jne .L5183
	tst.l -108(%a5)
	jeq .L5183
	move.l -108(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L5183:
	cmp.b #-1,%d2
	jne .L5273
.L5209:
	move.l 8(%a5),%a2
	move.b #1,835(%a2)
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_9,%a0
	clr.l %d0
.L5215:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L5216
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5216:
	addq.l #1,%a0
	cmp.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_9+6,%a0
	jne .L5215
.L5217:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
.L5182:
.L5171:
	movem.l -128(%a5),#17436
	unlk %a5
	rts
.L5220:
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
	moveq #8,%d1
	move.l %d1,-24(%a5)
	move.l %a6,-20(%a5)
	moveq #12,%d3
	move.l %d3,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d4
	move.l %d4,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
	jra .L5194
.L5218:
	moveq #1,%d0
	move.l %d0,-92(%a5)
	clr.l -96(%a5)
	jra .L5188
.L5197:
	tst.l -108(%a5)
	jeq .L5221
	move.l -108(%a5),%a1
	move.w #3,28(%a1)
	clr.b 30(%a1)
	moveq #9,%d0
	lsl.l %d0,%d2
	move.l %d2,44(%a1)
	move.l %a2,40(%a1)
	move.l -104(%a5),36(%a1)
	moveq #4,%d4
	move.l %d4,-76(%a5)
	lea (-76,%a5),%a0
	move.l -108(%a5),%a1
	move.l -76(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-80(%a5)
	lea (-80,%a5),%a0
	move.l -108(%a5),%a1
	move.l -80(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5187
	moveq #29,%d3
	cmp.l %d1,%d3
	jeq .L5200
	tst.l %d1
	jne .L5204
	move.l -108(%a5),%a2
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
	moveq #4,%d3
	move.l %d3,-88(%a5)
	lea (-88,%a5),%a0
	move.l %a2,%a1
	move.l -88(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	clr.l %d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L5187
	moveq #29,%d2
	cmp.l %d1,%d2
	jeq .L5200
	tst.l %d1
	jne .L5204
	move.l -108(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0)
	addq.l #4,%sp
.L5205:
	move.l -96(%a5),-(%sp)
	move.l -108(%a5),-(%sp)
	move.l -100(%a5),-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -64(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	move.w -64(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L5274
	btst #0,%d0
	jeq .L5223
	move.l -92(%a5),%d4
	cmp.l -62(%a5),%d4
	jeq .L5275
.L5223:
	moveq #24,%d0
.L5208:
	move.l %d0,%a2
	add.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_51,%a2
	tst.l -100(%a5)
	jne .L5263
	tst.l -108(%a5)
	jeq .L5263
	move.l -108(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
.L5276:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_10,%a0
	clr.l %d0
	jra .L5211
.L5273:
	and.l #255,%d2
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_51(%d2.l*8),%a0
	move.l (%a0),%d2
	move.l 4(%a0),%d3
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_10,%a0
	clr.l %d0
	jra .L5211
.L5272:
	add.l %a0,%d1
.L5213:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L5214
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L5214:
	cmp.l %d1,%a0
	jne .L5213
	jra .L5212
.L5268:
	move.l -108(%a5),%a0
	tst.l 32(%a0)
	jeq .L5186
.L5187:
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_51+8,%a2
	move.l -108(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
	jra .L5276
.L5270:
	move.w #5600,%a0
	jra .L5191
.L5221:
	moveq #30,%d3
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_47,%d2
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_10,%a0
	clr.l %d0
	jra .L5211
.L5266:
	move.l %a6,-(%sp)
	lea (-32,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	move.w -32(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,360(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk
	move.l 8(%a5),%a2
	move.l 554(%a2),%d2
	move.l 2(%a6),-100(%a5)
	move.l 6(%a6),-108(%a5)
	move.l -108(%a5),-(%sp)
	move.l -100(%a5),-(%sp)
	pea 542(%a2)
	pea -58(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCslx27IpcXU2u_10amiga_game_llvm_2143226206423218491
	move.w -58(%a5),%d3
	lea (20,%sp),%sp
	cmp.w #2,%d3
	jne .L5262
	jra .L5267
.L5263:
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.w #2,%a1
	moveq #11,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_10,%a0
	clr.l %d0
	jra .L5211
.L5275:
	tst.l -100(%a5)
	jne .L5209
	tst.l -108(%a5)
	jeq .L5209
	move.l -108(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	move.l 8(%a5),%a2
	move.b #1,835(%a2)
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_9,%a0
	clr.l %d0
	jra .L5215
.L5204:
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_51+24,%a2
	move.l -108(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
	jra .L5276
.L5200:
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_51,%a2
	move.l -108(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d2
	move.l 4(%a2),%d3
	addq.l #4,%sp
	jra .L5276
.L5274:
	clr.l %d0
	move.b -62(%a5),%d0
	lsl.l #3,%d0
	jra .L5208
.L5271:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_10_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5269:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5225:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_9_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-780
	movem.l #16186,-(%sp)
.L5278:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5426
.L5279:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d6
	move.l 8(%a5),%a4
	cmp.w 518(%a4),%d2
	jne .L5281
	cmp.w 520(%a4),%d3
	jeq .L5427
.L5281:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	moveq #24,%d7
	lsr.l %d7,%d1
	bfextu %d0{#8:#8},%d7
	move.l %d7,%a3
	move.l 8(%a5),%a4
	move.b 838(%a4),%d7
	subq.b #4,%d7
	cmp.b #2,%d7
	jhi .L5288
	moveq #3,%d7
	cmp.l %d1,%d7
	jne .L5288
	clr.l %d1
.L5288:
	move.l 8(%a5),%a4
	move.b %d1,516(%a4)
	move.w %a3,%d1
	move.b %d1,517(%a4)
	move.w %d2,518(%a4)
	move.w %d3,520(%a4)
	move.w 598(%a4),522(%a4)
	moveq #10,%d2
	add.l %d6,%d2
	move.l %d2,524(%a4)
	move.w %d0,528(%a4)
.L5282:
	move.l 8(%a5),%a4
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L5284
	tst.b %d0
	jeq .L5373
	move.l 8(%a5),%a4
	tst.b 838(%a4)
	jne .L5373
	move.b 632(%a4),%d2
	cmp.b #16,%d2
	jhi .L5284
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5286
.L5373:
	moveq #1,%d2
.L5286:
	move.l 8(%a5),%a4
	clr.l %d0
	move.b 516(%a4),%d0
	move.w .L5291(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5291:
	.word .L5294-.L5291
	.word .L5292-.L5291
	.word .L5294-.L5291
	.word .L5293-.L5291
	.word .L5292-.L5291
	.word .L5290-.L5291
	.word .L5290-.L5291
.L5426:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCslx27IpcXU2u_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5279
	btst #0,%d2
	jeq .L5279
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-772(%a5)
.L5283:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5283
	move.l -772(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5279
.L5292:
	move.l 8(%a5),%a4
	move.b 185(%a4),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5295:
.L5297:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d7
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	btst #0,%d7
	jeq .L5376
.L5436:
	tst.b %d1
	jne .L5376
	move.b 632(%a4),%d0
	cmp.b #16,%d0
	jhi .L5284
	tst.b %d0
	sne %d0
	neg.b %d0
.L5298:
	move.b %d0,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d2
	move.b 517(%a4),%d3
	move.l (%a2),%a3
	move.l 818(%a4),%d6
	lea (734,%a4),%a6
	moveq #-1,%d0
	cmp.l %d6,%d0
	jeq .L5428
.L5299:
	tst.b %d1
	jeq .L5300
.L5432:
	cmp.b #8,%d1
	jne .L5301
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5429
	move.l 36(%a0),%a1
	clr.l %d0
	move.b 2(%a1),%d0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_21,-420(%a5)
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
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5307:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d7
	addq.l #4,%sp
	cmp.b #3,%d7
	jhi .L5284
	move.b 186(%a2),%d3
	move.w 598(%a2),-768(%a5)
	move.w 518(%a2),-764(%a5)
	move.w 520(%a2),-756(%a5)
	move.b 184(%a2),-777(%a5)
	move.b -777(%a5),%d2
	lsl.b #1,%d2
	tst.b %d7
	sne %d7
	neg.b %d7
	move.l 554(%a2),%a3
	btst #0,2244(%a3)
	jeq .L5343
.L5345:
	clr.w %d6
.L5344:
	move.l 8(%a5),%a4
	tst.b 839(%a4)
	jne .L5380
.L5434:
	tst.b 221(%a4)
	sne %d1
	ext.w %d1
	neg.w %d1
	lsl.w #3,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-778(%a5)
	move.b -778(%a5),%d0
	lsl.b #4,%d0
	or.b %d2,%d0
	or.b %d7,%d0
	and.w #255,%d0
	or.w %d6,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d6
	move.b 632(%a2),%d2
	tst.b %d6
	jne .L5349
.L5435:
	cmp.b #16,%d2
	jhi .L5284
	tst.b %d2
	jeq .L5381
	or.w #32,%d0
	sub.l %a0,%a0
.L5351:
	and.w #255,%d3
	move.w %d3,-772(%a5)
	move.l 8(%a5),%a2
	move.w 528(%a2),%a1
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,%a3
	btst #0,500(%a2)
	jeq .L5382
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5352:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5383
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5353:
	move.l 8(%a5),%a4
	move.b 220(%a4),%d1
	cmp.b #32,%d1
	jhi .L5284
	move.b 70(%a4),%d7
	cmp.b #4,%d7
	jhi .L5284
	moveq #9,%d3
	move.l %d3,-240(%a5)
	move.w -772(%a5),-236(%a5)
	moveq #10,%d4
	move.l %d4,-234(%a5)
	move.w -768(%a5),-230(%a5)
	moveq #11,%d5
	move.l %d5,-228(%a5)
	move.w -764(%a5),-224(%a5)
	moveq #12,%d3
	move.l %d3,-222(%a5)
	move.w -756(%a5),-218(%a5)
	moveq #13,%d4
	move.l %d4,-216(%a5)
	move.w %d0,-212(%a5)
	moveq #14,%d5
	move.l %d5,-210(%a5)
	move.w %a1,-206(%a5)
	moveq #15,%d0
	move.l %d0,-204(%a5)
	move.w %a0,-200(%a5)
	moveq #49,%d3
	move.l %d3,-198(%a5)
	move.w %a3,-194(%a5)
	moveq #56,%d4
	move.l %d4,-192(%a5)
	move.w %a6,-188(%a5)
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
	move.l %a4,-772(%a5)
.L5354:
	move.w 4(%a1),%d3
	move.l (%a1),%d0
	moveq #127,%d7
	cmp.l %d0,%d7
	jcc .L5355
	moveq #127,%d0
.L5355:
	ext.l %d0
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846(%d0.l*2),%a0
	move.w %d3,(%a0)
	addq.l #6,%a1
	cmp.l %a3,%a1
	jne .L5354
	move.l -772(%a5),8(%a5)
	tst.b %d1
	jeq .L5359
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-772(%a5)
.L5358:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5358
	move.l -772(%a5),8(%a5)
.L5359:
	or.b %d2,%d6
	move.l 8(%a5),%a2
	move.l 574(%a2),%a6
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846,%a2
	clr.l %d2
.L5357:
	tst.b %d6
	jne .L5430
	move.l 8(%a5),-772(%a5)
.L5360:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5360
.L5422:
	move.l -772(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d6
	cmp.b #4,%d6
	jhi .L5284
	tst.b %d6
	jeq .L5364
	addq.l #6,%a2
	and.l #255,%d6
	lsl.l #4,%d6
	add.l %a2,%d6
	move.l #g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-772(%a5)
.L5365:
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
.L5366:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5366
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d6
	jne .L5365
	move.l -772(%a5),8(%a5)
.L5364:
	move.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+16,%d0
	bftst %d0{#27:#5}
	jne .L5367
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
	move.l %a2,-772(%a5)
.L5368:
	move.l %d1,%d4
	addq.l #4,%d4
	move.l -734(%a5,%d1.l),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d5
	sub.l 8(%a0),%d5
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5369:
	move.l %d5,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d1
	bfextu %d1{#0:#16},%d3
	move.l %d0,%a0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5370
	move.w #127,%a0
.L5370:
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846(%a0.w*2),%a0
	move.w %d3,(%a0)
	move.l %d0,%a0
	addq.l #1,%a0
	moveq #127,%d7
	cmp.l %a0,%d7
	jcc .L5371
	move.w #127,%a0
.L5371:
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846(%a0.w*2),%a0
	move.w %d1,(%a0)
	addq.l #2,%d0
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5431
	moveq #2,%d2
	jra .L5369
.L5428:
	move.l (%a2),%a1
	lea (100,%a1),%a0
	move.l %a0,818(%a4)
	tst.b %d1
	jne .L5432
.L5300:
	move.l 8(%a5),%a4
	move.b 632(%a4),%d0
	cmp.b #16,%d0
	jhi .L5284
	tst.b %d0
	jne .L5301
	or.b 185(%a4),%d7
	btst #0,%d7
	jeq .L5306
	cmp.l %a3,%d6
	jhi .L5306
	move.l 8(%a5),%a4
	move.l 538(%a4),%d6
	move.l %d6,%a0
	move.b 264(%a0),%d2
	move.b #1,265(%a0)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	cmp.b #1,%d2
	jhi .L5433
	move.l 8(%a5),-772(%a5)
.L5320:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5320
.L5441:
	move.l -772(%a5),8(%a5)
	jsr (%a6)
	move.l (%a3),%a6
	jsr -462(%a6)
	jra .L5307
.L5343:
	move.l %a3,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5345
	lea (896,%a3),%a2
	move.l %a3,%d6
	add.l #1776,%d6
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,%a6
	move.l 8(%a5),-772(%a5)
.L5346:
	tst.l (%a2)
	jeq .L5347
	cmp.b #1,12(%a2)
	jeq .L5379
	pea -96(%a2)
	jsr (%a6)
	addq.l #4,%sp
	tst.b %d0
	jne .L5379
.L5347:
	lea (110,%a2),%a2
	cmp.l %d6,%a2
	jne .L5346
	move.l -772(%a5),8(%a5)
	move.b 2245(%a3),%d1
	cmp.b #7,%d1
	jhi .L5345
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
	move.l 8(%a5),%a4
	tst.b 839(%a4)
	jeq .L5434
.L5380:
	moveq #8,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-778(%a5)
	move.b -778(%a5),%d0
	lsl.b #4,%d0
	or.b %d2,%d0
	or.b %d7,%d0
	and.w #255,%d0
	or.w %d6,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d6
	move.b 632(%a2),%d2
	tst.b %d6
	jeq .L5435
.L5349:
	or.w #32,%d0
	clr.w %d1
	move.b %d6,%d1
	move.w %d1,%a0
	cmp.b #16,%d2
	jls .L5351
.L5284:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5294:
	move.l 8(%a5),%a4
	cmp.w #-1,528(%a4)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d7
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	btst #0,%d7
	jne .L5436
.L5376:
	moveq #1,%d0
	move.b %d0,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d2
	move.b 517(%a4),%d3
	move.l (%a2),%a3
	move.l 818(%a4),%d6
	lea (734,%a4),%a6
	moveq #-1,%d0
	cmp.l %d6,%d0
	jne .L5299
	jra .L5428
.L5290:
	clr.l %d0
	move.b %d2,%d0
	jra .L5297
.L5431:
	moveq #4,%d1
	subq.l #8,%d4
	jne .L5368
	move.l -772(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+216
	move.w %d1,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+218
.L5367:
	movem.l -820(%a5),#23804
	unlk %a5
	rts
.L5301:
	cmp.l %a3,%d6
	jhi .L5311
	move.l 8(%a5),%a2
	move.l 574(%a2),%a6
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-772(%a5)
.L5312:
	moveq #1,%d6
	move.l %d6,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5312
	move.l -772(%a5),8(%a5)
	move.l 2248(%a6),%d6
	move.l %d6,-(%sp)
	move.l %a6,-(%sp)
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846,%a3
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,%d7
	sub.l %d6,%d7
	move.l %d7,-768(%a5)
	cmp.l %d6,%d0
	jls .L5342
	moveq #39,%d1
	cmp.l %d6,%d1
	jcs .L5377
	move.w #40,%a1
	sub.l %d6,%a1
.L5335:
	move.l -768(%a5),%d1
	moveq #6,%d7
	cmp.l %d1,%d7
	jcc .L5336
	moveq #6,%d1
.L5336:
	move.l %d6,%d0
	add.l %d0,%d0
	add.l %d6,%d0
	add.l %d0,%d0
	lea 2000(%a6,%d0.l),%a0
	clr.l %d0
	move.l 8(%a5),-764(%a5)
	move.l %a1,-776(%a5)
	move.l %d4,-756(%a5)
	move.l %d5,-752(%a5)
	move.b %d3,%d4
	move.l %d1,%d3
	move.l %a3,-772(%a5)
	move.w %d2,%a3
	move.l %d6,%d2
.L5337:
	move.l %d0,%d1
	add.l %d2,%d1
	moveq #39,%d5
	cmp.l %d1,%d5
	jcs .L5338
	move.w (%a0),%a1
	move.w 2(%a0),%d6
	clr.l %d1
	move.w %a1,%d1
	clr.l %d7
	move.w %d6,%d7
	cmp.w %a1,%d6
	jcs .L5339
	cmp.w #2000,%d6
	jhi .L5339
	sub.l %d1,%d7
	add.l %a6,%d1
	cmp.l -776(%a5),%d0
	jeq .L5437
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
	jne .L5337
	move.w %a3,%d2
	move.b %d4,%d3
	move.l -764(%a5),8(%a5)
	move.l -772(%a5),%a3
.L5342:
	move.l %a5,%d7
	add.l #-308,%d7
	pea 60.w
	pea -368(%a5)
	move.l %d7,-(%sp)
	jsr memcpy
	move.l 8(%a5),%a4
	move.l 538(%a4),%a2
	lea (12,%sp),%sp
	moveq #6,%d0
	cmp.l -768(%a5),%d0
	jcs .L5438
	move.l 2248(%a6),%d6
	move.l %d6,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l 2244(%a6),%d0
	scs %d1
	ext.w %d1
	neg.w %d1
	tst.l %d6
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #8,%d0
	move.l %d7,-526(%a5)
	move.l -768(%a5),-522(%a5)
	or.w %d0,%d1
	move.w %d1,-528(%a5)
	move.b #2,-530(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -530(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5307
.L5383:
	sub.l %a2,%a2
	jra .L5353
.L5382:
	sub.l %a6,%a6
	jra .L5352
.L5430:
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846,%a3
	move.l 8(%a5),-772(%a5)
	move.l 2248(%a6),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5384
.L5439:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5296
	ext.l %d3
	move.l %d3,%d0
	add.l %d0,%d0
	add.l %d3,%d0
	add.l %d0,%d0
	move.b 2004(%a6,%d0.l),%d0
	and.w #255,%d0
.L5361:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5422
.L5425:
	move.l 2248(%a6),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5439
.L5384:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5425
	jra .L5422
.L5311:
	move.l 8(%a5),%a4
	move.l 538(%a4),%d1
	move.l 814(%a4),%d0
	moveq #80,%d6
	cmp.l %d0,%d6
	jcs .L5313
	move.l %a6,-726(%a5)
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
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5307
.L5381:
	sub.l %a0,%a0
	jra .L5351
.L5427:
	move.w 522(%a4),%d0
	cmp.w 598(%a4),%d0
	jne .L5281
	cmp.l 524(%a4),%d6
	jcs .L5282
	jra .L5281
.L5293:
	move.l 8(%a5),%a4
	move.l 574(%a4),%a3
	move.l 2248(%a3),%d0
	clr.l %d3
	move.b 517(%a4),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5374
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5296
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
	jra .L5297
.L5306:
	move.l 8(%a5),%a4
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L5284
	tst.b %d0
	jne .L5315
	move.l 8(%a5),%a4
	clr.l %d0
	move.w 528(%a4),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	moveq #-84,%d7
	add.l %a5,%d7
	move.l %d7,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5316:
	cmp.l %a3,%d6
	jhi .L5321
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5313
	tst.l %d0
	jne .L5324
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5324
	lea (646,%a2),%a6
.L5321:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a4
	move.l 558(%a4),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a4),%d0
	jcc .L5325
	lea (-696,%a5),%a2
	clr.l %d6
	move.l %a4,-772(%a5)
.L5326:
	clr.l %d0
	move.b 1(%a3),%d0
	cmp.l %d6,%d0
	jhi .L5327
	moveq #1,%d0
	clr.l %d1
.L5328:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d6
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d6,%d0
	jne .L5326
	move.l -772(%a5),8(%a5)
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
	jhi .L5284
	move.l %d1,%d0
	jne .L5329
	moveq #1,%d0
.L5329:
	subq.l #1,%d0
	move.l 8(%a5),%a4
	move.l 642(%a4),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5330
	move.l %a0,%d0
.L5330:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5440
	move.l 8(%a5),%a4
	move.l 538(%a4),%a1
	move.l -88(%a5),%a0
	moveq #80,%d6
	cmp.l %a0,%d6
	jcs .L5313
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
	jsr f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5307
.L5327:
	move.l %d6,-(%sp)
	move.l -772(%a5),%a4
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -748(%a5)
	lea f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb,%a0
	jsr (%a0)
	clr.l %d0
	move.w -748(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	jra .L5328
.L5377:
	sub.l %a1,%a1
	jra .L5335
.L5315:
	moveq #-84,%d7
	add.l %a5,%d7
	pea 84.w
	clr.l -(%sp)
	move.l %d7,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5316
.L5374:
	clr.l %d0
	jra .L5297
.L5324:
	move.l %d7,%a6
	jra .L5321
.L5433:
	jsr (%a6)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l %d6,%a0
	move.l 28(%a0),-768(%a5)
	move.l 24(%a0),%d7
	move.l -768(%a5),%d0
	muls.l %d7,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d7
	jeq .L5319
	move.l 12(%a0),%d2
	clr.l %d3
	move.l %d4,-764(%a5)
	move.l %d5,-760(%a5)
	move.l 8(%a5),%d4
	move.l %d6,-772(%a5)
	move.l -768(%a5),%d6
.L5318:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d6,%d2
	cmp.l %d7,%d3
	jne .L5318
	move.l -772(%a5),%d6
	move.l %d4,8(%a5)
.L5319:
	move.l %d6,%a1
	clr.b 264(%a1)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a1)
	jsr memset
	lea (12,%sp),%sp
	move.l 8(%a5),-772(%a5)
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5320
	jra .L5441
.L5379:
	move.l -772(%a5),8(%a5)
	moveq #4,%d6
	jra .L5344
.L5339:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_45_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5338:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5429:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5296:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5438:
	pea g_anon_c39e5bc931c081e48198910bf7f72f7f_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5440:
	pea g_anon_c39e5bc931c081e48198910bf7f72f7f_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5325:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5437:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_46_llvm_8907648313213695846
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5313:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-484
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5443:
	lea (608,%a2),%a6
	move.l %a6,-476(%a5)
	move.w #20000,%d4
	clr.b %d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready,%a3
	sub.l %a4,%a4
	move.l %d6,-212(%a5)
	move.l %a2,%d7
.L5445:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
.L5446:
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jls .L5447
	tst.w %d6
	jne .L5452
.L5448:
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5447
.L5457:
	move.l %a6,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %a6,%d2
	jeq .L5765
	move.l 110(%a2),%d0
	cmp.l %a4,%d0
	jls .L6012
	lea (110,%a2),%a2
	move.l %a6,-212(%a5)
	move.l %d1,%a6
.L5452:
	moveq #7,%d1
	cmp.l -212(%a5),%d1
	jcs .L5449
	move.w -210(%a5),%a0
	move.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	lsl.l #3,%d1
	sub.l %a0,%d1
	add.l %d1,%d1
	move.l %d7,%a0
.L5454:
	cmp.l 896(%a0,%d1.l),%d0
	jcc .L6013
	move.l %a0,%d7
	moveq #1,%d6
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5457
.L5447:
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5446
.L6015:
	move.l -212(%a5),%a6
	tst.w %d6
	jne .L5455
	sub.l %a4,%a4
	tst.b %d3
	jne .L6014
.L5976:
	move.l %d7,%a2
.L5460:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
.L6012:
	move.l %a6,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %a6,%d6
	jeq .L5768
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %a6,-212(%a5)
	move.l %d1,%a6
	cmp.l %a4,%d0
	jhi .L5452
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5446
	jra .L6015
.L6013:
	addq.l #1,%a6
	moveq #8,%d5
	cmp.l %a6,%d5
	jeq .L5767
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %a4,%d0
	jhi .L5454
	move.l %a0,%d7
	moveq #1,%d6
	addq.l #1,%a6
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a6,%d0
	jne .L5446
	jra .L6015
.L6014:
	clr.b %d3
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5446
.L5765:
	move.w #7,%a6
	moveq #1,%d6
.L5458:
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
	jne .L6016
	btst #0,%d0
	jne .L5976
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L6017
.L5757:
	move.l -444(%a5),%a6
	clr.l 96(%a6)
.L5470:
	tst.w %d4
	jeq .L5976
	moveq #1,%d3
.L5444:
	move.l %d7,%a2
	lea (896,%a2),%a2
	sub.l %a6,%a6
	clr.w %d6
	jra .L5446
.L5768:
	move.l %a6,-212(%a5)
	moveq #1,%d6
.L5455:
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5458
.L6018:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5767:
	move.l %a0,%d7
	move.l -212(%a5),%a6
	moveq #1,%d6
	moveq #7,%d1
	cmp.l %a6,%d1
	jcc .L5458
	jra .L6018
.L6017:
	move.l %d7,%a0
	st 2247(%a0)
	move.l -444(%a5),%a6
	clr.l 96(%a6)
	jra .L5470
.L6016:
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
.L5462:
	move.b 105(%a4),%d6
	move.b %d5,%d3
	tst.b %d6
	jne .L5973
	tst.b %d5
	jne .L5460
	tst.w %d7
	jeq .L6019
	clr.l %d1
	move.b %d2,%d1
	move.l %d1,%d4
	subq.l #1,%d4
	move.l %d4,-460(%a5)
	cmp.b #24,%d2
	jhi .L6020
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
	move.w .L5478(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5478:
	.word .L5483-.L5478
	.word .L5482-.L5478
	.word .L5481-.L5478
	.word .L5480-.L5478
	.word .L5479-.L5478
	.word .L5477-.L5478
.L5479:
	moveq #0,%d0
	not.b %d0
	and.l %d4,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -54(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	bfextu %d4{#16:#8},%d5
	move.b %d5,-469(%a5)
	move.b -30(%a5),%d6
	move.w -50(%a5),%d1
	move.w -48(%a5),%d0
	move.w %d1,%d4
	add.w #-2048,%d4
	lea (16,%sp),%sp
	cmp.w #-4097,%d4
	jhi .L6021
	not.w %d1
	moveq #15,%d4
	asr.w %d4,%d1
	add.w #-32768,%d1
	move.w %d1,-454(%a5)
.L5507:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5508
	not.w %d0
	moveq #15,%d5
	asr.w %d5,%d0
	add.w #-32768,%d0
	move.w %d0,-468(%a5)
.L5509:
	move.b -29(%a5),%d4
.L5506:
	cmp.b #7,-469(%a5)
	jhi .L5495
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
	jeq .L6022
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5524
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
.L5499:
.L5496:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
.L5973:
	move.l -216(%a5),%a4
	move.w %d7,%d4
	move.l %a2,%d7
.L5463:
	tst.b %d3
	jne .L5976
	move.l -444(%a5),%a6
	tst.b 107(%a6)
	jne .L5470
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jne .L5757
	jra .L6017
.L5480:
	and.l #65535,%d4
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d4,%a1
	addq.l #1,%a1
	cmp.l %d0,%d4
	jcc .L5491
	move.b (%a0,%d4.l),-469(%a5)
	move.l %d4,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5491
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d4
	move.l %d4,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5491
	move.b (%a0,%d1.l),%d4
	pea -136(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d5
	move.w %d5,-454(%a5)
	move.w %d0,-468(%a5)
	addq.l #4,%sp
	jra .L5506
.L5481:
	move.w 10(%a2),%d4
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-468(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6023
	move.w 12(%a2),-456(%a5)
	cmp.w #-1,-456(%a5)
	jeq .L5503
	move.w -456(%a5),-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5503
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5789
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-228(%a5)
	clr.l -224(%a5)
	move.l -228(%a5),%d4
	or.l -224(%a5),%d4
	jeq .L5988
.L5721:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5985
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5985
.L5758:
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6035:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5482:
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	and.l #255,%d4
	move.l %d4,%a6
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	move.b -449(%a5),%d4
	btst #2,%d4
	jeq .L6024
	tst.b %d0
	jne .L6025
.L5500:
	move.b %d2,%d4
	subq.b #1,%d4
	move.b 107(%a4),%d2
	cmp.b %d4,%d2
	jls .L5984
	move.b %d4,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-308(%a5)
	clr.l -304(%a5)
	move.l -308(%a5),%d1
	or.l -304(%a5),%d1
	jeq .L5792
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5792
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcc .L5758
.L5792:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d4,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5477:
	move.b %d4,-469(%a5)
	move.w %d4,%d1
	and.w #255,%d1
	cmp.b #7,%d4
	jhi .L5495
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
	jeq .L6026
	cmp.b 2246(%a2),%d6
	jne .L5772
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L6027
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-364(%a5)
	clr.l -360(%a5)
	move.l -364(%a5),%d1
	or.l -360(%a5),%d1
	jne .L5775
	move.b %d4,2245(%a2)
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
.L5985:
	move.b 107(%a4),%d2
.L5984:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5483:
	tst.w %d4
	jne .L6028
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
	jeq .L5496
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %a0,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5496
	move.l %a1,%d1
	bfextu %d1{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5496
	clr.w 2252(%a2)
.L5998:
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6025:
	bfextu %d0{#16:#8},%d4
	move.b %d4,-465(%a5)
	cmp.b #2,108(%a4)
	seq %d1
	neg.b %d1
	move.b %d0,-472(%a5)
	cmp.b #16,%d0
	jls .L5501
	move.b #16,-472(%a5)
.L5501:
	clr.l %d4
	and.l #255,%d1
	move.l %d1,-456(%a5)
.L5502:
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	pea -156(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	btst #0,-150(%a5)
	jeq .L5675
	move.b -465(%a5),%d0
	add.b %d6,%d0
	bfextu %d0{#24:#5},%d1
	move.l %d1,%a0
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	and.b 2160(%a2,%a0.l),%d1
	jeq .L5675
.L5682:
	addq.b #1,%d6
	cmp.b -472(%a5),%d6
	jeq .L5683
	move.l 2324(%a2),%d3
	move.l 2328(%a2),%d5
	jra .L5502
.L5675:
	move.w -154(%a5),%d0
	jne .L6029
.L5681:
	moveq #15,%d3
	cmp.l %d4,%d3
	jcs .L5685
	move.b %d6,2196(%a2,%d4.l)
	addq.l #1,%d4
	jra .L5682
.L6029:
	move.l %d3,-124(%a5)
	move.l %d5,-120(%a5)
	and.l #65535,%d0
	move.l %d0,-116(%a5)
	pea -124(%a5)
	move.l -456(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	lea (12,%sp),%sp
	tst.l %d0
	jne .L5681
	jra .L5682
.L6023:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d2,%d0
	jcc .L5789
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d6
	and.l #65536,%d6
	move.l %d6,-260(%a5)
	clr.l -256(%a5)
	move.l -260(%a5),%d1
	or.l -256(%a5),%d1
	jne .L5721
.L5988:
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
.L6037:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6022:
	cmp.b 2246(%a2),%d6
	jne .L5771
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5978
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-372(%a5)
	clr.l -368(%a5)
	move.l -372(%a5),%d3
	or.l -368(%a5),%d3
	jeq .L5978
	clr.b %d3
	move.b %d6,-435(%a5)
	move.b %d4,-429(%a5)
	move.b %d6,-430(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d0
.L5530:
	move.l %a0,%d1
	move.l %a1,%d2
	move.w %a0,%d2
	swap %d2
	cmp.l 96(%a4),%d2
	jne .L5535
	move.l %a1,%d2
	bfextu %d2{#16:#8},%d1
	cmp.l -460(%a5),%d1
	jcs .L5535
	clr.w 2252(%a2)
.L5535:
	tst.b %d0
	jne .L5533
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
.L5537:
	tst.b %d3
	jeq .L5985
.L5538:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
.L5539:
	cmp.l %d3,%d2
	jeq .L5540
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5540
	move.l -472(%a5),%a6
	cmp.b #2,12(%a6)
	jeq .L6030
.L5540:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5539
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L6031
.L5543:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	move.l 2192(%a2),%d1
	moveq #31,%d2
	and.l %d6,%d2
	moveq #1,%d0
	lsl.l %d2,%d0
	move.l %d1,%d2
	and.l %d0,%d2
	addq.l #8,%sp
	jne .L5778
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a2),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a2)
	lea (24,%sp),%sp
	lea (896,%a2),%a0
	move.l -220(%a5),%a1
.L5545:
	tst.l (%a0)
	jeq .L6032
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5545
	tst.b 2342(%a2)
	jne .L5546
	move.b #2,2342(%a2)
.L5546:
	clr.l %d0
.L5548:
	move.l -464(%a5),%a6
	move.l %d0,900(%a6)
	move.w #7,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6040:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6030:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5540
.L6031:
	move.l -464(%a5),%a6
	move.b #3,908(%a6)
	jra .L5543
.L5771:
	move.b %d6,-430(%a5)
	moveq #1,%d3
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5519
.L5520:
	move.b -449(%a5),%d5
	btst #2,%d5
	jne .L5522
	move.l -464(%a5),%a0
	or.b #4,802(%a0,%a6.l)
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5522
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -84(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -78(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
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
	jne .L5462
	jra .L5973
.L5519:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5520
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
	jne .L5462
	jra .L5973
.L5522:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5525
	tst.b %d3
	jne .L6033
.L5979:
	move.b -469(%a5),2245(%a2)
	move.b %d4,-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -468(%a5),-426(%a5)
	move.w -454(%a5),-428(%a5)
	move.b %d4,-429(%a5)
	move.w -426(%a5),-432(%a5)
	move.w -428(%a5),-434(%a5)
.L6034:
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
	move.l -448(%a5),%d3
	jra .L5539
.L6033:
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
	jra .L6034
.L5508:
	lsl.w #4,%d0
	move.w %d0,-468(%a5)
	move.b -29(%a5),%d4
	jra .L5506
.L6021:
	lsl.w #4,%d1
	move.w %d1,-454(%a5)
	jra .L5507
.L5524:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d1
	and.l #65536,%d1
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d2
	or.l -384(%a5),%d2
	jne .L5773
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
	jra .L5984
.L6028:
	move.l 2324(%a2),%a6
	move.l 2328(%a2),-468(%a5)
	clr.l %d6
	move.w %d4,%d6
	move.l %d6,-480(%a5)
	move.l %a6,-148(%a5)
	move.l -468(%a5),-144(%a5)
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.l -480(%a5),%d6
	move.b (%a6,%d6.l),-452(%a5)
	cmp.b #31,-452(%a5)
	jls .L5550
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
	jeq .L5984
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5984
	bfextu %d5{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5984
	clr.w 2252(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6035
.L5978:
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
	jra .L5984
.L5778:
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a2),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a2)
	lea (24,%sp),%sp
	lea (896,%a2),%a0
	move.l -220(%a5),%a1
	jra .L5545
.L5503:
	move.b 14(%a2),%d6
	move.w %d4,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5687
	move.b 2245(%a2),-452(%a5)
	cmp.b #7,-452(%a5)
	jhi .L5688
	move.w %d4,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5689
	clr.w -424(%a5)
	clr.w -440(%a5)
.L5690:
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
	jeq .L5692
	move.w 60(%a6),%d0
	move.b 15(%a2),%d1
	move.w %d1,%a0
	cmp.w 2(%a2),%d0
	jne .L5693
	move.w 62(%a6),%d1
	cmp.w 4(%a2),%d1
	jeq .L6036
.L5693:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5698
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a4),%d2
	cmp.b %d0,%d2
	jls .L5496
	move.b %d0,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-244(%a5)
	clr.l -240(%a5)
	move.l -244(%a5),%d4
	or.l -240(%a5),%d4
	jne .L5721
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	move.b %d0,%d2
	jra .L6037
.L6036:
	move.w -424(%a5),%d3
	cmp.w 6(%a2),%d3
	jne .L5696
	move.w -440(%a5),%d5
	cmp.w 8(%a2),%d5
	jne .L5696
.L5694:
	move.w #512,%d5
	cmp.w %a1,%d5
	jeq .L6038
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5720
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d1
	and.l #65536,%d1
	move.l %d1,-268(%a5)
	clr.l -264(%a5)
	move.l -268(%a5),%d5
	or.l -264(%a5),%d5
	jne .L5715
.L5720:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5723
	bfextu %d0{#16:#8},%d5
	cmp.w #255,%d4
	jhi .L5736
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jeq .L5736
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d4,%d0
	jhi .L5736
	move.b %d4,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5736
	cmp.w #63,%d4
	jhi .L5731
	move.l -476(%a5),%a6
	move.l -468(%a5),%d0
	btst #0,(%a6,%d0.l)
	jeq .L6039
.L5736:
	cmp.b #-1,%d6
	jeq .L5970
.L5982:
	and.l #65535,%d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
.L5735:
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5983:
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	bfextu %d0{#0:#16},%d1
.L5750:
	btst #0,%d1
	jne .L5791
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5985
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5491
	cmp.l %d0,%d2
	jls .L5491
	move.l -452(%a5),%a6
	move.b (%a6,%d0.l),%d0
	jeq .L5985
	move.l -452(%a5),%a6
	move.b (%a6,%d3.l),%d1
	clr.l %d4
	move.b %d1,%d4
	jmi .L5754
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
	jls .L5620
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5620
	move.l -452(%a5),%a6
	clr.w %d0
	move.b (%a6,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a6,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5738:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5986:
	move.l %d0,-(%sp)
.L5993:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
.L6058:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6024:
	move.b -449(%a5),%d2
	or.b #4,%d2
	move.l -404(%a5),%a6
	move.b %d2,2(%a6)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5993
.L5772:
	move.b -429(%a5),%d4
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5520
	jra .L5519
.L6026:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcs .L5529
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5789:
	clr.b %d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5773:
	move.b %d6,-435(%a5)
	jra .L5530
.L6027:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	move.b -429(%a5),-418(%a5)
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-426(%a5)
	move.w -434(%a5),-428(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5550:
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
	move.w .L5555(%pc,%a1.l*2),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5555:
	.word .L5553-.L5555
	.word .L5582-.L5555
	.word .L5581-.L5555
	.word .L5581-.L5555
	.word .L5580-.L5555
	.word .L5579-.L5555
	.word .L5578-.L5555
	.word .L5577-.L5555
	.word .L5576-.L5555
	.word .L5575-.L5555
	.word .L5574-.L5555
	.word .L5573-.L5555
	.word .L5573-.L5555
	.word .L5572-.L5555
	.word .L5571-.L5555
	.word .L5570-.L5555
	.word .L5569-.L5555
	.word .L5568-.L5555
	.word .L5568-.L5555
	.word .L5567-.L5555
	.word .L5566-.L5555
	.word .L5565-.L5555
	.word .L5564-.L5555
	.word .L5563-.L5555
	.word .L5562-.L5555
	.word .L5561-.L5555
	.word .L5560-.L5555
	.word .L5559-.L5555
	.word .L5558-.L5555
	.word .L5557-.L5555
	.word .L5556-.L5555
	.word .L5554-.L5555
.L5525:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d2
	and.l #65536,%d2
	move.l %d2,-356(%a5)
	clr.l -352(%a5)
	move.l -356(%a5),%d5
	or.l -352(%a5),%d5
	jne .L5776
	tst.b %d3
	jeq .L5979
	move.b -430(%a5),-435(%a5)
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
.L5533:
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
	jne .L5538
	jra .L5985
.L6032:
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
	jra .L6040
.L6019:
	move.l -448(%a5),%d4
	tst.b 2342(%a2)
	jne .L5472
	move.b #1,2342(%a2)
.L5472:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5460
	tst.b 107(%a4)
	jne .L5460
	move.l -464(%a5),%a6
	cmp.b #2,908(%a6)
	jeq .L5756
	clr.l 96(%a4)
.L6041:
	move.l %a2,8(%a5)
	movem.l -524(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
.L5756:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L6041
.L5529:
	move.b %d2,107(%a4)
	move.l 2252(%a2),%a0
	move.l 2256(%a2),%a1
	move.l %a0,%d0
	and.l #65536,%d0
	move.l %d0,-380(%a5)
	clr.l -376(%a5)
	move.l -380(%a5),%d1
	or.l -376(%a5),%d1
	jeq .L5531
	move.b -418(%a5),%d4
	move.w -426(%a5),-468(%a5)
	move.w -428(%a5),-454(%a5)
	clr.b %d0
	jra .L5530
.L5683:
	tst.l %d4
	jeq .L5500
	move.b %d4,2249(%a2)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #6,904(%a6)
	move.b 107(%a4),%d2
	jra .L5984
.L5692:
	move.l -468(%a5),-(%sp)
	move.l -404(%a5),-(%sp)
	move.l %a2,-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5699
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	btst #0,-167(%a5)
	jeq .L6042
	move.l -166(%a5),%a0
	move.l -480(%a5),%a6
	move.w (%a6),%d0
	cmp.w #2,%d0
	jeq .L5787
	btst #0,13(%a6)
	jne .L6043
	move.l -480(%a5),%a6
	btst #0,7(%a6)
	jeq .L5719
	move.w 8(%a6),%d0
	move.w 10(%a6),%d1
.L5718:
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
.L5716:
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
.L5991:
	move.b -452(%a5),904(%a6)
.L5996:
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6071:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5687:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5722
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-236(%a5)
	clr.l -232(%a5)
	move.l -236(%a5),%d0
	or.l -232(%a5),%d0
	jeq .L5722
.L5715:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a4),%d1
	jne .L5720
	bfextu %d3{#16:#8},%d0
	cmp.l -460(%a5),%d0
	jcs .L5720
	clr.w 2252(%a2)
	jra .L5720
.L5722:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a1
	jsr (%a1)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jeq .L5763
.L5723:
	cmp.b #-1,%d6
	jeq .L6044
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	clr.l %d3
	move.b %d6,%d3
	move.l %d3,-460(%a5)
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
.L5745:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5751
.L5791:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5986
.L5751:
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
	jra .L5983
.L6038:
	cmp.b -452(%a5),%d4
	jeq .L5706
	move.w %d4,%d5
	and.w #255,%d5
	cmp.b #7,%d4
	jhi .L5707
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
	jne .L5708
	cmp.w %a0,%d1
	jne .L5708
	move.l -480(%a5),%a6
	move.b 71(%a6),-469(%a5)
.L5713:
	move.l -480(%a5),%a6
	move.b -469(%a5),71(%a6)
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5714
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-300(%a5)
	clr.l -296(%a5)
	move.l -300(%a5),%d1
	or.l -296(%a5),%d1
	jne .L5715
.L5714:
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5723
.L5763:
	bfextu %d0{#16:#8},%d5
	cmp.b #-1,%d6
	jne .L5982
.L5970:
	cmp.b #-1,%d5
	jeq .L6045
	move.b %d5,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
	jra .L5735
.L5776:
	move.b -430(%a5),-435(%a5)
	move.b %d3,%d0
	move.b %d4,-429(%a5)
	move.w -468(%a5),-432(%a5)
	move.w -454(%a5),-434(%a5)
	moveq #1,%d3
	jra .L5530
.L5775:
	move.b -429(%a5),%d4
	move.b -430(%a5),-435(%a5)
	move.w -432(%a5),-468(%a5)
	move.w -434(%a5),-454(%a5)
	clr.b %d0
	jra .L5530
.L6044:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L6046
	move.l -452(%a5),%a6
	move.b 1(%a6),%d6
	clr.l %d4
	move.w -456(%a5),%d4
	and.l #65535,%d3
	move.l %d3,-472(%a5)
	tst.b %d6
	jne .L5971
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
	clr.b %d6
	clr.l -460(%a5)
.L6048:
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5791
	jra .L5751
.L5696:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5694
.L5698:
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
	jeq .L6047
	move.l -464(%a5),%a6
	move.l -472(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	jra .L5996
.L5689:
	move.w %d4,%d1
	and.w #255,%d1
	move.w %d4,%d0
	and.w #248,%d0
	jne .L5691
	and.l #65535,%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	add.l %d1,%d0
	lsl.l #2,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.w 76(%a2,%d0.l),-424(%a5)
	move.w 78(%a2,%d0.l),-440(%a5)
	jra .L5690
.L5531:
	move.b %d4,2245(%a2)
	move.b 107(%a4),%d2
	jra .L5984
.L5699:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5720
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-276(%a5)
	clr.l -272(%a5)
	move.l -276(%a5),%d0
	or.l -272(%a5),%d0
	jeq .L5720
	jra .L5715
.L6047:
	cmp.b #2,%d1
	jeq .L5692
	cmp.w %a1,%d5
	jls .L5692
	move.l -464(%a5),%a6
	move.l -484(%a5),900(%a6)
	move.b -452(%a5),904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6062:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6042:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5720
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d0
	and.l #65536,%d0
	move.l %d0,-284(%a5)
	clr.l -280(%a5)
	move.l -284(%a5),%d1
	or.l -280(%a5),%d1
	jeq .L5720
	jra .L5715
.L5971:
	and.l #255,%d6
	clr.l %d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
.L5742:
	move.l %d3,-460(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5743
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5746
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
	jne .L5746
.L5743:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5742
	clr.l %d3
.L5747:
.L5748:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5749
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5747
	clr.b %d6
	clr.l -460(%a5)
	jra .L6048
.L5746:
	move.b %d3,%d6
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea (-200,%a5),%a0
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	move.l %d4,-(%sp)
	move.l -460(%a5),-(%sp)
	move.l -472(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	jsr (%a6)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5791
	jra .L5751
.L5749:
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
	jne .L5791
	jra .L5751
.L6039:
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5736
	cmp.b #1,%d6
	jeq .L5733
	cmp.b #-1,%d6
	jne .L5982
	cmp.b #-1,%d5
	jeq .L5739
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d5,%d0
	move.l %d0,-(%sp)
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jeq .L5739
	move.b %d5,%d6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5983
.L5556:
	lsl.l #2,%d1
	lea (%a4,%d1.l),%a1
	move.l -460(%a5),%d0
.L5608:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5658
	tst.b -1(%a1)
	jeq .L5659
.L5658:
	subq.l #4,%a1
	cmp.l %a4,%a1
	jeq .L5782
	subq.l #1,%d0
	jra .L5608
.L5659:
	move.l %d0,-460(%a5)
	cmp.b %d2,%d0
	jcc .L5998
	move.b %d0,%d2
.L5660:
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
	jeq .L5496
	move.l %a1,%d6
	bfextu %d6{#16:#8},%d4
	cmp.l %d4,%d1
	jhi .L5496
	move.l %a0,%d0
	move.l %a1,%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jne .L5496
.L6065:
	clr.w 2252(%a2)
	jra .L5998
.L5782:
	move.b -469(%a5),%d2
	clr.l %d1
	jra .L5660
.L5557:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.b %d2
	jne .L5654
	clr.w 2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jeq .L5981
	tst.w 2238(%a2)
	jne .L5657
	move.w #16384,2238(%a2)
.L5657:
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
.L5655:
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6049:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5654:
	move.w #16384,2240(%a2)
	move.l -456(%a5),2228(%a2)
	tst.w %d0
	jne .L5657
	move.w #16384,%d0
.L5981:
	move.l #2238,%d1
	move.w %d0,(%a2,%d1.l)
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #5,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6049
.L5560:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	tst.w 2252(%a2)
	jne .L5985
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
.L5990:
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
.L6050:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5561:
	addq.w #1,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L6050
.L5558:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word,%a6
	jsr (%a6)
	move.w %d0,%d2
	move.l %d3,-(%sp)
	jsr (%a6)
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #8,%sp
	cmp.w #-32768,%d2
	jeq .L6051
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5651
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-400(%a5)
.L5652:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5653
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-398(%a5)
	move.w -406(%a5),%d1
.L5605:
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
.L6052:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5559:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b 2251(%a2),%d1
	jeq .L5985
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	jra .L5990
.L5651:
	lsl.w #4,%d2
	move.w %d2,-400(%a5)
	jra .L5652
.L6051:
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
	jra .L6052
.L5564:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d3
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	lea (896,%a2),%a6
	move.l %a6,-472(%a5)
	clr.l %d2
.L5643:
	cmp.l -448(%a5),%d2
	jeq .L5644
	move.l -472(%a5),%a6
	tst.l (%a6)
	jeq .L5644
	move.l -472(%a5),%a6
	cmp.b 10(%a6),%d3
	jeq .L6053
.L5644:
	addq.l #1,%d2
	moveq #110,%d0
	add.l %d0,-472(%a5)
	moveq #8,%d1
	cmp.l %d2,%d1
	jne .L5643
	cmp.b 106(%a4),%d3
	jne .L5985
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	addq.l #8,%sp
	jra .L6050
.L5733:
	move.l #65535,-(%sp)
	pea 1.w
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
	jsr (%a6)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5735
.L5739:
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d4,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5986
.L5653:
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
	jra .L6052
.L5562:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6054
.L5647:
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	clr.l %d0
	move.b %d2,%d0
	swap %d0
	clr.w %d0
	moveq #1,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (28,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5563:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5993
.L6054:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5647
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
.L6056:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5566:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6055
.L5597:
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	swap %d2
	clr.w %d2
	or.w #512,%d2
	move.l %d2,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (20,%sp),%sp
.L6073:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5567:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	tst.w %d0
	jne .L5596
	moveq #1,%d0
.L5596:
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
	jne .L5462
	jra .L5973
.L5565:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.l %a2,%d1
	add.l #1776,%d1
	lea (896,%a2),%a0
.L5641:
	tst.l (%a0)
	jeq .L5642
	cmp.b 10(%a0),%d2
	jeq .L5985
.L5642:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5641
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	pea 3.w
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (16,%sp),%sp
.L6064:
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6055:
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5597
	move.l -464(%a5),%a6
	clr.l 900(%a6)
	move.w #8,904(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6056
.L6053:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a6)
	addq.l #8,%sp
	jra .L5644
.L5568:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d0
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5639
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
	jne .L5462
	jra .L5973
.L5569:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5491
	cmp.l -468(%a5),%d0
	jcc .L5491
	move.b (%a6,%d6.l),%d1
	move.b (%a6,%d0.l),%d2
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5638
	move.b %d2,1680(%a2,%d0.l)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5554:
	clr.b 107(%a4)
	move.l %a2,%d0
	add.l #1776,%d0
	lea (896,%a2),%a0
.L5609:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5609
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5661:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -476(%a5),%a0
	jne .L5661
	move.w 2238(%a2),2240(%a2)
	move.b #1,2244(%a2)
	clr.w 2252(%a2)
	pea 1792.w
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	jra .L5990
.L5576:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	clr.l %d0
	move.b -440(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	lea (12,%sp),%sp
	cmp.b #63,%d2
	jhi .L5633
	and.l #255,%d2
	move.l %d0,1776(%a2,%d2.l*4)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5572:
	addq.w #8,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5993
.L5573:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	clr.l %d3
	move.b %d2,%d3
	move.l -480(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-456(%a5)
	cmp.l -468(%a5),%a0
	jcc .L5491
	move.b (%a6,%a0.l),%d4
	clr.l %d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -454(%a5),%d0
	move.l -404(%a5),%a0
	move.w %d0,(%a0)
	tst.b %d2
	jlt .L5634
	lea 2032(%a2,%d3.l),%a1
	move.l %a1,-460(%a5)
	move.b (%a1),%d5
	cmp.b #11,-452(%a5)
	jeq .L6057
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
	jls .L5669
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5670
	moveq #1,%d0
.L5670:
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
	jeq .L5672
	cmp.b -452(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-469(%a5)
.L5672:
	move.l %d2,2216(%a2)
	move.l %d3,2220(%a2)
	add.b -469(%a5),%d0
.L5668:
	move.b %d0,%d1
	addq.b #1,%d1
	move.l -460(%a5),%a0
	move.b %d1,(%a0)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -456(%a5),%d0
	cmp.l -468(%a5),%d0
	jcc .L5620
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5620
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L6058
.L5574:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %d3,-(%sp)
	clr.l %d0
	move.b -440(%a5),%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	lea (16,%sp),%sp
	tst.l %d0
	jne .L6059
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5575:
	move.l %d6,-140(%a5)
	move.l %a5,%d2
	add.l #-148,%d2
	move.l %d2,-(%sp)
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word,%a6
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	lea (20,%sp),%sp
	tst.l %d0
	jne .L5590
	move.w %d4,%d3
.L5590:
	swap %d3
	clr.w %d3
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L6058
.L6059:
	swap %d2
	clr.w %d2
	move.l %d2,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L6058
.L5669:
	tst.b %d4
	jne .L5673
	moveq #1,%d4
.L5673:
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
	jra .L5668
.L6057:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5668
	move.b %d5,%d0
	jra .L5668
.L5570:
	cmp.l -468(%a5),%d6
	jcc .L5491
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (12,%sp),%sp
	jra .L6058
.L5571:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d1
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d1
	jhi .L5637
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
	jne .L5462
	jra .L5973
.L5580:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5491
	cmp.l -468(%a5),%d0
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	move.b (%a6,%d0.l),%d1
	addq.w #3,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	cmp.b #7,%d2
	jhi .L5617
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L6060
	move.b %d1,44(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L5578:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	clr.l %d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jne .L5985
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5985
	clr.l %d1
	move.b %d0,%d1
	move.b %d2,1744(%a2,%d1.l)
	addq.b #1,%d0
	move.b %d0,2248(%a2)
	move.l #1280,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	jra .L5990
.L5579:
	move.l -480(%a5),%d1
	addq.l #2,%d1
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d6
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%d1
	jcc .L5491
	move.b (%a6,%d1.l),%d5
	cmp.l -468(%a5),%d0
	jcc .L5491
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
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	clr.l %d0
	move.w -60(%a5),%d0
	clr.l %d1
	move.b %d5,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	lea (16,%sp),%sp
	cmp.l -468(%a5),%d0
	jcc .L5620
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -468(%a5),%a0
	jcc .L5620
	move.b (%a6,%d0.l),%d1
	move.b (%a6,%a0.l),%d0
	cmp.b #7,%d6
	jhi .L5622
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
	jeq .L6061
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
	jeq .L5985
	move.l -464(%a5),%a6
	move.l %d3,900(%a6)
	move.b %d6,904(%a6)
	move.b #4,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6062
.L5582:
	move.l -480(%a5),%d0
	addq.l #2,%d0
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	clr.l %d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-424(%a5)
	jeq .L5612
	move.l %a4,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6063
.L5612:
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (16,%sp),%sp
	jra .L6064
.L5553:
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
	jeq .L5496
	bfextu %d1{#16:#8},%d4
	cmp.l -460(%a5),%d4
	jcs .L5496
	move.w %d0,%d1
	swap %d1
	cmp.l -456(%a5),%d1
	jeq .L6065
	jra .L5496
.L6045:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a6
	move.l #65535,-(%sp)
	clr.l %d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5983
.L6043:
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
	jra .L5716
.L5787:
	clr.w %d0
	move.w %d0,(%a2)
	move.l -208(%a5),2(%a2)
	move.l -204(%a5),6(%a2)
	move.l -464(%a5),%a6
	move.l %a0,900(%a6)
	jra .L5991
.L5719:
	btst #0,%d0
	jeq .L5787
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
	jra .L5716
.L5708:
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
	jlt .L6066
.L5710:
	tst.l %d1
	jlt .L6067
	move.l %d1,%a0
.L5711:
	cmp.l %d0,%a0
	jls .L5712
	bfextu %d1{#0:#1},%d1
	move.b %d1,-469(%a5)
	jra .L5713
.L6066:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5710
.L6067:
	sub.l %d5,%a0
	jra .L5711
.L5712:
	tst.l %a6
	jlt .L5713
	move.b #3,-469(%a5)
	jra .L5713
.L5706:
	subq.b #1,%d2
	cmp.b 107(%a4),%d2
	jcc .L5714
	move.b %d2,107(%a4)
	move.l 2252(%a2),%d2
	move.l 2256(%a2),%d3
	move.l %d2,%d5
	and.l #65536,%d5
	move.l %d5,-252(%a5)
	clr.l -248(%a5)
	move.l -252(%a5),%d0
	or.l -248(%a5),%d0
	jne .L5715
	move.l 2324(%a2),-452(%a5)
	move.l 2328(%a2),%d2
	move.l -468(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -452(%a5),-(%sp)
	move.l #f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,%d5
	move.l %d5,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	bfextu %d0{#0:#16},%d3
	cmp.w #-1,-456(%a5)
	jne .L5723
	jra .L5763
.L5577:
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	addq.w #2,%d4
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L6068
	tst.b %d0
	jeq .L5985
	and.l #255,%d0
	lea 1744(%a2,%d0.l),%a0
	move.l %a0,-472(%a5)
	lea (1744,%a2),%a0
	clr.l %d1
.L5629:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L6069
	addq.l #1,%a0
	cmp.l -472(%a5),%a0
	jne .L5629
	move.b 107(%a4),%d2
	jra .L5984
.L6063:
	move.l %d3,-(%sp)
	move.l -448(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5612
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
	jne .L5462
	jra .L5973
.L5581:
	move.l -480(%a5),%a0
	addq.l #2,%a0
	cmp.l -468(%a5),%d6
	jcc .L5491
	move.b (%a6,%d6.l),%d2
	move.l -480(%a5),%d0
	addq.l #3,%d0
	cmp.l -468(%a5),%a0
	jcc .L5491
	move.b (%a6,%a0.l),%d3
	cmp.b #2,-452(%a5)
	jeq .L6070
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside
	move.w -180(%a5),-420(%a5)
	move.w -178(%a5),-416(%a5)
	move.b -176(%a5),-417(%a5)
	move.l -404(%a5),%a6
	move.w %d4,(%a6)
	move.b -175(%a5),%d1
	lea (20,%sp),%sp
	cmp.b #2,%d1
	jeq .L5616
.L5615:
	cmp.b #7,%d2
	jhi .L5662
	clr.l %d4
	move.b %d2,%d4
	move.l %d4,%d0
	lsl.l #3,%d0
	add.l %d4,%d0
	lsl.l #2,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	cmp.b #-1,86(%a2,%d0.l)
	jeq .L5616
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	move.w -174(%a5),%d0
	and.w #1,%d0
	and.l %d0,%d3
	lea (28,%sp),%sp
	btst #0,%d3
	jeq .L5985
	move.l -464(%a5),%a6
	move.l -172(%a5),900(%a6)
	move.b %d2,904(%a6)
	move.b #3,905(%a6)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	jra .L6071
.L6061:
	move.l %d3,46(%a0)
	move.l -456(%a5),50(%a0)
	clr.w 54(%a0)
	move.w %d1,56(%a0)
	move.w #2,58(%a0)
	move.b 107(%a4),%d2
	jra .L5984
.L6060:
	move.b %d1,71(%a0)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6069:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L6072
	move.l %a0,-(%sp)
	pea 1744(%a2,%d1.l)
	pea 1744(%a2,%a1.l)
	jsr memmove
	subq.b #1,2248(%a2)
	move.l #1536,%d0
	or.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	lea (20,%sp),%sp
	jra .L6073
.L5616:
	tst.b 2342(%a2)
	jne .L5985
	move.b #3,2342(%a2)
	move.b 107(%a4),%d2
	move.b 2244(%a2),%d5
	and.b #1,%d5
	move.b %d5,%d3
	subq.w #1,%d7
	tst.b %d2
	jne .L5462
	jra .L5973
.L6070:
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots
	bfextu %d0{#0:#16},%d4
	move.w %d4,-420(%a5)
	move.w %d0,-416(%a5)
	move.l -404(%a5),%a6
	move.w -138(%a5),(%a6)
	addq.l #4,%sp
	st -417(%a5)
	moveq #1,%d1
	jra .L5615
.L5662:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5622:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6072:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5617:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5707:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5731:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5639:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5634:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6020:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5449:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5688:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5633:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5685:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5691:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5491:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5638:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6068:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5637:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5495:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6046:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5620:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5754:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin:
	lea (-28,%sp),%sp
	movem.l #14398,-(%sp)
	move.l 64(%sp),%a2
	move.l 68(%sp),%a5
	move.l 72(%sp),%d2
	move.l 84(%sp),%d3
	move.l 88(%sp),%d4
.L6075:
	move.l %a5,2324(%a2)
	move.l %d2,2328(%a2)
	move.l 76(%sp),2332(%a2)
	move.l 80(%sp),2336(%a2)
	pea 2252.w
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	lea (12,%sp),%sp
	tst.l %d2
	jeq .L6108
	move.b (%a5),2245(%a2)
	move.l %d3,2216(%a2)
	move.l %d4,2220(%a2)
	moveq #2,%d0
	cmp.l %d2,%d0
	jcc .L6077
	move.b 2(%a5),%d0
	jne .L6109
	moveq #6,%d1
	cmp.l %d2,%d1
	jcc .L6110
	move.b 6(%a5),%d4
	jne .L6094
	moveq #13,%d0
	cmp.l %d2,%d0
	jcc .L6083
.L6093:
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn
	lea (16,%sp),%sp
	move.l %a2,64(%sp)
	movem.l (%sp)+,#31772
	lea (28,%sp),%sp
	jra f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
.L6113:
	move.b 6(%a5),%d4
	jeq .L6093
.L6094:
	and.l #255,%d4
	lea (608,%a2),%a3
	clr.l %d3
	lea (34,%sp),%a6
	lea f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object,%a4
.L6091:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d3,%d0
	jeq .L6111
	addq.l #1,%d3
	move.b 55(%sp),1072(%a3)
	move.b 56(%sp),%d1
	and.b #1,%d1
	move.b %d1,(%a3)
	addq.l #1,%a3
	cmp.l %d4,%d3
	jne .L6091
	moveq #13,%d0
	cmp.l %d2,%d0
	jcs .L6093
	jra .L6083
.L6109:
	and.l #255,%d0
	subq.l #1,%d0
	moveq #63,%d1
	cmp.l %d0,%d1
	jcs .L6112
.L6082:
	moveq #19,%d1
	cmp.l %d2,%d1
	jcc .L6083
	clr.l %d1
	move.b 18(%a5),%d1
	lsl.l #8,%d1
	or.b 19(%a5),%d1
	move.l %d1,%a0
	cmp.l %d2,%d1
	jhi .L6088
	lea (1776,%a2),%a1
	and.l #65535,%d0
	lsl.l #2,%d0
	lea 1780(%a2,%d0.l),%a3
.L6087:
	move.l %d2,%d0
	sub.l %a0,%d0
	moveq #3,%d1
	cmp.l %d0,%d1
	jcc .L6088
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
	jeq .L6113
.L6086:
	clr.l %d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	move.l %a1,%a0
	sub.l %a2,%a0
	lea -1776(%a0,%d0.l),%a0
	cmp.l %d2,%a0
	jls .L6087
.L6088:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6112:
	moveq #63,%d0
	jra .L6082
.L6111:
	pea g_anon_b85215ae8d6b7898386600af2b578148_18_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6083:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6110:
	pea g_anon_b134764aafe064465c6579578ae6381b_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6077:
	pea g_anon_b85215ae8d6b7898386600af2b578148_5_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6108:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6115:
	move.l 830(%a2),%d0
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d1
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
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
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #8248,-(%sp)
.L6118:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.l 534(%a4),%a2
	move.l 530(%a4),%a3
	lea (12,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L6119
	tst.l 52(%a2)
	jne .L6168
.L6119:
	move.b #1,360(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play10first_disk
	move.l 6(%a3),-(%sp)
	move.l 2(%a3),-(%sp)
	move.l 8(%a5),%a2
	pea 542(%a2)
	pea -26(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game
	lea (20,%sp),%sp
	btst #0,-26(%a5)
	jeq .L6120
	clr.l %d0
	move.b -25(%a5),%d0
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_51(%d0.l*8),%a0
	move.l (%a0),%a3
	move.l 4(%a0),%a2
	move.l 8(%a5),%a4
	moveq #-1,%d2
	move.l %d2,818(%a4)
	clr.l 814(%a4)
	move.w #2,%a1
	moveq #12,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_5,%a0
	clr.l %d0
.L6121:
	tst.l %d1
	jne .L6169
.L6124:
	moveq #1,%d1
	cmp.l %a1,%d1
	jeq .L6127
	move.w #1,%a1
	move.l %a2,%d1
	move.l %a3,%a0
	jeq .L6124
	jra .L6169
.L6120:
	move.l -24(%a5),%a3
	tst.l %a3
	jeq .L6170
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
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_12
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
	jsr (f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (28,%sp),%sp
	tst.b %d0
	jne .L6171
.L6129:
	move.l -46(%a5),2324(%a2)
	move.l -42(%a5),2328(%a2)
	move.l -38(%a5),2332(%a2)
	move.l -34(%a5),2336(%a2)
	pea 2252.w
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L6127:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#7172
	unlk %a5
	rts
.L6168:
	cmp.b #-2,34(%a2)
	jne .L6119
	move.l %a3,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	move.w -16(%a5),34(%a2)
	addq.l #4,%sp
	jra .L6119
.L6169:
	add.l %a0,%d1
.L6125:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6126
	move.l 8(%a5),%a4
	move.b -1(%a0),734(%a4,%d0.l)
	move.l 814(%a4),%d0
	addq.l #1,%d0
	move.l %d0,814(%a4)
.L6126:
	cmp.l %d1,%a0
	jne .L6125
	jra .L6124
.L6170:
	move.l 8(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	moveq #12,%d1
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_5,%a0
	move.w #2,%a1
	clr.l %d0
	add.l %a0,%d1
.L6137:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6138
	move.l 8(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6138:
	cmp.l %d1,%a0
	jne .L6137
.L6139:
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a1,%d2
	jeq .L6127
	move.w #1,%a1
	add.l %a0,%d1
	jra .L6137
.L6171:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L6129
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L6130
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a4
	cmp.b 3(%a4),%d1
	jcc .L6129
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L6132
	move.l -46(%a5),%a4
	cmp.b 5(%a4),%d0
	jcs .L6134
	cmp.b #-1,%d0
	jne .L6129
.L6134:
	move.b 2251(%a2),%d1
	move.w %d1,%a3
	cmp.b #-1,%d0
	jeq .L6135
	move.l #512,%d2
	or.b %d0,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6135:
	move.w %a3,%d0
	cmp.b #-1,%d0
	jeq .L6136
	move.l #256,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L6136:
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
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_8,%a0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_8+7,%d1
	clr.l %d0
.L6141:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6142
	move.l 8(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6142:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6141
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a2
	move.l %d0,822(%a2)
	movem.l -64(%a5),#7172
	unlk %a5
	rts
.L6132:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6130:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L6173:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	move.w .L6176(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L6176:
	.word .L6184-.L6176
	.word .L6183-.L6176
	.word .L6182-.L6176
	.word .L6181-.L6176
	.word .L6180-.L6176
	.word .L6179-.L6176
	.word .L6178-.L6176
	.word .L6177-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
	.word .L6172-.L6176
.L6183:
	btst #0,185(%a2)
	jeq .L6195
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6175:
.L6172:
	move.l (%sp)+,%a2
	rts
.L6177:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
.L6184:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin
.L6182:
	btst #0,185(%a2)
	jeq .L6196
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save
.L6181:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4load
.L6180:
	move.b 837(%a2),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	moveq #2,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
.L6179:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
.L6178:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
.L6195:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6172
.L6196:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-216
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.w 14(%a5),-182(%a5)
.L6198:
	moveq #3,%d0
	cmp.l 2328(%a4),%d0
	jcc .L6199
	move.l 2324(%a4),%a0
	move.b 3(%a0),%d0
	jeq .L6200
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
.L6202:
	move.w -182(%a5),%d2
	add.w %d2,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L6205
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -172(%a5),%d1
	jls .L6228
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L6205
	move.b #2,59(%a6)
.L6205:
	cmp.w #2,(%a6)
	jeq .L6232
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6303
.L6232:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jeq .L6304
.L6296:
.L6203:
	addq.l #1,-190(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -190(%a5),%d0
	jne .L6202
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6303:
	move.l -170(%a5),%a0
	move.l 2324(%a0),%a2
	move.l 2328(%a0),%a3
	move.l -190(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -124(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.w -118(%a5),%d0
	lea (16,%sp),%sp
	jne .L6305
	move.l #3840,-162(%a5)
	move.l #15360,%d2
.L6234:
	and.l #255,%d3
	move.l %d3,-186(%a5)
	clr.l %d0
	move.w -12(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	moveq #26,%d1
	cmp.l %d0,%d1
	jle .L6235
	moveq #26,%d0
.L6235:
	muls.l %d2,%d0
	mulu.l #1374389535,%d1:%d0
	lsr.l #8,%d1
	muls.l -180(%a5),%d1
	move.l %d1,-210(%a5)
	move.w -38(%a5),%d0
	jeq .L6265
	move.w -32(%a5),%d1
	move.l -36(%a5),%d2
	add.l %d2,-210(%a5)
	move.w -46(%a5),%a1
	move.w -44(%a5),%d6
	move.w -42(%a5),-202(%a5)
	move.w -40(%a5),-200(%a5)
.L6240:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jhi .L6306
.L6263:
	sub.l %d2,-210(%a5)
	add.w -202(%a5),%a1
	move.w %a1,-14(%a5)
	add.w -200(%a5),%d6
	move.w %d6,-12(%a5)
	clr.w -38(%a5)
.L6265:
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6256
	move.l %a3,%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	pea (%a2,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
	move.w -204(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),-204(%a5)
	lea (24,%sp),%sp
	move.w -204(%a5),%d2
	btst #0,%d2
	jeq .L6239
	move.w -14(%a5),%d5
	move.w -12(%a5),%d7
	move.l %a2,-198(%a5)
	move.l %a6,-166(%a5)
.L6241:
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
	jne .L6269
	cmp.w %d7,%d6
	jne .L6269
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
.L6249:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L6249
	move.w %d3,-202(%a5)
	move.w %d4,-200(%a5)
	tst.l %d0
	jne .L6307
	clr.w -38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w %d3,-42(%a5)
	move.w %d4,-40(%a5)
.L6254:
	move.w %d5,-14(%a5)
	move.w %d7,-12(%a5)
	move.l -186(%a5),-(%sp)
	move.l %a3,-(%sp)
	move.l -198(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	clr.l %d0
	move.w -130(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a3,%d0
	jhi .L6256
	move.l %a3,%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -198(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
	move.w -204(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),-204(%a5)
	lea (24,%sp),%sp
	move.w -204(%a5),%d2
	btst #0,%d2
	jne .L6241
	move.l -166(%a5),%a6
.L6239:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6259
	move.b %d0,-3(%a5)
.L6259:
	move.w #2,-74(%a5)
.L6264:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6319:
	move.l -176(%a5),%d2
	cmp.l -190(%a5),%d2
	jne .L6296
.L6304:
	move.l -170(%a5),%a4
.L6200:
	move.b 2250(%a4),%d5
	jeq .L6206
	and.l #255,%d5
	lea (682,%a4),%a2
	clr.l %d3
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -182(%a5),%d6
.L6207:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6308
	move.w %d6,%d1
.L6208:
	move.w (%a2),%d0
	jeq .L6224
.L6310:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L6225
	move.w %d0,%a0
.L6225:
	move.w %d0,%d2
	sub.w %a0,%d2
	move.w %d2,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6309
.L6226:
	tst.w %d2
	jeq .L6224
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6310
.L6224:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L6207
.L6206:
	move.l %a4,-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	clr.l %d2
	move.w -182(%a5),%d2
	lea (900,%a4),%a0
	move.l %a4,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L6209:
	cmp.b #1,5(%a0)
	jeq .L6311
.L6210:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6209
.L6313:
	move.w 2238(%a4),%d1
	move.w 2240(%a4),%a0
	cmp.w %a0,%d1
	jeq .L6219
	clr.l %d0
	move.w 2242(%a4),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6312
	cmp.w %a0,%d1
	jcc .L6214
.L6315:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6297
.L6216:
	move.w %a0,2238(%a4)
.L6219:
	btst #0,2244(%a4)
	jeq .L6220
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6221:
.L6228:
	add.w -182(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L6205
	cmp.w 56(%a6),%d1
	jcs .L6205
	move.b #2,59(%a6)
	jra .L6205
.L6309:
	move.l %d4,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6226
.L6311:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L6211
	clr.l %d0
	move.l %d0,(%a0)
.L6314:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6209
	jra .L6313
.L6211:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6314
.L6220:
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -256(%a5),#23804
	unlk %a5
	rts
.L6305:
	clr.l %d2
	move.w %d0,%d2
	bfextu %d0{#16:#14},%d0
	move.l %d0,-162(%a5)
	jra .L6234
.L6214:
	cmp.w %d1,%d0
	jcc .L6216
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L6216
.L6297:
	move.w %d1,%a0
	move.w %a0,2238(%a4)
	jra .L6219
.L6312:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L6214
	jra .L6315
.L6269:
	tst.l %d3
	jlt .L6244
	tst.l %d4
	jlt .L6316
	cmp.l %d3,%d4
	jls .L6298
.L6246:
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
.L6321:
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
	jra .L6249
.L6316:
	move.l %a2,%d0
	sub.l -214(%a5),%d0
	cmp.l %d3,%d0
	jhi .L6246
.L6298:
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
	jra .L6249
.L6307:
	clr.l %d2
.L6253:
	move.l %d0,%a0
	add.l %d2,%a0
	lsr.l #1,%d2
	cmp.l %a0,%d1
	jcs .L6251
	add.l %d0,%d2
	sub.l %a0,%d1
.L6251:
	lsr.l #2,%d0
	jne .L6253
.L6252:
	move.w %d2,%d0
	move.w %d2,-38(%a5)
	move.w %a1,-46(%a5)
	move.w %d6,-44(%a5)
	clr.l -36(%a5)
	move.w -202(%a5),-42(%a5)
	move.w -200(%a5),-40(%a5)
	tst.w %d2
	jeq .L6254
	move.l %a6,%a0
	move.l %a2,%d1
	move.l -198(%a5),%a2
	move.l -166(%a5),%a6
	cmp.b #1,-191(%a5)
	jls .L6317
	tst.l %d3
	jlt .L6318
.L6261:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
.L6323:
	and.l #65535,%d0
	move.l %d0,%d2
	lsl.l #8,%d2
	mulu.w -178(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -210(%a5),%d2
	jls .L6263
.L6306:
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
	jra .L6319
.L6244:
	move.l %a6,%d0
	sub.l %a4,%d0
	tst.l %d4
	jlt .L6320
	cmp.l %d4,%d0
	jcs .L6246
.L6268:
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
	jra .L6249
.L6320:
	move.l %a2,%d1
	sub.l -214(%a5),%d1
	cmp.l %d0,%d1
	jls .L6268
	bfextu %d4{#0:#1},%d0
	move.b %d0,-191(%a5)
	jra .L6321
.L6317:
	tst.l %d4
	jlt .L6322
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
.L6324:
	muls.l -162(%a5),%d3
	and.l #65535,%d2
	divu.l %d2,%d3
	lsl.l #2,%d3
	mulu.l #1374389535,%d2:%d3
	lsr.l #4,%d2
	move.w %d2,%d1
	move.w %d2,-32(%a5)
	jra .L6323
.L6318:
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
	jra .L6323
.L6322:
	move.l %d1,%d4
	sub.l -214(%a5),%d4
	move.l %d4,%d3
	lsl.l #2,%d3
	add.l %d4,%d3
	lsr.l #1,%d3
	jra .L6324
.L6256:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6308:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6199:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6326:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6328
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6329
	subq.w #2,%d0
	and.l #65535,%d0
	move.w .L6332(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6332:
	.word .L6336-.L6332
	.word .L6335-.L6332
	.word .L6334-.L6332
	.word .L6333-.L6332
	.word .L6331-.L6332
.L6331:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6362:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6539
.L6363:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6362
.L6328:
	clr.b %d0
.L6436:
.L6325:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6329:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6540
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6345:
	tst.l (%a2)
	jne .L6541
.L6346:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6345
	cmp.w #-1,-66(%a5)
	jeq .L6542
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6543
.L6379:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6382
.L6383:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6328
.L6381:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6328
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6328
.L6378:
	move.l %a3,%a2
	clr.l %d4
.L6384:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6385
	cmp.b #1,12(%a2)
	jeq .L6544
.L6385:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6384
	cmp.b #7,%d2
	jhi .L6545
	and.l #255,%d2
	move.l %d2,%d0
	lsl.l #3,%d0
	add.l %d2,%d0
	lsl.l #2,%d0
	add.l %d2,%d0
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d0.l*2)
	tst.b -52(%a5)
	jne .L6388
	st -60(%a5)
.L6388:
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
.L6389:
	tst.l (%a3)
	jeq .L6546
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6389
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6328
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6325
.L6541:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6346
	clr.b %d0
	jra .L6325
.L6333:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6342
	tst.b %d0
	jeq .L6547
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
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,%a3
.L6353:
	move.l 4(%a2),%a1
	tst.l %a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	clr.l %d0
.L6354:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6548
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6354
.L6358:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6353
	clr.b %d2
.L6356:
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6359:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6360
	tst.b %d2
	jne .L6397
.L6398:
	btst #0,10(%a3)
	jne .L6444
	cmp.l -68(%a5),%a2
	jeq .L6404
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6360
	addq.l #1,%a2
	jra .L6398
.L6334:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6328
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6549
	cmp.b %d3,%d0
	jls .L6328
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
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice
	move.b -10(%a5),%d3
	lea (20,%sp),%sp
	btst #0,%d3
	jne .L6550
.L6393:
	moveq #7,%d5
	cmp.l %d4,%d5
	jcs .L6394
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	lea (12,%sp),%sp
	btst #1,%d3
	jne .L6396
	clr.l %d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6396:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6555:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6335:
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
	jra .L6345
.L6336:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6337:
	tst.l (%a2)
	jne .L6551
.L6343:
	lea (110,%a2),%a2
	cmp.l %a2,%d3
	jne .L6337
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	clr.l %d3
.L6373:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6372
	cmp.b #1,12(%a3)
	jeq .L6552
.L6372:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6373
	cmp.b #7,%d2
	jhi .L6553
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
	jhi .L6554
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6433:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6434
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L6435:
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jeq .L6328
.L6532:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6555
.L6551:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6343
	clr.b %d0
	jra .L6325
.L6539:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6363
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6364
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
.L6366:
	move.l (%a2),%a3
	tst.l %a3
	jne .L6556
.L6369:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6366
.L6364:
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
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing,%a3
	move.l 8(%a5),%d2
	add.l #608,%d2
	move.w #96,%a2
	add.l 8(%a5),%a2
.L6406:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6410
	cmp.w #-20537,%d3
	jhi .L6410
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6412:
	cmp.w #2,(%a0)
	jeq .L6413
	cmp.w #5,%d4
	jls .L6413
	moveq #5,%d4
.L6413:
	cmp.b #2,59(%a0)
	jeq .L6415
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6415
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6415
	move.w %d1,%d4
.L6415:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6412
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6342
	tst.b %d1
	jne .L6557
	move.w #800,%a1
.L6425:
	lea (%a2,%a1.l),%a0
.L6420:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6421
	cmp.b #1,9(%a0)
	jeq .L6558
.L6421:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6420
.L6424:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6426
	move.w 2242(%a4),%d1
	jeq .L6426
	cmp.w %a1,%d0
	jls .L6427
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6428:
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
	jls .L6426
	move.w %a0,%d4
.L6426:
	tst.w %d4
	jne .L6432
	moveq #1,%d4
.L6432:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6406
.L6410:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6396
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6396
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6396
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6555
.L6552:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6372
.L6554:
	lsl.w #4,%d4
	jra .L6433
.L6399:
	cmp.l (%a0),%d1
	jne .L6402
	move.w %a1,%d5
	tst.b %d5
	jne .L6559
.L6402:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6399
	cmp.l -68(%a5),%a2
	jeq .L6404
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6360
.L6405:
	move.l %a2,%d4
	move.l %d0,%a2
.L6397:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	clr.l %d0
	jra .L6399
.L6559:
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
	jeq .L6444
	move.l %a0,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6444
	cmp.l -68(%a5),%a2
	jeq .L6404
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6405
.L6360:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6543:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6379
.L6380:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6328
	cmp.w #-1,-44(%a5)
	jne .L6560
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	clr.l %d4
	jra .L6384
.L6382:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6383
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6328
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6381
.L6547:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6325
.L6544:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6385
.L6556:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6369
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6561
	jcc .L6369
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6562:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6366
	jra .L6364
.L6558:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6422
	moveq #50,%d1
.L6422:
	cmp.w %d4,%d1
	jcc .L6423
	move.w %d1,%d4
.L6423:
	cmp.w #1680,%a1
	jeq .L6424
	lea (%a2,%a1.l),%a0
	jra .L6420
.L6557:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6418:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6419
	move.w %a1,%d4
.L6419:
	cmp.l %a0,%d1
	jne .L6418
	move.w #800,%a1
	jra .L6425
.L6550:
	move.l -68(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	lsr.l #8,%d0
	add.b -64(%a5),%d0
	bfextu %d0{#24:#5},%d5
	and.l #7,%d0
	moveq #1,%d1
	lsl.l %d0,%d1
	or.b %d1,2160(%a4,%d5.l)
	jra .L6393
.L6548:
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
	jeq .L6356
	move.l %a0,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6358
	clr.l %d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6359
.L6404:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6328
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6555
.L6444:
	move.l %d4,%d0
	move.l %a2,%d4
.L6400:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6359
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6555
.L6542:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6328
	move.l %a3,%a2
	clr.l %d4
	jra .L6384
.L6434:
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jne .L6532
	jra .L6328
.L6540:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6345
.L6546:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6328
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6555
.L6427:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6428
.L6561:
	cmp.b -64(%a5),%d0
	jcc .L6369
	move.b %d0,-64(%a5)
	jra .L6562
.L6560:
	move.w -44(%a5),-66(%a5)
	jra .L6381
.L6545:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6549:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6394:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6342:
	pea g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6553:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6564:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6565
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6570
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6570:
	move.w #5,-8(%a5)
	move.l 8(%a5),%a0
	move.l 554(%a0),-12(%a5)
	pea -8(%a5)
	move.l -12(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	move.l 8(%a5),-(%sp)
	move.l -12(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	move.l 8(%a5),%a0
	clr.l 524(%a0)
	lea (16,%sp),%sp
.L6567:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6565:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6572:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5order
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d6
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
	jeq .L6573
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6573:
	move.b %d5,-88(%a5)
	move.b %d4,-87(%a5)
	move.w %d2,-86(%a5)
	move.w %d1,-92(%a5)
	move.w %d0,-90(%a5)
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	pea -92(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	move.l 8(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	move.l 8(%a5),%a0
	clr.l 524(%a0)
	clr.b 500(%a0)
	clr.b 502(%a0)
	lea (16,%sp),%sp
	movem.l -120(%a5),#1148
	unlk %a5
	rts
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6578:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6786
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6787
.L6584:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6596
	cmp.b #2,%d1
	jne .L6788
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6789
	tst.b %d0
	jeq .L6618
	cmp.b #1,%d0
	jne .L6790
	cmp.b #68,%d1
	jhi .L6622
	cmp.b #66,%d1
	jhi .L6605
	cmp.b #55,%d1
	jeq .L6624
	cmp.b #64,%d1
	jne .L6577
.L6605:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6710
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row
.L6787:
	tst.b %d0
	jne .L6586
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6595
	tst.b %d1
	jeq .L6584
.L6586:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6577:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6786:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6577
	cmp.b #2,%d0
	jne .L6791
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6792
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6577
.L6588:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6593
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6577
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6788:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	moveq #24,%d1
	lsr.l %d1,%d0
	jne .L6600
	cmp.w #179,-38(%a5)
	jgt .L6600
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6605
	cmp.b #7,%d0
	jeq .L6606
	tst.b %d0
	jne .L6756
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6577
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6577
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6595
	tst.b %d0
	jne .L6682
	btst #0,184(%a2)
	jne .L6793
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6794
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6795
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6695:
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
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6810:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6791:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6577
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),%a0
	bfextu %d0{#8:#8},%d1
	add.l %a0,%d1
	move.l %d1,-34(%a5)
	move.l %a0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6702
	moveq #39,%d0
	cmp.l -34(%a5),%d0
	jcs .L6591
	move.w -32(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
	add.b #76,%d0
	jra .L6588
.L6596:
	clr.l %d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6756
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6614
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6614
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6699
	cmp.w #-1,%d0
	jeq .L6699
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6614:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6583:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6756:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6759
.L6703:
	moveq #7,%d0
.L6616:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6798:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6600:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6609
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6610
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6611
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6796
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6797
	tst.b %d0
	jeq .L6645
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6699
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6595
	tst.b %d0
	jeq .L6577
.L6699:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play9next_line
.L6797:
	tst.b %d0
	jne .L6703
.L6759:
	move.l -42(%a5),%a2
.L6776:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6798
.L6790:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6577
	and.l #255,%d1
	move.w .L6626(%pc,%d1.l*2),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6626:
	.word .L6624-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6625-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6625-.L6626
	.word .L6625-.L6626
	.word .L6627-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6577-.L6626
	.word .L6625-.L6626
.L6610:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6657
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6595
	tst.b %d0
	jne .L6657
	btst #0,184(%a2)
	jne .L6699
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	clr.l %d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6595
	cmp.l %d0,%d1
	jls .L6577
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6606:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5begin
.L6622:
	cmp.b #95,%d1
	jne .L6577
.L6623:
.L6625:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6776
.L6781:
	moveq #7,%d0
	jra .L6616
.L6624:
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
	jra f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow
.L6627:
	cmp.b #7,%d0
	jeq .L6577
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6781
	jra .L6776
.L6792:
	clr.b %d0
	jra .L6588
.L6618:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6577
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6628
	and.l #255,%d0
	move.w .L6630(%pc,%d0.l*2),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6630:
	.word .L6636-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6635-.L6630
	.word .L6628-.L6630
	.word .L6699-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6699-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6633-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6632-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6631-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6628-.L6630
	.word .L6629-.L6630
.L6628:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6577
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6595
	tst.b %d0
	jne .L6646
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play11choose_verb
.L6629:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
.L6631:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4load
.L6632:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4save
.L6633:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6799
.L6638:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6644
	btst #0,500(%a2)
	jeq .L6645
.L6644:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6634:
.L6641:
.L6799:
	move.w #6,-24(%a5)
	move.l -42(%a5),%a2
	move.l 554(%a2),-38(%a5)
	pea -24(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	move.b %d0,-34(%a5)
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
	tst.b -34(%a5)
	jeq .L6638
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6645:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6635:
	move.l -42(%a5),%a2
	move.b 837(%a2),%d2
	and.b #1,%d2
	move.b %d2,%d0
	eor.b #1,%d0
	move.b %d0,837(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow
	addq.l #8,%sp
	tst.b %d2
	jeq .L6704
	lea g_anon_7aa7cc063bac28b70059e676a9c053e2_23_llvm_8907648313213695846,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
.L6642:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6643
	move.l -42(%a5),%a2
	move.b -1(%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6643:
	cmp.l %d1,%a0
	jne .L6642
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6636:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6789:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
.L6710:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row
.L6796:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6699
	tst.b 838(%a2)
	jne .L6699
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6595
	tst.b %d2
	jne .L6699
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6800
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play11choose_verb
.L6611:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6707
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6591
	move.w -26(%a5),%d0
	ext.l %d0
	move.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	move.b 2004(%a2,%d0.l),%d0
.L6649:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6801
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6660
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6802
.L6667:
	cmp.w #3,%d1
	jgt .L6660
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6803
.L6668:
	cmp.w #3,%d1
	jgt .L6660
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6802:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6667
.L6803:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6668
.L6609:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6655
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6595
	tst.b %d0
	jne .L6655
	btst #0,184(%a2)
	jne .L6699
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6670
	moveq #16,%d0
.L6670:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6655:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6709
	clr.l %d0
.L6672:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6672
.L6671:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6804:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6657:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3end_llvm_8907648313213695846
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6577
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6804
.L6702:
	moveq #75,%d0
.L6590:
	jra .L6588
.L6801:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6661:
	cmp.b (%a0),%d0
	jeq .L6805
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6661
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6709:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6804
.L6660:
	cmp.b #-1,%d0
	jeq .L6577
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6772:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6811:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6707:
	st %d0
	jra .L6649
.L6682:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6577
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6577
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6806
.L6685:
	cmp.w #3,%d0
	jgt .L6577
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6807
.L6686:
	cmp.w #3,%d0
	jgt .L6577
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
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
.L6806:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6685
.L6807:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6686
.L6805:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6800:
	subq.l #2,%d0
	jne .L6577
	cmp.w #-1,-32(%a5)
	jeq .L6577
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6808
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6809
.L6676:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6809:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6677
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6676
.L6677:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	clr.l %d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6704:
	lea g_anon_7aa7cc063bac28b70059e676a9c053e2_24_llvm_8907648313213695846,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	clr.l %d0
	jra .L6642
.L6793:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6577
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6688:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6689
.L6692:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6577
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6692
.L6689:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6692
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_c39e5bc931c081e48198910bf7f72f7f_22,%a0
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_22+19,%d1
	clr.l %d0
.L6696:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6697
	move.l -42(%a5),%a2
	move.b (%a0),734(%a2,%d0.l)
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6697:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6696
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6795:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6810
.L6646:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6772
.L6794:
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
	jra .L6811
.L6808:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6595:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6593:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6591:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5press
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
	link.w %a5,#-4248
	movem.l #16186,-(%sp)
.L6813:
	lea stack,%a0
.L6814:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l #stack+8192,%a0
	jne .L6814
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846,%a0
	clr.l %d1
.L6815:
	move.w %d1,-4206(%a5)
	move.w -4206(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6815
	moveq #4,%d7
	move.l %d7,-4146(%a5)
	move.l %a5,%d0
	add.l #-4146,%d0
	lea g_anon_b134764aafe064465c6579578ae6381b_6,%a1
	clr.l %d0
	move.l -4146(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l %d0,(%a0)
	moveq #4,%d0
	move.l %d0,-4150(%a5)
	move.l %a5,%d0
	add.l #-4150,%d0
	lea g_anon_b134764aafe064465c6579578ae6381b_7,%a1
	moveq #33,%d0
	move.l -4150(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a3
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
	jeq .L6816
.L6817:
	cmp.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6818
	cmp.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6816
.L6818:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6816
	move.l %d0,%a0
	jra .L6817
.L6816:
	move.l %d4,%d5
	lsr.l #1,%d5
	and.l #2147483640,%d5
	btst #1,15(%a1)
	jne .L6819
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	tst.l %a0
	jeq .L6820
.L6821:
	tst.l %a1
	jne .L6824
	move.l %a0,%a1
.L6822:
.L6823:
	move.l (%a0),%a0
	tst.l %a0
	jeq .L6820
.L6824:
	move.l 4(%a0),%d0
	cmp.l 4(%a1),%d0
	jls .L6823
	move.l %a0,%a1
	jra .L6823
.L6820:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L7107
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
	jeq .L6819
.L6826:
	and.w #65528,%d4
	tst.l %d2
	jeq .L6827
	move.l %d4,%d5
	add.l #-12288,%d5
.L6827:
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
	jne .L6828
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
	jcs .L7108
	add.l #-12288,%d2
	moveq #4,%d0
	move.l %d0,-4174(%a5)
	move.l %a5,%d0
	add.l #-4174,%d0
	move.l %d2,%d0
	clr.l %d1
	move.l -4174(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%d6
.L6828:
	moveq #4,%d0
	move.l %d0,-4178(%a5)
	move.l %a5,%d0
	add.l #-4178,%d0
	moveq #5,%d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time6SERVER,%a1
	move.l -4178(%a5),%a0
	move.l (%a0),%a6
	jsr -168(%a6)
	move.w 14675978,%d0
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input8COUNTERS_0
	moveq #4,%d1
	move.l %d1,-4186(%a5)
	move.l %a5,%d0
	add.l #-4186,%d0
	moveq #-1,%d0
	move.l -4186(%a5),%a0
	move.l (%a0),%a6
	jsr -330(%a6)
	move.b %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT+15
	moveq #4,%d3
	move.l %d3,-4190(%a5)
	move.l %a5,%d0
	add.l #-4190,%d0
	sub.l %a1,%a1
	move.l -4190(%a5),%a0
	move.l (%a0),%a6
	jsr -294(%a6)
	move.l %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT+16
	move.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT+24,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT+20
	move.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT+20,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT+28
	move.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST+14
	moveq #4,%d7
	move.l %d7,-4194(%a5)
	move.l %a5,%d0
	add.l #-4194,%d0
	lea g_anon_b134764aafe064465c6579578ae6381b_10,%a0
	clr.l %d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST,%a1
	clr.l %d1
	move.l -4194(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6830
	move.w #9,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST+28
	move.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7HANDLER,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST+40
	moveq #4,%d7
	move.l %d7,-4182(%a5)
	move.l %a5,%d0
	add.l #-4182,%d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST,%a1
	move.l -4182(%a5),%a0
	move.l (%a0),%a6
	jsr -456(%a6)
.L6830:
	tst.l %d4
	jne .L6831
	clr.l %d5
.L6831:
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
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
.L6832:
	moveq #4,%d5
	move.l %d5,-4198(%a5)
	lea g_anon_b134764aafe064465c6579578ae6381b_7,%a1
	moveq #33,%d0
	move.l -4198(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	move.l %d0,(%a3)
	tst.l %d0
	jne .L6834
	move.l (%a2),%d1
.L6835:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6835
	subq.l #1,%d2
	jne .L6832
	clr.w g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+228
.L6833:
	move.l -3914(%a5),-4226(%a5)
	move.l -3902(%a5),-4218(%a5)
	move.l -3910(%a5),%d1
	move.l -4226(%a5),%d0
	sub.l %d1,%d0
	cmp.l #6143,%d0
	jls .L6975
	move.l -3918(%a5),%d5
	move.l %d5,%d2
	add.l %d1,%d2
	move.l %d2,-4234(%a5)
	move.l %d1,%d6
	add.l #6144,%d6
	move.l -4226(%a5),%d0
	sub.l %d6,%d0
	cmp.l #6143,%d0
	sls %d0
	neg.b %d0
	tst.l %d5
	seq %d2
	neg.b %d2
	or.b %d2,%d0
	jne .L6975
	add.l #12288,%d1
	move.l %d1,-3910(%a5)
	move.l -3926(%a5),%d2
	move.l -3922(%a5),%d3
	moveq #3,%d4
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read,%a2
	move.l -4234(%a5),%d7
.L6839:
	pea 1024.w
	move.l %d7,-(%sp)
	pea 4.w
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	lea (-4200,%a5),%a0
	jsr (%a2)
	lea (20,%sp),%sp
	cmp.b #-1,-4200(%a5)
	jeq .L6840
	subq.l #1,%d4
	jne .L6839
.L6838:
.L6972:
.L6973:
.L6974:
.L6975:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6819:
	clr.l %d2
	clr.l %d6
	jra .L6827
.L6834:
	move.l (%a3),%a6
	move.l #g_anon_b134764aafe064465c6579578ae6381b_1,%d1
	move.l #1005,%d2
	jsr -30(%a6)
	move.l %d0,%d2
	move.l %d0,-3926(%a5)
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+228
	tst.l %d2
	jeq .L6833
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
	lea (-4204,%a5),%a0
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read,%a2
	jsr (%a2)
	lea (32,%sp),%sp
	cmp.b #-1,-4204(%a5)
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+230
	move.w -1352(%a5),g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+232
	pea 512.w
	move.l %d3,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	lea (-4202,%a5),%a0
	jsr (%a2)
	lea (20,%sp),%sp
	cmp.b #-1,-4202(%a5)
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+234
	move.w -1352(%a5),g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+236
	move.w -1350(%a5),g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+238
	jra .L6833
.L6840:
	add.l %d6,%d5
	move.l %d5,-4222(%a5)
	move.l -3898(%a5),%d0
	move.l -4218(%a5),%d1
	sub.l %d0,%d1
	cmp.l #1023,%d1
	jls .L6975
	move.l -3906(%a5),%d1
	move.l %d1,%a0
	add.l %d0,%a0
	move.l %a0,-4238(%a5)
	add.l #1024,%d0
	move.l %d0,-3898(%a5)
	tst.l %d1
	jeq .L6975
	pea 1024.w
	move.l -4234(%a5),-(%sp)
	move.l %a0,-(%sp)
	jsr memcpy
	move.l -4238(%a5),%a1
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
	lea (12,%sp),%sp
	cmp.l #1195462228,%d0
	jne .L6975
	clr.l %d0
	move.b 4(%a1),%d0
	lsl.l #8,%d0
	or.b 5(%a1),%d0
	cmp.w #3,%d0
	jne .L6975
	cmp.b #63,9(%a1)
	jhi .L6975
	move.b 7(%a1),-4230(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes
	move.l %d0,-4214(%a5)
	lea (-3659,%a5),%a3
	addq.l #8,%sp
	sub.l %a6,%a6
	lea f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part,%a2
	lea (-4030,%a5),%a4
	move.l %a5,%d7
	add.l #-4046,%d7
.L6841:
	move.l -4238(%a5),%a0
	clr.l %d3
	move.b 9(%a0),%d3
	cmp.l %d3,%a6
	jcc .L6842
	move.l %a6,%d3
.L6842:
	tst.l %d3
	jne .L7109
	move.l %a6,%d2
.L6845:
	move.b %d2,(%a3)
	addq.l #1,%a3
	addq.l #1,%a6
	moveq #63,%d0
	cmp.l %a6,%d0
	jne .L6841
	move.w #2,-2322(%a5)
	move.b #1,-2250(%a5)
	move.b -4230(%a5),-2249(%a5)
	move.l -4214(%a5),-2248(%a5)
	move.l -4238(%a5),-2244(%a5)
	move.l #1024,-2240(%a5)
	move.l -4234(%a5),-2236(%a5)
	move.l -4222(%a5),-2232(%a5)
	move.b -4230(%a5),-2228(%a5)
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
	pea -3928(%a5)
	pea -2328(%a5)
	pea -4096(%a5)
	move.l #f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4need,%d7
	move.l %d7,%a0
	jsr (%a0)
	move.l -4096(%a5),%d5
	lea (24,%sp),%sp
	jeq .L6975
	move.l -4092(%a5),-4230(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	pea -3928(%a5)
	pea -2328(%a5)
	pea -4104(%a5)
	move.l %d7,%a1
	jsr (%a1)
	move.l -4104(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L6975
	move.l -4100(%a5),%d6
	move.l -3914(%a5),%d4
	move.l -3910(%a5),%d2
	move.l %d4,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6975
	move.l -3918(%a5),%a3
	move.l %d2,%d0
	add.l #14400,%d0
	tst.l %a3
	jeq .L6975
	lea (%a3,%d2.l),%a6
	move.l %a6,-3948(%a5)
	move.l #320,-3944(%a5)
	moveq #72,%d3
	move.l %d3,-3940(%a5)
	moveq #5,%d1
	move.l %d1,-3936(%a5)
	moveq #40,%d3
	move.l %d3,-3932(%a5)
	move.l %d4,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6975
	add.l %a3,%d0
	move.l %d0,-4234(%a5)
	move.l %d2,%d3
	add.l #14984,%d3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.l #199,%d6
	jls .L7110
	sub.l %d3,%d4
	moveq #79,%d0
	cmp.l %d4,%d0
	jcc .L6975
	lea (132,%a2),%a4
	add.l #15064,%d2
	move.l %d2,-3910(%a5)
	add.l %d3,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 132(%a2),%d0
	move.b %d0,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_0
	move.b 133(%a2),%d0
	move.b %d0,g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_1
	move.l (%a0),%a0
	addq.l #4,%a0
	move.l %a2,%d2
	add.l #196,%d2
	lea (12,%sp),%sp
.L6848:
	move.l %a4,%a1
	addq.l #4,%a4
	clr.w %d1
	move.b (%a4),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a4),%d0
	or.w %d0,%d1
	clr.l %d0
	move.b 6(%a1),%d0
	lsl.l #8,%d0
	or.b 7(%a1),%d0
	move.w %d1,(%a0)
	lea (2,%a0),%a1
	move.w %d0,(%a1)
	addq.l #4,%a0
	cmp.l %a4,%d2
	jne .L6848
	pea 72(%a3)
	move.l %a3,-(%sp)
	move.l %a5,%d3
	add.l #-3948,%d3
	move.l %d3,-(%sp)
	pea -3918(%a5)
	move.l %a5,%d4
	add.l #-3720,%d4
	move.l %d4,-(%sp)
	lea f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE3newBX_,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	cmp.b #2,-3703(%a5)
	jeq .L6975
	move.l %a5,%d2
	add.l #-3780,%d2
	pea 60.w
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	jsr memcpy
	pea 72(%a3)
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	pea -3918(%a5)
	move.l %a5,%d3
	add.l #-3840,%d3
	move.l %d3,-(%sp)
	jsr (%a4)
	lea (32,%sp),%sp
	cmp.b #2,-3823(%a5)
	jeq .L6975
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
	move.l %a6,-3332(%a5)
	move.l #320,-3328(%a5)
	moveq #72,%d0
	move.l %d0,-3324(%a5)
	moveq #5,%d1
	move.l %d1,-3320(%a5)
	moveq #40,%d2
	move.l %d2,-3316(%a5)
	move.l %d5,-3344(%a5)
	move.l -4230(%a5),-3340(%a5)
	move.l %a2,-3308(%a5)
	move.l %d6,-3304(%a5)
	move.l #128,-3300(%a5)
	move.l -4234(%a5),-3312(%a5)
	lea (-3344,%a5),%a4
	lea (36,%sp),%sp
	pea 98.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	sub.l %a1,%a1
	jsr -222(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -270(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -270(%a6)
	move.w #-32192,14676118
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -456(%a6)
	lea f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -3316(%a5),%d5
	move.l -3320(%a5),%d4
	move.l %d5,%d1
	muls.l %d4,%d1
	move.l %d1,%a0
	lea (-40,%a0),%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (12,%sp),%sp
	tst.l %d4
	jeq .L6852
	move.l -3332(%a5),%d2
	clr.l %d3
.L6851:
	addq.l #1,%d3
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d5,%d2
	cmp.l %d4,%d3
	jne .L6851
.L6852:
	jsr (%a3)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	pea 168(%a4)
	jsr memset
	addq.l #4,%a2
	move.l %a2,-3958(%a5)
	moveq #32,%d2
	move.l %d2,-3954(%a5)
	clr.l -3966(%a5)
	clr.l -3962(%a5)
	move.w #1,-3950(%a5)
	move.l %a5,%d2
	add.l #-3966,%d2
	move.l %d2,-(%sp)
	pea 1.w
	pea 48(%a4)
	lea f__RNvMs_NtCskdadVmJdeA6_17amiga_bare_screen6copperINtB4_4ListNtCs9qjySF9MFrb_12amiga_screen6LayoutE7coloursBX_,%a6
	jsr (%a6)
	move.l %a2,-3958(%a5)
	moveq #32,%d3
	move.l %d3,-3954(%a5)
	clr.l -3966(%a5)
	clr.l -3962(%a5)
	move.w #1,-3950(%a5)
	move.l %d2,-(%sp)
	pea 1.w
	pea 108(%a4)
	jsr (%a6)
	lea (32,%sp),%sp
	move.l %a4,(%sp)
	jsr f__RNvMs0_Cs9qjySF9MFrb_12amiga_screenNtB5_6Screen4dark
	move.l -3260(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCskdadVmJdeA6_17amiga_bare_screen14vertical_blank,g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0
	move.w -3344(%a5),%d5
	move.b -3079(%a5),%d2
	addq.l #4,%sp
	cmp.b #2,%d2
	jeq .L6975
	move.w -2328(%a5),%d3
	move.w -2326(%a5),%d6
	move.l %a5,%d4
	add.l #-2812,%d4
	pea 484.w
	pea -2324(%a5)
	move.l %d4,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	cmp.w #2,%d3
	jeq .L6975
	pea 484.w
	move.l %d4,-(%sp)
	pea -1836(%a5)
	jsr memcpy
	pea 263.w
	pea 2(%a4)
	pea -3076(%a5)
	jsr memcpy
	move.w %d3,-1840(%a5)
	move.w %d6,-1838(%a5)
	move.w %d5,-3078(%a5)
	move.b %d2,-2813(%a5)
	move.w #255,14676126
	moveq #4,%d1
	move.l %d1,-3532(%a5)
	lea (-3532,%a5),%a0
	move.l %a0,-4238(%a5)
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
	moveq #1,%d2
	move.l %d2,-832(%a5)
	clr.l -828(%a5)
	clr.l -824(%a5)
	clr.l -820(%a5)
	clr.l -816(%a5)
	clr.l -812(%a5)
	clr.l -808(%a5)
	clr.w -804(%a5)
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
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d6
	move.l %d6,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d0
	move.l %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	lea (-840,%a5),%a4
	pea 152.w
	move.l %a4,-(%sp)
	pea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3596(%a5)
	lea (-3596,%a5),%a0
	move.l %a0,-4214(%a5)
	move.l -3596(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_1
	move.l -1756(%a5),%a2
	move.l -1752(%a5),%d4
	lea (36,%sp),%sp
	moveq #9,%d0
	cmp.l %d4,%d0
	jcc .L6853
	move.b 9(%a2),%d5
	move.l -3914(%a5),-4222(%a5)
	move.l -3910(%a5),-4230(%a5)
	tst.b %d5
	jne .L7111
	clr.l %d0
	clr.l -4234(%a5)
.L6854:
	move.l -3918(%a5),%d5
	move.l -4230(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3910(%a5)
	tst.l %d5
	jeq .L6861
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	pea -4088(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head
	move.l -4222(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jhi .L7112
.L6861:
	clr.b %d2
.L6874:
	moveq #4,%d0
	move.l %d0,-3532(%a5)
	move.l -4238(%a5),%d5
	move.l -3532(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	clr.w 14676136
	clr.w 14676152
	clr.w 14676168
	clr.w 14676184
	clr.l (%a4)
	clr.l 4(%a4)
	moveq #1,%d1
	move.l %d1,8(%a4)
	clr.l 12(%a4)
	clr.l 16(%a4)
	clr.l 20(%a4)
	clr.l 24(%a4)
	clr.l 28(%a4)
	clr.l 32(%a4)
	clr.w 36(%a4)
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
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8
	moveq #1,%d6
	move.l %d6,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+16
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+20
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+24
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28
	moveq #1,%d7
	move.l %d7,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+30
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+34
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+38
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	lea (-840,%a5),%a4
	pea 152.w
	move.l %a4,-(%sp)
	pea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d0
	move.l %d0,-3596(%a5)
	move.l -4214(%a5),%d5
	move.l -3596(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l %a4,-(%sp)
	jsr memset
	and.l #255,%d2
	clr.l %d1
	move.b g_switch_table_amiga_main_29(%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6943
	lsl.l #2,%d2
	move.l g_switch_table_amiga_main(%d2.l),%a0
	add.l %a0,%d1
	clr.l %d0
.L6946:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6947
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6947:
	cmp.l %d1,%a0
	jne .L6946
.L6943:
	move.l -760(%a5),%d0
	lea g_anon_c950179177cb2c4e1074135315d88e9f_23,%a0
.L6948:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6949
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6949:
	cmp.l #g_anon_c950179177cb2c4e1074135315d88e9f_23+6,%a0
	jne .L6948
	move.l -4226(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (f__RNvMNtCslx27IpcXU2u_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_c950179177cb2c4e1074135315d88e9f_24,%a0
.L6950:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6951
	move.b -1(%a0),-840(%a5,%d0.l)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6951:
	cmp.l #g_anon_c950179177cb2c4e1074135315d88e9f_24+8,%a0
	jne .L6950
	move.l -4218(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L7113
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	clr.w 14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -3050(%a5),%d4
	move.l -3054(%a5),%d3
	move.l %d4,%d7
	muls.l %d3,%d7
	move.w %d7,%d0
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L6957
	move.l -3066(%a5),%d2
	clr.l %d5
.L6956:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6956
.L6957:
	jsr (%a3)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	pea 98.w
	clr.l -(%sp)
	pea -2910(%a5)
	jsr memset
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a1
	move.l (%a1),%a6
	jsr -456(%a6)
	jsr (%a3)
	move.l -3078(%a5),-4234(%a5)
	move.l -3074(%a5),%a6
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	clr.l -(%sp)
	move.l %a6,-(%sp)
	move.l -4234(%a5),-(%sp)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (32,%sp),%sp
	tst.l %d0
	jne .L7114
	moveq #4,%d2
.L6954:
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
	jeq .L6964
	move.l %d7,%d2
	add.l %d2,%d2
	add.l -3066(%a5),%d2
	or.w #768,%d6
	clr.l %d5
.L6963:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6963
.L6964:
	jsr (%a3)
	move.l -3046(%a5),%d2
	pea 528.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr memset
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	pea 320.w
	pea 4.w
	clr.l -(%sp)
	move.l %a6,-(%sp)
	move.l -4234(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvNtCskdadVmJdeA6_17amiga_bare_screen4text4draw.constprop.0)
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
	jge .L6960
	move.w %d1,%d5
.L6960:
	move.l -3058(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6961
	moveq #14,%d0
.L6961:
	move.w %d0,%d6
	tst.w %d5
	jle .L6968
	cmp.w #2,%d1
	jgt .L6965
.L6968:
	jsr (%a3)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
.L6967:
	move.l (%a2),%d1
.L6971:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6971
	move.l (%a2),%d1
	jra .L6971
.L7109:
	clr.l %d2
.L6844:
	move.l %d2,-(%sp)
	pea 1024.w
	move.l -4238(%a5),-(%sp)
	pea -3998(%a5)
	jsr (%a2)
	move.b -3985(%a5),%d6
	move.l %d2,-(%sp)
	pea 1024.w
	move.l -4238(%a5),-(%sp)
	pea -4014(%a5)
	jsr (%a2)
	move.w -4006(%a5),%d4
	lea (28,%sp),%sp
	move.l %a6,(%sp)
	pea 1024.w
	move.l -4238(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	move.b -4017(%a5),%d5
	move.l %a6,-(%sp)
	pea 1024.w
	move.l -4238(%a5),-(%sp)
	move.l %d7,-(%sp)
	jsr (%a2)
	lea (32,%sp),%sp
	cmp.w -4038(%a5),%d4
	jne .L6993
	cmp.b %d6,%d5
	jeq .L6845
.L6993:
	addq.l #1,%d2
	cmp.l %d3,%d2
	jne .L6844
	move.l %a6,%d2
	jra .L6845
.L7114:
	cmp.l #316,%d0
	jhi .L7115
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6954
.L7111:
	and.l #255,%d5
	clr.l %d2
	clr.l -4234(%a5)
	lea f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part,%a6
	move.l %a5,%d6
	add.l #-3982,%d6
.L6856:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	cmp.b #5,-3972(%a5)
	jne .L6857
	tst.b -3970(%a5)
	jeq .L7116
.L6857:
	cmp.l %d5,%d2
	jne .L6856
.L7118:
.L6860:
	move.l -4234(%a5),%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -4222(%a5),%d1
	sub.l -4230(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6854
	clr.b %d2
	jra .L6874
.L7116:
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
	move.l %a2,-(%sp)
	lea (-4116,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game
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
	jne .L7117
	clr.l %d0
.L6858:
	move.l %d0,%a1
	lea 90800(%a1,%d1.l),%a0
	cmp.l -4234(%a5),%a0
	jls .L6857
	move.l %a0,-4234(%a5)
	cmp.l %d5,%d2
	jne .L6856
	jra .L7118
.L7117:
	move.l %d0,%d3
	add.l %d3,%d3
	add.l %d0,%d3
	move.l %d3,%d0
	lsl.l #4,%d0
	sub.l %d3,%d0
	lsl.l #8,%d0
	jra .L6858
.L6965:
	move.l -3066(%a5),%a4
	move.w %d5,%d0
	lsl.w #1,%d0
	move.w %d0,%a2
	sub.w %d0,%d7
	jsr (%a3)
	clr.w 14676034
	moveq #-1,%d1
	move.l %d1,14676036
	moveq #44,%d0
	sub.w %a2,%d0
	move.w %d0,14676068
	move.w %d7,14676064
	move.w %d7,14676070
	tst.l %d3
	jeq .L6968
	move.l %d4,%d7
	add.l %d7,%d7
	muls.l %d3,%d7
	add.l %a4,%d7
	move.w %d6,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	or.w %d5,%d0
	move.w %d0,%a2
	clr.l %d6
.L6969:
	move.l %d6,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L7119
.L6991:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d2,14676048
	move.l %d7,14676052
	move.w %a2,14676056
	add.l %d4,%d7
	cmp.l %d3,%d6
	jeq .L6968
.L7103:
	move.l %d6,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jne .L6991
.L7119:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d2,14676048
	move.l %d7,14676052
	move.w %a2,14676056
	add.l %d4,%d7
	cmp.l %d3,%d6
	jne .L7103
	jra .L6968
.L7115:
	move.l #316,%d0
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6954
.L7108:
	move.l #12288,%d2
	add.l #-12288,%d2
	moveq #4,%d0
	move.l %d0,-4174(%a5)
	move.l %a5,%d0
	add.l #-4174,%d0
	move.l %d2,%d0
	clr.l %d1
	move.l -4174(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%d6
	jra .L6828
.L7107:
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
	jne .L6826
	jra .L6819
.L7112:
	move.l -4230(%a5),%d4
	add.l %d5,%d4
	bfextu %d4{#0:#8},%d0
	move.b %d0,-4227(%a5)
	move.l %d4,%d6
	and.l #16777215,%d6
	move.l -4088(%a5),%a6
	move.l %d2,%d1
	add.l #5632,%d1
	move.l %d1,-3910(%a5)
	lea (-3596,%a5),%a2
	clr.l %d3
.L6862:
	pea 16.w
	pea .LC0
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d3
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d0
	cmp.l %d3,%d0
	jne .L6862
	pea 32.w
	clr.l -(%sp)
	pea 188(%a4)
	jsr memset
	pea 12.w
	clr.l -(%sp)
	pea 136(%a4)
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
	add.l %d2,%d5
	move.l %d5,-298(%a5)
	clr.w -294(%a5)
	move.w #5632,-292(%a5)
	move.l %a6,-290(%a5)
	move.b -4227(%a5),-262(%a5)
	clr.w %d6
	swap %d6
	move.b %d6,-261(%a5)
	move.w %d4,-260(%a5)
	move.l -4234(%a5),-258(%a5)
	clr.l -254(%a5)
	clr.l -250(%a5)
	move.l #g__RNvNtCslx27IpcXU2u_10amiga_game4play4GAME,-286(%a5)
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
	pea 72(%a4)
	jsr memset
	clr.b -692(%a5)
	pea 33.w
	clr.l -(%sp)
	pea 150(%a4)
	jsr memset
	clr.l -656(%a5)
	clr.w -620(%a5)
	move.w #2,-618(%a5)
	clr.l -246(%a5)
	clr.w -242(%a5)
	move.w #64,-2(%a5)
	clr.w -6(%a5)
	move.l #g__RNvNtCslx27IpcXU2u_10amiga_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_c39e5bc931c081e48198910bf7f72f7f_17,-4056(%a5)
	moveq #35,%d6
	move.l %d6,-4052(%a5)
	clr.b -4048(%a5)
	lea (-4056,%a5),%a0
	move.l %a0,-3890(%a5)
	moveq #1,%d0
	move.l %d0,-3886(%a5)
	clr.w -3892(%a5)
	move.b #2,-3894(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3894,%d4
	lea f__RNvMs_NtCs9qjySF9MFrb_12amiga_screen5boardNtB6_6Screen5board,%a2
.L6863:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	pea -3078(%a5)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6863
	move.l %a5,%d3
	add.l #-1840,%d3
	move.l %a5,%d5
	add.l #-4064,%d5
	move.l %a5,%d6
	add.l #-4072,%d6
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait,%a6
.L6864:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3928(%a5)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	move.l %d7,%a1
	jsr (%a1)
	move.l -4064(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jeq .L7120
.L6865:
	move.l -4060(%a5),%d2
	move.l %a2,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	pea -3928(%a5)
	move.l %d3,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,%a0
	jsr (%a0)
	move.l -4072(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7121
	move.l %d0,-274(%a5)
	move.l -4068(%a5),-270(%a5)
	tst.l %d2
	jeq .L7122
	clr.l %d2
	move.b (%a2),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1752(%a5),-(%sp)
	move.l -1756(%a5),-(%sp)
	lea (-4122,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCslx27IpcXU2u_10amiga_game
	lea (20,%sp),%sp
	tst.w -4122(%a5)
	jeq .L6872
	pea 255.w
	move.l %d2,-(%sp)
	pea 1804.w
	pea -3928(%a5)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4both
	lea (24,%sp),%sp
	tst.l -3894(%a5)
	jne .L6872
	move.b -3890(%a5),%d2
	move.b -3889(%a5),%d0
.L6866:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6873
	and.l #255,%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3928(%a5)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	move.l %d7,%a1
	jsr (%a1)
	move.l -4064(%a5),%a2
	lea (24,%sp),%sp
	tst.l %a2
	jne .L6865
.L7120:
	move.b -4060(%a5),%d2
	move.b -4059(%a5),%d0
	jra .L6866
.L7121:
	move.b -4068(%a5),%d2
	move.b -4067(%a5),%d0
	jra .L6866
.L6873:
	cmp.b #-1,%d2
	jne .L6874
.L6872:
	moveq #2,%d0
	cmp.l -3038(%a5),%d0
	jcc .L7123
	move.l -3042(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L7124
.L6876:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	move.l %a4,-(%sp)
	move.l #f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news,%d7
	move.l %d7,%a1
	jsr (%a1)
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6874
.L7135:
	move.l -306(%a5),%a2
	cmp.w #2,6(%a2)
	jeq .L7097
	tst.l 52(%a2)
	jeq .L7097
	cmp.b #-2,34(%a2)
	jeq .L7082
.L7097:
	move.l %a5,%d2
	add.l #-4056,%d2
.L6887:
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	pea -298(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game
	lea (16,%sp),%sp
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
	moveq #1,%d5
	and.l %d0,%d5
	move.l %d5,-(%sp)
	pea 1.w
	jsr f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press,-4234(%a5)
	lea (150,%a4),%a0
	move.l %a0,-4230(%a5)
	lea (-4138,%a5),%a1
	move.l %a1,-4222(%a5)
	lea (-4142,%a5),%a0
	move.l %a0,-4242(%a5)
.L6888:
	pea -4128(%a5)
	move.l -4234(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-4128(%a5)
	jne .L6889
	move.l %a4,-(%sp)
	move.l %d7,%a0
	jsr (%a0)
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6891
	move.l (%a2),%d3
	move.l -18(%a5),%d4
	move.l %d3,%d2
	sub.l %d4,%d2
	moveq #10,%d0
	cmp.l %d2,%d0
	jcc .L6893
	moveq #10,%d2
.L6893:
	move.l %d3,-18(%a5)
	cmp.l %d3,%d4
	jne .L6983
.L6902:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6895
	and.b #1,%d0
.L6896:
	jeq .L6907
.L7039:
	move.b -2(%a5),%d0
.L6906:
	tst.b %d0
	jne .L6907
	move.l %d3,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L7125
.L6907:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6908
	and.w #255,%d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+224
.L6908:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6909
	tst.b %d0
	jne .L7126
.L6910:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jeq .L6916
	move.w -838(%a5),%d6
	sub.l %a0,%a0
.L6915:
	cmp.w #2,-618(%a5)
	jeq .L6986
	move.l -488(%a5),%a1
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L7127
	clr.l %d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	cmp.l #319,%d0
	jls .L7128
.L6917:
	cmp.w #159,%d6
	jle .L6987
	and.l #65535,%d6
	move.l %d6,%a1
	lea (-160,%a1),%a1
	add.l #-320,%d0
	cmp.l %d0,%a1
	jcc .L6920
	move.l %a1,%d0
.L6920:
	lsl.l #8,%d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jne .L7129
.L6921:
	move.l %a1,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d5
	jne .L6924
	cmp.b #1,13(%a0)
	jne .L6924
	tst.b -2(%a5)
	jne .L6924
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	lea g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846(%d0.l*2),%a0
	move.w 152(%a0),%d0
	add.w %d2,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6924:
	move.l -306(%a5),%a0
	move.w -336(%a5),102(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6925
	or.b %d3,%d0
	jne .L6926
.L6927:
	btst #0,-656(%a5)
	jne .L6931
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6909
	tst.b %d2
	jne .L7130
	move.b -2(%a5),%d2
	jne .L6940
	clr.l %d3
.L6976:
	move.b -208(%a5),%d0
	cmp.b #16,%d0
	jhi .L6909
	add.l %d3,%d3
	cmp.b %d2,%d0
	jeq .L7131
.L6936:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -4230(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6939
.L6942:
	move.l (%a2),%a0
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6940:
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6888
.L7124:
	pea 8.w
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-4134,%d2
	move.l #f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press,-4234(%a5)
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle,%a6
.L6877:
	move.l %d2,-(%sp)
	move.l -4234(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-4134(%a5)
	jne .L6878
.L7133:
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L7132
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	move.l %d2,-(%sp)
	move.l -4234(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-4134(%a5)
	jeq .L7133
.L6878:
	move.l %d2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6877
.L7132:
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
	add.l #-4080,%d6
	move.l %d6,-(%sp)
	move.l %d7,%a1
	jsr (%a1)
	move.l -4080(%a5),%d0
	lea (24,%sp),%sp
	jeq .L7134
.L6883:
	move.l %d0,-274(%a5)
	move.l -4076(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+252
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
.L7137:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	move.l %a4,-(%sp)
	move.l #f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news,%d7
	move.l %d7,%a1
	jsr (%a1)
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6874
	jra .L7135
.L7134:
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4wait,%a2
.L6882:
	move.b -4076(%a5),%d0
	cmp.b #1,%d0
	jls .L7136
	clr.l %d1
	move.b -4075(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,%a0
	jsr (%a0)
	move.l -4080(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6882
	move.l %d0,-274(%a5)
	move.l -4076(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+252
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
	jra .L7137
.L6983:
	clr.l %d5
	move.b -655(%a5),%d6
	and.b #1,%d6
.L6894:
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jeq .L6984
.L7139:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6985
.L7140:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L7138
.L6899:
	cmp.l %d2,%d5
	jcc .L6902
	addq.l #1,%d5
	move.b -1(%a5),%d0
	tst.b %d6
	jne .L7139
.L6984:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L7140
.L6985:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6899
.L7138:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass
	move.l %a4,-(%sp)
	move.l %d7,%a0
	jsr (%a0)
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6891
	btst #0,%d0
	jne .L6902
	cmp.l %d2,%d5
	jcc .L6902
	move.b -655(%a5),%d6
	and.b #1,%d6
	jra .L6894
.L7129:
	tst.w %d1
	jne .L6988
	moveq #22,%d4
	clr.l %d3
.L6923:
	addq.l #1,%d3
	move.l %d0,%d1
	sub.l %a1,%d1
	muls.l %d4,%d1
	asr.l #8,%d1
	add.l %d1,%a1
	cmp.l %d2,%d3
	jne .L6923
	move.l %a1,-246(%a5)
	jra .L6921
.L6925:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6927
.L6926:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L7141
	clr.l %d2
	clr.b %d3
.L6929:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-4138(%a5)
	move.l -4222(%a5),%d5
	move.l -4138(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8
	move.l -4210(%a5),g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-4142(%a5)
	move.l -4242(%a5),%d2
	move.l -4142(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6927
.L7131:
	tst.l %d3
	jeq .L6940
	lea (150,%a4),%a0
	clr.l %d0
.L6937:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6936
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6937
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6888
.L6939:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a0
	move.l %a0,-4246(%a5)
	clr.b %d4
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,%a6
.L6941:
	addq.l #2,-4246(%a5)
	move.l -302(%a5),%d5
	move.l -4246(%a5),%a1
	clr.l %d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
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
	cmp.l -4246(%a5),%d3
	jeq .L6942
	addq.l #2,-4246(%a5)
	move.l -302(%a5),%d5
	move.l -4246(%a5),%a1
	clr.l %d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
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
	cmp.l -4246(%a5),%d3
	jne .L6941
	jra .L6942
.L7125:
	move.b #7,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),-4246(%a5)
	move.l -4246(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	clr.b -208(%a5)
	move.l -302(%a5),%d5
	move.l %d5,%d6
	addq.l #4,%d6
	pea 200.w
	pea 11.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_38_llvm_8907648313213695846
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l -4246(%a5),-(%sp)
	lea f__RNvMNtCslx27IpcXU2u_10amiga_game4rowsNtB2_4Rows3add,%a6
	jsr (%a6)
	pea 207.w
	pea 15.w
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_19_llvm_8907648313213695846
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l -4246(%a5),-(%sp)
	jsr (%a6)
	lea (48,%sp),%sp
	jra .L6907
.L7126:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a1
	move.b -653(%a5),%d0
	lea (6,%a4),%a0
.L6912:
	cmp.b 12(%a0),%d0
	jeq .L7142
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L6912
	jra .L6910
.L6889:
	pea -4128(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6888
.L6931:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6940
	move.b -658(%a5),%d2
	clr.l %d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6976
.L6909:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6987:
	clr.l %d0
	move.l -246(%a5),%a1
	cmp.l %d3,%d4
	jeq .L6921
	jra .L7129
.L6986:
	move.l #320,%d0
	jra .L6917
.L6916:
	move.w -242(%a5),%d6
	add.w #160,%d6
	sub.l %a0,%a0
	moveq #1,%d5
	jra .L6915
.L6895:
	move.b %d0,%d5
	and.b #1,%d5
	move.l %a4,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6907
	tst.b %d5
	jne .L7039
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6906
.L7142:
	move.w -840(%a5),%d1
	move.b %d1,%d5
	and.b #1,%d5
	btst #0,%d1
	jne .L6914
	move.w 4(%a0),%d6
	jra .L6915
.L6988:
	moveq #11,%d4
	clr.l %d3
	jra .L6923
.L6891:
	move.b %d1,%d2
	jra .L6874
.L7130:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6940
	clr.l %d3
	move.b %d2,%d3
	jra .L6976
.L7141:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	clr.l %d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-4110,%a5),%a0
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store4find_llvm_2143226206423218491
	lea (16,%sp),%sp
	btst #0,-4109(%a5)
	jeq .L6927
	move.l -4108(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCslx27IpcXU2u_10amiga_game5storeNtB2_5Store5bytes_llvm_2143226206423218491
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6927
	move.l %d1,-4210(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-4138(%a5)
	move.l -4222(%a5),%d5
	move.l -4138(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8
	move.l -4210(%a5),g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-4142(%a5)
	move.l -4242(%a5),%d2
	move.l -4142(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6927
.L6914:
	move.w -838(%a5),%d6
	clr.b %d5
	jra .L6915
.L7082:
	move.l -310(%a5),-(%sp)
	move.l %a5,%d2
	add.l #-4056,%d2
	move.l %d2,%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	move.w -4056(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	pea -298(%a5)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCslx27IpcXU2u_10amiga_game
	lea (16,%sp),%sp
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
	moveq #1,%d5
	and.l %d0,%d5
	move.l %d5,-(%sp)
	pea 1.w
	jsr f__RINvNtCslx27IpcXU2u_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press,-4234(%a5)
	lea (150,%a4),%a0
	move.l %a0,-4230(%a5)
	lea (-4138,%a5),%a1
	move.l %a1,-4222(%a5)
	lea (-4142,%a5),%a0
	move.l %a0,-4242(%a5)
	jra .L6888
.L7136:
	clr.l %d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6874
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	move.l %a4,-(%sp)
	move.l #f__RNvMNtCslx27IpcXU2u_10amiga_game4playNtB2_4Play4news,%d7
	move.l %d7,%a1
	jsr (%a1)
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6874
	jra .L7135
.L7127:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7128:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L6853:
	pea g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7122:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7113:
	pea g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L7123:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L7110:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_18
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
.L7144:
	tst.l %a5
	jeq .L7143
.L7146:
	cmp.b #1,4(%a5)
	jeq .L7155
.L7147:
	move.l (%a5),%a5
	tst.l %a5
	jne .L7146
.L7143:
	movem.l (%sp)+,#24588
	addq.l #8,%sp
	rts
.L7155:
	tst.b 7(%a5)
	jmi .L7147
	btst #1,8(%a5)
	jne .L7147
	moveq #4,%d1
	move.l %d1,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7148
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d1
	move.l %d1,%a6
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES(%d1.l*4),%a6
	move.l %d2,(%a6)
	move.b %d0,(%a1)
.L7148:
	moveq #4,%d0
	move.l %d0,16(%sp)
	moveq #16,%d0
	add.l %sp,%d0
	move.l 16(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	tst.l %a5
	jne .L7146
	jra .L7143
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12336,-(%sp)
.L7157:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a1
	move.l %d0,%d2
	sub.l %d1,%d2
	extb.l %d2
	lea (%a1,%d2.l),%a0
	tst.l %a0
	jlt .L7175
	cmp.w #319,%a0
	jls .L7159
	move.w #319,%a0
.L7159:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	extb.l %d0
	add.l %d2,%d0
	jmi .L7176
	cmp.l #255,%d0
	jls .L7161
	moveq #0,%d0
	not.b %d0
.L7161:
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
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L7163
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,16(%sp)
	cmp.b 16(%sp),%d0
	jeq .L7163
	and.l #255,%d1
	move.l %d1,%a3
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES(%d1.l*4),%a3
	move.l %d3,(%a3)
	move.b %d0,(%a2)
.L7163:
	move.w %a1,%d0
	and.b %d0,%d2
	jeq .L7166
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d1
	move.b %d1,%d0
	addq.b #1,%d0
	and.b #15,%d0
	move.b g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,%d2
	cmp.b %d0,%d2
	jeq .L7166
	and.l #255,%d1
	move.l %d1,%a2
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES(%d1.l*4),%a2
	move.l %a0,(%a2)
	move.b %d0,(%a1)
.L7166:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L7168
	jsr f__RNvCskdadVmJdeA6_17amiga_bare_screen14vertical_blank
.L7168:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L7156
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	jra f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L7169:
.L7156:
	movem.l (%sp)+,#3084
	addq.l #4,%sp
	rts
.L7176:
	clr.l %d0
	jra .L7161
.L7175:
	sub.l %a0,%a0
	jra .L7159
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
.L7178:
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
.L7181:
	btst #5,%d0
	jne .L7182
	tst.l %d0
	jne .L7189
	move.l %d1,%d0
	move.l %a0,%d1
.L7183:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7182:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	clr.l %d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7189:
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
.L7191:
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
.L7194:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L7200
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jlt .L7201
.L7196:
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
	jmi .L7202
.L7193:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7202:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L7201:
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
	jpl .L7193
	jra .L7202
.L7200:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	tst.l %a5
	jge .L7196
	jra .L7201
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
.L7204:
	btst #5,%d0
	jne .L7205
	tst.l %d0
	jne .L7212
	move.l %d1,%d0
	move.l %a0,%d1
.L7206:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7205:
	and.l #31,%d0
	lsr.l %d0,%d1
	clr.l %d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7212:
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
.L7214:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L7220
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L7221
.L7216:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L7222
.L7213:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7222:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7221:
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
	jge .L7213
	jra .L7222
.L7220:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L7216
	jra .L7221
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L7224:
	btst #5,%d1
	jne .L7225
	tst.l %d1
	jne .L7232
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L7226:
	move.l (%sp)+,%d2
	rts
.L7225:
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
.L7232:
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
.L7234:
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
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_17,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_17, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_17, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\020"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_16,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_16, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_16, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\r"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_14,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_14, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_14, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"-"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_13,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_13, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_13, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"."
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_12,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_12, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_12, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	","
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_11,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_11, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_11, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"9"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_10,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_10, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_10, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"C"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_9,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_9, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_9, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"D"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_8,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_8, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_8, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"G"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_7,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_7, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_7, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"v"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_6,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_6, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_6, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"m"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_4,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_4, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_4, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"!"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_3,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_3, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_3, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"E"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_2,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_2, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_2, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_2:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"4"
	.zero	3
	.section	.rodata.g_anon_75143c589dfee525b9c09e7af7f1fe4e_1,"a"
	.align	2
	.type	g_anon_75143c589dfee525b9c09e7af7f1fe4e_1, @object
	.size	g_anon_75143c589dfee525b9c09e7af7f1fe4e_1, 16
g_anon_75143c589dfee525b9c09e7af7f1fe4e_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"I"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_23,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_23, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_23, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_23:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"]"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_22,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_22, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_22, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_22:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\\"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_21,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_21, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_21, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"P"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_20,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_20, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_20, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\202"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_19,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_19, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_19, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\204"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_18,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_18, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_18, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_18:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"u"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_17,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_17, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_17, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"r"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_16,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_16, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_16, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"x"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_15,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_15, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_15, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\207"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_14,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_14, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_14, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"o"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_13,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_13, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_13, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"k"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_12,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_12, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_12, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\236"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_11,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_11, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_11, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001{"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_10,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_10, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_10, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\202"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_9,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_9, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_9, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\001"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_7,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_7, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_7, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"s"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_6,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_6, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_6, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\206"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_5,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_5, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_5, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\205"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_4,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_4, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_4, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"&"
	.zero	3
	.section	.rodata.g_anon_8c3f7520535ffe38b83c60402c1f24d6_3,"a"
	.align	2
	.type	g_anon_8c3f7520535ffe38b83c60402c1f24d6_3, @object
	.size	g_anon_8c3f7520535ffe38b83c60402c1f24d6_3, 16
g_anon_8c3f7520535ffe38b83c60402c1f24d6_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"'"
	.zero	3
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_12,"a"
	.align	2
	.type	g_anon_b134764aafe064465c6579578ae6381b_12, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_12, 16
g_anon_b134764aafe064465c6579578ae6381b_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001V"
	.zero	3
	.section	.data.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7HANDLER,"aw"
	.align	2
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7HANDLER, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7HANDLER, 22
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7HANDLER:
	.zero	8
	.ascii	"\002d"
	.long	g_anon_b134764aafe064465c6579578ae6381b_9
	.zero	4
	.long	input_stub
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_10,"a"
	.type	g_anon_b134764aafe064465c6579578ae6381b_10, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_10, 13
g_anon_b134764aafe064465c6579578ae6381b_10:
	.string	"input.device"
	.section	.data.g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time6SERVER,"aw"
	.align	2
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time6SERVER, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time6SERVER, 22
g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time6SERVER:
	.zero	8
	.ascii	"\002\n"
	.long	g_anon_b134764aafe064465c6579578ae6381b_9
	.zero	4
	.long	vertical_blank_stub
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_9,"a"
	.type	g_anon_b134764aafe064465c6579578ae6381b_9, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_9, 7
g_anon_b134764aafe064465c6579578ae6381b_9:
	.string	"gannet"
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_7,"a"
	.type	g_anon_b134764aafe064465c6579578ae6381b_7, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_7, 12
g_anon_b134764aafe064465c6579578ae6381b_7:
	.string	"dos.library"
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_6,"a"
	.type	g_anon_b134764aafe064465c6579578ae6381b_6, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_6, 17
g_anon_b134764aafe064465c6579578ae6381b_6:
	.string	"graphics.library"
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_5,"a"
	.align	2
	.type	g_anon_b134764aafe064465c6579578ae6381b_5, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_5, 16
g_anon_b134764aafe064465c6579578ae6381b_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\004"
	.zero	3
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_3,"a"
	.align	2
	.type	g_anon_b134764aafe064465c6579578ae6381b_3, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_3, 16
g_anon_b134764aafe064465c6579578ae6381b_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\026"
	.zero	3
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_2,"a"
	.align	2
	.type	g_anon_b134764aafe064465c6579578ae6381b_2, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_2, 16
g_anon_b134764aafe064465c6579578ae6381b_2:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\371"
	.zero	3
	.section	.rodata.g_anon_b134764aafe064465c6579578ae6381b_1,"a"
	.type	g_anon_b134764aafe064465c6579578ae6381b_1, @object
	.size	g_anon_b134764aafe064465c6579578ae6381b_1, 15
g_anon_b134764aafe064465c6579578ae6381b_1:
	.string	"DH0:gannet.adf"
	.section	.rodata.g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE,"a"
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE, 1
g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE:
	.ascii	"\001"
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN,"aw",@nobits
	.align	2
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN, 24
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN:
	.zero	24
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input8COUNTERS_0,"aw",@nobits
	.align	2
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input8COUNTERS_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input8COUNTERS_0, 2
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input8COUNTERS_0:
	.zero	2
	.section	.data.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST,"aw"
	.align	2
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST, 48
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST:
	.zero	8
	.string	"\005"
	.zero	9
	.string	"0"
	.zero	27
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7BUTTONS_0,"aw",@nobits
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7BUTTONS_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7BUTTONS_0, 1
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7BUTTONS_0:
	.zero	1
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES,"aw",@nobits
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES, 64
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES:
	.zero	64
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,"aw",@nobits
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS, 16
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS:
	.zero	16
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,"aw",@nobits
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0, 1
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0:
	.zero	1
	.section	.data.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT,"aw"
	.align	2
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT, 34
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4PORT:
	.zero	8
	.string	"\004"
	.zero	22
	.string	"\005"
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,"aw",@nobits
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0, 1
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0:
	.zero	1
	.section	.data.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,"aw"
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0, 4
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0:
	.zero	3
	.ascii	"d"
	.section	.data.g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,"aw"
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0, 4
g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0:
	.zero	3
	.ascii	"\240"
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0, 4
g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0:
	.zero	4
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_1,"aw",@nobits
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_1, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_1, 4
g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_1:
	.zero	4
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0, 4
g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0:
	.zero	4
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0, 4
g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0:
	.zero	4
	.section	.bss.g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0, @object
	.size	g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0, 4
g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0:
	.zero	4
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059, 16
g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001("
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_19_llvm_7136659927815811059,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_19_llvm_7136659927815811059, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_19_llvm_7136659927815811059, 16
g_anon_b85215ae8d6b7898386600af2b578148_19_llvm_7136659927815811059:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0016"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_18_llvm_7136659927815811059,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_18_llvm_7136659927815811059, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_18_llvm_7136659927815811059, 16
g_anon_b85215ae8d6b7898386600af2b578148_18_llvm_7136659927815811059:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001#"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_17,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_17, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_17, 16
g_anon_b85215ae8d6b7898386600af2b578148_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001c"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_16,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_16, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_16, 16
g_anon_b85215ae8d6b7898386600af2b578148_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001~"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_15,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_15, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_15, 16
g_anon_b85215ae8d6b7898386600af2b578148_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\222"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_14,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_14, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_14, 16
g_anon_b85215ae8d6b7898386600af2b578148_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\220"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_13,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_13, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_13, 16
g_anon_b85215ae8d6b7898386600af2b578148_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001m"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_12,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_12, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_12, 16
g_anon_b85215ae8d6b7898386600af2b578148_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001h"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_11,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_11, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_11, 16
g_anon_b85215ae8d6b7898386600af2b578148_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001g"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_10,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_10, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_10, 16
g_anon_b85215ae8d6b7898386600af2b578148_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001C"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_9,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_9, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_9, 16
g_anon_b85215ae8d6b7898386600af2b578148_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001 "
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_8,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_8, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_8, 16
g_anon_b85215ae8d6b7898386600af2b578148_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001$"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_6,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_6, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_6, 16
g_anon_b85215ae8d6b7898386600af2b578148_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\r"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_5_llvm_7136659927815811059,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_5_llvm_7136659927815811059, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_5_llvm_7136659927815811059, 16
g_anon_b85215ae8d6b7898386600af2b578148_5_llvm_7136659927815811059:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\n"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059, 16
g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"|"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059, 16
g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001/"
	.zero	3
	.section	.rodata.g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059,"a"
	.align	2
	.type	g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059, @object
	.size	g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059, 16
g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001."
	.zero	3
	.section	.rodata.g_anon_a6f0ec85fab619ea064c81a81b224aab_35,"a"
	.align	2
	.type	g_anon_a6f0ec85fab619ea064c81a81b224aab_35, @object
	.size	g_anon_a6f0ec85fab619ea064c81a81b224aab_35, 16
g_anon_a6f0ec85fab619ea064c81a81b224aab_35:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"W"
	.zero	3
	.section	.rodata.g_anon_a6f0ec85fab619ea064c81a81b224aab_16,"a"
	.align	2
	.type	g_anon_a6f0ec85fab619ea064c81a81b224aab_16, @object
	.size	g_anon_a6f0ec85fab619ea064c81a81b224aab_16, 16
g_anon_a6f0ec85fab619ea064c81a81b224aab_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\304"
	.zero	3
	.section	.rodata.g_anon_a6f0ec85fab619ea064c81a81b224aab_14_llvm_3635832419543966793,"a"
	.align	2
	.type	g_anon_a6f0ec85fab619ea064c81a81b224aab_14_llvm_3635832419543966793, @object
	.size	g_anon_a6f0ec85fab619ea064c81a81b224aab_14_llvm_3635832419543966793, 16
g_anon_a6f0ec85fab619ea064c81a81b224aab_14_llvm_3635832419543966793:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\242"
	.zero	3
	.section	.rodata.g_anon_a6f0ec85fab619ea064c81a81b224aab_13_llvm_3635832419543966793,"a"
	.align	2
	.type	g_anon_a6f0ec85fab619ea064c81a81b224aab_13_llvm_3635832419543966793, @object
	.size	g_anon_a6f0ec85fab619ea064c81a81b224aab_13_llvm_3635832419543966793, 16
g_anon_a6f0ec85fab619ea064c81a81b224aab_13_llvm_3635832419543966793:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\225"
	.zero	3
	.section	.rodata.g_anon_a6f0ec85fab619ea064c81a81b224aab_12_llvm_3635832419543966793,"a"
	.align	2
	.type	g_anon_a6f0ec85fab619ea064c81a81b224aab_12_llvm_3635832419543966793, @object
	.size	g_anon_a6f0ec85fab619ea064c81a81b224aab_12_llvm_3635832419543966793, 16
g_anon_a6f0ec85fab619ea064c81a81b224aab_12_llvm_3635832419543966793:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\222"
	.zero	3
	.section	.rodata.g_anon_a6f0ec85fab619ea064c81a81b224aab_1,"a"
	.align	2
	.type	g_anon_a6f0ec85fab619ea064c81a81b224aab_1, @object
	.size	g_anon_a6f0ec85fab619ea064c81a81b224aab_1, 16
g_anon_a6f0ec85fab619ea064c81a81b224aab_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\254"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_59,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_59, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_59, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_59:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002j"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_58,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_58, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_58, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_58:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002e"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_57,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_57, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_57, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_57:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002Z"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_56,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_56, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_56, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_56:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002E"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_55,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_55, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_55, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_55:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0021"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_54,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_54, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_54, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_54:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002("
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_53,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_53, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_53, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_53:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002'"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_52,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_52, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_52, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_52:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\021"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_51,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_51, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_51, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_51:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\006"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_50,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_50, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_50, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_50:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\371"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_49,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_49, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_49, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_49:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\270"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_48,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_48, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_48, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_48:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\267"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_47,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_47, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_47, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_47:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\327"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_43,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_43, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_43, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_43:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\212"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_42,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_42, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_42, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_42:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\335"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_41,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_41, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_41, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_41:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001Z"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_40,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_40, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_40, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_40:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001H"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_39,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_39, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_39, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"g"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_38,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_38, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_38, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_38:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"Z"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_37,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_37, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_37, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"V"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_36,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_36, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_36, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_36:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"M"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_35,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_35, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_35, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_35:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"J"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_34,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_34, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_34, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_34:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\347"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_33,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_33, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_33, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_33:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\036"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_32,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_32, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_32, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_32:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\306"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_30,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_30, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_30, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_30:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\007"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_29,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_29, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_29, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_29:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\023"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_28,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_28, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_28, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_28:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"H"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_27,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_27, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_27, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_27:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	":"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_24,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_24, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_24, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_24:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\035"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_22,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_22, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_22, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_22:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"t"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_21,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_21, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_21, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"{"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_20,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_20, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_20, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"+"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_19,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_19, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_19, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"7"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_17,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_17, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_17, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_17:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\253"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_15,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_15, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_15, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\241"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_14,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_14, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_14, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\231"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_13,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_13, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_13, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"c"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_12,"a"
	.align	4
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_12, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_12, 2252
g_anon_23ffd2cf366dbc7672441a7688b8502c_12:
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
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_11,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_11, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_11, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\312"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_10,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_10, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_10, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\336"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_9,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_9, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_9, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\350"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_8,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_8, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_8, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\275"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_7,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_7, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_7, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\003)"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_6,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_6, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_6, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001>"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_5,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_5, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_5, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001o"
	.zero	3
	.section	.rodata.g_anon_23ffd2cf366dbc7672441a7688b8502c_3,"a"
	.align	2
	.type	g_anon_23ffd2cf366dbc7672441a7688b8502c_3, @object
	.size	g_anon_23ffd2cf366dbc7672441a7688b8502c_3, 16
g_anon_23ffd2cf366dbc7672441a7688b8502c_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001p"
	.zero	3
	.section	.rodata.g_anon_cfb94703de702e45fb8a761777b8c46e_6,"a"
	.align	2
	.type	g_anon_cfb94703de702e45fb8a761777b8c46e_6, @object
	.size	g_anon_cfb94703de702e45fb8a761777b8c46e_6, 16
g_anon_cfb94703de702e45fb8a761777b8c46e_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_cfb94703de702e45fb8a761777b8c46e_4,"a"
	.align	2
	.type	g_anon_cfb94703de702e45fb8a761777b8c46e_4, @object
	.size	g_anon_cfb94703de702e45fb8a761777b8c46e_4, 16
g_anon_cfb94703de702e45fb8a761777b8c46e_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_cfb94703de702e45fb8a761777b8c46e_3,"a"
	.align	2
	.type	g_anon_cfb94703de702e45fb8a761777b8c46e_3, @object
	.size	g_anon_cfb94703de702e45fb8a761777b8c46e_3, 16
g_anon_cfb94703de702e45fb8a761777b8c46e_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCskdadVmJdeA6_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0, 4
g__RNvCskdadVmJdeA6_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_b17fcb1caff01693d2f26842e91d1d4b_9,"a"
	.align	2
	.type	g_anon_b17fcb1caff01693d2f26842e91d1d4b_9, @object
	.size	g_anon_b17fcb1caff01693d2f26842e91d1d4b_9, 20
g_anon_b17fcb1caff01693d2f26842e91d1d4b_9:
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
	.section	.rodata.g_anon_b17fcb1caff01693d2f26842e91d1d4b_7,"a"
	.type	g_anon_b17fcb1caff01693d2f26842e91d1d4b_7, @object
	.size	g_anon_b17fcb1caff01693d2f26842e91d1d4b_7, 1
g_anon_b17fcb1caff01693d2f26842e91d1d4b_7:
	.ascii	">"
	.section	.rodata.g_anon_b17fcb1caff01693d2f26842e91d1d4b_6,"a"
	.type	g_anon_b17fcb1caff01693d2f26842e91d1d4b_6, @object
	.size	g_anon_b17fcb1caff01693d2f26842e91d1d4b_6, 1
g_anon_b17fcb1caff01693d2f26842e91d1d4b_6:
	.ascii	"<"
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_21,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_21, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_21, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_20,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_20, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_20, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_19,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_19, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_19, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_16,"a"
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_16, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_16, 2
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_15,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_15, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_15, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_14,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_14, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_14, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_13,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_13, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_13, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_11,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_11, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_11, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_8,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_8, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_8, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_6,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_6, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_6, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_4,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_4, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_4, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_3,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_3, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_3, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_1,"a"
	.align	2
	.type	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_1, @object
	.size	g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_1, 16
g_anon_8ac8b9cbd714c97d0f6e3f5a14603f44_1:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"a"
	.zero	3
	.section	.data.g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER,"aw"
	.align	4
	.type	g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER, @object
	.size	g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER, 204
g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER:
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
	.section	.rodata.g_anon_873b43bfa52d46524bd480a9ba741be7_7,"a"
	.align	2
	.type	g_anon_873b43bfa52d46524bd480a9ba741be7_7, @object
	.size	g_anon_873b43bfa52d46524bd480a9ba741be7_7, 16
g_anon_873b43bfa52d46524bd480a9ba741be7_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"@"
	.zero	3
	.section	.rodata.g_anon_873b43bfa52d46524bd480a9ba741be7_5,"a"
	.align	2
	.type	g_anon_873b43bfa52d46524bd480a9ba741be7_5, @object
	.size	g_anon_873b43bfa52d46524bd480a9ba741be7_5, 16
g_anon_873b43bfa52d46524bd480a9ba741be7_5:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\331"
	.zero	3
	.section	.rodata.g_anon_873b43bfa52d46524bd480a9ba741be7_4,"a"
	.align	2
	.type	g_anon_873b43bfa52d46524bd480a9ba741be7_4, @object
	.size	g_anon_873b43bfa52d46524bd480a9ba741be7_4, 16
g_anon_873b43bfa52d46524bd480a9ba741be7_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\345"
	.zero	3
	.section	.rodata.g_anon_873b43bfa52d46524bd480a9ba741be7_3,"a"
	.align	2
	.type	g_anon_873b43bfa52d46524bd480a9ba741be7_3, @object
	.size	g_anon_873b43bfa52d46524bd480a9ba741be7_3, 16
g_anon_873b43bfa52d46524bd480a9ba741be7_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\033"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_46_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_46_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_46_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_46_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_45_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_45_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_45_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_45_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_44_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_43_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_43_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_43_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_43_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_42_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_42_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_42_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_42_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_40_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_38_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_38_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_38_llvm_8907648313213695846, 11
g_anon_7aa7cc063bac28b70059e676a9c053e2_38_llvm_8907648313213695846:
	.ascii	"Begin again"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_37_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_37_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_37_llvm_8907648313213695846, 20
g_anon_7aa7cc063bac28b70059e676a9c053e2_37_llvm_8907648313213695846:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_36_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_36_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_36_llvm_8907648313213695846, 41
g_anon_7aa7cc063bac28b70059e676a9c053e2_36_llvm_8907648313213695846:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_35_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_35_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_35_llvm_8907648313213695846, 39
g_anon_7aa7cc063bac28b70059e676a9c053e2_35_llvm_8907648313213695846:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_34_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_34_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_34_llvm_8907648313213695846, 45
g_anon_7aa7cc063bac28b70059e676a9c053e2_34_llvm_8907648313213695846:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_33_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_33_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_33_llvm_8907648313213695846, 48
g_anon_7aa7cc063bac28b70059e676a9c053e2_33_llvm_8907648313213695846:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_32_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_32_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_32_llvm_8907648313213695846, 38
g_anon_7aa7cc063bac28b70059e676a9c053e2_32_llvm_8907648313213695846:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_31_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_31_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_31_llvm_8907648313213695846, 47
g_anon_7aa7cc063bac28b70059e676a9c053e2_31_llvm_8907648313213695846:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_30_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_30_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_30_llvm_8907648313213695846, 48
g_anon_7aa7cc063bac28b70059e676a9c053e2_30_llvm_8907648313213695846:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_29_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_29_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_29_llvm_8907648313213695846, 45
g_anon_7aa7cc063bac28b70059e676a9c053e2_29_llvm_8907648313213695846:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_28_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_28_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_28_llvm_8907648313213695846, 43
g_anon_7aa7cc063bac28b70059e676a9c053e2_28_llvm_8907648313213695846:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_27_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_27_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_27_llvm_8907648313213695846, 15
g_anon_7aa7cc063bac28b70059e676a9c053e2_27_llvm_8907648313213695846:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_26_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_26_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_26_llvm_8907648313213695846, 9
g_anon_7aa7cc063bac28b70059e676a9c053e2_26_llvm_8907648313213695846:
	.ascii	"No, go on"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_25_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_25_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_25_llvm_8907648313213695846, 39
g_anon_7aa7cc063bac28b70059e676a9c053e2_25_llvm_8907648313213695846:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_24_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_24_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_24_llvm_8907648313213695846, 8
g_anon_7aa7cc063bac28b70059e676a9c053e2_24_llvm_8907648313213695846:
	.ascii	"Sound on"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_23_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_23_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_23_llvm_8907648313213695846, 9
g_anon_7aa7cc063bac28b70059e676a9c053e2_23_llvm_8907648313213695846:
	.ascii	"Sound off"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_22_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_22_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_22_llvm_8907648313213695846, 4
g_anon_7aa7cc063bac28b70059e676a9c053e2_22_llvm_8907648313213695846:
	.ascii	"Load"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_21_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_21_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_21_llvm_8907648313213695846, 4
g_anon_7aa7cc063bac28b70059e676a9c053e2_21_llvm_8907648313213695846:
	.ascii	"Save"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_20_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_20_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_20_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_20_llvm_8907648313213695846:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_19_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_19_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_19_llvm_8907648313213695846, 15
g_anon_7aa7cc063bac28b70059e676a9c053e2_19_llvm_8907648313213695846:
	.ascii	"About this game"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846, 11
g_anon_7aa7cc063bac28b70059e676a9c053e2_18_llvm_8907648313213695846:
	.ascii	"How to play"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_17_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_17_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_17_llvm_8907648313213695846, 10
g_anon_7aa7cc063bac28b70059e676a9c053e2_17_llvm_8907648313213695846:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_16_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_16_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_16_llvm_8907648313213695846, 20
g_anon_7aa7cc063bac28b70059e676a9c053e2_16_llvm_8907648313213695846:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_15_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_15_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_15_llvm_8907648313213695846, 5
g_anon_7aa7cc063bac28b70059e676a9c053e2_15_llvm_8907648313213695846:
	.ascii	"Begin"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_14_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_14_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_14_llvm_8907648313213695846, 37
g_anon_7aa7cc063bac28b70059e676a9c053e2_14_llvm_8907648313213695846:
	.ascii	"and the keeper says it is not broken."
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_13_llvm_8907648313213695846,"a"
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_13_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_13_llvm_8907648313213695846, 29
g_anon_7aa7cc063bac28b70059e676a9c053e2_13_llvm_8907648313213695846:
	.ascii	"The lighthouse has gone dark,"
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_11_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_11_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_11_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_11_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_10_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_10_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_10_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_10_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_9_llvm_8907648313213695846,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_9_llvm_8907648313213695846, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_9_llvm_8907648313213695846, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_9_llvm_8907648313213695846:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_7aa7cc063bac28b70059e676a9c053e2_7,"a"
	.align	2
	.type	g_anon_7aa7cc063bac28b70059e676a9c053e2_7, @object
	.size	g_anon_7aa7cc063bac28b70059e676a9c053e2_7, 16
g_anon_7aa7cc063bac28b70059e676a9c053e2_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.bss.g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846,"aw",@nobits
	.align	2
	.type	g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846, @object
	.size	g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846, 256
g__RNvNtCslx27IpcXU2u_10amiga_game4told4TOLD_llvm_8907648313213695846:
	.zero	256
	.section	.rodata.g_switch_table_amiga_main_29,"a"
	.align	4
	.type	g_switch_table_amiga_main_29, @object
	.size	g_switch_table_amiga_main_29, 4
g_switch_table_amiga_main_29:
	.ascii	"\022\"\033\031"
	.section	.rodata.g_switch_table_amiga_main,"a"
	.align	4
	.type	g_switch_table_amiga_main, @object
	.size	g_switch_table_amiga_main, 16
g_switch_table_amiga_main:
	.long	g_anon_c950179177cb2c4e1074135315d88e9f_19
	.long	g_anon_c950179177cb2c4e1074135315d88e9f_20
	.long	g_anon_c950179177cb2c4e1074135315d88e9f_21
	.long	g_anon_c950179177cb2c4e1074135315d88e9f_22
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_24,"a"
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_24, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_24, 8
g_anon_c950179177cb2c4e1074135315d88e9f_24:
	.ascii	", other "
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_23,"a"
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_23, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_23, 6
g_anon_c950179177cb2c4e1074135315d88e9f_23:
	.ascii	" Chip "
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_22,"a"
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_22, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_22, 25
g_anon_c950179177cb2c4e1074135315d88e9f_22:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_21,"a"
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_21, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_21, 27
g_anon_c950179177cb2c4e1074135315d88e9f_21:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_20,"a"
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_20, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_20, 34
g_anon_c950179177cb2c4e1074135315d88e9f_20:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_19,"a"
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_19, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_19, 18
g_anon_c950179177cb2c4e1074135315d88e9f_19:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_16,"a"
	.align	2
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_16, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_16, 16
g_anon_c950179177cb2c4e1074135315d88e9f_16:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_13,"a"
	.align	2
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_13, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_13, 16
g_anon_c950179177cb2c4e1074135315d88e9f_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\260"
	.zero	3
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_12_llvm_2143226206423218491,"a"
	.align	2
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_12_llvm_2143226206423218491, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_12_llvm_2143226206423218491, 16
g_anon_c950179177cb2c4e1074135315d88e9f_12_llvm_2143226206423218491:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\240"
	.zero	3
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_9_llvm_2143226206423218491,"a"
	.align	2
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_9_llvm_2143226206423218491, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_9_llvm_2143226206423218491, 16
g_anon_c950179177cb2c4e1074135315d88e9f_9_llvm_2143226206423218491:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"}"
	.zero	3
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_8_llvm_2143226206423218491,"a"
	.align	2
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_8_llvm_2143226206423218491, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_8_llvm_2143226206423218491, 16
g_anon_c950179177cb2c4e1074135315d88e9f_8_llvm_2143226206423218491:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\213"
	.zero	3
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_7,"a"
	.align	2
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_7, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_7, 16
g_anon_c950179177cb2c4e1074135315d88e9f_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\307"
	.zero	3
	.section	.rodata.g_anon_c950179177cb2c4e1074135315d88e9f_3_llvm_2143226206423218491,"a"
	.align	2
	.type	g_anon_c950179177cb2c4e1074135315d88e9f_3_llvm_2143226206423218491, @object
	.size	g_anon_c950179177cb2c4e1074135315d88e9f_3_llvm_2143226206423218491, 16
g_anon_c950179177cb2c4e1074135315d88e9f_3_llvm_2143226206423218491:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"L"
	.zero	3
	.section	.rodata.g__RNvNtCslx27IpcXU2u_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCslx27IpcXU2u_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCslx27IpcXU2u_10amiga_game5check5RIGHT, 784
g__RNvNtCslx27IpcXU2u_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCslx27IpcXU2u_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCslx27IpcXU2u_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCslx27IpcXU2u_10amiga_game5check5ASKED, 56
g__RNvNtCslx27IpcXU2u_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCslx27IpcXU2u_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCslx27IpcXU2u_10amiga_game4play4GAME, @object
	.size	g__RNvNtCslx27IpcXU2u_10amiga_game4play4GAME, 2344
g__RNvNtCslx27IpcXU2u_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_51,"a"
	.align	2
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_51, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_51, 32
g_anon_c39e5bc931c081e48198910bf7f72f7f_51:
	.long	g_anon_c39e5bc931c081e48198910bf7f72f7f_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_c39e5bc931c081e48198910bf7f72f7f_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_c39e5bc931c081e48198910bf7f72f7f_49
	.zero	3
	.ascii	"!"
	.long	g_anon_c39e5bc931c081e48198910bf7f72f7f_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_50,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_50, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_50, 23
g_anon_c39e5bc931c081e48198910bf7f72f7f_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_49,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_49, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_49, 33
g_anon_c39e5bc931c081e48198910bf7f72f7f_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_48,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_48, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_48, 22
g_anon_c39e5bc931c081e48198910bf7f72f7f_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_47,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_47, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_47, 30
g_anon_c39e5bc931c081e48198910bf7f72f7f_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_39,"a"
	.align	2
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_39, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_39, 16
g_anon_c39e5bc931c081e48198910bf7f72f7f_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_37,"a"
	.align	2
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_37, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_37, 16
g_anon_c39e5bc931c081e48198910bf7f72f7f_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_36,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_36, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_36, 7
g_anon_c39e5bc931c081e48198910bf7f72f7f_36:
	.ascii	"The End"
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_35,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_35, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_35, 22
g_anon_c39e5bc931c081e48198910bf7f72f7f_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_34,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_34, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_34, 12
g_anon_c39e5bc931c081e48198910bf7f72f7f_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_33,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_33, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_33, 14
g_anon_c39e5bc931c081e48198910bf7f72f7f_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_32,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_32, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_32, 4
g_anon_c39e5bc931c081e48198910bf7f72f7f_32:
	.ascii	" of "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_31,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_31, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_31, 17
g_anon_c39e5bc931c081e48198910bf7f72f7f_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_30,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_30, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_30, 12
g_anon_c39e5bc931c081e48198910bf7f72f7f_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_29,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_29, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_29, 25
g_anon_c39e5bc931c081e48198910bf7f72f7f_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_28,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_28, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_28, 38
g_anon_c39e5bc931c081e48198910bf7f72f7f_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_27,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_27, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_27, 14
g_anon_c39e5bc931c081e48198910bf7f72f7f_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_26,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_26, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_26, 9
g_anon_c39e5bc931c081e48198910bf7f72f7f_26:
	.ascii	" free of "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_25,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_25, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_25, 13
g_anon_c39e5bc931c081e48198910bf7f72f7f_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_24,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_24, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_24, 5
g_anon_c39e5bc931c081e48198910bf7f72f7f_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_22,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_22, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_22, 19
g_anon_c39e5bc931c081e48198910bf7f72f7f_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_21,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_21, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_21, 18
g_anon_c39e5bc931c081e48198910bf7f72f7f_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_20,"a"
	.align	2
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_20, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_20, 16
g_anon_c39e5bc931c081e48198910bf7f72f7f_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_19,"a"
	.align	2
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_19, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_19, 16
g_anon_c39e5bc931c081e48198910bf7f72f7f_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_17,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_17, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_17, 35
g_anon_c39e5bc931c081e48198910bf7f72f7f_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_16,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_16, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_16, 46
g_anon_c39e5bc931c081e48198910bf7f72f7f_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_15,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_15, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_15, 16
g_anon_c39e5bc931c081e48198910bf7f72f7f_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_14,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_14, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_14, 12
g_anon_c39e5bc931c081e48198910bf7f72f7f_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_11,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_11, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_11, 18
g_anon_c39e5bc931c081e48198910bf7f72f7f_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_10,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_10, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_10, 11
g_anon_c39e5bc931c081e48198910bf7f72f7f_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_9,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_9, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_9, 6
g_anon_c39e5bc931c081e48198910bf7f72f7f_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_8,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_8, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_8, 7
g_anon_c39e5bc931c081e48198910bf7f72f7f_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_6,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_6, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_6, 23
g_anon_c39e5bc931c081e48198910bf7f72f7f_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_c39e5bc931c081e48198910bf7f72f7f_5,"a"
	.type	g_anon_c39e5bc931c081e48198910bf7f72f7f_5, @object
	.size	g_anon_c39e5bc931c081e48198910bf7f72f7f_5, 12
g_anon_c39e5bc931c081e48198910bf7f72f7f_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCslx27IpcXU2u_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCslx27IpcXU2u_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCslx27IpcXU2u_10amiga_game4play4ROWS, 2252
g__RNvNtCslx27IpcXU2u_10amiga_game4play4ROWS:
	.zero	2252
	.globl	__umoddi3
	.globl	__udivdi3
