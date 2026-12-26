; Everything that must happen at its time (most of it lies behind the cartridge's window): the light and colours by lines of the screen, people out of two rows of sprites, pointer, mouse,
; joystick, keys, ticks, sound. The main program hands over a whole picture at once in `nx` and waits until `nx_ready` is 0 again.
;
; Interrupts come at some lines of the picture, in the order of `l_line`: people whose upper half ends get their lower half, a sprite gets
; another colour on the way down, at the end of the room begins the panel, below the panel everything for the next picture is set.
; lines.c works out when each of them comes, by how long they take here.

; An interrupt comes so many lines before its event: with sprites on them, the way there takes nearly four.
LEAD = 5

.globl event, high, leave, lower, n_gx, n_dx, n_apart, n_near, n_look, n_to, n_snap, n_move
.globl nx, nx_ready, ticks, mouse_x, mouse_y, pr_in, pr_out, pr_kind, pr_x, pr_xh, pr_y, pr_left, held_key, light_pointer, show_pointer, is_pal

; What a picture consists of, see `Stage` in player.h.
.section .bss.nx,"aw",@nobits
nx:
n_x:	.fill 6         ; of sprites 1 to 6
n_y:	.fill 2         ; of the upper halves of both people
n_xh:	.fill 1         ; ninth bits
n_on:	.fill 1         ; which of the sprites 1 to 6 are seen
n_p1:	.fill 6         ; the pictures of the upper halves
n_c1:	.fill 6         ; their colours
n_p2:	.fill 6         ; and of the lower halves
n_c2:	.fill 6
n_same:	.fill 1         ; the third colour that all people have
n_ground: .fill 1
n_line:	.fill 8         ; lines at which something happens; the last ones are the panel and the end
n_what:	.fill 8         ; 0: lower half of the first, 2: of the second, 4: of both, 6: panel, 8: end, 10: another colour. 128 more: so
	; soon after the one before that there is no time to ask whether there is time to leave
n_reg:	.fill 8         ; for another colour: which register of the chip
n_col:	.fill 8         ; and the colour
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
l_line:	.fill 8
l_what:	.fill 8
l_reg:	.fill 8
l_col:	.fill 8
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

.section .ui.text.irq,"ax",@progbits
.globl irq_begin
; void irq_begin(void)
irq_begin:
	sei
	ldx #stub_end-stub-1
1:	lda stub,x
	sta $ff40,x
	dex
	bpl 1b
	lda #<$ff40
	sta $fffe
	lda #>$ff40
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
	; none from the CIAs; ports as the keys want them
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
	; the chip sees $C000 to $FFFF
	lda #$3f
	sta $dd02
	lda #$3c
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
	lda #160
	sta mouse_x
	lda #72
	sta mouse_y
	lda $d419
	sta pot_x
	lda $d41a
	sta pot_y
	lda #0
	sta event
	lda #251
	sta $d012
	lda #$3b
	sta $d011
	lda #$38                ; colours at $CC00, dots at $E000
	sta $d018
	lda #$01
	sta $d01a
	sta $d019
	cli
	rts
first_line: .byte 194, 251
first_what: .byte 6, 8
stub:
	pha
	txa
	pha
	tya
	pha
	jmp ($0314)
stub_end:
;
.section .text.irq,"ax",@progbits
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

.section .hidden.irq,"awx",@progbits
come:
	cld
	lda #1
	sta $d019
	ldx event
	ldy l_what,x
; X: the event, Y: what it is
again:
	cpy #6
	beq .Lpanel
	cpy #8
	bne near
	jmp end                 ; its line is the first that will do, and it takes many
.Lpanel:
	lda l_line,x
	sta line
1:	lda $d012
	cmp line
	bcc 1b
	jmp panel

; Another colour: on this line, or on the next one if the chip takes this one for itself.
colour:
	lda l_line,x
1:	cmp $d012
	beq 2f
	bcs 1b
2:	ldy l_reg,x
	lda l_col,x
	sta $d000,y
coloured:                       ; test/fine.py looks at the clock here
; X: the event that is done
next:
	inx
	ldy l_what,x
	bmi near
	stx event
	lda l_line,x
	sec
	sbc #LEAD
	sbc $d012               ; there is time to leave, or not
	bcc again
	cmp #2
	bcc again
	lda l_line,x
	sbc #LEAD
	sta $d012
	jmp leave
; The shortest way: lines.c counts on it.
near:
	tya
	asl
	cmp #20
	beq colour
	; the sprites are seen once more from here on: their upper halves have begun, so their place may change before those end
	cmp #4
	beq 2f
	bcs 4f
	lda l_line,x
	sta line
	sta $d003
	sta $d005
	sta $d007
1:	lda $d012
	cmp line
	bcc 1b
	jmp first
2:	lda l_line,x
	sta line
	sta $d009
	sta $d00b
	sta $d00d
3:	lda $d012
	cmp line
	bcc 3b
	jmp second
	; Six pictures in one line are only just possible: the shortest way to wait, with two of them at hand.
4:	lda l_line,x
	sta $d003
	sta $d005
	sta $d007
	sta $d009
	sta $d00b
	sta $d00d
	stx line
	tax
	dex
	lda p1a+1
	ldy p1b+1
5:	cpx $d012
	bcs 5b
p3a:	sta $cff9
p3b:	sty $cffa
p3c:	lda #0
	sta $cffb
p3d:	lda #0
	sta $cffc
p3e:	lda #0
	sta $cffd
p3f:	lda #0
	sta $cffe
e3b:	lda #0
	sta $d03f
e3e:	lda #0
	sta $d03f
c3a:	lda #0
	sta $d028
c3c:	lda #0
	sta $d02a
c3d:	lda #0
	sta $d02b
c3f:	lda #0
	sta $d02d
c3b:	lda #0
	sta $d029
c3e:	lda #0
	sta $d02c
	ldx line
	jmp next

; The colours can only follow when the last line of the upper half is drawn, and are there in the second line of the lower one. The middle
; sprite of somebody may need its new one already in the first (Odile's hair): then `e1b` and the like write it before (see `early`).
first:
p1a:	lda #0
	sta $cff9
p1b:	lda #0
	sta $cffa
p1c:	lda #0
	sta $cffb
e1b:	lda #0
	sta $d03f
	jsr wait
c1a:	lda #0
	sta $d028
c1b:	lda #0
	sta $d029
c1c:	lda #0
	sta $d02a
	jmp next
second:
p2a:	lda #0
	sta $cffc
p2b:	lda #0
	sta $cffd
p2c:	lda #0
	sta $cffe
e2b:	lda #0
	sta $d03f
	jsr wait
c2a:	lda #0
	sta $d02b
c2b:	lda #0
	sta $d02c
c2c:	lda #0
	sta $d02d
	jmp next
wait:	rts                     ; 12 with the way here

panel:
	; behind the last dot of the line, before the chip reads the next row: 57 to 66 steps after the line began
	lda #$08                ; dots of two colours
	ldx #$3c                ; and the panel is on the first screen
	ldy #7
1:	dey
	bne 1b
	nop
	bit line
	sta $d016
	stx $dd00
	ldx event
	lda wide
	beq 2f
	inc event
	lda l_line+1,x
	sec
	sbc #LEAD
	sta $d012
	jmp w_step
2:	jmp next

; ---------- below the panel: the next picture ----------
end:
	lda wide
	beq 2f
	lda nx_ready            ; `step` has to see it first
	cmp #2
	bcs 1f
	jmp .Lold
2:	lda #$18                ; dots of four colours
	sta $d016
	lda #$3c
	sta $dd00
	lda nx_ready
	bne 1f
	jmp .Lold
1:
	ldx #255
1:	inx
	lda n_line,x
	sta l_line,x
	lda n_reg,x
	sta l_reg,x
	lda n_col,x
	sta l_col,x
	lda n_what,x
	sta l_what,x
	cmp #8                  ; the end is the last one
	bne 1b
	lda n_ground
	sta $d021
	lda n_same
	sta $d026
	lda wide
	bne .Lscrolls
	lda n_xh
	sta high
	; where they are
	lda n_x
	sta $d002
	lda n_x+1
	sta $d004
	lda n_x+2
	sta $d006
	lda n_x+3
	sta $d008
	lda n_x+4
	sta $d00a
	lda n_x+5
	sta $d00c
.Lscrolls:
	lda n_on
	sta keep_on
	lda n_y
	sta keep_y
	lda n_y+1
	sta keep_y+1
	ldx #5
2:	lda n_p1,x
	sta keep_p,x
	lda n_c1,x
	sta keep_c,x
	dex
	bpl 2b
	; the lower halves go into the program itself: there is no time to look them up
	ldx #5
2:	lda n_p2,x
	sta keep_p2,x
	dex
	bpl 2b
	lda #0
	jsr lower
	lda n_c2
	sta c1a+1
	sta c3a+1
	lda n_c2+1
	sta c1b+1
	sta c3b+1
	sta e1b+1
	sta e3b+1
	ldy #$29
	jsr early
	sty e1b+3
	sty e3b+3
	lda n_c2+2
	sta c1c+1
	sta c3c+1
	lda n_c2+3
	sta c2a+1
	sta c3d+1
	lda n_c2+4
	sta c2b+1
	sta c3e+1
	sta e2b+1
	sta e3e+1
	ldy #$2c
	jsr early
	sty e2b+3
	sty e3e+3
	lda n_c2+5
	sta c2c+1
	sta c3f+1
	lda #0
	sta nx_ready
.Lold:
	; the upper halves, in every picture anew
	ldx #5
3:	lda keep_p,x
	sta $cff9,x
	lda keep_c,x
	sta $d028,x
	dex
	bpl 3b
	lda wide
	beq 2f
	ldx #5                  ; on both screens
3:	lda keep_p,x
	clc
	adc #223
	sta $8ff9,x
	dex
	bpl 3b
	jsr w_regs
2:	lda keep_y
	sta $d003
	sta $d005
	sta $d007
	lda keep_y+1
	sta $d009
	sta $d00b
	sta $d00d

	jsr input
	; the pointer
	lda mouse_x             ; its tip is the dot at 1, 1
	clc
	adc #23
	sta $d000
	sta $d00e
	lda mouse_x+1
	adc #0
	beq 4f
	lda #$81
4:	ora high
	sta $d010
	lda mouse_y
	clc
	adc #49
	sta $d001
	sta $d00f
	lda light_pointer
	sta $d027
	lda keep_on
	ldx show_pointer
	beq 5f
	ora #$81
5:	sta $d015

	; 50 ticks a second; the sounds are written for as many
	lda is_pal
	bne 6f
	dec sixth
	bpl 6f
	lda #5
	sta sixth
	bne 7f
6:	inc ticks
	bne 8f
	inc ticks+1
8:	jsr sound_frame
7:

	lda #0
	sta event
	lda l_line
	sec
	sbc #LEAD
	sta $d012
	jmp leave
keep_on: .fill 1
keep_y:	.fill 2
keep_p:	.fill 6
keep_c:	.fill 6
keep_p2: .fill 6
; The lower halves for the screen A: 0, or 1 for the second one, where the sprites have other numbers.
; Y: the register for a colour in A, or one that is none if it has time.
early:	asl
	bcs 1f
	ldy #$3f
1:	rts
lower:
	tax
	lda high_pointers,x
	cmp p1a+4
	beq 1f
	sta p1a+4
	sta p1b+4
	sta p1c+4
	sta p2a+4
	sta p2b+4
	sta p2c+4
	sta p3a+2
	sta p3b+2
	sta p3c+4
	sta p3d+4
	sta p3e+4
	sta p3f+4
1:	lda more_pointers,x
	sta .Lmore+1
	ldy #5
	ldx #25
2:	lda keep_p2,y
	clc
.Lmore:	adc #0
	cpy #3
	bcc 3f
	sta p2a+1-15,x
	sta p3d+1-15,x
	bcs 4f
3:	sta p1a+1,x
	cpy #2
	bne 4f
	sta p3c+1
4:	dex
	dex
	dex
	dex
	dex
	dey
	bpl 2b
	rts
high_pointers: .byte $cf, $8f
more_pointers: .byte 0, 223

; ---------- mouse in port 1, joystick in port 2, keys ----------
input:
	; the mouse counts its way in steps of a half, modulo 64
	lda $d419
	ldy pot_x
	jsr moved
	sty pot_x
	tay
	beq 1f
	jsr go_x
1:	lda $d41a
	ldy pot_y
	jsr moved
	sty pot_y
	eor #$ff
	clc
	adc #1
	beq 2f
	jsr go_y
2:
	; buttons: with no key's line pulled, port 1 shows the mouse alone
	lda #$ff
	sta $dc02
	sta $dc00
	lda $dc01
	cmp $dc01
	bne 2b
	eor #$ff
	and #$11
	tay
	eor buttons
	sty buttons
	sta keep
	tya
	and keep
	sta keep
	and #$10
	beq 3f
	lda #1
	jsr press
3:	lda keep
	and #$01
	beq 4f
	lda #2
	jsr press
4:
	; joystick
	lda #0
	sta $dc02
	lda $dc00
	eor #$ff
	and #$1f
	sta stick
	and #$0f
	bne 5f
	sta push
	beq .Lfire
5:	inc push
	lda push
	cmp #40
	bcc 6f
	lda #40
	sta push
6:	lsr                     ; 1 to 6 dots
	lsr
	lsr
	clc
	adc #1
	sta keep
	lda stick
	lsr
	bcc 7f
	pha
	lda #0
	sec
	sbc keep
	jsr go_y
	pla
7:	lsr
	bcc 8f
	pha
	lda keep
	jsr go_y
	pla
8:	lsr
	bcc 9f
	pha
	lda #0
	sec
	sbc keep
	jsr go_x
	pla
9:	lsr
	bcc .Lfire
	lda keep
	jsr go_x
.Lfire:
	; a short press is the left button, a long one the right
	lda stick
	and #$10
	beq 1f
	lda fire
	cmp #26
	bcs .Lkeys
	inc fire
	lda fire
	cmp #25
	bne .Lkeys
	lda #2
	jsr press
	jmp .Lkeys
1:	ldx fire
	beq .Lkeys
	sta fire
	cpx #25
	bcs .Lkeys
	lda #1
	jsr press
.Lkeys:
	; keys, unless a stick or button disturbs them
	lda stick
	ora buttons
	bne .Ldone
	lda #$ff
	sta $dc02
	ldy #0                  ; number of a key: 8 * line + place, 1 more
	lda #$fe
	sta keep
.Lline:
	lda keep
	sta $dc00
	lda $dc01
	cmp #$ff
	bne .Lfound
	tya
	clc
	adc #8
	tay
	sec
	rol keep
	bcs .Lline
	ldy #0
	beq .Lkey
.Lfound:
	iny
	lsr
	bcs .Lfound
	cpy #16                 ; shift, by itself
	beq .Lnone
	cpy #53
	bne .Lkey
.Lnone:
	ldy #0
.Lkey:
	cpy held_key
	beq .Ldone
	sty held_key
	tya
	beq .Ldone
	clc
	adc #2
	jsr press
.Ldone:
	; the next look at the mouse is prepared: it needs its time
	lda #$c0
	sta $dc02
	lda #$40
	sta $dc00
	rts

; A: new, Y: old. A: how far, Y: what is old next time.
moved:
	sty high_old
	sta high_new
	sec
	sbc high_old
	and #$7f
	cmp #$40
	bcs 1f
	lsr
	beq 2f
	ldy high_new
	rts
1:	ora #$c0
	cmp #$ff
	beq 2f
	sec
	ror
	ldy high_new
	rts
2:	lda #0
	ldy high_old
	rts
; Moves the pointer by A.
go_x:
	ldx #0
	tay
	bpl 1f
	dex
1:	stx high_new
	clc
	adc mouse_x
	tay
	lda mouse_x+1
	adc high_new
	bmi .Lleft
	beq 2f
	cpy #64
	bcc 2f
	ldy #63
	lda #1
2:	sty mouse_x
	sta mouse_x+1
	rts
.Lleft:
	ldy #0
	tya
	beq 2b
go_y:
	tay
	bmi 1f
	clc
	adc mouse_y
	cmp #200
	bcc 2f
	lda #199
2:	sta mouse_y
	rts
1:	clc
	adc mouse_y
	bcs 2b
	lda #0
	beq 2b
; Something was pressed: 1 left, 2 right button, above that keys.
press:
	pha
	lda pr_in
	tay
	clc
	adc #1
	and #7
	cmp pr_out
	beq 1f                  ; no room for more
	sta pr_in
	pla
	sta pr_kind,y
	lda mouse_x
	sta pr_x,y
	lda mouse_x+1
	sta pr_xh,y
	lda mouse_y
	sta pr_y,y
	lda r_left
	sta pr_left,y
	rts
1:	pla
	rts
.section .zp.moved,"aw",@nobits
high_old: .fill 1
high_new: .fill 1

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
