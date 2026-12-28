#!/usr/bin/env bash
# Builds the guides as one website and three PDFs.
#
# Usage: site/build.sh [output folder]
# Needs: Java 17 or later, and DITA-OT. Set DITA to the path of the "dita"
# command if it isn't on your path.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/_site}"
DITA="${DITA:-dita}"
LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

run() {
  "$DITA" "$@" 2>&1 | tee -a "$LOG"
}

run --input="$ROOT/dita/user-guides.ditamap" --format=html5 --output="$OUT" --nav-toc=full --args.gen.task.lbl=YES \
  --args.css=dita.css --args.cssroot="$ROOT/site" --args.copycss=yes --args.csspath=css \
  --args.hdr="$ROOT/site/header.html" --args.hdf="$ROOT/site/head.html"

# Use a home page that lists the guides instead of the plain contents list.
cp "$ROOT/site/index.html" "$OUT/index.html"

for guide in steam-guide sketch-guide works-cited-guide; do
  run --input="$ROOT/dita/$guide.ditamap" --format=pdf --output="$OUT" --args.gen.task.lbl=YES \
    --customization.dir="$ROOT/site/pdf"
  test -s "$OUT/$guide.pdf"
done

# DITA-OT finishes even if a topic is invalid or an image is missing, so check its messages.
if grep -qE '^ *(Error|Warning|Fatal):|\[[A-Z]+[0-9]+[WEF]\]' "$LOG"; then
  echo "The build reported problems." >&2
  exit 1
fi
echo "Built the website and PDFs in $OUT"
