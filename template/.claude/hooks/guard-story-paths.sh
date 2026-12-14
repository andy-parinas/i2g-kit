#!/usr/bin/env bash
# PreToolUse hook (Write|Edit): blocks edits to the active story's do-not-touch paths.
# /start-story writes the ID to .claude/active-story; /finish-story removes it.
# Note: this guards the Write and Edit tools only. CI (i2g/scripts/check-story-paths.sh)
# catches changes made any other way.
set -uo pipefail
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
. "$root/.claude/hooks/lib.sh"

file="$(i2g_file_path)"
[ -z "$file" ] && exit 0
rel="${file#"$root"/}"

[ -f "$root/.claude/active-story" ] || exit 0
id="$(tr -d '[:space:]' < "$root/.claude/active-story")"
[ -z "$id" ] && exit 0
story="$(ls "$root"/i2g/features/"$id"-*/story.md 2>/dev/null | head -n1)"
[ -z "$story" ] && exit 0   # story finished or missing: no guard

while IFS= read -r pattern; do
  [ -z "$pattern" ] && continue
  # Inside [[ ]], * also matches "/", so "dir/**" covers everything below dir.
  if [[ "$rel" == $pattern ]]; then
    echo "Blocked by story $id: $rel matches do-not-touch pattern '$pattern'. Ask the human first." >&2
    exit 2
  fi
done <<EOT
$(i2g_do_not_touch "$story")
EOT
exit 0
