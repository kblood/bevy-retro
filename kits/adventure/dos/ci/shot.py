#!/usr/bin/env python3
"""Checks SHOT.RAW of the DOS test card and writes it as a PNG. Standard library only. Used in CI only, never shipped.

    python dos/ci/shot.py SHOT.RAW out.png [ROOM.BIN [PANEL.BIN]]

With ROOM.BIN (from dos-pack) the dump must equal that room: its palette, and its dots in rows 0 to 179. With PANEL.BIN too, rows 180
to 239 must equal the panel; without it, the panel must be black.

SHOT.RAW: 768 bytes of palette (6-bit DAC values, as read back), then four planes of 19,200 bytes each. Pixel (x, y) is
in plane x mod 4 at byte y * 80 + x // 4. Exit 0 when the size, the palette and every pixel are as the card draws them;
1 otherwise. The PNG is written in every case, so a failure can still be looked at.
"""
import struct
import sys
import zlib

W, H, ROOM_ROWS = 320, 240, 180
PANEL_ROWS = H - ROOM_ROWS
PLANE = 80 * H
RAW_SIZE = 768 + 4 * PLANE


def expected_pixel(x, y):
    if y < ROOM_ROWS:
        return (x // 40) * 32 + (y // 5) % 32
    return 240 + x // 20


def expected_dac(i):
    return ((i >> 5) * 9, ((i >> 2) & 7) * 9, (i & 3) * 21)


def chunk(kind, body):
    return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)


def main():
    raw_path, png_path = sys.argv[1], sys.argv[2]
    room = open(sys.argv[3], "rb").read() if len(sys.argv) > 3 else None
    if room is not None and len(room) != 768 + 320 * ROOM_ROWS:
        print(f"FAIL ROOM.BIN size: {len(room)}")
        return 1
    panel = open(sys.argv[4], "rb").read() if len(sys.argv) > 4 else None
    if panel is not None and len(panel) != 320 * PANEL_ROWS:
        print(f"FAIL PANEL.BIN size: {len(panel)}")
        return 1

    def want_dac(i):
        return tuple(room[3 * i: 3 * i + 3]) if room is not None else expected_dac(i)

    def want_pixel(x, y):
        if room is None:
            return expected_pixel(x, y)
        if y < ROOM_ROWS:
            return room[768 + y * W + x]
        if panel is None:
            return 0
        return panel[(y - ROOM_ROWS) * W + x]

    data = open(raw_path, "rb").read()
    if len(data) != RAW_SIZE:
        print(f"FAIL size: {len(data)} bytes, want {RAW_SIZE}")
        return 1

    pal = data[:768]
    planes = [data[768 + p * PLANE: 768 + (p + 1) * PLANE] for p in range(4)]

    bad_dac = [i for i in range(256) if tuple(pal[3 * i: 3 * i + 3]) != want_dac(i)]
    bad_pixels = []
    scan = bytearray()
    for y in range(H):
        scan.append(0)  # PNG filter type 0
        for x in range(W):
            value = planes[x & 3][y * 80 + (x >> 2)]
            if value != want_pixel(x, y):
                bad_pixels.append((x, y, value))
            r, g, b = pal[3 * value], pal[3 * value + 1], pal[3 * value + 2]
            scan += bytes((r * 255 // 63, g * 255 // 63, b * 255 // 63))

    header = struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0)
    png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header) + chunk(b"IDAT", zlib.compress(bytes(scan), 9)) + chunk(b"IEND", b"")
    with open(png_path, "wb") as out:
        out.write(png)

    print(f"palette entries wrong: {len(bad_dac)}")
    print(f"pixels wrong: {len(bad_pixels)} of {W * H}")
    for x, y, value in bad_pixels[:10]:
        print(f"  x={x} y={y} got {value} want {want_pixel(x, y)}")
    ok = not bad_dac and not bad_pixels
    print("OK" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
