; The way into the interrupt and out of it: in memory that is always there. The rest (events.s) may lie behind the window of the cartridge.

nmi:	rti
irq:                            ; the rest lies behind the window
	lda $01
	pha
	lda #$35
	sta $01
	jmp come
leave:
	pla
	sta $01
	pla
	tay
	pla
	tax
	pla
	rti
