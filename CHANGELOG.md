# Changelog

Versions follow semantic versioning. MAJOR changes the workflow or file layout, MINOR adds
files, rules or presets, PATCH fixes wording or scripts. Tag each release as vX.Y.Z.

## 2.0.0 (2026-12-14)

Breaking: the project layout changed. See "From 1.x to 2.0.0" in the README to upgrade.

- Renamed `features/` to `stories/` and `scripts/` to `checks/`. The kit is much less likely to
  clash with a project's own `features/` (Cucumber, Behat) or `scripts/` (Node) folders, and the
  new names say what each folder holds. `docs/` is unchanged.
- Updated every reference: `CLAUDE.md`, hooks, skills, the testing rule, the CI workflow, the PR
  template, `docs/workflow.md` and the check scripts.
- apply.sh: checks `stories/` and `checks/` for unfilled placeholders and prints the new paths
  in "Next steps".
- apply.sh is now executable in git, so `./i2g-kit/apply.sh` works straight after cloning.
- Added `tests/run.sh` (listed in 1.1.0 but missing): applies every preset to throwaway
  projects and checks the install, the hooks and the check scripts.

## 1.1.0 (2026-12-14)

- Added apply.sh setup script and tests/run.sh self-test.
- README: how to use apply.sh, run it outside the project, upgrading, adding a stack.

## 1.0.0 (2026-12-14)

- First release of the kit as a content-only repository, applied by the `i2g` CLI.
- `kit.toml` manifest (schema 1) and KIT_FORMAT.md.
- Presets: Laravel, Rust, Node.
- Skills: /start-story, /review-story, /finish-story.
- Hooks: do-not-touch guard and format-on-edit (shell scripts until `i2g hook` replaces them).
- Checks: story boundary and scenario-to-test traceability, with a GitHub Actions workflow.
