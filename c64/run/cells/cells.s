; Cells of a picture in multicolour that change: drawn over it, and as they were before. After copy.s in the same file. Before it say:
; DOTS           the bitmap, a multiple of $2000
; SCREEN         the first two colours of its cells, a multiple of $0400
; CELLS          how many cells the picture has; it lies in the cartridge from $8000 on: dots, first two colours, third colours
; BACK           the bank to be seen afterwards
; A list: how many (2 bytes); for each the cell (2), its dots (8), the first two colours, the third. Each colour is looked up in a table.

; void cart_cells(u8 bank, u16 at, const u8 *map): draws a list of cells. A, X/__rc2, __rc4/5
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
	stx .Lcells_m1+2
	stx .Lcells_m2+2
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
	bcc .Lcells_cell
	inc from+1
.Lcells_cell:
	lda to_do
	bne .Lcells_more
	lda to_do+1
	beq .Lcells_end
	dec to_do+1
.Lcells_more:
	dec to_do
	ldy #1
	lda (from),y
	sta cell_nr+1
	dey
	lda (from),y
	sta cell_nr
	; DOTS + cell * 8, two less as y begins at 2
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
	ora #>DOTS
	sta to+1
	cmp #$ff                ; 0 - 2 has become $FFFE
	bne .Lcells_fine
	lda cell_nr
	ora cell_nr+1
	bne .Lcells_fine
	lda #>(DOTS-1)
	sta to+1
.Lcells_fine:
	ldy #2
.Lcells_dot:
	lda (from),y
	sta (to),y
	iny
	cpy #10
	bne .Lcells_dot
	; the colours, at SCREEN and $D800
	lda cell_nr
	sec
	sbc #10
	sta to
	lda cell_nr+1
	sbc #0
	clc
	adc #>SCREEN
	sta to+1
	lda (from),y
	tax
.Lcells_m1:	lda $ff00,x
	sta (to),y
	lda to+1
	clc
	adc #>($d800-SCREEN)
	sta to+1
	iny
	lda (from),y
	tax
	dey
.Lcells_m2:	lda $ff00,x
	sta (to),y
	clc
	lda from
	adc #12
	sta from
	bcc .Lcells_cell
	inc from+1
	bne .Lcells_cell
.Lcells_end:
	lda #BACK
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
	stx .Lcells_r1+2
	stx .Lcells_r2+2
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
	bcc .Lcells_next
	inc from+1
.Lcells_next:
	lda to_do
	bne 1f
	lda to_do+1
	beq .Lcells_ready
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
	ora #>DOTS
	sta to+1
	ldy #7
2:	lda (src),y
	sta (to),y
	dey
	bpl 2b
	; colours: behind the dots, then behind those
	clc
	lda cell_nr
	sta to
	adc #<($8000+CELLS*8)
	sta src
	lda cell_nr+1
	adc #>($8000+CELLS*8)
	sta src+1
	lda cell_nr+1
	ora #>SCREEN
	sta to+1
	ldy #0
	lda (src),y
	tax
.Lcells_r1:	lda $ff00,x
	sta (to),y
	lda cell_nr+1
	ora #$d8
	sta to+1
	clc
	lda src
	adc #<CELLS
	sta src
	lda src+1
	adc #>CELLS
	sta src+1
	lda (src),y
	tax
.Lcells_r2:	lda $ff00,x
	sta (to),y
	clc
	lda from
	adc #12
	sta from
	bcc 3f
	inc from+1
3:	jmp .Lcells_next
.Lcells_ready:
	lda #BACK
	sta bank_now
	sta $de00
	rts

