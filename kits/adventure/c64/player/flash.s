; Writes to the flash of the cartridge, two chips AM29F040: one answers at $8000, the other at $A000. They hear orders only while the machine
; sees them as at its start: of the memory only the first 4 KB are there then, so this must lie below $1000 and lets no interrupt in.

.section .zp.flash,"aw",@nobits
put:	.fill 2         ; where to, as seen while it is written
get:	.fill 2         ; and while it is read
from:	.fill 2
byte:	.fill 1
until:	.fill 1
chip:	.fill 1         ; which: the upper bit

.section .first.flash,"ax",@progbits
.macro order what, at
	lda #\what
	bit chip
	bmi 8f
	sta $8000+\at
	jmp 9f
8:	sta $e000+\at
9:
.endm

.section .first.flash,"ax",@progbits
open:                           ; now it hears
	sei
	lda #$85
	sta $de02
	order 0xaa, 0x555
	order 0x55, 0x2aa
	rts
shut:
	lda #$87
	sta $de02
	cli
	rts

; Waits until `byte` is read, at most for so many ticks as `until` says. Carry set: it is not.
ready:
	lda ticks
	clc
	adc until
	sta until
	ldy #0
1:	lda (get),y
	cmp byte
	beq 2f
	lda ticks
	cmp until
	bne 1b
	sec
	rts
2:	clc
	rts

; Bank in A, address in X, __rc2: $8000 or $A000 on.
place:
	sta $de00
	lda #$10                ; nothing can be read for the sound meanwhile
	sta sound_hold
	sta $d404
	sta $d40b
	sta $d412
	stx put
	stx get
	lda __rc2
	sta get+1
	sta put+1
	asl
	asl                     ; $A000: bit 5
	sta chip
	bpl 1f
	lda put+1
	clc
	adc #$40
	sta put+1
1:	rts

; bool flash_erase(u8 bank, u16 at): the 64 KB of a chip around it.
.globl flash_erase, flash_write
flash_erase:
	jsr place
	jsr open
	order 0x80, 0x555
	order 0xaa, 0x555
	order 0x55, 0x2aa
	lda #$30
	ldy #0
	sta (put),y
	jsr shut
	lda #$ff
	sta byte
	lda #250                ; five seconds
	sta until
	jsr ready
	jmp done

; bool flash_write(u8 bank, u16 at, u16 n, const u8 *from): __rc3/4 n, __rc6/7 from. In places that are empty.
flash_write:
	jsr place
	lda __rc6
	sta from
	lda __rc7
	sta from+1
	lda __rc3
	beq .Lbyte
	inc __rc4
.Lbyte:	ldy #0
	lda (from),y
	sta byte
	cmp #$ff
	beq 3f                  ; so it is already
	jsr open
	order 0xa0, 0x555
	lda byte
	ldy #0
	sta (put),y
	jsr shut
	lda #5
	sta until
	jsr ready
	bcs done
3:	inc from
	bne 1f
	inc from+1
1:	inc get
	inc put
	bne 2f
	inc get+1
	inc put+1
2:	dec __rc3
	bne .Lbyte
	dec __rc4
	bne .Lbyte
	clc
done:
	lda bank_now
	sta $de00
	lda #0
	sta sound_hold
	rol
	eor #1
	ldx #0
	rts
