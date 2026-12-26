; Bytes out of the cartridge, for llvm-mos. The program that copies lies in memory that is always there, below $8000, as what lies in the
; window changes meanwhile. $01 is $37, so the cartridge is seen from $8000 to $BFFF; `bank_now` (sound.s, or the game) is the bank that
; is in sight, and is so again afterwards. How C calls: the first bytes in A, X, __rc2, __rc3 ..., and __rc2 to __rc19 may be changed.

.section .zp.low,"aw",@nobits
from:	.fill 2
to:	.fill 2
back:	.fill 1

; void cart_copy(void *to, u8 bank, u16 at, u16 n): __rc2/3, A, X/__rc4, __rc5/6
.section .text.cart_copy,"ax",@progbits
.globl cart_copy
cart_copy:
	stx from
	ldx __rc4
	stx from+1
	ldx __rc2
	stx to
	ldx __rc3
	stx to+1
	ldy bank_now
	sty back
	sta bank_now
	sta $de00
	ldy #0
	ldx __rc6
	beq .Lcopy_rest
.Lcopy_page:
	lda (from),y
	sta (to),y
	iny
	lda (from),y
	sta (to),y
	iny
	bne .Lcopy_page
	inc from+1
	inc to+1
	dex
	bne .Lcopy_page
.Lcopy_rest:
	ldx __rc5
	beq .Lcopy_done
.Lcopy_byte:
	lda (from),y
	sta (to),y
	iny
	dex
	bne .Lcopy_byte
.Lcopy_done:
	lda back                ; who called may lie in any bank
	sta bank_now
	sta $de00
	rts

