#!/usr/bin/env bash
# Fails if the branch changed any path the story lists under do-not-touch.
# Catches changes the editor hook can't see (shell commands, other tools, humans).
# Usage: i2g/scripts/check-story-paths.sh [ID]     BASE_REF defaults to origin/main
set -uo pipefail
cd "$(dirname "$0")/../.."
. .claude/hooks/lib.sh
id="$(i2g/scripts/story-id.sh "${1:-}")" || { echo "Not a story/<ID> branch and no ID given: skipping."; exit 0; }
story="$(i2g_story_file "$PWD" "$id")"
[ -z "$story" ] && { echo "No story.md found for $id"; exit 1; }

base="${BASE_REF:-origin/main}"
changed="$(git diff --name-only "$base"...HEAD)" || { echo "Could not diff against $base"; exit 1; }
violations=0
while IFS= read -r pattern; do
  [ -z "$pattern" ] && continue
  while IFS= read -r path; do
    [ -z "$path" ] && continue
    if [[ "$path" == $pattern ]]; then
      echo "DO-NOT-TOUCH VIOLATION ($id): $path matches '$pattern'"; violations=$((violations+1))
    fi
  done <<EOT
$changed
EOT
done <<EOT
$(i2g_do_not_touch "$story")
EOT
echo "Story paths: $violations violation(s) for $id."
[ "$violations" -eq 0 ]
