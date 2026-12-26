# Tools for drawing

[figures](figures): figures written as text, dot for dot, checked against what the sprites can show, and made into the sheets that `retro-c64-picture`
reads. `coarse.py` for 24 x 42 dots twice as wide as high, `fine.py` for 48 x 42 single ones with colours that change on the way down. They need Pillow.

    python c64/tools/figures/fine.py FIGURE.txt SHEET.json FOLDER
    python c64/tools/figures/coarse.py FIGURE.txt SHEET.png
