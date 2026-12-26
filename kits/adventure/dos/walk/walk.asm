; WALK.COM: the DOS player of the walk, 16-bit, VGA Mode X. It reads what `dos-pack walk` wrote: ROOM.BIN (the room without the hero,
; 480 dots wide: the palette, then the four planes, 120 bytes a row each), PANEL.BIN (the panel under it), SPRITE.BIN (the hero's cells:
; facing right, then left; each the stand and eight of the walk), AREA.BIN (the walk area, the hero's start and the room's width: seven
; words, x0 y0 x1 y1 x y width), FLOOR.BIN (the floor as a mask of room dots, the corners of the floor and which corners see each other)
; and LAYERS.BIN (the layers that can stand in front of the hero: baseline and mask of room dots).
;
; The screen shows 320 dots of the room, and the camera follows the hero across it: the camera's left edge is the hero's x less 160,
; kept in the room, and a multiple of 4 (so that the planes do not change). Every position here is a room dot, except the screen.
;
; Input: a click with the left button, or the left and right arrow keys (16 dots along), sets the hero's target. The target is put
; on the nearest dot of the floor; the hero walks the way to it round the corners of the floor, never over a dot that is not floor.
; Esc quits. ORDERS.TXT, when it is there, gives the same input by lines, in order (CI uses it, because DOSBox gets no real mouse):
; WAIT n (n frames), CLICK x y (room dots), KEY L or KEY R or KEY E (end), SHOT (a picture S###.RAW and a record in SHOTS.BIN: shot,
; hero x, hero y, facing, pose, frames so far, camera x); a line that begins with # is a note.
;
; The hero walks 8 dots a frame along the way, and a frame is 1/10 of a second (the BIOS clock, 18.2 ticks a second, paces it).
; A hero dot is not drawn where a layer in front of the hero covers it: the layer's baseline is below the hero's feet and the layer has
; the dot. TRACE.BIN: the hero's x and y after each counted frame (1024 frames at most). TIMING.BIN at the end: frames, ticks of the
; walk (pictures not counted), 1 when a mouse driver answered, the number of pictures.
;
;   build:  nasm -f bin -i <make.py --bare>/lib/ dos/walk/walk.asm -o WALK.COM      (the files are read from the folder it runs in)

        bits 16
        org 0x100

BIG_PARAS   equ 5448         ; 87168 bytes: the room's palette (768), then its four planes (21600 each), at paragraph 48 and 1350 apart
PLANE_BYTES equ 21600        ; one plane of the room: 120 bytes a row, 180 rows
PLANE_SEG   equ 1350         ; paragraphs from one plane to the next
PALETTE_PARAS equ 48         ; the palette's paragraphs before the first plane (768 bytes)
ROOM_W      equ 480          ; the room's dots across: the camera follows the hero over it
ROOM_H      equ 180
ROW_BYTES   equ 60           ; a row of a mask: 480 dots, a bit each
LAY_PARAS   equ 4050         ; 64800 bytes: the floor's mask (10800), then each layer's mask (10800 each, 5 at most)
MASK_BYTES  equ 10800        ; 480 x 180 dots, a bit each
CELL_BYTES  equ 6144         ; 64 x 96 dots of the hero (its feet 84 down: walk.rs)
POSES       equ 9            ; per facing: the stand, and eight of the walk
ORDERS_MAX  equ 1536
SCROLL      equ 8            ; dots along the way a frame
SEARCH      equ 40           ; rings of dots searched for the floor, round a click that is not on it
MAX_CORNERS equ 24
MAX_LAYERS  equ 5
NODES_MAX   equ 26           ; the corners, the hero and the target
MAX_FRAMES  equ 1024
KEY_INDEX   equ 255          ; the cell's dots with no hero

start:
        call modex_init

        ; a mouse driver? Its range is the screen's dots.
        xor ax, ax
        int 0x33
        cmp ax, 0xFFFF
        jne .nomouse
        mov word [mouse], 1
        mov ax, 7
        xor cx, cx
        mov dx, 319
        int 0x33
        mov ax, 8
        xor cx, cx
        mov dx, 239
        int 0x33
        jmp .mouse_done
.nomouse:
        mov word [mouse], 0
.mouse_done:

        ; the memory: a .COM owns all the free memory, so the program first gives back all but 64 KB
        push cs
        pop es
        mov ah, 0x4A
        mov bx, 0x1000
        int 0x21
        jc fail
        mov ah, 0x48
        mov bx, BIG_PARAS
        int 0x21
        jc fail
        mov [big], ax
        mov ah, 0x48
        mov bx, LAY_PARAS
        int 0x21
        jc fail
        mov [lay_seg], ax
        mov fs, ax                      ; FS: the floor and the layers' masks, for the whole walk

        ; ROOM.BIN into the room's block: the palette (768 bytes), then the four planes, each a read of its own (a read is 64 KB at most)
        mov ax, 0x3D00
        mov dx, roomname
        int 0x21
        jc fail
        mov [handle], ax
        mov bx, ax
        push ds
        mov ax, [big]
        mov ds, ax
        xor dx, dx
        mov cx, 768
        mov ah, 0x3F
        int 0x21
        pop ds
        jc fail
        cmp ax, 768
        jne fail
        mov word [plane], 0
.plane_read:
        mov ax, [plane]
        mov cx, PLANE_SEG
        mul cx                          ; AX = the plane's paragraphs from the block
        add ax, [big]
        add ax, PALETTE_PARAS
        mov si, ax                      ; SI: the plane's segment (SI is free here)
        mov bx, [handle]
        mov cx, PLANE_BYTES
        mov ah, 0x3F
        push ds
        mov ds, si
        xor dx, dx
        int 0x21
        pop ds
        jc fail
        cmp ax, PLANE_BYTES
        jne fail
        inc word [plane]
        cmp word [plane], 4
        jb .plane_read
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21

        ; the palette into the DAC
        mov ax, [big]
        mov ds, ax
        mov dx, 0x3C8
        xor al, al
        out dx, al
        inc dx                          ; 3C9
        xor si, si
        mov cx, 768
.pal:
        lodsb
        out dx, al
        loop .pal
        push cs
        pop ds

        ; the panel, into rows 180 to 239: nothing else writes there
        mov dx, panelname
        call show_panel

        ; the walk area and the hero's start
        mov ax, 0x3D00
        mov dx, areaname
        int 0x21
        jc fail
        mov [handle], ax
        mov bx, ax
        mov ah, 0x3F
        mov cx, 14
        mov dx, area
        int 0x21
        jc fail
        cmp ax, 14
        jne fail
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21
        mov ax, [area+8]
        mov [hx], ax
        mov [tx], ax
        mov ax, [area+10]
        mov [hy], ax
        mov [ty], ax
        ; the camera's last left edge: the room's width less the screen's, never below 0
        mov ax, [area+12]
        sub ax, 320
        jnc .cam_max
        xor ax, ax
.cam_max:
        mov [cam_max], ax

        ; FLOOR.BIN: the floor's mask into the second block, then the corners and the see table
        mov ax, 0x3D00
        mov dx, floorname
        int 0x21
        jc fail
        mov [handle], ax
        mov bx, ax
        push ds
        mov ax, [lay_seg]
        mov ds, ax
        xor dx, dx
        mov cx, MASK_BYTES
        mov ah, 0x3F
        int 0x21
        pop ds
        jc fail
        cmp ax, MASK_BYTES
        jne fail
        mov bx, [handle]
        mov ah, 0x3F
        mov cx, 2
        mov dx, ncorners
        int 0x21
        jc fail
        cmp word [ncorners], MAX_CORNERS
        ja fail
        mov bx, [handle]
        mov ax, [ncorners]
        shl ax, 2
        mov cx, ax
        mov ah, 0x3F
        mov dx, corners
        int 0x21
        jc fail
        mov ax, [ncorners]
        mul ax                          ; the see table: the corners squared, a byte each
        mov [want], ax
        mov cx, ax
        mov bx, [handle]
        mov ah, 0x3F
        mov dx, see
        int 0x21
        jc fail
        cmp ax, [want]
        jne fail
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21

        ; LAYERS.BIN: the number of layers, then each one's baseline (a word) and its mask, into the second block
        mov ax, 0x3D00
        mov dx, layersname
        int 0x21
        jc fail
        mov [handle], ax
        mov bx, ax
        mov ah, 0x3F
        mov cx, 2
        mov dx, nlayers
        int 0x21
        jc fail
        cmp word [nlayers], MAX_LAYERS
        ja fail
        mov word [li], 0
.layer:
        mov ax, [li]
        cmp ax, [nlayers]
        jae .layers_done
        shl ax, 1
        mov si, ax
        mov bx, [handle]
        mov ah, 0x3F
        mov cx, 2
        mov dx, lay_base
        add dx, si
        int 0x21
        jc fail
        mov ax, [li]
        inc ax
        mov cx, MASK_BYTES
        mul cx                          ; AX: the layer's offset in the block
        mov si, [li]
        shl si, 1
        mov [lay_off+si], ax
        mov dx, ax
        mov bx, [handle]
        mov cx, MASK_BYTES
        push ds
        mov ax, [lay_seg]
        mov ds, ax
        mov ah, 0x3F
        int 0x21
        pop ds
        jc fail
        cmp ax, MASK_BYTES
        jne fail
        inc word [li]
        jmp .layer
.layers_done:
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21

        ; the hero's cells stay open: each frame seeks to its cell
        mov ax, 0x3D00
        mov dx, spritename
        int 0x21
        jc fail
        mov [sprite], ax

        ; ORDERS.TXT, when there is one: the test plays it; otherwise the mouse and the keys drive the player
        mov word [test], 0
        mov ax, 0x3D00
        mov dx, ordersname
        int 0x21
        jc .device
        mov [handle], ax
        mov bx, ax
        mov ah, 0x3F
        mov cx, ORDERS_MAX
        mov dx, orders
        int 0x21
        jc fail
        add ax, orders
        mov [orders_end], ax
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21
        mov word [test], 1
        mov ah, 0x3C
        xor cx, cx
        mov dx, shotsname
        int 0x21
        jc fail
        mov [shots_h], ax
        mov word [shot_no], 0
.device:

        mov word [frames], 0
        mov word [was_down], 0
        mov ah, 0
        int 0x1A
        mov [t0], dx
        mov word [nomove], 1
        call frame                      ; the room and the hero drawn once, before anything is asked
        mov word [nomove], 0
        mov si, orders
        cmp word [test], 0
        je .device_loop

; ---- the test: the lines of ORDERS.TXT, in order ----
.script:
        cmp si, [orders_end]
        jae .finish
        mov al, [si]
        cmp al, '#'
        je .note
        cmp al, 'S'
        je .shot
        cmp al, 'W'
        je .wait
        cmp al, 'C'
        je .click
        cmp al, 'K'
        je .key
        inc si
        jmp .script

.note:
        call to_next_line
        jmp .script

.shot:
        push si
        call do_shot
        pop si
        call to_next_line
        jmp .script

.wait:
        add si, 4
        call parse_num
        mov [wait_left], ax
.wait_loop:
        cmp word [wait_left], 0
        je .wait_done
        push si
        call frame
        pop si
        dec word [wait_left]
        jmp .wait_loop
.wait_done:
        call to_next_line
        jmp .script

.click:
        add si, 5
        call parse_num
        push ax
        call parse_num
        mov bx, ax
        pop ax
        push si
        call click_at
        pop si
        call to_next_line
        jmp .script

.key:
        add si, 3
.key_space:
        cmp byte [si], ' '
        jne .key_char
        inc si
        jmp .key_space
.key_char:
        mov al, [si]
        cmp al, 'E'
        je .finish
        cmp al, 'L'
        je .key_l
        cmp al, 'R'
        je .key_r
        call to_next_line
        jmp .script
.key_l:
        push si
        call key_left
        pop si
        call to_next_line
        jmp .script
.key_r:
        push si
        call key_right
        pop si
        call to_next_line
        jmp .script

; ---- the player: the mouse and the keys, frame after frame ----
.device_loop:
        call frame
        cmp word [mouse], 0
        je .keys
        mov ax, 3
        int 0x33                        ; BX buttons, CX x, DX y
        test bx, 1
        jz .released
        cmp word [was_down], 0
        jne .keys
        mov word [was_down], 1
        mov ax, cx
        add ax, [cam]                   ; the screen's dot, in the room
        mov bx, dx
        call click_at
        jmp .keys
.released:
        mov word [was_down], 0
.keys:
        mov ah, 1
        int 0x16
        jz .device_loop
        mov ah, 0
        int 0x16                        ; AH the scan code
        cmp ah, 0x01
        je .finish
        cmp ah, 0x4B
        jne .not_left
        call key_left
        jmp .device_loop
.not_left:
        cmp ah, 0x4D
        jne .device_loop
        call key_right
        jmp .device_loop

.finish:
        mov ah, 0
        int 0x1A
        mov ax, dx
        sub ax, [t0]
        mov [timing+2], ax
        mov ax, [frames]
        mov [timing], ax
        mov ax, [mouse]
        mov [timing+4], ax
        mov ax, [shot_no]
        mov [timing+6], ax
        cmp word [test], 0
        je .trace
        mov bx, [shots_h]
        mov ah, 0x3E
        int 0x21
.trace:
        mov ax, [frames]
        cmp ax, MAX_FRAMES
        jbe .trace_n
        mov ax, MAX_FRAMES
.trace_n:
        shl ax, 2
        mov [trace_bytes], ax
        mov ah, 0x3C
        xor cx, cx
        mov dx, tracename
        int 0x21
        jc fail
        mov bx, ax
        mov ah, 0x40
        mov cx, [trace_bytes]
        mov dx, trace
        int 0x21
        mov ah, 0x3E
        int 0x21
.write_timing:
        mov ah, 0x3C
        xor cx, cx
        mov dx, timingname
        int 0x21
        jc fail
        mov bx, ax
        mov ah, 0x40
        mov cx, 8
        mov dx, timing
        int 0x21
        mov ah, 0x3E
        int 0x21
        mov ax, 0x0003
        int 0x10
        mov ax, 0x4C00
        int 0x21

; ---- one frame: the way taken one step, the room and the hero drawn, the frame paced ----
frame:
        cmp word [nomove], 0            ; the first picture: the room and the hero as they are, no step, no count
        jne .posed
        call step
        mov word [pose], 0
        cmp word [moving], 0
        je .posed
        inc word [walkphase]
        mov ax, [walkphase]
        and ax, 7
        inc ax
        mov [pose], ax
.posed:
        ; the camera: the hero's place less half the screen, kept in the room, and a multiple of 4 dots (the planes stay as they are)
        mov ax, [hx]
        sub ax, 160
        jnc .cam_pos
        xor ax, ax
.cam_pos:
        cmp ax, [cam_max]
        jbe .cam_ok
        mov ax, [cam_max]
.cam_ok:
        and ax, 0xFFFC
        mov [cam], ax

        ; the hero's cell, from SPRITE.BIN
        mov ax, [facing]
        mov cx, POSES
        mul cx
        add ax, [pose]
        mov cx, CELL_BYTES
        mul cx                          ; DX:AX the byte offset
        mov cx, dx
        mov dx, ax
        mov ax, 0x4200
        mov bx, [sprite]
        int 0x21
        jc fail
        mov bx, [sprite]
        mov ah, 0x3F
        mov cx, CELL_BYTES
        mov dx, cell
        int 0x21
        jc fail
        cmp ax, CELL_BYTES
        jne fail

        ; the room, plane by plane, rows 0 to 179: each row of the screen is 80 bytes of the plane, from the camera's byte in the row
        mov word [plane], 0
.bg_plane:
        mov ax, 1
        mov cx, [plane]
        shl ax, cl
        mov ah, al
        mov al, 2
        mov dx, 0x3C4
        out dx, ax                      ; map mask
        mov ax, [plane]
        mov cx, PLANE_SEG
        mul cx
        add ax, [big]
        add ax, PALETTE_PARAS
        mov [src_seg], ax               ; the plane's segment in the room's block
        mov ax, 0xA000
        mov es, ax
        mov word [row], 0
.bg_row:
        mov ax, [row]
        mov cx, 120
        mul cx                          ; AX: the row's first byte in the plane
        mov si, [cam]
        shr si, 2
        add si, ax                      ; SI: the camera's byte in the row
        mov ax, [row]
        mov cx, 80
        mul cx
        mov di, ax                      ; DI: the screen's byte in the plane
        mov cx, 80
        push ds
        mov ds, [src_seg]
        rep movsb
        pop ds
        inc word [row]
        cmp word [row], ROOM_H
        jb .bg_row
        inc word [plane]
        cmp word [plane], 4
        jb .bg_plane

        ; the hero over it: its dots that are not the key, on the screen, and not covered by a layer in front of it. SI and DI are the
        ; dot in the room (the floor and the layers are the room's); BX the dot on the screen.
        mov word [ccy], 0
.cy:
        mov word [ccx], 0
.cx:
        mov ax, [ccy]
        shl ax, 6
        add ax, [ccx]
        mov bx, ax
        mov al, [cell+bx]
        cmp al, KEY_INDEX
        je .next
        mov [idx], al
        mov si, [hx]
        sub si, 32
        add si, [ccx]                   ; x in the room
        cmp si, 0
        jl .next
        cmp si, ROOM_W-1
        jg .next
        mov di, [hy]
        sub di, 84
        add di, [ccy]                   ; y in the room
        cmp di, 0
        jl .next
        cmp di, ROOM_H-1
        jg .next
        mov bx, si
        sub bx, [cam]                   ; x on the screen
        cmp bx, 0
        jl .next
        cmp bx, 319
        jg .next
        mov [sxx], bx
        cmp word [nlayers], 0
        je .draw_dot
        call hidden
        jc .next
.draw_dot:
        mov ax, 1
        mov bx, si
        and bx, 3                       ; the camera is a multiple of 4: the room's plane is the screen's
        mov cx, bx
        shl ax, cl                      ; the plane's bit
        mov ah, al
        mov al, 2
        mov dx, 0x3C4
        out dx, ax
        mov ax, di
        mov cx, 80
        mul cx                          ; DX:AX = y * 80
        mov bx, [sxx]
        shr bx, 2
        add ax, bx
        mov di, ax
        mov al, [idx]
        mov [es:di], al
.next:
        inc word [ccx]
        cmp word [ccx], 64
        jb .cx
        inc word [ccy]
        cmp word [ccy], 96
        jb .cy

        cmp word [nomove], 0
        jne .ret_frame
        ; the frame is counted, and not before its time: 10 a second from the start
        inc word [frames]
        mov bx, [frames]
        dec bx
        cmp bx, MAX_FRAMES
        jae .no_trace
        shl bx, 2
        mov ax, [hx]
        mov [trace+bx], ax
        mov ax, [hy]
        mov [trace+bx+2], ax
.no_trace:
        mov ax, [frames]
        mov cx, 182
        mul cx
        mov cx, 100
        div cx                          ; AX = the ticks this frame is due at
        mov [due], ax
.pace:
        mov ah, 0
        int 0x1A
        mov ax, dx
        sub ax, [t0]
        cmp ax, [due]
        jb .pace
.ret_frame:
        ret

; ---- a hero dot (SI, DI) covered by a layer in front of the hero: CF set. The layer is in front when the hero's feet are above
; its baseline, and it has the dot. ----
hidden:
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        mov word [hl_i], 0
.layer:
        mov ax, [hl_i]
        cmp ax, [nlayers]
        jae .visible
        shl ax, 1
        mov bx, ax
        mov ax, [hy]
        cmp ax, [lay_base+bx]
        jge .next_layer                 ; the hero's feet are at or below the baseline: the hero is in front
        mov ax, di
        mov dx, ROW_BYTES
        mul dx                          ; AX = y * 60
        mov dx, si
        shr dx, 3
        add ax, dx                      ; y * 60 + x / 8
        mov bx, [hl_i]
        shl bx, 1
        add ax, [lay_off+bx]            ; in the second block
        mov bx, ax
        mov cx, si
        and cx, 7
        mov dl, 0x80
        shr dl, cl
        test [fs:bx], dl
        jnz .hidden
.next_layer:
        inc word [hl_i]
        jmp .layer
.visible:
        clc
        jmp .out
.hidden:
        stc
.out:
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

; ---- the way: one step along the planned way (the segment, one waypoint at a time) ----
; moving: 1 when the hero moved; facing is kept from the way's direction
step:
        mov word [moving], 0
.next:
        mov ax, [wp_i]
        cmp ax, [wp_n]
        jae .stop
        cmp word [seg_on], 0
        jne .go
        mov ax, [wp_i]
        shl ax, 1
        mov si, ax
        mov ax, [wpx+si]
        mov [ex], ax
        mov ax, [wpy+si]
        mov [ey], ax
        mov ax, [hx]
        mov [sx], ax
        mov ax, [hy]
        mov [sy], ax
        call seg_begin
        cmp word [maj], 0
        jne .start
        inc word [wp_i]                 ; already there
        jmp .next
.start:
        mov word [seg_on], 1
        mov word [kk], 0
.go:
        mov ax, [kk]
        add ax, SCROLL
        cmp ax, [maj]
        jbe .k
        mov ax, [maj]
.k:
        mov [kk], ax
        call seg_point
        mov ax, [px]
        mov [hx], ax
        mov ax, [py]
        mov [hy], ax
        mov word [moving], 1
        mov ax, [sdx]
        test ax, ax
        jz .faced
        js .left
        mov word [facing], 0
        jmp .faced
.left:
        mov word [facing], 1
.faced:
        mov ax, [kk]
        cmp ax, [maj]
        jb .stop
        inc word [wp_i]
        mov word [seg_on], 0
.stop:
        ret

; ---- the segment from (sx, sy) to (ex, ey): its deltas, its longer side (maj), which side is longer (xmaj) and the direction (sgn) ----
seg_begin:
        mov ax, [ex]
        sub ax, [sx]
        mov [sdx], ax
        mov ax, [ey]
        sub ax, [sy]
        mov [sdy], ax
        mov ax, [sdx]
        call abs_ax
        mov bx, ax
        mov ax, [sdy]
        call abs_ax
        cmp bx, ax
        jl .y_major
        mov [maj], bx
        mov word [xmaj], 1
        mov ax, [sdx]
        jmp .sign
.y_major:
        mov [maj], ax
        mov word [xmaj], 0
        mov ax, [sdy]
.sign:
        mov word [sgn], 1
        test ax, ax
        jns .done
        mov word [sgn], -1
.done:
        ret

; the point k dots along the segment (AX = k): px, py. The minor side is rounded towards zero: (minor delta * k) / maj.
seg_point:
        mov si, ax                      ; SI = k
        mov ax, [sdy]
        cmp word [xmaj], 0
        jne .minor
        mov ax, [sdx]
.minor:
        imul si                         ; DX:AX = the minor delta times k
        idiv word [maj]                 ; AX = the minor offset
        mov bx, ax
        mov ax, si
        imul word [sgn]                 ; AX = the major offset
        cmp word [xmaj], 0
        je .ymajor
        add ax, [sx]
        mov [px], ax
        add bx, [sy]
        mov [py], bx
        ret
.ymajor:
        add ax, [sy]
        mov [py], ax
        add bx, [sx]
        mov [px], bx
        ret

; the segment's dots, from (sx, sy) to (ex, ey) (the dots of seg_point, every one): CF set when one is not floor
seg_ok:
        call seg_begin
        cmp word [maj], 0
        jne .walk
        mov si, [sx]
        mov di, [sy]
        jmp floor_dot
.walk:
        mov word [kk], 0
.loop:
        mov ax, [kk]
        call seg_point
        mov si, [px]
        mov di, [py]
        call floor_dot
        jc .blocked
        mov ax, [kk]
        cmp ax, [maj]
        jae .clear
        inc word [kk]
        jmp .loop
.clear:
        clc
        ret
.blocked:
        stc
        ret

; the dot (SI, DI) is floor: CF clear. Not floor: CF set. The floor is the mask at offset 0 of the second block (FS).
floor_dot:
        cmp si, 0
        jl .no
        cmp si, ROOM_W-1
        jg .no
        cmp di, 0
        jl .no
        cmp di, ROOM_H-1
        jg .no
        mov ax, di
        mov cx, ROW_BYTES
        mul cx                          ; AX = y * 60
        mov bx, si
        shr bx, 3
        add bx, ax
        mov cx, si
        and cx, 7
        mov dl, 0x80
        shr dl, cl
        test [fs:bx], dl
        jz .no
        clc
        ret
.no:
        stc
        ret

; AX = |AX|
abs_ax:
        cwd
        xor ax, dx
        sub ax, dx
        ret

; the floor's dot nearest to the target (tx, ty): the target moves there. CF set when no floor is found near it.
near_floor:
        mov si, [tx]
        mov di, [ty]
        call floor_dot
        jc .search
        clc
        ret
.search:
        mov ax, [tx]
        mov [ox], ax
        mov ax, [ty]
        mov [oy], ax
        mov word [rad], 1
.ring:
        mov ax, [rad]
        cmp ax, SEARCH
        ja .none
        mov ax, [rad]
        neg ax
        mov [yy], ax
.yloop:
        mov ax, [rad]
        neg ax
        mov [xx], ax
.xloop:
        mov ax, [xx]
        call abs_ax
        cmp ax, [rad]
        je .try
        mov ax, [yy]
        call abs_ax
        cmp ax, [rad]
        jne .next
.try:
        mov ax, [ox]
        add ax, [xx]
        mov si, ax
        mov ax, [oy]
        add ax, [yy]
        mov di, ax
        call floor_dot
        jnc .got
.next:
        inc word [xx]
        mov ax, [xx]
        cmp ax, [rad]
        jle .xloop
        inc word [yy]
        mov ax, [yy]
        cmp ax, [rad]
        jle .yloop
        inc word [rad]
        jmp .ring
.got:
        mov [tx], si
        mov [ty], di
        clc
        ret
.none:
        stc
        ret

; the way from the hero to the target (on the floor): straight when the line is floor, else round the corners (Dijkstra over the
; nodes: the hero, the corners, the target). CF set when there is no way; then nothing changed.
plan:
        mov ax, [hx]
        mov [sx], ax
        mov ax, [hy]
        mov [sy], ax
        mov ax, [tx]
        mov [ex], ax
        mov ax, [ty]
        mov [ey], ax
        call seg_ok
        jc .around
        mov word [wp_n], 1
        mov ax, [tx]
        mov [wpx], ax
        mov ax, [ty]
        mov [wpy], ax
        jmp .ready
.around:
        mov ax, [hx]
        mov [nx], ax
        mov ax, [hy]
        mov [ny], ax
        mov word [i], 0
.copy:
        mov ax, [i]
        cmp ax, [ncorners]
        jae .copied
        shl ax, 2
        mov si, ax                      ; the corner's bytes
        mov ax, [i]
        inc ax
        shl ax, 1
        mov bx, ax                      ; the node's bytes
        mov ax, [corners+si]
        mov [nx+bx], ax
        mov ax, [corners+si+2]
        mov [ny+bx], ax
        inc word [i]
        jmp .copy
.copied:
        mov ax, [ncorners]
        add ax, 2
        mov [nn], ax
        dec ax
        shl ax, 1
        mov bx, ax                      ; the target is the last node
        mov ax, [tx]
        mov [nx+bx], ax
        mov ax, [ty]
        mov [ny+bx], ax
        mov word [i], 0
.init:
        mov ax, [i]
        cmp ax, [nn]
        jae .inited
        shl ax, 1
        mov bx, ax
        mov word [dist+bx], 0x7FFF
        mov word [done+bx], 0
        mov word [prev+bx], -1
        inc word [i]
        jmp .init
.inited:
        mov word [dist], 0
.pick:
        mov word [best], -1
        mov word [bestd], 0x7FFF
        mov word [i], 0
.scan:
        mov ax, [i]
        cmp ax, [nn]
        jae .picked
        shl ax, 1
        mov bx, ax
        cmp word [done+bx], 0
        jne .scan_next
        mov ax, [dist+bx]
        cmp ax, [bestd]
        jae .scan_next
        mov [bestd], ax
        mov ax, [i]
        mov [best], ax
.scan_next:
        inc word [i]
        jmp .scan
.picked:
        cmp word [best], -1
        je .unreached
        mov ax, [best]
        shl ax, 1
        mov bx, ax
        mov word [done+bx], 1
        mov ax, [nn]
        dec ax
        cmp [best], ax
        je .reached
        mov word [j], 0
.relax:
        mov ax, [j]
        cmp ax, [nn]
        jae .pick
        shl ax, 1
        mov bx, ax
        cmp word [done+bx], 0
        jne .relax_next
        call edge_ok
        jc .relax_next
        call node_cost                  ; AX: the cost of the way from best to j
        mov cx, ax
        mov bx, [best]
        shl bx, 1
        add cx, [dist+bx]
        mov bx, [j]
        shl bx, 1
        cmp cx, [dist+bx]
        jae .relax_next
        mov [dist+bx], cx
        mov ax, [best]
        mov [prev+bx], ax
.relax_next:
        inc word [j]
        jmp .relax
.reached:
        ; the waypoints: count the nodes from the target back to the hero, then fill them in order
        mov word [wp_n], 0
        mov ax, [nn]
        dec ax
        mov [cur], ax
.count:
        cmp word [cur], 0
        je .counted
        inc word [wp_n]
        mov bx, [cur]
        shl bx, 1
        mov ax, [prev+bx]
        mov [cur], ax
        jmp .count
.counted:
        mov ax, [nn]
        dec ax
        mov [cur], ax
        mov ax, [wp_n]
        dec ax
        mov [wp_i], ax
.fill:
        cmp word [cur], 0
        je .ready
        mov bx, [cur]
        shl bx, 1
        mov si, [wp_i]
        shl si, 1
        mov ax, [nx+bx]
        mov [wpx+si], ax
        mov ax, [ny+bx]
        mov [wpy+si], ax
        dec word [wp_i]
        mov ax, [prev+bx]
        mov [cur], ax
        jmp .fill
.ready:
        mov word [wp_i], 0
        mov word [seg_on], 0
        clc
        ret
.unreached:
        stc
        ret

; the way from node best to node j: CF set when it is not floor. Corners use the see table; the hero's and the target's ways are
; tested on the floor (seg_ok).
edge_ok:
        cmp word [best], 0
        je .geo
        mov ax, [nn]
        dec ax
        cmp [j], ax
        je .geo
        mov ax, [best]
        dec ax
        mul word [ncorners]             ; (best - 1) * corners
        add ax, [j]
        dec ax
        mov bx, ax
        cmp byte [see+bx], 0
        je .no
        clc
        ret
.no:
        stc
        ret
.geo:
        mov bx, [best]
        shl bx, 1
        mov ax, [nx+bx]
        mov [sx], ax
        mov ax, [ny+bx]
        mov [sy], ax
        mov bx, [j]
        shl bx, 1
        mov ax, [nx+bx]
        mov [ex], ax
        mov ax, [ny+bx]
        mov [ey], ax
        jmp seg_ok

; AX: the cost of the way from node best to node j: the longer side, and three eighths of the shorter one
node_cost:
        mov bx, [best]
        shl bx, 1
        mov si, bx
        mov bx, [j]
        shl bx, 1
        mov ax, [nx+bx]
        sub ax, [nx+si]
        call abs_ax
        mov cx, ax                      ; |dx|
        mov ax, [ny+bx]
        sub ax, [ny+si]
        call abs_ax                     ; AX = |dy|
        cmp cx, ax
        jge .x_max
        mov bx, ax                      ; the longer side is y
        mov ax, cx
        jmp .weigh
.x_max:
        mov bx, cx
.weigh:
        mov cx, ax                      ; the shorter side
        add ax, ax
        add ax, cx
        shr ax, 3
        add ax, bx
        ret

; a click at (AX, BX) on the screen: the target, kept in the walk area, then aimed
click_at:
        cmp ax, [area]
        jge .x0
        mov ax, [area]
.x0:
        cmp ax, [area+4]
        jle .x1
        mov ax, [area+4]
.x1:
        mov [cand_x], ax
        cmp bx, [area+2]
        jge .y0
        mov bx, [area+2]
.y0:
        cmp bx, [area+6]
        jle .y1
        mov bx, [area+6]
.y1:
        mov [cand_y], bx
        jmp aim

key_left:
        mov ax, [tx]
        sub ax, 16
        cmp ax, [area]
        jge .ok
        mov ax, [area]
.ok:
        mov [cand_x], ax
        mov ax, [ty]
        mov [cand_y], ax
        jmp aim

key_right:
        mov ax, [tx]
        add ax, 16
        cmp ax, [area+4]
        jle .ok
        mov ax, [area+4]
.ok:
        mov [cand_x], ax
        mov ax, [ty]
        mov [cand_y], ax
        jmp aim

; the candidate target (cand_x, cand_y): on the nearest floor, with its way. When there is none, the old target stays.
aim:
        mov ax, [tx]
        mov [old_tx], ax
        mov ax, [ty]
        mov [old_ty], ax
        mov ax, [cand_x]
        mov [tx], ax
        mov ax, [cand_y]
        mov [ty], ax
        call near_floor
        jc .refuse
        call plan
        jc .refuse
        ret
.refuse:
        mov ax, [old_tx]
        mov [tx], ax
        mov ax, [old_ty]
        mov [ty], ax
        ret

; ---- a picture: S### in the name, the record in SHOTS.BIN ----
do_shot:
        mov ax, [shot_no]
        xor dx, dx
        mov cx, 100
        div cx
        add al, '0'
        mov [shotname+1], al
        mov ax, dx
        xor dx, dx
        mov cx, 10
        div cx
        add al, '0'
        mov [shotname+2], al
        add dl, '0'
        mov [shotname+3], dl
        mov ax, [shot_no]
        mov [rec], ax
        mov ax, [hx]
        mov [rec+2], ax
        mov ax, [hy]
        mov [rec+4], ax
        mov ax, [facing]
        mov [rec+6], ax
        mov ax, [pose]
        mov [rec+8], ax
        mov ax, [frames]
        mov [rec+10], ax
        mov ax, [cam]
        mov [rec+12], ax
        mov bx, [shots_h]
        mov ah, 0x40
        mov cx, 14
        mov dx, rec
        int 0x21
        jc fail
        ; the time the picture takes is not the walk's: the schedule moves on by it
        mov ah, 0
        int 0x1A
        mov [t1], dx
        call dump
        mov ah, 0
        int 0x1A
        mov ax, dx
        sub ax, [t1]
        add [t0], ax
        inc word [shot_no]
        ret

; DX = the name of a room's panel file (PANEL.BIN): 60 rows of 320 indices, a row at a time, into rows 180 to 239 of the planes.
show_panel:
        mov ax, 0xA000
        mov es, ax
        mov ax, 0x3D00
        int 0x21
        jc fail
        mov [handle], ax
        mov word [prow], 0
.row:
        mov bx, [handle]
        mov ah, 0x3F
        mov cx, 320
        mov dx, rowbuf
        int 0x21
        jc fail
        cmp ax, 320
        jne fail
        xor bp, bp
.plane:
        mov cx, bp
        mov ah, 1
        shl ah, cl
        mov al, 2
        mov dx, 0x3C4
        out dx, ax
        mov ax, [prow]
        add ax, 180
        mov cx, 80
        mul cx
        mov di, ax
        mov bx, rowbuf
        add bx, bp
        mov cx, 80
.col:
        mov al, [bx]
        stosb
        add bx, 4
        loop .col
        inc bp
        cmp bp, 4
        jb .plane
        inc word [prow]
        cmp word [prow], 60
        jb .row
        mov bx, [handle]
        mov ah, 0x3E
        int 0x21
        ret

; The picture: the palette as the DAC gives it back, then the four planes, as SHOT.RAW (shotname).
dump:
        push cs
        pop es
        mov ah, 0x3C
        xor cx, cx
        mov dx, shotname
        int 0x21
        jc fail
        mov [dump_h], ax
        mov dx, 0x3C7
        xor al, al
        out dx, al
        mov dx, 0x3C9
        mov cx, 768
        mov di, palbuf
.read:
        in al, dx
        stosb
        loop .read
        mov bx, [dump_h]
        mov ah, 0x40
        mov cx, 768
        mov dx, palbuf
        int 0x21
        jc fail
        mov word [plane], 0
.dplane:
        mov dx, 0x3CE
        mov al, 4
        mov ah, [plane]
        out dx, ax                      ; read map select
        mov word [vga_off], 0
        mov word [chunks], 16
.chunk:
        mov si, [vga_off]               ; read before DS changes: [vga_off] is in our segment
        push ds
        mov ax, 0xA000
        mov ds, ax
        mov di, dumpbuf
        mov cx, 1200
        rep movsb
        pop ds
        mov [vga_off], si
        mov bx, [dump_h]
        mov ah, 0x40
        mov cx, 1200
        mov dx, dumpbuf
        int 0x21
        jc fail
        dec word [chunks]
        jnz .chunk
        inc word [plane]
        cmp word [plane], 4
        jb .dplane
        mov bx, [dump_h]
        mov ah, 0x3E
        int 0x21
        ret

; ---- the lines of ORDERS.TXT ----
; SI past the line end (the newline is taken), or the end of the orders
to_next_line:
.l:
        cmp si, [orders_end]
        jae .done
        lodsb
        cmp al, 10
        jne .l
.done:
        ret

; AX = the number at SI, after its spaces; SI after its digits
parse_num:
        xor ax, ax
.space:
        cmp byte [si], ' '
        jne .digits
        inc si
        jmp .space
.digits:
        xor bx, bx
        mov bl, [si]
        sub bl, '0'
        cmp bl, 9
        ja .end
        mov cx, 10
        mul cx
        add ax, bx
        inc si
        jmp .digits
.end:
        ret

fail:
        mov ax, 0x0003
        int 0x10
        mov ax, 0x4C01
        int 0x21

%include "modex.inc"

roomname:   db 'ROOM.BIN', 0
panelname:  db 'PANEL.BIN', 0
spritename: db 'SPRITE.BIN', 0
areaname:   db 'AREA.BIN', 0
floorname:  db 'FLOOR.BIN', 0
layersname: db 'LAYERS.BIN', 0
ordersname: db 'ORDERS.TXT', 0
shotsname:  db 'SHOTS.BIN', 0
shotname:   db 'S000.RAW', 0
timingname: db 'TIMING.BIN', 0
tracename:  db 'TRACE.BIN', 0

handle:     dw 0
sprite:     dw 0
big:        dw 0
lay_seg:    dw 0
mouse:      dw 0
was_down:   dw 0
test:       dw 0
t0:         dw 0
t1:         dw 0
due:        dw 0
frames:     dw 0
hx:         dw 0
hy:         dw 0
tx:         dw 0
ty:         dw 0
old_tx:     dw 0
old_ty:     dw 0
cand_x:     dw 0
cand_y:     dw 0
ox:         dw 0
oy:         dw 0
rad:        dw 0
xx:         dw 0
yy:         dw 0
facing:     dw 0
pose:       dw 0
walkphase:  dw 0
moving:     dw 0
nomove:     dw 0
plane:      dw 0
vga_off:    dw 0
chunks:     dw 0
dump_h:     dw 0
shots_h:    dw 0
shot_no:    dw 0
wait_left:  dw 0
ccx:        dw 0
ccy:        dw 0
idx:        db 0
prow:       dw 0
orders_end: dw 0
hl_i:       dw 0
want:       dw 0
trace_bytes: dw 0
li:         dw 0
nlayers:    dw 0
ncorners:   dw 0
area:       times 7 dw 0
rec:        times 7 dw 0
cam:        dw 0
cam_max:    dw 0
src_seg:    dw 0
row:        dw 0
sxx:        dw 0
timing:     times 4 dw 0
rowbuf:     times 320 db 0
palbuf:     times 768 db 0
dumpbuf:    times 1200 db 0
cell:       times CELL_BYTES db 0
orders:     times ORDERS_MAX db 0
trace:      times MAX_FRAMES * 4 db 0
corners:    times MAX_CORNERS * 4 db 0
see:        times MAX_CORNERS * MAX_CORNERS db 0
lay_base:   times MAX_LAYERS dw 0
lay_off:    times MAX_LAYERS dw 0

; the way: the segment being walked, the waypoints, and the search for the way
sx:         dw 0
sy:         dw 0
ex:         dw 0
ey:         dw 0
sdx:        dw 0
sdy:        dw 0
maj:        dw 0
xmaj:       dw 0
sgn:        dw 0
px:         dw 0
py:         dw 0
kk:         dw 0
seg_on:     dw 0
wp_n:       dw 0
wp_i:       dw 0
wpx:        times NODES_MAX dw 0
wpy:        times NODES_MAX dw 0
nn:         dw 0
nx:         times NODES_MAX dw 0
ny:         times NODES_MAX dw 0
dist:       times NODES_MAX dw 0
done:       times NODES_MAX dw 0
prev:       times NODES_MAX dw 0
i:          dw 0
j:          dw 0
best:       dw 0
bestd:      dw 0
cur:        dw 0
