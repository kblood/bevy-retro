/* start/boot.s copies the banks 0 to 2 to $0800 and on; bank 0 has its own code in the upper half.
   low:    always there. .first: what writes to the cartridge must lie below $1000.
   hidden: behind the window of the cartridge: interrupts, seen only by who closes the window. $8C00 to $8FFF and what is above $A000 is the
           second screen of a room that scrolls.
   spare:  is no part of the program. */
__rc0 = 0x02;
INCLUDE imag-regs.ld
ASSERT(__rc31 == 0x21, "unexpected registers")
MEMORY {
    zp (rw)      : ORIGIN = 0x22,     LENGTH = 0xDE
    boot (rx)    : ORIGIN = 0xE000,   LENGTH = 0x2000
    low (rwx)    : ORIGIN = 0x0800,   LENGTH = 0x7800
    hidden (rwx) : ORIGIN = 0x028000, LENGTH = 0x2800
    spare (rw)   : ORIGIN = 0xC680,   LENGTH = 0x0180
}
/* C's stack grows down from here. */
__stack = 0x0800;
SECTIONS {
    .boot 0xFE00 : { KEEP(*(.boot)) } >boot
    .vectors 0xFFFA : { KEEP(*(.vectors)) } >boot
    .hidden : { *(.hidden .hidden.*) } >hidden
    .behind 0x029000 : { *(.behind.bss) *(.behind.*) } >hidden
    .first : { KEEP(*(.first)) *(.first.*) } >low
    .text : { *(.text .text.*) } >low
    .rodata : { *(.rodata .rodata.*) } >low
    .data : { *(.data .data.*) } >low
    .bss : { *(.bss .bss.*) *(COMMON) } >low
    .noinit : { *(.noinit .noinit.*) } >low
    .spare (NOLOAD) : { *(.spare .spare.*) } >spare
    .zp (NOLOAD) : { *(.zp .zp.*) } >zp
    ASSERT(ADDR(.hidden) + SIZEOF(.hidden) <= 0x028C00 && ADDR(.behind) + SIZEOF(.behind) <= 0x02A000, "the second screen lies there")
}
OUTPUT_FORMAT { FULL(boot) FULL(low) FULL(hidden) }
