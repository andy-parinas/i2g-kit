# Changelog

Versions follow semantic versioning. MAJOR changes the workflow or file layout, MINOR adds
files, rules or presets, PATCH fixes wording or scripts. Tag each release as vX.Y.Z.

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
