; Three voices of the SID. Five rows of orders are read, each at its own pace: 0 to 2 a tune (what is missed most comes first), 3 and 4 a
; sound, which takes the voices 3 and 2 from the tune while it lasts. The orders come straight from the cartridge; c64/sound/src/curve.rs
; says what they look like.

.globl sound_frame, sound_hold, sound_loud, bank_now, v_bank, v_lo, v_hi, v_wait, r_lo, r_hi, r_width, r_ctrl, r_rate
.section .zp.sound,"aw",@nobits
bank_now: .fill 1       ; the bank that the main program sees
sound_hold: .fill 1     ; the cartridge can not be read: it is being written
sound_loud: .fill 1
sound_at: .fill 2
command: .fill 6
pulse:	.fill 1

.section .bss.sound,"aw",@nobits
v_bank:	.fill 5         ; 0: silent
v_lo:	.fill 5
v_hi:	.fill 5
v_wait:	.fill 5
r_lo:	.fill 5         ; for the chip
r_hi:	.fill 5
r_width: .fill 5
r_rate:	.fill 5
r_ctrl:	.fill 5

.section .text.sound,"ax",@progbits
; The next order from the bank in A.
peek:
	sta $de00
	lda #$37
	sta $01
	ldy #5
1:	lda (sound_at),y
	sta command,y
	dey
	bpl 1b
	lda #$35
	sta $01
	lda bank_now
	sta $de00
	rts

.section .hidden.sound,"awx",@progbits
sound_frame:
	lda sound_hold
	bne 9f
	ldx #4
1:	lda v_bank,x
	beq 2f
	dec v_wait,x
	bne 2f
	jsr next_order
2:	dex
	bpl 1b
	lda sound_loud
	sta $d418
	ldx #0
	ldy #0
	jsr give
	ldx #1
	lda v_bank+4
	beq 3f
	ldx #4
3:	ldy #7
	jsr give
	ldx #2
	lda v_bank+3
	beq 4f
	ldx #3
4:	ldy #14
give:
	lda r_lo,x
	sta $d400,y
	lda r_hi,x
	sta $d401,y
	lda r_width,x
	sta $d403,y
	lda r_rate,x
	and #$f0
	sta $d405,y
	lda r_rate,x            ; held at the top while the gate is open, then it falls at its pace
	ora #$f0
	sta $d406,y
	lda r_ctrl,x
	sta $d404,y
9:	rts

next_order:
	lda v_lo,x
	sta sound_at
	lda v_hi,x
	sta sound_at+1
	lda v_bank,x
	jsr peek
	lda command
	bne 1f
	lda command+1           ; it goes on somewhere else, or ends
	sta v_bank,x
	beq .Lsound_ended
	lda command+2
	sta v_lo,x
	lda command+3
	sta v_hi,x
	jmp next_order
1:	and #63
	sta v_wait,x
	ldy #1
	bit command
	bvc 2f
	lda command+1
	sta r_lo,x
	lda command+2
	sta r_hi,x
	ldy #3
2:	bit command
	bpl 3f
	lda command,y
	sta r_ctrl,x
	and #$40
	sta pulse
	iny
	lda command,y
	sta r_rate,x
	iny
	lda pulse
	beq 3f
	lda command,y
	sta r_width,x
	iny
3:	tya
	clc
	adc v_lo,x
	sta v_lo,x
	bcc 4f
	inc v_hi,x
4:	rts
.Lsound_ended:                        ; the tune gets its voice back, silent until the next note there
	stx pulse
	lda #5
	sec
	sbc pulse
	tay
	lda r_ctrl,y
	and #$fe
	sta r_ctrl,y
	rts
