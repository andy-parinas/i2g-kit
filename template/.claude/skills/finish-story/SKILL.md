---
name: finish-story
description: Close a story using the Intent to Green Definition of Done. Runs the checks, archives the story folder and clears the active story.
disable-model-invocation: true
argument-hint: [story-id]
---

Finish story $ARGUMENTS.

1. Run i2g/scripts/check-traceability.sh $ARGUMENTS and the full test suite (see CLAUDE.md
   Commands). If either fails, stop and report; do not continue.
2. Run i2g/scripts/check-story-paths.sh $ARGUMENTS if the branch has an upstream main to compare with.
3. Go through the Definition of Done in docs/workflow.md and report each item as done,
   not done, or needs a human (product owner acceptance always needs a human).
4. Ask: did any business rule change (update the module SPEC.md) or any decision with
   alternatives get made (write an ADR)? Draft what's missing and stop for approval.
5. When everything else is done: move the folder with
   `git mv i2g/features/$ARGUMENTS-* i2g/features/_done/` and delete .claude/active-story.
6. Summarise what changed for the pull request description. Do not merge or push.
