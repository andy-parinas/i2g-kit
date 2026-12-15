---
paths:
  - "{{tests_dir}}/**"
---
# Writing tests

- One test per scenario. Put the scenario ID in the test name or a trailing comment,
  e.g. `cancels an unpaid order // ORD-012.1`. checks/check-traceability.sh relies on it.
- Never change, skip or delete an existing test. If one must change because a rule changed on
  purpose, a person lists it under "Approved test changes:" on the story card first.
- Build test data with factories or builders, never hard-coded IDs.
- Never call real external services; use the fakes named in the part's AGENTS.md.
