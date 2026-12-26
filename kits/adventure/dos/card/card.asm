; CARD.COM: a test card in VGA "Mode X": 320 x 240, 256 colours, square dots. Rows 0 to 179 are the room, rows 180 to 239 the panel.
; It writes SHOT.RAW: the 768 palette bytes as the DAC gives them back, then the four planes of video memory, 19,200 bytes each.
; Pixel (x, y) is in plane x mod 4, at byte y * 80 + x / 4 of that plane. CI puts them together and checks every pixel.
;
;   build:   nasm -f bin card.asm -o CARD.COM
;   room:    (x / 40) * 32 + (y / 5) mod 32          panel: 240 + x / 20 (16 greys)
;   palette: 3 bits red, 3 bits green, 2 bits blue, as 6-bit DAC values (0, 9, ..., 63 and 0, 21, 42, 63)

        bits 16
        org 0x100

start:
        mov ax, 0x0013                  ; mode 13h first; then it is changed to Mode X
        int 0x10

        ; unchained memory: sequencer index 4 = 0x06 (chain-4 off, odd/even off)
        mov dx, 0x3C4
        mov ax, 0x0604
        out dx, ax

        ; CRTC: unlock registers 0 to 7 (index 0x11, bit 7 off)
        mov dx, 0x3D4
        mov al, 0x11
        out dx, al
        inc dx
        in al, dx
        and al, 0x7F
        mov ah, al
        dec dx
        mov al, 0x11
        out dx, ax

        ; CRTC: the 320 x 240 timing, from the table: index, value pairs, ended by 0, 0
        mov si, crtc
.crtc:
        lodsw                           ; AL = index, AH = value
        test ax, ax
        jz .crtc_done
        mov dx, 0x3D4
        out dx, ax
        jmp .crtc
.crtc_done:

        ; palette, entries 0 to 255: index through 3C8, data through 3C9
        mov dx, 0x3C8
        xor al, al
        out dx, al
        inc dx                          ; 3C9
        xor bx, bx
.pal:
        mov al, bl
        shr al, 5                       ; red 0 to 7
        mov cl, 9
        mul cl                          ; AX = AL * 9
        out dx, al
        mov al, bl
        shr al, 2
        and al, 7                       ; green 0 to 7
        mov cl, 9
        mul cl
        out dx, al
        mov al, bl
        and al, 3                       ; blue 0 to 3
        mov cl, 21
        mul cl
        out dx, al
        inc bx
        cmp bx, 256
        jb .pal

        ; the planes, one after another, through the map mask (sequencer index 2)
        mov ax, 0xA000
        mov es, ax
        xor bp, bp                      ; BP = plane, 0 to 3
.plane:
        mov cx, bp
        mov ah, 1
        shl ah, cl                      ; AH = 1 << plane
        mov al, 2
        mov dx, 0x3C4
        out dx, ax                      ; map mask
        xor al, al
        xor di, di
        mov cx, 19200                   ; clear the plane
        rep stosb

        xor di, di                      ; DI = byte in the plane: y * 80 + k
        xor si, si                      ; SI = y, 0 to 239
.y:
        xor bx, bx                      ; BX = k, 0 to 79
.k:
        mov ax, bx
        shl ax, 2
        add ax, bp                      ; AX = x = 4 k + plane
        cmp si, 180
        jae .panel
        ; room: (x / 40) * 32 + (y / 5) mod 32
        mov cl, 40
        div cl                          ; AL = x / 40 (0 to 7)
        shl al, 5
        mov dl, al
        mov ax, si
        mov cl, 5
        div cl                          ; AL = y / 5
        and al, 31
        add al, dl
        jmp .put
.panel:
        ; panel: 240 + x / 20 (0 to 15)
        mov cl, 20
        div cl                          ; AL = x / 20
        add al, 240
.put:
        stosb
        inc bx
        cmp bx, 80
        jb .k
        inc si
        cmp si, 240
        jb .y
        inc bp
        cmp bp, 4
        jb .plane

        ; SHOT.RAW
        push cs
        pop es                          ; ES = our segment again
        mov ah, 0x3C
        xor cx, cx
        mov dx, fname
        int 0x21
        jc fail
        mov [handle], ax

        ; palette, as the DAC gives it back
        mov dx, 0x3C7
        xor al, al
        out dx, al
        mov dx, 0x3C9
        mov cx, 768
        mov di, pal
.read:
        in al, dx
        stosb
        loop .read

        mov bx, [handle]
        mov ah, 0x40
        mov cx, 768
        mov dx, pal
        int 0x21
        jc fail

        ; the planes: read map select (index 4 of the graphics controller) = plane, 4 pieces of 4800 bytes each
        mov word [plane], 0
.dump_plane:
        mov dx, 0x3CE
        mov al, 4
        mov ah, [plane]
        out dx, ax
        mov word [vga_off], 0
        mov word [chunks], 4
.chunk:
        mov si, [vga_off]
        push ds
        mov ax, 0xA000
        mov ds, ax
        mov di, chunk_buf
        mov cx, 4800
        rep movsb                       ; from A000:SI into chunk_buf
        pop ds
        mov [vga_off], si

        mov bx, [handle]
        mov ah, 0x40
        mov cx, 4800
        mov dx, chunk_buf
        int 0x21
        jc fail
        dec word [chunks]
        jnz .chunk
        inc word [plane]
        cmp word [plane], 4
        jb .dump_plane

        mov bx, [handle]
        mov ah, 0x3E
        int 0x21

        mov ax, 0x0003                  ; back to text
        int 0x10
        mov ax, 0x4C00
        int 0x21

fail:
        mov ax, 0x0003
        int 0x10
        mov ax, 0x4C01
        int 0x21

fname:     db 'SHOT.RAW', 0
crtc:      db 0x06, 0x0D, 0x07, 0x3E, 0x09, 0x41, 0x10, 0xEA, 0x11, 0xAC, 0x12, 0xDF
           db 0x13, 0x28, 0x14, 0x00, 0x15, 0xE7, 0x16, 0x06, 0x17, 0xE3, 0x18, 0xFF, 0x00, 0x00
handle:    dw 0
chunks:    dw 0
vga_off:   dw 0
plane:     dw 0
pal:       times 768 db 0
chunk_buf: times 4800 db 0
