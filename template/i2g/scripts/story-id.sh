#!/usr/bin/env bash
# Prints the story ID from an argument, or from a branch named story/<ID> (CI or local).
# Usage: i2g/scripts/story-id.sh [ID]
if [ -n "${1:-}" ]; then echo "$1"; exit 0; fi
branch="${BRANCH:-${GITHUB_HEAD_REF:-$(git rev-parse --abbrev-ref HEAD 2>/dev/null)}}"
case "$branch" in
  story/*) echo "${branch#story/}" ;;
  *) exit 1 ;;
esac
