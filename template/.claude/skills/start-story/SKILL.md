---
name: start-story
description: Start work on a story using the Intent to Green workflow. Checks the Definition of Ready, loads only the story's context, and writes the first failing test.
disable-model-invocation: true
argument-hint: [story-id]
---

Start story $ARGUMENTS.

1. Find stories/$ARGUMENTS-*/story.md. If it doesn't exist, stop and say so.
2. If the current git branch isn't story/$ARGUMENTS, ask before creating and switching to it.
3. Write only the ID to .claude/active-story so the do-not-touch guard applies.
4. Check the Definition of Ready in docs/workflow.md, including:
   - the story names its Intent, and docs/intents/<key>-*.md has Status Approved or In delivery;
   - Business Rules, approved scenarios, a Read list, a Don't touch list, and finished dependencies.
   Report anything missing and stop if anything is missing.
5. Read only the files on the story's `Read:` list and the AGENTS.md of the story's part.
6. Summarise in a few lines: the behaviour, the Business Rules covered, and the scenarios in order.
   Stop and wait for the person to confirm the summary.
7. After confirmation, write the test for the first scenario that has no test yet, with the
   scenario ID in its name or a comment. Run it and show that it fails for the right reason.
   Then stop and wait for approval. Do not write production code.
