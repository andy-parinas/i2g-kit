---
name: review-story
description: Independent review of a finished story's changes against its scenarios, module spec and ADRs. Read-only.
disable-model-invocation: true
argument-hint: [story-id]
---

Review story $ARGUMENTS. Do not change any files.

1. Read i2g/features/$ARGUMENTS-*/story.md, its scenarios.feature, the module SPEC.md and the ADRs
   in its context list. Do not read the build conversation; judge only the result.
2. Get the diff against the main branch: `git diff main...HEAD`.
3. Run i2g/scripts/check-traceability.sh $ARGUMENTS and i2g/scripts/check-story-paths.sh $ARGUMENTS.
4. Report, as a short list:
   - Scenarios without a matching test
   - Behaviour in the diff that no scenario asks for
   - Violations of a business rule, contract, ADR or do-not-touch path
   - Tests that were modified or deleted (not just added)
   - Code more complex than the scenarios require
5. End with: "Ready for human review" or "Changes needed", and why.
