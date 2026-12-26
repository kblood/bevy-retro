/* Saved games: sixteen places of 8 KB in the last eight banks, one after the other, so that an older game stays until the newer one is
   written. The first eight are in one chip, the others in the other one: each is emptied before its first place is used again.

   This file is included by one of the game, which chooses the section. It must not lie in the last eight banks, nor what is saved in the
   cartridge. Before that define
   GAME          what is saved: a variable
   GAME_VERSION  a number that changes with every change of it that its size does not show
   GAME_STAMP    four bytes by which a saved game knows the game it is of
   Then call `have`, `load` and `save` with the bank in sight in which they lie. */
#include "run.h"
#include <string.h>

enum { PLACES = 16, FIRST = 56, NONE_ = 255 };
static struct { u8 stamp[4]; u16 nr, sum; } head;
static u8 bank_of(u8 place) { return FIRST + (place & 7); }
static u16 at_of(u8 place) { return place & 8 ? 0xa000 : 0x8000; }

static u16 add_up(u16 sum, const u8 *b, u8 n) {
    for (; n; n--) sum = (u16)(sum << 1 | sum >> 15) + *b++;
    return sum;
}
static u16 start(void) { return sizeof(GAME) * 8 + GAME_VERSION; }
static u16 sum_here(void) {
    const u8 *b = (const u8 *)&GAME;
    u16 sum = start(), n = sizeof GAME;
    for (; n > 128; n -= 128, b += 128) sum = add_up(sum, b, 128);
    return add_up(sum, b, n);
}
/* Whether a place holds what it should. */
static bool whole(u8 place) {
    static u8 part[128];
    u16 sum = start(), at = at_of(place) + sizeof head;
    for (u16 n = sizeof GAME; n;) {
        u8 m = n > 128 ? 128 : n;
        cart_copy(part, bank_of(place), at, m);
        sum = add_up(sum, part, m);
        at += m;
        n -= m;
    }
    return sum == head.sum;
}
static void read_head(u8 place) { cart_copy(&head, bank_of(place), at_of(place), sizeof head); }
/* The place of the newest game of this story, and its number; NONE_: there is none. */
static u16 newest;
static u8 find(void) {
    u8 found = NONE_;
    for (u8 p = 0; p < PLACES; p++) {
        read_head(p);
        if (memcmp(head.stamp, GAME_STAMP, 4) || (found != NONE_ && head.nr < newest) || !whole(p)) continue;
        found = p;
        newest = head.nr;
    }
    return found;
}
static __attribute__((noinline)) bool have(void) { return find() != NONE_; }
static __attribute__((noinline)) u8 load(void) {
    u8 p = find();
    if (p == NONE_) return 0;
    cart_copy(&GAME, bank_of(p), at_of(p) + sizeof head, sizeof GAME);
    return 1;
}
static bool empty(u8 place) {
    read_head(place);
    const u8 *b = (const u8 *)&head;
    for (u8 i = 0; i < sizeof head; i++)
        if (b[i] != 0xff) return false;
    return true;
}
static __attribute__((noinline)) bool save(void) {
    u8 p = find();
    u16 nr = p == NONE_ ? 1 : newest + 1;
    for (u8 tries = 0; tries < PLACES; tries++) {
        p = (p + 1) & (PLACES - 1);
        if (!empty(p)) {
            /* Only as a whole, and never the chip with the newest game: that one is right before the first place of the other. */
            if (p & 7) continue;
            if (!flash_erase(bank_of(p), at_of(p))) return false;
        }
        memcpy(head.stamp, GAME_STAMP, 4);
        head.nr = nr;
        head.sum = sum_here();
        if (!flash_write(bank_of(p), at_of(p), sizeof head, (const u8 *)&head)) continue;
        return flash_write(bank_of(p), at_of(p) + sizeof head, sizeof GAME, (const u8 *)&GAME) && whole(p);
    }
    return false;
}
