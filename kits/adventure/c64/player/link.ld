/* Where everything of the player lies. See "Memory" in docs/C64.md.
   low:    always there: interrupts' beginning, whatever changes what is seen of the cartridge, rules, what the program remembers.
   hidden: memory behind the window of the cartridge: sound, picture interrupts, letters. Seen only by who closes the window.
           From $8C00 to $8FFF and from $A000 on lies the second screen of rooms that scroll (scroll.s), and between them .behind.
   ui, cold, click, tables: run in the window, straight from the cartridge: the screen in bank 3; parts of the rules in banks 4 and 5, each
           behind the story; what reads the tables in bank 6, behind these.
   page3, spare: only for what is no part of the program. */
__rc0 = 0x02;
INCLUDE imag-regs.ld
ASSERT(__rc31 == 0x21, "unexpected registers")
MEMORY {
    zp (rw)      : ORIGIN = 0x22,     LENGTH = 0xDE
    page3 (rw)   : ORIGIN = 0x0500,   LENGTH = 0x0200
    boot (rx)    : ORIGIN = 0xE000,   LENGTH = 0x2000
    low (rwx)    : ORIGIN = 0x0800,   LENGTH = 0x7800
    hidden (rwx) : ORIGIN = 0x028000, LENGTH = 0x2800
    ui (rx)      : ORIGIN = 0x038000, LENGTH = 0x4000
    cold (rx)    : ORIGIN = 0x04A000, LENGTH = 0x2000
    click (rx)   : ORIGIN = 0x05A000, LENGTH = 0x2000
    tables (rx)  : ORIGIN = 0x06A000, LENGTH = 0x2000
    spare (rw)   : ORIGIN = 0xC680,   LENGTH = 0x0580
}
/* The stack of C, which hardly anything uses: it grows down to page3. */
__stack = 0x0800;
SECTIONS {
    .boot 0xFE00 : { KEEP(*(.boot)) } >boot
    .vectors 0xFFFA : { KEEP(*(.vectors)) } >boot
    .ui : { *(.ui.text .ui.text.*) *(.ui.rodata .ui.rodata.*) *(.rodata.str*) } >ui
    .cold : { *(.cold.text .cold.text.*) } >cold
    .click : { *(.click.text .click.text.*) } >click
    .tables : { *(.tables.text .tables.text.*) } >tables
    .hidden : { *(.hidden .hidden.*) } >hidden
    .behind 0x029000 : { *(.behind.bss) *(.behind.*) } >hidden
    /* What writes to the cartridge must lie below $1000. */
    .first : { KEEP(*(.first)) *(.first.*) } >low
    .text : { *(.text .text.*) } >low
    .rodata : { *(.rodata .rodata.*) } >low
    .data : { *(.data .data.*) } >low
    .bss : { *(.bss .bss.*) *(COMMON) } >low
    .noinit : { *(.noinit .noinit.*) } >low
    .page3 (NOLOAD) : { *(.page3 .page3.*) } >page3
    .spare (NOLOAD) : { *(.spare .spare.*) } >spare
    .zp (NOLOAD) : { *(.zp .zp.*) } >zp
    __low_end = ADDR(.noinit) + SIZEOF(.noinit);
    __hidden_end = ADDR(.hidden) + SIZEOF(.hidden);
    __behind_end = ADDR(.behind) + SIZEOF(.behind);
    ASSERT(__hidden_end <= 0x028C00 && __behind_end <= 0x02A000, "the second screen lies there")
    __ui_end = ADDR(.ui) + SIZEOF(.ui);
    __cold_end = ADDR(.cold) + SIZEOF(.cold);
    __click_end = ADDR(.click) + SIZEOF(.click);
    __tables_end = ADDR(.tables) + SIZEOF(.tables);
    __spare_end = ADDR(.spare) + SIZEOF(.spare);
}
OUTPUT_FORMAT { FULL(boot) FULL(low) FULL(hidden) FULL(ui) FULL(cold) FULL(click) FULL(tables) }
