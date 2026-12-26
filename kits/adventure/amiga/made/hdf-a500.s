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
	move.l 16(%sp),%a0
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
	move.b (%a2),6(%sp)
	lsl.l #2,%d1
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES,%d1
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
	.size	f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press, .-f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far:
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
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	.section	.text.f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near, @function
f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near:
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
	.size	f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near, .-f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near
	.section	.text.f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along, @function
f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along:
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
	cmp.w #0,%a5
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
	st %d1
.L83:
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
.L88:
	move.b %d1,(%a2)
	move.b %d0,1(%a2)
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
	moveq #3,%d1
	st %d0
	move.b %d1,(%a2)
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L97:
	clr.b %d1
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	jra .L88
.L93:
	st %d1
	st %d0
	move.b %d1,(%a2)
	move.b %d0,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L91:
	clr.b %d1
.L87:
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
.L98:
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	jra .L88
.L90:
	moveq #1,%d1
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	jra .L98
.L92:
	moveq #3,%d1
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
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
	cmp.w #0,%a5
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
	moveq #0,%d0
	move.l (%sp)+,%a5
	move.l (%sp)+,%a6
	addq.l #8,%sp
	rts
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk7changes
	.section	.text.f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, @function
f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_:
	lea (-20,%sp),%sp
	movem.l #15904,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%a2
	move.l 56(%sp),%d1
.L121:
	move.l 1200(%a0),%d5
	cmp.l %d5,%d1
	jcc .L122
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
	jeq .L123
.L187:
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
.L124:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jls .L159
.L142:
	move.b %d4,%d2
	subq.b #2,%d2
.L133:
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jeq .L191
.L136:
	cmp.w 16(%a0),%d1
	jeq .L192
.L139:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L136
.L160:
	clr.b %d2
.L120:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L122:
	tst.l %d5
	jeq .L160
	move.w 16(%a2),%d1
	move.w 18(%a2),%d0
	move.l 8(%a2),%d3
	move.w 12(%a2),28(%sp)
	move.w 14(%a2),30(%sp)
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	jra .L124
.L192:
	cmp.w 18(%a0),%d0
	jne .L139
	cmp.l 8(%a0),%d3
	jne .L139
	move.w 28(%sp),%d4
	cmp.w 12(%a0),%d4
	jne .L139
	move.w 30(%sp),%d6
	cmp.w 14(%a0),%d6
	jne .L139
	move.b 20(%a0),%d4
	cmp.b #1,%d4
	jls .L139
	subq.b #2,%d4
	cmp.b %d2,%d4
	jne .L139
	move.b 42(%sp),%d4
	cmp.b 28(%a0),%d4
	jne .L139
	cmp.w 22(%a0),%d5
	jne .L139
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L139
	move.w 32(%sp),%d4
	cmp.w 26(%a0),%d4
	jne .L139
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L139
	move.w 36(%sp),%d4
	cmp.w 2(%a0),%d4
	jne .L139
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L139
	move.w 40(%sp),%d4
	cmp.w 6(%a0),%d4
	jne .L139
.L161:
	moveq #1,%d2
.L125:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L159:
	moveq #2,%d2
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jne .L136
.L191:
	move.b 21(%a2),43(%sp)
.L137:
	cmp.w 16(%a0),%d1
	jeq .L193
.L138:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jeq .L160
.L190:
	cmp.w 16(%a0),%d1
	jne .L138
.L193:
	cmp.w 18(%a0),%d0
	jne .L138
	cmp.l 8(%a0),%d3
	jne .L138
	move.w 28(%sp),%d6
	cmp.w 12(%a0),%d6
	jne .L138
	move.w 30(%sp),%d2
	cmp.w 14(%a0),%d2
	jne .L138
	move.b 20(%a0),%d2
	cmp.b #1,%d2
	jhi .L138
	move.b 43(%sp),%d6
	cmp.b 21(%a0),%d6
	seq %d6
	neg.b %d6
	cmp.b %d2,%d4
	seq %d2
	neg.b %d2
	and.b %d6,%d2
	jeq .L138
	move.b 42(%sp),%d6
	cmp.b 28(%a0),%d6
	jne .L138
	cmp.w 22(%a0),%d5
	jne .L138
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L138
	move.w 32(%sp),%d6
	cmp.w 26(%a0),%d6
	jne .L138
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L138
	move.w 36(%sp),%d6
	cmp.w 2(%a0),%d6
	jne .L138
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L138
	move.w 40(%sp),%d6
	cmp.w 6(%a0),%d6
	jeq .L120
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L190
	jra .L160
.L123:
	cmp.w 18(%a1),%d0
	jne .L187
	cmp.l 8(%a1),%d3
	jne .L187
	move.w 28(%sp),%d2
	cmp.w 12(%a1),%d2
	jne .L187
	move.w 30(%sp),%d4
	cmp.w 14(%a1),%d4
	jne .L187
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	move.b 20(%a1),%d2
	cmp.b #1,%d2
	jls .L194
	cmp.b #1,%d4
	jls .L195
	cmp.b %d2,%d4
	jeq .L196
.L182:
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
	jne .L136
	jra .L191
.L195:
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
	jne .L136
	jra .L191
.L194:
	cmp.b #1,%d4
	jls .L128
	cmp.b #4,%d4
	jne .L182
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L133
.L196:
	cmp.b #4,%d2
	jeq .L128
	move.b 42(%sp),%d6
	cmp.b 28(%a1),%d6
	jne .L182
	move.w 22(%a2),%d1
	cmp.w 22(%a1),%d1
	jeq .L143
	move.l %d5,%d1
	lsl.l #4,%d1
	sub.l %d5,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a1
	move.w 26(%sp),%d1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L133
.L128:
	move.b 21(%a1),%d6
	cmp.b 21(%a2),%d6
	jne .L157
	cmp.b %d2,%d4
	jne .L157
.L135:
	move.b 42(%sp),%d1
	cmp.b 28(%a1),%d1
	jeq .L197
.L157:
	move.w 26(%sp),%d1
.L198:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jhi .L142
	jra .L159
.L197:
	move.w 22(%a2),%d2
	cmp.w 22(%a1),%d2
	jne .L157
.L143:
	move.w 24(%a2),%d6
	cmp.w 24(%a1),%d6
	jne .L157
	move.w 26(%a2),%d1
	cmp.w 26(%a1),%d1
	jne .L157
	move.w (%a2),%d2
	cmp.w (%a1),%d2
	jne .L157
	move.w 2(%a2),%d6
	cmp.w 2(%a1),%d6
	jne .L157
	move.w 4(%a2),%d1
	cmp.w 4(%a1),%d1
	jne .L157
	move.w 6(%a2),%d2
	cmp.w 6(%a1),%d2
	jeq .L161
	move.w 26(%sp),%d1
	jra .L198
	.size	f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, .-f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	.section	.text.f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait, @function
f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait:
.L200:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L199
	move.w #-31744,14676118
.L202:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L202
	move.w #1024,14676118
.L201:
.L199:
	rts
	.size	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait, .-f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw, @function
f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw:
	lea (-36,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 82(%sp),%d6
	move.w 86(%sp),%d7
.L210:
	move.l 76(%sp),%a2
	move.l 8(%a2),%d4
	move.w %d6,%d0
	asr.w #4,%d0
	and.w #15,%d6
	move.w %d0,%d5
	add.w %d4,%d5
	cmp.w #-1,%d0
	jlt .L226
	clr.w 46(%sp)
	move.w #-1,%a1
.L211:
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
	jge .L212
	move.w %d1,%a0
.L212:
	subq.w #1,%d0
	move.w %d0,%d3
	sub.w %a1,%d3
	cmp.w %a0,%d3
	jge .L209
	move.w %d7,%d1
	neg.w %d1
	move.w %d1,38(%sp)
	jmi .L227
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jlt .L228
.L215:
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L209
.L229:
	moveq #12,%d1
	lsl.w %d1,%d6
	cmp.w %a0,%d5
	jge .L220
	move.l #-65536,60(%sp)
.L217:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jeq .L209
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
.L218:
	addq.l #1,%d5
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	move.l %d3,14676040
	move.l %d4,14676044
	move.l 38(%sp),14676048
	move.l %d3,14676052
	move.w %d6,14676056
	add.l %d7,%d4
	add.l %d2,%d3
	cmp.l 34(%sp),%d5
	jne .L218
.L209:
	movem.l (%sp)+,#3324
	lea (36,%sp),%sp
	rts
.L228:
	move.w %d1,42(%sp)
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L209
	jra .L229
.L227:
	clr.w 38(%sp)
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jge .L215
	jra .L228
.L226:
	move.w %d0,%d3
	not.w %d3
	move.w %d3,46(%sp)
	move.w %d0,%a1
	jra .L211
.L220:
	moveq #-1,%d1
	move.l %d1,60(%sp)
	jra .L217
	.size	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw, .-f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip, @function
f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip:
	lea (-36,%sp),%sp
	movem.l #16160,-(%sp)
	move.w 90(%sp),%d2
	move.w 94(%sp),%d7
	move.b 99(%sp),29(%sp)
.L231:
	move.w %d2,%d4
	asr.w #4,%d4
	and.w #15,%d2
	move.w %d4,%d6
	add.w 82(%sp),%d6
	cmp.w #-1,%d4
	jlt .L249
	clr.w 42(%sp)
	move.w #-1,%a1
.L232:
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
	jge .L233
	move.w %d0,%d1
.L233:
	move.w %d4,%d0
	subq.w #1,%d0
	move.w %d0,%d4
	sub.w %a1,%d4
	cmp.w %d1,%d4
	jge .L230
	move.w %d7,%d5
	neg.w %d5
	move.w %d5,34(%sp)
	jmi .L250
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jgt .L251
.L236:
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L230
.L252:
	cmp.w %d1,%d6
	jge .L242
	move.l #-65536,56(%sp)
.L238:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	move.w #0,14676034
	move.l 56(%sp),14676036
	move.l 76(%sp),%d0
	sub.l %d6,%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	tst.l 30(%sp)
	jeq .L230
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
.L239:
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L243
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
	jne .L239
.L230:
	movem.l (%sp)+,#1276
	lea (36,%sp),%sp
	rts
.L251:
	move.w %a0,40(%sp)
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L230
	jra .L252
.L250:
	clr.w 34(%sp)
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jle .L236
	jra .L251
.L249:
	move.w %d4,%d5
	not.w %d5
	move.w %d5,42(%sp)
	move.w %d4,%a1
	jra .L232
.L242:
	moveq #-1,%d5
	move.l %d5,56(%sp)
	jra .L238
.L243:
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
	jne .L239
	jra .L230
	.size	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip, .-f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L254:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L289
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L256
	clr.l 12(%a2)
	move.l %d1,%d0
	moveq #0,%d2
.L256:
	move.l (%a2),%a0
	cmp.l 20(%a0),%d0
	jls .L257
	cmp.l 24(%a0),%d2
	jcc .L257
	clr.l 16(%a0)
.L257:
	cmp.l 56(%a0),%d0
	jls .L258
	cmp.l 60(%a0),%d2
	jcc .L258
	clr.l 52(%a0)
.L258:
	cmp.l 92(%a0),%d0
	jls .L259
	cmp.l 96(%a0),%d2
	jcc .L259
	clr.l 88(%a0)
.L259:
	cmp.l 128(%a0),%d0
	jls .L260
	cmp.l 132(%a0),%d2
	jcc .L260
	clr.l 124(%a0)
.L260:
	cmp.l 164(%a0),%d0
	jls .L261
	cmp.l 168(%a0),%d2
	jcc .L261
	clr.l 160(%a0)
.L261:
	cmp.l 200(%a0),%d0
	jls .L262
	cmp.l 204(%a0),%d2
	jcc .L262
	clr.l 196(%a0)
.L262:
	cmp.l 236(%a0),%d0
	jls .L263
	cmp.l 240(%a0),%d2
	jcc .L263
	clr.l 232(%a0)
.L263:
	cmp.l 272(%a0),%d0
	jls .L264
	cmp.l 276(%a0),%d2
	jcc .L264
	clr.l 268(%a0)
.L264:
	cmp.l 308(%a0),%d0
	jls .L265
	cmp.l 312(%a0),%d2
	jcc .L265
	clr.l 304(%a0)
.L265:
	cmp.l 344(%a0),%d0
	jls .L266
	cmp.l 348(%a0),%d2
	jcc .L266
	clr.l 340(%a0)
.L266:
	cmp.l 380(%a0),%d0
	jls .L267
	cmp.l 384(%a0),%d2
	jcc .L267
	clr.l 376(%a0)
.L267:
	cmp.l 416(%a0),%d0
	jls .L268
	cmp.l 420(%a0),%d2
	jcc .L268
	clr.l 412(%a0)
.L268:
	cmp.l 452(%a0),%d0
	jls .L269
	cmp.l 456(%a0),%d2
	jcc .L269
	clr.l 448(%a0)
.L269:
	cmp.l 488(%a0),%d0
	jls .L270
	cmp.l 492(%a0),%d2
	jcc .L270
	clr.l 484(%a0)
.L270:
	cmp.l 524(%a0),%d0
	jls .L271
	cmp.l 528(%a0),%d2
	jcc .L271
	clr.l 520(%a0)
.L271:
	cmp.l 560(%a0),%d0
	jls .L272
	cmp.l 564(%a0),%d2
	jcc .L272
	clr.l 556(%a0)
.L272:
	cmp.l 596(%a0),%d0
	jls .L273
	cmp.l 600(%a0),%d2
	jcc .L273
	clr.l 592(%a0)
.L273:
	cmp.l 632(%a0),%d0
	jls .L274
	cmp.l 636(%a0),%d2
	jcc .L274
	clr.l 628(%a0)
.L274:
	cmp.l 668(%a0),%d0
	jls .L275
	cmp.l 672(%a0),%d2
	jcc .L275
	clr.l 664(%a0)
.L275:
	cmp.l 704(%a0),%d0
	jls .L276
	cmp.l 708(%a0),%d2
	jcc .L276
	clr.l 700(%a0)
.L276:
	cmp.l 740(%a0),%d0
	jls .L277
	cmp.l 744(%a0),%d2
	jcc .L277
	clr.l 736(%a0)
.L277:
	cmp.l 776(%a0),%d0
	jls .L278
	cmp.l 780(%a0),%d2
	jcc .L278
	clr.l 772(%a0)
.L278:
	cmp.l 812(%a0),%d0
	jls .L279
	cmp.l 816(%a0),%d2
	jcc .L279
	clr.l 808(%a0)
.L279:
	cmp.l 848(%a0),%d0
	jls .L280
	cmp.l 852(%a0),%d2
	jcc .L280
	clr.l 844(%a0)
.L280:
	cmp.l 884(%a0),%d0
	jls .L281
	cmp.l 888(%a0),%d2
	jcc .L281
	clr.l 880(%a0)
.L281:
	cmp.l 920(%a0),%d0
	jls .L282
	cmp.l 924(%a0),%d2
	jcc .L282
	clr.l 916(%a0)
.L282:
	cmp.l 956(%a0),%d0
	jls .L283
	cmp.l 960(%a0),%d2
	jcc .L283
	clr.l 952(%a0)
.L283:
	cmp.l 992(%a0),%d0
	jls .L284
	cmp.l 996(%a0),%d2
	jcc .L284
	clr.l 988(%a0)
.L284:
	cmp.l 1028(%a0),%d0
	jls .L285
	cmp.l 1032(%a0),%d2
	jcc .L285
	clr.l 1024(%a0)
.L285:
	cmp.l 1064(%a0),%d0
	jls .L286
	cmp.l 1068(%a0),%d2
	jcc .L286
	clr.l 1060(%a0)
.L286:
	cmp.l 1100(%a0),%d0
	jls .L287
	cmp.l 1104(%a0),%d2
	jcc .L287
	clr.l 1096(%a0)
.L287:
	cmp.l 1136(%a0),%d0
	jls .L288
	cmp.l 1140(%a0),%d2
	jcc .L288
	clr.l 1132(%a0)
.L288:
	move.l 16(%a2),%d1
	addq.l #1,%d1
	and.l #31,%d1
	move.l %d1,16(%a2)
	muls.w #36,%d1
	move.l %d2,20(%a0,%d1.l)
	move.l %d0,24(%a0,%d1.l)
	move.l %d0,12(%a2)
	addq.l #1,24(%a2)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L255:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L289:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L293:
	pea g_anon_133417244e33de3ed4d467544e667895_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow, @function
f__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d2
.L295:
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
	move.w %d3,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d2
	jne .L296
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+38
.L296:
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
.L300:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L301
	cmp.l %d2,%d1
	jcc .L303
	move.b (%a1,%d1.l),%d0
.L305:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L306:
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
.L301:
	cmp.l %d2,%d1
	jcs .L304
.L303:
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
.L304:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L306
	.size	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L310:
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
	jne .L311
.L312:
	cmp.l %a5,%d0
	jcc .L328
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L319
.L317:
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
.L329:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L317
.L318:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L311:
	cmp.l %a5,%d0
	jcc .L329
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L318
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
.L328:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L317
.L319:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L312
	.size	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L331:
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
	jne .L332
.L333:
	cmp.l %d1,%a0
	jcc .L348
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L333
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L349:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L341
	clr.b %d2
.L332:
	cmp.l %d1,%a0
	jcc .L349
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L332
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L348:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L341
	clr.b %d2
	jra .L333
.L341:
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
.L351:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L352
	cmp.l %d0,%d1
	jcc .L354
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L356:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L357:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L350
	clr.b (%a1)
	clr.b 14(%a0)
.L358:
.L350:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L352:
	cmp.l %d0,%d1
	jcs .L355
.L354:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L357
.L355:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L357
	.size	f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L362:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_24
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCs7K3MQZsInak_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCs7K3MQZsInak_17amiga_bare_screen14vertical_blank, @function
f__RNvCs7K3MQZsInak_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L364:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L367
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
.L365:
	move.l g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L363
	move.l %d0,14676096
	move.w #0,14676104
	moveq #0,%d0
	move.l %d0,g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0
.L366:
.L363:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L367:
	clr.w %d0
	clr.w %d2
	jra .L365
	.size	f__RNvCs7K3MQZsInak_17amiga_bare_screen14vertical_blank, .-f__RNvCs7K3MQZsInak_17amiga_bare_screen14vertical_blank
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
.L374:
	move.l %d2,%d7
	moveq #0,%d6
	move.l %d7,40(%sp)
	move.l %d5,%a3
	move.l %d4,%a1
	sub.l %a0,%a0
	tst.l %d5
	jeq .L375
	cmp.w #0,%a0
	jne .L375
	cmp.w #0,%a1
	jne .L375
	move.l %d3,44(%sp)
	move.l %d6,%d0
	or.l %d7,%d0
	jne .L417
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
.L378:
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L375:
	move.l %d6,%d1
	or.l %d7,%d1
	jeq .L397
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcs .L397
	cmp.w #0,%a0
	jne .L425
	cmp.w #0,%a1
	jeq .L398
.L425:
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
	jlt .L380
.L424:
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
.L382:
	move.l %d2,%d0
	move.l %d3,%d1
	sub.l %d7,%d1
	subx.l %d6,%d0
	jmi .L385
	move.l %a1,%d2
	move.l %a0,%d3
	or.l %d3,%d2
	move.l %d2,%a1
	move.l %d4,%d2
	move.l %d5,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L418
	move.l %d0,%d2
	move.l %d1,%d3
.L385:
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %a0,%d0
	lsr.l #1,%d0
	move.l %d0,%a0
	jra .L382
.L417:
	cmp.l 40(%sp),%d5
	jls .L419
	move.l %d7,-(%sp)
	jsr __clzsi2
	move.l %d0,%d7
	move.l %d5,(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	cmp.l %d0,%d7
	jeq .L420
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
	jlt .L391
	move.l %d5,%d0
	move.l %a1,%d6
	lsl.l %d6,%d0
	moveq #0,%d1
	clr.l 40(%sp)
.L393:
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	move.l %d6,%d4
	move.l %d7,%d5
	tst.l %d4
	jlt .L396
	move.l %a0,%d6
	or.l %d6,40(%sp)
	clr.l %d6
	moveq #-1,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L421
	move.l %d4,%d2
	move.l %d5,%d3
.L396:
	lsr.l #1,%d0
	roxr.l #1,%d1
	move.l %a0,%d7
	lsr.l #1,%d7
	move.l %d7,%a0
	jra .L393
.L397:
	moveq #0,%d6
	clr.l 40(%sp)
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L419:
	cmp.l 40(%sp),%d5
	jeq .L422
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
	jls .L389
	move.l 48(%sp),%d2
	move.l 44(%sp),%d3
	move.l %d4,%d0
	move.l %d5,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L378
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
.L394:
	move.l %d2,%d4
	move.l %d3,%d5
	move.l 32(%sp),%d7
	sub.l 36(%sp),%d5
	subx.l %d7,%d4
	move.l %d4,52(%sp)
	move.l %d5,56(%sp)
	tst.l %d4
	jlt .L395
	move.l %a0,%d0
	or.l %d0,40(%sp)
	clr.l %d0
	moveq #-1,%d1
	sub.l %d1,%d5
	subx.l %d0,%d4
	jls .L423
	move.l 52(%sp),%d2
	move.l 56(%sp),%d3
.L395:
	move.l 32(%sp),%d4
	move.l 36(%sp),%d5
	lsr.l #1,%d4
	roxr.l #1,%d5
	move.l %d4,32(%sp)
	move.l %d5,36(%sp)
	move.l %a0,%d5
	lsr.l #1,%d5
	move.l %d5,%a0
	jra .L394
.L398:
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
	jge .L424
.L380:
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
	jra .L382
.L420:
	move.l #-2147483648,%a0
	moveq #31,%d6
.L391:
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
	jra .L393
.L418:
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
.L421:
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
.L389:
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
.L422:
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
.L423:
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
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn:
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
	moveq #0,%d0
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
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0, @function
f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0:
	pea g_anon_feec2ae1b0add13e32a881d720988751_11_llvm_8271731016501431588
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
.L443:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L485
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	moveq #0,%d0
.L448:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L449
	move.l %a4,%d4
.L449:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L460
	cmp.l %d7,%a5
	jcs .L460
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L451
	cmp.l %d6,%d2
	jhi .L451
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
	jeq .L455
	cmp.l %d6,%d2
	jeq .L486
	cmp.l %d5,%a4
	jcs .L471
.L459:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L460
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L487
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L460
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L460
.L464:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L466:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L466
	move.l %d7,%d1
	add.l %d3,%d1
.L465:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L467:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L473
	tst.b 47(%sp)
	jeq .L471
.L473:
	cmp.l %d6,%d2
	jcc .L460
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L453
	and.l #255,%d5
	jra .L448
.L487:
	cmp.l %d6,%d2
	jcc .L460
	moveq #15,%d3
.L462:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	moveq #0,%d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L463
	cmp.l %d6,%d2
	jcs .L462
.L460:
	clr.w %d0
.L445:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L455:
	cmp.l %d5,%a4
	jcs .L471
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L471
.L458:
	cmp.l %d6,%d2
	jcs .L459
	clr.w %d0
	jra .L445
.L453:
	cmp.l %d6,%d0
	jeq .L460
	moveq #15,%d5
.L454:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	moveq #0,%d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L448
	cmp.l %d6,%d0
	jne .L454
	clr.w %d0
	jra .L445
.L463:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L460
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L460
	move.l %d7,%d1
	tst.l %d3
	jne .L464
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L467
.L485:
	moveq #0,%d2
	jra .L467
.L471:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L486:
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
.L451:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L489:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865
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
.L491:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L492
	tst.b %d1
	jeq .L493
	and.l #255,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (%a1,%d1.l),%a0
	moveq #0,%d0
.L495:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L496
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L495
.L493:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L496:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L492:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point:
	movem.l #8240,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d0
	move.b 27(%sp),%d2
.L504:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L505
	cmp.b 514(%a0),%d2
	jeq .L503
.L505:
	move.l %d0,510(%a0)
	move.b %d1,514(%a0)
	move.l 538(%a0),%a1
	move.l 40(%a1),%d1
	mulu.w #68,%d0
	addq.l #4,%d0
	move.l %d0,%a0
	add.l 44(%a1),%a0
	cmp.l %d1,%a0
	jhi .L507
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L507
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L511
.L509:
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
	jne .L509
.L503:
	movem.l (%sp)+,#3076
	rts
.L511:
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
	jeq .L503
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
	jne .L511
	jra .L503
.L507:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game, @function
f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game:
	subq.l #4,%sp
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	move.l 24(%sp),%a5
.L516:
	cmp.l #511,28(%sp)
	jls .L517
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
	jeq .L522
	cmp.b #-1,%d0
	jeq .L519
	tst.b %d0
	jeq .L523
	moveq #3,%d1
.L518:
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
.L521:
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L519:
	move.w #0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	move.w 34(%sp),%a0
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
	jeq .L527
.L520:
	move.w #-1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+12
	moveq #0,%d0
	or.b 9(%sp),%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	addq.l #4,%sp
	rts
.L523:
	moveq #1,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L521
.L522:
	moveq #2,%d1
	move.b 11(%sp),9(%sp)
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+6
	and.l #255,%d0
	lsl.l #8,%d0
	bset #16,%d0
	jra .L521
.L527:
	moveq #0,%d0
	move.b 4(%a5),%d0
	lsl.l #8,%d0
	or.b 5(%a5),%d0
	cmp.w #3,%d0
	jne .L520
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
	move.w %d1,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+10
	move.w 34(%sp),g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+12
	cmp.l 32(%sp),%d0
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
.L517:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_37_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game, .-f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	move.l %d2,-(%sp)
.L529:
	move.w 30(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	move.l 24(%sp),%a1
	add.l %d0,%a1
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L530
	tst.b %d1
	jeq .L528
	moveq #0,%d0
	move.b %d1,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	lea (%a1,%a0.l),%a0
.L533:
	subq.l #1,%d0
	cmp.b #1,-1(%a0)
	jeq .L548
	subq.l #4,%a0
	cmp.l %a1,%a0
	jne .L533
.L532:
.L528:
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L548:
	cmp.b %d1,%d0
	jcc .L528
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
	jeq .L528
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
	jne .L528
	move.l 16(%sp),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l %d0,%d1
	jcs .L528
	clr.w 2252(%a0)
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L530:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds:
	movem.l #15872,-(%sp)
	move.b 31(%sp),%d5
.L550:
	move.l 24(%sp),%a0
	move.b 2248(%a0),%d0
	moveq #0,%d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L551
	cmp.b #7,%d0
	jhi .L573
	tst.b %d0
	jne .L574
	movem.l (%sp)+,#124
	rts
.L573:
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
.L556:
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
	jne .L557
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L556
.L557:
	cmp.l %a1,%d4
	jeq .L564
	sub.l %a1,%d4
	sub.l %a0,%a0
	lea (1744,%a1),%a1
	add.l 24(%sp),%a1
.L558:
	cmp.b (%a1,%a0.l),%d5
	jeq .L565
	addq.l #1,%a0
	cmp.l %d4,%a0
	jne .L558
.L564:
	clr.b %d0
	movem.l (%sp)+,#124
	rts
.L574:
	move.l 24(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 24(%sp),%d1
.L559:
	cmp.b (%a0),%d5
	jeq .L565
.L575:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L564
	cmp.b (%a0),%d5
	jne .L575
.L565:
	moveq #1,%d0
.L554:
.L560:
	movem.l (%sp)+,#124
	rts
.L551:
	pea g_anon_b85215ae8d6b7898386600af2b578148_19_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L577:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L578
	tst.b %d0
	jeq .L576
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a0,%d1
	add.l %d0,%d1
.L581:
	move.b 2(%a0),%d0
	and.b #6,%d0
	jne .L584
	cmp.b #1,3(%a0)
	jeq .L584
	addq.l #4,%a0
	cmp.l %d1,%a0
	jne .L581
.L576:
	rts
.L584:
	moveq #1,%d0
.L579:
	rts
.L578:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L590:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d0
.L591:
	tst.l (%a0)
	jeq .L592
	cmp.b #6,9(%a0)
	jeq .L593
.L592:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L591
.L598:
	clr.w %d0
.L594:
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L593:
	move.w %d0,%d1
	muls.w #110,%d1
	add.l #800,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	move.b 107(%a0),%d2
	cmp.b #24,%d2
	jhi .L595
	moveq #0,%d1
	move.b %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l %d1,%a0
	tst.b %d2
	jeq .L598
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L598
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L595:
	pea g_anon_b85215ae8d6b7898386600af2b578148_3_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L603:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L615
	move.b 9(%a1),%d0
	jeq .L611
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L616
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L616:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	moveq #0,%d1
.L606:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L617
.L607:
	cmp.l %d1,%d0
	jeq .L611
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L606
.L611:
	clr.w %d0
	moveq #0,%d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L617:
	cmp.b (%a1),%d4
	jne .L607
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L607
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L615:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game
	.section	.text.f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L619:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L621
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L621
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
.L621:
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
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L626:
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
	jcc .L636
	cmp.l %a4,%a5
	jne .L626
	pea g_anon_133417244e33de3ed4d467544e667895_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L636:
	move.l 80(%a2),%d0
	move.l %a5,%a0
.L628:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L630
	move.b (%a0),(%a2,%d0.l)
	move.l 80(%a2),%d0
	addq.l #1,%d0
	move.l %d0,80(%a2)
.L630:
	addq.l #1,%a0
	cmp.l %a0,%d3
	jne .L628
	movem.l (%sp)+,#15372
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L638:
	move.b 2250(%a3),%d3
	jeq .L639
	moveq #0,%d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a4
.L640:
	tst.w (%a2)
	jeq .L642
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L644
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
.L642:
	cmp.l %d4,%d2
	jeq .L639
.L641:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L640
	pea g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L639:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L644:
	pea g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L654:
	move.w 42(%sp),%d0
	muls.w #110,%d0
	move.l %d0,%d1
	add.l #800,%d1
	lea (%a3,%d1.l),%a0
	tst.b 107(%a0)
	jeq .L656
	clr.b 107(%a0)
	move.l 2252(%a3),%d4
	move.l 2256(%a3),%d5
	move.l %d4,%d2
	and.l #65536,%d2
	moveq #0,%d3
	move.l %d2,%d1
	or.l %d3,%d1
	jne .L678
.L656:
	lea (%a3,%d0.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L658
	moveq #0,%d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a5
.L659:
	cmp.l (%a2),%d4
	jeq .L661
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L662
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
.L661:
	cmp.l %d5,%d2
	jeq .L658
.L660:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L659
	pea g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L658:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L663:
	cmp.b #2,(%a0)
	jeq .L664
	cmp.l -9(%a0),%d4
	jeq .L679
.L664:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L663
.L682:
	cmp.l 2228(%a3),%d4
	jne .L665
	tst.w 2240(%a3)
	jeq .L665
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L665:
	cmp.l 2224(%a3),%d4
	jeq .L680
.L666:
	cmp.b #2,908(%a4)
	jeq .L681
.L667:
.L653:
	movem.l (%sp)+,#15420
	rts
.L679:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L663
	jra .L682
.L681:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L680:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L653
	jra .L681
.L678:
	move.w %d4,%d5
	swap %d5
	cmp.l 96(%a0),%d5
	jne .L656
	clr.w 2252(%a3)
	jra .L656
.L662:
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
.L684:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L683
	move.w 2(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	lea (%a0,%d0.l),%a1
	move.b 107(%a1),%d0
	cmp.b #23,%d0
	jls .L686
	tst.b 2342(%a0)
	jne .L687
	move.b #2,2342(%a0)
.L687:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
.L686:
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d1,(%a1,%d0.l)
	addq.b #1,107(%a1)
.L685:
.L683:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw, @function
f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw:
	movem.l #16184,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%d1
	move.l 60(%sp),%a3
	move.l 64(%sp),%d4
	move.b 59(%sp),%d0
.L694:
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L695
	move.b 1(%a0),%d3
	moveq #0,%d5
	move.b %d3,%d5
	muls.w %d3,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d1,%d0
	jhi .L720
	sub.l %d0,%d1
	cmp.l %d5,%d1
	jcs .L699
	move.w %d5,%d2
	mulu.w #13,%d2
	cmp.l %d1,%d2
	jhi .L699
	tst.l 72(%sp)
	jeq .L700
	lea (%a0,%d0.l),%a4
	move.l 72(%sp),%d6
	add.l 68(%sp),%d6
	move.l 68(%sp),%a2
	tst.b %d3
	jeq .L721
.L702:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L703
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %d4,%a0
	jhi .L700
	tst.b %d0
	jne .L722
.L705:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L702
.L700:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L722:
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
	jne .L702
	jra .L700
.L703:
	moveq #0,%d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d0,%d4
	jcs .L700
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L702
	jra .L700
.L695:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L721:
	pea g_anon_133417244e33de3ed4d467544e667895_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L699:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L720:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw, .-f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
	.section	.text.f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15928,-(%sp)
	move.l 64(%sp),%a3
	move.w 70(%sp),%d5
	move.b 75(%sp),%d4
.L724:
	cmp.b #4,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a3),%d3
	jeq .L725
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L726:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L726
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
	jhi .L725
	move.l %d3,168(%a3)
	cmp.b #4,%d4
	jeq .L920
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a2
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
	jne .L921
.L732:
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
	jne .L736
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
	jne .L922
.L737:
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
	jne .L923
.L725:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jne .L924
.L754:
	cmp.l #-2147483648,172(%a3)
	jeq .L761
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L759:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L759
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
	jls .L925
.L761:
	move.l 176(%a3),%d0
	btst #0,%d5
	jeq .L770
.L931:
	cmp.b #6,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	or.l #-2147483646,%d3
	cmp.l %d3,%d0
	jeq .L723
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L772:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L772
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
	jhi .L723
	move.l %d3,176(%a3)
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d4
	jeq .L926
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
	jeq .L786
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
.L784:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	tst.l %d2
	jne .L822
	move.w #1018,%d0
.L785:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L784
	move.l %a3,%a2
	move.l %d4,%a3
.L786:
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_83d3bbdd3d7f75af418c048a408719e1_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L781
	move.w %d1,%d2
.L781:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L782
	moveq #71,%d5
.L782:
	cmp.w #19,%d2
	jle .L723
	cmp.w #59,%d1
	jgt .L927
.L723:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L924:
	cmp.b #5,%d4
	seq %d3
	neg.b %d3
	move.l #-2147483646,%d6
	or.b %d3,%d6
.L755:
	cmp.l 172(%a3),%d6
	jeq .L761
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L765:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L765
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
	jhi .L761
	move.l %d6,172(%a3)
	tst.b %d3
	jeq .L928
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a2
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
	jne .L794
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_83d3bbdd3d7f75af418c048a408719e1_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jlt .L929
.L795:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L930
.L796:
	cmp.w #19,%d0
	jle .L761
	cmp.w #44,%d1
	jle .L761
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
	jeq .L761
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
.L811:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L829
	move.w #2826,%d0
.L812:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d4,14676056
	add.l %d3,%a4
	addq.l #1,%d2
	cmp.l %a2,%d2
	jne .L811
	move.l 50(%sp),%a3
	move.b %d5,%d4
	move.w 54(%sp),%d5
	move.l 176(%a3),%d0
	btst #0,%d5
	jne .L931
.L770:
	cmp.l #-2147483648,%d0
	jeq .L723
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
.L773:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L773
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
	jhi .L723
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L723
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	moveq #0,%d2
.L774:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L723
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L774
	jra .L723
.L925:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L761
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
.L769:
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jeq .L761
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jne .L769
	jra .L761
.L921:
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
.L729:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d5,%d0
	jne .L815
	move.w #778,%d0
.L730:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #1858,14676056
	add.l %d4,%d2
	addq.l #1,%d3
	cmp.l %d6,%d3
	jne .L729
	move.w %a4,%d5
	move.w %a3,%d4
	move.l 46(%sp),%a3
	move.l 34(%sp),%a4
.L731:
	cmp.b #4,%d4
	jne .L732
.L814:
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
	jeq .L749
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
.L747:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L819
	move.w #778,%d0
.L748:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d4,%d3
	jne .L747
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L749:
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
	jeq .L734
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
.L752:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L820
	move.w #778,%d0
.L753:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d3,%a2
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L752
	move.l %a3,%a2
	move.l %d4,%a3
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L734:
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
	jeq .L750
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
.L756:
	jsr (%a3)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L821
	move.w #778,%d0
.L757:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %a2,%d3
	jne .L756
	move.l 42(%sp),%a3
.L750:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L754
	move.l #-2147483646,%d6
	clr.b %d3
	jra .L755
.L922:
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
.L743:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L932
	move.w #778,%d0
.L744:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d4,%d3
	jne .L743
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
	jeq .L725
	jra .L923
.L736:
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
.L739:
	move.l %d6,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #2,%d2
	jeq .L933
	move.w #778,%d0
.L740:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d4,%d3
	cmp.l %d5,%d6
	jne .L739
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
	jeq .L737
	jra .L922
.L923:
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
.L745:
	move.l %a4,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%a4
	subq.l #2,%d2
	jeq .L934
	move.w #778,%d0
.L746:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d6,%d3
	cmp.l %a2,%a4
	jne .L745
	move.l 34(%sp),%a3
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L754
	jra .L924
.L815:
	move.w #1018,%d0
	jra .L730
.L932:
	move.w #1018,%d0
	jra .L744
.L934:
	move.w #1018,%d0
	jra .L746
.L933:
	move.w #1018,%d0
	jra .L740
.L820:
	move.w #1018,%d0
	jra .L753
.L821:
	move.w #1018,%d0
	jra .L757
.L819:
	move.w #1018,%d0
	jra .L748
.L822:
	move.w #778,%d0
	jra .L785
.L920:
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L814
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
	jra .L729
.L928:
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a2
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
	jne .L798
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),42(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 50(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_83d3bbdd3d7f75af418c048a408719e1_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jlt .L935
.L799:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L936
.L800:
	cmp.w #19,%d3
	jle .L761
	cmp.w #44,%d1
	jle .L761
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
	jeq .L761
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
.L806:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L937
	move.w #2826,%d0
.L807:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d5,14676056
	add.l %a2,%a4
	cmp.l %d4,%d3
	jne .L806
	move.l 50(%sp),%a3
	move.w 54(%sp),%d5
	move.b 59(%sp),%d4
	jra .L761
.L926:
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
	jne .L776
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_83d3bbdd3d7f75af418c048a408719e1_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jlt .L938
.L777:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L939
.L778:
	cmp.w #19,%d2
	jle .L723
.L942:
	cmp.w #59,%d1
	jle .L723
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
	jeq .L723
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
.L792:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L825
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L792
.L945:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L936:
	moveq #56,%d2
	jra .L800
.L935:
	move.w %d1,%d3
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L800
	jra .L936
.L798:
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
	tst.l %d2
	jne .L826
	move.w #1018,%d0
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
	move.l (%a0),42(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 50(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_83d3bbdd3d7f75af418c048a408719e1_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L799
	jra .L935
.L930:
	moveq #56,%d2
	jra .L796
.L929:
	move.w %d1,%d0
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L796
	jra .L930
.L794:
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
.L808:
	move.l %d6,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #1,%d2
	jeq .L940
	move.w #778,%d0
.L809:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d3,%a2
	cmp.l %d4,%d6
	jne .L808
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
	pea g_anon_83d3bbdd3d7f75af418c048a408719e1_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L795
	jra .L929
.L927:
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
	jeq .L723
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
.L787:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L941
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L787
.L944:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L939:
	moveq #71,%d5
	cmp.w #19,%d2
	jgt .L942
	jra .L723
.L938:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L778
	jra .L939
.L776:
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
.L789:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L943
	move.w #778,%d0
.L790:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L789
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
	pea g_anon_83d3bbdd3d7f75af418c048a408719e1_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L777
	jra .L938
.L826:
	move.w #778,%d0
	jra .L803
.L940:
	move.w #1018,%d0
	jra .L809
.L943:
	move.w #1018,%d0
	jra .L790
.L829:
	move.w #3066,%d0
	jra .L812
.L941:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L787
	jra .L944
.L937:
	move.w #3066,%d0
	jra .L807
.L825:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L792
	jra .L945
	.size	f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_:
	lea (-24,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 64(%sp),%a3
	move.l 72(%sp),%a2
	move.b 71(%sp),%d7
.L947:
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
	jne .L948
	cmp.b %d6,%d1
	jne .L948
	cmp.b %d5,%d0
	jne .L948
	cmp.l %d4,%a1
	jne .L948
	move.l 42(%sp),%d3
	move.l 46(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L946
.L948:
	move.l %a1,%d5
	add.l %a1,%d5
	cmp.b #63,%d1
	jhi .L972
	moveq #64,%d6
	sub.b %d1,%d6
	clr.w %d3
	move.b %d6,%d3
.L950:
	move.l %d5,%d1
	and.l #2147483646,%d1
	jeq .L946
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
	jeq .L951
	cmp.b #64,%d6
	jeq .L991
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
.L958:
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
	jeq .L959
	move.w %d5,%d0
	lsl.w #8,%d0
	and.w #240,%d6
	or.w %d6,%d0
.L960:
	move.l 50(%sp),%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L957
	or.w %d4,%d0
	move.w %d0,(%a2)
	addq.l #2,%a0
	addq.l #1,%d1
	addq.l #4,%a2
	cmp.l %d1,%a1
	jne .L958
.L946:
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L972:
	clr.w %d3
	clr.b %d6
	jra .L950
.L951:
	cmp.b #64,%d6
	jeq .L992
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
.L965:
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jeq .L974
.L993:
	moveq #21,%d1
	cmp.l %a1,%d1
	jne .L967
	lea (4,%a2),%a1
.L966:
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
.L970:
	lsl.w #8,%d5
	move.w %d0,%d4
	and.w #240,%d4
	or.w %d4,%d5
	and.w #15,%d0
.L971:
	move.l 50(%sp),%a1
	add.l %a0,%a1
	cmp.l %d2,%a1
	jcc .L957
	or.w %d5,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l 38(%sp),%d6
	jeq .L946
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jne .L993
.L974:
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
	jra .L970
.L959:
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
	jra .L960
.L967:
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
	jne .L970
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
	jra .L971
.L991:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a2
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
	add.l %a0,%d1
.L956:
	move.l %a0,%d0
	add.l %d4,%d0
	cmp.l %d2,%d0
	jcc .L957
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
	jne .L956
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L992:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a3
	lsr.l #1,%d1
	sub.l %a1,%a1
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
.L961:
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L973
.L994:
	moveq #21,%d5
	cmp.l %d0,%d5
	jne .L963
	move.l %a2,%d0
	addq.l #4,%d0
.L962:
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
.L964:
	move.l %d4,%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L957
	lsl.w #8,%d0
	and.w #255,%d3
	or.w %d3,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l %a1,%d1
	jeq .L946
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jne .L994
.L973:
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
	jra .L964
.L963:
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 1(%a0),%d3
	move.b (%a0),%d0
	and.b #15,%d0
	jra .L964
.L957:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE3newBX_:
	subq.l #4,%sp
	movem.l #15920,-(%sp)
	move.l 36(%sp),%a3
	move.l 40(%sp),%a0
	move.l 52(%sp),%d0
.L996:
	move.l 8(%a0),%d1
	move.l 4(%a0),%a1
	sub.l %d1,%a1
	cmp.w #519,%a1
	jls .L997
	move.l (%a0),%a1
	move.l %d1,%d2
	add.l #520,%d2
	move.l %d2,8(%a0)
	cmp.w #0,%a1
	jeq .L997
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
	jne .L1019
	move.w #-7887,308(%a2)
	move.w #-2,310(%a2)
	move.w #154,%a1
	move.w #156,%a0
	move.l %a2,%d1
	add.l #308,%d1
.L1001:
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
.L1002:
	move.w %d5,%a1
	add.w %d0,%a1
	move.w %a1,(%a0)
	lea (2,%a0),%a1
	move.w #0,(%a1)
	move.l %d0,%d3
	addq.l #2,%d0
	moveq #31,%d6
	cmp.l %d1,%d6
	jeq .L1020
.L1006:
	addq.l #1,%d1
	addq.l #4,%a0
	cmp.l %d4,%d1
	jne .L1002
.L1004:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_18
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L997:
	move.b #2,17(%a3)
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L1000:
.L1019:
	move.l 44(%sp),%a0
	move.l (%a0),%d1
	lea (308,%a2),%a0
	moveq #0,%d3
	moveq #101,%d0
	not.b %d0
.L1003:
	move.w %d0,%a1
	lea (70,%a1),%a1
	move.w %a1,(%a0)
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	move.w %d5,2(%a0)
	cmp.l #258,%d0
	jeq .L1004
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
	jeq .L1021
	move.l %a1,%d0
	jra .L1003
.L1020:
	cmp.l #257,%d3
	jhi .L1004
	ext.l %d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	move.w #-7631,(%a0)
	lea 2(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #255,%d3
	jhi .L1004
	lea 4(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 6(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #253,%d3
	jhi .L1004
	lea 8(%a2,%d0.l),%a0
	move.w #-7375,(%a0)
	lea 10(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #251,%d3
	jhi .L1004
	lea 12(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 14(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #249,%d3
	jhi .L1004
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
	jhi .L1004
	lea 20(%a2,%d0.l),%a0
	move.w #256,(%a0)
	lea 22(%a2,%d0.l),%a0
	move.w %d1,(%a0)
	cmp.l #245,%d3
	jhi .L1004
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
.L1021:
	cmp.l #255,%d0
	jhi .L1004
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
	jhi .L1004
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
	jra .L1002
	.size	f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L1023:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L1024
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L1024
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1027
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L1027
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
.L1024:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1027:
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
.L1031:
	tst.w 20(%a5)
	jne .L1030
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
.L1034:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1051
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1052
	moveq #1,%d2
.L1036:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L1039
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
	jhi .L1053
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L1039
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L1039
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L1041
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L1039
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
	jhi .L1041
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L1046
	sub.l %a0,%a0
.L1042:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L1043
	moveq #1,%d0
.L1043:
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
	jeq .L1034
.L1033:
.L1030:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1046:
	move.w %d1,%a0
	jra .L1042
.L1052:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L1036
.L1051:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L1041:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1053:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1039:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-48,%sp),%sp
	movem.l #16190,-(%sp)
.L1055:
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1199
	cmp.w #1,%d0
	jls .L1200
	subq.w #1,%d0
.L1062:
	move.w %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1058:
	cmp.w #0,%a2
	jeq .L1064
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d6
	cmp.l %d3,%d6
	jcc .L1065
	move.b 3(%a2),%d7
	moveq #0,%d0
	move.b %d7,%d0
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1201
	moveq #0,%d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1068
	subq.l #1,%d0
	move.l %d0,46(%sp)
	moveq #3,%d7
	cmp.l %d0,%d7
	jcc .L1081
	moveq #3,%d0
	move.l %d0,46(%sp)
.L1081:
	moveq #0,%d7
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea (52,%sp),%a6
	lea f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1082:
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
	jne .L1083
	move.b 33(%a5),%d0
	jeq .L1085
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1088
	move.b %d6,34(%a5)
.L1085:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1202
.L1091:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1082
.L1194:
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1068:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
.L1064:
	move.l #3,76(%sp)
	move.l #2,80(%sp)
	clr.l 84(%sp)
	clr.l 88(%sp)
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d5
	clr.w 50(%sp)
	moveq #0,%d3
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50,%a5
.L1092:
	lea (14,%a1),%a0
	move.w 12(%a1),%d4
	jne .L1095
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1094
	subq.l #1,%d3
	jeq .L1094
	move.w 26(%a1),%d4
	jeq .L1094
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d3
.L1096:
	move.l 76(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d6
	lsl.l %d0,%d6
	move.w 8(%a0),%d0
	cmp.w %d4,%d0
	jcc .L1131
.L1209:
	tst.w %d0
	jeq .L1131
	cmp.w #1,%d0
	jeq .L1203
	cmp.w 10(%a0),%d0
	jeq .L1204
.L1122:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d6,%d5
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1094
.L1093:
	moveq #2,%d4
	cmp.l %d3,%d4
	jne .L1092
.L1094:
	tst.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	jeq .L1097
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50,%a0
	moveq #0,%d0
.L1098:
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1100:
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
	jne .L1101
	move.l -26(%a0),%a2
	cmp.w #0,%a2
	jeq .L1101
	btst #0,-3(%a0)
	jeq .L1102
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1205
	or.w %d3,%d2
.L1101:
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1100
.L1097:
	tst.w %d2
	jeq .L1099
	move.w %d2,14676118
.L1099:
	tst.w 50(%sp)
	jeq .L1113
	move.w 50(%sp),%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1113:
	not.w %d2
	and.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%d2
	or.w 50(%sp),%d2
	move.w %d2,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (48,%sp),%sp
	rts
.L1200:
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28.l
	jne .L1206
	tst.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42.l
	jne .L1207
.L1063:
	move.l %d1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1058
.L1204:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1195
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
	jhi .L1129
	tst.l %d0
	jeq .L1208
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a4
	add.l #14676128,%a4
	move.l %a2,(%a4)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1122
.L1095:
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
	jcs .L1209
.L1131:
	or.w %d6,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1210
	muls.w #38,%d1
	move.b #1,35(%a5,%d1.l)
	move.w 8(%a0),%d0
	jeq .L1122
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1122
.L1203:
	move.l (%a0),%a4
	lea (4,%a0),%a2
	move.l (%a2),%a6
	moveq #3,%d4
	cmp.l %a6,%d4
	jcc .L1195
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
	jhi .L1129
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
	jcc .L1195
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
	jcc .L1211
	move.l (%a0),%a2
	clr.w %d0
	move.b 4(%a2),%d0
	add.l #14676136,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	or.w %d6,50(%sp)
	move.w 8(%a0),%d0
	jra .L1122
.L1201:
	tst.b %d7
	jeq .L1068
	move.l %d0,%d5
	moveq #4,%d7
	cmp.l %d5,%d7
	jcc .L1070
	moveq #4,%d5
.L1070:
	lea g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+70,%a3
	moveq #0,%d4
	lea f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1071:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1072
.L1213:
	move.b 13(%a3),%d0
	jeq .L1074
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1077
	move.b %d6,14(%a3)
.L1074:
	move.w (%a3),%d0
	jeq .L1212
.L1080:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1194
.L1198:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1213
.L1072:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,12(%a3)
	cmp.b #1,%d0
	jne .L1075
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1214:
	move.w (%a3),%d0
	jne .L1080
	jra .L1212
.L1199:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1062
	moveq #64,%d0
	move.w %d0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1058
.L1207:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1058
.L1206:
	and.w #-9,%d2
	tst.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42.l
	jeq .L1063
	jra .L1207
.L1212:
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
	jne .L1198
	jra .L1194
.L1202:
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsdSon9bCHNlh_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1082
	jra .L1194
.L1075:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1214
.L1083:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1086
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1215:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1091
	jra .L1202
.L1077:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1079
	move.w #256,%d0
.L1079:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1214
.L1086:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1215
.L1102:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1216
	lea (36,%a1),%a4
.L1107:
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
	btst #0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1108
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1108:
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
.L1111:
	btst #0,(%a3)
	jeq .L1112
	clr.b (%a3)
	or.w %d3,50(%sp)
.L1112:
	cmp.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1097
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1100
.L1205:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1107
.L1216:
.L1106:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+203
	jne .L1217
.L1110:
	cmp.w %d1,%d7
	jeq .L1111
.L1220:
	lsl.l #4,%d4
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
	jra .L1111
.L1088:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1218
	add.w #-256,%d0
.L1219:
	move.w %d0,24(%a5)
	jra .L1215
.L1218:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1219
.L1217:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1111
	jra .L1220
.L1210:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1211:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1065:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1208:
	pea g_anon_873b43bfa52d46524bd480a9ba741be7_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1195:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1129:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1222:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1223
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1221
	btst #0,184(%a0)
	jeq .L1229
.L1224:
.L1221:
	move.l (%sp)+,%d2
	rts
.L1229:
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
.L1223:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1231:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1232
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
	jeq .L1233
	moveq #0,%d1
.L1234:
	cmp.l %a0,%d0
	jls .L1238
	addq.l #1,%d1
	moveq #0,%d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1234
.L1233:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1239
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1248
	moveq #0,%d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1239
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1232:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1248:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1239:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1238:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5count:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
.L1250:
	moveq #9,%d0
	cmp.l 88(%a2),%d0
	jcc .L1251
	move.l 84(%a2),%a0
	move.b 9(%a0),%d0
	jne .L1265
	sub.l %a2,%a2
	sub.l %a3,%a3
.L1252:
	move.l %a3,%d0
	move.l %a2,%d1
	movem.l (%sp)+,#3084
	rts
.L1265:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L1266
	lea (424,%a2),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	sub.l %a3,%a3
	move.l #-425,%d3
	sub.l %a2,%d3
.L1255:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	lea (%a0,%d3.l),%a2
	cmp.l %d1,%a2
	jeq .L1267
.L1256:
	cmp.l %a0,%d2
	jne .L1255
.L1268:
	sub.l %a2,%a2
.L1257:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jeq .L1252
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jne .L1257
	jra .L1252
.L1267:
	cmp.b #1,-64(%a0)
	seq %d1
	ext.w %d1
	sub.w %d1,%a3
	cmp.l %a0,%d2
	jne .L1255
	jra .L1268
.L1251:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1266:
	pea g_anon_feec2ae1b0add13e32a881d720988751_3_llvm_8271731016501431588
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5count
	.section	.text.f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find, @function
f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find:
	subq.l #8,%sp
	movem.l #14368,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a2
	move.b 43(%sp),%d2
	move.b 47(%sp),%d4
.L1270:
	move.b (%a0),%d0
	jeq .L1276
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	moveq #0,%d0
.L1272:
	cmp.l %a2,%d1
	jhi .L1274
	cmp.l %d0,%d3
	jeq .L1274
	cmp.b (%a0),%d2
	jeq .L1280
.L1275:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1272
.L1276:
	clr.w %d0
.L1271:
	move.l 28(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1052
	addq.l #8,%sp
	rts
.L1280:
	cmp.b 1(%a0),%d4
	jne .L1275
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
.L1274:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person:
	lea (-36,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 80(%sp),%a0
	move.l 84(%sp),%d1
.L1282:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1283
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
	jhi .L1323
	cmp.l %d1,%d3
	jls .L1283
	cmp.w #0,%a5
	jeq .L1281
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a1),%d2
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1324
	cmp.w #16,%d3
	jhi .L1325
.L1290:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1326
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
	jle .L1292
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w 46(%sp),%d7
	jle .L1292
	move.l 76(%sp),%a1
	move.l 3608(%a1),%a0
	moveq #39,%d6
	cmp.l %a0,%d6
	jcs .L1292
	move.b 4(%a5),%d7
	move.w %d7,%a1
	cmp.b #30,%d7
	jls .L1293
	move.w #30,%a1
.L1293:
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
.L1292:
	tst.b (%a5)
	jne .L1327
.L1288:
.L1281:
	movem.l (%sp)+,#11516
	lea (36,%sp),%sp
	rts
.L1325:
	moveq #16,%d3
	jra .L1290
.L1324:
	moveq #8,%d3
	jra .L1290
.L1327:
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
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jeq .L1328
.L1295:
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
.L1298:
	move.w %a0,%d1
	cmp.b #1,%d1
	jeq .L1329
.L1299:
	moveq #0,%d1
	move.w 10(%a2),%d1
	move.w #16,%a2
.L1300:
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %a2,%d6
	lsr.l %d6,%d0
	move.b 60(%sp),%d1
	jne .L1301
	moveq #1,%d1
.L1301:
	tst.b 38(%sp)
	jne .L1302
	and.l #255,%d1
	subq.l #1,%d1
	cmp.l %d1,%d0
	jcc .L1304
	move.l %d0,%d1
.L1304:
	move.l %d2,%d0
	subq.l #6,%d0
	moveq #1,%d7
	cmp.l %d0,%d7
	jcc .L1308
	moveq #0,%d0
	move.b 6(%a5),%d0
	lsl.l #8,%d0
	or.b 7(%a5),%d0
	add.l 48(%sp),%d0
	add.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L1306
	move.b (%a5,%d1.l),%d1
	and.l #255,%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1308
	moveq #0,%d0
	move.b 8(%a5),%d0
	lsl.l #8,%d0
	or.b 9(%a5),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1310
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d7
	cmp.l %d1,%d7
	jcc .L1310
	moveq #15,%d1
	cmp.l %d2,%d1
	jcc .L1330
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
	jhi .L1331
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
	jhi .L1314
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
	jhi .L1314
	move.b 5(%a0),%d0
	ext.w %d0
	move.b 4(%a0),%d7
	ext.w %d7
	move.w %d7,%a0
	clr.w %d6
	move.b 38(%sp),%d6
	move.w %d6,38(%sp)
	cmp.b #2,54(%sp)
	jeq .L1332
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
	jhi .L1318
.L1334:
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
	jls .L1316
	move.w #2,%a1
.L1316:
	move.w %d4,%d5
	and.w #-16,%d5
	cmp.w 52(%sp),%d5
	jge .L1281
	move.w %d4,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %d5,%a1
	move.w %a1,%d5
	lsl.w #4,%d5
	cmp.w 46(%sp),%d5
	jle .L1281
	move.l 76(%sp),%a3
	move.l 3608(%a3),%d5
	moveq #39,%d6
	cmp.l %d5,%d6
	jcs .L1281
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
.L1329:
	move.l (%a2),%d1
	lsr.l #4,%d1
	move.w #20,%a2
	jra .L1300
.L1328:
	moveq #0,%d1
	not.b %d1
	and.l 48(%sp),%d1
	move.l %d1,-(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1295
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1295
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1295
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1333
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
	jne .L1299
	jra .L1329
.L1332:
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
	jls .L1334
.L1318:
	move.w 38(%sp),%a1
	move.w %d2,60(%sp)
	jra .L1316
.L1302:
	and.w #255,%d1
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	move.l %d0,%d1
	swap %d1
	and.l #65535,%d1
	jra .L1304
.L1283:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1333:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1314:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1331:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1326:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1323:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1330:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1310:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1306:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1308:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d2
.L1336:
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1337
	move.b 1(%a2),%d3
	moveq #0,%d4
	move.b %d3,%d4
	muls.w %d3,%d2
	and.l #255,%d2
	mulu.w #13,%d2
	addq.l #4,%d2
	cmp.l %d1,%d2
	jhi .L1355
	sub.l %d2,%d1
	cmp.l %d4,%d1
	jcs .L1341
	mulu.w #13,%d4
	cmp.l %d1,%d4
	jhi .L1341
	tst.l %d0
	jeq .L1342
	tst.b %d3
	jeq .L1356
	move.l 32(%sp),%a0
	move.l %a0,%d4
	add.l %d0,%d4
	sub.l %a1,%a1
.L1345:
	move.b (%a0),%d1
	addq.l #1,%a0
	add.b #-32,%d1
	cmp.b %d3,%d1
	jcc .L1347
	and.l #255,%d1
	add.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1345
.L1358:
	cmp.w #0,%a1
	jeq .L1357
	move.l %a1,%d0
	subq.l #1,%d0
.L1342:
	movem.l (%sp)+,#1052
	rts
.L1347:
	move.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1345
	jra .L1358
.L1357:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1342
.L1356:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1341:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1355:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1337:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board:
	lea (-112,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 160(%sp),%d7
	move.l 164(%sp),%a5
	move.b 171(%sp),62(%sp)
.L1360:
	move.b 175(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1546
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1547
	cmp.l %d6,%d1
	jne .L1548
	move.l %d7,%a0
	cmp.b #1,264(%a0)
	seq %d0
	neg.b %d0
	move.w %d0,%a3
.L1361:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.l %d7,%a1
	move.b %d0,265(%a1)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a4
	jsr (%a4)
	move.w %a3,%d0
	move.l %d7,%a0
	cmp.b 264(%a0),%d0
	jeq .L1362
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
	jeq .L1365
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1364:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a6,%d2
	cmp.l %a2,%d3
	jne .L1364
.L1365:
	move.w %a3,%d0
	move.l %d7,%a0
	move.b %d0,264(%a0)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a0)
	jsr memset
	lea (12,%sp),%sp
.L1362:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
.L1366:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1366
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
	jeq .L1367
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1368
	subq.l #1,%d6
	jeq .L1369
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
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	cmp.w #0,%a3
	jne .L1704
	move.l #-2147483648,%d0
.L1370:
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jeq .L1379
.L1378:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1378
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
	jls .L1705
.L1379:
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
	jne .L1386
.L1729:
	cmp.w #0,%a6
	jeq .L1387
	clr.b %d3
.L1388:
	move.l %a3,%a0
	lea (%a6,%a3.l),%a1
	move.l %a6,%d6
.L1390:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1390
.L1389:
	tst.b %d3
	jeq .L1552
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jeq .L1396
.L1395:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1395
.L1738:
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
	jhi .L1396
	move.l %d7,%a1
	move.l %d5,184(%a1)
	tst.b %d3
	jeq .L1706
	move.b #5,106(%sp)
	move.b #1,115(%sp)
.L1397:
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
	jeq .L1433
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
.L1431:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1559
	move.w #778,%d0
.L1432:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1431
	move.l 116(%sp),%a3
	move.w %a6,%d4
	move.l 120(%sp),%a6
.L1433:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L1428
	move.w %d1,%d3
.L1428:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #25,%d0
	jle .L1429
	move.w #26,%a3
.L1429:
	tst.w %d3
	jle .L1396
	cmp.w #14,%d0
	jle .L1396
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
	jeq .L1396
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
.L1434:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1560
	move.w #2826,%d0
.L1435:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1434
	move.l 90(%sp),%a5
	move.l 86(%sp),%d7
.L1396:
	tst.b 50(%sp)
	jeq .L1394
	cmp.b #1,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jne .L1437
	moveq #0,%d0
.L1438:
	tst.b %d6
	jeq .L1562
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jeq .L1445
.L1444:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1444
.L1737:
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
	jhi .L1445
	move.l %d7,%a1
	move.l %d3,188(%a1)
	tst.b %d6
	jeq .L1707
	move.w #5,%a6
	move.b #1,90(%sp)
.L1446:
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
	jeq .L1453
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
.L1451:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1564
	move.w #778,%d0
.L1452:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1451
	move.w %a6,%d4
.L1453:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L1448
	move.w %d1,%d3
.L1448:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #40,%d0
	jle .L1449
	move.w #41,%a3
.L1449:
	tst.w %d3
	jle .L1445
	cmp.w #29,%d0
	jle .L1445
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
	jeq .L1445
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
.L1454:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1565
	move.w #2826,%d0
.L1455:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1454
	move.l 86(%sp),%a5
	move.l 54(%sp),%d7
.L1445:
	tst.b 50(%sp)
	jeq .L1443
	cmp.b #2,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jne .L1457
	moveq #0,%d0
.L1458:
	tst.b %d6
	jeq .L1567
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jeq .L1465
.L1464:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1464
.L1739:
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
	jhi .L1465
	move.l %d7,%a1
	move.l %d3,192(%a1)
	tst.b %d6
	jeq .L1708
	move.w #5,%a6
	move.b #1,54(%sp)
.L1466:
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
	jeq .L1473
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
.L1471:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1569
	move.w #778,%d0
.L1472:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1471
	move.w %a6,%d4
.L1473:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L1468
	move.w %d1,%d3
.L1468:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #55,%d0
	jle .L1469
	move.w #56,%a3
.L1469:
	tst.w %d3
	jle .L1465
	cmp.w #44,%d0
	jle .L1465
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
	jeq .L1465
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
.L1474:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1570
	move.w #2826,%d0
.L1475:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1474
	move.l 86(%sp),%a5
	move.l 66(%sp),%d7
.L1465:
	tst.b 50(%sp)
	jeq .L1463
	cmp.b #3,74(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jne .L1477
	moveq #0,%d0
.L1478:
	tst.b %d3
	jeq .L1573
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jeq .L1481
.L1480:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1480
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
	jhi .L1481
	move.l %d7,%a1
	move.l %d4,196(%a1)
	tst.b %d3
	jeq .L1709
	moveq #5,%d2
	move.b #1,46(%sp)
.L1482:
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
	jeq .L1489
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	move.l %d7,%a1
	add.l 12(%a1),%d3
	moveq #0,%d4
.L1487:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1575
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1487
.L1489:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jge .L1484
	move.w %d1,%d3
.L1484:
	move.l %d7,%a0
	move.l 20(%a0),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1485
	moveq #71,%d6
.L1485:
	tst.w %d3
	jle .L1481
	cmp.w #59,%d0
	jle .L1481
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
	jeq .L1481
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
.L1490:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1576
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1490
.L1481:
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
.L1399:
	cmp.l 58(%sp),%d2
	jcc .L1554
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 114(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a6
	cmp.b #2,62(%sp)
	jeq .L1710
	tst.b %d7
	jeq .L1555
	move.l #768,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1400:
	cmp.l (%a3),%d3
	jne .L1409
.L1426:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1399
.L1368:
	jsr (%a4)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (112,%sp),%sp
	rts
.L1546:
	moveq #0,%d6
	move.w #1,%a3
	jra .L1361
.L1367:
	move.l 2(%a5),46(%sp)
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1711
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1712
.L1550:
	move.l #-2147483648,%d1
.L1375:
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
.L1525:
	lea (%a3,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1528
.L1540:
	cmp.l 50(%sp),%d6
	jeq .L1368
	move.l %d6,%d3
	addq.l #1,%d3
	lea (11,%a6),%a6
	cmp.l 58(%sp),%d3
	seq %d2
	neg.b %d2
	and.b 54(%sp),%d2
	move.l %d6,-(%sp)
	pea 36(%a3)
	jsr f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language
	addq.l #8,%sp
	move.l %d0,46(%sp)
	move.l %d1,%d7
	jne .L1713
	moveq #0,%d4
.L1522:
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
	jeq .L1540
	jra .L1528
.L1712:
	move.l 46(%sp),%a0
	lea (%a0,%d3.l),%a1
	move.l %d3,%d1
.L1524:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1524
	bset #31,%d1
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
	jra .L1525
.L1528:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1528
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
	jhi .L1540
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
	jne .L1529
	tst.l %d6
	jeq .L1714
.L1683:
	move.l 40(%a3),%d1
	jeq .L1538
	moveq #2,%d3
	cmp.l %d1,%d3
	jcc .L1542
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
	jhi .L1424
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1424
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1540
.L1369:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 70(%sp),-(%sp)
	moveq #0,%d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1715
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
.L1373:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcc .L1577
.L1716:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),46(%sp)
	move.l -6(%a3),%d7
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d7
	jne .L1493
	tst.b %d0
	jne .L1494
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b 53(%sp)
.L1492:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jne .L1504
.L1505:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jeq .L1368
.L1696:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcs .L1716
.L1577:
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
	jeq .L1505
.L1504:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1504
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
	jhi .L1505
	move.l %d0,(%a1)
	tst.b 53(%sp)
	jeq .L1507
	moveq #5,%d4
.L1507:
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
	jne .L1517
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1724:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L1696
	jra .L1368
.L1493:
	move.l 46(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1495
	tst.b %d0
	jeq .L1717
	cmp.b #3,62(%sp)
	jeq .L1718
	cmp.l 54(%sp),%d1
	jcs .L1510
	moveq #0,%d0
	clr.b 53(%sp)
.L1501:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1503:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1503
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1502:
	moveq #4,%d4
.L1720:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1505
	jra .L1504
.L1494:
	cmp.b #3,62(%sp)
	jeq .L1719
	cmp.l 54(%sp),%d1
	jcs .L1510
	move.l #-1073741824,%d0
	clr.b 53(%sp)
	moveq #4,%d4
	jra .L1720
.L1548:
	moveq #1,%d6
	move.w #2,%a3
	jra .L1361
.L1547:
	move.w #3,%a3
	jra .L1361
.L1711:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1550
	jra .L1712
.L1704:
	move.l %a6,%a0
	lea (%a3,%a6.l),%a1
	move.l %a3,%d0
.L1377:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1377
	bset #31,%d0
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jne .L1378
	jra .L1379
.L1715:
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
	jra .L1373
.L1718:
	cmp.l 74(%sp),%a0
	jeq .L1721
.L1509:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1512
	move.l %d1,%d3
.L1512:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1513:
	cmp.l %d1,%d3
	jeq .L1693
	cmp.l %d1,%d6
	jeq .L1538
	move.l 4(%a1),%d0
	jeq .L1692
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1693
.L1515:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1513
	move.l #536870912,%d0
	move.b #1,53(%sp)
.L1500:
	tst.l %d7
	jne .L1501
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1720
.L1714:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jlt .L1722
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jgt .L1723
.L1536:
	tst.w %d2
	jle .L1540
	cmp.w #3,%d0
	jle .L1540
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
	jeq .L1540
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
.L1544:
	move.l %d5,%d2
	jsr (%a4)
	and.l #6,%d2
	addq.l #1,%d5
	tst.l %d2
	jne .L1590
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1544
	jra .L1540
.L1517:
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
.L1518:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1586
	move.w #778,%d0
.L1519:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1518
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1724
.L1719:
	cmp.l 74(%sp),%a0
	jne .L1509
	move.l #-536870912,%d0
	move.b #1,53(%sp)
	moveq #4,%d4
	jra .L1720
.L1409:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1409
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
	jhi .L1426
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
	jeq .L1410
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
	jne .L1411
.L1420:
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
	jne .L1725
.L1412:
	cmp.l 58(%sp),%d2
	jcc .L1426
	move.l 54(%sp),%a0
	move.l 36(%a0),%d3
	move.l 40(%a0),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1423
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
	jhi .L1424
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1424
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1399
	jra .L1368
.L1725:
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
.L1421:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1558
.L1726:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jeq .L1412
.L1697:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jeq .L1726
.L1558:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jne .L1697
	jra .L1412
.L1411:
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
.L1418:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1557
.L1727:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1420
.L1698:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1727
.L1557:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1698
	jra .L1420
.L1529:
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
.L1532:
	move.l %d4,%d5
	addq.l #1,%d4
	jsr (%a4)
	tst.b %d2
	jeq .L1588
	and.l #7,%d5
	tst.l %d5
	jne .L1588
	move.w #1018,%d0
.L1533:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	cmp.l %a5,%d4
	jne .L1532
	move.l 66(%sp),%d7
	tst.l %d6
	jne .L1683
	jra .L1714
.L1705:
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
	jne .L1381
.L1385:
	move.l %a3,-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1728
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1740:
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
	jeq .L1729
.L1386:
	tst.b 74(%sp)
	seq %d3
	neg.b %d3
	cmp.w #0,%a6
	jne .L1388
	moveq #0,%d6
	jra .L1389
.L1554:
	move.l #-2147483648,%d3
	sub.l %a6,%a6
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1426
	jra .L1409
.L1710:
	tst.b %d7
	jeq .L1730
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1405
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1426
	jra .L1409
.L1555:
	move.l #256,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1400
.L1730:
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1731
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1426
	jra .L1409
.L1410:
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
	jeq .L1412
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
.L1416:
	jsr (%a4)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1556
	move.w #778,%d0
.L1417:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a5,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1416
	move.l 106(%sp),%d2
	jra .L1412
.L1556:
	move.w #1018,%d0
	jra .L1417
.L1586:
	move.w #1018,%d0
	jra .L1519
.L1588:
	move.w #778,%d0
	jra .L1533
.L1693:
	moveq #0,%d0
.L1692:
	clr.b 53(%sp)
	jra .L1500
.L1713:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1526:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1522
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1526
	jra .L1522
.L1510:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1514:
	move.l 4(%a0),%d0
	jeq .L1692
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1693
	cmp.l %d1,%d3
	jeq .L1693
	lea (10,%a0),%a0
	cmp.l %d1,%d6
	jeq .L1538
	addq.l #1,%d1
	jra .L1514
.L1456:
	move.l %d2,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1732
.L1463:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jeq .L1571
	clr.b %d3
.L1477:
	move.l 102(%sp),%a0
	lea (%a0,%a5.l),%a1
	move.l %a5,%d0
.L1479:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1478
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1479
	jra .L1478
.L1436:
	move.l %d2,%d3
	moveq #29,%d0
	lsl.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1733
.L1443:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jeq .L1456
	clr.b %d6
.L1457:
	move.l 98(%sp),%a0
	move.l 66(%sp),%a1
	add.l %a0,%a1
	move.l 66(%sp),%d0
.L1459:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1458
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1459
	jra .L1458
.L1387:
	bset #31,%d5
	move.l %d7,%a1
	cmp.l 184(%a1),%d5
	jne .L1734
.L1394:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jeq .L1436
	clr.b %d6
.L1437:
	move.l 94(%sp),%a0
	move.l 54(%sp),%a1
	add.l %a0,%a1
	move.l 54(%sp),%d0
.L1439:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1438
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1439
	jra .L1438
.L1717:
	move.l %a1,%a0
	add.l %d7,%a1
	move.l %d7,%d0
.L1497:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1497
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
	jeq .L1505
	jra .L1504
.L1405:
	or.w #768,%d3
.L1407:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1735:
	cmp.l (%a3),%d3
	jeq .L1426
	jra .L1409
.L1731:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1735
.L1495:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1498:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1498
	move.b 53(%sp),%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1736
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1720
.L1573:
	moveq #0,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jne .L1480
	jra .L1481
.L1567:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1464
	jra .L1465
.L1571:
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
	jne .L1480
	jra .L1481
.L1562:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1444
	jra .L1445
.L1552:
	moveq #0,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jne .L1395
	jra .L1396
.L1723:
	moveq #15,%d5
	jra .L1536
.L1722:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jle .L1536
	jra .L1723
.L1721:
	move.l #536870912,%d0
	move.b #1,53(%sp)
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
	jra .L1503
.L1706:
	addq.b #1,%d2
	move.b %d2,106(%sp)
	move.b #4,115(%sp)
	jra .L1397
.L1709:
	addq.b #1,%d2
	move.b #4,46(%sp)
	jra .L1482
.L1708:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,54(%sp)
	jra .L1466
.L1707:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,90(%sp)
	jra .L1446
.L1733:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1444
	jra .L1737
.L1734:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1395
	jra .L1738
.L1732:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1464
	jra .L1739
.L1736:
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
	jeq .L1505
	jra .L1504
.L1728:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1740
.L1381:
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1384:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1385
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1384
	jra .L1385
.L1559:
	move.w #1018,%d0
	jra .L1432
.L1564:
	move.w #1018,%d0
	jra .L1452
.L1569:
	move.w #1018,%d0
	jra .L1472
.L1575:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1487
	jra .L1489
.L1576:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1490
	jra .L1481
.L1560:
	move.w #3066,%d0
	jra .L1435
.L1565:
	move.w #3066,%d0
	jra .L1455
.L1570:
	move.w #3066,%d0
	jra .L1475
.L1590:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1544
	jra .L1540
.L1424:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1423:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1542:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1538:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1742:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1743
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	move.w #0,(%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1743
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1743
	lea 8(%a3,%d0.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1743
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1743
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
	jcc .L1743
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1743
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1743
	lea 28(%a3,%d0.l),%a5
	move.w %d1,(%a5)
	lea (17,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1743
	lea 32(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (19,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1743
	lea 36(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (21,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1743
	lea 40(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (23,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1743
	lea 44(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (25,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1743
	lea 48(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (27,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1743
	lea 52(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (29,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1743
	lea 56(%a3,%d0.l),%a0
	move.w %a1,(%a0)
	lea (31,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1743
	lea 60(%a3,%d0.l),%a0
	move.w #20992,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1743:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_Cs8DWOdZIJEbT_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_Cs8DWOdZIJEbT_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_Cs8DWOdZIJEbT_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0,%a0
.L1751:
.L1752:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1752
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1755
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1755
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
	lea f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1755
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1755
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
.L1755:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_Cs8DWOdZIJEbT_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_Cs8DWOdZIJEbT_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCscG0JBnaBJ0q_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCscG0JBnaBJ0q_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCscG0JBnaBJ0q_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1760:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1761
	move.b 2(%a1),%d0
	jeq .L1759
	moveq #0,%d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	moveq #0,%d0
.L1764:
	cmp.l %a3,%a0
	jhi .L1786
	jeq .L1766
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1768
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1766
	cmp.b #63,%d1
	jhi .L1771
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1771
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1768
	cmp.b %d3,%d1
	jeq .L1768
.L1771:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1764
	clr.b %d0
.L1762:
.L1759:
	movem.l (%sp)+,#7180
	rts
.L1768:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1759
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1766:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1786:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1761:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCscG0JBnaBJ0q_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCscG0JBnaBJ0q_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask:
	lea (-12,%sp),%sp
	movem.l #15398,-(%sp)
	move.l 44(%sp),%a2
.L1788:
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
	jcc .L1789
	move.l %d1,%a5
.L1789:
	move.l %a5,46(%a2)
	move.l %a5,%d5
	moveq #9,%d0
	lsl.l %d0,%d5
	move.l %d2,%d0
	cmp.l %d2,%d5
	jcc .L1790
	move.l %d5,%d0
.L1790:
	move.l %d0,54(%a2)
	sub.l %d0,%d2
	move.l %d2,50(%a2)
	cmp.w #0,%a5
	jeq .L1791
	move.l 58(%a2),%d1
	moveq #1,%d0
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d1,%d2
	jcs .L1792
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
	jne .L1805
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
.L1791:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1805:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1797
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	move.l 32(%sp),%d2
	move.l %d5,%d3
	jsr -42(%a6)
	cmp.l %d5,%d0
	jeq .L1806
.L1797:
	moveq #3,%d0
.L1796:
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
.L1807:
	add.l %a5,%d4
	move.l %d4,42(%a2)
	movem.l (%sp)+,#25660
	lea (12,%sp),%sp
	rts
.L1806:
	st %d0
	move.l 48(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1807
.L1792:
	pea g_anon_b134764aafe064465c6579578ae6381b_2
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask, .-f__RNvMs0_NtCsdOJKnJE3oxg_10amiga_bare5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCscG0JBnaBJ0q_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCscG0JBnaBJ0q_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCscG0JBnaBJ0q_10amiga_game:
	lea (-56,%sp),%sp
	movem.l #14374,-(%sp)
	move.l 84(%sp),%a5
.L1809:
	cmp.w #2,(%a5)
	jeq .L1838
	lea (86,%a5),%a2
	move.l %a2,38(%sp)
	move.l 66(%a5),30(%sp)
	move.l 62(%a5),%d3
	move.l 30(%sp),%d2
	sub.l %d3,%d2
	move.l 46(%a5),%d4
	seq %d0
	neg.b %d0
	move.b %d0,34(%sp)
	cmp.l #511,%d2
	jhi .L1811
	tst.b %d0
	jne .L1811
	move.b 70(%a5),%d1
	and.b #1,%d1
	cmp.l 30(%sp),%d3
	sne %d0
	ext.w %d0
	ext.l %d0
	and.l %d1,%d0
	btst #0,%d0
	jne .L1811
	move.b 28(%a5),%d1
	tst.b 99(%sp)
	jne .L1817
	cmp.b #-2,%d1
	jeq .L1865
	move.l 58(%a5),26(%sp)
	moveq #1,%d0
	cmp.l 26(%sp),%d0
	jcs .L1821
	move.l 26(%sp),%d0
	eor.w #1,%d0
	move.l %d0,46(%sp)
	move.w 48(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),58(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
.L1823:
	cmp.b #-1,%d1
	jeq .L1825
	move.l 88(%sp),%a2
	move.l 2(%a2),34(%sp)
	move.l 6(%a2),42(%sp)
.L1826:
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
.L1827:
	move.l %d4,-(%sp)
	move.l 54(%sp),-(%sp)
	move.l 62(%sp),-(%sp)
	move.l 54(%sp),-(%sp)
	move.l 50(%sp),-(%sp)
	lea (84,%sp),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read
	move.b 84(%sp),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L1861
	subq.l #1,%a6
	cmp.w #0,%a6
	jne .L1827
	tst.b %d0
	jeq .L1828
	move.w #768,%d2
	move.l 46(%a5),%d4
.L1829:
	tst.l %d4
	jeq .L1835
	cmp.b #-2,28(%a5)
	jeq .L1866
.L1835:
	move.w #2,(%a5)
.L1808:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1811:
	move.l 58(%a5),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L1813
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),%d0
	add.l %d3,%d0
	move.l %d0,30(%sp)
	move.l %d2,%a6
	cmp.l 92(%sp),%d2
	jhi .L1867
	move.l 30(%a5),%a0
	move.l 34(%a5),%a1
	cmp.l 92(%sp),%d2
	sls %d1
	neg.b %d1
	move.b 34(%sp),%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jeq .L1868
.L1815:
	move.l 38(%a5),%d0
	lea (%a6,%d0.l),%a2
	move.l %a2,26(%sp)
	cmp.l %d0,%a2
	jcs .L1839
	cmp.l %a1,%a2
	jls .L1869
.L1839:
	move.w #768,%d2
	jra .L1829
.L1867:
	move.l 92(%sp),%a6
	move.l 30(%a5),%a0
	move.l 34(%a5),%a1
	cmp.l 92(%sp),%d2
	sls %d1
	neg.b %d1
	move.b 34(%sp),%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jne .L1815
	jra .L1868
.L1838:
	move.w #-255,%d2
.L1810:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1868:
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l %a1,-(%sp)
	move.l %a0,-(%sp)
	move.l %a6,-(%sp)
	move.l 46(%sp),-(%sp)
	move.l %a5,-(%sp)
	lea (98,%sp),%a0
	jsr f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	btst #0,75(%sp)
	jne .L1832
	move.l 46(%a5),%d4
	move.w #768,%d2
	jra .L1829
.L1869:
	move.l %a6,-(%sp)
	move.l 34(%sp),-(%sp)
	pea (%a0,%d0.l)
	jsr memcpy
	move.l 38(%sp),38(%a5)
	lea (12,%sp),%sp
.L1833:
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jne .L1870
.L1830:
	move.w #-256,%d2
.L1871:
	move.w %d2,%d0
	movem.l (%sp)+,#25628
	lea (56,%sp),%sp
	rts
.L1870:
	move.l 46(%a5),%d4
	move.w #-255,%d2
	jra .L1829
.L1866:
	move.l 88(%sp),-(%sp)
	lea (66,%sp),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	addq.l #4,%sp
	move.w #2,(%a5)
	jra .L1808
.L1861:
	move.l %d3,%d0
	move.l %d2,%d3
	move.l %d0,%d2
.L1825:
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 30(%sp),%d4
	move.w 28(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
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
.L1872:
	move.w #-256,%d2
	jra .L1871
.L1832:
	move.l 76(%sp),%a6
	move.l 62(%a5),%d3
	add.l %a6,%d3
	move.l %d3,62(%a5)
	tst.b %d2
	jeq .L1830
	jra .L1870
.L1817:
	move.l 58(%a5),26(%sp)
	moveq #1,%d0
	sub.l 26(%sp),%d0
	move.l %d0,46(%sp)
	moveq #1,%d0
	cmp.l 26(%sp),%d0
	jcs .L1821
	move.w 48(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),58(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	cmp.b #-2,%d1
	jne .L1823
	move.l 88(%sp),%a0
	move.l 2(%a0),34(%sp)
	jne .L1824
.L1873:
	move.l 6(%a0),42(%sp)
	moveq #4,%d0
	move.l %d0,66(%sp)
	lea (66,%sp),%a0
	move.l 42(%sp),%a1
	move.l 66(%sp),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L1826
	move.l %d3,%d4
	add.l #512,%d4
	sub.l 30(%sp),%d4
	move.w 28(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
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
	jra .L1872
.L1824:
	move.l 88(%sp),%a0
	move.b (%a0),%d1
	jra .L1823
.L1865:
	move.l 88(%sp),%a0
	tst.l 2(%a0)
	jne .L1820
	move.l 88(%sp),%a0
	move.l 6(%a0),%a1
	moveq #4,%d1
	move.l %d1,70(%sp)
	lea (70,%sp),%a0
	move.l 70(%sp),%a0
	move.l (%a0),%a6
	jsr -468(%a6)
	tst.l %d0
	jeq .L1830
.L1820:
	move.l 58(%a5),26(%sp)
	moveq #1,%d0
	sub.l 26(%sp),%d0
	move.l %d0,46(%sp)
	moveq #1,%d1
	cmp.l 26(%sp),%d1
	jcs .L1821
	move.w 48(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a2
	move.l (%a2,%d0.l),58(%sp)
	clr.l 46(%a5)
	move.b #-2,28(%a5)
	move.l 88(%sp),%a0
	move.l 2(%a0),34(%sp)
	jne .L1824
	jra .L1873
.L1828:
	clr.w %d2
	move.b 25(%a5),%d2
	or.w #512,%d2
	move.l 46(%a5),%d4
	jra .L1829
.L1813:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1821:
	pea g_anon_b134764aafe064465c6579578ae6381b_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCscG0JBnaBJ0q_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCscG0JBnaBJ0q_10amiga_game
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1875:
	moveq #0,%d0
	move.b 27(%sp),%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCscG0JBnaBJ0q_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jeq .L1885
	move.b %d0,7(%sp)
.L1879:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1877:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1885:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1881
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1880
	add.l %d0,%a0
	move.b #1,361(%a0)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1877
.L1881:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1880:
	pea g_anon_feec2ae1b0add13e32a881d720988751_8_llvm_8271731016501431588
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588
	.section	.text.f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game, @function
f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game:
	lea (-12,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 28(%sp),%a2
.L1887:
	moveq #3,%d0
	cmp.l 32(%sp),%d0
	jcc .L1888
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
	jeq .L1902
.L1897:
	move.l 24(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (12,%sp),%sp
	rts
.L1892:
.L1902:
	move.l 32(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1903
.L1890:
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L1897
	moveq #11,%d0
	cmp.l 32(%sp),%d0
	jcc .L1904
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
	jne .L1897
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.l %d0,12(%sp)
	move.w #32,%a0
	add.l %d0,%a0
	cmp.l 32(%sp),%a0
	jhi .L1897
	tst.l 12(%sp)
	jeq .L1898
	lea (32,%a2),%a1
	move.l %a1,8(%sp)
	move.l 12(%sp),%d2
	add.l %a1,%d2
	move.l %d2,16(%sp)
	move.l #-2128831035,%d0
.L1896:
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
	jne .L1896
.L1895:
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
	jne .L1897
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
.L1898:
	move.l #-2128831035,%d0
	jra .L1895
.L1904:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1888:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1903:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game, .-f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588:
	link.w %a5,#-24
	move.l 24(%a5),%d1
.L1906:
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
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	lea (-14,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read
	move.b -14(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #3,%d0
	jeq .L1907
	cmp.b #-1,%d0
	jne .L1908
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -18(%a5),-(%sp)
	move.l -22(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game
	move.l -8(%a5),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L1909
	move.l -12(%a5),%d1
.L1909:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	unlk %a5
	rts
.L1910:
.L1908:
	move.l 8(%a5),%a0
	move.b %d0,2(%a0)
	move.b -13(%a5),3(%a0)
	move.w #2,(%a0)
	unlk %a5
	rts
.L1907:
	move.l 8(%a5),%a0
	clr.w (%a0)
	unlk %a5
	rts
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L1915:
	tst.l 16(%a5)
	jne .L1916
	tst.l 20(%a5)
	jeq .L1916
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0)
	addq.l #4,%sp
.L1916:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (20,%sp),%sp
	cmp.l #65535,%d0
	jhi .L1923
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
.L1920:
.L1938:
	clr.l -(%sp)
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	move.w -6(%a5),-18(%a5)
	lea (20,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L1939
	move.w -4(%a5),%d0
.L1923:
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
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	move.w -12(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L1940
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L1925
	tst.b %d1
	jeq .L1935
	cmp.l -16(%a5),%a0
	jhi .L1929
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
.L1925:
	tst.b %d1
	jne .L1929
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
.L1929:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L1941
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game:
	link.w %a5,#-36
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L1944:
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	move.w -22(%a5),%d2
	move.b -20(%a5),-34(%a5)
	move.b -19(%a5),-33(%a5)
	lea (16,%sp),%sp
	cmp.w #2,%d2
	jeq .L1981
	btst #0,%d2
	jeq .L1982
	move.b -34(%a5),%d0
	or.b -33(%a5),%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L1954
.L1958:
	cmp.w #1,%d2
	seq %d2
	neg.b %d2
	tst.l 16(%a5)
	jne .L1959
	tst.l 20(%a5)
	jeq .L1959
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L1959:
	tst.b %d2
	jne .L1983
.L1953:
	moveq #0,%d0
.L1951:
	move.l %d0,2(%a2)
	move.l -32(%a5),6(%a2)
	clr.b %d0
.L1961:
	move.b %d0,(%a2)
	move.l -44(%a5),%d2
	move.l -40(%a5),%a2
	unlk %a5
	rts
.L1982:
	tst.l 16(%a5)
	jne .L1953
	tst.l 20(%a5)
	jeq .L1953
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	moveq #0,%d0
	jra .L1951
.L1983:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCs6nRK4HFfLfd_17amiga_bare_format4disk4openNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L1962
	move.l -4(%a5),-32(%a5)
	move.l %d0,2(%a2)
	move.l -32(%a5),6(%a2)
	clr.b %d0
	jra .L1961
.L1981:
	tst.l 16(%a5)
	jne .L1946
	tst.l 20(%a5)
	jeq .L1946
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L1946:
	cmp.b #-1,-34(%a5)
	jeq .L1984
.L1948:
	move.b -34(%a5),1(%a2)
	move.b -33(%a5),2(%a2)
	moveq #1,%d0
.L1985:
	move.b %d0,(%a2)
	move.l -44(%a5),%d2
	move.l -40(%a5),%a2
	unlk %a5
	rts
.L1954:
	clr.l -(%sp)
	move.l 20(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	lea (20,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L1958
	move.b -26(%a5),-34(%a5)
	move.b -25(%a5),-33(%a5)
	tst.l 16(%a5)
	jne .L1948
	tst.l 20(%a5)
	jeq .L1948
	move.l 20(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	move.b -34(%a5),1(%a2)
	move.b -33(%a5),2(%a2)
	moveq #1,%d0
	jra .L1985
.L1984:
	move.b -33(%a5),%d2
	and.b #1,%d2
	jeq .L1953
	jra .L1983
.L1962:
	clr.l -32(%a5)
	move.l %d0,2(%a2)
	move.l -32(%a5),6(%a2)
	clr.b %d0
	jra .L1961
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L1987:
	move.w 18(%sp),%d1
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jeq .L1989
.L1992:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1998:
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jne .L1992
.L1989:
	add.l 12(%sp),%d1
	move.l %d1,%a0
	move.l 900(%a0),%a1
	cmp.l 20(%sp),%a1
	jeq .L1993
	cmp.w #0,%a1
	sne %d2
	neg.b %d2
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1990:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b %d2,%d0
	jne .L1998
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d3
	cmp.l %d1,%d3
	jne .L1990
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1993:
	moveq #1,%d0
.L1988:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred:
	subq.l #4,%sp
	movem.l #14384,-(%sp)
	move.l 32(%sp),%d4
.L2000:
	move.w %d4,%d0
	muls.w #110,%d0
	move.l 28(%sp),%a0
	add.l %d0,%a0
	move.l 896(%a0),20(%sp)
	move.l 28(%sp),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,%a3
.L2001:
	cmp.l %d2,%d4
	jeq .L2004
	tst.l (%a2)
	jne .L2012
.L2004:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2001
.L2013:
	clr.b %d3
.L2003:
.L1999:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L2012:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L2004
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1999
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2001
	jra .L2013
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
.L2015:
	move.w %d4,%d0
	muls.w #110,%d0
	lea (%a3,%d0.l),%a0
	move.l 896(%a0),%d5
	move.b 2250(%a3),%d0
	cmp.b #8,%d0
	jhi .L2016
	tst.b %d0
	jeq .L2017
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2019:
	cmp.b 12(%a0),%d3
	jeq .L2020
.L2021:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L2019
.L2017:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	moveq #0,%d2
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,%a5
.L2023:
	cmp.l %d2,%d4
	jeq .L2025
	tst.l (%a2)
	jeq .L2025
	cmp.b #1,12(%a2)
	jeq .L2026
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L2025
.L2026:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2025
	cmp.b 35(%sp),%d3
	jeq .L2046
.L2027:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L2014
.L2025:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2023
	clr.b %d0
.L2014:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2020:
	cmp.l 4(%a0),%d5
	jeq .L2021
	moveq #1,%d0
.L2022:
.L2047:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L2046:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L2027
	cmp.b #7,%d0
	jeq .L2027
	moveq #1,%d0
	jra .L2047
.L2016:
	pea g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready:
	subq.l #8,%sp
	move.l %a2,-(%sp)
.L2049:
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
	move.w .L2052(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&10
.L2052:
	.word .L2080-.L2052
	.word .L2060-.L2052
	.word .L2059-.L2052
	.word .L2058-.L2052
	.word .L2057-.L2052
	.word .L2056-.L2052
	.word .L2078-.L2052
	.word .L2054-.L2052
	.word .L2053-.L2052
	.word .L2051-.L2052
.L2072:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L2054:
	cmp.w #0,%a1
	sne %d0
	neg.b %d0
	move.b %d0,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L2068:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b 8(%sp),%d0
	move.b %d0,7(%sp)
	jne .L2094
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L2068
.L2080:
	moveq #1,%d0
.L2061:
.L2048:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2078:
	clr.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2053:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2056:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2051:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l 24(%sp),-(%sp)
	move.l 24(%sp),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2060:
	cmp.w #0,%a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2059:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L2095
	tst.b %d0
	jeq .L2080
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L2067:
	cmp.l (%a0),%a1
	jeq .L2078
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L2067
	moveq #1,%d0
	jra .L2048
.L2058:
	move.l 8(%sp),%a0
	cmp.w #2,(%a0)
	jeq .L2080
	move.l 8(%sp),%a0
	cmp.l 20(%a0),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2057:
	move.l 8(%sp),%a2
	cmp.b #2,59(%a2)
	jeq .L2080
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
.L2094:
	muls.w #110,%d1
	add.l #800,%d1
	add.l 16(%sp),%d1
	move.l %d1,8(%sp)
	move.l %d1,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2096
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L2072
	jhi .L2073
	cmp.b #2,%d1
	jeq .L2048
.L2070:
	move.b 7(%sp),%d0
.L2097:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2073:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L2070
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L2096:
	clr.b 7(%sp)
	move.b 7(%sp),%d0
	jra .L2097
.L2095:
	pea g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action:
	subq.l #4,%sp
	movem.l #8244,-(%sp)
	move.l 24(%sp),%a5
.L2099:
	lea (800,%a5),%a3
	move.w 30(%sp),%d0
	muls.w #110,%d0
	move.l 96(%a3,%d0.l),%d1
	lea (896,%a5),%a2
	move.l %a2,%a0
	moveq #0,%d2
.L2100:
	move.l (%a0),%d0
	jeq .L2101
	cmp.l %d1,%d0
	jeq .L2101
	cmp.b #1,12(%a0)
	jeq .L2121
.L2101:
	addq.l #1,%d2
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L2100
.L2111:
	moveq #0,%d2
.L2102:
	move.b 2245(%a5),%d0
	cmp.b #7,%d0
	jhi .L2105
	and.l #255,%d0
	muls.w #74,%d0
	lea 16(%a5,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L2113
	move.l 24(%a0),%d0
	cmp.l %d2,%d0
	jeq .L2106
	tst.l %d0
	jeq .L2106
.L2113:
	lea (18,%sp),%a0
.L2106:
	move.w #2,(%a0)
	movem.l (%sp)+,#11268
	addq.l #4,%sp
	rts
.L2121:
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L2111
	muls.w #110,%d2
	move.l 96(%a3,%d2.l),%d2
	jeq .L2102
	sub.l %a3,%a3
.L2104:
	cmp.l 28(%sp),%a3
	jeq .L2108
	cmp.l (%a2),%d2
	jeq .L2109
.L2108:
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2104
	jra .L2102
.L2109:
	move.l %a3,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L2104
	jra .L2102
.L2105:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_32
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
.L2123:
	moveq #23,%d0
	cmp.l %a1,%d0
	jcc .L2129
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
	jhi .L2126
	sub.l %d0,%a1
	moveq #3,%d1
	cmp.l %a1,%d1
	jcc .L2126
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
.L2129:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2126:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a1
	move.l 12(%sp),%a0
.L2131:
	moveq #17,%d0
	cmp.l 16(%sp),%d0
	jcc .L2137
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
	jhi .L2134
	move.l 16(%sp),%d2
	sub.l %d0,%d2
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L2134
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
.L2137:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2134:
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
.L2139:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2140
	move.b 1(%a5),%d3
	jne .L2150
	clr.b %d0
.L2141:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2150:
	moveq #0,%d6
	move.b %d3,%d6
	moveq #0,%d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb,%a2
.L2143:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2145
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2143
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2145:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2140:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2152:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2153
	move.b 501(%a0),%d3
	moveq #0,%d0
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
	jeq .L2160
	move.b -8(%a5),%d0
.L2156:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2153:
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
.L2160:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2156
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2162:
	moveq #0,%d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2163
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2164:
	cmp.l %d0,%a1
	jeq .L2175
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2176
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2169
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2169
	cmp.b %d2,%d4
	jeq .L2177
.L2170:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2164
.L2163:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2177:
	moveq #0,%d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2170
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
.L2176:
	clr.w %d0
	clr.w %d1
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2169:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2175:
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
.L2179:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2185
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
	jhi .L2182
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2182
	moveq #0,%d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2185:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2182:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2187:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2188
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2188
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2188:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2193:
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
	jhi .L2194
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2195:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2196
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2197:
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2196:
	move.w %d0,%d1
	lsl.w #4,%d1
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2194:
	lsl.w #4,%d2
	jra .L2195
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.w 18(%sp),6(%sp)
.L2201:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2209
	move.b %d0,%d2
	addq.b #1,%d2
.L2205:
	add.b %d1,%d0
	and.l #31,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 6(%sp),2260(%a1)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L2209:
	cmp.b #31,%d1
	jhi .L2210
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
.L2210:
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
	move.l 52(%sp),%d1
.L2212:
	moveq #27,%d0
	cmp.l %d1,%d0
	jcc .L2218
	moveq #0,%d0
	move.b 26(%a0),%d0
	lsl.l #8,%d0
	or.b 27(%a0),%d0
	moveq #0,%d2
	move.b 59(%sp),%d2
	mulu.w #26,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2215
	sub.l %d0,%d1
	moveq #25,%d2
	cmp.l %d1,%d2
	jcc .L2215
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
.L2218:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2215:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
.L2220:
	moveq #29,%d0
	cmp.l 12(%sp),%d0
	jcc .L2226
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
	jhi .L2223
	move.l 12(%sp),%a1
	sub.l %d1,%a1
	moveq #5,%d2
	cmp.l %a1,%d2
	jcc .L2223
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
.L2226:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2223:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
	move.b 15(%sp),%d0
.L2228:
	cmp.b #7,%d0
	jhi .L2229
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2227
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2227
	cmp.b #3,%d1
	jeq .L2236
.L2231:
.L2227:
	moveq #1,%d0
	rts
.L2236:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
.L2229:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2238:
	move.b 2250(%a2),%d4
	moveq #0,%d2
	move.b %d4,%d2
	jeq .L2239
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard,%a4
.L2242:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	moveq #0,%d0
.L2243:
	cmp.l (%a0),%d1
	jne .L2255
	tst.b %d6
	jne .L2279
.L2255:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2243
.L2256:
	cmp.l %d2,%d3
	jeq .L2239
.L2276:
.L2241:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2242
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2279:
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
	jne .L2276
.L2239:
	moveq #3,%d5
	cmp.l 2328(%a2),%d5
	jcc .L2244
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2237
	and.l #255,%d3
	lea (672,%a2),%a1
	lsl.l #4,%d2
	add.l %a1,%d2
	lea (16,%a2),%a2
	moveq #0,%d0
.L2247:
	tst.b %d4
	jne .L2280
	clr.b %d1
.L2248:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2281
	cmp.w #2,(%a2)
	jeq .L2282
	moveq #1,%d1
.L2253:
	cmp.b 72(%a2),%d1
	jeq .L2254
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2254:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2247
.L2237:
	movem.l (%sp)+,#7420
	rts
.L2280:
	move.l %a1,%a0
.L2249:
	btst #0,14(%a0)
	jeq .L2251
	moveq #0,%d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2283
.L2251:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2249
	clr.b %d1
	jra .L2248
.L2282:
	cmp.b #2,59(%a2)
	jeq .L2253
	move.b 58(%a2),%d1
	jra .L2253
.L2283:
	moveq #2,%d1
	jra .L2248
.L2281:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2244:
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
	move.l 16(%sp),%a0
	move.l 20(%sp),%d1
.L2285:
	cmp.l %d1,%a0
	jls .L2286
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a0,%d2
	jcc .L2286
	move.b (%a1,%d1.l),%d0
	move.b (%a1,%d2.l),%d2
	move.l %d1,%d3
	addq.l #2,%d3
	cmp.l %a0,%d3
	jcc .L2286
	addq.l #3,%d1
	cmp.l %a0,%d1
	jcc .L2286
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
.L2286:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on:
	lea (-36,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 90(%sp),76(%sp)
	move.w 94(%sp),78(%sp)
.L2291:
	move.l 84(%sp),%a0
	move.b 32(%a0),75(%sp)
	move.l 4(%a0),%a6
	jne .L2292
	cmp.w #0,%a6
	jeq .L2320
	move.l 84(%sp),%a0
	move.l (%a0),%a5
.L2304:
	move.l 84(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2306
.L2309:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2305:
.L2292:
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
.L2295:
	move.b 74(%sp),%d4
	addq.b #1,74(%sp)
	cmp.l %a0,%a6
	jls .L2296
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	lea (12,%sp),%sp
	tst.b %d2
	jne .L2321
.L2297:
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2295
.L2322:
.L2303:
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
	jeq .L2304
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2321:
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
.L2299:
	addq.l #1,%d5
	move.l %d6,-(%sp)
	move.l %a6,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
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
	jeq .L2300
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
	jle .L2301
	cmp.l 46(%sp),%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2300:
	addq.l #4,%d6
	cmp.l 54(%sp),%d5
	jne .L2299
	move.l %d7,%a2
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2295
	jra .L2322
.L2301:
	cmp.l 46(%sp),%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2300
.L2306:
	move.l 84(%sp),%a1
	move.l 24(%a1),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,%a3
	lea f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near,%a4
	move.w 76(%sp),%d6
	move.w 78(%sp),%d7
.L2307:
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
	jne .L2323
.L2308:
	addq.l #1,%d2
	addq.l #8,%a2
	cmp.l %d5,%d2
	jeq .L2309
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
	jeq .L2308
.L2323:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2296:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2320:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_16
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest:
	lea (-40,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 92(%sp),%a0
	move.l 104(%sp),%a1
	move.w 98(%sp),56(%sp)
	move.w 102(%sp),58(%sp)
.L2325:
	move.l 28(%a0),46(%sp)
	jeq .L2334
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
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,%a4
	lea __mulsi3,%a2
.L2327:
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
	jsr f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along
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
	jeq .L2328
	cmp.l 68(%sp),%d5
	jeq .L2349
	jls .L2333
.L2328:
	tst.w 44(%sp)
	jeq .L2337
	cmp.l 50(%sp),%d5
	jeq .L2350
	jcc .L2333
.L2337:
	move.l %d5,50(%sp)
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
.L2331:
.L2333:
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2327
.L2351:
	move.l 88(%sp),%a2
	move.l 50(%sp),2(%a2)
	move.l 72(%sp),6(%a2)
	move.w 78(%sp),10(%a2)
	move.w 76(%sp),12(%a2)
.L2326:
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L2349:
	cmp.l 80(%sp),%d6
	jhi .L2328
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2327
	jra .L2351
.L2350:
	cmp.l 72(%sp),%d6
	jcc .L2333
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
	jra .L2333
.L2334:
	clr.w 44(%sp)
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map7nearest
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free:
	lea (-216,%sp),%sp
	movem.l #16190,-(%sp)
	move.w 270(%sp),78(%sp)
	move.w 274(%sp),80(%sp)
	move.w 278(%sp),82(%sp)
	move.w 282(%sp),84(%sp)
.L2353:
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
	jlt .L2421
	move.l 54(%sp),%d1
.L2354:
	tst.l 66(%sp)
	jlt .L2422
	move.l 66(%sp),%d0
.L2355:
	move.l %d1,58(%sp)
	cmp.l %d1,%d0
	jls .L2356
	move.l %d0,58(%sp)
.L2356:
	moveq #3,%d1
	cmp.l 58(%sp),%d1
	jcs .L2357
.L2384:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2357:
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
	jeq .L2398
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2360
	move.w %d5,%d0
.L2360:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,50(%sp)
	cmp.w %d3,%d5
	jle .L2361
	move.w %d5,%d3
.L2361:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,88(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2362
	move.w %d4,%d0
.L2362:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,96(%sp)
	cmp.w %d2,%d4
	jle .L2363
	move.w %d4,%d2
.L2363:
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
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793,%a3
	move.l %d7,%a2
	move.l %a6,%a5
.L2364:
	addq.b #1,86(%sp)
	cmp.l %a0,%a2
	jls .L2365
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
	jne .L2423
.L2366:
	move.l 62(%sp),%a0
	add.l 46(%sp),%a0
	move.b 87(%sp),%d0
	cmp.b 86(%sp),%d0
	jne .L2364
	moveq #32,%d1
	cmp.l 92(%sp),%d1
	jcs .L2389
	moveq #1,%d0
	cmp.l 92(%sp),%d0
	jcc .L2384
.L2359:
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
.L2385:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2386:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2392
.L2358:
.L2390:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2392
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2390
.L2392:
	cmp.l %d3,%d1
	jne .L2385
	move.l 132(%sp),%d3
	moveq #0,%d0
	move.w 94(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a4,%d4
	add.l %d0,%d4
	lea __mulsi3,%a3
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on,%a4
	move.l 66(%sp),%d6
	move.l 58(%sp),%d5
	move.l 264(%sp),%d7
	move.w 78(%sp),%a5
	move.w 80(%sp),%a6
.L2387:
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jgt .L2424
.L2388:
	addq.l #4,%a2
	cmp.l %d4,%a2
	jeq .L2384
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jle .L2388
	jra .L2424
.L2422:
	move.l 74(%sp),%d0
	sub.l %a0,%d0
	jra .L2355
.L2421:
	move.l 70(%sp),%d1
	sub.l %a1,%d1
	jra .L2354
.L2398:
	moveq #2,%d0
	move.l %d0,92(%sp)
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
	jra .L2385
.L2423:
	move.w %d0,%d5
	clr.w %d0
	swap %d0
	move.l %d0,%a6
	move.l 62(%sp),%d6
	moveq #0,%d2
.L2368:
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
	jle .L2370
	move.w %d3,%d0
.L2370:
	move.w %d0,%a0
	cmp.l 50(%sp),%a0
	jlt .L2369
	move.w %d1,%d0
	cmp.w %d1,%d3
	jge .L2371
	move.w %d3,%d0
.L2371:
	move.w %d0,%a0
	cmp.l 88(%sp),%a0
	jgt .L2369
	move.w %d5,%d0
	cmp.w %d5,%d4
	jle .L2372
	move.w %d4,%d0
.L2372:
	move.w %d0,%a0
	cmp.l 96(%sp),%a0
	jlt .L2369
	move.w %d5,%d0
	cmp.w %d5,%d4
	jge .L2373
	move.w %d4,%d0
.L2373:
	move.w %d0,%a0
	cmp.l 124(%sp),%a0
	jgt .L2369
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
	jeq .L2374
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
	jlt .L2425
	move.l 112(%sp),%d1
	sub.l %d0,%d1
	move.l %d1,108(%sp)
	jmi .L2374
	cmp.l 128(%sp),%d1
	jgt .L2374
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
.L2393:
	tst.l %d1
	jlt .L2374
	cmp.l 128(%sp),%d1
	jhi .L2374
	cmp.l #65535,128(%sp)
	jhi .L2426
.L2380:
	moveq #31,%d0
	cmp.l 92(%sp),%d0
	jcs .L2382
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
.L2382:
	addq.l #1,92(%sp)
.L2374:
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
	jsr f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk4near
	lea (24,%sp),%sp
	tst.b %d0
	jne .L2427
.L2369:
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2368
	jra .L2366
.L2427:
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
	jsr f__RNvNtCs6zfc5cxDHcF_9adv_rules4walk5along
	lea (24,%sp),%sp
	moveq #31,%d1
	cmp.l 92(%sp),%d1
	jcs .L2379
	move.w 94(%sp),%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (132,%sp),%a0
	move.l %d0,(%a0,%d1.l)
.L2379:
	addq.l #1,92(%sp)
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2368
	jra .L2366
.L2424:
	add.l %d3,%d2
	move.l %d2,%d2
	jpl .L2428
	addq.l #1,%d2
.L2428:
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
	jne .L2388
.L2389:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2425:
	sub.l 112(%sp),%d0
	move.l %d0,108(%sp)
	move.l 120(%sp),%d0
	sub.l 116(%sp),%d0
	move.l %d0,128(%sp)
	tst.l 108(%sp)
	jlt .L2374
	cmp.l 108(%sp),%d0
	jlt .L2374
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
	jra .L2393
.L2426:
	move.l 128(%sp),%d0
	move.l 108(%sp),%d1
.L2381:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L2381
	move.l %d0,128(%sp)
	move.l %d1,108(%sp)
	jra .L2380
.L2365:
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
	move.l 20(%sp),%a3
	move.l 24(%sp),%a2
.L2430:
	move.l (%a2),(%a3)
	move.w 4(%a2),4(%a3)
	clr.w (%a2)
	move.w (%a3),%d0
	btst #0,%d0
	jne .L2429
	move.b 18(%a2),%d0
	cmp.b #-1,%d0
	jeq .L2444
	move.b 19(%a2),15(%sp)
	moveq #0,%d1
	move.b %d0,%d1
	move.l %d1,10(%sp)
	cmp.b 15(%sp),%d0
	jne .L2445
	st %d0
.L2435:
	move.b %d0,18(%a2)
	move.l 10(%sp),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 28(%sp),%a0
	add.l 8(%a0),%d0
	move.l %d0,-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w %d1,2(%a3)
	move.w %d0,4(%a3)
	move.w #1,(%a3)
.L2437:
.L2431:
.L2429:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2444:
	move.w 6(%a2),%d0
	move.l 8(%a2),%d1
	clr.w 6(%a2)
	btst #0,%d0
	jeq .L2446
	move.w #1,(%a3)
	move.l %d1,2(%a3)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2445:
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
	jcc .L2438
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4spot_llvm_3635832419543966793
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.w %d1,2(%a3)
	move.w %d0,4(%a3)
	move.w #1,(%a3)
	jra .L2429
.L2446:
	move.l 12(%a2),(%a3)
	move.w 16(%a2),4(%a3)
	clr.w 12(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2438:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_14_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new:
	movem.l #15920,-(%sp)
	move.l 32(%sp),%a3
	move.l 36(%sp),%a2
	move.l 40(%sp),%d2
.L2448:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2455
	move.b (%a2),%d3
	add.b 1(%a2),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2455
	tst.b %d3
	jeq .L2454
	clr.b %d1
	move.w #4,%a1
.L2452:
	cmp.l %a1,%d2
	jls .L2453
	addq.b #1,%d1
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea 2(%a1,%a0.l),%a1
	cmp.b %d3,%d1
	jne .L2452
.L2451:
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
.L2454:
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
.L2455:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_12_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2453:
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
.L2459:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2465
	moveq #0,%d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	moveq #0,%d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2462
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2462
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
.L2465:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2462:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
.L2467:
	moveq #0,%d0
	move.b 18(%a5),%d0
	moveq #0,%d1
	move.b 19(%a5),%d1
	tst.b %d0
	jeq .L2468
	cmp.b #2,%d0
	jeq .L2469
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	st %d1
.L2471:
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
.L2469:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -42(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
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
.L2468:
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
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
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers
	.section	.text.f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice, @function
f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 16(%sp),%a2
	move.l 20(%sp),%a0
	move.l 24(%sp),%a1
.L2476:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2484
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
	jhi .L2479
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2479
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
	jhi .L2481
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2481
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
.L2484:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2481:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2479:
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
	move.l 32(%sp),%d2
.L2486:
	moveq #25,%d0
	cmp.l %d2,%d0
	jcc .L2492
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
	jhi .L2489
	sub.l %d0,%d2
	moveq #13,%d1
	cmp.l %d2,%d1
	jcc .L2489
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
.L2492:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2489:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room, .-f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at:
	link.w %a5,#-20
	movem.l #14368,-(%sp)
	move.l 12(%a5),%d2
	move.l 20(%a5),%a2
.L2494:
	moveq #0,%d0
	move.b 19(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -4(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %d2,%d0
	jcc .L2495
	move.l 8(%a5),%a0
	move.b (%a0,%d0.l),%d4
	jeq .L2513
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a0
	sub.l %d0,%a0
	move.l 8(%a5),%a1
	add.l %d0,%a1
	moveq #0,%d1
	clr.l -18(%a5)
	move.w %a2,%a2
.L2500:
	cmp.l %a0,%d1
	jcc .L2499
	moveq #1,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2499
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
	jcc .L2499
	moveq #3,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2499
	cmp.l %d2,%a2
	jle .L2502
	addq.l #1,-18(%a5)
	addq.l #4,%d1
	cmp.l -18(%a5),%d4
	jne .L2500
	add.l %d4,%d4
	move.l %d4,%a2
	lea -2(%a2,%d4.l),%a2
	move.l %a2,%d0
	cmp.l %a0,%a2
	jcc .L2499
	moveq #1,%d1
	or.l %d0,%d1
	cmp.l %a0,%d1
	jcc .L2499
	move.b (%a1,%a2.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2493:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2513:
	move.l #256,%d0
.L2496:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2502:
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l -18(%a5)
	jeq .L2493
	move.l %d1,%d3
	subq.l #4,%d3
	cmp.l %a0,%d3
	jcc .L2499
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a0,%d4
	jcc .L2499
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
	jcc .L2499
	moveq #1,%d4
	or.l %d1,%d4
	cmp.l %a0,%d4
	jcc .L2499
	cmp.l %d2,%d3
	jge .L2493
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
.L2499:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2495:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers:
	link.w %a5,#-48
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-46(%a5)
	move.l 8(%a5),%a0
	move.b 15(%a5),%d1
	move.w 18(%a5),-34(%a5)
	move.w 22(%a5),-30(%a5)
.L2515:
	cmp.b #7,%d1
	jhi .L2526
	and.l #255,%d1
	move.w %d1,%d2
	muls.w #74,%d2
	lea 16(%a0,%d2.l),%a1
	move.l %a1,-42(%a5)
	move.b 70(%a1),-38(%a5)
	move.b -38(%a5),%d2
	cmp.b 2246(%a0),%d2
	jeq .L2532
.L2526:
	clr.w -42(%a5)
.L2516:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2532:
	move.l 2324(%a0),-26(%a5)
	move.l 2328(%a0),-22(%a5)
	move.l %d1,-(%sp)
	move.l -22(%a5),-(%sp)
	move.l -26(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.l -42(%a5),%a2
	move.w 62(%a2),-18(%a5)
	move.w -18(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -22(%a5),-(%sp)
	move.l -26(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,-26(%a5)
	moveq #0,%d0
	move.b -3(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	lea (24,%sp),%sp
	tst.l %d0
	jlt .L2533
	asr.l #4,%d0
	move.l %d0,-38(%a5)
	moveq #0,%d0
	move.b -2(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d0
	jlt .L2534
.L2518:
	asr.l #4,%d0
	move.l -42(%a5),%a2
	move.w 60(%a2),%a1
	move.w -18(%a5),%a0
	move.w -34(%a5),%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2519
	tst.w -34(%a5)
	jlt .L2527
	cmp.w #-2047,-30(%a5)
	jge .L2521
	move.l #-32768,%d1
	sub.l %a0,%d1
	move.l %d1,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	move.l #-32768,-42(%a5)
.L2522:
	move.l %d1,%a1
	add.l %d1,%a1
	cmp.l -38(%a5),%a1
	jgt .L2529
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
.L2536:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2519:
	move.w -34(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-34(%a5)
.L2520:
	cmp.w #-2047,-30(%a5)
	jlt .L2528
.L2535:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
.L2523:
	move.l -42(%a5),%a2
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l -34(%a5),%d1
	sub.l %a1,%d1
	jpl .L2522
	move.l %a1,%d1
	sub.l -34(%a5),%d1
	jra .L2522
.L2534:
	moveq #15,%d2
	add.l %d2,%d0
	jra .L2518
.L2533:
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
	jge .L2518
	jra .L2534
.L2528:
	move.l #-32768,-42(%a5)
	jra .L2523
.L2527:
	move.l #-32768,-34(%a5)
	cmp.w #-2047,-30(%a5)
	jlt .L2528
	jra .L2535
.L2529:
	clr.w -42(%a5)
	move.l -38(%a5),%d1
	asr.l #4,%d1
	asr.l #4,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	jra .L2536
.L2521:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	jra .L2522
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-56
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2538:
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
.L2539:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2605
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2544:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2582
	cmp.b #-1,%d0
	jeq .L2582
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2608
.L2542:
.L2582:
.L2543:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2544
.L2605:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2609
.L2545:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2610
	tst.b %d1
	jeq .L2556
	lea (1744,%a4),%a1
	and.l #255,%d1
	add.l %a1,%d1
	clr.b %d0
.L2554:
	addq.l #1,%a1
	cmp.b #31,%d0
	jhi .L2555
	and.l #255,%d0
	lea (%a3,%d0.l),%a0
	move.b -1(%a1),188(%a0)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2555:
	cmp.l %d1,%a1
	jne .L2554
.L2556:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2611
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2557:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2558:
	cmp.l %a0,%a1
	jeq .L2612
.L2562:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2613
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2562
.L2612:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2614
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2615
	tst.b %d3
	jne .L2616
.L2567:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2581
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
.L2613:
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
	jra .L2558
.L2581:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -96(%a5),#23804
	unlk %a5
	rts
.L2614:
	move.b -41(%a5),%d2
	btst #0,%d2
	jeq .L2617
.L2579:
	move.b #1,-41(%a5)
	jra .L2567
.L2609:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2545
	moveq #0,%d0
	move.b -2(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	add.l %d0,%a1
	lea 72(%a3,%d0.l),%a0
	move.l %d0,%d1
	moveq #64,%d2
	cmp.l %d0,%d2
	jhi .L2618
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
.L2549:
	addq.l #1,%d0
	cmp.l -40(%a5),%a0
	jeq .L2619
	btst #0,(%a2,%d0.l)
	jeq .L2620
	st %d1
.L2560:
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2549
.L2624:
	move.l %d2,%a3
	jra .L2545
.L2608:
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
	jhi .L2621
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
	jra .L2539
.L2617:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2572:
	tst.l (%a2)
	jne .L2622
.L2573:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2572
.L2623:
	clr.b -41(%a5)
	jra .L2567
.L2622:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2579
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2572
	jra .L2623
.L2616:
	lea (2196,%a4),%a2
	moveq #0,%d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2570:
	addq.l #1,%a2
	moveq #0,%d0
	move.b -1(%a2),%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	move.l %d4,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	cmp.b #15,%d2
	jhi .L2571
	and.l #255,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a0
	move.w -30(%a5),150(%a0)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2571:
	cmp.l %a2,%d3
	jne .L2570
	jra .L2567
.L2620:
	move.b (%a3,%d0.l),%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2549
	jra .L2624
.L2621:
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
	jra .L2539
.L2618:
	moveq #64,%d1
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
	jra .L2549
.L2610:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2619:
	pea g_anon_a6f0ec85fab619ea064c81a81b224aab_13_llvm_3635832419543966793
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2615:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2611:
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
.L2626:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2627
	cmp.w #2,%d0
	jeq .L2628
	tst.w %d0
	jne .L2629
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2643
.L2629:
	clr.b %d0
.L2636:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2628:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2629
	cmp.b #-1,%d0
	jeq .L2629
	and.w #7,%d2
	muls.w #74,%d2
	move.l -18(%a5),%a0
	cmp.b 86(%a0,%d2.l),%d0
	seq %d0
	neg.b %d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2627:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
.L2643:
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
	jhi .L2629
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2629
	moveq #0,%d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2644
	add.l -18(%a5),%d0
	move.l %d0,%a0
	move.b 608(%a0),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2644:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2646:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2647
	tst.b %d0
	jne .L2843
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2652
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2649:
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
	jhi .L2744
.L2845:
	tst.b %d1
	jeq .L2744
	move.l #67174399,%d0
.L2645:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2647:
	cmp.w #179,-84(%a5)
	jgt .L2741
	tst.b %d0
	jne .L2741
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2652
	tst.b -118(%a5)
	jne .L2741
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2741
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2844
	move.w #-1,-100(%a5)
.L2683:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2706
	btst #0,502(%a2)
	jeq .L2840
.L2706:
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	btst #0,-71(%a5)
	jeq .L2840
	move.w -100(%a5),%d0
	lsr.w #8,%d0
	tst.b %d0
	jeq .L2708
	cmp.b #2,%d0
	jhi .L2709
.L2840:
	moveq #0,%d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2843:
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
	jls .L2845
.L2744:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2745
	tst.b %d0
	jeq .L2745
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2741:
	moveq #0,%d0
	not.w %d0
.L2650:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2745:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2746
	tst.b %d0
	jeq .L2746
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2746:
	tst.b -116(%a5)
	jeq .L2657
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2741
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2718
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2846
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2657:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2659
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2847
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2844:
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
	jls .L2743
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%a0
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2685
	moveq #64,%d1
.L2685:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (607,%a2),%a2
	move.l %a2,-92(%a5)
.L2686:
	and.l #255,%d1
	move.l %d1,%a1
.L2687:
	cmp.l %d0,%a1
	jeq .L2848
	move.l %d0,%d1
	addq.l #1,%d1
	move.l -92(%a5),%a2
	btst #0,(%a2,%d1.l)
	jeq .L2849
	cmp.l %a0,%d1
	jeq .L2684
	move.l %d1,%d0
	jra .L2687
.L2708:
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
	jlt .L2840
.L2709:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2743:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2684:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2691
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2683
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2693:
.L2694:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2695
	cmp.b -118(%a5),%d0
	jne .L2694
	jra .L2683
.L2659:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2663
	tst.b %d0
	jeq .L2663
	moveq #0,%d1
.L2661:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2652
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2710
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2695:
	cmp.b #7,-116(%a5)
	jhi .L2696
	moveq #0,%d0
	move.b -116(%a5),%d0
	move.w %d0,%d1
	muls.w #74,%d1
	move.l -110(%a5),%a2
	move.w 78(%a2,%d1.l),-98(%a5)
	move.w -94(%a5),%d2
	cmp.w -98(%a5),%d2
	jle .L2850
.L2700:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2701
	move.b -118(%a5),%d0
.L2701:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2694
	jra .L2683
.L2850:
	move.w -84(%a5),-(%sp)
	clr.w -(%sp)
	move.w -96(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d0,-(%sp)
	move.l -110(%a5),-(%sp)
	lea (-78,%a5),%a0
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game6covers
	lea (16,%sp),%sp
	tst.w -78(%a5)
	jeq .L2700
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2700
.L2849:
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
	jge .L2702
	cmp.w %d2,%d0
	jgt .L2702
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2702
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2702
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2702
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2702:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2704
	move.b -119(%a5),%d0
.L2704:
	and.l #255,%d0
	move.l %d0,%a0
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2705
	moveq #64,%d1
.L2705:
	cmp.l -122(%a5),%a0
	jeq .L2684
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	jra .L2687
.L2710:
	add.l 8(%a5),%a0
	move.l #256,%d0
	or.b 188(%a0),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2663:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2747
	tst.b %d0
	jeq .L2747
	moveq #1,%d1
	jra .L2661
.L2847:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2851
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2852:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2718:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2851:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2645
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2852
.L2846:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2721
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2722
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2723
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2724
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2747:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2748
	tst.b %d0
	jeq .L2748
	moveq #2,%d1
	jra .L2661
.L2721:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2748:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2749
	tst.b %d0
	jeq .L2749
	moveq #3,%d1
	jra .L2661
.L2722:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2749:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2750
	tst.b %d0
	jeq .L2750
	moveq #4,%d1
	jra .L2661
.L2723:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2750:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2751
	tst.b %d0
	jeq .L2751
	moveq #5,%d1
	jra .L2661
.L2724:
	move.l #393215,%d0
.L2653:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2751:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2752
	tst.b %d0
	jeq .L2752
	moveq #6,%d1
	jra .L2661
.L2752:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2753
	tst.b %d0
	jeq .L2753
	moveq #7,%d1
	jra .L2661
.L2753:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2754
	tst.b %d0
	jeq .L2754
	moveq #8,%d1
	jra .L2661
.L2754:
	tst.b -106(%a5)
	jeq .L2755
	tst.b %d0
	jeq .L2755
	moveq #9,%d1
	jra .L2661
.L2755:
	tst.b -118(%a5)
	jeq .L2756
	tst.b %d0
	jeq .L2756
	moveq #10,%d1
	jra .L2661
.L2756:
	tst.b -116(%a5)
	jeq .L2757
	tst.b %d0
	jeq .L2757
	moveq #11,%d1
	jra .L2661
.L2757:
	tst.b -114(%a5)
	jeq .L2758
	tst.b %d0
	jeq .L2758
	moveq #12,%d1
	jra .L2661
.L2758:
	tst.b -102(%a5)
	jeq .L2759
	tst.b %d0
	jeq .L2759
	moveq #13,%d1
	jra .L2661
.L2759:
	tst.b -96(%a5)
	jeq .L2760
	tst.b %d0
	jeq .L2760
	moveq #14,%d1
	jra .L2661
.L2760:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2761
	tst.b %d0
	jeq .L2761
	moveq #15,%d1
	jra .L2661
.L2761:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2691:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2652:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2696:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2848:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2854:
	move.l 12(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2855
	cmp.b #10,%d0
	jeq .L2855
.L2856:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2857
	move.l 12(%a5),%a0
	add.l %a2,%a0
	cmp.b #1,361(%a0)
	jeq .L2858
	moveq #0,%d0
.L2859:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2855:
	btst #0,-2(%a5)
	jeq .L2856
	move.l -16(%a5),%d1
	jra .L2856
.L2858:
	move.w 14(%a5),%a0
	add.l %a0,%a0
	add.l %a0,%a0
	move.l 104(%a2,%a0.l),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2857:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2869:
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
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2882
	clr.w %d0
.L2870:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2882:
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
	jeq .L2874
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2872
	moveq #0,%d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2873
.L2874:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2877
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
.L2875:
	cmp.b -21(%a5),%d5
	jne .L2876
	cmp.b -20(%a5),%d4
	jne .L2876
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2883
.L2876:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2874
.L2873:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2875
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2873
	jra .L2874
.L2883:
	move.l -52(%a5),-44(%a5)
	jra .L2874
.L2877:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2872:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588
	.section	.text.f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2885:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2887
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
	jcc .L2887
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2887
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
	jcc .L2887
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2887
	moveq #0,%d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2891
	cmp.l %a1,%d1
	jcs .L2891
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2887:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2891:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2895:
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
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,%d3
	tst.b %d2
	jeq .L2896
	moveq #0,%d4
	move.b %d2,%d4
.L2900:
	tst.l %d1
	jne .L2935
.L2902:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L2912:
.L2935:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2898:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L2936
.L2899:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L2902
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L2899
.L2936:
	sub.l %a1,%d1
	add.l %a1,%d3
	subq.l #1,%d4
	jne .L2900
.L2901:
.L2896:
	tst.l %d1
	jne .L2937
	tst.l %d3
	jeq .L2902
	move.w #60,10(%a2)
.L2908:
	move.b %d2,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L2937:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2905:
	cmp.b #12,(%a0)
	jeq .L2910
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d0,%a0
	jne .L2905
	move.l %d1,%a1
.L2906:
.L2910:
	tst.l %d3
	jeq .L2902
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
	jls .L2913
	moveq #60,%d0
.L2913:
	move.w %d0,10(%a2)
	jne .L2908
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L2939:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2940
	cmp.w #2,%d0
	jeq .L2941
	tst.w %d0
	jne .L2944
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L2943:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L2942:
	unlk %a5
	rts
.L2941:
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
	jra .L2942
.L2944:
	moveq #1,%d0
	moveq #0,%d1
	unlk %a5
	rts
.L2940:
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
	jra .L2942
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L2948:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L2949
	tst.b -154(%a5)
	jne .L3044
.L2949:
	btst #0,500(%a2)
	jne .L3045
	cmp.w #-1,%d3
	jeq .L2963
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2977
	cmp.w #2,%d0
	jeq .L2978
	tst.w %d0
	jne .L2979
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L3046
.L2980:
	cmp.b #-1,%d2
	jeq .L2987
	and.l #255,%d2
.L2983:
	move.l %d2,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -150(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -150(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L2998
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2985:
	moveq #0,%d1
.L2989:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2990
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2990:
	cmp.l %d0,%a0
	jne .L2989
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2991
	lea -84(%a5,%d1.l),%a0
.L2988:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2991:
	tst.l -178(%a5)
	jeq .L2963
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2993:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2994
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2994:
	cmp.l -190(%a5),%d0
	jne .L2993
.L2963:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3045:
	moveq #0,%d0
	move.b 501(%a2),%d0
	move.l %d0,-(%sp)
	move.l 562(%a2),-(%sp)
	move.l 558(%a2),-(%sp)
	pea -144(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -144(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a2),-(%sp)
	move.l 566(%a2),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3047
	lea (-84,%a5),%a0
.L2953:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2973:
	tst.l -178(%a5)
	jeq .L2963
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2975:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2976
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2976:
	cmp.l -190(%a5),%d0
	jne .L2975
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3044:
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
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	move.l 566(%a2),-162(%a5)
	move.l 570(%a2),-158(%a5)
	moveq #0,%d0
	move.w -138(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3048
	lea (-84,%a5),%a0
.L2950:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2958:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L2959
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2961:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2962
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2962:
	cmp.l %d0,%a0
	jne .L2961
.L2959:
	cmp.w -180(%a5),%d3
	jeq .L2963
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2964
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jne .L3041
.L2965:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2968
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2968:
	tst.l -178(%a5)
	jeq .L2963
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2969:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2970
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2970:
	cmp.l -190(%a5),%d0
	jne .L2969
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L3047:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d1
.L2971:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2972
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2972:
	cmp.l %d0,%a0
	jne .L2971
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2973
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2973
.L2978:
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
	jra .L2980
.L2964:
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	move.l -170(%a5),-(%sp)
	pea -132(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	moveq #0,%d0
	move.w -130(%a5),%d0
	move.l %d0,-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -162(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	tst.l %d1
	jeq .L2968
.L3041:
	move.l %d0,%a0
	add.l %d1,%d0
.L2966:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2967
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2967:
	cmp.l %a0,%d0
	jne .L2966
	jra .L2965
.L2998:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2991
.L2977:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L2987
	move.b -151(%a5),%d2
	jra .L2980
.L2987:
	moveq #0,%d2
	jra .L2983
.L3046:
	cmp.b #-1,%d2
	jeq .L2979
	and.l #255,%d2
	move.l #65535,-(%sp)
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.w -92(%a5),%d0
	move.l %d0,-(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L2983
.L2979:
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_24,%a0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_24+5,%d0
	moveq #0,%d1
	jra .L2989
.L3048:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d2
.L2956:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2957
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2957:
	cmp.l %d0,%a0
	jne .L2956
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2958
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L2958
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a3
	move.b 63(%sp),%d5
	move.w 66(%sp),%a6
.L3050:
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5heard
	lea (12,%sp),%sp
	move.b %d0,47(%sp)
	move.l 2212(%a3),%d7
	move.l %d7,%d0
	addq.l #1,%d0
	move.l %d0,2212(%a3)
	move.b 2250(%a3),%d3
	jeq .L3051
	and.l #255,%d3
	lea (684,%a3),%a2
	moveq #1,%d2
	moveq #0,%d4
	lea memmove,%a4
.L3052:
	cmp.b (%a2),%d5
	jeq .L3054
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L3055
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
.L3054:
	cmp.l %d3,%d2
	jeq .L3072
.L3053:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L3052
	pea g_anon_b85215ae8d6b7898386600af2b578148_1_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3051:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L3069
	moveq #60,%d0
	move.l #672,%d3
.L3060:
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
.L3072:
	move.b %d4,%d3
	move.b %d4,2250(%a3)
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d1,%a1
	tst.l %d1
	jeq .L3056
.L3069:
	move.l %d0,%d2
	add.l %d1,%d2
	move.l %d0,%a0
	sub.l %a1,%a1
.L3057:
	cmp.b #12,(%a0)
	jeq .L3056
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d2,%a0
	jne .L3057
	move.l %d1,%a1
.L3056:
	cmp.b #7,%d3
	jhi .L3058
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
	jls .L3060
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
.L3058:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3055:
	pea g_anon_b85215ae8d6b7898386600af2b578148_2_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1192
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L3074:
	lea (-336,%a5),%a3
	move.l %a5,-1186(%a5)
	move.l %a3,%a0
.L3075:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1186(%a5),%a0
	jne .L3075
	btst #0,185(%a4)
	jne .L3076
	btst #0,834(%a4)
	jne .L3630
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L3084
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #1,%d3
	move.l %d3,-1122(%a5)
	lea (-336,%a5),%a0
	move.w #46,%a1
.L3382:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3422
	move.b 839(%a4),%d0
.L3110:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L3080
	tst.b %d1
	jeq .L3117
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L3115:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3389
	and.l #255,%d0
	lsl.l #4,%d0
	add.l #368,%d0
	lea (%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1018(%a5)
	move.l 8(%a2),-1014(%a5)
	move.l 12(%a2),-1010(%a5)
.L3116:
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3115
.L3117:
	moveq #24,%d6
	cmp.l -1122(%a5),%d6
	jcs .L3631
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
.L3118:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3118
	move.l %d0,-1086(%a5)
	move.l %a0,-1056(%a5)
	move.l 274(%a4),-1166(%a5)
	move.l -1166(%a5),%a3
	move.l 4252(%a3),%d6
	jne .L3119
	move.l -762(%a5),%a3
	moveq #4,%d0
	cmp.l %a3,%d0
	jcc .L3120
	move.l -766(%a5),-1182(%a5)
	move.l -1182(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3632
.L3119:
	move.l -1166(%a5),%a3
	clr.l 3608(%a3)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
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
	jhi .L3080
	lea (-944,%a5),%a3
	cmp.b #1,%d0
	jls .L3131
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3132:
	move.l %d5,%a0
	move.l %d4,%d3
.L3133:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3134
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3134
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3137
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3133
.L3137:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3132
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %a3,%d0
	move.l %d0,-1182(%a5)
	move.l -1166(%a5),%a0
	move.l 4252(%a0),-1162(%a5)
	jne .L3139
.L3138:
	lea f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3144:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%a3
	jne .L3144
.L3145:
	move.b 70(%a4),-1150(%a5)
	cmp.b #4,-1150(%a5)
	jhi .L3080
.L3141:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L3080
	tst.b %d0
	jeq .L3150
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
.L3151:
	move.l -1186(%a5),%a3
	move.b 3(%a3),%d2
	moveq #0,%d0
	move.w (%a3),%d0
	move.l %d0,-(%sp)
	move.l -1146(%a5),-(%sp)
	move.l -1154(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	move.l %d0,-1178(%a5)
	tst.b %d2
	jeq .L3152
	and.l #255,%d2
	move.l %d0,%d3
.L3156:
	tst.l %d1
	jne .L3633
.L3153:
.L3205:
.L3206:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3151
.L3666:
	move.l -1174(%a5),%a4
.L3150:
	tst.l -1122(%a5)
	jeq .L3244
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
.L3210:
	move.l -1182(%a5),%a1
	move.b 12(%a1),-1183(%a5)
	move.l (%a1),-1170(%a5)
	move.l 4(%a1),-1174(%a5)
	jeq .L3399
	move.l -1174(%a5),%d4
	move.l -1170(%a5),%d5
	sub.l %a3,%a3
	clr.l -1178(%a5)
.L3222:
	move.l %d5,%a1
	add.l %d4,%a1
	move.l %d5,%a0
	moveq #0,%d1
.L3212:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3634
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %a1,%a0
	jne .L3212
	move.l %d5,%a0
	move.l %d4,%d0
.L3211:
	moveq #1,%d1
	cmp.l -1150(%a5),%d1
	jcc .L3162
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
.L3221:
	cmp.l -1150(%a5),%d1
	jhi .L3163
	cmp.l %a2,%d7
	jcs .L3166
	cmp.l %d7,%a4
	jhi .L3166
	tst.l %d0
	jne .L3635
.L3214:
	tst.b %d2
	jne .L3220
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3222
	move.l %d5,%a0
	jra .L3221
.L3630:
	btst #0,836(%a4)
	jne .L3636
	cmp.w #2,222(%a4)
	jeq .L3422
	clr.l -1122(%a5)
.L3081:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L3110
	move.b %d1,%d0
	jra .L3110
.L3131:
	move.l %d7,%d1
	add.l %d7,%d1
	add.l %d1,%d1
	add.l %a3,%d1
	move.l %d1,-1182(%a5)
	move.l -1166(%a5),%a1
	move.l 4252(%a1),-1162(%a5)
	jeq .L3637
.L3139:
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
.L3142:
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
	jeq .L3638
	tst.b %d0
	jne .L3227
	cmp.l %d5,%a3
	jeq .L3403
	move.l %a3,%a6
	addq.l #4,%a3
.L3227:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3228
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3231
.L3225:
	cmp.b #-1,%d4
	jeq .L3233
.L3640:
	cmp.b #63,%d4
	jhi .L3234
	and.l #255,%d4
	move.l -1102(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3234
	cmp.b #-1,-1150(%a5)
	jeq .L3233
	cmp.b -1150(%a5),%d0
	jeq .L3233
.L3234:
	addq.l #1,%d2
	cmp.l -1162(%a5),%d2
	jeq .L3639
.L3238:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4252(%a4),%d2
	jcs .L3142
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3231:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3406
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3228
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3231
.L3232:
.L3678:
	cmp.b #-1,%d4
	jne .L3640
.L3233:
	cmp.b #1,-1178(%a5)
	jls .L3407
	move.b -1130(%a5),%d0
	jne .L3237
	moveq #1,%d0
.L3237:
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
.L3236:
	moveq #15,%d0
	cmp.l -1134(%a5),%d0
	jcc .L3641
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
	jhi .L3642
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
	jcs .L3243
	move.l %d1,%a0
	sub.l %a1,%a0
	add.l %d0,%d0
	mulu.w %d4,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L3243
	clr.w %d1
	move.b -1182(%a5),%d1
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d1,%d0
	move.w %d6,%d3
	and.w #-16,%d3
	cmp.w -1106(%a5),%d3
	jge .L3234
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3234
	move.l 3608(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3234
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
	jne .L3238
.L3639:
	move.l -1102(%a5),%a4
	move.l %d5,-1182(%a5)
	cmp.w #0,%a6
	jeq .L3145
	lea f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3149:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jeq .L3145
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jne .L3149
	jra .L3145
.L3389:
	moveq #0,%d0
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L3115
	jra .L3117
.L3290:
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
.L3294:
	cmp.l (%a0),%d2
	jeq .L3643
.L3336:
	lea (36,%a0),%a0
	cmp.l %a0,%d0
	jne .L3294
	move.l -1138(%a5),%a0
	move.l (%a0),%a3
	move.l 4(%a0),%d6
	tst.w %d3
	jne .L3338
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L3162
	move.b 1(%a3),%d0
	moveq #0,%d1
	move.b %d0,%d1
	muls.w %d5,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d6,%d0
	jhi .L3163
	move.l %d6,%a0
	sub.l %d0,%a0
	cmp.l %d1,%a0
	jcs .L3166
	mulu.w #13,%d1
	cmp.l %a0,%d1
	jhi .L3166
	moveq #0,%d1
	clr.l -1166(%a5)
	moveq #2,%d3
	move.l %d3,-1190(%a5)
	moveq #1,%d7
	move.l %d7,-1162(%a5)
.L3339:
	btst #0,%d5
	jeq .L3417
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
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jne .L3644
.L3304:
	moveq #39,%d0
	cmp.l -1186(%a5),%d0
	jcs .L3357
	move.l (%a6),%d1
	move.l 4(%a6),%d2
	move.l %d1,(%a2)
	move.l %d2,4(%a2)
	move.l -340(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-1186(%a5)
	move.l %d2,-340(%a5)
.L3357:
	addq.l #1,344(%a4)
.L3289:
	lea (30,%a6),%a6
	addq.l #1,-1182(%a5)
	cmp.l -1154(%a5),%a6
	jne .L3279
	move.l -1040(%a5),-1102(%a5)
.L3278:
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1178(%a5),%a3
	move.l -1142(%a5),%a0
	move.l 3608(%a0),1200(%a3)
	move.l 3608(%a0),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3287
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
	jcs .L3254
	move.l -1138(%a5),%a3
	btst #0,265(%a3)
	jeq .L3418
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
	jeq .L3645
.L3359:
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
	jcc .L3366
	move.w -1114(%a5),%d1
	neg.w %d1
	and.w #15,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	add.w %d1,%d0
	moveq #48,%d7
.L3372:
	move.l %a0,%d1
	add.l %a0,%d1
	lea (%a3,%d1.l),%a0
	move.w %d0,(%a0)
	move.l %a1,%d0
	addq.l #3,%d0
	cmp.l %d0,%d3
	jls .L3366
	lea 4(%a3,%d1.l),%a0
	move.w %d7,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3366
	lea 8(%a3,%d1.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3366
	lea 12(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	lea (9,%a1),%a0
	cmp.l %a0,%d3
	jls .L3366
	lea 16(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	moveq #11,%d7
	add.l %a1,%d7
	tst.l %d2
	jeq .L3365
	move.l (%a2),%d0
	tst.b %d6
	jne .L3367
	lea 24(%a3,%d1.l),%a0
	move.l %d7,%d1
.L3361:
	addq.l #1,-1102(%a5)
	cmp.l %d1,%d3
	jls .L3366
	lea (-4,%a0),%a2
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d4,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %a1,%d3
	jls .L3366
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d5,%d0
	cmp.l -1102(%a5),%d2
	jne .L3361
.L3365:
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
	jls .L3366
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
	jhi .L3363
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3363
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
	jsr f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3369:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d1
	move.l (%a0),%a0
	cmp.l %d0,%a0
	jne .L3369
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
.L3082:
.L3422:
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3638:
	tst.b %d0
	jne .L3225
	cmp.l %a3,%d5
	jeq .L3225
.L3230:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3228
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1102(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3405
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs8DWOdZIJEbT_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3230
	jra .L3225
.L3407:
	moveq #0,%d1
	jra .L3236
.L3076:
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_36,-336(%a5)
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
	jcc .L3084
	moveq #0,%d0
	move.b 14(%a0),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #2,%d2
	move.l %d2,-1122(%a5)
	lea (-322,%a5),%a0
	move.w #23,%a1
	jra .L3382
.L3403:
	sub.l %a6,%a6
	jra .L3225
.L3633:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	moveq #0,%d0
.L3154:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3646
.L3155:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3206
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3155
.L3646:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3156
	move.l %d3,-1178(%a5)
.L3152:
	tst.l %d1
	jne .L3647
.L3157:
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3391
.L3668:
	move.l %d1,%d4
	move.l -1178(%a5),%d5
	sub.l %a3,%a3
	clr.l -1182(%a5)
.L3175:
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
.L3160:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3648
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3160
	move.l %d5,%a0
	move.l %d4,%d0
.L3159:
	moveq #1,%d3
	cmp.l -1070(%a5),%d3
	jcc .L3162
	move.b 1(%a2),%d3
	moveq #0,%d7
	move.b %d3,%d7
	move.w %d7,%d6
	mulu.w #13,%d6
	move.l %d6,%a6
.L3174:
	moveq #3,%d6
	cmp.l -1070(%a5),%d6
	jcc .L3163
	cmp.l %a4,%d7
	jhi .L3166
	cmp.l %a4,%a6
	jhi .L3166
	tst.l %d0
	jne .L3649
.L3167:
	tst.b %d2
	jne .L3173
.L3660:
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3175
	move.l %d5,%a0
	jra .L3174
.L3220:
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
	jeq .L3402
	moveq #9,%d2
.L3223:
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
	jge .L3224
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3224
	move.l -1166(%a5),%a0
	move.l 3608(%a0),%d3
	moveq #39,%d4
	cmp.l %d3,%d4
	jcs .L3224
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
.L3224:
	move.l -1146(%a5),%d0
	cmp.l -1182(%a5),%d0
	jne .L3210
	move.l -1162(%a5),%a4
.L3244:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3244
	move.l %d0,-1052(%a5)
	move.l %a0,-1048(%a5)
.L3245:
	lea g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0,%a3
	move.l (%a3),-1102(%a5)
	tst.l -1102(%a5)
	jne .L3245
	move.l -1138(%a5),%a3
	move.l 8(%a3),%d5
.L3246:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3246
	move.l %d0,-1170(%a5)
	move.l %a0,-1044(%a5)
	move.l -766(%a5),%a3
	move.l -762(%a5),%a1
	moveq #2,%d0
	cmp.l %a1,%d0
	jcc .L3247
	move.b 2(%a3),%d2
	jeq .L3408
	and.l #255,%d2
	lea (16,%a3),%a0
	lea (-16,%a1),%a2
	moveq #0,%d1
	moveq #16,%d0
.L3250:
	cmp.l %d0,%a1
	jcs .L3650
	jeq .L3254
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3253
	moveq #1,%d4
	cmp.l %a2,%d4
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
	subq.l #4,%a2
	cmp.l %d2,%d1
	jne .L3250
.L3408:
	moveq #0,%d1
.L3248:
	moveq #7,%d7
	cmp.l %a1,%d7
	jcc .L3084
	moveq #0,%d0
	move.b 6(%a3),%d0
	lsl.l #8,%d0
	or.b 7(%a3),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L3259
	sub.l %d0,%a1
	moveq #63,%d1
	cmp.l %a1,%d1
	jcc .L3259
	add.l %d0,%a3
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3409
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1078(%a5),-(%sp)
	move.l -1094(%a5),-(%sp)
	pea -976(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.l -976(%a5),%d4
	moveq #0,%d0
	lea (16,%sp),%sp
.L3260:
	cmp.b #-1,%d2
	jeq .L3261
	moveq #0,%d6
	not.b %d6
	and.l %d2,%d6
	move.l %d6,-(%sp)
	move.l -1078(%a5),-(%sp)
	move.l -1094(%a5),-(%sp)
	pea -976(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.l -976(%a5),%d0
	lea (16,%sp),%sp
.L3261:
	move.l %a3,-870(%a5)
	moveq #32,%d7
	move.l %d7,-866(%a5)
	move.b %d3,-862(%a5)
	move.l %d4,-878(%a5)
	move.l %d0,-874(%a5)
	clr.b -861(%a5)
	moveq #1,%d0
	cmp.l %d5,%d0
	jcs .L3262
	move.w #48,%a3
	add.l -1138(%a5),%a3
	move.l %a3,-1098(%a5)
	pea -878(%a5)
	clr.l -(%sp)
	move.w %d5,%d0
	muls.w #60,%d0
	pea (%a3,%d0.l)
	jsr f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jeq .L3651
	move.l -1146(%a5),%a3
	move.l 4(%a3),%d3
	move.l 330(%a4),%d2
	jeq .L3265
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
.L3269:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l %d3,%d4
	jcc .L3270
	move.l %d4,%d3
.L3270:
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jls .L3269
	move.l -1174(%a5),-1102(%a5)
	move.l -1154(%a5),%a4
	move.l -1178(%a5),%a3
	clr.l 1200(%a3)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	clr.l -1186(%a5)
.L3267:
	clr.l 344(%a4)
	move.l -1142(%a5),%a3
	move.l 3608(%a3),%d0
	jeq .L3278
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
.L3279:
	move.l -1186(%a5),%d0
	lsl.l #3,%d0
	move.l -1174(%a5),%a2
	add.l %d0,%a2
	tst.l -1186(%a5)
	jne .L3652
.L3283:
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3289
.L3286:
	move.w 12(%a6),%d3
	moveq #0,%d4
	move.w %d3,%d4
	move.b 20(%a6),%d5
	cmp.b #1,%d5
	jls .L3290
	cmp.b #3,%d5
	jeq .L3291
	cmp.b #4,%d5
	jeq .L3290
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
.L3292:
	cmp.l (%a0),%d2
	jeq .L3653
.L3295:
	lea (36,%a0),%a0
	cmp.l %d0,%a0
	jne .L3292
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
	jeq .L3297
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
	jhi .L3654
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
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3304
.L3685:
	cmp.w #6,%d3
	jhi .L3304
	cmp.w #72,-1064(%a5)
	jhi .L3304
	move.l -1034(%a5),%a3
	move.l -1122(%a5),-(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	move.l 266(%a4),-1074(%a5)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jeq .L3655
	tst.w -1064(%a5)
	jne .L3656
.L3412:
	moveq #0,%d6
.L3313:
	tst.w -1094(%a5)
	jne .L3657
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
.L3311:
	move.l %a3,%d0
.L3305:
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
.L3306:
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jeq .L3307
.L3658:
	move.l -1150(%a5),14676040
	move.l %d6,14676052
	move.w %d5,14676056
	moveq #1,%d7
	moveq #3,%d3
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jne .L3658
.L3307:
	move.l -1122(%a5),%d2
	move.w #0,14676064
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d5,14676056
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3308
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
.L3296:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3304
.L3635:
	tst.b %d3
	jeq .L3215
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3217:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3400
	and.l #255,%d0
	add.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3217
.L3659:
	cmp.w #0,%a1
	jeq .L3214
	subq.l #1,%a1
	cmp.l -1178(%a5),%a1
	jls .L3214
	move.l %a1,-1178(%a5)
	jra .L3214
.L3653:
	cmp.b 18(%a0),%d1
	jne .L3295
	cmp.w 12(%a0),%d5
	jne .L3295
	move.w -1150(%a5),%d6
	cmp.w 14(%a0),%d6
	jne .L3295
	cmp.w 16(%a0),%d7
	jne .L3295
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3304
.L3652:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	move.l -1174(%a5),%a0
.L3284:
	cmp.w (%a0),%d0
	jle .L3285
	cmp.w 4(%a0),%d1
	jge .L3285
	cmp.w 2(%a0),%d2
	jle .L3285
	cmp.w 6(%a0),%d3
	jlt .L3286
.L3285:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3284
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3289
	jra .L3286
.L3400:
	move.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3217
	jra .L3659
.L3634:
	sub.l %d1,%d4
	move.l %d5,%a0
	add.l %d1,%d5
	clr.b %d2
	jra .L3211
.L3649:
	tst.b %d3
	jeq .L3215
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3170:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3392
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3170
.L3669:
	cmp.w #0,%a1
	jeq .L3167
	subq.l #1,%a1
	cmp.l -1182(%a5),%a1
	jls .L3167
	move.l %a1,-1182(%a5)
	tst.b %d2
	jeq .L3660
.L3173:
	tst.b -1150(%a5)
	jne .L3661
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
	jle .L3662
	move.w %a3,%d0
	muls.w #11,%d0
	move.w %d0,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d0,%d3
	move.w -1142(%a5),%d0
.L3186:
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
	jcs .L3663
	move.l %d2,%d5
	lsl.l #4,%d5
	move.l %d5,%a1
	sub.l %d2,%a1
	add.l %a1,%a1
	add.l -1130(%a5),%a1
	cmp.l -1162(%a5),%d2
	jne .L3664
.L3193:
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jeq .L3397
.L3670:
	cmp.b 339(%a3),%d5
	jeq .L3398
	moveq #1,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3202
	move.w #339,%a0
	sub.l -1170(%a5),%a0
	moveq #1,%d7
	sub.l -1170(%a5),%d7
	move.l %d7,-1170(%a5)
.L3201:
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
	jeq .L3206
	move.w %d6,%d2
	lsl.w #4,%d2
	cmp.w -1114(%a5),%d2
	jle .L3206
	tst.w %d3
	jle .L3665
	lea g_anon_8f2375fc22665ac3c19ee676cbd028aa_16,%a0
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
.L3671:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3151
	jra .L3666
.L3647:
	move.l -1178(%a5),%a1
	add.l %d1,%a1
	move.l -1178(%a5),%a0
	moveq #0,%d0
.L3158:
	cmp.b #12,(%a0)
	jeq .L3390
.L3667:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3157
	cmp.b #12,(%a0)
	jne .L3667
.L3390:
	move.l %d0,%d1
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3668
.L3391:
	move.l -1178(%a5),%a0
	clr.l -1182(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3159
.L3392:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3170
	jra .L3669
.L3648:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d2
	jra .L3159
.L3664:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %a2,%d5
	move.l -1090(%a5),%a0
.L3198:
	cmp.w (%a0),%d5
	jle .L3199
	cmp.w 4(%a0),%d6
	jge .L3199
	move.w %d3,%d7
	add.w %d4,%d7
	cmp.w 2(%a0),%d7
	jle .L3199
	cmp.w 6(%a0),%d3
	jge .L3199
	move.w 18(%a0),%d3
	sub.w %d4,%d3
.L3199:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L3198
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jne .L3670
.L3397:
	move.w #338,%a0
	clr.l -1170(%a5)
	jra .L3201
.L3665:
	moveq #1,%d3
	lea g_anon_8f2375fc22665ac3c19ee676cbd028aa_16,%a0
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
	jra .L3671
.L3402:
	moveq #11,%d2
	jra .L3223
.L3399:
	move.l -1170(%a5),%a0
	clr.l -1178(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3211
.L3643:
	tst.b 18(%a0)
	jne .L3336
	cmp.w #16,12(%a0)
	jne .L3336
	cmp.w 14(%a0),%d1
	jne .L3336
	cmp.w 16(%a0),%d3
	jne .L3336
	move.l -16(%a0),%d5
	move.l -12(%a0),%d3
	move.l -8(%a0),-1162(%a5)
	move.l -4(%a0),%a3
	move.l -1162(%a5),%d4
	add.l %d4,%d4
	move.l %d4,-1190(%a5)
.L3337:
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
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip,%a0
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
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3304
.L3662:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jge .L3184
	move.w -1142(%a5),%d0
.L3184:
	cmp.w %a0,%d0
	jle .L3185
	move.w %a0,%d0
.L3185:
	move.w %a3,%d2
	muls.w #11,%d2
	move.w %d2,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d2,%d3
	jra .L3186
.L3661:
	move.l -1186(%a5),%a0
	move.b 2(%a0),%d2
	move.l -1174(%a5),%a0
	addq.l #6,%a0
	moveq #0,%d0
	move.l -1074(%a5),%a1
.L3177:
	cmp.b 12(%a0),%d2
	jeq .L3672
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3177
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
	jle .L3608
.L3680:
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
.L3189:
	move.l (%a0),%a2
	cmp.w #0,%a2
	jeq .L3396
	moveq #5,%d1
	cmp.l 4(%a0),%d1
	jcc .L3183
	clr.w %d1
	move.b 5(%a2),%d1
.L3195:
	addq.l #1,%d5
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3196
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3196
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3207
	moveq #8,%d2
.L3208:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d3
	jge .L3196
	move.w %d3,%d2
	add.w %d4,%d2
	cmp.w %d7,%d2
	jle .L3196
	move.w %a4,%d3
	add.w %d7,%d3
.L3196:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d5
	jne .L3189
	move.l -1070(%a5),%d1
	jra .L3186
.L3396:
	moveq #50,%d1
	jra .L3195
.L3207:
	cmp.w #16,%d2
	jls .L3208
	moveq #16,%d2
	jra .L3208
.L3291:
	move.l 246(%a4),%a0
	lea (16,%a0),%a1
	move.l %a0,%d0
	add.l #1168,%d0
.L3293:
	cmp.l #g_anon_83d3bbdd3d7f75af418c048a408719e1_9,(%a1)
	jeq .L3673
.L3334:
	lea (36,%a1),%a1
	cmp.l %d0,%a1
	jne .L3293
	pea 20.w
	pea 246(%a4)
	lea (-1030,%a5),%a0
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1029(%a5)
	jeq .L3304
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
	jcs .L3308
	muls.w #36,%d0
	move.l 246(%a4),%a1
	add.l %d0,%a1
	move.l #g_anon_83d3bbdd3d7f75af418c048a408719e1_9,16(%a1)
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
.L3335:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3304
.L3673:
	tst.b 18(%a1)
	jne .L3334
	cmp.w #16,12(%a1)
	jne .L3334
	cmp.w 14(%a1),%d3
	jne .L3334
	tst.w 16(%a1)
	jne .L3334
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3304
.L3398:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1170(%a5)
	jra .L3201
.L3409:
	moveq #0,%d4
	moveq #0,%d0
	jra .L3260
.L3651:
	move.l -1178(%a5),%a3
	move.l 1200(%a3),-1186(%a5)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	tst.l -1186(%a5)
	jeq .L3267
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
.L3268:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	move.l -1134(%a5),-(%sp)
	jsr f__RNvMs0_NtCs8DWOdZIJEbT_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3272
	move.w (%a3),%a4
	move.w 2(%a3),%d6
	move.w 4(%a3),-1166(%a5)
	move.w 6(%a3),%d5
	move.w %a4,%d2
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3674
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3675
.L3274:
	asr.w #4,%d0
	cmp.w -1166(%a5),%d0
	jle .L3275
	move.w -1166(%a5),%d0
.L3275:
	move.w %d6,%d3
	jmi .L3676
	move.w %d5,%d1
	cmp.w #179,%d5
	jgt .L3410
.L3684:
	move.w %d5,-1174(%a5)
.L3277:
	cmp.w %d2,%d0
	jle .L3272
	cmp.w %d3,%d1
	jgt .L3677
.L3272:
	lea (30,%a3),%a3
	addq.l #1,%d7
	cmp.l -1154(%a5),%a3
	jne .L3268
	move.l -1082(%a5),%a4
	jra .L3267
.L3418:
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
	jne .L3359
.L3645:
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
	jls .L3366
	moveq #56,%d7
	clr.w %d0
	jra .L3372
.L3417:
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
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jeq .L3304
	jra .L3644
.L3406:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3678
.L3672:
	lsl.l #4,%d0
	lea (-726,%a5),%a0
	lea (%a0,%d0.l),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L3679
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3183
	clr.w %d4
	move.b 5(%a0),%d4
.L3179:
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
	jhi .L3190
.L3692:
	moveq #8,%d0
.L3191:
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3693:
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
	jgt .L3680
.L3608:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jlt .L3681
	cmp.w %a0,%d0
	jgt .L3682
.L3188:
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
.L3686:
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
	jra .L3189
.L3632:
	and.l #255,%d0
	move.l %d0,-1186(%a5)
	moveq #9,%d1
	cmp.l %a3,%d1
	jcc .L3084
	move.l -1182(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a3,%d0
	jhi .L3129
	move.w #16,%a6
	move.w #1,%a2
	move.l %d6,%a1
	move.l %a0,-1170(%a5)
	move.l %a4,-1174(%a5)
	move.l -1166(%a5),%a4
.L3127:
	move.l %a3,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3129
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3130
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
.L3130:
	cmp.l -1186(%a5),%a2
	jeq .L3683
.L3128:
	addq.l #1,%a2
	move.l -1170(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	add.l %a6,%d0
	lea (16,%a6),%a6
	cmp.l %a3,%d0
	jls .L3127
.L3129:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3676:
	clr.w %d3
	move.w %d5,%d1
	cmp.w #179,%d5
	jle .L3684
.L3410:
	move.w #180,%d1
	move.w %d1,-1174(%a5)
	jra .L3277
.L3675:
	add.w #15,%d0
	jra .L3274
.L3674:
	clr.w %d2
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3274
	jra .L3675
.L3677:
	tst.l -1162(%a5)
	jeq .L3265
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
.L3281:
	move.l %d3,%d2
	sub.l %a2,%d2
	cmp.l %d2,%d4
	jcc .L3282
	move.l %d4,%d2
.L3282:
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jcs .L3281
	move.l -1074(%a5),%a3
	move.l -1070(%a5),%d7
	move.w -1064(%a5),%d6
	move.w -1060(%a5),%d5
	moveq #39,%d2
	cmp.l -1186(%a5),%d2
	jcs .L3272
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
	jra .L3272
.L3367:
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
	jra .L3361
.L3654:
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
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3304
	jra .L3685
.L3637:
	tst.b %d0
	jne .L3138
	clr.b -1150(%a5)
	jra .L3141
.L3682:
	move.w %a0,%d0
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
	jra .L3686
.L3681:
	move.w -1142(%a5),%d0
	cmp.w %a0,%d0
	jle .L3188
	jra .L3682
.L3644:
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
	move.l #f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width,-1106(%a5)
	move.l %d4,-1064(%a5)
	move.l %d2,-1060(%a5)
	move.l %d4,%d2
	move.l %d5,%d4
.L3353:
	tst.l %d2
	jeq .L3618
	move.l %d7,%d0
	add.l %d2,%d0
	move.l %d7,%a0
	moveq #0,%d3
.L3355:
	move.l %d3,%d5
	addq.l #1,%d3
	cmp.b #10,(%a0)
	jeq .L3687
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L3355
.L3618:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
	move.l -1150(%a5),%d3
	add.l %a3,%d3
	lea (36,%sp),%sp
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #0,14676068
	move.w #0,14676066
	move.w #0,14676064
	move.w #0,14676070
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3308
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
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip,%a0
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
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3304
.L3636:
	moveq #0,%d0
	move.b 186(%a4),%d0
	move.l %d0,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -1006(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -994(%a5),%d6
	move.b %d6,%d2
	add.b -993(%a5),%d2
	move.b %d2,-1182(%a5)
	move.b 70(%a4),%d0
	lea (16,%sp),%sp
	cmp.b #4,%d0
	jhi .L3080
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
.L3085:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
.L3086:
.L3540:
	cmp.w #0,%a2
	jeq .L3386
	cmp.b -1182(%a5),%d6
	jcc .L3386
	moveq #0,%d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3688
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L3091:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3689
	cmp.b #-1,(%a0)
	jne .L3093
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L3091
	move.b -1182(%a5),%d6
.L3087:
.L3386:
	move.l %a6,%a2
.L3097:
	cmp.l -1130(%a5),%a6
	jeq .L3690
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3386
	move.l 558(%a4),%d4
	move.l 562(%a4),%d5
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -912(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.b -898(%a5),-1166(%a5)
	move.w 8(%a2),-1174(%a5)
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	pea -928(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.w 4(%a2),%d4
	lea (32,%sp),%sp
	cmp.w -1186(%a5),%d4
	sgt %d0
	neg.b %d0
	cmp.w -1178(%a5),%d4
	slt %d1
	neg.b %d1
	and.b %d1,%d0
	jeq .L3386
	tst.b %d3
	jeq .L3386
	move.w -924(%a5),%d1
	moveq #0,%d0
	move.b -1166(%a5),%d0
	mulu.w -1174(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1166(%a5)
.L3096:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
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
	move.l #f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width,-1154(%a5)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.w %d0,%d1
	moveq #15,%d3
	lsr.w %d3,%d1
	add.w %d1,%d0
	asr.w #1,%d0
	move.w -1162(%a5),%d3
	add.w %d0,%d3
	cmp.w %d3,%d4
	jlt .L3100
	move.w -1142(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L3101
	move.w %d3,%d1
.L3101:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L3100
	move.w %d4,%d3
.L3100:
	cmp.w #171,%d2
	jgt .L3387
	cmp.w #8,%d2
	jge .L3104
	moveq #8,%d2
.L3104:
	tst.l -1122(%a5)
	jne .L3691
.L3103:
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
.L3704:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
	jra .L3540
.L3679:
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
	jls .L3692
.L3190:
	cmp.w #16,%d0
	jls .L3191
	moveq #16,%d0
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3693
.L3253:
	moveq #2,%d6
	cmp.l %a2,%d6
	jcc .L3257
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #6,%d1
	jra .L3248
.L3687:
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
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
	add.l -1070(%a5),%d4
	lea (36,%sp),%sp
	move.l %d3,%d7
	jra .L3353
.L3338:
	move.l %d2,%d3
	add.l %d4,%d3
	moveq #0,%d0
.L3340:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3694
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3340
	move.l %d4,-(%sp)
	move.l %d2,-(%sp)
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,-1166(%a5)
.L3344:
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
.L3349:
	move.l %d7,%a0
	moveq #0,%d0
.L3350:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3695
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3350
.L3619:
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
	jra .L3339
.L3695:
	move.l -1162(%a5),%a1
	sub.l %d0,%a1
	move.l %d7,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l -1162(%a5),%d3
	add.l %d7,%d3
	cmp.l -1162(%a5),%d0
	jeq .L3619
	move.l %a0,%d7
	move.l %a1,-1162(%a5)
	move.l %d7,%a0
	moveq #0,%d0
	jra .L3350
.L3683:
	move.l %a1,%d6
	move.l -1174(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L3119
	move.l -1166(%a5),%a3
	lea (3612,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-960,%d3
.L3122:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L3123:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L3125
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
	jne .L3123
.L3125:
	lea (16,%a3),%a3
	cmp.l %d6,%d4
	jeq .L3119
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L3123
.L3297:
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
	jne .L3420
	cmp.l #2097151,%d2
	jhi .L3420
	move.l %d0,-(%sp)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3304
	move.l -1034(%a5),%d0
	clr.l -1122(%a5)
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jra .L3306
.L3405:
	move.l %a0,%a6
	jra .L3225
.L3694:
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
	move.l #f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width,-1106(%a5)
	jsr f__RNvMs_NtCs6nRK4HFfLfd_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	move.l %d0,-1166(%a5)
	tst.l %d7
	jne .L3696
.L3342:
	move.l %d7,-(%sp)
	move.l -1150(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	cmp.l -1166(%a5),%d0
	jls .L3344
.L3698:
	move.l %d0,-1166(%a5)
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
	jra .L3349
.L3690:
	cmp.w #2,222(%a4)
	jne .L3081
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3688:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L3091
.L3696:
	move.l %d3,%d1
	move.l -1150(%a5),-1130(%a5)
.L3343:
	move.l -1130(%a5),%a0
	moveq #0,%d0
.L3345:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3697
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3345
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
	jls .L3344
	jra .L3698
.L3420:
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l %a0,%d0
	move.l %d0,-1122(%a5)
	pea (%a0,%d0.l)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3304
	move.l -1034(%a5),%a3
	moveq #0,%d0
	move.w -1164(%a5),%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	tst.b -1102(%a5)
	jeq .L3699
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr mirror
	lea (16,%sp),%sp
	move.l %a3,%d0
	jra .L3305
.L3093:
	move.b %d0,%d6
	moveq #0,%d0
	not.b %d0
	and.l %d1,%d0
	move.l %d0,-(%sp)
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -860(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -850(%a5),%d0
	move.w -1186(%a5),%d1
	lea (16,%sp),%sp
	cmp.w %d1,%d0
	jle .L3094
	move.w %d0,%d1
.L3094:
	add.w -846(%a5),%d0
	cmp.w -1178(%a5),%d0
	jle .L3095
	move.w -1178(%a5),%d0
.L3095:
	cmp.w %d1,%d0
	jle .L3540
	tst.b %d3
	jeq .L3540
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
	jra .L3096
.L3699:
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
	jra .L3305
.L3697:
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
	jls .L3347
	move.l %d0,-1166(%a5)
.L3347:
	move.l -1130(%a5),%d1
	add.l %d7,%d1
	tst.l -1150(%a5)
	jeq .L3415
	move.l -1150(%a5),%d7
	move.l -1122(%a5),-1130(%a5)
	move.l -1130(%a5),%a0
	moveq #0,%d0
	jra .L3345
.L3655:
	tst.w -1064(%a5)
	jeq .L3412
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3321:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3322:
	tst.l %d4
	jeq .L3414
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3700
	cmp.l %a1,%d3
	jeq .L3313
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3322
.L3657:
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
.L3324:
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
.L3327:
	move.w %d3,%d2
	addq.w #1,%d3
	move.w %d4,%a0
	move.w %d1,%d4
	asr.w #4,%d4
	add.w %d5,%d1
	move.w %d3,%d6
	and.w #15,%d6
	jeq .L3421
	cmp.w %a0,%d4
	jne .L3327
.L3421:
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
	jeq .L3329
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jlt .L3701
.L3616:
	move.l -1166(%a5),%d2
.L3702:
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
	jra .L3311
.L3701:
	move.w -1150(%a5),%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	move.w %d3,%d7
.L3331:
	move.w %d0,%d1
	add.w %d5,%d0
	eor.w %d0,%d1
	cmp.w #15,%d1
	jhi .L3332
	addq.w #1,%d7
	cmp.w -1094(%a5),%d7
	jne .L3331
	move.l -1166(%a5),%d2
	jra .L3702
.L3332:
	cmp.w -1094(%a5),%d7
	jge .L3616
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
	jra .L3327
.L3329:
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait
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
	jge .L3616
	jra .L3701
.L3415:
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
	jls .L3344
	jra .L3698
.L3656:
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3316:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3317:
	tst.l %d4
	jeq .L3413
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3703
	cmp.l %a1,%d3
	jeq .L3313
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3317
.L3700:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3325:
	move.l -1106(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr memcpy
	addq.l #1,%d6
	move.l %d4,%d1
	lea (12,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3333
	move.l -1166(%a5),%d1
.L3333:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3313
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3322
.L3414:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3325
.L3703:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3318:
	pea 5.w
	move.l -1070(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr mirror
	addq.l #1,%d6
	move.l %d4,%d1
	lea (16,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3320
	move.l -1166(%a5),%d1
.L3320:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3313
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3317
.L3413:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3318
.L3387:
	move.w #172,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3704
.L3691:
	addq.w #4,%d0
	move.w %d0,-1134(%a5)
.L3105:
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
.L3106:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3705
.L3107:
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
	jge .L3108
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3706
.L3109:
	cmp.w #9,%d0
	jgt .L3108
	move.l -1106(%a5),%d5
	cmp.w #168,%d2
	jhi .L3707
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
	jra .L3106
.L3108:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L3103
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L3107
.L3705:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L3107
.L3706:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L3109
.L3707:
	addq.w #3,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3704
.L3257:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3689:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3247:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3650:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3215:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3254:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3308:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3259:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3262:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3265:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3641:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3642:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3243:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3163:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3166:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3084:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3080:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3631:
	pea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3120:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3228:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3134:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3663:
	pea g_anon_b134764aafe064465c6579578ae6381b_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3202:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3183:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3162:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3287:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3366:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3363:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d4
.L3709:
	tst.l 68(%sp)
	jeq .L3708
	move.l 2240(%a1),%d3
	move.l 68(%sp),%d2
	add.l %a0,%d2
	move.l %d3,%d1
.L3717:
	addq.l #1,%a0
	cmp.l #1999,%d1
	jhi .L3718
	move.b -1(%a0),%d0
	cmp.b #32,%d0
	jcc .L3719
	moveq #32,%d0
.L3719:
	move.b %d0,(%a1,%d1.l)
	move.l 2240(%a1),%d1
	addq.l #1,%d1
	move.l %d1,2240(%a1)
.L3718:
	cmp.l %d2,%a0
	jne .L3717
	cmp.l %d1,%d3
	jcc .L3708
	move.l 2244(%a1),%d0
	moveq #39,%d2
	cmp.l %d0,%d2
	jcs .L3708
	move.l 60(%sp),%d6
	subq.l #4,%d6
	cmp.l #2000,%d1
	jhi .L3721
	move.l %d1,%a3
	sub.l %d3,%a3
	lea (%a1,%d3.l),%a0
	moveq #1,%d2
	cmp.l 60(%sp),%d2
	jcc .L3713
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	moveq #3,%d2
	cmp.l 60(%sp),%d2
	jcc .L3714
	cmp.l %d6,%d5
	jhi .L3722
.L3716:
	mulu.w #13,%d5
	cmp.l %d6,%d5
	jhi .L3722
	tst.b %d7
	jne .L3723
	cmp.w #0,%a3
	jne .L3747
.L3736:
	move.w #1,%a3
.L3724:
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
	jls .L3708
	moveq #39,%d3
	cmp.l %d0,%d3
	jcs .L3708
.L3720:
	cmp.l #2000,%d1
	jhi .L3721
	move.l %d1,%a3
	sub.l %d2,%a3
	lea (%a1,%d2.l),%a0
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	cmp.l %d6,%d5
	jhi .L3722
	move.l %d2,%d3
	jra .L3716
.L3708:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3723:
	cmp.w #0,%a3
	jeq .L3736
	add.l %a1,%d1
	move.l %d1,40(%sp)
	moveq #0,%d2
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3727:
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jhi .L3728
.L3749:
	lea (4,%a2),%a5
.L3729:
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jhi .L3748
.L3730:
	addq.l #1,%a0
	addq.l #1,%a4
	cmp.l 40(%sp),%a0
	jeq .L3724
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jls .L3749
.L3728:
	and.l #255,%d1
	lea 4(%a2,%d1.l),%a5
	cmp.b #32,%d5
	jne .L3729
	move.l %a4,44(%sp)
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jls .L3730
.L3748:
	tst.l 44(%sp)
	jne .L3731
	move.l %a4,44(%sp)
.L3731:
	move.l 44(%sp),%a3
	cmp.w #0,%a3
	jne .L3724
	move.w #1,%a3
	jra .L3724
.L3721:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_42_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3747:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3722:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3714:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3713:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 31(%sp),18(%sp)
	move.b 35(%sp),19(%sp)
.L3751:
	moveq #0,%d0
	move.b 27(%sp),%d0
	add.l %d0,%d0
	move.w .L3754(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3754:
	.word .L3750-.L3754
	.word .L3760-.L3754
	.word .L3759-.L3754
	.word .L3758-.L3754
	.word .L3757-.L3754
	.word .L3756-.L3754
	.word .L3750-.L3754
	.word .L3755-.L3754
	.word .L3750-.L3754
.L3753:
.L3750:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3756:
	pea 201.w
	pea 45.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_32_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_33_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_34_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_35_llvm_5814831583939949865,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
.L3755:
	pea 200.w
	pea 11.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_36_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_17_llvm_5814831583939949865,36(%sp)
.L3772:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
.L3760:
	pea 255.w
	pea 29.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_11_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 255.w
	pea 37.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_12_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	tst.b 18(%sp)
	jeq .L3771
	pea 203.w
	pea 20.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_14_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_15_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3764:
	pea 206.w
	pea 11.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3773:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_17_llvm_5814831583939949865,36(%sp)
	jra .L3772
.L3759:
	pea 201.w
	pea 16.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_18_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_19_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_20_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3765
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_22_llvm_5814831583939949865,%d0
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
	pea g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_15_llvm_5814831583939949865,36(%sp)
.L3774:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
.L3758:
	pea 255.w
	pea 39.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_23_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_24_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_25_llvm_5814831583939949865,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
.L3757:
	pea 201.w
	pea 43.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_26_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_27_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_28_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_29_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_30_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_31_llvm_5814831583939949865,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add
.L3771:
	pea 200.w
	pea 5.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_13_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3773
.L3765:
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_21_llvm_5814831583939949865,%d0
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
	pea g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_c3279f8ea37228b2c93f60f488470068_15_llvm_5814831583939949865,36(%sp)
	jra .L3774
	.size	f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-540
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3776:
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
	jne .L3889
.L3778:
	movem.l -580(%a5),#23804
	unlk %a5
	rts
.L3889:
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
	jsr f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3779
	cmp.b #8,%d2
	jne .L3778
	pea 255.w
	pea 18.w
	pea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_21
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	lea (24,%sp),%sp
	moveq #2,%d0
	cmp.l 40(%a4),%d0
	jcc .L3780
	move.l 36(%a4),%a0
	move.b 2(%a0),%d4
	jeq .L3778
	and.l #255,%d4
	moveq #0,%d2
	lea f__RNvMs_NtCsazcz32V61U9_9adv_parts5panelNtB4_8Pictures8language,%a2
.L3783:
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
	jeq .L3778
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
	jne .L3783
	jra .L3778
.L3779:
	lea g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5RIGHT,%a2
	sub.l %a6,%a6
	clr.l -504(%a5)
.L3784:
	pea 14.w
	move.l %a6,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5ASKED,%a0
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
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5ASKED,%a0
	move.l (%a0),%d2
	tst.l %d2
	jeq .L3852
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
	jne .L3786
	moveq #-1,%d5
	cmp.l %d2,%d5
	jne .L3786
	move.l %d4,%d0
	add.l %d3,%d0
	lsl.l #5,%d4
	sub.l %d0,%d4
	moveq #1,%d0
	move.l %d0,-540(%a5)
	clr.l -536(%a5)
.L3787:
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
	jmi .L3792
.L3898:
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
	jlt .L3794
.L3899:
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
	jne .L3784
.L3900:
	moveq #0,%d3
	clr.l -536(%a5)
	move.l #memset,%d4
	lea (-160,%a5),%a0
	move.l %a0,-532(%a5)
	move.l %a4,-508(%a5)
.L3796:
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
.L3797:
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
.L3798:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3798
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l #160,%d0
	jhi .L3800
	cmp.l %d6,%d0
	jcs .L3800
	cmp.l -524(%a5),%d2
	jhi .L3890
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
.L3803:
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
	jne .L3804
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3803
.L3805:
	cmp.w #160,%a6
	jhi .L3891
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3892
.L3807:
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3797
.L3902:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3796
	move.l -508(%a5),%a4
	move.l -536(%a5),%d0
	add.l -504(%a5),%d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+220
	lea stack,%a0
	moveq #0,%d0
.L3799:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3893
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3799
	move.w #10240,%d0
.L3812:
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+222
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
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25,%a0
	moveq #0,%d1
.L3813:
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jne .L3814
.L3819:
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3894
.L3815:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3828
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	move.l 26(%a2),%d0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 30(%a2),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_27,%a0
	moveq #0,%d1
.L3821:
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3822
.L3827:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3895
.L3823:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3828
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
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a2
	move.w 168(%a2),%d3
	move.w 152(%a2),%d1
	clr.l -260(%a5)
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_28,%a1
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_28+38,%d4
	lea (24,%sp),%sp
	moveq #0,%d0
.L3829:
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L3830
	lea (%a5,%d0.l),%a0
	move.b (%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3830:
	addq.l #1,%a1
	cmp.l %d4,%a1
	jne .L3829
	tst.w %d1
	jne .L3831
	moveq #1,%d1
.L3831:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	mulu.w #50,%d3
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3828
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w 184(%a2),%d1
	move.w g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+226,%d0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_29,%a0
	moveq #0,%d1
.L3832:
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3833
.L3838:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3896
.L3834:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3828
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
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+222,%a0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_33,-352(%a5)
	moveq #14,%d7
	move.l %d7,-348(%a5)
	moveq #0,%d0
	move.w %a0,%d0
	move.l %d0,-344(%a5)
	clr.l -260(%a5)
	lea (-376,%a5),%a2
	lea (36,%a2),%a6
	lea (28,%sp),%sp
.L3839:
	move.l 4(%a2),%d0
	jne .L3840
.L3844:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	lea (12,%a2),%a2
	addq.l #8,%sp
	cmp.l %a2,%a6
	jne .L3839
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3828
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+220,%d1
	move.w g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+224,%d0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_34,%a0
	moveq #0,%d1
.L3845:
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3846
.L3851:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3897
.L3847:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3828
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
.L3852:
	clr.l -540(%a5)
	moveq #0,%d4
	moveq #32,%d7
	move.l %d7,-536(%a5)
.L3785:
	tst.l %d3
	jne .L3787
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
	jpl .L3898
.L3792:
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
	jge .L3899
.L3794:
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
	jne .L3784
	jra .L3900
.L3786:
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
	jeq .L3788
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
	jeq .L3789
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w %d3,%a0
	move.l %a0,-(%sp)
	jsr __modsi3
	addq.l #8,%sp
	add.l %d0,%d5
.L3789:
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
	jra .L3785
.L3788:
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
	jra .L3785
.L3892:
	move.l %a3,%d1
	add.l %d3,%d1
.L3808:
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jne .L3901
.L3809:
	addq.l #1,%a3
	cmp.l %d1,%a3
	jeq .L3807
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jeq .L3809
.L3901:
	addq.l #1,-536(%a5)
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3797
	jra .L3902
.L3804:
	addq.l #1,-536(%a5)
	jra .L3805
.L3893:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+222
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
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 18(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25,%a0
	moveq #0,%d1
	jra .L3813
.L3814:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3817:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3818
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3818:
	cmp.l %d1,%a0
	jne .L3817
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3815
.L3894:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jeq .L3819
	jra .L3814
.L3822:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3825:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3826
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3826:
	cmp.l %d1,%a0
	jne .L3825
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3823
.L3895:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3827
	jra .L3822
.L3833:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3836:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3837
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3837:
	cmp.l %d1,%a0
	jne .L3836
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3834
.L3896:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3838
	jra .L3833
.L3840:
	move.l (%a2),%a1
	move.l %a1,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3842:
	addq.l #1,%a1
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3843
	lea (%a5,%d0.l),%a0
	move.b -1(%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3843:
	cmp.l %d1,%a1
	jne .L3842
	jra .L3844
.L3846:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3849:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3850
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3850:
	cmp.l %d1,%a0
	jne .L3849
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3847
.L3897:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3851
	jra .L3846
.L3891:
	pea g_anon_feec2ae1b0add13e32a881d720988751_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3890:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3800:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3780:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3828:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L3904:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L3905
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L3905
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L3910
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
.L3905:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3910:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game:
	link.w %a5,#-48
	movem.l #12322,-(%sp)
	move.l 8(%a5),%a2
	move.b 23(%a5),%d3
.L3912:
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
	jeq .L3932
	move.l 74(%a2),%d0
	move.w #2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
	cmp.l -48(%a5),%d0
	jne .L3914
	move.b 73(%a2),%d0
.L3915:
	cmp.b #1,%d1
	jne .L3925
.L3935:
	cmp.b %d0,%d3
	jeq .L3933
.L3925:
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
.L3918:
	move.w %d2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+14
	movem.l -64(%a5),#17420
	unlk %a5
	rts
.L3932:
	move.w #2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
.L3914:
	tst.l 12(%a5)
	jne .L3927
	tst.l 16(%a5)
	jeq .L3934
	move.l 16(%a5),%a0
	move.w #14,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d0
	move.l %d0,-12(%a5)
	lea (-12,%a5),%a0
	move.l 16(%a5),%a1
	move.l -12(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d1
	move.l %d1,-16(%a5)
	lea (-16,%a5),%a0
	move.l 16(%a5),%a1
	move.l -16(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jne .L3922
	move.l 16(%a5),%a0
	move.l 32(%a0),%d1
	seq %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jne .L3924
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
.L3921:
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
	jne .L3925
.L3936:
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 22.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-38,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-38(%a5)
	jne .L3925
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 33.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-36,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-36(%a5)
	jne .L3925
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 44.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-34,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-34(%a5)
	jne .L3925
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 55.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-32,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-32(%a5)
	jne .L3925
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 66.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-30,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-30(%a5)
	jne .L3925
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 77.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-28,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-28(%a5)
	jne .L3925
	pea 512.w
	move.l -44(%a5),-(%sp)
	pea 88.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	lea (-26,%a5),%a0
	jsr (%a6)
	lea (20,%sp),%sp
	cmp.b #-1,-26(%a5)
	jne .L3925
	move.l 82(%a2),-(%sp)
	move.l 78(%a2),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	pea 512.w
	move.l -44(%a5),-(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	jsr f__RINvNtCsdOJKnJE3oxg_10amiga_bare5parts5whichNtNtCsazcz32V61U9_9adv_parts4disk4KindECscG0JBnaBJ0q_10amiga_game
	lea (32,%sp),%sp
	cmp.l #65535,%d0
	jhi .L3925
	move.l %d0,%d1
	lsr.l #8,%d1
	move.w %d0,72(%a2)
	move.l -48(%a5),74(%a2)
	cmp.b #1,%d1
	jne .L3925
	jra .L3935
.L3927:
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
	jne .L3925
	jra .L3936
.L3933:
	move.b %d0,94(%a2)
	moveq #1,%d0
	move.w %d2,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+14
	movem.l -64(%a5),#17420
	unlk %a5
	rts
.L3934:
	move.w #0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L3918
.L3922:
	move.w #0,g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+4
.L3924:
	move.l 16(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	clr.w %d2
	move.b 94(%a2),%d2
	clr.b %d0
	jra .L3918
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game
	.section	.text.f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game, @function
f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game:
	lea (-32,%sp),%sp
	movem.l #8244,-(%sp)
	move.l %a0,%a2
	move.l 52(%sp),%a5
	move.b 71(%sp),18(%sp)
.L3938:
	move.l 60(%sp),-(%sp)
	move.l 82(%a5),-(%sp)
	move.l 78(%a5),-(%sp)
	lea (44,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.b 61(%sp),%d2
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L3941
	move.l 32(%sp),22(%sp)
	tst.b 18(%sp)
	jne .L3942
	move.l 36(%sp),18(%sp)
	clr.b 27(%sp)
	btst #0,46(%sp)
	jeq .L3942
	moveq #0,%d0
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
.L3939:
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3941:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3942:
	move.l 22(%sp),18(%sp)
	move.b #1,27(%sp)
	moveq #0,%d0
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
	jra .L3939
	.size	f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game, .-f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5begin_llvm_8271731016501431588,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5begin_llvm_8271731016501431588, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5begin_llvm_8271731016501431588:
	link.w %a5,#-24
	movem.l #12346,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L3947:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a4
	move.l 88(%a4),-(%sp)
	move.l 84(%a4),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%a0
	move.b -6(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #5,%d1
	jeq .L3948
	cmp.b #10,%d1
	jeq .L3948
	sub.l %a1,%a1
.L3949:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L3950
	move.w %d2,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 8(%a5),%a4
	lea 104(%a4,%d0.l),%a3
	tst.l (%a3)
	jeq .L3993
.L3952:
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
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L3957
.L3994:
	move.b -17(%a5),-23(%a5)
.L3958:
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3948:
	move.b -2(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a1
	jeq .L3949
	move.l -16(%a5),%a0
	jra .L3949
.L3993:
	move.l %a0,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	cmp.b #8,%d1
	jeq .L3954
	cmp.b #9,%d1
	jeq .L3954
	move.l 12(%a5),%a4
	move.l 30(%a4),%a0
	move.l 26(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3955
	move.l 12(%a5),%a6
	move.l 22(%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,30(%a6)
	tst.l %d1
	jeq .L3955
.L3990:
	move.l %d1,%d0
	add.l %a0,%d0
.L3959:
	move.l %d0,(%a3)
.L3995:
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
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L3994
.L3957:
	move.l 8(%a5),%a4
	move.w #1,(%a4)
	move.l %d2,2(%a4)
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3954:
	move.l 12(%a5),%a6
	move.l 18(%a6),%a0
	move.l 14(%a6),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3960
	move.l 12(%a5),%a6
	move.l 10(%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,18(%a6)
	tst.l %d1
	jne .L3990
.L3960:
	move.l 12(%a5),%a6
	move.l 22(%a6),%d1
	cmp.l #2097151,%d1
	jhi .L3962
	move.l 30(%a6),%a0
	move.l 26(%a6),%d3
	sub.l %a0,%d3
	cmp.l %d0,%d3
	jcs .L3962
	add.l %a0,%d0
	move.l %d0,30(%a6)
	tst.l %d1
	jne .L3990
.L3962:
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
.L3955:
	move.l 12(%a5),%a4
	move.l 18(%a4),%a0
	move.l 14(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3962
	move.l 12(%a5),%a4
	move.l 10(%a4),%d1
	add.l %a0,%d0
	move.l %d0,18(%a4)
	tst.l %d1
	jeq .L3962
	move.l %d1,%d0
	add.l %a0,%d0
	move.l %d0,(%a3)
	jra .L3995
.L3950:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5begin_llvm_8271731016501431588, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5begin_llvm_8271731016501431588
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-64
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
	move.l 12(%a5),-56(%a5)
.L3997:
	tst.w (%a2)
	jne .L3998
	move.l 84(%a2),-52(%a5)
	move.l 88(%a2),-48(%a5)
	moveq #9,%d0
	cmp.l -48(%a5),%d0
	jcc .L3999
	move.l -52(%a5),%a0
	move.b 9(%a0),%d0
	jne .L4049
.L4000:
	move.b 360(%a2),%d0
	and.b #1,%d0
	clr.b 360(%a2)
	tst.b %d0
	jeq .L3996
	move.l -56(%a5),%a0
	tst.l 2(%a0)
	jne .L3996
	move.l 6(%a0),%d0
	jeq .L3996
	move.l %d0,8(%a5)
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	jra (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
.L3998:
	clr.l -(%sp)
	pea 1024.w
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588
	lea (16,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L3996
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L4021:
.L3996:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4049:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	lea (424,%a2),%a0
	move.l %a0,-60(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	clr.l -64(%a5)
.L4002:
	move.l -64(%a5),%d2
	addq.l #1,-64(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L4050
.L4004:
	cmp.l %d2,%d1
	jeq .L4000
.L4003:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jne .L4002
.L4009:
	pea g_anon_feec2ae1b0add13e32a881d720988751_3_llvm_8271731016501431588
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4050:
	tst.b -64(%a0)
	jne .L4004
	move.l %d2,-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4022
	cmp.b #9,%d0
	jne .L4051
	btst #0,102(%a2)
	jeq .L4023
	move.b -5(%a5),%d0
	cmp.b 103(%a2),%d0
	jeq .L4024
.L4023:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L4005:
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jls .L4007
	move.b 102(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 103(%a2),-35(%a5)
	move.l -60(%a5),%a0
	add.l -64(%a5),%a0
	move.l %a0,-60(%a5)
.L4008:
	moveq #63,%d0
	cmp.l -64(%a5),%d0
	jeq .L4009
	move.l -60(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-60(%a5)
	and.l #255,%d0
	cmp.l -64(%a5),%d0
	jeq .L4052
.L4010:
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4008
.L4007:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 356(%a2),%d0
	jcs .L3996
	move.l %d2,-(%sp)
	move.l -56(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5begin_llvm_8271731016501431588
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L3996
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L4019
	lea (%a2,%d2.l),%a0
	tst.b 361(%a0)
	jne .L3996
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,356(%a2)
.L4016:
	move.l -72(%a5),%d2
	move.l -68(%a5),%a2
	unlk %a5
	rts
.L4051:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L4005
.L4052:
	move.l -60(%a5),%a0
	tst.b -64(%a0)
	jne .L4010
	move.l -64(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L4025
	cmp.b #9,%d0
	jne .L4026
	tst.b -36(%a5)
	jeq .L4028
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L4053
.L4028:
	moveq #3,%d0
.L4013:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L4010
	move.l %d1,-40(%a5)
	addq.l #1,-64(%a5)
	move.l -44(%a5),%d0
	cmp.l -64(%a5),%d0
	jne .L4008
	jra .L4007
.L4024:
	clr.l -40(%a5)
	jra .L4005
.L4053:
	moveq #0,%d0
.L4011:
	cmp.l -40(%a5),%d0
	jge .L4013
	move.l -64(%a5),%d2
	jra .L4013
.L4022:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L4005
.L4026:
	moveq #2,%d0
	jra .L4011
.L4025:
	moveq #1,%d0
	jra .L4011
.L4019:
	pea g_anon_feec2ae1b0add13e32a881d720988751_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3999:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L4055:
	moveq #0,%d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L4056
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L4078
	move.l %a5,%d0
	add.l #361,%d0
	add.l 28(%sp),%d0
	move.l %d0,6(%sp)
.L4060:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L4061
	cmp.b #2,%d0
	jeq .L4062
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L4079
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5begin_llvm_8271731016501431588
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L4060
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	moveq #0,%d0
.L4070:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4056:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	moveq #0,%d0
	jra .L4070
.L4061:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588
	addq.l #8,%sp
	tst.l %d0
	jeq .L4080
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L4062:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	moveq #0,%d0
	jra .L4070
.L4079:
	pea 1.w
	pea 11264.w
	move.l 40(%sp),-(%sp)
	move.l 40(%sp),-(%sp)
	lea (26,%sp),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588
	lea (16,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L4060
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	moveq #0,%d0
	jra .L4070
.L4080:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	moveq #0,%d0
	jra .L4070
.L4078:
	pea g_anon_feec2ae1b0add13e32a881d720988751_7_llvm_8271731016501431588
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L4082:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4free
	move.b %d0,%d3
	lea (20,%sp),%sp
	jeq .L4116
.L4081:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4116:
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
	jeq .L4081
	move.l 50(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 50(%sp),%d0
	jcc .L4084
	moveq #64,%d0
	move.l %d0,78(%sp)
.L4084:
	move.l 8(%a6),84(%sp)
	move.l (%a6),%a4
	move.l 4(%a6),%d4
	move.l %d2,74(%sp)
	lea (224,%sp),%a3
	move.l %d2,%a2
	moveq #0,%d6
	move.l 84(%sp),%d7
	sub.l %d2,%d7
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far,%a5
	move.l %a6,66(%sp)
	move.l %d7,%a6
	move.l 70(%sp),%d7
.L4085:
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
	jne .L4085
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
.L4086:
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
.L4083:
.L4087:
	cmp.l %d3,%d4
	jls .L4088
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L4088
	move.l (%a2),%d0
	addq.l #4,%a2
	moveq #0,%d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L4093
	cmp.l %d5,%d6
	jeq .L4091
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
	jcc .L4092
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L4093
.L4091:
	move.b 96(%sp,%d5.l),%d0
	jeq .L4117
	cmp.b #1,%d0
	jeq .L4097
.L4093:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L4087
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 88(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L4086
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L4117:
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
	jeq .L4096
	move.b #1,96(%sp,%d5.l)
.L4097:
	move.b (%a3),%d0
	jeq .L4118
	cmp.b #1,%d0
	jne .L4093
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4093
.L4096:
	move.b #2,96(%sp,%d5.l)
	jra .L4093
.L4118:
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
	jeq .L4119
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L4093
.L4119:
	move.b #2,(%a3)
	jra .L4093
.L4088:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4092:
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
.L4121:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4141
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L4123
.L4126:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L4124:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L4123:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4142
	clr.w -84(%a5)
.L4125:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4143
.L4133:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4127:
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
	jeq .L4130
	moveq #0,%d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4131:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map4lead
	lea (24,%sp),%sp
	tst.b %d0
	jne .L4124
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
	jne .L4131
.L4130:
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
.L4143:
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
	jne .L4124
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4127
.L4142:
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
	jeq .L4126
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
	jeq .L4133
	jra .L4143
.L4141:
	pea g_anon_b85215ae8d6b7898386600af2b578148_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4145:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4146
	move.l %d5,%d0
.L4146:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4144
	cmp.l %d0,%d4
	jcc .L4144
.L4149:
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a2,%d1
	add.l #2000,%d1
	add.l %d1,%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4150
.L4154:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	moveq #0,%d2
	move.w %a1,%d2
	moveq #0,%d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4151
	cmp.w #2000,%d1
	jhi .L4151
	cmp.l %d2,%d3
	jeq .L4166
	cmp.b #32,(%a2,%d2.l)
	jne .L4144
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4144
	cmp.l %d4,%d0
	jhi .L4154
.L4144:
	movem.l (%sp)+,#1084
	rts
.L4150:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4166:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_43_llvm_5814831583939949865
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4151:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_45_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear:
	lea (-28,%sp),%sp
	movem.l #8230,-(%sp)
.L4168:
	clr.l -(%sp)
	moveq #0,%d0
	move.b 59(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 60(%sp),-(%sp)
	lea (54,%sp),%a5
	move.l %a5,%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588
	lea (16,%sp),%sp
	btst #0,39(%sp)
	jne .L4190
.L4170:
.L4167:
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4190:
	move.l 40(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588
	addq.l #8,%sp
	move.l %d0,%a2
	move.l %d1,18(%sp)
	cmp.w #0,%a2
	jeq .L4167
	moveq #4,%d1
	move.l %d1,38(%sp)
	move.l 38(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4171
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4191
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
	jhi .L4192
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
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+28,%d1
	jeq .L4179
	move.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+42,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4180
	sub.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+24,%d1
	sub.w g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER+38,%a0
	cmp.w %a0,%d1
	jhi .L4193
	sub.l %a5,%a5
	lea (16,%a5),%a5
.L4174:
.L4177:
	tst.b %d0
	jeq .L4181
.L4194:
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
.L4178:
	add.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER,%a5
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
.L4171:
	moveq #4,%d0
	move.l %d0,34(%sp)
	lea (34,%sp),%a0
	move.l 34(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4179:
	move.w #16,%a5
	tst.b %d0
	jne .L4194
.L4181:
	moveq #2,%d0
	move.l #__udivsi3,30(%sp)
	add.l #g__RNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine6PLAYER,%a5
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
	jra .L4171
.L4180:
	move.w #30,%a5
	jra .L4177
.L4193:
	move.w #14,%a5
	lea (16,%a5),%a5
	jra .L4177
.L4191:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4192:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4196:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4197
	cmp.l %a1,%d0
	jcc .L4199
	move.b (%a0,%d0.l),%d3
.L4201:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4202:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4203
.L4208:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4204:
.L4197:
	cmp.l %a1,%d0
	jcs .L4200
.L4199:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4208
.L4203:
	btst #0,%d1
	jeq .L4209
.L4205:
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
.L4210:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4200:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4202
.L4209:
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
	jra .L4210
	.size	f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, .-f__RINvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to:
	lea (-84,%sp),%sp
	movem.l #15422,-(%sp)
	move.l %a0,%d4
	move.l 124(%sp),%a0
	move.w 134(%sp),%a2
	move.w 138(%sp),%a3
	move.b 143(%sp),39(%sp)
	move.b 147(%sp),%d0
	move.w %d0,%a4
.L4212:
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
	jne .L4213
.L4227:
	clr.w %d0
.L4214:
	move.l %d4,%a0
	move.w %d0,(%a0)
	move.l %d5,2(%a0)
	move.l %d4,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4213:
	move.l 2324(%a0),%d2
	move.l 2328(%a0),%d3
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	lea (98,%sp),%a5
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w 110(%sp),%d0
	lea (16,%sp),%sp
	cmp.l %d3,%d0
	jhi .L4238
	sub.l %d0,%d3
	move.l %d3,-(%sp)
	move.l %d2,%a0
	pea (%a0,%d0.l)
	move.l %a5,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	lea (36,%sp),%sp
	move.w %a4,%d0
	tst.b %d0
	jeq .L4216
	btst #0,79(%sp)
	jne .L4217
	btst #0,73(%sp)
	jne .L4239
	tst.w 66(%sp)
	jeq .L4226
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4225:
	cmp.w %a2,%d0
	jne .L4226
	cmp.w %a3,%d1
	jeq .L4216
.L4226:
	move.w #1,78(%sp)
	move.w %a2,80(%sp)
	move.w %a3,82(%sp)
.L4216:
	lea (46,%sp),%a2
	move.l 66(%sp),(%a2)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	lea (40,%sp),%a4
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next,%a3
.L4219:
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4220
	cmp.w 42(%sp),%d2
	jne .L4221
	cmp.w 44(%sp),%d3
	jeq .L4219
.L4221:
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
.L4220:
	move.w #2,(%a6)
	cmp.b #-1,39(%sp)
	jeq .L4227
	move.b 39(%sp),71(%a6)
	clr.w %d0
	jra .L4214
.L4217:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4225
.L4239:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4225
.L4238:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #15934,-(%sp)
	move.l 192(%sp),%a5
	move.b 199(%sp),%d5
	move.b 203(%sp),%d4
.L4241:
	cmp.b #2,%d5
	jeq .L4272
	move.l 538(%a5),%d2
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_16,50(%sp)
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
	lea f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4244:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4244
	moveq #50,%d3
	add.l %sp,%d3
.L4245:
	move.l 530(%a5),%a4
	addq.l #2,%a4
	move.l 530(%a5),%a3
	addq.l #6,%a3
	tst.l (%a4)
	jne .L4251
	move.l (%a3),%d0
	jeq .L4251
	move.l %d0,-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L4251:
	move.l 534(%a5),%d6
	addq.l #6,%d6
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game,%a6
.L4252:
	move.w #50,%a0
.L4254:
	move.l (%a5),%d1
.L4253:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4253
	subq.l #1,%a0
	cmp.w #0,%a0
	jne .L4254
	cmp.b #2,%d5
	jne .L4255
	move.l %d4,-(%sp)
	move.l (%a3),-(%sp)
	move.l (%a4),-(%sp)
	move.l %d6,-(%sp)
	jsr (%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a1
	lea (16,%sp),%sp
.L4256:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5parts4SEEN+24,%a0
	jne .L4256
	tst.b %d0
	jeq .L4252
.L4255:
	move.w #0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+254
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_17,40(%sp)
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
.L4257:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4257
	movem.l (%sp)+,#31868
	lea (148,%sp),%sp
	rts
.L4272:
	lea (104,%sp),%a3
	pea 84.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_14,%a0
	lea (12,%sp),%sp
	moveq #0,%d0
.L4243:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4246
	move.b (%a0),104(%sp,%d0.l)
	move.l 184(%sp),%d0
	addq.l #1,%d0
	move.l %d0,184(%sp)
.L4246:
	addq.l #1,%a0
	cmp.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_14+12,%a0
	jne .L4243
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a3,-(%sp)
	jsr (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 192(%sp),%d0
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_15,%a0
	addq.l #8,%sp
.L4247:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4248
	move.b (%a0),104(%sp,%d0.l)
	move.l 184(%sp),%d0
	addq.l #1,%d0
	move.l %d0,184(%sp)
.L4248:
	addq.l #1,%a0
	cmp.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_15+16,%a0
	jne .L4247
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4273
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
	lea f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #50,%d3
	add.l %sp,%d3
.L4250:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4250
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+254
	jra .L4245
.L4273:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L4275:
	move.l 530(%a2),%a0
	clr.l -(%sp)
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	move.l 534(%a2),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4lookCscG0JBnaBJ0q_10amiga_game
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L4279
.L4276:
	move.l (%sp)+,%a2
	rts
.L4279:
	clr.l -(%sp)
	pea 2.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l (%sp)+,%a2
	rts
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d2,-(%sp)
	move.b 19(%a5),%d0
	move.w 22(%a5),-168(%a5)
.L4281:
	cmp.b #7,%d0
	jhi .L4287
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
	jeq .L4287
	move.w -168(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,-163(%a5)
	jeq .L4283
	cmp.b #2,%d2
	jne .L4287
	cmp.b #7,-167(%a5)
	jhi .L4287
	move.w -168(%a5),%d2
	and.w #255,%d2
	mulu.w #74,%d2
	add.l %d2,%a0
	move.l %a0,-162(%a5)
	cmp.b 70(%a0),%d1
	jeq .L4354
.L4285:
.L4286:
.L4287:
	moveq #2,%d0
.L4288:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4283:
	move.l 12(%a5),%a0
	move.l 2324(%a0),-166(%a5)
	move.l 2328(%a0),-174(%a5)
	and.l #255,%d1
	move.l %d1,-(%sp)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	pea -114(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -102(%a5),%d0
	lea (16,%sp),%sp
	cmp.b -167(%a5),%d0
	jhi .L4287
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4287
	move.w -168(%a5),%d2
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -174(%a5),-(%sp)
	move.l -166(%a5),-(%sp)
	pea -60(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	move.w -60(%a5),%d1
	move.w -58(%a5),%d0
	move.w %d1,%a0
	lea (-2048,%a0),%a0
	lea (16,%sp),%sp
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4355
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4295:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4296
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4297:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4357:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4354:
	cmp.b -167(%a5),%d0
	jne .L4356
	move.l -146(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4361:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4296:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4357
.L4355:
	lsl.w #4,%d1
	jra .L4295
.L4356:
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	move.l %d0,%d1
	lsl.l #3,%d1
	add.l %d0,%d1
	lsl.l #6,%d1
	move.l %d1,-142(%a5)
	move.l %d1,%d0
	jmi .L4358
.L4299:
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
	jlt .L4359
	move.l -146(%a5),%d1
.L4300:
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
	jgt .L4301
	move.l -174(%a5),%d1
	add.l %d1,%d1
	move.l -174(%a5),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jle .L4301
	move.w -132(%a5),%a1
	move.l %a1,-118(%a5)
	sub.l -126(%a5),%a1
	move.l %a1,-122(%a5)
	jmi .L4360
	move.l -122(%a5),%a1
.L4302:
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %a1,%d0
	cmp.l %d0,%d1
	jle .L4301
	move.w -162(%a5),%d2
	cmp.w -134(%a5),%d2
	jne .L4337
	move.w -132(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4337
	st -163(%a5)
.L4303:
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4369:
	clr.b %d0
	jra .L4361
.L4358:
	add.l #255,%d0
	jra .L4299
.L4301:
	move.l -154(%a5),-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -150(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -158(%a5),%d0
	jhi .L4362
	move.l -158(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -150(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -146(%a5)
	jlt .L4363
.L4311:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-67(%a5)
	jeq .L4312
	move.w -66(%a5),-174(%a5)
	move.w -64(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
.L4315:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -154(%a5),-(%sp)
	clr.w -(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-154(%a5)
	move.l -142(%a5),%d0
	jmi .L4364
.L4316:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jlt .L4365
.L4322:
	move.w -162(%a5),%d2
	cmp.w -174(%a5),%d2
	jne .L4338
	move.w -170(%a5),%d2
	cmp.w -158(%a5),%d2
	jne .L4338
	st -163(%a5)
.L4323:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4367:
	clr.b %d0
	jra .L4361
.L4364:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jge .L4322
	jra .L4365
.L4363:
	move.l -174(%a5),%d2
	neg.l %d2
	move.l %d2,-138(%a5)
	jra .L4311
.L4365:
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
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map5route
	lea (24,%sp),%sp
	btst #0,-87(%a5)
	jeq .L4318
	move.w -86(%a5),-134(%a5)
	move.w -84(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
.L4321:
	move.w -170(%a5),-(%sp)
	clr.w -(%sp)
	move.w -122(%a5),-(%sp)
	clr.w -(%sp)
	move.l -150(%a5),-(%sp)
	move.l -146(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	add.l -142(%a5),%d0
	cmp.l -154(%a5),%d0
	jge .L4322
	move.w -132(%a5),-158(%a5)
	move.w -134(%a5),-174(%a5)
	jra .L4322
.L4312:
	btst #0,-73(%a5)
	jeq .L4314
	move.w -72(%a5),-174(%a5)
	move.w -70(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4315
.L4338:
	move.w -174(%a5),%a1
	move.l -130(%a5),%d1
	sub.l %a1,%d1
	move.w -158(%a5),%a0
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4366
	tst.l %d0
	jlt .L4329
	cmp.l %d1,%d0
	jls .L4336
.L4327:
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
.L4368:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4367
.L4329:
	sub.l -126(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4327
.L4336:
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4367
.L4314:
	btst #0,-79(%a5)
	jeq .L4333
	move.w -78(%a5),-174(%a5)
	move.w -76(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4315
.L4359:
	move.l -130(%a5),%d1
	sub.l %a0,%d1
	jra .L4300
.L4333:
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4walkNtB2_4Spot3far
	lea (16,%sp),%sp
	move.l %d0,-154(%a5)
	move.l -142(%a5),%d0
	jpl .L4316
	jra .L4364
.L4366:
	sub.l -130(%a5),%a1
	tst.l %d0
	jlt .L4326
	cmp.l %d0,%a1
	jcc .L4323
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4368
.L4318:
	btst #0,-93(%a5)
	jeq .L4320
	move.w -92(%a5),-134(%a5)
	move.w -90(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4321
.L4320:
	btst #0,-99(%a5)
	jeq .L4321
	move.w -98(%a5),-134(%a5)
	move.w -96(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4321
.L4360:
	move.l -126(%a5),%a1
	sub.l -118(%a5),%a1
	jra .L4302
.L4326:
	sub.l -126(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4323
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4368
.L4337:
	move.l -130(%a5),%d0
	sub.l %a0,%d0
	move.l -126(%a5),%d1
	sub.l -118(%a5),%d1
	tst.l %d0
	jlt .L4305
	move.l %d0,-146(%a5)
.L4305:
	tst.l %d1
	jlt .L4306
	move.l %d1,-122(%a5)
.L4306:
	move.l -146(%a5),%d2
	cmp.l -122(%a5),%d2
	jcc .L4307
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4369
.L4307:
	tst.l %d0
	jlt .L4303
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4369
.L4362:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval:
	lea (-44,%sp),%sp
	movem.l #14398,-(%sp)
	move.l 80(%sp),%a6
	move.l 88(%sp),%a2
.L4371:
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
	jls .L4385
	move.l (%a2),%a3
	sub.l %a5,%a5
	move.l #.L4377,%a4
.L4417:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4374
	cmp.b #8,%d0
	jhi .L4375
	and.l #255,%d0
	add.l %d0,%d0
	move.w (%a4,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4377:
	.word .L4374-.L4377
	.word .L4384-.L4377
	.word .L4383-.L4377
	.word .L4382-.L4377
	.word .L4381-.L4377
	.word .L4380-.L4377
	.word .L4379-.L4377
	.word .L4378-.L4377
	.word .L4376-.L4377
.L4374:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#31772
	lea (44,%sp),%sp
	rts
.L4378:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4385
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4434
.L4386:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4408
	move.w %a5,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea 44(%sp,%d1.l),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4407:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4417
.L4385:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4379:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4385
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4435
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a6,%d0.l),%d0
	addq.l #3,%d3
	move.l %d3,8(%a2)
	cmp.l %d1,%d2
	jls .L4385
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	jra .L4386
.L4383:
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d3
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d1
	swap %d3
	clr.w %d3
	move.l %d3,%d0
	or.w %d1,%d0
	addq.l #8,%sp
	jra .L4386
.L4384:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4385
	move.b (%a3,%a0.l),%d0
	ext.w %d0
	ext.l %d0
	jra .L4386
.L4376:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d4
	cmp.l %d0,%d4
	jcs .L4436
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
	jhi .L4417
	jra .L4385
.L4381:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4385
	moveq #0,%d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4386
.L4380:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4385
	move.b (%a3,%a0.l),%d1
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L4437
	lea (%a6,%d0.l),%a0
	moveq #0,%d0
	move.b 1680(%a0),%d0
	jra .L4386
.L4382:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4385
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4438
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea (%a6,%d0.l),%a0
	move.l 1776(%a0),%d0
	jra .L4386
.L4375:
	lea (-2,%a5),%a0
	moveq #7,%d3
	cmp.l %a0,%d3
	jcs .L4429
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
	jhi .L4398
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4400(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4400:
	.word .L4406-.L4400
	.word .L4405-.L4400
	.word .L4404-.L4400
	.word .L4403-.L4400
	.word .L4402-.L4400
	.word .L4401-.L4400
	.word .L4399-.L4400
.L4434:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	moveq #0,%d0
	move.b %d1,%d0
	jra .L4386
.L4401:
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
	jhi .L4417
	jra .L4385
.L4399:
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
	jmi .L4431
.L4412:
	subq.l #1,%a5
.L4439:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4417
	jra .L4385
.L4406:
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
	jhi .L4417
	jra .L4385
.L4405:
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
	jhi .L4417
	jra .L4385
.L4404:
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
	jhi .L4417
	jra .L4385
.L4403:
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
	jhi .L4417
	jra .L4385
.L4402:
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
	jhi .L4417
	jra .L4385
.L4398:
	move.l %d3,%d0
	sub.l %a1,%d0
	move.l %a1,%d4
	eor.l %d3,%d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	eor.l %d0,%d4
	not.l %d4
	and.l 40(%sp),%d4
	jpl .L4412
.L4431:
	move.l %d3,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4439
.L4429:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4408:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4438:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4437:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4436:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4435:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-940
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4441:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d2
	jeq .L4530
	lea (2341,%a0),%a1
	clr.b -909(%a5)
	clr.b -910(%a5)
	clr.b %d5
	move.l #-552,%d3
	add.l %a5,%d3
	move.l %d3,-894(%a5)
.L4443:
	move.b 2340(%a0),%d1
	cmp.b #31,%d1
	jhi .L4444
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
	jeq .L4445
	cmp.b #1,%d0
	jls .L4447
	move.b %d3,%d6
	subq.b #2,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4450(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4450:
	.word .L4454-.L4450
	.word .L4453-.L4450
	.word .L4447-.L4450
	.word .L4452-.L4450
	.word .L4451-.L4450
	.word .L4449-.L4450
.L4447:
	move.w %d3,504(%a6)
.L4460:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4443
.L4445:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -910(%a5)
	jeq .L4440
	tst.b -909(%a5)
	jeq .L4593
.L4442:
.L4440:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4451:
	btst #0,502(%a6)
	jeq .L4460
	cmp.b 503(%a6),%d3
	jne .L4460
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4443
	jra .L4445
.L4452:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4462
	tst.b %d0
	jne .L4594
.L4544:
	moveq #0,%d0
.L4527:
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
.L4611:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4443
	jra .L4445
.L4453:
	move.l 534(%a6),%d2
	moveq #0,%d3
	move.b %d6,%d3
	cmp.b #-1,%d6
	jne .L4595
	move.b #1,-909(%a5)
.L4458:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4608:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4443
	jra .L4445
.L4454:
	cmp.w #2,222(%a6)
	jeq .L4467
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4596
.L4467:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4457
	cmp.b 498(%a6),%d6
	jne .L4457
.L4468:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4462
	tst.b %d0
	jne .L4597
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4522
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4524
.L4543:
	moveq #0,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4613:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4443
	jra .L4445
.L4449:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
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
	jne .L4443
	jra .L4445
.L4457:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_Cs8DWOdZIJEbT_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),-890(%a5)
	move.w %d6,%d0
	lsl.w #8,%d0
	or.w #255,%d0
	move.w %d0,-912(%a5)
	moveq #0,%d3
	move.b %d6,%d3
	move.l %d3,-920(%a5)
	lea (16,%sp),%sp
	move.b %d6,-899(%a5)
.L4469:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -920(%a5),-(%sp)
	pea 6.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -828(%a5)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need
	move.l -828(%a5),-936(%a5)
	lea (24,%sp),%sp
	jeq .L4598
	move.l -824(%a5),-924(%a5)
	moveq #1,%d0
	cmp.l -924(%a5),%d0
	jcc .L4522
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4255,%d0
	jls .L4474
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
	jeq .L4474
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
	jcs .L4474
	move.l 578(%a6),%a4
	add.l %a1,%d0
	move.l %d0,586(%a6)
	cmp.w #0,%a4
	jeq .L4474
	lsr.l #4,%d1
	move.w %d1,%d7
	mulu.w #1800,%d7
	add.l #1808,%d7
	move.l 582(%a6),%a0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l %d7,%d2
	jcs .L4474
	move.l %d0,%d5
	add.l %d7,%d5
	move.l %a0,%d2
	sub.l %d5,%d2
	cmp.l %d7,%d2
	jcs .L4599
	add.l %d5,%d7
	move.l %a0,%d2
	sub.l %d7,%d2
	cmp.l #4319,%d2
	jls .L4600
	move.l %d7,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1151,%d2
	jls .L4601
	move.l %d7,%d3
	add.l #5472,%d3
	sub.l %d3,%a0
	cmp.w #28671,%a0
	jhi .L4532
	cmp.w #24575,%a0
	jhi .L4533
	cmp.w #20479,%a0
	jhi .L4534
	cmp.w #16383,%a0
	jhi .L4535
	cmp.w #12287,%a0
	jhi .L4536
	cmp.w #8191,%a0
	jls .L4602
	move.l #8192,%d6
	move.w #13664,%a0
.L4483:
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d5.l),%a1
	move.l %a1,%d4
	move.l %a4,%d5
	add.l %d7,%d5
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
.L4484:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4484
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
	move.l %d6,-246(%a5)
	clr.l -242(%a5)
	clr.l -238(%a5)
	move.l %d5,-234(%a5)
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
	jcc .L4485
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),-932(%a5)
	tst.b %d0
	jne .L4603
	moveq #84,%d7
	add.l -932(%a5),%d7
	moveq #88,%d6
	add.l -932(%a5),%d6
	move.l #f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game,-898(%a5)
.L4491:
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
	move.w -880(%a5),%d6
	lea (20,%sp),%sp
	jeq .L4492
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
	jcs .L4474
	move.l 578(%a6),%d0
	add.l %a0,%d1
	move.l %d1,586(%a6)
	tst.l %d0
	jeq .L4474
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
.L4492:
	move.l %a6,-(%sp)
	move.l -924(%a5),-(%sp)
	move.l -936(%a5),-(%sp)
	jsr f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCscG0JBnaBJ0q_10amiga_game4playNtBX_4Play4show0EBZ_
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
	move.w #1,%a4
	moveq #0,%d0
	cmp.w #2,%d3
	jeq .L4495
.L4607:
	muls.w #22,%d0
	lea (-772,%a5),%a1
	lea (%a1,%d0.l),%a0
	move.l 2(%a0),-924(%a5)
	move.l 10(%a0),%d7
	move.l 14(%a0),-932(%a5)
	move.l 18(%a0),%d5
	move.l %d1,%d3
	addq.l #1,%d3
	move.l %d3,-908(%a5)
	move.l %d3,-684(%a5)
	move.l 534(%a6),%a2
	move.l 530(%a6),%d2
	tst.l %d1
	jeq .L4496
	move.b -916(%a5),%d4
	neg.b %d4
.L4497:
	moveq #0,%d3
	move.b %d4,%d3
	move.l %d3,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %a2,-(%sp)
	lea (-874,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588
	lea (16,%sp),%sp
	btst #0,-873(%a5)
	jeq .L4538
	move.l -872(%a5),-928(%a5)
	lea __mulsi3,%a3
	move.l -932(%a5),-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	addq.l #4,%sp
	move.l %d5,(%sp)
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	move.l %d0,%d7
	move.l -928(%a5),-(%sp)
	move.l 88(%a2),-(%sp)
	move.l 84(%a2),-(%sp)
	pea -798(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part
	move.l -794(%a5),%d5
	lea (16,%sp),%sp
	cmp.l %d7,%d5
	jhi .L4539
	move.l %d3,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -844(%a5)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need
	move.l -844(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4604
	move.l -840(%a5),%d1
	btst #0,-784(%a5)
	jne .L4605
	cmp.l %d5,%d1
	jne .L4506
	move.l %d5,-(%sp)
	move.l %d0,-(%sp)
	move.l -924(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4507:
	moveq #3,%d0
	cmp.l -908(%a5),%d0
	jeq .L4606
	move.l -908(%a5),%d3
	move.b %d4,-5(%a5,%d3.l)
	moveq #2,%d0
	cmp.l %a4,%d0
	jeq .L4495
	move.w -750(%a5),%d3
	moveq #1,%d0
	move.w #2,%a4
	tst.w %d3
	jeq .L4495
	move.l -908(%a5),%d1
	cmp.w #2,%d3
	jne .L4607
.L4495:
	move.w %d6,%d5
	move.b -899(%a5),%d6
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
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d1
	sub.l -890(%a5),%d1
	moveq #7,%d0
	and.l %d6,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a0
	move.w %d1,184(%a0)
	lea (24,%sp),%sp
	jra .L4468
.L4595:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-856,%a5),%a0
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-855(%a5)
	jeq .L4458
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
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4608
.L4598:
	move.b -824(%a5),%d0
	move.b -823(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4472:
	cmp.b #2,%d1
	jne .L4609
.L4505:
	moveq #0,%d1
	move.b %d0,%d1
.L4498:
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4469
.L4530:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4594:
	and.l #255,%d0
	add.l #188,%d0
	add.l %a6,%d0
	lea (188,%a6),%a0
.L4528:
	cmp.b (%a0),%d6
	jeq .L4610
.L4529:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4544
	cmp.b (%a0),%d6
	jne .L4529
.L4610:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
	jra .L4611
.L4596:
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7picture,%a2
.L4466:
	cmp.b #56,%d0
	jls .L4470
	moveq #56,%d0
.L4470:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4467
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4466
	jra .L4467
.L4597:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4519:
	cmp.b 12(%a0),%d0
	jeq .L4612
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4519
	clr.w %d1
.L4521:
	move.l 352(%a6),%a0
	moveq #1,%d3
	cmp.l 356(%a6),%d3
	jcc .L4522
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4524
	cmp.w #159,%d1
	jle .L4543
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4526
	move.l %d1,%d0
.L4526:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4613
.L4532:
	move.l #28672,%d6
	move.l #34144,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d5.l),%a1
	move.l %a1,%d4
	move.l %a4,%d5
	add.l %d7,%d5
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
	jra .L4484
.L4593:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4535:
	move.l #16384,%d6
	move.w #21856,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d5.l),%a1
	move.l %a1,%d4
	move.l %a4,%d5
	add.l %d7,%d5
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
	jra .L4484
.L4496:
	move.b -936(%a5),%d4
	jra .L4497
.L4612:
	move.w 4(%a0),%d1
	jra .L4521
.L4603:
	cmp.b #8,%d0
	jls .L4488
	moveq #8,%d0
.L4488:
	and.l #255,%d0
	move.l %d0,-908(%a5)
	moveq #0,%d3
	move.w #84,%a3
	add.l -932(%a5),%a3
	move.w #88,%a2
	add.l -932(%a5),%a2
	move.l #f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game,-898(%a5)
	move.l -932(%a5),-940(%a5)
	move.l %a6,-932(%a5)
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game,%a6
.L4489:
	move.w -912(%a5),-812(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	moveq #0,%d0
.L4490:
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
	jne .L4614
.L4515:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4540
.L4616:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -908(%a5),%d3
	jne .L4489
	move.l -932(%a5),%a6
	jra .L4491
.L4614:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l -932(%a5),%a2
	move.l 530(%a2),-(%sp)
	move.l -940(%a5),-(%sp)
	pea -836(%a5)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need
	move.l -836(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4615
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
	jeq .L4616
.L4540:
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
	jeq .L4515
	jra .L4614
.L4605:
	clr.l -804(%a5)
	clr.b -800(%a5)
	clr.w -810(%a5)
	pea 1.w
	move.l %d5,-(%sp)
	move.l -924(%a5),-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	pea -810(%a5)
	lea (-868,%a5),%a0
	jsr f__RNvMNtCs6nRK4HFfLfd_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	cmp.w #1,-868(%a5)
	jeq .L4507
	move.b -886(%a5),-885(%a5)
	move.b -886(%a5),-900(%a5)
	moveq #3,%d0
	moveq #0,%d1
	move.b %d0,%d1
	jra .L4498
.L4533:
	move.l #24576,%d6
	move.w #30048,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d5.l),%a1
	move.l %a1,%d4
	move.l %a4,%d5
	add.l %d7,%d5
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
	jra .L4484
.L4534:
	move.l #20480,%d6
	move.w #25952,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d5.l),%a1
	move.l %a1,%d4
	move.l %a4,%d5
	add.l %d7,%d5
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
	jra .L4484
.L4536:
	move.l #12288,%d6
	move.w #17760,%a0
	add.l %a4,%a1
	move.l %a1,-904(%a5)
	move.l %d1,%a1
	lea 2(%a1,%d1.l),%a1
	move.l %a1,%d2
	lea 8(%a4,%d0.l),%a1
	move.l %a1,-932(%a5)
	lea 8(%a4,%d5.l),%a1
	move.l %a1,%d4
	move.l %a4,%d5
	add.l %d7,%d5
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
	jra .L4484
.L4474:
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4615:
	move.l %a2,%a6
	move.b -832(%a5),%d0
	move.b -831(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4505
.L4609:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -900(%a5),%d2
	or.w %d0,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4604:
	move.b -840(%a5),%d0
	jne .L4583
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4step_llvm_8271731016501431588,%a3
.L4500:
	tst.w (%a2)
	jeq .L4617
	pea 1.w
	pea 11264.w
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea (-884,%a5),%a0
	jsr (%a3)
	move.b -884(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4500
	move.b -883(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4505
	jra .L4609
.L4617:
	move.b #1,360(%a2)
	clr.l -(%sp)
	move.l -924(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea 6(%a2)
	lea (-882,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE5beginCscG0JBnaBJ0q_10amiga_game
	move.b -882(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4585
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4stepCscG0JBnaBJ0q_10amiga_game,%a3
.L4509:
	pea 1.w
	pea 11264.w
	move.l %d2,-(%sp)
	pea 6(%a2)
	jsr (%a3)
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (16,%sp),%sp
	cmp.w #255,%d1
	jne .L4512
	btst #0,%d0
	jeq .L4509
	jra .L4507
.L4512:
	move.b %d0,-900(%a5)
	and.l #65535,%d1
	move.b %d0,-885(%a5)
	move.b %d0,-886(%a5)
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4469
.L4599:
	move.l %d5,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4601:
	move.l %a2,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4600:
	move.l %d7,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4539:
	move.b -885(%a5),-900(%a5)
	moveq #3,%d1
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4469
.L4538:
	move.w #256,%d2
.L4476:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4602:
	move.l %d3,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4583:
	move.b -839(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4505
	jra .L4609
.L4585:
	move.b -881(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4505
	jra .L4609
.L4606:
	pea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4485:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4506:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
.L4444:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4462:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4524:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4522:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news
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
	jeq .L4619
	cmp.l %d1,%d0
	jcc .L4931
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4621:
	cmp.l %d1,%a0
	jcs .L4624
.L4940:
	clr.b %d2
.L4625:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4633
.L4632:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4634:
	move.b (%a2,%a1.l),(%a0)
.L4631:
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
	jcc .L4635
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L4932
	tst.b %d0
	jeq .L4695
	and.l #255,%d0
	mulu.w #74,%d0
	lea 16(%a3,%d0.l),%a2
	move.l %a2,-28(%a5)
	move.w #16,%a2
	add.l %d6,%a2
	move.l %a5,%d3
	subq.l #4,%d3
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a4
	move.l %a5,%d7
	subq.l #8,%d7
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l %d6,-20(%a5)
	move.l 12(%a5),-32(%a5)
.L4641:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4642
	cmp.l %a0,%d0
	jcc .L4933
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
.L4905:
	cmp.l %a0,%d1
	jcc .L4649
.L4647:
	move.b (%a1,%d1.l),71(%a2)
.L4648:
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
	jeq .L4653
.L4942:
	cmp.l %d1,%d0
	jcc .L4906
	move.b (%a0,%d0.l),72(%a2)
.L4657:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4655:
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
	jeq .L4658
	cmp.l %a0,%d0
	jcc .L4907
	move.b (%a1,%d0.l),%d1
.L4662:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4660:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4663
	move.w #2,(%a2)
.L4664:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4682
	cmp.l %a0,%d0
	jcc .L4908
	move.b (%a1,%d0.l),%d1
.L4686:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4684:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4687
	move.b #2,59(%a2)
.L4688:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4641
.L4959:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4695:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L4934
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4696
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d3
	add.l #1744,%d3
	and.l #255,%d0
	add.l #1679,%d0
	move.l %d0,%d2
	add.l %d6,%d2
	move.l 12(%a5),-32(%a5)
.L4699:
	move.l -32(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%d1
	move.l 10(%a3),%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4935
	cmp.l %d1,%d0
	jcc .L4922
	move.b (%a0,%d0.l),(%a2)
.L4824:
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
.L4822:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jeq .L4936
.L4898:
.L4698:
	addq.l #1,%a2
	cmp.l %a2,%d3
	jne .L4699
	pea g_anon_b85215ae8d6b7898386600af2b578148_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4619:
	cmp.l %d1,%d0
	jcc .L4937
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4621
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L4938
.L4626:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L4939
	cmp.l %a0,%a1
	jcs .L4632
.L4633:
	clr.b %d2
	jra .L4631
.L4937:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4626
.L4938:
	cmp.l %a1,%d1
	jls .L4633
	clr.b %d2
.L4630:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4631
.L4931:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L4940
.L4624:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4632
	jra .L4633
.L4642:
	cmp.l %a0,%d0
	jcc .L4941
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L4905
	cmp.l %a0,%d1
	jcs .L4652
.L4649:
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
	jne .L4942
.L4653:
	cmp.l %d1,%d0
	jcc .L4906
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4655
.L4922:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jne .L4898
.L4936:
	move.l %a6,12(%a5)
.L4696:
	pea 32.w
	move.l %d6,%a6
	pea 2248(%a6)
	move.l 12(%a5),-(%sp)
	move.l #f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape5count,%d2
	move.l %d2,%a0
	jsr (%a0)
	move.b 2248(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #32,%d0
	jhi .L4943
	tst.b %d0
	jeq .L4703
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4944
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4704:
	cmp.l %a0,%d1
	jls .L4945
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4704
.L4910:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
.L4703:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d0
	cmp.b #64,%d0
	jhi .L4714
	tst.b %d0
	jeq .L4719
	move.l %d6,%a2
	lea (1776,%a2),%a2
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a2,%d4
	add.l %d0,%d4
	move.l %a5,%d3
	subq.l #4,%d3
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,%a3
	move.l 12(%a5),-32(%a5)
.L4718:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d3,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4718
	move.l -32(%a5),12(%a5)
.L4719:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L4946
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L4947
	tst.b %d0
	jeq .L4722
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4948
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4723:
	cmp.l %a0,%d1
	jls .L4949
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4723
.L4911:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4722:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L4950
	move.l 16(%a5),%a2
	moveq #0,%d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4734
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4951
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4735:
	cmp.l %a0,%d1
	jls .L4952
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4735
.L4912:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4734:
	move.l %d6,%a0
	pea 2192(%a0)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4long,%a3
	jsr (%a3)
	move.l %d6,%a2
	lea (896,%a2),%a2
	move.l %d6,%d7
	add.l #1776,%d7
	addq.l #8,%sp
	move.l %d6,-32(%a5)
	move.l 12(%a5),-20(%a5)
	move.l %a3,%d4
.L4745:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a1
	jsr (%a1)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4746
.L4811:
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4745
.L4967:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L4953
	cmp.l %a0,%d0
	jcc .L4913
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4753:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4751:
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
	move.w (%a2),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jeq .L4754
.L4972:
	cmp.l %a0,%d0
	jcc .L4954
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L4914
.L4759:
	move.b (%a1,%d1.l),%d3
.L4760:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jne .L4764
.L4969:
	move.l %d6,%a0
	clr.w (%a0)
.L4765:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L4955
	tst.b %d0
	jeq .L4769
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4956
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4770:
	cmp.l %a0,%d1
	jls .L4957
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4770
.L4916:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4769:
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
	jhi .L4780
	tst.b %d3
	jeq .L4795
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
.L4784:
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
	jeq .L4785
	cmp.l %d1,%d0
	jcc .L4917
	move.b (%a0,%d0.l),(%a3)
.L4789:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4787:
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
	jeq .L4790
	cmp.l %d1,%d0
	jcc .L4918
	move.b (%a0,%d0.l),(%a6)
.L4794:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4792:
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
	jne .L4784
.L4971:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4795:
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
	jeq .L4958
	cmp.l %a0,%d1
	jcs .L4796
	clr.b %d0
	clr.b %d2
.L4797:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4935:
	cmp.l %d1,%d0
	jcc .L4922
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
	jra .L4822
.L4941:
	cmp.l %a0,%d1
	jcc .L4649
	clr.b %d2
.L4652:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4648
.L4687:
	lea (46,%a2),%a0
	moveq #59,%d2
	add.l %a2,%d2
	cmp.b #2,%d4
	jeq .L4874
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4689:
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
	jeq .L4690
	cmp.l %d1,%d0
	jcc .L4909
	move.b (%a0,%d0.l),58(%a2)
.L4694:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4692:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
.L4964:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4641
	jra .L4959
.L4908:
	clr.b %d2
	jra .L4684
.L4682:
	cmp.l %a0,%d0
	jcc .L4908
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	jra .L4684
.L4663:
	cmp.w #2,%d2
	jeq .L4960
.L4665:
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
	jeq .L4666
.L4962:
	cmp.l %d1,%d0
	jcc .L4961
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4672
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4673:
	move.b (%a0,%a1.l),18(%a2)
.L4677:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4681
	move.b (%a0,%a1.l),19(%a2)
.L4680:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	jra .L4664
.L4960:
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
	jne .L4962
.L4666:
	cmp.l %d1,%d0
	jcc .L4963
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4675
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4676:
	move.b 18(%a2),(%a0,%a1.l)
.L4678:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4681
	move.b 19(%a2),(%a0,%a1.l)
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	jra .L4664
.L4907:
	clr.b %d4
	jra .L4660
.L4658:
	cmp.l %a0,%d0
	jcc .L4907
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4660
.L4906:
	clr.b %d1
	jra .L4655
.L4681:
	clr.b %d2
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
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
	jra .L4664
.L4909:
	clr.b %d1
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	move.l %d2,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape3yes
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
	jra .L4964
.L4690:
	cmp.l %d1,%d0
	jcc .L4909
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4692
.L4933:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4649
	clr.b %d2
	move.b (%a1,%d1.l),71(%a2)
	jra .L4648
.L4746:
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
	jeq .L4965
	cmp.l %a0,%d0
	jcc .L4966
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
.L4920:
	cmp.l %a0,%d1
	jcc .L4806
.L4804:
	move.b (%a1,%d1.l),8(%a2)
.L4805:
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
	jhi .L4810
	tst.b %d0
	jeq .L4811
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
	lea f__RNvMs2_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_4Tape4half,%a2
.L4813:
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
	jeq .L4814
	cmp.l %d1,%d0
	jcc .L4921
	move.b (%a1,%d0.l),(%a3)
.L4818:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4816:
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
	jne .L4813
.L4970:
	move.l %d7,%a2
	move.l -28(%a5),%d7
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4745
	jra .L4967
.L4965:
	cmp.l %a0,%d0
	jcc .L4968
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L4920
	cmp.l %a0,%d1
	jcs .L4809
.L4806:
	clr.b %d3
	jra .L4805
.L4954:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4836
.L4914:
	move.b %d4,%d3
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jeq .L4969
.L4764:
	btst #0,%d4
	jeq .L4766
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4767:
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
	jra .L4765
.L4921:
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
	jne .L4813
	jra .L4970
.L4814:
	cmp.l %d1,%d0
	jcc .L4921
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4816
.L4918:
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
	jne .L4784
	jra .L4971
.L4790:
	cmp.l %d1,%d0
	jcc .L4918
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4792
.L4917:
	clr.b %d1
	jra .L4787
.L4785:
	cmp.l %d1,%d0
	jcc .L4917
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4787
.L4968:
	cmp.l %a0,%d1
	jcc .L4806
	clr.b %d3
.L4809:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4805
.L4952:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4901
	clr.b %d3
	jra .L4735
.L4945:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4899
	clr.b %d3
	jra .L4704
.L4949:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4900
	clr.b %d3
	jra .L4723
.L4957:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4902
	clr.b %d3
	jra .L4770
.L4966:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4806
	clr.b %d3
	move.b (%a1,%d1.l),8(%a2)
	jra .L4805
.L4675:
	clr.b %d2
	jra .L4678
.L4963:
	cmp.l %d1,%a1
	jcc .L4675
	clr.b %d2
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4678
.L4961:
	cmp.l %d1,%a1
	jcc .L4672
	clr.b %d2
	move.b (%a0,%a1.l),18(%a2)
	jra .L4677
.L4672:
	clr.b %d2
	jra .L4677
.L4913:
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
	move.w (%a2),%d3
	lea (16,%sp),%sp
	btst #0,%d3
	jne .L4972
.L4754:
	cmp.l %a0,%d0
	jcc .L4973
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
	jeq .L4974
	cmp.l %a0,%d1
	jcs .L4759
.L4915:
	clr.b %d5
	jra .L4760
.L4953:
	cmp.l %a0,%d0
	jcc .L4913
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4751
.L4958:
	cmp.l %a0,%d1
	jcs .L4798
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4874:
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
	jra .L4689
.L4796:
	move.b (%a1,%d1.l),2251(%a6)
.L4799:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L4975:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4900:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4722
.L4798:
	move.b 2251(%a6),(%a1,%d1.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L4975
.L4766:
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
	jra .L4765
.L4901:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4734
.L4899:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
	jra .L4703
.L4902:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4769
.L4973:
	move.w (%a6),%d4
	move.b %d4,%d3
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4760
.L4763:
	move.b %d3,(%a1,%d1.l)
	jra .L4760
.L4836:
	clr.b %d5
	move.b (%a1,%d1.l),%d3
	jra .L4760
.L4974:
	cmp.l %a0,%d1
	jcc .L4915
	move.b %d3,(%a1,%d1.l)
	jra .L4760
.L4939:
	cmp.l %a0,%a1
	jcc .L4633
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4631
.L4956:
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4771:
	cmp.l %a0,%d1
	jls .L4976
.L4774:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4916
	cmp.l %a0,%d1
	jhi .L4774
.L4976:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4902
	clr.b %d3
	jra .L4771
.L4944:
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4705:
	cmp.l %a0,%d1
	jls .L4977
.L4708:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4910
	cmp.l %a0,%d1
	jhi .L4708
.L4977:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4899
	clr.b %d3
	jra .L4705
.L4951:
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4736:
	cmp.l %a0,%d1
	jls .L4978
.L4739:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4912
	cmp.l %a0,%d1
	jhi .L4739
.L4978:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4901
	clr.b %d3
	jra .L4736
.L4948:
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4724:
	cmp.l %a0,%d1
	jls .L4979
.L4727:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4911
	cmp.l %a0,%d1
	jhi .L4727
.L4979:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4900
	clr.b %d3
	jra .L4724
.L4780:
	pea g_anon_b85215ae8d6b7898386600af2b578148_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4810:
	pea g_anon_b85215ae8d6b7898386600af2b578148_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4955:
	pea g_anon_b85215ae8d6b7898386600af2b578148_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4635:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4932:
	pea g_anon_b85215ae8d6b7898386600af2b578148_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4714:
	pea g_anon_b85215ae8d6b7898386600af2b578148_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4946:
	pea g_anon_b85215ae8d6b7898386600af2b578148_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4947:
	pea g_anon_b85215ae8d6b7898386600af2b578148_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4950:
	pea g_anon_b85215ae8d6b7898386600af2b578148_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4934:
	pea g_anon_b134764aafe064465c6579578ae6381b_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4943:
	pea g_anon_b85215ae8d6b7898386600af2b578148_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-112
	movem.l #14370,-(%sp)
.L4981:
	move.l 8(%a5),%a0
	btst #0,834(%a0)
	jeq .L4982
	btst #0,185(%a0)
	jeq .L4983
.L4982:
	move.l 8(%a5),%a0
	moveq #-1,%d0
	move.l %d0,818(%a0)
	clr.l 814(%a0)
	moveq #11,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10,%a0
	moveq #2,%d2
	moveq #0,%d0
	add.l %a0,%d1
.L4988:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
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
.L4990:
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_11,%a0
	moveq #18,%d1
	subq.l #1,%d2
	jeq .L4980
	moveq #1,%d2
	add.l %a0,%d1
	jra .L4988
.L4983:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a1
	move.l 534(%a1),%a2
	move.l 530(%a1),%a6
	lea (12,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L4985
	tst.l 52(%a2)
	jeq .L4985
	cmp.b #-2,34(%a2)
	jeq .L5075
.L4985:
	move.b #1,360(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	move.l 2(%a6),-102(%a5)
	move.l 6(%a6),-110(%a5)
	move.l -110(%a5),-(%sp)
	move.l -102(%a5),-(%sp)
	pea 542(%a0)
	pea -58(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	move.w -58(%a5),%d3
	lea (20,%sp),%sp
	cmp.w #2,%d3
	jeq .L5076
.L5071:
	move.l -56(%a5),%a2
	move.l -52(%a5),-106(%a5)
	tst.l -102(%a5)
	jne .L4995
	tst.l -110(%a5)
	jeq .L4995
	move.l -110(%a5),%a0
	move.w #15,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d1
	move.l %d1,-68(%a5)
	lea (-68,%a5),%a0
	move.l -110(%a5),%a1
	move.l -68(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d4
	move.l %d4,-72(%a5)
	lea (-72,%a5),%a0
	move.l -110(%a5),%a1
	move.l -72(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	tst.b %d0
	jeq .L5077
.L4995:
	btst #0,%d3
	jeq .L5027
	moveq #1,%d4
	sub.l %a2,%d4
	move.l %d4,-98(%a5)
	move.l -106(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-92(%a5)
.L4997:
	move.l 8(%a5),%a0
	move.l 546(%a0),-106(%a5)
	moveq #31,%d0
	cmp.l -106(%a5),%d0
	jcc .L5078
	move.l 8(%a5),%a0
	move.l 542(%a0),%a2
	clr.l -38(%a5)
	move.b #1,-34(%a5)
	clr.w -48(%a5)
	lea (32,%a2),%a1
	move.l %a1,-46(%a5)
	moveq #-32,%d0
	add.l -106(%a5),%d0
	move.l %d0,-42(%a5)
	move.l %d2,%a0
	move.l 2328(%a0),-(%sp)
	move.l 2324(%a0),-(%sp)
	pea -48(%a5)
	move.l %d2,-(%sp)
	jsr (f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State3all.constprop.0)
	lea (16,%sp),%sp
	tst.b %d0
	jeq .L5029
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L5079
.L5000:
	lea (32,%a0),%a1
	cmp.l -106(%a5),%a1
	jhi .L5080
	tst.l %d0
	jeq .L5029
	move.w %a0,-94(%a5)
	lea (32,%a2),%a6
	move.l %a1,%d3
	add.l %a2,%d3
	move.l #-2128831035,%d2
.L5002:
	move.b (%a6),%d0
	addq.l #1,%a6
	and.l #255,%d0
	move.l #16777619,-(%sp)
	eor.l %d2,%d0
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d2
	cmp.l %d3,%a6
	jne .L5002
.L4999:
	move.l 8(%a5),%a1
	move.l 550(%a1),%d3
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
	move.w -94(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b -93(%a5),7(%a2)
	moveq #8,%d1
	move.l %d1,-24(%a5)
	move.l %d3,-20(%a5)
	moveq #12,%d3
	move.l %d3,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d4
	move.l %d4,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
.L5003:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -106(%a5),%d1
	jhi .L5034
	moveq #-5,%d4
	cmp.l %d0,%d4
	jcs .L5034
	move.l 4(%a0),%d1
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	move.b %d2,(%a2,%d0.l)
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	move.b %d2,1(%a2,%d0.l)
	move.l %d1,%d2
	lsr.l #8,%d2
	move.b %d2,2(%a2,%d0.l)
	move.b %d1,3(%a2,%d0.l)
	addq.l #8,%a0
	cmp.l %a5,%a0
	jne .L5003
	move.l -98(%a5),%d0
	add.l %d0,%d0
	add.l -98(%a5),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	sub.l -98(%a5),%d0
	move.l %d0,%d2
	add.l #1738,%d2
	tst.l -102(%a5)
	jeq .L5006
	moveq #9,%d0
	lsl.l %d0,%d2
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -102(%a5),%d1
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L5015
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l -102(%a5),%d1
	move.l %a2,%d2
	move.l -106(%a5),%d3
	jsr -48(%a6)
	cmp.l %d3,%d0
	jeq .L5014
.L5015:
	move.w #23,%a2
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_50,%d3
.L4994:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10,%a0
	moveq #0,%d0
.L5020:
	tst.l %d1
	jne .L5081
.L5021:
	subq.l #1,%d2
	jeq .L5026
	moveq #1,%d2
	move.l %a2,%d1
	move.l %d3,%a0
	jeq .L5021
	jra .L5081
.L5076:
	move.b -56(%a5),%d2
	tst.l -102(%a5)
	jne .L4992
	tst.l -110(%a5)
	jeq .L4992
	move.l -110(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
.L4992:
	cmp.b #-1,%d2
	jne .L5082
.L5018:
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_9,%a0
	moveq #0,%d0
.L5024:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L5025
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5025:
	addq.l #1,%a0
	cmp.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_9+6,%a0
	jne .L5024
.L5026:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
.L4991:
.L4980:
	movem.l -132(%a5),#17436
	unlk %a5
	rts
.L5029:
	clr.w -94(%a5)
	move.l #-2128831035,%d2
	move.l 8(%a5),%a1
	move.l 550(%a1),%d3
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
	move.w -94(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b -93(%a5),7(%a2)
	moveq #8,%d1
	move.l %d1,-24(%a5)
	move.l %d3,-20(%a5)
	moveq #12,%d3
	move.l %d3,-16(%a5)
	move.l -92(%a5),-12(%a5)
	moveq #16,%d4
	move.l %d4,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
	jra .L5003
.L5027:
	moveq #1,%d0
	move.l %d0,-92(%a5)
	clr.l -98(%a5)
	jra .L4997
.L5006:
	tst.l -110(%a5)
	jeq .L5030
	move.l -110(%a5),%a1
	move.w #3,28(%a1)
	clr.b 30(%a1)
	moveq #9,%d0
	lsl.l %d0,%d2
	move.l %d2,44(%a1)
	move.l %a2,40(%a1)
	move.l -106(%a5),36(%a1)
	moveq #4,%d4
	move.l %d4,-76(%a5)
	lea (-76,%a5),%a0
	move.l -110(%a5),%a1
	move.l -76(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d0
	move.l %d0,-80(%a5)
	lea (-80,%a5),%a0
	move.l -110(%a5),%a1
	move.l -80(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4996
	moveq #29,%d4
	cmp.l %d1,%d4
	jeq .L5009
	tst.l %d1
	jne .L5013
	move.l -110(%a5),%a0
	move.w #4,28(%a0)
	clr.b 30(%a0)
	clr.l 44(%a0)
	clr.l 40(%a0)
	clr.l 36(%a0)
	moveq #4,%d2
	move.l %d2,-84(%a5)
	lea (-84,%a5),%a0
	move.l -110(%a5),%a1
	move.l -84(%a5),%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	moveq #4,%d3
	move.l %d3,-88(%a5)
	lea (-88,%a5),%a0
	move.l -110(%a5),%a1
	move.l -88(%a5),%a0
	move.l (%a0),%a6
	jsr -474(%a6)
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #28,%d0
	jeq .L4996
	moveq #29,%d3
	cmp.l %d1,%d3
	jeq .L5009
	tst.l %d1
	jne .L5013
	move.l -110(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk6forget.part.0)
	addq.l #4,%sp
.L5014:
	move.l -98(%a5),-(%sp)
	move.l -110(%a5),-(%sp)
	move.l -102(%a5),-(%sp)
	move.l 8(%a5),%a1
	pea 542(%a1)
	pea -64(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4readCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	move.w -64(%a5),%d0
	lea (20,%sp),%sp
	cmp.w #2,%d0
	jeq .L5083
	btst #0,%d0
	jeq .L5032
	move.l -92(%a5),%d4
	cmp.l -62(%a5),%d4
	jeq .L5084
.L5032:
	moveq #24,%d0
.L5017:
	move.l %d0,%a2
	add.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51,%a2
	tst.l -102(%a5)
	jne .L5072
	tst.l -110(%a5)
	jeq .L5072
	move.l -110(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
.L5085:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10,%a0
	moveq #0,%d0
	jra .L5020
.L5082:
	and.l #255,%d2
	lsl.l #3,%d2
	move.l %d2,%a0
	add.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51,%a0
	move.l (%a0),%d3
	move.l 4(%a0),%a2
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10,%a0
	moveq #0,%d0
	jra .L5020
.L5081:
	add.l %a0,%d1
.L5022:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L5023
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5023:
	cmp.l %d1,%a0
	jne .L5022
	jra .L5021
.L5077:
	move.l -110(%a5),%a0
	tst.l 32(%a0)
	jeq .L4995
.L4996:
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51+8,%a2
	move.l -110(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
	jra .L5085
.L5079:
	move.w #5600,%a0
	jra .L5000
.L5030:
	move.w #30,%a2
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_47,%d3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10,%a0
	moveq #0,%d0
	jra .L5020
.L5075:
	move.l %a6,-(%sp)
	lea (-32,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	move.w -32(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,360(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk
	move.l 8(%a5),%a0
	move.l 554(%a0),%d2
	move.l 2(%a6),-102(%a5)
	move.l 6(%a6),-110(%a5)
	move.l -110(%a5),-(%sp)
	move.l -102(%a5),-(%sp)
	pea 542(%a0)
	pea -58(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE6newestCscG0JBnaBJ0q_10amiga_game_llvm_8271731016501431588
	move.w -58(%a5),%d3
	lea (20,%sp),%sp
	cmp.w #2,%d3
	jne .L5071
	jra .L5076
.L5072:
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10,%a0
	moveq #0,%d0
	jra .L5020
.L5084:
	tst.l -102(%a5)
	jne .L5018
	tst.l -110(%a5)
	jeq .L5018
	move.l -110(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	addq.l #4,%sp
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_9,%a0
	moveq #0,%d0
	jra .L5024
.L5013:
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51+24,%a2
	move.l -110(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
	jra .L5085
.L5009:
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51,%a2
	move.l -110(%a5),-(%sp)
	jsr (f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk5motor.part.0)
	move.l (%a2),%d3
	move.l 4(%a2),%a2
	addq.l #4,%sp
	jra .L5085
.L5083:
	moveq #0,%d0
	move.b -62(%a5),%d0
	lsl.l #3,%d0
	jra .L5017
.L5080:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_10_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5078:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5034:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_9_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-780
	movem.l #16186,-(%sp)
.L5087:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5235
.L5088:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d4
	move.l 8(%a5),%a4
	cmp.w 518(%a4),%d2
	jne .L5090
	cmp.w 520(%a4),%d3
	jeq .L5236
.L5090:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d5,%a3
	move.l 8(%a5),%a4
	move.b 838(%a4),%d5
	subq.b #4,%d5
	cmp.b #2,%d5
	jhi .L5097
	moveq #3,%d5
	cmp.l %d1,%d5
	jne .L5097
	moveq #0,%d1
.L5097:
	move.l 8(%a5),%a4
	move.b %d1,516(%a4)
	move.w %a3,%d1
	move.b %d1,517(%a4)
	move.w %d2,518(%a4)
	move.w %d3,520(%a4)
	move.w 598(%a4),522(%a4)
	moveq #10,%d2
	add.l %d4,%d2
	move.l %d2,524(%a4)
	move.w %d0,528(%a4)
.L5091:
	move.l 8(%a5),%a4
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L5093
	tst.b %d0
	jeq .L5182
	move.l 8(%a5),%a4
	tst.b 838(%a4)
	jne .L5182
	move.b 632(%a4),%d2
	cmp.b #16,%d2
	jhi .L5093
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L5095
.L5182:
	moveq #1,%d2
.L5095:
	move.l 8(%a5),%a4
	moveq #0,%d0
	move.b 516(%a4),%d0
	add.l %d0,%d0
	move.w .L5100(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L5100:
	.word .L5103-.L5100
	.word .L5101-.L5100
	.word .L5103-.L5100
	.word .L5102-.L5100
	.word .L5101-.L5100
	.word .L5099-.L5100
	.word .L5099-.L5100
.L5235:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCsazcz32V61U9_9adv_parts4roomNtB6_4Room6groundNCNvMNtCscG0JBnaBJ0q_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L5088
	btst #0,%d2
	jeq .L5088
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-772(%a5)
.L5092:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L5092
	move.l -772(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L5088
.L5101:
	move.l 8(%a5),%a4
	move.b 185(%a4),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L5104:
.L5106:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d5
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	btst #0,%d5
	jeq .L5185
.L5245:
	tst.b %d1
	jne .L5185
	move.b 632(%a4),%d0
	cmp.b #16,%d0
	jhi .L5093
	tst.b %d0
	sne %d0
	neg.b %d0
.L5107:
	move.b %d0,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d2
	move.b 517(%a4),%d3
	move.l (%a2),%a3
	move.l 818(%a4),%d4
	lea (734,%a4),%a6
	moveq #-1,%d0
	cmp.l %d4,%d0
	jeq .L5237
.L5108:
	tst.b %d1
	jeq .L5109
.L5241:
	cmp.b #8,%d1
	jne .L5110
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5238
	move.l 36(%a0),%a1
	moveq #0,%d0
	move.b 2(%a1),%d0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_21,-420(%a5)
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
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5116:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d5
	addq.l #4,%sp
	cmp.b #3,%d5
	jhi .L5093
	move.b 186(%a2),%d3
	move.w 598(%a2),-768(%a5)
	move.w 518(%a2),-760(%a5)
	move.w 520(%a2),-752(%a5)
	move.b 184(%a2),-777(%a5)
	move.b -777(%a5),%d4
	add.b %d4,%d4
	tst.b %d5
	sne %d5
	neg.b %d5
	move.l 554(%a2),%a3
	btst #0,2244(%a3)
	jeq .L5152
.L5154:
	clr.w %d2
.L5153:
	move.l 8(%a5),%a4
	tst.b 839(%a4)
	jne .L5189
.L5243:
	tst.b 221(%a4)
	sne %d1
	ext.w %d1
	neg.w %d1
	lsl.w #3,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-778(%a5)
	move.b -778(%a5),%d0
	lsl.b #4,%d0
	or.b %d4,%d0
	or.b %d5,%d0
	and.w #255,%d0
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d5
	move.b 632(%a2),%d2
	tst.b %d5
	jne .L5158
.L5244:
	cmp.b #16,%d2
	jhi .L5093
	tst.b %d2
	jeq .L5190
	or.w #32,%d0
	sub.l %a0,%a0
.L5160:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),%a3
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,-772(%a5)
	btst #0,500(%a2)
	jeq .L5191
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5161:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5192
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5162:
	move.l 8(%a5),%a4
	move.b 220(%a4),%d1
	cmp.b #32,%d1
	jhi .L5093
	move.b 70(%a4),%d4
	move.w %d4,%a1
	cmp.b #4,%d4
	jhi .L5093
	moveq #9,%d4
	move.l %d4,-240(%a5)
	move.w %d3,-236(%a5)
	moveq #10,%d6
	move.l %d6,-234(%a5)
	move.w -768(%a5),-230(%a5)
	moveq #11,%d7
	move.l %d7,-228(%a5)
	move.w -760(%a5),-224(%a5)
	moveq #12,%d3
	move.l %d3,-222(%a5)
	move.w -752(%a5),-218(%a5)
	moveq #13,%d4
	move.l %d4,-216(%a5)
	move.w %d0,-212(%a5)
	moveq #14,%d6
	move.l %d6,-210(%a5)
	move.w %a3,-206(%a5)
	moveq #15,%d7
	move.l %d7,-204(%a5)
	move.w %a0,-200(%a5)
	moveq #49,%d0
	move.l %d0,-198(%a5)
	move.w -772(%a5),-194(%a5)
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
	move.w %a1,%d3
	clr.w %d0
	move.b %d3,%d0
	move.w %d0,-170(%a5)
	lea (-240,%a5),%a2
	lea (-168,%a5),%a3
	move.l %a4,-772(%a5)
.L5163:
	move.w 4(%a2),%a1
	move.l (%a2),%d0
	moveq #127,%d3
	cmp.l %d0,%d3
	jcc .L5164
	moveq #127,%d0
.L5164:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a0
	move.w %a1,(%a0)
	addq.l #6,%a2
	cmp.l %a3,%a2
	jne .L5163
	move.l -772(%a5),8(%a5)
	tst.b %d1
	jeq .L5168
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-772(%a5)
.L5167:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5167
	move.l -772(%a5),8(%a5)
.L5168:
	or.b %d2,%d5
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a2
	moveq #0,%d2
.L5166:
	tst.b %d5
	jne .L5239
	move.l 8(%a5),-772(%a5)
.L5169:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5169
.L5231:
	move.l -772(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d4
	cmp.b #4,%d4
	jhi .L5093
	tst.b %d4
	jeq .L5173
	addq.l #6,%a2
	and.l #255,%d4
	lsl.l #4,%d4
	add.l %a2,%d4
	move.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-772(%a5)
.L5174:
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
.L5175:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5175
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d4
	jne .L5174
	move.l -772(%a5),8(%a5)
.L5173:
	move.w g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+16,%d0
	and.w #31,%d0
	jne .L5176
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
	move.l %a2,-772(%a5)
.L5177:
	move.l %d0,%d4
	addq.l #4,%d4
	lea (%a5,%d0.l),%a0
	move.l -734(%a0),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d3
	sub.l 8(%a0),%d3
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5178:
	move.l %d3,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d0
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d1,%a0
	moveq #127,%d6
	cmp.l %d1,%d6
	jcc .L5179
	move.w #127,%a0
.L5179:
	move.w %a0,%a0
	add.l %a0,%a0
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a0
	move.w %d5,(%a0)
	move.w %d0,%d5
	move.l %d1,%d0
	addq.l #1,%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5180
	moveq #127,%d0
.L5180:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a0
	move.w %d5,(%a0)
	addq.l #2,%d1
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5240
	moveq #2,%d2
	jra .L5178
.L5237:
	move.l (%a2),%a1
	lea (100,%a1),%a0
	move.l %a0,818(%a4)
	tst.b %d1
	jne .L5241
.L5109:
	move.l 8(%a5),%a4
	move.b 632(%a4),%d0
	cmp.b #16,%d0
	jhi .L5093
	tst.b %d0
	jne .L5110
	or.b 185(%a4),%d5
	btst #0,%d5
	jeq .L5115
	cmp.l %a3,%d4
	jhi .L5115
	move.l 8(%a5),%a4
	move.l 538(%a4),%d4
	move.l %d4,%a0
	move.b 264(%a0),%d2
	move.b #1,265(%a0)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	cmp.b #1,%d2
	jhi .L5242
	move.l 8(%a5),-772(%a5)
.L5129:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5129
.L5250:
	move.l -772(%a5),8(%a5)
	jsr (%a6)
	move.l (%a3),%a6
	jsr -462(%a6)
	jra .L5116
.L5152:
	move.l %a3,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5154
	lea (896,%a3),%a2
	move.l %a3,%d2
	add.l #1776,%d2
	lea f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds,%a6
	move.l 8(%a5),-772(%a5)
.L5155:
	tst.l (%a2)
	jeq .L5156
	cmp.b #1,12(%a2)
	jeq .L5188
	pea -96(%a2)
	jsr (%a6)
	addq.l #4,%sp
	tst.b %d0
	jne .L5188
.L5156:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L5155
	move.l -772(%a5),8(%a5)
	move.b 2245(%a3),%d0
	cmp.b #7,%d0
	jhi .L5154
	and.l #255,%d0
	muls.w #74,%d0
	cmp.w #2,16(%a3,%d0.l)
	sne %d2
	ext.w %d2
	neg.w %d2
	add.w %d2,%d2
	add.w %d2,%d2
	move.l 8(%a5),%a4
	tst.b 839(%a4)
	jeq .L5243
.L5189:
	moveq #8,%d1
	move.l 8(%a5),%a2
	move.b 185(%a2),-778(%a5)
	move.b -778(%a5),%d0
	lsl.b #4,%d0
	or.b %d4,%d0
	or.b %d5,%d0
	and.w #255,%d0
	or.w %d2,%d0
	or.w %d1,%d0
	move.b 838(%a2),%d5
	move.b 632(%a2),%d2
	tst.b %d5
	jeq .L5244
.L5158:
	or.w #32,%d0
	clr.w %d1
	move.b %d5,%d1
	move.w %d1,%a0
	cmp.b #16,%d2
	jls .L5160
.L5093:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5103:
	move.l 8(%a5),%a4
	cmp.w #-1,528(%a4)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a4
	move.b 184(%a4),%d5
	move.b 838(%a4),%d1
	lea (12,%sp),%sp
	btst #0,%d5
	jne .L5245
.L5185:
	moveq #1,%d0
	move.b %d0,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a4
	move.b 516(%a4),%d2
	move.b 517(%a4),%d3
	move.l (%a2),%a3
	move.l 818(%a4),%d4
	lea (734,%a4),%a6
	moveq #-1,%d0
	cmp.l %d4,%d0
	jne .L5108
	jra .L5237
.L5099:
	moveq #0,%d0
	move.b %d2,%d0
	jra .L5106
.L5240:
	moveq #4,%d0
	subq.l #8,%d4
	jne .L5177
	move.l -772(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+216
	move.w %d1,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+218
.L5176:
	movem.l -820(%a5),#23804
	unlk %a5
	rts
.L5110:
	cmp.l %a3,%d4
	jhi .L5120
	move.l 8(%a5),%a2
	move.l 574(%a2),%d4
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-772(%a5)
.L5121:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5121
	move.l -772(%a5),8(%a5)
	move.l %d4,%a0
	move.l 2248(%a0),%d5
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865,%a6
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d1
	sub.l %d5,%d1
	move.l %d1,-772(%a5)
	cmp.l %d5,%d0
	jls .L5151
	moveq #39,%d1
	cmp.l %d5,%d1
	jcs .L5186
	move.w #40,%a3
	sub.l %d5,%a3
.L5144:
	move.l -772(%a5),%d1
	moveq #6,%d0
	cmp.l %d1,%d0
	jcc .L5145
	moveq #6,%d1
.L5145:
	move.l %d5,%d0
	add.l %d5,%d0
	add.l %d5,%d0
	add.l %d0,%d0
	move.l %d4,%a0
	lea (2000,%a0),%a0
	add.l %d0,%a0
	moveq #0,%d0
	move.l 8(%a5),-768(%a5)
	move.l %d5,-776(%a5)
	move.l %d6,-760(%a5)
	move.l %d7,-756(%a5)
	move.b %d3,%d6
	move.l %d1,%d3
	move.l %a6,-752(%a5)
	move.w %d2,%a6
.L5146:
	move.l -776(%a5),%d1
	add.l %d0,%d1
	moveq #39,%d2
	cmp.l %d1,%d2
	jcs .L5147
	move.w (%a0),%a1
	move.w 2(%a0),%d2
	moveq #0,%d1
	move.w %a1,%d1
	moveq #0,%d5
	move.w %d2,%d5
	cmp.w %a1,%d2
	jcs .L5148
	cmp.w #2000,%d2
	jhi .L5148
	sub.l %d1,%d5
	add.l %d4,%d1
	cmp.l %a3,%d0
	jeq .L5246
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
	jne .L5146
	move.w %a6,%d2
	move.b %d6,%d3
	move.l -768(%a5),8(%a5)
	move.l -752(%a5),%a6
.L5151:
	lea (-308,%a5),%a2
	pea 60.w
	pea -368(%a5)
	move.l %a2,-(%sp)
	jsr memcpy
	move.l 8(%a5),%a4
	move.l 538(%a4),%a3
	lea (12,%sp),%sp
	moveq #6,%d0
	cmp.l -772(%a5),%d0
	jcs .L5247
	move.l %d4,%a0
	move.l 2248(%a0),%d5
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d4,%a1
	cmp.l 2244(%a1),%d0
	scs %d1
	ext.w %d1
	neg.w %d1
	tst.l %d5
	sne %d0
	ext.w %d0
	neg.w %d0
	lsl.w #8,%d0
	move.l %a2,-526(%a5)
	move.l -772(%a5),-522(%a5)
	or.w %d0,%d1
	move.w %d1,-528(%a5)
	move.b #2,-530(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -530(%a5)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5116
.L5192:
	sub.l %a2,%a2
	jra .L5162
.L5191:
	sub.l %a6,%a6
	jra .L5161
.L5239:
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865,%a6
	move.l 8(%a5),-772(%a5)
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5193
.L5248:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5105
	ext.l %d3
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d3
	add.l %d3,%d3
	lea (%a3,%d3.l),%a0
	clr.w %d0
	move.b 2004(%a0),%d0
.L5170:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5231
.L5234:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5248
.L5193:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5234
	jra .L5231
.L5120:
	move.l 8(%a5),%a4
	move.l 538(%a4),%d1
	move.l 814(%a4),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L5122
	move.l %a6,-726(%a5)
	move.l %d0,-722(%a5)
	clr.b -718(%a5)
	lea (-726,%a5),%a2
	move.l %a2,-472(%a5)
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
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5116
.L5190:
	sub.l %a0,%a0
	jra .L5160
.L5236:
	move.w 522(%a4),%d0
	cmp.w 598(%a4),%d0
	jne .L5090
	cmp.l 524(%a4),%d4
	jcs .L5091
	jra .L5090
.L5102:
	move.l 8(%a5),%a4
	move.l 574(%a4),%a3
	move.l 2248(%a3),%d0
	moveq #0,%d3
	move.b 517(%a4),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5183
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5105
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
	jra .L5106
.L5115:
	move.l 8(%a5),%a4
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L5093
	tst.b %d0
	jne .L5124
	move.l 8(%a5),%a4
	moveq #0,%d0
	move.w 528(%a4),%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	moveq #-84,%d5
	add.l %a5,%d5
	move.l %d5,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5125:
	cmp.l %a3,%d4
	jhi .L5130
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5122
	tst.l %d0
	jne .L5133
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5133
	lea (646,%a2),%a6
.L5130:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a4
	move.l 558(%a4),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a4),%d0
	jcc .L5134
	lea (-696,%a5),%a2
	moveq #0,%d4
	move.l %a4,-772(%a5)
.L5135:
	moveq #0,%d0
	move.b 1(%a3),%d0
	cmp.l %d4,%d0
	jhi .L5136
	moveq #1,%d0
	moveq #0,%d1
.L5137:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d4
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d4,%d0
	jne .L5135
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
	moveq #0,%d1
	move.b %d0,%d1
	cmp.b #32,%d0
	jhi .L5093
	move.l %d1,%d0
	jne .L5138
	moveq #1,%d0
.L5138:
	subq.l #1,%d0
	move.l 8(%a5),%a4
	move.l 642(%a4),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5139
	move.l %a0,%d0
.L5139:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5249
	move.l 8(%a5),%a4
	move.l 538(%a4),%a1
	move.l -88(%a5),%a0
	moveq #80,%d4
	cmp.l %a0,%d4
	jcs .L5122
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
	move.l %d0,%a0
	lea (188,%a0),%a0
	add.l %a4,%a0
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
	move.w 502(%a4),-580(%a5)
	and.l #255,%d3
	move.l %d3,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	pea -584(%a5)
	move.l %a1,-(%sp)
	jsr f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5116
.L5136:
	move.l %d4,-(%sp)
	move.l -772(%a5),%a4
	move.l 562(%a4),-(%sp)
	move.l 558(%a4),-(%sp)
	pea -748(%a5)
	lea f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb,%a0
	jsr (%a0)
	moveq #0,%d0
	move.w -748(%a5),%d0
	move.l %d0,-(%sp)
	move.l 570(%a4),-(%sp)
	move.l 566(%a4),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
	lea (28,%sp),%sp
	jra .L5137
.L5186:
	sub.l %a3,%a3
	jra .L5144
.L5124:
	moveq #-84,%d5
	add.l %a5,%d5
	pea 84.w
	clr.l -(%sp)
	move.l %d5,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5125
.L5183:
	moveq #0,%d0
	jra .L5106
.L5133:
	move.l %d5,%a6
	jra .L5130
.L5242:
	jsr (%a6)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l %d4,%a0
	move.l 28(%a0),-772(%a5)
	move.l 24(%a0),%d5
	move.l %d5,-(%sp)
	move.l -772(%a5),-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d5
	jeq .L5128
	move.l %d4,%a4
	move.l 12(%a4),%d2
	moveq #0,%d3
	move.l %d6,-768(%a5)
	move.l %d7,-764(%a5)
	move.l 8(%a5),%d6
	move.l %d4,-760(%a5)
	move.l -772(%a5),%d4
.L5127:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d4,%d2
	cmp.l %d5,%d3
	jne .L5127
	move.l -760(%a5),%d4
	move.l %d6,8(%a5)
.L5128:
	move.l %d4,%a1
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
	jne .L5129
	jra .L5250
.L5188:
	move.l -772(%a5),8(%a5)
	moveq #4,%d2
	jra .L5153
.L5148:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_45_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5147:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5238:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5105:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5247:
	pea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5249:
	pea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5134:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5246:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_46_llvm_5814831583939949865
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5122:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-516
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5252:
	lea (608,%a2),%a4
	move.l %a4,-494(%a5)
	lea (2032,%a2),%a4
	move.l %a4,-490(%a5)
	lea (1744,%a2),%a4
	move.l %a4,-498(%a5)
	move.w #20000,%a4
	clr.b %d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5ready,%a3
	moveq #0,%d7
	move.l %a2,-486(%a5)
.L5254:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
.L5255:
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jls .L5256
	tst.w %d5
	jne .L5261
.L5257:
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5256
.L5266:
	move.l %d4,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %d4,%d2
	jeq .L5574
	move.l 110(%a2),%d0
	cmp.l %d7,%d0
	jls .L5814
	lea (110,%a2),%a2
	move.l %d4,%d6
	move.l %d1,%d4
.L5261:
	moveq #7,%d1
	cmp.l %d6,%d1
	jcs .L5258
	move.w %d6,%d1
	muls.w #110,%d1
	move.l -486(%a5),%a0
	add.l %d1,%a0
.L5263:
	cmp.l 896(%a0),%d0
	jcc .L5815
	moveq #1,%d5
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5266
.L5256:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5255
.L5817:
	move.l %d6,%d4
	tst.w %d5
	jne .L5264
	moveq #0,%d7
	tst.b %d3
	jne .L5816
.L5785:
	move.l -486(%a5),%a2
.L5269:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
.L5814:
	move.l %d4,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %d4,%d6
	jeq .L5577
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %d4,%d6
	move.l %d1,%d4
	cmp.l %d7,%d0
	jhi .L5261
	moveq #1,%d5
.L5818:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5255
	jra .L5817
.L5815:
	addq.l #1,%d4
	moveq #8,%d5
	cmp.l %d4,%d5
	jeq .L5576
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jhi .L5263
	moveq #1,%d5
	jra .L5818
.L5816:
	clr.b %d3
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5255
.L5574:
	moveq #7,%d4
	moveq #1,%d5
.L5267:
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
	jne .L5819
	btst #0,%d0
	jne .L5785
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5820
.L5566:
	clr.l 96(%a6)
.L5279:
	clr.w %d0
	cmp.w %a4,%d0
	jeq .L5785
	moveq #1,%d3
.L5253:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5255
.L5577:
	move.l %d4,%d6
	moveq #1,%d5
.L5264:
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5267
.L5821:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5576:
	move.l %d6,%d4
	moveq #1,%d5
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5267
	jra .L5821
.L5820:
	move.l -486(%a5),%a2
	st 2247(%a2)
	clr.l 96(%a6)
	jra .L5279
.L5819:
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
.L5271:
	move.b 105(%a6),%d6
	move.b %d3,%d4
	tst.b %d6
	jne .L5782
	tst.b %d3
	jne .L5783
	tst.w %d7
	jeq .L5822
	moveq #0,%d1
	move.b %d2,%d1
	move.l %d1,%d5
	subq.l #1,%d5
	move.l %d5,-474(%a5)
	cmp.b #24,%d2
	jhi .L5823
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
	move.w .L5287(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5287:
	.word .L5292-.L5287
	.word .L5291-.L5287
	.word .L5290-.L5287
	.word .L5289-.L5287
	.word .L5288-.L5287
	.word .L5286-.L5287
.L5288:
	moveq #0,%d0
	not.b %d0
	and.l %d5,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -54(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	lsr.w #8,%d5
	move.b %d5,-486(%a5)
	move.b -30(%a5),%d6
	move.w -50(%a5),%d1
	move.w -48(%a5),%d0
	move.w %d1,%d3
	add.w #-2048,%d3
	lea (16,%sp),%sp
	cmp.w #-4097,%d3
	jhi .L5824
	not.w %d1
	moveq #15,%d5
	asr.w %d5,%d1
	add.w #-32768,%d1
	move.w %d1,-464(%a5)
.L5316:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5317
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
	move.w %d0,-482(%a5)
.L5318:
	move.b -29(%a5),%d5
.L5315:
	cmp.b #7,-486(%a5)
	jhi .L5304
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
	jeq .L5825
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5333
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
.L5308:
.L5305:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
.L5782:
	move.w %d7,%a4
	move.l -216(%a5),%d7
	move.l -212(%a5),%d6
	move.l -502(%a5),-486(%a5)
.L5272:
	tst.b %d4
	jne .L5785
	tst.b 107(%a6)
	jne .L5279
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jne .L5566
	jra .L5820
.L5289:
	and.l #65535,%d5
	move.l -502(%a5),%a2
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d5,%a1
	addq.l #1,%a1
	cmp.l %d0,%d5
	jcc .L5300
	move.b (%a0,%d5.l),-486(%a5)
	move.l %d5,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5300
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d5
	move.l %d5,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5300
	move.b (%a0,%d1.l),%d5
	pea -136(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d3,-464(%a5)
	move.w %d0,-482(%a5)
	addq.l #4,%sp
	jra .L5315
.L5290:
	move.l -502(%a5),%a2
	move.w 10(%a2),%d5
	moveq #0,%d6
	move.w %d5,%d6
	move.l %d6,-482(%a5)
	move.l %d6,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L5826
	move.l -502(%a5),%a4
	move.w 12(%a4),-466(%a5)
	cmp.w #-1,-466(%a5)
	jeq .L5312
	move.w -466(%a5),-(%sp)
	clr.w -(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5312
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5598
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
	jeq .L5798
.L5530:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5794
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5794
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5291:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	and.l #255,%d5
	move.l %d5,-(%sp)
	move.l %a4,-(%sp)
	move.l %d3,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk
	lea (12,%sp),%sp
	move.b -459(%a5),%d4
	btst #2,%d4
	jeq .L5827
	tst.b %d0
	jne .L5828
.L5309:
	move.b %d2,%d5
	subq.b #1,%d5
	move.b 107(%a6),%d2
	cmp.b %d5,%d2
	jls .L5793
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
	jne .L5487
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5292:
	tst.w %d5
	jne .L5829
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
	jeq .L5305
	move.l %d5,%d0
	move.l %d6,%d1
	move.w %d5,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5305
	move.l %d6,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5305
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
.L5866:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5286:
	move.b %d5,-486(%a5)
	move.w %d5,%d0
	and.w #255,%d0
	cmp.b #7,%d5
	jhi .L5304
	mulu.w #74,%d0
	move.l -502(%a5),%a0
	lea 16(%a0,%d0.l),%a2
	lea (70,%a2),%a1
	move.l %a1,-454(%a5)
	move.b 70(%a2),%d6
	cmp.b #-1,%d6
	jeq .L5830
	move.l -502(%a5),%a1
	cmp.b 2246(%a1),%d6
	jne .L5581
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5831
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
	jne .L5584
	move.b %d5,2245(%a4)
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
.L5796:
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5837:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5828:
	move.l %d0,%d4
	lsr.l #8,%d4
	move.l %d4,-482(%a5)
	cmp.b #2,108(%a6)
	seq %d1
	neg.b %d1
	move.b %d0,-486(%a5)
	cmp.b #16,%d0
	jls .L5310
	move.b #16,-486(%a5)
.L5310:
	moveq #0,%d4
	lea (-156,%a5),%a2
	and.l #255,%d1
	move.l %d1,-466(%a5)
.L5311:
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d5,-(%sp)
	move.l %a4,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice
	lea (20,%sp),%sp
	btst #0,-150(%a5)
	jeq .L5484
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
	jeq .L5484
.L5491:
	addq.b #1,%d6
	cmp.b -486(%a5),%d6
	jeq .L5492
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	jra .L5311
.L5484:
	move.w -154(%a5),%d0
	jne .L5832
.L5490:
	moveq #15,%d0
	cmp.l %d4,%d0
	jcs .L5494
	move.l -502(%a5),%a0
	add.l %d4,%a0
	move.b %d6,2196(%a0)
	addq.l #1,%d4
	jra .L5491
.L5832:
	move.l %d3,-124(%a5)
	move.l %a4,-120(%a5)
	and.l #65535,%d0
	move.l %d0,-116(%a5)
	pea -124(%a5)
	move.l -466(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	lea (12,%sp),%sp
	tst.l %d0
	jne .L5490
	jra .L5491
.L5826:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d2,%d0
	jcc .L5598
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
	jne .L5530
.L5798:
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
.L5839:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5582:
	move.b %d6,-449(%a5)
.L5339:
	move.l -514(%a5),%d1
	move.l -510(%a5),%d2
	move.w %d1,%d2
	clr.w %d1
	swap %d2
	swap %d1
	move.l %d1,%a0
	move.l %d2,%a1
	cmp.l 96(%a6),%a1
	jne .L5344
	move.l -510(%a5),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l -474(%a5),%d1
	jcs .L5344
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5344:
	tst.b %d0
	jne .L5342
	move.l -502(%a5),%a4
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
.L5346:
	tst.b %d4
	jeq .L5796
.L5347:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
.L5348:
	cmp.l %d3,%d2
	jeq .L5349
	tst.l (%a2)
	jeq .L5349
	cmp.b #2,12(%a2)
	jeq .L5833
.L5349:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5348
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5834
.L5352:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	move.l -502(%a5),%a2
	move.l 2192(%a2),%d1
	moveq #31,%d2
	and.l %d6,%d2
	moveq #1,%d0
	lsl.l %d2,%d0
	move.l %d1,%d2
	and.l %d0,%d2
	addq.l #8,%sp
	jne .L5587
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a4),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a4)
	lea (24,%sp),%sp
	lea (896,%a4),%a0
	move.l -220(%a5),%a1
.L5354:
	tst.l (%a0)
	jeq .L5835
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5354
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5355
	move.b #2,2342(%a2)
.L5355:
	moveq #0,%d0
.L5357:
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #7,904(%a4)
.L5794:
	move.b 107(%a6),%d2
.L5793:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5825:
	move.l -502(%a5),%a0
	cmp.b 2246(%a0),%d6
	jne .L5580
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
	move.l %d1,-388(%a5)
	clr.l -384(%a5)
	move.l -388(%a5),%d0
	or.l -384(%a5),%d0
	jeq .L5788
	clr.b %d4
	move.b %d6,-449(%a5)
	move.b %d5,-443(%a5)
	move.b %d6,-444(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d0
	jra .L5339
.L5833:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5349
.L5834:
	move.l -478(%a5),%a4
	move.b #3,908(%a4)
	jra .L5352
.L5580:
	move.b %d6,-444(%a5)
	moveq #1,%d4
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5328
.L5329:
	move.b -459(%a5),%d3
	btst #2,%d3
	jne .L5331
	move.l -478(%a5),%a0
	add.l %a4,%a0
	or.b #4,802(%a0)
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5331
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	pea -84(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -78(%a5),%d0
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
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
	jne .L5271
	jra .L5782
.L5328:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5329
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
	jne .L5271
	jra .L5782
.L5331:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5334
	tst.b %d4
	jne .L5836
	move.l -502(%a5),%a2
	move.b -486(%a5),2245(%a2)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
.L5842:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
	jra .L5348
.L5333:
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
	jne .L5582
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
	jra .L5837
.L5824:
	lsl.w #4,%d1
	move.w %d1,-464(%a5)
	jra .L5316
.L5317:
	lsl.w #4,%d0
	move.w %d0,-482(%a5)
	move.b -29(%a5),%d5
	jra .L5315
.L5829:
	move.l -502(%a5),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-482(%a5)
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,-506(%a5)
	move.l %a4,-148(%a5)
	move.l -482(%a5),-144(%a5)
	cmp.l -482(%a5),%d0
	jcc .L5300
	move.l -506(%a5),%d0
	move.b (%a4,%d0.l),-462(%a5)
	cmp.b #31,-462(%a5)
	jls .L5359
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
	jeq .L5793
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5793
	move.l %d5,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5793
.L5488:
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5804:
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5587:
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	pea -98(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.w -94(%a5),%d1
	move.l 2212(%a4),%d0
	move.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,2212(%a4)
	lea (24,%sp),%sp
	lea (896,%a4),%a0
	move.l -220(%a5),%a1
	jra .L5354
.L5312:
	move.l -502(%a5),%a2
	move.b 14(%a2),%d6
	move.w %d5,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5496
	move.b 2245(%a2),-462(%a5)
	cmp.b #7,-462(%a5)
	jhi .L5497
	move.w %d5,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5498
	clr.w -432(%a5)
	clr.w -438(%a5)
.L5499:
	moveq #0,%d0
	move.b -462(%a5),%d0
	move.l %d0,-454(%a5)
	move.w -452(%a5),%d0
	muls.w #74,%d0
	move.l -502(%a5),%a4
	lea 16(%a4,%d0.l),%a2
	move.w (%a4),%d0
	btst #0,%d0
	jeq .L5501
	move.w 60(%a2),%d0
	move.b 15(%a4),%d1
	move.w %d1,%a0
	cmp.w 2(%a4),%d0
	jne .L5502
	move.w 62(%a2),%d1
	cmp.w 4(%a4),%d1
	jeq .L5838
.L5502:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5507
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5305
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
	jne .L5530
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
	jra .L5839
.L5838:
	move.w -432(%a5),%d3
	cmp.w 6(%a4),%d3
	jne .L5505
	move.w -438(%a5),%d4
	cmp.w 8(%a4),%d4
	jne .L5505
.L5503:
	move.w #512,%d4
	cmp.w %a1,%d4
	jeq .L5840
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5529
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
	jne .L5524
.L5529:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jne .L5532
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.w #255,%d5
	jhi .L5545
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5545
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d5,%d0
	jhi .L5545
	move.b %d5,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5545
	cmp.w #63,%d5
	jhi .L5540
	move.l -494(%a5),%a4
	move.l -482(%a5),%d0
	btst #0,(%a4,%d0.l)
	jeq .L5841
.L5545:
	cmp.b #-1,%d6
	jeq .L5779
.L5791:
	and.l #65535,%d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
.L5544:
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5792:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
.L5559:
	btst #0,%d1
	jne .L5600
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5794
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5300
	cmp.l %d0,%d2
	jls .L5300
	move.b (%a2,%d0.l),%d0
	jeq .L5796
	move.b (%a2,%d3.l),%d1
	moveq #0,%d4
	move.b %d1,%d4
	move.l %d4,%a0
	jmi .L5563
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
	jls .L5429
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5429
	clr.w %d0
	move.b (%a2,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a2,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5547:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5795:
	move.l %d0,-(%sp)
.L5802:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
.L5871:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5788:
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
	jra .L5837
.L5827:
	move.b -459(%a5),%d2
	or.b #4,%d2
	move.b %d2,2(%a2)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5802
.L5581:
	move.b -443(%a5),%d5
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5329
	jra .L5328
.L5830:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5338
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5598:
	clr.b %d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5831:
	move.l -502(%a5),%a4
	move.b %d5,2245(%a4)
	move.b 107(%a6),%d2
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5359:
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
	move.w .L5364(%pc,%d0.l),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5364:
	.word .L5362-.L5364
	.word .L5391-.L5364
	.word .L5390-.L5364
	.word .L5390-.L5364
	.word .L5389-.L5364
	.word .L5388-.L5364
	.word .L5387-.L5364
	.word .L5386-.L5364
	.word .L5385-.L5364
	.word .L5384-.L5364
	.word .L5383-.L5364
	.word .L5382-.L5364
	.word .L5382-.L5364
	.word .L5381-.L5364
	.word .L5380-.L5364
	.word .L5379-.L5364
	.word .L5378-.L5364
	.word .L5377-.L5364
	.word .L5377-.L5364
	.word .L5376-.L5364
	.word .L5375-.L5364
	.word .L5374-.L5364
	.word .L5373-.L5364
	.word .L5372-.L5364
	.word .L5371-.L5364
	.word .L5370-.L5364
	.word .L5369-.L5364
	.word .L5368-.L5364
	.word .L5367-.L5364
	.word .L5366-.L5364
	.word .L5365-.L5364
	.word .L5363-.L5364
.L5334:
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
	jne .L5585
	tst.b %d4
	jne .L5586
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	jra .L5842
.L5835:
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
	jra .L5794
.L5822:
	move.l -458(%a5),%d4
	move.l %a6,%a4
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5281
	move.b #1,2342(%a2)
.L5281:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5269
	tst.b 107(%a4)
	jne .L5269
	move.l -478(%a5),%a0
	cmp.b #2,908(%a0)
	jeq .L5565
	clr.l 96(%a4)
.L5843:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
.L5565:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5843
.L5492:
	tst.l %d4
	jeq .L5309
	move.l -502(%a5),%a2
	move.b %d4,2249(%a2)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #6,904(%a4)
.L5800:
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5783:
	move.l -502(%a5),%a2
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
.L5338:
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
	jeq .L5340
	move.b -430(%a5),%d5
	move.w -440(%a5),-482(%a5)
	move.w -442(%a5),-464(%a5)
	clr.b %d0
	jra .L5339
.L5501:
	move.l -482(%a5),-(%sp)
	move.l -454(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5508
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	btst #0,-167(%a5)
	jeq .L5844
	move.l -166(%a5),%a0
	move.w (%a2),%d0
	cmp.w #2,%d0
	jeq .L5596
	btst #0,13(%a2)
	jne .L5845
	btst #0,7(%a2)
	jeq .L5528
	move.w 8(%a2),%d0
	move.w 10(%a2),%d1
.L5527:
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
.L5525:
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
.L5851:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5487:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5601
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcc .L5488
.L5601:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5586:
	move.b -444(%a5),-449(%a5)
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
.L5342:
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
	jne .L5347
	jra .L5796
.L5496:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5531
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
	jeq .L5531
.L5524:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5529
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5529
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
	jra .L5529
.L5840:
	cmp.b -462(%a5),%d5
	jeq .L5515
	move.w %d5,%d3
	and.w #255,%d3
	cmp.b #7,%d5
	jhi .L5516
	mulu.w #74,%d3
	move.l -502(%a5),%a4
	move.w 78(%a4,%d3.l),%a0
	move.w 76(%a4,%d3.l),%a1
	cmp.w %a1,%d0
	jne .L5517
	cmp.w %a0,%d1
	jne .L5517
	move.b 71(%a2),-483(%a5)
.L5522:
	move.b -483(%a5),71(%a2)
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5531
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
	jne .L5524
.L5531:
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jeq .L5846
.L5532:
	cmp.b #-1,%d6
	jeq .L5847
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	moveq #0,%d3
	move.b %d6,%d3
	move.l %d3,-474(%a5)
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
.L5554:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5560
.L5600:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5795
.L5560:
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
	jra .L5792
.L5846:
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.b #-1,%d6
	jne .L5791
.L5779:
	cmp.b #-1,%d4
	jeq .L5848
	move.b %d4,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
	jra .L5544
.L5585:
	move.b -444(%a5),-449(%a5)
	move.b %d4,%d0
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d4
	jra .L5339
.L5836:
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
	jra .L5842
.L5584:
	move.b -443(%a5),%d5
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	clr.b %d0
	jra .L5339
.L5498:
	move.w %d5,%d0
	and.w #255,%d0
	move.w %d5,%d1
	and.w #248,%d1
	jne .L5500
	mulu.w #74,%d0
	move.l -502(%a5),%a2
	move.w 76(%a2,%d0.l),-432(%a5)
	move.w 78(%a2,%d0.l),-438(%a5)
	jra .L5499
.L5505:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5503
.L5507:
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
	jeq .L5849
	move.l -478(%a5),%a2
	move.l -486(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #3,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5508:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5529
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
	jeq .L5529
	jra .L5524
.L5340:
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5847:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5850
	move.b 1(%a2),%d6
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	tst.b %d6
	jne .L5780
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
	clr.b %d6
	clr.l -474(%a5)
.L5854:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5600
	jra .L5560
.L5844:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5529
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
	jeq .L5529
	jra .L5524
.L5849:
	cmp.b #2,%d1
	jeq .L5501
	cmp.w %a1,%d4
	jls .L5501
	move.l -478(%a5),%a2
	move.l -506(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5845:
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
	jra .L5525
.L5596:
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
	jra .L5851
.L5841:
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5545
	cmp.b #1,%d6
	jeq .L5542
	cmp.b #-1,%d6
	jne .L5791
	cmp.b #-1,%d4
	jeq .L5548
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jeq .L5548
	move.b %d4,%d6
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5792
.L5528:
	btst #0,%d0
	jeq .L5596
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
	jra .L5525
.L5542:
	move.l #65535,-(%sp)
	pea 1.w
	and.l #65535,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	clr.w %d0
	swap %d0
	tst.w %d0
	jne .L5544
.L5548:
	move.l -502(%a5),%a2
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d5,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5795
.L5363:
	clr.b 107(%a6)
	move.l -502(%a5),%d0
	add.l #1776,%d0
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5418:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5418
	move.l -502(%a5),%a2
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5470:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -494(%a5),%a0
	jne .L5470
	move.l -502(%a5),%a4
	move.w 2238(%a4),2240(%a4)
	move.b #1,2244(%a4)
	clr.w 2252(%a4)
	pea 1792.w
	move.l %a4,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5515:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5531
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
	jne .L5524
	move.l -502(%a5),%a4
	move.l 2324(%a4),%a2
	move.l 2328(%a4),%d2
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	move.l #f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7answers,%d4
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	cmp.w #-1,-466(%a5)
	jne .L5532
	jra .L5846
.L5517:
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
	jlt .L5852
.L5519:
	tst.l %d1
	jlt .L5853
	move.l %d1,%a0
.L5520:
	cmp.l %d0,%a0
	jls .L5521
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-483(%a5)
	jra .L5522
.L5852:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5519
.L5853:
	sub.l %d4,%a0
	jra .L5520
.L5521:
	cmp.w #0,%a4
	jlt .L5522
	move.b #3,-483(%a5)
	jra .L5522
.L5780:
	and.l #255,%d6
	moveq #0,%d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
.L5551:
	move.l %d3,-474(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5552
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5555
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
	jne .L5555
.L5552:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5551
	moveq #0,%d3
.L5556:
.L5557:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5558
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5556
	clr.b %d6
	clr.l -474(%a5)
	jra .L5854
.L5555:
	move.b %d3,%d6
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea (-200,%a5),%a0
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5600
	jra .L5560
.L5558:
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
	jne .L5600
	jra .L5560
.L5848:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game7look_up,%a4
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5792
.L5365:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	lea (%a6,%a0.l),%a1
	move.l -474(%a5),%d0
.L5417:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5467
	tst.b -1(%a1)
	jeq .L5468
.L5467:
	subq.l #4,%a1
	cmp.l %a6,%a1
	jeq .L5591
	subq.l #1,%d0
	jra .L5417
.L5468:
	move.l %d0,-474(%a5)
	cmp.b %d2,%d0
	jcs .L5592
	move.b 107(%a6),%d2
.L5855:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5591:
	move.b -483(%a5),%d2
	moveq #0,%d1
.L5469:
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
	jeq .L5305
	move.l -470(%a5),%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l %d6,%d1
	jhi .L5305
	move.l -474(%a5),%d0
	move.l -470(%a5),%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5305
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5855
.L5592:
	move.b %d0,%d2
	jra .L5469
.L5366:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.b %d2
	jne .L5463
	move.l -502(%a5),%a4
	clr.w 2240(%a4)
	move.l -466(%a5),2228(%a4)
	tst.w %d0
	jeq .L5790
	move.l -502(%a5),%a4
	tst.w 2238(%a4)
	jne .L5466
	move.w #16384,2238(%a4)
.L5466:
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
.L5464:
	move.l -502(%a5),%a2
	move.w %d0,(%a2,%d1.l)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #5,904(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5857:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5367:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word,%a4
	jsr (%a4)
	move.w %d0,%d2
	move.l %d3,-(%sp)
	jsr (%a4)
	move.w -138(%a5),(%a2)
	addq.l #8,%sp
	cmp.w #-32768,%d2
	jeq .L5856
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5460
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-416(%a5)
.L5461:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5462
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-414(%a5)
	move.w -418(%a5),%d0
.L5414:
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
.L5858:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5368:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d1
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	cmp.b 2251(%a4),%d1
	jeq .L5804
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
.L5867:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5463:
	move.l -502(%a5),%a2
	move.w #16384,2240(%a2)
	move.l -466(%a5),2228(%a2)
	tst.w %d0
	jne .L5466
	move.w #16384,%d0
.L5790:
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
	jra .L5857
.L5460:
	lsl.w #4,%d2
	move.w %d2,-416(%a5)
	jra .L5461
.L5856:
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
	jra .L5858
.L5462:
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
	jra .L5858
.L5369:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	tst.w 2252(%a4)
	jne .L5804
	move.l #768,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5370:
	addq.w #1,%d5
	move.w %d5,(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
.L5861:
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5371:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5859
.L5456:
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8end_talk
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	moveq #0,%d0
	move.b %d2,%d0
	swap %d0
	clr.w %d0
	moveq #1,%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (28,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5372:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),%a2
	move.l 2328(%a2),-(%sp)
	move.l 2324(%a2),-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5859:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5456
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.w #8,904(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5373:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d3
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
.L5452:
	cmp.l -458(%a5),%d2
	jeq .L5453
	tst.l (%a2)
	jeq .L5453
	cmp.b 10(%a2),%d3
	jeq .L5860
.L5453:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5452
	cmp.b 106(%a6),%d3
	jne .L5794
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5861
.L5860:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5453
.L5374:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%d1
	add.l #1776,%d1
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5450:
	tst.l (%a0)
	jeq .L5451
	cmp.b 10(%a0),%d2
	jeq .L5794
.L5451:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5450
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l -502(%a5),%a4
	move.l 2328(%a4),-(%sp)
	move.l 2324(%a4),-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6script
	lea (12,%sp),%sp
	swap %d0
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	pea 3.w
	move.l %a4,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (16,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5375:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5862
.L5406:
	move.w -138(%a5),(%a2)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game11kill_action
	swap %d2
	clr.w %d2
	or.w #512,%d2
	move.l %d2,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (20,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5376:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.w %d0
	jne .L5405
	moveq #1,%d0
.L5405:
	and.l #65535,%d0
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #1,904(%a4)
	move.b 107(%a6),%d2
	jra .L5793
.L5862:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5406
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #8,904(%a4)
	move.b 107(%a6),%d2
	jra .L5793
.L5377:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5448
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
	jra .L5837
.L5378:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5300
	cmp.l -482(%a5),%d0
	jcc .L5300
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5447
	move.l -502(%a5),%a0
	add.l %d0,%a0
	move.b %d2,1680(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5385:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	moveq #0,%d0
	move.b -454(%a5),%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	move.w -138(%a5),(%a2)
	lea (12,%sp),%sp
	cmp.b #63,%d2
	jhi .L5442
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
	jra .L5837
.L5381:
	addq.w #8,%d5
	move.w %d5,(%a2)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5802
.L5389:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5300
	cmp.l -482(%a5),%d0
	jcc .L5300
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d1
	jhi .L5426
	moveq #0,%d0
	move.b %d1,%d0
	muls.w #74,%d0
	move.l -502(%a5),%a2
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5863
	move.b %d2,44(%a0)
	move.b 107(%a6),%d2
	jra .L5793
.L5390:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%a0
	jcc .L5300
	move.b (%a4,%a0.l),%d3
	cmp.b #2,-462(%a5)
	jeq .L5864
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game6beside
	move.w -180(%a5),-434(%a5)
	move.w -178(%a5),-428(%a5)
	move.b -176(%a5),-429(%a5)
	move.w %d4,(%a2)
	move.b -175(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #2,%d0
	jeq .L5425
.L5424:
	cmp.b #7,%d2
	jhi .L5471
	moveq #0,%d1
	move.b %d2,%d1
	move.w %d1,%d4
	muls.w #74,%d4
	move.l -502(%a5),%a4
	cmp.b #-1,86(%a4,%d4.l)
	jeq .L5425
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	move.w -174(%a5),%d0
	and.w #1,%d0
	and.l %d0,%d3
	lea (28,%sp),%sp
	btst #0,%d3
	jeq .L5794
	move.l -478(%a5),%a4
	move.l -172(%a5),900(%a4)
	move.b %d2,904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	jra .L5793
.L5863:
	move.b %d2,71(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5391:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	moveq #0,%d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-438(%a5)
	jeq .L5421
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5865
.L5421:
	move.w -138(%a5),(%a2)
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (16,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5362:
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
	jeq .L5305
	move.l %d1,%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l -474(%a5),%d6
	jcs .L5305
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5305
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5866
.L5865:
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5421
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.b %d2,904(%a2)
	move.b #9,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5425:
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5800
	move.l -502(%a5),%a4
	move.b #3,2342(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5864:
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4dots
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d4,-434(%a5)
	move.w %d0,-428(%a5)
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	st -429(%a5)
	moveq #1,%d0
	jra .L5424
.L5387:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jne .L5796
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5800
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5867
.L5388:
	move.l -506(%a5),%d1
	addq.l #2,%d1
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d4
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%d1
	jcc .L5300
	move.b (%a4,%d1.l),%d3
	cmp.l -482(%a5),%d0
	jcc .L5300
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
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	moveq #0,%d0
	move.w -60(%a5),%d0
	moveq #0,%d1
	move.b %d3,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	lea (16,%sp),%sp
	cmp.l -482(%a5),%d0
	jcc .L5429
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l -482(%a5),%d1
	jcc .L5429
	move.b (%a4,%d0.l),%d0
	move.b (%a4,%d1.l),%d1
	cmp.b #7,%d4
	jhi .L5431
	lsl.w #8,%d0
	and.w #255,%d1
	or.w %d1,%d0
	muls.w #74,%d5
	move.l -502(%a5),%a2
	move.w #2,16(%a2,%d5.l)
	clr.w 80(%a2,%d5.l)
	tst.b %d3
	jeq .L5868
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
	jeq .L5796
	move.l -478(%a5),%a2
	move.l %d2,900(%a2)
	move.b %d4,904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5386:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5869
	tst.b %d0
	jeq .L5796
	and.l #255,%d0
	move.l -498(%a5),%d3
	add.l %d0,%d3
	move.l -498(%a5),%a0
	moveq #0,%d1
.L5438:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5870
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L5438
	move.b 107(%a6),%d2
	jra .L5793
.L5379:
	cmp.l -482(%a5),%d6
	jcc .L5300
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5871
.L5868:
	move.l %d2,62(%a2,%d5.l)
	move.l -466(%a5),66(%a2,%d5.l)
	clr.w 70(%a2,%d5.l)
	move.w %d0,72(%a2,%d5.l)
	move.w #2,74(%a2,%d5.l)
	move.b 107(%a6),%d2
	jra .L5793
.L5383:
	move.l %d6,-140(%a5)
	move.l %a5,%d3
	add.l #-148,%d3
	move.l %d3,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %d3,-(%sp)
	moveq #0,%d0
	move.b -454(%a5),%d0
	move.l %d0,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	lea (16,%sp),%sp
	tst.l %d0
	jne .L5872
	move.w -138(%a5),(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5837
.L5384:
	move.l %d6,-140(%a5)
	move.l %a5,%d2
	add.l #-148,%d2
	move.l %d2,-(%sp)
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules3runNtB2_4Code4word,%a4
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4eval
	move.w -138(%a5),(%a2)
	lea (20,%sp),%sp
	tst.l %d0
	jne .L5399
	move.w %d4,%d3
.L5399:
	swap %d3
	clr.w %d3
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5871
.L5380:
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d0
	jhi .L5446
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
	jne .L5271
	jra .L5782
.L5382:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5300
	move.b (%a4,%d6.l),%d2
	moveq #0,%d3
	move.b %d2,%d3
	move.l -506(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-474(%a5)
	cmp.l -482(%a5),%a0
	jcc .L5300
	move.b (%a4,%a0.l),%d4
	moveq #0,%d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -472(%a5),%d0
	move.w %d0,(%a2)
	tst.b %d2
	jlt .L5443
	move.l -490(%a5),%a2
	add.l %d3,%a2
	move.b (%a2),%d5
	cmp.b #11,-462(%a5)
	jeq .L5873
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
	jls .L5478
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5479
	moveq #1,%d0
.L5479:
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
	jeq .L5481
	cmp.b -466(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-483(%a5)
.L5481:
	move.l -502(%a5),%a0
	move.l %d2,2216(%a0)
	move.l %d3,2220(%a0)
	add.b -483(%a5),%d0
.L5477:
	move.b %d0,%d1
	addq.b #1,%d1
	move.b %d1,(%a2)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -474(%a5),%d0
	cmp.l -482(%a5),%d0
	jcc .L5429
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -482(%a5),%a0
	jcc .L5429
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5871
.L5870:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5874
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
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (20,%sp),%sp
	subq.w #1,%d7
	tst.b %d2
	jne .L5271
	jra .L5782
.L5872:
	swap %d2
	clr.w %d2
	move.l %d2,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
	jra .L5871
.L5478:
	tst.b %d4
	jne .L5482
	moveq #1,%d4
.L5482:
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
	jra .L5477
.L5873:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5477
	move.b %d5,%d0
	jra .L5477
.L5443:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5516:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5448:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5874:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5431:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5442:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5446:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5304:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5850:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5497:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5500:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5300:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5540:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5258:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5869:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5447:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5426:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5471:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5823:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5494:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5429:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5563:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run, .-f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	.section	.text.f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin,"ax",@progbits
	.align	2
	.type	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin, @function
f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin:
	lea (-28,%sp),%sp
	movem.l #15422,-(%sp)
	move.l 68(%sp),%a2
	move.l 72(%sp),%a5
	move.l 76(%sp),%d3
	move.l 88(%sp),%d4
	move.l 92(%sp),%d5
.L5876:
	move.l %a5,2324(%a2)
	move.l %d3,2328(%a2)
	move.l 80(%sp),2332(%a2)
	move.l 84(%sp),2336(%a2)
	pea 2252.w
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_12
	move.l %a2,-(%sp)
	jsr memcpy
	clr.w 2340(%a2)
	clr.w 2252(%a2)
	clr.b 2342(%a2)
	lea (12,%sp),%sp
	tst.l %d3
	jeq .L5909
	move.b (%a5),2245(%a2)
	move.l %d4,2216(%a2)
	move.l %d5,2220(%a2)
	moveq #2,%d0
	cmp.l %d3,%d0
	jcc .L5878
	move.b 2(%a5),%d1
	jne .L5910
	moveq #6,%d2
	cmp.l %d3,%d2
	jcc .L5911
	move.b 6(%a5),%d4
	jne .L5895
	moveq #13,%d2
	cmp.l %d3,%d2
	jcc .L5884
.L5894:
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game5spawn
	lea (16,%sp),%sp
	move.l %a2,68(%sp)
	movem.l (%sp)+,#31804
	lea (28,%sp),%sp
	jra f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
.L5914:
	move.b 6(%a5),%d4
	jeq .L5894
.L5895:
	and.l #255,%d4
	moveq #0,%d2
	moveq #38,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6object,%a6
	lea (1679,%a2),%a4
	lea (607,%a2),%a3
.L5892:
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d2,%d0
	jeq .L5912
	addq.l #1,%d2
	move.b 59(%sp),(%a4,%d2.l)
	move.b 60(%sp),%d0
	and.b #1,%d0
	move.b %d0,(%a3,%d2.l)
	cmp.l %d4,%d2
	jne .L5892
	moveq #13,%d2
	cmp.l %d3,%d2
	jcs .L5894
	jra .L5884
.L5910:
	and.l #255,%d1
	subq.l #1,%d1
	moveq #63,%d0
	cmp.l %d1,%d0
	jcs .L5913
.L5883:
	moveq #19,%d2
	cmp.l %d3,%d2
	jcc .L5884
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	cmp.l %d3,%d0
	jhi .L5889
	lea (1776,%a2),%a0
	and.l #65535,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (1780,%a2),%a1
	add.l %d1,%a1
.L5888:
	move.l %d3,%d1
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L5889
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
	jeq .L5914
.L5887:
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	add.l #-1776,%d0
	sub.l %a2,%d0
	add.l %a0,%d0
	cmp.l %d3,%d0
	jls .L5888
.L5889:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5913:
	moveq #63,%d1
	jra .L5883
.L5912:
	pea g_anon_b85215ae8d6b7898386600af2b578148_18_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5884:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5911:
	pea g_anon_b134764aafe064465c6579578ae6381b_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5878:
	pea g_anon_b85215ae8d6b7898386600af2b578148_5_llvm_7136659927815811059
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5909:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin, .-f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5916:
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
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-48
	movem.l #8240,-(%sp)
.L5919:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a0
	move.l 534(%a0),%a2
	move.l 530(%a0),%a3
	lea (12,%sp),%sp
	cmp.w #2,6(%a2)
	jeq .L5920
	tst.l 52(%a2)
	jne .L5969
.L5920:
	move.b #1,360(%a2)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play10first_disk
	move.l 6(%a3),-(%sp)
	move.l 2(%a3),-(%sp)
	move.l 8(%a5),%a1
	pea 542(%a1)
	pea -26(%a5)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game
	lea (20,%sp),%sp
	btst #0,-26(%a5)
	jeq .L5921
	moveq #0,%d0
	move.b -25(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51,%a0
	move.l (%a0),-46(%a5)
	move.l 4(%a0),%a3
	move.l 8(%a5),%a0
	moveq #-1,%d2
	move.l %d2,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #12,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_5,%a0
	moveq #0,%d0
.L5922:
	tst.l %d1
	jne .L5970
.L5925:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L5928
	move.w #1,%a2
	move.l %a3,%d1
	move.l -46(%a5),%a0
	jeq .L5925
	jra .L5970
.L5921:
	move.l -24(%a5),%a3
	cmp.w #0,%a3
	jeq .L5971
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
	jne .L5972
.L5930:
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
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L5928:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#3076
	unlk %a5
	rts
.L5969:
	cmp.b #-2,34(%a2)
	jne .L5920
	move.l %a3,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	move.w -16(%a5),34(%a2)
	addq.l #4,%sp
	jra .L5920
.L5970:
	add.l %a0,%d1
.L5926:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5927
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5927:
	cmp.l %d1,%a0
	jne .L5926
	jra .L5925
.L5971:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #12,%d1
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_5,%a0
	move.w #2,%a2
	moveq #0,%d0
	add.l %a0,%d1
.L5938:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5939
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5939:
	cmp.l %d1,%a0
	jne .L5938
.L5940:
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a2,%d2
	jeq .L5928
	move.w #1,%a2
	add.l %a0,%d1
	jra .L5938
.L5972:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L5930
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L5931
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a0
	cmp.b 3(%a0),%d1
	jcc .L5930
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L5933
	move.l -46(%a5),%a0
	cmp.b 5(%a0),%d0
	jcs .L5935
	cmp.b #-1,%d0
	jne .L5930
.L5935:
	move.b 2251(%a2),%d1
	move.w %d1,%a3
	cmp.b #-1,%d0
	jeq .L5936
	move.l #512,%d2
	or.b %d0,%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5936:
	move.w %a3,%d0
	cmp.b #-1,%d0
	jeq .L5937
	move.l #256,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5937:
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
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_8,%a0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_8+7,%d1
	moveq #0,%d0
.L5942:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5943
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5943:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L5942
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	movem.l -60(%a5),#3076
	unlk %a5
	rts
.L5933:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5931:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5974:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L5977(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L5977:
	.word .L5985-.L5977
	.word .L5984-.L5977
	.word .L5983-.L5977
	.word .L5982-.L5977
	.word .L5981-.L5977
	.word .L5980-.L5977
	.word .L5979-.L5977
	.word .L5978-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
	.word .L5973-.L5977
.L5984:
	btst #0,185(%a2)
	jeq .L5996
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L5976:
.L5973:
	move.l (%sp)+,%a2
	rts
.L5978:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
.L5985:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin
.L5983:
	btst #0,185(%a2)
	jeq .L5997
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save
.L5982:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4load
.L5981:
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
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
.L5980:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
.L5979:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
.L5996:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L5973
.L5997:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-220
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
	move.w 14(%a5),-190(%a5)
.L5999:
	moveq #3,%d0
	cmp.l 2328(%a6),%d0
	jcc .L6000
	move.l 2324(%a6),%a0
	move.b 3(%a0),%d0
	jeq .L6001
	and.l #255,%d0
	subq.l #1,%d0
	move.l %d0,-180(%a5)
	clr.l -194(%a5)
	move.w -190(%a5),%d1
	not.w %d1
	move.w %d1,-176(%a5)
	move.l %a6,-174(%a5)
	lea (16,%a6),%a6
.L6003:
	move.w -190(%a5),%d1
	add.w %d1,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L6006
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -176(%a5),%d1
	jls .L6029
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L6006
	move.b #2,59(%a6)
.L6006:
	cmp.w #2,(%a6)
	jeq .L6033
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L6104
.L6033:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jeq .L6105
.L6097:
.L6004:
	addq.l #1,-194(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -194(%a5),%d0
	jne .L6003
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6104:
	move.l -174(%a5),%a0
	move.l 2324(%a0),-210(%a5)
	move.l 2328(%a0),%a4
	move.l -194(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -124(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story5actor
	move.w -118(%a5),%d2
	lea (16,%sp),%sp
	jne .L6106
	move.l #3840,-166(%a5)
	move.l #15360,%d2
.L6035:
	and.l #255,%d3
	move.l %d3,-188(%a5)
	moveq #0,%d0
	move.w -12(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	moveq #26,%d1
	cmp.l %d0,%d1
	jle .L6036
	moveq #26,%d0
.L6036:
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
	jeq .L6066
	move.w -32(%a5),%d1
	move.l -36(%a5),%d0
	add.l %d0,-220(%a5)
	move.w -46(%a5),%d3
	move.w -44(%a5),%d5
	move.w -42(%a5),%d7
	move.w -40(%a5),-212(%a5)
.L6041:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jhi .L6107
.L6064:
	sub.l %d0,-220(%a5)
	add.w %d7,%d3
	move.w %d3,-14(%a5)
	add.w -212(%a5),%d5
	move.w %d5,-12(%a5)
	clr.w -38(%a5)
.L6066:
	move.l -188(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a4,%d0
	jhi .L6057
	move.l %a4,%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -210(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
	move.w -182(%a5),-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),-182(%a5)
	lea (24,%sp),%sp
	move.w -182(%a5),%d0
	btst #0,%d0
	jeq .L6040
	move.w -14(%a5),%d4
	move.w -12(%a5),%d6
	move.l %a4,-216(%a5)
	move.w -182(%a5),%d2
	move.l %a6,-170(%a5)
.L6042:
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
	jne .L6070
	cmp.w %d6,%d5
	jne .L6070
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
.L6050:
	move.l %d7,%d1
	lsr.l #2,%d7
	cmp.l %d1,%d0
	jcs .L6050
	move.w %a3,%a1
	move.w %a2,-212(%a5)
	tst.l %d1
	jne .L6108
	clr.w -38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a3,-42(%a5)
	move.w %a2,-40(%a5)
.L6055:
	move.w %d4,-14(%a5)
	move.w %d6,-12(%a5)
	move.l -188(%a5),-(%sp)
	move.l -216(%a5),-(%sp)
	move.l -210(%a5),-(%sp)
	pea -138(%a5)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -130(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -216(%a5),%d0
	jhi .L6057
	move.l -216(%a5),%d1
	sub.l %d0,%d1
	move.l %d1,-(%sp)
	move.l -210(%a5),%a0
	pea (%a0,%d0.l)
	pea -108(%a5)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules4walkNtB5_3Map3new
	move.w %d2,-158(%a5)
	pea -108(%a5)
	pea -74(%a5)
	pea -158(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules4walkNtB4_3Way4next
	move.w -158(%a5),%d2
	lea (24,%sp),%sp
	btst #0,%d2
	jne .L6042
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
.L6040:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L6060
	move.b %d0,-3(%a5)
.L6060:
	move.w #2,-74(%a5)
.L6065:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6120:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jne .L6097
.L6105:
	move.l -174(%a5),%a6
.L6001:
	move.b 2250(%a6),%d5
	jeq .L6007
	and.l #255,%d5
	lea (682,%a6),%a2
	moveq #0,%d3
	lea f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -190(%a5),%d6
.L6008:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6109
	move.w %d6,%d1
.L6009:
	move.w (%a2),%d0
	jeq .L6025
.L6111:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L6026
	move.w %d0,%a0
.L6026:
	move.w %d0,%a1
	sub.w %a0,%a1
	move.w %a1,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6110
.L6027:
	tst.w %d2
	jeq .L6025
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6111
.L6025:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L6008
.L6007:
	move.l %a6,-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	moveq #0,%d2
	move.w -190(%a5),%d2
	lea (900,%a6),%a0
	move.l %a6,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L6010:
	cmp.b #1,5(%a0)
	jeq .L6112
.L6011:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6010
.L6114:
	move.w 2238(%a6),%d1
	move.w 2240(%a6),%a0
	cmp.w %a0,%d1
	jeq .L6020
	moveq #0,%d0
	move.w 2242(%a6),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6113
	cmp.w %a0,%d1
	jcc .L6015
.L6116:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L6098
.L6017:
	move.w %a0,2238(%a6)
.L6020:
	btst #0,2244(%a6)
	jeq .L6021
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L6022:
.L6029:
	add.w -190(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L6006
	cmp.w 56(%a6),%d1
	jcs .L6006
	move.b #2,59(%a6)
	jra .L6006
.L6110:
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L6027
.L6112:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L6012
	moveq #0,%d0
	move.l %d0,(%a0)
.L6115:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L6010
	jra .L6114
.L6012:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6115
.L6021:
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L6106:
	and.l #65535,%d2
	move.l %d2,%d0
	lsr.l #2,%d0
	move.l %d0,-166(%a5)
	jra .L6035
.L6015:
	cmp.w %d1,%d0
	jcc .L6017
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L6017
.L6098:
	move.w %d1,%a0
	move.w %a0,2238(%a6)
	jra .L6020
.L6113:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L6015
	jra .L6116
.L6070:
	cmp.w #0,%a3
	jlt .L6045
	cmp.w #0,%a2
	jlt .L6117
	cmp.l %a3,%a2
	jls .L6099
.L6047:
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
.L6122:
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
	jra .L6050
.L6117:
	move.l -202(%a5),%d0
	sub.l %a4,%d0
	cmp.l %a3,%d0
	jhi .L6047
.L6099:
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
	jra .L6050
.L6108:
	moveq #0,%d7
.L6054:
	move.l %d1,%a0
	add.l %d7,%a0
	lsr.l #1,%d7
	cmp.l %a0,%d0
	jcs .L6052
	add.l %d1,%d7
	sub.l %a0,%d0
.L6052:
	lsr.l #2,%d1
	jne .L6054
.L6053:
	move.w %d7,-38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a1,-42(%a5)
	move.w -212(%a5),-40(%a5)
	tst.w %d7
	jeq .L6055
	move.w %d7,%d4
	move.l %a6,%d6
	move.l %a4,-162(%a5)
	move.l -216(%a5),%a4
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
	move.l %d7,%d2
	move.w %a1,%d7
	cmp.b #1,-195(%a5)
	jls .L6118
	cmp.w #0,%a3
	jlt .L6119
.L6062:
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
.L6124:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jls .L6064
.L6107:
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
	jra .L6120
.L6045:
	move.l -206(%a5),%d0
	sub.l %a6,%d0
	cmp.w #0,%a2
	jlt .L6121
	cmp.l %a2,%d0
	jcs .L6047
.L6069:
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
	jra .L6050
.L6121:
	move.l -202(%a5),%d1
	sub.l %a4,%d1
	cmp.l %d0,%d1
	jls .L6069
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
	jra .L6122
.L6118:
	cmp.w #0,%a2
	jlt .L6123
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
.L6125:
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
	jra .L6124
.L6119:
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
	jra .L6124
.L6123:
	move.l -202(%a5),%a2
	sub.l -162(%a5),%a2
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
	jra .L6125
.L6057:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6109:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6000:
	pea g_anon_b85215ae8d6b7898386600af2b578148_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6127:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6129
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6130
	subq.w #2,%d0
	and.l #65535,%d0
	add.l %d0,%d0
	move.w .L6133(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6133:
	.word .L6137-.L6133
	.word .L6136-.L6133
	.word .L6135-.L6133
	.word .L6134-.L6133
	.word .L6132-.L6133
.L6132:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6163:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6340
.L6164:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6163
.L6129:
	clr.b %d0
.L6237:
.L6126:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6130:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6341
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6146:
	tst.l (%a2)
	jne .L6342
.L6147:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6146
	cmp.w #-1,-66(%a5)
	jeq .L6343
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6344
.L6180:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6183
.L6184:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6129
.L6182:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6129
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6129
.L6179:
	move.l %a3,%a2
	moveq #0,%d4
.L6185:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6186
	cmp.b #1,12(%a2)
	jeq .L6345
.L6186:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6185
	cmp.b #7,%d2
	jhi .L6346
	and.l #255,%d2
	muls.w #74,%d2
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d2.l)
	tst.b -52(%a5)
	jne .L6189
	st -60(%a5)
.L6189:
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
.L6190:
	tst.l (%a3)
	jeq .L6347
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6190
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6129
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6126
.L6342:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6147
	clr.b %d0
	jra .L6126
.L6134:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6143
	tst.b %d0
	jeq .L6348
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
.L6154:
	move.l 4(%a2),%a1
	cmp.w #0,%a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	moveq #0,%d0
.L6155:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6349
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6155
.L6159:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6154
	clr.b %d2
.L6157:
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6160:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6161
	tst.b %d2
	jne .L6198
.L6199:
	btst #0,10(%a3)
	jne .L6245
	cmp.l -68(%a5),%a2
	jeq .L6205
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6161
	addq.l #1,%a2
	jra .L6199
.L6135:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6129
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6350
	cmp.b %d3,%d0
	jls .L6129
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
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story6choice
	move.b -10(%a5),-65(%a5)
	lea (20,%sp),%sp
	move.b -65(%a5),%d5
	btst #0,%d5
	jne .L6351
.L6194:
	moveq #7,%d3
	cmp.l %d4,%d3
	jcs .L6195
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
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4push
	lea (12,%sp),%sp
	move.b -65(%a5),%d5
	btst #1,%d5
	jne .L6197
	moveq #0,%d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6197:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6356:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6136:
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
	jra .L6146
.L6137:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6138:
	tst.l (%a2)
	jne .L6352
.L6144:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6138
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	moveq #0,%d3
.L6174:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6173
	cmp.b #1,12(%a3)
	jeq .L6353
.L6173:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6174
	cmp.b #7,%d2
	jhi .L6354
	and.l #255,%d2
	move.w %d2,%d0
	muls.w #74,%d0
	move.l 8(%a5),%a4
	lea 16(%a4,%d0.l),%a3
	move.w #2,(%a3)
	move.w %d4,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6355
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6234:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6235
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
.L6236:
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jeq .L6129
.L6333:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6356
.L6352:
	pea -96(%a2)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6144
	clr.b %d0
	jra .L6126
.L6340:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6164
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6165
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
.L6167:
	move.l (%a2),%a3
	cmp.w #0,%a3
	jne .L6357
.L6170:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6167
.L6165:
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
	lea f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing,%a3
	move.l 8(%a5),%d2
	add.l #608,%d2
	move.w #96,%a2
	add.l 8(%a5),%a2
.L6207:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6211
	cmp.w #-20537,%d3
	jhi .L6211
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6213:
	cmp.w #2,(%a0)
	jeq .L6214
	cmp.w #5,%d4
	jls .L6214
	moveq #5,%d4
.L6214:
	cmp.b #2,59(%a0)
	jeq .L6216
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6216
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6216
	move.w %d1,%d4
.L6216:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6213
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6143
	tst.b %d1
	jne .L6358
	move.w #800,%a1
.L6226:
	lea (%a2,%a1.l),%a0
.L6221:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6222
	cmp.b #1,9(%a0)
	jeq .L6359
.L6222:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6221
.L6225:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6227
	move.w 2242(%a4),%d1
	jeq .L6227
	cmp.w %a1,%d0
	jls .L6228
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6229:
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
	jls .L6227
	move.w %a0,%d4
.L6227:
	tst.w %d4
	jne .L6233
	moveq #1,%d4
.L6233:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6207
.L6211:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6197
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6197
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6197
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6356
.L6353:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6173
.L6355:
	lsl.w #4,%d4
	jra .L6234
.L6200:
	cmp.l (%a0),%d1
	jne .L6203
	move.w %a1,%d5
	tst.b %d5
	jne .L6360
.L6203:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6200
	cmp.l -68(%a5),%a2
	jeq .L6205
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6161
.L6206:
	move.l %a2,%d4
	move.l %d0,%a2
.L6198:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	moveq #0,%d0
	jra .L6200
.L6360:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6245
	pea (%a0,%d0.l)
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6245
	cmp.l -68(%a5),%a2
	jeq .L6205
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6206
.L6161:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6344:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6180
.L6181:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6129
	cmp.w #-1,-44(%a5)
	jne .L6361
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6185
.L6183:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6184
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6129
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6182
.L6348:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6126
.L6345:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6186
.L6357:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6170
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6362
	jcc .L6170
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6363:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6167
	jra .L6165
.L6359:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6223
	moveq #50,%d1
.L6223:
	cmp.w %d4,%d1
	jcc .L6224
	move.w %d1,%d4
.L6224:
	cmp.w #1680,%a1
	jeq .L6225
	lea (%a2,%a1.l),%a0
	jra .L6221
.L6358:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6219:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6220
	move.w %a1,%d4
.L6220:
	cmp.l %a0,%d1
	jne .L6219
	move.w #800,%a1
	jra .L6226
.L6351:
	move.l -64(%a5),-(%sp)
	move.l %a2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Story4talk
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
	jra .L6194
.L6349:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6157
	pea (%a0,%d0.l)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6159
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6160
.L6205:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6129
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6356
.L6245:
	move.l %d4,%d0
	move.l %a2,%d4
.L6201:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6160
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCs6zfc5cxDHcF_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6356
.L6343:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6129
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6185
.L6235:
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
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game7walk_to
	lea (28,%sp),%sp
	cmp.b #-1,70(%a3)
	jne .L6333
	jra .L6129
.L6341:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6146
.L6347:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6129
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6356
.L6228:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6229
.L6362:
	cmp.b -64(%a5),%d0
	jcc .L6170
	move.b %d0,-64(%a5)
	jra .L6363
.L6361:
	move.w -44(%a5),-66(%a5)
	jra .L6182
.L6346:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6350:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6195:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6143:
	pea g_anon_b85215ae8d6b7898386600af2b578148_20_llvm_7136659927815811059
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6354:
	pea g_anon_23ffd2cf366dbc7672441a7688b8502c_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6365:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6366
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6371
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6371:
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
.L6368:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6366:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6373:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5order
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
	jeq .L6374
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6374:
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
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6379:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6587
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6588
.L6385:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6397
	cmp.b #2,%d1
	jne .L6589
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6590
	tst.b %d0
	jeq .L6419
	cmp.b #1,%d0
	jne .L6591
	cmp.b #68,%d1
	jhi .L6423
	cmp.b #66,%d1
	jhi .L6406
	cmp.b #55,%d1
	jeq .L6425
	cmp.b #64,%d1
	jne .L6378
.L6406:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6511
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row
.L6588:
	tst.b %d0
	jne .L6387
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6396
	tst.b %d1
	jeq .L6385
.L6387:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6378:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6587:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6378
	cmp.b #2,%d0
	jne .L6592
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6593
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6378
.L6389:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6394
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6378
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6589:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	tst.l %d0
	jne .L6401
	cmp.w #179,-38(%a5)
	jgt .L6401
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6406
	cmp.b #7,%d0
	jeq .L6407
	tst.b %d0
	jne .L6557
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6378
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6378
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6396
	tst.b %d0
	jne .L6483
	btst #0,184(%a2)
	jne .L6594
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6595
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6596
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6496:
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
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6611:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6592:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6378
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
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6503
	moveq #39,%d3
	cmp.l -34(%a5),%d3
	jcs .L6392
	move.w -32(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
	add.b #76,%d0
	jra .L6389
.L6397:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6557
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6415
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6415
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6500
	cmp.w #-1,%d0
	jeq .L6500
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6415:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6384:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6557:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6560
.L6504:
	moveq #7,%d0
.L6417:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6599:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6401:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6410
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6411
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6412
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6597
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6598
	tst.b %d0
	jeq .L6446
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6500
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6396
	tst.b %d0
	jeq .L6378
.L6500:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play9next_line
.L6598:
	tst.b %d0
	jne .L6504
.L6560:
	move.l -42(%a5),%a2
.L6577:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6599
.L6591:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6378
	and.l #255,%d1
	add.l %d1,%d1
	move.w .L6427(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6427:
	.word .L6425-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6426-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6426-.L6427
	.word .L6426-.L6427
	.word .L6428-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6378-.L6427
	.word .L6426-.L6427
.L6411:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6458
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6396
	tst.b %d0
	jne .L6458
	btst #0,184(%a2)
	jne .L6500
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	moveq #0,%d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6396
	cmp.l %d0,%d1
	jls .L6378
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6407:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5begin
.L6423:
	cmp.b #95,%d1
	jne .L6378
.L6424:
.L6426:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6577
.L6582:
	moveq #7,%d0
	jra .L6417
.L6425:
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
.L6428:
	cmp.b #7,%d0
	jeq .L6378
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6582
	jra .L6577
.L6593:
	clr.b %d0
	jra .L6389
.L6419:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6378
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6429
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L6431(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6431:
	.word .L6437-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6436-.L6431
	.word .L6429-.L6431
	.word .L6500-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6500-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6434-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6433-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6432-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6429-.L6431
	.word .L6430-.L6431
.L6429:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6378
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6396
	tst.b %d0
	jne .L6447
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play11choose_verb
.L6430:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
.L6432:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4load
.L6433:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4save
.L6434:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6600
.L6439:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6445
	btst #0,500(%a2)
	jeq .L6446
.L6445:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6435:
.L6442:
.L6600:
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
	jeq .L6439
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6446:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6436:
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
	jeq .L6505
	lea g_anon_c3279f8ea37228b2c93f60f488470068_21_llvm_5814831583939949865,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
.L6443:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6444
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6444:
	cmp.l %d1,%a0
	jne .L6443
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6437:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6590:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
.L6511:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row
.L6597:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6500
	tst.b 838(%a2)
	jne .L6500
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6396
	tst.b %d2
	jne .L6500
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6601
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play11choose_verb
.L6412:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6508
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6392
	move.w -26(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
.L6450:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6602
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6461
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6603
.L6468:
	cmp.w #3,%d1
	jgt .L6461
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6604
.L6469:
	cmp.w #3,%d1
	jgt .L6461
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6603:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6468
.L6604:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6469
.L6410:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6456
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6396
	tst.b %d0
	jne .L6456
	btst #0,184(%a2)
	jne .L6500
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6471
	moveq #16,%d0
.L6471:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6456:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6510
	moveq #0,%d0
.L6473:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6473
.L6472:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6605:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6458:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3end_llvm_5814831583939949865
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6378
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6605
.L6503:
	moveq #75,%d0
.L6391:
	jra .L6389
.L6602:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6462:
	cmp.b (%a0),%d0
	jeq .L6606
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6462
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6510:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6605
.L6461:
	cmp.b #-1,%d0
	jeq .L6378
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6573:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6612:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6508:
	st %d0
	jra .L6450
.L6483:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6378
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6378
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6607
.L6486:
	cmp.w #3,%d0
	jgt .L6378
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6608
.L6487:
	cmp.w #3,%d0
	jgt .L6378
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
.L6607:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6486
.L6608:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6487
.L6606:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6601:
	subq.l #2,%d0
	jne .L6378
	cmp.w #-1,-32(%a5)
	jeq .L6378
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6609
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6610
.L6477:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6610:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6478
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6477
.L6478:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6505:
	lea g_anon_c3279f8ea37228b2c93f60f488470068_22_llvm_5814831583939949865,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
	jra .L6443
.L6594:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCs6zfc5cxDHcF_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6378
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6489:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6490
.L6493:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6378
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6493
.L6490:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCs6zfc5cxDHcF_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6493
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_2d79c66542140c1c1c3f0fe72e1296e6_22,%a0
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_22+19,%d1
	moveq #0,%d0
.L6497:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6498
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6498:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6497
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6596:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6611
.L6447:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6573
.L6595:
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
	jra .L6612
.L6609:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6396:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6394:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6392:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5press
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
.L6614:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6615:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6615
	lea g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a0
	moveq #0,%d1
.L6616:
	move.w %d1,-4206(%a5)
	move.w -4206(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6616
	moveq #4,%d7
	move.l %d7,-4146(%a5)
	move.l %a5,%d0
	add.l #-4146,%d0
	lea g_anon_b134764aafe064465c6579578ae6381b_6,%a1
	moveq #0,%d0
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
	cmp.w #0,%a0
	jeq .L6617
.L6618:
	cmp.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6619
	cmp.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6617
.L6619:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6617
	move.l %d0,%a0
	jra .L6618
.L6617:
	move.l %d4,%d5
	lsr.l #1,%d5
	and.l #2147483640,%d5
	btst #1,15(%a1)
	jne .L6620
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6621
.L6622:
	cmp.w #0,%a1
	jne .L6625
	move.l %a0,%a1
.L6623:
.L6624:
	move.l (%a0),%a0
	cmp.w #0,%a0
	jeq .L6621
.L6625:
	move.l 4(%a0),%d0
	cmp.l 4(%a1),%d0
	jls .L6624
	move.l %a0,%a1
	jra .L6624
.L6621:
	move.l 4(%a1),%d0
	cmp.l #4096,%d0
	jcs .L6900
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
	jeq .L6620
.L6627:
	and.w #65528,%d4
	tst.l %d2
	jeq .L6628
	move.l %d4,%d5
	add.l #-12288,%d5
.L6628:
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
	jne .L6629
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
	jcs .L6901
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
.L6629:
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
	moveq #0,%d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7REQUEST,%a1
	moveq #0,%d1
	move.l -4194(%a5),%a2
	move.l (%a2),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6631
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
.L6631:
	tst.l %d4
	jne .L6632
	moveq #0,%d5
.L6632:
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
.L6633:
	moveq #4,%d3
	move.l %d3,-4198(%a5)
	lea g_anon_b134764aafe064465c6579578ae6381b_7,%a1
	moveq #33,%d0
	move.l -4198(%a5),%a0
	move.l (%a0),%a6
	jsr -552(%a6)
	move.l %d0,(%a3)
	tst.l %d0
	jne .L6635
	move.l (%a2),%d1
.L6636:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6636
	subq.l #1,%d2
	jne .L6633
	move.w #0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+228
.L6634:
	move.l -3914(%a5),-4226(%a5)
	move.l -3902(%a5),-4218(%a5)
	move.l -3910(%a5),%d1
	move.l -4226(%a5),%d0
	sub.l %d1,%d0
	cmp.l #6143,%d0
	jls .L6776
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
	jne .L6776
	add.l #12288,%d1
	move.l %d1,-3910(%a5)
	move.l -3926(%a5),%d2
	move.l -3922(%a5),%d3
	moveq #3,%d4
	lea f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk4read,%a2
	move.l -4234(%a5),%d7
.L6640:
	pea 1024.w
	move.l %d7,-(%sp)
	pea 2.w
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	lea (-4200,%a5),%a0
	jsr (%a2)
	lea (20,%sp),%sp
	cmp.b #-1,-4200(%a5)
	jeq .L6641
	subq.l #1,%d4
	jne .L6640
.L6639:
.L6773:
.L6774:
.L6775:
.L6776:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6620:
	moveq #0,%d2
	moveq #0,%d6
	jra .L6628
.L6635:
	move.l (%a3),%a6
	move.l #g_anon_b134764aafe064465c6579578ae6381b_1,%d1
	move.l #1005,%d2
	jsr -30(%a6)
	move.l %d0,%d2
	move.l %d0,-3926(%a5)
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+228
	tst.l %d2
	jeq .L6634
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
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+230
	move.w -1352(%a5),g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+232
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
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+234
	move.w -1352(%a5),g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+236
	move.w -1350(%a5),g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+238
	jra .L6634
.L6641:
	add.l %d6,%d5
	move.l %d5,-4222(%a5)
	move.l -3898(%a5),%d0
	move.l -4218(%a5),%d1
	sub.l %d0,%d1
	cmp.l #1023,%d1
	jls .L6776
	move.l -3906(%a5),%d1
	move.l %d1,%a0
	add.l %d0,%a0
	move.l %a0,-4238(%a5)
	add.l #1024,%d0
	move.l %d0,-3898(%a5)
	tst.l %d1
	jeq .L6776
	pea 1024.w
	move.l -4234(%a5),-(%sp)
	move.l %a0,-(%sp)
	jsr memcpy
	move.l -4238(%a5),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b 1(%a1),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a1),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a1),%d0
	lea (12,%sp),%sp
	cmp.l #1195462228,%d0
	jne .L6776
	moveq #0,%d0
	move.b 4(%a1),%d0
	lsl.l #8,%d0
	or.b 5(%a1),%d0
	cmp.w #3,%d0
	jne .L6776
	cmp.b #63,9(%a1)
	jhi .L6776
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
.L6642:
	move.l -4238(%a5),%a0
	moveq #0,%d3
	move.b 9(%a0),%d3
	cmp.l %d3,%a6
	jcc .L6643
	move.l %a6,%d3
.L6643:
	tst.l %d3
	jne .L6902
	move.l %a6,%d2
.L6646:
	move.b %d2,(%a3)
	addq.l #1,%a3
	addq.l #1,%a6
	moveq #63,%d0
	cmp.l %a6,%d0
	jne .L6642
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
	move.l #f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4need,%d7
	move.l %d7,%a0
	jsr (%a0)
	move.l -4096(%a5),%d5
	lea (24,%sp),%sp
	jeq .L6776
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
	cmp.w #0,%a2
	jeq .L6776
	move.l -4100(%a5),%d6
	move.l -3914(%a5),%d4
	move.l -3910(%a5),%d2
	move.l %d4,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6776
	move.l -3918(%a5),%a3
	move.l %d2,%d0
	add.l #14400,%d0
	cmp.w #0,%a3
	jeq .L6776
	lea (%a3,%d2.l),%a6
	move.l %a6,-3948(%a5)
	move.l #320,-3944(%a5)
	moveq #72,%d1
	move.l %d1,-3940(%a5)
	moveq #5,%d3
	move.l %d3,-3936(%a5)
	moveq #40,%d1
	move.l %d1,-3932(%a5)
	move.l %d4,%d1
	sub.l %d0,%d1
	cmp.l #583,%d1
	jls .L6776
	add.l %a3,%d0
	move.l %d0,-4234(%a5)
	move.l %d2,%d3
	add.l #14984,%d3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.l #135,%d6
	jls .L6903
	sub.l %d3,%d4
	moveq #79,%d0
	cmp.l %d4,%d0
	jcc .L6776
	lea (68,%a2),%a4
	add.l #15064,%d2
	move.l %d2,-3910(%a5)
	add.l %d3,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 68(%a2),%d0
	move.b %d0,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_0
	move.b 69(%a2),%d0
	move.b %d0,g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_1
	move.l (%a0),%a0
	addq.l #4,%a0
	move.l %a2,%d2
	add.l #132,%d2
	lea (12,%sp),%sp
.L6649:
	move.l %a4,%a1
	addq.l #4,%a4
	clr.w %d1
	move.b (%a4),%d1
	lsl.w #8,%d1
	clr.w %d0
	move.b 1(%a4),%d0
	or.w %d0,%d1
	moveq #0,%d0
	move.b 6(%a1),%d0
	lsl.l #8,%d0
	or.b 7(%a1),%d0
	move.w %d1,(%a0)
	lea (2,%a0),%a1
	move.w %d0,(%a1)
	addq.l #4,%a0
	cmp.l %d2,%a4
	jne .L6649
	pea 72(%a3)
	move.l %a3,-(%sp)
	move.l %a5,%d3
	add.l #-3948,%d3
	move.l %d3,-(%sp)
	pea -3918(%a5)
	move.l %a5,%d4
	add.l #-3720,%d4
	move.l %d4,-(%sp)
	lea f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE3newBX_,%a4
	jsr (%a4)
	lea (20,%sp),%sp
	cmp.b #2,-3703(%a5)
	jeq .L6776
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
	jeq .L6776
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
	moveq #64,%d3
	move.l %d3,-3300(%a5)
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
	lea f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -3316(%a5),%d5
	move.l -3320(%a5),%d4
	move.l %d4,-(%sp)
	move.l %d5,-(%sp)
	jsr __mulsi3
	move.w #-40,%a0
	add.l %d0,%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (20,%sp),%sp
	tst.l %d4
	jeq .L6653
	move.l -3332(%a5),%d2
	moveq #0,%d3
.L6652:
	addq.l #1,%d3
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d5,%d2
	cmp.l %d4,%d3
	jne .L6652
.L6653:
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
	lea f__RNvMs_NtCs7K3MQZsInak_17amiga_bare_screen6copperINtB4_4ListNtCs8DWOdZIJEbT_12amiga_screen6LayoutE7coloursBX_,%a6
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
	jsr f__RNvMs0_Cs8DWOdZIJEbT_12amiga_screenNtB5_6Screen4dark
	move.l -3260(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCs7K3MQZsInak_17amiga_bare_screen14vertical_blank,g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0
	move.w -3344(%a5),%d5
	move.b -3079(%a5),%d2
	addq.l #4,%sp
	cmp.b #2,%d2
	jeq .L6776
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
	jeq .L6776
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
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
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
	jcc .L6654
	move.b 9(%a2),%d5
	move.l -3914(%a5),-4222(%a5)
	move.l -3910(%a5),-4230(%a5)
	tst.b %d5
	jne .L6904
	moveq #0,%d0
	clr.l -4234(%a5)
.L6655:
	move.l -3918(%a5),%d5
	move.l -4230(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3910(%a5)
	tst.l %d5
	jeq .L6662
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	pea -4080(%a5)
	jsr f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4head
	move.l -4222(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jhi .L6905
.L6662:
	clr.b %d2
.L6675:
	moveq #4,%d0
	move.l %d0,-3532(%a5)
	move.l -4238(%a5),%d5
	move.l -3532(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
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
	lea g_switch_table_amiga_main_29,%a0
	moveq #0,%d1
	move.b (%a0,%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6744
	lsl.l #2,%d2
	lea g_switch_table_amiga_main,%a0
	move.l (%a0,%d2.l),%a0
	add.l %a0,%d1
	moveq #0,%d0
.L6747:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6748
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6748:
	cmp.l %d1,%a0
	jne .L6747
.L6744:
	move.l -760(%a5),%d0
	lea g_anon_feec2ae1b0add13e32a881d720988751_21,%a0
.L6749:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6750
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6750:
	cmp.l #g_anon_feec2ae1b0add13e32a881d720988751_21+6,%a0
	jne .L6749
	move.l -4226(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (f__RNvMNtCscG0JBnaBJ0q_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_feec2ae1b0add13e32a881d720988751_22,%a0
.L6751:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6752
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6752:
	cmp.l #g_anon_feec2ae1b0add13e32a881d720988751_22+8,%a0
	jne .L6751
	move.l -4218(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L6906
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -3050(%a5),%d4
	move.l -3054(%a5),%d3
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d3
	jeq .L6758
	move.l -3066(%a5),%d2
	moveq #0,%d5
.L6757:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6757
.L6758:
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
	jne .L6907
	moveq #4,%d2
.L6755:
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
	tst.l %d3
	jeq .L6765
	move.l %d7,%d2
	add.l %d7,%d2
	add.l -3066(%a5),%d2
	or.w #768,%d6
	moveq #0,%d5
.L6764:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d4,%d2
	cmp.l %d3,%d5
	jne .L6764
.L6765:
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
	pea 44.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCs7K3MQZsInak_17amiga_bare_screen4text4draw
	moveq #15,%d6
	and.l %d0,%d6
	lea (48,%sp),%sp
	sne %d6
	ext.w %d6
	lsr.l #4,%d0
	move.w %d4,%d1
	moveq #15,%d5
	lsr.w %d5,%d1
	add.w %d4,%d1
	asr.w #1,%d1
	move.w %d0,%d5
	sub.w %d6,%d5
	cmp.w %d5,%d1
	jge .L6761
	move.w %d1,%d5
.L6761:
	move.l -3058(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6762
	moveq #14,%d0
.L6762:
	move.w %d0,%d6
	tst.w %d5
	jle .L6769
	cmp.w #2,%d1
	jgt .L6766
.L6769:
	jsr (%a3)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
.L6768:
	move.l (%a2),%d1
.L6772:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6772
	move.l (%a2),%d1
	jra .L6772
.L6902:
	moveq #0,%d2
.L6645:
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
	jne .L6794
	cmp.b %d6,%d5
	jeq .L6646
.L6794:
	addq.l #1,%d2
	cmp.l %d3,%d2
	jne .L6645
	move.l %a6,%d2
	jra .L6646
.L6907:
	cmp.l #316,%d0
	jhi .L6908
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6755
.L6904:
	and.l #255,%d5
	moveq #0,%d2
	clr.l -4234(%a5)
	lea f__RNvMs0_NtCs6nRK4HFfLfd_17amiga_bare_format4diskNtB5_4List4part,%a6
	move.l %a5,%d6
	add.l #-3982,%d6
.L6657:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	cmp.b #5,-3972(%a5)
	jne .L6658
	tst.b -3970(%a5)
	jeq .L6909
.L6658:
	cmp.l %d5,%d2
	jne .L6657
.L6911:
.L6661:
	move.l -4234(%a5),%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -4222(%a5),%d1
	sub.l -4230(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6655
	clr.b %d2
	jra .L6675
.L6909:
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
	move.l %a2,-(%sp)
	lea (-4116,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game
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
	jne .L6910
	moveq #0,%d0
.L6659:
	add.l %a1,%d0
	cmp.l -4234(%a5),%d0
	jls .L6658
	move.l %d0,-4234(%a5)
	cmp.l %d5,%d2
	jne .L6657
	jra .L6911
.L6910:
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	move.l %d3,%d1
	lsl.l #8,%d1
	add.l %d1,%d3
	add.l %d3,%d0
	jra .L6659
.L6766:
	move.l -3066(%a5),%a4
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
	tst.l %d3
	jeq .L6769
	move.l %d3,-(%sp)
	move.l %d4,%a0
	pea (%a0,%d4.l)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d0,%a4
	move.w %d6,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	or.w %d5,%d0
	move.w %d0,%a2
	moveq #0,%d6
.L6770:
	move.l %d6,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jeq .L6912
.L6792:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d2,14676048
	move.l %a4,14676052
	move.w %a2,14676056
	add.l %d4,%a4
	cmp.l %d3,%d6
	jeq .L6769
.L6896:
	move.l %d6,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%d6
	subq.l #2,%d5
	jne .L6792
.L6912:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d2,14676048
	move.l %a4,14676052
	move.w %a2,14676056
	add.l %d4,%a4
	cmp.l %d3,%d6
	jne .L6896
	jra .L6769
.L6908:
	move.l #316,%d0
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6755
.L6901:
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
	jra .L6629
.L6900:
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
	jne .L6627
	jra .L6620
.L6905:
	move.l -4230(%a5),%d4
	add.l %d5,%d4
	move.l %d4,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,-4227(%a5)
	move.l %d4,%d6
	and.l #16777215,%d6
	move.l -4080(%a5),%a6
	move.l %d2,%d1
	add.l #5632,%d1
	move.l %d1,-3910(%a5)
	lea (-3596,%a5),%a2
	moveq #0,%d3
.L6663:
	pea 16.w
	pea .LC0
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d3
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d0
	cmp.l %d3,%d0
	jne .L6663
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
	move.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4GAME,-286(%a5)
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
	move.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_2d79c66542140c1c1c3f0fe72e1296e6_17,-4056(%a5)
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
	move.l %a5,%d5
	add.l #-3894,%d5
	lea f__RNvMs_NtCs8DWOdZIJEbT_12amiga_screen5boardNtB6_6Screen5board,%a2
.L6664:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d5,-(%sp)
	pea -3078(%a5)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6664
	move.l %a5,%d3
	add.l #-1840,%d3
	move.l %a5,%d4
	add.l #-4056,%d4
	move.l %a5,%d6
	add.l #-4064,%d6
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait,%a6
.L6665:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	pea -3928(%a5)
	move.l %d3,-(%sp)
	move.l %d4,-(%sp)
	move.l %d7,%a1
	jsr (%a1)
	move.l -4056(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jeq .L6913
.L6666:
	move.l -4052(%a5),%d2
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
	move.l -4064(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6914
	move.l %d0,-274(%a5)
	move.l -4060(%a5),-270(%a5)
	tst.l %d2
	jeq .L6915
	moveq #0,%d2
	move.b (%a2),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1752(%a5),-(%sp)
	move.l -1756(%a5),-(%sp)
	lea (-4122,%a5),%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5partsINtB2_5PartsNtNtCsazcz32V61U9_9adv_parts4disk4KindE4findCscG0JBnaBJ0q_10amiga_game
	lea (20,%sp),%sp
	tst.w -4122(%a5)
	jeq .L6673
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	pea -3928(%a5)
	move.l %d3,-(%sp)
	pea -4088(%a5)
	move.l %d7,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.l -4088(%a5)
	jeq .L6916
.L6673:
	moveq #2,%d0
	cmp.l -3038(%a5),%d0
	jcc .L6917
	move.l -3042(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L6918
.L6677:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6675
.L6929:
	move.l -306(%a5),%a2
	cmp.w #2,6(%a2)
	jeq .L6688
	tst.l 52(%a2)
	jeq .L6688
	cmp.b #-2,34(%a2)
	jeq .L6919
.L6688:
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	pea -298(%a5)
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game
	lea (16,%sp),%sp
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
	moveq #1,%d5
	and.l %d0,%d5
	move.l %d5,-(%sp)
	pea 1.w
	jsr f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press,-4234(%a5)
	lea (150,%a4),%a0
	move.l %a0,-4230(%a5)
	lea (-4138,%a5),%a1
	move.l %a1,-4222(%a5)
	lea (-4142,%a5),%a0
	move.l %a0,-4242(%a5)
.L6689:
	pea -4128(%a5)
	move.l -4234(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-4128(%a5)
	jne .L6690
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	addq.l #4,%sp
	cmp.w #255,%d2
	jne .L6675
	move.l (%a2),%d4
	move.l -18(%a5),%d5
	move.l %d4,%d3
	sub.l %d5,%d3
	moveq #10,%d0
	cmp.l %d3,%d0
	jcc .L6694
	moveq #10,%d3
.L6694:
	move.l %d4,-18(%a5)
	cmp.l %d4,%d5
	jne .L6784
.L6703:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6696
	and.b #1,%d0
.L6697:
	jeq .L6708
.L6837:
	move.b -2(%a5),%d0
.L6707:
	tst.b %d0
	jne .L6708
	move.l %d4,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L6920
.L6708:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6709
	and.w #255,%d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+224
.L6709:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6710
	tst.b %d0
	jne .L6921
.L6711:
	move.w -840(%a5),%d1
	move.b %d1,%d6
	and.b #1,%d6
	btst #0,%d1
	jeq .L6717
	move.w -838(%a5),%d2
	clr.l -4246(%a5)
.L6716:
	cmp.w #2,-618(%a5)
	jeq .L6787
	move.l -488(%a5),%a0
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L6922
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L6923
.L6718:
	cmp.w #159,%d2
	jle .L6788
	and.l #65535,%d2
	move.l %d2,%a0
	lea (-160,%a0),%a0
	add.l #-320,%d0
	cmp.l %d0,%a0
	jcc .L6721
	move.l %a0,%d0
.L6721:
	move.l %d0,%d2
	lsl.l #8,%d2
	move.l -246(%a5),%d7
	cmp.l %d4,%d5
	jne .L6924
.L6722:
	move.l %d7,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d6
	jne .L6725
	move.l -4246(%a5),%a0
	cmp.b #1,13(%a0)
	jne .L6725
	tst.b -2(%a5)
	jne .L6725
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,%a0
	move.w 152(%a0),%d0
	add.w %d3,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6725:
	move.l -306(%a5),%a0
	move.w -336(%a5),102(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6726
	or.b %d3,%d0
	jne .L6727
.L6728:
	btst #0,-656(%a5)
	jne .L6732
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6710
	tst.b %d2
	jne .L6925
	move.b -2(%a5),%d2
	jne .L6741
	moveq #0,%d3
.L6777:
	move.b -208(%a5),%d1
	cmp.b #16,%d1
	jhi .L6710
	add.l %d3,%d3
	cmp.b %d2,%d1
	jeq .L6926
.L6737:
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
	jne .L6740
.L6743:
	move.l (%a2),%a0
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6692:
.L6741:
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6689
.L6916:
	moveq #0,%d2
	move.b -4084(%a5),%d2
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	moveq #0,%d0
	move.b -4083(%a5),%d0
	swap %d0
	clr.w %d0
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	clr.w %d0
	swap %d0
.L6667:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6674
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
	move.l %d4,-(%sp)
	move.l %d7,%a1
	jsr (%a1)
	move.l -4056(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jne .L6666
.L6913:
	move.b -4052(%a5),%d2
	move.b -4051(%a5),%d0
	jra .L6667
.L6914:
	move.b -4060(%a5),%d2
	move.b -4059(%a5),%d0
	jra .L6667
.L6674:
	cmp.b #-1,%d2
	jne .L6675
	jra .L6673
.L6918:
	pea 8.w
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-4134,%d2
	move.l #f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press,-4234(%a5)
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle,%a6
.L6678:
	move.l %d2,-(%sp)
	move.l -4234(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-4134(%a5)
	jne .L6679
.L6928:
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L6927
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	move.l %d2,-(%sp)
	move.l -4234(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-4134(%a5)
	jeq .L6928
.L6679:
	move.l %d2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6678
.L6927:
	move.l -306(%a5),%d6
	move.l -310(%a5),%d4
	moveq #0,%d2
	move.b %d3,%d2
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	pea -4072(%a5)
	move.l %d7,%a0
	jsr (%a0)
	move.l -4072(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6683
.L6684:
	move.l %d0,-274(%a5)
	move.l -4068(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+252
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
.L6931:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6675
	jra .L6929
.L6683:
	move.b -4068(%a5),%d0
	cmp.b #1,%d0
	jls .L6930
	moveq #0,%d1
	move.b -4067(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4wait
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	pea -4072(%a5)
	move.l %d7,%a1
	jsr (%a1)
	move.l -4072(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6683
	move.l %d0,-274(%a5)
	move.l -4068(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+252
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
	jra .L6931
.L6784:
	moveq #0,%d6
	move.b -655(%a5),%d2
	and.b #1,%d2
.L6695:
	addq.l #1,%d6
	move.b -1(%a5),%d0
	tst.b %d2
	jeq .L6785
.L6933:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6786
.L6934:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L6932
.L6700:
	cmp.l %d3,%d6
	jcc .L6703
	addq.l #1,%d6
	move.b -1(%a5),%d0
	tst.b %d2
	jne .L6933
.L6785:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L6934
.L6786:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6700
.L6932:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCs6zfc5cxDHcF_9adv_rules4timeNtB4_4Game4pass
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (12,%sp),%sp
	cmp.w #255,%d2
	jne .L6675
	btst #0,%d0
	jne .L6703
	cmp.l %d3,%d6
	jcc .L6703
	move.b -655(%a5),%d2
	and.b #1,%d2
	jra .L6695
.L6924:
	tst.w %d1
	jne .L6789
	moveq #22,%d5
	moveq #0,%d4
.L6724:
	addq.l #1,%d4
	move.l %d5,-(%sp)
	move.l %d2,%d1
	sub.l %d7,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	asr.l #8,%d0
	add.l %d0,%d7
	cmp.l %d3,%d4
	jne .L6724
	move.l %d7,-246(%a5)
	jra .L6722
.L6726:
	move.b -335(%a5),%d2
	cmp.b -333(%a5),%d2
	jeq .L6728
.L6727:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L6935
	moveq #0,%d2
	clr.b %d3
.L6730:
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
	jra .L6728
.L6926:
	tst.l %d3
	jeq .L6741
	lea (150,%a4),%a0
	moveq #0,%d0
.L6738:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6737
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6738
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6689
.L6740:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a0
	move.l %a0,-4246(%a5)
	clr.b %d4
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,%a6
.L6742:
	addq.l #2,-4246(%a5)
	move.l -302(%a5),%d5
	move.l -4246(%a5),%a1
	moveq #0,%d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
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
	cmp.l -4246(%a5),%d3
	jeq .L6743
	addq.l #2,-4246(%a5)
	move.l -302(%a5),%d5
	move.l -4246(%a5),%a1
	moveq #0,%d0
	move.w -2(%a1),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCsazcz32V61U9_9adv_parts5storyNtB5_5Words4text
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
	cmp.l -4246(%a5),%d3
	jne .L6742
	jra .L6743
.L6921:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a0
	move.b -653(%a5),%d0
	lea (6,%a4),%a1
	move.l %a1,-4246(%a5)
.L6713:
	move.l -4246(%a5),%a1
	cmp.b 12(%a1),%d0
	jeq .L6936
	moveq #16,%d1
	add.l %d1,-4246(%a5)
	cmp.l -4246(%a5),%a0
	jne .L6713
	jra .L6711
.L6920:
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
	move.l -302(%a5),%d2
	move.l %d2,%d6
	addq.l #4,%d6
	pea 200.w
	pea 11.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_36_llvm_5814831583939949865
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l -4246(%a5),-(%sp)
	lea f__RNvMNtCscG0JBnaBJ0q_10amiga_game4rowsNtB2_4Rows3add,%a6
	jsr (%a6)
	pea 207.w
	pea 15.w
	pea g_anon_c3279f8ea37228b2c93f60f488470068_17_llvm_5814831583939949865
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %d2,%a0
	move.l (%a0),-(%sp)
	move.l -4246(%a5),-(%sp)
	jsr (%a6)
	lea (48,%sp),%sp
	jra .L6708
.L6732:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6741
	move.b -658(%a5),%d2
	moveq #0,%d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6777
.L6710:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6690:
	pea -4128(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6689
.L6788:
	moveq #0,%d2
	move.l -246(%a5),%d7
	cmp.l %d4,%d5
	jeq .L6722
	jra .L6924
.L6787:
	move.l #320,%d0
	jra .L6718
.L6717:
	move.w -242(%a5),%d2
	add.w #160,%d2
	clr.l -4246(%a5)
	moveq #1,%d6
	jra .L6716
.L6696:
	move.b %d0,%d2
	and.b #1,%d2
	move.l %a4,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6708
	tst.b %d2
	jne .L6837
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6707
.L6936:
	move.w -840(%a5),%d1
	move.b %d1,%d6
	and.b #1,%d6
	btst #0,%d1
	jne .L6715
	move.w 4(%a1),%d2
	jra .L6716
.L6925:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6741
	moveq #0,%d3
	move.b %d2,%d3
	jra .L6777
.L6935:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-4110,%a5),%a0
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store4find_llvm_8271731016501431588
	lea (16,%sp),%sp
	btst #0,-4109(%a5)
	jeq .L6728
	move.l -4108(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game5storeNtB2_5Store5bytes_llvm_8271731016501431588
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6728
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
	jra .L6728
.L6789:
	moveq #11,%d5
	moveq #0,%d4
	jra .L6724
.L6715:
	move.w -838(%a5),%d2
	clr.b %d6
	jra .L6716
.L6930:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6675
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCs6zfc5cxDHcF_9adv_rulesNtB2_4Game5begin
	move.l %a4,-(%sp)
	jsr f__RNvMNtCscG0JBnaBJ0q_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6675
	jra .L6929
.L6919:
	move.l -310(%a5),-(%sp)
	move.l %d5,%a0
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare4diskNtB2_4Disk3end
	move.w -3894(%a5),34(%a2)
	addq.l #4,%sp
	move.b #1,360(%a2)
	move.l -310(%a5),%a0
	move.l 6(%a0),-(%sp)
	move.l 2(%a0),-(%sp)
	pea -298(%a5)
	move.l %d5,-(%sp)
	jsr f__RNvMNtCsdOJKnJE3oxg_10amiga_bare5savesINtB2_5SavesNtNtCsazcz32V61U9_9adv_parts4disk4KindE4loadCscG0JBnaBJ0q_10amiga_game
	lea (16,%sp),%sp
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
	moveq #1,%d5
	and.l %d0,%d5
	move.l %d5,-(%sp)
	pea 1.w
	jsr f__RINvNtCscG0JBnaBJ0q_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5press,-4234(%a5)
	lea (150,%a4),%a0
	move.l %a0,-4230(%a5)
	lea (-4138,%a5),%a1
	move.l %a1,-4222(%a5)
	lea (-4142,%a5),%a0
	move.l %a0,-4242(%a5)
	jra .L6689
.L6922:
	pea g_anon_75143c589dfee525b9c09e7af7f1fe4e_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6923:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L6654:
	pea g_anon_8f2375fc22665ac3c19ee676cbd028aa_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6915:
	pea g_anon_b134764aafe064465c6579578ae6381b_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6906:
	pea g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6917:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6903:
	pea g_anon_8c3f7520535ffe38b83c60402c1f24d6_18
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
.L6938:
	cmp.w #0,%a5
	jeq .L6937
.L6940:
	cmp.b #1,4(%a5)
	jeq .L6949
.L6941:
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6940
.L6937:
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L6949:
	tst.b 7(%a5)
	jmi .L6941
	btst #1,8(%a5)
	jne .L6941
	moveq #4,%d1
	move.l %d1,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6942
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d0
	move.l %d0,%a6
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lsl.l #2,%d0
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %d2,(%a2)
	move.b %d1,(%a1)
.L6942:
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6940
	jra .L6937
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12344,-(%sp)
.L6951:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a0
	move.l %d0,%d2
	sub.l %d1,%d2
	ext.w %d2
	lea (%a0,%d2.w),%a0
	cmp.w #0,%a0
	jlt .L6969
	cmp.w #319,%a0
	jls .L6953
	move.w #319,%a0
.L6953:
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	ext.w %d0
	move.l %d2,%a4
	lea (%a4,%d0.w),%a3
	move.l %a3,%d2
	jmi .L6970
	cmp.w #255,%a3
	jls .L6955
	moveq #0,%d2
	not.b %d2
.L6955:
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
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L6957
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d0
	move.b %d0,%d2
	addq.b #1,%d2
	and.b #15,%d2
	move.b g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,20(%sp)
	cmp.b 20(%sp),%d2
	jeq .L6957
	and.l #255,%d0
	move.l %d0,%a3
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lsl.l #2,%d0
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a4
	move.l %d3,(%a4)
	move.b %d2,(%a2)
.L6957:
	move.w %a1,%d0
	and.b %d0,%d1
	jeq .L6960
	lea g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6960
	and.l #255,%d0
	move.l %d0,%a2
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lsl.l #2,%d0
	add.l #g__RNvNtCsdOJKnJE3oxg_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %a0,(%a2)
	move.b %d1,(%a1)
.L6960:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L6962
	jsr f__RNvCs7K3MQZsInak_17amiga_bare_screen14vertical_blank
.L6962:
	move.l g__RNvNtCsdOJKnJE3oxg_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L6950
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	jra f__RNvYNCNvNtCsdSon9bCHNlh_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L6963:
.L6950:
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	rts
.L6970:
	moveq #0,%d2
	jra .L6955
.L6969:
	sub.l %a0,%a0
	jra .L6953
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
.L6972:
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
.L6975:
	btst #5,%d0
	jne .L6976
	tst.l %d0
	jne .L6983
	move.l %d1,%d0
	move.l %a0,%d1
.L6977:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6976:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	moveq #0,%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6983:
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
.L6985:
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
.L6988:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L6994
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jlt .L6995
.L6990:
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
	jmi .L6996
.L6987:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6996:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6995:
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
	jpl .L6987
	jra .L6996
.L6994:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jge .L6990
	jra .L6995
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
.L6998:
	btst #5,%d0
	jne .L6999
	tst.l %d0
	jne .L7006
	move.l %d1,%d0
	move.l %a0,%d1
.L7000:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6999:
	and.l #31,%d0
	lsr.l %d0,%d1
	moveq #0,%d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L7006:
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
.L7008:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L7014
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L7015
.L7010:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L7016
.L7007:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7016:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L7015:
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
	jge .L7007
	jra .L7016
.L7014:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L7010
	jra .L7015
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L7018:
	btst #5,%d1
	jne .L7019
	tst.l %d1
	jne .L7026
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L7020:
	move.l (%sp)+,%d2
	rts
.L7019:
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
.L7026:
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
.L7028:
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
	.section	.rodata.g_anon_133417244e33de3ed4d467544e667895_6,"a"
	.align	2
	.type	g_anon_133417244e33de3ed4d467544e667895_6, @object
	.size	g_anon_133417244e33de3ed4d467544e667895_6, 16
g_anon_133417244e33de3ed4d467544e667895_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_133417244e33de3ed4d467544e667895_4,"a"
	.align	2
	.type	g_anon_133417244e33de3ed4d467544e667895_4, @object
	.size	g_anon_133417244e33de3ed4d467544e667895_4, 16
g_anon_133417244e33de3ed4d467544e667895_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_133417244e33de3ed4d467544e667895_3,"a"
	.align	2
	.type	g_anon_133417244e33de3ed4d467544e667895_3, @object
	.size	g_anon_133417244e33de3ed4d467544e667895_3, 16
g_anon_133417244e33de3ed4d467544e667895_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCs7K3MQZsInak_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0, 4
g__RNvCs7K3MQZsInak_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_83d3bbdd3d7f75af418c048a408719e1_9,"a"
	.align	2
	.type	g_anon_83d3bbdd3d7f75af418c048a408719e1_9, @object
	.size	g_anon_83d3bbdd3d7f75af418c048a408719e1_9, 20
g_anon_83d3bbdd3d7f75af418c048a408719e1_9:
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
	.section	.rodata.g_anon_83d3bbdd3d7f75af418c048a408719e1_7,"a"
	.type	g_anon_83d3bbdd3d7f75af418c048a408719e1_7, @object
	.size	g_anon_83d3bbdd3d7f75af418c048a408719e1_7, 1
g_anon_83d3bbdd3d7f75af418c048a408719e1_7:
	.ascii	">"
	.section	.rodata.g_anon_83d3bbdd3d7f75af418c048a408719e1_6,"a"
	.type	g_anon_83d3bbdd3d7f75af418c048a408719e1_6, @object
	.size	g_anon_83d3bbdd3d7f75af418c048a408719e1_6, 1
g_anon_83d3bbdd3d7f75af418c048a408719e1_6:
	.ascii	"<"
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_21,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_21, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_21, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_19,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_19, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_19, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_18,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_18, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_18, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_18:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_16,"a"
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_16, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_16, 2
g_anon_8f2375fc22665ac3c19ee676cbd028aa_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_15,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_15, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_15, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_14,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_14, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_14, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_13,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_13, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_13, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_12,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_12, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_12, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_11,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_11, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_11, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_9,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_9, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_9, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_8,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_8, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_8, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_6,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_6, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_6, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_4,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_4, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_4, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_3,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_3, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_3, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_8f2375fc22665ac3c19ee676cbd028aa_1,"a"
	.align	2
	.type	g_anon_8f2375fc22665ac3c19ee676cbd028aa_1, @object
	.size	g_anon_8f2375fc22665ac3c19ee676cbd028aa_1, 16
g_anon_8f2375fc22665ac3c19ee676cbd028aa_1:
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
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_46_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_46_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_46_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_46_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_45_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_45_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_45_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_45_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_44_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_43_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_43_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_43_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_43_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_42_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_42_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_42_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_42_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_40_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_37_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_37_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_37_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_37_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_36_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_36_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_36_llvm_5814831583939949865, 11
g_anon_c3279f8ea37228b2c93f60f488470068_36_llvm_5814831583939949865:
	.ascii	"Begin again"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_35_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_35_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_35_llvm_5814831583939949865, 20
g_anon_c3279f8ea37228b2c93f60f488470068_35_llvm_5814831583939949865:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_34_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_34_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_34_llvm_5814831583939949865, 41
g_anon_c3279f8ea37228b2c93f60f488470068_34_llvm_5814831583939949865:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_33_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_33_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_33_llvm_5814831583939949865, 39
g_anon_c3279f8ea37228b2c93f60f488470068_33_llvm_5814831583939949865:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_32_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_32_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_32_llvm_5814831583939949865, 45
g_anon_c3279f8ea37228b2c93f60f488470068_32_llvm_5814831583939949865:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_31_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_31_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_31_llvm_5814831583939949865, 48
g_anon_c3279f8ea37228b2c93f60f488470068_31_llvm_5814831583939949865:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_30_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_30_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_30_llvm_5814831583939949865, 38
g_anon_c3279f8ea37228b2c93f60f488470068_30_llvm_5814831583939949865:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_29_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_29_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_29_llvm_5814831583939949865, 47
g_anon_c3279f8ea37228b2c93f60f488470068_29_llvm_5814831583939949865:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_28_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_28_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_28_llvm_5814831583939949865, 48
g_anon_c3279f8ea37228b2c93f60f488470068_28_llvm_5814831583939949865:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_27_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_27_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_27_llvm_5814831583939949865, 45
g_anon_c3279f8ea37228b2c93f60f488470068_27_llvm_5814831583939949865:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_26_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_26_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_26_llvm_5814831583939949865, 43
g_anon_c3279f8ea37228b2c93f60f488470068_26_llvm_5814831583939949865:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_25_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_25_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_25_llvm_5814831583939949865, 15
g_anon_c3279f8ea37228b2c93f60f488470068_25_llvm_5814831583939949865:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_24_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_24_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_24_llvm_5814831583939949865, 9
g_anon_c3279f8ea37228b2c93f60f488470068_24_llvm_5814831583939949865:
	.ascii	"No, go on"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_23_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_23_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_23_llvm_5814831583939949865, 39
g_anon_c3279f8ea37228b2c93f60f488470068_23_llvm_5814831583939949865:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_22_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_22_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_22_llvm_5814831583939949865, 8
g_anon_c3279f8ea37228b2c93f60f488470068_22_llvm_5814831583939949865:
	.ascii	"Sound on"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_21_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_21_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_21_llvm_5814831583939949865, 9
g_anon_c3279f8ea37228b2c93f60f488470068_21_llvm_5814831583939949865:
	.ascii	"Sound off"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_20_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_20_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_20_llvm_5814831583939949865, 4
g_anon_c3279f8ea37228b2c93f60f488470068_20_llvm_5814831583939949865:
	.ascii	"Load"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_19_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_19_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_19_llvm_5814831583939949865, 4
g_anon_c3279f8ea37228b2c93f60f488470068_19_llvm_5814831583939949865:
	.ascii	"Save"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_18_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_18_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_18_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_18_llvm_5814831583939949865:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_17_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_17_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_17_llvm_5814831583939949865, 15
g_anon_c3279f8ea37228b2c93f60f488470068_17_llvm_5814831583939949865:
	.ascii	"About this game"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865, 11
g_anon_c3279f8ea37228b2c93f60f488470068_16_llvm_5814831583939949865:
	.ascii	"How to play"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_15_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_15_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_15_llvm_5814831583939949865, 10
g_anon_c3279f8ea37228b2c93f60f488470068_15_llvm_5814831583939949865:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_14_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_14_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_14_llvm_5814831583939949865, 20
g_anon_c3279f8ea37228b2c93f60f488470068_14_llvm_5814831583939949865:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_13_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_13_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_13_llvm_5814831583939949865, 5
g_anon_c3279f8ea37228b2c93f60f488470068_13_llvm_5814831583939949865:
	.ascii	"Begin"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_12_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_12_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_12_llvm_5814831583939949865, 37
g_anon_c3279f8ea37228b2c93f60f488470068_12_llvm_5814831583939949865:
	.ascii	"and the keeper says it is not broken."
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_11_llvm_5814831583939949865,"a"
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_11_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_11_llvm_5814831583939949865, 29
g_anon_c3279f8ea37228b2c93f60f488470068_11_llvm_5814831583939949865:
	.ascii	"The lighthouse has gone dark,"
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_10_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_10_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_10_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_10_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_9_llvm_5814831583939949865,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_9_llvm_5814831583939949865, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_9_llvm_5814831583939949865, 16
g_anon_c3279f8ea37228b2c93f60f488470068_9_llvm_5814831583939949865:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_c3279f8ea37228b2c93f60f488470068_7,"a"
	.align	2
	.type	g_anon_c3279f8ea37228b2c93f60f488470068_7, @object
	.size	g_anon_c3279f8ea37228b2c93f60f488470068_7, 16
g_anon_c3279f8ea37228b2c93f60f488470068_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.bss.g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865,"aw",@nobits
	.align	2
	.type	g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865, @object
	.size	g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865, 256
g__RNvNtCscG0JBnaBJ0q_10amiga_game4told4TOLD_llvm_5814831583939949865:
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
	.long	g_anon_feec2ae1b0add13e32a881d720988751_17
	.long	g_anon_feec2ae1b0add13e32a881d720988751_18
	.long	g_anon_feec2ae1b0add13e32a881d720988751_19
	.long	g_anon_feec2ae1b0add13e32a881d720988751_20
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_22,"a"
	.type	g_anon_feec2ae1b0add13e32a881d720988751_22, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_22, 8
g_anon_feec2ae1b0add13e32a881d720988751_22:
	.ascii	", other "
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_21,"a"
	.type	g_anon_feec2ae1b0add13e32a881d720988751_21, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_21, 6
g_anon_feec2ae1b0add13e32a881d720988751_21:
	.ascii	" Chip "
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_20,"a"
	.type	g_anon_feec2ae1b0add13e32a881d720988751_20, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_20, 25
g_anon_feec2ae1b0add13e32a881d720988751_20:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_19,"a"
	.type	g_anon_feec2ae1b0add13e32a881d720988751_19, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_19, 27
g_anon_feec2ae1b0add13e32a881d720988751_19:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_18,"a"
	.type	g_anon_feec2ae1b0add13e32a881d720988751_18, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_18, 34
g_anon_feec2ae1b0add13e32a881d720988751_18:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_17,"a"
	.type	g_anon_feec2ae1b0add13e32a881d720988751_17, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_17, 18
g_anon_feec2ae1b0add13e32a881d720988751_17:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_14,"a"
	.align	2
	.type	g_anon_feec2ae1b0add13e32a881d720988751_14, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_14, 16
g_anon_feec2ae1b0add13e32a881d720988751_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_11_llvm_8271731016501431588,"a"
	.align	2
	.type	g_anon_feec2ae1b0add13e32a881d720988751_11_llvm_8271731016501431588, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_11_llvm_8271731016501431588, 16
g_anon_feec2ae1b0add13e32a881d720988751_11_llvm_8271731016501431588:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\260"
	.zero	3
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_8_llvm_8271731016501431588,"a"
	.align	2
	.type	g_anon_feec2ae1b0add13e32a881d720988751_8_llvm_8271731016501431588, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_8_llvm_8271731016501431588, 16
g_anon_feec2ae1b0add13e32a881d720988751_8_llvm_8271731016501431588:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"}"
	.zero	3
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_7_llvm_8271731016501431588,"a"
	.align	2
	.type	g_anon_feec2ae1b0add13e32a881d720988751_7_llvm_8271731016501431588, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_7_llvm_8271731016501431588, 16
g_anon_feec2ae1b0add13e32a881d720988751_7_llvm_8271731016501431588:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\213"
	.zero	3
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_6,"a"
	.align	2
	.type	g_anon_feec2ae1b0add13e32a881d720988751_6, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_6, 16
g_anon_feec2ae1b0add13e32a881d720988751_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\307"
	.zero	3
	.section	.rodata.g_anon_feec2ae1b0add13e32a881d720988751_3_llvm_8271731016501431588,"a"
	.align	2
	.type	g_anon_feec2ae1b0add13e32a881d720988751_3_llvm_8271731016501431588, @object
	.size	g_anon_feec2ae1b0add13e32a881d720988751_3_llvm_8271731016501431588, 16
g_anon_feec2ae1b0add13e32a881d720988751_3_llvm_8271731016501431588:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"L"
	.zero	3
	.section	.rodata.g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5RIGHT, 784
g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5ASKED, 56
g__RNvNtCscG0JBnaBJ0q_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4GAME, @object
	.size	g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4GAME, 2344
g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51,"a"
	.align	2
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51, 32
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_51:
	.long	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_49
	.zero	3
	.ascii	"!"
	.long	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_50,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_50, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_50, 23
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_49,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_49, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_49, 33
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_48,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_48, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_48, 22
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_47,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_47, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_47, 30
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_39,"a"
	.align	2
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_39, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_39, 16
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_37,"a"
	.align	2
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_37, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_37, 16
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_36,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_36, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_36, 7
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_36:
	.ascii	"The End"
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_35,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_35, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_35, 22
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_34,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_34, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_34, 12
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_33,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_33, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_33, 14
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_32,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_32, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_32, 4
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_32:
	.ascii	" of "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_31,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_31, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_31, 17
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_30,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_30, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_30, 12
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_29,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_29, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_29, 25
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_28,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_28, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_28, 38
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_27,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_27, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_27, 14
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_26,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_26, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_26, 9
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_26:
	.ascii	" free of "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25, 13
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_24,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_24, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_24, 5
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_22,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_22, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_22, 19
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_21,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_21, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_21, 18
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_20,"a"
	.align	2
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_20, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_20, 16
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_19,"a"
	.align	2
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_19, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_19, 16
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_17,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_17, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_17, 35
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_16,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_16, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_16, 46
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_15,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_15, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_15, 16
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_14,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_14, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_14, 12
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_11,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_11, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_11, 18
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10, 11
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_9,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_9, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_9, 6
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_8,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_8, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_8, 7
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_6,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_6, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_6, 23
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_2d79c66542140c1c1c3f0fe72e1296e6_5,"a"
	.type	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_5, @object
	.size	g_anon_2d79c66542140c1c1c3f0fe72e1296e6_5, 12
g_anon_2d79c66542140c1c1c3f0fe72e1296e6_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4ROWS, 2252
g__RNvNtCscG0JBnaBJ0q_10amiga_game4play4ROWS:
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
