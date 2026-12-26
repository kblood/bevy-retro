; What pointer.s remembers, for a game that has no order of its own for it.
.globl mouse_x, mouse_y, pr_in, pr_out, pr_kind, pr_x, pr_xh, pr_y, held_key, light_pointer, show_pointer
.section .bss.input,"aw",@nobits
pr_kind: .fill 8        ; what was pressed, and where the pointer was
pr_x:	.fill 8
pr_xh:	.fill 8
pr_y:	.fill 8
.section .zp.input,"aw",@nobits
mouse_x: .fill 2
mouse_y: .fill 1
pr_in:	.fill 1
pr_out:	.fill 1
held_key: .fill 1
light_pointer: .fill 1  ; its colour
show_pointer: .fill 1
pot_x:	.fill 1
pot_y:	.fill 1
buttons: .fill 1        ; of the mouse, as they were
fire:	.fill 1         ; ticks for which the joystick's was pressed
push:	.fill 1         ; for which it was pushed
stick:	.fill 1
keep:	.fill 1
high_old: .fill 1
high_new: .fill 1
