/* All that reads the story, the tables or the words: this lies below $8000, so it stays while the banks change. */
#include "player.h"
#include <string.h>

#define LOW __attribute__((noinline))
#define IN_CLICKS __attribute__((noinline, section(".click.text")))

static const u8 *index_, *people, *rooms;
/* The languages: each one's index of words, and its code. The first is that of the files. */
static const u8 *lang_index[4];
static u8 lang_code[4][2], lang_count;
u8 letter_width[LETTERS] __attribute__((section(".spare"))), letter_rows[LETTERS * 8] __attribute__((section(".hidden.letters")));
u8 voice[ACTORS], stamp[4];

static u16 le(const u8 *at) { return at[0] | (u16)at[1] << 8; }

/* The arrow in two sprites: itself, and a rim of black below everything. Its tip is the dot at 1, 1. */
static const u8 arrow[11] = {0x80, 0xc0, 0xe0, 0xf0, 0xf8, 0xfc, 0xfe, 0xf8, 0xd8, 0x8c, 0x0c};
static IN_CLICKS void make_pointer(void) {
    u8 *a = (u8 *)SPRITES + 24 * 64, *b = a + 64;
    memset(a, 0, 128);
    for (u8 r = 0; r < sizeof arrow; r++) {
        u16 w = (u16)arrow[r] << 7, rim = w | w << 1 | w >> 1;
        a[r * 3 + 3] = w >> 8;
        a[r * 3 + 4] = (u8)w;
        for (u8 k = 0; k < 3; k++) {
            b[(r + k) * 3] |= rim >> 8;
            b[(r + k) * 3 + 1] |= (u8)rim;
        }
    }
    REG(0xcff8) = 24;
    REG(0xcfff) = 25;
    /* The same for the second screen, see scroll.s. */
    memcpy((u8 *)SPRITES_B + 24 * 64, a, 128);
    REG(0x8ff8) = 24 + 223;
    REG(0x8fff) = 25 + 223;
}
static IN_TABLES void open_tables(u8 actors) {
    const u8 *h = (const u8 *)HEADS;
    lang_count = h[64] && h[64] <= 4 ? h[64] : 1;
    for (u8 i = 0; i < lang_count; i++) {
        lang_index[i] = (const u8 *)HEADS[33 + i];
        lang_code[i][0] = h[74 + 2 * i];
        lang_code[i][1] = h[75 + 2 * i];
    }
    index_ = lang_index[0];
    const u8 *l = (const u8 *)HEADS[1];
    people = (const u8 *)HEADS[2];
    rooms = (const u8 *)HEADS[3];
    u8 n = *l++;
    memcpy(letter_width, l, n);
    memcpy(letter_rows, l + n, (u16)n * 8);
    l += (u16)n * 9;
    memcpy(voice, l, actors);
    memcpy(stamp, (const u8 *)(HEADS + 5), 4);
}
LOW void low_open(void) {
    SEE(RULES);
    u8 actors = story[3];
    SEE(HOME);
    open_tables(actors);
    SEE(CLICKS);
    make_pointer();
    SHUT();
}

/* ---------- words ---------- */

/* Leaves the home bank in sight. */
static LOW u8 fetch(u16 nr, u8 *to) {
    SEE(HOME);
    u16 at = le(index_ + 4 + nr * 2);
    u8 bank = index_[at >> 14], n = 0;
    const u8 *from = (const u8 *)(0x8000 | (at & 0x3fff));
    SEE(bank);
    while ((to[n] = from[n])) n++;
    SEE(HOME);
    return n;
}
LOW u8 low_text(u16 nr, u8 *to) {
    u8 n = fetch(nr, to);
    SHUT();
    return n;
}
u8 low_languages(void) { return lang_count; }
void low_language(u8 n) { index_ = lang_index[n]; }
const u8 *low_language_code(u8 n) { return lang_code[n]; }
u8 see_ways(void) { u8 was = bank_now; SEE(RULES); return was; }
void see_again(u8 bank) { SEE(bank); }
/* Called by the rules, which want their bank back. The text was packed with blanks for breaks: both count as one letter. */
static u8 part_text[256] __attribute__((section(".page3")));
LOW u16 part_ticks(u16 text, u8 part) {
    u8 was = bank_now;
    fetch(text, part_text);
    SEE(was);
    u8 *at = part_text;
    for (; part; part--) {
        while (*at && *at != 12) at++;
        if (!*at) return 0;
        at++;
    }
    u8 n = 0;
    while (at[n] && at[n] != 12) n++;
    u16 t = (120 + 11 * (u16)n + 3) / 4;
    return t < 60 ? 60 : t;
}

/* ---------- the rules ---------- */

LOW void low_begin(u32 seed) { SEE(CLICKS); rules_begin(seed); SHUT(); }
LOW void low_go_on(void) { SEE(CLICKS); rules_go_on(); SHUT(); }
LOW u8 low_ticks(u8 n) { SEE(CLICKS); n = rules_ticks(n); SHUT(); return n; }
LOW bool low_go(i16 x, i16 y) { SEE(CLICKS); bool r = rules_go(x, y); SHUT(); return r; }
LOW bool low_act(u8 verb, u16 target, u16 with) { SEE(CLICKS); bool r = rules_act(verb, target, with); SHUT(); return r; }
LOW bool low_choose(u8 n) { SEE(CLICKS); bool r = rules_choose(n); SHUT(); return r; }
LOW bool low_next_line(void) { SEE(CLICKS); bool r = rules_next_line(); SHUT(); return r; }
LOW bool low_skip(void) { SEE(CLICKS); bool r = rules_skip(); SHUT(); return r; }
LOW u16 low_hit(i16 x, i16 y, bool hero) {
    wide_far();
    SEE(CLICKS);
    u16 r = rules_hit(x, y);
    if (hero && rules_hit_hero(x, y, r)) r = (u16)ACTOR << 8 | s.hero;
    SHUT();
    return r;
}
LOW u8 low_likely(u16 thing) { SEE(CLICKS); u8 r = rules_likely(thing); SHUT(); return r; }
static IN_CLICKS u8 joining(u8 verb) { return verb == NO || sw(t_verbs + verb * 6 + 2) == NONE ? rules_joining() : verb; }
LOW u8 low_joining(u8 verb) { SEE(CLICKS); verb = joining(verb); SHUT(); return verb; }
static IN_CLICKS u16 label(u16 thing) {
    u8 nr = (u8)thing;
    return sw(thing >> 8 == OBJECT ? object_at(nr) : thing >> 8 == ITEM ? t_items + (u16)nr * 4 : actor_at(nr));
}
LOW u16 low_label(u16 thing) { SEE(CLICKS); thing = label(thing); SHUT(); return thing; }
LOW u16 low_choice(u8 n) { SEE(CLICKS); u16 r = rules_choice_text(n); SHUT(); return r; }
static LOW u16 word(u16 at) { SEE(CLICKS); at = sw(at); SHUT(); return at; }
u16 low_verb(u8 nr, bool joiner) { return word(t_verbs + nr * 6 + (joiner ? 2 : 0)); }
u8 low_verbs(void) { return (u8)word(0); }
u16 low_title(void) { return word(14); }
static IN_CLICKS u16 next_thing(u16 thing, i16 left, i16 right, Spot *at) {
    u16 r = room_at(s.room);
    u8 first = story[r + R_FIRST], count = story[r + R_COUNT], nr = (u8)thing;
    if (thing >> 8 != OBJECT || (u8)(nr - first) >= count) nr = first - 1;
    for (u8 i = count; i; i--) {
        if (++nr >= first + count) nr = first;
        if (s.hidden[nr]) continue;
        u16 o = object_at(nr);
        i16 l = (i16)sw(o + O_X), t = (i16)sw(o + O_Y), e;
        if (far_set[nr >> 3 & 7] >> (nr & 7) & 1) l += far_by;
        e = l + (i16)sw(o + O_W);
        if (l < left) l = left;
        if (e > right) e = right;
        if (e - l < 4) continue;
        at->x = l + (e - l) / 2;
        at->y = t + (i16)sw(o + O_H) / 2;
        return nr;
    }
    return NONE;
}
LOW u16 low_next_thing(u16 thing, i16 left, i16 right, Spot *at) {
    SEE(CLICKS);
    thing = next_thing(thing, left, right, at);
    SHUT();
    return thing;
}

/* ---------- rooms ---------- */

static IN_TABLES bool fits(u8 object, u8 state) {
    if (object == NO || state == NO) return true;
    return !s.hidden[object] && (state == 254 || s.states[object] == state);
}
static View v;
static IN_TABLES void view(i16 left, i16 x) {
    const u8 *list = rooms + le(rooms + s.room * 2) + 2, *e = list + 1;
    i16 best = 0;
    u16 off = 0xffff;
    v.wide = *list == 128;
    if (v.wide) {
        v.bank = *e;
        v.left = left;
        return;
    }
    for (u8 n = *list; n; n--, e += 9) {
        i16 l = (i16)le(e), d = x - l - 160;
        if (d < 0) d = -d;
        /* It is not changed before somebody comes near an edge. */
        if (l == left && d <= 104) d = 0;
        if ((u16)d < off) {
            off = d;
            best = l;
        }
    }
    e = list + 1;
    v.bank = 0;
    v.left = best;
    for (u8 n = *list; n; n--, e += 9)
        if ((i16)le(e) == best && fits(e[3], e[4]) && fits(e[5], e[6]) && fits(e[7], e[8])) {
            v.bank = e[2];
            break;
        }
}
LOW View low_view(i16 left, i16 x) { SEE(HOME); view(left, x); SHUT(); return v; }

/* ---------- people ---------- */

/* The clip that somebody showed last: it is looked for only when it changes. */
static struct { u8 clip, facing; const u8 *at; u16 round; } now[ACTORS];
static IN_TABLES const u8 *find(const u8 *c, u8 clip, u8 facing) {
    for (; *c != 255; c += 8)
        if (*c == clip && c[1] == facing) return c;
    return 0;
}
ASM u32 mul16(u16 a, u16 b);
ASM u16 div32(u32 a, u16 b);
static Cut cut;
/* >> 16, which the compiler does bit by bit. */
static u16 upper(u32 v) { return ((const u16 *)&v)[1]; }
static IN_TABLES void person(u8 who) {
    u8 clip = A(shown, who), facing = A(facing, who);
    const u8 *c = now[who & 7].at;
    if (!c || now[who & 7].clip != clip || now[who & 7].facing != facing) {
        const u8 *list = people + le(people + 2 + who * 2);
        c = find(list, clip, facing);
        if (!c) c = find(list, STAND, facing);
        if (!c) c = list;
        now[who & 7].clip = clip;
        now[who & 7].facing = facing;
        now[who & 7].at = c;
        now[who & 7].round = 0;
    }
    cut.bank = 0;
    u8 count = c[2];
    if (*c != 255 && count) {
        u16 rate = le(c + 4), n;
        if (clip == WALK) n = upper(mul16((u16)A(stride, who) >> 4 | upper(A(stride, who)) << 12, rate)) >> 4;
        else n = upper(mul16(A(shown_time, who), rate));
        if (n >= count) {
            if (c[3]) {
                /* Where this round began: they come one by one. */
                u16 *round = &now[who & 7].round;
                if (*round > n) *round = 0;
                while (n - *round >= count) *round += count;
                n -= *round;
            } else n = count - 1;
        }
        memcpy(&cut, people + le(c + 6) + n * sizeof cut, sizeof cut);
    }
}
void low_set(u8 set, u8 *to) { memcpy(to, people + le(people) + set * 6, 6); }
LOW Cut low_person(u8 who) { SEE(HOME); person(who); SHUT(); return cut; }

/* ---------- flags ---------- */

/* A flag: white where this is, on its field (red for Denmark, blue for the United Kingdom). Hires has two colours in a cell of 8 x 8,
   so the red of the Union Jack is drawn white: the cross and the saltire of white on blue. */
static IN_CLICKS bool flag_white(u8 flag, u8 x, u8 y) {
    if (y == 3 || y == 4) return true;
    if (flag == FLAG_DK) return x == 7 || x == 8;
    if (x == 11 || x == 12) return true;
    i16 d1 = 6 * y + 3 - (2 * x + 1), d2 = 6 * y + 3 + (2 * x + 1) - 48;
    if (d1 < 0) d1 = -d1;
    if (d2 < 0) d2 = -d2;
    return d1 <= 5 || d2 <= 5;
}
static IN_CLICKS void flag_in(u8 flag, u8 *to) {
    for (u8 c = 0; c < 3; c++)
        for (u8 y = 0; y < 8; y++) {
            u8 b = 0;
            for (u8 x = 0; x < 8; x++)
                if (flag_white(flag, c * 8 + x, y)) b |= 0x80 >> x;
            to[c * 8 + y] = b;
        }
}
LOW void low_flag(u8 flag, u8 *to) { SEE(CLICKS); flag_in(flag, to); SHUT(); }
