; Interrupts at some lines of the picture, in the order of `l_line`: figures whose upper half ends get their lower half, a sprite gets
; another colour on the way down, at PANEL the picture ends and a panel begins, below it everything for the next picture is set.
; The main program hands over a whole picture at once in `nx` and waits until `nx_ready` is 0 again. lines.c works out when each of the
; interrupts comes, by how long they take here: whoever changes this has to look there.
;
; Two figures of six sprites (1 to 6); 0 and 7 are a pointer. Before it say
; LEAD           an interrupt comes so many lines before its event: 5; with sprites on them, the way there takes nearly four
; SCREEN         the first two colours of the picture; the numbers of the sprites lie at its end
; SCROLLS        1: rooms may scroll (scroll/scroll.s); 0: none does
; PANEL          the line where a panel of single dots begins, or 0
; INPUT          1: `input` (input/pointer.s) is called in each picture, and the pointer is shown
; SOUND          1: `sound_frame` (sound/sound.s) is called 50 times a second

NUMBERS = SCREEN+$3f8
MULTI = $18             ; dots of four colours, 40 columns
SINGLE = $08
.if SCROLLS
NUMBERS_B = $8ff8
.endif

come:
	cld
	lda #1
	sta $d019
	ldx event
	ldy l_what,x
; X: the event, Y: what it is
again:
.if PANEL
	cpy #6
	beq .Levents_panel
.endif
	cpy #8
	bne near
	jmp end                 ; its line is the first that will do, and it takes many
.if PANEL
.Levents_panel:
	lda l_line,x
	sta line
1:	lda $d012
	cmp line
	bcc 1b
	jmp panel
.endif

; Another colour: on this line, or on the next one if the chip takes this one for itself.
colour:
	lda l_line,x
1:	cmp $d012
	beq 2f
	bcs 1b
2:	ldy l_reg,x
	lda l_col,x
	sta $d000,y
coloured:                       ; tests look at the clock here
; X: the event that is done
next:
	inx
	ldy l_what,x
	bmi near
	stx event
	lda l_line,x
	sec
	sbc #LEAD
	sbc $d012               ; there is time to leave, or not
	bcc again
	cmp #2
	bcc again
	lda l_line,x
	sbc #LEAD
	sta $d012
	jmp leave
; The shortest way: lines.c counts on it.
near:
	tya
	asl
	cmp #20
	beq colour
	; the sprites are seen once more from here on: their upper halves have begun, so their place may change before those end
	cmp #4
	beq 2f
	bcs 4f
	lda l_line,x
	sta line
	sta $d003
	sta $d005
	sta $d007
1:	lda $d012
	cmp line
	bcc 1b
	jmp first
2:	lda l_line,x
	sta line
	sta $d009
	sta $d00b
	sta $d00d
3:	lda $d012
	cmp line
	bcc 3b
	jmp second
	; Six pictures in one line are only just possible: the shortest way to wait, with two of them at hand.
4:	lda l_line,x
	sta $d003
	sta $d005
	sta $d007
	sta $d009
	sta $d00b
	sta $d00d
	stx line
	tax
	dex
	lda p1a+1
	ldy p1b+1
5:	cpx $d012
	bcs 5b
p3a:	sta NUMBERS+1
p3b:	sty NUMBERS+2
p3c:	lda #0
	sta NUMBERS+3
p3d:	lda #0
	sta NUMBERS+4
p3e:	lda #0
	sta NUMBERS+5
p3f:	lda #0
	sta NUMBERS+6
e3b:	lda #0
	sta $d03f
e3e:	lda #0
	sta $d03f
c3a:	lda #0
	sta $d028
c3c:	lda #0
	sta $d02a
c3d:	lda #0
	sta $d02b
c3f:	lda #0
	sta $d02d
c3b:	lda #0
	sta $d029
c3e:	lda #0
	sta $d02c
	ldx line
	jmp next

; The colours can only follow when the last line of the upper half is drawn, and are there in the second line of the lower one. The middle
; sprite of somebody may need its new one already in the first (long hair): then `e1b` and the like write it before (see `early`).
first:
p1a:	lda #0
	sta NUMBERS+1
p1b:	lda #0
	sta NUMBERS+2
p1c:	lda #0
	sta NUMBERS+3
e1b:	lda #0
	sta $d03f
	jsr wait
c1a:	lda #0
	sta $d028
c1b:	lda #0
	sta $d029
c1c:	lda #0
	sta $d02a
	jmp next
second:
p2a:	lda #0
	sta NUMBERS+4
p2b:	lda #0
	sta NUMBERS+5
p2c:	lda #0
	sta NUMBERS+6
e2b:	lda #0
	sta $d03f
	jsr wait
c2a:	lda #0
	sta $d02b
c2b:	lda #0
	sta $d02c
c2c:	lda #0
	sta $d02d
	jmp next
wait:	rts                     ; 12 with the way here

.if PANEL
panel:
	; behind the last dot of the line, before the chip reads the next row: 57 to 66 steps after the line began
	lda #SINGLE             ; dots of two colours
	ldx #$3f-SCREEN/$4000   ; and the panel is on the first screen
	ldy #7
1:	dey
	bne 1b
	nop
	bit line
	sta $d016
	stx $dd00
	ldx event
.if SCROLLS
	lda wide
	beq 2f
	inc event
	lda l_line+1,x
	sec
	sbc #LEAD
	sta $d012
	jmp w_step
2:
.endif
	jmp next
.endif

; ---------- below the panel: the next picture ----------
end:
.if SCROLLS
	lda wide
	beq 2f
	lda nx_ready            ; `step` has to see it first
	cmp #2
	bcs 1f
	jmp .Levents_old
2:
.endif
	lda #MULTI
	sta $d016
	lda #$3f-SCREEN/$4000
	sta $dd00
	lda nx_ready
	bne 1f
	jmp .Levents_old
1:
	ldx #255
1:	inx
	lda n_line,x
	sta l_line,x
	lda n_reg,x
	sta l_reg,x
	lda n_col,x
	sta l_col,x
	lda n_what,x
	sta l_what,x
	cmp #8                  ; the end is the last one
	bne 1b
	lda n_ground
	sta $d021
	lda n_same
	sta $d026
.if SCROLLS
	lda wide
	bne .Levents_scrolls
.endif
	lda n_xh
	sta high
	; where they are
	lda n_x
	sta $d002
	lda n_x+1
	sta $d004
	lda n_x+2
	sta $d006
	lda n_x+3
	sta $d008
	lda n_x+4
	sta $d00a
	lda n_x+5
	sta $d00c
.Levents_scrolls:
	lda n_on
	sta keep_on
	lda n_y
	sta keep_y
	lda n_y+1
	sta keep_y+1
	ldx #5
2:	lda n_p1,x
	sta keep_p,x
	lda n_c1,x
	sta keep_c,x
	dex
	bpl 2b
	; the lower halves go into the program itself: there is no time to look them up
	ldx #5
2:	lda n_p2,x
	sta keep_p2,x
	dex
	bpl 2b
	lda #0
	jsr lower
	lda n_c2
	sta c1a+1
	sta c3a+1
	lda n_c2+1
	sta c1b+1
	sta c3b+1
	sta e1b+1
	sta e3b+1
	ldy #$29
	jsr early
	sty e1b+3
	sty e3b+3
	lda n_c2+2
	sta c1c+1
	sta c3c+1
	lda n_c2+3
	sta c2a+1
	sta c3d+1
	lda n_c2+4
	sta c2b+1
	sta c3e+1
	sta e2b+1
	sta e3e+1
	ldy #$2c
	jsr early
	sty e2b+3
	sty e3e+3
	lda n_c2+5
	sta c2c+1
	sta c3f+1
	lda #0
	sta nx_ready
.Levents_old:
	; the upper halves, in every picture anew
	ldx #5
3:	lda keep_p,x
	sta NUMBERS+1,x
	lda keep_c,x
	sta $d028,x
	dex
	bpl 3b
.if SCROLLS
	lda wide
	beq 2f
	ldx #5                  ; on both screens
3:	lda keep_p,x
	clc
	adc #223
	sta NUMBERS_B+1,x
	dex
	bpl 3b
	jsr w_regs
2:
.endif
	lda keep_y
	sta $d003
	sta $d005
	sta $d007
	lda keep_y+1
	sta $d009
	sta $d00b
	sta $d00d

.if INPUT
	jsr input
	; the pointer
	lda mouse_x             ; its tip is the dot at 1, 1
	clc
	adc #23
	sta $d000
	sta $d00e
	lda mouse_x+1
	adc #0
	beq 4f
	lda #$81
4:	ora high
	sta $d010
	lda mouse_y
	clc
	adc #49
	sta $d001
	sta $d00f
	lda light_pointer
	sta $d027
	lda keep_on
	ldx show_pointer
	beq 5f
	ora #$81
5:	sta $d015
.else
	lda high
	sta $d010
	lda keep_on
	sta $d015
.endif

	; 50 ticks a second; the sounds are written for as many
	lda is_pal
	bne 6f
	dec sixth
	bpl 6f
	lda #5
	sta sixth
	bne 7f
6:	inc ticks
	bne 8f
	inc ticks+1
8:
.if SOUND
	jsr sound_frame
.endif
7:

	lda #0
	sta event
	lda l_line
	sec
	sbc #LEAD
	sta $d012
	jmp leave
keep_on: .fill 1
keep_y:	.fill 2
keep_p:	.fill 6
keep_c:	.fill 6
keep_p2: .fill 6
; The lower halves for the screen A: 0, or 1 for the second one, where the sprites have other numbers.
; Y: the register for a colour in A, or one that is none if it has time.
early:	asl
	bcs 1f
	ldy #$3f
1:	rts
lower:
	tax
	lda high_pointers,x
	cmp p1a+4
	beq 1f
	sta p1a+4
	sta p1b+4
	sta p1c+4
	sta p2a+4
	sta p2b+4
	sta p2c+4
	sta p3a+2
	sta p3b+2
	sta p3c+4
	sta p3d+4
	sta p3e+4
	sta p3f+4
1:	lda more_pointers,x
	sta .Levents_more+1
	ldy #5
	ldx #25
2:	lda keep_p2,y
	clc
.Levents_more:	adc #0
	cpy #3
	bcc 3f
	sta p2a+1-15,x
	sta p3d+1-15,x
	bcs 4f
3:	sta p1a+1,x
	cpy #2
	bne 4f
	sta p3c+1
4:	dex
	dex
	dex
	dex
	dex
	dey
	bpl 2b
	rts
high_pointers: .byte >NUMBERS
.if SCROLLS
	.byte >NUMBERS_B
.endif
more_pointers: .byte 0, 223
