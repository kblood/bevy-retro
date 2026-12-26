#!/bin/sh
# Builds build/input-demo.prg. "test": build/input-test.prg, which reads a mouse and a stick from RAM $CF00-$CF03 (test.py).
set -e
cd "$(dirname "$0")"
mkdir -p build
out=build/input-demo.prg
flags=""
if [ "$1" = test ]; then
    out=build/input-test.prg
    flags="--asm-define RI_POTX=\$CF00 --asm-define RI_POTY=\$CF01 --asm-define RI_PORTA=\$CF02 --asm-define RI_PORTB=\$CF03"
fi
cl65 -t c64 -Oirs -g -Ln "${out%.prg}.lbl" $flags -o "$out" demo.c input.s demo_irq.s
rm -f demo.o input.o demo_irq.o
echo "$out: $(stat -c %s "$out") bytes"
