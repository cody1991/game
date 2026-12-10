#!/bin/bash
# Run every Godot test headlessly. Tests use actor scripts and never write the player's save.
set -uo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
"$GODOT" --headless --path . --editor --quit >/dev/null 2>&1 || true
failed=0
for test in tests/*_test.gd; do
  output="$(perl -e 'alarm 120; exec @ARGV' "$GODOT" --headless --path . --script "res://$test" 2>&1)"
  if grep -q '^PASS' <<<"$output" && ! grep -qE 'SCRIPT ERROR|Assertion failed' <<<"$output"; then
    echo "ok    $test"
  else
    echo "FAIL  $test"
    grep -E 'SCRIPT ERROR|Assertion|ERROR' <<<"$output" | head -5
    failed=1
  fi
done
exit $failed
