#!/usr/bin/env bash
# Fails if the branch changed or removed lines in an EXISTING test file, or deleted or renamed
# one, unless a person approved it on the story card under "Approved test changes:".
# New test files, and new lines added to an existing test file, are always fine.
# A file counts as a test if it is under TESTS_DIR and its path contains "test".
# Usage: checks/check-test-changes.sh [ID]     BASE_REF defaults to origin/main
set -uo pipefail
cd "$(dirname "$0")/.."
. .claude/hooks/lib.sh
TESTS_DIR="${TESTS_DIR:-{{tests_dir}}}"
id="$(checks/story-id.sh "${1:-}")" || { echo "Not a story/<ID> branch and no ID given: skipping."; exit 0; }
story="$(i2g_story_file "$PWD" "$id")"
[ -z "$story" ] && { echo "No story.md found for $id"; exit 1; }
approved="$(i2g_approved_test_changes "$story")"

base="${BASE_REF:-origin/main}"
changes="$(git diff --name-status "$base"...HEAD)" || { echo "Could not diff against $base"; exit 1; }
violations=0
while IFS="$(printf '\t')" read -r status path rest; do
  [ -z "$status" ] && continue
  case "$status" in M*|D*|R*) ;; *) continue ;; esac        # A (added) is always fine
  case "$status" in R100) continue ;; esac                  # moved without any change
  case "$path" in "$TESTS_DIR"/*) ;; *) continue ;; esac
  printf '%s' "$path" | grep -qi "test" || continue
  if [ "${status#M}" != "$status" ]; then
    removed="$(git diff --numstat "$base"...HEAD -- "$path" | awk '{print $2}')"
    [ "${removed:-0}" = "0" ] && continue                  # only new lines added: fine
  fi
  if printf '%s\n' "$approved" | grep -qxF "$path"; then
    echo "Approved test change ($id): $path"
    continue
  fi
  echo "UNAPPROVED TEST CHANGE ($id): $status $path"
  violations=$((violations+1))
done <<EOT
$changes
EOT
echo "Test changes: $violations unapproved for $id."
[ "$violations" -eq 0 ]
