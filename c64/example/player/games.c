#include "example.h"
struct Keep keep_;
static const u8 stamp[4] = {'d', 'e', 'm', 'o'};
#define GAME keep_
#define GAME_VERSION 1
#define GAME_STAMP stamp
#include "flash/games.c"
bool keep_load(void) { return have() && load(); }
bool keep_save(void) { return save(); }
