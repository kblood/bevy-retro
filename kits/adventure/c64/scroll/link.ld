/* boot: the top of bank 0. low: what is copied to $0800 at the start (24 KB). */
MEMORY {
    boot (rx)  : ORIGIN = 0xE000, LENGTH = 0x2000
    low (rwx)  : ORIGIN = 0x0800, LENGTH = 0x6000
    zp (rw)    : ORIGIN = 0x0002, LENGTH = 0x00FE
}
SECTIONS {
    .boot 0xFE00 : { KEEP(*(.boot)) } >boot
    .vectors 0xFFFA : { KEEP(*(.vectors)) } >boot
    .text : { *(.text) *(.rodata) *(.data) *(.bss) } >low
    .zp (NOLOAD) : { *(.zp) } >zp
    __low_end = ADDR(.text) + SIZEOF(.text);
}
OUTPUT_FORMAT { FULL(boot) FULL(low) }
