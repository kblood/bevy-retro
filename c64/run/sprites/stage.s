; What a picture of the screen consists of, handed over by the main program: `Stage` in stage.h. The includer has chosen a section that
; begins as 0. Before it say SCROLLS: 1 if rooms scroll (scroll/scroll.s), else 0.

nx:
n_x:	.fill 6         ; of sprites 1 to 6
n_y:	.fill 2         ; of the upper halves of both figures
n_xh:	.fill 1         ; ninth bits
n_on:	.fill 1         ; which of the sprites 1 to 6 are seen
n_p1:	.fill 6         ; the pictures of the upper halves
n_c1:	.fill 6         ; their colours
n_p2:	.fill 6         ; and of the lower halves
n_c2:	.fill 6
n_same:	.fill 1         ; the third colour that all figures have
n_ground: .fill 1
n_line:	.fill 8         ; lines at which something happens; the last ones are the panel and the end
n_what:	.fill 8         ; 0: lower half of the first, 2: of the second, 4: of both, 6: panel, 8: end, 10: another colour. 128 more: so
	; soon after the one before that there is no time to ask whether there is time to leave
n_reg:	.fill 8         ; for another colour: which register of the chip
n_col:	.fill 8         ; and the colour
.if SCROLLS
; in a room that scrolls (scroll.s), for the hero and the other one: place, end of the way and what is added in each picture of the
; screen, in 64ths of a dot; where their pictures begin, seen from there
n_gx:	.fill 4
n_end:	.fill 4
n_v:	.fill 4
n_dx:	.fill 2
n_apart: .fill 6        ; and how far from there each sprite lies
n_near:	.fill 1         ; which of them has the sprites 1 to 3
n_look:	.fill 1         ; 1: the view goes to n_to and does not follow the hero
n_to:	.fill 1
n_snap:	.fill 1         ; they are there at once
n_move:	.fill 1         ; 0: nothing of this is new
.endif
l_line:	.fill 8
l_what:	.fill 8
l_reg:	.fill 8
l_col:	.fill 8
