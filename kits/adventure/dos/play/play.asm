; PLAY.COM: the DOS player's loader. It switches to 32-bit protected mode through a DPMI host (CWSDPMI, loaded with
; `CWSDPMI.EXE -p`; the host is swappable). It allocates a block of linear memory (DPMI 0501h) as the player's block and loads into it:
;   PLAYER.BIN  the game (dos/player: the Amiga's rules plus the orders' runner), linked at address 0 (see PLAYER.INC)
;   STORY.BIN, WORDS.BIN  the packed story (dos/packstory, as the Amiga packs it)
;   ORDERS.TXT  the walkthrough's orders (dos/packstory, from story/first/walkthrough.txt)
; The offsets are the ones dos/player/src/lib.rs has. The loader fills the mailbox (MAIL) and far-calls the player through
; rules_far again and again. Each call, the player leaves a request at LIVE_OFF:
;   1 LOAD     a file: its name at NAME_OFF, read to LIVE_OFF+4 (the most LIVE_OFF+8 bytes); LIVE_OFF+12 gets its length,
;              or 0xFFFFFFFF if it is not there
;   2 PRESENT  a screen: the frame at FRAME_OFF is shown, and its record (SCENE_OFF) is appended to SCENE.BIN
;   5 WRITE    a file: its name at NAME_OFF, written from LIVE_OFF+4 (LIVE_OFF+8 bytes); the save of live play (GAME.SAV)
;   4 WAIT     nothing new to show (live play)
;   3 DONE     the orders are over: SAVE.BIN (the first save) and RESULT.TXT (status, steps, checks, room, ended; the line that failed)
; The player's code and data have selectors based at the block, so every address in the image is an offset from the block.
;
;
; Live play: with no ORDERS.TXT the mouse and the keys drive the player. The loader then calls it whenever time has passed (50 ticks a
; second, by the PC's timer), the mouse has moved, or a button or a key went down, and tells it so at NOW_OFF and EVENT_OFF. A screen is
; written to the page of the VGA that is not seen, then shown; the pointer, whose picture the player makes, is laid over it. With a Sound
; Blaster the player also writes ahead of the card into a ring in DOS memory (rust-dos: lib/sb.inc; dos/shared/mixer.rs).
;
; The DOS file calls are made in real mode through DPMI 0301h: rm_int21 is one INT 21h and a far return, and the registers for
; each call are set in the call structure rm_call, which is in this image.
;
; STAGE.TXT: each step writes its letter there (the last one written is where the program stopped). R 32-bit code, K block
; allocated, J selectors set, 1 PLAYER.BIN loaded, 2 STORY.BIN, 3 WORDS.BIN, 4 ORDERS.TXT, 5 mailbox filled, B the player runs,
; V the player is done, P the player panicked (PANIC.BIN has the line), X an exception (FAULT.BIN), O stack overflow,
; S SAVE.BIN written, T RESULT.TXT written,
; D done (the exit code is the status), W a file could not be written, A block
; allocation failed, L a file did not load, F 16-bit code failed, Z a request the loader does not know.
;
;   build:   nasm -f bin -l PLAY.LST -i <folder with PLAYER.INC> -i <rust-dos: bare/lib> dos/play/play.asm -o PLAY.COM
;   run:     CWSDPMI.EXE -p -s-, then PLAY.COM, in a folder with PLAYER.BIN, STORY.BIN, WORDS.BIN and ORDERS.TXT

%macro SETDESC 5
        mov bx, [%1]
        mov ax, 0x0007                  ; set base address
        mov cx, [%2]
        mov dx, [%3]
        int 0x31
        mov bx, [%1]
        mov ax, 0x0008                  ; set limit (4 GB, with the granularity of the flags)
        mov cx, 0xFFFF
        mov dx, 0xFFFF
        int 0x31
        mov bx, [%1]
        mov ax, 0x0009                  ; set access rights (CL) and flags (CH)
        mov cl, %4
        mov ch, %5
        int 0x31
%endmacro

; Loads a file into the block: the handle, the offset in the block, the most bytes, the length variable, the stage letter.
%macro LOADF 5
        mov ax, [%1]
        mov [ld_handle], ax
        mov dword [ld_dest], %2
        mov dword [ld_max], %3
        mov ax, [sel_blk]
        mov [ld_sel], ax
        call load
        cmp byte [ld_bad], 0
        jne pm_load_fail
        cmp dword [ld_len], 0
        je pm_load_fail
        mov eax, [ld_len]
        mov [%4], eax
        mov al, %5
        call mark
%endmacro

; Calls the player through a far pointer: the player's stack is in the block, its data selector is DS and SS, and ES too.
; ES must be our data selector on entry and is on exit; the far pointer is [cs:%1]. Arguments: none for the player (count 0).
%macro RCALL 3                  ; RCALL far pointer, argument buffer, dwords: the player's stack is in the block
        mov [saved_esp], esp            ; interrupts go on: the DPMI host has a stack of its own for them
        mov word [saved_ss], ss
        mov [fault_esp], esp            ; an exception in the call returns to the loader's stack (recover)
        mov word [fault_ss], ss
        mov ax, [sel_blk]
        mov ss, ax
        mov esp, STACK_TOP
%assign k (%3)-1
%rep %3
        push dword [%2 + 4*k]           ; the arguments, the first at the lowest address
%assign k k-1
%endrep
        mov ax, [sel_blk]               ; DS, SS and ES share the block
        mov ds, ax
        mov es, ax
        call far [cs:%1]                ; the far pointer is in the loader's image, read through CS
        mov ax, [cs:sel_data]
        mov ds, ax
        mov es, ax
        mov ax, [cs:saved_ss]
        mov ss, ax
        mov esp, [cs:saved_esp]
        mov ax, [sel_blk]               ; the canary below the player's stack must be intact
        mov es, ax
        cmp dword [es:STACK_CANARY], CANARY
        mov ax, [sel_data]
        mov es, ax
        jne stack_overflow
%endmacro

; Layout of the block, as offsets from its base. dos/player/src/lib.rs has the same numbers.
BLK_SIZE     equ 0x250000               ; linear memory (DPMI 0501h): 2.3 MB
PLAYER_OFF   equ 0x00000                ; the player's image, at most PLAYER_MAX bytes: its code, data and bss
PLAYER_MAX   equ 0x1E000
GAME_OFF     equ 0x1E000                ; the game's state (the player's Game): at most 0x1000 bytes
SAVE_OFF     equ 0x1F000                ; the first save: at most SAVE_MAX bytes
SAVE_MAX     equ 0x1000
MAIL_OFF     equ 0x20000                ; the mailbox: 14 dwords (see dos/player/src/lib.rs, Mail)
RESULT_OFF   equ 0x20100                ; the result text: at most RESULT_MAX bytes
RESULT_MAX   equ 0xE00
ORDERS_OFF   equ 0x21000                ; the walkthrough's orders: at most ORDERS_MAX bytes
ORDERS_MAX   equ 0x6000
STORY_OFF    equ 0x28000                ; the packed story: at most STORY_MAX bytes
STORY_MAX    equ 0x8000
WORDS_OFF    equ 0x30000                ; the packed words: at most WORDS_MAX bytes, below the canary
WORDS_MAX    equ 0x7F00
STACK_CANARY equ 0x37FFC                ; under the player's stack's room: an overflow writes here first
CANARY       equ 0x5EC7A9
STACK_TOP    equ 0x3FFF0                ; the player's stack: the top of the block, growing down
SEED_LO      equ 1                      ; the chance seed; the host writes SAVE0.BIN with the same
FRAME_BYTES  equ 77568                  ; one screen for the VGA's Mode X at 320 x 240: 768 bytes of palette, 4 planes of 19,200
FRAME_PARAS  equ FRAME_BYTES / 16       ; the DOS memory for one screen, in paragraphs (the frame is a whole number of them)
PLANE_BYTES  equ 19200
; Behind the screen in DOS memory: what the real-mode routines of live play and the 32-bit code tell each other.
IO_OFF       equ FRAME_BYTES
IO_PARAS     equ 32
io_lefts     equ 0                      ; presses of the left button since the last look, and where the last one was
io_lx        equ 2
io_ly        equ 4
io_rights    equ 6                      ; the same for the right one
io_rx        equ 8
io_ry        equ 10
io_mx        equ 12                     ; where the mouse is
io_my        equ 14
io_key       equ 16                     ; a key (AH its scan code) and 1; 0: none
io_haskey    equ 18
io_time      equ 20                     ; dword: the BIOS clock, then how far it is from its next tick (1,193,182 a second)
io_count     equ 24
io_dma       equ 26                     ; where the sound card is in its ring
io_page      equ 28                     ; the page that is seen: the offset of its first byte in the VGA's memory
io_old       equ 32                     ; the pointer on that page: byte of a row, row, bytes, rows (0: it is not there), and the new one
io_new       equ 40
io_patch     equ 64                     ; its picture: four planes of 16 rows of 4 bytes
PAGE_BYTES   equ 0x4B00                 ; from one page to the other
; The ring of the sound card: 80 ticks of 400 samples (dos/shared/mixer.rs). 256 - 1,000,000 / 20,000
RING_BYTES   equ 32000
RING_RATE    equ 206
TICK_COUNTS  equ 23864                  ; 1,193,182 / 50
LIVE_OFF     equ 0x20040                ; the request and the answer of a file (dos/player/src/lib.rs, Live): 5 dwords (ev at +16)
NAME_OFF     equ 0x200B0                ; the name of a file to load: 16 bytes, NUL-terminated
EVENT_OFF    equ 0x200C0                ; a live event for the player (dos/player/src/lib.rs, EVENT): kind, a, b (3 dwords)
NOW_OFF      equ 0x200D0                ; live play (dos/player/src/live.rs, Now): 12 dwords
now_ticks    equ NOW_OFF
now_mx       equ NOW_OFF + 4
now_my       equ NOW_OFF + 8
now_ptr_on   equ NOW_OFF + 12
now_ptr_x    equ NOW_OFF + 16
now_ptr_y    equ NOW_OFF + 20
now_ptr_new  equ NOW_OFF + 24
now_ring     equ NOW_OFF + 28
now_played   equ NOW_OFF + 32
now_written  equ NOW_OFF + 36
now_sounds   equ NOW_OFF + 40
now_slen     equ NOW_OFF + 44
PATCH_OFF    equ 0x21000                ; the picture of the pointer: 256 bytes
DIAG_OFF     equ 0x20060                ; the frame checks (dos/player/src/lib.rs, DIAG): copies that differ, then VGA planes that differ
SCENE_OFF    equ 0x20F00                ; the record of a screen (SCENE.BIN gets one a screen): REC bytes
SCENE_REC    equ 256
FRAME_OFF    equ 0x50000                ; the frame of the screen (the player composes it): FRAME_BYTES

        %include "PLAYER.INC"           ; rules_far, rules_panic, rules_line, rules_esp: the offsets in PLAYER.BIN

        bits 16
        org 0x100

start:
        ; A .COM program owns all free memory until it gives some back: shrink the block to 64 KB (ES is the PSP now)
        mov bx, 0x1000
        mov ah, 0x4A
        int 0x21
        mov [real_cs], cs
        mov [real_ss], ss
        ; the real-mode call structure: ES, DS, CS, SS, SP and the routine (IP) for every DPMI 0301h call from here on
        mov [rm_call+34], cs
        mov [rm_call+36], cs
        mov [rm_call+44], cs
        mov [rm_call+48], ss
        mov word [rm_call+46], 0xF000
        mov word [rm_call+42], rm_int21

        xor eax, eax
        mov ax, cs
        shl eax, 4
        mov [lin_base], eax             ; linear address of the segment

        mov ax, 0x1687                  ; is a DPMI host here? ES:DI = the mode switch, SI = paragraphs of host data
        int 0x2F
        test ax, ax
        jnz nohost
        mov [entry_off], di
        mov [entry_seg], es
        test si, si
        jz .no_data
        mov bx, si
        mov ah, 0x48
        int 0x21
        jc nohost
        mov es, ax                      ; the host's data block is in ES for the switch
.no_data:
        ; the four files, opened in real mode: their handles stay valid for the reads through 0301h
        mov ax, 0x3D00
        mov dx, name_player
        int 0x21
        jc open_fail
        mov [h_player], ax
        mov ax, 0x3D00
        mov dx, name_story
        int 0x21
        jc open_fail
        mov [h_story], ax
        mov ax, 0x3D00
        mov dx, name_words
        int 0x21
        jc open_fail
        mov [h_words], ax
        mov ax, 0x3D00
        mov dx, name_orders
        int 0x21
        jc .no_orders                   ; no ORDERS.TXT: live play, with the mouse and the keys
        mov [h_orders], ax
        jmp .orders_done
.no_orders:
        mov byte [live_mode], 1
.orders_done:
        ; one screen of DOS memory, for the frames the player shows (present)
        mov bx, FRAME_PARAS + IO_PARAS
        mov ah, 0x48
        int 0x21
        jc block_fail
        mov [conv_seg], ax
        cmp byte [live_mode], 0
        je .no_live
        call sound_on
        call timer_on
.no_live:
        call modex_on                   ; VGA Mode X, 320 x 240, unchained (the frames are planes)
        call mouse_on                   ; a mouse driver (INT 33h), with its range the screen's dots

        ; AX = 1: a 32-bit client (CWSDPMI refuses AX = 0 with "16-bit DPMI unsupported.", and its client code stays 16-bit)
        mov ax, 1
        call far [entry_off]            ; to protected mode, and back here
        jmp pm16

block_fail:
        mov dx, msg_block
        mov ah, 0x09
        int 0x21
        mov ax, 0x4C04
        int 0x21

nohost:
        mov dx, msg_nohost
        mov ah, 0x09
        int 0x21
        mov ax, 0x4C01
        int 0x21

open_fail:
        mov dx, msg_open
        mov ah, 0x09
        int 0x21
        mov ax, 0x4C03
        int 0x21

pm16:
        mov ax, 0x0000                  ; five descriptors in a row: code, data, block (data), block (code), screen buffer (data)
        mov cx, 5
        int 0x31
        jc pm_fail
        mov [sel_code], ax
        add ax, 8
        mov [sel_data], ax
        add ax, 8
        mov [sel_blk], ax
        add ax, 8
        mov [sel_rcode], ax
        add ax, 8
        mov [sel_conv], ax
        SETDESC sel_code, lin_base+2, lin_base, 0xFA, 0xC0 ; code, 32-bit, at the segment's base
        SETDESC sel_data, lin_base+2, lin_base, 0xF2, 0xC0 ; data, 32-bit, at the segment's base
        SETDESC sel_blk, zero, zero, 0xF2, 0xC0            ; the block's data: its base is set in 32-bit code
        SETDESC sel_rcode, zero, zero, 0xFA, 0xC0          ; the player's code: the same base
        SETDESC sel_conv, zero, zero, 0xF2, 0xC0           ; the screen buffer: its base is set in 32-bit code
        mov ax, [sel_code]
        mov [pm_ptr+4], ax
        o32 jmp far [pm_ptr]            ; into the 32-bit code below

pm_fail:
        mov dx, msg_pm
        mov ah, 0x09
        int 0x21
        mov ax, 0x4C02
        int 0x21

; The real-mode routine the host calls for every DOS call (DPMI 0301h): the registers are the call structure's.
rm_int21:
        int 0x21
        retf

; The real-mode routines of the screen, called through DPMI 0301h (the call structure says the segments). They are here, not in
; the 32-bit code: the VGA's ports are not open to the protected-mode client.

; rm_int10: the BIOS video call in AX (text mode again at the end)
rm_int10:
        int 0x10
        retf

; rm_frame: one screen. DS = the screen buffer (the palette, then the four planes), ES = A000h, DI = the page. Each plane goes to its bit
; of the sequencer's map mask, 19,200 bytes (80 a row, 240 rows) each. The buffer is longer than 64 KB, so DS moves on with the
; planes. The page is not seen yet: rm_show does that.
rm_frame:
        mov bp, ds
        mov dx, di
        mov ax, bp
        add ax, 768 / 16                ; after the palette
        mov ds, ax
        mov bl, 1                       ; the map mask of plane 0
        cld
.plane:
        push dx
        mov dx, 0x3C4
        mov al, 2                       ; sequencer, map mask
        mov ah, bl
        out dx, ax
        pop dx
        xor si, si
        mov di, dx
        mov cx, PLANE_BYTES / 4
        rep movsd
        mov ax, ds
        add ax, PLANE_BYTES / 16
        mov ds, ax
        shl bl, 1
        cmp bl, 0x10
        jne .plane
        mov ds, bp                      ; the next call goes on with it
        retf

; rm_show: the page DI is shown, and in the next vertical blank the palette goes to the DAC. DS = the screen buffer.
rm_show:
        mov dx, di
        mov ah, dh                      ; where the picture begins: the low byte is 0 for both pages
        mov dx, 0x3D4
        mov al, 0x0C
        out dx, ax
        mov dx, 0x3DA
.shown:
        in al, dx                       ; a blank that has begun has the old page still
        test al, 8
        jnz .shown
.blank:
        in al, dx
        test al, 8
        jz .blank
        xor si, si
        mov dx, 0x3C8
        xor al, al
        out dx, al                      ; the DAC: from entry 0
        inc dx                          ; 3C9h: the colours
        mov cx, 768
        rep outsb
        retf

; rm_check: the test of a screen. DS = the screen buffer, ES = the VGA (A000h), DI = the page: each plane of the VGA is read back
; (the read map) and compared with the plane in the buffer. Returns in BX the number of planes that differ (0 when the screen is right).
rm_check:
        xor bx, bx                      ; BL: the plane, BH: the planes that differ
        mov bp, di
        mov ax, ds
        add ax, 768 / 16                ; after the palette
        mov ds, ax
        cld
.plane:
        mov dx, 0x3CE
        mov al, 4                       ; graphics: the read map select
        mov ah, bl
        out dx, ax
        xor si, si
        mov di, bp
        mov cx, PLANE_BYTES / 2
        repe cmpsw                      ; DS:SI (the buffer) against ES:DI (the VGA)
        je .same
        inc bh
.same:
        mov ax, ds
        add ax, PLANE_BYTES / 16
        mov ds, ax
        inc bl
        cmp bl, 4
        jne .plane
        mov bl, bh
        xor bh, bh
        retf

; rm_pointer: takes the pointer off the page that is seen and lays it down anew. DS = the record behind the screen buffer (io_...), ES =
; A000h. What was behind it comes from the screen buffer.
rm_pointer:
        cld
        cmp word [io_old + 6], 0        ; nothing to take away: nothing flickers, and the page may not be seen yet
        je .now
        mov dx, 0x3DA                   ; while the beam is not in the picture
        mov cx, 0xFFFF
.blank:
        in al, dx
        test al, 8
        loopz .blank
.now:
        mov bl, 1                       ; the map mask of plane 0
        mov ax, ds
        sub ax, (FRAME_BYTES - 768) / 16
        mov fs, ax                      ; plane 0 of the screen buffer
        mov si, io_patch
.plane:
        mov dx, 0x3C4
        mov al, 2
        mov ah, bl
        out dx, ax
        mov dx, [io_old + 6]
        test dx, dx
        jz .away
        imul di, [io_old + 2], 80
        add di, [io_old]
        mov bp, di
        add di, [io_page]
.old_row:
        mov cx, [io_old + 4]
.old_byte:
        mov al, [fs:bp]
        inc bp
        stosb
        loop .old_byte
        sub di, [io_old + 4]
        sub bp, [io_old + 4]
        add di, 80
        add bp, 80
        dec dx
        jnz .old_row
.away:
        mov dx, [io_new + 6]
        test dx, dx
        jz .laid
        imul di, [io_new + 2], 80
        add di, [io_new]
        add di, [io_page]
        push si
.new_row:
        mov cx, [io_new + 4]
        push si
        rep movsb
        pop si
        add si, 4
        sub di, [io_new + 4]
        add di, 80
        dec dx
        jnz .new_row
        pop si
.laid:
        add si, 64
        mov ax, fs
        add ax, PLANE_BYTES / 16
        mov fs, ax
        shl bl, 1
        cmp bl, 0x10
        jne .plane
        retf

; rm_look: one look at the mouse, the keyboard, the clock and the sound card. DS = the record behind the screen buffer (io_...), ES = the
; image. A key is taken only when the last one was (io_haskey is 0): the BIOS keeps the others.
rm_look:
        cmp byte [es:mouse_ok], 0
        je .keys
        mov ax, 5                       ; presses of a button since the last question
        xor bx, bx
        int 0x33
        mov [io_lefts], bx
        mov [io_lx], cx
        mov [io_ly], dx
        mov ax, 5
        mov bx, 1
        int 0x33
        mov [io_rights], bx
        mov [io_rx], cx
        mov [io_ry], dx
        mov ax, 3
        int 0x33
        mov [io_mx], cx
        mov [io_my], dx
.keys:
        cmp word [io_haskey], 0
        jne .none
        mov ah, 1
        int 0x16
        jz .none
        mov ah, 0
        int 0x16
        mov [io_key], ax
        mov word [io_haskey], 1
.none:
        push es
        mov ax, 0x0040
        mov es, ax
        pushf
        cli
        xor al, al                      ; the timer keeps its count for us
        out 0x43, al
        in al, 0x40
        mov ah, al
        in al, 0x40
        xchg al, ah
        mov [io_count], ax
        mov eax, [es:0x6C]
        mov [io_time], eax
        popf
        pop es
        push ds
        mov ax, es
        mov ds, ax
        call sb_look
        pop ds
        mov [io_dma], ax
        retf

; rm_dma: where the sound card is, in AX. DS = the image.
rm_dma:
        call sb_look
        retf

; rm_quiet: the sound card stops, and the timer counts as it did before. DS = the image.
rm_quiet:
        call sb_stop
        mov al, 0x36
        out 0x43, al
        xor al, al
        out 0x40, al
        out 0x40, al
        retf

        %include "sb.inc"

; timer_on: the PC's timer goes down by one and not by two, at the same 18.2 ticks a second, so that one can read how far it is.
timer_on:
        mov al, 0x34
        out 0x43, al
        xor al, al
        out 0x40, al
        out 0x40, al
        ret

; sound_on: a Sound Blaster and DOS memory for its ring, which must lie within 64 KB: twice as much is taken, one half of it does.
; ring_seg stays 0 when there is no sound. SOUND.BIN is opened here too (h_sound).
sound_on:
        mov ax, 0x3D00
        mov dx, name_sound
        int 0x21
        jc .none
        mov [h_sound], ax
        mov ax, cs
        mov es, ax                      ; the PSP
        call sb_find
        jc .none
        mov bx, RING_BYTES / 8
        mov ah, 0x48
        int 0x21
        jc .none
        mov dx, ax
        and dx, 0x0FFF
        cmp dx, 0x1000 - RING_BYTES / 16
        jbe .fits
        add ax, RING_BYTES / 16
.fits:
        mov [ring_seg], ax
        mov es, ax
        xor di, di
        mov cx, RING_BYTES / 2
        mov ax, SB_SILENCE * 0x0101
        cld
        rep stosw
.none:
        ret

; rm_pause: about a second, as the BIOS clock ticks (18.2 a second)
rm_pause:
        mov ax, 0x0040
        mov es, ax
        mov cx, 18
        mov bx, [es:0x6C]
.tick:
        cmp [es:0x6C], bx
        je .tick
        mov bx, [es:0x6C]
        loop .tick
        retf

; rm_sound: the card begins to read its ring (sb_start). DS = the image.
rm_sound:
        call sb_start
        retf

; mouse_on: a mouse driver? (INT 33h AX=0 gives AX FFFFh when there is one). Its range is the screen's dots, 0..319 x 0..239.
mouse_on:
        mov byte [mouse_ok], 0
        xor ax, ax
        int 0x33
        cmp ax, 0xFFFF
        jne .none
        mov byte [mouse_ok], 1
        mov ax, 7                       ; horizontal range
        xor cx, cx
        mov dx, 319
        int 0x33
        mov ax, 8                       ; vertical range
        xor cx, cx
        mov dx, 239
        int 0x33
.none:
        ret

; modex_on: VGA Mode X at 320 x 240, unchained (the usual register values of that mode): mode 13h first, then the registers.
modex_on:
        mov ax, 0x0013
        int 0x10
        mov dx, 0x3C2                   ; the miscellaneous output
        mov al, 0xE3
        out dx, al
        mov dx, 0x3C4                   ; the sequencer: reset, then the registers, then the reset is released
        mov ax, 0x0100
        out dx, ax
        mov ax, 0x0101                  ; clocking: 8 dots
        out dx, ax
        mov ax, 0x0F02                  ; map mask: all four planes
        out dx, ax
        mov ax, 0x0003
        out dx, ax
        mov ax, 0x0604                  ; memory: not chained, so each plane is a bit of the map mask
        out dx, ax
        mov ax, 0x0300                  ; the reset released
        out dx, ax
        mov dx, 0x3D4                  ; the CRTC: unprotected first, so that 0-7 can be written
        mov ax, 0x2C11
        out dx, ax
%macro CRTC 2
        mov ax, ((%2) << 8) | (%1)
        out dx, ax
%endmacro
        CRTC 0x00, 0x5F
        CRTC 0x01, 0x4F
        CRTC 0x02, 0x50
        CRTC 0x03, 0x82
        CRTC 0x04, 0x54
        CRTC 0x05, 0x80
        CRTC 0x06, 0x0D
        CRTC 0x07, 0x3E
        CRTC 0x08, 0x00
        CRTC 0x09, 0x41
        CRTC 0x10, 0xEA
        CRTC 0x12, 0xDF
        CRTC 0x13, 0x28                 ; 80 bytes a row in each plane
        CRTC 0x14, 0x00
        CRTC 0x15, 0xE7
        CRTC 0x16, 0x06
        CRTC 0x17, 0xE3                 ; byte mode
        mov dx, 0x3C4                   ; the planes are cleared: 64 KB of each, all four at once
        mov ax, 0x0F02
        out dx, ax
        mov ax, 0xA000
        mov es, ax
        xor di, di
        mov cx, 0x8000
        xor ax, ax
        rep stosw
        ret                             ; a near call from the start code

; ---- 32-bit protected mode from here on ----

        bits 32
pm32_entry:
        mov ax, [sel_data]
        mov ds, ax
        mov es, ax
        mov al, 'R'
        call mark

        ; the block: 2 MB of linear memory (DPMI 0501h: BX:CX = the size; on return BX:CX = the linear address)
        mov bx, BLK_SIZE >> 16
        mov cx, BLK_SIZE & 0xFFFF
        mov ax, 0x0501
        int 0x31
        jc pm_alloc_fail
        movzx eax, bx
        shl eax, 16
        mov ax, cx
        mov [blk_lin], eax
        mov al, 'K'                     ; the block is allocated
        call mark
        ; the base of the block's selectors: CX = high word, DX = low word of the linear address (0007h). The mark above
        ; changed EAX, so the address is read back from blk_lin.
        mov eax, [blk_lin]
        mov ecx, eax
        shr ecx, 16
        mov edx, eax
        mov bx, [sel_blk]
        mov ax, 0x0007
        int 0x31
        jc pm_alloc_fail
        mov ecx, [blk_lin]
        shr ecx, 16
        mov edx, [blk_lin]
        mov bx, [sel_rcode]
        mov ax, 0x0007
        int 0x31
        jc pm_alloc_fail
        ; the screen buffer's selector: its base is the segment's linear address (the same way)
        movzx eax, word [conv_seg]
        shl eax, 4
        mov ecx, eax
        shr ecx, 16
        mov edx, eax
        mov bx, [sel_conv]
        mov ax, 0x0007
        int 0x31
        jc pm_alloc_fail
        mov al, 'J'                     ; the selectors have the block's base
        call mark

        ; SCENE.BIN: made empty here; each screen's record is appended to it
        mov eax, 0x3C00
        xor ecx, ecx
        mov edx, name_scene
        call dos21
        cmp byte [cf_flag], 0
        jne pm_write_fail
        movzx ebx, ax
        mov eax, 0x3E00
        call dos21

        ; the four files into the block
        LOADF h_player, PLAYER_OFF, PLAYER_MAX, player_len, '1'
        LOADF h_story, STORY_OFF, STORY_MAX, story_len, '2'
        LOADF h_words, WORDS_OFF, WORDS_MAX, words_len, '3'
        cmp byte [live_mode], 0
        jne no_orders_load              ; live play has no orders
        LOADF h_orders, ORDERS_OFF, ORDERS_MAX, orders_len, '4'
no_orders_load:
        call sounds_load

        ; the mailbox (dos/player/src/lib.rs, Mail): the story, the words and the orders, the seed; the player writes the rest
        mov ax, [sel_blk]
        mov es, ax
        mov dword [es:STACK_CANARY], CANARY ; the player's stack: the words end below this
        mov dword [es:DIAG_OFF], 0      ; the frame checks: copies that differ, VGA planes that differ
        mov dword [es:DIAG_OFF+4], 0
        mov dword [es:MAIL_OFF+0], STORY_OFF
        mov eax, [story_len]
        mov [es:MAIL_OFF+4], eax
        mov dword [es:MAIL_OFF+8], WORDS_OFF
        mov eax, [words_len]
        mov [es:MAIL_OFF+12], eax
        mov dword [es:MAIL_OFF+16], ORDERS_OFF
        mov eax, [orders_len]
        mov [es:MAIL_OFF+20], eax
        mov dword [es:MAIL_OFF+24], SEED_LO
        mov dword [es:MAIL_OFF+28], 0
        movzx eax, byte [mouse_ok]      ; the mouse driver answered (dos/player: Mail.mouse, RESULT's "mouse")
        mov [es:MAIL_OFF+56], eax
        mov dword [es:MAIL_OFF+32], 0   ; save_len, result_len, status: written by the player
        mov dword [es:MAIL_OFF+36], 0
        mov dword [es:MAIL_OFF+40], 0
        mov ecx, 12                     ; live play: nothing has happened yet
        mov edi, NOW_OFF
        xor eax, eax
        rep stosd
        mov eax, [ring_off]
        mov [es:now_ring], eax
        mov eax, [sounds_off]
        mov [es:now_sounds], eax
        mov eax, [sounds_len]
        mov [es:now_slen], eax
        mov ax, [sel_data]
        mov es, ax
        mov al, '5'
        call mark

        ; the far pointer to the player's entry (rules_far) with the code selector based at the block
        mov ax, [sel_rcode]
        mov [fp_player+4], ax

        ; the exceptions the player could raise are recorded (FAULT.BIN), not fatal
        mov bx, 0x00
        mov edx, exc_00
        call set_exc
        mov bx, 0x06
        mov edx, exc_06
        call set_exc
        mov bx, 0x0C
        mov edx, exc_0c
        call set_exc
        mov bx, 0x0D
        mov edx, exc_0d
        call set_exc
        mov bx, 0x0E
        mov edx, exc_0e
        call set_exc
        mov bx, 0x0A
        mov edx, exc_0a
        call set_exc
        mov bx, 0x0B
        mov edx, exc_0b
        call set_exc
        mov bx, 0x10
        mov edx, exc_10
        call set_exc
        mov bx, 0x11
        mov edx, exc_11
        call set_exc

        mov al, 'B'                     ; the player runs: its orders, screen by screen, then the result
        call mark
pm_step:
        RCALL fp_player, no_args, 0     ; the player runs to its next request
        mov ax, [sel_blk]
        mov es, ax
        cmp dword [es:rules_panic], 0x50
        mov ax, [sel_data]
        mov es, ax
        je pm_panic
        mov ax, [sel_blk]
        mov es, ax
        mov ebx, [es:LIVE_OFF]          ; the request: 1 load a file, 2 show a screen, 3 done
        mov ax, [sel_data]
        mov es, ax
        cmp ebx, 1
        je req_load
        cmp ebx, 2
        je req_present
        cmp ebx, 3
        je pm_report
        cmp ebx, 4
        je req_wait
        cmp ebx, 5
        je req_write
        mov al, 'Z'                     ; a request the loader does not know
        call mark
        mov ax, 0x4C08
        jmp leave_dos

pm_report:
        mov al, 'V'                     ; the player is done
        call mark

        ; the player's report, from the mailbox; a panic is seen in its flag (rules_panic, 0x50)
        mov ax, [sel_blk]
        mov es, ax
        cmp dword [es:rules_panic], 0x50
        mov eax, [es:MAIL_OFF+32]
        mov [save_len], eax
        mov eax, [es:MAIL_OFF+36]
        mov [result_len], eax
        mov eax, [es:MAIL_OFF+40]
        mov [mail_status], eax
        mov eax, [es:MAIL_OFF+48]
        mov [mail_steps], eax
        mov ax, [sel_data]
        mov es, ax
        je pm_panic

        ; SAVE.BIN: the first save, if it was made
        cmp dword [save_len], SAVE_MAX
        ja pm_write_fail
        cmp dword [save_len], 0
        je .nosave
        mov dword [dmp_name], name_save
        mov dword [dmp_off], SAVE_OFF
        mov eax, [save_len]
        mov [dmp_len], eax
        call write_block
        cmp byte [cf_flag], 0
        jne pm_write_fail
        mov al, 'S'
        call mark
.nosave:
        ; RESULT.TXT: the orders' result text, if there is one
        cmp dword [result_len], RESULT_MAX
        ja pm_write_fail
        cmp dword [result_len], 0
        je .noresult
        mov dword [dmp_name], name_result
        mov dword [dmp_off], RESULT_OFF
        mov eax, [result_len]
        mov [dmp_len], eax
        call write_block
        cmp byte [cf_flag], 0
        jne pm_write_fail
        mov al, 'T'
        call mark
.noresult:
        call text_mode
        mov al, 'D'
        call mark
        mov al, [mail_status]           ; the exit code: the player's status (0 the game ended)
        mov ah, 0x4C
        jmp leave_dos

; leave_dos: the program ends, AX as for INT 21h. The sound card must not read on, and the timer is as it was.
leave_dos:
        cmp byte [live_mode], 0
        je .quiet
        push eax
        mov ax, [real_cs]
        mov [rm_call+34], ax
        mov [rm_call+36], ax
        mov word [rm_call+42], rm_quiet
        call rm_go
        pop eax
.quiet:
        int 0x21

pm_panic:
        mov al, 'P'
        call mark
        mov ax, [sel_blk]               ; the line of the panic, for PANIC.BIN
        mov es, ax
        mov eax, [es:rules_line]
        mov [panic_line], eax           ; stored before ES and AX change (DS is the loader's data)
        mov ax, [sel_data]
        mov es, ax
        mov eax, 0x3C00                 ; create PANIC.BIN
        xor ecx, ecx
        mov edx, name_panic
        call dos21
        movzx ebx, ax
        mov eax, 0x4000                 ; write the line: 4 bytes
        mov ecx, 4
        mov edx, panic_line
        call dos21
        mov eax, 0x3E00
        call dos21
        mov ax, 0x4C05
        jmp leave_dos

pm_alloc_fail:
        mov al, 'A'
        call mark
        mov ax, 0x4C02
        jmp leave_dos

pm_load_fail:
        mov al, 'L'
        call mark
        mov ax, 0x4C02
        jmp leave_dos

pm_write_fail:
        mov al, 'W'
        call mark
        mov ax, 0x4C02
        jmp leave_dos

; req_load: the player asked for a file. Its name is copied from the block to live_name (DOS reads the image's copy); the bytes go to
; LIVE_OFF+4 in the block, at most LIVE_OFF+8. The answer is written to LIVE_OFF+12: the length, or 0xFFFFFFFF if the file is not
; there. A file that does not fit or cannot be read is a load failure.
req_load:
        mov ax, [sel_blk]
        push ds
        mov ds, ax
        mov esi, NAME_OFF
        mov edi, live_name
        mov ecx, 16
        rep movsb
        pop ds
        mov ax, [sel_blk]
        mov es, ax
        mov eax, [es:LIVE_OFF+4]
        mov [ld_dest], eax
        mov eax, [es:LIVE_OFF+8]
        mov [ld_max], eax
        mov ax, [sel_data]
        mov es, ax
        mov ax, [sel_blk]
        mov [ld_sel], ax
        mov eax, 0x3D00                 ; open it for reading
        mov edx, live_name
        call dos21
        cmp byte [cf_flag], 0
        jne .missing
        mov [ld_handle], ax
        call load
        cmp byte [ld_bad], 0
        jne pm_load_fail
        movzx ebx, word [ld_handle]
        mov eax, 0x3E00                 ; close it
        call dos21
        mov eax, [ld_len]
        jmp .answer
.missing:
        mov eax, 0xFFFFFFFF
.answer:
        mov [got_val], eax
        mov ax, [sel_blk]
        mov es, ax
        mov eax, [got_val]
        mov [es:LIVE_OFF+12], eax
        mov ax, [sel_data]
        mov es, ax
        jmp pm_step

; req_write: the player asked to write a file (the save, in live play): its name is copied from the block as req_load copies it; the
; bytes are the block's, from LIVE_OFF+4 (the most LIVE_OFF+8 of them). A file that cannot be written is a write failure.
req_write:
        mov ax, [sel_blk]
        push ds
        mov ds, ax
        mov esi, NAME_OFF
        mov edi, live_name
        mov ecx, 16
        rep movsb
        pop ds
        mov ax, [sel_blk]
        mov es, ax
        mov eax, [es:LIVE_OFF+4]
        mov [dmp_off], eax
        mov eax, [es:LIVE_OFF+8]
        mov [dmp_len], eax
        mov ax, [sel_data]
        mov es, ax
        mov dword [dmp_name], live_name
        call write_block
        cmp byte [cf_flag], 0
        jne pm_write_fail
        jmp pm_step

; req_present: the player's screen. The frame is copied from the block to the screen buffer, shown (present), and the record of
; the screen is appended to SCENE.BIN. A failure to write the record is a write failure.
req_present:
        mov ax, [sel_conv]
        mov es, ax
        mov ax, [sel_blk]
        push ds
        mov ds, ax
        mov esi, FRAME_OFF
        xor edi, edi
        mov ecx, FRAME_BYTES / 4
        rep movsd
        cmp byte [cs:checked], 0        ; ZF for .copy_ok
        jne .no_check
        mov esi, FRAME_OFF              ; the diagnostic: the buffer must equal the block's frame (DIAG_OFF)
        xor edi, edi
        mov ecx, FRAME_BYTES
        repe cmpsb                      ; DS:ESI (the block) against ES:EDI (the buffer)
        jmp .compared
.no_check:
        cmp eax, eax
.compared:
        pop ds
        je .copy_ok
        mov ax, [sel_blk]
        mov es, ax
        inc dword [es:DIAG_OFF]
.copy_ok:
        mov ax, [sel_data]
        mov es, ax
        call present
        cmp byte [live_mode], 0
        jne .live
        call append_scene
        cmp byte [cf_flag], 0
        jne pm_write_fail
        jmp pm_step
.live:
; req_wait: the player has nothing new to show (live play): the pointer, then whatever happens next, then the player again.
req_wait:
        call lay_pointer
        call live_next
        jmp pm_step

; live_next: looks until time has passed, the mouse has moved, or a button or a key was pressed, and writes it down for the player
; (NOW_OFF; EVENT_OFF: kind 1 a left click (a x, b y), 2 a right click (a x, b y), 3 a key (a its PC scan code)). One press at a time: what
; came besides waits for the next call.
live_next:
        mov word [rm_call+42], rm_look
        mov ax, [conv_seg]
        add ax, FRAME_PARAS
        mov [rm_call+36], ax            ; DS: the record
        mov word [rm_call+32], 0x0200  ; FLAGS with IF: the clock and the keyboard have interrupts
        mov ax, [real_cs]
        mov [rm_call+34], ax            ; ES: the image
        call rm_go
        mov ax, [real_cs]
        mov [rm_call+36], ax
        mov [rm_call+34], ax
        mov word [rm_call+42], rm_int21

        mov ax, [sel_conv]
        mov es, ax
        mov edi, IO_OFF
        ; the time: the clock's ticks of 65,536 counts, and the count that goes down
        mov eax, [es:edi+io_time]
        shl eax, 16
        movzx ecx, word [es:edi+io_count]
        neg cx                          ; 0 is the whole tick
        movzx ecx, cx
        add eax, ecx
        mov ecx, eax
        sub ecx, [time_last]
        js .back
        cmp ecx, 1 << 24
        ja .jump
        mov [time_last], eax
        add [time_over], ecx
        jmp .timed
.back:                                  ; the count has begun anew and the clock has not heard of it yet: at the next look
        cmp ecx, -(1 << 18)
        jg .timed
.jump:                                  ; midnight, or the first look
        mov [time_last], eax
.timed:
        call played_on                  ; ES:EDI + io_dma
        ; the presses
        cmp word [es:edi+io_lefts], 0
        je .no_left
        mov byte [left_waits], 1
        mov eax, [es:edi+io_lx]         ; x and y
        mov [left_at], eax
.no_left:
        cmp word [es:edi+io_rights], 0
        je .no_right
        mov byte [right_waits], 1
        mov eax, [es:edi+io_rx]
        mov [right_at], eax
.no_right:
        xor eax, eax
        xor edx, edx
        mov ecx, [left_at]
        cmp byte [left_waits], 1
        jne .right
        mov byte [left_waits], 0
        inc eax
        jmp .point
.right:
        mov ecx, [right_at]
        cmp byte [right_waits], 1
        jne .key
        mov byte [right_waits], 0
        mov eax, 2
.point:
        mov edx, ecx
        shr edx, 16
        and ecx, 0xFFFF
        jmp .event
.key:
        cmp word [es:edi+io_haskey], 0
        je .event
        movzx ecx, byte [es:edi+io_key+1]
        mov word [es:edi+io_haskey], 0
        mov eax, 3
.event:
        movzx esi, word [es:edi+io_mx]
        movzx edi, word [es:edi+io_my]
        mov bx, [sel_blk]
        mov es, bx
        test eax, eax
        jz .nothing
        mov [es:EVENT_OFF], eax
        mov [es:EVENT_OFF+4], ecx
        mov [es:EVENT_OFF+8], edx
        mov dword [es:LIVE_OFF+16], 1   ; Live::ev: the player takes the event
.nothing:
        mov ebx, eax                    ; not 0: there is something to call for
        cmp esi, [es:now_mx]
        je .same_x
        inc ebx
.same_x:
        cmp edi, [es:now_my]
        je .same_y
        inc ebx
.same_y:
        mov [es:now_mx], esi
        mov [es:now_my], edi
        mov eax, [time_over]
        xor edx, edx
        mov ecx, TICK_COUNTS
        div ecx
        mov [time_over], edx
        add [es:now_ticks], eax
        add ebx, [es:now_ticks]
        mov eax, [played]
        mov [es:now_played], eax
        mov ax, [sel_data]
        mov es, ax
        test ebx, ebx
        jz live_next
        ret

; played_on: the sound card has gone on: ES:EDI+io_dma is where it is. Counts what it has played. Keeps ES and EDI.
played_on:
        cmp dword [ring_off], 0
        je .none
        movzx eax, word [es:edi+io_dma]
        mov ecx, eax
        sub ecx, [ring_last]
        jns .on
        add ecx, RING_BYTES
.on:
        mov [ring_last], eax
        add [played], ecx
.none:
        ret

; sound_waits: called while files are read. The sound card must not play what is behind it once more: when it has come to the end
; of what was written, the ring is silence.
sound_waits:
        cmp dword [ring_off], 0
        je .none
        push es
        mov word [rm_call+42], rm_dma
        mov word [rm_call+32], 0x0200
        call rm_go
        mov word [rm_call+42], rm_int21
        mov ax, [sel_conv]
        mov es, ax
        mov edi, IO_OFF
        mov ax, [rm_call+28]
        mov [es:edi+io_dma], ax
        call played_on
        mov ax, [sel_blk]
        mov es, ax
        mov eax, [es:now_written]
        sub eax, [played]
        jns .good
        mov edi, [ring_off]
        mov ecx, RING_BYTES / 4
        mov eax, SB_SILENCE * 0x01010101
        rep stosd
.good:
        pop es
.none:
        ret

; sounds_load: with a sound card, SOUND.BIN goes into a block of memory of its own (sounds_off: its place seen from the player's block),
; and the card begins to read the silent ring. Without the memory or the file there is no sound. ES is the data on entry and exit.
sounds_load:
        cmp word [ring_seg], 0
        je .none
        movzx ebx, word [h_sound]       ; its length: to the end and back
        mov eax, 0x4202
        xor ecx, ecx
        xor edx, edx
        call dos21
        mov ax, [rm_call+20]            ; DX:AX
        shl eax, 16
        mov ax, [rm_call+28]
        mov [sounds_len], eax
        mov eax, 0x4200
        xor ecx, ecx
        xor edx, edx
        call dos21
        mov ecx, [sounds_len]
        test ecx, ecx
        jz .none
        mov ebx, ecx
        shr ebx, 16
        mov ax, 0x0501
        int 0x31
        jc .silent
        shl ebx, 16
        mov bx, cx
        sub ebx, [blk_lin]
        mov [sounds_off], ebx
        mov ax, [h_sound]
        mov [ld_handle], ax
        mov [ld_dest], ebx
        mov eax, [sounds_len]
        mov [ld_max], eax
        mov ax, [sel_blk]
        mov [ld_sel], ax
        call load
        cmp byte [ld_bad], 0
        jne .silent
        mov dword [rm_call+28], 0       ; the card begins
        mov ax, [ring_seg]
        mov [rm_call+28], ax
        mov dword [rm_call+24], RING_BYTES
        mov dword [rm_call+16], RING_RATE
        mov word [rm_call+42], rm_sound
        call rm_go
        mov word [rm_call+42], rm_int21
        movzx eax, word [ring_seg]
        shl eax, 4
        sub eax, [blk_lin]
        mov [ring_off], eax
        ret
.silent:
        mov dword [sounds_len], 0
.none:
        ret

; lay_pointer: the pointer as the player wants it (now_ptr_...), if anything about it is new.
lay_pointer:
        mov ax, [sel_blk]
        mov es, ax
        cmp dword [es:now_ptr_new], 0
        jne .new
        mov ax, [sel_data]
        mov es, ax
        ret
.new:
        mov dword [es:now_ptr_new], 0
        mov ebx, [es:now_ptr_x]
        mov ecx, [es:now_ptr_y]
        mov edx, 80                     ; the bytes that are left in the row, the rows that are left: at most 4 and 16
        sub edx, ebx
        cmp edx, 4
        jbe .wide
        mov edx, 4
.wide:
        mov esi, 240
        sub esi, ecx
        cmp esi, 16
        jbe .high
        mov esi, 16
.high:
        cmp dword [es:now_ptr_on], 0
        jne .on
        xor esi, esi
.on:
        mov ax, [sel_conv]
        mov es, ax
        mov edi, IO_OFF
        mov [es:edi+io_new], bx
        mov [es:edi+io_new+2], cx
        mov [es:edi+io_new+4], dx
        mov [es:edi+io_new+6], si
        mov ax, [page]
        mov [es:edi+io_page], ax
        push ds
        mov ax, [sel_blk]
        mov ds, ax
        mov esi, PATCH_OFF
        add edi, io_patch
        mov ecx, 64
        rep movsd
        pop ds
        mov ax, [conv_seg]
        add ax, FRAME_PARAS
        mov [rm_call+36], ax            ; DS: the record
        mov word [rm_call+34], 0xA000   ; ES: the VGA
        mov word [rm_call+32], 0x0200
        mov word [rm_call+42], rm_pointer
        call rm_go
        mov word [rm_call+42], rm_int21
        mov ax, [real_cs]
        mov [rm_call+34], ax
        mov [rm_call+36], ax
        mov ax, [sel_conv]              ; now it is the old one
        mov es, ax
        mov eax, [es:IO_OFF+io_new]
        mov [es:IO_OFF+io_old], eax
        mov eax, [es:IO_OFF+io_new+4]
        mov [es:IO_OFF+io_old+4], eax
        mov ax, [sel_data]
        mov es, ax
        ret

; present: the screen buffer to the page of the VGA that is not seen, which then is. The orders wait a second then. In live play only the
; first screen is read back and compared (rm_check).
present:
        cmp byte [live_mode], 0
        je .page
        xor word [page], PAGE_BYTES
.page:
        movzx eax, word [page]
        mov [rm_call], eax              ; EDI
        mov word [rm_call+32], 0x0200  ; FLAGS with IF: a copy takes longer than a tick of the clock
        mov ax, [conv_seg]
        mov [rm_call+36], ax            ; DS: the screen buffer
        mov word [rm_call+34], 0xA000   ; ES: the VGA
        mov word [rm_call+42], rm_frame
        call rm_go
        cmp byte [checked], 0
        jne .vga_ok
        mov al, [live_mode]
        mov [checked], al
        movzx eax, word [page]
        mov [rm_call], eax
        mov word [rm_call+42], rm_check
        call rm_go                      ; the diagnostic: the VGA's planes against the buffer (DIAG_OFF+4)
        movzx ecx, word [rm_call+16]    ; BX: the planes that differ
        test ecx, ecx
        jz .vga_ok
        mov ax, [sel_blk]
        mov es, ax
        add [es:DIAG_OFF+4], ecx
        mov ax, [sel_data]
        mov es, ax
.vga_ok:
        cmp byte [live_mode], 0
        je .show
        mov ax, [sel_conv]              ; the pointer lies there before the page is seen
        mov es, ax
        mov word [es:IO_OFF+io_old+6], 0
        mov ax, [sel_data]
        mov es, ax
        call lay_pointer
.show:
        movzx eax, word [page]
        mov [rm_call], eax
        mov word [rm_call+32], 0x0200
        mov ax, [conv_seg]
        mov [rm_call+36], ax            ; DS: the screen buffer
        mov word [rm_call+34], 0xA000
        mov word [rm_call+42], rm_show
        call rm_go
        cmp byte [live_mode], 0
        jne .live_shown                 ; live play: no pause; the loader waits for the next event
        mov word [rm_call+42], rm_pause
        mov word [rm_call+32], 0x0200  ; FLAGS with IF: the clock ticks while the pause waits for it
        call rm_go
.live_shown:
        mov word [rm_call+42], rm_int21
        mov ax, [real_cs]               ; DOS calls use the image's segment again
        mov [rm_call+34], ax
        mov [rm_call+36], ax
        ret

; text_mode: the BIOS's text mode 3 again
text_mode:
        mov dword [rm_call+28], 0x0003  ; EAX: AX = 3
        mov word [rm_call+42], rm_int10
        call rm_go
        mov word [rm_call+42], rm_int21
        ret

; rm_go: calls the real-mode routine that rm_call says, with the registers it says (DPMI 0301h)
rm_go:
        mov ax, [sel_data]
        mov es, ax
        mov edi, rm_call
        mov ax, 0x0301
        xor ebx, ebx
        xor ecx, ecx
        int 0x31
        ret

; set_exc: DPMI 0203h, the exception handler for vector BX at the offset EDX in the code selector
set_exc:
        movzx ecx, word [sel_code]
        mov ax, 0x0203
        int 0x31
        ret

; Each stub pushes its vector and jumps to fault_common. The host's frame, from the top: error code, EIP, CS, EFLAGS, ESP, SS.
exc_00: push dword 0x00
        jmp fault_common
exc_06: push dword 0x06
        jmp fault_common
exc_0c: push dword 0x0C
        jmp fault_common
exc_0d: push dword 0x0D
        jmp fault_common
exc_0e: push dword 0x0E
        jmp fault_common
exc_0a: push dword 0x0A
        jmp fault_common
exc_0b: push dword 0x0B
        jmp fault_common
exc_10: push dword 0x10
        jmp fault_common
exc_11: push dword 0x11
        jmp fault_common

; Records the fault in the variables below, then returns to recover on the loader's own stack.
fault_common:
        mov ax, [cs:sel_data]           ; the interrupted DS may be the block's: the variables are in sel_data
        mov ds, ax
        ; the raw frame first, eight dwords from the top of the stack: the vector, then the host's frame as it is
        mov eax, [esp]
        mov [fault_vec], eax
        mov eax, [esp+4]
        mov [fault_err], eax
        mov eax, [esp+8]
        mov [fault_eip], eax
        mov eax, [esp+12]
        mov [fault_cs], eax
        mov eax, [esp+16]
        mov [fault_f4], eax
        mov eax, [esp+20]
        mov [fault_f5], eax
        mov eax, [esp+24]
        mov [fault_f6], eax
        mov eax, [esp+28]
        mov [fault_f7], eax
        mov dword [esp+8], recover
        movzx eax, word [cs:sel_code]
        mov [esp+12], eax
        add esp, 8
        retf

recover:
        mov ax, [cs:sel_data]
        mov ds, ax
        mov es, ax
        mov ax, [cs:fault_ss]
        mov ss, ax
        mov esp, [fault_esp]
        mov al, 'X'                     ; an exception in the player: FAULT.BIN has the vector, error code, EIP and CS
        call mark
        mov eax, 0x3C00                 ; create FAULT.BIN
        xor ecx, ecx
        mov edx, name_fault
        call dos21
        movzx ebx, ax
        mov eax, 0x4000                 ; write the eight dwords
        mov ecx, 32
        mov edx, fault_vec
        call dos21
        mov eax, 0x3E00
        call dos21
        mov ax, 0x4C06
        jmp leave_dos

; stack_overflow: the player's stack reached the canary. Stops here: the run is not trusted after this.
stack_overflow:
        mov al, 'O'
        call mark
        mov ax, 0x4C06
        jmp leave_dos

; dos21: one DOS call in real mode, through DPMI 0301h. In: EAX, EBX, ECX, EDX as the call needs them. Out: EAX = the real-mode
; AX, cf_flag = 1 if the call set the carry flag. EBX is kept; ECX and EDX are not.
dos21:
        push es
        push ebx                        ; EBX is the caller's DOS handle: it must come back unchanged
        mov [rm_call+28], eax
        mov [rm_call+16], ebx
        mov [rm_call+24], ecx
        mov [rm_call+20], edx
        mov word [rm_call+32], 0
        mov ax, [sel_data]
        mov es, ax
        mov edi, rm_call
        mov ax, 0x0301
        xor ebx, ebx                    ; BX = 0 for 0301h (the call's own flags)
        xor ecx, ecx
        int 0x31
        mov eax, [rm_call+28]
        test byte [rm_call+32], 1
        setnz byte [cf_flag]
        pop ebx
        pop es
        ret

; load: reads the rest of a file into the block. In: ld_handle (the file), ld_dest (the offset in the block), ld_max (most bytes).
; Out: ld_len = the bytes read, ld_bad = 1 if the file did not fit or a read failed.
load:
        mov dword [ld_len], 0
        mov byte [ld_bad], 0
.again:
        mov eax, 0x3F00                 ; read up to one chunk into the chunk buffer
        movzx ebx, word [ld_handle]
        mov ecx, 4800
        mov edx, chunk_buf
        call dos21
        cmp byte [cf_flag], 0
        jne .bad
        movzx eax, ax
        test eax, eax
        jz .done
        mov [ld_chunk], eax
        add eax, [ld_len]
        cmp eax, [ld_max]
        ja .bad
        mov eax, [ld_dest]              ; the chunk to the block, at dest + len
        add eax, [ld_len]
        mov edi, eax
        mov ax, [ld_sel]                ; the block (the player's files)
        mov es, ax
        mov esi, chunk_buf
        mov ecx, [ld_chunk]
        rep movsb
        mov ax, [sel_data]
        mov es, ax
        mov eax, [ld_chunk]
        add [ld_len], eax
        call sound_waits
        jmp .again
.bad:
        mov byte [ld_bad], 1
.done:
        ret

; mark: writes the letter in AL to STAGE.TXT (a new file each time, so the last letter is the last step)
mark:
        push ebx                        ; the caller may hold a handle in EBX: it must come back unchanged
        mov [mark_char], al
        mov eax, 0x3C00
        xor ecx, ecx
        mov edx, name_stage
        call dos21
        movzx ebx, ax
        mov eax, 0x4000
        mov ecx, 1
        mov edx, mark_char
        call dos21
        mov eax, 0x3E00
        call dos21
        pop ebx
        ret

; append_scene: the screen's record (SCENE_REC bytes at SCENE_OFF in the block) goes to the end of SCENE.BIN, through chunk_buf.
; Out: cf_flag = 1 if the file could not be opened, or the record not written. EBX is kept.
append_scene:
        push ebx
        mov ax, [sel_data]
        mov es, ax
        mov ax, [sel_blk]
        push ds
        mov ds, ax
        mov esi, SCENE_OFF
        mov edi, chunk_buf
        mov ecx, SCENE_REC
        rep movsb                       ; block -> chunk_buf: ES is the data, DS the block
        pop ds
        mov byte [wb_err], 0
        mov eax, 0x3D01                 ; open it for writing (it was made empty at the start)
        mov edx, name_scene
        call dos21
        cmp byte [cf_flag], 0
        jne .failed
        mov [h_scene], ax
        movzx ebx, word [h_scene]
        mov eax, 0x4202                 ; move to its end
        xor ecx, ecx
        xor edx, edx
        call dos21
        cmp byte [cf_flag], 0
        jne .bad
        movzx ebx, word [h_scene]
        mov eax, 0x4000                 ; write the record
        mov ecx, SCENE_REC
        mov edx, chunk_buf
        call dos21
        cmp byte [cf_flag], 0
        jne .bad
        jmp .close
.bad:
        mov byte [wb_err], 1
.close:
        movzx ebx, word [h_scene]
        mov eax, 0x3E00
        call dos21
        mov al, [wb_err]
        mov [cf_flag], al
        pop ebx
        ret
.failed:
        mov byte [wb_err], 1
        mov al, [wb_err]
        mov [cf_flag], al
        pop ebx
        ret

; write_block: writes dmp_len bytes from the block, at dmp_off, to the new file dmp_name, through chunk_buf. Out: cf_flag = 1 if
; the file could not be made or written. EBX is kept.
write_block:
        push ebx
        mov byte [wb_err], 0
        mov eax, 0x3C00
        xor ecx, ecx
        mov edx, [dmp_name]
        call dos21
        cmp byte [cf_flag], 0
        jne .failed
        movzx ebx, ax
.chunk:
        mov ecx, [dmp_len]
        test ecx, ecx
        jz .close
        cmp ecx, 4800
        jbe .n
        mov ecx, 4800
.n:
        mov [dmp_n], ecx
        mov esi, [dmp_off]              ; every variable is read before DS or ES changes
        mov edi, chunk_buf
        mov ax, [cs:sel_data]
        mov es, ax
        mov ax, [sel_blk]
        mov ds, ax
        rep movsb                       ; block -> chunk_buf: ES is the data, DS the block
        mov ax, [cs:sel_data]
        mov ds, ax
        mov eax, 0x4000
        mov ecx, [dmp_n]
        mov edx, chunk_buf
        call dos21
        cmp byte [cf_flag], 0
        jne .write_failed
        mov eax, [dmp_n]
        add [dmp_off], eax
        sub [dmp_len], eax
        jmp .chunk
.write_failed:
        mov byte [wb_err], 1
.close:
        mov eax, 0x3E00
        call dos21
        mov al, [wb_err]
        mov [cf_flag], al
        pop ebx
        ret
.failed:
        mov byte [wb_err], 1
        mov al, [wb_err]
        mov [cf_flag], al
        pop ebx
        ret

; ---- data (real-mode addresses are offsets in this image: DS is the image's segment for the DOS calls) ----

        bits 16
lin_base:   dd 0
zero:       dw 0
real_cs:    dw 0
real_ss:    dw 0
entry_off:  dw 0
entry_seg:  dw 0
sel_code:   dw 0
sel_data:   dw 0
sel_blk:    dw 0
sel_rcode:  dw 0
blk_lin:    dd 0
pm_ptr:     dd pm32_entry
            dw 0
fp_player:  dd rules_far
            dw 0
h_player:   dw 0
h_story:    dw 0
h_words:    dw 0
h_orders:   dw 0
ld_handle:  dw 0
ld_sel:     dw 0                        ; the selector load writes through: the block, or the screen buffer
ld_dest:    dd 0
ld_max:     dd 0
ld_len:     dd 0
ld_chunk:   dd 0
ld_bad:     db 0
cf_flag:    db 0
mouse_ok:   db 0                        ; 1 when a mouse driver answered INT 33h AX=0
live_mode:  db 0                        ; 1 when there is no ORDERS.TXT: the mouse and keys drive the player
checked:    db 0                        ; live play has compared its first screen
left_waits: db 0                        ; a press that the player has not got yet, and where it was: x, y
right_waits: db 0
left_at:    dd 0
right_at:   dd 0
time_last:  dd 0                        ; counts of the timer at the last look, and those that are not a whole tick of the story yet
time_over:  dd 0
page:       dw 0                        ; the page of the VGA that is seen
h_sound:    dw 0
ring_seg:   dw 0                        ; 0: no sound
ring_off:   dd 0                        ; the ring seen from the player's block; 0: no sound
ring_last:  dd 0
played:     dd 0                        ; samples since the card began
sounds_off: dd 0
sounds_len: dd 0
wb_err:     db 0
mark_char:  db '?'
player_len: dd 0
story_len:  dd 0
words_len:  dd 0
orders_len: dd 0
save_len:   dd 0
result_len: dd 0
mail_status: dd 0
mail_steps: dd 0                        ; the steps the player made: one screen each
conv_seg:   dw 0                        ; the screen buffer (FRAME_BYTES of DOS memory)
sel_conv:   dw 0
h_scene:    dw 0
got_val:    dd 0
live_name:  times 16 db 0               ; the name of the file the player asked for (copied from NAME_OFF)
saved_esp:  dd 0                        ; the loader's stack, across the player's call
saved_ss:   dw 0
fault_esp:  dd 0
fault_ss:   dw 0
no_args:    dd 0
dmp_name:   dd 0                        ; write_block's arguments
dmp_off:    dd 0
dmp_len:    dd 0
dmp_n:      dd 0
panic_line: dd 0
fault_vec:  dd 0
fault_err:  dd 0
fault_eip:  dd 0
fault_cs:   dd 0
fault_f4:   dd 0
fault_f5:   dd 0
fault_f6:   dd 0
fault_f7:   dd 0
msg_nohost: db 'No DPMI host: load CWSDPMI first (CWSDPMI.EXE -p)', 13, 10, '$'
msg_open:   db 'Could not open PLAYER.BIN, STORY.BIN, WORDS.BIN or ORDERS.TXT', 13, 10, '$'
msg_block:  db 'No DOS memory for the screen: free some memory', 13, 10, '$'
msg_pm:     db 'DPMI failed in protected mode', 13, 10, '$'
name_player: db 'PLAYER.BIN', 0
name_story: db 'STORY.BIN', 0
name_words: db 'WORDS.BIN', 0
name_sound: db 'SOUND.BIN', 0
name_orders: db 'ORDERS.TXT', 0
name_save:  db 'SAVE.BIN', 0
name_scene: db 'SCENE.BIN', 0
name_result: db 'RESULT.TXT', 0
name_panic: db 'PANIC.BIN', 0
name_fault: db 'FAULT.BIN', 0
name_stage: db 'STAGE.TXT', 0
; The real-mode call structure of DPMI 0301h (50 bytes): EDI ESI EBP reserved EBX EDX ECX EAX, FLAGS ES DS FS GS IP CS SP SS.
rm_call:    times 50 db 0
chunk_buf:  times 4800 db 0
