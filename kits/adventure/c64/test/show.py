"""Prints pictures and texts as notes that CI shows to everybody, a few thousand letters each: `python show.py a.png told.txt`."""
import base64
import pathlib
import sys

for name in sys.argv[1:]:
    path = pathlib.Path(name)
    if not path.exists():
        print(f"::notice title=missing::{path.name}")
    elif path.suffix in (".png", ".flac", ".opus"):
        text = base64.b64encode(path.read_bytes()).decode()
        parts = [text[i : i + 3900] for i in range(0, len(text), 3900)]
        for i, p in enumerate(parts):
            print(f"::notice title={path.suffix[1:]} {path.stem} {i} {len(parts)}::{p}")
    else:
        text = path.read_text(errors="replace")[-3500:]
        text = "".join(c if c == "\n" or " " <= c < "\x7f" else "?" for c in text)
        print(f"::notice title={path.stem}::text " + text.replace("%", "%25").replace("\n", "%0A"))
