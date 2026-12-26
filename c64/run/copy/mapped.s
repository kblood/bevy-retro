; Bytes out of the cartridge through a table, to darken colours for instance. After copy.s in the same file.

; void cart_mapped(void *to, u8 bank, u16 at, u16 n, const u8 *map): the same with each byte looked up in a table of 256, which must lie in
; memory that is always there, at the beginning of a page. __rc7: unused; map: __rc8/9
.section .text.cart_mapped,"ax",@progbits
.globl cart_mapped
cart_mapped:
	stx from
	ldx __rc4
	stx from+1
	ldx __rc2
	stx to
	ldx __rc3
	stx to+1
	ldx __rc9
	stx .Lmapped_map+2
	ldy bank_now
	sty back
	sta bank_now
	sta $de00
	ldy #0
	inc __rc6
	lda __rc5
	bne .Lmapped_go
	dec __rc6
.Lmapped_go:
	lda (from),y
	tax
.Lmapped_map:	lda $ff00,x
	sta (to),y
	iny
	bne .Lmapped_same
	inc from+1
	inc to+1
.Lmapped_same:
	dec __rc5
	bne .Lmapped_go
	dec __rc6
	bne .Lmapped_go
	lda back
	sta bank_now
	sta $de00
	rts

