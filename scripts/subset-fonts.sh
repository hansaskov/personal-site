#!/usr/bin/env bash
# Strip fonts down to what the site uses; the output is inlined into the CSS at build.
#  - weights 400–700 only (normal/medium/semibold/bold); opsz axis kept (auto-applied by size)
#  - default OpenType features only
#  - glyphs: printable ASCII + æøåÆØÅ + every character found in the built HTML (run after `pnpm build`)
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
{ printf ' -~ æøåÆØÅéü–—‘’“”…•€·'; find dist -name '*.html' -exec cat {} + 2>/dev/null | sed 's/<[^>]*>//g'; } > "$tmp/text.txt"
py="uvx --from fonttools[woff] fonttools"
for f in AdwaitaSans-Regular AdwaitaSans-Italic NunitoSans; do
  $py varLib.instancer "fonts/$f.woff2" wght=400:700 -o "$tmp/$f.ttf" -q
  $py subset "$tmp/$f.ttf" --text-file="$tmp/text.txt" --layout-features='kern,liga,calt,ccmp,locl,mark,mkmk' \
    --no-hinting --desubroutinize --flavor=woff2 --output-file="src/fonts/$f.woff2"
done
ls -la src/fonts
