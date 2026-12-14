#!/usr/bin/env bash
# Self-test for the kit: applies every preset to throwaway git projects and checks that
# apply.sh, the hooks and the check scripts behave as the README describes.
#
# Usage: tests/run.sh            Needs bash 3.2+ and git. Exits non-zero if any check fails.
set -uo pipefail

KIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT
FAILURES=0

# check <description> <command...>: runs the command, prints PASS or FAIL, counts failures.
check() {
  local description="$1"; shift
  if "$@" >/dev/null 2>&1; then
    echo "  PASS  $description"
  else
    echo "  FAIL  $description"; FAILURES=$((FAILURES+1))
  fi
}

# fails <command...>: succeeds only when the command fails (for checks that must block).
fails() { ! "$@"; }

# new_project <dir>: creates an empty git project with one commit on main.
new_project() {
  mkdir -p "$1" && git -C "$1" init -q -b main \
    && git -C "$1" -c user.name=t -c user.email=t@t commit -q --allow-empty -m init
}

# commit_all <dir> <message>: stages and commits everything in the project.
commit_all() {
  git -C "$1" add -A && git -C "$1" -c user.name=t -c user.email=t@t commit -q -m "$2"
}

# template_file_count: prints how many files apply.sh should create in an empty project.
template_file_count() {
  (cd "$KIT_DIR/template" && find . -type f ! -name .gitignore.append | wc -l | tr -d ' ')
}

# preset_keys: prints the placeholder names kit.toml says every preset must define.
preset_keys() {
  sed -n 's/^\([a-z_]*\)[[:space:]]*=.*source = "preset".*/\1/p' "$KIT_DIR/kit.toml"
}

# preset_value <preset> <key>: prints one value from a preset file.
preset_value() {
  sed -n "s/^$2=//p" "$KIT_DIR/presets/$1.preset"
}

# has_all_keys <preset>: succeeds when the preset defines every preset placeholder.
has_all_keys() {
  local key
  for key in $(preset_keys); do grep -q "^$key=" "$KIT_DIR/presets/$1.preset" || return 1; done
}

# no_unfilled_placeholders <dir>: succeeds when no declared {{placeholder}} is left.
no_unfilled_placeholders() {
  local key
  for key in $(sed -n 's/^\([a-z_]*\)[[:space:]]*=.*source = .*/\1/p' "$KIT_DIR/kit.toml"); do
    grep -rqF "{{$key}}" "$1" --exclude-dir=.git && return 1
  done
  return 0
}

# no_old_paths <dir>: succeeds when nothing still points at the pre-2.0 features/ or scripts/.
no_old_paths() {
  ! grep -rqE '(^|[^A-Za-z0-9_./-])(features|scripts)/|"/(features|scripts)/' "$1" --exclude-dir=.git
}

# output_has <text> <command...>: succeeds when the command's output contains the text.
output_has() {
  local text="$1" command_output; shift
  command_output="$("$@" 2>&1)"   # captured first: grep -q on a pipe would SIGPIPE the command
  printf '%s\n' "$command_output" | grep -qF -- "$text"
}

# hook_input <file>: prints the JSON Claude Code sends a Write/Edit hook for that file.
hook_input() { printf '{"tool_input":{"file_path":"%s"}}' "$1"; }

# guard <project> <file>: runs the do-not-touch hook for an edit to that file.
guard() { hook_input "$2" | CLAUDE_PROJECT_DIR="$1" "$1/.claude/hooks/guard-story-paths.sh"; }

# add_story <project> <modules_dir>: writes story ORD-001 with one scenario and a guarded path.
add_story() {
  mkdir -p "$1/i2g/features/ORD-001-sample"
  printf 'Feature: sample\n  Scenario: ORD-001.1 does a thing\n' \
    > "$1/i2g/features/ORD-001-sample/scenarios.feature"
  printf 'do-not-touch:\n  - %s/Billing/**\n' "$2" > "$1/i2g/features/ORD-001-sample/story.md"
}

# test_preset <preset>: applies one preset to a fresh project and runs every check on it.
test_preset() {
  local preset="$1" project="$WORK_DIR/$1" modules tests_dir
  modules="$(preset_value "$preset" modules_dir)"
  tests_dir="$(preset_value "$preset" tests_dir)"
  echo "Preset: $preset"
  new_project "$project"

  check "preset defines every preset placeholder" has_all_keys "$preset"
  check "dry run reports files" output_has "created:  $(template_file_count) files" \
    "$KIT_DIR/apply.sh" "$project" --preset "$preset" --dry-run
  check "dry run changes nothing" test ! -e "$project/CLAUDE.md"
  check "creates every template file" output_has "created:  $(template_file_count) files" \
    "$KIT_DIR/apply.sh" "$project" --preset "$preset"
  check "no unfilled placeholders" no_unfilled_placeholders "$project"
  check "no pre-2.0 paths left" no_old_paths "$project"
  check "check scripts are executable" test -x "$project/i2g/scripts/check-traceability.sh"
  check "hooks are executable" test -x "$project/.claude/hooks/guard-story-paths.sh"
  check ".gitignore has active-story" grep -qxF .claude/active-story "$project/.gitignore"
  check "records the install" grep -q "preset=$preset" "$project/.i2g-kit"
  check "second run creates nothing" output_has "created:  0 files" \
    "$KIT_DIR/apply.sh" "$project" --preset "$preset"

  add_story "$project" "$modules"
  check "traceability fails without a test" fails "$project/i2g/scripts/check-traceability.sh" ORD-001
  mkdir -p "$project/$tests_dir" && echo "// ORD-001.1" > "$project/$tests_dir/sample_test.txt"
  check "traceability passes with a test" "$project/i2g/scripts/check-traceability.sh" ORD-001

  echo ORD-001 > "$project/.claude/active-story"
  check "guard blocks a do-not-touch path" fails guard "$project" "$project/$modules/Billing/a.txt"
  check "guard allows other paths" guard "$project" "$project/$modules/Orders/a.txt"

  commit_all "$project" story && git -C "$project" checkout -q -b story/ORD-001
  mkdir -p "$project/$modules/Billing" && touch "$project/$modules/Billing/a.txt"
  commit_all "$project" billing
  check "story-paths catches a do-not-touch change" \
    fails env BASE_REF=main "$project/i2g/scripts/check-story-paths.sh"
}

# test_existing_files: checks that apply.sh keeps a project's own CLAUDE.md and settings.json.
test_existing_files() {
  local project="$WORK_DIR/existing"
  echo "Existing files"
  new_project "$project"
  mkdir -p "$project/.claude"
  echo "# Our own notes" > "$project/CLAUDE.md"
  echo '{}' > "$project/.claude/settings.json"

  check "warns about settings.json" output_has "NOTE: .claude/settings.json already existed" \
    "$KIT_DIR/apply.sh" "$project" --preset node
  check "keeps the existing CLAUDE.md" grep -qF "# Our own notes" "$project/CLAUDE.md"
  check "appends the I2G block" grep -q "i2g:start" "$project/CLAUDE.md"
  check "leaves settings.json alone" grep -qx '{}' "$project/.claude/settings.json"
  "$KIT_DIR/apply.sh" "$project" --preset node >/dev/null
  check "second run adds no second block" test "$(grep -c 'i2g:start' "$project/CLAUDE.md")" -eq 1
}

check "apply.sh is executable" test -x "$KIT_DIR/apply.sh"
for preset_file in "$KIT_DIR"/presets/*.preset; do
  test_preset "$(basename "$preset_file" .preset)"
done
test_existing_files

echo
if [ "$FAILURES" -eq 0 ]; then echo "All checks passed."; else echo "$FAILURES check(s) failed."; fi
[ "$FAILURES" -eq 0 ]
