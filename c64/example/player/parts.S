; What of c64/run this example is made of, and where things lie. PLAIN: a picture that does not scroll, two figures, and no more: no
; pointer, no sound, no panel. CHECK: for test.py, which writes itself what a mouse and a stick would show.

LEAD = 5
DOTS = $e000
STUB = $ff40
SPRITES = $c000
BACK = 3
.globl high, event, leave, lower, n_gx, n_dx, n_apart, n_near, n_look, n_to, n_snap, n_move

#ifdef PLAIN
SCREEN = $c800          ; anywhere in the 16 KB that the chip sees
CELLS = 1000
SCROLLS = 0
INPUT = 0
SOUND = 0
PANEL = 0
SPRITES_B = 0
.section .zp.bank,"aw",@nobits
.globl bank_now
bank_now: .fill 1       ; else sound.s has it
#else
SCREEN = $cc00          ; scroll.s wants it here
CELLS = 720
SCROLLS = 1
INPUT = 1
SOUND = 1
PANEL = 194
SPRITES_B = $b7c0
#ifdef CHECK
POT_X = $0340
POT_Y = $0341
STICK = $0342
BUTTONS = $0343
#endif
.section .bss.left,"aw",@nobits
pr_left: .fill 8        ; where the room was seen from, for each press
.globl pr_left
.include "input/memory.s"
#endif
.include "sprites/memory.s"

; The boot code has copied all this into memory, and sees no cartridge now.
.section .text.begin,"ax",@progbits
.globl begin
begin:
	lda #0                  ; the boot code leaves the page zero as it is
	tax
1:	sta $22,x
	inx
	cpx #$de
	bne 1b
	lda #<__stack
	sta __rc0
	lda #>__stack
	sta __rc1
	lda #$37
	sta $01
	lda #BACK
	sta bank_now
	sta $de00
	jsr main
1:	jmp 1b

.include "copy/copy.s"
.include "copy/mapped.s"
.include "cells/cells.s"
.include "letters/letters.s"
.include "sprites/load.s"

.section .text.irq,"ax",@progbits
.globl irq_begin
.include "sprites/begin.s"
.include "sprites/enter.s"
.section .hidden.irq,"awx",@progbits
.include "sprites/events.s"
#ifndef PLAIN
.include "input/pointer.s"
#endif
