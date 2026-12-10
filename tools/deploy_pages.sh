#!/bin/bash
# Export the Web build and publish it to the gh-pages branch (GitHub Pages).
# Usage: tools/deploy_pages.sh [--no-push]
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
REMOTE="$(git remote get-url origin)"

mkdir -p build/web
# Keep Godot from importing screenshots and old builds as project resources.
touch build/.gdignore
rm -rf build/web/*
"$GODOT" --headless --path . --editor --quit >/dev/null 2>&1 || true
"$GODOT" --headless --path . --export-release "Web" build/web/index.html
rm -f build/web/*.import
cp LICENSES/GODOT-AND-THIRD-PARTY.txt build/web/Godot-and-third-party-licenses.txt
cp assets/fonts/OFL.txt build/web/font-license.txt
touch build/web/.nojekyll
du -sh build/web

if [ "${1:-}" = "--no-push" ]; then
  echo "Exported to build/web (not published)."
  exit 0
fi

COMMIT="$(git rev-parse --short HEAD)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp -R build/web/. "$TMP"
cd "$TMP"
git init -q -b gh-pages
git add -A
git -c user.name="$(git -C "$OLDPWD" config user.name)" -c user.email="$(git -C "$OLDPWD" config user.email)" commit -q -m "Deploy web build from $COMMIT"
git push -f "$REMOTE" gh-pages
echo "Published gh-pages from $COMMIT."
