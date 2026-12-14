#!/usr/bin/env bash
# Shared helpers for I2G hooks and scripts. Bash 3.2+ (macOS default) compatible; no jq needed.

# Print tool_input.file_path from hook JSON on stdin.
i2g_file_path() {
  local input; input="$(cat)"
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$input" | jq -r '.tool_input.file_path // empty'
  else
    printf '%s' "$input" | tr -d '\n' \
      | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1
  fi
}

# Print the story.md path for a story ID (active or done), or nothing.
i2g_story_file() {
  local root="$1" id="$2" f
  for f in "$root"/i2g/features/"$id"-*/story.md "$root"/i2g/features/_done/"$id"-*/story.md; do
    [ -f "$f" ] && { printf '%s\n' "$f"; return; }
  done
}

# Print the do-not-touch patterns from a story.md, one per line.
i2g_do_not_touch() {
  awk '/^do-not-touch:/{f=1;next}
       f&&/^[[:space:]]*-/{sub(/^[[:space:]]*-[[:space:]]*/,"");sub(/[[:space:]]*#.*/,"");print;next}
       f&&!/^[[:space:]]*$/{f=0}' "$1"
}
