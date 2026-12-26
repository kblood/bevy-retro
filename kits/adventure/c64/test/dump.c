/* Writes everything that a game remembers in the bytes of the Amiga's saved game (crates/adv-rules/src/state.rs, `State::all`), so that the
   two can be compared after every tick. Not part of the player. */
#include "rules.h"

static u8 *out;
static void b(u8 v) { *out++ = v; }
static void w(u16 v) { b((u8)(v >> 8)); b((u8)v); }
static void l(u32 v) { w((u16)(v >> 16)); w((u16)v); }
static void p(Spot v) { w((u16)v.x); w((u16)v.y); }
static void maybe(bool some, Spot v) {
    b(some);
    if (some) p(v);
}

u16 rules_dump(u8 *to) {
    out = to;
    b(s.hero); b(s.room); b(s.fresh); b(s.ended);
    for (u8 i = 0; i < story[3]; i++) {
        b(A(room_, i)); b(A(facing, i)); p(A(at, i)); b(A(shown, i)); w(A(shown_time, i)); l(A(stride, i));
        b(A(walk, i) != 0);
        if (A(walk, i)) {
            Way *k = &A(way, i);
            l(A(walk, i)); l(A(walk_by, i)); b(A(arrive, i)); b(k->corner); b(k->last);
            maybe(k->has & W_FIRST, k->first);
            maybe(k->has & W_END, k->end);
            maybe(k->has & W_THEN, k->then);
            p(A(from, i)); p(A(along, i)); w(A(far, i)); l(A(gone, i)); w(A(pace, i));
        }
        b(A(clip, i) != 0);
        if (A(clip, i)) { l(A(clip, i)); l(A(clip_by, i)); b(A(clip_name, i)); b(A(clip_hold, i)); w(A(clip_time, i)); w(A(clip_length, i)); }
    }
    for (u8 i = 0; i < story[6]; i++) { b(s.states[i]); b(s.hidden[i]); }
    b(s.held);
    for (u8 i = 0; i < s.held; i++) b(s.items[i]);
    for (u8 i = 0; i < story[2]; i++) l((u32)s.vars[i]);
    for (u8 i = 0; i < story[9]; i++) b(s.memories[i]);
    for (u8 i = 0; i < (story[10] + 7) / 8; i++) b(s.used[i]);
    l(s.visited);
    for (u8 i = 0; i < THREADS; i++) {
        l(T(id, i));
        if (!T(id, i)) continue;
        b(T(kind, i)); b(T(why, i)); b(T(name, i)); b(T(who, i)); l(T(wait, i)); b(T(deep, i));
        for (u8 k = 0, f = i * FRAMES; k < T(deep, i); k++, f++) { b(s.what[f]); b(s.flags[f]); b(s.at_h[f]); b(s.at_l[f]); }
    }
    b(s.act.verb); w(s.act.target); w(s.act.with); b(s.act.tries); b(s.act.went);
    if (s.act.went) { p(s.act.end); p(s.act.then); }
    b(s.choices);
    for (u8 i = 0; i < s.choices; i++) b(s.choice[i]);
    b(s.speaking);
    for (u8 i = 0; i < s.speaking; i++) {
        Speech *e = &s.speech[i];
        l(e->id); l(e->by); b(e->who); b(e->heard); b(e->part); w(e->text); w(e->left);
    }
    l(s.next); l((u32)(s.random >> 32)); l((u32)s.random);
    maybe(s.look, s.look_at);
    l(s.look_by); w(s.fade); w(s.fade_goal); w(s.fade_rate); l(s.fade_by); b(s.music);
    return (u16)(out - to);
}
/* For the test to put a whole game back. */
u16 rules_state_size(void) { return (u16)sizeof s; }
void *rules_state(void) { return &s; }
