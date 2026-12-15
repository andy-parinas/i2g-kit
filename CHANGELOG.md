# Changelog

Versions follow semantic versioning. MAJOR changes the workflow or file layout, MINOR adds
files, rules or presets, PATCH fixes wording or scripts. Tag each release as vX.Y.Z.

## 2.0.0 (2026-12-15)

Breaking: the agent rules moved and the single intent file was replaced. See "Upgrading a
project to a newer kit" in the README.

- Agent rules now live in `AGENTS.md`; `CLAUDE.md` holds only `@AGENTS.md`, so Claude Code
  always loads them and other agents can read the same file. Parts get the same pair.
- `docs/intent.md` replaced by `docs/product.md` (living) and `docs/intents/` (one Intent per
  goal, with `_template.md` and `_done/`). Intents have a key, a status, Changes and a Result.
- Story card: `Intent:`, `Ticket:`, `Read:`, `Don't touch:` and `Approved test changes:`.
  The guard and checks read `Don't touch:` (the old `do-not-touch:` still works).
- New check `checks/check-test-changes.sh`: fails if an existing test was changed or deleted
  without approval on the story card. Added to the CI workflow.
- New skills `/review-intent` (agent as critic, never rewrites) and `/close-intent` (drafts the
  result). `/start-story` checks the Intent is approved; `/review-story` checks the Intent and
  test changes; `/finish-story` suggests closing the Intent after its last story.
- New `docs/known-issues.md`, `docs/agent-log.md` and a characterisation story template for
  existing code. `docs/workflow.md`, the decision record template, part spec and architecture
  templates updated to match the process documents. `contract.md` renamed `CONTRACT.md`.
- Self-test extended to 52 checks.

## 1.0.0 (2026-12-14)

- First release. `apply.sh` setup script and `tests/run.sh` self-test.
- `kit.toml` manifest (schema 1) and KIT_FORMAT.md.
- Presets: Laravel, Rust, Node.
- Skills: /start-story, /review-story, /finish-story.
- Hooks: do-not-touch guard and format-on-edit (shell scripts until `i2g hook` replaces them).
- Checks: story boundary and scenario-to-test traceability, with a GitHub Actions workflow.
