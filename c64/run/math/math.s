; Numbers for rules.c: what the compiler brings along takes 32 bits where 16 are enough, and several times as long.
; How C calls: the first bytes in A, X, __rc2, __rc3 ..., the result likewise. __rc2 to __rc19 may be changed.

; u32 mul16(u16 a, u16 b)
.section .text.mul16,"ax",@progbits
.globl mul16
mul16:
	cpx #0
	bne 1f
	ldy __rc2               ; a < 256: the other way round
	sta __rc2
	tya
	ldy __rc3
	stx __rc3
	sty __rc5
	sta __rc4
	jmp 2f
1:	sta __rc4
	stx __rc5
2:	lda #0
	sta __rc6               ; result: __rc2, __rc3, __rc6, A; b leaves it to the right
	ldy __rc3
	beq .Lmath_small
	ldx #16
	lsr __rc3
	ror __rc2
.Lmath_bit:
	bcc .Lmath_none
	tay
	clc
	lda __rc6
	adc __rc4
	sta __rc6
	tya
	adc __rc5
.Lmath_none:
	ror
	ror __rc6
	ror __rc3
	ror __rc2
	dex
	bne .Lmath_bit
	sta __rc7
	lda __rc2
	ldy __rc3
	ldx __rc6
	stx __rc2
	ldx __rc7
	stx __rc3
	pha
	tya
	tax
	pla
	rts
.Lmath_small:                        ; b < 256: only eight steps; the result has three bytes: __rc3, __rc6, A
	ldx #8
	sty __rc7
	lsr __rc2
.Lmath_bit8:
	bcc .Lmath_none8
	tay
	clc
	lda __rc6
	adc __rc4
	sta __rc6
	tya
	adc __rc5
.Lmath_none8:
	ror
	ror __rc6
	ror __rc2
	dex
	bne .Lmath_bit8
	ldx __rc6
	ldy __rc2
	sta __rc2
	stx __rc6
	lda #0
	sta __rc3
	tya
	ldx __rc6
	rts

; u16 div32(u32 a, u16 b): the quotient, which must fit
.section .text.div32,"ax",@progbits
.globl div32
div32:
	sta __rc6               ; the low half, from below the quotient comes in
	stx __rc7
	ldy #16
	; below 256 * b the quotient has only 8 bits: the first 8 steps would only move the number
	lda __rc3
	bne 1f
	cpx __rc4
	lda __rc2
	sbc __rc5
	bcs 1f
	lda __rc2
	sta __rc3
	stx __rc2
	lda __rc6
	sta __rc7
	lda #0
	sta __rc6
	ldy #8
1:	ldx __rc3
.Lmath_step:
	asl __rc6
	rol __rc7
	rol __rc2
	txa
	rol
	tax
	bcs .Lmath_take
	lda __rc2
	cmp __rc4
	txa
	sbc __rc5
	bcc .Lmath_next
.Lmath_take:
	lda __rc2
	sec
	sbc __rc4
	sta __rc2
	txa
	sbc __rc5
	tax
	inc __rc6
.Lmath_next:
	dey
	bne .Lmath_step
	lda __rc6
	ldx __rc7
	rts
