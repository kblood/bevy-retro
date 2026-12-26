/* See rules.h. The names and the order of everything are those of crates/adv-rules/src: run.rs, time.rs, walk.rs, input.rs, lib.rs. */
#include "rules.h"
#include <string.h>

/* One copy of it, called from everywhere: a program for the 6502 has room for little, and what these do is long for it. */
#if defined(__mos__)
#define APART __attribute__((noinline))
#else
#define APART
#endif
/* In the player these stay in the cartridge, behind the story: the search for ways, and (in another bank, with the story once more) what
   the player of the game does. Neither may call the other. */
#ifdef STORY_AT
#define COLD __attribute__((noinline, section(".cold.text")))
#define CLICK __attribute__((noinline, section(".click.text")))
#else
#define COLD APART
#define CLICK APART
#endif

/* Statements. */
enum {
    OP_OVER, OP_SAY, OP_WALK, OP_WALK_NEAR, OP_FACE, OP_PLAY, OP_GET, OP_LOSE, OP_SET, OP_IF, OP_WHILE, OP_TURNS, OP_ANY, OP_PUT,
    OP_REMOVE, OP_HERO, OP_STATE, OP_SHOW, OP_HIDE, OP_WAIT, OP_CUTSCENE, OP_START, OP_STOP, OP_CALL, OP_TALK, OP_END_TALK, OP_SOUND,
    OP_MUSIC, OP_LOOK, OP_FADE, OP_RETURN, OP_END
};
enum { EX_OVER, EX_SMALL, EX_NUMBER, EX_VAR, EX_HAS, EX_STATE_OF, EX_IN, EX_VISITED, EX_NOT, EX_AND, EX_OR, EX_SAME, EX_DIFFERS, EX_LESS, EX_MORE, EX_PLUS, EX_MINUS };
enum { F_BLOCK, F_TALK, F_ACT, F_PUT, F_OUT, F_LEAD };
enum { ROOT = 1, CUT = 2, DONE = 4 };
enum { Y_NO, Y_TIME, Y_LINE, Y_WALK, Y_CLIP, Y_FADE, Y_CHOICE, Y_ENTER, Y_TURN, Y_VOICE };
enum { K_START, K_PLAYER, K_ROOM, K_SIDE };
enum { ENDLESS = 1, FULL, LOST };
enum { FLAG_WAIT = 1, FLAG_HOLD = 2, HIDDEN = 1, EXIT = 2, ONCE = 1, SILENT = 2 };
enum { STEPS = 20000, AFTER = 4, TRIES = 20, STACK = 8, EVENTS = 32, NOBODY = 255 };

State s;
static Event events[EVENTS];
static u8 first_event, waiting, fault;
/* The cutscene that is being skipped: its script (0: none), and where it lies on its stack. */
static u16 skip_id;
static u8 skip_at;
/* Something has happened for which a script may have waited. Else no script needs to be looked at in this tick. */
static bool stirred;

u16 t_verbs, t_vars, t_actors, t_items, t_rooms, t_objects, t_talks, t_scripts;

APART u16 sw(u16 at) { return (u16)((u16)story[at] << 8 | story[(u16)(at + 1)]); }
static APART Spot dots(i16 x, i16 y) {
    Spot p;
    p.x = x > 2047 ? 32767 : x < -2048 ? -32768 : (i16)(x * 16);
    p.y = y > 2047 ? 32767 : y < -2048 ? -32768 : (i16)(y * 16);
    return p;
}
static APART Spot spot_at(u16 at) {
    Spot p;
    p.x = (i16)sw(at);
    p.y = (i16)sw(at + 2);
    return p;
}
static APART Spot dots_at(u16 at) {
    Spot p = spot_at(at);
    return dots(p.x, p.y);
}
static APART bool same_spot(Spot a, Spot b) { return a.x == b.x && a.y == b.y; }

APART u16 object_at(u8 nr) { return t_objects + (u16)nr * 26; }
APART u16 room_at(u8 nr) { return t_rooms + (u16)nr * 14; }
APART u16 actor_at(u8 nr) { return t_actors + (u16)nr * 16; }
static APART u16 talk_at(u8 nr) { return t_talks + (u16)nr * 6; }
static APART u16 choice_at(u8 talk, u8 i) { return sw(talk_at(talk) + 4) + (u16)i * 8; }
static APART u16 verb_at(u8 nr) { return t_verbs + (u16)nr * 6; }

static APART void tell(u8 kind, u8 nr) {
    if (waiting == EVENTS) {
        first_event = (first_event + 1) & (EVENTS - 1);
        waiting--;
    }
    Event *e = &events[(first_event + waiting) & (EVENTS - 1)];
    e->kind = kind;
    e->nr = nr;
    waiting++;
}
Event rules_event(void) {
    Event e = {E_NONE, 0};
    if (waiting) {
        e = events[first_event];
        first_event = (first_event + 1) & (EVENTS - 1);
        waiting--;
    }
    return e;
}
static void wrong(u8 f) {
    if (!fault) fault = f;
}
u8 rules_fault(void) {
    u8 f = fault;
    fault = 0;
    return f;
}

/* ---------- numbers ---------- */

#if defined(__mos__)
/* See math.s. `leaf`: they call nothing back, so that the compiler still knows that nothing here runs twice at once. */
__attribute__((leaf)) u32 mul16(u16 a, u16 b);
__attribute__((leaf)) u16 div32(u32 a, u16 b);
#else
static u32 mul16(u16 a, u16 b) { return (u32)a * b; }
/* The result must fit. */
static u16 div32(u32 a, u16 b) { return (u16)(a / b); }
#endif
static u16 size_of(i16 v) { return v < 0 ? -(u16)v : (u16)v; }
static APART u32 square(i16 v) {
    u16 a = size_of(v);
    return mul16(a, a);
}
static APART i32 times(i16 a, i16 b) {
    u32 v = mul16(size_of(a), size_of(b));
    return (i32)((a ^ b) < 0 ? 0 - v : v);
}
/* The square root, rounded down. */
static u16 root(u32 n) {
    u32 r = 0, bit = (u32)1 << 30;
    while (bit > n) bit >>= 2;
    while (bit) {
        u32 t = r + bit;
        r >>= 1;
        if (n >= t) {
            n -= t;
            r += bit;
        }
        bit >>= 2;
    }
    return (u16)r;
}
static u16 far(Spot a, Spot b) { return root(square(a.x - b.x) + square(a.y - b.y)); }
/* The way up and down the picture counts for more: how long one walks. */
static u16 effort(Spot a, Spot b) { return root(square(a.x - b.x) + square(a.y - b.y) / 4 * 25); }
/* a * b / c, towards 0; b <= c. */
static i16 part_of(i16 a, u16 b, u16 c) {
    u16 v = div32(mul16(size_of(a), b), c);
    return a < 0 ? -(i16)v : (i16)v;
}
static APART bool has_item(u8 item) {
    for (u8 i = 0; i < s.held; i++)
        if (s.items[i] == item) return true;
    return false;
}
static APART u16 new_id(void) {
    if (!s.next) s.next = 1;
    return s.next++;
}

/* Where frame `k` of a script lies among all of them, and what it holds. */
static APART u8 frame(u8 t, u8 k) { return t * FRAMES + k; }
static u8 top_of(u8 t) { return frame(t, T(deep, t) - 1); }
static APART u16 at_of(u8 f) { return s.at_l[f] | (u16)s.at_h[f] << 8; }
static APART void set_at(u8 f, u16 at) {
    s.at_l[f] = (u8)at;
    s.at_h[f] = (u8)(at >> 8);
}

/* splitmix64 */
static u8 dice(u8 sides) {
    s.random += 0x9e3779b97f4a7c15ull;
    uint64_t z = s.random;
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ull;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebull;
    z ^= z >> 31;
    /* z % sides, a bit at a time. */
    u16 rest = 0;
    for (u8 i = 64; i; i--) {
        rest = (u16)(rest << 1 | (z >> 63));
        z <<= 1;
        if (rest >= sides) rest -= sides;
    }
    return sides < 2 ? 0 : (u8)rest;
}

/* How large an actor is at this height (in 1/16 dots) of a room; 256 is size 1. */
static i16 size_at(u8 room, i16 y) {
    u16 at = sw(room_at(room) + R_SIZES);
    u8 n = story[at++];
    if (!n) return 256;
    i16 y0 = 0, s0 = 0;
    for (u8 i = 0; i < n; i++, at += 4) {
        i16 y1 = (i16)(sw(at) * 16), s1 = (i16)sw(at + 2);
        if (y1 >= y) {
            if (!i || y1 <= y0) return s1;
            return s0 + part_of(s1 - s0, y - y0, y1 - y0);
        }
        y0 = y1;
        s0 = s1;
    }
    return s0;
}

/* ---------- the floor (walk.rs) ---------- */

enum { NEAR = 3, CORNERS = 64, CUTS = 32, WHOLE = 1 << 14 };
/* The floor of the room it was last opened for. */
static struct { u8 room, walks, outlines, corners, rims; u16 at, corner_at, steps, ways, rims_at; } map = {.room = NO};

static void map_open(u8 room) {
    if (map.room == room) return;
    map.room = room;
    u16 at = map.at = sw(room_at(room) + R_FLOOR);
    map.walks = story[at];
    map.outlines = map.walks + story[at + 1];
    map.corners = story[at + 2];
    map.rims = story[at + 3];
    u16 b = at + 4;
    for (u8 i = 0; i < map.outlines; i++) b += 2 + (u16)story[b] * 4;
    map.corner_at = b;
    map.steps = b + (u16)map.corners * 4;
    u16 pairs = (u16)map.corners * map.corners;
    map.ways = map.steps + ((pairs + (map.steps - at) + 1) & ~1u) - (map.steps - at);
    map.rims_at = map.ways + pairs * 2;
}
static Spot corner(u8 nr) { return spot_at(map.corner_at + (u16)nr * 4); }
static u8 step_to(u8 from, u8 to) { return story[map.steps + (u16)from * map.corners + to]; }

/* `part` of `whole` as a share of WHOLE; 0 <= part <= whole. */
static i16 share(u32 part, u32 whole) {
    while (whole > 0xffff) {
        part >>= 1;
        whole >>= 1;
    }
    return whole ? (i16)div32(part << 14, (u16)whole) : 0;
}
static APART Spot mix(Spot a, Spot b, i16 t) {
    Spot p;
    p.x = a.x + (i16)((times(b.x - a.x, t) + WHOLE / 2) >> 14);
    p.y = a.y + (i16)((times(b.y - a.y, t) + WHOLE / 2) >> 14);
    return p;
}
/* How far along a-b the place nearest to p lies. */
static i16 along(Spot p, Spot a, Spot b) {
    i16 x = b.x - a.x, y = b.y - a.y;
    i32 dot = times(p.x - a.x, x) + times(p.y - a.y, y);
    if (dot <= 0) return 0;
    u32 len = square(x) + square(y);
    return share((u32)dot > len ? len : (u32)dot, len);
}
static bool between(i16 p, i16 a, i16 b) { return a < b ? p >= a - NEAR && p <= b + NEAR : p >= b - NEAR && p <= a + NEAR; }
static bool near(Spot p, Spot a, Spot b) {
    if (!between(p.x, a.x, b.x) || !between(p.y, a.y, b.y)) return false;
    i16 x = b.x - a.x, y = b.y - a.y;
    i32 off = times(p.x - a.x, y) - times(p.y - a.y, x);
    if (off < 0) off = -off;
    u16 l = size_of(x), h = size_of(y);
    return off <= (i32)(l > h ? l : h) * NEAR;
}

/* Walks along every side of every outline. */
static struct { u16 at; u8 nr, left; Spot a, b; } side;
static void sides(void) {
    side.at = map.at + 4;
    side.nr = NO;
    side.left = 0;
}
static bool next_side(void) {
    if (side.left) {
        side.a = side.b;
    } else {
        if (++side.nr == map.outlines) return false;
        side.left = story[side.at];
        side.a = spot_at(side.at + 2 + (u16)(side.left - 1) * 4);
        side.at += 2;
    }
    side.left--;
    side.b = spot_at(side.at);
    side.at += 4;
    return true;
}

/* Within an outline to walk in and in no hole. */
static COLD bool inside(Spot p) {
    bool walks = false, holes = false, in = false;
    u8 nr = 0;
    sides();
    for (;;) {
        bool more = next_side();
        if (!more || side.nr != nr) {
            if (in) {
                if (nr < map.walks) walks = true;
                else holes = true;
            }
            in = false;
            nr = side.nr;
            if (!more) return walks && !holes;
        }
        if ((side.a.y > p.y) != (side.b.y > p.y)) {
            i16 y = side.b.y - side.a.y;
            i32 left = times(p.x - side.a.x, y), right = times(p.y - side.a.y, side.b.x - side.a.x);
            if (y > 0 ? left < right : left > right) in = !in;
        }
    }
}
/* On the floor, its rim included. */
static COLD bool on(Spot p) {
    if (inside(p)) return true;
    u16 at = map.rims_at;
    for (u8 i = 0; i < map.rims; i++, at += 8)
        if (near(p, spot_at(at), spot_at(at + 4))) return true;
    return false;
}

/* Whether one can walk straight from a to b. */
static COLD bool is_free(Spot a, Spot b) {
    i16 rx = b.x - a.x, ry = b.y - a.y;
    u16 l = size_of(rx), h = size_of(ry), longest = l > h ? l : h;
    if (longest <= NEAR) return true;
    /* Where the line meets outlines; between two such places it is wholly on the floor or wholly off it. */
    static i16 cuts[CUTS];
    u8 used = 2;
    cuts[0] = 0;
    cuts[1] = WHOLE;
    i16 left = (a.x < b.x ? a.x : b.x) - NEAR, right = (a.x > b.x ? a.x : b.x) + NEAR;
    i16 top = (a.y < b.y ? a.y : b.y) - NEAR, low = (a.y > b.y ? a.y : b.y) + NEAR;
    sides();
    while (next_side()) {
        Spot c = side.a, d = side.b;
        if ((c.x < left && d.x < left) || (c.x > right && d.x > right) || (c.y < top && d.y < top) || (c.y > low && d.y > low)) continue;
        i16 sx = d.x - c.x, sy = d.y - c.y, cx = c.x - a.x, cy = c.y - a.y;
        i32 cross = times(rx, sy) - times(ry, sx);
        if (cross) {
            i32 t = times(cx, sy) - times(cy, sx), u = times(cx, ry) - times(cy, rx);
            if (cross < 0) {
                cross = -cross;
                t = -t;
                u = -u;
            }
            if (t >= 0 && t <= cross && u >= 0 && u <= cross) {
                if (used == CUTS) return false;
                cuts[used++] = share((u32)t, (u32)cross);
            }
        }
        if (near(c, a, b)) {
            if (used == CUTS) return false;
            cuts[used++] = along(c, a, b);
        }
    }
    for (u8 i = 1; i < used; i++) {
        i16 v = cuts[i];
        u8 k = i;
        for (; k && cuts[k - 1] > v; k--) cuts[k] = cuts[k - 1];
        cuts[k] = v;
    }
    /* What is shorter than a quarter of a dot is not looked at. */
    for (u8 i = 1; i < used; i++)
        if (mul16(cuts[i] - cuts[i - 1], longest) > 4ul * WHOLE && !on(mix(a, b, (i16)((u16)(cuts[i - 1] + cuts[i]) / 2)))) return false;
    return true;
}

/* The place on a rim nearest to p, with its square distance and the number of the rim. After `*key`, `*nr` unless `*nr` is NO. */
static COLD bool nearest(Spot p, u32 *key, u8 *nr, Spot *found) {
    u32 best = 0;
    u8 which = NO;
    u16 at = map.rims_at;
    for (u8 i = 0; i < map.rims; i++, at += 8) {
        Spot a = spot_at(at), b = spot_at(at + 4), q = mix(a, b, along(p, a, b));
        u32 d = square(q.x - p.x) + square(q.y - p.y);
        if (*nr != NO && (d < *key || (d == *key && i <= *nr))) continue;
        if (which == NO || d < best) {
            best = d;
            which = i;
            *found = q;
        }
    }
    *key = best;
    *nr = which;
    return which != NO;
}

/* What is seen from the two ends, looked at only when it could make the way shorter: 0 not yet, 1 yes, 2 no. */
static u8 seen[2][CORNERS];
static Spot lead_from, lead_to;
static COLD bool sees(u8 end, u8 i) {
    u8 *k = &seen[end][i];
    if (!*k) *k = (end ? is_free(corner(i), lead_to) : is_free(lead_from, corner(i))) ? 1 : 2;
    return *k == 1;
}
/* The shortest way to a place on the floor, if there is one. */
static COLD bool lead(Spot from, Spot to, Way *way) {
    static u16 begin[CORNERS], rest[CORNERS];
    way->corner = way->last = NO;
    way->end = to;
    way->has |= W_END;
    if (is_free(from, to)) return true;
    u8 n = map.corners < CORNERS ? map.corners : CORNERS;
    memset(seen, 0, sizeof seen);
    lead_from = from;
    lead_to = to;
    for (u8 i = 0; i < n; i++) {
        Spot c = corner(i);
        begin[i] = far(from, c);
        rest[i] = far(c, to);
    }
    u16 best = 0xffff;
    for (u8 i = 0; i < n; i++) {
        if (begin[i] >= best) continue;
        u16 at = map.ways + (u16)i * map.corners * 2;
        for (u8 k = 0; k < n; k++, at += 2) {
            u16 all = sw(at);
            if (all >= best) continue;
            all += begin[i];
            if (all < begin[i] || all >= best) continue;
            all += rest[k];
            if (all < rest[k] || all >= best) continue;
            if ((i == k || step_to(i, k) != NO) && sees(0, i) && sees(1, k)) {
                best = all;
                way->corner = i;
                way->last = k;
            }
        }
    }
    return best != 0xffff;
}

/* The way from one spot to another, or to the nearest one that can be reached. */
static COLD void route(Spot from, Spot to, Way *way) {
    memset(way, 0, sizeof *way);
    way->corner = way->last = NO;
    u32 key = 0;
    u8 nr = NO;
    Spot q;
    if (!map.walks) {
        way->end = to;
        way->has = W_END;
        return;
    }
    if (!on(from)) {
        if (!nearest(from, &key, &nr, &q)) {
            way->end = to;
            way->has = W_END;
            return;
        }
        way->first = from = q;
        way->has = W_FIRST;
    }
    if (on(to) && lead(from, to, way)) return;
    key = 0;
    nr = NO;
    while (nearest(to, &key, &nr, &q))
        if (lead(from, q, way)) return;
    way->corner = NO;
    way->has &= ~W_END;
}
static bool next_spot(Way *w, Spot *to) {
    if (w->has & W_FIRST) {
        w->has &= ~W_FIRST;
        *to = w->first;
    } else if (w->corner != NO) {
        u8 c = w->corner;
        w->corner = c == w->last ? NO : step_to(c, w->last);
        *to = corner(c);
    } else if (w->has & W_END) {
        w->has &= ~W_END;
        *to = w->end;
    } else if (w->has & W_THEN) {
        w->has &= ~W_THEN;
        *to = w->then;
    } else {
        return false;
    }
    return true;
}
static bool goal(const Way *w, Spot *to) {
    if (w->has & W_THEN) *to = w->then;
    else if (w->has & W_END) *to = w->end;
    else if (w->has & W_FIRST) *to = w->first;
    else return false;
    return true;
}

/* ---------- time (time.rs) ---------- */

/* The way one looks from a to b; NO: it is the same place. */
static u8 toward(Spot a, Spot b) {
    i16 x = b.x - a.x, y = b.y - a.y;
    if (!x && !y) return NO;
    if (size_of(x) >= size_of(y)) return x < 0 ? LEFT : RIGHT;
    return y < 0 ? BACK : FRONT;
}
static void face(u8 who, u8 to) {
    if (to != NO) A(facing, who) = to;
}
static void run(void);
static void pose(void);

static u8 thread(u16 id) {
    if (id)
        for (u8 i = 0; i < THREADS; i++)
            if (T(id, i) == id) return i;
    return NO;
}
enum { P_BY, P_WHO, P_OVER };
/* Takes away the lines of a script, of somebody, or all that are over. */
static void hush(u8 which, u16 of) {
    u8 kept = 0;
    for (u8 i = 0; i < s.speaking; i++) {
        Speech *p = &s.speech[i];
        if (which == P_BY ? p->by == of : which == P_WHO ? p->who == (u8)of : p->left == 0) continue;
        if (kept != i) s.speech[kept] = *p;
        kept++;
    }
    if (kept != s.speaking) stirred = true;
    s.speaking = kept;
}
/* Goes over to the next part of a line; without one no time is left. */
static void next_part(Speech *p) {
    p->left = part_ticks(p->text, p->part + 1);
    if (p->left) p->part++;
}

/* How far each actor comes in a tick, in 1/256 of 1/16 dots, and at which height that was reckoned: it needs a division. */
static struct { i16 y, size; u8 room; u16 step; } pace[ACTORS];
static u16 step_of(u8 who) {
    if (pace[who].room != A(room_, who) || pace[who].y != A(at, who).y) {
        pace[who].room = A(room_, who);
        pace[who].y = A(at, who).y;
        i16 size = size_at(A(room_, who), A(at, who).y);
        if (size == pace[who].size) return pace[who].step;
        pace[who].size = size;
        u16 speed = sw(actor_at(who) + A_SPEED);
        if (!speed) speed = 60 * 256;
        pace[who].step = div32(mul16(speed, size < 26 ? 26 : size > 800 ? 800 : size), 800);
    }
    return pace[who].step;
}

/* Where somebody is on the way needs two multiplications and two divisions. While `rough` is set, it is left out as long as nothing
   asks for it: only the height counts, for the size of the next steps. */
static bool rough;
static u8 late;
/* See rules.h: as this file asks for them. */
u8 far_set[8], far_by;
u16 rules_step(u8 who) { return pace[who & (ACTORS - 1)].step; }
static void reckon_y(u8 who) { A(at, who).y = A(from, who).y + part_of(A(along, who).y, (u16)(A(gone, who) >> 8), A(far, who)); }
static void reckon_x(u8 who) { A(at, who).x = A(from, who).x + part_of(A(along, who).x, (u16)(A(gone, who) >> 8), A(far, who)); }
void rules_settle(void) {
    for (u8 who = 0; late; who++, late >>= 1)
        if (late & 1) reckon_x(who);
}
/* Goes on for some ticks. */
static void go_on(u8 who, u8 ticks) {
    if (A(room_, who) == NO) return;
    u16 step = step_of(who);
    u32 left = ticks == 1 ? step : mul16(step, ticks);
    for (;;) {
        if (!A(far, who)) {
            /* The next straight piece. */
            Spot to;
            map_open(A(room_, who));
            if (!next_spot(&A(way, who), &to)) {
                face(who, A(arrive, who));
                A(walk, who) = 0;
                stirred = true;
                return;
            }
            face(who, toward(A(at, who), to));
            A(far, who) = effort(to, A(at, who));
            A(from, who) = A(at, who);
            A(gone, who) = 0;
            A(along, who).x = to.x - A(at, who).x;
            A(along, who).y = to.y - A(at, who).y;
            if (!A(far, who)) {
                A(at, who) = to;
                continue;
            }
            /* Only what goes the way the actor looks moves the legs. */
            u16 speed = sw(actor_at(who) + A_SPEED);
            if (!speed) speed = 60 * 256;
            u16 legs = A(facing, who) >= LEFT ? size_of(A(along, who).x) : (u16)(mul16(size_of(A(along, who).y), 5) / 2);
            A(pace, who) = div32((u32)div32(mul16(legs, speed / 4), A(far, who)) * 4, 50);
        }
        u32 whole = (u32)A(far, who) << 8;
        A(stride, who) += ticks == 1 ? A(pace, who) : mul16(A(pace, who), ticks);
        if (A(gone, who) + left < whole) {
            A(gone, who) += left;
            if (A(along, who).y) reckon_y(who);
            if (rough) late |= 1 << who;
            else reckon_x(who);
            return;
        }
        late &= ~(1 << who);
        left -= whole - A(gone, who);
        A(at, who).x = A(from, who).x + A(along, who).x;
        A(at, who).y = A(from, who).y + A(along, who).y;
        A(far, who) = 0;
    }
}

/* Lets some ticks pass, then runs the scripts. */
static void pass(u8 ticks) {
    u8 n = story[3];
    for (u8 who = 0; who < n; who++) {
        A(shown_time, who) += ticks;
        if (A(clip, who) && A(clip_time, who) < A(clip_length, who)) {
            u16 t = A(clip_time, who) + ticks;
            A(clip_time, who) = t;
            if (t >= A(clip_length, who)) stirred = true;
        } else if (A(clip, who)) {
            u16 t = A(clip_time, who) + ticks;
            A(clip_time, who) = t < ticks ? 0xffff : t;
        }
        if (A(clip, who) && !A(clip_hold, who) && A(clip_time, who) >= A(clip_length, who)) {
            A(clip, who) = 0;
            stirred = true;
        }
        /* On a way that leads up or down each step is of another size. */
        u8 each = rough && A(along, who).y ? 1 : ticks;
        for (u8 k = ticks; k && A(walk, who); k -= each) go_on(who, each);
    }
    for (u8 i = 0; i < s.speaking; i++) {
        Speech *p = &s.speech[i];
        u8 left = ticks;
        while (left && p->left) {
            u8 part = p->left < left ? (u8)p->left : left;
            p->left -= part;
            left -= part;
            if (!p->left) {
                stirred = true;
                next_part(p);
            }
        }
    }
    if (stirred) hush(P_OVER, 0);
    for (u8 t = 0; t < THREADS; t++)
        if (T(why, t) == Y_TIME && T(wait, t)) {
            T(wait, t) = T(wait, t) > ticks ? T(wait, t) - ticks : 0;
            if (!T(wait, t)) stirred = true;
        }
    if (s.fade != s.fade_goal) {
        u32 by = mul16(s.fade_rate, ticks);
        u16 step = by > DARK ? DARK : (u16)by;
        if (s.fade < s.fade_goal) {
            s.fade += step;
            if (s.fade > s.fade_goal) s.fade = s.fade_goal;
        } else {
            s.fade = s.fade > s.fade_goal + step ? s.fade - step : s.fade_goal;
        }
        if (s.fade == s.fade_goal) stirred = true;
    }
    if (!stirred) return;
    rules_settle();
    if (s.ended) {
        stirred = false;
        pose();
    } else {
        run();
    }
}
/* So many ticks from now on, `n` at most, nothing happens but at the end of the last one: they can go by at once. */
static u8 quiet(u8 n) {
    if (stirred || s.fade != s.fade_goal) return 1;
    for (u8 i = 0; i < story[3]; i++) {
        if (A(clip, i)) {
            u16 left = A(clip_length, i) - A(clip_time, i);
            if (A(clip_time, i) >= A(clip_length, i)) {
                if (!A(clip_hold, i)) return 1;
            } else if (left < n) n = (u8)left;
        }
        if (A(walk, i)) {
            if (!A(far, i)) return 1;
            /* They grow by less than a quarter meanwhile. */
            u16 step = step_of(i);
            if (A(along, i).y) step += step / 4;
            u32 left = ((u32)A(far, i) << 8) - A(gone, i);
            while (n > 1 && mul16(step, n) >= left) n >>= 1;
        }
    }
    for (u8 i = 0; i < s.speaking; i++)
        if (s.speech[i].left < n) n = (u8)s.speech[i].left;
    for (u8 i = 0; i < THREADS; i++)
        if (T(why, i) == Y_TIME && T(wait, i) && T(wait, i) < n) n = (u8)T(wait, i);
    return n ? n : 1;
}
CLICK u8 rules_ticks(u8 n) {
    if (n > 1) n = quiet(n);
    rough = true;
    pass(n);
    rough = false;
    return n;
}

/* Ticks until something can happen, if nobody clicks. */
static u8 calm(void) {
    u16 n = 50;
    for (u8 i = 0; i < ACTORS; i++) {
        if (A(walk, i) && n > 5) n = 5;
        if (A(clip, i) && A(clip_time, i) < A(clip_length, i) && A(clip_length, i) - A(clip_time, i) < n) n = A(clip_length, i) - A(clip_time, i);
    }
    for (u8 i = 0; i < s.speaking; i++)
        if (s.speech[i].left < n) n = s.speech[i].left;
    for (u8 i = 0; i < THREADS; i++)
        if (T(id, i) && T(why, i) == Y_TIME && T(wait, i) < n) n = T(wait, i);
    if (s.fade != s.fade_goal && s.fade_rate) {
        u16 way = s.fade < s.fade_goal ? s.fade_goal - s.fade : s.fade - s.fade_goal, t = (way + s.fade_rate - 1) / s.fade_rate;
        if (t < n) n = t;
    }
    return n ? (u8)n : 1;
}

/* What a script says by the way in another room is not heard in this one. */
static APART bool holds(u8 t) {
    u8 f = frame(t, 0);
    for (u8 i = T(deep, t); i; i--, f++)
        if (s.flags[f] & (CUT | DONE) || s.what[f] == F_TALK) return true;
    return false;
}
static bool heard(u8 t, u8 who) {
    u8 room = A(room_, who);
    return !(room != NO && room != s.room && T(kind, t) == K_SIDE && !holds(t));
}
/* Settles whose words are heard, now that all are where they are, and which clip each actor shows. */
static void pose(void) {
    u8 speaks = 0;
    for (u8 i = 0; i < s.speaking; i++) {
        Speech *p = &s.speech[i];
        u8 t = thread(p->by);
        if (t != NO) p->heard = heard(t, p->who);
        if (p->heard) speaks |= 1 << p->who;
    }
    for (u8 who = 0; who < story[3]; who++, speaks >>= 1) {
        u8 clip = A(walk, who) ? WALK : A(clip, who) ? A(clip_name, who) : speaks & 1 ? TALK : STAND;
        if (A(shown, who) != clip) {
            A(shown, who) = clip;
            A(shown_time, who) = 0;
            A(stride, who) = 0;
        }
    }
}

/* `exact`: end at that very spot, even off the floor. `by`: the script. 0 when there is nothing to walk. */
static COLD u16 walk_to(u8 who, Spot to, u8 arrive, bool exact, u16 by) {
    u16 id = new_id();
    if (who >= ACTORS || A(room_, who) == NO) return 0;
    map_open(A(room_, who));
    static Way way, rest;
    Spot p;
    route(A(at, who), to, &way);
    if (exact && !(goal(&way, &p) && same_spot(p, to))) {
        way.then = to;
        way.has |= W_THEN;
    }
    rest = way;
    for (;;) {
        if (!next_spot(&rest, &p)) {
            A(walk, who) = 0;
            face(who, arrive);
            stirred = true;
            return 0;
        }
        if (!same_spot(p, A(at, who))) break;
    }
    A(clip, who) = 0;
    /* The first straight piece is still to be found. */
    A(far, who) = A(pace, who) = 0;
    A(gone, who) = 0;
    A(from, who).x = A(from, who).y = A(along, who).x = A(along, who).y = 0;
    A(walk, who) = id;
    A(walk_by, who) = by;
    A(arrive, who) = arrive;
    A(way, who) = way;
    return id;
}

static bool is_in(u8 object, u8 room) {
    if (room == NO) return false;
    u16 r = room_at(room);
    return (u8)(object - story[r + R_FIRST]) < story[r + R_COUNT] && object >= story[r + R_FIRST];
}
/* Where `who` stands to use something in the same room, the way they look then, and whether the spot was written down. */
static struct { Spot at; u8 facing; bool exact; } stand;
static APART u16 end_near(Spot from, Spot want, Spot *end) {
    static Way way;
    route(from, want, &way);
    if (!goal(&way, end)) *end = from;
    return far(*end, want);
}
static COLD bool beside(u8 who, u16 thing) {
    u8 nr = (u8)thing;
    if (A(room_, who) == NO) return false;
    if (thing >> 8 == OBJECT) {
        if (!is_in(nr, A(room_, who))) return false;
        u16 o = object_at(nr);
        stand.at = dots_at(o + O_STAND);
        stand.facing = story[o + O_FACING];
        stand.exact = true;
        return true;
    }
    if (thing >> 8 != ACTOR || nr >= ACTORS) return false;
    if (A(room_, nr) != A(room_, who)) return false;
    stand.exact = false;
    stand.at = A(at, who);
    if (who == nr) {
        stand.facing = NO;
        return true;
    }
    /* 36 dots at size 1. */
    i16 gap = (i16)(times(36 * 16, size_at(A(room_, who), A(at, nr).y)) / 256);
    i16 dx = A(at, who).x - A(at, nr).x;
    u16 ax = size_of(dx), ay = size_of(A(at, who).y - A(at, nr).y);
    if (mul16(ax, 10) >= mul16(gap, 7) && mul16(ax, 2) < mul16(gap, 3) && mul16(ay, 5) < mul16(gap, 2)) {
        stand.facing = toward(A(at, who), A(at, nr));
        return true;
    }
    /* On the near side, unless the floor ends there. */
    map_open(A(room_, who));
    Spot want = A(at, nr), one, two;
    i16 near_side = dx < 0 ? -gap : gap;
    want.x = A(at, nr).x + near_side;
    u16 off = end_near(A(at, who), want, &one);
    if (off > (u16)gap / 2) {
        want.x = A(at, nr).x - near_side;
        if (end_near(A(at, who), want, &two) + (u16)gap / 2 < off) one = two;
    }
    stand.at = one;
    stand.facing = toward(one, A(at, nr));
    return true;
}

/* Whoever calls these from the program in memory may have the other part of the rules in sight. */
static APART u16 walks(u8 who, Spot to, u8 arrive, bool exact, u16 by) {
    u8 was = see_ways();
    u16 id = walk_to(who, to, arrive, exact, by);
    see_again(was);
    return id;
}
static APART bool goes_beside(u8 who, u16 thing) {
    u8 was = see_ways();
    bool good = beside(who, thing);
    see_again(was);
    return good;
}

/* ---------- scripts (run.rs) ---------- */

/* `room`: whether the `enter` of a room asks. Leaves `code` behind the expression. */
static u16 code;
static i32 eval(bool room) {
    i32 stack[STACK];
    u8 n = 0;
    for (;;) {
        i32 v = 0;
        u8 op = story[code++];
        switch (op) {
        case EX_SMALL: v = (i8)story[code++]; break;
        case EX_NUMBER:
            v = (i32)((u32)sw(code) << 16 | sw(code + 2));
            code += 4;
            break;
        case EX_VAR: v = s.vars[story[code++]]; break;
        case EX_HAS: v = has_item(story[code++]); break;
        case EX_STATE_OF: v = s.states[story[code++]]; break;
        case EX_IN:
            v = A(room_, story[code]) == story[code + 1];
            code += 2;
            break;
        case EX_VISITED: {
            u8 r = story[code++];
            /* For the first `enter` itself this is the first visit. */
            v = (s.visited >> r & 1) && !(s.fresh == r && room);
            break;
        }
        case EX_NOT: v = !stack[--n]; break;
        case EX_OVER: return stack[0];
        default: {
            n -= 2;
            i32 a = stack[n], b = stack[n + 1];
            switch (op) {
            case EX_AND: v = a && b; break;
            case EX_OR: v = a || b; break;
            case EX_SAME: v = a == b; break;
            case EX_DIFFERS: v = a != b; break;
            case EX_LESS: v = a < b; break;
            case EX_MORE: v = a > b; break;
            case EX_PLUS:
                v = (i32)((u32)a + (u32)b);
                if ((a ^ v) & (b ^ v) & INT32_MIN) v = a < 0 ? INT32_MIN : INT32_MAX;
                break;
            default:
                v = (i32)((u32)a - (u32)b);
                if ((a ^ b) & (a ^ v) & INT32_MIN) v = a < 0 ? INT32_MIN : INT32_MAX;
            }
        }
        }
        stack[n++] = v;
    }
}

/* 0: there is no place left. */
static u16 spawn(u8 kind, u8 name, u8 what, u16 at) {
    u16 id = new_id();
    for (u8 t = 0; t < THREADS; t++)
        if (!T(id, t)) {
            T(id, t) = id;
            T(kind, t) = kind;
            T(name, t) = name;
            T(deep, t) = 1;
            T(why, t) = Y_NO;
            T(who, t) = 0;
            T(wait, t) = 0;
            u8 f = frame(t, 0);
            s.what[f] = what;
            s.flags[f] = what == F_BLOCK ? ROOT : 0;
            set_at(f, at);
            stirred = true;
            return id;
        }
    wrong(FULL);
    return 0;
}
/* Drops the frames from `len` on. */
static APART void shrink(u8 t, u8 len) {
    if (len < T(deep, t)) {
        T(deep, t) = len;
        if (skip_id == T(id, t) && skip_at >= len) skip_id = 0;
    }
}
static void finished(u8 t) {
    if (T(kind, t) == K_ROOM) s.fresh = NO;
}
/* Ends a script before its end, and undoes what only its rest would have undone. */
static void kill(u8 t) {
    shrink(t, 0);
    u16 id = T(id, t);
    hush(P_BY, id);
    for (u8 i = 0; i < ACTORS; i++)
        if (A(clip_by, i) == id) A(clip, i) = 0;
    if (s.fade_by == id && s.fade_goal > 0) {
        s.fade_goal = 0;
        s.fade_rate = DARK / 20 + 1;
        s.fade_by = 0;
    }
    if (s.look_by == id) s.look = false;
    finished(t);
    stirred = true;
}
enum { T_NAME, T_ID, T_KIND };
/* Ends all scripts but `me` with that name, number or kind. */
static APART void kill_where(u8 me, u8 which, u16 of) {
    for (u8 t = 0; t < THREADS; t++)
        if (t != me && T(id, t) && (which == T_NAME ? T(name, t) == (u8)of : which == T_ID ? T(id, t) == of : T(kind, t) == (u8)of)) {
            kill(t);
            T(id, t) = 0;
        }
}
/* Puts a frame on the stack. An empty block is over at once and needs none. */
static APART void push(u8 t, u8 what, u8 flags, u16 at) {
    if (what == F_BLOCK && !at) return;
    if (T(deep, t) < FRAMES) {
        u8 f = frame(t, T(deep, t)++);
        s.what[f] = what;
        s.flags[f] = flags;
        set_at(f, at);
    } else {
        wrong(FULL);
        kill(t);
    }
}
static APART void wait(u8 t, u8 why, u8 who, u16 id) {
    T(why, t) = why;
    T(who, t) = who;
    T(wait, t) = id;
}
/* Whether a script waits for the one with the number `id`: for the `enter` of a room it brought the hero to, or that `enter` for the
   next one. */
static bool serves(u8 t, u16 id) {
    while (t != NO && T(why, t) == Y_ENTER) {
        if (T(wait, t) == id) return true;
        t = thread(T(wait, t));
    }
    return false;
}
/* Ends the player's action for the sake of script `me`, unless it is what `me` works for. */
static void kill_action(u8 me) {
    u16 by = T(id, me), ended = 0;
    for (u8 t = 0; t < THREADS; t++)
        if (T(id, t) && T(id, t) != by && T(kind, t) == K_PLAYER) {
            if (!serves(t, by)) ended = T(id, t);
            break;
        }
    if (ended) kill_where(me, T_ID, ended);
    /* What the player ordered is over, the walk too. */
    if (A(walk, s.hero) && (A(walk_by, s.hero) == ended || A(walk_by, s.hero) == 0)) {
        A(walk, s.hero) = 0;
        stirred = true;
    }
}
bool rules_locked(void) {
    for (u8 i = 0; i < THREADS; i++)
        if (T(id, i) && holds(i)) return true;
    return false;
}
static u8 choosing(void) {
    for (u8 i = 0; i < THREADS; i++)
        if (T(id, i) && T(why, i) == Y_CHOICE) return T(deep, i) ? i : NO;
    return NO;
}
u8 rules_choosing(void) {
    u8 t = choosing();
    return t != NO ? s.at_l[top_of(t)] : NO;
}
u16 rules_choice_text(u8 n) { return sw(choice_at(rules_choosing(), s.choice[n])); }
/* Whether another script has the stage. */
static APART bool barred(u8 me) {
    for (u8 t = 0; t < THREADS; t++) {
        if (t != me && T(id, t) && holds(t) && !serves(t, T(id, me))) return true;
    }
    return false;
}
/* Whether a script has no reason to wait any longer; not for those that wait for others to be silent or away. */
static bool ready(u8 t);
/* Whether a script that runs by the way has to let another one speak first. */
static bool hushed(u8 me, u8 who) {
    for (u8 i = 0; i < s.speaking; i++)
        if (s.speech[i].who == who && s.speech[i].by != T(id, me)) return true;
    for (u8 t = 0; t < THREADS; t++) {
        if (t == me || !T(id, t) || (T(kind, t) != K_PLAYER && !holds(t)) || serves(t, T(id, me))) continue;
        /* The hero is wanted all the time, but for pauses: a cutscene may wait for just this script. */
        if ((who == s.hero && T(why, t) != Y_TIME && T(why, t) != Y_ENTER) || ready(t)) return true;
    }
    return false;
}
/* Whether the `enter` of a room, and of every room it leads on to, is done with the player. */
static bool lets_go(u16 id) {
    for (;;) {
        u8 t = thread(id);
        if (t == NO) return true;
        if (holds(t)) return false;
        switch (T(why, t)) {
        case Y_LINE: case Y_TURN: case Y_VOICE: return false;
        case Y_ENTER: id = T(wait, t); break;
        default: return true;
        }
    }
}
static bool ready(u8 t) {
    u8 who = T(who, t);
    switch (T(why, t)) {
    case Y_NO: return true;
    case Y_TIME: return T(wait, t) == 0;
    case Y_LINE:
        for (u8 i = 0; i < s.speaking; i++)
            if (s.speech[i].id == T(wait, t)) return false;
        return true;
    case Y_WALK: return A(walk, who) != T(wait, t);
    case Y_CLIP: return A(clip, who) != T(wait, t) || A(clip_time, who) >= A(clip_length, who);
    case Y_FADE: return s.fade == s.fade_goal;
    case Y_CHOICE: return false;
    case Y_ENTER: return lets_go(T(wait, t));
    case Y_TURN: return !barred(t);
    default: return !hushed(t, T(who, t));
    }
}

static void step(u8 t);
/* Runs every script until all of them wait. */
static void run(void) {
    u16 budget = STEPS, after;
    stirred = false;
    for (;;) {
        bool any = false;
        after = 0;
        for (;;) {
            /* The one that can go on with the smallest number above `after`. */
            u8 me = NO;
            for (u8 t = 0; t < THREADS; t++)
                if (T(id, t) > after && (me == NO || T(id, t) < T(id, me)) && ready(t)) me = t;
            if (me == NO) break;
            after = T(id, me);
            any = true;
            wait(me, Y_NO, 0, 0);
            while (T(deep, me) && T(why, me) == Y_NO && !s.ended) {
                if (!budget) {
                    wrong(ENDLESS);
                    kill(me);
                    break;
                }
                budget--;
                step(me);
            }
            if (s.ended) goto over;
            if (!T(deep, me)) {
                finished(me);
                T(id, me) = 0;
            }
            if (!budget) {
                /* Others may be ready still. */
                pose();
                stirred = true;
                return;
            }
        }
        if (!any) break;
    }
over:
    stirred = false;
    pose();
}

static bool hidden_or_away(u8 nr) { return !is_in(nr, s.room) || s.hidden[nr]; }
bool rules_find(u16 thing) {
    u8 nr = (u8)thing;
    switch (thing >> 8) {
    case OBJECT: return !hidden_or_away(nr);
    case ACTOR: return s.room != NO && nr < ACTORS && A(room_, nr) == s.room;
    case ITEM: return has_item(nr);
    default: return false;
    }
}
/* The block that answers this verb, with this thing or with none. NONE: there is no answer. */
static APART u16 look_up(u16 at, u8 verb, u16 with) {
    for (; story[at] != NO; at += 6)
        if (story[at] == verb && sw(at + 2) == with) return sw(at + 4);
    return NONE;
}
/* Where the answers of a thing lie, and the verb of a plain click on it. */
static u16 answers_of(u16 thing, u8 *verb) {
    u8 nr = (u8)thing;
    u16 at;
    switch (thing >> 8) {
    case OBJECT:
        at = object_at(nr);
        *verb = story[at + O_VERB];
        return sw(at + O_ANSWERS);
    case ACTOR:
        at = actor_at(nr);
        *verb = story[at + A_VERB];
        return sw(at + A_ANSWERS);
    default: *verb = NO; return sw(t_items + (u16)nr * 4 + 2);
    }
}
static bool has_plain(u16 answers, u8 verb) { return verb != NO && look_up(answers, verb, NONE) != NONE; }
u8 rules_joining(void) {
    for (u8 v = 0; v < story[1]; v++)
        if (sw(verb_at(v) + 2) != NONE) return v;
    return NO;
}
static u16 exact(u16 answers, u8 verb, u16 target, u16 with) {
    u16 at = look_up(answers, verb, with);
    u8 other;
    return at != NONE ? at : look_up(answers_of(with, &other), verb, target);
}
/* What happens now that the hero stands there: puts it on the stack. */
static void answer(u8 t, u8 verb, u16 target, u16 with) {
    u8 usual;
    u16 answers = answers_of(target, &usual), at;
    bool pair = with != NONE;
    if (!pair && target >> 8 == OBJECT && !hidden_or_away((u8)target) && story[object_at((u8)target) + O_FLAGS] & EXIT) {
        /* A plain click goes through, unless the default verb was given an answer, as for a locked door. */
        bool stays = verb == NO ? has_plain(answers, usual) : verb != USE || has_plain(answers, verb);
        if (!stays) {
            push(t, F_OUT, 0, (u16)s.hero << 8 | (u8)target);
            return;
        }
    }
    if (verb == NO) {
        if (pair) {
            for (u8 v = 0; v < story[1] && verb == NO; v++)
                if (sw(verb_at(v) + 2) != NONE && exact(answers, v, target, with) != NONE) verb = v;
            if (verb == NO) verb = rules_joining();
        } else {
            verb = usual;
        }
        if (verb == NO) verb = LOOK;
    }
    /* What the verb alone does says nothing about the item: the herring must not ring the bell. */
    at = pair ? exact(answers, verb, target, with) : look_up(answers, verb, NONE);
    if (at == NONE) {
        u16 last = sw(verb_at(verb) + 4);
        if (!last) return;
        u8 memory = story[last], count = story[last + 1];
        if (!count) return;
        u8 turn = s.memories[memory] % count;
        s.memories[memory] = turn + 1;
        at = sw(last + 2 + (u16)turn * 2);
    }
    push(t, F_BLOCK, ROOT, at);
}

/* Turns an actor towards another one; who walks looks where they go. */
static void turn_to(u8 who, u16 other) {
    if (other >> 8 == ACTOR && (u8)other != who) face(who, toward(A(at, who), A(at, (u8)other)));
}
enum { THERE, ON_THE_WAY, GIVEN_UP };
/* Brings the hero to what the player clicked. */
static u8 approach(u8 t, u16 target) {
    u8 hero = s.hero;
    Spot there = {0, 0};
    if (target >> 8 == ACTOR) there = A(at, (u8)target);
    if (s.act.went) {
        if (same_spot(A(at, hero), s.act.end) && (same_spot(s.act.then, there) || s.act.tries >= AFTER)) {
            turn_to(hero, target);
            return THERE;
        }
        if (s.act.tries >= TRIES) return GIVEN_UP;
        /* Another script leads the hero somewhere or has them do something: that first. */
        s.act.tries++;
        if (A(walk, hero)) {
            wait(t, Y_WALK, hero, A(walk, hero));
            return ON_THE_WAY;
        }
        if (A(clip, hero) && A(clip_time, hero) < A(clip_length, hero)) {
            wait(t, Y_CLIP, hero, A(clip, hero));
            return ON_THE_WAY;
        }
    }
    if (!goes_beside(hero, target)) return THERE;
    u16 id = walks(hero, stand.at, stand.facing, stand.exact, T(id, t));
    if (!id) return THERE;
    s.act.went = goal(&A(way, hero), &s.act.end);
    s.act.then = there;
    wait(t, Y_WALK, hero, id);
    return ON_THE_WAY;
}

static void enter(u8 t, u8 room) {
    kill_where(t, T_KIND, K_ROOM);
    if (T(kind, t) == K_ROOM) T(kind, t) = K_SIDE;
    kill_action(t);
    s.fresh = s.visited >> room & 1 ? NO : room;
    s.visited |= (u32)1 << room;
    s.room = room;
    s.look = false;
    tell(E_ENTERED, room);
    wait(t, Y_ENTER, 0, spawn(K_ROOM, NO, F_BLOCK, sw(room_at(room) + R_ENTER)));
}
/* Changes an actor's room, or makes them the hero. */
static void moves(u8 t, u8 top, Frame f) {
    u8 who, room, facing = 0;
    Spot at = {0, 0};
    bool put = true;
    if (f.what == F_PUT) {
        who = story[f.at];
        room = story[f.at + 1];
        facing = story[f.at + 2];
        at = dots_at(f.at + 3);
    } else if (f.what == F_OUT) {
        u16 o = object_at((u8)f.at);
        who = (u8)(f.at >> 8);
        room = story[o + O_TO];
        facing = story[o + O_TO_FACING];
        at = dots_at(o + O_AT);
    } else {
        who = (u8)f.at;
        room = A(room_, who);
        put = false;
    }
    bool goes = (!put || who == s.hero) && room != NO && room != s.room;
    if (goes && !holds(t) && barred(t)) {
        /* Whoever has the stage would lose it with the room. */
        wait(t, Y_TURN, 0, 0);
        return;
    }
    if (goes && !(f.flags & DONE)) {
        s.flags[frame(t, top)] |= DONE;
        if (s.room != NO) {
            push(t, F_BLOCK, ROOT, sw(room_at(s.room) + R_LEAVE));
            return;
        }
    }
    shrink(t, top);
    if (put) {
        A(room_, who) = room;
        A(at, who) = at;
        A(facing, who) = facing;
        A(walk, who) = 0;
        A(clip, who) = 0;
        stirred = true;
    } else {
        s.hero = who;
    }
    if (goes) enter(t, room);
}

/* Takes the talk that goes on from the stack, with all above it. */
static APART void end_talk(u8 t) {
    for (u8 i = T(deep, t); i--;)
        if (s.what[frame(t, i)] == F_TALK) {
            shrink(t, i);
            return;
        }
}
static void say(u8 t, u8 who, u16 text) {
    bool h = heard(t, who);
    u16 id = new_id();
    hush(P_WHO, who);
    Speech *p = &s.speech[s.speaking++];
    p->id = id;
    p->by = T(id, t);
    p->who = who;
    p->heard = h;
    p->part = 0;
    p->text = text;
    p->left = part_ticks(text, 0);
    wait(t, Y_LINE, 0, id);
}

/* Does the statement at this place. Where to go on is written down before anything is done: that may put frames above this one, or take
   it away. */
static void statement(u8 t, u8 top, u16 at) {
    u8 f = frame(t, top);
    u8 op = story[at], a = story[at + 1], b = story[at + 2];
    bool room = T(kind, t) == K_ROOM;
    switch (op) {
    default: shrink(t, top); return;
    case OP_SAY:
        if (T(kind, t) != K_PLAYER && !holds(t) && hushed(t, a)) {
            wait(t, Y_VOICE, a, 0);
            return;
        }
        set_at(f, at + 4);
        say(t, a, sw(at + 2));
        return;
    case OP_WALK:
    case OP_WALK_NEAR: {
        bool good = true;
        if (op == OP_WALK) {
            stand.at = dots_at(at + 3);
            stand.facing = NO;
            stand.exact = true;
            set_at(f, at + 7);
        } else {
            good = goes_beside(a, sw(at + 3));
            set_at(f, at + 5);
        }
        if (!good || A(room_, a) == NO) {
            wrong(LOST);
            return;
        }
        u16 id = walks(a, stand.at, stand.facing, stand.exact, T(id, t));
        if (id && b & FLAG_WAIT) wait(t, Y_WALK, a, id);
        return;
    }
    case OP_FACE:
        set_at(f, at + 3);
        if (A(walk, a)) A(arrive, a) = b;
        else A(facing, a) = b;
        return;
    case OP_PLAY: {
        u8 flags = story[at + 3];
        set_at(f, at + 4);
        u16 nr = new_id();
        A(walk, a) = 0;
        A(shown_time, a) = 0;
        /* "stand" is what an actor does anyway: it ends a held clip. */
        A(clip, a) = 0;
        if (b != STAND) {
            A(clip, a) = nr;
            A(clip_by, a) = T(id, t);
            A(clip_name, a) = b;
            A(clip_hold, a) = (flags & FLAG_HOLD) != 0;
            A(clip_time, a) = 0;
            A(clip_length, a) = sw(sw(actor_at(a) + A_CLIPS) + (u16)b * 2);
            if (flags & FLAG_WAIT) wait(t, Y_CLIP, a, nr);
        }
        return;
    }
    case OP_GET:
        set_at(f, at + 2);
        if (!has_item(a) && s.held < ITEMS) {
            s.items[s.held++] = a;
            tell(E_GOT, a);
        }
        return;
    case OP_LOSE:
        set_at(f, at + 2);
        for (u8 i = 0; i < s.held; i++)
            if (s.items[i] == a) {
                for (s.held--; i < s.held; i++) s.items[i] = s.items[i + 1];
                tell(E_LOST, a);
            }
        return;
    case OP_SET:
        code = at + 2;
        s.vars[a] = eval(room);
        set_at(f, code);
        return;
    case OP_IF: {
        code = at + 5;
        bool yes = eval(room) != 0;
        set_at(f, code);
        push(t, F_BLOCK, 0, sw(at + (yes ? 1 : 3)));
        return;
    }
    case OP_WHILE:
        code = at + 3;
        if (eval(room)) push(t, F_BLOCK, 0, sw(at + 1));
        else set_at(f, code);
        return;
    case OP_TURNS:
    case OP_ANY: {
        u8 past = s.memories[a], which;
        set_at(f, at + 3 + (u16)b * 2);
        if (op == OP_TURNS) {
            which = past < b - 1 ? past : b - 1;
        } else {
            /* `past` is the last one and 1. That one is left out. */
            bool last = past && past <= b && b > 1;
            which = dice(b - last);
            if (last && which >= past - 1) which++;
        }
        s.memories[a] = which + 1;
        push(t, F_BLOCK, 0, sw(at + 3 + (u16)which * 2));
        return;
    }
    case OP_PUT:
        set_at(f, at + 8);
        push(t, F_PUT, 0, at + 1);
        return;
    case OP_REMOVE:
        set_at(f, at + 2);
        A(room_, a) = NO;
        A(walk, a) = 0;
        A(clip, a) = 0;
        return;
    case OP_HERO:
        set_at(f, at + 2);
        push(t, F_LEAD, 0, a);
        return;
    case OP_STATE:
        set_at(f, at + 3);
        s.states[a] = b;
        return;
    case OP_SHOW:
    case OP_HIDE:
        set_at(f, at + 2);
        s.hidden[a] = op == OP_HIDE;
        return;
    case OP_WAIT: {
        /* Even `wait 0` lets a little time pass, so that a loop with it is no endless one. */
        u16 ticks = sw(at + 1);
        set_at(f, at + 3);
        wait(t, Y_TIME, 0, ticks ? ticks : 1);
        return;
    }
    case OP_CUTSCENE:
        if (!holds(t) && barred(t)) {
            wait(t, Y_TURN, 0, 0);
            return;
        }
        set_at(f, at + 3);
        kill_action(t);
        push(t, F_BLOCK, CUT, sw(at + 1));
        return;
    case OP_START:
        set_at(f, at + 2);
        for (u8 i = 0; i < THREADS; i++)
            if (T(id, i) && T(name, i) == a) return;
        spawn(K_SIDE, a, F_BLOCK, sw(t_scripts + (u16)a * 2));
        return;
    case OP_STOP:
        set_at(f, at + 2);
        kill_where(t, T_NAME, a);
        if (T(name, t) == a) kill(t);
        return;
    case OP_CALL:
        set_at(f, at + 2);
        push(t, F_BLOCK, ROOT, sw(t_scripts + (u16)a * 2));
        return;
    case OP_TALK:
        if (!holds(t) && barred(t)) {
            wait(t, Y_TURN, 0, 0);
            return;
        }
        set_at(f, at + 2);
        end_talk(t);
        kill_action(t);
        push(t, F_TALK, 0, a);
        return;
    case OP_END_TALK:
        set_at(f, at + 1);
        end_talk(t);
        return;
    case OP_SOUND:
        set_at(f, at + 2);
        if (!skip_id) tell(E_SOUND, a);
        return;
    case OP_MUSIC:
        set_at(f, at + 2);
        if (s.music != a) {
            s.music = a;
            tell(E_MUSIC, a);
        }
        return;
    case OP_LOOK:
        set_at(f, at + 5);
        s.look = sw(at + 1) != 0x8000;
        if (s.look) s.look_at = dots_at(at + 1);
        s.look_by = T(id, t);
        return;
    case OP_FADE: {
        u16 ticks = sw(at + 2);
        set_at(f, at + 4);
        s.fade_goal = a ? DARK : 0;
        s.fade_by = T(id, t);
        if (!ticks) {
            s.fade = s.fade_goal;
        } else {
            /* Out of black, also when nothing made it black before. */
            if (!a && !s.fade) s.fade = DARK;
            s.fade_rate = div32(DARK + (u32)ticks - 1, ticks);
        }
        wait(t, Y_FADE, 0, 0);
        return;
    }
    case OP_RETURN: {
        u8 i = T(deep, t);
        while (i) {
            i--;
            if (s.flags[frame(t, i)] & ROOT && s.what[frame(t, i)] == F_BLOCK) break;
        }
        shrink(t, i);
        return;
    }
    case OP_END:
        shrink(t, 0);
        for (u8 i = 0; i < THREADS; i++) T(id, i) = 0;
        s.speaking = 0;
        for (u8 i = 0; i < ACTORS; i++) A(walk, i) = 0;
        s.fade_goal = s.fade;
        s.ended = true;
        skip_id = 0;
        tell(E_ENDED, 0);
    }
}

static void step(u8 t) {
    u8 top = T(deep, t) - 1;
    Frame f;
    u8 nr = frame(t, top);
    f.what = s.what[nr];
    f.flags = s.flags[nr];
    f.at = at_of(nr);
    switch (f.what) {
    case F_BLOCK:
        if (f.at) statement(t, top, f.at);
        else shrink(t, top);
        return;
    case F_TALK: {
        u8 talk = (u8)f.at, n = 0, first = story[talk_at(talk) + 2], count = story[talk_at(talk) + 3];
        if (!(f.flags & DONE)) {
            s.flags[nr] |= DONE;
            push(t, F_BLOCK, ROOT, sw(talk_at(talk)));
            return;
        }
        u16 o = choice_at(talk, 0);
        for (u8 i = 0; i < count && i < CHOICES; i++, o += 8) {
            u8 one = first + i;
            if (story[o + 6] & ONCE && s.used[one >> 3] >> (one & 7) & 1) continue;
            code = sw(o + 2);
            if (!code || eval(T(kind, t) == K_ROOM)) s.choice[n++] = i;
        }
        if (n) {
            s.choices = n;
            wait(t, Y_CHOICE, 0, 0);
        } else {
            shrink(t, top);
        }
        return;
    }
    case F_ACT: {
        u16 target = s.act.target, with = s.act.with;
        /* It may have gone away while the hero was on the way. */
        u8 there = GIVEN_UP;
        if (rules_find(target) && (with == NONE || rules_find(with))) there = target >> 8 == ITEM ? THERE : approach(t, target);
        if (there == ON_THE_WAY) return;
        shrink(t, top);
        if (there == THERE) answer(t, s.act.verb, target, with);
        return;
    }
    default: moves(t, top, f);
    }
}

/* ---------- what the player does (input.rs) ---------- */

static bool used_now(bool used) {
    if (used) run();
    return used;
}
/* What the player ordered before is over. */
static void drop_action(void) {
    kill_where(NO, T_KIND, K_PLAYER);
    A(walk, s.hero) = 0;
}
CLICK bool rules_go(i16 x, i16 y) {
    if (s.ended || rules_locked()) return false;
    drop_action();
    walks(s.hero, dots(x, y), NO, false, 0);
    return used_now(A(room_, s.hero) != NO);
}
CLICK bool rules_act(u8 verb, u16 target, u16 with) {
    if (s.ended || rules_locked()) return false;
    if (with != NONE && !(with >> 8 == ITEM && rules_find(with)) && target >> 8 == ITEM && rules_find(target)) {
        u16 t = with;
        with = target;
        target = t;
    }
    if (!rules_find(target) || (with != NONE && (with == target || !rules_find(with)))) return false;
    drop_action();
    s.act.verb = verb;
    s.act.target = target;
    s.act.with = with;
    s.act.tries = 0;
    s.act.went = false;
    return used_now(spawn(K_PLAYER, NO, F_ACT, 0) != 0);
}
CLICK bool rules_choose(u8 n) {
    u8 t = choosing();
    if (s.ended || t == NO || n >= s.choices) return false;
    u8 talk = s.at_l[top_of(t)], option = s.choice[n];
    u16 o = choice_at(talk, option);
    u8 flags = story[o + 6];
    if (flags & ONCE) {
        u8 nr = story[talk_at(talk) + 2] + option;
        s.used[nr >> 3] |= 1 << (nr & 7);
    }
    wait(t, Y_NO, 0, 0);
    push(t, F_BLOCK, ROOT, sw(o + 4));
    if (!(flags & SILENT)) say(t, s.hero, sw(o));
    return used_now(true);
}
static bool main_line(const Speech *p) {
    u8 t = thread(p->by);
    return t != NO && (T(kind, t) == K_PLAYER || holds(t));
}
u8 rules_spoken(void) {
    u8 found = NO;
    for (u8 i = 0; i < s.speaking; i++) {
        if (!s.speech[i].heard) continue;
        found = i;
        if (main_line(&s.speech[i])) break;
    }
    return found;
}
CLICK bool rules_next_line(void) {
    /* Rather a line of the action, cutscene or talk than one said by the way. */
    bool any = false, used = false;
    if (s.ended) return false;
    for (u8 i = 0; i < s.speaking; i++) any |= main_line(&s.speech[i]);
    for (u8 i = 0; i < s.speaking; i++) {
        Speech *p = &s.speech[i];
        if (any ? main_line(p) : p->heard) {
            next_part(p);
            used = true;
        }
    }
    hush(P_OVER, 0);
    return used_now(used);
}
/* Where its outermost cutscene lies on the stack, or NO. */
static u8 cut(u8 t) {
    for (u8 i = 0; i < T(deep, t); i++)
        if (s.flags[frame(t, i)] & CUT) return i;
    return NO;
}
CLICK bool rules_skip(void) {
    /* The rest runs as always, only fast and unheard, so it ends just as when watched. The oldest script goes first. */
    u16 gone = 0;
    if (s.ended) return false;
    skip_id = 0;
    for (u8 t = 0; t < THREADS; t++) {
        if (T(id, t) && cut(t) != NO && (!skip_id || T(id, t) < skip_id)) {
            skip_id = T(id, t);
            skip_at = cut(t);
        }
    }
    if (!skip_id) return false;
    while (skip_id && choosing() == NO && gone < 45000) {
        u8 ticks = calm();
        pass(ticks);
        gone += ticks;
    }
    if (skip_id && choosing() == NO) wrong(ENDLESS);
    skip_id = 0;
    return used_now(true);
}

/* ---------- what there is to see (lib.rs) ---------- */

/* How large the box of an actor is, when it covers a dot of the room shown; 0: it does not. */
static CLICK u16 covers(u8 who, i16 x, i16 y) {
    if (A(room_, who) != s.room || s.room == NO) return 0;
    u16 a = actor_at(who);
    u16 size = (u16)size_at(A(room_, who), A(at, who).y);
    /* In 1/16 dots. */
    u16 w = (u16)(mul16(size, story[a + A_WIDE]) / 16), h = (u16)(mul16(size, story[a + A_TALL]) / 16);
    Spot p = dots(x, y);
    i16 dy = A(at, who).y - p.y;
    if (size_of(p.x - A(at, who).x) > w / 2 || dy < 0 || (u16)dy > h) return 0;
    u16 area = (w >> 4) * (h >> 4);
    return area ? area : 1;
}
CLICK u16 rules_hit(i16 x, i16 y) {
    u16 found = NONE;
    if (s.room == NO) return found;
    u16 r = room_at(s.room);
    u32 size = 0xffffffff;
    i16 foot = -32768;
    u8 nr = story[r + R_FIRST];
    u16 o = object_at(nr);
    for (u8 n = story[r + R_COUNT]; n; n--, nr++, o += 26) {
        i16 left = (i16)sw(o + O_X), top = (i16)sw(o + O_Y);
        if (far_set[nr >> 3 & 7] >> (nr & 7) & 1) left += far_by;
        if (s.hidden[nr] || x < left || y < top) continue;
        i16 w = (i16)sw(o + O_W), h = (i16)sw(o + O_H);
        if (x >= left + w || y >= top + h) continue;
        u32 large = mul16(w, h);
        if (large < size) {
            found = nr;
            size = large;
            foot = (top + h) * 16;
        }
    }
    for (nr = 0; nr < story[3]; nr++) {
        i16 at = A(at, nr).y;
        if (nr != s.hero && at >= foot && covers(nr, x, y)) {
            found = (u16)ACTOR << 8 | nr;
            foot = at;
        }
    }
    return found;
}
CLICK bool rules_hit_hero(i16 x, i16 y, u16 thing) {
    u16 size = covers(s.hero, x, y);
    if (!size) return false;
    if (thing >> 8 > ACTOR) return true;
    if (thing >> 8 != OBJECT) return false;
    u16 o = object_at((u8)thing);
    return mul16(sw(o + O_W), sw(o + O_H)) >= size;
}
CLICK u8 rules_likely(u16 thing) {
    u8 own;
    if (thing >> 8 > ACTOR) return NO;
    u16 answers = answers_of(thing, &own);
    if (thing >> 8 == OBJECT && story[object_at((u8)thing) + O_FLAGS] & EXIT && !has_plain(answers, own)) return NO;
    if (thing >> 8 == ITEM) own = rules_joining();
    return own == NO ? LOOK : own;
}
bool rules_skippable(void) {
    if (choosing() != NO) return false;
    for (u8 i = 0; i < THREADS; i++)
        if (T(id, i) && cut(i) != NO) return true;
    return false;
}
bool rules_busy(void) {
    if (s.ended || choosing() != NO) return false;
    for (u8 i = 0; i < THREADS; i++)
        if (T(id, i) && (T(kind, i) == K_PLAYER || holds(i))) return true;
    return A(walk, s.hero) != 0;
}

/* ---------- beginning ---------- */

CLICK void rules_open(void) {
    t_verbs = sw(16);
    t_vars = sw(18);
    t_actors = sw(20);
    t_items = sw(22);
    t_rooms = sw(24);
    t_objects = sw(26);
    t_talks = sw(28);
    t_scripts = sw(30);
    first_event = waiting = fault = 0;
    skip_id = 0;
    map.room = NO;
    for (u8 i = 0; i < ACTORS; i++) pace[i].room = NO;
    stirred = true;
}
CLICK void rules_begin(uint64_t seed) {
    rules_open();
    memset(&s, 0, sizeof s);
    s.hero = story[0];
    s.room = s.fresh = s.music = NO;
    s.next = 1;
    s.random = seed;
    s.act.verb = NO;
    s.act.target = s.act.with = NONE;
    for (u8 i = 0; i < ACTORS; i++) A(room_, i) = NO;
    for (u8 i = 0; i < THREADS; i++) T(name, i) = NO;
    for (u8 i = 0; i < story[2]; i++) s.vars[i] = (i32)((u32)sw(t_vars + (u16)i * 4) << 16 | sw(t_vars + (u16)i * 4 + 2));
    u16 o = t_objects;
    for (u8 i = 0; i < story[6]; i++, o += 26) {
        s.states[i] = story[o + O_STATE];
        s.hidden[i] = story[o + O_FLAGS] & HIDDEN;
    }
    spawn(K_START, NO, F_BLOCK, sw(12));
    run();
}
CLICK void rules_go_on(void) {
    rules_open();
    if (s.room != NO) tell(E_ENTERED, s.room);
    if (s.music != NO) tell(E_MUSIC, s.music);
}
