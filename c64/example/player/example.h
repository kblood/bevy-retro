/* What the parts of the example have in common. */
#ifndef EXAMPLE_H
#define EXAMPLE_H
#ifdef PLAIN
#define SCROLLS 0
#define SCREEN 0xc800
#else
#define SCROLLS 1
#define SCREEN 0xcc00
#include "input/pointer.h"
#include "scroll/scroll.h"
#endif
#include "sprites/stage.h"
/* Seen by test.py under its own name, whatever the compiler makes of the rest. */
#define SHOWN __attribute__((used))
#define SIZE(a) (sizeof(a) / sizeof(a)[0])
enum { DATA = 3, NO = 255, DOTS = 0xe000, COLOURS = 0xd800, SPRITES = 0xc000, ROWS_ = SCROLLS ? 18 : 25, PARTS = 8, FRAMES = 2 };

/* At the beginning of bank 3, written by src/main.rs. */
typedef struct { u8 bank; u16 at; } Place;
typedef struct {
    Place pattern, picture, list, figure[2][FRAMES], changes[2], tune[3], chime, letter;
    u8 ground[2], room;
    i8 dx[2], dy[2];
} Data;
extern Data data;
/* Colours as they are: with other tables of 256 a picture gets dark. A page below $8000, and where columns.c looks for it. */
#define MAP ((u8 *)0x0400)

/* figures.c: works out the lines for the figures in `nx`; `both`: the changes of colour, two of three bytes for each. */
void find_lines(const u8 *both);
/* room.c */
void room_open(i16 x);
void room_look(void);
extern u8 state[2];
/* games.c */
bool keep_load(void), keep_save(void);
extern struct Keep { u16 n; u8 more[200]; } keep_;
/* check.c */
void check(void), check_ask(void);
#endif
