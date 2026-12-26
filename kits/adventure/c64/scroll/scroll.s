; A wide room of multicolour dots that scrolls, below it the panel of the game. How it works and what was measured: README.md.
;
; Two bitmaps: A in the chip's bank 3 (dots $E000, colours $CC00; the panel is there too), B in bank 2 (dots $A000, colours $8C00, behind the
; cartridge's window: what is written there goes into the memory). Even columns of the room are shown from A, odd ones from B. While one
; is moved by the chip dot by dot, the other gets the picture for the next column. Colour RAM exists once: what changes in it is written
; when the beam has left the room.
;
; All that is written comes from programs that make.py puts into the cartridge, for each column and both ways: they touch only what changes.
;
; Interrupts (lines of the screen): 153 and 164 people get their lower halves, 170 the work, 194 panel, 251 end. The work has two levels:
; `step` decides about the next picture, in every picture, and changes what is seen. Below it, and interrupted by it, `builder` fills
; the other bitmap. The main program has what is left, and counts it.

.include "gen.inc"              ; banks of the cartridge, from make.py

LINE_WORK  = 170
LINE_AKSEL = 153                ; last line of the upper three sprites of Aksel
LINE_HERO  = 164
LINE_PANEL = 194
LINE_END   = 251
LEAD       = 5
LAST       = 327
MID        = 152                ; the middle of the screen
NEAR       = 8                  ; with so many left the other bitmap is made ready for the new way; who turns again before has lost nothing
FREE       = 8                  ; so far beyond it the hero walks before the room follows: after a turn there is time for the other bitmap
EDGE       = 31                 ; sprites' x of the first dot seen in 38 columns
POINTER    = 24                 ; number of its two sprites, behind those of the people
BLOCK_B    = 223                ; number of the first sprite in bank 2 ($B7C0)
STATS      = $6f00
LOG        = $7000              ; two bytes for each of the last 1024 pictures

.section .zp,"aw",@nobits
.globl ev, busy, below, hold, ready, late, miss, cam, col, front, dirp, demo, dir, speed, far, even, frame, hx, build
.globl s_cam, s_n, s_far, step_frames, idle, idle_seen, worst_mid, worst_col, worst_end, worst_build, overrun, mouse_x, mouse_y, is_pal, stat_nr
.globl s_buf, n
ev:	.fill 1
busy:	.fill 1         ; `step` is at work
below:	.fill 1         ; `builder` is at work
hold:	.fill 1         ; no work at all
ready:	.fill 1         ; the next picture's registers
late:	.fill 2         ; pictures in which the room had to wait for its other bitmap
miss:	.fill 1         ; pictures for which there were no new registers
cam:	.fill 2         ; first dot of the room that is seen
new:	.fill 2
target:	.fill 2
col:	.fill 1         ; its column
front:	.fill 1         ; 0: A is seen, 1: B
n:	.fill 1         ; place of the far layer in the bitmap that is seen
dirp:	.fill 1         ; way of the last movement: 1 or 255
dir:	.fill 1         ; where the hero is sent: 1, 0, 255
demo:	.fill 1         ; 1: walks by itself
demo_way: .fill 1
demo_wait: .fill 1
speed:	.fill 1         ; 0 to 4
far:	.fill 1         ; 1: the far layer moves
even:	.fill 1         ; which places the room may take: $fe or $ff
frame:	.fill 2
hx:	.fill 3         ; the hero's place, with a 256th
build:	.fill 1         ; the other bitmap is not done yet
part:	.fill 1         ; the next part of it
job:	.fill 1         ; changes with each new order
have_c:	.fill 1         ; the column for which it is, or will be
have_n:	.fill 1
have_way: .fill 1       ; 0 when the room moves to the right, 1 to the left
b_c:	.fill 1         ; the same, as `builder` began with it
b_n:	.fill 1
b_way:	.fill 1
b_job:	.fill 1
haste:	.fill 1         ; the other bitmap is made as fast as it can be, after a turn
gap:	.fill 1         ; so many dots the hero may still walk before the room follows, 255: more
quota:	.fill 1         ; parts that may still be done in this picture
mid:	.fill 1         ; the far layer moves in the bitmap that is seen: 1 there, 2 back
flip:	.fill 1
bank_now: .fill 1
u:	.fill 2         ; of `builder`
ub:	.fill 1
go:	.fill 2
t:	.fill 2
t2:	.fill 2
to:	.fill 2         ; of the main program
src:	.fill 2
rows:	.fill 1
pose:	.fill 1         ; of the hero, as it is seen
pose_new: .fill 1       ; as it is copied
pose_todo: .fill 1      ; parts of 192 bytes
hero_set: .fill 1
face:	.fill 1         ; 0 right, 1 left
walked:	.fill 2
last_flip: .fill 1
step_frames: .fill 1    ; pictures between the last two columns
build_from: .fill 1
idle:	.fill 2         ; counts what the main program has left, in 98 steps of the processor
idle_seen: .fill 2
idle_go: .fill 1
idle_frames: .fill 1
stat_nr: .fill 1        ; how often it was counted
stamp:	.fill 2
worst_col: .fill 2      ; steps of the processor for the colour RAM, all that comes between included
worst_mid: .fill 2
worst_end: .fill 1      ; line in which the colour RAM was ready, 256 and more: from 0 on
worst_build: .fill 1    ; pictures from the beginning of a bitmap to its end
overrun: .fill 1        ; pictures whose `step` was not done when the next one began
mouse_x: .fill 2
mouse_y: .fill 1
is_pal:	.fill 1
pot_x:	.fill 1
pot_y:	.fill 1
stick:	.fill 1
key:	.fill 1
key_old: .fill 1
logp:	.fill 2
s_cam:	.fill 2         ; what is seen now
s_n:	.fill 1
s_far:	.fill 1
s_buf:	.fill 1
num:	.fill 2
digit:	.fill 1

; ---------- start ----------
.section .boot,"ax",@progbits
reset:
	sei
	cld
	ldx #$ff
	txs
	lda #$27
	sta $01
	lda #$2f
	sta $00
	inx
	stx $d020
	stx $d011
	stx $d418
1:	lda copier,x            ; the rest from memory: the ROM under it goes away
	sta $0400,x
	inx
	bne 1b
	jmp $0400
copier:
	lda #$37
	sta $01
	lda #$87                ; 16 KB at $8000, its light on
	sta $de02
	lda #0
	sta $de00
	sta $22
	sta $24
	ldy #0
	lda #$80
	sta $23
	lda #$08
	sta $25
	ldx #$20                ; bank 0 has only its lower half
	stx $27
copy:
	lda ($22),y
	sta ($24),y
	iny
	bne copy
	inc $23
	inc $25
	lda $25
	cmp #$68
	beq done
	dec $27
	bne copy
	lda #1
	sta $de00
	lda #$80
	sta $23
	lda #$40
	sta $27
	bne copy
done:
	jmp begin

.section .vectors,"a",@progbits
	.short reset, reset, reset

.text
; ---------- programs of the cartridge ----------
; X: column, A: 0, 1: writes the far layer over the bare room, at either place; 2, 3: moves it from one place to the other, 3: back;
; 4: the screen's colours for this column, from two columns before or behind; 5: colour RAM, from one column before or behind.
; Twice, as `step` interrupts `builder`.
.macro RUN at, bank
	sta \bank
	lda #0
	sta \at+1
	txa
	asl
	asl
	rol \at+1
	asl
	rol \at+1
	ora \bank                ; 8 programs for each column
	clc
	adc #<prog_bank
	sta \at
	lda \at+1
	adc #>prog_bank
	sta \at+1
	ldy #0
	lda (\at),y
	sta \bank
	; PROGRAMS bytes behind the banks the lower halves of the addresses, as far behind these the upper ones
	jsr behind_\at
	pha
	jsr behind_\at
	sta \at+1
	pla
	sta \at
	lda \bank
	sta bank_now
	sta $de00
	jmp (\at)
behind_\at:
	clc
	lda \at
	adc #<PROGRAMS
	sta \at
	lda \at+1
	adc #>PROGRAMS
	sta \at+1
	lda (\at),y
	rts
.endm
run:
	RUN t, t2
run_below:
	RUN u, ub

; ---------- the other bitmap, in parts ----------
builder:
	lda quota
	beq 2f
	dec quota
	lda pose_todo
	beq 1f
	jsr pose_some
	jmp builder
1:	lda build
	beq 2f
	jsr build_some
	jmp builder
2:	rts

build_some:
	php
	sei                     ; the order may change at any moment
	lda have_c
	sta b_c
	lda have_n
	sta b_n
	lda have_way
	sta b_way
	lda job
	sta b_job
	lda part
	inc part
	plp
	asl
	pha
	jsr dots_of
	lda b_way               ; for each way 16 bytes: the addresses of at most 7 parts, then 0
	beq 1f
	lda #16
1:	sta ub
	pla
	ora ub
	tay
	lda (u),y
	sta go
	iny
	lda (u),y
	beq .Llast
	sta go+1
	jmp (go)
.Llast:
	lda #4
	ldx b_c
	jsr run_below
	lda far
	beq 1f
	lda b_n
	and #1
	ldx b_c
	jsr run_below
1:	php
	sei
	lda job
	cmp b_job
	bne 1f                  ; meanwhile something else is wanted
	lda #0
	sta build
	sta haste
	lda frame
	sec
	sbc build_from
	cmp worst_build
	bcc 1f
	sta worst_build
1:	plp
	rts

; The bank with the dots for column b_c, and in `u` the list of its programs.
dots_of:
	ldx b_c
	lda far
	beq 1f
	lda far_lists_lo,x
	sta u
	lda far_lists_hi,x
	sta u+1
	lda far_bank,x
	jmp 2f
1:	lda plain_lists_lo,x
	sta u
	lda plain_lists_hi,x
	sta u+1
	lda plain_bank,x
2:	sta bank_now
	sta $de00
	rts

; ---------- the work for one picture ----------
; The time since start_clock in steps of the processor: A, X. CIA 2 counts down.
start_clock:
	jsr read_clock
	sta stamp
	stx stamp+1
	rts
read_clock:
	ldx $dd05
	lda $dd04
	cpx $dd05
	bne read_clock
	rts
stop_clock:
	jsr read_clock
	sta t
	stx t+1
	sec
	lda stamp
	sbc t
	tay
	lda stamp+1
	sbc t+1
	tax
	tya
	rts

; Where everything is in the next picture.
step:
	inc frame
	bne 1f
	inc frame+1
1:	lda idle_go
	beq 1f
	dec idle_frames
	bne 1f
	lda #0
	sta idle_go
1:	jsr input
	jsr walk
	; the room follows the hero, at most two dots in a picture, and only the way that he walks
	ldx face
	sec
	lda hx+1
	sbc behind,x
	sta target
	lda hx+2
	sbc #0
	sta target+1
	bcs 1f
	lda #0
	sta target
	sta target+1
1:	lda target+1
	cmp #>LAST
	bcc 1f
	lda target
	cmp #<LAST
	bcc 1f
	lda #<LAST
	sta target
1:	lda #0
	sta gap
	lda target
	and even
	sta target
	sec
	sbc cam
	tay
	lda target+1
	sbc cam+1
	bmi .Lleft
	ldx face
	bne .Lsame
	cmp #0
	bne .Lright2
	tya
	beq .Lsame
	cpy #3
	bcc 1f
.Lright2:
	ldy #2
1:	tya
	clc
	adc cam
	sta new
	lda cam+1
	adc #0
	sta new+1
	lda #1
	sta dirp
	bne .Lmoved
.Lleft:
	ldx face
	beq .Lsame
	cmp #$ff
	bne 3f
	cpy #$fe
	bcs 1f
3:	ldy #$fe
1:	tya
	clc
	adc cam
	sta new
	lda cam+1
	sbc #0
	sta new+1
	lda #255
	sta dirp
	bne .Lmoved
.Lsame:	; Y, A: how far the room is from where it should be
	cmp #0
	beq 1f
	cmp #$ff
	bne 2f
	tya
	eor #$ff
	clc
	adc #1
	bne 3f
2:	lda #255
	bne 3f
1:	tya
3:	sta gap
	lda cam
	sta new
	lda cam+1
	sta new+1
.Lmoved:
	lda #0
	sta flip
	lda new+1
	lsr
	lda new
	ror
	lsr
	lsr
	cmp col
	beq .Lin
	; the next column: its bitmap must be ready
	ldx build
	bne .Lwait
	cmp have_c
	bne .Lwait
	; what was seen until now is what the way back needs
	ldx col
	stx have_c
	sta col
	inc flip
	lda have_n
	ldx n
	stx have_n
	sta n
	inc job
	lda frame
	tax
	sec
	sbc last_flip
	sta step_frames
	stx last_flip
	jmp .Lin
.Lwait:
	inc late
	bne 1f
	inc late+1
1:	; stays at the edge of its column
	lda dirp
	bmi 1f
	lda new
	ora #7
	and even
	sec
	sbc #8
	jmp 2f
1:	lda new
	and #$f8
	clc
	adc #8
2:	sta new                 ; the high byte: that of the old place
	lda cam+1
	sta new+1
.Lin:
	lda new
	sta cam
	lda new+1
	sta cam+1
	lsr
	lda cam
	ror
	lsr
	ldx far
	beq 3f
	cmp n
	beq 3f
	ldx #1
	bcs 1f
	inx
1:	stx mid
3:	sta n
	lda col
	and #1
	sta front
	jsr stage
	lda #1
	sta ready
	lda flip
	beq .Lkeep
1:	lda $d011               ; the chip reads the colours of the last row in line 187
	bmi 2f
	lda $d012
	cmp #188
	bcs 2f
	cmp #100
	bcs 1b
2:	jsr start_clock
	ldx col
	lda #5
	jsr run
	lda $d011
	asl
	lda $d012
	bcs 1f
	cmp #100                ; before line 256 counts as 0, in the next picture as 128 and more
	bcc 3f
	lda #0
	beq 1f
3:	ora #$80
1:	cmp worst_end
	bcc 1f
	sta worst_end
1:	jsr stop_clock
	cpx worst_col+1
	bcc .Lkeep
	bne 1f
	cmp worst_col
	bcc .Lkeep
1:	stx worst_col+1
	sta worst_col
.Lkeep:
	lda mid
	beq 1f
	jsr move_far
1:	; what the other bitmap should have: the next column of this way
	ldx speed
	lda quotas,x
	ldy haste
	beq 1f
	lda #255
1:	sta quota
	ldy face
	lda col
	clc
	adc ways,y
	cmp #COLUMNS-39
	bcs .Lnone              ; also for 255
	tax
	asl
	cpy #0
	beq 1f
	ora #1
1:	cpx have_c
	bne 2f
	pha
	lda far
	cmp #1
	pla
	bcc .Lnone
	cmp have_n
	beq .Lnone
2:	cpy have_way            ; A: the new have_n, X: have_c
	beq 3f
	ldy gap
	cpy #NEAR+1
	bcs .Lnone
	inc haste
	ldy #255
	sty quota
3:	stx have_c
	sta have_n
	lda face
	sta have_way
	lda #0
	sta part
	inc job
	lda #1
	sta build
	lda frame
	sta build_from
.Lnone:
	rts
quotas:	.byte 1, 2, 2, 3, 255    ; for the speeds; each of the 8 parts must come before the next column
ways:	.byte 1, 255
behind:	.byte MID+FREE, MID-FREE

; The beam has left the far layer, and comes back to it in the next picture.
move_far:
	jsr start_clock
	ldx col
	lda mid
	clc
	adc #1
	jsr run
	lda #0
	sta mid
	jsr stop_clock
	cpx worst_mid+1
	bcc 1f
	bne 2f
	cmp worst_mid
	bcc 1f
2:	stx worst_mid+1
	sta worst_mid
1:	rts

; ---------- the hero ----------
walk:
	lda dir
	bne 1f
	jmp .Lstand
1:	ldx speed
	cmp #1
	bne .Lgo_left
	lda #0
	sta face
	clc
	lda hx
	adc pace_lo,x
	sta hx
	lda hx+1
	adc pace_hi,x
	sta hx+1
	bcc 1f
	inc hx+2
1:	lda hx+2                ; as far as 616
	cmp #>616
	bcc .Lstep
	lda hx+1
	cmp #<616
	bcc .Lstep
	lda #<616
	sta hx+1
	lda #0
	sta dir
	beq .Lstep
.Lgo_left:
	lda #1
	sta face
	sec
	lda hx
	sbc pace_lo,x
	sta hx
	lda hx+1
	sbc pace_hi,x
	sta hx+1
	bcs 1f
	dec hx+2
1:	lda hx+2
	bne .Lstep
	lda hx+1
	cmp #24
	bcs .Lstep
	lda #24
	sta hx+1
	lda #0
	sta dir
.Lstep:
	; a picture for every 7.5 dots
	clc
	lda walked
	adc pace_lo,x
	sta walked
	lda walked+1
	adc pace_hi,x
	sta walked+1
	asl
	cmp #15
	bcc 1f
	sbc #15
	lsr
	sta walked+1
	inc walk_nr
1:	lda walk_nr
	and #7
	ldx face
	beq .Lpose
	ora #8
	bne .Lpose
.Lstand:
	lda #16
	clc
	adc face
.Lpose:
	ldx pose_todo
	bne 1f
	cmp pose
	beq 1f
	sta pose_new
	lda #2
	sta pose_todo
1:	rts
walk_nr: .byte 0
; Dots in a picture, for speeds 0 to 4: half, 1, 60 a second as in the game (PAL 1.2; NTSC 1), 1.5, 2
pace_lo: .byte 128, 0, 51, 128, 0
pace_hi: .byte 0, 1, 1, 1, 2

; Half of the hero's new picture into the set that is not seen, for both banks of the chip.
pose_some:
	lda #SPRITES_IN
	sta bank_now
	sta $de00
	ldx pose_todo
	dex
	lda part_lo,x
	sta u
	lda #0
	sta u+1
	ldx pose_new
	clc
	lda pose_lo,x
	adc u
	sta .Lp+1
	lda pose_hi,x
	adc u+1
	sta .Lp+2
	; the set that is not seen: 0 or 384
	lda hero_set
	eor #1
	tax
	clc
	lda u
	adc set_lo,x
	sta .Lq+1
	lda u+1
	adc set_hi,x
	ora #$c0
	sta .Lq+2
	and #$3f
	tay
	lda .Lq+1
	clc
	adc #$c0
	sta .Lr+1
	tya
	adc #$b7
	sta .Lr+2
	ldy #0
.Lp:	lda $8000,y
.Lq:	sta $c000,y
.Lr:	sta $b7c0,y
	iny
	cpy #192
	bne .Lp
	php
	sei                     ; `step` may order the next one at any moment
	dec pose_todo
	bne 1f
	lda pose_new
	sta pose
	lda hero_set
	eor #1
	sta hero_set
1:	plp
	rts
part_lo: .byte 0, 192
set_lo:	.byte 0, 128
set_hi:	.byte 0, 1

; ---------- what the next picture consists of ----------
stage:
	lda cam
	sta nx_cam
	and #7
	eor #7
	ora #$10                ; four colours, 38 columns
	sta nx_16
	lda cam+1
	sta nx_cam+1
	lda n
	sta nx_n
	lda front
	sta nx_front
	lda #0
	sta nx_xh
	sta nx_on
	; the hero in sprites 1 to 3
	ldx pose
	lda hx+1
	sta t
	lda hx+2
	sta t+1
	lda pose_dx,x
	ldx #0
	jsr put_x
	; Aksel in 4 to 6, at 420 dots
	lda #<420
	sta t
	lda #>420
	sta t+1
	ldx #0
	lda frame
	and #32
	beq 1f
	inx
1:	lda aksel_dx,x
	ldx #3
	jsr put_x
	; numbers of their sprites
	lda hero_set
	beq 1f
	lda #6
1:	ldx front
	beq 1f
	clc
	adc #BLOCK_B
1:	sta nx_h
	lda frame
	and #32                 ; he talks
	beq 1f
	lda #6
1:	clc
	adc #12
	ldx front
	beq 1f
	clc
	adc #BLOCK_B
1:	sta nx_a
	lda #0
	sta t+1
	lda pose                ; six colours each
	asl
	sta t
	asl
	adc t
	sta nx_hc
	lda #18*6
	sta t
	lda frame
	and #32
	beq 1f
	lda #6
1:	clc
	adc t
	sta nx_ac
	rts
; Three sprites of somebody at t; A: from there to the left edge. X: the first of the three.
put_x:
	ldy #0
	clc
	adc t
	sta t
	lda t+1
	adc #$ff                ; dx is below 0
	sta t+1
	sec
	lda t
	sbc cam
	sta t
	lda t+1
	sbc cam+1
	sta t+1
	clc
	lda t
	adc #EDGE
	sta t
	bcc 1f
	inc t+1
1:	; 12, 0 and 24 dots from there
2:	lda t
	clc
	adc three,y
	sta t2
	lda t+1
	adc #0
	sta t2+1
	beq 3f
	cmp #1
	bne 4f                  ; left of the screen, or far to the right
	lda t2
	cmp #88                 ; 344
	bcs 4f
	lda bits,x
	ora nx_xh
	sta nx_xh
	bne 5f
3:	lda t2
	cmp #8
	bcc 4f
5:	lda bits,x
	ora nx_on
	sta nx_on
	lda t2
	sta nx_x,x
4:	inx
	iny
	cpy #3
	bne 2b
	rts
three:	.byte 12, 0, 24
bits:	.byte 2, 4, 8, 16, 32, 64
.globl c_x
nx_x:	.fill 6
nx_xh:	.fill 1
nx_on:	.fill 1
nx_16:	.fill 1
nx_front: .fill 1
nx_h:	.fill 1
nx_a:	.fill 1
nx_hc:	.fill 1
nx_ac:	.fill 1
nx_cam:	.fill 2
nx_n:	.fill 1
c_x:	.fill 6         ; the same, as it is seen
c_xh:	.fill 1
c_on:	.fill 1
c_16:	.fill 1
c_front: .fill 1
c_h:	.fill 1
c_a:	.fill 1
c_hc:	.fill 1
c_ac:	.fill 1
c_cam:	.fill 2
c_n:	.fill 1

; ---------- interrupts ----------
irq:
	cld
	lda #1
	sta $d019
	ldx ev
	inc ev
	inc ev
	lda ev_at,x
	sta .Lj+1
	lda ev_at+1,x
	sta .Lj+2
.Lj:	jmp $ffff
ev_at:	.short e_aksel, e_hero, e_work, e_panel, e_end
nmi:	rti
leave:
	pla
	tay
	pla
	tax
	pla
	rti

e_work:
	lda #LINE_PANEL-LEAD
	sta $d012
	lda hold
	bne leave
	lda busy
	beq 1f
	inc overrun
	jmp leave
1:	inc busy
	lda bank_now
	pha
	cli
	jsr step
	sei
	dec busy
	lda below
	bne 1f                  ; it goes on where it was
	inc below
	cli
	jsr builder
	sei
	dec below
1:	pla
	sta bank_now
	sta $de00
	jmp leave

; The next sprites' lines are set while the upper ones are still drawn; numbers in the last line of these, then colours. These must come
; when the beam has drawn that line of the sprites, and before it draws the next: for somebody in the right half later.
e_aksel:
	lda #LINE_HERO-LEAD
	sta $d012
	lda #LINE_AKSEL
	sta $d009
	sta $d00b
	sta $d00d
1:	cmp $d012
	bne 1b
a1:	lda #0
a1t:	sta $cffc
a2:	lda #0
a2t:	sta $cffd
a3:	lda #0
a3t:	sta $cffe
a_rest:	ldx #2
1:	dex
	bne 1b
a4:	lda #0
	sta $d02b
a5:	lda #0
	sta $d02c
a6:	lda #0
	sta $d02d
	jmp leave
e_hero:
	lda #LINE_WORK
	sta $d012
	lda #LINE_HERO
	sta $d003
	sta $d005
	sta $d007
1:	cmp $d012
	bne 1b
h1:	lda #0
h1t:	sta $cff9
h2:	lda #0
h2t:	sta $cffa
h3:	lda #0
h3t:	sta $cffb
h_rest:	ldx #2
1:	dex
	bne 1b
h4:	lda #0
	sta $d028
h5:	lda #0
	sta $d029
h6:	lda #0
	sta $d02a
	jmp leave

e_panel:
	lda #LINE_END
	sta $d012
	lda #LINE_PANEL
1:	cmp $d012
	bne 1b
	ldx #9                  ; to the right edge of the line
2:	dex
	bne 2b
	nop
	lda #$08                ; two colours, 40 columns, no shift
	sta $d016
	lda #$3c
	sta $dd00               ; the first row of the panel is in both banks, so this has time
	jmp leave

e_end:
	lda #LINE_AKSEL-LEAD
	sta $d012
	lda #0
	sta ev
	lda ready
	bne 1f
	lda hold
	bne 2f
	inc miss
	jmp 2f
1:	ldx #c_x-nx_x-1
1:	lda nx_x,x
	sta c_x,x
	dex
	bpl 1b
	lda #0
	sta ready
2:	lda c_16
	sta $d016
	lda #$3c
	ldx c_front
	stx s_buf
	beq 1f
	lda #$3d
1:	sta $dd00
	lda #$cf
	cpx #0
	beq 1f
	lda #$8f
1:	sta a1t+2
	sta a2t+2
	sta a3t+2
	sta h1t+2
	sta h2t+2
	sta h3t+2
	lda c_x
	sta $d002
	lda c_x+1
	sta $d004
	lda c_x+2
	sta $d006
	lda c_x+3
	sta $d008
	lda c_x+4
	sta $d00a
	lda c_x+5
	sta $d00c
	lda #LINE_HERO-21
	sta $d003
	sta $d005
	sta $d007
	lda #LINE_AKSEL-21
	sta $d009
	sta $d00b
	sta $d00d
	; numbers of the upper halves, in the screen that is seen
	cpx #0
	bne .Lb
	ldy c_h
	sty $cff9
	iny
	sty $cffa
	iny
	sty $cffb
	ldy c_a
	sty $cffc
	iny
	sty $cffd
	iny
	sty $cffe
	jmp .Lc
.Lb:	ldy c_h
	sty $8ff9
	iny
	sty $8ffa
	iny
	sty $8ffb
	ldy c_a
	sty $8ffc
	iny
	sty $8ffd
	iny
	sty $8ffe
.Lc:	iny
	sty a1+1
	iny
	sty a2+1
	iny
	sty a3+1
	ldy c_h
	iny
	iny
	iny
	sty h1+1
	iny
	sty h2+1
	iny
	sty h3+1
	ldx c_hc
	lda pose_colours,x
	sta $d028
	lda pose_colours+1,x
	sta $d029
	lda pose_colours+2,x
	sta $d02a
	lda pose_colours+3,x
	sta h4+1
	lda pose_colours+4,x
	sta h5+1
	lda pose_colours+5,x
	sta h6+1
	ldx c_ac
	lda pose_colours,x
	sta $d02b
	lda pose_colours+1,x
	sta $d02c
	lda pose_colours+2,x
	sta $d02d
	lda pose_colours+3,x
	sta a4+1
	lda pose_colours+4,x
	sta a5+1
	lda pose_colours+5,x
	sta a6+1
	; when their colours change
	lda c_xh
	and #$04
	cmp #1
	bcs 1f
	lda c_x+1
	cmp #160
1:	ldy #2
	bcc 1f
	ldy right_half
1:	sty h_rest+1
	lda c_xh
	and #$20
	cmp #1
	bcs 1f
	lda c_x+4
	cmp #160
1:	ldy #2
	bcc 1f
	ldy right_half
1:	sty a_rest+1
	; the pointer
	lda mouse_x
	clc
	adc #23
	sta $d000
	sta $d00e
	lda mouse_x+1
	adc #0
	beq 1f
	lda #$81
1:	ora c_xh
	sta $d010
	lda mouse_y
	clc
	adc #49
	sta $d001
	sta $d00f
	lda c_on
	ora #$81
	sta $d015
	; what was seen, for tests: place, late ones, whether there was something new
	lda c_cam
	sta s_cam
	ldy #0
	sta (logp),y
	iny
	lda c_cam+1
	sta s_cam+1
	asl
	asl
	asl
	asl
	sta t3
	lda late
	and #15
	ora t3
	sta (logp),y
	lda c_n
	sta s_n
	lda far
	sta s_far
	clc
	lda logp
	adc #2
	sta logp
	bcc 1f
	inc logp+1
	lda logp+1
	cmp #>(LOG+2048)
	bne 1f
	lda #>LOG
	sta logp+1
.globl e_seen
e_seen:
1:	jmp leave
t3:	.byte 0
right_half: .byte 5     ; NTSC, whose lines are longer; PAL: 4

; ---------- mouse in port 1, joystick in port 2, keys ----------
input:
	lda $d419
	ldy pot_x
	jsr moved
	sty pot_x
	cmp #0
	beq 1f
	jsr go_x
1:	lda $d41a
	ldy pot_y
	jsr moved
	sty pot_y
	eor #$ff
	clc
	adc #1
	beq 1f
	jsr go_y
1:	; joystick
	lda #0
	sta $dc02
	lda $dc00
	eor #$ff
	and #$1f
	sta stick
	; keys: one for each line of the matrix is enough here
	lda #$ff
	sta $dc02
	ldx #KEYS-1
1:	lda key_line,x
	sta $dc00
	lda $dc01
	and key_bit,x
	beq 2f
	dex
	bpl 1b
	ldx #255
2:	stx key
	lda #$c0                ; the mouse is asked next time
	sta $dc02
	lda #$40
	sta $dc00
	lda stick
	and #$10
	beq .Lwalk
	; with fire the stick moves the pointer
	lda stick
	lsr
	bcc 1f
	pha
	lda #$fe
	jsr go_y
	pla
1:	lsr
	bcc 1f
	pha
	lda #2
	jsr go_y
	pla
1:	lsr
	bcc 1f
	pha
	lda #$fe
	jsr go_x
	pla
1:	lsr
	bcc .Lkeys
	lda #2
	jsr go_x
	jmp .Lkeys
.Lwalk:
	ldy #0
	lda stick
	and #4
	bne 1f
	lda key
	bne 2f
1:	ldy #255
2:	lda stick
	and #8
	bne 1f
	lda key
	cmp #1
	bne 2f
1:	ldy #1
2:	lda demo
	beq 1f
	cpy #0
	beq .Lkeys              ; it goes on by itself until somebody moves the stick
	lda #0
	sta demo
1:	sty dir
.Lkeys:
	lda key
	cmp key_old
	beq .Lauto
	sta key_old
	tax
	bmi .Lauto
	cmp #2
	bcc .Lauto
	bne 1f
	lda demo
	eor #1
	sta demo
	lda #0
	sta dir
	jmp .Lauto
1:	cmp #3
	bne 1f
	lda want_far            ; the main program draws everything anew
	eor #1
	sta want_far
	jmp .Lauto
1:	cmp #4
	bne 1f
	lda even
	eor #1
	sta even
	jmp .Lauto
1:	sec
	sbc #5
	sta speed
.Lauto:
	lda demo
	beq 3f
	lda demo_wait
	beq 1f
	dec demo_wait
	bne 3f
	lda demo_way
	sta dir
	rts
1:	lda dir                 ; stands: he is there. After a moment back
	bne 3f
	lda demo_way
	eor #$fe                ; 1 and 255
	sta demo_way
	lda #50
	sta demo_wait
3:	rts
KEYS = 10
; A, D, space, P, F, 1 to 5
key_line: .byte $fd, $fb, $7f, $df, $fb, $7f, $7f, $fd, $fd, $fb
key_bit:  .byte $04, $04, $10, $02, $20, $01, $08, $01, $08, $01
.globl want_far
want_far: .byte 1

; A: new, Y: old. A: how far, Y: what is old next time.
moved:
	sty t
	sta t2
	sec
	sbc t
	and #$7f
	cmp #$40
	bcs 1f
	lsr
	beq 2f
	ldy t2
	rts
1:	ora #$c0
	cmp #$ff
	beq 2f
	sec
	ror
	ldy t2
	rts
2:	lda #0
	ldy t
	rts
go_x:
	ldx #0
	tay
	bpl 1f
	dex
1:	stx t2
	clc
	adc mouse_x
	tay
	lda mouse_x+1
	adc t2
	bmi 3f
	beq 2f
	cpy #64
	bcc 2f
	ldy #63
	lda #1
2:	sty mouse_x
	sta mouse_x+1
	rts
3:	ldy #0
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

; ---------- the main program ----------
begin:
	ldx #$ff
	txs
	lda #0
	tax
1:	sta $02,x
	inx
	cpx #$fe
	bne 1b
	ldx #chip_end-chip-2
1:	ldy chip,x
	lda chip+1,x
	sta $d000,y
	dex
	dex
	bpl 1b
	jsr draw_panel
	jsr load_people
	lda #1
	sta far
	sta demo
	sta demo_wait
	sta demo_way
	sta dirp
	lda #2
	sta speed
	lda #$fe
	sta even
	lda #40
	sta hx+1
	lda #16
	sta pose
	lda #180
	sta mouse_x
	lda #60
	sta mouse_y
	lda #255
	sta key_old
	lda #<LOG
	sta logp
	lda #>LOG
	sta logp+1
	lda $d419
	sta pot_x
	lda $d41a
	sta pot_y
	inc hold
	; interrupts: none but those of the picture; both timers of CIA 2 are free
	lda #$7f
	sta $dc0d
	sta $dd0d
	lda $dc0d
	lda $dd0d
	lda #$ff
	sta $dd04
	sta $dd05
	lda #$11
	sta $dd0e
	lda #$3f
	sta $dd02
	lda #$3c
	sta $dd00
	lda #0
	sta $dc03
	lda #<irq
	sta $0314
	lda #>irq
	sta $0315
	lda #<nmi
	sta $0318
	lda #>nmi
	sta $0319
	; PAL or NTSC: how far does it count beyond line 256
1:	bit $d011
	bpl 1b
	lda #0
2:	cmp $d012
	bcs 3f
	lda $d012
3:	bit $d011
	bmi 2b
	cmp #$20
	bcc 1f
	inc is_pal
	dec right_half
	bcs 2f
1:	lda #0                  ; 60 dots a second: one in a picture
	sta pace_lo+2
2:	jsr draw_all
	jsr stage
	inc ready
	lda #LINE_END
	sta $d012
	lda #8
	sta ev
	lda #$38
	sta $d018
	lda #$3b
	sta $d011
	lda #1
	sta $d019
	sta $d01a
	dec hold
	cli

forever:
	; counts in steps of 98 how much time is left in so many pictures
	lda want_far
	cmp far
	beq 1f
	jsr other_far
1:	lda #0
	sta idle
	sta idle+1
	ldx #50
	lda is_pal
	bne 1f
	ldx #57
1:	stx idle_frames
	lda frame               ; begins with the work of a picture
2:	cmp frame
	beq 2b
	inc idle_go
count:	; 98 steps
	inc idle
	bne 1f
	inc idle+1
	jmp 2f                  ; hardly ever
1:	nop
2:	ldx #15
3:	dex
	bne 3b
	nop
	nop
	nop
	lda idle_go
	bne count
	lda idle
	sta idle_seen
	lda idle+1
	sta idle_seen+1
	; for the test: the last 32 of these, with the place of the room
	lda stat_nr
	and #31
	asl
	asl
	tax
	lda idle
	sta STATS,x
	lda idle+1
	sta STATS+1,x
	lda cam
	sta STATS+2,x
	lda cam+1
	sta STATS+3,x
	inc stat_nr
	jsr tell
	jmp forever

; With or without the far layer: everything anew.
other_far:
	inc hold
1:	lda busy
	ora below
	bne 1b
	lda want_far
	sta far
	ldx #$fe
	cmp #0
	bne 1f
	inx
1:	stx even
	jsr draw_all
	jsr stage
	inc ready
	dec hold
	rts

; Both bitmaps for the place where the room is, and its colours, without hurry.
draw_all:
	lda cam
	and even
	sta cam
	lda cam+1
	lsr
	lda cam
	ror
	lsr
	sta n
	sta b_n
	lsr
	sta col
	sta b_c
	and #1
	sta front
	jsr draw_one
	; the other one: the next column, or the last one. From now on it always has a neighbour, or parts of both.
	ldx col
	inx
	cpx #COLUMNS-39
	bcc 1f
	dex
	dex
1:	stx b_c
	stx have_c
	txa
	asl
	sta b_n
	sta have_n
	jsr draw_one
	lda #0
	sta build
	sta haste
	sta mid
	inc job
	; colour RAM
	lda col
	ldx #>COLOUR_AT
	ldy #<COLOUR_AT
	jsr place_colours
	lda #$00
	sta to
	lda #$d8
	sta to+1
	jmp copy_colours

; Column b_c in its bitmap, the far layer at b_n.
draw_one:
	jsr dots_of
	ldx b_c
	lda far
	beq 1f
	lda far_dots_lo,x
	ldy far_dots_hi,x
	jmp 2f
1:	lda plain_dots_lo,x
	ldy plain_dots_hi,x
2:	sta src
	sty src+1
	jsr which
	and #$e0
	sta to+1
	lda #0
	sta to
	lda #18
	sta rows
3:	ldy #0
1:	lda (src),y
	sta (to),y
	iny
	bne 1b
	inc src+1
	inc to+1
2:	lda (src),y
	sta (to),y
	iny
	cpy #64
	bne 2b
	clc
	lda src
	adc #<(STRIDE-256)
	sta src
	lda src+1
	adc #>(STRIDE-256)
	sta src+1
	clc
	lda to
	adc #64
	sta to
	bcc 5f
	inc to+1
5:	dec rows
	bne 3b
	lda b_c
	ldx #>SCREEN_AT
	ldy #<SCREEN_AT
	jsr place_colours
	jsr which
	and #$cc
	sta to+1
	lda #0
	sta to
	jsr copy_colours
	lda far
	beq 6f
	lda b_n
	and #1
	ldx b_c
	jmp run_below
6:	rts
; For the upper halves of addresses in the bitmap of b_c: $E000 and $A000, $CC00 and $8C00 differ in one bit.
which:
	lda b_c
	lsr
	lda #$ff
	bcc 1f
	lda #$bf
1:	rts
; `src`: X, Y and A more
place_colours:
	sty src
	stx src+1
	clc
	adc src
	sta src
	bcc 1f
	inc src+1
1:	rts
; 18 rows of 40 out of rows of the whole room
copy_colours:
	lda #SPRITES_IN
	sta bank_now
	sta $de00
	lda #18
	sta rows
1:	ldy #39
2:	lda (src),y
	sta (to),y
	dey
	bpl 2b
	clc
	lda src
	adc #COLUMNS
	sta src
	bcc 3f
	inc src+1
	clc
3:	lda to
	adc #40
	sta to
	bcc 4f
	inc to+1
4:	dec rows
	bne 1b
	rts

; Dots and colours of the panel, its first row for the other bank too; bank 2 of the cartridge begins with them.
draw_panel:
	lda #SPRITES_IN
	sta bank_now
	sta $de00
	ldx #0
1:	lda PANEL_AT,x
	sta $f680,x
	sta $b680,x
	lda PANEL_AT+$100,x
	sta $f780,x
	lda PANEL_AT+$200,x
	sta $f880,x
	lda PANEL_AT+$300,x
	sta $f980,x
	lda PANEL_AT+$400,x
	sta $fa80,x
	lda PANEL_AT+$500,x
	sta $fb80,x
	lda PANEL_AT+$600,x
	sta $fc80,x
	lda PANEL_AT+$700,x
	sta $fd80,x
	lda PANEL_AT+$7c0,x
	sta $fe40,x
	lda PANEL_COLOURS,x
	sta $ced0,x
	lda PANEL_COLOURS+24,x
	sta $cee8,x
	inx
	bne 1b
	ldx #63
1:	lda PANEL_AT+$100,x
	sta $b780,x
	dex
	bpl 1b
	ldx #39
1:	lda PANEL_COLOURS,x
	sta $8ed0,x
	dex
	bpl 1b
	rts

; Hero and Aksel (both his pictures) and the pointer, for both banks.
load_people:
	lda #SPRITES_IN
	sta bank_now
	sta $de00
	lda #16
	sta pose_new
	lda #2
	sta pose_todo
1:	jsr pose_some
	lda pose_todo
	bne 1b
	ldx #0
1:	lda AKSEL_AT,x
	sta $c300,x
	sta $bac0,x
	lda AKSEL_AT+$100,x
	sta $c400,x
	sta $bbc0,x
	lda AKSEL_AT+$200,x
	sta $c500,x
	sta $bcc0,x
	inx
	bne 1b
	ldx #127
1:	lda POINTER_AT,x
	sta $c600,x
	sta $bdc0,x
	dex
	bpl 1b
	lda #POINTER
	sta $cff8
	lda #POINTER+1
	sta $cfff
	lda #BLOCK_B+POINTER
	sta $8ff8
	lda #BLOCK_B+POINTER+1
	sta $8fff
	rts
; border, ground, sprites: size, before the dots, colours (own of the pointer: yellow, black behind it), four colours of 1 to 6
chip:	.byte $20, 0, $21, 0, $15, 0, $17, 0, $1b, 0, $1c, $7e, $1d, 0, $25, 0, $26, 10, $27, 7, $2e, 0, $11, 0
chip_end:

; Numbers in the panel: speed, pictures for a column, late ones, time that is left.
tell:
	ldx speed
	inx
	stx num
	lda #0
	sta num+1
	lda #<(PANEL_NUMBERS+0)
	ldx #>(PANEL_NUMBERS+0)
	ldy #1
	jsr number
	lda step_frames
	sta num
	lda #0
	sta num+1
	lda #<(PANEL_NUMBERS+320)
	ldx #>(PANEL_NUMBERS+320)
	ldy #3
	jsr number
	lda late
	sta num
	lda late+1
	sta num+1
	lda #<(PANEL_NUMBERS+640)
	ldx #>(PANEL_NUMBERS+640)
	ldy #4
	jsr number
	lda idle_seen
	sta num
	lda idle_seen+1
	sta num+1
	jsr by_ten              ; hundredths
	jsr by_ten
	lda #<(PANEL_NUMBERS+960)
	ldx #>(PANEL_NUMBERS+960)
	ldy #3
number:	; `num` in Y places that end to the left of A, X
	sta to
	stx to+1
	sty digit
1:	jsr by_ten
	asl
	asl
	asl
	tax
	sec
	lda to
	sbc #8
	sta to
	bcs 2f
	dec to+1
2:	ldy #0
3:	lda digits,x
	sta (to),y
	inx
	iny
	cpy #8
	bne 3b
	dec digit
	bne 1b
	rts
; num / 10, A: the rest
by_ten:
	lda #0
	ldx #16
1:	asl num
	rol num+1
	rol
	cmp #10
	bcc 2f
	sbc #10
	inc num
2:	dex
	bne 1b
	rts

.include "gen.s"
