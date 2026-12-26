#!/usr/bin/env python3
"""Plays a DOS game folder as a person does: DOSBox on a virtual screen, the mouse and the keys from outside (xdotool).

    live.py <game folder> <out folder>     DOSBOX: the program, if it is not `dosbox`

The folder is copied without its orders, so the game waits for a player. Checked: time goes on by itself, the pointer is on the screen and
follows the mouse, a verb lights up, F5 saves and F9 loads, the sound card is found and played, and Esc leaves the game. Needs Xvfb,
xdotool and ImageMagick. The pictures are left in the out folder."""
import os, random, shutil, subprocess, sys, time

game, out = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
folder = os.path.join(out, "game")
os.makedirs(out, exist_ok=True)
shutil.copytree(game, folder, dirs_exist_ok=True)
for name in ["ORDERS.TXT", "GAME.SAV", "RESULT.TXT", "STAGE.TXT", "SAVE.BIN", "SCENE.BIN"]:
    if os.path.exists(os.path.join(folder, name)):
        os.remove(os.path.join(folder, name))
conf = os.path.join(out, "live.conf")
with open(conf, "w") as f:
    # 486_slow and DOSBox's own scaling: 640 x 480, two dots for each. DOSBox-X tells the mouse to DOS only when it is asked to.
    f.write("[sdl]\nautolock=false\n")
    if "dosbox-x" in os.environ.get("DOSBOX", ""):
        f.write("mouse_emulation=always\n[dosbox]\nquit warning=false\n")
    f.write("[render]\naspect=false\nscaler=normal2x\n[cpu]\ncore=normal\ncputype=486_slow\ncycles=60000\n[sblaster]\nsbtype=sb16\n")
    f.write(f'[dos]\nxms=true\nems=true\numb=true\n[autoexec]\n@echo off\nmount c "{folder}"\nc:\ncall RUN.BAT\nexit\n')

display = f":{random.randrange(100, 400)}"
env = dict(os.environ, DISPLAY=display, SDL_AUDIODRIVER="dummy")
screen = subprocess.Popen(["Xvfb", display, "-screen", "0", "1024x768x24", "-nolisten", "tcp"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
time.sleep(1.5)
log = open(os.path.join(out, "dosbox.log"), "w")
menu = ["-nomenu"] if "dosbox-x" in os.environ.get("DOSBOX", "") else []
box = subprocess.Popen([os.environ.get("DOSBOX", "dosbox"), "-conf", conf, *menu], env=env, stdout=log, stderr=log)


def x(*words):
    return subprocess.run(["xdotool", *map(str, words)], env=env, capture_output=True, text=True, timeout=40).stdout


def text(name):
    try:
        with open(os.path.join(folder, name), errors="replace") as f:
            return f.read()
    except OSError:
        return ""


def shot(name):
    """The game's 320 x 240 dots, three bytes each."""
    raw = subprocess.run(["import", "-window", "root", "-crop", f"{wide}x{high}+{left}+{top}", "+repage", "-depth", "8", "rgb:-"],
                         env=env, capture_output=True, timeout=20).stdout
    subprocess.run(["convert", "-size", f"{wide}x{high}", "-depth", "8", "rgb:-", os.path.join(out, name + ".png")], input=raw, timeout=20)
    dots = []
    for y in range(240):
        row = (y * high + high // 2) // 240 * wide
        dots.append([raw[3 * (row + (i * wide + wide // 2) // 320):][:3] for i in range(320)])
    return dots


def to(px, py):
    # In small steps, as a hand does it: DOSBox-X does not hear the first ones after a key.
    for dx in (9, 6, 3, 0):
        x("mousemove", left + ((px + dx) * wide + wide // 2) // 320, top + (py * high + high // 2) // 240)
        time.sleep(0.1)
    time.sleep(0.4)


def key(code):
    # By number: by name, xdotool holds Alt down with the F keys on some key maps.
    x("windowfocus", window)
    x("key", code)
    time.sleep(0.6)


# One digit would be the key with that digit.
SPACE, ESC, F5, F9 = 65, "Escape", 71, 75
bad = []


def check(good, what):
    print(("ok    " if good else "WRONG ") + what, flush=True)
    if not good:
        bad.append(what)


try:
    window = x("search", "--sync", "--onlyvisible", "--name", "DOSBox").split()[-1]
    for _ in range(60):
        if text("STAGE.TXT").startswith("B"):
            break
        time.sleep(0.5)
    time.sleep(4)
    at = dict(line.split("=") for line in x("getwindowgeometry", "--shell", window).split())
    left, top, wide, high = (int(at[k]) for k in ("X", "Y", "WIDTH", "HEIGHT"))
    print(f"the window: {wide} x {high} at {left},{top}")

    # The lines of an opening scene, until the panel's verbs are there and the pointer with them.
    empty = lambda dots: sum(dots[y][i] == dots[239][159] for y in range(197, 238, 4) for i in range(4, 84, 4))
    for _ in range(40):
        key(SPACE)
        if empty(shot("begin")) < 120:
            break
    to(60, 40)
    one = shot("pointer-1")
    to(200, 40)
    two = shot("pointer-2")
    seen = lambda px: sum(one[y][i] != two[y][i] for y in range(40, 56) for i in range(px, px + 11))
    check(seen(60) >= 40 and seen(200) >= 40, "the pointer follows the mouse")
    blinks = sum(sum(two[y][i] != again[y][i] for y in range(40, 56) for i in range(200, 211)) > 40 for again in [shot(f"still-{n}") for n in range(6)])
    check(blinks == 0, "it does not blink")

    to(20, 208)
    x("click", 1)
    time.sleep(0.4)
    to(200, 40)
    verb = shot("verb")
    check(sum(verb[208][i] != two[208][i] for i in range(4, 84)) > 60, "a click on a verb lights it")
    key(ESC)
    key(F5)
    time.sleep(1)
    check(os.path.exists(os.path.join(folder, "GAME.SAV")), "F5 writes GAME.SAV")
    key(F9)
    time.sleep(2)
    shot("loaded")
    for _ in range(3):  # a verb that is still chosen, the question, the answer
        if text("STAGE.TXT").startswith("D"):
            break
        key(ESC)
    for _ in range(40):
        if text("STAGE.TXT").startswith("D"):
            break
        time.sleep(0.5)
finally:
    if box.poll() is None:
        box.terminate()
    screen.terminate()

result = text("RESULT.TXT")
print(" ".join(result.split()))
told = {}
for line in result.splitlines():
    name, _, n = line.rpartition(" ")
    if n.isdigit():
        told[name] = int(n)
check(text("STAGE.TXT").startswith("D"), "Esc leaves the game")
for name, wanted in [("status", 0), ("mouse", 1), ("copy bad", 0), ("vga bad", 0), ("saved", 1), ("loaded", 1), ("sound card", 1)]:
    check(told.get(name) == wanted, f"{name} {wanted}")
check(told.get("ticks", 0) > 200, "time goes by itself")
sys.exit(1 if bad else 0)
