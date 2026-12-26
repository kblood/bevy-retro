/* Saved games: bevy-retro's c64/run/flash/games.c, in the bank with the tables. */
#include "player.h"
#include "sound.h"
#pragma clang section text = ".tables.text"
#define GAME s
/* Changes with every change of `State` that its size does not show. */
#define GAME_VERSION 1
#define GAME_STAMP stamp
#include "flash/games.c"

#pragma clang section text = ""
#define LOW __attribute__((noinline))
LOW bool have_game(void) { SEE(HOME); bool r = have(); SHUT(); return r; }
LOW u8 load_game(void) { SEE(HOME); u8 r = load(); SHUT(); return r; }
LOW bool save_game(void) { SEE(HOME); bool r = save(); SHUT(); return r; }
