; The demo's interrupt: the KERNAL's vector, so that nothing of it has to be replaced. Its keyboard scan is left out.
        .export _demo_irq
        .import _ri_poll, _ri_select

.code
_demo_irq:
        sei
        lda #$7f
        sta $dc0d               ; no timer interrupts, the picture's alone
        lda $dc0d
        lda #<irq
        sta $0314
        lda #>irq
        sta $0315
        lda #251
        sta $d012
        lda $d011
        and #$7f
        sta $d011
        lda #$01
        sta $d01a
        sta $d019
        cli
        rts

irq:    lda #$01
        sta $d019
        jsr _ri_poll
        jsr _ri_select
        jmp $ea81
