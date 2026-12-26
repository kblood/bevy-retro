# A small cartridge

A room that scrolls with a lamp and a moon, two figures, a pointer, a tune and a sound: every method in [run](../run) once, in as little code as
it takes. To begin a game from, and to test the methods with.

    python c64/example/make.py <folder of llvm-mos> built

writes `built/example/example.crt`, for an EasyFlash, a cartridge that can be one, or an emulator. Mouse (1351) in port 1 or joystick in port 2: a
click sends the first figure somewhere, the right button or a long press switches the lamp.

- `player/parts.S` chooses the methods and says where things lie, `player/link.ld` where the program does.
- `player/main.c` is the main loop; `figures.c`, `room.c` and `games.c` include the parts in C.
- `src/main.rs` runs on the PC: it draws the picture, the figures, the room and the tune by rules of thumb and packs them with the crates in `c64/`.
- `player/check.c` and `test.py` are the tests. `-DPLAIN` leaves out scrolling, pointer, sound and panel.
