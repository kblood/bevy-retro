; The first that the machine does: EasyFlash starts with bank 0, its lower half at $8000 and its upper half at $E000, and nothing of the
; C64's own ROMs. Copies the program into memory and goes to its `begin`, with memory everywhere but for the chips at $D000, and with
; whatever the page zero has.

.section .boot,"ax",@progbits
reset:
	sei
	cld
	ldx #$ff
	txs
	lda #$27                ; as the C64 itself does it: which banks are ROM is an output
	sta $01
	lda #$2f
	sta $00
	inx
	stx $d020
	stx $d011
	stx $d418
1:	lda copier,x            ; the rest from memory: the ROM under it goes away
	sta $0400,x
	inx
	bne 1b
	jmp $0400
copier:
	lda #$37
	sta $01
	lda #$87                ; 16 KB at $8000, its light on
	sta $de02
	lda #0
	sta $de00
	sta $22                 ; from: $8000 on; $24: to
	sta $24
	ldy #0
	lda #$80
	sta $23
	lda #$08
	sta $25
	ldx #$20                ; bank 0 has only its lower half for the program
	stx $27
	ldx #0
	stx $26
copy:
	lda ($22),y
	sta ($24),y
	iny
	bne copy
	inc $23
	inc $25
	lda $25
	cmp #$a8
	beq done
	dec $27
	bne copy
	inc $26
	lda $26
	sta $de00
	lda #$80
	sta $23
	lda #$40
	sta $27
	bne copy
done:
	lda #$35                ; memory everywhere but for the chips at $D000
	sta $01
	tya                     ; what is no part of the program begins as 0
clear:
	sta $0200,y
	sta $0300,y
	sta $0500,y
	sta $0600,y
	sta $0700,y
	sta $c600,y
	sta $c700,y
	sta $c800,y
	sta $c900,y
	sta $ca00,y
	sta $cb00,y
	iny
	bne clear
	jmp begin
.if (. - copier) > 256
.error "the copier is too long"
.endif

.section .vectors,"a",@progbits
	.short reset
	.short reset
	.short reset
