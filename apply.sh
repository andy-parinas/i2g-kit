#!/usr/bin/env bash
# Intent to Green kit installer.
# Copies template/ into an existing (already scaffolded) project, fills the {{placeholders}}
# from a stack preset, and never overwrites existing files.
#
# Usage: ./apply.sh <project-dir> --preset <laravel|rust|node> [--name <project-name>] [--dry-run]
#
# Works with bash 3.2+ (macOS default). Needs only standard Unix tools.
set -euo pipefail
shopt -u patsub_replacement 2>/dev/null || true   # bash 5.2+: keep "&" literal in replacements

KIT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMPLATE="$KIT_DIR/template"

usage() {
  echo "Usage: $0 <project-dir> --preset <$(cd "$KIT_DIR/presets" && ls *.preset | sed 's/\.preset//' | paste -sd'|' -)> [--name <name>] [--dry-run]" >&2
  exit 1
}

[ $# -ge 1 ] || usage
TARGET="$1"; shift
PRESET=""; NAME=""; DRY=0
while [ $# -gt 0 ]; do
  case "$1" in
    --preset) PRESET="${2:-}"; shift 2 ;;
    --name)   NAME="${2:-}"; shift 2 ;;
    --dry-run) DRY=1; shift ;;
    *) usage ;;
  esac
done
[ -n "$PRESET" ] || usage
[ -d "$TARGET" ] || { echo "Project directory not found: $TARGET (scaffold the app first)" >&2; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"
PRESET_FILE="$KIT_DIR/presets/$PRESET.preset"
[ -f "$PRESET_FILE" ] || { echo "Unknown preset: $PRESET" >&2; usage; }

# ---- placeholder values (parallel arrays: bash 3.2 has no associative arrays) ----
KEYS=(); VALS=()
set_var() { KEYS+=("$1"); VALS+=("$2"); }
get_var() { local i=0; while [ $i -lt ${#KEYS[@]} ]; do [ "${KEYS[$i]}" = "$1" ] && { printf '%s' "${VALS[$i]}"; return; }; i=$((i+1)); done; }
while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in ''|\#*) continue ;; esac
  set_var "${line%%=*}" "${line#*=}"
done < "$PRESET_FILE"
set_var project_name "${NAME:-$(basename "$TARGET")}"
set_var kit_version  "$(tr -d '[:space:]' < "$KIT_DIR/KIT_VERSION")"
set_var date         "$(date +%Y-%m-%d)"
set_var preset       "$PRESET"

render() {   # render <file> -> stdout, with every {{key}} replaced
  local content i
  content="$(cat "$1"; printf x)"; content="${content%x}"
  i=0
  while [ $i -lt ${#KEYS[@]} ]; do
    content="${content//"{{${KEYS[$i]}}}"/${VALS[$i]}}"
    i=$((i+1))
  done
  printf '%s' "$content"
}

created=(); appended=(); skipped=()
act() { if [ $DRY -eq 1 ]; then echo "[dry-run] $*"; else "$@"; fi; }

# ---- copy files ----
while IFS= read -r rel; do
  rel="${rel#./}"
  src="$TEMPLATE/$rel"
  case "$rel" in
    .gitignore.append) continue ;;   # handled below
  esac
  dest="$TARGET/$rel"

  if { [ "$rel" = "CLAUDE.md" ] || [ "$rel" = "AGENTS.md" ]; } && [ -f "$dest" ]; then
    if grep -q "i2g:start" "$dest"; then
      skipped+=("$rel (already has the I2G block)")
    else
      # e.g. Laravel Boost already wrote a CLAUDE.md: add our block (a pointer to AGENTS.md),
      # keep theirs. Same for an AGENTS.md another tool created.
      if [ $DRY -eq 0 ]; then { printf '\n'; render "$src"; } >> "$dest"; fi
      appended+=("$rel")
    fi
    continue
  fi

  if [ -e "$dest" ]; then
    skipped+=("$rel (exists)")
    continue
  fi

  act mkdir -p "$(dirname "$dest")"
  if [ $DRY -eq 0 ]; then
    render "$src" > "$dest"
    [ -x "$src" ] && chmod +x "$dest"
  fi
  created+=("$rel")
done < <(cd "$TEMPLATE" && find . -type f | sort)

# ---- .gitignore ----
while IFS= read -r line || [ -n "$line" ]; do
  [ -z "$line" ] && continue
  if [ ! -f "$TARGET/.gitignore" ] || ! grep -qxF "$line" "$TARGET/.gitignore"; then
    [ $DRY -eq 0 ] && printf '%s\n' "$line" >> "$TARGET/.gitignore"
    appended+=(".gitignore: $line")
  fi
done < "$TEMPLATE/.gitignore.append"

# ---- record kit version ----
if [ $DRY -eq 0 ]; then
  printf 'kit_version=%s\npreset=%s\napplied=%s\n' \
    "$(tr -d '[:space:]' < "$KIT_DIR/KIT_VERSION")" "$PRESET" "$(date +%Y-%m-%d)" > "$TARGET/.i2g-kit"
fi

# ---- report ----
echo "Intent to Green kit $(cat "$KIT_DIR/KIT_VERSION") applied to $TARGET (preset: $PRESET)"
echo "  created:  ${#created[@]} files"
for f in ${appended[@]+"${appended[@]}"}; do echo "  appended: $f"; done
for f in ${skipped[@]+"${skipped[@]}"};  do echo "  skipped:  $f"; done

if [ $DRY -eq 0 ]; then
  left="$(cd "$TARGET" && grep -rlE '\{\{[a-z_]+\}\}' AGENTS.md CLAUDE.md .claude docs stories checks .github 2>/dev/null || true)"
  if [ -n "$left" ]; then
    echo "WARNING: unfilled placeholders remain in:"; echo "$left" | sed 's/^/  /'
  fi
fi

if printf '%s\n' ${skipped[@]+"${skipped[@]}"} | grep -q '^.claude/settings.json'; then
  echo "NOTE: .claude/settings.json already existed. Merge the hooks and permissions from"
  echo "      $TEMPLATE/.claude/settings.json into it by hand."
fi

cat <<EOF

Next steps:
  1. Write docs/product.md (one paragraph) and fill in the roles in docs/workflow.md.
  2. Write your first Intent: copy docs/intents/_template.md to docs/intents/<key>-<name>.md.
     A person writes it; run /review-intent <key> for questions; approve it (no code before this).
  3. Complete the TODOs in docs/architecture.md and docs/adr/0001-*.md.
  4. For each part, copy docs/templates/module-AGENTS.md (as AGENTS.md), module-CLAUDE.md
     (as CLAUDE.md), module-SPEC.md (as SPEC.md) and CONTRACT.md into $(get_var modules_dir)/<Part>/.
  5. Commit, then in Claude Code run /hooks and /context all to confirm hooks and AGENTS.md load.
  6. Write your first story from stories/_template/ and run /start-story <ID>.
EOF
