; The player's interrupts: which of the methods in bevy-retro's c64/run it is made of, and where what they remember lies.

LEAD = 5
SCREEN = $cc00
DOTS = $e000
STUB = $ff40
PANEL = 194
SCROLLS = 1
INPUT = 1
SOUND = 1

.globl event, high, leave, lower, n_gx, n_dx, n_apart, n_near, n_look, n_to, n_snap, n_move
.globl nx, nx_ready, ticks, mouse_x, mouse_y, pr_in, pr_out, pr_kind, pr_x, pr_xh, pr_y, pr_left, held_key, light_pointer, show_pointer, is_pal

.section .bss.nx,"aw",@nobits
.include "sprites/stage.s"
pr_kind: .fill 8
pr_x:	.fill 8
pr_xh:	.fill 8
pr_y:	.fill 8
pr_left: .fill 8         ; the left edge of the room then

.section .zp.irq,"aw",@nobits
nx_ready: .fill 1
ticks:	.fill 2
mouse_x: .fill 2
mouse_y: .fill 1
pr_in:	.fill 1         ; ring of what was pressed
pr_out:	.fill 1
held_key: .fill 1
light_pointer: .fill 1  ; its colour
show_pointer: .fill 1
is_pal:	.fill 1
event:	.fill 1
line:	.fill 1
sixth:	.fill 1
pot_x:	.fill 1
pot_y:	.fill 1
buttons: .fill 1        ; of the mouse, as they were
fire:	.fill 1         ; ticks for which the joystick's was pressed
push:	.fill 1         ; for which it was pushed
stick:	.fill 1
keep:	.fill 1
high:	.fill 1
high_old: .fill 1
high_new: .fill 1

.section .ui.text.irq,"ax",@progbits
.globl irq_begin
.include "sprites/begin.s"
.section .text.irq,"ax",@progbits
.include "sprites/enter.s"
.section .hidden.irq,"awx",@progbits
.include "sprites/events.s"
.include "input/pointer.s"

.section .text.start,"ax",@progbits
.globl begin
begin:
	ldx #$ff
	txs
	lda #0
	tax
1:	sta $22,x
	inx
	cpx #$de
	bne 1b
	lda #<__stack
	sta __rc0
	lda #>__stack
	sta __rc1
	lda #3
	sta bank_now
	sta $de00
	lda #$37
	sta $01
	jmp main
