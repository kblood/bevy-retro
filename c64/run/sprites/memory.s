; What events.s remembers, for a game that has no order of its own for it (a player that must fit to the byte lists these by itself).
.globl nx, nx_ready, event, ticks, is_pal
.section .bss.nx,"aw",@nobits
.include "sprites/stage.s"
.section .zp.events,"aw",@nobits
nx_ready: .fill 1       ; the main program sets it to 1 when `nx` is whole, and waits for 0 before it changes it again
ticks:	.fill 2         ; 50 a second on every machine
is_pal:	.fill 1
event:	.fill 1
line:	.fill 1
sixth:	.fill 1
high:	.fill 1
