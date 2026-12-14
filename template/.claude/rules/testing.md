---
paths:
  - "{{tests_dir}}/**"
---
# Writing tests

- One test per scenario. Put the scenario ID in the test name or a trailing comment,
  e.g. `cancels an unpaid order // ORD-012.1`. i2g/scripts/check-traceability.sh relies on it.
- Build test data with factories or builders, never hard-coded IDs.
- Never call real external services; use the fakes named in the module's CLAUDE.md.
