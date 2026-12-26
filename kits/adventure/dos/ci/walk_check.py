#!/usr/bin/env python3
"""Checks the DOS walk: the orders played in DOSBox against what the walk should do, dot by dot. Standard library only. CI only.

    python dos/ci/walk_check.py RUN_DIR ORDERS.TXT OUT_DIR [--expect-hidden] [--via X,Y]

RUN_DIR holds what dos-pack walk and WALK.COM wrote: ROOM.BIN, PANEL.BIN, SPRITE.BIN, AREA.BIN, FLOOR.BIN, LAYERS.BIN, SHOTS.BIN,
TIMING.BIN, TRACE.BIN and one S###.RAW per SHOT. Checked:

- the trace (the hero's dot after every counted frame) is on the floor, every dot, and never more than 8 dots from the frame before;
- every SHOT's record (hero x, y, facing, pose, frames so far) is the trace's dot at that frame; the pose is a walk pose exactly when
  the hero moved in that frame; the frames so far are the WAITs before the SHOT;
- after a CLICK on the floor, 60 or more frames later the hero stands on that dot (the orders click on the floor and then wait);
- the picture is the room, the panel and the hero's cell at that dot, every dot; a dot of the hero that a layer in front of the hero
  covers shows the room instead (the layer's baseline is below the hero's feet and the layer has the dot);
- the frame count is the sum of the WAITs; the walk runs at about 10 frames a second (TIMING.BIN, 18.2065 ticks a second).

--expect-hidden: at least one picture has a hero dot covered by a layer. --via X,Y: the trace goes through that dot.
Writes OUT_DIR/S###.png for every picture. Exit 0 when all of it is as the walk should be; 1 otherwise.
"""
import os
import struct
import sys
import zlib

from shot import chunk

W, H, ROOM_ROWS = 320, 240, 180
ROOM_W = 480                    # the room of the walk, as the camera goes over it; floor, corners and layers are in its dots
PANEL_ROWS = H - ROOM_ROWS
PLANE = 80 * H
MASK = ROOM_W * ROOM_ROWS // 8
CELL_W, CELL_H, FOOT_X, FOOT_Y = 64, 96, 32, 84
CELL_BYTES = CELL_W * CELL_H
POSES = 9
KEY = 255
SCROLL = 8
MAX_FRAMES = 1024
ARRIVE_FRAMES = 60
TICKS_PER_SECOND = 18.2065
TARGET_FPS = 10.0
MIN_FPS = 9.0
ROOM_SIZE = 768 + ROOM_W * ROOM_ROWS
SHOT_RECORD = 14                # shot, hero x, hero y, facing, pose, frames so far, camera x: seven words
AREA_BYTES = 14                 # x0 y0 x1 y1 x y width: seven words


def on_floor(floor, x, y):
    if not (0 <= x < ROOM_W and 0 <= y < ROOM_ROWS):
        return False
    i = y * ROOM_W + x
    return bool(floor[i >> 3] & (0x80 >> (i & 7)))


def covered(layers, x, y, hy):
    """Whether a layer in front of the hero (its baseline below the hero's feet at hy) has the dot (x, y) of the room."""
    i = y * ROOM_W + x
    return any(hy < base and mask[i >> 3] & (0x80 >> (i & 7)) for base, mask in layers)


def unplanar(raw):
    """ROOM.BIN as the packer writes it (the palette, then the four planes) back to the palette and the room's dots, row by row."""
    palette, planes = raw[:768], raw[768:]
    chunky = bytearray(ROOM_W * ROOM_ROWS)
    per_plane = ROOM_W * ROOM_ROWS // 4
    for q in range(4):
        plane = planes[q * per_plane: (q + 1) * per_plane]
        for y in range(ROOM_ROWS):
            for b in range(ROOM_W // 4):
                chunky[y * ROOM_W + 4 * b + q] = plane[y * (ROOM_W // 4) + b]
    return bytes(palette) + bytes(chunky)


def camera(hx, width):
    """The camera's left edge, as walk.asm keeps it: the hero less half the screen, within the room, a multiple of 4."""
    cam = min(max(0, hx - 160), max(0, width - W))
    return cam & ~3


def read_floor(raw):
    """FLOOR.BIN: the mask, the number of corners (a word), each corner (x, y words), and the see table (a byte a pair)."""
    if len(raw) < MASK + 2:
        return None, "FLOOR.BIN is too short"
    n = struct.unpack_from("<H", raw, MASK)[0]
    if n > 24 or len(raw) != MASK + 2 + 4 * n + n * n:
        return None, f"FLOOR.BIN has {len(raw)} bytes for {n} corners"
    corners = [struct.unpack_from("<HH", raw, MASK + 2 + 4 * i) for i in range(n)]
    see = raw[MASK + 2 + 4 * n:]
    return (raw[:MASK], corners, see, n), None


def read_layers(raw):
    """LAYERS.BIN: the number of layers (a word), then each: its baseline (a word) and its mask."""
    if len(raw) < 2:
        return None, "LAYERS.BIN is too short"
    n = struct.unpack_from("<H", raw, 0)[0]
    if len(raw) != 2 + n * (2 + MASK):
        return None, f"LAYERS.BIN has {len(raw)} bytes for {n} layers"
    layers = []
    for i in range(n):
        at = 2 + i * (2 + MASK)
        base = struct.unpack_from("<H", raw, at)[0]
        layers.append((base, raw[at + 2: at + 2 + MASK]))
    return layers, None


def read_orders(path):
    """The lines walk.asm reads: SHOT, WAIT n, CLICK x y, KEY L|R|E. A '#' line is a note; KEY E ends the orders."""
    orders = []
    for line in open(path, encoding="ascii", errors="replace").read().splitlines():
        words = line.split()
        if not words or words[0].startswith("#"):
            continue
        cmd = words[0].upper()
        if cmd == "SHOT":
            orders.append(("SHOT", ()))
        elif cmd == "WAIT":
            orders.append(("WAIT", (int(words[1]),)))
        elif cmd == "CLICK":
            orders.append(("CLICK", (int(words[1]), int(words[2]))))
        elif cmd == "KEY":
            if words[1].upper() == "E":
                break
            orders.append(("KEY", (words[1].upper(),)))
    return orders


def compose(room, panel, cells, layers, hx, hy, facing, pose, cam):
    """The picture the walk should show: the room's 320 dots from the camera's left edge, rows 0 to 179, the hero's cell over them
    where no layer covers it, the panel below. `room` is the room's palette and dots (`unplanar`). Returns the palette indices and
    the number of hero dots on the screen that a layer covered."""
    want = bytearray()
    for y in range(ROOM_ROWS):
        want += room[768 + y * ROOM_W + cam: 768 + y * ROOM_W + cam + W]
    want += panel
    hidden = 0
    cell = (facing * POSES + pose) * CELL_BYTES
    for cy in range(CELL_H):
        y = hy - FOOT_Y + cy
        for cx in range(CELL_W):
            value = cells[cell + cy * CELL_W + cx]
            x = hx - FOOT_X + cx
            if value != KEY and 0 <= x < ROOM_W and 0 <= y < ROOM_ROWS and cam <= x < cam + W:
                if covered(layers, x, y, hy):
                    hidden += 1
                    continue
                want[y * W + (x - cam)] = value
    return want, hidden


def check_picture(raw_path, png_path, room, want):
    data = open(raw_path, "rb").read()
    if len(data) != 768 + 4 * PLANE:
        return f"size {len(data)} bytes"
    pal = data[:768]
    planes = [data[768 + p * PLANE: 768 + (p + 1) * PLANE] for p in range(4)]
    bad_dac = sum(1 for i in range(256) if tuple(pal[3 * i: 3 * i + 3]) != tuple(room[3 * i: 3 * i + 3]))
    bad = []
    scan = bytearray()
    for y in range(H):
        scan.append(0)
        for x in range(W):
            value = planes[x & 3][y * 80 + (x >> 2)]
            if value != want[y * W + x]:
                bad.append((x, y, value, want[y * W + x]))
            r, g, b = pal[3 * value], pal[3 * value + 1], pal[3 * value + 2]
            scan += bytes((r * 255 // 63, g * 255 // 63, b * 255 // 63))
    header = struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0)
    png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header) + chunk(b"IDAT", zlib.compress(bytes(scan), 9)) + chunk(b"IEND", b"")
    open(png_path, "wb").write(png)
    if bad_dac:
        return f"palette entries wrong: {bad_dac}"
    if bad:
        first = ", ".join(f"({x},{y}) got {v} want {w}" for x, y, v, w in bad[:5])
        return f"pixels wrong: {len(bad)} of {W * H}; first {first}"
    return None


def main(argv):
    run, orders_path, out = argv[1], argv[2], argv[3]
    flags = argv[4:]
    expect_hidden = "--expect-hidden" in flags
    via = None
    if "--via" in flags:
        via = tuple(int(v) for v in flags[flags.index("--via") + 1].split(","))
    os.makedirs(out, exist_ok=True)
    failures = []

    def read(name):
        return open(os.path.join(run, name), "rb").read()

    room = read("ROOM.BIN")
    panel = read("PANEL.BIN")
    cells = read("SPRITE.BIN")
    area_raw = read("AREA.BIN")
    if len(room) != ROOM_SIZE or len(panel) != W * PANEL_ROWS:
        failures.append("ROOM.BIN or PANEL.BIN has the wrong size")
    else:
        room = unplanar(room)
    if len(cells) != 2 * POSES * CELL_BYTES:
        failures.append(f"SPRITE.BIN has {len(cells)} bytes, want {2 * POSES * CELL_BYTES}")
    if len(area_raw) != AREA_BYTES:
        failures.append(f"AREA.BIN has {len(area_raw)} bytes, want {AREA_BYTES}")
    floor_info, problem = read_floor(read("FLOOR.BIN"))
    if problem:
        failures.append(problem)
    layers, problem = read_layers(read("LAYERS.BIN"))
    if problem:
        failures.append(problem)
    if failures:
        print("\n".join(failures))
        return 1
    floor, corners, see, n_corners = floor_info
    x0, y0, x1, y1, hx0, hy0, width = struct.unpack("<7H", area_raw)
    if not (W <= width <= ROOM_W and width % 4 == 0):
        failures.append(f"the room is {width} dots wide: {W} to {ROOM_W}, a multiple of 4")
    print(f"floor: {sum(bin(b).count('1') for b in floor)} dots; {n_corners} corners; layers in front: {len(layers)}; room {width} wide")
    if not on_floor(floor, hx0, hy0):
        failures.append(f"the hero starts at ({hx0},{hy0}), off the floor")

    orders = read_orders(orders_path)
    frames_want = sum(args[0] for kind, args in orders if kind == "WAIT")
    shots_want = sum(1 for kind, _ in orders if kind == "SHOT")

    timing_raw = read("TIMING.BIN")
    if len(timing_raw) != 8:
        print(f"TIMING.BIN has {len(timing_raw)} bytes, want 8")
        return 1
    frames, ticks, mouse, shots_made = struct.unpack("<4H", timing_raw)
    print(f"mouse driver answered: {'yes' if mouse else 'no'}")

    # the trace: the hero's dot after each counted frame; position 0 is the start
    trace_raw = read("TRACE.BIN")
    counted = min(frames, MAX_FRAMES)
    if len(trace_raw) != 4 * counted:
        failures.append(f"TRACE.BIN has {len(trace_raw)} bytes for {frames} frames, want {4 * counted}")
    path = [(hx0, hy0)] + [struct.unpack_from("<HH", trace_raw, 4 * i) for i in range(len(trace_raw) // 4)]
    for f, (x, y) in enumerate(path):
        if not on_floor(floor, x, y):
            failures.append(f"frame {f}: the hero at ({x},{y}) is not on the floor")
            break
    for f in range(1, len(path)):
        (ax, ay), (bx, by) = path[f - 1], path[f]
        if max(abs(bx - ax), abs(by - ay)) > SCROLL:
            failures.append(f"frame {f}: the hero moved from ({ax},{ay}) to ({bx},{by}), more than {SCROLL} dots")
            break
    if via is not None and via not in path:
        failures.append(f"the trace does not go through {via}")

    records = read("SHOTS.BIN")
    if len(records) != SHOT_RECORD * shots_want:
        failures.append(f"SHOTS.BIN has {len(records) // SHOT_RECORD} records, the orders have {shots_want} SHOT lines")
    if shots_made != shots_want:
        failures.append(f"pictures made: {shots_made}, the orders have {shots_want}")
    if frames != frames_want:
        failures.append(f"frames: {frames}, the WAITs say {frames_want}")
    if ticks <= 0:
        failures.append("the walk took no time on the BIOS clock")
    else:
        fps = frames * TICKS_PER_SECOND / ticks
        print(f"frames {frames} in {ticks} ticks: {fps:.2f} frames a second (target {TARGET_FPS:.0f})")
        if fps < MIN_FPS:
            failures.append(f"{fps:.2f} frames a second, below {MIN_FPS:.0f}")

    # the orders in turn: the frames so far, and where a click on the floor should bring the hero
    frames_so_far = 0
    aim = None
    aim_frame = 0
    shot_no = 0
    total_hidden = 0
    for kind, args in orders:
        if kind == "WAIT":
            frames_so_far += args[0]
            continue
        if kind == "CLICK":
            x, y = args
            aim = (x, y) if on_floor(floor, x, y) and x0 <= x <= x1 and y0 <= y <= y1 else None
            aim_frame = frames_so_far
            if aim is None:
                failures.append(f"CLICK {x} {y} is not on the floor: the orders must click on it")
            continue
        if kind == "KEY":
            aim = None
            continue
        # SHOT
        name = f"S{shot_no:03d}"
        if len(records) < SHOT_RECORD * (shot_no + 1):
            failures.append(f"{name}: no record")
            break
        got = struct.unpack("<7H", records[SHOT_RECORD * shot_no: SHOT_RECORD * (shot_no + 1)])
        n_frames = got[5]
        hx, hy, facing, pose, cam = got[1], got[2], got[3], got[4], got[6]
        if cam != camera(hx, width):
            failures.append(f"S{shot_no:03d}: the camera at {cam}, the hero at {hx} wants {camera(hx, width)}")
        if got[0] != shot_no or n_frames != frames_so_far:
            failures.append(f"{name}: record {got}, the orders say frame {frames_so_far}")
            shot_no += 1
            continue
        if n_frames > len(path) - 1 and n_frames <= MAX_FRAMES:
            failures.append(f"{name}: frame {n_frames} is not in the trace")
            shot_no += 1
            continue
        here = path[min(n_frames, len(path) - 1)]
        if (hx, hy) != here:
            failures.append(f"{name}: record at ({hx},{hy}), the trace says {here} at frame {n_frames}")
        moved = 0 < n_frames < len(path) and path[n_frames] != path[n_frames - 1]
        if (pose != 0) != moved or pose > POSES - 1 or facing > 1:
            failures.append(f"{name}: facing {facing} pose {pose}, the hero moved in the last frame: {moved}")
        if aim is not None and frames_so_far - aim_frame >= ARRIVE_FRAMES and (hx, hy) != aim:
            failures.append(f"{name}: {ARRIVE_FRAMES} frames after the click at {aim}, the hero is at ({hx},{hy})")
        want, hidden = compose(room, panel, cells, layers, hx, hy, facing, pose, cam)
        total_hidden += hidden
        raw = os.path.join(run, f"{name}.RAW")
        if not os.path.exists(raw):
            failures.append(f"{name}: no picture")
            shot_no += 1
            continue
        problem = check_picture(raw, os.path.join(out, f"{name}.png"), room, want)
        print(f"{name}: hero at ({hx},{hy}) facing {facing} pose {pose} frame {n_frames}, "
              f"{hidden} dots behind a layer: {'OK' if problem is None else 'FAIL ' + problem}")
        if problem:
            failures.append(f"{name}: {problem}")
        shot_no += 1

    if expect_hidden and total_hidden == 0:
        failures.append("no picture has a hero dot behind a layer: the walk-behind is not shown")
    if len({p for p in path}) < 2:
        failures.append("the hero never moved")

    if failures:
        print("FAIL")
        for line in failures:
            print("  " + line)
        return 1
    print("OK")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
