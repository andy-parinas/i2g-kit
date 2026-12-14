# Workflow

Phases: 0 Setup (once) -> 1 Define (per release) -> 2 Prepare story -> 3 Build loop
(per scenario) -> 4 Review and merge -> 5 Release and learn -> next story / release.

## Definition of Ready (a story may start when)
- [ ] It traces to at least one business rule (BR-<MOD>-n)
- [ ] Scenarios are approved by the product owner and tech lead
- [ ] `context:` list and `do-not-touch:` paths are filled in
- [ ] Dependencies are done
- [ ] It fits in one agent session; otherwise split it

## Starting a story
Create branch story/<ID>, then run /start-story <ID> in Claude Code.

## Build loop (per scenario)
Red (test approved, fails for the right reason) -> Green (simplest code) -> Refactor
(tests green) -> Verify (full suite, lint) -> Commit ("<ID>.<n>: ...").

## Definition of Done (a story is done when)
- [ ] Every scenario has a passing test; i2g/scripts/check-traceability.sh and check-story-paths.sh pass
- [ ] CI green; /review-story findings addressed; one human approval
- [ ] Module SPEC.md updated if a rule changed; ADR written if a decision was made
- [ ] Product owner accepted it
- [ ] Story folder moved to i2g/features/_done/ and .claude/active-story cleared (/finish-story <ID>)

## Each iteration
- Review the guardrail-breach log; turn repeats into a hook, test or rule.
- Run /doctor prompt-audit to find conflicting or stale instructions.
