#!/bin/bash
# Builds bin/catch.bas.bin and web/rom.js from catch.bas.
# Needs batari Basic with native tools (run "make" there, then copy the dasm program into its folder).
# Usage: bB=/path/to/batari-Basic ./build.sh
set -e -o pipefail
: "${bB:?Set bB to the batari Basic folder}"
cd "$(dirname "$0")"
root=$PWD; tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp catch.bas "$tmp/"; cd "$tmp"
"$bB/preprocess" < catch.bas | "$bB/2600basic" -i "$bB" > bB.asm
"$bB/postprocess" -i "$bB" > catch.bas.asm
"$bB/dasm" catch.bas.asm -I"$bB/includes" -f3 -p20 -ocatch.bas.bin | "$bB/bbfilter"
[ "$(wc -c < catch.bas.bin)" -eq 4096 ] || { echo "ROM is not 4 KB"; exit 1; }
cp catch.bas.bin "$root/bin/"
ver=$(sed -n 's/^ rem V\([0-9.]*\).*/\1/p' catch.bas | head -1)
{ echo "// CandyCatch 2600 v$ver, 4 KB ROM built from catch.bas with batari Basic"
  echo "const ROM_B64='$(base64 < catch.bas.bin | tr -d '\n')';"; } > "$root/web/rom.js"
echo "Built v$ver"
