#!/usr/bin/env bash
# Builds the "recipes" repository from part 1 of the demo in a scratch folder.
# Usage: ./setup.sh [target-dir]   (default: /tmp/hg-demo)
set -euo pipefail

command -v hg >/dev/null || { echo "Mercurial is not installed (brew install mercurial)"; exit 1; }

DIR="${1:-/tmp/hg-demo}"
rm -rf "$DIR/recipes" "$DIR/teammate"
mkdir -p "$DIR" && cd "$DIR"

export HGUSER="${HGUSER:-Demo <demo@example.com>}"

hg init recipes && cd recipes
echo "# Recipes" > README.md
hg add -q README.md
hg commit -m "Start recipe book"

hg bookmark pasta
echo "Carbonara" > pasta.md
hg commit -A -q -m "Add carbonara"
hg update -q 0

echo "Gazpacho" > soup.md
hg commit -A -q -m "Add gazpacho"
hg merge -q pasta
hg commit -m "Merge pasta"

hg log -G -T "{rev} {phase} {desc} {bookmarks}\n"
echo
echo "Ready: cd $DIR/recipes && hg serve"
