; A mouse (1351) in port 1, a joystick in port 2 and the keys, for llvm-mos; ca65 has input.s beside this. `input` is called once in every
; picture of the screen, from the interrupt. It moves a pointer within 320 x 200 dots, and puts what was pressed into a ring of eight:
; the main program takes from `pr_out` on and stops at `pr_in`. A press is 1 (left button, or a short press of the joystick's), 2 (right
; button, or a long one) or 2 more than the number of a key (8 * line + place, 1 more). memory.s says what it remembers.
; Before it say SCROLLS: 1 to keep with every press where the room was seen from (`r_left` of scroll/scroll.s, into `pr_left`), else 0.
; A test may say other addresses than these, and write there what a mouse and a stick would.

.ifndef POT_X
POT_X = $d419
POT_Y = $d41a
STICK = $dc00           ; read: port 2
BUTTONS = $dc01         ; read: port 1, where the mouse has its buttons
.endif

input:
	; the mouse counts its way in steps of a half, modulo 64
	lda POT_X
	ldy pot_x
	jsr moved
	sty pot_x
	tay
	beq 1f
	jsr go_x
1:	lda POT_Y
	ldy pot_y
	jsr moved
	sty pot_y
	eor #$ff
	clc
	adc #1
	beq 2f
	jsr go_y
2:
	; buttons: with no key's line pulled, port 1 shows the mouse alone
	lda #$ff
	sta $dc02
	sta $dc00
	lda BUTTONS
	cmp BUTTONS
	bne 2b
	eor #$ff
	and #$11
	tay
	eor buttons
	sty buttons
	sta keep
	tya
	and keep
	sta keep
	and #$10
	beq 3f
	lda #1
	jsr press
3:	lda keep
	and #$01
	beq 4f
	lda #2
	jsr press
4:
	; joystick
	lda #0
	sta $dc02
	lda STICK
	eor #$ff
	and #$1f
	sta stick
	and #$0f
	bne 5f
	sta push
	beq .Linput_fire
5:	inc push
	lda push
	cmp #40
	bcc 6f
	lda #40
	sta push
6:	lsr                     ; 1 to 6 dots
	lsr
	lsr
	clc
	adc #1
	sta keep
	lda stick
	lsr
	bcc 7f
	pha
	lda #0
	sec
	sbc keep
	jsr go_y
	pla
7:	lsr
	bcc 8f
	pha
	lda keep
	jsr go_y
	pla
8:	lsr
	bcc 9f
	pha
	lda #0
	sec
	sbc keep
	jsr go_x
	pla
9:	lsr
	bcc .Linput_fire
	lda keep
	jsr go_x
.Linput_fire:
	; a short press is the left button, a long one the right
	lda stick
	and #$10
	beq 1f
	lda fire
	cmp #26
	bcs .Linput_keys
	inc fire
	lda fire
	cmp #25
	bne .Linput_keys
	lda #2
	jsr press
	jmp .Linput_keys
1:	ldx fire
	beq .Linput_keys
	sta fire
	cpx #25
	bcs .Linput_keys
	lda #1
	jsr press
.Linput_keys:
	; keys, unless a stick or button disturbs them
	lda stick
	ora buttons
	bne .Linput_done
	lda #$ff
	sta $dc02
	ldy #0                  ; number of a key: 8 * line + place, 1 more
	lda #$fe
	sta keep
.Linput_line:
	lda keep
	sta $dc00
	lda $dc01
	cmp #$ff
	bne .Linput_found
	tya
	clc
	adc #8
	tay
	sec
	rol keep
	bcs .Linput_line
	ldy #0
	beq .Linput_key
.Linput_found:
	iny
	lsr
	bcs .Linput_found
	cpy #16                 ; shift, by itself
	beq .Linput_none
	cpy #53
	bne .Linput_key
.Linput_none:
	ldy #0
.Linput_key:
	cpy held_key
	beq .Linput_done
	sty held_key
	tya
	beq .Linput_done
	clc
	adc #2
	jsr press
.Linput_done:
	; the next look at the mouse is prepared: it needs its time
	lda #$c0
	sta $dc02
	lda #$40
	sta $dc00
	rts

; A: new, Y: old. A: how far, Y: what is old next time.
moved:
	sty high_old
	sta high_new
	sec
	sbc high_old
	and #$7f
	cmp #$40
	bcs 1f
	lsr
	beq 2f
	ldy high_new
	rts
1:	ora #$c0
	cmp #$ff
	beq 2f
	sec
	ror
	ldy high_new
	rts
2:	lda #0
	ldy high_old
	rts
; Moves the pointer by A.
go_x:
	ldx #0
	tay
	bpl 1f
	dex
1:	stx high_new
	clc
	adc mouse_x
	tay
	lda mouse_x+1
	adc high_new
	bmi .Linput_left
	beq 2f
	cpy #64
	bcc 2f
	ldy #63
	lda #1
2:	sty mouse_x
	sta mouse_x+1
	rts
.Linput_left:
	ldy #0
	tya
	beq 2b
go_y:
	tay
	bmi 1f
	clc
	adc mouse_y
	cmp #200
	bcc 2f
	lda #199
2:	sta mouse_y
	rts
1:	clc
	adc mouse_y
	bcs 2b
	lda #0
	beq 2b
; Something was pressed: 1 left, 2 right button, above that keys.
press:
	pha
	lda pr_in
	tay
	clc
	adc #1
	and #7
	cmp pr_out
	beq 1f                  ; no room for more
	sta pr_in
	pla
	sta pr_kind,y
	lda mouse_x
	sta pr_x,y
	lda mouse_x+1
	sta pr_xh,y
	lda mouse_y
	sta pr_y,y
.if SCROLLS
	lda r_left
	sta pr_left,y
.endif
	rts
1:	pla
	rts
