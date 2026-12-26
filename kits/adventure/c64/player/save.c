/* Saved games: sixteen places of 8 KB in the last eight banks, one after the other, so that an older game stays until the newer one is
   written. The first eight are in one chip, the others in the other one: each is emptied before its first place is used again. */
#include "player.h"
#include "sound.h"
#include <string.h>
#pragma clang section text = ".tables.text"

/* flash.s */
ASM bool flash_erase(u8 bank, u16 at);
ASM bool flash_write(u8 bank, u16 at, u16 n, const u8 *from);

enum { PLACES = 16, FIRST = 56 };
/* Changes with every change of `State` that this size does not show. */
enum { VERSION = 1 };
static struct { u8 stamp[4]; u16 nr, sum; } head;
static u8 bank_of(u8 place) { return FIRST + (place & 7); }
static u16 at_of(u8 place) { return place & 8 ? 0xa000 : 0x8000; }

static u16 add_up(u16 sum, const u8 *b, u8 n) {
    for (; n; n--) sum = (u16)(sum << 1 | sum >> 15) + *b++;
    return sum;
}
static u16 start(void) { return sizeof(State) * 8 + VERSION; }
static u16 sum_here(void) {
    const u8 *b = (const u8 *)&s;
    u16 sum = start(), n = sizeof s;
    for (; n > 128; n -= 128, b += 128) sum = add_up(sum, b, 128);
    return add_up(sum, b, n);
}
/* Whether a place holds what it should. */
static bool whole(u8 place) {
    static u8 part[128];
    u16 sum = start(), at = at_of(place) + sizeof head;
    for (u16 n = sizeof s; n;) {
        u8 m = n > 128 ? 128 : n;
        cart_copy(part, bank_of(place), at, m);
        sum = add_up(sum, part, m);
        at += m;
        n -= m;
    }
    return sum == head.sum;
}
static void read_head(u8 place) { cart_copy(&head, bank_of(place), at_of(place), sizeof head); }
/* The place of the newest game of this story, and its number; NO: there is none. */
static u16 newest;
static u8 find(void) {
    u8 found = NO;
    for (u8 p = 0; p < PLACES; p++) {
        read_head(p);
        if (memcmp(head.stamp, stamp, 4) || (found != NO && head.nr < newest) || !whole(p)) continue;
        found = p;
        newest = head.nr;
    }
    return found;
}
static __attribute__((noinline)) bool have(void) { return find() != NO; }
static __attribute__((noinline)) u8 load(void) {
    u8 p = find();
    if (p == NO) return 0;
    cart_copy(&s, bank_of(p), at_of(p) + sizeof head, sizeof s);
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
    u16 nr = p == NO ? 1 : newest + 1;
    for (u8 tries = 0; tries < PLACES; tries++) {
        p = (p + 1) & (PLACES - 1);
        if (!empty(p)) {
            /* Only as a whole, and never the chip with the newest game: that one is right before the first place of the other. */
            if (p & 7) continue;
            if (!flash_erase(bank_of(p), at_of(p))) return false;
        }
        memcpy(head.stamp, stamp, 4);
        head.nr = nr;
        head.sum = sum_here();
        if (!flash_write(bank_of(p), at_of(p), sizeof head, (const u8 *)&head)) continue;
        return flash_write(bank_of(p), at_of(p) + sizeof head, sizeof s, (const u8 *)&s) && whole(p);
    }
    return false;
}

#pragma clang section text = ""
#define LOW __attribute__((noinline))
LOW bool have_game(void) { SEE(HOME); bool r = have(); SHUT(); return r; }
LOW u8 load_game(void) { SEE(HOME); u8 r = load(); SHUT(); return r; }
LOW bool save_game(void) { SEE(HOME); bool r = save(); SHUT(); return r; }
