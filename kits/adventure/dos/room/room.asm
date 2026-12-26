; ROOM.COM: shows ROOM.BIN (made by dos-pack) in VGA Mode X, then writes SHOT.RAW in the same format as CARD.COM: the palette
; as the DAC gives it back, then the four planes. ROOM.BIN has the room (rows 0 to 179). PANEL.BIN (60 rows of 320 indices, same
; palette) is read row by row into rows 180 to 239, so the whole 64 KB screen never has to sit in one .COM file.
; CI compares SHOT.RAW with ROOM.BIN and PANEL.BIN.
;
;   build:  nasm -f bin -i <make.py --bare>/lib/ dos/room/room.asm -o ROOM.COM      (ROOM.BIN and PANEL.BIN are read from the folder it runs in)

        bits 16
        org 0x100

start:
        call modex_init

        ; ROOM.BIN: 768 palette bytes, then 320 x 180 indices, read in one go
        mov ax, 0x3D00                  ; open for reading
        mov dx, roomname
        int 0x21
        jc fail
        mov [handle], ax
        mov bx, ax
        mov ah, 0x3F
        mov cx, 58368
        mov dx, buf
        int 0x21
        jc fail
        cmp ax, 58368
        jne fail
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21

        ; the palette into the DAC
        mov dx, 0x3C8
        xor al, al
        out dx, al
        inc dx                          ; 3C9
        mov si, buf
        mov cx, 768
.pal:
        lodsb
        out dx, al
        loop .pal

        ; the planes: plane p takes the dots x = 4 k + p
        mov ax, 0xA000
        mov es, ax
        xor bp, bp                      ; BP = plane, 0 to 3
.plane:
        mov cx, bp
        mov ah, 1
        shl ah, cl
        mov al, 2
        mov dx, 0x3C4
        out dx, ax                      ; map mask
        xor di, di
        xor si, si                      ; SI = y, 0 to 239
.row:
        cmp si, 180
        jae .panel
        mov ax, si
        mov cx, 320
        mul cx                          ; AX = y * 320
        mov bx, ax
        add bx, buf + 768
        add bx, bp                      ; BX = the first dot of this plane in row y
        mov cx, 80
.col:
        mov al, [bx]
        stosb
        add bx, 4
        loop .col
        jmp .rowdone
.panel:
        xor al, al
        mov cx, 80
        rep stosb
.rowdone:
        inc si
        cmp si, 240
        jb .row
        inc bp
        cmp bp, 4
        jb .plane

        ; the panel: PANEL.BIN, 320 x 60 indices, read a row at a time (the whole file does not fit beside the room in a .COM)
        ; and put into rows 180 to 239 of the planes; ES is still the video memory
        mov ax, 0x3D00
        mov dx, panelname
        int 0x21
        jc fail
        mov [handle], ax
        mov word [prow], 0
.panel_row:
        mov bx, [handle]
        mov ah, 0x3F
        mov cx, 320
        mov dx, rowbuf
        int 0x21
        jc fail
        cmp ax, 320
        jne fail
        xor bp, bp                      ; BP = plane
.panel_plane:
        mov cx, bp
        mov ah, 1
        shl ah, cl
        mov al, 2
        mov dx, 0x3C4
        out dx, ax                      ; map mask
        mov ax, [prow]
        add ax, 180
        mov cx, 80
        mul cx                          ; AX = (180 + row) * 80, the first byte of this row in each plane
        mov di, ax
        mov bx, rowbuf
        add bx, bp                      ; the first dot of this plane in the row
        mov cx, 80
.panel_col:
        mov al, [bx]
        stosb
        add bx, 4
        loop .panel_col
        inc bp
        cmp bp, 4
        jb .panel_plane
        inc word [prow]
        cmp word [prow], 60
        jb .panel_row
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21

        ; SHOT.RAW
        push cs
        pop es                          ; ES = our segment again
        mov ah, 0x3C
        xor cx, cx
        mov dx, fname
        int 0x21
        jc fail
        mov [handle], ax

        ; the palette as the DAC gives it back, into buf
        mov dx, 0x3C7
        xor al, al
        out dx, al
        mov dx, 0x3C9
        mov cx, 768
        mov di, buf
.read:
        in al, dx
        stosb
        loop .read
        mov bx, [handle]
        mov ah, 0x40
        mov cx, 768
        mov dx, buf
        int 0x21
        jc fail

        ; the planes, 4 pieces of 4800 bytes each
        mov word [plane], 0
.dump_plane:
        mov dx, 0x3CE
        mov al, 4
        mov ah, [plane]
        out dx, ax                      ; read map select
        mov word [vga_off], 0
        mov word [chunks], 4
.chunk:
        mov si, [vga_off]
        push ds
        mov ax, 0xA000
        mov ds, ax
        mov di, buf
        mov cx, 4800
        rep movsb
        pop ds
        mov [vga_off], si
        mov bx, [handle]
        mov ah, 0x40
        mov cx, 4800
        mov dx, buf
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
        mov ax, 0x0003
        int 0x10
        mov ax, 0x4C00
        int 0x21

fail:
        mov ax, 0x0003
        int 0x10
        mov ax, 0x4C01
        int 0x21

%include "modex.inc"

roomname:  db 'ROOM.BIN', 0
panelname: db 'PANEL.BIN', 0
fname:     db 'SHOT.RAW', 0
handle:    dw 0
plane:     dw 0
chunks:    dw 0
vga_off:   dw 0
prow:      dw 0
rowbuf:    times 320 db 0
buf:       times 58368 db 0
