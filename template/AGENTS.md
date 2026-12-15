<!-- i2g:start (Intent to Green kit {{kit_version}}) -->
# How we work: Intent to Green (I2G)

Project: {{project_name}}. Stack: {{stack}}. Parts live in {{modules_dir}}/<Part>/.
What the product is now: docs/product.md. Parts and owners: docs/architecture.md.
Stages, Definition of Ready and Definition of Done: docs/workflow.md.

## Before any task
1. You will be given a story ID (e.g. POST-001). Read stories/<ID>-*/story.md first.
2. Read only the files on the story's `Read:` list, plus the AGENTS.md of the part you work in.
3. You may read another part's CONTRACT.md. Never read or change another part's internals.
4. Never change anything listed under `Don't touch:` on the story card.
5. Check docs/adr/README.md. Never contradict an accepted decision record; if one seems wrong,
   stop and ask.
If any of these is missing or unclear, stop and ask instead of guessing.

## The build loop
- One scenario at a time: red, green, refactor, commit.
- Red: write the test for the current scenario, with its ID in the test name (e.g. POST-001.1).
  Run it, show that it fails for the right reason, then stop for approval.
- Green: write the simplest code that makes the test pass.
- Never change, skip or delete an approved or existing test. If a test looks wrong, stop and ask.
- Build only what the current scenario asks for. No "while I'm here" changes.
- Refactor only with all tests passing, and add no new behaviour while refactoring.

## Ask before you
- Add a {{package_manager}} dependency
- Change how data is stored (e.g. a migration) when the story doesn't require it
- Change configuration, CI, or anything under .claude/
- Work outside the story's part
Stop and report after three failed attempts at the same step.

## Intents and decisions
- Never write or rewrite an Intent (docs/intents/). When asked to review one, ask questions only.
- When drafting Business Rules or stories, read the Intent named on the story card.
- When asked about a decision, list options with pros, cons and costs. The person decides.
  Then draft the decision record from docs/adr/0000-template.md for approval.
- If a Business Rule changes, update the part's SPEC.md in the same change.

## Working in existing code
- Never tidy, rename or "improve" code outside the current story. Report it instead.
- Tests listed in docs/known-issues.md already fail. Don't fix them unless that is the story.
- If the code does something that looks like a bug, don't fix it. Stop and tell me.

## Commands
- Test (one part):  {{test_module_cmd}}
- Test (all):       {{test_all_cmd}}
- Lint / analyse:   {{lint_cmd}}
- Format:           {{format_cmd}}
- Checks:           checks/check-traceability.sh <ID>, checks/check-story-paths.sh <ID>,
                    checks/check-test-changes.sh <ID>

## Commits
- One scenario per commit. Message starts with the scenario ID: "POST-001.1: <what changed>".
- Refactor commits: "POST-001 refactor: <what changed>".
<!-- i2g:end -->
