---
name: finish-story
description: Close a story using the Intent to Green Definition of Done. Runs the checks, archives the story folder and clears the active story.
disable-model-invocation: true
argument-hint: [story-id]
---

Finish story $ARGUMENTS.

1. Run checks/check-traceability.sh $ARGUMENTS and the full test suite (see the Commands in
   AGENTS.md). If either fails, stop and report; do not continue.
2. If the branch has an upstream main to compare with, run checks/check-story-paths.sh
   $ARGUMENTS and checks/check-test-changes.sh $ARGUMENTS.
3. Go through the Definition of Done in docs/workflow.md and report each item as done,
   not done, or needs a person (product owner acceptance always needs a person).
4. Ask: did any Business Rule change (update the part's SPEC.md) or any decision with
   alternatives get made (write a decision record)? Draft what's missing and stop for approval.
5. When everything else is done: move the folder with
   `git mv stories/$ARGUMENTS-* stories/_done/` and delete .claude/active-story.
6. If this was the last open story for its Intent, say so and suggest /close-intent <key>.
7. Summarise what changed for the pull request description. Do not merge or push.
