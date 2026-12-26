; A room that scrolls (kits/adventure/docs/C64.md, "Rooms that scroll", says more). Where people and the view are is reckoned here in every picture of the screen,
; whatever the main program does meanwhile: that hands over where somebody is, how fast and how far (`nx`).
;
; Two screens lie in memory, one for even and one for odd columns of the room: A with dots at $E000 and colours at $CC00, B at $A000 and
; $8C00. One is seen; the other gets the next column, piece by piece, by programs that src/lib.rs beside this wrote into the cartridge.
; The colour RAM exists once, so it changes when the other screen comes, below the room's last line.
;
; `step` is called at the panel's first line and must be done at its last one; what is left of the time goes to `build`, then to the main
; program. Both let interrupts in, and `step` may come while `build` works.

.globl wide, w_hold, w_left, w_col, w_phase, w_last, w_most, w_stale, w_dir, b_col, b_job
.globl p_cell, p_col, p_high, p_wide, r_left, RECORDS, P_DOTS, P_TWO, P_THIRD, w_step, w_regs, cart_run, wide_dots

DONE = 9                ; jobs: seven parts of the dots, what lies over them with the colours, what changes
JOBS = 3                ; of the other screen's in one picture
TO_B = 223              ; a sprite's number in B is so much higher: they lie at $B7C0
SLOW = 24               ; a wrong place is mended by so many 64ths of a dot
JUMP = 8                ; from so many dots on at once

.section .bss.scroll,"aw",@nobits
wide:	.fill 1         ; the room scrolls
w_hold:	.fill 1         ; the main program draws: nothing here changes the screens
w_left:	.fill 1
w_col:	.fill 1         ; the first column that is seen, from w_left + 7
w_phase: .fill 1        ; place of the far layer
w_last:	.fill 1         ; column, and left edge
w_most:	.fill 1
w_stale: .fill 1        ; bit 0: on A what changes is not as it should be, bit 1: on B
w_dir:	.fill 1         ; 1: it went to the left lately
b_col:	.fill 1         ; the column on the other screen, or that comes there
b_job:	.fill 1         ; what has to be done next for it
b_way:	.fill 1
p_cell:	.fill 2         ; the rectangle in which things change
p_col:	.fill 1
p_high:	.fill 1
p_wide:	.fill 1
; people: the hero, then the other one; in 64ths of a dot
g_x:	.fill 4         ; where the rules have them
g_end:	.fill 4
g_v:	.fill 4
s_x:	.fill 4         ; where they are seen
g_dx:	.fill 2
g_apart: .fill 6
g_time:	.fill 2         ; the main program must say something new before that
g_near:	.fill 1
g_look:	.fill 1         ; 1: the view goes to
g_to:	.fill 1
new_left: .fill 1
t_x:	.fill 6
t_xh:	.fill 1
; for the chip
r_x:	.fill 6
r_xh:	.fill 1
r_16:	.fill 1
r_dd:	.fill 1
r_left:	.fill 1
step_busy: .fill 1
build_busy: .fill 1

; Colours of the rectangle: both programs read them.
.section .spare.patch,"aw",@nobits
P_TWO:	.fill 96
P_THIRD: .fill 96

.section .zp.scroll,"aw",@nobits
a1:	.fill 2
a2:	.fill 2
a_n:	.fill 1
a_k:	.fill 1
b1:	.fill 2
b2:	.fill 2
b_n:	.fill 1
b_k:	.fill 1
b_rec:	.fill 2
b_left:	.fill 1
b_high:	.fill 1
w_rec:	.fill 2
t1:	.fill 2

; ---------- in memory that is always there ----------
; A program from the cartridge; one copy for each of who calls, as one may come while the other works.
.macro runner name
\name:
	lda bank_now
	pha
\name\()_bank:
	lda #0
	sta bank_now
	sta $de00
	lda #$37
	sta $01
\name\()_to:
	jsr $ffff
	lda #$35
	sta $01
	pla
	sta bank_now
	sta $de00
	rts
.endm
.section .text.runners,"ax",@progbits
runner run_a
runner run_b
; void cart_run(u8 bank, u16 at): the same for the main program.
cart_run:
	stx 2f+1
	ldx __rc2
	stx 2f+2
	ldy bank_now
	sty 3f+1
	sta bank_now
	sta $de00
2:	jsr $ffff
3:	lda #0
	sta bank_now
	sta $de00
	rts
; void wide_dots(void): the dots of what changes onto the screen that is seen. Only while w_hold is set.
wide_dots:
	lda b_col               ; as for the other screen: `step` goes on having people move, and that needs its numbers
	pha
	lda w_col
	sta b_col
	lda #$35
	sta $01
	jsr dots_other
	lda #$37
	sta $01
	pla
	sta b_col
	rts

; ---------- behind the window ----------
.section .behind.bss,"aw",@progbits
RECORDS: .fill 21*64    ; what src/lib.rs has written for each column
P_DOTS:	.fill 96*8

; The rectangle's part that is seen from column A onto a screen: 1 and 2 are pointers, n the number of cells in a row.
; Leaves with carry set if nothing of it is seen, else X has the cells left of the screen and Y the first one's place.
.macro edges col, n, k
	lda \col
	sec
	sbc p_col
	bcs 1f                  ; the rectangle begins left of the screen
	eor #$ff                ; first cell on the screen
	adc #1
	cmp #40
	bcs 9f
	tay
	lda #0
	beq 2f
1:	ldy #0
2:	tax                     ; X: cells left of the screen, Y: the first one's place
	sec
	lda p_wide
	stx \n
	sbc \n
	beq 8f
	bcc 8f
	sta \n
	tya
	clc
	adc \n
	cmp #41
	bcc 3f
	sbc #40                 ; so many are right of it
	eor #$ff
	sec
	adc \n
	sta \n
3:	lda p_high
	sta \k
	clc
	bcc 9f
8:	sec
9:
.endm
; to = cell * 8 + high byte, for a cell p_cell + Y
.macro place_dots to, high
	tya
	clc
	adc p_cell
	sta \to
	lda p_cell+1
	adc #0
	asl \to
	rol
	asl \to
	rol
	asl \to
	rol
	ora \high
	sta \to+1
.endm
; from = P_DOTS + X * 8
.macro from_dots from
	txa
	asl
	asl
	asl
	clc
	adc #<P_DOTS
	sta \from
	lda #>P_DOTS
	adc #0
	sta \from+1
.endm
.macro copy_dots from, to, n, k
4:	lda \n
	asl
	asl
	asl
	tay
	dey
5:
.rept 8
	lda (\from),y
	sta (\to),y
	dey
.endr
	cpy #$ff
	bne 5b
	lda p_wide
	asl
	asl
	asl                     ; 32 cells are a whole page
	bcc 6f
	inc \from+1
	clc
6:	adc \from
	sta \from
	bcc 7f
	inc \from+1
7:	lda \to
	clc
	adc #$40
	sta \to
	lda \to+1
	adc #1
	sta \to+1
	dec \k
	bne 4b
.endm
; to = p_cell + Y + high byte
.macro place_cells to, high
	tya
	clc
	adc p_cell
	sta \to
	lda p_cell+1
	adc \high
	sta \to+1
.endm
; X: number of the first cell
.macro copy_cells table, to, n, k
4:	ldy #0
	stx .Lat\@+1
5:	lda \table,x
	sta (\to),y
	inx
	iny
	cpy \n
	bne 5b
	lda \to
	clc
	adc #40
	sta \to
	bcc 6f
	inc \to+1
6:
.Lat\@:	lda #0
	clc
	adc p_wide
	tax
	dec \k
	bne 4b
.endm

.section .behind.text,"awx",@progbits
high_dots: .byte $e0, $a0
high_two: .byte $cc, $8c
bits:	.byte 1, 2

dots_seen:
	edges w_col, a_n, a_k
	bcc 1f
	rts
1:	stx t1
	lda w_col
	and #1
	tax
	lda high_dots,x
	sta t1+1
	ldx t1
	place_dots a2, t1+1
	from_dots a1
	copy_dots a1, a2, a_n, a_k
	rts
two_seen:
	edges w_col, a_n, a_k
	bcc 1f
	rts
1:	stx t1
	lda w_col
	and #1
	tax
	lda high_two,x
	sta t1+1
	ldx t1
	place_cells a2, t1+1
	copy_cells P_TWO, a2, a_n, a_k
	rts
third_seen:
	edges w_col, a_n, a_k
	bcc 1f
	rts
1:	place_cells a2, #$d8
	copy_cells P_THIRD, a2, a_n, a_k
	rts
; the same for the other screen, by `build`
other:
	jsr dots_other
	jmp two_other
dots_other:
	edges b_col, b_n, b_k
	bcc 1f
	rts
1:	stx b_left
	lda b_col
	and #1
	tax
	lda high_dots,x
	sta b_high
	ldx b_left
	place_dots b2, b_high
	from_dots b1
	copy_dots b1, b2, b_n, b_k
	rts
two_other:
	edges b_col, b_n, b_k
	bcc 1f
	rts
1:	stx b_left
	lda b_col
	and #1
	tax
	lda high_two,x
	sta b_high
	ldx b_left
	place_cells b2, b_high
	copy_cells P_TWO, b2, b_n, b_k
	rts

; From the panel's interrupt, with the next one's line set.
w_step:
	lda step_busy
	bne .Lscroll_leave
	inc step_busy
	cli
	jsr step
	sei
	dec step_busy
	lda build_busy
	bne .Lscroll_leave
	inc build_busy
	cli
	jsr build
	sei
	dec build_busy
.Lscroll_leave:
	jmp leave

step:
	lda nx_ready
	cmp #1
	bne .Lscroll_taken
	lda n_move
	beq 3f
	ldx #11
1:	lda n_gx,x
	sta g_x,x
	dex
	bpl 1b
	lda n_dx
	sta g_dx
	lda n_dx+1
	sta g_dx+1
	ldx #5
5:	lda n_apart,x
	sta g_apart,x
	dex
	bpl 5b
	lda n_near
	sta g_near
	lda n_look
	sta g_look
	lda n_to
	sta g_to
	lda #14
	sta g_time
	sta g_time+1
	lda n_snap
	beq 3f
	ldx #3
4:	lda g_x,x
	sta s_x,x
	dex
	bpl 4b
3:	lda #2
	sta nx_ready
.Lscroll_taken:
	ldx #0
	ldy #0
	jsr move
	ldx #2
	ldy #1
	jsr move

	lda w_hold
	ora sound_hold
	beq 1f
	jmp .Lscroll_sprites
1:	jsr camera
	; what changes has changed
	lda w_col
	and #1
	tax
	lda bits,x
	and w_stale
	beq .Lscroll_sprites
	eor w_stale
	sta w_stale
	jsr dots_seen
	jsr two_seen
	jsr third_seen

.Lscroll_sprites:
	lda #0
	sta t_xh
	; which of them comes first: that has the sprites 1 to 3
	lda g_near
	asl
	tax
	ldy #0
	jsr sprites
	lda g_near
	eor #1
	asl
	tax
	ldy #3
	jsr sprites

	; $d016: 40 columns only at both ends of the room, where nothing moves
	lda w_left
	clc
	adc #7
	and #7
	eor #7
	ora #$10
	ldx w_left
	beq 1f
	cpx w_most
	bne 2f
1:	ora #$08
2:	tay
	lda w_col
	lsr
	lda #$3c
	bcc 3f
	lda #$3d
3:	sei
	sta r_dd
	sty r_16
	lda w_left
	sta r_left
	ldx #6
4:	lda t_x,x
	sta r_x,x
	dex
	bpl 4b
	lda event               ; the last interrupt of the picture has been: this is late
	bne 5f
	jsr w_regs
5:	cli
	rts

; A, Y: dots of person X (high, low), from 64ths.
dot:
	lda s_x,x
	sta t1
	lda s_x+1,x
	asl t1
	rol
	php                     ; the sign
	asl t1
	rol
	tay
	lda #0
	rol
	plp
	bcc 1f
	lda #$ff                ; less than 0: more than -256 anyway
1:	rts

; The three sprites Y on of person X.
sprites:
	stx t1+1
	sty a_k
	jsr dot
	sta a1+1
	tya
	sec
	sbc w_left
	sta a1
	bcs 1f
	dec a1+1
1:	lda t1+1
	lsr
	tax
	lda g_dx,x
	; with the 24 dots left of the screen, less than 128 both ways
	clc
	adc #24
	bvs 2f
	bpl 2f
	dec a1+1
2:	clc
	adc a1
	sta a1
	bcc 3f
	inc a1+1
3:	txa                     ; three for each
	beq 8f
	ldx #3
8:	lda #3
	sta a_n
4:	clc
	lda a1
	adc g_apart,x
	tay
	lda a1+1
	adc #0
	beq 5f
	cmp #1
	bne 6f
	cpy #88                 ; right of the screen
	bcs 6f
	sty t1
	ldy a_k
	lda t_xh
	ora ninth,y
	sta t_xh
	lda t1
	bcc 9f
6:	ldy #0
5:	tya
	ldy a_k
9:	sta t_x,y
	inc a_k
	inx
	dec a_n
	bne 4b
	rts
ninth:	.byte 2, 4, 8, 16, 32, 64

; Where to look from: the hero stays within 8 dots of the middle, and it goes by at most 2 dots at once.
camera:
	lda g_look
	beq 1f
	lda g_to
	jmp .Lscroll_to
1:	ldx #0
	jsr dot
	sta t1+1
	tya
	sec
	sbc #160
	sta t1
	bcs 2f
	dec t1+1
2:	; t1: where the hero is in the middle
	sec
	sbc w_left
	tay
	lda t1+1
	sbc #0
	bmi 4f
	bne 3f
	cpy #9
	bcc .Lscroll_none
3:	lda t1                  ; too far right
	sec
	sbc #8
	sta t1
	bcs 6f
	dec t1+1
	jmp 6f
4:	cmp #$ff
	bne 5f
	cpy #256-8
	bcs .Lscroll_none
5:	lda t1
	clc
	adc #8
	sta t1
	bcc 6f
	inc t1+1
6:	lda t1+1
	bmi 7f
	bne 8f
	lda t1
	jmp .Lscroll_to
7:	lda #0
	beq .Lscroll_to
.Lscroll_none:	rts
8:	lda w_most
.Lscroll_to:	cmp w_most
	bcc 9f
	lda w_most
9:	; A: where to
	ldy #0
	sec
	sbc w_left
	beq .Lscroll_none
	bcc 1f
	cmp #2
	bcc 2f
	lda #2
	bne 2f
1:	iny
	cmp #256-2
	bcs 2f
	lda #256-2
2:	sty w_dir
	clc
	adc w_left
	sta new_left
	clc
	adc #7
	sta t1
	lsr
	lsr
	lsr
	cmp w_col
	bne .Lscroll_flip
	lda t1
	lsr
	lsr
	and #1
	cmp w_phase
	beq .Lscroll_same
	sta w_phase
	eor #1                  ; program 2 for place 1, 3 for place 0
	clc
	adc #2
	jsr program
.Lscroll_same:
	lda new_left
	sta w_left
	rts
.Lscroll_flip:
	; the next screen, if it is ready
	cmp b_col
	bne .Lscroll_none
	tay
	and #1
	tax
	lda bits,x
	and w_stale
	bne .Lscroll_none
	lda b_job
	cmp #DONE
	bne .Lscroll_none
	lda w_col
	sta b_col
	sty w_col
	lda t1
	lsr
	lsr
	and #1
	sta w_phase
	lda #5
	jsr program
	jsr third_seen
	jmp .Lscroll_same

; Runs program A of the column that is seen.
program:
	sta t1+1
	asl
	adc t1+1
	adc #33
	tay
	lda w_col
	jsr record
	sta w_rec
	stx w_rec+1
	lda (w_rec),y
	sta run_a_bank+1
	iny
	lda (w_rec),y
	sta run_a_to+1
	iny
	lda (w_rec),y
	sta run_a_to+2
	jmp run_a
; A, X: the address of column A's record.
record:
	pha
	lsr
	lsr
	clc
	adc #>RECORDS
	tax
	pla
	and #3
	lsr
	ror
	ror
	rts

; The other screen: some jobs of it.
build:
	lda #JOBS
	sta b_jobs
.Lscroll_next:
	lda w_hold
	ora sound_hold
	beq 2f
	rts
2:	sei
	; which column comes next, if it goes on that way
	lda w_col
	ldx w_dir
	bne 1f
	clc
	adc #1
	cmp w_last
	bcc 3f
	beq 3f
	sbc #2                  ; there is no more: the one before
	jmp 3f
1:	sec
	sbc #1
	bcs 3f
	lda #1
3:	ldx #0
	cmp b_col
	beq 5f
	bcs 4f
	inx                     ; from the column behind
4:	sta b_col
	stx b_way
	ldx #0
	stx b_job
5:	ldx b_job
	cpx #DONE
	bne 6f
	; ready, but what changes has changed
	and #1
	tax
	lda bits,x
	and w_stale
	bne 9f
	cli
	rts
9:	ldx #DONE-1             ; so that `step` does not take it now
	stx b_job
	bne .Lscroll_patch
6:	cli
	jsr record
	sta b_rec
	stx b_rec+1
	lda b_job
	cmp #7
	beq .Lscroll_over
	bcs .Lscroll_last
	asl
	ldx b_way
	beq 7f
	ora #16
7:	tay
	lda (b_rec),y
	sta run_b_to+1
	iny
	lda (b_rec),y
	beq 8f
	sta run_b_to+2
	ldy #32
	lda (b_rec),y
	sta run_b_bank+1
	jsr run_b
	inc b_job
	bne .Lscroll_count
8:	lda #7
	sta b_job
.Lscroll_over:
	ldy #33                 ; the far layer as it is when this column comes: from the left the first place, else the second
	lda b_col
	cmp w_col
	bcs 1f
	ldy #36
1:	jsr from_record
	ldy #45
	jsr from_record
	inc b_job
	bne .Lscroll_count
.Lscroll_last:
	lda b_col
	and #1
	tax
	lda bits,x
.Lscroll_patch:
	eor #$ff
	sei
	and w_stale
	sta w_stale
	cli
	jsr other
	lda #DONE
	sta b_job
.Lscroll_count:
	dec b_jobs
	beq 1f
	jmp .Lscroll_next
1:	rts
from_record:
	lda (b_rec),y
	sta run_b_bank+1
	iny
	lda (b_rec),y
	sta run_b_to+1
	iny
	lda (b_rec),y
	sta run_b_to+2
	jmp run_b
b_jobs:	.fill 1

; Tells the chip; without interrupts.
w_regs:
	lda r_16
	sta $d016
	lda r_dd
	sta $dd00
	lda r_x
	sta $d002
	lda r_x+1
	sta $d004
	lda r_x+2
	sta $d006
	lda r_x+3
	sta $d008
	lda r_x+4
	sta $d00a
	lda r_x+5
	sta $d00c
	lda r_xh
	sta high
	lda $d010
	and #$81
	ora high
	sta $d010
	lda r_dd
	and #1
	jmp lower

.section .hidden.scroll,"awx",@progbits
; Person X / 2 = Y.
move:
	lda g_time,y
	beq .Lscroll_stands
	sec
	sbc #1
	sta g_time,y
	lda g_v,x
	ora g_v+1,x
	beq .Lscroll_stands
	clc
	lda g_x,x
	adc g_v,x
	sta g_x,x
	lda g_x+1,x
	adc g_v+1,x
	sta g_x+1,x
	clc
	lda s_x,x
	adc g_v,x
	sta s_x,x
	lda s_x+1,x
	adc g_v+1,x
	sta s_x+1,x
	; beyond the end?
	sec
	lda g_x,x
	sbc g_end,x
	sta t1
	lda g_x+1,x
	sbc g_end+1,x
	tay
	ora t1
	beq .Lscroll_end
	tya
	eor g_v+1,x             ; still before it: the difference has the other sign
	bmi .Lscroll_stands
.Lscroll_end:	lda g_end,x
	sta g_x,x
	lda g_end+1,x
	sta g_x+1,x
	lda #0
	sta g_v,x
	sta g_v+1,x
.Lscroll_stands:
	sec
	lda g_x,x
	sbc s_x,x
	tay
	lda g_x+1,x
	sbc s_x+1,x
	bmi .Lscroll_less
	bne 1f
	cpy #SLOW
	bcc .Lscroll_there
1:	cmp #JUMP/4
	bcs .Lscroll_there
	lda #SLOW
	clc
	adc s_x,x
	sta s_x,x
	bcc 2f
	inc s_x+1,x
2:	rts
.Lscroll_less:
	cmp #$ff
	bne 1f
	cpy #256-SLOW
	bcs .Lscroll_there
1:	cmp #256-JUMP/4
	bcc .Lscroll_there
	lda s_x,x
	sec
	sbc #SLOW
	sta s_x,x
	bcs 2f
	dec s_x+1,x
2:	rts
.Lscroll_there:
	lda g_x,x
	sta s_x,x
	lda g_x+1,x
	sta s_x+1,x
	rts
