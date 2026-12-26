/* The tables for unwinding, which nothing reads: a panic of the player ends it. Added to the linker's own script. */
SECTIONS { /DISCARD/ : { *(.eh_frame) } } INSERT AFTER .rodata;
