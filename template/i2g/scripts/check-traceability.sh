#!/usr/bin/env bash
# Checks that every scenario ID of a story appears in at least one test.
# Usage: i2g/scripts/check-traceability.sh [ID]
#   ID defaults to the story/<ID> branch; with no story branch, checks all active stories.
# TESTS_DIR defaults to {{tests_dir}}.
set -uo pipefail
cd "$(dirname "$0")/../.."
TESTS_DIR="${TESTS_DIR:-{{tests_dir}}}"
id="$(i2g/scripts/story-id.sh "${1:-}" 2>/dev/null || true)"
missing=0; checked=0

for feature in i2g/features/${id:-*}-*/scenarios.feature i2g/features/_done/${id:-__none__}-*/scenarios.feature; do
  [ -f "$feature" ] || continue
  for sid in $(grep -oE 'Scenario( Outline)?: [A-Z][A-Z0-9]*-[0-9]+\.[0-9]+' "$feature" | awk '{print $NF}'); do
    checked=$((checked+1))
    # Accept the ID as written (ORD-012.1) or in identifier form (ord_012_1)
    alt="$(echo "$sid" | tr 'A-Z.-' 'a-z__')"
    esc="$(echo "$sid" | sed 's/\./\\./g')"
    if ! grep -rqiE "$esc|$alt" "$TESTS_DIR" 2>/dev/null; then
      echo "MISSING TEST: $sid ($feature)"; missing=$((missing+1))
    fi
  done
done

echo "Traceability: checked $checked scenarios${id:+ for $id}, $missing without a test."
[ "$missing" -eq 0 ]
