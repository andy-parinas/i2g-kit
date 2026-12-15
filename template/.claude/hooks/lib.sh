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
  for f in "$root"/stories/"$id"-*/story.md "$root"/stories/_done/"$id"-*/story.md; do
    [ -f "$f" ] && { printf '%s\n' "$f"; return; }
  done
}

# Print the items of a list on a story card, one per line.
# Usage: i2g_list <story.md> <key regex>, e.g. i2g_list story.md "Don't touch|do-not-touch"
# The list starts after a line "<key>:" and holds lines "  - <item>  # optional comment".
i2g_list() {
  awk -v key="$2" '
    $0 ~ "^(" key "):[[:space:]]*$" {f=1; next}
    f && /^[[:space:]]*-/ {sub(/^[[:space:]]*-[[:space:]]*/,""); sub(/[[:space:]]+#.*/,""); if ($0!="") print; next}
    f && /^[[:space:]]*#/ {next}
    f && !/^[[:space:]]*$/ {f=0}' "$1"
}

# Print the do-not-touch patterns from a story card, one per line.
i2g_do_not_touch() { i2g_list "$1" "Don't touch|do-not-touch"; }

# Print the test files a person approved for change on this story, one per line.
i2g_approved_test_changes() { i2g_list "$1" "Approved test changes"; }
