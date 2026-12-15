# How we deliver

Product owner: <name>     Technical lead: <name>
Part owners: <part>: <name>, ...

## Stages
1 Intent → 2 Spec → 3 Plan → 4 Scenarios → 5 Build loop → 6 Release and learn

## Definition of Ready (a story may be built when)
- [ ] The story names its Intent, and that Intent is Approved or In delivery
- [ ] The story traces to at least one Business Rule (BR)
- [ ] Scenarios include at least one thing that must not happen, and the boundaries
- [ ] Scenarios are approved by the product owner and technical lead
- [ ] The story card lists what to read and what not to touch
- [ ] Dependencies are done
- [ ] The story fits in one session; if not, split it

## Starting a story
Create the branch story/<ID>, then run /start-story <ID> in Claude Code.

## Build loop (per scenario)
Red (test approved, fails for the right reason) → Green (simplest code, test unchanged) →
Refactor (all tests passing) → Verify (full suite, quality checks) → Commit ("<ID>.<n>: ...").

## Definition of Done (a story is finished when)
- [ ] Every scenario has a passing test (checks/check-traceability.sh)
- [ ] No change touches a "Don't touch" area (checks/check-story-paths.sh)
- [ ] No existing test changed without approval (checks/check-test-changes.sh)
- [ ] The full test suite and quality checks pass
- [ ] Reviewed by a fresh agent session (/review-story) and approved by a second person
- [ ] The part's SPEC.md is updated if a Business Rule (BR) changed
- [ ] A decision record is written if a decision with real alternatives was made
- [ ] The product owner has tried it and accepted it
- [ ] The story folder is moved to stories/_done/ and .claude/active-story cleared (/finish-story)

## Closing an Intent
When all its stories are live: /close-intent <key> drafts the result; the product owner checks
each success measure, records the Result, sets Status to Closed, moves the file to
docs/intents/_done/ and updates docs/product.md.

## Each iteration
- Review docs/agent-log.md; turn anything that happened twice into a guardrail.
- Run /doctor prompt-audit to find conflicting or stale instructions.
