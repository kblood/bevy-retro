/* What the main program hands to the interrupts of events.s. SCROLLS is 1 if rooms may scroll, as it is said there. */
#ifndef C64_STAGE_H
#define C64_STAGE_H
#include "run.h"

/* A whole picture of two figures. `first`, `second`: who stands nearer comes first; three sprites each. */
typedef struct {
    u8 x[6], y[2], xh, on;
    u8 p1[6], c1[6], p2[6], c2[6];
    u8 same, ground, line[8], what[8], reg[8], col[8];
#if SCROLLS
    /* In a room that scrolls, for the hero and the other one, in 64ths of a dot: see scroll.s. */
    i16 at[2], end[2], by[2];
    u8 dx[2], apart[6], near, look, to, snap, move;
#endif
} Stage;
extern Stage nx;
ZP u8 nx_ready IN_ZP;
ZP u16 ticks IN_ZP;
__attribute__((leaf)) void irq_begin(void);
#endif
