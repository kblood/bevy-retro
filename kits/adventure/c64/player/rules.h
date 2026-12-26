/* The rules of the game on the C64: the packed story of `crates/adv-pack` run as `crates/adv-rules` runs it, function for function. That one is
   right wherever the two differ; `c64/check` plays both and compares everything that is saved after every tick.
   One game, in one place: no allocation, no recursion that a story could make deep. */
#ifndef RULES_H
#define RULES_H
#include <stdbool.h>
#include <stdint.h>
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef int8_t i8;
typedef int16_t i16;
typedef int32_t i32;

enum { NO = 255, NONE = 0xffff };
enum { ACTORS = 8, VARS = 64, MEMORIES = 128, OPTIONS = 256, CHOICES = 16, THREADS = 8, FRAMES = 24, ITEMS = 32, OBJECTS = 64 };
enum { STAND, WALK, TALK };
enum { FRONT, BACK, LEFT, RIGHT };
/* Kinds of things: the high half of their number. */
enum { OBJECT, ITEM, ACTOR };
enum { LOOK, USE };
/* All black. */
#define DARK 16384u

typedef struct { i16 x, y; } Spot;
typedef struct { u8 what, flags; u16 at; } Frame;
/* The way that is still to go. `has`: which of the three places there are. */
enum { W_FIRST = 1, W_END = 2, W_THEN = 4 };
typedef struct { u8 has, corner, last; Spot first, end, then; } Way;
typedef struct { u16 id, by; u8 who; bool heard; u8 part; u16 text, left; } Speech;

typedef struct {
    u8 hero, room, fresh;
    bool ended;
    /* The actors: a list for each of their properties, as a 6502 can reach only 256 bytes from one place. */
    u8 room_[ACTORS], facing[ACTORS];
    Spot at[ACTORS];
    u8 shown[ACTORS];
    u16 shown_time[ACTORS];
    u32 stride[ACTORS];
    /* Their walks; 0: there is none. */
    u16 walk[ACTORS], walk_by[ACTORS];
    u8 arrive[ACTORS];
    Way way[ACTORS];
    Spot from[ACTORS], along[ACTORS];
    u16 far[ACTORS], pace[ACTORS];
    u32 gone[ACTORS];
    /* Their clips, likewise. */
    u16 clip[ACTORS], clip_by[ACTORS];
    u8 clip_name[ACTORS];
    bool clip_hold[ACTORS];
    u16 clip_time[ACTORS], clip_length[ACTORS];
    u8 states[OBJECTS];
    bool hidden[OBJECTS];
    u8 items[ITEMS], held;
    i32 vars[VARS];
    u8 memories[MEMORIES], used[OPTIONS / 8];
    u32 visited;
    /* The scripts that run; id 0: this place is free. Then the frames on their stacks, FRAMES for each. */
    u16 id[THREADS], wait[THREADS];
    u8 kind[THREADS], name[THREADS], deep[THREADS], why[THREADS], who[THREADS];
    u8 what[THREADS * FRAMES], flags[THREADS * FRAMES], at_l[THREADS * FRAMES], at_h[THREADS * FRAMES];
    struct { u8 verb; u16 target, with; u8 tries; bool went; Spot end, then; } act;
    u8 choice[CHOICES], choices;
    Speech speech[ACTORS];
    u8 speaking;
    u16 next;
    uint64_t random;
    bool look;
    Spot look_at;
    u16 look_by, fade, fade_goal, fade_rate, fade_by;
    u8 music;
} State;
extern State s;
/* A property of an actor, and of a script. The compiler has to see that the number is small. */
#define A(p, nr) s.p[(nr) & (ACTORS - 1)]
#define T(p, nr) s.p[(nr) & (THREADS - 1)]

/* The packed story, and how long a part of a text is shown (0: it has no such part). The player and the tests each have their own. */
#ifdef STORY_AT
#define story ((const u8 *)STORY_AT)
#else
extern const u8 *story;
#endif
u16 part_ticks(u16 text, u8 part);
/* The player has the search for ways in another bank of the cartridge than what a click starts: brings it in sight, tells what was there. */
#ifdef STORY_AT
u8 see_ways(void);
void see_again(u8 bank);
#else
#define see_ways() 0
#define see_again(bank) ((void)(bank))
#endif

enum { E_NONE, E_ENTERED, E_SOUND, E_MUSIC, E_GOT, E_LOST, E_ENDED };
typedef struct { u8 kind, nr; } Event;
Event rules_event(void);
u8 rules_fault(void);

/* Finds the tables of the story. Before all others, also before a saved game goes on. */
void rules_open(void);
void rules_begin(uint64_t seed);
/* After `s` was read from a saved game. */
void rules_go_on(void);
/* Lets up to `n` ticks go by at once, as many as there are before something happens; gives how many it were. `at` of who walks may be
   behind afterwards: `rules_settle` reckons it. */
u8 rules_ticks(u8 n);
void rules_settle(void);
/* How far somebody goes in a tick; the way `along` is `far` << 8 long. As it was in the last one. */
u16 rules_step(u8 who);
/* Things that are not seen where they are: a bit for each object, and by how many dots of the PC they are more to the right. */
extern u8 far_set[8], far_by;

enum { I_GO, I_ACT, I_CHOOSE, I_NEXT, I_SKIP };
bool rules_go(i16 x, i16 y);
bool rules_act(u8 verb, u16 target, u16 with);
bool rules_choose(u8 n);
bool rules_next_line(void);
bool rules_skip(void);

u16 rules_hit(i16 x, i16 y);
bool rules_hit_hero(i16 x, i16 y, u16 thing);
/* NO: go there. */
u8 rules_likely(u16 thing);
u8 rules_joining(void);
bool rules_skippable(void);
bool rules_busy(void);
bool rules_locked(void);
/* Which of `s.speech` has the only place for words on the screen, or NO. */
u8 rules_spoken(void);
/* The talk that waits for a choice, or NO. */
u8 rules_choosing(void);
u16 rules_choice_text(u8 n);
bool rules_find(u16 thing);

/* Reading the story. */
u16 sw(u16 at);
extern u16 t_verbs, t_vars, t_actors, t_items, t_rooms, t_objects, t_talks, t_scripts;
u16 object_at(u8 nr);
u16 room_at(u8 nr);
u16 actor_at(u8 nr);
/* Places in the rows of these tables, as in crates/adv-parts/src/story.rs. */
enum { R_WIDTH = 2, R_ENTER = 4, R_LEAVE = 6, R_FLOOR = 8, R_SIZES = 10, R_FIRST = 12, R_COUNT = 13 };
enum { O_X = 2, O_Y = 4, O_W = 6, O_H = 8, O_STAND = 10, O_FACING = 14, O_STATE = 15, O_FLAGS = 16, O_VERB = 17, O_ANSWERS = 18, O_TO = 20, O_TO_FACING = 21, O_AT = 22 };
enum { A_SPEED = 2, A_COLOUR = 4, A_VERB = 8, A_WIDE = 9, A_TALL = 10, A_ANSWERS = 12, A_CLIPS = 14 };
#endif
