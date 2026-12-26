; What reads the cartridge and must be there while its banks change; what looks behind it.
; $01 = $37: the cartridge is seen from $8000 to $BFFF, interrupts go through the KERNAL. So it is but for moments with $35: memory in both
; places. The bank in sight is that of ui.c; interrupts leave both as they are.

UI = 3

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
	beq .Lrest
.Lpage:
	lda (from),y
	sta (to),y
	iny
	lda (from),y
	sta (to),y
	iny
	bne .Lpage
	inc from+1
	inc to+1
	dex
	bne .Lpage
.Lrest:
	ldx __rc5
	beq .Ldone
.Lbyte:
	lda (from),y
	sta (to),y
	iny
	dex
	bne .Lbyte
.Ldone:
	lda back                ; who called may lie in any bank
	sta bank_now
	sta $de00
	rts

; void cart_people(u16 to, u8 bank, u16 at): 384 bytes at once to $C000 + to and to $B7C0 + to. A, X, __rc2, __rc3/4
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
.Lset:                          ; three times 128 bytes: X goes by 9, the length of one's code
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
	clc
	adc #$c0
	sta .Lcopy+7,x
	lda .Lto+2
	adc #$b7
	sta .Lcopy+8,x
	lda .Lto+2
	ora #$c0
	sta .Lcopy+5,x
	lda .Lto+1
	eor #$80
	sta .Lto+1
	bmi 2f
	inc .Lto+2
2:	txa
	clc
	adc #9
	tax
	cmp #27
	bne .Lset
	ldy #127
.Lcopy:
.rept 3
	lda $ffff,y
	sta $ffff,y
	sta $ffff,y
.endr
	dey
	bpl .Lcopy
	lda back
	sta bank_now
	sta $de00
	rts
.Lto:	bit $ffff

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
	stx .Lmap+2
	ldy bank_now
	sty back
	sta bank_now
	sta $de00
	ldy #0
	inc __rc6
	lda __rc5
	bne .Lgo
	dec __rc6
.Lgo:
	lda (from),y
	tax
.Lmap:	lda $ff00,x
	sta (to),y
	iny
	bne .Lsame
	inc from+1
	inc to+1
.Lsame:
	dec __rc5
	bne .Lgo
	dec __rc6
	bne .Lgo
	lda back
	sta bank_now
	sta $de00
	rts

; void cart_cells(u8 bank, u16 at, const u8 *map): draws a list of cells, see rooms.rs. A, X/__rc2, __rc4/5
.section .zp.cells,"aw",@nobits
to_do:	.fill 2
cell_nr:	.fill 2
.section .text.cart_cells,"ax",@progbits
.globl cart_cells
cart_cells:
	stx from
	ldx __rc2
	stx from+1
	ldx __rc5
	stx .Lm1+2
	stx .Lm2+2
	sta bank_now
	sta $de00
	ldy #0
	lda (from),y
	sta to_do
	iny
	lda (from),y
	sta to_do+1
	clc
	lda from
	adc #2
	sta from
	bcc .Lcell
	inc from+1
.Lcell:
	lda to_do
	bne .Lmore
	lda to_do+1
	beq .Lend
	dec to_do+1
.Lmore:
	dec to_do
	ldy #1
	lda (from),y
	sta cell_nr+1
	dey
	lda (from),y
	sta cell_nr
	; $E000 + cell * 8, two less as y begins at 2
	ldx cell_nr+1
	stx to+1
	asl
	rol to+1
	asl
	rol to+1
	asl
	rol to+1
	sec
	sbc #2
	sta to
	lda to+1
	sbc #0
	ora #$e0
	sta to+1
	cmp #$ff                ; $E000 - 2 has become $FFFE
	bne .Lfine
	lda cell_nr
	ora cell_nr+1
	bne .Lfine
	lda #$df
	sta to+1
.Lfine:
	ldy #2
.Ldot:
	lda (from),y
	sta (to),y
	iny
	cpy #10
	bne .Ldot
	; the colours, at $CC00 and $D800
	lda cell_nr
	sec
	sbc #10
	sta to
	lda cell_nr+1
	sbc #0
	clc
	adc #$cc
	sta to+1
	lda (from),y
	tax
.Lm1:	lda $ff00,x
	sta (to),y
	lda to+1
	clc
	adc #$0c
	sta to+1
	iny
	lda (from),y
	tax
	dey
.Lm2:	lda $ff00,x
	sta (to),y
	clc
	lda from
	adc #12
	sta from
	bcc .Lcell
	inc from+1
	bne .Lcell
.Lend:
	lda #UI
	sta bank_now
	sta $de00
	rts

; void cart_restore(u8 bank, u16 at, const u8 *map): the cells of a list as the picture has them.
.section .zp.restore,"aw",@nobits
src:	.fill 2
.section .text.cart_restore,"ax",@progbits
.globl cart_restore
cart_restore:
	stx from
	ldx __rc2
	stx from+1
	ldx __rc5
	stx .Lr1+2
	stx .Lr2+2
	sta bank_now
	sta $de00
	ldy #0
	lda (from),y
	sta to_do
	iny
	lda (from),y
	sta to_do+1
	clc
	lda from
	adc #2
	sta from
	bcc .Lnext
	inc from+1
.Lnext:
	lda to_do
	bne 1f
	lda to_do+1
	beq .Lready
	dec to_do+1
1:	dec to_do
	ldy #1
	lda (from),y
	sta cell_nr+1
	sta to+1
	dey
	lda (from),y
	sta cell_nr
	asl
	rol to+1
	asl
	rol to+1
	asl
	rol to+1
	sta to
	sta src
	lda to+1
	tax
	ora #$80
	sta src+1
	txa
	ora #$e0
	sta to+1
	ldy #7
2:	lda (src),y
	sta (to),y
	dey
	bpl 2b
	; colours: from $9680 and $9950
	clc
	lda cell_nr
	sta to
	adc #$80
	sta src
	lda cell_nr+1
	adc #$96
	sta src+1
	lda cell_nr+1
	ora #$cc
	sta to+1
	ldy #0
	lda (src),y
	tax
.Lr1:	lda $ff00,x
	sta (to),y
	lda cell_nr+1
	ora #$d8
	sta to+1
	clc
	lda src
	adc #$d0
	sta src
	lda src+1
	adc #2
	sta src+1
	lda (src),y
	tax
.Lr2:	lda $ff00,x
	sta (to),y
	clc
	lda from
	adc #12
	sta from
	bcc 3f
	inc from+1
3:	jmp .Lnext
.Lready:
	lda #UI
	sta bank_now
	sta $de00
	rts

; void put_letter(u8 shift, const u8 *from, u8 *to): __rc2/3, __rc4/5. The letters lie behind the window.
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
.Lrow:
	lda (__rc2),y
	beq .Lempty
	ldx #0
	stx __rc7
	ldx __rc6
	beq .Lstraight
1:	lsr
	ror __rc7
	dex
	bne 1b
.Lstraight:
	ora (__rc4),y
	sta (__rc4),y
	lda __rc7
	beq .Lempty
	ora (__rc8),y
	sta (__rc8),y
.Lempty:
	dey
	bpl .Lrow
	lda #$37
	sta $01
	rts
