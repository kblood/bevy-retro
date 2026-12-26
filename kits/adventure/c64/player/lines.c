/* The lines of a picture at which something happens: bevy-retro's c64/run/sprites/lines.c, in the bank with the clicks. */
#include "player.h"

#define LINES_IN __attribute__((noinline, section(".click.text")))
#define PANEL_LINE 194
/* The hero walks more. */
#define LINES_FIRST nx.near
#include "sprites/lines.c"

__attribute__((noinline)) void low_lines(const u8 *want) {
    bool new = want[0] != sets[0] || want[1] != sets[1];
    if (new) {
        SEE(HOME);
        low_set(sets[0] = want[0], more);
        low_set(sets[1] = want[1], more + 6);
    }
    SEE(CLICKS);
    if (new) take();
    lines();
    SHUT();
}
