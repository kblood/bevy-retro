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
	sta .Lto+1
	stx .Lto+2
	ldy bank_now
	sty back
	lda __rc2
	sta bank_now
	sta $de00
	ldx #0
	clc
.Lset:                          ; three times 128 bytes: X goes by the length of one's code
	lda __rc3
	sta .Lcopy+1,x
	eor #$80
	sta __rc3
	lda __rc4
	sta .Lcopy+2,x
	ldy __rc3
	bmi 1f
	inc __rc4
1:	lda .Lto+1
	sta .Lcopy+4,x
.if SPRITES_B
	clc
	adc #<SPRITES_B
	sta .Lcopy+7,x
	lda .Lto+2
	adc #>SPRITES_B
	sta .Lcopy+8,x
.endif
	lda .Lto+2
	ora #>SPRITES
	sta .Lcopy+5,x
	lda .Lto+1
	eor #$80
	sta .Lto+1
	bmi 2f
	inc .Lto+2
2:	txa
	clc
	adc #LONG
	tax
	cmp #3*LONG
	bne .Lset
	ldy #127
.Lcopy:
.rept 3
	lda $ffff,y
	sta $ffff,y
.if SPRITES_B
	sta $ffff,y
.endif
.endr
	dey
	bpl .Lcopy
	lda back
	sta bank_now
	sta $de00
	rts
.Lto:	bit $ffff

