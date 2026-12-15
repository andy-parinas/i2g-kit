---
name: review-story
description: Independent review of a finished story's changes against its scenarios, part spec, decisions and Intent. Read-only.
disable-model-invocation: true
argument-hint: [story-id]
---

Review story $ARGUMENTS. Do not change any files. Run this in a new session, not the one that
built the story.

1. Read stories/$ARGUMENTS-*/story.md, its scenarios.feature, the part's SPEC.md, the decision
   records on its Read list, and the Intent named on the card (docs/intents/ or docs/intents/_done/).
   Do not read the build conversation; judge only the result.
2. Get the diff against the main branch: `git diff main...HEAD`.
3. Run checks/check-traceability.sh $ARGUMENTS, checks/check-story-paths.sh $ARGUMENTS and
   checks/check-test-changes.sh $ARGUMENTS.
4. Report, as a short list:
   - Scenarios without a matching test
   - Behaviour in the diff that no scenario asks for
   - Violations of a Business Rule, contract, decision record or Don't touch path
   - Existing tests that were changed or deleted without approval on the story card
   - Anything that works against the Intent's success measures
   - Code more complex than the scenarios require
5. End with: "Ready for human review" or "Changes needed", and why.
