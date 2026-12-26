# Mouse and joystick

Two versions with the same care: `pointer.s` for llvm-mos, which also reads the keys and keeps what was pressed in a ring of eight (its head says how,
`pointer.h` is for C, and the interrupts in [sprites](../sprites) call it); and `input.s` for ca65, described here.

`input.s` reads a 1351 mouse in port 1 and a joystick in port 2 (ca65; `input.h` for cc65 C). It keeps a pointer within 320 x 200.

```
ri_init();                 /* once */
/* in the raster interrupt, once a picture: */
jsr _ri_poll
; ... a keyboard scan, if the game has one ...
jsr _ri_select             ; last: chooses port 1 for the next picture's reading
```

What goes wrong without care, and is taken care of here:

- The sound chip measures the mouse on the port that bits 6 and 7 of `$DC00` choose, and needs the choice to stand a while. A keyboard
  scan moves those bits, so port 1 is chosen again after it.
- The mouse's counter runs round in 64 steps, in bits 1 to 6; bit 0 is noise. Bytes subtracted as they are make the pointer jump.
- The counter goes up when the mouse goes up.
- It must be read every picture: more than 31 steps between two readings look like a move the other way.
- The mouse's buttons share port 1 with the keyboard: scan no keys while `ri_buttons` is not 0.

`./build.sh` makes `build/input-demo.prg`, a pointer with its numbers, to try on a machine. `./build.sh test && ./test.py` checks the
routine in VICE with made-up counters (set `VICE_ROMS` if VICE has no ROMs of its own). The way through VICE's emulated 1351 has
been tried by hand; a real mouse on a real machine has not.
