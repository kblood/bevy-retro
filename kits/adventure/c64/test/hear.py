"""What the player's sounds are like on both kinds of the sound chip: VICE writes them into a file, nothing is played aloud.

    python hear.py story.crt player.sym names.txt folder/ 6581|8580

names.txt: the sounds, then the tunes, as `c64-pack --names` writes them: `sound bell 3.0`. Writes folder/bell-6581.wav and so on."""

import array
import math
import pathlib
import struct
import sys
import time
import wave

from drive import Vice, come_up, roms

HOME, HEADS = 6, 0x9FA0


def bank(crt, nr):
    at = struct.unpack(">I", crt[16:20])[0]
    out = bytearray(b"\xff" * 0x4000)
    while at < len(crt):
        size, _, of, load, long = struct.unpack(">IHHHH", crt[at + 4 : at + 16])
        if of == nr:
            out[load - 0x8000 : load - 0x8000 + long] = crt[at + 16 : at + 16 + long]
        at += size
    return bytes(out)


def main():
    crt, symbols, names, out, chip = pathlib.Path(sys.argv[1]), *map(pathlib.Path, sys.argv[2:5]), sys.argv[5]
    out.mkdir(exist_ok=True, parents=True)
    folder = pathlib.Path(f"roms-{chip}").absolute()
    folder.mkdir(exist_ok=True)
    roms(folder)
    at = {p[2]: int(p[0], 16) & 0xFFFF for p in (line.split() for line in symbols.read_text().splitlines()) if len(p) == 3}
    home = bank(crt.read_bytes(), HOME)
    table = struct.unpack("<H", home[HEADS + 8 - 0x8000 : HEADS + 10 - 0x8000])[0] - 0x8000
    sounds = home[table + 1] + 1
    file = pathlib.Path(f"all-{chip}.wav").absolute()
    more = ("-sound", "-sounddev", "wav", "-soundarg", str(file), "-sidenginemodel", {"6581": "256", "8580": "257"}[chip])
    vice = Vice(crt.absolute(), folder, 6000 + int(chip) % 500, more)
    ticks = lambda: int.from_bytes(vice.peek(at["ticks"], 2), "little")

    def until(tick):
        while (tick - ticks()) & 0x8000 == 0 and tick != ticks():
            vice.go()
            time.sleep(0.01)

    def start(row, entry):
        vice.poke(at["v_bank"] + row, [0])
        for name, value in ("r_ctrl", 0), ("r_rate", 0), ("v_lo", entry[1]), ("v_hi", entry[2]), ("v_wait", 2), ("v_bank", entry[0]):
            vice.poke(at[name] + row, [value])

    try:
        come_up(vice, at)
        for row in range(5):
            start(row, (0, 0, 0))
        vice.poke(at["sound_loud"], [15])
        now = ticks() + 50
        plan, nr = [], 0
        for i, line in enumerate(names.read_text().split("\n")):
            if not line:
                continue
            kind, name, long = line.split()
            until(now)
            begin = ticks()
            if kind == "sound":
                t = table + 2 + i * 6
                for v in range(2):
                    start(3 + v, home[t + v * 3 : t + v * 3 + 3])
            else:
                t = table + 2 + sounds * 6 + (i - sounds) * 9
                for v in range(3):
                    start(v, home[t + v * 3 : t + v * 3 + 3])
            plan.append((("music-" if kind == "music" else "") + name, begin, float(long)))
            now = begin + int(float(long) * 50.12) + 25
            if kind == "music":
                until(now - 25)
                for v in range(3):
                    start(v, (0, 0, 0))
        until(now + 50)
    finally:
        vice.process.terminate()
        time.sleep(1)
        vice.process.kill()
    with wave.open(str(file)) as w:
        rate, channels = w.getframerate(), w.getnchannels()
        data = array.array("h", w.readframes(w.getnframes()))[::channels]
    if not data:
        # The length in the head is written at the end, which may not have come.
        data = array.array("h", file.read_bytes()[44:])[::channels]
    # When VICE began to write is not known, but how long after each other the sounds came is: laid over what the converter's own model gives
    # (folder/bell-c64.wav, by c64-sound), the loudness of the whole fits in one place only.
    step = rate // 100

    def loudness(samples, step):
        return [math.sqrt(sum(s * s for s in samples[i : i + step : 4]) / (step // 4)) for i in range(0, len(samples) - step, step)]

    loud, model = loudness(data, step), []
    for name, begin, _ in plan:
        with wave.open(str(out / f"{name}-c64.wav")) as w:
            part = loudness(array.array("h", w.readframes(w.getnframes())), w.getframerate() // 100)
        at_ = round((begin - plan[0][1]) / 50.1245 * 100)
        most = max(part)
        model += [(at_ + i, x / most) for i, x in enumerate(part)]
    fit = lambda first: sum(min(loud[first + i], 9000) * (x - 0.25) for i, x in model if first + i < len(loud))
    first = max(range(0, max(1, len(loud) - model[-1][0] + 100)), key=fit)
    print(f"{chip}: {len(data) / rate:.1f} s at {rate}, the first sound after {first / 100:.2f} s, loudest {max(data)}")
    for name, begin, long in plan:
        a = int((first / 100 + (begin - plan[0][1]) / 50.1245) * rate)
        part = data[max(a, 0) : a + int(long * rate)]
        with wave.open(str(out / f"{name}-{chip}.wav"), "wb") as w:
            w.setnchannels(1)
            w.setsampwidth(2)
            w.setframerate(rate)
            w.writeframes(part.tobytes())


main()
