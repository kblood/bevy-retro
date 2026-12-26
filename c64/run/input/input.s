; A 1351 mouse in port 1 and a joystick in port 2, for the C64. Assembled with ca65 (cc65). See README.md.
;
; Call _ri_init once, _ri_poll once in every picture (from the raster interrupt), and _ri_select as the last thing of that interrupt,
; after whatever else has touched $DC00 (a keyboard scan, say). The sound chip measures the mouse all the time, on the port that
; bits 6 and 7 of $DC00 choose; it needs that choice to stand for a while before its numbers are good, so it is made at the end of one
; picture for the reading in the next.

        .export _ri_init, _ri_poll, _ri_select
        .export _ri_x, _ri_y, _ri_buttons, _ri_pressed, _ri_joy

; A test may put other addresses here and write what a mouse and a stick would (ca65 -D, all four or none).
.ifndef RI_POTX
RI_POTX = $d419
RI_POTY = $d41a
RI_PORTA = $dc00        ; read: the stick in port 2
RI_PORTB = $dc01        ; read: port 1, where the mouse has its buttons
.endif

PORT1   = $7f           ; bit 6 set, bit 7 clear: the sound chip measures port 1. No key is disturbed by it.

.data
_ri_x:       .word 160  ; 0..319
_ri_y:       .byte 100  ; 0..199
_ri_buttons: .byte 0    ; held now: bit 4 left, bit 0 right
_ri_pressed: .byte 0    ; went down since the program last cleared it, same bits
_ri_joy:     .byte 0    ; held now: 1 up, 2 down, 4 left, 8 right, 16 fire
old:         .byte 0, 0 ; the mouse's counters as they were last believed
settle:      .byte 2    ; readings still to be thrown away

.bss
new:    .res 1

.code
_ri_init:
        lda #$ff
        sta $dc02
        lda #0
        sta $dc03
        sta _ri_buttons
        sta _ri_pressed
        sta _ri_joy
        lda #2
        sta settle
_ri_select:
        lda #PORT1
        sta $dc00
        rts

_ri_poll:
        lda settle
        beq @mouse
        dec settle
        lda RI_POTX
        sta old
        lda RI_POTY
        sta old+1
        jmp @buttons
@mouse: lda RI_POTX
        ldx #0
        jsr moved
        jsr go_x
        lda RI_POTY
        ldx #1
        jsr moved
        eor #$ff                ; the mouse counts up when it goes up, the screen counts down
        clc
        adc #1
        jsr go_y
@buttons:
        ; with no line of the keyboard pulled, port 1 shows the mouse alone
        lda #$ff
        sta $dc00
@again: lda RI_PORTB
        cmp RI_PORTB
        bne @again
        eor #$ff
        and #$11
        tax
        eor _ri_buttons         ; what changed ...
        stx _ri_buttons
        and _ri_buttons         ; ... and is down now
        ora _ri_pressed
        sta _ri_pressed
        lda RI_PORTA
        eor #$ff
        and #$1f
        sta _ri_joy
        rts

; A: the counter as it is now, X: which. The 1351 counts in bits 1 to 6, modulo 64, and bit 0 is noise: the way since the last
; reading is the difference modulo 128, halved. A step of one up or down is noise and is not believed. Returns the way in A.
moved:  sta new
        sec
        sbc old,x
        and #$7f
        cmp #$40
        bcs @back
        lsr
        beq @still
        bne @keep
@back:  ora #$c0
        cmp #$ff
        beq @still
        sec
        ror
@keep:  tay                     ; the way
        lda new
        sta old,x
        tya                     ; and its flags
        rts
@still: lda #0
        rts

; Moves the pointer by A (signed), within 0..319.
go_x:   beq @done
        ldy #0
        cmp #$80
        bcc @add
        dey
@add:   clc
        adc _ri_x
        sta _ri_x
        tya
        adc _ri_x+1
        sta _ri_x+1
        bmi @zero
        beq @done
        lda _ri_x
        cmp #<320
        bcc @done
        lda #<319
        sta _ri_x
@done:  rts
@zero:  lda #0
        sta _ri_x
        sta _ri_x+1
        rts

; The same within 0..199.
go_y:   cmp #0
        beq @done
        bmi @up
        clc
        adc _ri_y
        bcs @low
        cmp #200
        bcc @put
@low:   lda #199
        bne @put
@up:    clc
        adc _ri_y
        bcs @put
        lda #0
@put:   sta _ri_y
@done:  rts
