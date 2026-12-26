/* A room that scrolls, with a lamp that is on or off and a moon that is there or not. */
#include "example.h"
#define SCROLL_IN __attribute__((noinline))
#define SCROLL_IS is
#define SCROLL_FAR(set) ((void)(set))
SHOWN u8 state[2];
static bool is(u8 thing, u8 want) { return thing == NO || want == NO || want == 254 || state[thing & 1] == want; }
#include "scroll/columns.c"

static Part parts[PARTS];
static u16 longs[PARTS];
void room_open(i16 x) {
    open(data.room, x, parts, longs);
    room_look();
    w_hold = 0;
}
/* The things as they are now. */
void room_look(void) {
    static u8 want[PARTS];
    if (variant != variant_now()) open(bank, NOWHERE, parts, longs);
    for (u8 i = 0; i < h.parts; i++) want[i] = is(parts[i].object, parts[i].state) ? 0 : NO;
    patch(parts, longs, want);
    w_hold = 0;
}
