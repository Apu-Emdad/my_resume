#!/usr/bin/env bash
#
# Build résumés
#
# Extra files (.aux, .log, .out, .synctex.gz) go to ./build/<folder>.
# The finished PDF is copied next to the .tex file.
#
# Usage: ./build.sh                 (builds every résumé)
#        ./build.sh single-page     (builds one folder)

set -e
cd "$(dirname "$0")"
root=$(pwd)

dirs=("$@")
[ ${#dirs[@]} -eq 0 ] && dirs=(professional professional/SCI single-page Academic)

for d in "${dirs[@]}"; do
  for tex in "$d"/*.tex; do
    name=$(basename "$tex" .tex)
    (
      cd "$d"
      out="$root/build/$d"
      mkdir -p "$out"
      lualatex -output-directory="$out" -synctex=1 -interaction=nonstopmode "$name.tex" > /dev/null
      cp "$out/$name.pdf" .
    )
    echo "built $d/$name.pdf"
  done
done
