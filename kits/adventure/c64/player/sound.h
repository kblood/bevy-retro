/* sound.c, sound.s: three voices of the SID. save.c: games in the flash of the cartridge. */
#ifndef SOUND_H
#define SOUND_H
#include "rules.h"
void sound_begin(void);
void sound_allow(bool on);
/* A sound of the story; true: it is the one for things that are taken. */
bool sound_play(u8 nr);
void sound_got(void);
/* NO: silence. */
void sound_music(u8 nr);

bool have_game(void);
/* 1: `s` is what was saved. 0: there is none, and `s` is as it was. */
u8 load_game(void);
bool save_game(void);
#endif
