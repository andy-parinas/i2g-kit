---
name: close-intent
description: Prepare to close an Intent. Gathers its stories and tests and drafts the result for the product owner to check. Never closes it alone.
disable-model-invocation: true
argument-hint: [intent-key]
---

Prepare to close Intent $ARGUMENTS. Do not change the Intent file.

1. Read docs/intents/$ARGUMENTS-*.md.
2. Find every story whose card says `Intent: $ARGUMENTS`, in stories/ and stories/_done/.
   If any is not in stories/_done/, list it and stop: the Intent isn't ready to close.
3. For each success measure, list the Business Rules and the tests (by scenario ID) that prove it.
   Say plainly if a measure has no test, or can only be checked in the live system.
4. Draft the Result lines for the person to check and edit:
   Status: Closed
   Result: <Achieved | Partly achieved | Abandoned> (<date>). <one or two sentences>.
           Stories: <IDs>.
5. Draft the update to docs/product.md: what the product does now, and the remaining active
   Intents.
6. Stop. Only the product owner decides whether the outcome was achieved, writes the Result,
   moves the file to docs/intents/_done/ and updates docs/product.md.
