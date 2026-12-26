; What reads the cartridge and must be there while its banks change; what looks behind it.
; $01 = $37: the cartridge is seen from $8000 to $BFFF, interrupts go through the KERNAL. So it is but for moments with $35: memory in both
; places. The bank in sight is that of ui.c; interrupts leave both as they are.

SPRITES = $c000
SPRITES_B = $b7c0
DOTS = $e000
SCREEN = $cc00
CELLS = 720
BACK = 3                ; UI

.include "copy/copy.s"
.include "sprites/load.s"
.include "copy/mapped.s"
.include "cells/cells.s"
.include "letters/letters.s"
