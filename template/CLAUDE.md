<!-- i2g:start (Intent to Green kit {{kit_version}}) -->
# How we work: Intent to Green (I2G)

Project: {{project_name}}. Stack: {{stack}}. Modules live in {{modules_dir}}/<Module>/.
System overview and module map: docs/architecture.md
Workflow, Definition of Ready and Definition of Done: docs/workflow.md

## Before any task
1. You will be given a story ID (e.g. ORD-012). Read i2g/features/<ID>-*/story.md first.
2. Read ONLY the files in the story's `context:` list, plus the CLAUDE.md of the module you work in.
3. You may read another module's contract.md. Never read or change another module's internals.
4. Never touch paths listed under `do-not-touch:` in the story.
5. Check docs/adr/README.md. Never contradict an accepted ADR: stop and propose a new one.
If any of these is missing or unclear, stop and ask instead of guessing.

## TDD rules
- No production code without a failing test for the current scenario.
- One scenario at a time. Confirm the test fails for the right reason before writing code.
- Never edit, skip or delete an existing test to make it pass. Stop and ask.
- Write the simplest code that passes. No speculative features or "while I'm here" changes.
- Refactor only with all tests green, and add no new behaviour while refactoring.

## Ask before you
- Add a {{package_manager}} dependency
- Create or change a database migration the story doesn't require
- Change configuration, CI, or anything under .claude/
- Work outside the story's module
Stop and report after three failed attempts at the same step.

## Commands
- Test (one module): {{test_module_cmd}}
- Test (all):        {{test_all_cmd}}
- Lint / analyse:    {{lint_cmd}}
- Format:            {{format_cmd}}
- Traceability:      i2g/scripts/check-traceability.sh <ID>

## Commits
One scenario per commit. Message starts with the scenario ID: "ORD-012.1: <what changed>".
Refactor commits: "ORD-012 refactor: <what changed>".

## Writing documents
- If you make a decision with real alternatives, draft an ADR from docs/adr/0000-template.md
  and stop for approval.
- If a business rule changes, update the module's SPEC.md in the same change.
- Keep documents short. Describe the system as it is now, not its history.
<!-- i2g:end -->
