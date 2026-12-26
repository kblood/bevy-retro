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
	move.l 16(%sp),%a0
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
	move.b (%a2),6(%sp)
	lsl.l #2,%d1
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES,%d1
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
	.size	f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press, .-f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause:
	move.l 4(%sp),%a0
.L22:
	move.b 143(%a0),%d1
	cmp.b #7,%d1
	jhi .L23
	moveq #0,%d0
	move.b %d1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 8(%sp),%a1
	tst.l 2(%a1,%d0.l)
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
	move.b %d1,34(%a1)
	jra .L23
.L28:
	move.l 8(%sp),%a1
	move.w (%a1),34(%a0)
	move.b #1,402(%a0)
	rts
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4walkNtB2_4Spot3far:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L30:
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
.L31:
	move.l %d2,%d0
	lsr.l #2,%d2
	cmp.l %d0,%d1
	jcs .L31
	tst.l %d0
	jeq .L29
	move.l %d0,%d2
	moveq #0,%d0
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
.L43:
	move.w 58(%sp),%a2
	move.w 50(%sp),%a3
	move.w 42(%sp),%a0
	move.l %a2,%d0
	cmp.l %a2,%a3
	jge .L45
	move.l %a3,%d0
.L45:
	subq.l #3,%d0
	cmp.l %d0,%a0
	jlt .L56
	move.l %a2,%d0
	cmp.l %a2,%a3
	jgt .L59
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L56
.L65:
	move.w 12(%sp),%a4
	move.l %a4,12(%sp)
	move.w %a1,%a1
	move.l %a1,16(%sp)
	move.w %d1,%a4
	move.l %a4,20(%sp)
	move.l 12(%sp),%d0
	cmp.l %d0,%a1
	jlt .L60
.L47:
	subq.l #3,%d0
	cmp.l 20(%sp),%d0
	jgt .L56
	move.l 12(%sp),%d0
	cmp.l 16(%sp),%d0
	jlt .L61
	addq.l #3,%d0
	cmp.l 20(%sp),%d0
	jlt .L56
.L66:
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
	jmi .L62
	tst.l 28(%sp)
	jlt .L63
.L50:
	tst.l 24(%sp)
	jlt .L64
.L51:
	move.l 28(%sp),%d1
	cmp.l 24(%sp),%d1
	jcc .L52
	move.l 24(%sp),%d1
.L52:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%d1
	cmp.l %d0,%d1
	sge %d0
	neg.b %d0
	movem.l (%sp)+,#7168
	lea (24,%sp),%sp
	rts
.L56:
	clr.b %d0
.L44:
	movem.l (%sp)+,#7168
	lea (24,%sp),%sp
	rts
.L59:
	move.l %a3,%d0
	addq.l #3,%d0
	cmp.l %a0,%d0
	jlt .L56
	jra .L65
.L60:
	move.l %a1,%d0
	jra .L47
.L61:
	move.l 16(%sp),%d0
	addq.l #3,%d0
	cmp.l 20(%sp),%d0
	jlt .L56
	jra .L66
.L64:
	move.l 16(%sp),%a4
	sub.l 12(%sp),%a4
	move.l %a4,24(%sp)
	jra .L51
.L63:
	sub.l %a2,%a3
	move.l %a3,28(%sp)
	tst.l 24(%sp)
	jge .L51
	jra .L64
.L62:
	neg.l %d0
	tst.l 28(%sp)
	jge .L50
	jra .L63
	.size	f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near, .-f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near
	.section	.text.f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along,"ax",@progbits
	.align	2
	.type	f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along, @function
f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along:
	subq.l #4,%sp
	movem.l #14392,-(%sp)
	move.w 34(%sp),24(%sp)
	move.w 38(%sp),26(%sp)
.L68:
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
	jmi .L69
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
	jmi .L86
	move.l %d2,%d1
	cmp.l %d2,%d0
	jcs .L87
.L70:
	cmp.l #65535,%d2
	jhi .L73
.L74:
	tst.l %d2
	jne .L76
.L75:
	move.l %d2,%d0
	movem.l (%sp)+,#7196
	addq.l #4,%sp
	rts
.L73:
	lsr.l #1,%d1
	move.l %d2,%d0
	lsr.l #1,%d2
	cmp.l #131071,%d0
	jhi .L73
.L76:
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
.L87:
	move.l %d0,%d1
	jra .L70
.L86:
	moveq #0,%d1
	jra .L70
.L69:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_35
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along, .-f__RNvNtCslauh3eQPaR0_9adv_rules4walk5along
	.section	.text.f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, @function
f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_:
	lea (-20,%sp),%sp
	movem.l #15904,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%a2
	move.l 56(%sp),%d1
.L89:
	move.l 1200(%a0),%d5
	cmp.l %d5,%d1
	jcc .L90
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
	jeq .L91
.L155:
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
.L92:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jls .L127
.L110:
	move.b %d4,%d2
	subq.b #2,%d2
.L101:
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jeq .L159
.L104:
	cmp.w 16(%a0),%d1
	jeq .L160
.L107:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L104
.L128:
	clr.b %d2
.L88:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L90:
	tst.l %d5
	jeq .L128
	move.w 16(%a2),%d1
	move.w 18(%a2),%d0
	move.l 8(%a2),%d3
	move.w 12(%a2),28(%sp)
	move.w 14(%a2),30(%sp)
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	jra .L92
.L160:
	cmp.w 18(%a0),%d0
	jne .L107
	cmp.l 8(%a0),%d3
	jne .L107
	move.w 28(%sp),%d4
	cmp.w 12(%a0),%d4
	jne .L107
	move.w 30(%sp),%d6
	cmp.w 14(%a0),%d6
	jne .L107
	move.b 20(%a0),%d4
	cmp.b #1,%d4
	jls .L107
	subq.b #2,%d4
	cmp.b %d2,%d4
	jne .L107
	move.b 42(%sp),%d4
	cmp.b 28(%a0),%d4
	jne .L107
	cmp.w 22(%a0),%d5
	jne .L107
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L107
	move.w 32(%sp),%d4
	cmp.w 26(%a0),%d4
	jne .L107
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L107
	move.w 36(%sp),%d4
	cmp.w 2(%a0),%d4
	jne .L107
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L107
	move.w 40(%sp),%d4
	cmp.w 6(%a0),%d4
	jne .L107
.L129:
	moveq #1,%d2
.L93:
	move.b %d2,%d0
	movem.l (%sp)+,#1148
	lea (20,%sp),%sp
	rts
.L127:
	moveq #2,%d2
	move.w 22(%a2),%d5
	move.w 24(%a2),26(%sp)
	move.w 26(%a2),32(%sp)
	move.w (%a2),34(%sp)
	move.w 2(%a2),36(%sp)
	move.w 4(%a2),38(%sp)
	move.w 6(%a2),40(%sp)
	cmp.b #2,%d2
	jne .L104
.L159:
	move.b 21(%a2),43(%sp)
.L105:
	cmp.w 16(%a0),%d1
	jeq .L161
.L106:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jeq .L128
.L158:
	cmp.w 16(%a0),%d1
	jne .L106
.L161:
	cmp.w 18(%a0),%d0
	jne .L106
	cmp.l 8(%a0),%d3
	jne .L106
	move.w 28(%sp),%d6
	cmp.w 12(%a0),%d6
	jne .L106
	move.w 30(%sp),%d2
	cmp.w 14(%a0),%d2
	jne .L106
	move.b 20(%a0),%d2
	cmp.b #1,%d2
	jhi .L106
	move.b 43(%sp),%d6
	cmp.b 21(%a0),%d6
	seq %d6
	neg.b %d6
	cmp.b %d2,%d4
	seq %d2
	neg.b %d2
	and.b %d6,%d2
	jeq .L106
	move.b 42(%sp),%d6
	cmp.b 28(%a0),%d6
	jne .L106
	cmp.w 22(%a0),%d5
	jne .L106
	move.w 26(%sp),%d6
	cmp.w 24(%a0),%d6
	jne .L106
	move.w 32(%sp),%d6
	cmp.w 26(%a0),%d6
	jne .L106
	move.w 34(%sp),%d6
	cmp.w (%a0),%d6
	jne .L106
	move.w 36(%sp),%d6
	cmp.w 2(%a0),%d6
	jne .L106
	move.w 38(%sp),%d6
	cmp.w 4(%a0),%d6
	jne .L106
	move.w 40(%sp),%d6
	cmp.w 6(%a0),%d6
	jeq .L88
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L158
	jra .L128
.L91:
	cmp.w 18(%a1),%d0
	jne .L155
	cmp.l 8(%a1),%d3
	jne .L155
	move.w 28(%sp),%d2
	cmp.w 12(%a1),%d2
	jne .L155
	move.w 30(%sp),%d4
	cmp.w 14(%a1),%d4
	jne .L155
	move.b 20(%a2),%d4
	move.b 28(%a2),42(%sp)
	move.b 20(%a1),%d2
	cmp.b #1,%d2
	jls .L162
	cmp.b #1,%d4
	jls .L163
	cmp.b %d2,%d4
	jeq .L164
.L150:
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
	jne .L104
	jra .L159
.L163:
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
	jne .L104
	jra .L159
.L162:
	cmp.b #1,%d4
	jls .L96
	cmp.b #4,%d4
	jne .L150
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L101
.L164:
	cmp.b #4,%d2
	jeq .L96
	move.b 42(%sp),%d6
	cmp.b 28(%a1),%d6
	jne .L150
	move.w 22(%a2),%d1
	cmp.w 22(%a1),%d1
	jeq .L111
	move.l %d5,%d1
	lsl.l #4,%d1
	sub.l %d5,%d1
	add.l %d1,%d1
	lea (%a0,%d1.l),%a1
	move.w 26(%sp),%d1
	move.b %d4,%d2
	subq.b #2,%d2
	jra .L101
.L96:
	move.b 21(%a1),%d6
	cmp.b 21(%a2),%d6
	jne .L125
	cmp.b %d2,%d4
	jne .L125
.L103:
	move.b 42(%sp),%d1
	cmp.b 28(%a1),%d1
	jeq .L165
.L125:
	move.w 26(%sp),%d1
.L166:
	move.l %d5,%d2
	lsl.l #4,%d2
	move.l %d2,%a1
	sub.l %d5,%a1
	add.l %a1,%a1
	lea (%a0,%a1.l),%a1
	cmp.b #1,%d4
	jhi .L110
	jra .L127
.L165:
	move.w 22(%a2),%d2
	cmp.w 22(%a1),%d2
	jne .L125
.L111:
	move.w 24(%a2),%d6
	cmp.w 24(%a1),%d6
	jne .L125
	move.w 26(%a2),%d1
	cmp.w 26(%a1),%d1
	jne .L125
	move.w (%a2),%d2
	cmp.w (%a1),%d2
	jne .L125
	move.w 2(%a2),%d6
	cmp.w 2(%a1),%d6
	jne .L125
	move.w 4(%a2),%d1
	cmp.w 4(%a1),%d1
	jne .L125
	move.w 6(%a2),%d2
	cmp.w 6(%a1),%d2
	jeq .L129
	move.w 26(%sp),%d1
	jra .L166
	.size	f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_, .-f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	.section	.text.f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait, @function
f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait:
.L168:
	move.l #14675970,%a0
	move.w (%a0),%d0
	move.w (%a0),%d0
	btst #14,%d0
	jeq .L167
	move.w #-31744,14676118
.L170:
	move.w 14675970,%d0
	btst #14,%d0
	jne .L170
	move.w #1024,14676118
.L169:
.L167:
	rts
	.size	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait, .-f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	.section	.text.f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw, @function
f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw:
	lea (-36,%sp),%sp
	movem.l #16176,-(%sp)
	move.w 82(%sp),%d6
	move.w 86(%sp),%d7
.L178:
	move.l 76(%sp),%a2
	move.l 8(%a2),%d4
	move.w %d6,%d0
	asr.w #4,%d0
	and.w #15,%d6
	move.w %d0,%d5
	add.w %d4,%d5
	cmp.w #-1,%d0
	jlt .L194
	clr.w 46(%sp)
	move.w #-1,%a1
.L179:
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
	jge .L180
	move.w %d1,%a0
.L180:
	subq.w #1,%d0
	move.w %d0,%d3
	sub.w %a1,%d3
	cmp.w %a0,%d3
	jge .L177
	move.w %d7,%d1
	neg.w %d1
	move.w %d1,38(%sp)
	jmi .L195
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jlt .L196
.L183:
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L177
.L197:
	moveq #12,%d1
	lsl.w %d1,%d6
	cmp.w %a0,%d5
	jge .L188
	move.l #-65536,60(%sp)
.L185:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jeq .L177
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
.L186:
	addq.l #1,%d5
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	move.l %d3,14676040
	move.l %d4,14676044
	move.l 38(%sp),14676048
	move.l %d3,14676052
	move.w %d6,14676056
	add.l %d7,%d4
	add.l %d2,%d3
	cmp.l 34(%sp),%d5
	jne .L186
.L177:
	movem.l (%sp)+,#3324
	lea (36,%sp),%sp
	rts
.L196:
	move.w %d1,42(%sp)
	add.w 38(%sp),%d7
	move.w %d7,44(%sp)
	cmp.w 42(%sp),%d7
	jge .L177
	jra .L197
.L195:
	clr.w 38(%sp)
	move.l 72(%sp),%a2
	move.l 8(%a2),%d1
	move.w %d7,%a2
	move.l 76(%sp),%a3
	add.w 14(%a3),%a2
	move.w %a2,42(%sp)
	cmp.w %a2,%d1
	jge .L183
	jra .L196
.L194:
	move.w %d0,%d3
	not.w %d3
	move.w %d3,46(%sp)
	move.w %d0,%a1
	jra .L179
.L188:
	moveq #-1,%d1
	move.l %d1,60(%sp)
	jra .L185
	.size	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw, .-f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw
	.section	.text.f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip, @function
f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip:
	lea (-36,%sp),%sp
	movem.l #16160,-(%sp)
	move.w 90(%sp),%d2
	move.w 94(%sp),%d7
	move.b 99(%sp),29(%sp)
.L199:
	move.w %d2,%d4
	asr.w #4,%d4
	and.w #15,%d2
	move.w %d4,%d6
	add.w 82(%sp),%d6
	cmp.w #-1,%d4
	jlt .L217
	clr.w 42(%sp)
	move.w #-1,%a1
.L200:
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
	jge .L201
	move.w %d0,%d1
.L201:
	move.w %d4,%d0
	subq.w #1,%d0
	move.w %d0,%d4
	sub.w %a1,%d4
	cmp.w %d1,%d4
	jge .L198
	move.w %d7,%d5
	neg.w %d5
	move.w %d5,34(%sp)
	jmi .L218
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jgt .L219
.L204:
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L198
.L220:
	cmp.w %d1,%d6
	jge .L210
	move.l #-65536,56(%sp)
.L206:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	move.w #0,14676034
	move.l 56(%sp),14676036
	move.l 76(%sp),%d0
	sub.l %d6,%d0
	move.w %d0,14676068
	move.w 46(%sp),14676064
	move.w 46(%sp),14676070
	tst.l 30(%sp)
	jeq .L198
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
.L207:
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L211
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
	jne .L207
.L198:
	movem.l (%sp)+,#1276
	lea (36,%sp),%sp
	rts
.L219:
	move.w %a0,40(%sp)
	add.w 34(%sp),%d7
	cmp.w 40(%sp),%d7
	jge .L198
	jra .L220
.L218:
	clr.w 34(%sp)
	move.w %d7,%a0
	add.w 86(%sp),%a0
	move.l 68(%sp),%a2
	move.w 10(%a2),40(%sp)
	move.w 40(%sp),%d5
	cmp.w %a0,%d5
	jle .L204
	jra .L219
.L217:
	move.w %d4,%d5
	not.w %d5
	move.w %d5,42(%sp)
	move.w %d4,%a1
	jra .L200
.L210:
	moveq #-1,%d5
	move.l %d5,56(%sp)
	jra .L206
.L211:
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
	jne .L207
	jra .L198
	.size	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip, .-f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	.section	.text.f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place, @function
f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place:
	movem.l #12336,-(%sp)
	move.l %a0,%a3
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
.L222:
	move.l 8(%a2),%a0
	cmp.l %a0,%d1
	jhi .L257
	move.l 12(%a2),%d2
	move.l %d1,%d0
	add.l %d2,%d0
	cmp.l %a0,%d0
	jls .L224
	clr.l 12(%a2)
	move.l %d1,%d0
	moveq #0,%d2
.L224:
	move.l (%a2),%a0
	cmp.l 20(%a0),%d0
	jls .L225
	cmp.l 24(%a0),%d2
	jcc .L225
	clr.l 16(%a0)
.L225:
	cmp.l 56(%a0),%d0
	jls .L226
	cmp.l 60(%a0),%d2
	jcc .L226
	clr.l 52(%a0)
.L226:
	cmp.l 92(%a0),%d0
	jls .L227
	cmp.l 96(%a0),%d2
	jcc .L227
	clr.l 88(%a0)
.L227:
	cmp.l 128(%a0),%d0
	jls .L228
	cmp.l 132(%a0),%d2
	jcc .L228
	clr.l 124(%a0)
.L228:
	cmp.l 164(%a0),%d0
	jls .L229
	cmp.l 168(%a0),%d2
	jcc .L229
	clr.l 160(%a0)
.L229:
	cmp.l 200(%a0),%d0
	jls .L230
	cmp.l 204(%a0),%d2
	jcc .L230
	clr.l 196(%a0)
.L230:
	cmp.l 236(%a0),%d0
	jls .L231
	cmp.l 240(%a0),%d2
	jcc .L231
	clr.l 232(%a0)
.L231:
	cmp.l 272(%a0),%d0
	jls .L232
	cmp.l 276(%a0),%d2
	jcc .L232
	clr.l 268(%a0)
.L232:
	cmp.l 308(%a0),%d0
	jls .L233
	cmp.l 312(%a0),%d2
	jcc .L233
	clr.l 304(%a0)
.L233:
	cmp.l 344(%a0),%d0
	jls .L234
	cmp.l 348(%a0),%d2
	jcc .L234
	clr.l 340(%a0)
.L234:
	cmp.l 380(%a0),%d0
	jls .L235
	cmp.l 384(%a0),%d2
	jcc .L235
	clr.l 376(%a0)
.L235:
	cmp.l 416(%a0),%d0
	jls .L236
	cmp.l 420(%a0),%d2
	jcc .L236
	clr.l 412(%a0)
.L236:
	cmp.l 452(%a0),%d0
	jls .L237
	cmp.l 456(%a0),%d2
	jcc .L237
	clr.l 448(%a0)
.L237:
	cmp.l 488(%a0),%d0
	jls .L238
	cmp.l 492(%a0),%d2
	jcc .L238
	clr.l 484(%a0)
.L238:
	cmp.l 524(%a0),%d0
	jls .L239
	cmp.l 528(%a0),%d2
	jcc .L239
	clr.l 520(%a0)
.L239:
	cmp.l 560(%a0),%d0
	jls .L240
	cmp.l 564(%a0),%d2
	jcc .L240
	clr.l 556(%a0)
.L240:
	cmp.l 596(%a0),%d0
	jls .L241
	cmp.l 600(%a0),%d2
	jcc .L241
	clr.l 592(%a0)
.L241:
	cmp.l 632(%a0),%d0
	jls .L242
	cmp.l 636(%a0),%d2
	jcc .L242
	clr.l 628(%a0)
.L242:
	cmp.l 668(%a0),%d0
	jls .L243
	cmp.l 672(%a0),%d2
	jcc .L243
	clr.l 664(%a0)
.L243:
	cmp.l 704(%a0),%d0
	jls .L244
	cmp.l 708(%a0),%d2
	jcc .L244
	clr.l 700(%a0)
.L244:
	cmp.l 740(%a0),%d0
	jls .L245
	cmp.l 744(%a0),%d2
	jcc .L245
	clr.l 736(%a0)
.L245:
	cmp.l 776(%a0),%d0
	jls .L246
	cmp.l 780(%a0),%d2
	jcc .L246
	clr.l 772(%a0)
.L246:
	cmp.l 812(%a0),%d0
	jls .L247
	cmp.l 816(%a0),%d2
	jcc .L247
	clr.l 808(%a0)
.L247:
	cmp.l 848(%a0),%d0
	jls .L248
	cmp.l 852(%a0),%d2
	jcc .L248
	clr.l 844(%a0)
.L248:
	cmp.l 884(%a0),%d0
	jls .L249
	cmp.l 888(%a0),%d2
	jcc .L249
	clr.l 880(%a0)
.L249:
	cmp.l 920(%a0),%d0
	jls .L250
	cmp.l 924(%a0),%d2
	jcc .L250
	clr.l 916(%a0)
.L250:
	cmp.l 956(%a0),%d0
	jls .L251
	cmp.l 960(%a0),%d2
	jcc .L251
	clr.l 952(%a0)
.L251:
	cmp.l 992(%a0),%d0
	jls .L252
	cmp.l 996(%a0),%d2
	jcc .L252
	clr.l 988(%a0)
.L252:
	cmp.l 1028(%a0),%d0
	jls .L253
	cmp.l 1032(%a0),%d2
	jcc .L253
	clr.l 1024(%a0)
.L253:
	cmp.l 1064(%a0),%d0
	jls .L254
	cmp.l 1068(%a0),%d2
	jcc .L254
	clr.l 1060(%a0)
.L254:
	cmp.l 1100(%a0),%d0
	jls .L255
	cmp.l 1104(%a0),%d2
	jcc .L255
	clr.l 1096(%a0)
.L255:
	cmp.l 1136(%a0),%d0
	jls .L256
	cmp.l 1140(%a0),%d2
	jcc .L256
	clr.l 1132(%a0)
.L256:
	move.l 16(%a2),%d1
	addq.l #1,%d1
	and.l #31,%d1
	move.l %d1,16(%a2)
	muls.w #36,%d1
	move.l %d2,20(%a0,%d1.l)
	move.l %d0,24(%a0,%d1.l)
	move.l %d0,12(%a2)
	addq.l #1,24(%a2)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	add.l 4(%a2),%d2
	moveq #1,%d0
.L223:
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
.L257:
	clr.w %d0
	move.w %d0,(%a3)
	move.l %d2,2(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#3084
	rts
	.size	f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place, .-f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	.section	.text.unlikely.f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero,"ax",@progbits
	.align	2
	.type	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, @function
f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero:
.L261:
	pea g_anon_c8ecb8253e63b19e37b453f4a5668ddc_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero, .-f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
	.section	.text.f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow,"ax",@progbits
	.align	2
	.type	f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow, @function
f__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine5allow:
	subq.l #8,%sp
	movem.l #12290,-(%sp)
	move.b 27(%sp),%d2
.L263:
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
	move.w %d3,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202
	tst.b %d2
	jne .L264
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+24
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+38
.L264:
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
.L268:
	move.l 20(%sp),%a1
	move.b (%a1),%d0
	move.l 2(%a0),%a1
	move.l 6(%a0),%d2
	move.l 10(%a0),%d1
	move.w (%a0),%a2
	move.l %a2,%d3
	btst #0,%d3
	jeq .L269
	cmp.l %d2,%d1
	jcc .L271
	move.b (%a1,%d1.l),%d0
.L273:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L274:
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
.L269:
	cmp.l %d2,%d1
	jcs .L272
.L271:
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
.L272:
	move.b %d0,(%a1,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L274
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half:
	subq.l #8,%sp
	movem.l #12340,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a1
.L278:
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
	jne .L279
.L280:
	cmp.l %a5,%d0
	jcc .L296
	move.l 22(%sp),%a3
	move.b (%a3),(%a2,%d0.l)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L287
.L285:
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
.L297:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L285
.L286:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
.L279:
	cmp.l %a5,%d0
	jcc .L297
	move.l 22(%sp),%a3
	move.b (%a2,%d0.l),(%a3)
	addq.l #1,%d0
	cmp.l %d2,%d0
	jne .L286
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
.L296:
	addq.l #1,%d0
	clr.b %d1
	cmp.l %d2,%d0
	jeq .L285
.L287:
	lea (27,%sp),%a3
	move.l %a3,22(%sp)
	jra .L280
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4half
	.section	.text.f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long,"ax",@progbits
	.align	2
	.type	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long, @function
f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape4long:
	subq.l #8,%sp
	movem.l #12324,-(%sp)
	move.l 28(%sp),%a1
.L299:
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
	jne .L300
.L301:
	cmp.l %d1,%a0
	jcc .L316
	move.b (%a5,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L301
	move.b %d2,14(%a1)
	move.l %d0,10(%a1)
	move.l 32(%sp),%a0
	move.l 20(%sp),(%a0)
	movem.l (%sp)+,#9228
	addq.l #8,%sp
	rts
.L317:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L309
	clr.b %d2
.L300:
	cmp.l %d1,%a0
	jcc .L317
	move.b (%a2,%a0.l),(%a5,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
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
	jeq .L309
	clr.b %d2
	jra .L301
.L309:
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
.L319:
	move.l 2(%a0),%a2
	move.l 6(%a0),%d0
	move.l 10(%a0),%d1
	move.w (%a0),%d2
	btst #0,%d2
	jeq .L320
	cmp.l %d0,%d1
	jcc .L322
	move.b (%a2,%d1.l),%d0
	move.b %d0,(%a1)
.L324:
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
.L325:
	move.b %d2,(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a0)
	and.l #255,%d0
	cmp.l 20(%sp),%d0
	jls .L318
	clr.b (%a1)
	clr.b 14(%a0)
.L326:
.L318:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L320:
	cmp.l %d0,%d1
	jcs .L323
.L322:
	lea (14,%a0),%a2
	move.b (%a1),%d0
	clr.b %d2
	jra .L325
.L323:
	move.b (%a1),%d0
	move.b %d0,(%a2,%d1.l)
	lea (14,%a0),%a2
	move.b 14(%a0),%d2
	jra .L325
	.size	f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count, .-f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape5count
	.section	.text.unlikely.f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner,"ax",@progbits
	.align	2
	.type	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, @function
f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner:
.L330:
	pea g_anon_6517427479b741de6665fbf493863beb_3
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
	.size	f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner, .-f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
	.section	.text.f__RNvCs6EIIEiecbbr_17amiga_bare_screen14vertical_blank,"ax",@progbits
	.align	2
	.type	f__RNvCs6EIIEiecbbr_17amiga_bare_screen14vertical_blank, @function
f__RNvCs6EIIEiecbbr_17amiga_bare_screen14vertical_blank:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L332:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%a0
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%d1
	move.b g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_0,%d0
	move.b g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_1,%d2
	move.w %d2,%a1
	move.b g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0,%d2
	tst.b %d2
	jeq .L335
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
.L333:
	move.l g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.w %d2,(%a0)
	move.w %d0,2(%a0)
	move.l g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0,%d0
	tst.l %d0
	jeq .L331
	move.l %d0,14676096
	move.w #0,14676104
	moveq #0,%d0
	move.l %d0,g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0
.L334:
.L331:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L335:
	clr.w %d0
	clr.w %d2
	jra .L333
	.size	f__RNvCs6EIIEiecbbr_17amiga_bare_screen14vertical_blank, .-f__RNvCs6EIIEiecbbr_17amiga_bare_screen14vertical_blank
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
.L342:
	move.l %d2,%d7
	moveq #0,%d6
	move.l %d7,40(%sp)
	move.l %d5,%a3
	move.l %d4,%a1
	sub.l %a0,%a0
	tst.l %d5
	jeq .L343
	cmp.w #0,%a0
	jne .L343
	cmp.w #0,%a1
	jne .L343
	move.l %d3,44(%sp)
	move.l %d6,%d0
	or.l %d7,%d0
	jne .L385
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
.L346:
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L343:
	move.l %d6,%d1
	or.l %d7,%d1
	jeq .L365
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcs .L365
	cmp.w #0,%a0
	jne .L393
	cmp.w #0,%a1
	jeq .L366
.L393:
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
	jlt .L348
.L392:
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
.L350:
	move.l %d2,%d0
	move.l %d3,%d1
	sub.l %d7,%d1
	subx.l %d6,%d0
	jmi .L353
	move.l %a1,%d2
	move.l %a0,%d3
	or.l %d3,%d2
	move.l %d2,%a1
	move.l %d4,%d2
	move.l %d5,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jhi .L386
	move.l %d0,%d2
	move.l %d1,%d3
.L353:
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %a0,%d0
	lsr.l #1,%d0
	move.l %d0,%a0
	jra .L350
.L385:
	cmp.l 40(%sp),%d5
	jls .L387
	move.l %d7,-(%sp)
	jsr __clzsi2
	move.l %d0,%d7
	move.l %d5,(%sp)
	jsr __clzsi2
	addq.l #4,%sp
	cmp.l %d0,%d7
	jeq .L388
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
	jlt .L359
	move.l %d5,%d0
	move.l %a1,%d6
	lsl.l %d6,%d0
	moveq #0,%d1
	clr.l 40(%sp)
.L361:
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	move.l %d6,%d4
	move.l %d7,%d5
	tst.l %d4
	jlt .L364
	move.l %a0,%d6
	or.l %d6,40(%sp)
	clr.l %d6
	moveq #-1,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L389
	move.l %d4,%d2
	move.l %d5,%d3
.L364:
	lsr.l #1,%d0
	roxr.l #1,%d1
	move.l %a0,%d7
	lsr.l #1,%d7
	move.l %d7,%a0
	jra .L361
.L365:
	moveq #0,%d6
	clr.l 40(%sp)
	move.l %d6,(%a2)
	move.l 40(%sp),4(%a2)
	move.l %d2,8(%a2)
	move.l %d3,12(%a2)
	movem.l (%sp)+,#3324
	lea (28,%sp),%sp
	rts
.L387:
	cmp.l 40(%sp),%d5
	jeq .L390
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
	jls .L357
	move.l 48(%sp),%d2
	move.l 44(%sp),%d3
	move.l %d4,%d0
	move.l %d5,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jhi .L346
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
.L362:
	move.l %d2,%d4
	move.l %d3,%d5
	move.l 32(%sp),%d7
	sub.l 36(%sp),%d5
	subx.l %d7,%d4
	move.l %d4,52(%sp)
	move.l %d5,56(%sp)
	tst.l %d4
	jlt .L363
	move.l %a0,%d0
	or.l %d0,40(%sp)
	clr.l %d0
	moveq #-1,%d1
	sub.l %d1,%d5
	subx.l %d0,%d4
	jls .L391
	move.l 52(%sp),%d2
	move.l 56(%sp),%d3
.L363:
	move.l 32(%sp),%d4
	move.l 36(%sp),%d5
	lsr.l #1,%d4
	roxr.l #1,%d5
	move.l %d4,32(%sp)
	move.l %d5,36(%sp)
	move.l %a0,%d5
	lsr.l #1,%d5
	move.l %d5,%a0
	jra .L362
.L366:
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
	jge .L392
.L348:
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
	jra .L350
.L388:
	move.l #-2147483648,%a0
	moveq #31,%d6
.L359:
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
	jra .L361
.L386:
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
.L389:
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
.L357:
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
.L390:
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
.L391:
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
.L395:
	move.l 2212(%a1),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.l %d1,2212(%a1)
	lea (896,%a1),%a0
	move.l %a1,%d1
	add.l #1776,%d1
.L396:
	tst.l (%a0)
	jeq .L403
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L396
	tst.b 2342(%a1)
	jne .L397
	move.b #2,2342(%a1)
.L397:
	moveq #0,%d0
.L399:
	addq.l #4,%sp
	rts
.L403:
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
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_12_llvm_7888348155677097914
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
.L407:
	move.l 6(%a2),%d1
	move.w (%a2),%d0
	btst #0,%d0
	jeq .L449
	move.l 2(%a2),%d5
	move.b 10(%a2),%d3
	moveq #0,%d0
.L412:
	move.l %d6,%a4
	sub.l %d0,%a4
	move.l %d5,%d4
	cmp.l %d5,%a4
	jcc .L413
	move.l %a4,%d4
.L413:
	move.l %d4,%d7
	add.l %d1,%d7
	cmp.l %d7,%d1
	jhi .L424
	cmp.l %d7,%a5
	jcs .L424
	move.l %d0,%d2
	add.l %d4,%d2
	cmp.l %d0,%d2
	jcs .L415
	cmp.l %d6,%d2
	jhi .L415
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
	jeq .L419
	cmp.l %d6,%d2
	jeq .L450
	cmp.l %d5,%a4
	jcs .L435
.L423:
	move.l %d2,%d0
	addq.l #1,%d0
	cmp.l %d6,%d0
	jcc .L424
	move.b (%a3,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a3,%d2.l),%d0
	addq.l #2,%d2
	and.b #15,%d3
	cmp.b #15,%d3
	jeq .L451
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L424
	addq.b #4,%d3
	and.l #255,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L424
.L428:
	lea (%a6,%d7.l),%a0
	move.l %a0,%a1
	sub.l %d0,%a1
	move.l %a0,%d0
	add.l %d3,%d0
.L430:
	move.b (%a1),(%a0)
	addq.l #1,%a1
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L430
	move.l %d7,%d1
	add.l %d3,%d1
.L429:
	move.l %d1,6(%a2)
	clr.w (%a2)
.L431:
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jhi .L437
	tst.b 47(%sp)
	jeq .L435
.L437:
	cmp.l %d6,%d2
	jcc .L424
	move.b (%a3,%d2.l),%d3
	move.b %d3,10(%a2)
	move.l %d2,%d0
	addq.l #1,%d0
	move.b %d3,%d5
	lsr.b #4,%d5
	cmp.b #15,%d5
	jeq .L417
	and.l #255,%d5
	jra .L412
.L451:
	cmp.l %d6,%d2
	jcc .L424
	moveq #15,%d3
.L426:
	move.b (%a3,%d2.l),%d1
	addq.l #1,%d2
	moveq #0,%d4
	move.b %d1,%d4
	add.l %d4,%d3
	cmp.b #-1,%d1
	jne .L427
	cmp.l %d6,%d2
	jcs .L426
.L424:
	clr.w %d0
.L409:
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L419:
	cmp.l %d5,%a4
	jcs .L435
	move.l %d6,%d0
	sub.l %d2,%d0
	cmp.l #511,%d0
	jls .L435
.L422:
	cmp.l %d6,%d2
	jcs .L423
	clr.w %d0
	jra .L409
.L417:
	cmp.l %d6,%d0
	jeq .L424
	moveq #15,%d5
.L418:
	move.b (%a3,%d0.l),%d4
	addq.l #1,%d0
	moveq #0,%d7
	move.b %d4,%d7
	add.l %d7,%d5
	cmp.b #-1,%d4
	jne .L412
	cmp.l %d6,%d0
	jne .L418
	clr.w %d0
	jra .L409
.L427:
	move.l %d0,%d1
	subq.l #1,%d1
	cmp.l %d7,%d1
	jcc .L424
	addq.l #4,%d3
	move.l %a5,%d1
	sub.l %d7,%d1
	cmp.l %d3,%d1
	jcs .L424
	move.l %d7,%d1
	tst.l %d3
	jne .L428
	move.l %d1,6(%a2)
	clr.w (%a2)
	jra .L431
.L449:
	moveq #0,%d2
	jra .L431
.L435:
	moveq #1,%d0
	move.l 48(%sp),%a0
	move.w %d0,(%a0)
	move.l %d2,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#31996
	addq.l #8,%sp
	rts
.L450:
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
.L415:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed, .-f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	.section	.text.unlikely.f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report,"ax",@progbits
	.align	2
	.type	f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report, @function
f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report:
.L453:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309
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
.L455:
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L456
	tst.b %d1
	jeq .L457
	and.l #255,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (%a1,%d1.l),%a0
	moveq #0,%d0
.L459:
	move.b 2(%a1),%d1
	and.b #2,%d1
	jne .L460
	addq.l #4,%a1
	addq.l #1,%d0
	cmp.l %a0,%a1
	jne .L459
.L457:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L460:
	move.b %d0,7(%sp)
	moveq #1,%d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L456:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point:
	movem.l #8240,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d0
	move.b 27(%sp),%d2
.L468:
	move.b %d2,%d1
	cmp.l 510(%a0),%d0
	jne .L469
	cmp.b 514(%a0),%d2
	jeq .L467
.L469:
	move.l %d0,510(%a0)
	move.b %d1,514(%a0)
	move.l 538(%a0),%a1
	move.l 40(%a1),%d1
	mulu.w #68,%d0
	addq.l #4,%d0
	move.l %d0,%a0
	add.l 44(%a1),%a0
	cmp.l %d1,%a0
	jhi .L471
	sub.l %a0,%d1
	moveq #67,%d0
	cmp.l %d1,%d0
	jcc .L471
	add.l 36(%a1),%a0
	move.b (%a0),%d0
	move.b %d0,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_0
	move.b 1(%a0),%d0
	move.b %d0,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_1
	move.l g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer6SPRITE_0,%a1
	addq.l #4,%a1
	lea (64,%a0),%a3
	tst.b %d2
	jeq .L475
.L473:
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
	jne .L473
.L467:
	movem.l (%sp)+,#3076
	rts
.L475:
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
	jeq .L467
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
	jne .L475
	jra .L467
.L471:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk:
	lea (-16,%sp),%sp
	move.l %d2,-(%sp)
.L480:
	move.w 30(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	move.l 24(%sp),%a1
	add.l %d0,%a1
	move.b 107(%a1),%d1
	cmp.b #24,%d1
	jhi .L481
	tst.b %d1
	jeq .L479
	moveq #0,%d0
	move.b %d1,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	lea (%a1,%a0.l),%a0
.L484:
	subq.l #1,%d0
	cmp.b #1,-1(%a0)
	jeq .L499
	subq.l #4,%a0
	cmp.l %a1,%a0
	jne .L484
.L483:
.L479:
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L499:
	cmp.b %d1,%d0
	jcc .L479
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
	jeq .L479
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
	jne .L479
	move.l 16(%sp),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l %d0,%d1
	jcs .L479
	clr.w 2252(%a0)
	move.l (%sp)+,%d2
	lea (16,%sp),%sp
	rts
.L481:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8end_talk
	.section	.text.f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, @function
f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds:
	movem.l #15872,-(%sp)
	move.b 31(%sp),%d5
.L501:
	move.l 24(%sp),%a0
	move.b 2248(%a0),%d0
	moveq #0,%d4
	move.b %d0,%d4
	cmp.b #32,%d0
	jhi .L502
	cmp.b #7,%d0
	jhi .L524
	tst.b %d0
	jne .L525
	movem.l (%sp)+,#124
	rts
.L524:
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
.L507:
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
	jne .L508
	addq.l #8,%a1
	addq.l #8,%a0
	cmp.l %d6,%a1
	jls .L507
.L508:
	cmp.l %a1,%d4
	jeq .L515
	sub.l %a1,%d4
	sub.l %a0,%a0
	lea (1744,%a1),%a1
	add.l 24(%sp),%a1
.L509:
	cmp.b (%a1,%a0.l),%d5
	jeq .L516
	addq.l #1,%a0
	cmp.l %d4,%a0
	jne .L509
.L515:
	clr.b %d0
	movem.l (%sp)+,#124
	rts
.L525:
	move.l 24(%sp),%a0
	lea (1744,%a0),%a0
	move.l #-1744,%d1
	sub.l 24(%sp),%d1
.L510:
	cmp.b (%a0),%d5
	jeq .L516
.L526:
	addq.l #1,%a0
	move.l %d1,%d0
	add.l %a0,%d0
	cmp.l %d4,%d0
	jeq .L515
	cmp.b (%a0),%d5
	jne .L526
.L516:
	moveq #1,%d0
.L505:
.L511:
	movem.l (%sp)+,#124
	rts
.L502:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_19_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds:
	move.l 4(%sp),%a0
.L528:
	move.b 107(%a0),%d0
	cmp.b #24,%d0
	jhi .L529
	tst.b %d0
	jeq .L527
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a0,%d1
	add.l %d0,%d1
.L532:
	move.b 2(%a0),%d0
	and.b #6,%d0
	jne .L535
	cmp.b #1,3(%a0)
	jeq .L535
	addq.l #4,%a0
	cmp.l %d1,%a0
	jne .L532
.L527:
	rts
.L535:
	moveq #1,%d0
.L530:
	rts
.L529:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing:
	move.l %d2,-(%sp)
.L541:
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d0
.L542:
	tst.l (%a0)
	jeq .L543
	cmp.b #6,9(%a0)
	jeq .L544
.L543:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d1
	cmp.l %d0,%d1
	jne .L542
.L549:
	clr.w %d0
.L545:
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L544:
	move.w %d0,%d1
	muls.w #110,%d1
	add.l #800,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	move.b 107(%a0),%d2
	cmp.b #24,%d2
	jhi .L546
	moveq #0,%d1
	move.b %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l %d1,%a0
	tst.b %d2
	jeq .L549
	moveq #4,%d1
	cmp.l %a0,%d1
	jeq .L549
	move.w -4(%a0),%d1
	move.l 8(%sp),%a0
	move.l %d0,2(%a0)
	move.b %d1,6(%a0)
	moveq #1,%d0
	move.l 8(%sp),%a0
	move.w %d0,(%a0)
	move.l (%sp)+,%d2
	rts
.L546:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_9_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game:
	subq.l #4,%sp
	movem.l #15360,-(%sp)
	move.l 24(%sp),%a1
	move.b 35(%sp),%d4
	move.b 39(%sp),%d2
	move.b 43(%sp),19(%sp)
.L554:
	moveq #15,%d0
	cmp.l 28(%sp),%d0
	jcc .L566
	move.b 9(%a1),%d0
	jeq .L562
	move.l 28(%sp),%d1
	add.l #2147483632,%d1
	and.l #2147483632,%d1
	jne .L567
	clr.w %d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L567:
	move.l %d1,%d3
	lsr.l #4,%d3
	and.l #255,%d0
	subq.l #1,%d0
	moveq #0,%d1
.L557:
	lea (16,%a1),%a1
	cmp.b 1(%a1),%d2
	jeq .L568
.L558:
	cmp.l %d1,%d0
	jeq .L562
	addq.l #1,%d1
	cmp.l %d1,%d3
	jne .L557
.L562:
	clr.w %d0
	moveq #0,%d1
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L568:
	cmp.b (%a1),%d4
	jne .L558
	move.b 19(%sp),%d5
	cmp.b 2(%a1),%d5
	jne .L558
	moveq #1,%d0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	move.l %a0,%d0
	movem.l (%sp)+,#60
	addq.l #4,%sp
	rts
.L566:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a1
	move.l 36(%sp),%d1
.L570:
	move.l 40(%sp),%d0
	lsl.l #4,%d0
	move.w #16,%a0
	add.l %d0,%a0
	cmp.l %a0,%d1
	jcs .L572
	sub.l %a0,%d1
	moveq #15,%d0
	cmp.l %d1,%d0
	jcc .L572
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
.L572:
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
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0:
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
.L577:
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
	jcc .L587
	cmp.l %a4,%a5
	jne .L577
	pea g_anon_c8ecb8253e63b19e37b453f4a5668ddc_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L587:
	move.l 80(%a2),%d0
	move.l %a5,%a0
.L579:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L581
	move.b (%a0),(%a2,%d0.l)
	move.l 80(%a2),%d0
	addq.l #1,%d0
	move.l %d0,80(%a2)
.L581:
	addq.l #1,%a0
	cmp.l %a0,%d3
	jne .L579
	movem.l (%sp)+,#15372
	lea (12,%sp),%sp
	rts
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0
	.section	.text.f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, @function
f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_:
	movem.l #14392,-(%sp)
	move.l 28(%sp),%a3
.L589:
	move.b 2250(%a3),%d3
	jeq .L590
	moveq #0,%d4
	move.b %d3,%d4
	lea (682,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a4
.L591:
	tst.w (%a2)
	jeq .L593
	moveq #7,%d0
	cmp.l %d3,%d0
	jcs .L595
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
.L593:
	cmp.l %d4,%d2
	jeq .L590
.L592:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L591
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L590:
	move.b %d3,2250(%a3)
	movem.l (%sp)+,#7196
	rts
.L595:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_, .-f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill:
	movem.l #15420,-(%sp)
	move.l 36(%sp),%a3
.L605:
	move.w 42(%sp),%d0
	muls.w #110,%d0
	move.l %d0,%d1
	add.l #800,%d1
	lea (%a3,%d1.l),%a0
	tst.b 107(%a0)
	jeq .L607
	clr.b 107(%a0)
	move.l 2252(%a3),%d4
	move.l 2256(%a3),%d5
	move.l %d4,%d2
	and.l #65536,%d2
	moveq #0,%d3
	move.l %d2,%d1
	or.l %d3,%d1
	jne .L629
.L607:
	lea (%a3,%d0.l),%a4
	move.l 896(%a4),%d4
	move.b 2250(%a3),%d3
	jeq .L609
	moveq #0,%d5
	move.b %d3,%d5
	lea (676,%a3),%a2
	moveq #1,%d2
	moveq #0,%d3
	lea memmove,%a5
.L610:
	cmp.l (%a2),%d4
	jeq .L612
	moveq #7,%d1
	cmp.l %d3,%d1
	jcs .L613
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
.L612:
	cmp.l %d5,%d2
	jeq .L609
.L611:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L610
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L609:
	move.b %d3,2250(%a3)
	lea (75,%a3),%a0
	move.l %a3,%d0
	add.l #667,%d0
.L614:
	cmp.b #2,(%a0)
	jeq .L615
	cmp.l -9(%a0),%d4
	jeq .L630
.L615:
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L614
.L633:
	cmp.l 2228(%a3),%d4
	jne .L616
	tst.w 2240(%a3)
	jeq .L616
	move.l #820,2240(%a3)
	clr.l 2228(%a3)
.L616:
	cmp.l 2224(%a3),%d4
	jeq .L631
.L617:
	cmp.b #2,908(%a4)
	jeq .L632
.L618:
.L604:
	movem.l (%sp)+,#15420
	rts
.L630:
	move.b #2,(%a0)
	lea (74,%a0),%a0
	cmp.l %a0,%d0
	jne .L614
	jra .L633
.L632:
	st 2247(%a3)
	movem.l (%sp)+,#15420
	rts
.L631:
	clr.w 2232(%a3)
	cmp.b #2,908(%a4)
	jne .L604
	jra .L632
.L629:
	move.w %d4,%d5
	swap %d5
	cmp.l 96(%a0),%d5
	jne .L607
	clr.w 2252(%a3)
	jra .L607
.L613:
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
.L635:
	move.l %d1,%d0
	clr.w %d0
	swap %d0
	or.b %d1,%d0
	tst.l %d0
	jeq .L634
	move.w 2(%sp),%d0
	muls.w #110,%d0
	add.l #800,%d0
	lea (%a0,%d0.l),%a1
	move.b 107(%a1),%d0
	cmp.b #23,%d0
	jls .L637
	tst.b 2342(%a0)
	jne .L638
	move.b #2,2342(%a0)
.L638:
	move.l (%sp),12(%sp)
	move.l %a0,8(%sp)
	addq.l #4,%sp
	jra f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
.L637:
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d1,(%a1,%d0.l)
	addq.b #1,107(%a1)
.L636:
.L634:
	addq.l #4,%sp
	rts
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	.section	.text.f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw,"ax",@progbits
	.align	2
	.type	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw, @function
f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw:
	movem.l #16184,-(%sp)
	move.l 48(%sp),%a0
	move.l 52(%sp),%d1
	move.l 60(%sp),%a3
	move.l 64(%sp),%d4
	move.b 59(%sp),%d0
.L645:
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L646
	move.b 1(%a0),%d3
	moveq #0,%d5
	move.b %d3,%d5
	muls.w %d3,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d1,%d0
	jhi .L671
	sub.l %d0,%d1
	cmp.l %d5,%d1
	jcs .L650
	move.w %d5,%d2
	mulu.w #13,%d2
	cmp.l %d1,%d2
	jhi .L650
	tst.l 72(%sp)
	jeq .L651
	lea (%a0,%d0.l),%a4
	move.l 72(%sp),%d6
	add.l 68(%sp),%d6
	move.l 68(%sp),%a2
	tst.b %d3
	jeq .L672
.L653:
	move.b (%a2),%d0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L654
	moveq #0,%d1
	move.b %d0,%d1
	moveq #0,%d2
	move.b (%a4,%d1.l),%d2
	lea (%a3,%d2.l),%a0
	cmp.l %d4,%a0
	jhi .L651
	tst.b %d0
	jne .L673
.L656:
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L653
.L651:
	move.l %a3,%d0
	movem.l (%sp)+,#7420
	rts
.L673:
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
	jne .L653
	jra .L651
.L654:
	moveq #0,%d2
	move.b (%a4),%d2
	move.l %a3,%d0
	add.l %d2,%d0
	cmp.l %d0,%d4
	jcs .L651
	addq.l #1,%a2
	lea 1(%a3,%d2.l),%a3
	cmp.l %d6,%a2
	jne .L653
	jra .L651
.L646:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L672:
	pea g_anon_c8ecb8253e63b19e37b453f4a5668ddc_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L650:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L671:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw, .-f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
	.section	.text.f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen7buttons,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen7buttons, @function
f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen7buttons:
	lea (-28,%sp),%sp
	movem.l #15928,-(%sp)
	move.l 64(%sp),%a3
	move.w 70(%sp),%d5
	move.b 75(%sp),%d4
.L675:
	cmp.b #4,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	bset #31,%d3
	cmp.l 168(%a3),%d3
	jeq .L676
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L677:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L677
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
	jhi .L676
	move.l %d3,168(%a3)
	cmp.b #4,%d4
	jeq .L871
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a2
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
	jne .L872
.L683:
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
	jne .L687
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
	jne .L873
.L688:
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
	jne .L874
.L676:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jne .L875
.L705:
	cmp.l #-2147483648,172(%a3)
	jeq .L712
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L710:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L710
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
	jls .L876
.L712:
	move.l 176(%a3),%d0
	btst #0,%d5
	jeq .L721
.L882:
	cmp.b #6,%d4
	seq %d3
	ext.w %d3
	ext.l %d3
	neg.l %d3
	or.l #-2147483646,%d3
	cmp.l %d3,%d0
	jeq .L674
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L723:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L723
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
	jhi .L674
	move.l %d3,176(%a3)
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a2
	cmp.b #6,%d4
	jeq .L877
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
	jeq .L737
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
.L735:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	tst.l %d2
	jne .L773
	move.w #1018,%d0
.L736:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L735
	move.l %a3,%a2
	move.l %d4,%a3
.L737:
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e3c3ee56e913db7f5abafe9053dac156_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L732
	move.w %d1,%d2
.L732:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L733
	moveq #71,%d5
.L733:
	cmp.w #19,%d2
	jle .L674
	cmp.w #59,%d1
	jgt .L878
.L674:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L875:
	cmp.b #5,%d4
	seq %d3
	neg.b %d3
	move.l #-2147483646,%d6
	or.b %d3,%d6
.L706:
	cmp.l 172(%a3),%d6
	jeq .L712
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L716:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L716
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
	jhi .L712
	move.l %d6,172(%a3)
	tst.b %d3
	jeq .L879
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a2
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
	jne .L745
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d6
	pea 528.w
	clr.l -(%sp)
	move.l %d6,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e3c3ee56e913db7f5abafe9053dac156_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jlt .L880
.L746:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L881
.L747:
	cmp.w #19,%d0
	jle .L712
	cmp.w #44,%d1
	jle .L712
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
	jeq .L712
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
.L762:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L780
	move.w #2826,%d0
.L763:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d4,14676056
	add.l %d3,%a4
	addq.l #1,%d2
	cmp.l %a2,%d2
	jne .L762
	move.l 50(%sp),%a3
	move.b %d5,%d4
	move.w 54(%sp),%d5
	move.l 176(%a3),%d0
	btst #0,%d5
	jne .L882
.L721:
	cmp.l #-2147483648,%d0
	jeq .L674
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
.L724:
	move.l (%a0),%d0
	move.l 14675972,%d2
	move.l (%a0),%d1
	cmp.l %d0,%d1
	jne .L724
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
	jhi .L674
	move.l #-2147483648,176(%a3)
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L674
	move.l %d0,%d1
	lsl.l #3,%d1
	sub.l %d0,%d1
	lsl.l #3,%d1
	add.l 12(%a3),%d0
	move.l %d0,%a0
	lea 36(%a0,%d1.l),%a3
	moveq #0,%d2
.L725:
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jeq .L674
	addq.l #1,%d2
	jsr (%a2)
	move.w #778,14676032
	move.l %a3,14676040
	move.l %a3,14676052
	move.w #898,14676056
	add.l %d4,%a3
	cmp.l %d3,%d2
	jne .L725
	jra .L674
.L876:
	move.l #-2147483648,172(%a3)
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L712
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
.L720:
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jeq .L712
	addq.l #1,%d6
	jsr (%a2)
	move.w #778,14676032
	move.l %a4,14676040
	move.l %a4,14676052
	move.w #898,14676056
	add.l %d3,%a4
	cmp.l %d2,%d6
	jne .L720
	jra .L712
.L872:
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
.L680:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d5,%d0
	jne .L766
	move.w #778,%d0
.L681:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #1858,14676056
	add.l %d4,%d2
	addq.l #1,%d3
	cmp.l %d6,%d3
	jne .L680
	move.w %a4,%d5
	move.w %a3,%d4
	move.l 46(%sp),%a3
	move.l 34(%sp),%a4
.L682:
	cmp.b #4,%d4
	jne .L683
.L765:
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
	jeq .L700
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
.L698:
	jsr (%a2)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L770
	move.w #778,%d0
.L699:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d4,%d3
	jne .L698
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L700:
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
	jeq .L685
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
.L703:
	jsr (%a3)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L771
	move.w #778,%d0
.L704:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d3,%a2
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L703
	move.l %a3,%a2
	move.l %d4,%a3
	move.w %a4,%d4
	move.l 42(%sp),%a4
.L685:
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
	jeq .L701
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
.L707:
	jsr (%a3)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L772
	move.w #778,%d0
.L708:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #129,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %a2,%d3
	jne .L707
	move.l 42(%sp),%a3
.L701:
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L705
	move.l #-2147483646,%d6
	clr.b %d3
	jra .L706
.L873:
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
.L694:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L883
	move.w #778,%d0
.L695:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #129,14676056
	add.l %d6,%a2
	cmp.l %d4,%d3
	jne .L694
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
	jeq .L676
	jra .L874
.L687:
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
.L690:
	move.l %d6,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #2,%d2
	jeq .L884
	move.w #778,%d0
.L691:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d4,%d3
	cmp.l %d5,%d6
	jne .L690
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
	jeq .L688
	jra .L873
.L874:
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
.L696:
	move.l %a4,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%a4
	subq.l #2,%d2
	jeq .L885
	move.w #778,%d0
.L697:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #129,14676056
	add.l %d6,%d3
	cmp.l %a2,%a4
	jne .L696
	move.l 34(%sp),%a3
	lea (32,%a3),%a0
	move.l %a0,34(%sp)
	btst #8,%d5
	jeq .L705
	jra .L875
.L766:
	move.w #1018,%d0
	jra .L681
.L883:
	move.w #1018,%d0
	jra .L695
.L885:
	move.w #1018,%d0
	jra .L697
.L884:
	move.w #1018,%d0
	jra .L691
.L771:
	move.w #1018,%d0
	jra .L704
.L772:
	move.w #1018,%d0
	jra .L708
.L770:
	move.w #1018,%d0
	jra .L699
.L773:
	move.w #778,%d0
	jra .L736
.L871:
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a2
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
	jeq .L765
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
	jra .L680
.L879:
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a2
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
	jne .L749
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),42(%sp)
	pea 528.w
	clr.l -(%sp)
	move.l 50(%sp),-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e3c3ee56e913db7f5abafe9053dac156_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jlt .L886
.L750:
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jgt .L887
.L751:
	cmp.w #19,%d3
	jle .L712
	cmp.w #44,%d1
	jle .L712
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
	jeq .L712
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
.L757:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #2,%d2
	jeq .L888
	move.w #2826,%d0
.L758:
	move.w %d0,14676032
	move.l %a4,14676040
	move.l %d6,14676048
	move.l %a4,14676052
	move.w %d5,14676056
	add.l %a2,%a4
	cmp.l %d4,%d3
	jne .L757
	move.l 50(%sp),%a3
	move.w 54(%sp),%d5
	move.b 59(%sp),%d4
	jra .L712
.L877:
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
	jne .L727
	jsr (%a2)
	move.l 34(%sp),%a0
	move.l (%a0),%d4
	pea 528.w
	clr.l -(%sp)
	move.l %d4,-(%sp)
	jsr memset
	pea 1.w
	pea g_anon_e3c3ee56e913db7f5abafe9053dac156_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jlt .L889
.L728:
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jgt .L890
.L729:
	cmp.w #19,%d2
	jle .L674
.L893:
	cmp.w #59,%d1
	jle .L674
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
	jeq .L674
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
.L743:
	jsr (%a2)
	moveq #7,%d1
	and.l %d2,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L776
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L743
.L896:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L887:
	moveq #56,%d2
	jra .L751
.L886:
	move.w %d1,%d3
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L751
	jra .L887
.L749:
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
.L753:
	move.l %d6,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d6
	tst.l %d2
	jne .L777
	move.w #1018,%d0
.L754:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d3,%a2
	cmp.l %d4,%d6
	jne .L753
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
	pea g_anon_e3c3ee56e913db7f5abafe9053dac156_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l 86(%sp),-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L750
	jra .L886
.L881:
	moveq #56,%d2
	jra .L747
.L880:
	move.w %d1,%d0
	move.l 20(%a3),%d2
	move.w %d2,%d1
	cmp.w #55,%d2
	jle .L747
	jra .L881
.L745:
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
.L759:
	move.l %d6,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d6
	subq.l #1,%d2
	jeq .L891
	move.w #778,%d0
.L760:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d3,%a2
	cmp.l %d4,%d6
	jne .L759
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
	pea g_anon_e3c3ee56e913db7f5abafe9053dac156_6
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d6,-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L746
	jra .L880
.L878:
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
	jeq .L674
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
.L738:
	move.l %d5,%d2
	jsr (%a2)
	and.l #7,%d2
	addq.l #1,%d5
	subq.l #2,%d2
	jeq .L892
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L738
.L895:
	movem.l (%sp)+,#7292
	lea (28,%sp),%sp
	rts
.L890:
	moveq #71,%d5
	cmp.w #19,%d2
	jgt .L893
	jra .L674
.L889:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d1
	cmp.w #70,%d5
	jle .L729
	jra .L890
.L727:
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
.L740:
	move.l %d3,%d2
	jsr (%a3)
	and.l #7,%d2
	addq.l #1,%d3
	subq.l #1,%d2
	jeq .L894
	move.w #778,%d0
.L741:
	move.w %d0,14676032
	move.l %a2,14676040
	move.l %a2,14676052
	move.w #898,14676056
	add.l %d6,%a2
	cmp.l %d5,%d3
	jne .L740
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
	pea g_anon_e3c3ee56e913db7f5abafe9053dac156_7
	pea 16.w
	pea 3.w
	clr.l -(%sp)
	move.l 4(%a3),-(%sp)
	move.l (%a3),-(%sp)
	pea 44.w
	move.l %d4,-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L728
	jra .L889
.L777:
	move.w #778,%d0
	jra .L754
.L891:
	move.w #1018,%d0
	jra .L760
.L894:
	move.w #1018,%d0
	jra .L741
.L780:
	move.w #3066,%d0
	jra .L763
.L892:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %a4,14676056
	add.l %d3,%a3
	cmp.l %d6,%d5
	jne .L738
	jra .L895
.L888:
	move.w #3066,%d0
	jra .L758
.L776:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %a3,14676040
	move.l %d4,14676048
	move.l %a3,14676052
	move.w %d5,14676056
	add.l %d3,%a3
	addq.l #1,%d2
	cmp.l %d6,%d2
	jne .L743
	jra .L896
	.size	f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen7buttons, .-f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen7buttons
	.section	.text.f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE3newBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE3newBX_, @function
f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE3newBX_:
	subq.l #4,%sp
	movem.l #15920,-(%sp)
	move.l 36(%sp),%a3
	move.l 40(%sp),%a0
	move.l 52(%sp),%d0
.L898:
	move.l 8(%a0),%d1
	move.l 4(%a0),%a1
	sub.l %d1,%a1
	cmp.w #519,%a1
	jls .L899
	move.l (%a0),%a1
	move.l %d1,%d2
	add.l #520,%d2
	move.l %d2,8(%a0)
	cmp.w #0,%a1
	jeq .L899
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
	jne .L921
	move.w #-7887,308(%a2)
	move.w #-2,310(%a2)
	move.w #154,%a1
	move.w #156,%a0
	move.l %a2,%d1
	add.l #308,%d1
.L903:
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
.L904:
	move.w %d5,%a1
	add.w %d0,%a1
	move.w %a1,(%a0)
	lea (2,%a0),%a1
	move.w #0,(%a1)
	move.l %d0,%d3
	addq.l #2,%d0
	moveq #31,%d6
	cmp.l %d1,%d6
	jeq .L922
.L908:
	addq.l #1,%d1
	addq.l #4,%a0
	cmp.l %d4,%d1
	jne .L904
.L906:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L899:
	move.b #2,17(%a3)
	movem.l (%sp)+,#3196
	addq.l #4,%sp
	rts
.L902:
.L921:
	move.l 44(%sp),%a0
	move.l (%a0),%d1
	lea (308,%a2),%a0
	moveq #0,%d3
	moveq #101,%d0
	not.b %d0
.L905:
	move.w %d0,%a1
	lea (70,%a1),%a1
	move.w %a1,(%a0)
	move.l %d1,%d5
	clr.w %d5
	swap %d5
	move.w %d5,2(%a0)
	cmp.l #258,%d0
	jeq .L906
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
	jeq .L923
	move.l %a1,%d0
	jra .L905
.L922:
	cmp.l #257,%d3
	jhi .L906
	ext.l %d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	move.w #-7631,(%a0)
	lea 2(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #255,%d3
	jhi .L906
	lea 4(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 6(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #253,%d3
	jhi .L906
	lea 8(%a2,%d0.l),%a0
	move.w #-7375,(%a0)
	lea 10(%a2,%d0.l),%a0
	move.w #-2,(%a0)
	cmp.l #251,%d3
	jhi .L906
	lea 12(%a2,%d0.l),%a0
	move.w #272,(%a0)
	lea 14(%a2,%d0.l),%a0
	move.w #0,(%a0)
	cmp.l #249,%d3
	jhi .L906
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
	jhi .L906
	lea 20(%a2,%d0.l),%a0
	move.w #256,(%a0)
	lea 22(%a2,%d0.l),%a0
	move.w %d1,(%a0)
	cmp.l #245,%d3
	jhi .L906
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
.L923:
	cmp.l #255,%d0
	jhi .L906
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
	jhi .L906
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
	jra .L904
	.size	f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE3newBX_, .-f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE3newBX_
	.section	.text.f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_, @function
f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_:
	lea (-24,%sp),%sp
	movem.l #16184,-(%sp)
	move.l 64(%sp),%a3
	move.l 72(%sp),%a2
	move.b 71(%sp),%d7
.L925:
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
	jne .L926
	cmp.b %d6,%d1
	jne .L926
	cmp.b %d5,%d0
	jne .L926
	cmp.l %d4,%a1
	jne .L926
	move.l 42(%sp),%d3
	move.l 46(%sp),%d4
	move.l (%a2),%d5
	move.l 4(%a2),%d6
	sub.l %d6,%d4
	subx.l %d5,%d3
	jeq .L924
.L926:
	move.l %a1,%d5
	add.l %a1,%d5
	cmp.b #63,%d1
	jhi .L950
	moveq #64,%d6
	sub.b %d1,%d6
	clr.w %d3
	move.b %d6,%d3
.L928:
	move.l %d5,%d1
	and.l #2147483646,%d1
	jeq .L924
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
	jeq .L929
	cmp.b #64,%d6
	jeq .L969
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
.L936:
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
	jeq .L937
	move.w %d5,%d0
	lsl.w #8,%d0
	and.w #240,%d6
	or.w %d6,%d0
.L938:
	move.l 50(%sp),%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L935
	or.w %d4,%d0
	move.w %d0,(%a2)
	addq.l #2,%a0
	addq.l #1,%d1
	addq.l #4,%a2
	cmp.l %d1,%a1
	jne .L936
.L924:
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L950:
	clr.w %d3
	clr.b %d6
	jra .L928
.L929:
	cmp.b #64,%d6
	jeq .L970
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
.L943:
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jeq .L952
.L971:
	moveq #21,%d1
	cmp.l %a1,%d1
	jne .L945
	lea (4,%a2),%a1
.L944:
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
.L948:
	lsl.w #8,%d5
	move.w %d0,%d4
	and.w #240,%d4
	or.w %d4,%d5
	and.w #15,%d0
.L949:
	move.l 50(%sp),%a1
	add.l %a0,%a1
	cmp.l %d2,%a1
	jcc .L935
	or.w %d5,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l 38(%sp),%d6
	jeq .L924
	move.l %d6,%a1
	addq.l #1,%d6
	moveq #20,%d0
	cmp.l %a1,%d0
	jne .L971
.L952:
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
	jra .L948
.L937:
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
	jra .L938
.L945:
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
	jne .L948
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
	jra .L949
.L969:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a2
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
	add.l %a0,%d1
.L934:
	move.l %a0,%d0
	add.l %d4,%d0
	cmp.l %d2,%d0
	jcc .L935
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
	jne .L934
	movem.l (%sp)+,#7420
	lea (24,%sp),%sp
	rts
.L970:
	move.l %d5,%d0
	add.l %d5,%d0
	lea 2(%a1,%d0.l),%a3
	lsr.l #1,%d1
	sub.l %a1,%a1
	moveq #1,%d4
	sub.l %a0,%d4
	add.l %d5,%d4
.L939:
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jeq .L951
.L972:
	moveq #21,%d5
	cmp.l %d0,%d5
	jne .L941
	move.l %a2,%d0
	addq.l #4,%d0
.L940:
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
.L942:
	move.l %d4,%d5
	add.l %a0,%d5
	cmp.l %d2,%d5
	jcc .L935
	lsl.w #8,%d0
	and.w #255,%d3
	or.w %d3,%d0
	move.w %d0,(%a3)
	addq.l #2,%a0
	addq.l #4,%a3
	cmp.l %a1,%d1
	jeq .L924
	move.l %a1,%d0
	addq.l #1,%a1
	moveq #20,%d3
	cmp.l %d0,%d3
	jne .L972
.L951:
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
	jra .L942
.L941:
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 1(%a0),%d3
	move.b (%a0),%d0
	and.b #15,%d0
	jra .L942
.L935:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_, .-f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%a1
	move.l 24(%sp),%a0
	move.l 28(%sp),%d2
.L974:
	move.l 32(%sp),%d1
	add.l %d1,%d1
	move.l %d1,%d0
	addq.l #6,%d0
	cmp.l %d0,%d2
	jls .L975
	addq.l #7,%d1
	cmp.l %d2,%d1
	jcc .L975
	move.b (%a0,%d0.l),%d0
	and.l #255,%d0
	lsl.l #8,%d0
	or.b (%a0,%d1.l),%d0
	move.l 36(%sp),%d1
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L978
	sub.l %d0,%d2
	moveq #7,%d1
	cmp.l %d2,%d1
	jcc .L978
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
.L975:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L978:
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
.L982:
	tst.w 20(%a5)
	jne .L981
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
.L985:
	clr.w %d4
	cmp.w %a0,%d4
	jeq .L1002
	move.w %d0,%a4
	move.l %d1,%a0
	move.l %d0,%d6
	move.l %d1,%d7
	move.b %d6,%d7
	ror.l #8,%d7
	move.b %d7,%d0
	move.w %d1,%a1
	cmp.b #-1,%d7
	jeq .L1003
	moveq #1,%d2
.L987:
	or.b %d2,%d5
	move.b %d5,35(%a5)
	move.b #1,36(%a5)
	moveq #1,%d1
	cmp.l 52(%sp),%d1
	jcc .L990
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
	jhi .L1004
	move.l %d3,%d2
	sub.l %d1,%d2
	lea (%a2,%d1.l),%a0
	cmp.l %d3,%d1
	jeq .L990
	moveq #1,%d4
	cmp.l %d2,%d4
	jcc .L990
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	cmp.l %d3,%d1
	jhi .L992
	move.l %d3,%a6
	sub.l %d1,%a6
	move.l %d2,%d4
	subq.l #2,%d4
	moveq #1,%d2
	cmp.l %d4,%d2
	jcc .L990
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
	jhi .L992
	add.l %a2,%d1
	move.l %d1,8(%a5)
	move.l %d2,12(%a5)
	move.w %a4,22(%a5)
	move.w %d7,%d1
	and.w #-256,%d1
	move.w %d1,26(%a5)
	move.b %d0,32(%a5)
	jeq .L997
	sub.l %a0,%a0
.L993:
	move.w %a0,24(%a5)
	tst.b %d0
	jne .L994
	moveq #1,%d0
.L994:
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
	jeq .L985
.L984:
.L981:
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L997:
	move.w %d1,%a0
	jra .L993
.L1003:
	tst.l %d2
	seq %d2
	neg.b %d2
	clr.b %d0
	jra .L987
.L1002:
	move.w #-1,20(%a5)
	movem.l (%sp)+,#31996
	lea (20,%sp),%sp
	rts
.L992:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1004:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L990:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes, .-f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes
	.section	.text.f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,"ax",@progbits
	.align	2
	.type	f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, @function
f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_:
	lea (-48,%sp),%sp
	movem.l #16190,-(%sp)
.L1006:
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER,%a2
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8,%d1
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%d0
	cmp.l %d1,%a2
	jeq .L1150
	cmp.w #1,%d0
	jls .L1151
	subq.w #1,%d0
.L1013:
	move.w %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
.L1009:
	cmp.w #0,%a2
	jeq .L1015
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4,%d3
	moveq #3,%d6
	cmp.l %d3,%d6
	jcc .L1016
	move.b 3(%a2),%d7
	moveq #0,%d0
	move.b %d7,%d0
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46,%d1
	jne .L1152
	moveq #0,%d6
	move.b (%a2),%d6
	lsl.l #8,%d6
	or.b 1(%a2),%d6
	move.w %d6,%d1
	move.w %d6,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	tst.b %d7
	jeq .L1019
	subq.l #1,%d0
	move.l %d0,46(%sp)
	moveq #3,%d7
	cmp.l %d0,%d7
	jcc .L1032
	moveq #3,%d0
	move.l %d0,46(%sp)
.L1032:
	moveq #0,%d7
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50,%a5
	lea (52,%sp),%a6
	lea f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format5soundNtB4_5Music4note,%a4
.L1033:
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
	jne .L1034
	move.b 33(%a5),%d0
	jeq .L1036
	move.b 34(%a5),%d6
	subq.b #1,%d6
	jeq .L1039
	move.b %d6,34(%a5)
.L1036:
	move.l %d4,%d0
	or.l %d5,%d0
	jeq .L1153
.L1042:
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1033
.L1145:
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46,%d1
.L1019:
	subq.w #1,%d1
	move.w %d1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
.L1015:
	move.l #3,76(%sp)
	move.l #2,80(%sp)
	clr.l 84(%sp)
	clr.l 88(%sp)
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+16,%a1
	clr.w %d5
	clr.w 50(%sp)
	moveq #0,%d3
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50,%a5
.L1043:
	lea (14,%a1),%a0
	move.w 12(%a1),%d4
	jne .L1046
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%a0
	jeq .L1045
	subq.l #1,%d3
	jeq .L1045
	move.w 26(%a1),%d4
	jeq .L1045
	lea (26,%a1),%a2
	lea (28,%a1),%a1
	moveq #4,%d0
	moveq #2,%d3
.L1047:
	move.l 76(%sp,%d0.l),%d1
	moveq #15,%d0
	and.l %d1,%d0
	moveq #1,%d6
	lsl.l %d0,%d6
	move.w 8(%a0),%d0
	cmp.w %d4,%d0
	jcc .L1082
.L1160:
	tst.w %d0
	jeq .L1082
	cmp.w #1,%d0
	jeq .L1154
	cmp.w 10(%a0),%d0
	jeq .L1155
.L1073:
	addq.w #1,%d0
	move.w %d0,8(%a0)
	or.w %d6,%d5
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%a1
	jeq .L1045
.L1044:
	moveq #2,%d4
	cmp.l %d3,%d4
	jne .L1043
.L1045:
	tst.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	jeq .L1048
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50,%a0
	moveq #0,%d0
.L1049:
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%a4
.L1051:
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
	jne .L1052
	move.l -26(%a0),%a2
	cmp.w #0,%a2
	jeq .L1052
	btst #0,-3(%a0)
	jeq .L1053
	move.w %a4,%d7
	and.w %d3,%d7
	move.w %d7,%a3
	clr.w %d7
	cmp.w %a3,%d7
	jeq .L1156
	or.w %d3,%d2
.L1052:
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202,%a0
	jne .L1051
.L1048:
	tst.w %d2
	jeq .L1050
	move.w %d2,14676118
.L1050:
	tst.w 50(%sp)
	jeq .L1064
	move.w 50(%sp),%d0
	or.w #-32768,%d0
	move.w %d0,14676118
.L1064:
	not.w %d2
	and.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%d2
	or.w 50(%sp),%d2
	move.w %d2,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48
	movem.l (%sp)+,#31996
	lea (48,%sp),%sp
	rts
.L1151:
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%d2
	tst.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28.l
	jne .L1157
	tst.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42.l
	jne .L1158
.L1014:
	move.l %d1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1009
.L1155:
	move.l (%a0),%a2
	move.l 4(%a0),%a3
	moveq #3,%d0
	cmp.l %a3,%d0
	jcc .L1146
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
	jhi .L1080
	tst.l %d0
	jeq .L1159
	lsl.l #4,%d1
	addq.l #8,%a2
	move.l %d1,%a4
	add.l #14676128,%a4
	move.l %a2,(%a4)
	add.l #14676132,%d1
	move.l %d1,%a2
	move.w #1,(%a2)
	move.w 8(%a0),%d0
	jra .L1073
.L1046:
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
	jcs .L1160
.L1082:
	or.w %d6,%d2
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1161
	muls.w #38,%d1
	move.b #1,35(%a5,%d1.l)
	move.w 8(%a0),%d0
	jeq .L1073
	clr.w (%a2)
	move.w 8(%a0),%d0
	jra .L1073
.L1154:
	move.l (%a0),%a4
	lea (4,%a0),%a2
	move.l (%a2),%a6
	moveq #3,%d4
	cmp.l %a6,%d4
	jcc .L1146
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
	jhi .L1080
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
	jcc .L1146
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
	jcc .L1162
	move.l (%a0),%a2
	clr.w %d0
	move.b 4(%a2),%d0
	add.l #14676136,%d1
	move.l %d1,%a2
	move.w %d0,(%a2)
	or.w %d6,50(%sp)
	move.w 8(%a0),%d0
	jra .L1073
.L1152:
	tst.b %d7
	jeq .L1019
	move.l %d0,%d5
	moveq #4,%d7
	cmp.l %d5,%d7
	jcc .L1021
	moveq #4,%d5
.L1021:
	lea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+70,%a3
	moveq #0,%d4
	lea f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes,%a4
.L1022:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jne .L1023
.L1164:
	move.b 13(%a3),%d0
	jeq .L1025
	move.b 14(%a3),%d6
	subq.b #1,%d6
	jeq .L1028
	move.b %d6,14(%a3)
.L1025:
	move.w (%a3),%d0
	jeq .L1163
.L1031:
	subq.w #1,%d0
	move.w %d0,(%a3)
	lea (38,%a3),%a3
	cmp.l %d5,%d4
	jeq .L1145
.L1149:
	move.l %d4,%d1
	addq.l #1,%d4
	move.b 12(%a3),%d0
	jeq .L1164
.L1023:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,12(%a3)
	cmp.b #1,%d0
	jne .L1026
	move.w 6(%a3),%d0
	move.w %d0,4(%a3)
.L1165:
	move.w (%a3),%d0
	jne .L1031
	jra .L1163
.L1150:
	addq.w #1,%d0
	cmp.w #64,%d0
	jls .L1013
	moveq #64,%d0
	move.w %d0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44
	clr.w %d2
	jra .L1009
.L1158:
	and.w #-5,%d2
	move.l %d1,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER
	move.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+4
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+54
	moveq #1,%d3
	move.l %d3,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+58
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+62
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+66
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+70
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+74
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+78
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+82
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+86
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+88
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+92
	moveq #1,%d4
	move.l %d4,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+96
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+100
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+104
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+108
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+112
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+116
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+120
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+124
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+126
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+130
	moveq #1,%d5
	move.l %d5,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+134
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+138
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+142
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+146
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+150
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+154
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+158
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+162
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+164
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+168
	moveq #1,%d6
	move.l %d6,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+172
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+176
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+180
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+184
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+188
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+192
	clr.l g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+196
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+200
	clr.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+46
	move.l %d1,%a2
	jra .L1009
.L1157:
	and.w #-9,%d2
	tst.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42.l
	jeq .L1014
	jra .L1158
.L1163:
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
	jne .L1149
	jra .L1145
.L1153:
	move.l %a3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs11iHlXDszod_16amiga_bare_sound6playerNtB2_5Voice5notes
	move.w 20(%a5),%d1
	lea (16,%sp),%sp
	subq.w #1,%d1
	move.w %d1,20(%a5)
	lea (38,%a5),%a5
	cmp.l 46(%sp),%a3
	jne .L1033
	jra .L1145
.L1026:
	move.w 4(%a3),%d0
	add.w 8(%a3),%d0
	move.w %d0,4(%a3)
	jra .L1165
.L1034:
	move.b %d0,%d6
	subq.b #1,%d6
	move.b %d6,32(%a5)
	cmp.b #1,%d0
	jne .L1037
	move.w 26(%a5),%d0
	move.w %d0,24(%a5)
.L1166:
	move.l %d4,%d0
	or.l %d5,%d0
	jne .L1042
	jra .L1153
.L1028:
	move.b %d0,14(%a3)
	move.w 4(%a3),%d0
	cmp.w #256,%d0
	jcc .L1030
	move.w #256,%d0
.L1030:
	add.w #-256,%d0
	move.w %d0,4(%a3)
	jra .L1165
.L1037:
	move.w 24(%a5),%d0
	add.w 28(%a5),%d0
	move.w %d0,24(%a5)
	jra .L1166
.L1053:
	lea (35,%a1),%a3
	btst #0,36(%a1)
	jeq .L1167
	lea (36,%a1),%a4
.L1058:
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
	btst #0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+203
	jeq .L1059
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
.L1059:
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
.L1062:
	btst #0,(%a3)
	jeq .L1063
	clr.b (%a3)
	or.w %d3,50(%sp)
.L1063:
	cmp.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202,%a0
	jeq .L1048
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+48,%a4
	jra .L1051
.L1156:
	lea (35,%a1),%a3
	lea (36,%a1),%a4
	jra .L1058
.L1167:
.L1057:
	move.w 30(%a1),%d7
	btst #0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+203
	jne .L1168
.L1061:
	cmp.w %d1,%d7
	jeq .L1062
.L1171:
	lsl.l #4,%d4
	move.w %d1,30(%a1)
	add.l #14676136,%d4
	move.l %d4,%a1
	move.w %d1,(%a1)
	jra .L1062
.L1039:
	move.b %d0,34(%a5)
	move.w 24(%a5),%d0
	cmp.w #256,%d0
	jcs .L1169
	add.w #-256,%d0
.L1170:
	move.w %d0,24(%a5)
	jra .L1166
.L1169:
	move.w #256,%d0
	add.w #-256,%d0
	jra .L1170
.L1168:
	clr.w %d1
	move.b 24(%a1),%d1
	muls.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+44,%d1
	lsr.w #6,%d1
	cmp.w %d1,%d7
	jeq .L1062
	jra .L1171
.L1161:
	pea g_anon_6517427479b741de6665fbf493863beb_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1162:
	pea g_anon_6517427479b741de6665fbf493863beb_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1016:
	pea g_anon_6517427479b741de6665fbf493863beb_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1159:
	pea g_anon_6517427479b741de6665fbf493863beb_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1146:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1080:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_, .-f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play11choose_verb,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play11choose_verb, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play11choose_verb:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%d0
.L1173:
	moveq #1,%d1
	cmp.l 562(%a0),%d1
	jcc .L1174
	move.l 558(%a0),%a1
	cmp.b 1(%a1),%d0
	jcc .L1172
	btst #0,184(%a0)
	jeq .L1180
.L1175:
.L1172:
	move.l (%sp)+,%d2
	rts
.L1180:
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
.L1174:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play11choose_verb, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play11choose_verb
	.section	.text.f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, @function
f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language:
	movem.l #12320,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%d3
.L1182:
	move.l 4(%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1183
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
	jeq .L1184
	moveq #0,%d1
.L1185:
	cmp.l %a0,%d0
	jls .L1189
	addq.l #1,%d1
	moveq #0,%d2
	move.b (%a1,%a0.l),%d2
	lea 1(%a0,%d2.l),%a0
	cmp.l %d3,%d1
	jne .L1185
.L1184:
	move.l %a0,%d2
	addq.l #1,%d2
	cmp.l %d0,%d2
	jhi .L1190
	move.l %d0,%d3
	sub.l %d2,%d3
	cmp.l %a0,%d0
	jls .L1199
	moveq #0,%d1
	move.b (%a1,%a0.l),%d1
	cmp.l %d3,%d1
	jhi .L1190
	move.l %a1,%d0
	add.l %d2,%d0
	movem.l (%sp)+,#1036
	rts
.L1183:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1199:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1190:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1189:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5count,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5count, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5count:
	movem.l #12336,-(%sp)
	move.l 20(%sp),%a2
.L1201:
	moveq #9,%d0
	cmp.l 130(%a2),%d0
	jcc .L1202
	move.l 126(%a2),%a0
	move.b 9(%a0),%d0
	jne .L1216
	sub.l %a2,%a2
	sub.l %a3,%a3
.L1203:
	move.l %a3,%d0
	move.l %a2,%d1
	movem.l (%sp)+,#3084
	rts
.L1216:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L1217
	lea (466,%a2),%a1
	add.l %a1,%d2
	move.l %a1,%a0
	sub.l %a3,%a3
	move.l #-467,%d3
	sub.l %a2,%d3
.L1206:
	move.b (%a0),%d1
	addq.l #1,%a0
	and.l #255,%d1
	lea (%a0,%d3.l),%a2
	cmp.l %d1,%a2
	jeq .L1218
.L1207:
	cmp.l %a0,%d2
	jne .L1206
.L1219:
	sub.l %a2,%a2
.L1208:
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jeq .L1203
	move.b (%a1),%d0
	addq.l #1,%a1
	lea (%a1,%d3.l),%a0
	and.l #255,%d0
	cmp.l %a0,%d0
	seq %d0
	ext.w %d0
	sub.w %d0,%a2
	cmp.l %a1,%d2
	jne .L1208
	jra .L1203
.L1218:
	cmp.b #1,-64(%a0)
	seq %d1
	ext.w %d1
	sub.w %d1,%a3
	cmp.l %a0,%d2
	jne .L1206
	jra .L1219
.L1202:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1217:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_4_llvm_7888348155677097914
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5count, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5count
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
.L1221:
	move.b (%a0),%d0
	jeq .L1227
	and.l #255,%d0
	move.l %d0,%a1
	lea (16,%a0),%a0
	moveq #-16,%d3
	add.l %a2,%d3
	lsr.l #3,%d3
	moveq #16,%d1
	moveq #0,%d0
.L1223:
	cmp.l %a2,%d1
	jhi .L1225
	cmp.l %d0,%d3
	jeq .L1225
	cmp.b (%a0),%d2
	jeq .L1231
.L1226:
	addq.l #1,%d0
	addq.l #8,%d1
	addq.l #8,%a0
	cmp.l %a1,%d0
	jne .L1223
.L1227:
	clr.w %d0
.L1222:
	move.l 28(%sp),%a0
	move.w %d0,(%a0)
	movem.l (%sp)+,#1052
	addq.l #8,%sp
	rts
.L1231:
	cmp.b 1(%a0),%d4
	jne .L1226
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
.L1225:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find, .-f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	.section	.text.f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person, @function
f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person:
	lea (-36,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 80(%sp),%a0
	move.l 84(%sp),%d1
.L1233:
	moveq #3,%d0
	cmp.l %d1,%d0
	jcs .L1234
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
	jhi .L1274
	cmp.l %d1,%d3
	jls .L1234
	cmp.w #0,%a5
	jeq .L1232
	lea 6(%a2,%d0.l),%a2
	move.l 4(%a1),%d2
	move.w 8(%a2),%d5
	addq.w #8,%d5
	move.w %d5,%d3
	lsr.w #4,%d3
	cmp.w #127,%d5
	jls .L1275
	cmp.w #16,%d3
	jhi .L1276
.L1241:
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L1277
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
	jle .L1243
	move.w %d4,%d0
	subq.w #1,%d0
	asr.w #4,%d0
	addq.w #2,%d0
	move.w %d0,%d7
	lsl.w #4,%d7
	cmp.w 46(%sp),%d7
	jle .L1243
	move.l 76(%sp),%a1
	move.l 3608(%a1),%a0
	moveq #39,%d6
	cmp.l %a0,%d6
	jcs .L1243
	move.b 4(%a5),%d7
	move.w %d7,%a1
	cmp.b #30,%d7
	jls .L1244
	move.w #30,%a1
.L1244:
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
.L1243:
	tst.b (%a5)
	jne .L1278
.L1239:
.L1232:
	movem.l (%sp)+,#11516
	lea (36,%sp),%sp
	rts
.L1276:
	moveq #16,%d3
	jra .L1241
.L1275:
	moveq #8,%d3
	jra .L1241
.L1278:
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
	jeq .L1279
.L1246:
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
.L1249:
	move.w %a0,%d1
	cmp.b #1,%d1
	jeq .L1280
.L1250:
	moveq #0,%d1
	move.w 10(%a2),%d1
	move.w #16,%a2
.L1251:
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %a2,%d6
	lsr.l %d6,%d0
	move.b 60(%sp),%d1
	jne .L1252
	moveq #1,%d1
.L1252:
	tst.b 38(%sp)
	jne .L1253
	and.l #255,%d1
	subq.l #1,%d1
	cmp.l %d1,%d0
	jcc .L1255
	move.l %d0,%d1
.L1255:
	move.l %d2,%d0
	subq.l #6,%d0
	moveq #1,%d7
	cmp.l %d0,%d7
	jcc .L1259
	moveq #0,%d0
	move.b 6(%a5),%d0
	lsl.l #8,%d0
	or.b 7(%a5),%d0
	add.l 48(%sp),%d0
	add.l %d0,%d1
	cmp.l %d2,%d1
	jcc .L1257
	move.b (%a5,%d1.l),%d1
	and.l #255,%d1
	move.l %d2,%d0
	subq.l #8,%d0
	moveq #1,%d6
	cmp.l %d0,%d6
	jcc .L1259
	moveq #0,%d0
	move.b 8(%a5),%d0
	lsl.l #8,%d0
	or.b 9(%a5),%d0
	lsl.l #3,%d1
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L1261
	move.l %d2,%d1
	sub.l %d0,%d1
	moveq #7,%d7
	cmp.l %d1,%d7
	jcc .L1261
	moveq #15,%d1
	cmp.l %d2,%d1
	jcc .L1281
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
	jhi .L1282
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
	jhi .L1265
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
	jhi .L1265
	move.b 5(%a0),%d0
	ext.w %d0
	move.b 4(%a0),%d7
	ext.w %d7
	move.w %d7,%a0
	clr.w %d6
	move.b 38(%sp),%d6
	move.w %d6,38(%sp)
	cmp.b #2,54(%sp)
	jeq .L1283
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
	jhi .L1269
.L1285:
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
	jls .L1267
	move.w #2,%a1
.L1267:
	move.w %d4,%d5
	and.w #-16,%d5
	cmp.w 52(%sp),%d5
	jge .L1232
	move.w %d4,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %d5,%a1
	move.w %a1,%d5
	lsl.w #4,%d5
	cmp.w 46(%sp),%d5
	jle .L1232
	move.l 76(%sp),%a3
	move.l 3608(%a3),%d5
	moveq #39,%d6
	cmp.l %d5,%d6
	jcs .L1232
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
.L1280:
	move.l (%a2),%d1
	lsr.l #4,%d1
	move.w #20,%a2
	jra .L1251
.L1279:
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
	jne .L1246
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1246
	pea 2.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	pea 78(%sp)
	jsr f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts6figureNtB4_6Figure4find
	lea (20,%sp),%sp
	btst #0,63(%sp)
	jne .L1246
	moveq #23,%d6
	cmp.l %d2,%d6
	jcc .L1284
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
	jne .L1250
	jra .L1280
.L1283:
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
	jls .L1285
.L1269:
	move.w 38(%sp),%a1
	move.w %d2,60(%sp)
	jra .L1267
.L1253:
	and.w #255,%d1
	and.l #0xFFFF,%d0
	divu.w %d1,%d0
	move.l %d0,%d1
	swap %d1
	and.l #65535,%d1
	jra .L1255
.L1234:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1284:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_21
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1265:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1282:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1277:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1274:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1281:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1261:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_22
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1257:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1259:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person, .-f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person
	.section	.text.f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, @function
f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a2
	move.l 24(%sp),%d1
	move.l 36(%sp),%d0
	move.b 31(%sp),%d2
.L1287:
	moveq #1,%d3
	cmp.l %d1,%d3
	jcc .L1288
	move.b 1(%a2),%d3
	moveq #0,%d4
	move.b %d3,%d4
	muls.w %d3,%d2
	and.l #255,%d2
	mulu.w #13,%d2
	addq.l #4,%d2
	cmp.l %d1,%d2
	jhi .L1306
	sub.l %d2,%d1
	cmp.l %d4,%d1
	jcs .L1292
	mulu.w #13,%d4
	cmp.l %d1,%d4
	jhi .L1292
	tst.l %d0
	jeq .L1293
	tst.b %d3
	jeq .L1307
	move.l 32(%sp),%a0
	move.l %a0,%d4
	add.l %d0,%d4
	sub.l %a1,%a1
.L1296:
	move.b (%a0),%d1
	addq.l #1,%a0
	add.b #-32,%d1
	cmp.b %d3,%d1
	jcc .L1298
	and.l #255,%d1
	add.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1296
.L1309:
	cmp.w #0,%a1
	jeq .L1308
	move.l %a1,%d0
	subq.l #1,%d0
.L1293:
	movem.l (%sp)+,#1052
	rts
.L1298:
	move.l %d2,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d4
	jne .L1296
	jra .L1309
.L1308:
	move.w #1,%a1
	move.l %a1,%d0
	subq.l #1,%d0
	jra .L1293
.L1307:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1292:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1306:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1288:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width, .-f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	.section	.text.f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board, @function
f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board:
	lea (-112,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 160(%sp),%d7
	move.l 164(%sp),%a5
	move.b 171(%sp),62(%sp)
.L1311:
	move.b 175(%sp),%d4
	move.b (%a5),%d5
	cmp.b #1,%d5
	jls .L1497
	moveq #0,%d0
	move.b %d5,%d0
	move.l %d0,%d6
	subq.l #1,%d6
	moveq #3,%d1
	cmp.l %d0,%d1
	jeq .L1498
	cmp.l %d6,%d1
	jne .L1499
	move.l %d7,%a0
	cmp.b #1,264(%a0)
	seq %d0
	neg.b %d0
	move.w %d0,%a3
.L1312:
	cmp.b #4,%d5
	seq %d0
	neg.b %d0
	move.l %d7,%a1
	move.b %d0,265(%a1)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a4
	jsr (%a4)
	move.w %a3,%d0
	move.l %d7,%a0
	cmp.b 264(%a0),%d0
	jeq .L1313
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
	jeq .L1316
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1315:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %a6,%d2
	cmp.l %a2,%d3
	jne .L1315
.L1316:
	move.w %a3,%d0
	move.l %d7,%a0
	move.b %d0,264(%a0)
	pea 96.w
	clr.l -(%sp)
	pea 168(%a0)
	jsr memset
	lea (12,%sp),%sp
.L1313:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
.L1317:
	move.l (%a2),%d0
	move.l 14675972,%d2
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1317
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
	jeq .L1318
	moveq #3,%d1
	cmp.l %d6,%d1
	jeq .L1319
	subq.l #1,%d6
	jeq .L1320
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen7buttons
	lea (16,%sp),%sp
	cmp.w #0,%a3
	jne .L1655
	move.l #-2147483648,%d0
.L1321:
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jeq .L1330
.L1329:
	move.l (%a2),%d1
	move.l 14675972,%d2
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1329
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
	jls .L1656
.L1330:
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
	jne .L1337
.L1680:
	cmp.w #0,%a6
	jeq .L1338
	clr.b %d3
.L1339:
	move.l %a3,%a0
	lea (%a6,%a3.l),%a1
	move.l %a6,%d6
.L1341:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d6
	and.l #255,%d0
	eor.l %d0,%d6
	cmp.l %a0,%a1
	jne .L1341
.L1340:
	tst.b %d3
	jeq .L1503
	move.l #1073741824,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jeq .L1347
.L1346:
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1346
.L1689:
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
	jhi .L1347
	move.l %d7,%a1
	move.l %d5,184(%a1)
	tst.b %d3
	jeq .L1657
	move.b #5,106(%sp)
	move.b #1,115(%sp)
.L1348:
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
	jeq .L1384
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
.L1382:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1510
	move.w #778,%d0
.L1383:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %a3,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1382
	move.l 116(%sp),%a3
	move.w %a6,%d4
	move.l 120(%sp),%a6
.L1384:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L1379
	move.w %d1,%d3
.L1379:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #25,%d0
	jle .L1380
	move.w #26,%a3
.L1380:
	tst.w %d3
	jle .L1347
	cmp.w #14,%d0
	jle .L1347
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
	jeq .L1347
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
.L1385:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1511
	move.w #2826,%d0
.L1386:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1385
	move.l 90(%sp),%a5
	move.l 86(%sp),%d7
.L1347:
	tst.b 50(%sp)
	jeq .L1345
	cmp.b #1,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jne .L1388
	moveq #0,%d0
.L1389:
	tst.b %d6
	jeq .L1513
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jeq .L1396
.L1395:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1395
.L1688:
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
	jhi .L1396
	move.l %d7,%a1
	move.l %d3,188(%a1)
	tst.b %d6
	jeq .L1658
	move.w #5,%a6
	move.b #1,90(%sp)
.L1397:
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
	jeq .L1404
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
.L1402:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1515
	move.w #778,%d0
.L1403:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1402
	move.w %a6,%d4
.L1404:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L1399
	move.w %d1,%d3
.L1399:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #40,%d0
	jle .L1400
	move.w #41,%a3
.L1400:
	tst.w %d3
	jle .L1396
	cmp.w #29,%d0
	jle .L1396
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
	jeq .L1396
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
.L1405:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1516
	move.w #2826,%d0
.L1406:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1405
	move.l 86(%sp),%a5
	move.l 54(%sp),%d7
.L1396:
	tst.b 50(%sp)
	jeq .L1394
	cmp.b #2,74(%sp)
	seq %d6
	neg.b %d6
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jne .L1408
	moveq #0,%d0
.L1409:
	tst.b %d6
	jeq .L1518
	move.l #1073741824,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jeq .L1416
.L1415:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1415
.L1690:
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
	jhi .L1416
	move.l %d7,%a1
	move.l %d3,192(%a1)
	tst.b %d6
	jeq .L1659
	move.w #5,%a6
	move.b #1,54(%sp)
.L1417:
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
	jeq .L1424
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
.L1422:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1520
	move.w #778,%d0
.L1423:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #900,14676056
	add.l %d6,%d2
	addq.l #1,%d3
	cmp.l %d5,%d3
	jne .L1422
	move.w %a6,%d4
.L1424:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L1419
	move.w %d1,%d3
.L1419:
	move.l %d7,%a0
	move.l 20(%a0),%a3
	move.w %a3,%d0
	cmp.w #55,%d0
	jle .L1420
	move.w #56,%a3
.L1420:
	tst.w %d3
	jle .L1416
	cmp.w #44,%d0
	jle .L1416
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
	jeq .L1416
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
.L1425:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d7,%d0
	jne .L1521
	move.w #2826,%d0
.L1426:
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d6,14676048
	move.l %d2,14676052
	move.w %a5,14676056
	add.l %d5,%d2
	addq.l #1,%d3
	cmp.l %a6,%d3
	jne .L1425
	move.l 86(%sp),%a5
	move.l 66(%sp),%d7
.L1416:
	tst.b 50(%sp)
	jeq .L1414
	cmp.b #3,74(%sp)
	seq %d3
	neg.b %d3
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jne .L1428
	moveq #0,%d0
.L1429:
	tst.b %d3
	jeq .L1524
	move.l #1073741824,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jeq .L1432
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
	add.l %a0,%a0
	move.l %a0,%d5
	add.l %d0,%d5
	lsl.l #3,%d5
	sub.l %d0,%d5
	lsl.l #3,%d5
	add.l %d0,%d5
	add.l %d5,%d1
	cmp.l 70(%sp),%d1
	jhi .L1432
	move.l %d7,%a1
	move.l %d4,196(%a1)
	tst.b %d3
	jeq .L1660
	moveq #5,%d2
	move.b #1,46(%sp)
.L1433:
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
	jeq .L1440
	move.l %d0,%d3
	lsl.l #3,%d3
	sub.l %d0,%d3
	lsl.l #3,%d3
	add.l %d0,%d3
	move.l %d7,%a1
	add.l 12(%a1),%d3
	moveq #0,%d4
.L1438:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1526
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1438
.L1440:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L1435
	move.w %d1,%d3
.L1435:
	move.l %d7,%a0
	move.l 20(%a0),%d6
	move.w %d6,%d0
	cmp.w #70,%d6
	jle .L1436
	moveq #71,%d6
.L1436:
	tst.w %d3
	jle .L1432
	cmp.w #59,%d0
	jle .L1432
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
	jeq .L1432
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
.L1441:
	jsr (%a4)
	moveq #7,%d1
	and.l %d3,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1527
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1441
.L1432:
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
.L1350:
	cmp.l 58(%sp),%d2
	jcc .L1505
	move.l 78(%sp),%a0
	move.b (%a0,%d2.l),%d0
	cmp.b 114(%sp),%d0
	seq %d7
	neg.b %d7
	and.b 82(%sp),%d7
	and.l #255,%d0
	move.l %d0,%a6
	cmp.b #2,62(%sp)
	jeq .L1661
	tst.b %d7
	jeq .L1506
	move.l #768,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
.L1351:
	cmp.l (%a3),%d3
	jne .L1360
.L1377:
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1350
.L1319:
	jsr (%a4)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	movem.l (%sp)+,#31996
	lea (112,%sp),%sp
	rts
.L1497:
	moveq #0,%d6
	move.w #1,%a3
	jra .L1312
.L1318:
	move.l 2(%a5),46(%sp)
	move.l 6(%a5),%d3
	move.l 10(%a5),50(%sp)
	moveq #5,%d6
	cmp.l 50(%sp),%d6
	jcs .L1662
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jne .L1663
.L1501:
	move.l #-2147483648,%d1
.L1326:
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
.L1476:
	lea (%a3,%d0.l),%a1
	cmp.l (%a1),%d1
	jne .L1479
.L1491:
	cmp.l 50(%sp),%d6
	jeq .L1319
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
	jne .L1664
	moveq #0,%d4
.L1473:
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
	jeq .L1491
	jra .L1479
.L1663:
	move.l 46(%sp),%a0
	lea (%a0,%d3.l),%a1
	move.l %d3,%d1
.L1475:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d1
	and.l #255,%d0
	eor.l %d0,%d1
	cmp.l %a0,%a1
	jne .L1475
	bset #31,%d1
	move.w #3,%a6
	moveq #0,%d6
	moveq #75,%d0
	not.b %d0
	clr.b %d2
	move.l %d7,%a3
	move.l %d3,%d7
	jra .L1476
.L1479:
	move.l (%a2),%d0
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d0,%a0
	jne .L1479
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
	jhi .L1491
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
	jne .L1480
	tst.l %d6
	jeq .L1665
.L1634:
	move.l 40(%a3),%d1
	jeq .L1489
	moveq #2,%d3
	cmp.l %d1,%d3
	jcc .L1493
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
	jhi .L1375
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1375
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1491
.L1320:
	move.l 4(%a5),%a3
	move.l 8(%a5),%d6
	move.l 70(%sp),-(%sp)
	moveq #0,%d0
	move.b 66(%sp),%d0
	move.l %d0,-(%sp)
	move.w 2(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen7buttons
	move.l %d6,70(%sp)
	lea (16,%sp),%sp
	moveq #6,%d0
	cmp.l %d6,%d0
	jcs .L1666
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
.L1324:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcc .L1528
.L1667:
	move.l %d2,%d1
	subq.l #2,%d1
	move.l -10(%a3),46(%sp)
	move.l -6(%a3),%d7
	move.b -2(%a3),%d0
	and.b #1,%d0
	tst.l %d7
	jne .L1444
	tst.b %d0
	jne .L1445
	move.l #-2147483648,%d0
	moveq #3,%d4
	clr.b 53(%sp)
.L1443:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jne .L1455
.L1456:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jeq .L1319
.L1647:
	move.l %d2,%a0
	subq.l #3,%a0
	cmp.l %d6,%a0
	jcs .L1667
.L1528:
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
	jeq .L1456
.L1455:
	move.l (%a2),%d1
	move.l 14675972,%d3
	move.l (%a2),%a0
	cmp.l %d1,%a0
	jne .L1455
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
	jhi .L1456
	move.l %d0,(%a1)
	tst.b 53(%sp)
	jeq .L1458
	moveq #5,%d4
.L1458:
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
	jne .L1468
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1675:
	lea (11,%a6),%a6
	addq.l #1,%d2
	lea (10,%a3),%a3
	moveq #9,%d0
	cmp.l %d2,%d0
	jne .L1647
	jra .L1319
.L1444:
	move.l 46(%sp),%a1
	cmp.b #32,(%a1)
	jeq .L1446
	tst.b %d0
	jeq .L1668
	cmp.b #3,62(%sp)
	jeq .L1669
	cmp.l 54(%sp),%d1
	jcs .L1461
	moveq #0,%d0
	clr.b 53(%sp)
.L1452:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1454:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1454
	move.l %d4,%d1
	eor.l %d0,%d1
	bchg #30,%d1
	move.l %d1,%d0
	bset #31,%d0
.L1453:
	moveq #4,%d4
.L1671:
	move.w %d2,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	add.l #168,%d1
	lea (%a5,%d1.l),%a1
	cmp.l (%a1),%d0
	jeq .L1456
	jra .L1455
.L1445:
	cmp.b #3,62(%sp)
	jeq .L1670
	cmp.l 54(%sp),%d1
	jcs .L1461
	move.l #-1073741824,%d0
	clr.b 53(%sp)
	moveq #4,%d4
	jra .L1671
.L1499:
	moveq #1,%d6
	move.w #2,%a3
	jra .L1312
.L1498:
	move.w #3,%a3
	jra .L1312
.L1662:
	moveq #5,%d6
	move.l %d6,50(%sp)
	cmp.b #3,62(%sp)
	seq %d0
	neg.b %d0
	move.b %d0,54(%sp)
	and.l #255,%d4
	move.l %d4,58(%sp)
	tst.l %d3
	jeq .L1501
	jra .L1663
.L1655:
	move.l %a6,%a0
	lea (%a3,%a6.l),%a1
	move.l %a3,%d0
.L1328:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1328
	bset #31,%d0
	move.l %d7,%a0
	cmp.l 180(%a0),%d0
	jne .L1329
	jra .L1330
.L1666:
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
	jra .L1324
.L1669:
	cmp.l 74(%sp),%a0
	jeq .L1672
.L1460:
	move.l 54(%sp),%d3
	cmp.l %d3,%d1
	jls .L1463
	move.l %d1,%d3
.L1463:
	move.l %a3,%a1
	move.b 78(%sp),%d4
.L1464:
	cmp.l %d1,%d3
	jeq .L1644
	cmp.l %d1,%d6
	jeq .L1489
	move.l 4(%a1),%d0
	jeq .L1643
	move.l (%a1),%a0
	cmp.b #32,(%a0)
	jne .L1644
.L1466:
	addq.l #1,%d1
	lea (10,%a1),%a1
	cmp.b %d4,%d1
	jne .L1464
	move.l #536870912,%d0
	move.b #1,53(%sp)
.L1451:
	tst.l %d7
	jne .L1452
	or.l #-1073741824,%d0
	moveq #4,%d4
	jra .L1671
.L1665:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jlt .L1673
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jgt .L1674
.L1487:
	tst.w %d2
	jle .L1491
	cmp.w #3,%d0
	jle .L1491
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
	jeq .L1491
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
.L1495:
	move.l %d5,%d2
	jsr (%a4)
	and.l #6,%d2
	addq.l #1,%d5
	tst.l %d2
	jne .L1541
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1495
	jra .L1491
.L1468:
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
.L1469:
	jsr (%a4)
	moveq #7,%d1
	and.l %d4,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d2,%d0
	jne .L1537
	move.w #778,%d0
.L1470:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1469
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1675
.L1670:
	cmp.l 74(%sp),%a0
	jne .L1460
	move.l #-536870912,%d0
	move.b #1,53(%sp)
	moveq #4,%d4
	jra .L1671
.L1360:
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1360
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
	jhi .L1377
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
	jeq .L1361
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
	jne .L1362
.L1371:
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
	jne .L1676
.L1363:
	cmp.l 58(%sp),%d2
	jcc .L1377
	move.l 54(%sp),%a0
	move.l 36(%a0),%d3
	move.l 40(%a0),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcc .L1374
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
	jhi .L1375
	sub.l %d0,%d1
	cmp.l #399,%d1
	jls .L1375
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw
	lea (28,%sp),%sp
	addq.l #1,%d2
	addq.l #4,%a3
	moveq #16,%d0
	cmp.l %d2,%d0
	jne .L1350
	jra .L1319
.L1676:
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
.L1372:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jne .L1509
.L1677:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jeq .L1363
.L1648:
	move.l %d5,%d3
	jsr (%a4)
	and.l #7,%d3
	addq.l #1,%d5
	tst.l %d3
	jeq .L1677
.L1509:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d6,14676056
	add.l %a5,%d4
	cmp.l %d7,%d5
	jne .L1648
	jra .L1363
.L1362:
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
.L1369:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jne .L1508
.L1678:
	move.w #778,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jeq .L1371
.L1649:
	jsr (%a4)
	moveq #7,%d1
	and.l %d5,%d1
	move.l %a5,%d0
	lsl.l %d1,%d0
	and.b #5,%d0
	jeq .L1678
.L1508:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w %d3,14676056
	add.l %d7,%d4
	addq.l #1,%d5
	cmp.l %d6,%d5
	jne .L1649
	jra .L1371
.L1480:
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
.L1483:
	move.l %d4,%d5
	addq.l #1,%d4
	jsr (%a4)
	tst.b %d2
	jeq .L1539
	and.l #7,%d5
	tst.l %d5
	jne .L1539
	move.w #1018,%d0
.L1484:
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #723,14676056
	add.l %d7,%d3
	cmp.l %a5,%d4
	jne .L1483
	move.l 66(%sp),%d7
	tst.l %d6
	jne .L1634
	jra .L1665
.L1656:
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
	jne .L1332
.L1336:
	move.l %a3,-(%sp)
	move.l %a6,-(%sp)
	clr.l -(%sp)
	move.l %d7,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	jsr f__RNvMs_NtCsiQ2zKCX8XbF_17amiga_bare_format7lettersNtB4_7Letters5width
	lea (20,%sp),%sp
	cmp.l #319,%d0
	jhi .L1679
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
.L1691:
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
	jeq .L1680
.L1337:
	tst.b 74(%sp)
	seq %d3
	neg.b %d3
	cmp.w #0,%a6
	jne .L1339
	moveq #0,%d6
	jra .L1340
.L1505:
	move.l #-2147483648,%d3
	sub.l %a6,%a6
	moveq #1,%d4
	clr.b %d7
	cmp.l (%a3),%d3
	jeq .L1377
	jra .L1360
.L1661:
	tst.b %d7
	jeq .L1681
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1356
	or.l #-2147482880,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1377
	jra .L1360
.L1506:
	move.l #256,%d3
	move.l %a6,%d0
	or.l %d0,%d3
	bset #31,%d3
	moveq #1,%d4
	jra .L1351
.L1681:
	move.l %d0,%d3
	cmp.l 110(%sp),%d2
	jeq .L1682
	or.l #-2147483392,%d3
	moveq #1,%d4
	cmp.l (%a3),%d3
	jeq .L1377
	jra .L1360
.L1361:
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
	jeq .L1363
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
.L1367:
	jsr (%a4)
	moveq #7,%d1
	and.l %d6,%d1
	moveq #1,%d0
	lsl.l %d1,%d0
	and.b %d4,%d0
	jne .L1507
	move.w #778,%d0
.L1368:
	move.w %d0,14676032
	move.l %d5,14676040
	move.l %d5,14676052
	move.w %d2,14676056
	add.l %a5,%d5
	addq.l #1,%d6
	cmp.l %d7,%d6
	jne .L1367
	move.l 106(%sp),%d2
	jra .L1363
.L1507:
	move.w #1018,%d0
	jra .L1368
.L1537:
	move.w #1018,%d0
	jra .L1470
.L1539:
	move.w #778,%d0
	jra .L1484
.L1644:
	moveq #0,%d0
.L1643:
	clr.b 53(%sp)
	jra .L1451
.L1664:
	move.l 46(%sp),%a0
	lea (%a0,%d1.l),%a1
	move.l %d1,%d4
.L1477:
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jeq .L1473
	move.b (%a0),%d0
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d0
	eor.l %d0,%d4
	cmp.l %a0,%a1
	jne .L1477
	jra .L1473
.L1461:
	move.l %d2,%d1
	subq.l #1,%d1
	move.l %a3,%a0
	move.l 54(%sp),%d3
.L1465:
	move.l 4(%a0),%d0
	jeq .L1643
	move.l (%a0),%a1
	cmp.b #32,(%a1)
	jne .L1644
	cmp.l %d1,%d3
	jeq .L1644
	lea (10,%a0),%a0
	cmp.l %d1,%d6
	jeq .L1489
	addq.l #1,%d1
	jra .L1465
.L1407:
	move.l %d2,%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1683
.L1414:
	cmp.b #3,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	cmp.w #0,%a5
	jeq .L1522
	clr.b %d3
.L1428:
	move.l 102(%sp),%a0
	lea (%a0,%a5.l),%a1
	move.l %a5,%d0
.L1430:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1429
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1430
	jra .L1429
.L1387:
	move.l %d2,%d3
	moveq #29,%d0
	lsl.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1684
.L1394:
	cmp.b #2,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 66(%sp)
	jeq .L1407
	clr.b %d6
.L1408:
	move.l 98(%sp),%a0
	move.l 66(%sp),%a1
	add.l %a0,%a1
	move.l 66(%sp),%d0
.L1410:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1409
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1410
	jra .L1409
.L1338:
	bset #31,%d5
	move.l %d7,%a1
	cmp.l 184(%a1),%d5
	jne .L1685
.L1345:
	cmp.b #1,%d4
	seq %d2
	neg.b %d2
	and.b 46(%sp),%d2
	tst.l 54(%sp)
	jeq .L1387
	clr.b %d6
.L1388:
	move.l 94(%sp),%a0
	move.l 54(%sp),%a1
	add.l %a0,%a1
	move.l 54(%sp),%d0
.L1390:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jeq .L1389
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1390
	jra .L1389
.L1668:
	move.l %a1,%a0
	add.l %d7,%a1
	move.l %d7,%d0
.L1448:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d0
	and.l #255,%d1
	eor.l %d1,%d0
	cmp.l %a0,%a1
	jne .L1448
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
	jeq .L1456
	jra .L1455
.L1356:
	or.w #768,%d3
.L1358:
	or.l #-2147482624,%d3
	moveq #2,%d4
.L1686:
	cmp.l (%a3),%d3
	jeq .L1377
	jra .L1360
.L1682:
	or.w #256,%d3
	or.l #-2147482624,%d3
	moveq #2,%d4
	jra .L1686
.L1446:
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
.L1449:
	move.b (%a0),%d1
	addq.l #1,%a0
	rol.l #5,%d4
	and.l #255,%d1
	eor.l %d1,%d4
	cmp.l %a0,%a1
	jne .L1449
	move.b 53(%sp),%d3
	moveq #29,%d1
	lsl.l %d1,%d3
	tst.b %d0
	jeq .L1687
	move.l %d4,%d0
	eor.l %d3,%d0
	bchg #30,%d0
	bset #31,%d0
	moveq #4,%d4
	jra .L1671
.L1524:
	moveq #0,%d1
	move.l %d2,%d4
	moveq #29,%d5
	lsl.l %d5,%d4
	or.l %d1,%d4
	eor.l %d0,%d4
	bset #31,%d4
	move.l %d7,%a0
	cmp.l 196(%a0),%d4
	jne .L1431
	jra .L1432
.L1518:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 192(%a0),%d3
	jne .L1415
	jra .L1416
.L1522:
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
	jne .L1431
	jra .L1432
.L1513:
	moveq #0,%d1
	move.l %d2,%d3
	moveq #29,%d5
	lsl.l %d5,%d3
	or.l %d1,%d3
	eor.l %d0,%d3
	bset #31,%d3
	move.l %d7,%a0
	cmp.l 188(%a0),%d3
	jne .L1395
	jra .L1396
.L1503:
	moveq #0,%d1
	or.l %d1,%d5
	eor.l %d6,%d5
	bset #31,%d5
	move.l %d7,%a0
	cmp.l 184(%a0),%d5
	jne .L1346
	jra .L1347
.L1674:
	moveq #15,%d5
	jra .L1487
.L1673:
	move.w %d1,%d2
	move.l 20(%a3),%d5
	move.w %d5,%d0
	cmp.w #14,%d5
	jle .L1487
	jra .L1674
.L1672:
	move.l #536870912,%d0
	move.b #1,53(%sp)
	move.l 46(%sp),%a0
	lea (%a0,%d7.l),%a1
	move.l %d7,%d4
	jra .L1454
.L1657:
	addq.b #1,%d2
	move.b %d2,106(%sp)
	move.b #4,115(%sp)
	jra .L1348
.L1660:
	addq.b #1,%d2
	move.b #4,46(%sp)
	jra .L1433
.L1659:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,54(%sp)
	jra .L1417
.L1658:
	addq.b #1,%d2
	move.w %d2,%a6
	move.b #4,90(%sp)
	jra .L1397
.L1684:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1395
	jra .L1688
.L1685:
	clr.b %d3
	move.l (%a2),%d0
	move.l 14675972,%d6
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1346
	jra .L1689
.L1683:
	clr.b %d6
	move.l (%a2),%d0
	move.l 14675972,%d5
	move.l (%a2),%d1
	cmp.l %d0,%d1
	jne .L1415
	jra .L1690
.L1687:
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
	jeq .L1456
	jra .L1455
.L1679:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L1691
.L1332:
	move.l %d7,%a1
	move.l 12(%a1),%d2
	moveq #0,%d3
.L1335:
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jeq .L1336
	addq.l #1,%d3
	jsr (%a4)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #788,14676056
	add.l %d6,%d2
	cmp.l %d5,%d3
	jne .L1335
	jra .L1336
.L1510:
	move.w #1018,%d0
	jra .L1383
.L1515:
	move.w #1018,%d0
	jra .L1403
.L1520:
	move.w #1018,%d0
	jra .L1423
.L1526:
	move.w #1018,%d0
	move.w %d0,14676032
	move.l %d3,14676040
	move.l %d3,14676052
	move.w #900,14676056
	add.l %d6,%d3
	addq.l #1,%d4
	cmp.l %d5,%d4
	jne .L1438
	jra .L1440
.L1527:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d2,14676040
	move.l %d5,14676048
	move.l %d2,14676052
	move.w %a6,14676056
	add.l %a5,%d2
	addq.l #1,%d3
	cmp.l %a3,%d3
	jne .L1441
	jra .L1432
.L1511:
	move.w #3066,%d0
	jra .L1386
.L1516:
	move.w #3066,%d0
	jra .L1406
.L1521:
	move.w #3066,%d0
	jra .L1426
.L1541:
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d7,14676040
	move.l %d3,14676048
	move.l %d7,14676052
	move.w 46(%sp),14676056
	add.l %d4,%d7
	cmp.l %a5,%d5
	jne .L1495
	jra .L1491
.L1375:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1374:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_15
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1493:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1489:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board, .-f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board
	.section	.text.f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE4darkBX_,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE4darkBX_, @function
f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE4darkBX_:
	movem.l #12350,-(%sp)
	move.l 32(%sp),%a4
	move.l 36(%sp),%d3
.L1693:
	move.l 56(%a4),%a2
	move.l %a2,%d0
	addq.l #1,%d0
	move.l 40(%a4),%d2
	move.l 36(%a4),%a3
	cmp.l %d0,%d2
	jls .L1694
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	move.w #0,(%a0)
	move.l %a2,%d1
	addq.l #3,%d1
	cmp.l %d2,%d1
	jcc .L1694
	lea 4(%a3,%d0.l),%a0
	move.w #56,(%a0)
	move.l %a2,%d1
	addq.l #5,%d1
	cmp.l %d2,%d1
	jcc .L1694
	lea 8(%a3,%d0.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d1
	cmp.l %d2,%d1
	jcc .L1694
	lea 12(%a3,%d0.l),%a0
	move.w #-40,(%a0)
	lea (9,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1694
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
	jcc .L1694
	lea 20(%a3,%d0.l),%a6
	move.w %d1,(%a6)
	cmp.l %d2,%a5
	jcc .L1694
	lea 24(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (15,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1694
	lea 28(%a3,%d0.l),%a5
	move.w %d1,(%a5)
	lea (17,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1694
	lea 32(%a3,%d0.l),%a5
	move.w %d3,(%a5)
	lea (19,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1694
	lea 36(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (21,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1694
	lea 40(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (23,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1694
	lea 44(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (25,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1694
	lea 48(%a3,%d0.l),%a5
	move.w %a1,(%a5)
	lea (27,%a2),%a5
	cmp.l %d2,%a5
	jcc .L1694
	lea 52(%a3,%d0.l),%a5
	move.w %a0,(%a5)
	lea (29,%a2),%a0
	cmp.l %d2,%a0
	jcc .L1694
	lea 56(%a3,%d0.l),%a0
	move.w %a1,(%a0)
	lea (31,%a2),%a2
	cmp.l %d2,%a2
	jcc .L1694
	lea 60(%a3,%d0.l),%a0
	move.w #20992,(%a0)
	clr.l 12(%a4)
	movem.l (%sp)+,#31756
	rts
.L1694:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE4darkBX_, .-f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE4darkBX_
	.section	.text.f__RNvMs0_Cs7hyPabDLBrD_12amiga_screenNtB5_6Screen4dark,"ax",@progbits
	.align	2
	.type	f__RNvMs0_Cs7hyPabDLBrD_12amiga_screenNtB5_6Screen4dark, @function
f__RNvMs0_Cs7hyPabDLBrD_12amiga_screenNtB5_6Screen4dark:
	lea (-20,%sp),%sp
	movem.l #60,-(%sp)
	move.l 40(%sp),%a5
	lea g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0,%a0
.L1702:
.L1703:
	move.l (%a0),%d0
	tst.l %d0
	jne .L1703
	move.l 32(%a5),%d0
	add.l #528,%d0
	move.l %d0,-(%sp)
	pea 48(%a5)
	lea f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE4darkBX_,%a4
	jsr (%a4)
	move.l 44(%a5),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	addq.l #8,%sp
	cmp.l 40(%a5),%d1
	jhi .L1706
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1706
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
	lea f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_,%a2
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
	jhi .L1706
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L1706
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
.L1706:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_Cs7hyPabDLBrD_12amiga_screenNtB5_6Screen4dark, .-f__RNvMs0_Cs7hyPabDLBrD_12amiga_screenNtB5_6Screen4dark
	.section	.text.f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs6XXWrYARBkb_10amiga_game4playNtBX_4Play4show0EBZ_,"ax",@progbits
	.align	2
	.type	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs6XXWrYARBkb_10amiga_game4playNtBX_4Play4show0EBZ_, @function
f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs6XXWrYARBkb_10amiga_game4playNtBX_4Play4show0EBZ_:
	movem.l #12344,-(%sp)
	move.l 24(%sp),%a1
	move.l 28(%sp),%a3
	move.l 32(%sp),%a4
.L1711:
	moveq #2,%d0
	cmp.l %a3,%d0
	jcc .L1712
	move.b 2(%a1),%d0
	jeq .L1710
	moveq #0,%d2
	move.b %d0,%d2
	lea (-16,%a3),%a2
	lea (16,%a1),%a1
	move.w #16,%a0
	moveq #0,%d0
.L1715:
	cmp.l %a3,%a0
	jhi .L1737
	jeq .L1717
	move.b (%a1),%d1
	cmp.b #-1,%d1
	jeq .L1719
	moveq #1,%d3
	cmp.l %a2,%d3
	jcc .L1717
	cmp.b #63,%d1
	jhi .L1722
	and.l #255,%d1
	move.b 72(%a4,%d1.l),%d1
	cmp.b #-1,%d1
	jeq .L1722
	move.b 1(%a1),%d3
	cmp.b #-1,%d3
	jeq .L1719
	cmp.b %d3,%d1
	jeq .L1719
.L1722:
	addq.l #1,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	addq.l #4,%a1
	cmp.l %d2,%d0
	jne .L1715
	clr.b %d0
.L1713:
.L1710:
	movem.l (%sp)+,#7180
	rts
.L1719:
	moveq #2,%d1
	cmp.l %a2,%d1
	jcs .L1710
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1717:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1737:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1712:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs6XXWrYARBkb_10amiga_game4playNtBX_4Play4show0EBZ_, .-f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs6XXWrYARBkb_10amiga_game4playNtBX_4Play4show0EBZ_
	.section	.text.f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask, @function
f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask:
	subq.l #8,%sp
	movem.l #15906,-(%sp)
	move.l 40(%sp),%a2
.L1739:
	move.l 42(%a2),%d5
	move.l 50(%a2),%d2
	move.l %d2,%d0
	and.l #511,%d0
	sne %d0
	ext.w %d0
	move.l %d2,%d4
	moveq #9,%d1
	lsr.l %d1,%d4
	move.l %d4,%a0
	sub.w %d0,%a0
	move.l %a0,%d4
	pea 11.w
	move.l %d5,-(%sp)
	jsr __umodsi3
	addq.l #8,%sp
	moveq #11,%d1
	sub.l %d0,%d1
	cmp.l %d4,%d1
	jcc .L1740
	move.l %d1,%d4
.L1740:
	move.l %d4,46(%a2)
	move.l %d4,%d6
	moveq #9,%d0
	lsl.l %d0,%d6
	move.l %d2,%d0
	cmp.l %d2,%d6
	jcc .L1741
	move.l %d6,%d0
.L1741:
	move.l %d0,54(%a2)
	sub.l %d0,%d2
	move.l %d2,50(%a2)
	tst.l %d4
	jeq .L1742
	move.l 58(%a2),%d1
	moveq #1,%d0
	cmp.l %d1,%d0
	jcs .L1743
	move.l 44(%sp),%a0
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L1759
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 44(%sp),%a0
	move.l 2(%a0,%d0.l),28(%sp)
	jne .L1760
	clr.b %d0
.L1746:
	move.l 44(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
.L1742:
	add.l %d4,%d5
	move.l %d5,42(%a2)
	movem.l (%sp)+,#17532
	addq.l #8,%sp
	rts
.L1760:
	eor.w #1,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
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
	jlt .L1748
	move.l 32(%sp),%d2
	add.l #512,%d2
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 28(%sp),%d1
	move.l %d6,%d3
	jsr -42(%a6)
	cmp.l %d6,%d0
	jeq .L1750
.L1748:
	moveq #3,%d0
	move.l 44(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1742
.L1750:
	st %d0
	move.l 44(%sp),%a0
	move.b %d0,(%a0)
	st 1(%a0)
	jra .L1742
.L1743:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1759:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask, .-f__RNvMs0_NtCs54UWyXZgFMc_10amiga_bare5partsNtB5_4Load3ask
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs6XXWrYARBkb_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs6XXWrYARBkb_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs6XXWrYARBkb_10amiga_game:
	lea (-40,%sp),%sp
	movem.l #15878,-(%sp)
	move.l 72(%sp),%a5
.L1762:
	move.b 137(%a5),%d2
	cmp.b #7,%d2
	jhi .L1763
	moveq #0,%d1
	move.b %d2,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	move.l 76(%sp),%a0
	tst.l 2(%a0,%d1.l)
	jne .L1804
.L1763:
	cmp.w #2,(%a5)
	jeq .L1789
.L1807:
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
	jhi .L1765
	tst.b %d1
	jne .L1765
	move.b 70(%a5),%d0
	and.b #1,%d0
	cmp.l 34(%sp),%d6
	sne %d2
	ext.w %d2
	ext.l %d2
	and.l %d0,%d2
	btst #0,%d2
	jeq .L1766
.L1765:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcs .L1767
	ext.l %d4
	add.l %d4,%d4
	add.l %d4,%d4
	move.l 38(%sp),%a0
	move.l (%a0,%d4.l),%a6
	add.l %d6,%a6
	move.l %d5,%d3
	cmp.l 80(%sp),%d5
	jhi .L1805
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 80(%sp),%d5
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jeq .L1806
.L1769:
	move.l 38(%a5),%d0
	move.l %d3,%d4
	add.l %d0,%d4
	cmp.l %d0,%d4
	jcs .L1787
	cmp.l %a0,%d4
	jls .L1785
.L1787:
	move.w #768,%d0
.L1777:
	move.w #2,(%a5)
.L1761:
	movem.l (%sp)+,#24700
	lea (40,%sp),%sp
	rts
.L1805:
	move.l 80(%sp),%d3
	move.l 30(%a5),%a1
	move.l 34(%a5),%a0
	cmp.l 80(%sp),%d5
	sls %d0
	neg.b %d0
	move.b %d0,%d2
	and.b %d1,%d2
	btst #0,70(%a5)
	jne .L1769
	jra .L1806
.L1804:
	move.b %d2,34(%a0)
	cmp.w #2,(%a5)
	jne .L1807
.L1789:
	move.w #-255,%d0
.L1764:
	movem.l (%sp)+,#24700
	lea (40,%sp),%sp
	rts
.L1766:
	moveq #1,%d0
	sub.l %d4,%d0
	move.l %d0,42(%sp)
	moveq #1,%d1
	cmp.l %d4,%d1
	jcs .L1771
	move.w 44(%sp),%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 38(%sp),%a0
	move.l (%a0,%d0.l),46(%sp)
	clr.l 46(%a5)
	move.b 28(%a5),%d0
	move.b #-2,28(%a5)
	cmp.b #-2,%d0
	jeq .L1808
.L1772:
	cmp.b #-1,%d0
	jeq .L1773
	move.l 76(%sp),%a0
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L1774
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 2(%a0,%d0.l),30(%sp)
	jne .L1809
	clr.w %d0
	move.b 25(%a5),%d0
	or.w #512,%d0
	move.w #2,(%a5)
	jra .L1761
.L1806:
	moveq #0,%d0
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
	jeq .L1787
	move.l 64(%sp),%d3
	move.l 62(%a5),%d6
.L1788:
	add.l %d3,%d6
	move.l %d6,62(%a5)
	tst.b %d2
	jne .L1790
.L1784:
	move.w #-256,%d0
.L1810:
	movem.l (%sp)+,#24700
	lea (40,%sp),%sp
	rts
.L1785:
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	pea (%a1,%d0.l)
	jsr memcpy
	move.l %d4,38(%a5)
	lea (12,%sp),%sp
	add.l %d3,%d6
	move.l %d6,62(%a5)
	tst.b %d2
	jeq .L1784
	jra .L1790
.L1808:
	move.l 76(%sp),%a0
	move.b (%a0),%d0
	jra .L1772
.L1790:
	move.w #-255,%d0
	move.w #2,(%a5)
	jra .L1761
.L1809:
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
	jlt .L1781
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 58(%sp),%d2
	move.l 50(%sp),%d3
	jsr -42(%a6)
	cmp.l 50(%sp),%d0
	jne .L1781
.L1773:
	move.l %d6,%d2
	add.l #512,%d2
	sub.l 34(%sp),%d2
	ext.l %d4
	add.l %d4,%d4
	add.l %d4,%d4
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
	jra .L1810
.L1781:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 54(%sp),%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1779
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 58(%sp),%d2
	move.l 50(%sp),%d3
	jsr -42(%a6)
	cmp.l 50(%sp),%d0
	jeq .L1773
.L1779:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 54(%sp),%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1787
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l 30(%sp),%d1
	move.l 58(%sp),%d2
	move.l 50(%sp),%d3
	jsr -42(%a6)
	cmp.l %d3,%d0
	jeq .L1773
	move.w #768,%d0
	jra .L1777
.L1774:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1771:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1767:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs6XXWrYARBkb_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs6XXWrYARBkb_10amiga_game
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	move.l %a0,%a2
.L1812:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),%a0
	pea 6(%a0)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs6XXWrYARBkb_10amiga_game
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jeq .L1822
	move.b %d0,7(%sp)
.L1816:
	move.l 12(%sp),%a0
	clr.w (%a0)
.L1814:
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1822:
	move.l 12(%sp),%a0
	and.w (%a0),%d0
	jeq .L1818
	move.l 12(%sp),%a0
	move.l 2(%a0),%d0
	moveq #62,%d1
	cmp.l %d0,%d1
	jcs .L1817
	add.l %d0,%a0
	move.b #1,403(%a0)
	st %d1
	move.l 12(%sp),%a0
	clr.w (%a0)
	jra .L1814
.L1818:
	st %d1
	move.b %d1,(%a2)
	move.b 7(%sp),1(%a2)
	move.l %a2,%d0
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L1817:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_9_llvm_7888348155677097914
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914
	.section	.text.f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game, @function
f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game:
	movem.l #14338,-(%sp)
	move.l 20(%sp),%a0
.L1824:
	cmp.l #511,28(%sp)
	jls .L1825
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L1826
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 2(%a0,%d0.l),%d4
	jne .L1838
	move.l #65791,%d0
	moveq #1,%d1
.L1827:
	move.w %d1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+6
.L1823:
	movem.l (%sp)+,#16412
	rts
.L1838:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d4,%d1
	move.l #1024,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L1830
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a1
	move.l (%a1),%a6
	move.l %d4,%d1
	move.l 24(%sp),%d2
	move.l #512,%d3
	jsr -42(%a6)
	cmp.l %d0,%d3
	jeq .L1839
.L1830:
	move.l #66559,%d0
	moveq #3,%d1
	move.w %d1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+6
	jra .L1823
.L1839:
	move.w #0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+6
	move.w 34(%sp),%a0
	move.l 24(%sp),%a1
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
	cmp.l #1195462228,%d0
	jeq .L1840
.L1832:
	move.w #-1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+8
	move.w #-1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+10
	move.w %a0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+12
	moveq #0,%d0
.L1833:
	movem.l (%sp)+,#16412
	rts
.L1840:
	move.l 24(%sp),%a1
	moveq #0,%d0
	move.b 4(%a1),%d0
	lsl.l #8,%d0
	or.b 5(%a1),%d0
	cmp.w #3,%d0
	jne .L1832
	move.b 7(%a1),%d2
	moveq #0,%d1
	move.b %d2,%d1
	lsl.l #8,%d1
	or.b 8(%a1),%d1
	ror.w #8,%d1
	moveq #0,%d0
	move.b 12(%a1),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d3
	move.b 13(%a1),%d3
	swap %d3
	clr.w %d3
	or.l %d0,%d3
	moveq #0,%d0
	move.b 14(%a1),%d0
	lsl.l #8,%d0
	or.l %d3,%d0
	or.b 15(%a1),%d0
	move.w %d1,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+8
	move.w %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+10
	move.w 34(%sp),g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+12
	cmp.l 32(%sp),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	lsl.l #8,%d0
	or.b %d2,%d0
	movem.l (%sp)+,#16412
	rts
.L1826:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1825:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_7_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game, .-f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game
	.section	.text.f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game, @function
f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game:
	lea (-12,%sp),%sp
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 28(%sp),%a2
.L1842:
	moveq #3,%d0
	cmp.l 32(%sp),%d0
	jcc .L1843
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
	jeq .L1857
.L1852:
	move.l 24(%sp),%a0
	clr.l 4(%a0)
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	lea (12,%sp),%sp
	rts
.L1847:
.L1857:
	move.l 32(%sp),%d0
	subq.l #4,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L1858
.L1845:
	moveq #0,%d0
	move.b 4(%a2),%d0
	lsl.l #8,%d0
	or.b 5(%a2),%d0
	cmp.w #3,%d0
	jne .L1852
	moveq #11,%d0
	cmp.l 32(%sp),%d0
	jcc .L1859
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
	jne .L1852
	moveq #0,%d0
	move.b 6(%a2),%d0
	lsl.l #8,%d0
	or.b 7(%a2),%d0
	move.l %d0,12(%sp)
	move.w #32,%a0
	add.l %d0,%a0
	cmp.l 32(%sp),%a0
	jhi .L1852
	tst.l 12(%sp)
	jeq .L1853
	lea (32,%a2),%a1
	move.l %a1,8(%sp)
	move.l 12(%sp),%d2
	add.l %a1,%d2
	move.l %d2,16(%sp)
	move.l #-2128831035,%d0
.L1851:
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
	jne .L1851
.L1850:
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
	jne .L1852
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
.L1853:
	move.l #-2128831035,%d0
	jra .L1850
.L1859:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L1843:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_32
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L1858:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game, .-f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
.L1861:
	move.w 18(%sp),%d1
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jeq .L1863
.L1866:
	clr.b %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1872:
	muls.w #110,%d1
	move.l 12(%sp),%a0
	add.l %d1,%a0
	cmp.b #7,905(%a0)
	jne .L1866
.L1863:
	add.l 12(%sp),%d1
	move.l %d1,%a0
	move.l 900(%a0),%a1
	cmp.l 20(%sp),%a1
	jeq .L1867
	cmp.w #0,%a1
	sne %d2
	neg.b %d2
	move.l 12(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1864:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b %d2,%d0
	jne .L1872
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d3
	cmp.l %d1,%d3
	jne .L1864
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L1867:
	moveq #1,%d0
.L1862:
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
.L1874:
	move.w %d4,%d0
	muls.w #110,%d0
	move.l 28(%sp),%a0
	add.l %d0,%a0
	move.l 896(%a0),20(%sp)
	move.l 28(%sp),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a3
.L1875:
	cmp.l %d2,%d4
	jeq .L1878
	tst.l (%a2)
	jne .L1886
.L1878:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1875
.L1887:
	clr.b %d3
.L1877:
.L1873:
	move.b %d3,%d0
	movem.l (%sp)+,#3100
	addq.l #4,%sp
	rts
.L1886:
	pea -96(%a2)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d3
	jeq .L1878
	move.l 20(%sp),-(%sp)
	move.l %d2,-(%sp)
	move.l 36(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L1873
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1875
	jra .L1887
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
.L1889:
	move.w %d4,%d0
	muls.w #110,%d0
	lea (%a3,%d0.l),%a0
	move.l 896(%a0),%d5
	move.b 2250(%a3),%d0
	cmp.b #8,%d0
	jhi .L1890
	tst.b %d0
	jeq .L1891
	lea (672,%a3),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1893:
	cmp.b 12(%a0),%d3
	jeq .L1894
.L1895:
	lea (16,%a0),%a0
	cmp.l %d0,%a0
	jne .L1893
.L1891:
	move.b 2245(%a3),35(%sp)
	lea (896,%a3),%a2
	moveq #0,%d2
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves,%a4
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a5
.L1897:
	cmp.l %d2,%d4
	jeq .L1899
	tst.l (%a2)
	jeq .L1899
	cmp.b #1,12(%a2)
	jeq .L1900
	pea -96(%a2)
	jsr (%a5)
	addq.l #4,%sp
	tst.b %d0
	jeq .L1899
.L1900:
	move.l %d5,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a4)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L1899
	cmp.b 35(%sp),%d3
	jeq .L1920
.L1901:
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready
	addq.l #8,%sp
	tst.b %d0
	jne .L1888
.L1899:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1897
	clr.b %d0
.L1888:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1894:
	cmp.l 4(%a0),%d5
	jeq .L1895
	moveq #1,%d0
.L1896:
.L1921:
	movem.l (%sp)+,#15420
	addq.l #4,%sp
	rts
.L1920:
	move.b 9(%a2),%d0
	cmp.b #1,%d0
	jeq .L1901
	cmp.b #7,%d0
	jeq .L1901
	moveq #1,%d0
	jra .L1921
.L1890:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5ready:
	subq.l #8,%sp
	move.l %a2,-(%sp)
.L1923:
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
	move.w .L1926(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&10
.L1926:
	.word .L1954-.L1926
	.word .L1934-.L1926
	.word .L1933-.L1926
	.word .L1932-.L1926
	.word .L1931-.L1926
	.word .L1930-.L1926
	.word .L1952-.L1926
	.word .L1928-.L1926
	.word .L1927-.L1926
	.word .L1925-.L1926
.L1946:
	move.l 8(%sp),%a2
	move.l 100(%a2),%a1
.L1928:
	cmp.w #0,%a1
	sne %d0
	neg.b %d0
	move.b %d0,8(%sp)
	move.l 16(%sp),%a0
	lea (896,%a0),%a0
	moveq #0,%d1
.L1942:
	cmp.l (%a0),%a1
	seq %d0
	neg.b %d0
	and.b 8(%sp),%d0
	move.b %d0,7(%sp)
	jne .L1968
	addq.l #1,%d1
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L1942
.L1954:
	moveq #1,%d0
.L1935:
.L1922:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1952:
	clr.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1927:
	move.l 20(%sp),-(%sp)
	move.l 20(%sp),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	eor.b #1,%d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1930:
	move.l 16(%sp),%a2
	move.w 2240(%a2),%d1
	cmp.w 2238(%a2),%d1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1925:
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
.L1934:
	cmp.w #0,%a1
	seq %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1933:
	move.l 16(%sp),%a2
	move.b 2250(%a2),%d0
	cmp.b #8,%d0
	jhi .L1969
	tst.b %d0
	jeq .L1954
	move.l 16(%sp),%a0
	lea (672,%a0),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	add.l %a0,%d0
.L1941:
	cmp.l (%a0),%a1
	jeq .L1952
	lea (16,%a0),%a0
	cmp.l %a0,%d0
	jne .L1941
	moveq #1,%d0
	jra .L1922
.L1932:
	move.l 8(%sp),%a0
	cmp.w #2,(%a0)
	jeq .L1954
	move.l 8(%sp),%a0
	cmp.l 20(%a0),%a1
	sne %d0
	neg.b %d0
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1931:
	move.l 8(%sp),%a2
	cmp.b #2,59(%a2)
	jeq .L1954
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
.L1968:
	muls.w #110,%d1
	add.l #800,%d1
	add.l 16(%sp),%d1
	move.l %d1,8(%sp)
	move.l %d1,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L1970
	move.l 8(%sp),%a2
	move.b 105(%a2),%d1
	cmp.b #7,%d1
	jeq .L1946
	jhi .L1947
	cmp.b #2,%d1
	jeq .L1922
.L1944:
	move.b 7(%sp),%d0
.L1971:
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1947:
	subq.b #8,%d1
	cmp.b #1,%d1
	jhi .L1944
	move.l (%sp)+,%a2
	addq.l #8,%sp
	rts
.L1970:
	clr.b 7(%sp)
	move.b 7(%sp),%d0
	jra .L1971
.L1969:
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
.L1973:
	lea (800,%a5),%a3
	move.w 30(%sp),%d0
	muls.w #110,%d0
	move.l 96(%a3,%d0.l),%d1
	lea (896,%a5),%a2
	move.l %a2,%a0
	moveq #0,%d2
.L1974:
	move.l (%a0),%d0
	jeq .L1975
	cmp.l %d1,%d0
	jeq .L1975
	cmp.b #1,12(%a0)
	jeq .L1995
.L1975:
	addq.l #1,%d2
	lea (110,%a0),%a0
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L1974
.L1985:
	moveq #0,%d2
.L1976:
	move.b 2245(%a5),%d0
	cmp.b #7,%d0
	jhi .L1979
	and.l #255,%d0
	muls.w #74,%d0
	lea 16(%a5,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L1987
	move.l 24(%a0),%d0
	cmp.l %d2,%d0
	jeq .L1980
	tst.l %d0
	jeq .L1980
.L1987:
	lea (18,%sp),%a0
.L1980:
	move.w #2,(%a0)
	movem.l (%sp)+,#11268
	addq.l #4,%sp
	rts
.L1995:
	move.l %d1,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6serves
	lea (12,%sp),%sp
	tst.b %d0
	jne .L1985
	muls.w #110,%d2
	move.l 96(%a3,%d2.l),%d2
	jeq .L1976
	sub.l %a3,%a3
.L1978:
	cmp.l 28(%sp),%a3
	jeq .L1982
	cmp.l (%a2),%d2
	jeq .L1983
.L1982:
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L1978
	jra .L1976
.L1983:
	move.l %a3,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	addq.l #1,%a3
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %a3,%d0
	jne .L1978
	jra .L1976
.L1979:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_32
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game11kill_action
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item:
	move.l 4(%sp),%a0
	move.l 8(%sp),%a1
.L1997:
	moveq #23,%d0
	cmp.l %a1,%d0
	jcc .L2003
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
	jhi .L2000
	sub.l %d0,%a1
	moveq #3,%d1
	cmp.l %a1,%d1
	jcc .L2000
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
.L2003:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2000:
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
.L2005:
	moveq #17,%d0
	cmp.l 16(%sp),%d0
	jcc .L2011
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
	jhi .L2008
	move.l 16(%sp),%d2
	sub.l %d0,%d2
	moveq #5,%d1
	cmp.l %d2,%d1
	jcc .L2008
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
.L2011:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2008:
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
.L2013:
	moveq #1,%d0
	cmp.l %d4,%d0
	jcc .L2014
	move.b 1(%a5),%d3
	jne .L2024
	clr.b %d0
.L2015:
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2024:
	moveq #0,%d6
	move.b %d3,%d6
	moveq #0,%d2
	moveq #34,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a2
.L2017:
	move.b %d2,%d3
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a2)
	lea (16,%sp),%sp
	cmp.w #-1,36(%sp)
	jne .L2019
	addq.l #1,%d2
	cmp.l %d2,%d6
	jne .L2017
	addq.b #1,%d3
	clr.b %d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2019:
	moveq #1,%d0
	move.b %d0,(%a3)
	move.b %d3,1(%a3)
	move.l %a3,%d0
	movem.l (%sp)+,#11388
	addq.l #8,%sp
	rts
.L2014:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining:
	link.w %a5,#-12
	movem.l #12320,-(%sp)
	move.l %a0,%a2
.L2026:
	move.l 8(%a5),%a0
	move.b 500(%a0),%d2
	and.b #1,%d2
	jeq .L2027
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
	jeq .L2034
	move.b -8(%a5),%d0
.L2030:
	or.b %d2,%d0
	move.b %d0,(%a2)
	move.b %d3,1(%a2)
	move.l %a2,%d0
	movem.l -24(%a5),#1036
	unlk %a5
	rts
.L2027:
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
.L2034:
	move.b -7(%a5),%d3
	move.b -8(%a5),%d0
	jra .L2030
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up:
	movem.l #15872,-(%sp)
	move.l 28(%sp),%a1
	move.b 39(%sp),%d4
	move.w 42(%sp),%d5
.L2036:
	moveq #0,%d0
	move.w 34(%sp),%d0
	cmp.l %d0,%a1
	jcs .L2037
	move.l 24(%sp),%a0
	add.l %d0,%a0
	move.l %a1,%d1
	sub.l %d0,%d1
.L2038:
	cmp.l %d0,%a1
	jeq .L2049
	move.b (%a0),%d2
	cmp.b #-1,%d2
	jeq .L2050
	moveq #3,%d3
	cmp.l %d1,%d3
	jcc .L2043
	move.l %d1,%d3
	subq.l #4,%d3
	moveq #1,%d6
	cmp.l %d3,%d6
	jcc .L2043
	cmp.b %d2,%d4
	jeq .L2051
.L2044:
	addq.l #6,%d0
	addq.l #6,%a0
	subq.l #6,%d1
	cmp.l %a1,%d0
	jls .L2038
.L2037:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_5
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2051:
	moveq #0,%d2
	move.b 2(%a0),%d2
	lsl.l #8,%d2
	or.b 3(%a0),%d2
	cmp.w %d5,%d2
	jne .L2044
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
.L2050:
	clr.w %d0
	clr.w %d1
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	movem.l (%sp)+,#124
	rts
.L2043:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2049:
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
.L2053:
	moveq #31,%d1
	cmp.l %d0,%d1
	jcc .L2059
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
	jhi .L2056
	sub.l %d1,%d0
	moveq #1,%d2
	cmp.l %d0,%d2
	jcc .L2056
	moveq #0,%d0
	move.b (%a0,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a0,%d1.l),%d0
	move.l (%sp)+,%d2
	rts
.L2059:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2056:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6script
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word:
	move.l 4(%sp),%a0
.L2061:
	move.l 8(%a0),%d0
	move.l %d0,%d1
	addq.l #2,%d1
	move.l %d1,8(%a0)
	move.l (%a0),%a1
	move.l 4(%a0),%a0
	cmp.l %d0,%a0
	jls .L2062
	subq.l #1,%d1
	cmp.l %a0,%d1
	jcc .L2062
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	rts
.L2062:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L2067:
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
	jhi .L2068
	not.w %d2
	moveq #15,%d1
	asr.w %d1,%d2
	add.w #-32768,%d2
.L2069:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2070
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	move.w %d0,%d1
	add.w #-32768,%d1
.L2071:
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2070:
	move.w %d0,%d1
	lsl.w #4,%d1
	move.l %d2,%d0
	swap %d0
	clr.w %d0
	move.w %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L2068:
	lsl.w #4,%d2
	jra .L2069
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots, .-f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell:
	subq.l #4,%sp
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.w 18(%sp),6(%sp)
.L2075:
	move.b 2341(%a0),%d0
	move.b 2340(%a0),%d1
	cmp.b #32,%d0
	jeq .L2083
	move.b %d0,%d2
	addq.b #1,%d2
.L2079:
	add.b %d1,%d0
	and.l #31,%d0
	add.l %d0,%d0
	lea (%a0,%d0.l),%a1
	move.w 6(%sp),2260(%a1)
	move.b %d2,2341(%a0)
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L2083:
	cmp.b #31,%d1
	jhi .L2084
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
.L2084:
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
.L2086:
	moveq #27,%d0
	cmp.l %d1,%d0
	jcc .L2092
	moveq #0,%d0
	move.b 26(%a0),%d0
	lsl.l #8,%d0
	or.b 27(%a0),%d0
	moveq #0,%d2
	move.b 59(%sp),%d2
	mulu.w #26,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2089
	sub.l %d0,%d1
	moveq #25,%d2
	cmp.l %d1,%d2
	jcc .L2089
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
.L2092:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2089:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	.section	.text.f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk, @function
f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4talk:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
.L2094:
	moveq #29,%d0
	cmp.l 12(%sp),%d0
	jcc .L2100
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
	jhi .L2097
	move.l 12(%sp),%a1
	sub.l %d1,%a1
	moveq #5,%d2
	cmp.l %a1,%d2
	jcc .L2097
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
.L2100:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2097:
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
.L2102:
	cmp.b #7,%d0
	jhi .L2103
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a0,%d0.l),%d0
	cmp.b #-1,%d0
	jeq .L2101
	move.b 108(%a1),%d1
	cmp.b 2246(%a0),%d0
	jeq .L2101
	cmp.b #3,%d1
	jeq .L2110
.L2105:
.L2101:
	moveq #1,%d0
	rts
.L2110:
	move.l %a1,4(%sp)
	jra f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
.L2103:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_42
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
.L2112:
	move.b 2250(%a2),%d4
	moveq #0,%d2
	move.b %d4,%d2
	jeq .L2113
	lea (676,%a2),%a3
	moveq #1,%d3
	move.l %a2,%d5
	add.l #896,%d5
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game5heard,%a4
.L2116:
	move.l (%a3),%d1
	sne %d6
	neg.b %d6
	move.l %d5,%a0
	moveq #0,%d0
.L2117:
	cmp.l (%a0),%d1
	jne .L2129
	tst.b %d6
	jne .L2153
.L2129:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d7
	cmp.l %d0,%d7
	jne .L2117
.L2130:
	cmp.l %d2,%d3
	jeq .L2113
.L2150:
.L2115:
	addq.l #1,%d3
	lea (16,%a3),%a3
	moveq #9,%d0
	cmp.l %d3,%d0
	jne .L2116
	pea g_anon_36683225439e53b7ed2c8edfda26a160_22
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2153:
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
	jne .L2150
.L2113:
	moveq #3,%d5
	cmp.l 2328(%a2),%d5
	jcc .L2118
	move.l 2324(%a2),%a0
	move.b 3(%a0),%d3
	jeq .L2111
	and.l #255,%d3
	lea (672,%a2),%a1
	lsl.l #4,%d2
	add.l %a1,%d2
	lea (16,%a2),%a2
	moveq #0,%d0
.L2121:
	tst.b %d4
	jne .L2154
	clr.b %d1
.L2122:
	moveq #8,%d7
	cmp.l %d0,%d7
	jeq .L2155
	cmp.w #2,(%a2)
	jeq .L2156
	moveq #1,%d1
.L2127:
	cmp.b 72(%a2),%d1
	jeq .L2128
	move.b %d1,72(%a2)
	clr.w 64(%a2)
	clr.l 66(%a2)
.L2128:
	addq.l #1,%d0
	lea (74,%a2),%a2
	cmp.l %d3,%d0
	jne .L2121
.L2111:
	movem.l (%sp)+,#7420
	rts
.L2154:
	move.l %a1,%a0
.L2123:
	btst #0,14(%a0)
	jeq .L2125
	moveq #0,%d1
	move.b 12(%a0),%d1
	cmp.l %d1,%d0
	jeq .L2157
.L2125:
	lea (16,%a0),%a0
	cmp.l %d2,%a0
	jne .L2123
	clr.b %d1
	jra .L2122
.L2156:
	cmp.b #2,59(%a2)
	jeq .L2127
	move.b 58(%a2),%d1
	jra .L2127
.L2157:
	moveq #2,%d1
	jra .L2122
.L2155:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2118:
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
.L2159:
	cmp.l %d1,%a0
	jls .L2160
	move.l %d1,%d2
	addq.l #1,%d2
	cmp.l %a0,%d2
	jcc .L2160
	move.b (%a1,%d1.l),%d0
	move.b (%a1,%d2.l),%d2
	move.l %d1,%d3
	addq.l #2,%d3
	cmp.l %a0,%d3
	jcc .L2160
	addq.l #3,%d1
	cmp.l %a0,%d1
	jcc .L2160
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
.L2160:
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
.L2165:
	move.l 84(%sp),%a0
	move.b 32(%a0),75(%sp)
	move.l 4(%a0),%a6
	jne .L2166
	cmp.w #0,%a6
	jeq .L2194
	move.l 84(%sp),%a0
	move.l (%a0),%a5
.L2178:
	move.l 84(%sp),%a0
	move.l 28(%a0),%d5
	jne .L2180
.L2183:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2179:
.L2166:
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
.L2169:
	move.b 74(%sp),%d4
	addq.b #1,74(%sp)
	cmp.l %a0,%a6
	jls .L2170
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
	jne .L2195
.L2171:
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2169
.L2196:
.L2177:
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
	jeq .L2178
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2195:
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
.L2173:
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
	jeq .L2174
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
	jle .L2175
	cmp.l 46(%sp),%d0
	sgt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
.L2174:
	addq.l #4,%d6
	cmp.l 54(%sp),%d5
	jne .L2173
	move.l %d7,%a2
	move.l 58(%sp),%a0
	add.l 50(%sp),%a0
	move.b 75(%sp),%d2
	cmp.b 74(%sp),%d2
	jne .L2169
	jra .L2196
.L2175:
	cmp.l 46(%sp),%d0
	slt %d0
	neg.b %d0
	and.l #255,%d0
	move.l 62(%sp),%d1
	lsl.l %d1,%d0
	eor.l %d0,%d7
	jra .L2174
.L2180:
	move.l 84(%sp),%a1
	move.l 24(%a1),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4spot_llvm_11849516039640794689,%a3
	lea f__RNvNtCslauh3eQPaR0_9adv_rules4walk4near,%a4
	move.w 76(%sp),%d6
	move.w 78(%sp),%d7
.L2181:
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
	jne .L2197
.L2182:
	addq.l #1,%d2
	addq.l #8,%a2
	cmp.l %d5,%d2
	jeq .L2183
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
	jeq .L2182
.L2197:
	cmp.l %d2,%d5
	shi %d0
	neg.b %d0
	movem.l (%sp)+,#31996
	lea (36,%sp),%sp
	rts
.L2170:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2194:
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
.L2199:
	move.l 28(%a0),46(%sp)
	jeq .L2208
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
.L2201:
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
	jeq .L2202
	cmp.l 68(%sp),%d5
	jeq .L2223
	jls .L2207
.L2202:
	tst.w 44(%sp)
	jeq .L2211
	cmp.l 50(%sp),%d5
	jeq .L2224
	jcc .L2207
.L2211:
	move.l %d5,50(%sp)
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
.L2205:
.L2207:
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2201
.L2225:
	move.l 88(%sp),%a2
	move.l 50(%sp),2(%a2)
	move.l 72(%sp),6(%a2)
	move.w 78(%sp),10(%a2)
	move.w 76(%sp),12(%a2)
.L2200:
	move.l 88(%sp),%a2
	move.w 44(%sp),(%a2)
	movem.l (%sp)+,#31996
	lea (40,%sp),%sp
	rts
.L2223:
	cmp.l 80(%sp),%d6
	jhi .L2202
	addq.l #1,%d6
	addq.l #8,%a3
	cmp.l 46(%sp),%d6
	jne .L2201
	jra .L2225
.L2224:
	cmp.l 72(%sp),%d6
	jcc .L2207
	move.l %d6,72(%sp)
	move.w %d4,78(%sp)
	move.w %d2,76(%sp)
	move.w #1,44(%sp)
	jra .L2207
.L2208:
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
.L2227:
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
	jlt .L2295
	move.l 54(%sp),%d1
.L2228:
	tst.l 66(%sp)
	jlt .L2296
	move.l 66(%sp),%d0
.L2229:
	move.l %d1,58(%sp)
	cmp.l %d1,%d0
	jls .L2230
	move.l %d0,58(%sp)
.L2230:
	moveq #3,%d1
	cmp.l 58(%sp),%d1
	jcs .L2231
.L2258:
	moveq #1,%d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2231:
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
	jeq .L2272
	move.w %d3,%d0
	cmp.w %d3,%d5
	jge .L2234
	move.w %d5,%d0
.L2234:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,50(%sp)
	cmp.w %d3,%d5
	jle .L2235
	move.w %d5,%d3
.L2235:
	move.w %d3,%a0
	addq.l #3,%a0
	move.l %a0,88(%sp)
	move.w %d2,%d0
	cmp.w %d2,%d4
	jge .L2236
	move.w %d4,%d0
.L2236:
	move.w %d0,%a0
	subq.l #3,%a0
	move.l %a0,96(%sp)
	cmp.w %d2,%d4
	jle .L2237
	move.w %d4,%d2
.L2237:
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
.L2238:
	addq.b #1,86(%sp)
	cmp.l %a0,%a2
	jls .L2239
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
	jne .L2297
.L2240:
	move.l 62(%sp),%a0
	add.l 46(%sp),%a0
	move.b 87(%sp),%d0
	cmp.b 86(%sp),%d0
	jne .L2238
	moveq #32,%d1
	cmp.l 92(%sp),%d1
	jcs .L2263
	moveq #1,%d0
	cmp.l 92(%sp),%d0
	jcc .L2258
.L2233:
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
.L2259:
	addq.l #1,%d1
	move.l (%a1),%d2
	lea (-4,%a1),%a0
	addq.l #4,%a1
.L2260:
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jge .L2266
.L2232:
.L2264:
	move.l %d2,(%a0)
	move.l %d0,4(%a0)
	cmp.l %a4,%a0
	jeq .L2266
	subq.l #4,%a0
	move.l (%a0),%d0
	cmp.l %d0,%d2
	jlt .L2264
.L2266:
	cmp.l %d3,%d1
	jne .L2259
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
.L2261:
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jgt .L2298
.L2262:
	addq.l #4,%a2
	cmp.l %d4,%a2
	jeq .L2258
	move.l %d3,%d2
	move.l (%a2),%d3
	move.l %d5,-(%sp)
	move.l %d3,%d0
	sub.l %d2,%d0
	move.l %d0,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	cmp.l #65536,%d0
	jle .L2262
	jra .L2298
.L2296:
	move.l 74(%sp),%d0
	sub.l %a0,%d0
	jra .L2229
.L2295:
	move.l 70(%sp),%d1
	sub.l %a1,%d1
	jra .L2228
.L2272:
	moveq #2,%d0
	move.l %d0,92(%sp)
	lea (136,%sp),%a2
	move.l %a2,%a1
	moveq #1,%d1
	move.l 92(%sp),%d3
	jra .L2259
.L2297:
	move.w %d0,%d5
	clr.w %d0
	swap %d0
	move.l %d0,%a6
	move.l 62(%sp),%d6
	moveq #0,%d2
.L2242:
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
	jle .L2244
	move.w %d3,%d0
.L2244:
	move.w %d0,%a0
	cmp.l 50(%sp),%a0
	jlt .L2243
	move.w %d1,%d0
	cmp.w %d1,%d3
	jge .L2245
	move.w %d3,%d0
.L2245:
	move.w %d0,%a0
	cmp.l 88(%sp),%a0
	jgt .L2243
	move.w %d5,%d0
	cmp.w %d5,%d4
	jle .L2246
	move.w %d4,%d0
.L2246:
	move.w %d0,%a0
	cmp.l 96(%sp),%a0
	jlt .L2243
	move.w %d5,%d0
	cmp.w %d5,%d4
	jge .L2247
	move.w %d4,%d0
.L2247:
	move.w %d0,%a0
	cmp.l 124(%sp),%a0
	jgt .L2243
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
	jeq .L2248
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
	jlt .L2299
	move.l 112(%sp),%d1
	sub.l %d0,%d1
	move.l %d1,108(%sp)
	jmi .L2248
	cmp.l 128(%sp),%d1
	jgt .L2248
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
.L2267:
	tst.l %d1
	jlt .L2248
	cmp.l 128(%sp),%d1
	jhi .L2248
	cmp.l #65535,128(%sp)
	jhi .L2300
.L2254:
	moveq #31,%d0
	cmp.l 92(%sp),%d0
	jcs .L2256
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
.L2256:
	addq.l #1,92(%sp)
.L2248:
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
	jne .L2301
.L2243:
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2242
	jra .L2240
.L2301:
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
	jcs .L2253
	move.w 94(%sp),%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (132,%sp),%a0
	move.l %d0,(%a0,%d1.l)
.L2253:
	addq.l #1,92(%sp)
	addq.l #4,%d6
	cmp.l %d7,%d2
	jne .L2242
	jra .L2240
.L2298:
	add.l %d3,%d2
	move.l %d2,%d2
	jpl .L2302
	addq.l #1,%d2
.L2302:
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
	jne .L2262
.L2263:
	clr.b %d0
	movem.l (%sp)+,#31996
	lea (216,%sp),%sp
	rts
.L2299:
	sub.l 112(%sp),%d0
	move.l %d0,108(%sp)
	move.l 120(%sp),%d0
	sub.l 116(%sp),%d0
	move.l %d0,128(%sp)
	tst.l 108(%sp)
	jlt .L2248
	cmp.l 108(%sp),%d0
	jlt .L2248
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
	jra .L2267
.L2300:
	move.l 128(%sp),%d0
	move.l 108(%sp),%d1
.L2255:
	lsr.l #1,%d1
	move.l %d0,%a0
	lsr.l #1,%d0
	cmp.l #131071,%a0
	jhi .L2255
	move.l %d0,128(%sp)
	move.l %d1,108(%sp)
	jra .L2254
.L2239:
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
.L2304:
	move.l (%a2),(%a3)
	move.w 4(%a2),4(%a3)
	clr.w (%a2)
	move.w (%a3),%d0
	btst #0,%d0
	jne .L2303
	move.b 18(%a2),%d0
	cmp.b #-1,%d0
	jeq .L2318
	move.b 19(%a2),15(%sp)
	moveq #0,%d1
	move.b %d0,%d1
	move.l %d1,10(%sp)
	cmp.b 15(%sp),%d0
	jne .L2319
	st %d0
.L2309:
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
.L2311:
.L2305:
.L2303:
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2318:
	move.w 6(%a2),%d0
	move.l 8(%a2),%d1
	clr.w 6(%a2)
	btst #0,%d0
	jeq .L2320
	move.w #1,(%a3)
	move.l %d1,2(%a3)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2319:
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
	jcc .L2312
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
	jra .L2303
.L2320:
	move.l 12(%a2),(%a3)
	move.w 16(%a2),4(%a3)
	clr.w 12(%a2)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	addq.l #8,%sp
	rts
.L2312:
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
.L2322:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2329
	move.b (%a2),%d3
	add.b 1(%a2),%d3
	move.l %d2,%d0
	subq.l #2,%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L2329
	tst.b %d3
	jeq .L2328
	clr.b %d1
	move.w #4,%a1
.L2326:
	cmp.l %a1,%d2
	jls .L2327
	addq.b #1,%d1
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea 2(%a1,%a0.l),%a1
	cmp.b %d3,%d1
	jne .L2326
.L2325:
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
.L2328:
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
.L2329:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_19_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2327:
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
.L2333:
	moveq #21,%d0
	cmp.l %d1,%d0
	jcc .L2339
	moveq #0,%d0
	move.b 20(%a0),%d0
	lsl.l #8,%d0
	or.b 21(%a0),%d0
	moveq #0,%d2
	move.b 39(%sp),%d2
	lsl.l #4,%d2
	add.l %d2,%d0
	cmp.l %d1,%d0
	jhi .L2336
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L2336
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
.L2339:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2336:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor, .-f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7answers:
	link.w %a5,#-44
.L2341:
	moveq #0,%d0
	move.b 18(%a5),%d0
	moveq #0,%d1
	move.b 19(%a5),%d1
	tst.b %d0
	jeq .L2342
	cmp.b #2,%d0
	jeq .L2343
	move.l %d1,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4item
	lea (12,%sp),%sp
	st %d1
.L2345:
	and.l #255,%d1
	lsl.l #8,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	unlk %a5
	rts
.L2343:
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
.L2342:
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
.L2350:
	moveq #29,%d0
	cmp.l %a1,%d0
	jcc .L2358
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
	jhi .L2353
	move.l %a1,%d1
	sub.l %d0,%d1
	moveq #5,%d2
	cmp.l %d1,%d2
	jcc .L2353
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
	jhi .L2355
	sub.l %d0,%a1
	moveq #7,%d1
	cmp.l %a1,%d1
	jcc .L2355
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
.L2358:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2355:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2353:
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
.L2360:
	moveq #25,%d0
	cmp.l %d2,%d0
	jcc .L2366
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
	jhi .L2363
	sub.l %d0,%d2
	moveq #13,%d1
	cmp.l %d2,%d1
	jcc .L2363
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
.L2366:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2363:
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
.L2368:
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
	jcc .L2369
	move.l 8(%a5),%a0
	move.b (%a0,%d0.l),%d4
	jeq .L2387
	and.l #255,%d4
	addq.l #1,%d0
	move.l %d2,%a0
	sub.l %d0,%a0
	move.l 8(%a5),%a1
	add.l %d0,%a1
	moveq #0,%d1
	clr.l -18(%a5)
	move.w %a2,%a2
.L2374:
	cmp.l %a0,%d1
	jcc .L2373
	moveq #1,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2373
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
	jcc .L2373
	moveq #3,%d0
	or.l %d1,%d0
	cmp.l %a0,%d0
	jcc .L2373
	cmp.l %d2,%a2
	jle .L2376
	addq.l #1,-18(%a5)
	addq.l #4,%d1
	cmp.l -18(%a5),%d4
	jne .L2374
	add.l %d4,%d4
	move.l %d4,%a2
	lea -2(%a2,%d4.l),%a2
	move.l %a2,%d0
	cmp.l %a0,%a2
	jcc .L2373
	moveq #1,%d1
	or.l %d0,%d1
	cmp.l %a0,%d1
	jcc .L2373
	move.b (%a1,%a2.l),%d0
	and.w #255,%d0
	lsl.w #8,%d0
	move.b (%a1,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	ext.l %d0
.L2367:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2387:
	move.l #256,%d0
.L2370:
	movem.l -36(%a5),#1052
	unlk %a5
	rts
.L2376:
	move.b (%a1,%d3.l),%d3
	and.w #255,%d3
	lsl.w #8,%d3
	move.b (%a1,%d0.l),%d0
	and.w #255,%d0
	or.w %d3,%d0
	ext.l %d0
	tst.l -18(%a5)
	jeq .L2367
	move.l %d1,%d3
	subq.l #4,%d3
	cmp.l %a0,%d3
	jcc .L2373
	moveq #1,%d4
	or.l %d3,%d4
	cmp.l %a0,%d4
	jcc .L2373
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
	jcc .L2373
	moveq #1,%d4
	or.l %d1,%d4
	cmp.l %a0,%d4
	jcc .L2373
	cmp.l %d2,%d3
	jge .L2367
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
.L2373:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2369:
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
.L2389:
	cmp.b #7,%d1
	jhi .L2400
	and.l #255,%d1
	move.w %d1,%d2
	muls.w #74,%d2
	lea 16(%a0,%d2.l),%a1
	move.l %a1,-42(%a5)
	move.b 70(%a1),-38(%a5)
	move.b -38(%a5),%d2
	cmp.b 2246(%a0),%d2
	jeq .L2406
.L2400:
	clr.w -42(%a5)
.L2390:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2406:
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
	jlt .L2407
	asr.l #4,%d0
	move.l %d0,-38(%a5)
	moveq #0,%d0
	move.b -2(%a5),%d0
	move.l -26(%a5),-(%sp)
	move.l %d0,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	tst.l %d0
	jlt .L2408
.L2392:
	asr.l #4,%d0
	move.l -42(%a5),%a2
	move.w 60(%a2),%a1
	move.w -18(%a5),%a0
	move.w -34(%a5),%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L2393
	tst.w -34(%a5)
	jlt .L2401
	cmp.w #-2047,-30(%a5)
	jge .L2395
	move.l #-32768,%d1
	sub.l %a0,%d1
	move.l %d1,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	move.l #-32768,-42(%a5)
.L2396:
	move.l %d1,%a1
	add.l %d1,%a1
	cmp.l -38(%a5),%a1
	jgt .L2403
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
.L2410:
	move.l -46(%a5),%a2
	move.w -42(%a5),(%a2)
	move.l %d0,2(%a2)
	move.l %a2,%d0
	move.l -56(%a5),%d2
	move.l -52(%a5),%a2
	unlk %a5
	rts
.L2393:
	move.w -34(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-34(%a5)
.L2394:
	cmp.w #-2047,-30(%a5)
	jlt .L2402
.L2409:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
.L2397:
	move.l -42(%a5),%a2
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l -34(%a5),%d1
	sub.l %a1,%d1
	jpl .L2396
	move.l %a1,%d1
	sub.l -34(%a5),%d1
	jra .L2396
.L2408:
	moveq #15,%d2
	add.l %d2,%d0
	jra .L2392
.L2407:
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
	jge .L2392
	jra .L2408
.L2402:
	move.l #-32768,-42(%a5)
	jra .L2397
.L2401:
	move.l #-32768,-34(%a5)
	cmp.w #-2047,-30(%a5)
	jlt .L2402
	jra .L2409
.L2403:
	clr.w -42(%a5)
	move.l -38(%a5),%d1
	asr.l #4,%d1
	asr.l #4,%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	jra .L2410
.L2395:
	move.w -30(%a5),%d1
	lsl.w #4,%d1
	move.w %d1,%a2
	move.l %a2,-42(%a5)
	sub.l %a0,%a2
	move.l %a2,-30(%a5)
	move.l #32767,%d1
	sub.l %a1,%d1
	jra .L2396
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game6covers
	.section	.text.f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene,"ax",@progbits
	.align	2
	.type	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene, @function
f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene:
	link.w %a5,#-56
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
	move.l 12(%a5),%a3
.L2412:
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
.L2413:
	move.b %d6,70(%a3)
	cmp.w #608,%a2
	jeq .L2479
	move.l -40(%a5),%a0
	add.l %a2,%a0
	move.l %a0,-48(%a5)
.L2418:
	lea (74,%a2),%a2
	move.l -48(%a5),%a1
	move.b 8(%a1),%d0
	move.b %d2,%d4
	addq.b #1,%d2
	cmp.b %d3,%d0
	jne .L2456
	cmp.b #-1,%d0
	jeq .L2456
	move.w (%a1),%d5
	move.w %d5,-(%sp)
	clr.w -(%sp)
	move.l %a4,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7size_at
	lea (16,%sp),%sp
	cmp.b #3,%d6
	jls .L2482
.L2416:
.L2456:
.L2417:
	moveq #74,%d0
	add.l %d0,-48(%a5)
	cmp.w #608,%a2
	jne .L2418
.L2479:
	move.l -36(%a5),%a4
	cmp.b #-1,%d3
	jne .L2483
.L2419:
	clr.b 220(%a3)
	move.b 2248(%a4),%d1
	cmp.b #32,%d1
	jhi .L2484
	tst.b %d1
	jeq .L2430
	lea (1744,%a4),%a1
	and.l #255,%d1
	add.l %a1,%d1
	clr.b %d0
.L2428:
	addq.l #1,%a1
	cmp.b #31,%d0
	jhi .L2429
	and.l #255,%d0
	lea (%a3,%d0.l),%a0
	move.b -1(%a1),188(%a0)
	move.b 220(%a3),%d0
	addq.b #1,%d0
	move.b %d0,220(%a3)
.L2429:
	cmp.l %d1,%a1
	jne .L2428
.L2430:
	clr.b 148(%a3)
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L2485
	lea (672,%a4),%a0
	and.l #255,%d0
	lsl.l #4,%d0
	lea (%a0,%d0.l),%a1
	clr.b %d2
.L2431:
	cmp.b #2,%d2
	sls %d1
	neg.b %d1
	and.l #255,%d1
.L2432:
	cmp.l %a0,%a1
	jeq .L2486
.L2436:
	move.b 14(%a0),%d0
	and.b #1,%d0
	and.l %d1,%d0
	jne .L2487
	lea (16,%a0),%a0
	cmp.l %a0,%a1
	jne .L2436
.L2486:
	clr.b 182(%a3)
	move.l %a4,-(%sp)
	pea -22(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-21(%a5)
	jeq .L2488
	move.b 2249(%a4),%d3
	cmp.b #16,%d3
	jhi .L2489
	tst.b %d3
	jne .L2490
.L2441:
	move.b -41(%a5),184(%a3)
	move.w 2232(%a4),%d0
	btst #0,%d0
	jeq .L2455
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
.L2487:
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
	jra .L2432
.L2455:
	clr.w %d2
	clr.w %d1
	move.w %d0,(%a3)
	move.w %d2,2(%a3)
	move.w %d1,4(%a3)
	move.b 2238(%a4),221(%a3)
	movem.l -96(%a5),#23804
	unlk %a5
	rts
.L2488:
	move.b -41(%a5),%d2
	btst #0,%d2
	jeq .L2491
.L2453:
	move.b #1,-41(%a5)
	jra .L2441
.L2483:
	and.l #255,%d3
	move.l %d3,-(%sp)
	move.l %a6,-(%sp)
	move.l %d7,-(%sp)
	pea -14(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -1(%a5),%d1
	lea (16,%sp),%sp
	jeq .L2419
	moveq #0,%d0
	move.b -2(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	add.l %d0,%a1
	lea 72(%a3,%d0.l),%a0
	move.l %d0,%d1
	moveq #64,%d2
	cmp.l %d0,%d2
	jhi .L2492
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
.L2423:
	addq.l #1,%d0
	cmp.l -40(%a5),%a0
	jeq .L2493
	btst #0,(%a2,%d0.l)
	jeq .L2494
	st %d1
.L2434:
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2423
.L2498:
	move.l %d2,%a3
	jra .L2419
.L2482:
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
	jhi .L2495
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
	jra .L2413
.L2491:
	lea (896,%a4),%a2
	move.l %a4,%d2
	add.l #1776,%d2
.L2446:
	tst.l (%a2)
	jne .L2496
.L2447:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2446
.L2497:
	clr.b -41(%a5)
	jra .L2441
.L2496:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L2453
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L2446
	jra .L2497
.L2490:
	lea (2196,%a4),%a2
	moveq #0,%d5
	move.b -16(%a5),%d5
	and.l #255,%d3
	add.l %a2,%d3
	clr.b %d2
	moveq #-30,%d4
	add.l %a5,%d4
.L2444:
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
	jhi .L2445
	and.l #255,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a0
	move.w -30(%a5),150(%a0)
	move.b 182(%a3),%d2
	addq.b #1,%d2
	move.b %d2,182(%a3)
.L2445:
	cmp.l %a2,%d3
	jne .L2444
	jra .L2441
.L2494:
	move.b (%a3,%d0.l),%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.l %a1,%d0
	jcs .L2423
	jra .L2498
.L2495:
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
	jra .L2413
.L2492:
	moveq #64,%d1
	lea 72(%a3,%d1.l),%a2
	move.l %a2,-40(%a5)
	lea (607,%a4),%a2
	move.l %a4,%d2
	add.l #1679,%d2
	move.l %d2,%d1
	move.l %a3,%d2
	move.l %d1,%a3
	jra .L2423
.L2484:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2493:
	pea g_anon_a6538311fcf8287a8aeaa6ae56e662c2_20_llvm_11849516039640794689
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2489:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2485:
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
.L2500:
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2501
	cmp.w #2,%d0
	jeq .L2502
	tst.w %d0
	jne .L2503
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	cmp.b #-1,%d0
	jne .L2517
.L2503:
	clr.b %d0
.L2510:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2502:
	move.l -18(%a5),%a0
	move.b 2246(%a0),%d0
	move.w %d2,%d1
	and.w #248,%d1
	jne .L2503
	cmp.b #-1,%d0
	jeq .L2503
	and.w #7,%d2
	muls.w #74,%d2
	move.l -18(%a5),%a0
	cmp.b 86(%a0,%d2.l),%d0
	seq %d0
	neg.b %d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2501:
	moveq #0,%d0
	not.b %d0
	and.l %d2,%d0
	move.l %d0,12(%a5)
	move.l -24(%a5),%d2
	unlk %a5
	jra f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
.L2517:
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
	jhi .L2503
	move.b %d2,%d1
	sub.b %d0,%d1
	cmp.b -1(%a5),%d1
	jcc .L2503
	moveq #0,%d0
	move.w %d2,%d0
	cmp.b #63,%d2
	jhi .L2518
	add.l -18(%a5),%d0
	move.l %d0,%a0
	move.b 608(%a0),%d0
	and.b #1,%d0
	eor.b #1,%d0
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L2518:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under:
	link.w %a5,#-124
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.w 14(%a5),%a1
	move.w 18(%a5),-84(%a5)
.L2520:
	move.w 18(%a5),-116(%a5)
	move.l 8(%a5),%a2
	move.b 838(%a2),%d0
	cmp.w #183,-84(%a5)
	jle .L2521
	tst.b %d0
	jne .L2717
	move.l 8(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L2526
	tst.b %d0
	sne %d0
	neg.b %d0
	move.b %d0,-116(%a5)
.L2523:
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
	jhi .L2618
.L2719:
	tst.b %d1
	jeq .L2618
	move.l #67174399,%d0
.L2519:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2521:
	cmp.w #179,-84(%a5)
	jgt .L2615
	tst.b %d0
	jne .L2615
	move.l 8(%a5),%a2
	move.b 632(%a2),-118(%a5)
	cmp.b #16,-118(%a5)
	jhi .L2526
	tst.b -118(%a5)
	jne .L2615
	move.l 8(%a5),%a2
	btst #0,185(%a2)
	jne .L2615
	add.w 598(%a2),%a1
	move.w %a1,-96(%a5)
	move.l 554(%a2),-110(%a5)
	move.l -110(%a5),%a2
	move.b 2246(%a2),%d0
	cmp.b #-1,%d0
	jne .L2718
	move.w #-1,-100(%a5)
.L2557:
	move.l 8(%a5),%a2
	btst #0,500(%a2)
	jne .L2580
	btst #0,502(%a2)
	jeq .L2714
.L2580:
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
	jeq .L2714
	move.w -100(%a5),%d0
	lsr.w #8,%d0
	tst.b %d0
	jeq .L2582
	cmp.b #2,%d0
	jhi .L2583
.L2714:
	moveq #0,%d0
	move.w -100(%a5),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2717:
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
	jls .L2719
.L2618:
	move.w -84(%a5),%d2
	add.w #-226,%d2
	move.w %d2,-110(%a5)
	cmp.w #13,%d2
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b -118(%a5)
	jeq .L2619
	tst.b %d0
	jeq .L2619
	move.l #83951615,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2615:
	moveq #0,%d0
	not.w %d0
.L2524:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2619:
	move.w -84(%a5),%d0
	add.w #-241,%d0
	cmp.w #13,%d0
	sls %d0
	neg.b %d0
	tst.b -118(%a5)
	jeq .L2620
	tst.b %d0
	jeq .L2620
	move.l #100728831,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2620:
	tst.b -116(%a5)
	jeq .L2531
	move.w %a1,%d0
	subq.w #4,%d0
	cmp.w #291,%d0
	jhi .L2615
	move.w -84(%a5),%d0
	add.w #-187,%d0
	cmp.w #10,%d0
	jls .L2592
	move.w -84(%a5),%d0
	add.w #-198,%d0
	cmp.w #10,%d0
	jhi .L2720
	move.l #50462719,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2531:
	move.w %a1,%d2
	subq.w #2,%d2
	move.w %d2,-118(%a5)
	cmp.w #51,%d2
	jhi .L2533
	moveq #13,%d1
	cmp.w %a0,%d1
	jcs .L2721
	move.l #16842751,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2718:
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
	jls .L2617
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,%a0
	move.b %d1,%d0
	cmp.b #64,%d1
	jcc .L2559
	moveq #64,%d1
.L2559:
	move.l #2147483647,-82(%a5)
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
	move.l -110(%a5),%a2
	lea (607,%a2),%a2
	move.l %a2,-92(%a5)
.L2560:
	and.l #255,%d1
	move.l %d1,%a1
.L2561:
	cmp.l %d0,%a1
	jeq .L2722
	move.l %d0,%d1
	addq.l #1,%d1
	move.l -92(%a5),%a2
	btst #0,(%a2,%d1.l)
	jeq .L2723
	cmp.l %a0,%d1
	jeq .L2558
	move.l %d1,%d0
	jra .L2561
.L2582:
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
	jlt .L2714
.L2583:
	move.l #512,%d0
	move.l 8(%a5),%a2
	or.b 187(%a2),%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2617:
	move.w #-1,-100(%a5)
	move.w #-32768,-94(%a5)
.L2558:
	moveq #3,%d0
	cmp.l -106(%a5),%d0
	jcc .L2565
	move.l -114(%a5),%a2
	move.b 3(%a2),-106(%a5)
	jeq .L2557
	move.l -110(%a5),%a2
	move.b 2245(%a2),-114(%a5)
	move.b -106(%a5),%d0
.L2567:
.L2568:
	move.b -118(%a5),-116(%a5)
	addq.b #1,-118(%a5)
	move.b -116(%a5),%d2
	cmp.b -114(%a5),%d2
	jne .L2569
	cmp.b -118(%a5),%d0
	jne .L2568
	jra .L2557
.L2533:
	move.w %a1,%d0
	add.w #-57,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a0
	tst.b %d1
	jeq .L2537
	tst.b %d0
	jeq .L2537
	moveq #0,%d1
.L2535:
	move.l 8(%a5),%a2
	move.b 220(%a2),%d0
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #32,%d0
	jhi .L2526
	move.l %d1,%a0
	add.l 642(%a2),%a0
	swap %d1
	clr.w %d1
	cmp.l %d2,%a0
	jcs .L2584
	move.l %d1,%d0
	or.l #33619967,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2569:
	cmp.b #7,-116(%a5)
	jhi .L2570
	moveq #0,%d0
	move.b -116(%a5),%d0
	move.w %d0,%d1
	muls.w #74,%d1
	move.l -110(%a5),%a2
	move.w 78(%a2,%d1.l),-98(%a5)
	move.w -94(%a5),%d2
	cmp.w -98(%a5),%d2
	jle .L2724
.L2574:
	move.b -106(%a5),%d0
	cmp.b -118(%a5),%d0
	jcc .L2575
	move.b -118(%a5),%d0
.L2575:
	move.b -106(%a5),%d2
	cmp.b -118(%a5),%d2
	jhi .L2568
	jra .L2557
.L2724:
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
	jeq .L2574
	clr.w %d0
	move.b -116(%a5),%d0
	or.w #512,%d0
	move.w %d0,-100(%a5)
	move.w -98(%a5),-94(%a5)
	jra .L2574
.L2723:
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
	jge .L2576
	cmp.w %d2,%d0
	jgt .L2576
	move.w -14(%a5),%d0
	cmp.w -116(%a5),%d0
	jgt .L2576
	move.w -10(%a5),%a0
	add.w %a0,%d0
	cmp.w -116(%a5),%d0
	jle .L2576
	move.w %a0,%d2
	muls.w %d2,%d1
	cmp.l -82(%a5),%d1
	jge .L2576
	move.w -86(%a5),-100(%a5)
	lsl.w #4,%d0
	move.w %d0,-94(%a5)
	move.l %d1,-82(%a5)
.L2576:
	move.b -98(%a5),%d0
	cmp.b -119(%a5),%d0
	jcc .L2578
	move.b -119(%a5),%d0
.L2578:
	and.l #255,%d0
	move.l %d0,%a0
	move.b -119(%a5),%d1
	cmp.b #64,%d1
	jcc .L2579
	moveq #64,%d1
.L2579:
	cmp.l -122(%a5),%a0
	jeq .L2558
	move.l -122(%a5),%d0
	and.l #255,%d1
	move.l %d1,%a1
	jra .L2561
.L2584:
	add.l 8(%a5),%a0
	move.l #256,%d0
	or.b 188(%a0),%d0
	or.l %d1,%d0
	bset #25,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2537:
	move.w %a1,%d0
	add.w #-87,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-106(%a5)
	tst.b %d1
	jeq .L2621
	tst.b %d0
	jeq .L2621
	moveq #1,%d1
	jra .L2535
.L2721:
	move.w -84(%a5),%d2
	add.w #-211,%d2
	move.w %d2,-118(%a5)
	cmp.w #13,%d2
	sls %d1
	neg.b %d1
	or.b -114(%a5),%d0
	or.b %d0,%d1
	cmp.w #13,-110(%a5)
	jhi .L2725
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #2,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
.L2726:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2592:
	move.l #50397183,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2725:
	move.l #16908287,%d0
	cmp.w #13,-118(%a5)
	jls .L2519
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #3,%d0
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	mov.w #65535,%d0
	jra .L2726
.L2720:
	move.w -84(%a5),%d0
	add.w #-209,%d0
	cmp.w #10,%d0
	jls .L2595
	move.w -84(%a5),%d0
	add.w #-220,%d0
	cmp.w #10,%d0
	jls .L2596
	move.w -84(%a5),%d0
	add.w #-231,%d0
	cmp.w #10,%d0
	jls .L2597
	move.w -84(%a5),%d0
	add.w #-242,%d0
	cmp.w #10,%d0
	jhi .L2598
	move.l #50724863,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2621:
	move.w %a1,%d0
	add.w #-117,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-118(%a5)
	tst.b %d1
	jeq .L2622
	tst.b %d0
	jeq .L2622
	moveq #2,%d1
	jra .L2535
.L2595:
	move.l #50528255,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2622:
	move.w %a1,%d0
	add.w #-147,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-116(%a5)
	tst.b %d1
	jeq .L2623
	tst.b %d0
	jeq .L2623
	moveq #3,%d1
	jra .L2535
.L2596:
	move.l #50593791,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2623:
	move.w %a1,%d0
	add.w #-177,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-114(%a5)
	tst.b %d1
	jeq .L2624
	tst.b %d0
	jeq .L2624
	moveq #4,%d1
	jra .L2535
.L2597:
	move.l #50659327,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2624:
	move.w %a1,%d0
	add.w #-207,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-102(%a5)
	tst.b %d1
	jeq .L2625
	tst.b %d0
	jeq .L2625
	moveq #5,%d1
	jra .L2535
.L2598:
	move.l #393215,%d0
.L2527:
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2625:
	move.w %a1,%d0
	add.w #-237,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.b %d0,-96(%a5)
	tst.b %d1
	jeq .L2626
	tst.b %d0
	jeq .L2626
	moveq #6,%d1
	jra .L2535
.L2626:
	move.w %a1,%d0
	add.w #-267,%d0
	cmp.w #28,%d0
	sls %d0
	neg.b %d0
	move.w %d0,%a1
	tst.b %d1
	jeq .L2627
	tst.b %d0
	jeq .L2627
	moveq #7,%d1
	jra .L2535
.L2627:
	cmp.w #28,-110(%a5)
	sls %d0
	neg.b %d0
	move.w %a0,%d1
	tst.b %d1
	jeq .L2628
	tst.b %d0
	jeq .L2628
	moveq #8,%d1
	jra .L2535
.L2628:
	tst.b -106(%a5)
	jeq .L2629
	tst.b %d0
	jeq .L2629
	moveq #9,%d1
	jra .L2535
.L2629:
	tst.b -118(%a5)
	jeq .L2630
	tst.b %d0
	jeq .L2630
	moveq #10,%d1
	jra .L2535
.L2630:
	tst.b -116(%a5)
	jeq .L2631
	tst.b %d0
	jeq .L2631
	moveq #11,%d1
	jra .L2535
.L2631:
	tst.b -114(%a5)
	jeq .L2632
	tst.b %d0
	jeq .L2632
	moveq #12,%d1
	jra .L2535
.L2632:
	tst.b -102(%a5)
	jeq .L2633
	tst.b %d0
	jeq .L2633
	moveq #13,%d1
	jra .L2535
.L2633:
	tst.b -96(%a5)
	jeq .L2634
	tst.b %d0
	jeq .L2634
	moveq #14,%d1
	jra .L2535
.L2634:
	move.w %a1,%d2
	tst.b %d2
	jeq .L2635
	tst.b %d0
	jeq .L2635
	moveq #15,%d1
	jra .L2535
.L2635:
	move.l #1048575,%d0
	move.l -132(%a5),%d2
	move.l -128(%a5),%a2
	unlk %a5
	rts
.L2565:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2526:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2570:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_9
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2722:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914:
	link.w %a5,#-20
	move.l %a2,-(%sp)
	move.l 8(%a5),%a2
.L2728:
	move.l 12(%a5),-(%sp)
	move.l 130(%a2),-(%sp)
	move.l 126(%a2),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%d1
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #5,%d0
	jeq .L2729
	cmp.b #10,%d0
	jeq .L2729
.L2730:
	moveq #62,%d0
	cmp.l 12(%a5),%d0
	jcs .L2731
	move.l 12(%a5),%a0
	add.l %a2,%a0
	cmp.b #1,403(%a0)
	jeq .L2732
	moveq #0,%d0
.L2733:
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2729:
	btst #0,-2(%a5)
	jeq .L2730
	move.l -16(%a5),%d1
	jra .L2730
.L2732:
	move.w 14(%a5),%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a2
	move.l 146(%a2),%d0
	move.l -24(%a5),%a2
	unlk %a5
	rts
.L2731:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_5_llvm_7888348155677097914
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914:
	link.w %a5,#-52
	movem.l #15416,-(%sp)
	move.l %a0,%a3
	move.b 15(%a5),%d3
	move.b 19(%a5),%d5
	move.b 23(%a5),%d4
.L2743:
	move.l 8(%a5),%a0
	move.l 126(%a0),%a2
	move.l 130(%a0),%d2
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
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game
	lea (20,%sp),%sp
	btst #0,-37(%a5)
	jne .L2756
	clr.w %d0
.L2744:
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2756:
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
	jeq .L2748
	move.l -44(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-52(%a5)
	moveq #9,%d0
	cmp.l %d2,%d0
	jcc .L2746
	moveq #0,%d0
	move.b 9(%a2),%d0
	move.l %d0,-48(%a5)
	cmp.l -52(%a5),%d0
	jhi .L2747
.L2748:
	moveq #62,%d0
	cmp.l -44(%a5),%d0
	jcs .L2751
	move.l 8(%a5),%a0
	add.l -44(%a5),%a0
	moveq #0,%d0
	move.b 466(%a0),%d0
	move.l %d0,%a4
	moveq #1,%d0
	move.w %d0,(%a3)
	move.l %a4,2(%a3)
	move.l %a3,%d0
	movem.l -80(%a5),#7228
	unlk %a5
	rts
.L2749:
	cmp.b -21(%a5),%d5
	jne .L2750
	cmp.b -20(%a5),%d4
	jne .L2750
	move.b -39(%a5),%d0
	cmp.b -19(%a5),%d0
	jeq .L2757
.L2750:
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jeq .L2748
.L2747:
	move.l -52(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -32(%a5)
	jsr (%a4)
	lea (16,%sp),%sp
	cmp.b -22(%a5),%d3
	jeq .L2749
	addq.l #1,-52(%a5)
	move.l -48(%a5),%d0
	cmp.l -52(%a5),%d0
	jne .L2747
	jra .L2748
.L2757:
	move.l -52(%a5),-44(%a5)
	jra .L2748
.L2751:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2746:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914
	.section	.text.f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text,"ax",@progbits
	.align	2
	.type	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, @function
f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text:
	subq.l #4,%sp
	movem.l #15408,-(%sp)
	move.l 32(%sp),%a2
	move.l 36(%sp),%d2
.L2759:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L2761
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
	jcc .L2761
	move.l %d1,%d3
	addq.l #5,%d3
	cmp.l %d2,%d3
	jcc .L2761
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
	jcc .L2761
	move.l %d1,%d0
	addq.l #7,%d0
	cmp.l %d2,%d0
	jcc .L2761
	moveq #0,%d1
	move.b (%a2,%d3.l),%d1
	lsl.l #8,%d1
	or.b (%a2,%d0.l),%d1
	move.l %a0,%d0
	add.l %d1,%d0
	cmp.l %d2,%d0
	jhi .L2765
	cmp.l %a1,%d1
	jcs .L2765
	move.l 24(%sp),%d0
	add.l %a2,%d0
	sub.l %a1,%d1
	movem.l (%sp)+,#3132
	addq.l #4,%sp
	rts
.L2761:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2765:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text, .-f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part:
	movem.l #14368,-(%sp)
	move.l 20(%sp),%a0
.L2769:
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
	jeq .L2770
	moveq #0,%d4
	move.b %d2,%d4
.L2774:
	tst.l %d1
	jne .L2809
.L2776:
	clr.w 10(%a2)
	movem.l (%sp)+,#1052
	rts
.L2786:
.L2809:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2772:
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jeq .L2810
.L2773:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L2776
	addq.l #1,%a1
	cmp.b #12,(%a0)
	jne .L2773
.L2810:
	sub.l %a1,%d1
	add.l %a1,%d3
	subq.l #1,%d4
	jne .L2774
.L2775:
.L2770:
	tst.l %d1
	jne .L2811
	tst.l %d3
	jeq .L2776
	move.w #60,10(%a2)
.L2782:
	move.b %d2,13(%a2)
	movem.l (%sp)+,#1052
	rts
.L2811:
	move.l %d3,%d0
	add.l %d1,%d0
	move.l %d3,%a0
	sub.l %a1,%a1
.L2779:
	cmp.b #12,(%a0)
	jeq .L2784
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d0,%a0
	jne .L2779
	move.l %d1,%a1
.L2780:
.L2784:
	tst.l %d3
	jeq .L2776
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
	jls .L2787
	moveq #60,%d0
.L2787:
	move.w %d0,10(%a2)
	jne .L2782
	movem.l (%sp)+,#1052
	rts
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5label,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5label, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5label:
	link.w %a5,#-44
	move.w 14(%a5),%d1
.L2813:
	move.w %d1,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2814
	cmp.w #2,%d0
	jeq .L2815
	tst.w %d0
	jne .L2818
	move.w %d1,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 562(%a0),-(%sp)
	move.l 558(%a0),-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.w -18(%a5),%d0
	lea (16,%sp),%sp
.L2817:
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),%a0
	move.l 570(%a0),-(%sp)
	move.l 566(%a0),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
.L2816:
	unlk %a5
	rts
.L2815:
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
	jra .L2816
.L2818:
	moveq #1,%d0
	moveq #0,%d1
	unlk %a5
	rts
.L2814:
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
	jra .L2816
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5label, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5label
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5order,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5order, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5order:
	link.w %a5,#-192
	movem.l #12344,-(%sp)
	move.l 12(%a5),%a2
	move.w 18(%a5),%d3
.L2822:
	pea 84.w
	clr.l -(%sp)
	pea -84(%a5)
	jsr memset
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	move.l %d0,-186(%a5)
	move.l %d1,-178(%a5)
	move.l %d0,-190(%a5)
	move.b 502(%a2),%d2
	and.b #1,%d2
	move.b 503(%a2),-182(%a5)
	move.l %a2,-(%sp)
	lea (-154,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining
	lea (16,%sp),%sp
	tst.b %d2
	jeq .L2823
	tst.b -154(%a5)
	jne .L2918
.L2823:
	btst #0,500(%a2)
	jne .L2919
	cmp.w #-1,%d3
	jeq .L2837
	move.l 554(%a2),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-182(%a5)
	move.w %d3,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L2851
	cmp.w #2,%d0
	jeq .L2852
	tst.w %d0
	jne .L2853
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	pea -110(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	move.b -87(%a5),%d2
	lea (16,%sp),%sp
	btst #1,-88(%a5)
	jne .L2920
.L2854:
	cmp.b #-1,%d2
	jeq .L2861
	and.l #255,%d2
.L2857:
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
	jeq .L2872
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2859:
	moveq #0,%d1
.L2863:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2864
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2864:
	cmp.l %d0,%a0
	jne .L2863
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2865
	lea -84(%a5,%d1.l),%a0
.L2862:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2865:
	tst.l -178(%a5)
	jeq .L2837
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2867:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2868
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2868:
	cmp.l -190(%a5),%d0
	jne .L2867
.L2837:
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L2919:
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
	jne .L2921
	lea (-84,%a5),%a0
.L2827:
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2847:
	tst.l -178(%a5)
	jeq .L2837
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2849:
	addq.l #1,-190(%a5)
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2850
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2850:
	cmp.l -190(%a5),%d0
	jne .L2849
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L2918:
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
	jne .L2922
	lea (-84,%a5),%a0
.L2824:
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2832:
	move.w -180(%a5),%d1
	and.l #511,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5label
	addq.l #8,%sp
	tst.l %d1
	jeq .L2833
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
.L2835:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2836
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2836:
	cmp.l %d0,%a0
	jne .L2835
.L2833:
	cmp.w -180(%a5),%d3
	jeq .L2837
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2838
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
	jne .L2915
.L2839:
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2842
	move.b #32,-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2842:
	tst.l -178(%a5)
	jeq .L2837
	move.l -186(%a5),%d0
	add.l -178(%a5),%d0
.L2843:
	addq.l #1,-190(%a5)
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2844
	move.l -190(%a5),%a0
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2844:
	cmp.l -190(%a5),%d0
	jne .L2843
	pea 84.w
	pea -84(%a5)
	move.l 8(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
	movem.l -212(%a5),#7180
	unlk %a5
	rts
.L2921:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d1
.L2845:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d1,%d2
	jcs .L2846
	move.b -1(%a0),-84(%a5,%d1.l)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
.L2846:
	cmp.l %d0,%a0
	jne .L2845
	moveq #79,%d0
	cmp.l %d1,%d0
	jcs .L2847
	lea -84(%a5,%d1.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2847
.L2852:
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
	jra .L2854
.L2838:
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
	jeq .L2842
.L2915:
	move.l %d0,%a0
	add.l %d1,%d0
.L2840:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2841
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2841:
	cmp.l %a0,%d0
	jne .L2840
	jra .L2839
.L2872:
	lea (-84,%a5),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d1
	addq.l #1,%d1
	move.l %d1,-4(%a5)
	jra .L2865
.L2851:
	move.l -182(%a5),-(%sp)
	move.l %a4,-(%sp)
	lea (-152,%a5),%a0
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game7joining
	addq.l #8,%sp
	tst.b -152(%a5)
	jeq .L2861
	move.b -151(%a5),%d2
	jra .L2854
.L2861:
	moveq #0,%d2
	jra .L2857
.L2920:
	cmp.b #-1,%d2
	jeq .L2853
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
	jne .L2857
.L2853:
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_24,%a0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_24+5,%d0
	moveq #0,%d1
	jra .L2863
.L2922:
	move.l %d0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	moveq #0,%d2
.L2830:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d2,%d1
	jcs .L2831
	move.b -1(%a0),-84(%a5,%d2.l)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
.L2831:
	cmp.l %d0,%a0
	jne .L2830
	moveq #79,%d0
	cmp.l %d2,%d0
	jcs .L2832
	lea -84(%a5,%d2.l),%a0
	move.b #32,(%a0)
	move.l -4(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-4(%a5)
	jra .L2832
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5order, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5order
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say:
	subq.l #4,%sp
	movem.l #16190,-(%sp)
	move.l 52(%sp),%a3
	move.b 63(%sp),%d5
	move.w 66(%sp),%a6
.L2924:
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
	jeq .L2925
	and.l #255,%d3
	lea (684,%a3),%a2
	moveq #1,%d2
	moveq #0,%d4
	lea memmove,%a4
.L2926:
	cmp.b (%a2),%d5
	jeq .L2928
	moveq #7,%d0
	cmp.l %d4,%d0
	jcs .L2929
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
.L2928:
	cmp.l %d3,%d2
	jeq .L2946
.L2927:
	addq.l #1,%d2
	lea (16,%a2),%a2
	moveq #9,%d1
	cmp.l %d2,%d1
	jne .L2926
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_1_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2925:
	move.w %a6,-(%sp)
	clr.w -(%sp)
	move.l 2336(%a3),-(%sp)
	move.l 2332(%a3),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	tst.l %d1
	jne .L2943
	moveq #60,%d0
	move.l #672,%d3
.L2934:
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
.L2946:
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
	jeq .L2930
.L2943:
	move.l %d0,%d2
	add.l %d1,%d2
	move.l %d0,%a0
	sub.l %a1,%a1
.L2931:
	cmp.b #12,(%a0)
	jeq .L2930
	addq.l #1,%a0
	addq.l #1,%a1
	cmp.l %d2,%a0
	jne .L2931
	move.l %d1,%a1
.L2930:
	cmp.b #7,%d3
	jhi .L2932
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
	jls .L2934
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
.L2932:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_34
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2929:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_2_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7picture,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7picture, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7picture:
	link.w %a5,#-1192
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a4
.L2948:
	lea (-336,%a5),%a3
	move.l %a5,-1186(%a5)
	move.l %a3,%a0
.L2949:
	moveq #1,%d3
	move.l %d3,(%a0)
	clr.l 4(%a0)
	clr.l 8(%a0)
	move.b #1,12(%a0)
	lea (14,%a0),%a0
	cmp.l -1186(%a5),%a0
	jne .L2949
	btst #0,185(%a4)
	jne .L2950
	btst #0,834(%a4)
	jne .L3504
	move.l 558(%a4),%a0
	moveq #15,%d0
	cmp.l 562(%a4),%d0
	jcc .L2958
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
.L3256:
	move.w 598(%a4),%d2
	add.w #160,%d2
	move.l %d0,(%a0)
	move.l %d1,4(%a0)
	move.w %d2,8(%a0)
	move.w %a1,10(%a0)
	clr.b 12(%a0)
	cmp.w #2,222(%a4)
	jeq .L3296
	move.b 839(%a4),%d0
.L2984:
	move.b %d0,221(%a4)
	clr.l -834(%a5)
	clr.l -818(%a5)
	clr.l -802(%a5)
	clr.l -786(%a5)
	move.b 70(%a4),%d1
	cmp.b #4,%d1
	jhi .L2954
	tst.b %d1
	jeq .L2991
	lea (18,%a4),%a1
	lea (-834,%a5),%a0
	and.l #255,%d1
	lsl.l #4,%d1
	add.l %a0,%d1
.L2989:
	move.b (%a1),%d0
	cmp.b #7,%d0
	jhi .L3263
	and.l #255,%d0
	lsl.l #4,%d0
	add.l #368,%d0
	lea (%a4,%d0.l),%a2
	move.l (%a2),%d0
	move.l 4(%a2),-1018(%a5)
	move.l 8(%a2),-1014(%a5)
	move.l 12(%a2),-1010(%a5)
.L2990:
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L2989
.L2991:
	moveq #24,%d6
	cmp.l -1122(%a5),%d6
	jcs .L3505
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
.L2992:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d0
	move.l 14675972,%a0
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L2992
	move.l %d0,-1086(%a5)
	move.l %a0,-1056(%a5)
	move.l 274(%a4),-1166(%a5)
	move.l -1166(%a5),%a3
	move.l 4252(%a3),%d6
	jne .L2993
	move.l -762(%a5),%a3
	moveq #4,%d0
	cmp.l %a3,%d0
	jcc .L2994
	move.l -766(%a5),-1182(%a5)
	move.l -1182(%a5),%a0
	move.b 4(%a0),%d0
	jne .L3506
.L2993:
	move.l -1166(%a5),%a3
	clr.l 3608(%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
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
	jhi .L2954
	lea (-944,%a5),%a3
	cmp.b #1,%d0
	jls .L3005
	move.l %a3,%d5
	addq.l #4,%d5
	moveq #1,%d4
.L3006:
	move.l %d5,%a0
	move.l %d4,%d3
.L3007:
	move.l -4(%a0),%a1
	cmp.l %d7,%a1
	jcc .L3008
	move.l (%a0),%d2
	cmp.l %d7,%d2
	jcc .L3008
	move.w %a1,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.w %d2,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.w 12(%a4,%d0.l),%d0
	cmp.w 12(%a4,%d1.l),%d0
	jge .L3011
	subq.l #1,%d3
	move.l %d2,-4(%a0)
	move.l %a1,(%a0)
	subq.l #4,%a0
	tst.l %d3
	jne .L3007
.L3011:
	addq.l #1,%d4
	addq.l #4,%d5
	cmp.l %d7,%d4
	jne .L3006
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %a3,%d0
	move.l %d0,-1182(%a5)
	move.l -1166(%a5),%a0
	move.l 4252(%a0),-1162(%a5)
	jne .L3013
.L3012:
	lea f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3018:
	addq.l #4,%a3
	move.l -4(%a3),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%a3
	jne .L3018
.L3019:
	move.b 70(%a4),-1150(%a5)
	cmp.b #4,-1150(%a5)
	jhi .L2954
.L3015:
	move.b 148(%a4),%d0
	cmp.b #3,%d0
	jhi .L2954
	tst.b %d0
	jeq .L3024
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
.L3025:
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
	jeq .L3026
	and.l #255,%d2
	move.l %d0,%d3
.L3030:
	tst.l %d1
	jne .L3507
.L3027:
.L3079:
.L3080:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3025
.L3540:
	move.l -1174(%a5),%a4
.L3024:
	tst.l -1122(%a5)
	jeq .L3118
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
.L3084:
	move.l -1182(%a5),%a1
	move.b 12(%a1),-1183(%a5)
	move.l (%a1),-1170(%a5)
	move.l 4(%a1),-1174(%a5)
	jeq .L3273
	move.l -1174(%a5),%d4
	move.l -1170(%a5),%d5
	sub.l %a3,%a3
	clr.l -1178(%a5)
.L3096:
	move.l %d5,%a1
	add.l %d4,%a1
	move.l %d5,%a0
	moveq #0,%d1
.L3086:
	move.l %d1,%d0
	addq.l #1,%d1
	cmp.b #10,(%a0)
	jeq .L3508
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %a1,%a0
	jne .L3086
	move.l %d5,%a0
	move.l %d4,%d0
.L3085:
	moveq #1,%d1
	cmp.l -1150(%a5),%d1
	jcc .L3036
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
.L3095:
	cmp.l -1150(%a5),%d1
	jhi .L3037
	cmp.l %a2,%d7
	jcs .L3040
	cmp.l %d7,%a4
	jhi .L3040
	tst.l %d0
	jne .L3509
.L3088:
	tst.b %d2
	jne .L3094
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3096
	move.l %d5,%a0
	jra .L3095
.L3504:
	btst #0,836(%a4)
	jne .L3510
	cmp.w #2,222(%a4)
	jeq .L3296
	clr.l -1122(%a5)
.L2955:
	move.b 839(%a4),%d1
	move.b 221(%a4),%d0
	cmp.b %d0,%d1
	jls .L2984
	move.b %d1,%d0
	jra .L2984
.L3005:
	move.l %d7,%d1
	add.l %d7,%d1
	add.l %d1,%d1
	add.l %a3,%d1
	move.l %d1,-1182(%a5)
	move.l -1166(%a5),%a1
	move.l 4252(%a1),-1162(%a5)
	jeq .L3511
.L3013:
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
.L3016:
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
	jeq .L3512
	tst.b %d0
	jne .L3101
	cmp.l %d5,%a3
	jeq .L3277
	move.l %a3,%a6
	addq.l #4,%a3
.L3101:
	move.l (%a6),%d0
	cmp.l %d7,%d0
	jcc .L3102
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3105
.L3099:
	cmp.b #-1,%d4
	jeq .L3107
.L3514:
	cmp.b #63,%d4
	jhi .L3108
	and.l #255,%d4
	move.l -1102(%a5),%a1
	move.b 72(%a1,%d4.l),%d0
	cmp.b #-1,%d0
	jeq .L3108
	cmp.b #-1,-1150(%a5)
	jeq .L3107
	cmp.b -1150(%a5),%d0
	jeq .L3107
.L3108:
	addq.l #1,%d2
	cmp.l -1162(%a5),%d2
	jeq .L3513
.L3112:
	lea (16,%a2),%a2
	moveq #1,%d0
	cmp.l 4252(%a4),%d2
	jcs .L3016
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3105:
	move.l %d0,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jeq .L3280
	move.l %a3,%a6
	move.l (%a3),%d0
	addq.l #4,%a3
	cmp.l %d7,%d0
	jcc .L3102
	move.w %d0,%d1
	ext.l %d1
	lsl.l #4,%d1
	move.l -1102(%a5),%a0
	cmp.w 12(%a0,%d1.l),%d3
	jgt .L3105
.L3106:
.L3552:
	cmp.b #-1,%d4
	jne .L3514
.L3107:
	cmp.b #1,-1178(%a5)
	jls .L3281
	move.b -1130(%a5),%d0
	jne .L3111
	moveq #1,%d0
.L3111:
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
.L3110:
	moveq #15,%d0
	cmp.l -1134(%a5),%d0
	jcc .L3515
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
	jhi .L3516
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
	jcs .L3117
	move.l %d1,%a0
	sub.l %a1,%a0
	add.l %d0,%d0
	mulu.w %d4,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	cmp.l %a0,%d0
	jhi .L3117
	clr.w %d1
	move.b -1182(%a5),%d1
	move.w %d6,%d0
	add.w #15,%d0
	asr.w #4,%d0
	add.w %d1,%d0
	move.w %d6,%d3
	and.w #-16,%d3
	cmp.w -1106(%a5),%d3
	jge .L3108
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3108
	move.l 3608(%a4),%a0
	moveq #39,%d4
	cmp.l %a0,%d4
	jcs .L3108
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
	jne .L3112
.L3513:
	move.l -1102(%a5),%a4
	move.l %d5,-1182(%a5)
	cmp.w #0,%a6
	jeq .L3019
	lea f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person,%a2
	move.l -1166(%a5),%d2
.L3023:
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jeq .L3019
	move.l (%a6),-(%sp)
	pea -770(%a5)
	move.l %d2,-(%sp)
	jsr (%a2)
	move.l %a3,%d0
	move.l %a3,%a6
	addq.l #4,%a3
	lea (12,%sp),%sp
	cmp.l -1182(%a5),%d0
	jne .L3023
	jra .L3019
.L3263:
	moveq #0,%d0
	move.l %d0,(%a0)
	move.l -1018(%a5),4(%a0)
	move.l -1014(%a5),8(%a0)
	move.l -1010(%a5),12(%a0)
	lea (16,%a1),%a1
	lea (16,%a0),%a0
	cmp.l %d1,%a0
	jne .L2989
	jra .L2991
.L3164:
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
.L3168:
	cmp.l (%a0),%d2
	jeq .L3517
.L3210:
	lea (36,%a0),%a0
	cmp.l %a0,%d0
	jne .L3168
	move.l -1138(%a5),%a0
	move.l (%a0),%a3
	move.l 4(%a0),%d6
	tst.w %d3
	jne .L3212
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L3036
	move.b 1(%a3),%d0
	moveq #0,%d1
	move.b %d0,%d1
	muls.w %d5,%d0
	and.l #255,%d0
	mulu.w #13,%d0
	addq.l #4,%d0
	cmp.l %d6,%d0
	jhi .L3037
	move.l %d6,%a0
	sub.l %d0,%a0
	cmp.l %d1,%a0
	jcs .L3040
	mulu.w #13,%d1
	cmp.l %a0,%d1
	jhi .L3040
	moveq #0,%d1
	clr.l -1166(%a5)
	moveq #2,%d3
	move.l %d3,-1190(%a5)
	moveq #1,%d7
	move.l %d7,-1162(%a5)
.L3213:
	btst #0,%d5
	jeq .L3291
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jne .L3518
.L3178:
	moveq #39,%d0
	cmp.l -1186(%a5),%d0
	jcs .L3231
	move.l (%a6),%d1
	move.l 4(%a6),%d2
	move.l %d1,(%a2)
	move.l %d2,4(%a2)
	move.l -340(%a5),%d2
	addq.l #1,%d2
	move.l %d2,-1186(%a5)
	move.l %d2,-340(%a5)
.L3231:
	addq.l #1,344(%a4)
.L3163:
	lea (30,%a6),%a6
	addq.l #1,-1182(%a5)
	cmp.l -1154(%a5),%a6
	jne .L3153
	move.l -1040(%a5),-1102(%a5)
.L3152:
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	move.l -1178(%a5),%a3
	move.l -1142(%a5),%a0
	move.l 3608(%a0),1200(%a3)
	move.l 3608(%a0),%d1
	moveq #40,%d0
	cmp.l %d1,%d0
	jcs .L3161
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
	jcs .L3128
	move.l -1138(%a5),%a3
	btst #0,265(%a3)
	jeq .L3292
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
	jeq .L3519
.L3233:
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
	jcc .L3240
	move.w -1114(%a5),%d1
	neg.w %d1
	and.w #15,%d1
	move.w %d1,%d0
	lsl.w #4,%d0
	add.w %d1,%d0
	moveq #48,%d7
.L3246:
	move.l %a0,%d1
	add.l %a0,%d1
	lea (%a3,%d1.l),%a0
	move.w %d0,(%a0)
	move.l %a1,%d0
	addq.l #3,%d0
	cmp.l %d0,%d3
	jls .L3240
	lea 4(%a3,%d1.l),%a0
	move.w %d7,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3240
	lea 8(%a3,%d1.l),%a0
	move.w #208,(%a0)
	addq.l #2,%d0
	cmp.l %d0,%d3
	jls .L3240
	lea 12(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	lea (9,%a1),%a0
	cmp.l %a0,%d3
	jls .L3240
	lea 16(%a3,%d1.l),%a0
	move.w %d4,(%a0)
	moveq #11,%d7
	add.l %a1,%d7
	tst.l %d2
	jeq .L3239
	move.l (%a2),%d0
	tst.b %d6
	jne .L3241
	lea 24(%a3,%d1.l),%a0
	move.l %d7,%d1
.L3235:
	addq.l #1,-1102(%a5)
	cmp.l %d1,%d3
	jls .L3240
	lea (-4,%a0),%a2
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.w %d4,(%a2)
	move.l %d1,%a1
	addq.l #2,%a1
	cmp.l %a1,%d3
	jls .L3240
	move.w %d0,(%a0)
	addq.l #4,%d1
	addq.l #8,%a0
	add.l %d5,%d0
	cmp.l -1102(%a5),%d2
	jne .L3235
.L3239:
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
	jls .L3240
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
	jhi .L3237
	moveq #-5,%d1
	cmp.l %d0,%d1
	jcs .L3237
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
	jsr f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_
	move.l 36(%a6),%d0
	lea g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0,%a0
	move.l %d0,(%a0)
	moveq #1,%d0
	eor.l %d0,8(%a3)
	lea (12,%sp),%sp
.L3243:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%d1
	move.l (%a0),%a0
	cmp.l %d0,%a0
	jne .L3243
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
.L2956:
.L3296:
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3512:
	tst.b %d0
	jne .L3099
	cmp.l %a3,%d5
	jeq .L3099
.L3104:
	move.l %a3,%a0
	addq.l #4,%a3
	move.l -4(%a3),%d1
	cmp.l %d7,%d1
	jcc .L3102
	move.w %d1,%d0
	ext.l %d0
	lsl.l #4,%d0
	move.l -1102(%a5),%a1
	cmp.w 12(%a1,%d0.l),%d3
	jle .L3279
	move.l %d1,-(%sp)
	pea -770(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMs1_NtCs7hyPabDLBrD_12amiga_screen5stageNtB5_5Stage6person
	lea (12,%sp),%sp
	cmp.l %d5,%a3
	jne .L3104
	jra .L3099
.L3281:
	moveq #0,%d1
	jra .L3110
.L2950:
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_36,-336(%a5)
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
	jcc .L2958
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
	jra .L3256
.L3277:
	sub.l %a6,%a6
	jra .L3099
.L3507:
	move.l %d3,%a1
	add.l %d1,%a1
	move.l %d3,%a0
	moveq #0,%d0
.L3028:
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jeq .L3520
.L3029:
	addq.l #1,%a0
	cmp.l %a1,%a0
	jeq .L3080
	addq.l #1,%d0
	cmp.b #12,(%a0)
	jne .L3029
.L3520:
	sub.l %d0,%d1
	add.l %d0,%d3
	subq.l #1,%d2
	jne .L3030
	move.l %d3,-1178(%a5)
.L3026:
	tst.l %d1
	jne .L3521
.L3031:
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jeq .L3265
.L3542:
	move.l %d1,%d4
	move.l -1178(%a5),%d5
	sub.l %a3,%a3
	clr.l -1182(%a5)
.L3049:
	move.l %d5,%d3
	add.l %d4,%d3
	move.l %d5,%a0
	sub.l %a1,%a1
.L3034:
	move.l %a1,%d0
	addq.l #1,%a1
	cmp.b #10,(%a0)
	jeq .L3522
	addq.l #1,%a0
	moveq #1,%d2
	cmp.l %d3,%a0
	jne .L3034
	move.l %d5,%a0
	move.l %d4,%d0
.L3033:
	moveq #1,%d3
	cmp.l -1070(%a5),%d3
	jcc .L3036
	move.b 1(%a2),%d3
	moveq #0,%d7
	move.b %d3,%d7
	move.w %d7,%d6
	mulu.w #13,%d6
	move.l %d6,%a6
.L3048:
	moveq #3,%d6
	cmp.l -1070(%a5),%d6
	jcc .L3037
	cmp.l %a4,%d7
	jhi .L3040
	cmp.l %a4,%a6
	jhi .L3040
	tst.l %d0
	jne .L3523
.L3041:
	tst.b %d2
	jne .L3047
.L3534:
	addq.w #1,%a3
	move.l %d4,%d0
	moveq #1,%d2
	tst.l %d4
	jne .L3049
	move.l %d5,%a0
	jra .L3048
.L3094:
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
	jeq .L3276
	moveq #9,%d2
.L3097:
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
	jge .L3098
	move.w %d0,%d3
	lsl.w #4,%d3
	cmp.w -1114(%a5),%d3
	jle .L3098
	move.l -1166(%a5),%a0
	move.l 3608(%a0),%d3
	moveq #39,%d4
	cmp.l %d3,%d4
	jcs .L3098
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
.L3098:
	move.l -1146(%a5),%d0
	cmp.l -1182(%a5),%d0
	jne .L3084
	move.l -1162(%a5),%a4
.L3118:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3118
	move.l %d0,-1052(%a5)
	move.l %a0,-1048(%a5)
.L3119:
	lea g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0,%a3
	move.l (%a3),-1102(%a5)
	tst.l -1102(%a5)
	jne .L3119
	move.l -1138(%a5),%a3
	move.l 8(%a3),%d5
.L3120:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l 14675972,%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	cmp.l %d0,%d1
	jne .L3120
	move.l %d0,-1170(%a5)
	move.l %a0,-1044(%a5)
	move.l -766(%a5),%a3
	move.l -762(%a5),%a1
	moveq #2,%d0
	cmp.l %a1,%d0
	jcc .L3121
	move.b 2(%a3),%d2
	jeq .L3282
	and.l #255,%d2
	lea (16,%a3),%a0
	lea (-16,%a1),%a2
	moveq #0,%d1
	moveq #16,%d0
.L3124:
	cmp.l %d0,%a1
	jcs .L3524
	jeq .L3128
	move.b (%a0),%d3
	cmp.b #-1,%d3
	jeq .L3127
	moveq #1,%d4
	cmp.l %a2,%d4
	jcc .L3128
	cmp.b #63,%d3
	jhi .L3130
	and.l #255,%d3
	move.b 72(%a4,%d3.l),%d3
	cmp.b #-1,%d3
	jeq .L3130
	move.b 1(%a0),%d4
	cmp.b #-1,%d4
	jeq .L3127
	cmp.b %d4,%d3
	jeq .L3127
.L3130:
	addq.l #1,%d1
	addq.l #4,%d0
	addq.l #4,%a0
	subq.l #4,%a2
	cmp.l %d2,%d1
	jne .L3124
.L3282:
	moveq #0,%d1
.L3122:
	moveq #7,%d7
	cmp.l %a1,%d7
	jcc .L2958
	moveq #0,%d0
	move.b 6(%a3),%d0
	lsl.l #8,%d0
	or.b 7(%a3),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jhi .L3133
	sub.l %d0,%a1
	moveq #63,%d1
	cmp.l %a1,%d1
	jcc .L3133
	add.l %d0,%a3
	move.b 221(%a4),%d3
	move.w 338(%a4),%d2
	move.w %d2,%d0
	lsr.w #8,%d0
	cmp.w #255,%d0
	jeq .L3283
	move.w %d0,-(%sp)
	clr.w -(%sp)
	move.l -1078(%a5),-(%sp)
	move.l -1094(%a5),-(%sp)
	pea -976(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story5actor
	move.l -976(%a5),%d4
	moveq #0,%d0
	lea (16,%sp),%sp
.L3134:
	cmp.b #-1,%d2
	jeq .L3135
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
.L3135:
	move.l %a3,-870(%a5)
	moveq #32,%d7
	move.l %d7,-866(%a5)
	move.b %d3,-862(%a5)
	move.l %d4,-878(%a5)
	move.l %d0,-874(%a5)
	clr.b -861(%a5)
	moveq #1,%d0
	cmp.l %d5,%d0
	jcs .L3136
	move.w #48,%a3
	add.l -1138(%a5),%a3
	move.l %a3,-1098(%a5)
	pea -878(%a5)
	clr.l -(%sp)
	move.w %d5,%d0
	muls.w #60,%d0
	pea (%a3,%d0.l)
	jsr f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jeq .L3525
	move.l -1146(%a5),%a3
	move.l 4(%a3),%d3
	move.l 330(%a4),%d2
	jeq .L3139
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
.L3143:
	moveq #75,%d3
	not.b %d3
	sub.l %d2,%d3
	cmp.l %d3,%d4
	jcc .L3144
	move.l %d4,%d3
.L3144:
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jls .L3143
	move.l -1174(%a5),-1102(%a5)
	move.l -1154(%a5),%a4
	move.l -1178(%a5),%a3
	clr.l 1200(%a3)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	clr.l -1186(%a5)
.L3141:
	clr.l 344(%a4)
	move.l -1142(%a5),%a3
	move.l 3608(%a3),%d0
	jeq .L3152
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
.L3153:
	move.l -1186(%a5),%d0
	lsl.l #3,%d0
	move.l -1174(%a5),%a2
	add.l %d0,%a2
	tst.l -1186(%a5)
	jne .L3526
.L3157:
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3163
.L3160:
	move.w 12(%a6),%d3
	moveq #0,%d4
	move.w %d3,%d4
	move.b 20(%a6),%d5
	cmp.b #1,%d5
	jls .L3164
	cmp.b #3,%d5
	jeq .L3165
	cmp.b #4,%d5
	jeq .L3164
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
.L3166:
	cmp.l (%a0),%d2
	jeq .L3527
.L3169:
	lea (36,%a0),%a0
	cmp.l %d0,%a0
	jne .L3166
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
	jeq .L3171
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
	jhi .L3528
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3178
.L3559:
	cmp.w #6,%d3
	jhi .L3178
	cmp.w #72,-1064(%a5)
	jhi .L3178
	move.l -1034(%a5),%a3
	move.l -1122(%a5),-(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	move.l 266(%a4),-1074(%a5)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jeq .L3529
	tst.w -1064(%a5)
	jne .L3530
.L3286:
	moveq #0,%d6
.L3187:
	tst.w -1094(%a5)
	jne .L3531
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
.L3185:
	move.l %a3,%d0
.L3179:
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
.L3180:
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jeq .L3181
.L3532:
	move.l -1150(%a5),14676040
	move.l %d6,14676052
	move.w %d5,14676056
	moveq #1,%d7
	moveq #3,%d3
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jne .L3532
.L3181:
	move.l -1122(%a5),%d2
	move.w #0,14676064
	move.l %d6,14676040
	move.l %d6,14676052
	move.w %d5,14676056
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3182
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
.L3170:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3178
.L3509:
	tst.b %d3
	jeq .L3089
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3091:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3274
	and.l #255,%d0
	add.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3091
.L3533:
	cmp.w #0,%a1
	jeq .L3088
	subq.l #1,%a1
	cmp.l -1178(%a5),%a1
	jls .L3088
	move.l %a1,-1178(%a5)
	jra .L3088
.L3527:
	cmp.b 18(%a0),%d1
	jne .L3169
	cmp.w 12(%a0),%d5
	jne .L3169
	move.w -1150(%a5),%d6
	cmp.w 14(%a0),%d6
	jne .L3169
	cmp.w 16(%a0),%d7
	jne .L3169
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4draw
	lea (16,%sp),%sp
	jra .L3178
.L3526:
	move.w (%a6),%d1
	move.w 6(%a6),%d2
	move.w 2(%a6),%d3
	move.w 4(%a6),%d0
	move.l -1174(%a5),%a0
.L3158:
	cmp.w (%a0),%d0
	jle .L3159
	cmp.w 4(%a0),%d1
	jge .L3159
	cmp.w 2(%a0),%d2
	jle .L3159
	cmp.w 6(%a0),%d3
	jlt .L3160
.L3159:
	addq.l #8,%a0
	cmp.l %a2,%a0
	jne .L3158
	move.l -1182(%a5),-(%sp)
	move.l %a6,-(%sp)
	move.l -1178(%a5),-(%sp)
	jsr f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3163
	jra .L3160
.L3274:
	move.l %d1,%d0
	move.b (%a6,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %a0,%d6
	jne .L3091
	jra .L3533
.L3508:
	sub.l %d1,%d4
	move.l %d5,%a0
	add.l %d1,%d5
	clr.b %d2
	jra .L3085
.L3523:
	tst.b %d3
	jeq .L3089
	move.l %a0,%d6
	add.l %d0,%d6
	sub.l %a1,%a1
.L3044:
	move.b (%a0),%d0
	addq.l #1,%a0
	add.b #-32,%d0
	cmp.b %d3,%d0
	jcc .L3266
	and.l #255,%d0
	addq.l #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3044
.L3543:
	cmp.w #0,%a1
	jeq .L3041
	subq.l #1,%a1
	cmp.l -1182(%a5),%a1
	jls .L3041
	move.l %a1,-1182(%a5)
	tst.b %d2
	jeq .L3534
.L3047:
	tst.b -1150(%a5)
	jne .L3535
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
	jle .L3536
	move.w %a3,%d0
	muls.w #11,%d0
	move.w %d0,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d0,%d3
	move.w -1142(%a5),%d0
.L3060:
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
	jcs .L3537
	move.l %d2,%d5
	lsl.l #4,%d5
	move.l %d5,%a1
	sub.l %d2,%a1
	add.l %a1,%a1
	add.l -1130(%a5),%a1
	cmp.l -1162(%a5),%d2
	jne .L3538
.L3067:
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jeq .L3271
.L3544:
	cmp.b 339(%a3),%d5
	jeq .L3272
	moveq #1,%d6
	cmp.l -1170(%a5),%d6
	jcs .L3076
	move.w #339,%a0
	sub.l -1170(%a5),%a0
	moveq #1,%d7
	sub.l -1170(%a5),%d7
	move.l %d7,-1170(%a5)
.L3075:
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
	jeq .L3080
	move.w %d6,%d2
	lsl.w #4,%d2
	cmp.w -1114(%a5),%d2
	jle .L3080
	tst.w %d3
	jle .L3539
	lea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_16,%a0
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
.L3545:
	addq.l #4,-1186(%a5)
	move.l -1134(%a5),%d2
	cmp.l -1186(%a5),%d2
	jne .L3025
	jra .L3540
.L3521:
	move.l -1178(%a5),%a1
	add.l %d1,%a1
	move.l -1178(%a5),%a0
	moveq #0,%d0
.L3032:
	cmp.b #12,(%a0)
	jeq .L3264
.L3541:
	addq.l #1,%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3031
	cmp.b #12,(%a0)
	jne .L3541
.L3264:
	move.l %d0,%d1
	move.l -1138(%a5),%a3
	move.l (%a3),%a2
	move.l 4(%a3),-1070(%a5)
	move.l -1070(%a5),%a4
	subq.l #4,%a4
	tst.l %d1
	jne .L3542
.L3265:
	move.l -1178(%a5),%a0
	clr.l -1182(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3033
.L3266:
	moveq #4,%d0
	move.b (%a2,%d0.l),%d0
	and.l #255,%d0
	lea 1(%a1,%d0.l),%a1
	cmp.l %d6,%a0
	jne .L3044
	jra .L3543
.L3522:
	sub.l %a1,%d4
	move.l %d5,%a0
	add.l %a1,%d5
	clr.b %d2
	jra .L3033
.L3538:
	move.w %d0,%d6
	asr.w #4,%d6
	move.w %d0,%d5
	add.w #15,%d5
	asr.w #4,%d5
	add.w %a2,%d5
	move.l -1090(%a5),%a0
.L3072:
	cmp.w (%a0),%d5
	jle .L3073
	cmp.w 4(%a0),%d6
	jge .L3073
	move.w %d3,%d7
	add.w %d4,%d7
	cmp.w 2(%a0),%d7
	jle .L3073
	cmp.w 6(%a0),%d3
	jge .L3073
	move.w 18(%a0),%d3
	sub.w %d4,%d3
.L3073:
	lea (30,%a0),%a0
	cmp.l %a1,%a0
	jne .L3072
	move.l -1186(%a5),%a3
	move.b 2(%a3),%d5
	move.l -1174(%a5),%a3
	cmp.b 338(%a3),%d5
	jne .L3544
.L3271:
	move.w #338,%a0
	clr.l -1170(%a5)
	jra .L3075
.L3539:
	moveq #1,%d3
	lea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_16,%a0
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
	jra .L3545
.L3276:
	moveq #11,%d2
	jra .L3097
.L3273:
	move.l -1170(%a5),%a0
	clr.l -1178(%a5)
	moveq #0,%d0
	moveq #0,%d4
	move.l %a0,%d5
	sub.l %a3,%a3
	moveq #1,%d2
	jra .L3085
.L3517:
	tst.b 18(%a0)
	jne .L3210
	cmp.w #16,12(%a0)
	jne .L3210
	cmp.w 14(%a0),%d1
	jne .L3210
	cmp.w 16(%a0),%d3
	jne .L3210
	move.l -16(%a0),%d5
	move.l -12(%a0),%d3
	move.l -8(%a0),-1162(%a5)
	move.l -4(%a0),%a3
	move.l -1162(%a5),%d4
	add.l %d4,%d4
	move.l %d4,-1190(%a5)
.L3211:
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
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip,%a0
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
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3178
.L3536:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jge .L3058
	move.w -1142(%a5),%d0
.L3058:
	cmp.w %a0,%d0
	jle .L3059
	move.w %a0,%d0
.L3059:
	move.w %a3,%d2
	muls.w #11,%d2
	move.w %d2,%d4
	add.w #14,%d4
	moveq #46,%d3
	sub.w %d2,%d3
	jra .L3060
.L3535:
	move.l -1186(%a5),%a0
	move.b 2(%a0),%d2
	move.l -1174(%a5),%a0
	addq.l #6,%a0
	moveq #0,%d0
	move.l -1074(%a5),%a1
.L3051:
	cmp.b 12(%a0),%d2
	jeq .L3546
	lea (16,%a0),%a0
	addq.l #1,%d0
	cmp.l %a1,%a0
	jne .L3051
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
	jle .L3482
.L3554:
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
.L3063:
	move.l (%a0),%a2
	cmp.w #0,%a2
	jeq .L3270
	moveq #5,%d1
	cmp.l 4(%a0),%d1
	jcc .L3057
	clr.w %d1
	move.b 5(%a2),%d1
.L3069:
	addq.l #1,%d5
	move.w (%a1),%d2
	move.w %d2,%d7
	add.w #9,%d7
	cmp.w %d0,%d7
	jle .L3070
	add.w #-9,%d2
	cmp.w %a3,%d2
	jge .L3070
	move.w 4(%a1),%d7
	addq.w #8,%d7
	move.w %d7,%d2
	lsr.w #4,%d2
	cmp.w #127,%d7
	jhi .L3081
	moveq #8,%d2
.L3082:
	muls.w %d1,%d2
	lsr.w #4,%d2
	move.w 2(%a1),%d7
	sub.w %d2,%d7
	move.w %d7,%d2
	add.w #12,%d2
	cmp.w %d2,%d3
	jge .L3070
	move.w %d3,%d2
	add.w %d4,%d2
	cmp.w %d7,%d2
	jle .L3070
	move.w %a4,%d3
	add.w %d7,%d3
.L3070:
	lea (16,%a0),%a0
	lea (16,%a1),%a1
	cmp.l %d6,%d5
	jne .L3063
	move.l -1070(%a5),%d1
	jra .L3060
.L3270:
	moveq #50,%d1
	jra .L3069
.L3081:
	cmp.w #16,%d2
	jls .L3082
	moveq #16,%d2
	jra .L3082
.L3165:
	move.l 246(%a4),%a0
	lea (16,%a0),%a1
	move.l %a0,%d0
	add.l #1168,%d0
.L3167:
	cmp.l #g_anon_e3c3ee56e913db7f5abafe9053dac156_9,(%a1)
	jeq .L3547
.L3208:
	lea (36,%a1),%a1
	cmp.l %d0,%a1
	jne .L3167
	pea 20.w
	pea 246(%a4)
	lea (-1030,%a5),%a0
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1029(%a5)
	jeq .L3178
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
	jcs .L3182
	muls.w #36,%d0
	move.l 246(%a4),%a1
	add.l %d0,%a1
	move.l #g_anon_e3c3ee56e913db7f5abafe9053dac156_9,16(%a1)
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
.L3209:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3178
.L3547:
	tst.b 18(%a1)
	jne .L3208
	cmp.w #16,12(%a1)
	jne .L3208
	cmp.w 14(%a1),%d3
	jne .L3208
	tst.w 16(%a1)
	jne .L3208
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip
	lea (32,%sp),%sp
	jra .L3178
.L3272:
	move.w #339,%a0
	moveq #1,%d6
	move.l %d6,-1170(%a5)
	jra .L3075
.L3283:
	moveq #0,%d4
	moveq #0,%d0
	jra .L3134
.L3525:
	move.l -1178(%a5),%a3
	move.l 1200(%a3),-1186(%a5)
	move.l -1142(%a5),%a3
	lea (2408,%a3),%a3
	move.l %a3,-1134(%a5)
	tst.l -1186(%a5)
	jeq .L3141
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
.L3142:
	move.l %d7,-(%sp)
	move.l %a3,-(%sp)
	move.l -1134(%a5),-(%sp)
	jsr f__RNvMs0_NtCs7hyPabDLBrD_12amiga_screen5stageINtB5_4ListNtB5_5PieceE3hasB7_
	lea (12,%sp),%sp
	tst.b %d0
	jne .L3146
	move.w (%a3),%a4
	move.w 2(%a3),%d6
	move.w 4(%a3),-1166(%a5)
	move.w 6(%a3),%d5
	move.w %a4,%d2
	clr.w %d0
	cmp.w %a4,%d0
	jgt .L3548
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jmi .L3549
.L3148:
	asr.w #4,%d0
	cmp.w -1166(%a5),%d0
	jle .L3149
	move.w -1166(%a5),%d0
.L3149:
	move.w %d6,%d3
	jmi .L3550
	move.w %d5,%d1
	cmp.w #179,%d5
	jgt .L3284
.L3558:
	move.w %d5,-1174(%a5)
.L3151:
	cmp.w %d2,%d0
	jle .L3146
	cmp.w %d3,%d1
	jgt .L3551
.L3146:
	lea (30,%a3),%a3
	addq.l #1,%d7
	cmp.l -1154(%a5),%a3
	jne .L3142
	move.l -1082(%a5),%a4
	jra .L3141
.L3292:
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
	jne .L3233
.L3519:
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
	jls .L3240
	moveq #56,%d7
	clr.w %d0
	jra .L3246
.L3291:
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1023(%a5)
	jeq .L3178
	jra .L3518
.L3280:
	move.l %d5,%a3
	sub.l %a6,%a6
	jra .L3552
.L3546:
	lsl.l #4,%d0
	lea (-726,%a5),%a0
	lea (%a0,%d0.l),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L3553
	moveq #5,%d2
	cmp.l 4(%a1),%d2
	jcc .L3057
	clr.w %d4
	move.b 5(%a0),%d4
.L3053:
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
	jhi .L3064
.L3566:
	moveq #8,%d0
.L3065:
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
.L3567:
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
	jgt .L3554
.L3482:
	move.w -1102(%a5),%d0
	sub.w -1180(%a5),%d0
	cmp.w -1142(%a5),%d0
	jlt .L3555
	cmp.w %a0,%d0
	jgt .L3556
.L3062:
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
.L3560:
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
	jra .L3063
.L3506:
	and.l #255,%d0
	move.l %d0,-1186(%a5)
	moveq #9,%d1
	cmp.l %a3,%d1
	jcc .L2958
	move.l -1182(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	cmp.l %a3,%d0
	jhi .L3003
	move.w #16,%a6
	move.w #1,%a2
	move.l %d6,%a1
	move.l %a0,-1170(%a5)
	move.l %a4,-1174(%a5)
	move.l -1166(%a5),%a4
.L3001:
	move.l %a3,%d1
	sub.l %d0,%d1
	moveq #15,%d2
	cmp.l %d1,%d2
	jcc .L3003
	moveq #39,%d3
	cmp.l %a1,%d3
	jcs .L3004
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
.L3004:
	cmp.l -1186(%a5),%a2
	jeq .L3557
.L3002:
	addq.l #1,%a2
	move.l -1170(%a5),%a0
	moveq #0,%d0
	move.b 8(%a0),%d0
	lsl.l #8,%d0
	or.b 9(%a0),%d0
	add.l %a6,%d0
	lea (16,%a6),%a6
	cmp.l %a3,%d0
	jls .L3001
.L3003:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_7
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3550:
	clr.w %d3
	move.w %d5,%d1
	cmp.w #179,%d5
	jle .L3558
.L3284:
	move.w #180,%d1
	move.w %d1,-1174(%a5)
	jra .L3151
.L3549:
	add.w #15,%d0
	jra .L3148
.L3548:
	clr.w %d2
	move.l -1146(%a5),%a0
	move.w 6(%a0),%d0
	jpl .L3148
	jra .L3549
.L3551:
	tst.l -1162(%a5)
	jeq .L3139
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
.L3155:
	move.l %d3,%d2
	sub.l %a2,%d2
	cmp.l %d2,%d4
	jcc .L3156
	move.l %d4,%d2
.L3156:
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jcs .L3155
	move.l -1074(%a5),%a3
	move.l -1070(%a5),%d7
	move.w -1064(%a5),%d6
	move.w -1060(%a5),%d5
	moveq #39,%d2
	cmp.l -1186(%a5),%d2
	jcs .L3146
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
	jra .L3146
.L3241:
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
	jra .L3235
.L3528:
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3178
	jra .L3559
.L3511:
	tst.b %d0
	jne .L3012
	clr.b -1150(%a5)
	jra .L3015
.L3556:
	move.w %a0,%d0
	move.w %a3,%d5
	muls.w #11,%d5
	move.w %d5,%d4
	add.w #14,%d4
	move.w %a1,%d3
	sub.w %d4,%d3
	jra .L3560
.L3555:
	move.w -1142(%a5),%d0
	cmp.w %a0,%d0
	jle .L3062
	jra .L3556
.L3518:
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
.L3227:
	tst.l %d2
	jeq .L3492
	move.l %d7,%d0
	add.l %d2,%d0
	move.l %d7,%a0
	moveq #0,%d3
.L3229:
	move.l %d3,%d5
	addq.l #1,%d3
	cmp.b #10,(%a0)
	jeq .L3561
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L3229
.L3492:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
	move.l -1150(%a5),%d3
	add.l %a3,%d3
	lea (36,%sp),%sp
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	move.w #8190,14676032
	move.w #8192,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	move.w #0,14676068
	move.w #0,14676066
	move.w #0,14676064
	move.w #0,14676070
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
	move.w #4094,14676032
	move.w #0,14676034
	move.l 262(%a4),%d0
	moveq #31,%d1
	cmp.l %d0,%d1
	jcs .L3182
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
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip,%a0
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
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit5strip,%a1
	jsr (%a1)
	lea (32,%sp),%sp
	jra .L3178
.L3510:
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
	jhi .L2954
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
.L2959:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
.L2960:
.L3414:
	cmp.w #0,%a2
	jeq .L3260
	cmp.b -1182(%a5),%d6
	jcc .L3260
	moveq #0,%d0
	move.b %d6,%d0
	lea 72(%a2,%d0.l),%a0
	cmp.b #64,%d6
	jcs .L3562
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
.L2965:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.l %a1,%a0
	jeq .L3563
	cmp.b #-1,(%a0)
	jne .L2967
	addq.l #1,%a0
	cmp.l %d2,%d0
	jne .L2965
	move.b -1182(%a5),%d6
.L2961:
.L3260:
	move.l %a6,%a2
.L2971:
	cmp.l -1130(%a5),%a6
	jeq .L3564
	lea (16,%a6),%a6
	move.b -4(%a6),%d2
	cmp.b %d7,%d2
	jeq .L3260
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
	jeq .L3260
	tst.b %d3
	jeq .L3260
	move.w -924(%a5),%d1
	moveq #0,%d0
	move.b -1166(%a5),%d0
	mulu.w -1174(%a5),%d0
	moveq #9,%d5
	lsr.l %d5,%d0
	move.w 6(%a2),%d2
	sub.w %d0,%d2
	clr.l -1166(%a5)
.L2970:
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
	jlt .L2974
	move.w -1142(%a5),%d1
	sub.w %d0,%d1
	cmp.w %d1,%d3
	jle .L2975
	move.w %d3,%d1
.L2975:
	move.w %d1,%d3
	cmp.w %d1,%d4
	jge .L2974
	move.w %d4,%d3
.L2974:
	cmp.w #171,%d2
	jgt .L3261
	cmp.w #8,%d2
	jge .L2978
	moveq #8,%d2
.L2978:
	tst.l -1122(%a5)
	jne .L3565
.L2977:
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
.L3578:
	moveq #24,%d5
	cmp.l -1122(%a5),%d5
	sne %d3
	neg.b %d3
	move.l -1166(%a5),%a2
	move.l -1150(%a5),%d2
	jra .L3414
.L3553:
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
	jls .L3566
.L3064:
	cmp.w #16,%d0
	jls .L3065
	moveq #16,%d0
	muls.w %d4,%d0
	lsr.w #4,%d0
	sub.w %d0,%a1
	jra .L3567
.L3127:
	moveq #2,%d6
	cmp.l %a2,%d6
	jcc .L3131
	moveq #0,%d1
	move.b 2(%a0),%d1
	lsl.l #6,%d1
	jra .L3122
.L3561:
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
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
	add.l -1070(%a5),%d4
	lea (36,%sp),%sp
	move.l %d3,%d7
	jra .L3227
.L3212:
	move.l %d2,%d3
	add.l %d4,%d3
	moveq #0,%d0
.L3214:
	move.l %d0,%d1
	addq.l #1,%d0
	cmp.b #10,(%a1)
	jeq .L3568
	addq.l #1,%a1
	cmp.l %d3,%a1
	jne .L3214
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
.L3218:
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
.L3223:
	move.l %d7,%a0
	moveq #0,%d0
.L3224:
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3569
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L3224
.L3493:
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
	jra .L3213
.L3569:
	move.l -1162(%a5),%a1
	sub.l %d0,%a1
	move.l %d7,%a0
	add.l %d0,%a0
	addq.l #1,%d1
	move.l -1162(%a5),%d3
	add.l %d7,%d3
	cmp.l -1162(%a5),%d0
	jeq .L3493
	move.l %a0,%d7
	move.l %a1,-1162(%a5)
	move.l %d7,%a0
	moveq #0,%d0
	jra .L3224
.L3557:
	move.l %a1,%d6
	move.l -1174(%a5),%a4
	moveq #1,%d3
	cmp.l %a1,%d3
	jcc .L2993
	move.l -1166(%a5),%a3
	lea (3612,%a3),%a3
	moveq #1,%d4
	move.l %a5,%d3
	add.l #-960,%d3
.L2996:
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
.L2997:
	move.w 24(%a2),%d0
	cmp.w 8(%a2),%d0
	jge .L2999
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
	jne .L2997
.L2999:
	lea (16,%a3),%a3
	cmp.l %d6,%d4
	jeq .L2993
	move.l %d4,%d2
	addq.l #1,%d4
	move.l %a3,%a2
	jra .L2997
.L3171:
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
	jne .L3294
	cmp.l #2097151,%d2
	jhi .L3294
	move.l %d0,-(%sp)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3178
	move.l -1034(%a5),%d0
	clr.l -1122(%a5)
	move.l %d0,%d6
	add.l -1122(%a5),%d6
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jra .L3180
.L3279:
	move.l %a0,%a6
	jra .L3099
.L3568:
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
	jne .L3570
.L3216:
	move.l %d7,-(%sp)
	move.l -1150(%a5),-(%sp)
	move.l -1162(%a5),-(%sp)
	move.l %d6,-(%sp)
	move.l %a3,-(%sp)
	move.l -1106(%a5),%a1
	jsr (%a1)
	lea (20,%sp),%sp
	cmp.l -1166(%a5),%d0
	jls .L3218
.L3572:
	move.l %d0,-1166(%a5)
	moveq #0,%d1
	move.l %d2,%d7
	move.l %d4,-1162(%a5)
	jra .L3223
.L3564:
	cmp.w #2,222(%a4)
	jne .L2955
	movem.l -1232(%a5),#23804
	unlk %a5
	rts
.L3562:
	moveq #64,%d6
	and.l #255,%d6
	lea 72(%a2,%d6.l),%a1
	jra .L2965
.L3570:
	move.l %d3,%d1
	move.l -1150(%a5),-1130(%a5)
.L3217:
	move.l -1130(%a5),%a0
	moveq #0,%d0
.L3219:
	move.l %d0,%a1
	addq.l #1,%d0
	cmp.b #10,(%a0)
	jeq .L3571
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L3219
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
	jls .L3218
	jra .L3572
.L3294:
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	add.l %a0,%d0
	move.l %d0,-1122(%a5)
	pea (%a0,%d0.l)
	pea 246(%a4)
	lea (-1036,%a5),%a0
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5readyNtB4_5Ready5place
	addq.l #8,%sp
	btst #0,-1035(%a5)
	jeq .L3178
	move.l -1034(%a5),%a3
	moveq #0,%d0
	move.w -1164(%a5),%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	tst.b -1102(%a5)
	jeq .L3573
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	jsr mirror
	lea (16,%sp),%sp
	move.l %a3,%d0
	jra .L3179
.L2967:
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
	jle .L2968
	move.w %d0,%d1
.L2968:
	add.w -846(%a5),%d0
	cmp.w -1178(%a5),%d0
	jle .L2969
	move.w -1178(%a5),%d0
.L2969:
	cmp.w %d1,%d0
	jle .L3414
	tst.b %d3
	jeq .L3414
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
	jra .L2970
.L3573:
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
	jra .L3179
.L3571:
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
	jls .L3221
	move.l %d0,-1166(%a5)
.L3221:
	move.l -1130(%a5),%d1
	add.l %d7,%d1
	tst.l -1150(%a5)
	jeq .L3289
	move.l -1150(%a5),%d7
	move.l -1122(%a5),-1130(%a5)
	move.l -1130(%a5),%a0
	moveq #0,%d0
	jra .L3219
.L3529:
	tst.w -1064(%a5)
	jeq .L3286
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3195:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3196:
	tst.l %d4
	jeq .L3288
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3574
	cmp.l %a1,%d3
	jeq .L3187
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3196
.L3531:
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
.L3198:
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
.L3201:
	move.w %d3,%d2
	addq.w #1,%d3
	move.w %d4,%a0
	move.w %d1,%d4
	asr.w #4,%d4
	add.w %d5,%d1
	move.w %d3,%d6
	and.w #15,%d6
	jeq .L3295
	cmp.w %a0,%d4
	jne .L3201
.L3295:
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
	jeq .L3203
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jlt .L3575
.L3490:
	move.l -1166(%a5),%d2
.L3576:
	move.w -1066(%a5),%a0
	move.l %a0,-1166(%a5)
	move.l -1130(%a5),%d4
	move.l %d4,%d3
	add.l %d4,%d3
	jra .L3185
.L3575:
	move.w -1150(%a5),%d0
	add.w %d2,%d0
	muls.w %d5,%d0
	move.w %d3,%d7
.L3205:
	move.w %d0,%d1
	add.w %d5,%d0
	eor.w %d0,%d1
	cmp.w #15,%d1
	jhi .L3206
	addq.w #1,%d7
	cmp.w -1094(%a5),%d7
	jne .L3205
	move.l -1166(%a5),%d2
	jra .L3576
.L3206:
	cmp.w -1094(%a5),%d7
	jge .L3490
	move.w -1150(%a5),%d0
	add.w %d7,%d0
	muls.w %d5,%d0
	asr.w #4,%d0
	move.w -1060(%a5),%d1
	add.w %d7,%d1
	muls.w %d5,%d1
	move.w %d0,%d4
	move.w %d7,%d3
	jra .L3201
.L3203:
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait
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
	jge .L3490
	jra .L3575
.L3289:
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
	jls .L3218
	jra .L3572
.L3530:
	move.l -1074(%a5),-1102(%a5)
	moveq #0,%d4
	moveq #0,%d6
	move.l -1166(%a5),%d1
	move.w -1058(%a5),%d7
	subq.w #1,%d7
.L3190:
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
.L3191:
	tst.l %d4
	jeq .L3287
	move.l %d4,%d3
	addq.l #1,%d3
	move.w %d5,%a0
	add.w %d0,%a0
	move.w %a0,%d1
	eor.w %d1,%d0
	cmp.w #15,%d0
	jhi .L3577
	cmp.l %a1,%d3
	jeq .L3187
	move.w %a0,%d0
	move.l %d3,%d4
	jra .L3191
.L3574:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3199:
	move.l -1106(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr memcpy
	addq.l #1,%d6
	move.l %d4,%d1
	lea (12,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3207
	move.l -1166(%a5),%d1
.L3207:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3187
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3196
.L3288:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3199
.L3577:
	move.l -1106(%a5),-(%sp)
	move.l %d4,-(%sp)
	move.l -1190(%a5),%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l %d2,%d0
	move.l %d3,%d4
.L3192:
	pea 5.w
	move.l -1070(%a5),-(%sp)
	move.l %d0,-(%sp)
	move.l -1102(%a5),-(%sp)
	jsr mirror
	addq.l #1,%d6
	move.l %d4,%d1
	lea (16,%sp),%sp
	cmp.l -1166(%a5),%d4
	jcc .L3194
	move.l -1166(%a5),%d1
.L3194:
	move.l -1106(%a5),%d3
	add.l %d3,-1102(%a5)
	cmp.l -1166(%a5),%d4
	jcc .L3187
	move.w %d7,%d0
	add.w %d4,%d0
	muls.w %d5,%d0
	move.l %d1,%a1
	jra .L3191
.L3287:
	move.l %d2,%d0
	moveq #1,%d4
	jra .L3192
.L3261:
	move.w #172,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3578
.L3565:
	addq.w #4,%d0
	move.w %d0,-1134(%a5)
.L2979:
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
.L2980:
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jmi .L3579
.L2981:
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
	jge .L2982
	move.w 10(%a2),%d1
	move.w %d1,%d0
	sub.w %d2,%d0
	jmi .L3580
.L2983:
	cmp.w #9,%d0
	jgt .L2982
	move.l -1106(%a5),%d5
	cmp.w #168,%d2
	jhi .L3581
	addq.w #3,%d2
	lea (-336,%a5),%a2
	move.l %d5,-1106(%a5)
	jra .L2980
.L2982:
	lea (14,%a2),%a2
	cmp.l %a2,%a3
	jeq .L2977
	move.w 8(%a2),%d0
	move.w %d0,%d4
	sub.w %d3,%d4
	jpl .L2981
.L3579:
	move.w %d3,%d4
	sub.w %d0,%d4
	jra .L2981
.L3580:
	move.w %d2,%d0
	sub.w %d1,%d0
	jra .L2983
.L3581:
	addq.w #3,%d2
	move.l -1170(%a5),(%a3)
	move.l -1146(%a5),4(%a3)
	move.w %d3,8(%a3)
	move.w %d2,10(%a3)
	move.b #1,12(%a3)
	addq.l #1,-1122(%a5)
	lea (14,%a3),%a3
	jra .L3578
.L3131:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3563:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3121:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3524:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3089:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3128:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3182:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3133:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3136:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_23
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3139:
	jsr f__RNvNtNtCsjCkq0JRU0h2_4core9panicking11panic_const23panic_const_div_by_zero
.L3515:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3516:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_6
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3117:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_3
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3037:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3040:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2958:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L2954:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3505:
	pea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_37
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L2994:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3102:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3008:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3537:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3076:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3057:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3036:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3161:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3240:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_21
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3237:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_17
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7picture, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7picture
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add:
	subq.l #8,%sp
	movem.l #16188,-(%sp)
	move.l 52(%sp),%a1
	move.l 56(%sp),%a2
	move.l 64(%sp),%a0
	move.b 75(%sp),%d4
.L3583:
	tst.l 68(%sp)
	jeq .L3582
	move.l 2240(%a1),%d3
	move.l 68(%sp),%d2
	add.l %a0,%d2
	move.l %d3,%d1
.L3591:
	addq.l #1,%a0
	cmp.l #1999,%d1
	jhi .L3592
	move.b -1(%a0),%d0
	cmp.b #32,%d0
	jcc .L3593
	moveq #32,%d0
.L3593:
	move.b %d0,(%a1,%d1.l)
	move.l 2240(%a1),%d1
	addq.l #1,%d1
	move.l %d1,2240(%a1)
.L3592:
	cmp.l %d2,%a0
	jne .L3591
	cmp.l %d1,%d3
	jcc .L3582
	move.l 2244(%a1),%d0
	moveq #39,%d2
	cmp.l %d0,%d2
	jcs .L3582
	move.l 60(%sp),%d6
	subq.l #4,%d6
	cmp.l #2000,%d1
	jhi .L3595
	move.l %d1,%a3
	sub.l %d3,%a3
	lea (%a1,%d3.l),%a0
	moveq #1,%d2
	cmp.l 60(%sp),%d2
	jcc .L3587
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	moveq #3,%d2
	cmp.l 60(%sp),%d2
	jcc .L3588
	cmp.l %d6,%d5
	jhi .L3596
.L3590:
	mulu.w #13,%d5
	cmp.l %d6,%d5
	jhi .L3596
	tst.b %d7
	jne .L3597
	cmp.w #0,%a3
	jne .L3621
.L3610:
	move.w #1,%a3
.L3598:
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
	jls .L3582
	moveq #39,%d3
	cmp.l %d0,%d3
	jcs .L3582
.L3594:
	cmp.l #2000,%d1
	jhi .L3595
	move.l %d1,%a3
	sub.l %d2,%a3
	lea (%a1,%d2.l),%a0
	move.b 1(%a2),%d7
	moveq #0,%d5
	move.b %d7,%d5
	cmp.l %d6,%d5
	jhi .L3596
	move.l %d2,%d3
	jra .L3590
.L3582:
	movem.l (%sp)+,#15612
	addq.l #8,%sp
	rts
.L3597:
	cmp.w #0,%a3
	jeq .L3610
	add.l %a1,%d1
	move.l %d1,40(%sp)
	moveq #0,%d2
	clr.l 44(%sp)
	sub.l %a4,%a4
.L3601:
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jhi .L3602
.L3623:
	lea (4,%a2),%a5
.L3603:
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jhi .L3622
.L3604:
	addq.l #1,%a0
	addq.l #1,%a4
	cmp.l 40(%sp),%a0
	jeq .L3598
	move.b (%a0),%d5
	move.b %d5,%d1
	add.b #-32,%d1
	cmp.b %d1,%d7
	jls .L3623
.L3602:
	and.l #255,%d1
	lea 4(%a2,%d1.l),%a5
	cmp.b #32,%d5
	jne .L3603
	move.l %a4,44(%sp)
	moveq #0,%d1
	move.b (%a5),%d1
	move.l %d2,%a5
	lea 1(%a5,%d1.l),%a5
	move.l %a5,%d2
	cmp.w #289,%a5
	jls .L3604
.L3622:
	tst.l 44(%sp)
	jne .L3605
	move.l %a4,44(%sp)
.L3605:
	move.l 44(%sp),%a3
	cmp.w #0,%a3
	jne .L3598
	move.w #1,%a3
	jra .L3598
.L3595:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_39_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3621:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_11
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3596:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3588:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3587:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	.section	.text.f__RINvNtCs6XXWrYARBkb_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_,"ax",@progbits
	.align	2
	.type	f__RINvNtCs6XXWrYARBkb_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, @function
f__RINvNtCs6XXWrYARBkb_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_:
	subq.l #8,%sp
	movem.l #14336,-(%sp)
	move.l 36(%sp),%d2
	move.l 40(%sp),%d3
	move.l 44(%sp),%d4
	move.b 35(%sp),19(%sp)
.L3625:
	moveq #0,%d0
	move.b 27(%sp),%d0
	add.l %d0,%d0
	move.w .L3628(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L3628:
	.word .L3624-.L3628
	.word .L3634-.L3628
	.word .L3633-.L3628
	.word .L3632-.L3628
	.word .L3631-.L3628
	.word .L3630-.L3628
	.word .L3624-.L3628
	.word .L3629-.L3628
	.word .L3624-.L3628
.L3627:
.L3624:
	movem.l (%sp)+,#28
	addq.l #8,%sp
	rts
.L3630:
	pea 201.w
	pea 45.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_27_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 39.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_28_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 41.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_29_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #20,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_30_llvm_17829313658992763309,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
.L3629:
	pea 200.w
	pea 11.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_31_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_12_llvm_17829313658992763309,36(%sp)
.L3646:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
.L3634:
	tst.b 31(%sp)
	jeq .L3645
	pea 203.w
	pea 20.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_9_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 200.w
	pea 10.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_10_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
.L3638:
	pea 206.w
	pea 11.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
.L3647:
	lea (24,%sp),%sp
	move.l #207,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_12_llvm_17829313658992763309,36(%sp)
	jra .L3646
.L3633:
	pea 201.w
	pea 16.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_13_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 202.w
	pea 4.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_14_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	pea 203.w
	pea 4.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_15_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	lea (24,%sp),%sp
	tst.b 19(%sp)
	jeq .L3639
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_17_llvm_17829313658992763309,%d0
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
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_10_llvm_17829313658992763309,36(%sp)
.L3648:
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
.L3632:
	pea 255.w
	pea 39.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_18_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 9.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_19_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	move.l #200,44(%sp)
	moveq #15,%d0
	move.l %d0,40(%sp)
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_20_llvm_17829313658992763309,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
.L3631:
	pea 201.w
	pea 43.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_21_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 45.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_22_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 48.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_23_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	pea 201.w
	pea 47.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_24_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	lea (48,%sp),%sp
	pea 201.w
	pea 38.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_25_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
	lea (24,%sp),%sp
	move.l #201,44(%sp)
	moveq #48,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_26_llvm_17829313658992763309,36(%sp)
	move.l %d4,32(%sp)
	move.l %d3,28(%sp)
	move.l %d2,24(%sp)
	movem.l (%sp)+,#28
	addq.l #8,%sp
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add
.L3645:
	pea 200.w
	pea 5.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_8_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l #f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,38(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	pea 206.w
	pea 11.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 38(%sp),%a0
	jsr (%a0)
	jra .L3647
.L3639:
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_16_llvm_17829313658992763309,%d0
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
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 62(%sp),%a0
	jsr (%a0)
	lea (48,%sp),%sp
	move.l #205,44(%sp)
	moveq #10,%d1
	move.l %d1,40(%sp)
	move.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_10_llvm_17829313658992763309,36(%sp)
	jra .L3648
	.size	f__RINvNtCs6XXWrYARBkb_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_, .-f__RINvNtCs6XXWrYARBkb_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open:
	link.w %a5,#-540
	movem.l #16186,-(%sp)
	move.b 15(%a5),%d2
.L3650:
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
	jne .L3763
.L3652:
	movem.l -580(%a5),#23804
	unlk %a5
	rts
.L3763:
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
	jsr f__RINvNtCs6XXWrYARBkb_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea (24,%sp),%sp
	cmp.b #6,%d2
	jeq .L3653
	cmp.b #8,%d2
	jne .L3652
	pea 255.w
	pea 18.w
	pea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_21
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	lea (24,%sp),%sp
	moveq #2,%d0
	cmp.l 40(%a4),%d0
	jcc .L3654
	move.l 36(%a4),%a0
	move.b 2(%a0),%d4
	jeq .L3652
	and.l #255,%d4
	moveq #0,%d2
	lea f__RNvMs_NtCs1s9qtl0SGuZ_9adv_parts5panelNtB4_8Pictures8language,%a2
.L3657:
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
	jeq .L3652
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
	jne .L3657
	jra .L3652
.L3653:
	lea g__RNvNtCs6XXWrYARBkb_10amiga_game5check5RIGHT,%a2
	sub.l %a6,%a6
	clr.l -504(%a5)
.L3658:
	pea 14.w
	move.l %a6,-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game5check5ASKED,%a0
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
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game5check5ASKED,%a0
	move.l (%a0),%d2
	tst.l %d2
	jeq .L3726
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
	jne .L3660
	moveq #-1,%d5
	cmp.l %d2,%d5
	jne .L3660
	move.l %d4,%d0
	add.l %d3,%d0
	lsl.l #5,%d4
	sub.l %d0,%d4
	moveq #1,%d0
	move.l %d0,-540(%a5)
	clr.l -536(%a5)
.L3661:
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
	jmi .L3666
.L3772:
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
	jlt .L3668
.L3773:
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
	jne .L3658
.L3774:
	moveq #0,%d3
	clr.l -536(%a5)
	move.l #memset,%d4
	lea (-160,%a5),%a0
	move.l %a0,-532(%a5)
	move.l %a4,-508(%a5)
.L3670:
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
.L3671:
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
.L3672:
	move.b %d0,%d1
	addq.b #1,%d0
	eor.b #90,%d1
	move.b %d1,(%a0)
	addq.l #1,%a0
	cmp.b #-96,%d0
	jne .L3672
	move.l %d3,%d0
	add.l %d6,%d0
	cmp.l #160,%d0
	jhi .L3674
	cmp.l %d6,%d0
	jcs .L3674
	cmp.l -524(%a5),%d2
	jhi .L3764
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
.L3677:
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
	jne .L3678
	addq.l #1,%d1
	addq.l #1,%a2
	cmp.l #160,%d1
	jne .L3677
.L3679:
	cmp.w #160,%a6
	jhi .L3765
	move.l %d3,-(%sp)
	move.l %d3,-(%sp)
	move.l %a3,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	lea (12,%sp),%sp
	tst.l %d3
	jne .L3766
.L3681:
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3671
.L3776:
	addq.l #1,%d3
	moveq #70,%d0
	cmp.l %d3,%d0
	jne .L3670
	move.l -508(%a5),%a4
	move.l -536(%a5),%d0
	add.l -504(%a5),%d0
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+220
	lea stack,%a0
	moveq #0,%d0
.L3673:
	move.l (%a0),%d1
	cmp.l #1526618028,%d1
	jne .L3767
	addq.l #1,%d0
	addq.l #4,%a0
	cmp.l #2560,%d0
	jne .L3673
	move.w #10240,%d0
.L3686:
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a2
	move.l 40(%a2),%d0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 44(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25,%a0
	moveq #0,%d1
.L3687:
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jne .L3688
.L3693:
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3768
.L3689:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3702
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a3
	jsr (%a3)
	move.l 52(%a2),%d0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_27,-424(%a5)
	moveq #14,%d5
	move.l %d5,-420(%a5)
	move.l %d0,%d3
	sub.l 56(%a2),%d3
	move.l %d3,-416(%a5)
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_26,-412(%a5)
	moveq #9,%d6
	move.l %d6,-408(%a5)
	move.l %d0,-404(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #14,%d0
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_27,%a0
	moveq #0,%d1
.L3695:
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3696
.L3701:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3769
.L3697:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3702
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
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a2
	move.w 168(%a2),%d3
	move.w 152(%a2),%d1
	clr.l -260(%a5)
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_28,%a1
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_28+38,%d4
	lea (24,%sp),%sp
	moveq #0,%d0
.L3703:
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L3704
	lea (%a5,%d0.l),%a0
	move.b (%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3704:
	addq.l #1,%a1
	cmp.l %d4,%a1
	jne .L3703
	tst.w %d1
	jne .L3705
	moveq #1,%d1
.L3705:
	move.w %d1,-(%sp)
	clr.w -(%sp)
	mulu.w #50,%d3
	move.l %d3,-(%sp)
	jsr __udivsi3
	addq.l #4,%sp
	move.l %d0,(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l -260(%a5),%d0
	addq.l #8,%sp
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L3702
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w 184(%a2),%d1
	move.w g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+226,%d0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_29,-448(%a5)
	moveq #25,%d3
	move.l %d3,-444(%a5)
	and.l #65535,%d1
	move.l %d1,-440(%a5)
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_30,-436(%a5)
	moveq #12,%d4
	move.l %d4,-432(%a5)
	and.l #65535,%d0
	move.l %d0,-428(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #25,%d0
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_29,%a0
	moveq #0,%d1
.L3706:
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3707
.L3712:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3770
.L3708:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3702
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
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5count
	move.w g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+222,%a0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_31,-376(%a5)
	moveq #17,%d5
	move.l %d5,-372(%a5)
	move.l %d0,-368(%a5)
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_32,-364(%a5)
	moveq #4,%d6
	move.l %d6,-360(%a5)
	move.l %d1,-356(%a5)
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_33,-352(%a5)
	moveq #14,%d7
	move.l %d7,-348(%a5)
	moveq #0,%d0
	move.w %a0,%d0
	move.l %d0,-344(%a5)
	clr.l -260(%a5)
	lea (-376,%a5),%a2
	lea (36,%a2),%a6
	lea (28,%sp),%sp
.L3713:
	move.l 4(%a2),%d0
	jne .L3714
.L3718:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	lea (12,%a2),%a2
	addq.l #8,%sp
	cmp.l %a2,%a6
	jne .L3713
	move.l -260(%a5),%d0
	moveq #80,%d4
	cmp.l %d0,%d4
	jcs .L3702
	pea 201.w
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l -512(%a5),%a0
	move.l (%a0),-(%sp)
	move.l (%a4),-(%sp)
	move.l -516(%a5),-(%sp)
	jsr (%a3)
	move.w g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+220,%d1
	move.w g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+224,%d0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_34,-472(%a5)
	moveq #12,%d3
	move.l %d3,-468(%a5)
	and.l #65535,%d1
	move.l %d1,-464(%a5)
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_35,-460(%a5)
	moveq #22,%d4
	move.l %d4,-456(%a5)
	and.l #65535,%d0
	move.l %d0,-452(%a5)
	clr.l -260(%a5)
	lea (24,%sp),%sp
	moveq #2,%d3
	moveq #12,%d0
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_34,%a0
	moveq #0,%d1
.L3719:
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jne .L3720
.L3725:
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jne .L3771
.L3721:
	move.l -260(%a5),%d0
	moveq #80,%d5
	cmp.l %d0,%d5
	jcs .L3702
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
.L3726:
	clr.l -540(%a5)
	moveq #0,%d4
	moveq #32,%d7
	move.l %d7,-536(%a5)
.L3659:
	tst.l %d3
	jne .L3661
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
	jpl .L3772
.L3666:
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
	jge .L3773
.L3668:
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
	jne .L3658
	jra .L3774
.L3660:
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
	jeq .L3662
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
	jeq .L3663
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w %d3,%a0
	move.l %a0,-(%sp)
	jsr __modsi3
	addq.l #8,%sp
	add.l %d0,%d5
.L3663:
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
	jra .L3659
.L3662:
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
	jra .L3659
.L3766:
	move.l %a3,%d1
	add.l %d3,%d1
.L3682:
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jne .L3775
.L3683:
	addq.l #1,%a3
	cmp.l %d1,%a3
	jeq .L3681
	move.b (%a3),%d0
	cmp.b %d0,%d3
	jeq .L3683
.L3775:
	addq.l #1,-536(%a5)
	addq.l #8,%a4
	cmp.l -532(%a5),%a4
	jne .L3671
	jra .L3776
.L3678:
	addq.l #1,-536(%a5)
	jra .L3679
.L3767:
	lsl.w #2,%d0
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+222
	move.l %a5,%d2
	add.l #-340,%d2
	pea 80.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	move.l 8(%a5),%a0
	move.l 530(%a0),%a2
	move.l 40(%a2),%d0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25,-400(%a5)
	moveq #13,%d7
	move.l %d7,-396(%a5)
	move.l %d0,%d3
	sub.l 44(%a2),%d3
	move.l %d3,-392(%a5)
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_26,-388(%a5)
	moveq #9,%d1
	move.l %d1,-384(%a5)
	move.l %d0,-380(%a5)
	clr.l -260(%a5)
	lea (12,%sp),%sp
	moveq #2,%d3
	moveq #13,%d0
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25,%a0
	moveq #0,%d1
	jra .L3687
.L3688:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3691:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3692
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3692:
	cmp.l %d1,%a0
	jne .L3691
	move.l 8(%a3),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3689
.L3768:
	move.l -388(%a5),%a0
	move.l -384(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-400,%a5),%a3
	add.l %d1,%a3
	tst.l %d0
	jeq .L3693
	jra .L3688
.L3696:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3699:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3700
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3700:
	cmp.l %d1,%a0
	jne .L3699
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3697
.L3769:
	move.l -412(%a5),%a0
	move.l -408(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-424,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3701
	jra .L3696
.L3707:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3710:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3711
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3711:
	cmp.l %d1,%a0
	jne .L3710
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3708
.L3770:
	move.l -436(%a5),%a0
	move.l -432(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-448,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3712
	jra .L3707
.L3714:
	move.l (%a2),%a1
	move.l %a1,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3716:
	addq.l #1,%a1
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L3717
	lea (%a5,%d0.l),%a0
	move.b -1(%a1),-340(%a0)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3717:
	cmp.l %d1,%a1
	jne .L3716
	jra .L3718
.L3720:
	move.l %a0,%d1
	add.l %d0,%d1
	move.l -260(%a5),%d0
.L3723:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L3724
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-340(%a1)
	move.l -260(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-260(%a5)
.L3724:
	cmp.l %d1,%a0
	jne .L3723
	move.l 8(%a2),-(%sp)
	move.l %d2,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	addq.l #8,%sp
	subq.l #1,%d3
	jeq .L3721
.L3771:
	move.l -460(%a5),%a0
	move.l -456(%a5),%d0
	moveq #1,%d3
	moveq #12,%d1
	lea (-472,%a5),%a2
	add.l %d1,%a2
	tst.l %d0
	jeq .L3725
	jra .L3720
.L3765:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L3764:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L3674:
	pea -340(%a5)
	jsr f__RNvMsc_NtNtCsjCkq0JRU0h2_4core5slice5indexNtB5_10RangeError6report
.L3654:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3702:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	.section	.text.f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, @function
f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a1
	move.l 20(%sp),%a0
	move.l 24(%sp),%d0
.L3778:
	moveq #6,%d1
	cmp.l %d0,%d1
	jcc .L3779
	move.b 6(%a0),%d4
	move.l %d0,%d1
	subq.l #7,%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L3779
	move.b 7(%a0),%d3
	move.b 8(%a0),%d2
	moveq #15,%d1
	cmp.l %d0,%d1
	jcc .L3784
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
.L3779:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3784:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head, .-f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game:
	link.w %a5,#-24
	movem.l #16186,-(%sp)
	move.l 12(%a5),%a4
	move.b 19(%a5),-17(%a5)
.L3786:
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
	moveq #0,%d4
	move.l %a0,-22(%a5)
.L3787:
	move.l -22(%a5),%a0
	move.l (%a0),%d0
	addq.l #4,-22(%a5)
	tst.l %d0
	jeq .L3789
	move.b %d4,34(%a4)
	move.w #0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+2
	move.b (%a2),%d1
	cmp.b #2,%d1
	jeq .L3790
	tst.l 2(%a2)
	jne .L3790
	move.w #2,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+4
.L3795:
	cmp.b #1,%d1
	jeq .L3814
.L3789:
	addq.l #1,%d4
	addq.l #6,%a2
	cmp.l -22(%a5),%a3
	jne .L3787
	tst.l 2(%a4)
	jne .L3815
.L3788:
	move.l 8(%a5),%a0
	clr.w %d7
	move.b 136(%a0),%d7
	clr.b %d0
.L3792:
	move.w %d7,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+14
	movem.l -64(%a5),#23804
	unlk %a5
	rts
.L3790:
	move.w #2,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+4
	move.l -22(%a5),%a0
	move.l -4(%a0),%d1
	sne %d0
	ext.w %d0
	neg.w %d0
	move.w %d0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+4
	tst.l %d1
	jeq .L3789
	move.w #0,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+18
	move.l -4(%a0),%d5
	jeq .L3789
	move.l 8(%a5),%a0
	move.l 128(%a0),-16(%a5)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #5632,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l #512,%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l %d0,%d3
	jne .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #11264,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #16896,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #22528,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	cmp.l #512,%d0
	jne .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #28160,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l #512,%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l %d0,%d3
	jne .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #33792,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #39424,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,-12(%a5)
	cmp.l #512,%d0
	jne .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l #45056,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L3789
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d5,%d1
	move.l -16(%a5),%d2
	move.l -12(%a5),%d3
	jsr -42(%a6)
	move.l %d0,%d2
	cmp.l #512,%d0
	jne .L3789
	move.l 8(%a5),%a0
	move.l 124(%a0),-(%sp)
	move.l 120(%a0),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -8(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l -16(%a5),-(%sp)
	move.l %a4,-(%sp)
	jsr f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game
	lea (28,%sp),%sp
	cmp.l #65535,%d0
	jhi .L3789
	move.l %d0,%d1
	lsr.l #8,%d1
	move.w %d0,(%a2)
	clr.l 2(%a2)
	cmp.b #1,%d1
	jne .L3789
	jra .L3814
.L3815:
	clr.b 34(%a4)
	move.l 8(%a5),%a0
	clr.w %d7
	move.b 136(%a0),%d7
	clr.b %d0
	jra .L3792
.L3814:
	move.b -17(%a5),%d0
	cmp.b 1(%a2),%d0
	jne .L3789
	move.l 8(%a5),%a0
	move.b %d0,136(%a0)
	moveq #1,%d0
	move.w %d7,g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+14
	movem.l -64(%a5),#23804
	unlk %a5
	rts
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game:
	lea (-32,%sp),%sp
	movem.l #8244,-(%sp)
	move.l %a0,%a2
	move.l 52(%sp),%a5
	move.b 71(%sp),18(%sp)
.L3817:
	move.l 60(%sp),-(%sp)
	move.l 124(%a5),-(%sp)
	move.l 120(%a5),-(%sp)
	lea (44,%sp),%a3
	move.l %a3,-(%sp)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b 61(%sp),%d2
	moveq #0,%d0
	move.b %d2,%d0
	move.l %d0,-(%sp)
	move.l 76(%sp),-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game
	lea (28,%sp),%sp
	tst.b %d0
	jeq .L3820
	move.l 32(%sp),22(%sp)
	tst.b 18(%sp)
	jne .L3821
	move.l 36(%sp),18(%sp)
	clr.b 27(%sp)
	btst #0,46(%sp)
	jeq .L3821
	moveq #0,%d0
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
.L3818:
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3820:
	moveq #2,%d0
	move.b %d0,(%a2)
	move.b %d2,1(%a2)
	move.l %a2,%d0
	movem.l (%sp)+,#11268
	lea (32,%sp),%sp
	rts
.L3821:
	move.l 22(%sp),18(%sp)
	move.b #1,27(%sp)
	moveq #0,%d0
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
	jra .L3818
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5begin_llvm_7888348155677097914,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5begin_llvm_7888348155677097914, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5begin_llvm_7888348155677097914:
	link.w %a5,#-24
	movem.l #12346,-(%sp)
	move.l %a0,%a2
	move.l 16(%a5),%d2
.L3826:
	move.l %d2,-(%sp)
	move.l 8(%a5),%a4
	move.l 130(%a4),-(%sp)
	move.l 126(%a4),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -12(%a5),%a0
	move.b -6(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #5,%d1
	jeq .L3827
	cmp.b #10,%d1
	jeq .L3827
	sub.l %a1,%a1
.L3828:
	moveq #62,%d3
	cmp.l %d2,%d3
	jcs .L3829
	move.w %d2,%d0
	ext.l %d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l #146,%d0
	move.l 8(%a5),%a3
	add.l %d0,%a3
	tst.l (%a3)
	jeq .L3872
.L3831:
	move.l 8(%a5),%a6
	move.b #1,402(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jeq .L3836
.L3873:
	move.b -17(%a5),-23(%a5)
.L3837:
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3827:
	move.b -2(%a5),%d0
	and.b #1,%d0
	move.w %d0,%a1
	jeq .L3828
	move.l -16(%a5),%a0
	jra .L3828
.L3872:
	move.l %a0,%d0
	addq.l #7,%d0
	and.w #65528,%d0
	cmp.b #8,%d1
	jeq .L3833
	cmp.b #9,%d1
	jeq .L3833
	move.l 12(%a5),%a4
	move.l 56(%a4),%a0
	move.l 52(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3834
	move.l 12(%a5),%a6
	move.l 48(%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,56(%a6)
	tst.l %d1
	jeq .L3834
.L3869:
	move.l %d1,%d0
	add.l %a0,%d0
.L3838:
	move.l %d0,(%a3)
.L3874:
	move.l 8(%a5),%a6
	move.b #1,402(%a6)
	move.l %a1,%d0
	and.l #1,%d0
	move.l %d0,-(%sp)
	move.l (%a3),-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	pea 6(%a6)
	lea (-18,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game
	move.b -18(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L3873
.L3836:
	move.l 8(%a5),%a4
	move.w #1,(%a4)
	move.l %d2,2(%a4)
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3833:
	move.l 12(%a5),%a6
	move.l 44(%a6),%a0
	move.l 40(%a6),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3839
	move.l 12(%a5),%a6
	move.l 36(%a6),%d1
	lea (%a0,%d0.l),%a4
	move.l %a4,44(%a6)
	tst.l %d1
	jne .L3869
.L3839:
	move.l 12(%a5),%a6
	move.l 48(%a6),%d1
	cmp.l #2097151,%d1
	jhi .L3841
	move.l 56(%a6),%a0
	move.l 52(%a6),%d3
	sub.l %a0,%d3
	cmp.l %d0,%d3
	jcs .L3841
	add.l %a0,%d0
	move.l %d0,56(%a6)
	tst.l %d1
	jne .L3869
.L3841:
	add.l 8(%a5),%d2
	move.l %d2,%a0
	move.b #2,403(%a0)
	clr.b %d0
	move.b %d0,(%a2)
	move.b -23(%a5),1(%a2)
	move.l %a2,%d0
	movem.l -48(%a5),#23564
	unlk %a5
	rts
.L3834:
	move.l 12(%a5),%a4
	move.l 44(%a4),%a0
	move.l 40(%a4),%d1
	sub.l %a0,%d1
	cmp.l %d0,%d1
	jcs .L3841
	move.l 12(%a5),%a4
	move.l 36(%a4),%d1
	add.l %a0,%d0
	move.l %d0,44(%a4)
	tst.l %d1
	jeq .L3841
	move.l %d1,%d0
	add.l %a0,%d0
	move.l %d0,(%a3)
	jra .L3874
.L3829:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5begin_llvm_7888348155677097914, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5begin_llvm_7888348155677097914
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle:
	link.w %a5,#-60
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%a5),%a2
.L3876:
	tst.w (%a2)
	jne .L3877
	move.l 126(%a2),-52(%a5)
	move.l 130(%a2),-48(%a5)
	moveq #9,%d0
	cmp.l -48(%a5),%d0
	jcc .L3878
	move.l -52(%a5),%a0
	move.b 9(%a0),%d0
	jne .L3922
.L3879:
	clr.b 402(%a2)
.L3900:
.L3875:
	move.l -68(%a5),%d2
	move.l -64(%a5),%a2
	unlk %a5
	rts
.L3922:
	and.l #255,%d0
	move.l %d0,-44(%a5)
	lea (466,%a2),%a0
	move.l %a0,-56(%a5)
	move.l %d0,%d1
	subq.l #1,%d1
	clr.l -60(%a5)
.L3881:
	move.l -60(%a5),%d2
	addq.l #1,-60(%a5)
	move.b (%a0),%d0
	addq.l #1,%a0
	and.l #255,%d0
	cmp.l %d0,%d2
	jeq .L3923
.L3883:
	cmp.l %d2,%d1
	jeq .L3879
.L3882:
	moveq #63,%d0
	cmp.l -60(%a5),%d0
	jne .L3881
.L3888:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_4_llvm_7888348155677097914
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3923:
	tst.b -64(%a0)
	jne .L3883
	move.l %d2,-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -6(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L3901
	cmp.b #9,%d0
	jne .L3924
	btst #0,144(%a2)
	jeq .L3902
	move.b -5(%a5),%d0
	cmp.b 145(%a2),%d0
	jeq .L3903
.L3902:
	moveq #3,%d0
	move.l %d0,-40(%a5)
.L3884:
	move.l -60(%a5),%a0
	cmp.l -44(%a5),%a0
	jcc .L3886
	move.b 144(%a2),%d0
	and.b #1,%d0
	move.b %d0,-36(%a5)
	move.b 145(%a2),-35(%a5)
	move.l -56(%a5),%a0
	add.l -60(%a5),%a0
	move.l %a0,-56(%a5)
.L3887:
	moveq #63,%d0
	cmp.l -60(%a5),%d0
	jeq .L3888
	move.l -56(%a5),%a0
	move.b (%a0),%d0
	addq.l #1,-56(%a5)
	and.l #255,%d0
	cmp.l -60(%a5),%d0
	jeq .L3925
.L3889:
	addq.l #1,-60(%a5)
	move.l -44(%a5),%d0
	cmp.l -60(%a5),%d0
	jne .L3887
.L3886:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	cmp.l 398(%a2),%d0
	jcs .L3875
	move.l %d2,-(%sp)
	move.l 12(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-34,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5begin_llvm_7888348155677097914
	lea (12,%sp),%sp
	cmp.b #-1,-34(%a5)
	jeq .L3875
	moveq #62,%d0
	cmp.l %d2,%d0
	jcs .L3898
	lea (%a2,%d2.l),%a0
	tst.b 403(%a0)
	jne .L3875
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	add.l #150,%d0
	move.l %d0,398(%a2)
.L3895:
	move.l -68(%a5),%d2
	move.l -64(%a5),%a2
	unlk %a5
	rts
.L3877:
	pea 1024.w
	move.l 12(%a5),-(%sp)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914
	lea (12,%sp),%sp
	cmp.b #-1,-16(%a5)
	jeq .L3875
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	add.l #150,%d0
	move.l %d0,398(%a2)
	move.l -68(%a5),%d2
	move.l -64(%a5),%a2
	unlk %a5
	rts
.L3924:
	moveq #2,%d0
	move.l %d0,-40(%a5)
	jra .L3884
.L3925:
	move.l -56(%a5),%a0
	tst.b -64(%a0)
	jne .L3889
	move.l -60(%a5),-(%sp)
	move.l -48(%a5),-(%sp)
	move.l -52(%a5),-(%sp)
	pea -32(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.b -22(%a5),%d0
	move.l -40(%a5),%d1
	lea (16,%sp),%sp
	cmp.b #8,%d0
	jeq .L3904
	cmp.b #9,%d0
	jne .L3905
	tst.b -36(%a5)
	jeq .L3907
	move.b -35(%a5),%d0
	cmp.b -21(%a5),%d0
	jeq .L3926
.L3907:
	moveq #3,%d0
.L3892:
	move.l %d0,-40(%a5)
	cmp.l %d0,%d1
	jge .L3889
	move.l %d1,-40(%a5)
	addq.l #1,-60(%a5)
	move.l -44(%a5),%d0
	cmp.l -60(%a5),%d0
	jne .L3887
	jra .L3886
.L3903:
	clr.l -40(%a5)
	jra .L3884
.L3926:
	moveq #0,%d0
.L3890:
	cmp.l -40(%a5),%d0
	jge .L3892
	move.l -60(%a5),%d2
	jra .L3892
.L3901:
	moveq #1,%d1
	move.l %d1,-40(%a5)
	jra .L3884
.L3905:
	moveq #2,%d0
	jra .L3890
.L3904:
	moveq #1,%d0
	jra .L3890
.L3898:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3878:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need:
	lea (-16,%sp),%sp
	move.l %a5,-(%sp)
.L3928:
	moveq #0,%d0
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.b 47(%sp),%d0
	move.l %d0,-(%sp)
	move.l 40(%sp),-(%sp)
	lea (30,%sp),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914
	lea (16,%sp),%sp
	btst #0,15(%sp)
	jeq .L3929
	move.l 16(%sp),%a5
	moveq #62,%d0
	cmp.l %a5,%d0
	jcs .L3951
	move.l %a5,%d0
	add.l #403,%d0
	add.l 28(%sp),%d0
	move.l %d0,6(%sp)
.L3933:
	move.l 6(%sp),%a0
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L3934
	cmp.b #2,%d0
	jeq .L3935
	move.l 28(%sp),%a0
	tst.w (%a0)
	jne .L3952
	move.l %a5,-(%sp)
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (24,%sp),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5begin_llvm_7888348155677097914
	lea (12,%sp),%sp
	cmp.b #-1,12(%sp)
	jeq .L3933
	move.l 24(%sp),%a0
	move.w 12(%sp),4(%a0)
	moveq #0,%d0
.L3943:
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3929:
	move.l 24(%sp),%a0
	move.w #256,4(%a0)
	moveq #0,%d0
	jra .L3943
.L3934:
	move.l %a5,-(%sp)
	move.l 32(%sp),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914
	addq.l #8,%sp
	tst.l %d0
	jeq .L3953
	move.l 24(%sp),%a0
	move.l %d1,4(%a0)
	move.l 24(%sp),%a0
	move.l %d0,(%a0)
	move.l (%sp)+,%a5
	lea (16,%sp),%sp
	rts
.L3935:
	move.l 24(%sp),%a0
	clr.b 4(%a0)
	moveq #0,%d0
	jra .L3943
.L3952:
	pea 11264.w
	move.l 36(%sp),-(%sp)
	move.l 36(%sp),-(%sp)
	lea (22,%sp),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914
	lea (12,%sp),%sp
	cmp.b #-1,10(%sp)
	jeq .L3933
	move.l 24(%sp),%a0
	move.w 10(%sp),4(%a0)
	moveq #0,%d0
	jra .L3943
.L3953:
	move.l 24(%sp),%a0
	move.b #1,4(%a0)
	moveq #0,%d0
	jra .L3943
.L3951:
	pea g_anon_ad8672506e606b5dbb3ac90e360a56fb_8_llvm_7888348155677097914
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need
	.section	.text.f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead,"ax",@progbits
	.align	2
	.type	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead, @function
f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map4lead:
	lea (-692,%sp),%sp
	movem.l #16190,-(%sp)
	move.l 740(%sp),%a6
	move.l 752(%sp),58(%sp)
	move.l 756(%sp),62(%sp)
.L3955:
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
	jeq .L3989
.L3954:
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L3989:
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
	jeq .L3954
	move.l 50(%sp),78(%sp)
	moveq #64,%d0
	cmp.l 50(%sp),%d0
	jcc .L3957
	moveq #64,%d0
	move.l %d0,78(%sp)
.L3957:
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
.L3958:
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
	jne .L3958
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
.L3959:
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
.L3956:
.L3960:
	cmp.l %d3,%d4
	jls .L3961
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d4,%d0
	jcc .L3961
	move.l (%a2),%d0
	addq.l #4,%a2
	moveq #0,%d2
	move.b (%a4,%d3.l),%d2
	lsl.l #8,%d2
	or.b 1(%a4,%d3.l),%d2
	add.l (%a5),%d0
	add.l %d0,%d2
	cmp.l %d7,%d2
	jcc .L3966
	cmp.l %d5,%d6
	jeq .L3964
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
	jcc .L3965
	move.l (%a6),%a0
	cmp.b #-1,(%a0,%d0.l)
	jeq .L3966
.L3964:
	move.b 96(%sp,%d5.l),%d0
	jeq .L3990
	cmp.b #1,%d0
	jeq .L3970
.L3966:
	addq.l #1,%d6
	addq.l #2,%d3
	addq.l #1,%a3
	cmp.l 50(%sp),%a2
	jne .L3960
	addq.l #1,%d5
	addq.l #4,%a5
	move.l 88(%sp),%d0
	add.l %d0,66(%sp)
	cmp.l 78(%sp),%d5
	jne .L3959
	moveq #-1,%d0
	cmp.l %d7,%d0
	sne %d3
	neg.b %d3
	move.b %d3,%d0
	movem.l (%sp)+,#31996
	lea (692,%sp),%sp
	rts
.L3990:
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
	jeq .L3969
	move.b #1,96(%sp,%d5.l)
.L3970:
	move.b (%a3),%d0
	jeq .L3991
	cmp.b #1,%d0
	jne .L3966
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3966
.L3969:
	move.b #2,96(%sp,%d5.l)
	jra .L3966
.L3991:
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
	jeq .L3992
	move.b #1,(%a3)
	move.l 760(%sp),%a0
	move.b 83(%sp),18(%a0)
	move.b %d6,19(%a0)
	move.l %d2,%d7
	jra .L3966
.L3992:
	move.b #2,(%a3)
	jra .L3966
.L3961:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L3965:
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
.L3994:
	move.l 12(%a5),%a0
	tst.l 4(%a0)
	jeq .L4014
	move.l 12(%a5),%a1
	move.l (%a1),%a0
	tst.b (%a0)
	jne .L3996
.L3999:
	clr.w -20(%a5)
	clr.w -18(%a5)
	clr.w -16(%a5)
	move.w #1,-14(%a5)
	move.w %d3,-12(%a5)
	move.w %d4,-10(%a5)
	clr.w -8(%a5)
	move.w #-1,-2(%a5)
	lea (-20,%a5),%a2
.L3997:
	move.l 8(%a5),%a0
	move.l (%a2),(%a0)
	move.l -16(%a5),4(%a0)
	move.l -12(%a5),8(%a0)
	move.l -8(%a5),12(%a0)
	move.l -4(%a5),16(%a0)
	movem.l -112(%a5),#1052
	unlk %a5
	rts
.L3996:
	move.w -88(%a5),-(%sp)
	clr.w -(%sp)
	move.w -92(%a5),-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map2on,%a2
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L4015
	clr.w -84(%a5)
.L3998:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.l 12(%a5),-(%sp)
	jsr (%a2)
	lea (12,%sp),%sp
	tst.b %d0
	jne .L4016
.L4006:
	st -81(%a5)
	lea (-20,%a5),%a2
.L4000:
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
	jeq .L4003
	moveq #0,%d0
	move.w -88(%a5),%d0
	move.l %d0,-88(%a5)
	move.w -92(%a5),%d0
	move.l %d0,-92(%a5)
	move.l 12(%a5),-96(%a5)
	move.w %d3,-72(%a5)
	move.w %d4,-70(%a5)
.L4004:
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
	jne .L3997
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
	jne .L4004
.L4003:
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
.L4016:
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
	jne .L3997
	move.w -12(%a5),-76(%a5)
	move.w -10(%a5),-74(%a5)
	move.b -1(%a5),-81(%a5)
	jra .L4000
.L4015:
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
	jeq .L3999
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
	jeq .L4006
	jra .L4016
.L4014:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route, .-f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map5route
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309:
	movem.l #15392,-(%sp)
	move.l 24(%sp),%a2
.L4018:
	move.l 28(%sp),%d1
	addq.l #6,%d1
	move.l 2244(%a2),%d5
	move.l %d1,%d0
	cmp.l %d1,%d5
	jcc .L4019
	move.l %d5,%d0
.L4019:
	move.l 28(%sp),%d4
	addq.l #1,%d4
	cmp.l %d1,%d5
	jls .L4017
	cmp.l %d0,%d4
	jcc .L4017
.L4022:
	move.l %d0,%a0
	add.l %d0,%a0
	add.l %d0,%a0
	add.l %a0,%a0
	move.l %a2,%d1
	add.l #2000,%d1
	add.l %d1,%a0
	moveq #39,%d1
	cmp.l %d0,%d1
	jcs .L4023
.L4027:
	move.w (%a0),%a1
	move.w 2(%a0),%d1
	moveq #0,%d2
	move.w %a1,%d2
	moveq #0,%d3
	move.w %d1,%d3
	cmp.w %a1,%d1
	jcs .L4024
	cmp.w #2000,%d1
	jhi .L4024
	cmp.l %d2,%d3
	jeq .L4039
	cmp.b #32,(%a2,%d2.l)
	jne .L4017
	subq.l #1,%d0
	subq.l #6,%a0
	cmp.l %d5,%d0
	jcc .L4017
	cmp.l %d4,%d0
	jhi .L4027
.L4017:
	movem.l (%sp)+,#1084
	rts
.L4023:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4039:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_40_llvm_17829313658992763309
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4024:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_42_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear:
	lea (-28,%sp),%sp
	movem.l #8230,-(%sp)
.L4041:
	clr.l -(%sp)
	moveq #0,%d0
	move.b 59(%sp),%d0
	move.l %d0,-(%sp)
	pea 8.w
	move.l 60(%sp),-(%sp)
	lea (54,%sp),%a5
	move.l %a5,%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914
	lea (16,%sp),%sp
	btst #0,39(%sp)
	jne .L4063
.L4043:
.L4040:
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4063:
	move.l 40(%sp),-(%sp)
	move.l 52(%sp),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914
	addq.l #8,%sp
	move.l %d0,%a2
	move.l %d1,18(%sp)
	cmp.w #0,%a2
	jeq .L4040
	moveq #4,%d1
	move.l %d1,38(%sp)
	move.l 38(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	btst #0,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+202
	jeq .L4044
	moveq #3,%d1
	cmp.l 18(%sp),%d1
	jcc .L4064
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
	jhi .L4065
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
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+28,%d1
	jeq .L4052
	move.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+42,%a0
	clr.w %d2
	cmp.w %a0,%d2
	jeq .L4053
	sub.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+24,%d1
	sub.w g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+38,%a0
	cmp.w %a0,%d1
	jhi .L4066
	sub.l %a5,%a5
	lea (16,%a5),%a5
.L4047:
.L4050:
	tst.b %d0
	jeq .L4054
.L4067:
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
.L4051:
	add.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER,%a5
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
.L4044:
	moveq #4,%d0
	move.l %d0,34(%sp)
	lea (34,%sp),%a0
	move.l 34(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	movem.l (%sp)+,#25604
	lea (28,%sp),%sp
	rts
.L4052:
	move.w #16,%a5
	tst.b %d0
	jne .L4067
.L4054:
	moveq #2,%d0
	move.l #__udivsi3,30(%sp)
	add.l #g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER,%a5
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
	jra .L4044
.L4053:
	move.w #30,%a5
	jra .L4050
.L4066:
	move.w #14,%a5
	lea (16,%a5),%a5
	jra .L4050
.L4064:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4065:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914:
	link.w %a5,#-20
	movem.l #14338,-(%sp)
	move.l 16(%a5),%a0
	move.l 20(%a5),%d1
.L4069:
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L4070
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 2(%a0,%d0.l),%d4
	jne .L4071
	move.l 8(%a5),%a0
	move.w #255,2(%a0)
	move.w #2,(%a0)
	movem.l -36(%a5),#16412
	unlk %a5
	rts
.L4072:
.L4071:
	move.l 12(%a5),%a0
	move.l (%a0),-16(%a5)
	move.l 4(%a0),-20(%a5)
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	move.l %d0,%d2
	add.l %d0,%d2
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
	jlt .L4073
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a0
	move.l (%a0),%a6
	move.l %d4,%d1
	move.l -16(%a5),%d2
	move.l -20(%a5),%d3
	jsr -42(%a6)
	cmp.l -20(%a5),%d0
	jeq .L4078
.L4073:
	move.l 8(%a5),%a0
	clr.w (%a0)
	movem.l -36(%a5),#16412
	unlk %a5
	rts
.L4078:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l -20(%a5),-(%sp)
	move.l -16(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game
	move.l -8(%a5),%d1
	lea (16,%sp),%sp
	sne %d0
	ext.w %d0
	tst.l %d1
	jeq .L4074
	move.l -12(%a5),%d1
.L4074:
	neg.w %d0
	move.l 8(%a5),%a0
	move.w %d0,(%a0)
	move.l %d1,2(%a0)
	movem.l -36(%a5),#16412
	unlk %a5
	rts
.L4070:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914:
	link.w %a5,#-20
	move.l %d2,-(%sp)
.L4080:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	move.l 16(%a5),-(%sp)
	jsr f__RINvNtCs54UWyXZgFMc_10amiga_bare5parts5whichNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game
	move.l %d0,%d1
	lsr.l #8,%d1
	lea (16,%sp),%sp
	cmp.l #65535,%d0
	jhi .L4087
	tst.b %d0
	seq %d0
	ext.w %d0
	ext.l %d0
	and.l %d0,%d1
	btst #0,%d1
	jne .L4099
	move.l 8(%a5),%a0
	move.b #2,2(%a0)
	move.w #2,(%a0)
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4084:
.L4099:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -6(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	move.w -6(%a5),-18(%a5)
	lea (16,%sp),%sp
	cmp.w #2,-18(%a5)
	jne .L4100
	move.w -4(%a5),%d0
.L4087:
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
.L4103:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4100:
	move.l -4(%a5),-16(%a5)
	pea 1.w
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -12(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	move.w -12(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L4101
	move.l -10(%a5),%a0
	move.b %d0,%d1
	and.b #1,%d1
	move.w -18(%a5),%d2
	btst #0,%d2
	jeq .L4089
	tst.b %d1
	jeq .L4096
	cmp.l -16(%a5),%a0
	jhi .L4093
.L4096:
	moveq #0,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
.L4102:
	move.l -24(%a5),%d2
	unlk %a5
	rts
.L4089:
	tst.b %d1
	jne .L4093
	moveq #0,%d0
	clr.l -16(%a5)
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4102
.L4101:
	move.w -10(%a5),%d0
	move.l 8(%a5),%a0
	move.w %d0,2(%a0)
	move.w #2,(%a0)
	jra .L4103
.L4093:
	move.w %d0,-18(%a5)
	move.l %a0,-16(%a5)
	moveq #1,%d0
	move.l 8(%a5),%a0
	move.w -18(%a5),(%a0)
	move.l %d0,2(%a0)
	move.l -16(%a5),6(%a0)
	jra .L4102
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	.section	.text.f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs6XXWrYARBkb_10amiga_game,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs6XXWrYARBkb_10amiga_game, @function
f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs6XXWrYARBkb_10amiga_game:
	link.w %a5,#-32
	move.l %d2,-(%sp)
.L4105:
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -22(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	move.w -22(%a5),%d1
	move.b -20(%a5),%d0
	move.b -19(%a5),%d2
	move.w %d2,%a0
	lea (12,%sp),%sp
	cmp.w #2,%d1
	jeq .L4122
	btst #0,%d1
	jeq .L4114
	or.b %d2,%d0
	and.w #255,%d0
	or.w -18(%a5),%d0
	tst.w %d0
	jeq .L4123
	cmp.w #1,%d1
	jne .L4114
.L4112:
	move.l 12(%a5),%a0
	move.l 8(%a0),-(%sp)
	move.l 4(%a0),-(%sp)
	move.l (%a0),-(%sp)
	pea -12(%a5)
	jsr f__RINvNtCsiQ2zKCX8XbF_17amiga_bare_format4disk4openNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindECs6XXWrYARBkb_10amiga_game
	move.l -8(%a5),%d0
	lea (16,%sp),%sp
	jeq .L4115
	move.l -4(%a5),-32(%a5)
.L4109:
	move.l 8(%a5),%a1
	move.l %d0,2(%a1)
	move.l -32(%a5),6(%a1)
	clr.b %d0
.L4113:
	move.l 8(%a5),%a0
	move.b %d0,(%a0)
	move.l -36(%a5),%d2
	unlk %a5
	rts
.L4122:
	cmp.b #-1,%d0
	jne .L4108
	move.l %a0,%d2
	btst #0,%d2
	jne .L4112
.L4114:
	moveq #0,%d0
	move.l 8(%a5),%a1
	move.l %d0,2(%a1)
	move.l -32(%a5),6(%a1)
	clr.b %d0
	jra .L4113
.L4123:
	clr.l -(%sp)
	move.l 16(%a5),-(%sp)
	move.l 12(%a5),-(%sp)
	pea -28(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	lea (16,%sp),%sp
	cmp.w #2,-28(%a5)
	jne .L4112
	move.b -26(%a5),%d0
	move.b -25(%a5),%d1
	move.w %d1,%a0
.L4108:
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
.L4115:
	clr.l -32(%a5)
	move.l 8(%a5),%a1
	move.l %d0,2(%a1)
	move.l -32(%a5),6(%a1)
	clr.b %d0
	jra .L4113
	.size	f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs6XXWrYARBkb_10amiga_game, .-f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs6XXWrYARBkb_10amiga_game
	.section	.text.f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_,"ax",@progbits
	.align	2
	.type	f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_, @function
f__RINvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB6_4Tape5maybeNtNtB8_4walk4SpotNvB2_4spotEB8_:
	link.w %a5,#-8
	movem.l #12336,-(%sp)
	move.l 12(%a5),%a2
.L4125:
	move.w (%a2),%d1
	move.b %d1,%d3
	move.l 8(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%a1
	move.l 10(%a3),%d0
	move.w (%a3),%d2
	btst #0,%d2
	jeq .L4126
	cmp.l %a1,%d0
	jcc .L4128
	move.b (%a0,%d0.l),%d3
.L4130:
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
.L4131:
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jne .L4132
.L4137:
	clr.w (%a2)
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4133:
.L4126:
	cmp.l %a1,%d0
	jcs .L4129
.L4128:
	move.w #14,%a1
	add.l 8(%a5),%a1
	clr.b %d2
	move.b %d2,(%a1)
	addq.l #1,%d0
	move.l 8(%a5),%a3
	move.l %d0,10(%a3)
	tst.b %d3
	jeq .L4137
.L4132:
	btst #0,%d1
	jeq .L4138
.L4134:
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
.L4139:
	movem.l -24(%a5),#3084
	unlk %a5
	rts
.L4129:
	move.b %d1,(%a0,%d0.l)
	move.w #14,%a1
	add.l 8(%a5),%a1
	move.l 8(%a5),%a3
	move.b 14(%a3),%d2
	jra .L4131
.L4138:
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
	jra .L4139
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
.L4141:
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
	jne .L4142
.L4156:
	clr.w %d0
.L4143:
	move.l %d4,%a0
	move.w %d0,(%a0)
	move.l %d5,2(%a0)
	move.l %d4,%d0
	movem.l (%sp)+,#31804
	lea (84,%sp),%sp
	rts
.L4142:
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
	jhi .L4167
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
	jeq .L4145
	btst #0,79(%sp)
	jne .L4146
	btst #0,73(%sp)
	jne .L4168
	tst.w 66(%sp)
	jeq .L4155
	move.w 70(%sp),%d1
	move.w 68(%sp),%d0
.L4154:
	cmp.w %a2,%d0
	jne .L4155
	cmp.w %a3,%d1
	jeq .L4145
.L4155:
	move.w #1,78(%sp)
	move.w %a2,80(%sp)
	move.w %a3,82(%sp)
.L4145:
	lea (46,%sp),%a2
	move.l 66(%sp),(%a2)
	move.l 70(%sp),50(%sp)
	move.l 74(%sp),54(%sp)
	move.l 78(%sp),58(%sp)
	move.l 82(%sp),62(%sp)
	lea (40,%sp),%a4
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules4walkNtB4_3Way4next,%a3
.L4148:
	move.l %a5,-(%sp)
	move.l %a2,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (12,%sp),%sp
	btst #0,41(%sp)
	jeq .L4149
	cmp.w 42(%sp),%d2
	jne .L4150
	cmp.w 44(%sp),%d3
	jeq .L4148
.L4150:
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
.L4149:
	move.w #2,(%a6)
	cmp.b #-1,39(%sp)
	jeq .L4156
	move.b 39(%sp),71(%a6)
	clr.w %d0
	jra .L4143
.L4146:
	move.w 82(%sp),%d1
	move.w 80(%sp),%d0
	jra .L4154
.L4168:
	move.w 76(%sp),%d1
	move.w 74(%sp),%d0
	jra .L4154
.L4167:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game7walk_to
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait:
	lea (-148,%sp),%sp
	movem.l #16180,-(%sp)
	move.l 188(%sp),%a3
	move.b 195(%sp),%d5
	move.b 199(%sp),%d4
.L4170:
	cmp.b #2,%d5
	jeq .L4197
	move.l 538(%a3),%d2
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_16,46(%sp)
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
	lea f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board,%a2
.L4173:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %a5,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d3
	lea (16,%sp),%sp
	jne .L4173
	moveq #46,%d3
	add.l %sp,%d3
.L4174:
	move.l 534(%a3),%d7
	addq.l #6,%d7
	move.l 530(%a3),%d6
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game,%a3
.L4180:
	move.w #50,%a0
.L4182:
	move.l (%a5),%d1
.L4181:
	move.l (%a5),%d0
	cmp.l %d1,%d0
	jeq .L4181
	subq.l #1,%a0
	cmp.w #0,%a0
	jne .L4182
	cmp.b #2,%d5
	jne .L4183
	move.l %d4,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN,%a0
	lea g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a1
	lea (12,%sp),%sp
.L4184:
	move.w (%a0),%d1
	move.w %d1,228(%a1)
	addq.l #2,%a0
	addq.l #2,%a1
	cmp.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5parts4SEEN+24,%a0
	jne .L4184
	tst.b %d0
	jeq .L4180
.L4183:
	move.w #0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+254
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_17,36(%sp)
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
.L4185:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d4
	lea (16,%sp),%sp
	jne .L4185
	movem.l (%sp)+,#11516
	lea (148,%sp),%sp
	rts
.L4197:
	lea (100,%sp),%a5
	pea 84.w
	clr.l -(%sp)
	move.l %a5,-(%sp)
	jsr memset
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_14,%a0
	lea (12,%sp),%sp
	moveq #0,%d0
.L4172:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4175
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4175:
	addq.l #1,%a0
	cmp.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_14+12,%a0
	jne .L4172
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,%a0
	pea 1(%a0)
	move.l %a5,-(%sp)
	jsr (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0)
	move.l 188(%sp),%d0
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_15,%a0
	addq.l #8,%sp
.L4176:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4177
	move.b (%a0),100(%sp,%d0.l)
	move.l 180(%sp),%d0
	addq.l #1,%d0
	move.l %d0,180(%sp)
.L4177:
	addq.l #1,%a0
	cmp.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_15+16,%a0
	jne .L4176
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L4198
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
	lea f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board,%a2
	moveq #46,%d3
	add.l %sp,%d3
.L4179:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr (%a2)
	subq.l #1,%d6
	lea (16,%sp),%sp
	jne .L4179
	clr.w %d0
	move.b %d4,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+254
	move.l 534(%a3),%d7
	addq.l #6,%d7
	move.l 530(%a3),%d6
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a5
	and.l #255,%d4
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game,%a3
	jra .L4180
.L4198:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside:
	link.w %a5,#-176
	move.l %d2,-(%sp)
	move.b 19(%a5),%d0
	move.w 22(%a5),-168(%a5)
.L4200:
	cmp.b #7,%d0
	jhi .L4206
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
	jeq .L4206
	move.w -168(%a5),%d2
	lsr.w #8,%d2
	move.b %d2,-163(%a5)
	jeq .L4202
	cmp.b #2,%d2
	jne .L4206
	cmp.b #7,-167(%a5)
	jhi .L4206
	move.w -168(%a5),%d2
	and.w #255,%d2
	mulu.w #74,%d2
	add.l %d2,%a0
	move.l %a0,-162(%a5)
	cmp.b 70(%a0),%d1
	jeq .L4273
.L4204:
.L4205:
.L4206:
	moveq #2,%d0
.L4207:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4202:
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
	jhi .L4206
	move.b -167(%a5),%d1
	sub.b %d0,%d1
	cmp.b -101(%a5),%d1
	jcc .L4206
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
	jcs .L4274
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
.L4214:
	move.w %d0,%a0
	lea (-2048,%a0),%a0
	move.w #-4097,%d2
	cmp.w %a0,%d2
	jcs .L4215
	not.w %d0
	moveq #15,%d2
	asr.w %d2,%d0
	add.w #-32768,%d0
.L4216:
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
.L4276:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4273:
	cmp.b -167(%a5),%d0
	jne .L4275
	move.l -146(%a5),%a1
	move.w 62(%a1),%d0
	move.l 8(%a5),%a0
	move.w 60(%a1),(%a0)
	move.w %d0,2(%a0)
	st 4(%a0)
	clr.b %d0
.L4280:
	move.l 8(%a5),%a1
	move.b %d0,5(%a1)
	move.l -180(%a5),%d2
	unlk %a5
	rts
.L4215:
	lsl.w #4,%d0
	move.l 8(%a5),%a0
	move.w %d1,(%a0)
	move.w %d0,2(%a0)
	move.b -40(%a5),4(%a0)
	moveq #1,%d0
	jra .L4276
.L4274:
	lsl.w #4,%d1
	jra .L4214
.L4275:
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
	jmi .L4277
.L4218:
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
	jlt .L4278
	move.l -146(%a5),%d1
.L4219:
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
	jgt .L4220
	move.l -174(%a5),%d1
	add.l %d1,%d1
	move.l -174(%a5),%d0
	add.l %d1,%d0
	cmp.l %a1,%d0
	jle .L4220
	move.w -132(%a5),%a1
	move.l %a1,-118(%a5)
	sub.l -126(%a5),%a1
	move.l %a1,-122(%a5)
	jmi .L4279
	move.l -122(%a5),%a1
.L4221:
	move.l %a1,%d0
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %a1,%d0
	cmp.l %d0,%d1
	jle .L4220
	move.w -162(%a5),%d2
	cmp.w -134(%a5),%d2
	jne .L4256
	move.w -132(%a5),%d2
	cmp.w -170(%a5),%d2
	jne .L4256
	st -163(%a5)
.L4222:
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4288:
	clr.b %d0
	jra .L4280
.L4277:
	add.l #255,%d0
	jra .L4218
.L4220:
	move.l -154(%a5),-(%sp)
	move.l -158(%a5),-(%sp)
	move.l -150(%a5),-(%sp)
	pea -34(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -26(%a5),%d0
	lea (16,%sp),%sp
	cmp.l -158(%a5),%d0
	jhi .L4281
	move.l -158(%a5),%d2
	sub.l %d0,%d2
	move.l %d2,-(%sp)
	move.l -150(%a5),%a0
	pea (%a0,%d0.l)
	pea -34(%a5)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules4walkNtB5_3Map3new
	lea (12,%sp),%sp
	tst.l -146(%a5)
	jlt .L4282
.L4230:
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
	jeq .L4231
	move.w -66(%a5),-174(%a5)
	move.w -64(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
.L4234:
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
	jmi .L4283
.L4235:
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jlt .L4284
.L4241:
	move.w -162(%a5),%d2
	cmp.w -174(%a5),%d2
	jne .L4257
	move.w -170(%a5),%d2
	cmp.w -158(%a5),%d2
	jne .L4257
	st -163(%a5)
.L4242:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
.L4286:
	clr.b %d0
	jra .L4280
.L4283:
	add.l #511,%d0
	moveq #9,%d1
	asr.l %d1,%d0
	move.l %d0,-142(%a5)
	cmp.l -154(%a5),%d0
	jge .L4241
	jra .L4284
.L4282:
	move.l -174(%a5),%d2
	neg.l %d2
	move.l %d2,-138(%a5)
	jra .L4230
.L4284:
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
	jeq .L4237
	move.w -86(%a5),-134(%a5)
	move.w -84(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
.L4240:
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
	jge .L4241
	move.w -132(%a5),-158(%a5)
	move.w -134(%a5),-174(%a5)
	jra .L4241
.L4231:
	btst #0,-73(%a5)
	jeq .L4233
	move.w -72(%a5),-174(%a5)
	move.w -70(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4234
.L4257:
	move.w -174(%a5),%a1
	move.l -130(%a5),%d1
	sub.l %a1,%d1
	move.w -158(%a5),%a0
	move.l -126(%a5),%d0
	sub.l %a0,%d0
	tst.l %d1
	jlt .L4285
	tst.l %d0
	jlt .L4248
	cmp.l %d1,%d0
	jls .L4255
.L4246:
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
.L4287:
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4286
.L4248:
	sub.l -126(%a5),%a0
	cmp.l %a0,%d1
	jcs .L4246
.L4255:
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -174(%a5),(%a0)
	move.w -158(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4286
.L4233:
	btst #0,-79(%a5)
	jeq .L4252
	move.w -78(%a5),-174(%a5)
	move.w -76(%a5),-158(%a5)
	moveq #0,%d1
	move.w -158(%a5),%d1
	moveq #0,%d0
	move.w -174(%a5),%d0
	jra .L4234
.L4278:
	move.l -130(%a5),%d1
	sub.l %a0,%d1
	jra .L4219
.L4252:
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
	jpl .L4235
	jra .L4283
.L4285:
	sub.l -130(%a5),%a1
	tst.l %d0
	jlt .L4245
	cmp.l %d0,%a1
	jcc .L4242
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4287
.L4237:
	btst #0,-93(%a5)
	jeq .L4239
	move.w -92(%a5),-134(%a5)
	move.w -90(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4240
.L4239:
	btst #0,-99(%a5)
	jeq .L4240
	move.w -98(%a5),-134(%a5)
	move.w -96(%a5),-132(%a5)
	moveq #0,%d2
	move.w -132(%a5),%d2
	move.l %d2,-150(%a5)
	move.w -134(%a5),%d2
	move.l %d2,-146(%a5)
	jra .L4240
.L4279:
	move.l -126(%a5),%a1
	sub.l -118(%a5),%a1
	jra .L4221
.L4245:
	sub.l -126(%a5),%a0
	cmp.l %a0,%a1
	jcc .L4242
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-163(%a5)
	jra .L4287
.L4256:
	move.l -130(%a5),%d0
	sub.l %a0,%d0
	move.l -126(%a5),%d1
	sub.l -118(%a5),%d1
	tst.l %d0
	jlt .L4224
	move.l %d0,-146(%a5)
.L4224:
	tst.l %d1
	jlt .L4225
	move.l %d1,-122(%a5)
.L4225:
	move.l -146(%a5),%d2
	cmp.l -122(%a5),%d2
	jcc .L4226
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4288
.L4226:
	tst.l %d0
	jlt .L4222
	move.b #3,-163(%a5)
	move.l 8(%a5),%a0
	move.w -134(%a5),(%a0)
	move.w -132(%a5),2(%a0)
	move.b -163(%a5),4(%a0)
	jra .L4288
.L4281:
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
.L4290:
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
	jls .L4304
	move.l (%a2),%a3
	sub.l %a5,%a5
	move.l #.L4296,%a4
.L4336:
	move.b (%a3,%d3.l),%d0
	cmp.b #16,%d0
	jhi .L4293
	cmp.b #8,%d0
	jhi .L4294
	and.l #255,%d0
	add.l %d0,%d0
	move.w (%a4,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&9
.L4296:
	.word .L4293-.L4296
	.word .L4303-.L4296
	.word .L4302-.L4296
	.word .L4301-.L4296
	.word .L4300-.L4296
	.word .L4299-.L4296
	.word .L4298-.L4296
	.word .L4297-.L4296
	.word .L4295-.L4296
.L4293:
	move.l 44(%sp),%d0
	movem.l (%sp)+,#31772
	lea (44,%sp),%sp
	rts
.L4297:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4304
	move.b (%a3,%a0.l),%d1
	moveq #31,%d3
	and.l %d1,%d3
	moveq #1,%d0
	lsl.l %d3,%d0
	and.l 34(%sp),%d0
	jne .L4353
.L4305:
	moveq #8,%d1
	cmp.l %a5,%d1
	jeq .L4327
	move.w %a5,%d1
	ext.l %d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea 44(%sp,%d1.l),%a0
	addq.l #1,%a5
	move.l 8(%a2),%d1
.L4326:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4336
.L4304:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4298:
	move.l %d3,%d1
	addq.l #2,%d1
	move.l %d1,8(%a2)
	cmp.l %a0,%d2
	jls .L4304
	move.b (%a3,%a0.l),%d0
	cmp.b #7,%d0
	jhi .L4354
	and.l #255,%d0
	muls.w #74,%d0
	move.b 86(%a6,%d0.l),%d0
	addq.l #3,%d3
	move.l %d3,8(%a2)
	cmp.l %d1,%d2
	jls .L4304
	cmp.b (%a3,%d1.l),%d0
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	jra .L4305
.L4302:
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
	jra .L4305
.L4303:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4304
	move.b (%a3,%a0.l),%d0
	ext.w %d0
	ext.l %d0
	jra .L4305
.L4295:
	move.l %a5,%d0
	subq.l #1,%d0
	moveq #7,%d4
	cmp.l %d0,%d4
	jcs .L4355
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
	jhi .L4336
	jra .L4304
.L4300:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4304
	moveq #0,%d0
	move.b (%a3,%a0.l),%d0
	move.l %d0,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	and.l #255,%d0
	jra .L4305
.L4299:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4304
	move.b (%a3,%a0.l),%d1
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L4356
	lea (%a6,%d0.l),%a0
	moveq #0,%d0
	move.b 1680(%a0),%d0
	jra .L4305
.L4301:
	addq.l #2,%d3
	move.l %d3,8(%a2)
	cmp.l %a0,%d2
	jls .L4304
	move.b (%a3,%a0.l),%d0
	cmp.b #63,%d0
	jhi .L4357
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea (%a6,%d0.l),%a0
	move.l 1776(%a0),%d0
	jra .L4305
.L4294:
	lea (-2,%a5),%a0
	moveq #7,%d3
	cmp.l %a0,%d3
	jcs .L4348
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
	jhi .L4317
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4319(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4319:
	.word .L4325-.L4319
	.word .L4324-.L4319
	.word .L4323-.L4319
	.word .L4322-.L4319
	.word .L4321-.L4319
	.word .L4320-.L4319
	.word .L4318-.L4319
.L4353:
	cmp.b 38(%sp),%d1
	sne %d1
	neg.b %d1
	or.b 39(%sp),%d1
	moveq #0,%d0
	move.b %d1,%d0
	jra .L4305
.L4320:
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
	jhi .L4336
	jra .L4304
.L4318:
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
	jmi .L4350
.L4331:
	subq.l #1,%a5
.L4358:
	move.l %d0,(%a0)
	move.l %d1,%d3
	addq.l #1,%d1
	move.l %d1,%a0
	move.l %d1,8(%a2)
	cmp.l %d3,%d2
	jhi .L4336
	jra .L4304
.L4325:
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
	jhi .L4336
	jra .L4304
.L4324:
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
	jhi .L4336
	jra .L4304
.L4323:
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
	jhi .L4336
	jra .L4304
.L4322:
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
	jhi .L4336
	jra .L4304
.L4321:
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
	jhi .L4336
	jra .L4304
.L4317:
	move.l %d3,%d0
	sub.l %a1,%d0
	move.l %a1,%d4
	eor.l %d3,%d4
	move.l %d4,40(%sp)
	move.l %a1,%d4
	eor.l %d0,%d4
	not.l %d4
	and.l 40(%sp),%d4
	jpl .L4331
.L4350:
	move.l %d3,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	eor.l #2147483647,%d0
	subq.l #1,%a5
	jra .L4358
.L4348:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_38
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4327:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4357:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4356:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4355:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_37
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4354:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_36
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval, .-f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4eval
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news:
	link.w %a5,#-940
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
.L4360:
	move.l 554(%a6),%a0
	move.b 2341(%a0),%d2
	jeq .L4449
	lea (2341,%a0),%a1
	clr.b -909(%a5)
	clr.b -910(%a5)
	clr.b %d5
	move.l #-552,%d3
	add.l %a5,%d3
	move.l %d3,-894(%a5)
.L4362:
	move.b 2340(%a0),%d1
	cmp.b #31,%d1
	jhi .L4363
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
	jeq .L4364
	cmp.b #1,%d0
	jls .L4366
	move.b %d3,%d6
	subq.b #2,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L4369(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L4369:
	.word .L4373-.L4369
	.word .L4372-.L4369
	.word .L4366-.L4369
	.word .L4371-.L4369
	.word .L4370-.L4369
	.word .L4368-.L4369
.L4366:
	move.w %d3,504(%a6)
.L4379:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4362
.L4364:
	clr.w %d2
	move.b %d5,%d2
	or.w #-256,%d2
	tst.b -910(%a5)
	jeq .L4359
	tst.b -909(%a5)
	jeq .L4512
.L4361:
.L4359:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4370:
	btst #0,502(%a6)
	jeq .L4379
	cmp.b 503(%a6),%d3
	jne .L4379
	clr.b 502(%a6)
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4362
	jra .L4364
.L4371:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b 220(%a6),%d0
	addq.l #8,%sp
	cmp.b #32,%d0
	jhi .L4381
	tst.b %d0
	jne .L4513
.L4463:
	moveq #0,%d0
.L4446:
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
.L4530:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4362
	jra .L4364
.L4372:
	move.l 534(%a6),%d2
	moveq #0,%d3
	move.b %d6,%d3
	cmp.b #-1,%d6
	jne .L4514
	move.b #1,-909(%a5)
.L4377:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
.L4527:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4362
	jra .L4364
.L4373:
	cmp.w #2,222(%a6)
	jeq .L4386
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4515
.L4386:
	move.l %a6,-(%sp)
	move.l 554(%a6),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	addq.l #8,%sp
	cmp.w #2,222(%a6)
	jeq .L4376
	cmp.b 498(%a6),%d6
	jne .L4376
.L4387:
	clr.b 500(%a6)
	clr.b 502(%a6)
	clr.l 730(%a6)
	move.b #64,839(%a6)
	clr.l 524(%a6)
	move.b 70(%a6),%d0
	cmp.b #4,%d0
	jhi .L4381
	tst.b %d0
	jne .L4516
	move.l 352(%a6),%a0
	moveq #1,%d0
	cmp.l 356(%a6),%d0
	jcc .L4441
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.w #319,%d0
	jls .L4443
.L4462:
	moveq #0,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
.L4532:
	move.l 554(%a6),%a0
	lea (2341,%a0),%a1
	move.b 2341(%a0),%d2
	jne .L4362
	jra .L4364
.L4368:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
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
	jne .L4362
	jra .L4364
.L4376:
	clr.l -(%sp)
	pea 1.w
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0
	move.l 538(%a6),-(%sp)
	jsr f__RNvMs0_Cs7hyPabDLBrD_12amiga_screenNtB5_6Screen4dark
	move.w #2,222(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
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
.L4388:
	move.l 590(%a6),586(%a6)
	clr.l -(%sp)
	move.l -920(%a5),-(%sp)
	pea 6.w
	move.l 530(%a6),-(%sp)
	move.l 534(%a6),-(%sp)
	pea -828(%a5)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need
	move.l -828(%a5),-936(%a5)
	lea (24,%sp),%sp
	jeq .L4517
	move.l -824(%a5),-924(%a5)
	moveq #1,%d0
	cmp.l -924(%a5),%d0
	jcc .L4441
	move.l 582(%a6),%a0
	move.l 586(%a6),%d1
	move.l %a0,%d0
	sub.l %d1,%d0
	cmp.l #4255,%d0
	jls .L4393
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
	jeq .L4393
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
	jcs .L4393
	move.l 578(%a6),%a4
	add.l %a1,%d0
	move.l %d0,586(%a6)
	cmp.w #0,%a4
	jeq .L4393
	lsr.l #4,%d1
	move.w %d1,%d7
	mulu.w #1800,%d7
	add.l #1808,%d7
	move.l 582(%a6),%a0
	move.l %a0,%d2
	sub.l %d0,%d2
	cmp.l %d7,%d2
	jcs .L4393
	move.l %d0,%d5
	add.l %d7,%d5
	move.l %a0,%d2
	sub.l %d5,%d2
	cmp.l %d7,%d2
	jcs .L4518
	add.l %d5,%d7
	move.l %a0,%d2
	sub.l %d7,%d2
	cmp.l #4319,%d2
	jls .L4519
	move.l %d7,%a2
	lea (4320,%a2),%a2
	move.l %a0,%d2
	sub.l %a2,%d2
	cmp.l #1151,%d2
	jls .L4520
	move.l %d7,%d3
	add.l #5472,%d3
	sub.l %d3,%a0
	cmp.w #28671,%a0
	jhi .L4451
	cmp.w #24575,%a0
	jhi .L4452
	cmp.w #20479,%a0
	jhi .L4453
	cmp.w #16383,%a0
	jhi .L4454
	cmp.w #12287,%a0
	jhi .L4455
	cmp.w #8191,%a0
	jls .L4521
	move.l #8192,%d6
	move.w #13664,%a0
.L4402:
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
.L4403:
	clr.l (%a0)
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4403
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
	jcc .L4404
	move.l 558(%a6),%a0
	move.b 3(%a0),%d0
	move.l 534(%a6),-932(%a5)
	tst.b %d0
	jne .L4522
	moveq #126,%d7
	add.l -932(%a5),%d7
	move.l -932(%a5),%d6
	add.l #130,%d6
	move.l #f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game,-898(%a5)
.L4410:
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
	jeq .L4411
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
	jcs .L4393
	move.l 578(%a6),%d0
	add.l %a0,%d1
	move.l %d1,586(%a6)
	tst.l %d0
	jeq .L4393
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
.L4411:
	move.l %a6,-(%sp)
	move.l -924(%a5),-(%sp)
	move.l -936(%a5),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs6XXWrYARBkb_10amiga_game4playNtBX_4Play4show0EBZ_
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
	jeq .L4414
.L4526:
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
	jeq .L4415
	move.b -916(%a5),%d4
	neg.b %d4
.L4416:
	moveq #0,%d3
	move.b %d4,%d3
	move.l %d3,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %a2,-(%sp)
	lea (-874,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914
	lea (16,%sp),%sp
	btst #0,-873(%a5)
	jeq .L4457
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
	move.l 130(%a2),-(%sp)
	move.l 126(%a2),-(%sp)
	pea -798(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part
	move.l -794(%a5),%d5
	lea (16,%sp),%sp
	cmp.l %d7,%d5
	jhi .L4458
	move.l %d3,-(%sp)
	move.l -920(%a5),-(%sp)
	pea 5.w
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -844(%a5)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need
	move.l -844(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4523
	move.l -840(%a5),%d1
	btst #0,-784(%a5)
	jne .L4524
	cmp.l %d5,%d1
	jne .L4425
	move.l %d5,-(%sp)
	move.l %d0,-(%sp)
	move.l -924(%a5),-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L4426:
	moveq #3,%d0
	cmp.l -908(%a5),%d0
	jeq .L4525
	move.l -908(%a5),%d3
	move.b %d4,-5(%a5,%d3.l)
	moveq #2,%d0
	cmp.l %a4,%d0
	jeq .L4414
	move.w -750(%a5),%d3
	moveq #1,%d0
	move.w #2,%a4
	tst.w %d3
	jeq .L4414
	move.l -908(%a5),%d1
	cmp.w #2,%d3
	jne .L4526
.L4414:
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
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d1
	sub.l -890(%a5),%d1
	moveq #7,%d0
	and.l %d6,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a0
	move.w %d1,184(%a0)
	lea (24,%sp),%sp
	jra .L4387
.L4514:
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea 8.w
	move.l %d2,-(%sp)
	lea (-856,%a5),%a0
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914,%a2
	jsr (%a2)
	lea (16,%sp),%sp
	btst #0,-855(%a5)
	jeq .L4377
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
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	jra .L4527
.L4517:
	move.b -824(%a5),%d0
	move.b -823(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
.L4391:
	cmp.b #2,%d1
	jne .L4528
.L4424:
	moveq #0,%d1
	move.b %d0,%d1
.L4417:
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4388
.L4449:
	move.w #-256,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4513:
	and.l #255,%d0
	add.l #188,%d0
	add.l %a6,%d0
	lea (188,%a6),%a0
.L4447:
	cmp.b (%a0),%d6
	jeq .L4529
.L4448:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4463
	cmp.b (%a0),%d6
	jne .L4448
.L4529:
	moveq #-69,%d0
	not.b %d0
	sub.l %a6,%d0
	add.l %a0,%d0
	and.l #2147483632,%d0
	move.l %d0,642(%a6)
	move.b #1,-910(%a5)
	jra .L4530
.L4515:
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7picture,%a2
.L4385:
	cmp.b #56,%d0
	jls .L4389
	moveq #56,%d0
.L4389:
	addq.b #8,%d0
	move.b %d0,839(%a6)
	move.l %a6,-(%sp)
	jsr (%a2)
	addq.l #4,%sp
	cmp.w #2,222(%a6)
	jeq .L4386
	move.b 839(%a6),%d0
	move.b %d0,%d1
	or.b 221(%a6),%d1
	cmp.b #63,%d1
	jls .L4385
	jra .L4386
.L4516:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a6,%d0.l),%a1
	move.b 187(%a6),%d0
	lea (6,%a6),%a0
.L4438:
	cmp.b 12(%a0),%d0
	jeq .L4531
	lea (16,%a0),%a0
	cmp.l %a1,%a0
	jne .L4438
	clr.w %d1
.L4440:
	move.l 352(%a6),%a0
	moveq #1,%d3
	cmp.l 356(%a6),%d3
	jcc .L4441
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L4443
	cmp.w #159,%d1
	jle .L4462
	and.l #65535,%d1
	add.l #-160,%d1
	add.l #-320,%d0
	cmp.l %d0,%d1
	jcc .L4445
	move.l %d1,%d0
.L4445:
	lsl.l #8,%d0
	move.l %d0,594(%a6)
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a6)
	moveq #1,%d5
	jra .L4532
.L4451:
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
	jra .L4403
.L4512:
	pea 255.w
	move.l 534(%a6),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4hear
	addq.l #8,%sp
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4454:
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
	jra .L4403
.L4415:
	move.b -936(%a5),%d4
	jra .L4416
.L4531:
	move.w 4(%a0),%d1
	jra .L4440
.L4522:
	cmp.b #8,%d0
	jls .L4407
	moveq #8,%d0
.L4407:
	and.l #255,%d0
	move.l %d0,-908(%a5)
	moveq #0,%d3
	move.w #126,%a3
	add.l -932(%a5),%a3
	move.l -932(%a5),%a2
	lea (130,%a2),%a2
	move.l #f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game,-898(%a5)
	move.l -932(%a5),-940(%a5)
	move.l %a6,-932(%a5)
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game,%a6
.L4408:
	move.w -912(%a5),-812(%a5)
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	moveq #2,%d4
	moveq #0,%d0
.L4409:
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
	jne .L4533
.L4434:
	moveq #1,%d0
	cmp.l %d4,%d0
	jne .L4459
.L4535:
	addq.l #1,%d3
	lea (16,%a4),%a4
	cmp.l -908(%a5),%d3
	jne .L4408
	move.l -932(%a5),%a6
	jra .L4410
.L4533:
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	pea 7.w
	move.l -932(%a5),%a2
	move.l 530(%a2),-(%sp)
	move.l -940(%a5),-(%sp)
	pea -836(%a5)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need
	move.l -836(%a5),%d0
	lea (24,%sp),%sp
	jeq .L4534
	move.l -832(%a5),4(%a4)
	move.l %d0,(%a4)
	moveq #1,%d0
	move.l %d0,8(%a4)
	clr.l 12(%a4)
	move.l -932(%a5),%a2
	move.l 534(%a2),-940(%a5)
	move.w #126,%a3
	add.l -940(%a5),%a3
	move.l %a3,%d7
	move.l -940(%a5),%a2
	lea (130,%a2),%a2
	move.l %a2,%d6
	moveq #1,%d0
	cmp.l %d4,%d0
	jeq .L4535
.L4459:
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
	jeq .L4434
	jra .L4533
.L4524:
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
	jsr f__RNvMNtCsiQ2zKCX8XbF_17amiga_bare_format3lz4NtB2_6Unpack4feed
	lea (24,%sp),%sp
	cmp.w #1,-868(%a5)
	jeq .L4426
	move.b -886(%a5),-885(%a5)
	move.b -886(%a5),-900(%a5)
	moveq #3,%d0
	moveq #0,%d1
	move.b %d0,%d1
	jra .L4417
.L4452:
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
	jra .L4403
.L4453:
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
	jra .L4403
.L4455:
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
	jra .L4403
.L4393:
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4534:
	move.l %a2,%a6
	move.b -832(%a5),%d0
	move.b -831(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jeq .L4424
.L4528:
	lsl.w #8,%d0
	and.w #768,%d0
	clr.w %d2
	move.b -900(%a5),%d2
	or.w %d0,%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4523:
	move.b -840(%a5),%d0
	jne .L4502
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4step_llvm_7888348155677097914,%a3
.L4419:
	tst.w (%a2)
	jeq .L4536
	pea 11264.w
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	lea (-884,%a5),%a0
	jsr (%a3)
	move.b -884(%a5),%d0
	lea (12,%sp),%sp
	cmp.b #-1,%d0
	jeq .L4419
	move.b -883(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4424
	jra .L4528
.L4536:
	move.b #1,402(%a2)
	clr.l -(%sp)
	move.l -924(%a5),-(%sp)
	move.l -928(%a5),-(%sp)
	move.l %d2,-(%sp)
	pea 6(%a2)
	lea (-882,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE5beginCs6XXWrYARBkb_10amiga_game
	move.b -882(%a5),%d0
	lea (20,%sp),%sp
	cmp.b #-1,%d0
	jne .L4504
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4stepCs6XXWrYARBkb_10amiga_game,%a3
.L4428:
	pea 11264.w
	move.l %d2,-(%sp)
	pea 6(%a2)
	jsr (%a3)
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L4431
	btst #0,%d0
	jeq .L4428
	jra .L4426
.L4431:
	move.b %d0,-900(%a5)
	and.l #65535,%d1
	move.b %d0,-885(%a5)
	move.b %d0,-886(%a5)
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4388
.L4518:
	move.l %d5,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4520:
	move.l %a2,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4519:
	move.l %d7,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4458:
	move.b -885(%a5),-900(%a5)
	moveq #3,%d1
	moveq #0,%d0
	move.b -900(%a5),%d0
	move.l %d0,-(%sp)
	move.l %d1,-(%sp)
	move.l %a6,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L4388
.L4457:
	move.w #256,%d2
.L4395:
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4521:
	move.l %d3,586(%a6)
	clr.w %d2
	move.b -900(%a5),%d2
	move.w %d2,%d0
	movem.l -980(%a5),#23804
	unlk %a5
	rts
.L4502:
	move.b -839(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4424
	jra .L4528
.L4504:
	move.b -881(%a5),-900(%a5)
	move.b %d0,%d1
	and.b #-2,%d1
	move.b -900(%a5),-885(%a5)
	move.b -900(%a5),-886(%a5)
	cmp.b #2,%d1
	jeq .L4424
	jra .L4528
.L4525:
	pea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_39
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4404:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4425:
	jsr (f__RNvNvNtCsjCkq0JRU0h2_4core5slice20copy_from_slice_impl17len_mismatch_fail.isra.0)
.L4363:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4381:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4443:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L4441:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news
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
	jeq .L4538
	cmp.l %d1,%d0
	jcc .L4850
	move.l %d6,%a1
	move.b (%a2,%d0.l),2245(%a1)
	move.l 12(%a5),%a3
	move.b 14(%a3),%d2
	move.l %a0,10(%a3)
.L4540:
	cmp.l %d1,%a0
	jcs .L4543
.L4859:
	clr.b %d2
.L4544:
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jls .L4552
.L4551:
	move.l %d6,%a0
	lea (2247,%a0),%a0
.L4553:
	move.b (%a2,%a1.l),(%a0)
.L4550:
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
	jcc .L4554
	move.l 16(%a5),%a2
	move.b 3(%a2),%d0
	cmp.b #8,%d0
	jhi .L4851
	tst.b %d0
	jeq .L4614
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
.L4560:
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.l 10(%a6),%d0
	move.l %d0,%d1
	addq.l #1,%d1
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4561
	cmp.l %a0,%d0
	jcc .L4852
	move.b (%a1,%d0.l),70(%a2)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
.L4824:
	cmp.l %a0,%d1
	jcc .L4568
.L4566:
	move.b (%a1,%d1.l),71(%a2)
.L4567:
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
	jeq .L4572
.L4861:
	cmp.l %d1,%d0
	jcc .L4825
	move.b (%a0,%d0.l),72(%a2)
.L4576:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4574:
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
	jeq .L4577
	cmp.l %a0,%d0
	jcc .L4826
	move.b (%a1,%d0.l),%d1
.L4581:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
.L4579:
	move.l -32(%a5),%a6
	move.b %d4,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4582
	move.w #2,(%a2)
.L4583:
	move.b 59(%a2),%d4
	cmp.b #2,%d4
	sne %d1
	neg.b %d1
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d2
	btst #0,%d2
	jeq .L4601
	cmp.l %a0,%d0
	jcc .L4827
	move.b (%a1,%d0.l),%d1
.L4605:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4603:
	move.l -32(%a5),%a6
	move.b %d2,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	tst.b %d1
	jne .L4606
	move.b #2,59(%a2)
.L4607:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4560
.L4878:
	move.l -20(%a5),%d6
	move.l -32(%a5),12(%a5)
.L4614:
	moveq #6,%d0
	cmp.l 20(%a5),%d0
	jcc .L4853
	move.l 16(%a5),%a2
	move.b 6(%a2),%d0
	jeq .L4615
	move.l %d6,%a2
	lea (1680,%a2),%a2
	move.l %d6,%d3
	add.l #1744,%d3
	and.l #255,%d0
	add.l #1679,%d0
	move.l %d0,%d2
	add.l %d6,%d2
	move.l 12(%a5),-32(%a5)
.L4618:
	move.l -32(%a5),%a3
	move.l 2(%a3),%a0
	move.l 6(%a3),%d1
	move.l 10(%a3),%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4854
	cmp.l %d1,%d0
	jcc .L4841
	move.b (%a0,%d0.l),(%a2)
.L4743:
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
.L4741:
	move.l -32(%a5),%a6
	move.b %d1,14(%a6)
	addq.l #1,%d0
	move.l %d0,10(%a6)
	pea -1072(%a2)
	move.l %a6,-(%sp)
	jsr f__RNvMs2_NtCslauh3eQPaR0_9adv_rules5stateNtB5_4Tape3yes
	addq.l #8,%sp
	cmp.l %a2,%d2
	jeq .L4855
.L4817:
.L4617:
	addq.l #1,%a2
	cmp.l %a2,%d3
	jne .L4618
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_17
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4538:
	cmp.l %d1,%d0
	jcc .L4856
	move.l %d6,%a6
	move.b 2245(%a6),(%a2,%d0.l)
	move.l 12(%a5),%a3
	move.l 2(%a3),%a2
	move.l 6(%a3),%d1
	move.b 14(%a3),%d2
	move.w (%a3),%d3
	move.l %a0,10(%a3)
	btst #0,%d3
	jne .L4540
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jls .L4857
.L4545:
	move.l %d6,%a3
	move.b 2246(%a3),(%a2,%a0.l)
	move.l 12(%a5),%a6
	move.w (%a6),%d1
	move.l 2(%a6),%a2
	move.l 6(%a6),%a0
	move.b %d2,14(%a6)
	move.l %a1,10(%a6)
	btst #0,%d1
	jeq .L4858
	cmp.l %a0,%a1
	jcs .L4551
.L4552:
	clr.b %d2
	jra .L4550
.L4856:
	move.l 12(%a5),%a6
	clr.b 14(%a6)
	move.l %a0,10(%a6)
	clr.b %d2
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %a0,%d1
	jhi .L4545
.L4857:
	cmp.l %a1,%d1
	jls .L4552
	clr.b %d2
.L4549:
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4550
.L4850:
	clr.b 14(%a3)
	move.l %a0,10(%a3)
	clr.b %d2
	cmp.l %d1,%a0
	jcc .L4859
.L4543:
	move.l %d6,%a6
	move.b (%a2,%a0.l),2246(%a6)
	move.l 12(%a5),%a3
	move.b %d2,14(%a3)
	move.l %d0,%a1
	addq.l #2,%a1
	move.l %a1,10(%a3)
	cmp.l %a1,%d1
	jhi .L4551
	jra .L4552
.L4561:
	cmp.l %a0,%d0
	jcc .L4860
	move.b 70(%a2),(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.l 2(%a6),%a1
	move.l 6(%a6),%a0
	move.w (%a6),%d4
	move.b 14(%a6),%d2
	move.l %d1,10(%a6)
	btst #0,%d4
	jne .L4824
	cmp.l %a0,%d1
	jcs .L4571
.L4568:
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
	jne .L4861
.L4572:
	cmp.l %d1,%d0
	jcc .L4825
	move.b 72(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4574
.L4841:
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
	jne .L4817
.L4855:
	move.l %a6,12(%a5)
.L4615:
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
	jhi .L4862
	tst.b %d0
	jeq .L4622
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4863
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4623:
	cmp.l %a0,%d1
	jls .L4864
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4623
.L4829:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
.L4622:
	move.l 16(%a5),%a6
	move.b 2(%a6),%d0
	cmp.b #64,%d0
	jhi .L4633
	tst.b %d0
	jeq .L4638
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
.L4637:
	addq.l #4,%a2
	move.l -4(%a2),-4(%a5)
	move.l %d3,-(%sp)
	move.l -32(%a5),-(%sp)
	jsr (%a3)
	move.l -4(%a5),-4(%a2)
	addq.l #8,%sp
	cmp.l %a2,%d4
	jne .L4637
	move.l -32(%a5),12(%a5)
.L4638:
	moveq #9,%d0
	cmp.l 20(%a5),%d0
	jcc .L4865
	move.l 16(%a5),%a2
	move.b 9(%a2),%d0
	cmp.b #-128,%d0
	jhi .L4866
	tst.b %d0
	jeq .L4641
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4867
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4642:
	cmp.l %a0,%d1
	jls .L4868
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jne .L4642
.L4830:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4641:
	moveq #10,%d0
	cmp.l 20(%a5),%d0
	jeq .L4869
	move.l 16(%a5),%a2
	moveq #0,%d0
	move.b 10(%a2),%d0
	addq.l #7,%d0
	lsr.l #3,%d0
	jeq .L4653
	move.l 12(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%d1
	move.l 10(%a3),%a0
	move.b 14(%a3),%d3
	add.l %a0,%d0
	move.w (%a3),%d4
	btst #0,%d4
	jeq .L4870
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l 12(%a5),-32(%a5)
.L4654:
	cmp.l %a0,%d1
	jls .L4871
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4654
.L4831:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4653:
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
.L4664:
	move.l %a2,-(%sp)
	move.l -20(%a5),-(%sp)
	move.l %d4,%a1
	jsr (%a1)
	addq.l #8,%sp
	tst.l (%a2)
	jne .L4665
.L4730:
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4664
.L4886:
	move.l -32(%a5),%d6
	move.l -20(%a5),12(%a5)
	move.l %d4,%a3
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%a0
	move.l 10(%a2),%d0
	move.w (%a2),%d1
	btst #0,%d1
	jeq .L4872
	cmp.l %a0,%d0
	jcc .L4832
	move.l %d6,%a0
	move.b (%a1,%d0.l),14(%a0)
.L4672:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
.L4670:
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
	jeq .L4673
.L4891:
	cmp.l %a0,%d0
	jcc .L4873
	move.l %d6,%a2
	move.b (%a1,%d0.l),15(%a6)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d5
	move.l %d1,10(%a6)
	move.w (%a2),%d4
	cmp.l %a0,%d1
	jcc .L4833
.L4678:
	move.b (%a1,%d1.l),%d3
.L4679:
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jne .L4683
.L4888:
	move.l %d6,%a0
	clr.w (%a0)
.L4684:
	pea 16.w
	move.l %d6,%a6
	pea 2249(%a6)
	move.l 12(%a5),-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.b 2249(%a6),%d0
	lea (12,%sp),%sp
	cmp.b #16,%d0
	jhi .L4874
	tst.b %d0
	jeq .L4688
	move.l 12(%a5),%a2
	move.l 2(%a2),%a1
	move.l 6(%a2),%d1
	move.l 10(%a2),%a0
	move.b 14(%a2),%d3
	and.l #255,%d0
	add.l %a0,%d0
	move.w (%a2),%d4
	btst #0,%d4
	jeq .L4875
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4689:
	cmp.l %a0,%d1
	jls .L4876
	move.b (%a1,%a0.l),(%a2,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jne .L4689
.L4835:
	move.l -32(%a5),12(%a5)
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
.L4688:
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
	jhi .L4699
	tst.b %d3
	jeq .L4714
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
.L4703:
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
	jeq .L4704
	cmp.l %d1,%d0
	jcc .L4836
	move.b (%a0,%d0.l),(%a3)
.L4708:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4706:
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
	jeq .L4709
	cmp.l %d1,%d0
	jcc .L4837
	move.b (%a0,%d0.l),(%a6)
.L4713:
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
.L4711:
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
	jne .L4703
.L4890:
	move.l -32(%a5),12(%a5)
	move.l %a4,%a3
	move.l %d2,%a4
.L4714:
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
	jeq .L4877
	cmp.l %a0,%d1
	jcs .L4715
	clr.b %d0
	clr.b %d2
.L4716:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4854:
	cmp.l %d1,%d0
	jcc .L4841
	move.b (%a2),(%a0,%d0.l)
	move.l -32(%a5),%a3
	move.b 14(%a3),%d1
	jra .L4741
.L4860:
	cmp.l %a0,%d1
	jcc .L4568
	clr.b %d2
.L4571:
	move.b 71(%a2),(%a1,%d1.l)
	jra .L4567
.L4606:
	lea (46,%a2),%a0
	moveq #59,%d2
	add.l %a2,%d2
	cmp.b #2,%d4
	jeq .L4793
	moveq #50,%d6
	add.l %a2,%d6
	moveq #54,%d5
	add.l %a2,%d5
	moveq #56,%d4
	add.l %a2,%d4
.L4608:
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
	jeq .L4609
	cmp.l %d1,%d0
	jcc .L4828
	move.b (%a0,%d0.l),58(%a2)
.L4613:
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
.L4611:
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
.L4883:
	lea (74,%a2),%a2
	cmp.l -28(%a5),%a2
	jne .L4560
	jra .L4878
.L4827:
	clr.b %d2
	jra .L4603
.L4601:
	cmp.l %a0,%d0
	jcc .L4827
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
	jra .L4603
.L4582:
	cmp.w #2,%d2
	jeq .L4879
.L4584:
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
	jeq .L4585
.L4881:
	cmp.l %d1,%d0
	jcc .L4880
	move.b (%a0,%d0.l),44(%a2)
	cmp.l %d1,%a1
	jcc .L4591
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4592:
	move.b (%a0,%a1.l),18(%a2)
.L4596:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4600
	move.b (%a0,%a1.l),19(%a2)
.L4599:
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
	jra .L4583
.L4879:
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
	jne .L4881
.L4585:
	cmp.l %d1,%d0
	jcc .L4882
	move.b 44(%a2),(%a0,%d0.l)
	cmp.l %d1,%a1
	jcc .L4594
	move.l -32(%a5),%a6
	move.b 14(%a6),%d2
.L4595:
	move.b 18(%a2),(%a0,%a1.l)
.L4597:
	move.l %d0,%a1
	addq.l #2,%a1
	cmp.l %d1,%a1
	jcc .L4600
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
	jra .L4583
.L4826:
	clr.b %d4
	jra .L4579
.L4577:
	cmp.l %a0,%d0
	jcc .L4826
	move.b %d1,(%a1,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d4
	jra .L4579
.L4825:
	clr.b %d1
	jra .L4574
.L4600:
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
	jra .L4583
.L4828:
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
	jra .L4883
.L4609:
	cmp.l %d1,%d0
	jcc .L4828
	move.b 58(%a2),(%a0,%d0.l)
	move.l -32(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4611
.L4852:
	move.l -32(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4568
	clr.b %d2
	move.b (%a1,%d1.l),71(%a2)
	jra .L4567
.L4665:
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
	jeq .L4884
	cmp.l %a0,%d0
	jcc .L4885
	move.b (%a1,%d0.l),10(%a2)
	move.l -20(%a5),%a3
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
.L4839:
	cmp.l %a0,%d1
	jcc .L4725
.L4723:
	move.b (%a1,%d1.l),8(%a2)
.L4724:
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
	jhi .L4729
	tst.b %d0
	jeq .L4730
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
.L4732:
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
	jeq .L4733
	cmp.l %d1,%d0
	jcc .L4840
	move.b (%a1,%d0.l),(%a3)
.L4737:
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
.L4735:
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
	jne .L4732
.L4889:
	move.l %d7,%a2
	move.l -28(%a5),%d7
	move.l -24(%a5),%d4
	lea (110,%a2),%a2
	cmp.l %d7,%a2
	jne .L4664
	jra .L4886
.L4884:
	cmp.l %a0,%d0
	jcc .L4887
	move.b 10(%a2),(%a1,%d0.l)
	move.l -20(%a5),%a3
	move.l 2(%a3),%a1
	move.l 6(%a3),%a0
	move.w (%a3),%d6
	move.b 14(%a3),%d3
	move.l %d1,10(%a3)
	btst #0,%d6
	jne .L4839
	cmp.l %a0,%d1
	jcs .L4728
.L4725:
	clr.b %d3
	jra .L4724
.L4873:
	move.l 12(%a5),%a2
	clr.b 14(%a2)
	move.l %d1,10(%a2)
	move.w (%a6),%d4
	cmp.l %a0,%d1
	jcs .L4755
.L4833:
	move.b %d4,%d3
	clr.b %d5
	move.l 12(%a5),%a6
	move.b %d5,14(%a6)
	addq.l #2,%d0
	move.l %d0,10(%a6)
	tst.b %d3
	jeq .L4888
.L4683:
	btst #0,%d4
	jeq .L4685
	move.l %d6,%a1
	move.w 2(%a1),%d1
	move.w 4(%a1),%d0
.L4686:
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
	jra .L4684
.L4840:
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
	jne .L4732
	jra .L4889
.L4733:
	cmp.l %d1,%d0
	jcc .L4840
	move.b (%a3),(%a1,%d0.l)
	move.l -20(%a5),%a1
	move.b 14(%a1),%d1
	jra .L4735
.L4837:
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
	jne .L4703
	jra .L4890
.L4709:
	cmp.l %d1,%d0
	jcc .L4837
	move.b (%a6),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4711
.L4836:
	clr.b %d1
	jra .L4706
.L4704:
	cmp.l %d1,%d0
	jcc .L4836
	move.b (%a3),(%a0,%d0.l)
	move.l -32(%a5),%a0
	move.b 14(%a0),%d1
	jra .L4706
.L4887:
	cmp.l %a0,%d1
	jcc .L4725
	clr.b %d3
.L4728:
	move.b 8(%a2),(%a1,%d1.l)
	jra .L4724
.L4871:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4820
	clr.b %d3
	jra .L4654
.L4864:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4818
	clr.b %d3
	jra .L4623
.L4868:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4819
	clr.b %d3
	jra .L4642
.L4876:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4821
	clr.b %d3
	jra .L4689
.L4885:
	move.l -20(%a5),%a6
	clr.b 14(%a6)
	move.l %d1,10(%a6)
	cmp.l %a0,%d1
	jcc .L4725
	clr.b %d3
	move.b (%a1,%d1.l),8(%a2)
	jra .L4724
.L4594:
	clr.b %d2
	jra .L4597
.L4882:
	cmp.l %d1,%a1
	jcc .L4594
	clr.b %d2
	move.b 18(%a2),(%a0,%a1.l)
	jra .L4597
.L4880:
	cmp.l %d1,%a1
	jcc .L4591
	clr.b %d2
	move.b (%a0,%a1.l),18(%a2)
	jra .L4596
.L4591:
	clr.b %d2
	jra .L4596
.L4832:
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
	jne .L4891
.L4673:
	cmp.l %a0,%d0
	jcc .L4892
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
	jeq .L4893
	cmp.l %a0,%d1
	jcs .L4678
.L4834:
	clr.b %d5
	jra .L4679
.L4872:
	cmp.l %a0,%d0
	jcc .L4832
	move.l %d6,%a2
	move.b 14(%a2),(%a1,%d0.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d1
	jra .L4670
.L4877:
	cmp.l %a0,%d1
	jcs .L4717
	clr.b %d2
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4793:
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
	jra .L4608
.L4715:
	move.b (%a1,%d1.l),2251(%a6)
.L4718:
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
.L4894:
	move.l 12(%a5),%a2
	move.b %d2,14(%a2)
	addq.l #1,%d1
	move.l %d1,10(%a2)
	movem.l -72(%a5),#23804
	unlk %a5
	rts
.L4819:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4641
.L4717:
	move.b 2251(%a6),(%a1,%d1.l)
	move.l 12(%a5),%a6
	move.b 14(%a6),%d2
	move.b %d2,%d0
	and.b #1,%d0
	jra .L4894
.L4685:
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
	jra .L4684
.L4820:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4653
.L4818:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a3
	move.b %d3,14(%a3)
	move.l %d0,10(%a3)
	jra .L4622
.L4821:
	move.l -32(%a5),12(%a5)
	clr.b %d3
	move.l 12(%a5),%a6
	move.b %d3,14(%a6)
	move.l %d0,10(%a6)
	jra .L4688
.L4892:
	move.w (%a6),%d4
	move.b %d4,%d3
	clr.b %d5
	cmp.l %a0,%d1
	jcc .L4679
.L4682:
	move.b %d3,(%a1,%d1.l)
	jra .L4679
.L4755:
	clr.b %d5
	move.b (%a1,%d1.l),%d3
	jra .L4679
.L4893:
	cmp.l %a0,%d1
	jcc .L4834
	move.b %d3,(%a1,%d1.l)
	jra .L4679
.L4858:
	cmp.l %a0,%a1
	jcc .L4552
	move.l %d6,%a6
	move.b 2247(%a6),(%a2,%a1.l)
	jra .L4550
.L4875:
	move.l #2196,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4690:
	cmp.l %a0,%d1
	jls .L4895
.L4693:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4835
	cmp.l %a0,%d1
	jhi .L4693
.L4895:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4821
	clr.b %d3
	jra .L4690
.L4863:
	move.l #1744,%d4
	sub.l %a0,%d4
	lea (%a6,%d4.l),%a2
	move.l 12(%a5),-32(%a5)
.L4624:
	cmp.l %a0,%d1
	jls .L4896
.L4627:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4829
	cmp.l %a0,%d1
	jhi .L4627
.L4896:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4818
	clr.b %d3
	jra .L4624
.L4870:
	move.l #2160,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4655:
	cmp.l %a0,%d1
	jls .L4897
.L4658:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4831
	cmp.l %a0,%d1
	jhi .L4658
.L4897:
	addq.l #1,%a0
	cmp.l %d0,%a0
	jeq .L4820
	clr.b %d3
	jra .L4655
.L4867:
	move.l #2032,%d4
	sub.l %a0,%d4
	move.l %d6,%a2
	add.l %d4,%a2
	move.l %a3,-32(%a5)
.L4643:
	cmp.l %a0,%d1
	jls .L4898
.L4646:
	move.b (%a2,%a0.l),(%a1,%a0.l)
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4830
	cmp.l %a0,%d1
	jhi .L4646
.L4898:
	addq.l #1,%a0
	cmp.l %a0,%d0
	jeq .L4819
	clr.b %d3
	jra .L4643
.L4699:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_15
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4729:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_16
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4874:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_14
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4554:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4851:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4633:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_12
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4865:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4866:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_13
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4869:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_7
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4853:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4862:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_11
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0, .-f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State3all.constprop.0
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save:
	link.w %a5,#-84
	movem.l #14370,-(%sp)
.L4900:
	move.l 8(%a5),%a0
	btst #0,834(%a0)
	jeq .L4901
	btst #0,185(%a0)
	jeq .L4902
.L4901:
	move.l 8(%a5),%a0
	moveq #-1,%d3
	move.l %d3,818(%a0)
	clr.l 814(%a0)
	moveq #11,%d1
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10,%a0
	moveq #2,%d2
	moveq #0,%d0
	add.l %a0,%d1
.L4907:
	addq.l #1,%a0
	moveq #79,%d3
	cmp.l %d0,%d3
	jcs .L4908
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4908:
	cmp.l %d1,%a0
	jne .L4907
.L4909:
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_11,%a0
	moveq #18,%d1
	subq.l #1,%d2
	jeq .L4899
	moveq #1,%d2
	add.l %a0,%d1
	jra .L4907
.L4902:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a1
	move.l 530(%a1),-80(%a5)
	move.l -80(%a5),-(%sp)
	move.l 534(%a1),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause
	clr.l -(%sp)
	move.l 8(%a5),%a0
	move.l 530(%a0),-(%sp)
	move.l 534(%a0),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L4969
.L4904:
	move.l 8(%a5),%a0
	move.l 554(%a0),%a6
	move.l -80(%a5),-(%sp)
	pea 542(%a0)
	pea -58(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	move.w -58(%a5),%d0
	lea (12,%sp),%sp
	cmp.w #2,%d0
	jeq .L4970
.L4963:
	btst #0,%d0
	jeq .L4935
	moveq #1,%d4
	sub.l -56(%a5),%d4
	move.l %d4,-72(%a5)
	move.l -52(%a5),%d4
	addq.l #1,%d4
	move.l %d4,-68(%a5)
.L4913:
	move.l 8(%a5),%a0
	move.l 546(%a0),-84(%a5)
	moveq #31,%d0
	cmp.l -84(%a5),%d0
	jcc .L4971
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
	jeq .L4937
	move.l -38(%a5),%d0
	move.l %d0,%a0
	cmp.l #5600,%d0
	jhi .L4972
.L4916:
	lea (32,%a0),%a1
	cmp.l -84(%a5),%a1
	jhi .L4973
	tst.l %d0
	jeq .L4937
	move.w %a0,-76(%a5)
	lea (32,%a2),%a6
	move.l %a1,%d3
	add.l %a2,%d3
	move.l #-2128831035,%d2
.L4918:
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
	jne .L4918
.L4915:
	move.l 8(%a5),%a0
	move.l 550(%a0),%d3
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
	move.w -76(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b -75(%a5),7(%a2)
	moveq #8,%d4
	move.l %d4,-24(%a5)
	move.l %d3,-20(%a5)
	moveq #12,%d0
	move.l %d0,-16(%a5)
	move.l -68(%a5),-12(%a5)
	moveq #16,%d1
	move.l %d1,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
.L4919:
	move.l (%a0),%d0
	move.l %d0,%d1
	addq.l #4,%d1
	cmp.l -84(%a5),%d1
	jhi .L4941
	moveq #-5,%d4
	cmp.l %d0,%d4
	jcs .L4941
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
	jne .L4919
	move.l -80(%a5),%a0
	move.b 34(%a0),%d0
	cmp.b #7,%d0
	jhi .L4922
	and.l #255,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 2(%a0,%d0.l),-76(%a5)
	jne .L4974
	move.w #30,%a2
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_47,%d3
.L4912:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10,%a0
	moveq #0,%d0
.L4928:
	tst.l %d1
	jne .L4975
.L4929:
	subq.l #1,%d2
	jeq .L4934
	moveq #1,%d2
	move.l %a2,%d1
	move.l %d3,%a0
	jeq .L4929
	jra .L4975
.L4970:
	move.b -56(%a5),%d0
	cmp.b #-1,%d0
	jne .L4976
.L4911:
	move.l 8(%a5),%a1
	move.b #1,835(%a1)
	moveq #-1,%d0
	move.l %d0,818(%a1)
	clr.l 814(%a1)
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_9,%a0
	moveq #0,%d0
.L4932:
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L4933
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4933:
	addq.l #1,%a0
	cmp.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_9+6,%a0
	jne .L4932
.L4934:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
.L4910:
.L4899:
	movem.l -104(%a5),#17436
	unlk %a5
	rts
.L4969:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	move.l 8(%a5),%a0
	move.l 554(%a0),%a6
	move.l -80(%a5),-(%sp)
	pea 542(%a0)
	pea -58(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE6newestCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	move.w -58(%a5),%d0
	lea (12,%sp),%sp
	cmp.w #2,%d0
	jne .L4963
	jra .L4970
.L4975:
	add.l %a0,%d1
.L4930:
	addq.l #1,%a0
	moveq #79,%d4
	cmp.l %d0,%d4
	jcs .L4931
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L4931:
	cmp.l %d1,%a0
	jne .L4930
	jra .L4929
.L4974:
	move.l -72(%a5),%d0
	add.l %d0,%d0
	add.l -72(%a5),%d0
	add.l %d0,%d0
	move.l %d0,%d2
	add.l %d0,%d2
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
	jlt .L4924
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a1
	move.l (%a1),%a6
	move.l -76(%a5),%d1
	move.l %a2,%d2
	move.l -84(%a5),%d3
	jsr -48(%a6)
	cmp.l %d3,%d0
	jeq .L4977
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a1
	move.l (%a1),%a6
	jsr -132(%a6)
	cmp.l #214,%d0
	jeq .L4939
	cmp.l #223,%d0
	jeq .L4939
.L4924:
	move.w #23,%a2
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_50,%d3
.L4979:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10,%a0
	moveq #0,%d0
	jra .L4928
.L4935:
	moveq #1,%d2
	move.l %d2,-68(%a5)
	clr.l -72(%a5)
	jra .L4913
.L4937:
	clr.w -76(%a5)
	move.l #-2128831035,%d2
	move.l 8(%a5),%a0
	move.l 550(%a0),%d3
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
	move.w -76(%a5),%d0
	lsr.w #8,%d0
	move.b %d0,6(%a2)
	move.b -75(%a5),7(%a2)
	moveq #8,%d4
	move.l %d4,-24(%a5)
	move.l %d3,-20(%a5)
	moveq #12,%d0
	move.l %d0,-16(%a5)
	move.l -68(%a5),-12(%a5)
	moveq #16,%d1
	move.l %d1,-8(%a5)
	move.l %d2,-4(%a5)
	lea (-24,%a5),%a0
	lea (12,%sp),%sp
	jra .L4919
.L4976:
	and.l #255,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_51,%a0
	move.l (%a0),%d3
	move.l 4(%a0),%a2
.L4980:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10,%a0
	moveq #0,%d0
	jra .L4928
.L4972:
	move.w #5600,%a0
	jra .L4916
.L4939:
	move.w #22,%a2
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_48,%d3
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #2,%d2
	moveq #11,%d1
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10,%a0
	moveq #0,%d0
	jra .L4928
.L4977:
	move.l -72(%a5),-(%sp)
	move.l -80(%a5),-(%sp)
	move.l 8(%a5),%a0
	pea 542(%a0)
	pea -64(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4readCs6XXWrYARBkb_10amiga_game_llvm_7888348155677097914
	move.w -64(%a5),%d0
	lea (16,%sp),%sp
	cmp.w #2,%d0
	jeq .L4978
	btst #0,%d0
	jeq .L4924
	move.l -68(%a5),%d4
	cmp.l -62(%a5),%d4
	jeq .L4911
	move.w #23,%a2
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_50,%d3
	jra .L4979
.L4978:
	moveq #0,%d0
	move.b -62(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_51,%a0
	move.l (%a0),%d3
	move.l 4(%a0),%a2
	jra .L4980
.L4922:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_1
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L4971:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_35
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4941:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_34_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4973:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_35_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show:
	link.w %a5,#-768
	movem.l #16186,-(%sp)
.L4982:
	move.l 8(%a5),%a2
	move.w 222(%a2),%d2
	cmp.w #2,%d2
	jne .L5130
.L4983:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%d2
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%d3
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d4
	move.l 8(%a5),%a3
	cmp.w 518(%a3),%d2
	jne .L4985
	cmp.w 520(%a3),%d3
	jeq .L5131
.L4985:
	move.w %d3,-(%sp)
	clr.w -(%sp)
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under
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
	jhi .L4992
	moveq #3,%d5
	cmp.l %d1,%d5
	jne .L4992
	moveq #0,%d1
.L4992:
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
.L4986:
	move.l 8(%a5),%a3
	move.b 148(%a3),%d0
	cmp.b #3,%d0
	jhi .L4988
	tst.b %d0
	jeq .L5077
	move.l 8(%a5),%a3
	tst.b 838(%a3)
	jne .L5077
	move.b 632(%a3),%d2
	cmp.b #16,%d2
	jhi .L4988
	tst.b %d2
	sne %d2
	neg.b %d2
	jra .L4990
.L5077:
	moveq #1,%d2
.L4990:
	move.l 8(%a5),%a3
	moveq #0,%d0
	move.b 516(%a3),%d0
	add.l %d0,%d0
	move.w .L4995(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&7
.L4995:
	.word .L4998-.L4995
	.word .L4996-.L4995
	.word .L4998-.L4995
	.word .L4997-.L4995
	.word .L4996-.L4995
	.word .L4994-.L4995
	.word .L4994-.L4995
.L5130:
	move.l %a2,-(%sp)
	move.l 356(%a2),-(%sp)
	move.l 352(%a2),-(%sp)
	jsr f__RINvMs0_NtCs1s9qtl0SGuZ_9adv_parts4roomNtB6_4Room6groundNCNvMNtCs6XXWrYARBkb_10amiga_game4playNtBX_4Play4show0EBZ_
	lea (12,%sp),%sp
	cmp.b 496(%a2),%d0
	jeq .L4983
	btst #0,%d2
	jeq .L4983
	move.l 8(%a5),%a0
	lea (224,%a0),%a0
	move.l 8(%a5),%a1
	lea (244,%a1),%a1
	move.l 8(%a5),-762(%a5)
.L4987:
	move.l 94(%a0),%d0
	move.l (%a0),%d1
	addq.l #4,%a0
	move.l %d1,90(%a0)
	move.l %d0,-4(%a0)
	cmp.l %a1,%a0
	jne .L4987
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.w 496(%a2),%d0
	ror.w #8,%d0
	move.w %d0,496(%a2)
	move.w #257,244(%a2)
	jra .L4983
.L4996:
	move.l 8(%a5),%a3
	move.b 185(%a3),%d0
	and.b #1,%d0
	eor.b #1,%d0
	and.b %d2,%d0
	and.l #255,%d0
.L4999:
.L5001:
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a3
	move.b 184(%a3),%d0
	move.w %d0,%a0
	move.b 838(%a3),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jeq .L5080
.L5140:
	tst.b %d1
	jne .L5080
	move.b 632(%a3),%d0
	cmp.b #16,%d0
	jhi .L4988
	tst.b %d0
	sne %d0
	neg.b %d0
.L5002:
	move.b %d0,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.b 516(%a3),%d3
	move.b 517(%a3),%d4
	move.l (%a2),%a3
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jeq .L5132
.L5003:
	tst.b %d1
	jeq .L5004
.L5136:
	cmp.b #8,%d1
	jne .L5005
	move.l 8(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d0
	cmp.l 40(%a0),%d0
	jcc .L5133
	move.l 36(%a0),%a1
	moveq #0,%d0
	move.b 2(%a1),%d0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_21,-420(%a5)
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
.L5011:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7picture
	move.w g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+16,%d0
	addq.w #1,%d0
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+16
	move.l 8(%a5),%a2
	move.b 148(%a2),%d4
	addq.l #4,%sp
	cmp.b #3,%d4
	jhi .L4988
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
	jeq .L5047
.L5049:
	clr.w %d2
.L5048:
	move.l 8(%a5),%a2
	tst.b 839(%a2)
	jne .L5084
.L5138:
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
	jne .L5053
.L5139:
	cmp.b #16,%d2
	jhi .L4988
	tst.b %d2
	jeq .L5085
	or.w #32,%d0
	sub.l %a4,%a4
.L5055:
	and.w #255,%d3
	move.l 8(%a5),%a2
	move.w 528(%a2),-762(%a5)
	clr.w %d1
	move.b %d2,%d1
	move.w %d1,-766(%a5)
	btst #0,500(%a2)
	jeq .L5086
	clr.w %d1
	move.b 501(%a2),%d1
	move.w %d1,%a6
	addq.w #1,%a6
.L5056:
	move.l 8(%a5),%a2
	btst #0,502(%a2)
	jeq .L5087
	clr.w %d1
	move.b 503(%a2),%d1
	move.w %d1,%a2
	addq.w #1,%a2
.L5057:
	move.l 8(%a5),%a1
	move.b 220(%a1),%d1
	cmp.b #32,%d1
	jhi .L4988
	move.b 70(%a1),%d5
	cmp.b #4,%d5
	jhi .L4988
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
.L5058:
	move.w 4(%a2),%d3
	move.l (%a2),%d0
	moveq #127,%d4
	cmp.l %d0,%d4
	jcc .L5059
	moveq #127,%d0
.L5059:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a1
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a1
	move.w %d3,(%a1)
	addq.l #6,%a2
	cmp.l %a3,%a2
	jne .L5058
	move.l -762(%a5),8(%a5)
	tst.b %d1
	jeq .L5063
	move.l 8(%a5),%a1
	lea (188,%a1),%a1
	lea g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a2
	and.l #255,%d1
	add.l %a1,%d1
	move.l 8(%a5),-762(%a5)
.L5062:
	move.b (%a1),%d0
	addq.l #1,%a1
	and.w #255,%d0
	move.w %d0,34(%a2)
	addq.l #2,%a2
	cmp.l %d1,%a1
	jne .L5062
	move.l -762(%a5),8(%a5)
.L5063:
	move.w %a0,%d0
	or.b %d2,%d0
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a2
	moveq #0,%d2
.L5061:
	tst.b %d0
	jne .L5134
	move.l 8(%a5),-762(%a5)
.L5064:
	addq.l #1,%d2
	move.w #255,100(%a2)
	addq.l #2,%a2
	moveq #6,%d3
	cmp.l %d2,%d3
	jne .L5064
.L5126:
	move.l -762(%a5),8(%a5)
	move.l 8(%a5),%a2
	move.b 70(%a2),%d4
	cmp.b #4,%d4
	jhi .L4988
	tst.b %d4
	jeq .L5068
	addq.l #6,%a2
	and.l #255,%d4
	lsl.l #4,%d4
	add.l %a2,%d4
	move.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+118,%d1
	lea (-700,%a5),%a3
	move.l 8(%a5),-762(%a5)
.L5069:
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
.L5070:
	move.w (%a0),%d0
	addq.l #2,%a0
	move.w %d0,(%a1)
	addq.l #2,%a1
	cmp.l %a3,%a0
	jne .L5070
	lea (16,%a2),%a2
	addq.l #8,%d1
	cmp.l %a2,%d4
	jne .L5069
	move.l -762(%a5),8(%a5)
.L5068:
	move.w g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+16,%d0
	and.w #31,%d0
	jne .L5071
	move.l 8(%a5),%a2
	move.l 530(%a2),%d0
	moveq #36,%d1
	add.l %d0,%d1
	move.l %d1,-734(%a5)
	moveq #48,%d2
	add.l %d0,%d2
	move.l %d2,-730(%a5)
	moveq #100,%d1
	moveq #0,%d0
	move.l %a2,-762(%a5)
.L5072:
	move.l %d0,%d4
	addq.l #4,%d4
	lea (%a5,%d0.l),%a0
	move.l -734(%a0),%a0
	move.l 4(%a0),%a1
	move.l %a1,%d3
	sub.l 8(%a0),%d3
	moveq #1,%d2
	lea (-622,%a5),%a0
.L5073:
	move.l %d3,-622(%a5)
	move.l %a1,-618(%a5)
	move.l (%a0),%d0
	move.l %d0,%d5
	clr.w %d5
	swap %d5
	move.l %d1,%a0
	moveq #127,%d6
	cmp.l %d1,%d6
	jcc .L5074
	move.w #127,%a0
.L5074:
	move.w %a0,%a0
	add.l %a0,%a0
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a0
	move.w %d5,(%a0)
	move.w %d0,%d5
	move.l %d1,%d0
	addq.l #1,%d0
	moveq #127,%d6
	cmp.l %d0,%d6
	jcc .L5075
	moveq #127,%d0
.L5075:
	ext.l %d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a0
	move.w %d5,(%a0)
	addq.l #2,%d1
	lea (-618,%a5),%a0
	subq.l #2,%d2
	jeq .L5135
	moveq #2,%d2
	jra .L5073
.L5132:
	move.l (%a2),%d0
	moveq #100,%d5
	add.l %d0,%d5
	move.l %d5,818(%a1)
	tst.b %d1
	jne .L5136
.L5004:
	move.l 8(%a5),%a1
	move.b 632(%a1),%d0
	cmp.b #16,%d0
	jhi .L4988
	tst.b %d0
	jne .L5005
	move.w %a0,%d0
	or.b 185(%a1),%d0
	btst #0,%d0
	jeq .L5010
	cmp.l %a3,%d2
	jhi .L5010
	move.l 8(%a5),%a3
	move.l 538(%a3),%d4
	move.l %d4,%a0
	move.b 264(%a0),%d2
	move.b #1,265(%a0)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a3
	move.l (%a3),%a6
	jsr -456(%a6)
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a6
	jsr (%a6)
	cmp.b #1,%d2
	jhi .L5137
	move.l 8(%a5),-762(%a5)
.L5024:
	move.l (%a2),%d1
	move.l 14675972,%d0
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jne .L5024
.L5145:
	move.l -762(%a5),8(%a5)
	jsr (%a6)
	move.l (%a3),%a6
	jsr -462(%a6)
	jra .L5011
.L5047:
	move.l %a6,-(%sp)
	pea -742(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -742(%a5)
	jne .L5049
	lea (896,%a6),%a2
	move.l %a6,%d2
	add.l #1776,%d2
	lea f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds,%a4
	move.l 8(%a5),-762(%a5)
.L5050:
	tst.l (%a2)
	jeq .L5051
	cmp.b #1,12(%a2)
	jeq .L5083
	pea -96(%a2)
	jsr (%a4)
	addq.l #4,%sp
	tst.b %d0
	jne .L5083
.L5051:
	lea (110,%a2),%a2
	cmp.l %d2,%a2
	jne .L5050
	move.l -762(%a5),8(%a5)
	move.b 2245(%a6),%d0
	cmp.b #7,%d0
	jhi .L5049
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
	jeq .L5138
.L5084:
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
	jeq .L5139
.L5053:
	or.w #32,%d0
	move.b %d1,%d4
	and.w #255,%d4
	move.w %d4,%a4
	cmp.b #16,%d2
	jls .L5055
.L4988:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L4998:
	move.l 8(%a5),%a3
	cmp.w #-1,528(%a3)
	sne %d0
	neg.b %d0
	and.b %d2,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point
	move.l 8(%a5),%a3
	move.b 184(%a3),%d0
	move.w %d0,%a0
	move.b 838(%a3),%d1
	lea (12,%sp),%sp
	move.l %a0,%d0
	btst #0,%d0
	jne .L5140
.L5080:
	moveq #1,%d0
	move.b %d0,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a3
	move.b 516(%a3),%d3
	move.b 517(%a3),%d4
	move.l (%a2),%a3
	move.l 8(%a5),%a1
	move.l 818(%a1),%d2
	lea (734,%a1),%a6
	moveq #-1,%d0
	cmp.l %d2,%d0
	jne .L5003
	jra .L5132
.L4994:
	moveq #0,%d0
	move.b %d2,%d0
	jra .L5001
.L5135:
	moveq #4,%d0
	subq.l #8,%d4
	jne .L5072
	move.l -762(%a5),%a2
	move.l 534(%a2),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5count
	addq.l #4,%sp
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+216
	move.w %d1,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+218
.L5071:
	movem.l -808(%a5),#23804
	unlk %a5
	rts
.L5005:
	cmp.l %a3,%d2
	jhi .L5015
	move.l 8(%a5),%a2
	move.l 574(%a2),%a3
	lea (-368,%a5),%a2
	lea (60,%a2),%a1
	move.l %a2,%a0
	move.l 8(%a5),-762(%a5)
.L5016:
	moveq #1,%d1
	move.l %d1,(%a0)
	clr.l 4(%a0)
	clr.b 8(%a0)
	lea (10,%a0),%a0
	cmp.l %a1,%a0
	jne .L5016
	move.l -762(%a5),8(%a5)
	move.l 2248(%a3),%d2
	move.l %d2,-(%sp)
	move.l %a3,-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309,%a6
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d5
	sub.l %d2,%d5
	move.l %d5,-762(%a5)
	cmp.l %d2,%d0
	jls .L5046
	move.l -762(%a5),%a1
	moveq #6,%d1
	cmp.l %a1,%d1
	jcc .L5039
	move.w #6,%a1
.L5039:
	moveq #39,%d5
	cmp.l %d2,%d5
	jcs .L5081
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
.L5041:
	moveq #39,%d6
	cmp.l %d2,%d6
	jcs .L5042
	move.w (%a0),%a4
	move.w 2(%a0),%d6
	moveq #0,%d0
	move.w %a4,%d0
	moveq #0,%d1
	move.w %d6,%d1
	cmp.w %a4,%d6
	jcs .L5043
	cmp.w #2000,%d6
	jhi .L5043
	sub.l %d0,%d1
	add.l %a3,%d0
	cmp.l %a1,%d2
	jeq .L5141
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
	jne .L5041
	move.l -766(%a5),8(%a5)
.L5046:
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
	jcs .L5142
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5011
.L5087:
	sub.l %a2,%a2
	jra .L5057
.L5086:
	sub.l %a6,%a6
	jra .L5056
.L5134:
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309,%a6
	move.l 8(%a5),-762(%a5)
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5088
.L5143:
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5000
	ext.l %d3
	move.l %d3,%d0
	add.l %d3,%d0
	add.l %d0,%d3
	add.l %d3,%d3
	lea (%a3,%d3.l),%a0
	clr.w %d0
	move.b 2004(%a0),%d0
.L5065:
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jeq .L5126
.L5129:
	move.l 2248(%a3),%d0
	move.l %d0,%d3
	add.l %d2,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	cmp.l %d3,%d0
	jhi .L5143
.L5088:
	move.w #255,%d0
	addq.l #1,%d2
	move.w %d0,100(%a2)
	addq.l #2,%a2
	moveq #6,%d1
	cmp.l %d2,%d1
	jne .L5129
	jra .L5126
.L5015:
	move.l 8(%a5),%a3
	move.l 538(%a3),%d1
	move.l 814(%a3),%d0
	moveq #80,%d2
	cmp.l %d0,%d2
	jcs .L5017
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5011
.L5085:
	sub.l %a4,%a4
	jra .L5055
.L5131:
	move.w 522(%a3),%d0
	cmp.w 598(%a3),%d0
	jne .L4985
	cmp.l 524(%a3),%d4
	jcs .L4986
	jra .L4985
.L4997:
	move.l 8(%a5),%a0
	move.l 574(%a0),%a3
	move.l 2248(%a3),%d0
	moveq #0,%d3
	move.b 517(%a0),%d3
	add.l %d0,%d3
	move.l %d0,-(%sp)
	move.l %a3,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309
	addq.l #8,%sp
	cmp.l %d3,%d0
	jls .L5078
	moveq #39,%d0
	cmp.l %d3,%d0
	jcs .L5000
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
	jra .L5001
.L5010:
	move.l 8(%a5),%a1
	move.b 148(%a1),%d0
	cmp.b #3,%d0
	jhi .L4988
	tst.b %d0
	jne .L5019
	move.l 8(%a5),%a0
	moveq #0,%d0
	move.w 528(%a0),%d0
	move.l %d0,-(%sp)
	move.l %a0,-(%sp)
	lea (-84,%a5),%a4
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5order
	lea (12,%sp),%sp
.L5020:
	cmp.l %a3,%d2
	jhi .L5025
	move.l -4(%a5),%d0
	moveq #80,%d1
	cmp.l %d0,%d1
	jcs .L5017
	tst.l %d0
	jne .L5028
	move.l (%a2),%d0
	move.l 8(%a5),%a2
	cmp.l 730(%a2),%d0
	jcc .L5028
	lea (646,%a2),%a6
.L5025:
	pea 84.w
	move.l %a6,-(%sp)
	pea -168(%a5)
	jsr memcpy
	move.l 8(%a5),%a2
	move.l 558(%a2),%a3
	lea (12,%sp),%sp
	moveq #1,%d0
	cmp.l 562(%a2),%d0
	jcc .L5029
	lea (-696,%a5),%a2
	moveq #0,%d2
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb,%a4
	move.l 8(%a5),-762(%a5)
.L5030:
	moveq #0,%d0
	move.b 1(%a3),%d0
	cmp.l %d2,%d0
	jhi .L5031
	moveq #1,%d0
	moveq #0,%d1
.L5032:
	move.l %d0,(%a2)
	move.l %d1,4(%a2)
	addq.l #1,%d2
	addq.l #8,%a2
	moveq #4,%d0
	cmp.l %d2,%d0
	jne .L5030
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
	jhi .L4988
	move.l %d1,%d0
	jne .L5033
	moveq #1,%d0
.L5033:
	subq.l #1,%d0
	move.l 8(%a5),%a3
	move.l 642(%a3),%a0
	and.l #48,%d0
	cmp.l %d0,%a0
	jcc .L5034
	move.l %a0,%d0
.L5034:
	move.l 8(%a5),%a2
	move.l %d0,642(%a2)
	cmp.l %d1,%d0
	jhi .L5144
	move.l 8(%a5),%a3
	move.l 538(%a3),%a1
	move.l -88(%a5),%a0
	moveq #80,%d2
	cmp.l %a0,%d2
	jcs .L5017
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
	jsr f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board
	lea (16,%sp),%sp
	jra .L5011
.L5031:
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
	jra .L5032
.L5081:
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
	jra .L5041
.L5019:
	lea (-84,%a5),%a4
	pea 84.w
	clr.l -(%sp)
	move.l %a4,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	jra .L5020
.L5078:
	moveq #0,%d0
	jra .L5001
.L5028:
	move.l %a4,%a6
	jra .L5025
.L5137:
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
	jeq .L5023
	move.l %d4,%a0
	move.l 12(%a0),%d2
	moveq #0,%d3
	move.l 8(%a5),-762(%a5)
.L5022:
	addq.l #1,%d3
	jsr (%a6)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d5,%d2
	cmp.l %a4,%d3
	jne .L5022
	move.l -762(%a5),8(%a5)
.L5023:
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
	jne .L5024
	jra .L5145
.L5083:
	move.l -762(%a5),8(%a5)
	moveq #4,%d2
	jra .L5048
.L5043:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_42_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5042:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5133:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5000:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5142:
	pea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_20
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5144:
	pea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_19
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5029:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5141:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_43_llvm_17829313658992763309
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5017:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show
	.section	.text.f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run,"ax",@progbits
	.align	2
	.type	f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run, @function
f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run:
	link.w %a5,#-516
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a2
.L5147:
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
.L5149:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
.L5150:
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jls .L5151
	tst.w %d5
	jne .L5156
.L5152:
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jeq .L5151
.L5161:
	move.l %d4,%d1
	addq.l #1,%d1
	moveq #7,%d2
	cmp.l %d4,%d2
	jeq .L5469
	move.l 110(%a2),%d0
	cmp.l %d7,%d0
	jls .L5709
	lea (110,%a2),%a2
	move.l %d4,%d6
	move.l %d1,%d4
.L5156:
	moveq #7,%d1
	cmp.l %d6,%d1
	jcs .L5153
	move.w %d6,%d1
	muls.w #110,%d1
	move.l -486(%a5),%a0
	add.l %d1,%a0
.L5158:
	cmp.l 896(%a0),%d0
	jcc .L5710
	moveq #1,%d5
	move.l %d4,-(%sp)
	move.l -486(%a5),-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	tst.b %d0
	jne .L5161
.L5151:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5150
.L5712:
	move.l %d6,%d4
	tst.w %d5
	jne .L5159
	moveq #0,%d7
	tst.b %d3
	jne .L5711
.L5680:
	move.l -486(%a5),%a2
.L5164:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5709:
	move.l %d4,%d1
	addq.l #2,%d1
	moveq #6,%d6
	cmp.l %d4,%d6
	jeq .L5472
	lea (220,%a2),%a2
	move.l (%a2),%d0
	move.l %d4,%d6
	move.l %d1,%d4
	cmp.l %d7,%d0
	jhi .L5156
	moveq #1,%d5
.L5713:
	addq.l #1,%d4
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jne .L5150
	jra .L5712
.L5710:
	addq.l #1,%d4
	moveq #8,%d5
	cmp.l %d4,%d5
	jeq .L5471
	lea (110,%a2),%a2
	move.l (%a2),%d0
	cmp.l %d7,%d0
	jhi .L5158
	moveq #1,%d5
	jra .L5713
.L5711:
	clr.b %d3
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5150
.L5469:
	moveq #7,%d4
	moveq #1,%d5
.L5162:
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
	jne .L5714
	btst #0,%d0
	jne .L5680
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5715
.L5461:
	clr.l 96(%a6)
.L5174:
	clr.w %d0
	cmp.w %a4,%d0
	jeq .L5680
	moveq #1,%d3
.L5148:
	move.l -486(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d4
	clr.w %d5
	jra .L5150
.L5472:
	move.l %d4,%d6
	moveq #1,%d5
.L5159:
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5162
.L5716:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_33
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5471:
	move.l %d6,%d4
	moveq #1,%d5
	moveq #7,%d1
	cmp.l %d4,%d1
	jcc .L5162
	jra .L5716
.L5715:
	move.l -486(%a5),%a2
	st 2247(%a2)
	clr.l 96(%a6)
	jra .L5174
.L5714:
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
.L5166:
	move.b 105(%a6),%d6
	move.b %d3,%d4
	tst.b %d6
	jne .L5677
	tst.b %d3
	jne .L5678
	tst.w %d7
	jeq .L5717
	moveq #0,%d1
	move.b %d2,%d1
	move.l %d1,%d5
	subq.l #1,%d5
	move.l %d5,-474(%a5)
	cmp.b #24,%d2
	jhi .L5718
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
	move.w .L5182(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&6
.L5182:
	.word .L5187-.L5182
	.word .L5186-.L5182
	.word .L5185-.L5182
	.word .L5184-.L5182
	.word .L5183-.L5182
	.word .L5181-.L5182
.L5183:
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
	jhi .L5719
	not.w %d1
	moveq #15,%d5
	asr.w %d5,%d1
	add.w #-32768,%d1
	move.w %d1,-464(%a5)
.L5211:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5212
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
	move.w %d0,-482(%a5)
.L5213:
	move.b -29(%a5),%d5
.L5210:
	cmp.b #7,-486(%a5)
	jhi .L5199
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
	jeq .L5720
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5228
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
.L5203:
.L5200:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
.L5677:
	move.w %d7,%a4
	move.l -216(%a5),%d7
	move.l -212(%a5),%d6
	move.l -502(%a5),-486(%a5)
.L5167:
	tst.b %d4
	jne .L5680
	tst.b 107(%a6)
	jne .L5174
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jne .L5461
	jra .L5715
.L5184:
	and.l #65535,%d5
	move.l -502(%a5),%a2
	move.l 2324(%a2),%a0
	move.l 2328(%a2),%d0
	move.l %a0,-136(%a5)
	move.l %d0,-132(%a5)
	move.l %d5,%a1
	addq.l #1,%a1
	cmp.l %d0,%d5
	jcc .L5195
	move.b (%a0,%d5.l),-486(%a5)
	move.l %d5,%d1
	addq.l #2,%d1
	cmp.l %d0,%a1
	jcc .L5195
	move.b (%a0,%a1.l),%d6
	addq.l #3,%d5
	move.l %d5,-128(%a5)
	cmp.l %d0,%d1
	jcc .L5195
	move.b (%a0,%d1.l),%d5
	pea -136(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4dots
	move.l %d0,%d3
	clr.w %d3
	swap %d3
	move.w %d3,-464(%a5)
	move.w %d0,-482(%a5)
	addq.l #4,%sp
	jra .L5210
.L5185:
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
	jeq .L5721
	move.l -502(%a5),%a4
	move.w 12(%a4),-466(%a5)
	cmp.w #-1,-466(%a5)
	jeq .L5207
	move.w -466(%a5),-(%sp)
	clr.w -(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jne .L5207
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5493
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
	jeq .L5693
.L5425:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5689
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5689
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5186:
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
	jeq .L5722
	tst.b %d0
	jne .L5723
.L5204:
	move.b %d2,%d5
	subq.b #1,%d5
	move.b 107(%a6),%d2
	cmp.b %d5,%d2
	jls .L5688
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
	jne .L5382
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5187:
	tst.w %d5
	jne .L5724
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
	jeq .L5200
	move.l %d5,%d0
	move.l %d6,%d1
	move.w %d5,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5200
	move.l %d6,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5200
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
.L5761:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5181:
	move.b %d5,-486(%a5)
	move.w %d5,%d0
	and.w #255,%d0
	cmp.b #7,%d5
	jhi .L5199
	mulu.w #74,%d0
	move.l -502(%a5),%a0
	lea 16(%a0,%d0.l),%a2
	lea (70,%a2),%a1
	move.l %a1,-454(%a5)
	move.b 70(%a2),%d6
	cmp.b #-1,%d6
	jeq .L5725
	move.l -502(%a5),%a1
	cmp.b 2246(%a1),%d6
	jne .L5476
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5726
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
	jne .L5479
	move.b %d5,2245(%a4)
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
.L5691:
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5732:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5723:
	move.l %d0,%d4
	lsr.l #8,%d4
	move.l %d4,-482(%a5)
	cmp.b #2,108(%a6)
	seq %d1
	neg.b %d1
	move.b %d0,-486(%a5)
	cmp.b #16,%d0
	jls .L5205
	move.b #16,-486(%a5)
.L5205:
	moveq #0,%d4
	lea (-156,%a5),%a2
	and.l #255,%d1
	move.l %d1,-466(%a5)
.L5206:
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
	jeq .L5379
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
	jeq .L5379
.L5386:
	addq.b #1,%d6
	cmp.b -486(%a5),%d6
	jeq .L5387
	move.l -502(%a5),%a4
	move.l 2324(%a4),%d3
	move.l 2328(%a4),%a4
	jra .L5206
.L5379:
	move.w -154(%a5),%d0
	jne .L5727
.L5385:
	moveq #15,%d0
	cmp.l %d4,%d0
	jcs .L5389
	move.l -502(%a5),%a0
	add.l %d4,%a0
	move.b %d6,2196(%a0)
	addq.l #1,%d4
	jra .L5386
.L5727:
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
	jne .L5385
	jra .L5386
.L5721:
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d2,%d0
	jcc .L5493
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
	jne .L5425
.L5693:
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
.L5734:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5477:
	move.b %d6,-449(%a5)
.L5234:
	move.l -514(%a5),%d1
	move.l -510(%a5),%d2
	move.w %d1,%d2
	clr.w %d1
	swap %d2
	swap %d1
	move.l %d1,%a0
	move.l %d2,%a1
	cmp.l 96(%a6),%a1
	jne .L5239
	move.l -510(%a5),%d1
	lsr.l #8,%d1
	and.l #255,%d1
	cmp.l -474(%a5),%d1
	jcs .L5239
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5239:
	tst.b %d0
	jne .L5237
	move.l -502(%a5),%a4
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
.L5241:
	tst.b %d4
	jeq .L5691
.L5242:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
.L5243:
	cmp.l %d3,%d2
	jeq .L5244
	tst.l (%a2)
	jeq .L5244
	cmp.b #2,12(%a2)
	jeq .L5728
.L5244:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5243
	move.l -478(%a5),%a2
	cmp.b #2,908(%a2)
	jeq .L5729
.L5247:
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
	jne .L5482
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
.L5249:
	tst.l (%a0)
	jeq .L5730
	lea (110,%a0),%a0
	cmp.l %a0,%a1
	jne .L5249
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5250
	move.b #2,2342(%a2)
.L5250:
	moveq #0,%d0
.L5252:
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #7,904(%a4)
.L5689:
	move.b 107(%a6),%d2
.L5688:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5720:
	move.l -502(%a5),%a0
	cmp.b 2246(%a0),%d6
	jne .L5475
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5683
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
	jeq .L5683
	clr.b %d4
	move.b %d6,-449(%a5)
	move.b %d5,-443(%a5)
	move.b %d6,-444(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d0
	jra .L5234
.L5728:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5244
.L5729:
	move.l -478(%a5),%a4
	move.b #3,908(%a4)
	jra .L5247
.L5475:
	move.b %d6,-444(%a5)
	moveq #1,%d4
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5223
.L5224:
	move.b -459(%a5),%d3
	btst #2,%d3
	jne .L5226
	move.l -478(%a5),%a0
	add.l %a4,%a0
	or.b #4,802(%a0)
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5226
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
	jne .L5166
	jra .L5677
.L5223:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5224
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
	jne .L5166
	jra .L5677
.L5226:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5229
	tst.b %d4
	jne .L5731
	move.l -502(%a5),%a2
	move.b -486(%a5),2245(%a2)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
.L5737:
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
	move.l -458(%a5),%d3
	jra .L5243
.L5228:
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
	jne .L5477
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
	jra .L5732
.L5719:
	lsl.w #4,%d1
	move.w %d1,-464(%a5)
	jra .L5211
.L5212:
	lsl.w #4,%d0
	move.w %d0,-482(%a5)
	move.b -29(%a5),%d5
	jra .L5210
.L5724:
	move.l -502(%a5),%a0
	move.l 2324(%a0),%a4
	move.l 2328(%a0),-482(%a5)
	moveq #0,%d0
	move.w %d5,%d0
	move.l %d0,-506(%a5)
	move.l %a4,-148(%a5)
	move.l -482(%a5),-144(%a5)
	cmp.l -482(%a5),%d0
	jcc .L5195
	move.l -506(%a5),%d0
	move.b (%a4,%d0.l),-462(%a5)
	cmp.b #31,-462(%a5)
	jls .L5254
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
	jeq .L5688
	move.l %d4,%d0
	move.l %d5,%d1
	move.w %d4,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5688
	move.l %d5,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5688
.L5383:
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
.L5699:
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5482:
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
	jra .L5249
.L5207:
	move.l -502(%a5),%a2
	move.b 14(%a2),%d6
	move.w %d5,%d0
	lsr.w #8,%d0
	cmp.w #1,%d0
	jeq .L5391
	move.b 2245(%a2),-462(%a5)
	cmp.b #7,-462(%a5)
	jhi .L5392
	move.w %d5,%d0
	and.w #-256,%d0
	move.w %d0,%a1
	move.w #512,%d1
	cmp.w %d0,%d1
	jeq .L5393
	clr.w -432(%a5)
	clr.w -438(%a5)
.L5394:
	moveq #0,%d0
	move.b -462(%a5),%d0
	move.l %d0,-454(%a5)
	move.w -452(%a5),%d0
	muls.w #74,%d0
	move.l -502(%a5),%a4
	lea 16(%a4,%d0.l),%a2
	move.w (%a4),%d0
	btst #0,%d0
	jeq .L5396
	move.w 60(%a2),%d0
	move.b 15(%a4),%d1
	move.w %d1,%a0
	cmp.w 2(%a4),%d0
	jne .L5397
	move.w 62(%a2),%d1
	cmp.w 4(%a4),%d1
	jeq .L5733
.L5397:
	move.w %a0,%d0
	cmp.b #19,%d0
	jls .L5402
	move.b %d2,%d0
	subq.b #1,%d0
	move.b 107(%a6),%d2
	cmp.b %d0,%d2
	jls .L5200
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
	jne .L5425
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d0,%d2
	jra .L5734
.L5733:
	move.w -432(%a5),%d3
	cmp.w 6(%a4),%d3
	jne .L5400
	move.w -438(%a5),%d4
	cmp.w 8(%a4),%d4
	jne .L5400
.L5398:
	move.w #512,%d4
	cmp.w %a1,%d4
	jeq .L5735
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5424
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
	jne .L5419
.L5424:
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
	jne .L5427
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.w #255,%d5
	jhi .L5440
	move.l -502(%a5),%a4
	move.b 2246(%a4),%d0
	cmp.b #-1,%d0
	jeq .L5440
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -112(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	move.b -100(%a5),%d0
	lea (16,%sp),%sp
	cmp.b %d5,%d0
	jhi .L5440
	move.b %d5,%d1
	sub.b %d0,%d1
	cmp.b -99(%a5),%d1
	jcc .L5440
	cmp.w #63,%d5
	jhi .L5435
	move.l -494(%a5),%a4
	move.l -482(%a5),%d0
	btst #0,(%a4,%d0.l)
	jeq .L5736
.L5440:
	cmp.b #-1,%d6
	jeq .L5674
.L5686:
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5439:
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
.L5687:
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	move.l %d0,%d1
	clr.w %d1
	swap %d1
.L5454:
	btst #0,%d1
	jne .L5495
	and.l #255,%d6
	move.l %d6,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -198(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	move.w -194(%a5),%d3
	lea (16,%sp),%sp
	jeq .L5689
	and.l #65535,%d3
	move.l %d3,%d0
	addq.l #1,%d0
	cmp.l %d3,%d2
	jls .L5195
	cmp.l %d0,%d2
	jls .L5195
	move.b (%a2,%d0.l),%d0
	jeq .L5691
	move.b (%a2,%d3.l),%d1
	moveq #0,%d4
	move.b %d1,%d4
	move.l %d4,%a0
	jmi .L5458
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
	jls .L5324
	move.l %a0,%d1
	addq.l #1,%d1
	cmp.l %d1,%d2
	jls .L5324
	clr.w %d0
	move.b (%a2,%a0.l),%d0
	lsl.w #8,%d0
	move.b (%a2,%d1.l),%d1
	and.w #255,%d1
	or.w %d1,%d0
	move.l #256,%d1
.L5442:
	swap %d0
	clr.w %d0
	or.l %d1,%d0
.L5690:
	move.l %d0,-(%sp)
.L5697:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4push
	move.b 107(%a6),%d2
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	lea (12,%sp),%sp
.L5766:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5683:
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
	jra .L5732
.L5722:
	move.b -459(%a5),%d2
	or.b #4,%d2
	move.b %d2,2(%a2)
	clr.w %d0
	or.w #256,%d0
	move.l %d0,-(%sp)
	jra .L5697
.L5476:
	move.b -443(%a5),%d5
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L5224
	jra .L5223
.L5725:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcs .L5233
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5493:
	clr.b %d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5726:
	move.l -502(%a5),%a4
	move.b %d5,2245(%a4)
	move.b 107(%a6),%d2
	move.b -443(%a5),-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-440(%a5)
	move.w -448(%a5),-442(%a5)
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5254:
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
	move.w .L5259(%pc,%d0.l),%a1
	jmp %pc@(2,%a1:w)
	.align	2
	.swbeg	&32
.L5259:
	.word .L5257-.L5259
	.word .L5286-.L5259
	.word .L5285-.L5259
	.word .L5285-.L5259
	.word .L5284-.L5259
	.word .L5283-.L5259
	.word .L5282-.L5259
	.word .L5281-.L5259
	.word .L5280-.L5259
	.word .L5279-.L5259
	.word .L5278-.L5259
	.word .L5277-.L5259
	.word .L5277-.L5259
	.word .L5276-.L5259
	.word .L5275-.L5259
	.word .L5274-.L5259
	.word .L5273-.L5259
	.word .L5272-.L5259
	.word .L5272-.L5259
	.word .L5271-.L5259
	.word .L5270-.L5259
	.word .L5269-.L5259
	.word .L5268-.L5259
	.word .L5267-.L5259
	.word .L5266-.L5259
	.word .L5265-.L5259
	.word .L5264-.L5259
	.word .L5263-.L5259
	.word .L5262-.L5259
	.word .L5261-.L5259
	.word .L5260-.L5259
	.word .L5258-.L5259
.L5229:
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
	jne .L5480
	tst.b %d4
	jne .L5481
	move.b -486(%a5),2245(%a4)
	move.b %d5,-430(%a5)
	move.b -444(%a5),-449(%a5)
	move.w -482(%a5),-440(%a5)
	move.w -464(%a5),-442(%a5)
	move.b %d5,-443(%a5)
	move.w -440(%a5),-446(%a5)
	move.w -442(%a5),-448(%a5)
	jra .L5737
.L5730:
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
	jra .L5689
.L5717:
	move.l -458(%a5),%d4
	move.l %a6,%a4
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5176
	move.b #1,2342(%a2)
.L5176:
	move.l %d4,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	addq.l #8,%sp
	btst #0,2244(%a2)
	jne .L5164
	tst.b 107(%a4)
	jne .L5164
	move.l -478(%a5),%a0
	cmp.b #2,908(%a0)
	jeq .L5460
	clr.l 96(%a4)
.L5738:
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5460:
	st 2247(%a2)
	clr.l 96(%a4)
	jra .L5738
.L5387:
	tst.l %d4
	jeq .L5204
	move.l -502(%a5),%a2
	move.b %d4,2249(%a2)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #6,904(%a4)
.L5695:
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5678:
	move.l -502(%a5),%a2
	move.l %a2,8(%a5)
	movem.l -556(%a5),#23804
	unlk %a5
	jra f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
.L5233:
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
	jeq .L5235
	move.b -430(%a5),%d5
	move.w -440(%a5),-482(%a5)
	move.w -442(%a5),-464(%a5)
	clr.b %d0
	jra .L5234
.L5396:
	move.l -482(%a5),-(%sp)
	move.l -454(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	pea -186(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game6beside
	move.b -181(%a5),%d0
	lea (16,%sp),%sp
	cmp.b #2,%d0
	jeq .L5403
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
	jeq .L5739
	move.l -166(%a5),%a0
	move.w (%a2),%d0
	cmp.w #2,%d0
	jeq .L5491
	btst #0,13(%a2)
	jne .L5740
	btst #0,7(%a2)
	jeq .L5423
	move.w 8(%a2),%d0
	move.w 10(%a2),%d1
.L5422:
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
.L5420:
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
.L5746:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5382:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5496
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcc .L5383
.L5496:
	move.l -502(%a5),%a2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
	move.b %d5,%d2
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5481:
	move.b -444(%a5),-449(%a5)
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
.L5237:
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
	jne .L5242
	jra .L5691
.L5391:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5426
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
	jeq .L5426
.L5419:
	move.l %d2,%d0
	move.l %d3,%d1
	move.w %d2,%d1
	swap %d1
	cmp.l 96(%a6),%d1
	jne .L5424
	move.l %d3,%d0
	lsr.l #8,%d0
	and.l #255,%d0
	cmp.l -474(%a5),%d0
	jcs .L5424
	move.l -502(%a5),%a4
	clr.w 2252(%a4)
	jra .L5424
.L5735:
	cmp.b -462(%a5),%d5
	jeq .L5410
	move.w %d5,%d3
	and.w #255,%d3
	cmp.b #7,%d5
	jhi .L5411
	mulu.w #74,%d3
	move.l -502(%a5),%a4
	move.w 78(%a4,%d3.l),%a0
	move.w 76(%a4,%d3.l),%a1
	cmp.w %a1,%d0
	jne .L5412
	cmp.w %a0,%d1
	jne .L5412
	move.b 71(%a2),-483(%a5)
.L5417:
	move.b -483(%a5),71(%a2)
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5426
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
	jne .L5419
.L5426:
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
	jeq .L5741
.L5427:
	cmp.b #-1,%d6
	jeq .L5742
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	moveq #0,%d3
	move.b %d6,%d3
	move.l %d3,-474(%a5)
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5449:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jeq .L5455
.L5495:
	move.l #256,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5690
.L5455:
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
	jra .L5687
.L5741:
	lsr.l #8,%d0
	move.b %d0,%d4
	cmp.b #-1,%d6
	jne .L5686
.L5674:
	cmp.b #-1,%d4
	jeq .L5743
	move.b %d4,%d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	jra .L5439
.L5480:
	move.b -444(%a5),-449(%a5)
	move.b %d4,%d0
	move.b %d5,-443(%a5)
	move.w -482(%a5),-446(%a5)
	move.w -464(%a5),-448(%a5)
	moveq #1,%d4
	jra .L5234
.L5731:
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
	jra .L5737
.L5479:
	move.b -443(%a5),%d5
	move.b -444(%a5),-449(%a5)
	move.w -446(%a5),-482(%a5)
	move.w -448(%a5),-464(%a5)
	clr.b %d0
	jra .L5234
.L5393:
	move.w %d5,%d0
	and.w #255,%d0
	move.w %d5,%d1
	and.w #248,%d1
	jne .L5395
	mulu.w #74,%d0
	move.l -502(%a5),%a2
	move.w 76(%a2,%d0.l),-432(%a5)
	move.w 78(%a2,%d0.l),-438(%a5)
	jra .L5394
.L5400:
	move.w %a0,%d3
	cmp.b #3,%d3
	jhi .L5398
.L5402:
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
	jeq .L5744
	move.l -478(%a5),%a2
	move.l -486(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #3,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5403:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5424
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
	jeq .L5424
	jra .L5419
.L5235:
	move.l -502(%a5),%a2
	move.b %d5,2245(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5742:
	moveq #1,%d0
	cmp.l %d2,%d0
	jcc .L5745
	move.b 1(%a2),%d6
	moveq #0,%d5
	move.w -466(%a5),%d5
	and.l #65535,%d3
	move.l %d3,-486(%a5)
	tst.b %d6
	jne .L5675
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	clr.b %d6
	clr.l -474(%a5)
.L5749:
	move.l %d5,-(%sp)
	move.l -474(%a5),-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5495
	jra .L5455
.L5739:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5424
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
	jeq .L5424
	jra .L5419
.L5744:
	cmp.b #2,%d1
	jeq .L5396
	cmp.w %a1,%d4
	jls .L5396
	move.l -478(%a5),%a2
	move.l -506(%a5),900(%a2)
	move.b -462(%a5),904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5740:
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
	jra .L5420
.L5491:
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
	jra .L5746
.L5736:
	move.l -482(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -26(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object
	lea (16,%sp),%sp
	btst #1,-4(%a5)
	jeq .L5440
	cmp.b #1,%d6
	jeq .L5437
	cmp.b #-1,%d6
	jne .L5686
	cmp.b #-1,%d4
	jeq .L5443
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
	jeq .L5443
	move.b %d4,%d6
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5687
.L5423:
	btst #0,%d0
	jeq .L5491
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
	jra .L5420
.L5437:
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
	jne .L5439
.L5443:
	move.l -502(%a5),%a2
	clr.w %d0
	move.b 2245(%a2),%d0
	lsl.w #8,%d0
	or.w %d5,%d0
	moveq #4,%d1
	swap %d0
	clr.w %d0
	or.l %d1,%d0
	jra .L5690
.L5258:
	clr.b 107(%a6)
	move.l -502(%a5),%d0
	add.l #1776,%d0
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5313:
	clr.l (%a0)
	lea (110,%a0),%a0
	cmp.l %a0,%d0
	jne .L5313
	move.l -502(%a5),%a2
	clr.b 2250(%a2)
	lea (16,%a2),%a0
.L5365:
	move.w #2,(%a0)
	lea (74,%a0),%a0
	cmp.l -494(%a5),%a0
	jne .L5365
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
	jne .L5166
	jra .L5677
.L5410:
	subq.b #1,%d2
	cmp.b 107(%a6),%d2
	jcc .L5426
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
	jne .L5419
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
	jne .L5427
	jra .L5741
.L5412:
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
	jlt .L5747
.L5414:
	tst.l %d1
	jlt .L5748
	move.l %d1,%a0
.L5415:
	cmp.l %d0,%a0
	jls .L5416
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.b %d1,-483(%a5)
	jra .L5417
.L5747:
	move.l %a1,%d0
	sub.l %d3,%d0
	jra .L5414
.L5748:
	sub.l %d4,%a0
	jra .L5415
.L5416:
	cmp.w #0,%a4
	jlt .L5417
	move.b #3,-483(%a5)
	jra .L5417
.L5675:
	and.l #255,%d6
	moveq #0,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
.L5446:
	move.l %d3,-474(%a5)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -192(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-190(%a5)
	jeq .L5447
	move.l %d5,-(%sp)
	move.l %d3,-(%sp)
	move.l -486(%a5),-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a4)
	lea (20,%sp),%sp
	btst #16,%d0
	jne .L5450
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
	jne .L5450
.L5447:
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5446
	moveq #0,%d3
.L5451:
.L5452:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	pea -162(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4verb
	lea (16,%sp),%sp
	cmp.w #-1,-160(%a5)
	jne .L5453
	addq.l #1,%d3
	cmp.l %d3,%d6
	jne .L5451
	clr.b %d6
	clr.l -474(%a5)
	jra .L5749
.L5450:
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
	jne .L5495
	jra .L5455
.L5453:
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
	jne .L5495
	jra .L5455
.L5743:
	clr.b %d6
	and.l #65535,%d3
	lea f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game7look_up,%a4
	move.l #65535,-(%sp)
	moveq #0,%d0
	move.b %d6,%d0
	move.l %d0,-(%sp)
	move.l %d3,-(%sp)
	jra .L5687
.L5260:
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	lea (%a6,%a0.l),%a1
	move.l -474(%a5),%d0
.L5312:
	move.l %d0,%d1
	btst #0,-2(%a1)
	jeq .L5362
	tst.b -1(%a1)
	jeq .L5363
.L5362:
	subq.l #4,%a1
	cmp.l %a6,%a1
	jeq .L5486
	subq.l #1,%d0
	jra .L5312
.L5363:
	move.l %d0,-474(%a5)
	cmp.b %d2,%d0
	jcs .L5487
	move.b 107(%a6),%d2
.L5750:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5486:
	move.b -483(%a5),%d2
	moveq #0,%d1
.L5364:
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
	jeq .L5200
	move.l -470(%a5),%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l %d6,%d1
	jhi .L5200
	move.l -474(%a5),%d0
	move.l -470(%a5),%d1
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5200
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5750
.L5487:
	move.b %d0,%d2
	jra .L5364
.L5261:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.b %d2
	jne .L5358
	move.l -502(%a5),%a4
	clr.w 2240(%a4)
	move.l -466(%a5),2228(%a4)
	tst.w %d0
	jeq .L5685
	move.l -502(%a5),%a4
	tst.w 2238(%a4)
	jne .L5361
	move.w #16384,2238(%a4)
.L5361:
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
.L5359:
	move.l -502(%a5),%a2
	move.w %d0,(%a2,%d1.l)
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #5,904(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a2),%d3
	and.b #1,%d3
	move.b %d3,%d4
.L5752:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5262:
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
	jeq .L5751
	move.w %d2,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5355
	move.w %d2,%d1
	not.w %d1
	moveq #15,%d2
	asr.w %d2,%d1
	add.w #-32768,%d1
	move.w %d1,-416(%a5)
.L5356:
	move.w %d0,%d1
	add.w #-2048,%d1
	cmp.w #-4097,%d1
	jhi .L5357
	not.w %d0
	moveq #15,%d3
	asr.w %d3,%d0
	add.w #-32768,%d0
	move.w %d0,-414(%a5)
	move.w -418(%a5),%d0
.L5309:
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
.L5753:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5263:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d1
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	cmp.b 2251(%a4),%d1
	jeq .L5699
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
.L5762:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5358:
	move.l -502(%a5),%a2
	move.w #16384,2240(%a2)
	move.l -466(%a5),2228(%a2)
	tst.w %d0
	jne .L5361
	move.w #16384,%d0
.L5685:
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
	jra .L5752
.L5355:
	lsl.w #4,%d2
	move.w %d2,-416(%a5)
	jra .L5356
.L5751:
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
	jra .L5753
.L5357:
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
	jra .L5753
.L5264:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a4
	tst.w 2252(%a4)
	jne .L5699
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
	jne .L5166
	jra .L5677
.L5265:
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
.L5756:
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5266:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5754
.L5351:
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
	jne .L5166
	jra .L5677
.L5267:
	cmp.l -482(%a5),%d6
	jcc .L5195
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
	jne .L5166
	jra .L5677
.L5754:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5351
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.w #8,904(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5268:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d3
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	lea (896,%a2),%a2
	moveq #0,%d2
.L5347:
	cmp.l -458(%a5),%d2
	jeq .L5348
	tst.l (%a2)
	jeq .L5348
	cmp.b 10(%a2),%d3
	jeq .L5755
.L5348:
	addq.l #1,%d2
	lea (110,%a2),%a2
	moveq #8,%d0
	cmp.l %d2,%d0
	jne .L5347
	cmp.b 106(%a6),%d3
	jne .L5689
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	addq.l #8,%sp
	jra .L5756
.L5755:
	move.l %d2,-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L5348
.L5269:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%d1
	add.l #1776,%d1
	move.l -502(%a5),%a0
	lea (896,%a0),%a0
.L5345:
	tst.l (%a0)
	jeq .L5346
	cmp.b 10(%a0),%d2
	jeq .L5689
.L5346:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5345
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
	jne .L5166
	jra .L5677
.L5270:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d2
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L5757
.L5301:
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
	jne .L5166
	jra .L5677
.L5271:
	move.l %d6,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w -138(%a5),(%a2)
	addq.l #4,%sp
	tst.w %d0
	jne .L5300
	moveq #1,%d0
.L5300:
	and.l #65535,%d0
	move.l -478(%a5),%a4
	move.l %d0,900(%a4)
	move.w #1,904(%a4)
	move.b 107(%a6),%d2
	jra .L5688
.L5757:
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6barred
	addq.l #8,%sp
	tst.b %d0
	jeq .L5301
	move.l -478(%a5),%a4
	clr.l 900(%a4)
	move.w #8,904(%a4)
	move.b 107(%a6),%d2
	jra .L5688
.L5272:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	moveq #0,%d2
	move.b %d0,%d2
	cmp.b #63,%d0
	jhi .L5343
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
	jra .L5732
.L5273:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5195
	cmp.l -482(%a5),%d0
	jcc .L5195
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	moveq #0,%d0
	move.b %d1,%d0
	cmp.b #63,%d1
	jhi .L5342
	move.l -502(%a5),%a0
	add.l %d0,%a0
	move.b %d2,1680(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5280:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5195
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
	jhi .L5337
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
	jra .L5732
.L5276:
	addq.w #8,%d5
	move.w %d5,(%a2)
	swap %d6
	clr.w %d6
	moveq #3,%d0
	or.l %d6,%d0
	move.l %d0,-(%sp)
	jra .L5697
.L5284:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5195
	cmp.l -482(%a5),%d0
	jcc .L5195
	move.b (%a4,%d6.l),%d1
	move.b (%a4,%d0.l),%d2
	addq.w #3,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d1
	jhi .L5321
	moveq #0,%d0
	move.b %d1,%d0
	muls.w #74,%d0
	move.l -502(%a5),%a2
	lea 16(%a2,%d0.l),%a0
	cmp.w #2,(%a0)
	jeq .L5758
	move.b %d2,44(%a0)
	move.b 107(%a6),%d2
	jra .L5688
.L5285:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d2
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%a0
	jcc .L5195
	move.b (%a4,%a0.l),%d3
	cmp.b #2,-462(%a5)
	jeq .L5759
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
	jeq .L5320
.L5319:
	cmp.b #7,%d2
	jhi .L5366
	moveq #0,%d1
	move.b %d2,%d1
	move.w %d1,%d4
	muls.w #74,%d4
	move.l -502(%a5),%a4
	cmp.b #-1,86(%a4,%d4.l)
	jeq .L5320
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
	jeq .L5689
	move.l -478(%a5),%a4
	move.l -172(%a5),900(%a4)
	move.b %d2,904(%a4)
	move.b #3,905(%a4)
	move.b 107(%a6),%d2
	jra .L5688
.L5758:
	move.b %d2,71(%a0)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5286:
	move.l -506(%a5),%d0
	addq.l #2,%d0
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d2
	move.l %d0,-140(%a5)
	pea -148(%a5)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules3runNtB2_4Code4word
	move.w %d0,%d4
	moveq #0,%d3
	move.b %d2,%d3
	addq.l #4,%sp
	cmp.b #1,-438(%a5)
	jeq .L5316
	move.l %a6,-(%sp)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L5760
.L5316:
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
	jne .L5166
	jra .L5677
.L5257:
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
	jeq .L5200
	move.l %d1,%d5
	lsr.l #8,%d5
	moveq #0,%d6
	not.b %d6
	and.l %d5,%d6
	cmp.l -474(%a5),%d6
	jcs .L5200
	move.w %d0,%d1
	swap %d1
	cmp.l -466(%a5),%d1
	jne .L5200
	move.l -502(%a5),%a2
	clr.w 2252(%a2)
	move.b 107(%a6),%d2
	jra .L5761
.L5760:
	move.l %d3,-(%sp)
	move.l -458(%a5),-(%sp)
	move.l -502(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game6hushed
	lea (12,%sp),%sp
	tst.b %d0
	jeq .L5316
	move.l -478(%a5),%a2
	clr.l 900(%a2)
	move.b %d2,904(%a2)
	move.b #9,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5320:
	move.l -502(%a5),%a2
	tst.b 2342(%a2)
	jne .L5695
	move.l -502(%a5),%a4
	move.b #3,2342(%a4)
	move.b 107(%a6),%d2
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	subq.w #1,%d7
	tst.b %d2
	jne .L5166
	jra .L5677
.L5759:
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
	jra .L5319
.L5282:
	cmp.l -482(%a5),%d6
	jcc .L5195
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
	jne .L5691
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #31,%d0
	jhi .L5695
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
	jra .L5762
.L5283:
	move.l -506(%a5),%d1
	addq.l #2,%d1
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d4
	move.l -506(%a5),%d0
	addq.l #3,%d0
	cmp.l -482(%a5),%d1
	jcc .L5195
	move.b (%a4,%d1.l),%d3
	cmp.l -482(%a5),%d0
	jcc .L5195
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
	jcc .L5324
	move.l %d0,%d1
	addq.l #1,%d1
	cmp.l -482(%a5),%d1
	jcc .L5324
	move.b (%a4,%d0.l),%d0
	move.b (%a4,%d1.l),%d1
	cmp.b #7,%d4
	jhi .L5326
	lsl.w #8,%d0
	and.w #255,%d1
	or.w %d1,%d0
	muls.w #74,%d5
	move.l -502(%a5),%a2
	move.w #2,16(%a2,%d5.l)
	clr.w 80(%a2,%d5.l)
	tst.b %d3
	jeq .L5763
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
	jeq .L5691
	move.l -478(%a5),%a2
	move.l %d2,900(%a2)
	move.b %d4,904(%a2)
	move.b #4,905(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5281:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d2
	addq.w #2,%d5
	move.w %d5,(%a2)
	move.l -502(%a5),%a2
	move.b 2248(%a2),%d0
	cmp.b #32,%d0
	jhi .L5764
	tst.b %d0
	jeq .L5691
	and.l #255,%d0
	move.l -498(%a5),%d3
	add.l %d0,%d3
	move.l -498(%a5),%a0
	moveq #0,%d1
.L5333:
	move.l %d1,%a1
	addq.l #1,%d1
	cmp.b (%a0),%d2
	jeq .L5765
	addq.l #1,%a0
	cmp.l %d3,%a0
	jne .L5333
	move.b 107(%a6),%d2
	jra .L5688
.L5274:
	cmp.l -482(%a5),%d6
	jcc .L5195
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
	jra .L5766
.L5763:
	move.l %d2,62(%a2,%d5.l)
	move.l -466(%a5),66(%a2,%d5.l)
	clr.w 70(%a2,%d5.l)
	move.w %d0,72(%a2,%d5.l)
	move.w #2,74(%a2,%d5.l)
	move.b 107(%a6),%d2
	jra .L5688
.L5278:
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
	jne .L5767
	move.w -138(%a5),(%a2)
	move.b 107(%a6),%d2
	move.l -502(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	move.b %d3,%d4
	jra .L5732
.L5279:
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
	jne .L5294
	move.w %d4,%d3
.L5294:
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
	jra .L5766
.L5275:
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d0
	addq.w #2,%d5
	move.w %d5,(%a2)
	cmp.b #7,%d0
	jhi .L5341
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
	jne .L5166
	jra .L5677
.L5277:
	move.l -506(%a5),%a0
	addq.l #2,%a0
	cmp.l -482(%a5),%d6
	jcc .L5195
	move.b (%a4,%d6.l),%d2
	moveq #0,%d3
	move.b %d2,%d3
	move.l -506(%a5),%d4
	addq.l #3,%d4
	move.l %d4,-474(%a5)
	cmp.l -482(%a5),%a0
	jcc .L5195
	move.b (%a4,%a0.l),%d4
	moveq #0,%d0
	move.b %d4,%d0
	add.l %d0,%d0
	add.w -472(%a5),%d0
	move.w %d0,(%a2)
	tst.b %d2
	jlt .L5338
	move.l -490(%a5),%a2
	add.l %d3,%a2
	move.b (%a2),%d5
	cmp.b #11,-462(%a5)
	jeq .L5768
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
	jls .L5373
	cmp.b #1,%d4
	sne %d0
	add.b %d4,%d0
	jne .L5374
	moveq #1,%d0
.L5374:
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
	jeq .L5376
	cmp.b -466(%a5),%d1
	scc %d5
	neg.b %d5
	move.b %d5,-483(%a5)
.L5376:
	move.l -502(%a5),%a0
	move.l %d2,2216(%a0)
	move.l %d3,2220(%a0)
	add.b -483(%a5),%d0
.L5372:
	move.b %d0,%d1
	addq.b #1,%d1
	move.b %d1,(%a2)
	and.l #255,%d0
	add.l %d0,%d0
	add.l -474(%a5),%d0
	cmp.l -482(%a5),%d0
	jcc .L5324
	move.l %d0,%a0
	addq.l #1,%a0
	cmp.l -482(%a5),%a0
	jcc .L5324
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
	jra .L5766
.L5765:
	move.l %d0,%a0
	sub.l %d1,%a0
	moveq #32,%d3
	sub.l %d0,%d3
	add.l %d1,%d3
	cmp.l %a1,%d3
	jcs .L5769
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
	jne .L5166
	jra .L5677
.L5767:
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
	jra .L5766
.L5373:
	tst.b %d4
	jne .L5377
	moveq #1,%d4
.L5377:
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
	jra .L5372
.L5768:
	move.b %d4,%d0
	subq.b #1,%d0
	cmp.b %d0,%d5
	jcc .L5372
	move.b %d5,%d0
	jra .L5372
.L5338:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_56
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5411:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_47
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5343:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_59
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5769:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_54
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L5326:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_52
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5337:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_55
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5341:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_57
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5199:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_43
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5745:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_30
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5392:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_48
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5395:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_49
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5195:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5435:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_8
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5153:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5764:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_53
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5342:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_58
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5321:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_51
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5366:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_50
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5718:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_40
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5389:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_41
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5324:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5458:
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
.L5771:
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
	jeq .L5804
	move.b (%a5),2245(%a2)
	move.l %d4,2216(%a2)
	move.l %d5,2220(%a2)
	moveq #2,%d0
	cmp.l %d3,%d0
	jcc .L5773
	move.b 2(%a5),%d1
	jne .L5805
	moveq #6,%d2
	cmp.l %d3,%d2
	jcc .L5806
	move.b 6(%a5),%d4
	jne .L5790
	moveq #13,%d2
	cmp.l %d3,%d2
	jcc .L5779
.L5789:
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
.L5809:
	move.b 6(%a5),%d4
	jeq .L5789
.L5790:
	and.l #255,%d4
	moveq #0,%d2
	moveq #38,%d5
	add.l %sp,%d5
	lea f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story6object,%a6
	lea (1679,%a2),%a4
	lea (607,%a2),%a3
.L5787:
	move.l %d2,-(%sp)
	move.l %d3,-(%sp)
	move.l %a5,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	moveq #64,%d0
	cmp.l %d2,%d0
	jeq .L5807
	addq.l #1,%d2
	move.b 59(%sp),(%a4,%d2.l)
	move.b 60(%sp),%d0
	and.b #1,%d0
	move.b %d0,(%a3,%d2.l)
	cmp.l %d4,%d2
	jne .L5787
	moveq #13,%d2
	cmp.l %d3,%d2
	jcs .L5789
	jra .L5779
.L5805:
	and.l #255,%d1
	subq.l #1,%d1
	moveq #63,%d0
	cmp.l %d1,%d0
	jcs .L5808
.L5778:
	moveq #19,%d2
	cmp.l %d3,%d2
	jcc .L5779
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	cmp.l %d3,%d0
	jhi .L5784
	lea (1776,%a2),%a0
	and.l #65535,%d1
	add.l %d1,%d1
	add.l %d1,%d1
	lea (1780,%a2),%a1
	add.l %d1,%a1
.L5783:
	move.l %d3,%d1
	sub.l %d0,%d1
	moveq #3,%d2
	cmp.l %d1,%d2
	jcc .L5784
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
	jeq .L5809
.L5782:
	moveq #0,%d0
	move.b 18(%a5),%d0
	lsl.l #8,%d0
	or.b 19(%a5),%d0
	add.l #-1776,%d0
	sub.l %a2,%d0
	add.l %a0,%d0
	cmp.l %d3,%d0
	jls .L5783
.L5784:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L5808:
	moveq #63,%d1
	jra .L5778
.L5807:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_18_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5779:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5806:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_4
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5773:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_4_llvm_10776094822545513896
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5804:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin, .-f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5811:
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
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4load,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4load, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4load:
	link.w %a5,#-52
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
.L5814:
	clr.l -(%sp)
	pea 1.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5point
	move.b #1,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0
	move.l 8(%a5),%a0
	move.l 530(%a0),%a2
	move.l %a2,-(%sp)
	move.l 534(%a0),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause
	clr.l -(%sp)
	move.l 8(%a5),%a1
	move.l 530(%a1),-(%sp)
	move.l 534(%a1),%d0
	addq.l #6,%d0
	move.l %d0,-(%sp)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4lookCs6XXWrYARBkb_10amiga_game
	lea (32,%sp),%sp
	tst.b %d0
	jeq .L5864
.L5815:
	move.l %a2,-(%sp)
	move.l 8(%a5),%a0
	pea 542(%a0)
	pea -26(%a5)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs6XXWrYARBkb_10amiga_game
	lea (12,%sp),%sp
	btst #0,-26(%a5)
	jeq .L5816
	moveq #0,%d0
	move.b -25(%a5),%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	add.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_51,%a0
	move.l (%a0),-50(%a5)
	move.l 4(%a0),-46(%a5)
	move.l 8(%a5),%a0
	moveq #-1,%d2
	move.l %d2,818(%a0)
	clr.l 814(%a0)
	move.w #2,%a2
	moveq #12,%d1
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_5,%a0
	moveq #0,%d0
.L5817:
	tst.l %d1
	jne .L5865
.L5820:
	moveq #1,%d1
	cmp.l %a2,%d1
	jeq .L5823
	move.w #1,%a2
	move.l -46(%a5),%d1
	move.l -50(%a5),%a0
	jeq .L5820
	jra .L5865
.L5816:
	move.l -24(%a5),-50(%a5)
	jeq .L5866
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
	jne .L5867
.L5825:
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
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin
	lea (16,%sp),%sp
.L5823:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	move.l -60(%a5),%d2
	move.l -56(%a5),%a2
	unlk %a5
	rts
.L5864:
	clr.l -(%sp)
	pea 2.w
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait
	lea (12,%sp),%sp
	jra .L5815
.L5865:
	add.l %a0,%d1
.L5821:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5822
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5822:
	cmp.l %d1,%a0
	jne .L5821
	jra .L5820
.L5866:
	move.l 8(%a5),%a0
	moveq #-1,%d1
	move.l %d1,818(%a0)
	clr.l 814(%a0)
	moveq #12,%d1
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_5,%a0
	move.w #2,%a2
	moveq #0,%d0
	add.l %a0,%d1
.L5833:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5834
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5834:
	cmp.l %d1,%a0
	jne .L5833
.L5835:
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_6,%a0
	moveq #23,%d1
	moveq #1,%d2
	cmp.l %a2,%d2
	jeq .L5823
	move.w #1,%a2
	add.l %a0,%d1
	jra .L5833
.L5867:
	move.l -30(%a5),%d2
	cmp.l -6(%a5),%d2
	jne .L5825
	moveq #3,%d0
	cmp.l -42(%a5),%d0
	jcc .L5826
	move.b 2245(%a2),%d1
	move.l -46(%a5),%a0
	cmp.b 3(%a0),%d1
	jcc .L5825
	move.b 2246(%a2),%d0
	moveq #5,%d1
	cmp.l -42(%a5),%d1
	jcc .L5828
	move.l -46(%a5),%a0
	cmp.b 5(%a0),%d0
	jcs .L5830
	cmp.b #-1,%d0
	jne .L5825
.L5830:
	move.b 2251(%a2),-50(%a5)
	cmp.b #-1,%d0
	jeq .L5831
	move.l #512,%d1
	or.b %d0,%d1
	move.l %d1,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5831:
	cmp.b #-1,-50(%a5)
	jeq .L5832
	move.l #256,%d2
	or.b -50(%a5),%d2
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4tell
	addq.l #8,%sp
.L5832:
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
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_8,%a0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_8+7,%d1
	moveq #0,%d0
.L5837:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L5838
	move.l 8(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l 8(%a5),%a1
	move.l 814(%a1),%d0
	addq.l #1,%d0
	move.l %d0,814(%a1)
.L5838:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L5837
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l 8(%a5),%a0
	move.l %d0,822(%a0)
	move.l -60(%a5),%d2
	move.l -56(%a5),%a2
	unlk %a5
	rts
.L5828:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_29
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5826:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4load, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4load
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row:
	move.l %a2,-(%sp)
	move.l 8(%sp),%a2
.L5869:
	move.b 15(%sp),%d0
	add.b #56,%d0
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L5872(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&56
.L5872:
	.word .L5880-.L5872
	.word .L5879-.L5872
	.word .L5878-.L5872
	.word .L5877-.L5872
	.word .L5876-.L5872
	.word .L5875-.L5872
	.word .L5874-.L5872
	.word .L5873-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
	.word .L5868-.L5872
.L5879:
	btst #0,185(%a2)
	jeq .L5891
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L5871:
.L5868:
	move.l (%sp)+,%a2
	rts
.L5873:
	moveq #5,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
.L5880:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin
.L5878:
	btst #0,185(%a2)
	jeq .L5892
	moveq #7,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save
.L5877:
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4load
.L5876:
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
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
.L5875:
	moveq #3,%d0
	move.l %d0,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
.L5874:
	moveq #4,%d1
	move.l %d1,12(%sp)
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
.L5891:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L5868
.L5892:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%d0
	move.l %d0,822(%a2)
	addq.l #8,%sp
	move.l %a2,8(%sp)
	move.l (%sp)+,%a2
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass:
	link.w %a5,#-220
	movem.l #16186,-(%sp)
	move.l 8(%a5),%a6
	move.w 14(%a5),-190(%a5)
.L5894:
	moveq #3,%d0
	cmp.l 2328(%a6),%d0
	jcc .L5895
	move.l 2324(%a6),%a0
	move.b 3(%a0),%d0
	jeq .L5896
	and.l #255,%d0
	subq.l #1,%d0
	move.l %d0,-180(%a5)
	clr.l -194(%a5)
	move.w -190(%a5),%d1
	not.w %d1
	move.w %d1,-176(%a5)
	move.l %a6,-174(%a5)
	lea (16,%a6),%a6
.L5898:
	move.w -190(%a5),%d1
	add.w %d1,64(%a6)
	move.b 59(%a6),%d0
	cmp.b #2,%d0
	jeq .L5901
	move.w 54(%a6),%d1
	and.b #1,%d0
	cmp.w -176(%a5),%d1
	jls .L5924
	move.w #-1,54(%a6)
	tst.b %d0
	jne .L5901
	move.b #2,59(%a6)
.L5901:
	cmp.w #2,(%a6)
	jeq .L5928
	pea 74.w
	move.l %a6,-(%sp)
	pea -74(%a5)
	jsr memcpy
	move.b -4(%a5),%d3
	lea (12,%sp),%sp
	cmp.b #-1,%d3
	jne .L5999
.L5928:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jeq .L6000
.L5992:
.L5899:
	addq.l #1,-194(%a5)
	lea (74,%a6),%a6
	moveq #8,%d0
	cmp.l -194(%a5),%d0
	jne .L5898
	pea g_anon_36683225439e53b7ed2c8edfda26a160_20
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5999:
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
	jne .L6001
	move.l #3840,-166(%a5)
	move.l #15360,%d2
.L5930:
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
	jle .L5931
	moveq #26,%d0
.L5931:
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
	jeq .L5961
	move.w -32(%a5),%d1
	move.l -36(%a5),%d0
	add.l %d0,-220(%a5)
	move.w -46(%a5),%d3
	move.w -44(%a5),%d5
	move.w -42(%a5),%d7
	move.w -40(%a5),-212(%a5)
.L5936:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jhi .L6002
.L5959:
	sub.l %d0,-220(%a5)
	add.w %d7,%d3
	move.w %d3,-14(%a5)
	add.w -212(%a5),%d5
	move.w %d5,-12(%a5)
	clr.w -38(%a5)
.L5961:
	move.l -188(%a5),-(%sp)
	move.l %a4,-(%sp)
	move.l -210(%a5),-(%sp)
	pea -152(%a5)
	jsr f__RNvMs0_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Story4room
	moveq #0,%d0
	move.w -144(%a5),%d0
	lea (16,%sp),%sp
	cmp.l %a4,%d0
	jhi .L5952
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
	jeq .L5935
	move.w -14(%a5),%d4
	move.w -12(%a5),%d6
	move.l %a4,-216(%a5)
	move.w -182(%a5),%d2
	move.l %a6,-170(%a5)
.L5937:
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
	jne .L5965
	cmp.w %d6,%d5
	jne .L5965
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
.L5945:
	move.l %d7,%d1
	lsr.l #2,%d7
	cmp.l %d1,%d0
	jcs .L5945
	move.w %a3,%a1
	move.w %a2,-212(%a5)
	tst.l %d1
	jne .L6003
	clr.w -38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a3,-42(%a5)
	move.w %a2,-40(%a5)
.L5950:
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
	jhi .L5952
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
	jne .L5937
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
.L5935:
	move.b -30(%a5),%d0
	cmp.b #-1,%d0
	jeq .L5955
	move.b %d0,-3(%a5)
.L5955:
	move.w #2,-74(%a5)
.L5960:
	pea 74.w
	pea -74(%a5)
	move.l %a6,-(%sp)
	jsr memcpy
	lea (12,%sp),%sp
.L6015:
	move.l -180(%a5),%a1
	cmp.l -194(%a5),%a1
	jne .L5992
.L6000:
	move.l -174(%a5),%a6
.L5896:
	move.b 2250(%a6),%d5
	jeq .L5902
	and.l #255,%d5
	lea (682,%a6),%a2
	moveq #0,%d3
	lea f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part,%a3
	move.w -190(%a5),%d6
.L5903:
	move.l %d3,%d4
	addq.l #1,%d3
	moveq #9,%d0
	cmp.l %d3,%d0
	jeq .L6004
	move.w %d6,%d1
.L5904:
	move.w (%a2),%d0
	jeq .L5920
.L6006:
	move.w %d1,%a0
	cmp.w %d1,%d0
	jcc .L5921
	move.w %d0,%a0
.L5921:
	move.w %d0,%a1
	sub.w %a0,%a1
	move.w %a1,(%a2)
	move.w %d1,%d2
	sub.w %a0,%d2
	cmp.w %d1,%d0
	jls .L6005
.L5922:
	tst.w %d2
	jeq .L5920
	move.w %d2,%d1
	move.w (%a2),%d0
	jne .L6006
.L5920:
	lea (16,%a2),%a2
	cmp.l %d5,%d3
	jne .L5903
.L5902:
	move.l %a6,-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	moveq #0,%d2
	move.w -190(%a5),%d2
	lea (900,%a6),%a0
	move.l %a6,%d1
	add.l #1780,%d1
	addq.l #4,%sp
.L5905:
	cmp.b #1,5(%a0)
	jeq .L6007
.L5906:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5905
.L6009:
	move.w 2238(%a6),%d1
	move.w 2240(%a6),%a0
	cmp.w %a0,%d1
	jeq .L5915
	moveq #0,%d0
	move.w 2242(%a6),%d0
	mulu.w %d2,%d0
	cmp.l #16384,%d0
	jhi .L6008
	cmp.w %a0,%d1
	jcc .L5910
.L6011:
	add.w %d0,%d1
	cmp.w %a0,%d1
	jcs .L5993
.L5912:
	move.w %a0,2238(%a6)
.L5915:
	btst #0,2244(%a6)
	jeq .L5916
	move.l %a6,-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pose
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L5917:
.L5924:
	add.w -190(%a5),%d1
	move.w %d1,54(%a6)
	tst.b %d0
	jne .L5901
	cmp.w 56(%a6),%d1
	jcs .L5901
	move.b #2,59(%a6)
	jra .L5901
.L6005:
	move.l %d4,-(%sp)
	move.l %a6,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	jra .L5922
.L6007:
	move.l (%a0),%d0
	cmp.l %d2,%d0
	jhi .L5907
	moveq #0,%d0
	move.l %d0,(%a0)
.L6010:
	lea (110,%a0),%a0
	cmp.l %a0,%d1
	jne .L5905
	jra .L6009
.L5907:
	sub.l %d2,%d0
	move.l %d0,(%a0)
	jra .L6010
.L5916:
	move.l %a6,-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	movem.l -260(%a5),#23804
	unlk %a5
	rts
.L6001:
	and.l #65535,%d2
	move.l %d2,%d0
	lsr.l #2,%d0
	move.l %d0,-166(%a5)
	jra .L5930
.L5910:
	cmp.w %d1,%d0
	jcc .L5912
	sub.w %d0,%d1
	cmp.w %a0,%d1
	jls .L5912
.L5993:
	move.w %d1,%a0
	move.w %a0,2238(%a6)
	jra .L5915
.L6008:
	move.l #16384,%d0
	cmp.w %a0,%d1
	jcc .L5910
	jra .L6011
.L5965:
	cmp.w #0,%a3
	jlt .L5940
	cmp.w #0,%a2
	jlt .L6012
	cmp.l %a3,%a2
	jls .L5994
.L5942:
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
.L6017:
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
	jra .L5945
.L6012:
	move.l -202(%a5),%d0
	sub.l %a4,%d0
	cmp.l %a3,%d0
	jhi .L5942
.L5994:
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
	jra .L5945
.L6003:
	moveq #0,%d7
.L5949:
	move.l %d1,%a0
	add.l %d7,%a0
	lsr.l #1,%d7
	cmp.l %a0,%d0
	jcs .L5947
	add.l %d1,%d7
	sub.l %a0,%d0
.L5947:
	lsr.l #2,%d1
	jne .L5949
.L5948:
	move.w %d7,-38(%a5)
	move.w %d3,-46(%a5)
	move.w %d5,-44(%a5)
	clr.l -36(%a5)
	move.w %a1,-42(%a5)
	move.w -212(%a5),-40(%a5)
	tst.w %d7
	jeq .L5950
	move.w %d7,%d4
	move.l %a6,%d6
	move.l %a4,-162(%a5)
	move.l -216(%a5),%a4
	move.w %d2,-182(%a5)
	move.l -170(%a5),%a6
	move.l %d7,%d2
	move.w %a1,%d7
	cmp.b #1,-195(%a5)
	jls .L6013
	cmp.w #0,%a3
	jlt .L6014
.L5957:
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
.L6019:
	moveq #0,%d2
	move.w %d4,%d2
	move.l %d2,%d0
	lsl.l #8,%d0
	mulu.w -190(%a5),%d1
	add.l %d1,-8(%a5)
	cmp.l -220(%a5),%d0
	jls .L5959
.L6002:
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
	jra .L6015
.L5940:
	move.l -206(%a5),%d0
	sub.l %a6,%d0
	cmp.w #0,%a2
	jlt .L6016
	cmp.l %a2,%d0
	jcs .L5942
.L5964:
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
	jra .L5945
.L6016:
	move.l -202(%a5),%d1
	sub.l %a4,%d1
	cmp.l %d0,%d1
	jls .L5964
	move.l %a2,%d0
	add.l %d0,%d0
	subx.l %d0,%d0
	neg.l %d0
	move.b %d0,-195(%a5)
	jra .L6017
.L6013:
	cmp.w #0,%a2
	jlt .L6018
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
.L6020:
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
	jra .L6019
.L6014:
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
	jra .L6019
.L6018:
	move.l -202(%a5),%a2
	sub.l -162(%a5),%a2
	move.l %a2,%d0
	add.l %a2,%d0
	add.l %d0,%d0
	add.l %a2,%d0
	lsr.l #1,%d0
	move.l %d0,%a3
	jra .L6020
.L5952:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_10
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6004:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_19
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L5895:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_5
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass, .-f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	.section	.text.f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input,"ax",@progbits
	.align	2
	.type	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, @function
f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input:
	link.w %a5,#-68
	movem.l #15416,-(%sp)
.L6022:
	move.l 8(%a5),%a4
	move.b 2244(%a4),%d3
	and.b #1,%d3
	jne .L6024
	move.b 2245(%a4),%d2
	move.l 12(%a5),%a4
	move.w (%a4),%d0
	cmp.w #1,%d0
	jls .L6025
	subq.w #2,%d0
	and.l #65535,%d0
	add.l %d0,%d0
	move.w .L6028(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&5
.L6028:
	.word .L6032-.L6028
	.word .L6031-.L6028
	.word .L6030-.L6028
	.word .L6029-.L6028
	.word .L6027-.L6028
.L6027:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.w #800,%a2
	move.l #f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut,%d3
.L6058:
	move.l %a2,%d2
	lea (110,%a2),%a2
	move.l (%a3),%d4
	jne .L6235
.L6059:
	lea (110,%a3),%a3
	cmp.w #1680,%a2
	jne .L6058
.L6024:
	clr.b %d0
.L6132:
.L6021:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6025:
	move.l 12(%a5),%a4
	move.b 4(%a4),%d3
	and.b #1,%d3
	move.b %d3,-52(%a5)
	move.b 5(%a4),-60(%a5)
	move.w 6(%a4),-62(%a5)
	move.w 2(%a4),-44(%a5)
	btst #0,%d0
	jne .L6236
	move.w #-1,-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6041:
	tst.l (%a2)
	jne .L6237
.L6042:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6041
	cmp.w #-1,-66(%a5)
	jeq .L6238
	move.w -66(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6239
.L6075:
	move.w -62(%a5),%d0
	and.w #-256,%d0
	cmp.w #256,%d0
	jeq .L6078
.L6079:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6024
.L6077:
	move.w -62(%a5),%d4
	cmp.w -66(%a5),%d4
	jeq .L6024
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6024
.L6074:
	move.l %a3,%a2
	moveq #0,%d4
.L6080:
	move.l %d4,%d0
	addq.l #1,%d4
	tst.l (%a2)
	jeq .L6081
	cmp.b #1,12(%a2)
	jeq .L6240
.L6081:
	lea (110,%a2),%a2
	moveq #8,%d5
	cmp.l %d4,%d5
	jne .L6080
	cmp.b #7,%d2
	jhi .L6241
	and.l #255,%d2
	muls.w #74,%d2
	move.l 8(%a5),%a4
	move.w #2,16(%a4,%d2.l)
	tst.b -52(%a5)
	jne .L6084
	st -60(%a5)
.L6084:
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
.L6085:
	tst.l (%a3)
	jeq .L6242
	lea (110,%a3),%a3
	cmp.l %d3,%a3
	jne .L6085
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6024
	move.b #2,2342(%a4)
	clr.b %d0
	jra .L6021
.L6237:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6042
	clr.b %d0
	jra .L6021
.L6029:
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d0
	cmp.b #8,%d0
	jhi .L6038
	tst.b %d0
	jeq .L6243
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
.L6049:
	move.l 4(%a2),%a1
	cmp.w #0,%a1
	sne %d1
	neg.b %d1
	move.l -64(%a5),%a0
	moveq #0,%d0
.L6050:
	cmp.l (%a0),%a1
	seq %d2
	neg.b %d2
	and.b %d1,%d2
	jne .L6244
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d2
	cmp.l %d0,%d2
	jne .L6050
.L6054:
	lea (16,%a2),%a2
	cmp.l %d4,%a2
	jne .L6049
	clr.b %d2
.L6052:
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
.L6055:
	move.l %d4,%d0
	lsl.l #4,%d0
	move.l -52(%a5),%a3
	add.l %d0,%a3
	move.l %d4,%a2
	addq.l #1,%a2
	moveq #8,%d0
	cmp.l %d4,%d0
	jeq .L6056
	tst.b %d2
	jne .L6093
.L6094:
	btst #0,10(%a3)
	jne .L6140
	cmp.l -68(%a5),%a2
	jeq .L6100
	lea (16,%a3),%a3
	move.l %a2,%d4
	moveq #8,%d5
	cmp.l %a2,%d5
	jeq .L6056
	addq.l #1,%a2
	jra .L6094
.L6030:
	move.l 12(%a5),%a4
	move.b 2(%a4),%d3
	move.l 8(%a5),-(%sp)
	pea -8(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	btst #0,-7(%a5)
	jeq .L6024
	move.l 8(%a5),%a4
	move.b 2249(%a4),%d0
	cmp.b #16,%d0
	jhi .L6245
	cmp.b %d3,%d0
	jls .L6024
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
	jne .L6246
.L6089:
	moveq #7,%d3
	cmp.l %d4,%d3
	jcs .L6090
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
	jne .L6092
	moveq #0,%d0
	move.w -16(%a5),%d0
	move.l %d0,-(%sp)
	and.l #255,%d2
	move.l %d2,-(%sp)
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3say
	lea (16,%sp),%sp
.L6092:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
.L6251:
	movem.l -96(%a5),#7228
	unlk %a5
	rts
.L6031:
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
	jra .L6041
.L6032:
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
.L6033:
	tst.l (%a2)
	jne .L6247
.L6039:
	lea (110,%a2),%a2
	cmp.l %d3,%a2
	jne .L6033
	move.l 12(%a5),%a4
	move.w 2(%a4),%d4
	move.w 4(%a4),%a2
	moveq #0,%d3
.L6069:
	move.l %d3,%d0
	addq.l #1,%d3
	tst.l (%a3)
	jeq .L6068
	cmp.b #1,12(%a3)
	jeq .L6248
.L6068:
	lea (110,%a3),%a3
	moveq #8,%d0
	cmp.l %d3,%d0
	jne .L6069
	cmp.b #7,%d2
	jhi .L6249
	and.l #255,%d2
	move.w %d2,%d0
	muls.w #74,%d0
	move.l 8(%a5),%a4
	lea 16(%a4,%d0.l),%a3
	move.w #2,(%a3)
	move.w %d4,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6250
	not.w %d4
	moveq #15,%d0
	asr.w %d0,%d4
	add.w #-32768,%d4
.L6129:
	move.w %a2,%d0
	add.w #-2048,%d0
	cmp.w #-4097,%d0
	jhi .L6130
	move.w %a2,%d0
	not.w %d0
	moveq #15,%d1
	asr.w %d1,%d0
	add.w #-32768,%d0
.L6131:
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
	jeq .L6024
.L6228:
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6251
.L6247:
	pea -96(%a2)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jeq .L6039
	clr.b %d0
	jra .L6021
.L6235:
	pea -96(%a3)
	lea (-36,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -36(%a5)
	jeq .L6059
	move.b -35(%a5),-64(%a5)
	cmp.w #1680,%a2
	jeq .L6060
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
.L6062:
	move.l (%a2),%a3
	cmp.w #0,%a3
	jne .L6252
.L6065:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6062
.L6060:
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
.L6102:
	move.l 8(%a5),-(%sp)
	pea -24(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -24(%a5)
	jne .L6106
	cmp.w #-20537,%d3
	jhi .L6106
	move.w #16,%a0
	add.l 8(%a5),%a0
	moveq #50,%d4
.L6108:
	cmp.w #2,(%a0)
	jeq .L6109
	cmp.w #5,%d4
	jls .L6109
	moveq #5,%d4
.L6109:
	cmp.b #2,59(%a0)
	jeq .L6111
	move.w 54(%a0),%a1
	move.w 56(%a0),%d1
	cmp.w %a1,%d1
	jls .L6111
	sub.w %a1,%d1
	cmp.w %d4,%d1
	jcc .L6111
	move.w %d1,%d4
.L6111:
	lea (74,%a0),%a0
	cmp.l %a0,%d2
	jne .L6108
	move.l 8(%a5),%a4
	move.b 2250(%a4),%d1
	cmp.b #8,%d1
	jhi .L6038
	tst.b %d1
	jne .L6253
	move.w #800,%a1
.L6121:
	lea (%a2,%a1.l),%a0
.L6116:
	lea (110,%a1),%a1
	tst.l (%a0)
	jeq .L6117
	cmp.b #1,9(%a0)
	jeq .L6254
.L6117:
	lea (110,%a0),%a0
	cmp.w #1680,%a1
	jne .L6116
.L6120:
	move.l 8(%a5),%a4
	move.w 2238(%a4),%a1
	move.w 2240(%a4),%a0
	move.w %a0,%d0
	cmp.w %a1,%d0
	jeq .L6122
	move.w 2242(%a4),%d1
	jeq .L6122
	cmp.w %a1,%d0
	jls .L6123
	sub.w %a1,%d0
	move.w %d0,-68(%a5)
.L6124:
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
	jls .L6122
	move.w %a0,%d4
.L6122:
	tst.w %d4
	jne .L6128
	moveq #1,%d4
.L6128:
	move.w %d4,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	add.w %d4,%d3
	addq.l #8,%sp
	move.l 8(%a5),%a4
	tst.w 2252(%a4)
	jne .L6102
.L6106:
	move.l 8(%a5),%a4
	move.l 2252(%a4),%d0
	move.l 2256(%a4),%d1
	clr.w 2252(%a4)
	moveq #0,%d2
	not.w %d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L6092
	move.l 8(%a5),-(%sp)
	pea -32(%a5)
	jsr (%a3)
	addq.l #8,%sp
	tst.w -32(%a5)
	jne .L6092
	move.l 8(%a5),%a4
	tst.b 2342(%a4)
	jne .L6092
	move.b #1,2342(%a4)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6251
.L6248:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a3)
	addq.l #8,%sp
	jra .L6068
.L6250:
	lsl.w #4,%d4
	jra .L6129
.L6095:
	cmp.l (%a0),%d1
	jne .L6098
	move.w %a1,%d5
	tst.b %d5
	jne .L6255
.L6098:
	addq.l #1,%d0
	lea (110,%a0),%a0
	moveq #8,%d5
	cmp.l %d0,%d5
	jne .L6095
	cmp.l -68(%a5),%a2
	jeq .L6100
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	cmp.l %a2,%d5
	jeq .L6056
.L6101:
	move.l %a2,%d4
	move.l %d0,%a2
.L6093:
	move.l (%a3),%d1
	sne %d0
	neg.b %d0
	move.w %d0,%a1
	move.l -64(%a5),%a0
	moveq #0,%d0
	jra .L6095
.L6255:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6140
	pea (%a0,%d0.l)
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread5holds
	addq.l #4,%sp
	tst.b %d0
	jne .L6140
	cmp.l -68(%a5),%a2
	jeq .L6100
	lea (16,%a3),%a3
	move.l %a2,%d0
	addq.l #1,%d0
	moveq #8,%d1
	cmp.l %a2,%d1
	jne .L6101
.L6056:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_28
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6239:
	move.w -66(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6075
.L6076:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6024
	cmp.w #-1,-44(%a5)
	jne .L6256
	move.w #-1,-66(%a5)
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6080
.L6078:
	move.w -62(%a5),%d4
	and.l #255,%d4
	move.l %d4,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB5_5State5holds
	addq.l #8,%sp
	tst.b %d0
	jeq .L6079
	move.w -66(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	lea f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find,%a2
	jsr (%a2)
	addq.l #8,%sp
	tst.b %d0
	jeq .L6024
	move.w -66(%a5),%d0
	move.w -62(%a5),-66(%a5)
	move.w %d0,-62(%a5)
	jra .L6077
.L6243:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	clr.b %d0
	jra .L6021
.L6240:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game4kill
	clr.l (%a2)
	addq.l #8,%sp
	jra .L6081
.L6252:
	pea -96(%a2)
	lea (-34,%a5),%a0
	move.l %d3,%a1
	jsr (%a1)
	addq.l #4,%sp
	tst.b -34(%a5)
	jeq .L6065
	move.b -33(%a5),%d0
	cmp.l %d4,%a3
	jeq .L6257
	jcc .L6065
	move.l %a3,%d4
	move.b %d0,-64(%a5)
.L6258:
	addq.l #1,%d2
	lea (110,%a2),%a2
	cmp.l -68(%a5),%d2
	jne .L6062
	jra .L6060
.L6254:
	move.l 4(%a0),%d1
	moveq #50,%d5
	cmp.l %d1,%d5
	jcc .L6118
	moveq #50,%d1
.L6118:
	cmp.w %d4,%d1
	jcc .L6119
	move.w %d1,%d4
.L6119:
	cmp.w #1680,%a1
	jeq .L6120
	lea (%a2,%a1.l),%a0
	jra .L6116
.L6253:
	and.l #255,%d1
	lsl.l #4,%d1
	add.l -64(%a5),%d1
	move.l -64(%a5),%a0
.L6114:
	lea (16,%a0),%a0
	move.w -6(%a0),%a1
	cmp.w %a1,%d4
	jls .L6115
	move.w %a1,%d4
.L6115:
	cmp.l %a0,%d1
	jne .L6114
	move.w #800,%a1
	jra .L6121
.L6246:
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
	jra .L6089
.L6244:
	muls.w #110,%d0
	move.l -60(%a5),%a0
	cmp.b #1,108(%a0,%d0.l)
	jeq .L6052
	pea (%a0,%d0.l)
	jsr (%a3)
	addq.l #4,%sp
	move.b %d0,%d2
	jeq .L6054
	moveq #0,%d4
	move.l 8(%a5),%a4
	lea (676,%a4),%a4
	move.l %a4,-52(%a5)
	jra .L6055
.L6100:
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	tst.b %d3
	jeq .L6024
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6251
.L6140:
	move.l %d4,%d0
	move.l %a2,%d4
.L6096:
	move.l %d0,-(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game9next_part
	moveq #1,%d3
	addq.l #8,%sp
	cmp.l -68(%a5),%a2
	jne .L6055
	move.l 8(%a5),-(%sp)
	jsr f__RINvMs1_NtCslauh3eQPaR0_9adv_rules5stateNtB6_5State4hushNCNvMNtB8_4timeNtB8_4Game4passs_0EB8_
	addq.l #4,%sp
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6251
.L6238:
	move.w -62(%a5),-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game4find
	addq.l #8,%sp
	tst.b %d0
	jeq .L6024
	move.l %a3,%a2
	moveq #0,%d4
	jra .L6080
.L6130:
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
	jne .L6228
	jra .L6024
.L6236:
	move.w -44(%a5),-66(%a5)
	move.l 8(%a5),%a3
	lea (896,%a3),%a3
	move.l 8(%a5),%d3
	add.l #1776,%d3
	move.l %a3,%a2
	jra .L6041
.L6242:
	move.l %d0,(%a3)
	clr.l 4(%a3)
	clr.w 8(%a3)
	move.w #-255,10(%a3)
	move.b #1,12(%a3)
	moveq #2,%d1
	move.l %d1,-96(%a3)
	tst.l %d0
	jeq .L6024
	move.l 8(%a5),-(%sp)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game3run
	addq.l #4,%sp
	moveq #1,%d0
	jra .L6251
.L6123:
	move.w %a1,%d5
	sub.w %a0,%d5
	move.w %d5,-68(%a5)
	jra .L6124
.L6257:
	cmp.b -64(%a5),%d0
	jcc .L6065
	move.b %d0,-64(%a5)
	jra .L6258
.L6256:
	move.w -44(%a5),-66(%a5)
	jra .L6077
.L6241:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_13
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6245:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_2
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6090:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_27
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6038:
	pea g_anon_91a78bcf6cb7cbb197d0c5e8cdc0b5d4_20_llvm_10776094822545513896
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6249:
	pea g_anon_36683225439e53b7ed2c8edfda26a160_24
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input, .-f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play9next_line,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play9next_line, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play9next_line:
	link.w %a5,#-16
.L6260:
	move.l 8(%a5),%a0
	move.b 148(%a0),%d1
	cmp.b #3,%d1
	jhi .L6261
	tst.b %d1
	sne %d0
	neg.b %d0
	move.b %d0,-13(%a5)
	tst.b %d1
	jne .L6266
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6266:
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
.L6263:
	move.b -13(%a5),%d0
	unlk %a5
	rts
.L6261:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play9next_line, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play9next_line
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act:
	link.w %a5,#-96
	movem.l #15904,-(%sp)
	move.b 15(%a5),%d5
	move.b 19(%a5),%d4
	move.w 22(%a5),%d2
	move.b 27(%a5),%d3
	move.b 31(%a5),-93(%a5)
.L6268:
	move.w %d2,-(%sp)
	clr.w -(%sp)
	move.l 8(%a5),-(%sp)
	pea -84(%a5)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5order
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
	jeq .L6269
	move.b -93(%a5),%d0
	or.w #256,%d0
.L6269:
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
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act
	.section	.text.f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5press,"ax",@progbits
	.align	2
	.type	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5press, @function
f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5press:
	link.w %a5,#-44
	movem.l #12320,-(%sp)
	move.l 8(%a5),-42(%a5)
	move.l 12(%a5),%a0
.L6274:
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #8,%d0
	jeq .L6482
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a1
	move.l (%a1),%d1
	move.l -42(%a5),%a2
	cmp.l 818(%a2),%d1
	jcs .L6483
.L6280:
	move.b (%a0),%d1
	cmp.b #1,%d1
	jeq .L6292
	cmp.b #2,%d1
	jne .L6484
	move.b 1(%a0),%d1
	cmp.b #89,%d1
	jeq .L6485
	tst.b %d0
	jeq .L6314
	cmp.b #1,%d0
	jne .L6486
	cmp.b #68,%d1
	jhi .L6318
	cmp.b #66,%d1
	jhi .L6301
	cmp.b #55,%d1
	jeq .L6320
	cmp.b #64,%d1
	jne .L6273
.L6301:
	move.l -42(%a5),%a2
	btst #0,835(%a2)
	jeq .L6406
	moveq #52,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row
.L6483:
	tst.b %d0
	jne .L6282
	move.l -42(%a5),%a2
	move.b 632(%a2),%d1
	cmp.b #16,%d1
	jhi .L6291
	tst.b %d1
	jeq .L6280
.L6282:
	move.l -42(%a5),%a2
	clr.l 818(%a2)
.L6273:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6482:
	move.b (%a0),%d0
	cmp.b #1,%d0
	jeq .L6273
	cmp.b #2,%d0
	jne .L6487
	move.b 1(%a0),%d0
	cmp.b #69,%d0
	jeq .L6488
	subq.b #1,%d0
	cmp.b #8,%d0
	jhi .L6273
.L6284:
	move.l -42(%a5),%a2
	move.l 538(%a2),%a0
	moveq #2,%d1
	cmp.l 40(%a0),%d1
	jcc .L6289
	move.l 36(%a0),%a0
	cmp.b 2(%a0),%d0
	jcc .L6273
	move.l -42(%a5),%a2
	move.b #1,508(%a2)
	move.b %d0,509(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6484:
	move.w 2(%a0),-30(%a5)
	move.w 4(%a0),-38(%a5)
	move.w -38(%a5),-(%sp)
	clr.w -(%sp)
	move.w -30(%a5),-(%sp)
	clr.w -(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,-34(%a5)
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	tst.l %d0
	jne .L6296
	cmp.w #179,-38(%a5)
	jgt .L6296
	move.l -42(%a5),%a2
	move.b 838(%a2),%d0
	cmp.b #1,%d0
	jeq .L6301
	cmp.b #7,%d0
	jeq .L6302
	tst.b %d0
	jne .L6452
	move.l -42(%a5),%a2
	move.w 598(%a2),-28(%a5)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play9next_line
	addq.l #4,%sp
	tst.b %d0
	jne .L6273
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6273
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6291
	tst.b %d0
	jne .L6378
	btst #0,184(%a2)
	jne .L6489
	move.l -42(%a5),%a2
	cmp.w #-1,-32(%a5)
	jeq .L6490
	move.b 502(%a2),%d3
	and.b #1,%d3
	move.b %d3,-35(%a5)
	jne .L6491
	move.l -42(%a5),%a2
	move.b 501(%a2),%d1
	move.b 500(%a2),%d0
	and.b #1,%d0
.L6391:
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
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
.L6506:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6487:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l %d0,%d1
	and.l #117440512,%d1
	cmp.l #50331648,%d1
	jne .L6273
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
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jls .L6398
	moveq #39,%d3
	cmp.l -34(%a5),%d3
	jcs .L6287
	move.w -32(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
	add.b #76,%d0
	jra .L6284
.L6292:
	moveq #0,%d0
	move.w 4(%a0),%d0
	move.l %d0,-(%sp)
	move.w 2(%a0),%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5under
	lea (12,%sp),%sp
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6452
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6310
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6310
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6395
	cmp.w #-1,%d0
	jeq .L6395
	move.l -42(%a5),%a2
	move.w #256,500(%a2)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d0,-(%sp)
	clr.w -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6310:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	clr.l 524(%a2)
.L6279:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6452:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6455
.L6399:
	moveq #7,%d0
.L6312:
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
.L6494:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6296:
	move.l -42(%a5),%a2
	clr.l 524(%a2)
	moveq #5,%d1
	cmp.l %d0,%d1
	jeq .L6305
	moveq #6,%d2
	cmp.l %d0,%d2
	jeq .L6306
	move.l -34(%a5),%d1
	clr.w %d1
	swap %d1
	moveq #3,%d3
	cmp.l %d0,%d3
	jeq .L6307
	moveq #4,%d2
	cmp.l %d0,%d2
	jne .L6492
	move.l -42(%a5),%a2
	move.b 185(%a2),%d0
	and.b #1,%d0
	tst.b 838(%a2)
	jne .L6493
	tst.b %d0
	jeq .L6341
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6395
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6291
	tst.b %d0
	jeq .L6273
.L6395:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play9next_line
.L6493:
	tst.b %d0
	jne .L6399
.L6455:
	move.l -42(%a5),%a2
.L6472:
	move.b 834(%a2),%d0
	eor.b #1,%d0
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,822(%a2)
	addq.l #8,%sp
	jra .L6494
.L6486:
	add.b #-55,%d1
	cmp.b #40,%d1
	jhi .L6273
	and.l #255,%d1
	add.l %d1,%d1
	move.w .L6322(%pc,%d1.l),%d1
	jmp %pc@(2,%d1:w)
	.align	2
	.swbeg	&41
.L6322:
	.word .L6320-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6321-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6321-.L6322
	.word .L6321-.L6322
	.word .L6323-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6273-.L6322
	.word .L6321-.L6322
.L6306:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6353
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6291
	tst.b %d0
	jne .L6353
	btst #0,184(%a2)
	jne .L6395
	moveq #16,%d0
	move.l -42(%a5),%a2
	add.l 642(%a2),%d0
	move.b 220(%a2),-43(%a5)
	moveq #0,%d1
	move.b -43(%a5),%d1
	cmp.b #32,-43(%a5)
	jhi .L6291
	cmp.l %d0,%d1
	jls .L6273
	move.l %d0,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6302:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5begin
.L6318:
	cmp.b #95,%d1
	jne .L6273
.L6319:
.L6321:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jeq .L6472
.L6477:
	moveq #7,%d0
	jra .L6312
.L6320:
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
.L6323:
	cmp.b #7,%d0
	jeq .L6273
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6477
	jra .L6472
.L6488:
	clr.b %d0
	jra .L6284
.L6314:
	move.l -42(%a5),%a2
	btst #0,185(%a2)
	jne .L6273
	move.b %d1,%d0
	add.b #-37,%d0
	cmp.b #58,%d0
	jhi .L6324
	and.l #255,%d0
	add.l %d0,%d0
	move.w .L6326(%pc,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.align	2
	.swbeg	&59
.L6326:
	.word .L6332-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6331-.L6326
	.word .L6324-.L6326
	.word .L6395-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6395-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6329-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6328-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6327-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6324-.L6326
	.word .L6325-.L6326
.L6324:
	subq.b #1,%d1
	cmp.b #8,%d1
	jhi .L6273
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6291
	tst.b %d0
	jne .L6342
	and.l #255,%d1
	move.l %d1,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play11choose_verb
.L6325:
	moveq #4,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
.L6327:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4load
.L6328:
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4save
.L6329:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6495
.L6334:
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6340
	btst #0,500(%a2)
	jeq .L6341
.L6340:
	move.l -42(%a5),%a2
	clr.b 500(%a2)
	clr.b 502(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6330:
.L6337:
.L6495:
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
	jeq .L6334
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6341:
	pea 2.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6331:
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
	jeq .L6400
	lea g_anon_060ccbac8df55c0d7984f8420b52f8c4_16_llvm_17829313658992763309,%a0
	moveq #9,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
.L6338:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6339
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b -1(%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6339:
	cmp.l %d1,%a0
	jne .L6338
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6332:
	move.l -42(%a5),%a2
	eor.b #1,836(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6485:
	moveq #6,%d3
	move.l %d3,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
.L6406:
	moveq #55,%d0
	not.b %d0
	move.l %d0,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row
.L6492:
	move.l -42(%a5),%a2
	btst #0,184(%a2)
	jne .L6395
	tst.b 838(%a2)
	jne .L6395
	move.b 632(%a2),%d2
	cmp.b #16,%d2
	jhi .L6291
	tst.b %d2
	jne .L6395
	moveq #1,%d3
	cmp.l %d0,%d3
	jne .L6496
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d2,12(%a5)
	move.l -42(%a5),8(%a5)
	movem.l -56(%a5),#1036
	unlk %a5
	jra f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play11choose_verb
.L6307:
	move.l -42(%a5),%a2
	move.l 574(%a2),-34(%a5)
	move.l -34(%a5),%a2
	move.l 2248(%a2),%d0
	and.l #255,%d1
	add.l %d0,%d1
	move.l %d1,-28(%a5)
	move.l %d0,-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309
	addq.l #8,%sp
	cmp.l -28(%a5),%d0
	jls .L6403
	moveq #39,%d3
	cmp.l -28(%a5),%d3
	jcs .L6287
	move.w -26(%a5),%a0
	move.l %a0,%d0
	add.l %a0,%d0
	add.l %d0,%a0
	add.l %a0,%a0
	add.l %a2,%a0
	move.b 2004(%a0),%d0
.L6345:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6497
	move.l -42(%a5),%a2
	move.w 638(%a2),%a1
	move.w 640(%a2),-34(%a5)
	move.l 634(%a2),%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d1
	lea (75,%a0),%a0
	cmp.l %d1,%a0
	jls .L6356
	move.w -30(%a5),%d1
	sub.w %a1,%d1
	jmi .L6498
.L6363:
	cmp.w #3,%d1
	jgt .L6356
	move.w -38(%a5),%d1
	sub.w -34(%a5),%d1
	jmi .L6499
.L6364:
	cmp.w #3,%d1
	jgt .L6356
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	move.l -42(%a5),%a2
	move.l %d0,634(%a2)
	move.w -30(%a5),638(%a2)
	move.w -38(%a5),640(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6498:
	move.w %a1,%d1
	sub.w -30(%a5),%d1
	jra .L6363
.L6499:
	move.w -34(%a5),%d1
	sub.w -38(%a5),%d1
	jra .L6364
.L6305:
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6351
	move.l -42(%a5),%a2
	move.b 632(%a2),%d0
	cmp.b #16,%d0
	jhi .L6291
	tst.b %d0
	jne .L6351
	btst #0,184(%a2)
	jne .L6395
	move.l -42(%a5),%a2
	move.l 642(%a2),%d0
	moveq #16,%d1
	cmp.l %d0,%d1
	jls .L6366
	moveq #16,%d0
.L6366:
	moveq #-16,%d2
	add.l %d0,%d2
	move.l -42(%a5),%a2
	move.l %d2,642(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6351:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-34(%a5)
	jeq .L6405
	moveq #0,%d0
.L6368:
	move.l %d0,-28(%a5)
	move.l %d0,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309
	addq.l #8,%sp
	cmp.l -34(%a5),%d0
	jcs .L6368
.L6367:
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
.L6500:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6353:
	move.l -42(%a5),%a2
	move.l 574(%a2),-38(%a5)
	move.l -38(%a5),%a2
	move.l 2248(%a2),-(%sp)
	move.l %a2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3end_llvm_17829313658992763309
	addq.l #8,%sp
	move.l %d0,-28(%a5)
	cmp.l 2244(%a2),%d0
	jcc .L6273
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6500
.L6398:
	moveq #75,%d0
.L6286:
	jra .L6284
.L6497:
	move.l #-926299445,-8(%a5)
	move.l #-858927409,-4(%a5)
	lea (-8,%a5),%a0
.L6357:
	cmp.b (%a0),%d0
	jeq .L6501
	addq.l #1,%a0
	cmp.l %a5,%a0
	jne .L6357
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6405:
	clr.l -28(%a5)
	move.l -38(%a5),%a2
	move.l -28(%a5),2248(%a2)
	jra .L6500
.L6356:
	cmp.b #-1,%d0
	jeq .L6273
	move.b %d0,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
.L6468:
	move.l 554(%a2),-38(%a5)
	pea -16(%a5)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules5inputNtB4_4Game5input
	move.l %a2,-(%sp)
	move.l -38(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	clr.l 524(%a2)
	lea (16,%sp),%sp
.L6507:
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6403:
	st %d0
	jra .L6345
.L6378:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%a1
	move.l (%a1),-38(%a5)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%a0
	move.l (%a0),%d1
	move.l -42(%a5),%a2
	tst.b 838(%a2)
	jne .L6273
	move.w 638(%a2),-34(%a5)
	move.w 640(%a2),-30(%a5)
	move.l 634(%a2),%d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),-28(%a5)
	moveq #75,%d2
	add.l %d2,%d0
	cmp.l -28(%a5),%d0
	jls .L6273
	move.w -36(%a5),%d0
	sub.w -34(%a5),%d0
	jmi .L6502
.L6381:
	cmp.w #3,%d0
	jgt .L6273
	move.w %d1,%d0
	sub.w -30(%a5),%d0
	jmi .L6503
.L6382:
	cmp.w #3,%d0
	jgt .L6273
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
.L6502:
	move.w -34(%a5),%d0
	sub.w -36(%a5),%d0
	jra .L6381
.L6503:
	move.w -30(%a5),%d0
	sub.w %d1,%d0
	jra .L6382
.L6501:
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play6do_row
	addq.l #8,%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6496:
	subq.l #2,%d0
	jne .L6273
	cmp.w #-1,-32(%a5)
	jeq .L6273
	move.l -42(%a5),%a2
	btst #0,502(%a2)
	jne .L6504
	move.l -42(%a5),%a2
	btst #0,500(%a2)
	jne .L6505
.L6372:
	move.l -42(%a5),%a2
	move.b #1,502(%a2)
	move.b -31(%a5),503(%a2)
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6505:
	move.b 501(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining
	addq.l #4,%sp
	tst.b -16(%a5)
	jeq .L6373
	move.b -38(%a5),%d2
	cmp.b -15(%a5),%d2
	jeq .L6372
.L6373:
	clr.l -(%sp)
	clr.l -(%sp)
	move.w -32(%a5),-(%sp)
	clr.w -(%sp)
	moveq #0,%d0
	move.b -38(%a5),%d0
	move.l %d0,-(%sp)
	pea 1.w
	move.l -42(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6400:
	lea g_anon_060ccbac8df55c0d7984f8420b52f8c4_17_llvm_17829313658992763309,%a0
	moveq #8,%d0
	move.l -42(%a5),%a2
	moveq #-1,%d1
	move.l %d1,818(%a2)
	clr.l 814(%a2)
	move.l %a0,%d1
	add.l %d0,%d1
	moveq #0,%d0
	jra .L6338
.L6489:
	move.l -42(%a5),%a2
	move.l 554(%a2),-34(%a5)
	move.l -34(%a5),-(%sp)
	pea -16(%a5)
	jsr f__RNvMs_NtCslauh3eQPaR0_9adv_rules3runNtB6_4Game8choosing
	addq.l #8,%sp
	tst.w -16(%a5)
	jne .L6273
	move.l -34(%a5),%a2
	lea (896,%a2),%a2
	move.l %a2,-38(%a5)
	move.l -34(%a5),%d2
	add.l #1776,%d2
	move.l %d2,-34(%a5)
.L6384:
	move.l -38(%a5),%a2
	tst.l (%a2)
	jne .L6385
.L6388:
	moveq #110,%d0
	add.l %d0,-38(%a5)
	move.l -34(%a5),%d2
	cmp.l -38(%a5),%d2
	jeq .L6273
	move.l -38(%a5),%a2
	tst.l (%a2)
	jeq .L6388
.L6385:
	move.l -38(%a5),%a2
	pea -96(%a2)
	lea (-24,%a5),%a0
	jsr f__RNvMs0_NtCslauh3eQPaR0_9adv_rules5stateNtB5_6Thread3cut
	addq.l #4,%sp
	tst.b -24(%a5)
	jeq .L6388
	move.l -42(%a5),%a2
	moveq #-1,%d0
	move.l %d0,818(%a2)
	clr.l 814(%a2)
	lea g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_22,%a0
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_22+19,%d1
	moveq #0,%d0
.L6392:
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6393
	move.l -42(%a5),%a1
	add.l %d0,%a1
	move.b (%a0),734(%a1)
	move.l -42(%a5),%a2
	move.l 814(%a2),%d0
	addq.l #1,%d0
	move.l %d0,814(%a2)
.L6393:
	addq.l #1,%a0
	cmp.l %d1,%a0
	jne .L6392
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6491:
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act
	lea (24,%sp),%sp
	jra .L6506
.L6342:
	move.b %d1,-14(%a5)
	move.w #4,-16(%a5)
	move.l -42(%a5),%a2
	jra .L6468
.L6490:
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
	jra .L6507
.L6504:
	move.b 503(%a2),-38(%a5)
	move.l %a2,-(%sp)
	lea (-16,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play7joining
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
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play3act
	lea (28,%sp),%sp
	movem.l -56(%a5),#1036
	unlk %a5
	rts
.L6291:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6289:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6287:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5press, .-f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5press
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
.L6509:
	lea stack,%a0
	move.l #stack+8192,%d0
.L6510:
	move.l #1526618028,(%a0)
	addq.l #4,%a0
	cmp.l %d0,%a0
	jne .L6510
	lea g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a0
	moveq #0,%d1
.L6511:
	move.w %d1,-3954(%a5)
	move.w -3954(%a5),%d0
	muls.w #6965,%d0
	eor.w #19069,%d0
	move.w %d0,(%a0)
	addq.l #1,%d1
	addq.l #2,%a0
	moveq #8,%d0
	cmp.l %d1,%d0
	jne .L6511
	moveq #4,%d1
	move.l %d1,-3900(%a5)
	move.l %a5,%d0
	add.l #-3900,%d0
	lea g_anon_899e161e820d6226fd4e07e7bd99577f_7,%a1
	moveq #0,%d0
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
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os3DOS_0,%a3
	move.l %d0,(%a3)
	tst.l %d0
	jeq .L6514
	move.l %a5,%d6
	add.l #-3799,%d6
	pea 13.w
	pea .LC0
	move.l %d6,-(%sp)
	jsr memcpy
	move.l (%a3),%a6
	move.l %d6,%d1
	move.l #1005,%d2
	jsr -30(%a6)
	move.l %d0,%d5
	lea (12,%sp),%sp
	jne .L6813
.L6514:
	moveq #0,%d2
	moveq #0,%d3
	moveq #0,%d4
	moveq #0,%d7
	sub.l %a2,%a2
	clr.l -4012(%a5)
	clr.l -4020(%a5)
	moveq #0,%d5
.L6513:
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
	cmp.w #0,%a0
	jeq .L6515
.L6516:
	cmp.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE,20(%a1)
	jhi .L6517
	cmp.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare6memory4HERE,24(%a1)
	jhi .L6515
.L6517:
	move.l (%a0),%d0
	move.l %a0,%a1
	jeq .L6515
	move.l %d0,%a0
	jra .L6516
.L6515:
	move.l %d6,%d0
	lsr.l #1,%d0
	and.l #2147483640,%d0
	move.l %d0,-3972(%a5)
	btst #1,15(%a1)
	jne .L6518
	move.l 16(%a1),%a1
	move.l (%a1),%a0
	cmp.w #0,%a0
	jeq .L6519
.L6520:
	cmp.w #0,%a1
	jne .L6523
	move.l %a0,%a1
.L6521:
.L6522:
	move.l (%a0),%a0
	cmp.w #0,%a0
	jeq .L6519
.L6523:
	move.l 4(%a0),%d1
	cmp.l 4(%a1),%d1
	jls .L6522
	move.l %a0,%a1
	jra .L6522
.L6519:
	move.l 4(%a1),%d0
	cmp.l #24576,%d0
	jcs .L6814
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
	jeq .L6518
.L6525:
	and.w #65528,%d6
	tst.l -3980(%a5)
	jeq .L6526
	add.l #-12288,%d6
	move.l %d6,-3972(%a5)
.L6526:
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
	jne .L6527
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
	jcs .L6815
	add.l #-12288,%d0
	move.l %d0,-3980(%a5)
	moveq #4,%d1
	move.l %d1,-3932(%a5)
	move.l %a5,%d0
	add.l #-3932,%d0
	move.l -3980(%a5),%d0
	moveq #0,%d1
	move.l -3932(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
.L6527:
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
	moveq #0,%d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7REQUEST,%a1
	moveq #0,%d1
	move.l -3952(%a5),%a6
	move.l (%a6),%a6
	jsr -444(%a6)
	tst.l %d0
	jne .L6529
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
.L6529:
	tst.l -3976(%a5)
	jeq .L6673
	move.l -3976(%a5),-3632(%a5)
	move.l -3972(%a5),-3628(%a5)
	move.l %a4,-3620(%a5)
	move.l -3980(%a5),-3616(%a5)
	clr.l -3612(%a5)
	st -3668(%a5)
	move.l %d5,-3666(%a5)
	move.l -4020(%a5),-3662(%a5)
	move.l -4012(%a5),-3658(%a5)
	move.l %a2,-3654(%a5)
	move.l %d7,-3650(%a5)
	move.l %d4,-3646(%a5)
	move.l %d3,-3642(%a5)
	move.l %d2,-3638(%a5)
	clr.b -3634(%a5)
	cmp.l #12287,-3972(%a5)
	jls .L6673
	move.l #12288,-3624(%a5)
	tst.l %d5
	jeq .L6673
	moveq #3,%d4
	move.l -3976(%a5),%d7
.L6531:
	move.l (%a3),%a6
	move.l %d5,%d1
	move.l #1024,%d2
	moveq #-1,%d3
	jsr -66(%a6)
	tst.l %d0
	jlt .L6532
	move.l (%a3),%a6
	move.l %d5,%d1
	move.l %d7,%d2
	move.l #1024,%d3
	jsr -42(%a6)
	cmp.l #1024,%d0
	jeq .L6533
.L6532:
	subq.l #1,%d4
	jne .L6531
.L6530:
.L6671:
.L6672:
.L6673:
	jsr f__RNvNvNtCsjCkq0JRU0h2_4core6result13unwrap_failed19unwrap_failed_inner
.L6518:
	clr.l -3980(%a5)
	sub.l %a4,%a4
	jra .L6526
.L6533:
	move.l -3976(%a5),%d5
	add.l #6144,%d5
	move.l %d5,-3962(%a5)
	cmp.l #1023,-3980(%a5)
	jls .L6673
	move.l %d0,-3612(%a5)
	cmp.w #0,%a4
	jeq .L6673
	move.l %d0,-(%sp)
	move.l -3976(%a5),-(%sp)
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
	jne .L6673
	moveq #0,%d0
	move.b 4(%a4),%d0
	lsl.l #8,%d0
	or.b 5(%a4),%d0
	cmp.w #3,%d0
	jne .L6673
	cmp.b #63,9(%a4)
	jhi .L6673
	move.b 7(%a4),-3967(%a5)
	lea (-3770,%a5),%a0
	lea (48,%a0),%a1
.L6534:
	move.b #2,(%a0)
	addq.l #6,%a0
	cmp.l %a0,%a1
	jne .L6534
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
.L6535:
	move.l -4016(%a5),%d3
	moveq #0,%d5
	move.b 9(%a4),%d5
	cmp.l %d5,%d3
	jcc .L6536
	move.l %d3,%d5
.L6536:
	tst.l %d5
	jne .L6816
.L6543:
	move.l -4008(%a5),%a2
	move.b %d3,(%a2)
	addq.l #1,-4008(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-4016(%a5)
	move.l -4020(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-4020(%a5)
	move.l -4008(%a5),%a2
	cmp.l -3988(%a5),%a2
	jne .L6535
.L6830:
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
	move.l %a5,%d7
	add.l #-3668,%d7
	move.l %d7,-(%sp)
	pea -1900(%a5)
	pea -3850(%a5)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4need,%a4
	jsr (%a4)
	move.l -3850(%a5),%d4
	lea (36,%sp),%sp
	jeq .L6673
	move.l -3846(%a5),%d6
	clr.l -(%sp)
	clr.l -(%sp)
	pea 4.w
	move.l %d7,-(%sp)
	pea -1900(%a5)
	pea -3858(%a5)
	jsr (%a4)
	move.l -3858(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jeq .L6673
	move.l -3628(%a5),%d5
	move.l -3624(%a5),%d2
	move.l %d5,%d0
	sub.l %d2,%d0
	cmp.l #14399,%d0
	jls .L6673
	move.l -3632(%a5),%d3
	jeq .L6673
	move.l -3854(%a5),-4020(%a5)
	move.l %d2,%d0
	add.l #14400,%d0
	move.l %d3,%d1
	add.l %d2,%d1
	move.l %d1,-4012(%a5)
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
	jls .L6673
	add.l %d3,%d0
	move.l %d0,-4008(%a5)
	move.l %d2,%a3
	lea (14984,%a3),%a3
	pea 584.w
	clr.l -(%sp)
	move.l %d0,-(%sp)
	jsr memset
	lea (12,%sp),%sp
	cmp.l #135,-4020(%a5)
	jls .L6817
	sub.l %a3,%d5
	moveq #79,%d0
	cmp.l %d5,%d0
	jcc .L6673
	add.l #15064,%d2
	move.l %d2,-3624(%a5)
	add.l %d3,%a3
	pea 80.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr memset
	lea g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer6SPRITE_0,%a0
	move.l %a3,(%a0)
	move.b 68(%a2),%d0
	move.b %d0,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_0
	move.b 69(%a2),%d0
	move.b %d0,g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_1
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
	lea (-3544,%a5),%a0
	move.l %a0,-4000(%a5)
	pea -3544(%a5)
	move.l %d7,%a1
	pea 36(%a1)
	move.l %a5,%d2
	add.l #-2426,%d2
	move.l %d2,-(%sp)
	lea f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE3newBX_,%a6
	jsr (%a6)
	lea (32,%sp),%sp
	cmp.b #2,-2409(%a5)
	jeq .L6673
	lea (-2692,%a5),%a0
	move.l %a0,-3966(%a5)
	pea 60.w
	move.l %d2,-(%sp)
	move.l %a0,-(%sp)
	jsr memcpy
	pea 72(%a3)
	move.l %a3,-(%sp)
	pea -3544(%a5)
	move.l %d7,%a1
	pea 36(%a1)
	move.l %a5,%d3
	add.l #-3222,%d3
	move.l %d3,-(%sp)
	jsr (%a6)
	lea (32,%sp),%sp
	cmp.b #2,-3205(%a5)
	jeq .L6673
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
	move.l -4012(%a5),-828(%a5)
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
	move.l -4020(%a5),-800(%a5)
	moveq #64,%d1
	move.l %d1,-796(%a5)
	move.l -4008(%a5),-808(%a5)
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
	lea f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4blit4wait,%a3
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -812(%a5),%a6
	move.l -816(%a5),%d5
	move.l %d5,-(%sp)
	move.l %a6,-(%sp)
	jsr __mulsi3
	move.w #-40,%a0
	add.l %d0,%a0
	move.w %a0,14676064
	move.w %a0,14676070
	lea (20,%sp),%sp
	tst.l %d5
	jeq .L6552
	move.l -828(%a5),%d4
	moveq #0,%d6
.L6551:
	addq.l #1,%d6
	jsr (%a3)
	move.w #778,14676032
	move.l %d4,14676040
	move.l %d4,14676052
	move.w #4628,14676056
	add.l %a6,%d4
	cmp.l %d5,%d6
	jne .L6551
.L6552:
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
	lea (-3608,%a5),%a2
	move.l %a2,-4004(%a5)
	pea -3608(%a5)
	pea 1.w
	move.l -3984(%a5),%a2
	pea 48(%a2)
	lea f__RNvMs_NtCs6EIIEiecbbr_17amiga_bare_screen6copperINtB4_4ListNtCs7hyPabDLBrD_12amiga_screen6LayoutE7coloursBX_,%a2
	jsr (%a2)
	move.l %d4,-3600(%a5)
	moveq #32,%d6
	move.l %d6,-3596(%a5)
	clr.l -3608(%a5)
	clr.l -3604(%a5)
	move.w #1,-3592(%a5)
	pea -3608(%a5)
	pea 1.w
	move.l -3984(%a5),%a0
	pea 108(%a0)
	jsr (%a2)
	lea (32,%sp),%sp
	move.l -3984(%a5),(%sp)
	jsr f__RNvMs0_Cs7hyPabDLBrD_12amiga_screenNtB5_6Screen4dark
	move.l -756(%a5),14676096
	move.w #32,14676444
	move.w #-31776,14676118
	move.l #f__RNvCs6EIIEiecbbr_17amiga_bare_screen14vertical_blank,g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0
	pea 266.w
	move.l -3984(%a5),-(%sp)
	pea -2958(%a5)
	jsr memcpy
	move.w -840(%a5),%a2
	move.b -575(%a5),%d5
	lea (16,%sp),%sp
	cmp.b #2,%d5
	jeq .L6673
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
	jeq .L6673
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
	moveq #4,%d1
	move.l %d1,-3544(%a5)
	move.l -4000(%a5),%d2
	move.l -3544(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
	move.l -3984(%a5),%a2
	clr.l (%a2)
	clr.l 4(%a2)
	moveq #1,%d2
	move.l %d2,8(%a2)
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
	pea 152.w
	move.l %a2,-(%sp)
	pea g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+50
	jsr memcpy
	moveq #4,%d1
	move.l %d1,-3608(%a5)
	move.l -4004(%a5),%d2
	move.l -3608(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l #f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_,g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1
	move.l -1244(%a5),%a2
	move.l -1240(%a5),%d3
	lea (36,%sp),%sp
	moveq #9,%d5
	cmp.l %d3,%d5
	jcc .L6553
	move.b 9(%a2),%d5
	move.l -3628(%a5),-4008(%a5)
	move.l -3624(%a5),-4012(%a5)
	tst.b %d5
	jne .L6818
	moveq #0,%d0
	clr.l -4020(%a5)
.L6554:
	move.l -3632(%a5),%d4
	move.l -4012(%a5),%d2
	add.l %d0,%d2
	move.l %d2,-3624(%a5)
	tst.l %d4
	jeq .L6561
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	pea -3834(%a5)
	jsr f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4head
	move.l -4008(%a5),%d0
	sub.l %d2,%d0
	lea (12,%sp),%sp
	cmp.l #5631,%d0
	jls .L6561
	move.l -4012(%a5),%d3
	add.l %d4,%d3
	move.l %d3,%d5
	clr.w %d5
	swap %d5
	lsr.w #8,%d5
	move.b %d5,-4009(%a5)
	move.l %d3,%d6
	and.l #16777215,%d6
	move.l -3834(%a5),%a6
	move.l %d2,%d0
	add.l #5632,%d0
	move.l %d0,-3624(%a5)
	lea (-3608,%a5),%a2
	moveq #0,%d5
.L6562:
	pea 16.w
	pea .LC1
	move.l %a2,-(%sp)
	jsr memcpy
	addq.l #1,%d5
	lea (16,%a2),%a2
	lea (12,%sp),%sp
	moveq #4,%d1
	cmp.l %d5,%d1
	jne .L6562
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
	pea -3608(%a5)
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
	move.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4play4GAME,-286(%a5)
	moveq #1,%d3
	move.l %d3,-282(%a5)
	clr.l -278(%a5)
	moveq #1,%d4
	move.l %d4,-274(%a5)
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
	move.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4play4ROWS,-266(%a5)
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
	move.l #g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_17,-3810(%a5)
	moveq #35,%d6
	move.l %d6,-3806(%a5)
	clr.b -3802(%a5)
	lea (-3810,%a5),%a0
	move.l %a0,-3718(%a5)
	moveq #1,%d0
	move.l %d0,-3714(%a5)
	clr.w -3720(%a5)
	move.b #2,-3722(%a5)
	lea (12,%sp),%sp
	moveq #12,%d2
	move.l %a5,%d4
	add.l #-3722,%d4
	lea f__RNvMs_NtCs7hyPabDLBrD_12amiga_screen5boardNtB6_6Screen5board,%a2
	move.l -3966(%a5),%d3
.L6563:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr (%a2)
	subq.l #1,%d2
	lea (16,%sp),%sp
	jne .L6563
	move.l %a5,%d3
	add.l #-3810,%d3
	move.l %a5,%d5
	add.l #-3818,%d5
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait,%a6
.L6564:
	clr.l -(%sp)
	clr.l -(%sp)
	pea 1.w
	move.l %d7,-(%sp)
	pea -1370(%a5)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3810(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jeq .L6819
.L6565:
	move.l -3806(%a5),%d2
	move.l %a2,-282(%a5)
	move.l %d2,-278(%a5)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 2.w
	move.l %d7,-(%sp)
	pea -1370(%a5)
	move.l %d5,-(%sp)
	jsr (%a4)
	move.l -3818(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6820
	move.l %d0,-274(%a5)
	move.l -3814(%a5),-270(%a5)
	tst.l %d2
	jeq .L6821
	moveq #0,%d2
	move.b (%a2),%d2
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l -1240(%a5),-(%sp)
	move.l -1244(%a5),-(%sp)
	lea (-3876,%a5),%a0
	lea f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game,%a1
	jsr (%a1)
	lea (20,%sp),%sp
	tst.w -3876(%a5)
	jeq .L6572
	pea 255.w
	move.l %d2,-(%sp)
	pea 7.w
	move.l %d7,-(%sp)
	pea -1370(%a5)
	pea -3842(%a5)
	jsr (%a4)
	lea (24,%sp),%sp
	tst.l -3842(%a5)
	jeq .L6822
.L6572:
	moveq #2,%d0
	cmp.l -2652(%a5),%d0
	jcc .L6823
	move.l -2656(%a5),%a0
	cmp.b #1,2(%a0)
	jhi .L6824
.L6576:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3984(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jeq .L6825
.L6574:
	moveq #4,%d0
	move.l %d0,-3544(%a5)
	move.l -4000(%a5),%d5
	move.l -3544(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w #15,14676118
	move.w #0,14676136
	move.w #0,14676152
	move.w #0,14676168
	move.w #0,14676184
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
	moveq #1,%d7
	move.l %d7,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+30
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
	moveq #4,%d0
	move.l %d0,-3608(%a5)
	move.l -4004(%a5),%d5
	move.l -3608(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	pea 84.w
	clr.l -(%sp)
	move.l %a2,-(%sp)
	jsr memset
	and.l #255,%d2
	lea g_switch_table_amiga_main_9,%a0
	moveq #0,%d1
	move.b (%a0,%d2.l),%d1
	lea (24,%sp),%sp
	tst.l %d1
	jeq .L6642
	lsl.l #2,%d2
	lea g_switch_table_amiga_main,%a0
	move.l (%a0,%d2.l),%a0
	add.l %a0,%d1
	moveq #0,%d0
.L6645:
	addq.l #1,%a0
	moveq #79,%d2
	cmp.l %d0,%d2
	jcs .L6646
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6646:
	cmp.l %d1,%a0
	jne .L6645
.L6642:
	move.l -760(%a5),%d0
	lea g_anon_060ccbac8df55c0d7984f8420b52f8c4_50,%a0
.L6647:
	addq.l #1,%a0
	moveq #79,%d5
	cmp.l %d0,%d5
	jcs .L6648
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6648:
	cmp.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_50+6,%a0
	jne .L6647
	move.l -3972(%a5),-(%sp)
	move.l -3984(%a5),-(%sp)
	lea (f__RNvMNtCs6XXWrYARBkb_10amiga_game4lineNtB2_4Line6number.isra.0),%a2
	jsr (%a2)
	move.l -760(%a5),%d0
	addq.l #8,%sp
	lea g_anon_060ccbac8df55c0d7984f8420b52f8c4_51,%a0
.L6649:
	addq.l #1,%a0
	moveq #79,%d1
	cmp.l %d0,%d1
	jcs .L6650
	lea (%a5,%d0.l),%a1
	move.b -1(%a0),-840(%a1)
	move.l -760(%a5),%d0
	addq.l #1,%d0
	move.l %d0,-760(%a5)
.L6650:
	cmp.l #g_anon_060ccbac8df55c0d7984f8420b52f8c4_51+8,%a0
	jne .L6649
	move.l -3980(%a5),-(%sp)
	move.l -3984(%a5),-(%sp)
	jsr (%a2)
	move.l -760(%a5),%a2
	addq.l #8,%sp
	moveq #80,%d2
	cmp.l %a2,%d2
	jcs .L6826
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -456(%a6)
	jsr (%a3)
	jsr (%a3)
	move.w #0,14676034
	move.w #-1,14676084
	moveq #-1,%d0
	move.l %d0,14676036
	move.l -2664(%a5),%d3
	move.l -2668(%a5),%d4
	move.l %d4,-(%sp)
	move.l %d3,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	move.l %d0,%d7
	add.w #-40,%d0
	move.w %d0,14676064
	move.w %d0,14676070
	tst.l %d4
	jeq .L6656
	move.l -2680(%a5),%d2
	moveq #0,%d5
.L6655:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w #4628,14676056
	add.l %d3,%d2
	cmp.l %d4,%d5
	jne .L6655
.L6656:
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
	jne .L6827
	moveq #4,%d2
.L6653:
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
	jeq .L6663
	move.l %d7,%d2
	add.l %d7,%d2
	add.l -2680(%a5),%d2
	or.w #768,%d6
	moveq #0,%d5
.L6662:
	addq.l #1,%d5
	jsr (%a3)
	move.w #778,14676032
	move.l %d2,14676040
	move.l %d2,14676052
	move.w %d6,14676056
	add.l %d3,%d2
	cmp.l %d4,%d5
	jne .L6662
.L6663:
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
	pea 44.w
	move.l %d2,-(%sp)
	jsr f__RNvNtCs6EIIEiecbbr_17amiga_bare_screen4text4draw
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
	jge .L6659
	move.w %d1,%d5
.L6659:
	move.l -2672(%a5),%d0
	move.w %d0,%d1
	cmp.w #13,%d0
	jle .L6660
	moveq #14,%d0
.L6660:
	move.w %d0,%a2
	tst.w %d5
	jle .L6667
	cmp.w #2,%d1
	jle .L6667
	move.l -2680(%a5),%d6
	move.w %d5,%a4
	add.w %d5,%a4
	sub.w %a4,%d7
	jsr (%a3)
	move.w #0,14676034
	moveq #-1,%d0
	move.l %d0,14676036
	moveq #44,%d0
	sub.w %a4,%d0
	move.w %d0,14676068
	move.w %d7,14676064
	move.w %d7,14676070
	tst.l %d4
	jeq .L6667
	move.l %d4,-(%sp)
	move.l %d3,%a0
	pea (%a0,%d3.l)
	jsr __mulsi3
	addq.l #8,%sp
	add.l %d0,%d6
	move.w %a2,%d0
	lsl.w #6,%d0
	add.w #-128,%d0
	move.w %d0,%d7
	or.w %d5,%d7
	sub.l %a2,%a2
.L6668:
	move.l %a2,%d5
	jsr (%a3)
	and.l #7,%d5
	addq.l #1,%a2
	subq.l #2,%d5
	jeq .L6828
	move.w #2826,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d4,%a2
	jne .L6668
.L6667:
	jsr (%a3)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare2os8GRAPHICS_0,%a0
	move.l (%a0),%a6
	jsr -462(%a6)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
.L6666:
	move.l (%a2),%d1
.L6670:
	move.l (%a2),%d0
	cmp.l %d1,%d0
	jeq .L6670
	move.l (%a2),%d1
	jra .L6670
.L6816:
	clr.l %d6
	clr.l %d7
	moveq #0,%d2
	lea (-2426,%a5),%a2
	move.l %a2,-3996(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a6
	lea (-2692,%a5),%a2
	move.l %a2,-4000(%a5)
	lea (-3222,%a5),%a2
	move.l %a2,-4004(%a5)
	lea (-3544,%a5),%a3
	move.l %d5,-3992(%a5)
.L6538:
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
	jne .L6698
	cmp.b -3968(%a5),%d5
	jeq .L6539
.L6698:
	move.l -4020(%a5),%d0
	or.l %d6,%d0
	move.l %d0,-3608(%a5)
	move.l -4016(%a5),%d1
	or.l %d7,%d1
	move.l %d1,-3604(%a5)
	lea (-3608,%a5),%a2
	lea (-1370,%a5),%a0
	move.l %a0,-4024(%a5)
.L6541:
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
	jne .L6541
	move.b -1360(%a5),%d0
	cmp.b -1344(%a5),%d0
	jne .L6542
	move.b -1359(%a5),%d1
	cmp.b -1343(%a5),%d1
	jeq .L6829
.L6542:
	addq.l #1,%d2
	moveq #1,%d0
	add.l #0,%d7
	addx.l %d0,%d6
	cmp.l -3992(%a5),%d2
	jne .L6538
	move.l -4008(%a5),%a2
	move.b %d3,(%a2)
	addq.l #1,-4008(%a5)
	clr.l %d0
	moveq #1,%d1
	add.l %d1,-4016(%a5)
	move.l -4020(%a5),%d2
	addx.l %d0,%d2
	move.l %d2,-4020(%a5)
	move.l -4008(%a5),%a2
	cmp.l -3988(%a5),%a2
	jne .L6535
	jra .L6830
.L6829:
	move.b -1358(%a5),%d5
	cmp.b -1342(%a5),%d5
	seq %d0
	neg.b %d0
	tst.b %d0
	jeq .L6542
.L6539:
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
	move.l -4008(%a5),%a2
	cmp.l -3988(%a5),%a2
	jne .L6535
	jra .L6830
.L6815:
	move.l #12288,%d0
	add.l #-12288,%d0
	move.l %d0,-3980(%a5)
	moveq #4,%d1
	move.l %d1,-3932(%a5)
	move.l %a5,%d0
	add.l #-3932,%d0
	move.l -3980(%a5),%d0
	moveq #0,%d1
	move.l -3932(%a5),%a0
	move.l (%a0),%a6
	jsr -198(%a6)
	move.l %d0,%a4
	jra .L6527
.L6813:
	move.b #50,-3792(%a5)
	move.l (%a3),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,-4020(%a5)
	jeq .L6677
	move.b #51,-3792(%a5)
	move.l (%a3),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,-4012(%a5)
	jeq .L6678
	move.b #52,-3792(%a5)
	move.l (%a3),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%a2
	tst.l %d0
	jeq .L6679
	move.b #53,-3792(%a5)
	move.l (%a3),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%d7
	jeq .L6680
	move.b #54,-3792(%a5)
	move.l (%a3),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%d4
	jeq .L6681
	move.b #55,-3792(%a5)
	move.l (%a3),%a6
	move.l %d6,%d1
	jsr -30(%a6)
	move.l %d0,%d3
	jeq .L6682
	move.b #56,-3792(%a5)
	move.l (%a3),%a6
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
	cmp.w #0,%a0
	jne .L6516
	jra .L6515
.L6814:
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
	jne .L6525
	jra .L6518
.L6677:
	moveq #0,%d2
	moveq #0,%d3
	moveq #0,%d4
	moveq #0,%d7
	sub.l %a2,%a2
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
	cmp.w #0,%a0
	jne .L6516
	jra .L6515
.L6678:
	moveq #0,%d2
	moveq #0,%d3
	moveq #0,%d4
	moveq #0,%d7
	sub.l %a2,%a2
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
	cmp.w #0,%a0
	jne .L6516
	jra .L6515
.L6679:
	moveq #0,%d2
	moveq #0,%d3
	moveq #0,%d4
	moveq #0,%d7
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
	cmp.w #0,%a0
	jne .L6516
	jra .L6515
.L6682:
	moveq #0,%d2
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
	cmp.w #0,%a0
	jne .L6516
	jra .L6515
.L6681:
	moveq #0,%d2
	moveq #0,%d3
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
	cmp.w #0,%a0
	jne .L6516
	jra .L6515
.L6680:
	moveq #0,%d2
	moveq #0,%d3
	moveq #0,%d4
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
	cmp.w #0,%a0
	jne .L6516
	jra .L6515
.L6822:
	moveq #0,%d2
	move.b -3838(%a5),%d2
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	moveq #0,%d0
	move.b -3837(%a5),%d0
	swap %d0
	clr.w %d0
	clr.w %d2
	swap %d2
	lsr.w #8,%d2
	clr.w %d0
	swap %d0
.L6566:
	move.b %d2,%d1
	and.b #-2,%d1
	cmp.b #2,%d1
	jne .L6573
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
	move.l %d7,-(%sp)
	pea -1370(%a5)
	move.l %d3,-(%sp)
	jsr (%a4)
	move.l -3810(%a5),%a2
	lea (24,%sp),%sp
	cmp.w #0,%a2
	jne .L6565
.L6819:
	move.b -3806(%a5),%d2
	move.b -3805(%a5),%d0
	jra .L6566
.L6824:
	pea 8.w
	move.l -3984(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4open
	addq.l #8,%sp
	move.l %a5,%d2
	add.l #-3888,%d2
	move.l #f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press,-4020(%a5)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5press,%a2
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle,%a6
.L6577:
	move.l %d2,-(%sp)
	move.l -4020(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3888(%a5)
	jne .L6578
.L6832:
	move.b -332(%a5),%d0
	and.b #1,%d0
	move.b -331(%a5),%d3
	clr.b -332(%a5)
	tst.b %d0
	jne .L6831
	move.l -3984(%a5),-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show,%a1
	jsr (%a1)
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr (%a6)
	lea (12,%sp),%sp
	move.l %d2,-(%sp)
	move.l -4020(%a5),%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.b #-1,-3888(%a5)
	jeq .L6832
.L6578:
	move.l %d2,-(%sp)
	move.l -3984(%a5),-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	jra .L6577
.L6818:
	and.l #255,%d5
	moveq #0,%d2
	clr.l -4020(%a5)
	lea f__RNvMs0_NtCsiQ2zKCX8XbF_17amiga_bare_format4diskNtB5_4List4part,%a6
	move.l %a5,%d6
	add.l #-3786,%d6
.L6556:
	move.l %d2,-(%sp)
	addq.l #1,%d2
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	move.l %d6,-(%sp)
	jsr (%a6)
	lea (16,%sp),%sp
	cmp.b #5,-3776(%a5)
	jne .L6557
	tst.b -3774(%a5)
	jeq .L6833
.L6557:
	cmp.l %d5,%d2
	jne .L6556
.L6560:
	move.l -4020(%a5),%d0
	addq.l #7,%d0
	and.w #65528,%d0
	move.l -4008(%a5),%d1
	sub.l -4012(%a5),%d1
	cmp.l %d0,%d1
	jcc .L6554
.L6561:
	clr.b %d2
	jra .L6574
.L6827:
	cmp.l #316,%d0
	jls .L6657
	move.l #316,%d0
.L6657:
	move.l %d0,%d2
	addq.l #3,%d2
	jra .L6653
.L6828:
	move.w #3066,%d0
	move.w %d0,14676032
	move.l %d6,14676040
	move.l %d2,14676048
	move.l %d6,14676052
	move.w %d7,14676056
	add.l %d3,%d6
	cmp.l %d4,%a2
	jne .L6668
	jra .L6667
.L6833:
	pea 900.w
	move.l -3782(%a5),-(%sp)
	jsr __udivsi3
	addq.l #8,%sp
	move.l %d0,%d4
	lsl.l #3,%d4
	pea 1.w
	moveq #0,%d0
	move.b -3775(%a5),%d0
	move.l %d0,-(%sp)
	pea 5.w
	move.l %d3,-(%sp)
	move.l %a2,-(%sp)
	lea (-3870,%a5),%a0
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5partsINtB2_5PartsNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4findCs6XXWrYARBkb_10amiga_game
	move.l %d4,%d0
	addq.l #8,%d0
	lsr.l #4,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d0,%d1
	move.l %d1,%d4
	lsl.l #4,%d4
	sub.l %d1,%d4
	move.l %d4,%d1
	lsl.l #4,%d1
	sub.l %d4,%d1
	lsl.l #3,%d1
	move.l %d1,%a1
	add.l #42080,%a1
	lea (20,%sp),%sp
	tst.w -3870(%a5)
	jne .L6834
	moveq #0,%d0
.L6558:
	move.l %a1,%d1
	add.l %d0,%d1
	cmp.l -4020(%a5),%d1
	jls .L6557
	move.l %d1,-4020(%a5)
	jra .L6557
.L6834:
	move.l %d0,%d4
	lsl.l #3,%d4
	sub.l %d0,%d4
	move.l %d4,%d1
	lsl.l #8,%d1
	add.l %d1,%d4
	add.l %d4,%d0
	jra .L6558
.L6820:
	move.b -3814(%a5),%d2
	move.b -3813(%a5),%d0
	jra .L6566
.L6573:
	cmp.b #-1,%d2
	jne .L6574
	jra .L6572
.L6831:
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
	add.l #-3826,%d7
	move.l %d7,-(%sp)
	jsr (%a4)
	move.l -3826(%a5),%d0
	lea (24,%sp),%sp
	jeq .L6835
.L6583:
	move.l %d0,-274(%a5)
	move.l -3822(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+252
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
.L6837:
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3984(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6574
	jra .L6825
.L6835:
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4wait,%a2
.L6582:
	move.b -3822(%a5),%d0
	cmp.b #1,%d0
	jls .L6836
	moveq #0,%d1
	move.b -3821(%a5),%d1
	move.l %d1,-(%sp)
	and.l #255,%d0
	move.l %d0,-(%sp)
	move.l -3984(%a5),-(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d2,-(%sp)
	pea 2.w
	move.l %d5,-(%sp)
	move.l %d6,-(%sp)
	move.l %d7,-(%sp)
	jsr (%a4)
	move.l -3826(%a5),%d0
	lea (36,%sp),%sp
	jeq .L6582
	move.l %d0,-274(%a5)
	move.l -3822(%a5),-270(%a5)
	and.w #255,%d3
	move.w %d3,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+252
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
	jra .L6837
.L6825:
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5pause
	move.l -310(%a5),-(%sp)
	pea -298(%a5)
	move.l %d4,-(%sp)
	jsr f__RNvMNtCs54UWyXZgFMc_10amiga_bare5savesINtB2_5SavesNtNtCs1s9qtl0SGuZ_9adv_parts4disk4KindE4loadCs6XXWrYARBkb_10amiga_game
	move.b -3722(%a5),%d0
	and.b #1,%d0
	eor.b #1,%d0
	lea (20,%sp),%sp
	tst.l -3720(%a5)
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
	jsr f__RINvNtCs6XXWrYARBkb_10amiga_game5pages4pageNCNvMNtB4_4playNtBK_4Play4open0EB4_
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a2
	move.l (%a2),%d0
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+226
	lea (24,%sp),%sp
	move.l #f__RNvNtCs54UWyXZgFMc_10amiga_bare5input5press,-4020(%a5)
	move.l -3984(%a5),%a0
	lea (150,%a0),%a0
	move.l %a0,-4012(%a5)
	lea (-3892,%a5),%a1
	move.l %a1,-4008(%a5)
	lea (-3896,%a5),%a0
	move.l %a0,-3996(%a5)
	move.l -3984(%a5),%a4
.L6587:
	pea -3882(%a5)
	move.l -4020(%a5),%a1
	jsr (%a1)
	addq.l #4,%sp
	cmp.b #-1,-3882(%a5)
	jne .L6588
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	addq.l #4,%sp
	cmp.w #255,%d1
	jne .L6590
	move.l (%a2),%d3
	move.l -18(%a5),%d5
	move.l %d3,%d2
	sub.l %d5,%d2
	moveq #10,%d0
	cmp.l %d2,%d0
	jcc .L6592
	moveq #10,%d2
.L6592:
	move.l %d3,-18(%a5)
	cmp.l %d3,%d5
	jne .L6688
.L6601:
	move.b -655(%a5),%d0
	btst #0,-6(%a5)
	jne .L6594
	and.b #1,%d0
.L6595:
	jeq .L6606
.L6749:
	move.b -2(%a5),%d0
.L6605:
	tst.b %d0
	jne .L6606
	move.l %d3,%d0
	sub.l -14(%a5),%d0
	moveq #100,%d1
	cmp.l %d0,%d1
	jcs .L6838
.L6606:
	move.l -286(%a5),%a0
	move.b 2342(%a0),%d0
	clr.b 2342(%a0)
	move.b %d0,%d1
	subq.b #4,%d1
	cmp.b #-4,%d1
	jls .L6607
	and.w #255,%d0
	move.w %d0,g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914+224
.L6607:
	move.b -770(%a5),%d0
	cmp.b #4,%d0
	jhi .L6608
	tst.b %d0
	jne .L6839
.L6609:
	move.w -840(%a5),%d1
	move.b %d1,%d4
	and.b #1,%d4
	btst #0,%d1
	jeq .L6615
	move.w -838(%a5),%d6
	sub.l %a6,%a6
.L6614:
	cmp.w #2,-618(%a5)
	jeq .L6691
	move.l -488(%a5),%a0
	moveq #1,%d0
	cmp.l -484(%a5),%d0
	jcc .L6840
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	cmp.l #319,%d0
	jls .L6841
.L6616:
	cmp.w #159,%d6
	jle .L6692
	and.l #65535,%d6
	move.l %d6,%a0
	lea (-160,%a0),%a0
	add.l #-320,%d0
	cmp.l %d0,%a0
	jcc .L6619
	move.l %a0,%d0
.L6619:
	move.l %d0,%d6
	lsl.l #8,%d6
	move.l -246(%a5),%d7
	cmp.l %d3,%d5
	jne .L6842
.L6620:
	move.l %d7,%d0
	add.l #128,%d0
	lsr.l #8,%d0
	move.w %d0,-242(%a5)
	tst.b %d4
	jne .L6623
	cmp.b #1,13(%a6)
	jne .L6623
	tst.b -2(%a5)
	jne .L6623
	move.b -654(%a5),%d0
	and.b #7,%d0
	and.l #7,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l #g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,%a0
	move.w 152(%a0),%d0
	add.w %d2,%d0
	move.w %d0,152(%a0)
	move.w 168(%a0),%d0
	addq.w #1,%d0
	move.w %d0,168(%a0)
.L6623:
	move.l -306(%a5),%a0
	move.w -336(%a5),144(%a0)
	move.b -336(%a5),%d3
	move.b -334(%a5),%d0
	move.b %d3,%d1
	and.b %d0,%d1
	jne .L6624
	or.b %d3,%d0
	jne .L6625
.L6626:
	btst #0,-656(%a5)
	jne .L6630
	move.b -658(%a5),%d2
	cmp.b #16,%d2
	jhi .L6608
	tst.b %d2
	jne .L6843
	move.b -2(%a5),%d2
	jne .L6639
	moveq #0,%d3
.L6674:
	move.b -208(%a5),%d1
	cmp.b #16,%d1
	jhi .L6608
	add.l %d3,%d3
	cmp.b %d2,%d1
	jeq .L6844
.L6635:
	move.l -266(%a5),%a0
	clr.l 2240(%a0)
	clr.l 2244(%a0)
	clr.l 2248(%a0)
	pea 34.w
	move.l -4012(%a5),-(%sp)
	pea -240(%a5)
	jsr memcpy
	lea (12,%sp),%sp
	tst.b %d2
	jne .L6638
.L6641:
	move.l (%a2),%a0
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%d1
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%d0
	move.l %a0,-206(%a5)
	move.w %d1,-202(%a5)
	move.w %d0,-200(%a5)
.L6639:
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6587
.L6688:
	moveq #0,%d4
	move.b -655(%a5),%d6
	and.b #1,%d6
.L6593:
	addq.l #1,%d4
	move.b -1(%a5),%d0
	tst.b %d6
	jeq .L6689
.L6846:
	moveq #2,%d1
	cmp.b %d0,%d1
	jcc .L6690
.L6847:
	sub.b %d1,%d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jeq .L6845
.L6598:
	cmp.l %d2,%d4
	jcc .L6601
	addq.l #1,%d4
	move.b -1(%a5),%d0
	tst.b %d6
	jne .L6846
.L6689:
	moveq #4,%d1
	cmp.b %d0,%d1
	jcs .L6847
.L6690:
	clr.b %d0
	move.b %d0,-1(%a5)
	tst.b -2(%a5)
	jne .L6598
.L6845:
	pea 1.w
	move.l -286(%a5),-(%sp)
	jsr f__RNvMNtCslauh3eQPaR0_9adv_rules4timeNtB4_4Game4pass
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (12,%sp),%sp
	cmp.w #255,%d1
	jne .L6590
	btst #0,%d0
	jne .L6601
	cmp.l %d2,%d4
	jcc .L6601
	move.b -655(%a5),%d6
	and.b #1,%d6
	jra .L6593
.L6839:
	and.l #255,%d0
	lsl.l #4,%d0
	lea 6(%a4,%d0.l),%a0
	move.b -653(%a5),%d0
	lea (6,%a4),%a6
.L6611:
	cmp.b 12(%a6),%d0
	jeq .L6848
	lea (16,%a6),%a6
	cmp.l %a6,%a0
	jne .L6611
	jra .L6609
.L6594:
	move.b %d0,%d4
	and.b #1,%d4
	move.l %a4,-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5scene
	move.b -655(%a5),%d0
	and.b #1,%d0
	addq.l #8,%sp
	jeq .L6606
	tst.b %d4
	jne .L6749
	move.b -2(%a5),%d0
	move.b #64,-1(%a5)
	jra .L6605
.L6588:
	pea -3882(%a5)
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play5press
	addq.l #8,%sp
	jra .L6587
.L6691:
	move.l #320,%d0
	jra .L6616
.L6615:
	move.w -242(%a5),%d6
	add.w #160,%d6
	sub.l %a6,%a6
	moveq #1,%d4
	jra .L6614
.L6842:
	tst.w %d1
	jne .L6693
	moveq #22,%d5
	moveq #0,%d3
.L6622:
	addq.l #1,%d3
	move.l %d5,-(%sp)
	move.l %d6,%d1
	sub.l %d7,%d1
	move.l %d1,-(%sp)
	jsr __mulsi3
	addq.l #8,%sp
	asr.l #8,%d0
	add.l %d0,%d7
	cmp.l %d2,%d3
	jne .L6622
	move.l %d7,-246(%a5)
	jra .L6620
.L6630:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6639
	move.b -658(%a5),%d2
	moveq #0,%d3
	move.b %d2,%d3
	cmp.b #16,%d2
	jls .L6674
.L6608:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6624:
	move.b -335(%a5),%d0
	cmp.b -333(%a5),%d0
	jeq .L6626
.L6625:
	move.b -335(%a5),%d4
	btst #0,%d3
	jne .L6849
	moveq #0,%d2
	clr.b %d3
.L6628:
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3892(%a5)
	move.l -4008(%a5),%d5
	move.l -3892(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8
	move.l -3958(%a5),g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3896(%a5)
	move.l -3996(%a5),%d2
	move.l -3896(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6626
.L6692:
	moveq #0,%d6
	move.l -246(%a5),%d7
	cmp.l %d3,%d5
	jeq .L6620
	jra .L6842
.L6693:
	moveq #11,%d5
	moveq #0,%d3
	jra .L6622
.L6590:
	move.b %d1,%d2
	jra .L6574
.L6838:
	move.b #7,-2(%a5)
	clr.b -340(%a5)
	clr.b -338(%a5)
	clr.l -316(%a5)
	clr.l -22(%a5)
	move.l -266(%a5),%a6
	clr.l 2240(%a6)
	clr.l 2244(%a6)
	clr.l 2248(%a6)
	clr.b -208(%a5)
	move.l -302(%a5),%d6
	move.l %d6,%d7
	addq.l #4,%d7
	pea 200.w
	pea 11.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_31_llvm_17829313658992763309
	move.l %d7,%a0
	move.l (%a0),-(%sp)
	move.l %d6,%a1
	move.l (%a1),-(%sp)
	move.l %a6,-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	pea 207.w
	pea 15.w
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_12_llvm_17829313658992763309
	move.l %d7,%a1
	move.l (%a1),-(%sp)
	move.l %d6,%a0
	move.l (%a0),-(%sp)
	move.l %a6,-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a1
	jsr (%a1)
	lea (48,%sp),%sp
	jra .L6606
.L6849:
	move.l -306(%a5),%d2
	clr.l -(%sp)
	moveq #0,%d0
	move.b %d4,%d0
	move.l %d0,-(%sp)
	pea 9.w
	move.l %d2,-(%sp)
	lea (-3864,%a5),%a0
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4find_llvm_7888348155677097914
	lea (16,%sp),%sp
	btst #0,-3863(%a5)
	jeq .L6626
	move.l -3862(%a5),-(%sp)
	move.l %d2,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store5bytes_llvm_7888348155677097914
	addq.l #8,%sp
	move.l %d0,%d2
	jeq .L6626
	move.l %d1,-3958(%a5)
	move.b %d3,-334(%a5)
	move.b %d4,-333(%a5)
	moveq #4,%d1
	move.l %d1,-3892(%a5)
	move.l -4008(%a5),%d5
	move.l -3892(%a5),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.l %d2,g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+8
	move.l -3958(%a5),g__RNvNtCs11iHlXDszod_16amiga_bare_sound7machine6PLAYER+12
	moveq #4,%d2
	move.l %d2,-3896(%a5)
	move.l -3996(%a5),%d2
	move.l -3896(%a5),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	jra .L6626
.L6638:
	moveq #-17,%d5
	not.b %d5
	add.l %a5,%d5
	add.l %d5,%d3
	lea (-240,%a5),%a6
	clr.b %d5
.L6640:
	addq.l #2,%a6
	move.l -302(%a5),%d6
	moveq #0,%d0
	move.w -2(%a6),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #0,%d2
	move.b %d5,%d2
	addq.b #1,%d5
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d6,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	move.l -266(%a5),-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	cmp.l %a6,%d3
	jeq .L6641
	addq.l #2,%a6
	move.l -302(%a5),%d6
	moveq #0,%d0
	move.w -2(%a6),%d0
	move.l %d0,-(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	jsr f__RNvMs1_NtCs1s9qtl0SGuZ_9adv_parts5storyNtB5_5Words4text
	lea (12,%sp),%sp
	moveq #0,%d2
	move.b %d5,%d2
	addq.b #1,%d5
	move.l %d2,-(%sp)
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d6,%a1
	move.l 4(%a1),-(%sp)
	move.l (%a1),-(%sp)
	move.l -266(%a5),-(%sp)
	lea f__RNvMNtCs6XXWrYARBkb_10amiga_game4rowsNtB2_4Rows3add,%a0
	jsr (%a0)
	lea (24,%sp),%sp
	cmp.l %a6,%d3
	jne .L6640
	jra .L6641
.L6844:
	tst.l %d3
	jeq .L6639
	lea (150,%a4),%a0
	moveq #0,%d0
.L6636:
	move.b (%a0),%d1
	addq.l #1,%a0
	cmp.b 449(%a0),%d1
	jne .L6635
	addq.l #1,%d0
	cmp.l %d0,%d3
	jne .L6636
	move.l %a4,-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4show
	move.l -310(%a5),-(%sp)
	move.l -306(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game5storeNtB2_5Store4idle
	lea (12,%sp),%sp
	jra .L6587
.L6843:
	clr.b -340(%a5)
	clr.b -338(%a5)
	tst.b -2(%a5)
	jne .L6639
	moveq #0,%d3
	move.b %d2,%d3
	jra .L6674
.L6848:
	move.w -840(%a5),%d1
	move.b %d1,%d4
	and.b #1,%d4
	btst #0,%d1
	jne .L6613
	move.w 4(%a6),%d6
	jra .L6614
.L6836:
	moveq #0,%d2
	move.b %d0,%d2
	cmp.l #255,%d2
	jne .L6574
	clr.l -(%sp)
	clr.l -(%sp)
	move.l -270(%a5),-(%sp)
	move.l -274(%a5),-(%sp)
	move.l -278(%a5),-(%sp)
	move.l -282(%a5),-(%sp)
	move.l -286(%a5),-(%sp)
	jsr f__RNvMCslauh3eQPaR0_9adv_rulesNtB2_4Game5begin
	move.l -3984(%a5),-(%sp)
	jsr f__RNvMNtCs6XXWrYARBkb_10amiga_game4playNtB2_4Play4news
	move.w %d0,%d2
	lsr.w #8,%d2
	lea (32,%sp),%sp
	cmp.w #255,%d2
	jne .L6574
	jra .L6825
.L6613:
	move.w -838(%a5),%d6
	clr.b %d4
	jra .L6614
.L6821:
	pea g_anon_899e161e820d6226fd4e07e7bd99577f_6
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6553:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6841:
	pea g_anon_369f4ae7a13ec7abcb7a15a78a04806c_8
	jsr f__RNvNtCsjCkq0JRU0h2_4core9panicking9panic_fmt
.L6817:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_18
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6840:
	pea g_anon_1a184c012b303bf555d7a9f09b56904f_3
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
.L6826:
	pea g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309
	jsr (f__RNvNtNtCsjCkq0JRU0h2_4core5slice5index16slice_index_fail.isra.0)
.L6823:
	pea g_anon_5e5280091ecd971e7a3cf1b7817a015a_14
	jsr (f__RNvNtCsjCkq0JRU0h2_4core9panicking18panic_bounds_check.isra.0)
	.size	amiga_main, .-amiga_main
	.section	.text.input_events,"ax",@progbits
	.align	2
	.globl	input_events
	.type	input_events, @function
input_events:
	subq.l #8,%sp
	movem.l #12326,-(%sp)
	move.l 32(%sp),%a5
.L6851:
	cmp.w #0,%a5
	jeq .L6850
.L6853:
	cmp.b #1,4(%a5)
	jeq .L6862
.L6854:
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6853
.L6850:
	movem.l (%sp)+,#25612
	addq.l #8,%sp
	rts
.L6862:
	tst.b 7(%a5)
	jmi .L6854
	btst #1,8(%a5)
	jne .L6854
	moveq #4,%d1
	move.l %d1,24(%sp)
	moveq #24,%d0
	add.l %sp,%d0
	move.l 24(%sp),%a0
	move.l (%a0),%a6
	jsr -120(%a6)
	move.w 6(%a5),%a0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6855
	move.l %a0,%d2
	and.l #127,%d2
	and.l #15,%d0
	move.l %d0,%a6
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,%a6
	move.b #3,(%a6)
	lsl.l #2,%d0
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %d2,(%a2)
	move.b %d1,(%a1)
.L6855:
	moveq #4,%d0
	move.l %d0,20(%sp)
	moveq #20,%d0
	add.l %sp,%d0
	move.l 20(%sp),%a0
	move.l (%a0),%a6
	jsr -126(%a6)
	move.l (%a5),%a5
	cmp.w #0,%a5
	jne .L6853
	jra .L6850
	.size	input_events, .-input_events
	.section	.text.vertical_blank,"ax",@progbits
	.align	2
	.globl	vertical_blank
	.type	vertical_blank, @function
vertical_blank:
	subq.l #4,%sp
	movem.l #12344,-(%sp)
.L6864:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5TICKS_0,%a0
	move.l (%a0),%d0
	addq.l #1,%d0
	move.l %d0,(%a0)
	move.w 14675978,%d0
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input8COUNTERS_0,%a0
	move.w (%a0),%d1
	move.w %d0,(%a0)
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1X_0,%a2
	move.l (%a2),%a0
	move.l %d0,%d2
	sub.l %d1,%d2
	ext.w %d2
	lea (%a0,%d2.w),%a0
	cmp.w #0,%a0
	jlt .L6882
	cmp.w #319,%a0
	jls .L6866
	move.w #319,%a0
.L6866:
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input1Y_0,%a1
	move.l (%a1),%d2
	lsr.w #8,%d0
	lsr.w #8,%d1
	sub.l %d1,%d0
	ext.w %d0
	move.l %d2,%a4
	lea (%a4,%d0.w),%a3
	move.l %a3,%d2
	jmi .L6883
	cmp.w #255,%a3
	jls .L6868
	moveq #0,%d2
	not.b %d2
.L6868:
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
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input7BUTTONS_0,%a2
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
	jeq .L6870
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,%a2
	move.b (%a2),%d0
	move.b %d0,%d2
	addq.b #1,%d2
	and.b #15,%d2
	move.b g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,20(%sp)
	cmp.b 20(%sp),%d2
	jeq .L6870
	and.l #255,%d0
	move.l %d0,%a3
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,%a3
	move.b #1,(%a3)
	lsl.l #2,%d0
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a4
	move.l %d3,(%a4)
	move.b %d2,(%a2)
.L6870:
	move.w %a1,%d0
	and.b %d0,%d1
	jeq .L6873
	lea g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4FULL_0,%a1
	move.b (%a1),%d0
	move.b %d0,%d1
	addq.b #1,%d1
	and.b #15,%d1
	move.b g__RNvNtCs54UWyXZgFMc_10amiga_bare5input4READ_0,%d2
	cmp.b %d1,%d2
	jeq .L6873
	and.l #255,%d0
	move.l %d0,%a2
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input5KINDS,%a2
	move.b #2,(%a2)
	lsl.l #2,%d0
	add.l #g__RNvNtCs54UWyXZgFMc_10amiga_bare5input6PLACES,%d0
	move.l %d0,%a2
	move.l %a0,(%a2)
	move.b %d1,(%a1)
.L6873:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_0,%d0
	tst.l %d0
	jeq .L6875
	jsr f__RNvCs6EIIEiecbbr_17amiga_bare_screen14vertical_blank
.L6875:
	move.l g__RNvNtCs54UWyXZgFMc_10amiga_bare4time5HOOKS_1,%d0
	tst.l %d0
	jeq .L6863
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	jra f__RNvYNCNvNtCs11iHlXDszod_16amiga_bare_sound7machine5start0INtNtNtCsjCkq0JRU0h2_4core3ops8function6FnOnceuE9call_onceB8_
.L6876:
.L6863:
	movem.l (%sp)+,#7180
	addq.l #4,%sp
	rts
.L6883:
	moveq #0,%d2
	jra .L6868
.L6882:
	sub.l %a0,%a0
	jra .L6866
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
.L6885:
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
.L6888:
	btst #5,%d0
	jne .L6889
	tst.l %d0
	jne .L6896
	move.l %d1,%d0
	move.l %a0,%d1
.L6890:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6889:
	moveq #31,%d1
	and.l %d0,%d1
	move.l %a0,%d0
	lsl.l %d1,%d0
	moveq #0,%d1
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6896:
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
.L6898:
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
.L6901:
	move.l %d3,%d0
	move.l 48(%sp),%d1
	tst.l %d3
	jlt .L6907
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jlt .L6908
.L6903:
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
	jmi .L6909
.L6900:
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6909:
	neg.l %d1
	negx.l %d0
	movem.l (%sp)+,#8204
	lea (20,%sp),%sp
	rts
.L6908:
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
	jpl .L6900
	jra .L6909
.L6907:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,%d0
	move.l %a0,%d1
	cmp.w #0,%a5
	jge .L6903
	jra .L6908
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
.L6911:
	btst #5,%d0
	jne .L6912
	tst.l %d0
	jne .L6919
	move.l %d1,%d0
	move.l %a0,%d1
.L6913:
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6912:
	and.l #31,%d0
	lsr.l %d0,%d1
	moveq #0,%d0
	move.l (%sp)+,%d2
	addq.l #4,%sp
	rts
.L6919:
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
.L6921:
	move.l 32(%sp),%d2
	move.l 36(%sp),%a0
	move.l 40(%sp),%d0
	move.l 44(%sp),%d1
	tst.l %d0
	jlt .L6927
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jlt .L6928
.L6923:
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %a5,-(%sp)
	jsr f__RNvNtNtCsc2Qookm5sRt_17compiler_builtins3int19specialized_div_rem11u64_div_rem
	move.l 8(%a5),%d0
	move.l 12(%a5),%d1
	lea (20,%sp),%sp
	tst.l %d2
	jlt .L6929
.L6920:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6929:
	neg.l %d1
	negx.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%a5
	lea (20,%sp),%sp
	rts
.L6928:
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
	jge .L6920
	jra .L6929
.L6927:
	neg.l %d1
	negx.l %d0
	move.l %d1,-(%sp)
	move.l %d0,-(%sp)
	move.l %d2,%d0
	move.l %a0,%d1
	tst.l %d2
	jge .L6923
	jra .L6928
	.size	__moddi3, .-__moddi3
	.section	.text.__ashrdi3,"ax",@progbits
	.align	2
	.weak	__ashrdi3
	.type	__ashrdi3, @function
__ashrdi3:
	move.l %d2,-(%sp)
	move.l 16(%sp),%d1
.L6931:
	btst #5,%d1
	jne .L6932
	tst.l %d1
	jne .L6939
	move.l 8(%sp),%d0
	move.l 12(%sp),%d1
.L6933:
	move.l (%sp)+,%d2
	rts
.L6932:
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
.L6939:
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
.L6941:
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
	.section	.rodata.g_anon_c8ecb8253e63b19e37b453f4a5668ddc_6,"a"
	.align	2
	.type	g_anon_c8ecb8253e63b19e37b453f4a5668ddc_6, @object
	.size	g_anon_c8ecb8253e63b19e37b453f4a5668ddc_6, 16
g_anon_c8ecb8253e63b19e37b453f4a5668ddc_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\""
	.zero	3
	.section	.rodata.g_anon_c8ecb8253e63b19e37b453f4a5668ddc_4,"a"
	.align	2
	.type	g_anon_c8ecb8253e63b19e37b453f4a5668ddc_4, @object
	.size	g_anon_c8ecb8253e63b19e37b453f4a5668ddc_4, 16
g_anon_c8ecb8253e63b19e37b453f4a5668ddc_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\023"
	.zero	3
	.section	.rodata.g_anon_c8ecb8253e63b19e37b453f4a5668ddc_3,"a"
	.align	2
	.type	g_anon_c8ecb8253e63b19e37b453f4a5668ddc_3, @object
	.size	g_anon_c8ecb8253e63b19e37b453f4a5668ddc_3, 16
g_anon_c8ecb8253e63b19e37b453f4a5668ddc_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"i"
	.zero	3
	.section	.bss.g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer6SPRITE_0,"aw",@nobits
	.align	4
	.type	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer6SPRITE_0, @object
	.size	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer6SPRITE_0, 4
g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer6SPRITE_0:
	.zero	4
	.section	.data.g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0,"aw"
	.type	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0, @object
	.size	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0, 1
g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer5SHOWN_0:
	.ascii	"\001"
	.section	.bss.g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_1,"aw",@nobits
	.type	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_1, @object
	.size	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_1, 1
g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_1:
	.zero	1
	.section	.bss.g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_0,"aw",@nobits
	.type	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_0, @object
	.size	g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_0, 1
g__RNvNtCs6EIIEiecbbr_17amiga_bare_screen7pointer3HOT_0:
	.zero	1
	.section	.bss.g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0,"aw",@nobits
	.align	4
	.type	g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0, @object
	.size	g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0, 4
g__RNvCs6EIIEiecbbr_17amiga_bare_screen4NEXT_0:
	.zero	4
	.section	.rodata.g_anon_e3c3ee56e913db7f5abafe9053dac156_9,"a"
	.align	2
	.type	g_anon_e3c3ee56e913db7f5abafe9053dac156_9, @object
	.size	g_anon_e3c3ee56e913db7f5abafe9053dac156_9, 20
g_anon_e3c3ee56e913db7f5abafe9053dac156_9:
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
	.section	.rodata.g_anon_e3c3ee56e913db7f5abafe9053dac156_7,"a"
	.type	g_anon_e3c3ee56e913db7f5abafe9053dac156_7, @object
	.size	g_anon_e3c3ee56e913db7f5abafe9053dac156_7, 1
g_anon_e3c3ee56e913db7f5abafe9053dac156_7:
	.ascii	">"
	.section	.rodata.g_anon_e3c3ee56e913db7f5abafe9053dac156_6,"a"
	.type	g_anon_e3c3ee56e913db7f5abafe9053dac156_6, @object
	.size	g_anon_e3c3ee56e913db7f5abafe9053dac156_6, 1
g_anon_e3c3ee56e913db7f5abafe9053dac156_6:
	.ascii	"<"
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_21,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_21, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_21, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_21:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\256"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_20,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_20, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_20, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\217"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_19,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_19, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_19, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"X"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_16,"a"
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_16, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_16, 2
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_16:
	.ascii	"\024\025"
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_15,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_15, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_15, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001*"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_14,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_14, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_14, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_14:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001b"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_13,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_13, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_13, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_13:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001\003"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_12:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"p"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_11,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_11, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_11, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_11:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\353"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_9:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\214"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_8,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_8, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_8, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_8:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"5"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_6,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_6, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_6, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001"
	.zero	4
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_4,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_4, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_4, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_4:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"b"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_3,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_3, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_3, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_3:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"d"
	.zero	3
	.section	.rodata.g_anon_369f4ae7a13ec7abcb7a15a78a04806c_1,"a"
	.align	2
	.type	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_1, @object
	.size	g_anon_369f4ae7a13ec7abcb7a15a78a04806c_1, 16
g_anon_369f4ae7a13ec7abcb7a15a78a04806c_1:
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
	.long	g_anon_060ccbac8df55c0d7984f8420b52f8c4_46
	.long	g_anon_060ccbac8df55c0d7984f8420b52f8c4_47
	.long	g_anon_060ccbac8df55c0d7984f8420b52f8c4_48
	.long	g_anon_060ccbac8df55c0d7984f8420b52f8c4_49
	.section	.bss.g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914,"aw",@nobits
	.align	2
	.type	g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914, @object
	.size	g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914, 256
g__RNvNtCs6XXWrYARBkb_10amiga_game4told4TOLD_llvm_7888348155677097914:
	.zero	256
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_51,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_51, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_51, 8
g_anon_060ccbac8df55c0d7984f8420b52f8c4_51:
	.ascii	", other "
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_50,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_50, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_50, 6
g_anon_060ccbac8df55c0d7984f8420b52f8c4_50:
	.ascii	" Chip "
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_49,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_49, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_49, 25
g_anon_060ccbac8df55c0d7984f8420b52f8c4_49:
	.ascii	"The disk can not be read."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_48,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_48, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_48, 27
g_anon_060ccbac8df55c0d7984f8420b52f8c4_48:
	.ascii	"This is not the right disk."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_47,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_47, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_47, 34
g_anon_060ccbac8df55c0d7984f8420b52f8c4_47:
	.ascii	"Something is missing on this disk."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_46,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_46, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_46, 18
g_anon_060ccbac8df55c0d7984f8420b52f8c4_46:
	.ascii	"Not enough memory."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_43_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_43_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_43_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_43_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	">"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_42_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_42_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_42_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_42_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"1"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_41_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"0"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_40_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_40_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_40_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_40_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"6"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_39_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_39_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_39_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_39_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	")"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_37_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\022"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_35_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_35_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_35_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_35_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\210"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_34_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_34_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_34_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_34_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\216"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_32,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_32, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_32, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_32:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\224"
	.zero	3
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_31_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_31_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_31_llvm_17829313658992763309, 11
g_anon_060ccbac8df55c0d7984f8420b52f8c4_31_llvm_17829313658992763309:
	.ascii	"Begin again"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_30_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_30_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_30_llvm_17829313658992763309, 20
g_anon_060ccbac8df55c0d7984f8420b52f8c4_30_llvm_17829313658992763309:
	.ascii	"Rust's core library."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_29_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_29_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_29_llvm_17829313658992763309, 41
g_anon_060ccbac8df55c0d7984f8420b52f8c4_29_llvm_17829313658992763309:
	.ascii	"Program: MIT or Apache 2.0, with parts of"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_28_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_28_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_28_llvm_17829313658992763309, 39
g_anon_060ccbac8df55c0d7984f8420b52f8c4_28_llvm_17829313658992763309:
	.ascii	"for this game. Pictures and story: CC0."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_27_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_27_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_27_llvm_17829313658992763309, 45
g_anon_060ccbac8df55c0d7984f8420b52f8c4_27_llvm_17829313658992763309:
	.ascii	"Story, pictures, sounds and program were made"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_26_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_26_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_26_llvm_17829313658992763309, 48
g_anon_060ccbac8df55c0d7984f8420b52f8c4_26_llvm_17829313658992763309:
	.ascii	"Leave the disk in the drive. It keeps your game."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_25_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_25_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_25_llvm_17829313658992763309, 38
g_anon_060ccbac8df55c0d7984f8420b52f8c4_25_llvm_17829313658992763309:
	.ascii	"F5: save. F9: load. M: sound on or off"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_24_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_24_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_24_llvm_17829313658992763309, 47
g_anon_060ccbac8df55c0d7984f8420b52f8c4_24_llvm_17829313658992763309:
	.ascii	"1 to 9: a verb or an answer. H: names of things"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_23_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_23_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_23_llvm_17829313658992763309, 48
g_anon_060ccbac8df55c0d7984f8420b52f8c4_23_llvm_17829313658992763309:
	.ascii	"Space: next line. Esc: skip a scene, or the menu"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_22_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_22_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_22_llvm_17829313658992763309, 45
g_anon_060ccbac8df55c0d7984f8420b52f8c4_22_llvm_17829313658992763309:
	.ascii	"Right button: look, or put away what you hold"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_21_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_21_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_21_llvm_17829313658992763309, 43
g_anon_060ccbac8df55c0d7984f8420b52f8c4_21_llvm_17829313658992763309:
	.ascii	"Left button: go there, or do what is likely"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_20_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_20_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_20_llvm_17829313658992763309, 15
g_anon_060ccbac8df55c0d7984f8420b52f8c4_20_llvm_17829313658992763309:
	.ascii	"Yes, begin anew"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_19_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_19_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_19_llvm_17829313658992763309, 9
g_anon_060ccbac8df55c0d7984f8420b52f8c4_19_llvm_17829313658992763309:
	.ascii	"No, go on"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_18_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_18_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_18_llvm_17829313658992763309, 39
g_anon_060ccbac8df55c0d7984f8420b52f8c4_18_llvm_17829313658992763309:
	.ascii	"Begin anew? What was not saved is lost."
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_17_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_17_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_17_llvm_17829313658992763309, 8
g_anon_060ccbac8df55c0d7984f8420b52f8c4_17_llvm_17829313658992763309:
	.ascii	"Sound on"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_16_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_16_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_16_llvm_17829313658992763309, 9
g_anon_060ccbac8df55c0d7984f8420b52f8c4_16_llvm_17829313658992763309:
	.ascii	"Sound off"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_15_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_15_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_15_llvm_17829313658992763309, 4
g_anon_060ccbac8df55c0d7984f8420b52f8c4_15_llvm_17829313658992763309:
	.ascii	"Load"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_14_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_14_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_14_llvm_17829313658992763309, 4
g_anon_060ccbac8df55c0d7984f8420b52f8c4_14_llvm_17829313658992763309:
	.ascii	"Save"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_13_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_13_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_13_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_13_llvm_17829313658992763309:
	.ascii	"Back to the game"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_12_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_12_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_12_llvm_17829313658992763309, 15
g_anon_060ccbac8df55c0d7984f8420b52f8c4_12_llvm_17829313658992763309:
	.ascii	"About this game"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309, 11
g_anon_060ccbac8df55c0d7984f8420b52f8c4_11_llvm_17829313658992763309:
	.ascii	"How to play"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_10_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_10_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_10_llvm_17829313658992763309, 10
g_anon_060ccbac8df55c0d7984f8420b52f8c4_10_llvm_17829313658992763309:
	.ascii	"Begin anew"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_9_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_9_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_9_llvm_17829313658992763309, 20
g_anon_060ccbac8df55c0d7984f8420b52f8c4_9_llvm_17829313658992763309:
	.ascii	"Go on where you were"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_8_llvm_17829313658992763309,"a"
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_8_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_8_llvm_17829313658992763309, 5
g_anon_060ccbac8df55c0d7984f8420b52f8c4_8_llvm_17829313658992763309:
	.ascii	"Begin"
	.section	.rodata.g_anon_060ccbac8df55c0d7984f8420b52f8c4_7_llvm_17829313658992763309,"a"
	.align	2
	.type	g_anon_060ccbac8df55c0d7984f8420b52f8c4_7_llvm_17829313658992763309, @object
	.size	g_anon_060ccbac8df55c0d7984f8420b52f8c4_7_llvm_17829313658992763309, 16
g_anon_060ccbac8df55c0d7984f8420b52f8c4_7_llvm_17829313658992763309:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\0019"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_15,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_15, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_15, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_15:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"3"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_12_llvm_7888348155677097914,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_12_llvm_7888348155677097914, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_12_llvm_7888348155677097914, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_12_llvm_7888348155677097914:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\266"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_10,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_10, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_10, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_10:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"q"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_9_llvm_7888348155677097914,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_9_llvm_7888348155677097914, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_9_llvm_7888348155677097914, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_9_llvm_7888348155677097914:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\203"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_8_llvm_7888348155677097914,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_8_llvm_7888348155677097914, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_8_llvm_7888348155677097914, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_8_llvm_7888348155677097914:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\221"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_7,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_7, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_7, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_7:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"\315"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_6,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_6, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_6, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_6:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"N"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_5_llvm_7888348155677097914,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_5_llvm_7888348155677097914, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_5_llvm_7888348155677097914, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_5_llvm_7888348155677097914:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"`"
	.zero	3
	.section	.rodata.g_anon_ad8672506e606b5dbb3ac90e360a56fb_4_llvm_7888348155677097914,"a"
	.align	2
	.type	g_anon_ad8672506e606b5dbb3ac90e360a56fb_4_llvm_7888348155677097914, @object
	.size	g_anon_ad8672506e606b5dbb3ac90e360a56fb_4_llvm_7888348155677097914, 16
g_anon_ad8672506e606b5dbb3ac90e360a56fb_4_llvm_7888348155677097914:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.zero	2
	.string	"R"
	.zero	3
	.section	.rodata.g__RNvNtCs6XXWrYARBkb_10amiga_game5check5RIGHT,"a"
	.align	2
	.type	g__RNvNtCs6XXWrYARBkb_10amiga_game5check5RIGHT, @object
	.size	g__RNvNtCs6XXWrYARBkb_10amiga_game5check5RIGHT, 784
g__RNvNtCs6XXWrYARBkb_10amiga_game5check5RIGHT:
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
	.section	.rodata.g__RNvNtCs6XXWrYARBkb_10amiga_game5check5ASKED,"a"
	.align	2
	.type	g__RNvNtCs6XXWrYARBkb_10amiga_game5check5ASKED, @object
	.size	g__RNvNtCs6XXWrYARBkb_10amiga_game5check5ASKED, 56
g__RNvNtCs6XXWrYARBkb_10amiga_game5check5ASKED:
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
	.section	.data.g__RNvNtCs6XXWrYARBkb_10amiga_game4play4GAME,"aw"
	.align	4
	.type	g__RNvNtCs6XXWrYARBkb_10amiga_game4play4GAME, @object
	.size	g__RNvNtCs6XXWrYARBkb_10amiga_game4play4GAME, 2344
g__RNvNtCs6XXWrYARBkb_10amiga_game4play4GAME:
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
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_51,"a"
	.align	2
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_51, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_51, 32
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_51:
	.long	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_47
	.zero	3
	.ascii	"\036"
	.long	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_48
	.zero	3
	.ascii	"\026"
	.long	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_49
	.zero	3
	.ascii	"!"
	.long	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_50
	.zero	3
	.ascii	"\027"
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_50,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_50, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_50, 23
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_50:
	.ascii	"the disk does not work."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_49,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_49, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_49, 33
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_49:
	.ascii	"this is not the disk of the game."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_48,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_48, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_48, 22
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_48:
	.ascii	"the disk is protected."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_47,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_47, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_47, 30
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_47:
	.ascii	"there is no disk in the drive."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_39,"a"
	.align	2
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_39, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_39, 16
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_39:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\001?"
	.zero	3
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_37,"a"
	.align	2
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_37, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_37, 16
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_37:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002="
	.zero	3
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_36,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_36, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_36, 7
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_36:
	.ascii	"The End"
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_35,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_35, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_35, 22
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_35:
	.ascii	", fault of the story: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_34,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_34, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_34, 12
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_34:
	.ascii	"Wrong sums: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_33,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_33, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_33, 14
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_33:
	.ascii	". Stack left: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_32,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_32, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_32, 4
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_32:
	.ascii	" of "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_31,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_31, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_31, 17
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_31:
	.ascii	"Parts in memory: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_30,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_30, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_30, 12
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_30:
	.ascii	", to start: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_29,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_29, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_29, 25
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_29:
	.ascii	"Ticks to load this room: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_28,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_28, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_28, 38
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_28:
	.ascii	"Pictures a second while walking here: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_27,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_27, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_27, 14
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_27:
	.ascii	"Other memory: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_26,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_26, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_26, 9
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_26:
	.ascii	" free of "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25, 13
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_25:
	.ascii	"Chip memory: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_24,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_24, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_24, 5
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_24:
	.ascii	"Go to"
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_22,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_22, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_22, 19
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_22:
	.ascii	"Esc skips the scene"
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_21,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_21, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_21, 18
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_21:
	.ascii	"Choose a language."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_20,"a"
	.align	2
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_20, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_20, 16
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_20:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\b"
	.zero	3
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_19,"a"
	.align	2
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_19, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_19, 16
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_19:
	.long	g_anon_f94a29ae57392a822d4c696a3e252c76_1_llvm_4764481884319013030
	.zero	3
	.string	"\n"
	.string	""
	.string	"\002\032"
	.zero	3
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_17,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_17, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_17, 35
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_17:
	.ascii	"One moment. The disk is being read."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_16,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_16, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_16, 46
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_16:
	.ascii	"The disk can not be read. Another try follows."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_15,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_15, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_15, 16
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_15:
	.ascii	" into the drive."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_14,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_14, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_14, 12
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_14:
	.ascii	"Insert disk "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_11,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_11, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_11, 18
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_11:
	.ascii	"the story is over."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10, 11
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_10:
	.ascii	"Not saved: "
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_9,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_9, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_9, 6
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_9:
	.ascii	"Saved."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_8,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_8, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_8, 7
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_8:
	.ascii	"Loaded."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_6,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_6, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_6, 23
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_6:
	.ascii	"there is no saved game."
	.section	.rodata.g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_5,"a"
	.type	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_5, @object
	.size	g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_5, 12
g_anon_0c4e8b9cc143d67ef76dc74a37f5ca3c_5:
	.ascii	"Not loaded: "
	.section	.bss.g__RNvNtCs6XXWrYARBkb_10amiga_game4play4ROWS,"aw",@nobits
	.align	2
	.type	g__RNvNtCs6XXWrYARBkb_10amiga_game4play4ROWS, @object
	.size	g__RNvNtCs6XXWrYARBkb_10amiga_game4play4ROWS, 2252
g__RNvNtCs6XXWrYARBkb_10amiga_game4play4ROWS:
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
