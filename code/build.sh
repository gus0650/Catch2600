#!/bin/bash
# Builds bin/candycatch.a26 and web/rom.js from src/catch.bas.
# Needs batari Basic with native tools (run "make" there, then copy the dasm program into its folder).
# Usage: bB=/path/to/batari-Basic code/build.sh
set -e -o pipefail
: "${bB:?Set bB to the batari Basic folder}"
cd "$(dirname "$0")"
root=$PWD; tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp src/catch.bas "$tmp/"; cd "$tmp"
"$bB/preprocess" < catch.bas | "$bB/2600basic" -i "$bB" > bB.asm
"$bB/postprocess" -i "$bB" > catch.bas.asm
"$bB/dasm" catch.bas.asm -I"$bB/includes" -f3 -p20 -ocandycatch.a26 | "$bB/bbfilter"
[ "$(wc -c < candycatch.a26)" -eq 4096 ] || { echo "ROM is not 4 KB"; exit 1; }
mkdir -p "$root/bin"; cp candycatch.a26 "$root/bin/"
ver=$(sed -n 's/^ rem V\([0-9.]*\).*/\1/p' catch.bas | head -1)
{ echo "// CandyCatch 2600 v$ver, 4 KB ROM built from catch.bas with batari Basic"
  echo "const ROM_B64='$(base64 < candycatch.a26 | tr -d '\n')';"; } > "$root/web/rom.js"
echo "Built v$ver"
