; Letters of different widths into a row of cells, eight bytes each.

; void put_letter(u8 shift, const u8 *from, u8 *to): __rc2/3, __rc4/5. The letters may lie behind
; the window of the cartridge: that is shut meanwhile.
.section .text.put_letter,"ax",@progbits
.globl put_letter
put_letter:
	sta __rc6
	clc                     ; the cell beside it
	lda __rc4
	adc #8
	sta __rc8
	lda __rc5
	adc #0
	sta __rc9
	lda #$35
	sta $01
	ldy #7
.Lletter_row:
	lda (__rc2),y
	beq .Lletter_empty
	ldx #0
	stx __rc7
	ldx __rc6
	beq .Lletter_straight
1:	lsr
	ror __rc7
	dex
	bne 1b
.Lletter_straight:
	ora (__rc4),y
	sta (__rc4),y
	lda __rc7
	beq .Lletter_empty
	ora (__rc8),y
	sta (__rc8),y
.Lletter_empty:
	dey
	bpl .Lletter_row
	lda #$37
	sta $01
	rts
