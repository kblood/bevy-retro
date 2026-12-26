; void irq_begin(void): has the interrupts of events.s come from now on, with nothing on the screen but the picture itself. It is called
; once and may lie anywhere. Before it say INPUT: 1 for a pointer (input/pointer.s), else 0; PANEL: the line of the screen where a panel of
; single dots begins, or 0; and STUB: 15 bytes of memory for the way into the interrupt, in place of the KERNAL's (which it is when the
; cartridge is seen).

; void irq_begin(void)
irq_begin:
	sei
	ldx #stub_end-stub-1
1:	lda stub,x
	sta STUB,x
	dex
	bpl 1b
	lda #<STUB
	sta $fffe
	lda #>STUB
	sta $ffff
	lda #<nmi
	sta $fffa
	sta $0318
	lda #>nmi
	sta $fffb
	sta $0319
	lda #<irq
	sta $0314
	lda #>irq
	sta $0315
	; none from the CIAs; ports as the mouse and the keys want them
	lda #$7f
	sta $dc0d
	sta $dd0d
	lda $dc0d
	lda $dd0d
	lda #$c0
	sta $dc02
	lda #$40
	sta $dc00
	lda #0
	sta $dc03
	; the chip sees 16 KB of the memory: $C000 to $FFFF, if the screen is there
	lda #$3f
	sta $dd02
	lda #$3f-SCREEN/$4000
	sta $dd00
	; PAL or NTSC: how far does it count beyond line 256
1:	bit $d011
	bpl 1b
	lda #0
2:	cmp $d012
	bcs 3f
	lda $d012
3:	bit $d011
	bmi 2b
	ldx #0
	cmp #$20
	bcc 4f
	inx
4:	stx is_pal
	ldx #1                  ; nothing looks behind the end
5:	lda first_line,x
	sta l_line,x
	lda first_what,x
	sta l_what,x
	dex
	bpl 5b
.if INPUT
	lda #160
	sta mouse_x
	lda #72
	sta mouse_y
	lda $d419
	sta pot_x
	lda $d41a
	sta pot_y
.endif
	lda #0
	sta event
	lda #251
	sta $d012
	lda #$3b
	sta $d011
	lda #(SCREEN&$3c00)/64+(DOTS&$2000)/1024	; both in the same 16 KB
	sta $d018
	lda #$01
	sta $d01a
	sta $d019
	cli
	rts
.if PANEL
first_line: .byte PANEL, 251
first_what: .byte 6, 8
.else
first_line: .byte 251, 251
first_what: .byte 8, 8
.endif
stub:
	pha
	txa
	pha
	tya
	pha
	jmp ($0314)
stub_end:
