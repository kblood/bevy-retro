; The six sprites of a figure out of the cartridge, all at once and quickly. After copy.s in the same file. Before it say:
; SPRITES        where sprites lie, a multiple of $1000
; SPRITES_B      the same places for a second screen (scroll/scroll.s), or 0: there is none

; void cart_people(u16 to, u8 bank, u16 at): 384 bytes at once to SPRITES + to, and to SPRITES_B + to. A, X, __rc2, __rc3/4
.if SPRITES_B
LONG = 9
.else
LONG = 6
.endif
.section .text.cart_people,"ax",@progbits
.globl cart_people
cart_people:
	sta .Lload_to+1
	stx .Lload_to+2
	ldy bank_now
	sty back
	lda __rc2
	sta bank_now
	sta $de00
	ldx #0
	clc
.Lload_set:                          ; three times 128 bytes: X goes by the length of one's code
	lda __rc3
	sta .Lload_copy+1,x
	eor #$80
	sta __rc3
	lda __rc4
	sta .Lload_copy+2,x
	ldy __rc3
	bmi 1f
	inc __rc4
1:	lda .Lload_to+1
	sta .Lload_copy+4,x
.if SPRITES_B
	clc
	adc #<SPRITES_B
	sta .Lload_copy+7,x
	lda .Lload_to+2
	adc #>SPRITES_B
	sta .Lload_copy+8,x
.endif
	lda .Lload_to+2
	ora #>SPRITES
	sta .Lload_copy+5,x
	lda .Lload_to+1
	eor #$80
	sta .Lload_to+1
	bmi 2f
	inc .Lload_to+2
2:	txa
	clc
	adc #LONG
	tax
	cmp #3*LONG
	bne .Lload_set
	ldy #127
.Lload_copy:
.rept 3
	lda $ffff,y
	sta $ffff,y
.if SPRITES_B
	sta $ffff,y
.endif
.endr
	dey
	bpl .Lload_copy
	lda back
	sta bank_now
	sta $de00
	rts
.Lload_to:	bit $ffff

