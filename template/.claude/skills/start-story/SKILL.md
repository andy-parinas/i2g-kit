---
name: start-story
description: Start work on a story using the Intent to Green workflow. Checks the Definition of Ready, loads only the story's context, and writes the first failing test.
disable-model-invocation: true
argument-hint: [story-id]
---

Start story $ARGUMENTS.

1. Find i2g/features/$ARGUMENTS-*/story.md. If it doesn't exist, stop and say so.
2. If the current git branch isn't story/$ARGUMENTS, ask before creating and switching to it.
3. Write only the ID to .claude/active-story so the do-not-touch guard applies.
4. Check the Definition of Ready in docs/workflow.md. Report anything missing (rules,
   approved scenarios, context list, do-not-touch, dependencies) and stop if anything is missing.
5. Read only the files in the story's `context:` list and the CLAUDE.md of the story's module.
6. Summarise in a few lines: the behaviour, the rules covered, and the scenarios in order.
7. Write the test for the first scenario that has no test yet, with the scenario ID in its
   name or a comment. Run it and show that it fails for the right reason.
   Then stop and wait for approval. Do not write production code.
