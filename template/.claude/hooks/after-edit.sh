#!/usr/bin/env bash
# PostToolUse hook (Write|Edit): formats the file that was just written or edited.
# Preset: {{preset}}. Formatter: {{format_file_cmd}} for: {{format_exts}}
set -uo pipefail
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
. "$root/.claude/hooks/lib.sh"

file="$(i2g_file_path)"
[ -z "$file" ] && exit 0
ext="${file##*.}"

for wanted in {{format_exts}}; do
  if [ "$ext" = "$wanted" ]; then
    cd "$root" && {{format_file_cmd}} "$file" >/dev/null 2>&1 || true
    break
  fi
done
exit 0
