---
name: review-intent
description: Review an Intent as a critic. Asks questions about gaps, vague or unmeasurable success measures and solution language. Never rewrites the Intent.
disable-model-invocation: true
argument-hint: [intent-key]
---

Review Intent $ARGUMENTS. Do not change any files. Never rewrite or redraft the Intent:
it belongs to the person who wrote it.

1. Read docs/intents/$ARGUMENTS-*.md, docs/product.md, and the ticket text if the person gives it.
2. Ask questions, as a numbered list, about:
   - anything vague or ambiguous in the problem or outcome;
   - success measures that can't be checked (ask: what would someone observe?);
   - anything that describes a solution (screens, technology, implementation) instead of a
     problem or outcome;
   - missing users, or users affected but not listed;
   - what is in or out of scope where the Intent is silent;
   - open questions that need an owner.
3. Check it against the Intent gate: 2 to 4 checkable success measures, out of scope written
   down, no technology choices, open questions answered or owned. Say which items pass.
4. Stop. The person revises the Intent in their own words.
