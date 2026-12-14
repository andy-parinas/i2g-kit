# Intent to Green (I2G) kit

A delivery framework for agentic development. Humans own the why and the what, AI coding
agents do most of the how, and tests are the contract between them:

Intent -> Spec -> Plan -> Scenarios -> Red/Green/Refactor -> Review -> Release and learn

This repository holds **content only**: the files a project needs, stack presets and a
manifest. It is applied to projects by the `i2g` CLI, which fetches a tagged release of this
repository, so the kit can change without a new CLI release.

## Using it

```bash
laravel new shop && cd shop                     # scaffold the app first
i2g init --preset laravel --name shop           # applies the latest tagged kit
```

Until the CLI is available, you can apply it by hand: copy `template/` into the project root,
replace every `{{placeholder}}` with the values from your preset, append
`.gitignore.append` to `.gitignore`, and add the `CLAUDE.md` block below any existing content.

## Repository layout

```text
.
├── kit.toml          Manifest: how each file is applied, and the placeholder list
├── KIT_FORMAT.md     The manifest format: the contract with the i2g CLI
├── KIT_VERSION       Current version (matches the git tag)
├── presets/          Stack values: laravel.preset, rust.preset, node.preset
├── template/         Everything copied into a project (see below)
├── CHANGELOG.md
└── LICENSE
```

## What a project gets

| Path | Purpose | Kind |
|------|---------|------|
| `CLAUDE.md` | Root agent instructions, always loaded: story-first workflow, TDD rules, when to ask, commands, commits | Living |
| `CLAUDE.local.md.example` | Template for personal, git-ignored notes | - |
| `.claude/settings.json` | Denies agent access to `.env` and CI workflow files; turns on the hooks | Living |
| `.claude/hooks/` | `guard-story-paths.sh` blocks edits to the story's `do-not-touch` paths; `after-edit.sh` formats edited files | - |
| `.claude/rules/testing.md` | Loads only when tests are touched: scenario IDs in test names | Living |
| `.claude/skills/` | `/start-story`, `/review-story`, `/finish-story` | - |
| `docs/intent.md` | Problem, outcome, success measures. No technology | Living |
| `docs/architecture.md` | Module map, owners, how modules talk, cross-cutting rules | Living |
| `docs/workflow.md` | Phases, Definition of Ready, build loop, Definition of Done | Living |
| `docs/adr/` | MADR template, ADR-0001, and the index agents read first | Permanent |
| `docs/templates/` | Per-module `CLAUDE.md`, `SPEC.md`, `contract.md`, and a path-rule template | - |
| `features/` | One temporary folder per story; `_done/` archive | Temporary |
| `scripts/` | Traceability and story-boundary checks, used by CI | - |
| `.github/` | Pull request template and the I2G checks workflow | - |

## Placeholder conventions

| Syntax | Filled by | When |
|--------|-----------|------|
| `{{snake_case}}` | The CLI, from the preset (list in `kit.toml`) | At install |
| `<!-- TODO: ... -->` | A person | Once, during setup |
| `<Angle brackets>` | A person | Every time a template is copied |

## Adding a stack

Add `presets/<name>.preset` defining every placeholder marked `source = "preset"` in
`kit.toml`, then release a new MINOR version.

## Releasing

1. Change content; keep within KIT_FORMAT.md (or bump `schema` / `min_cli` if not).
2. Update `KIT_VERSION` and `CHANGELOG.md`.
3. Merge to `main` through a reviewed pull request.
4. Tag: `git tag v1.1.0 && git push origin v1.1.0`. Projects pick it up with `i2g upgrade`.

The kit contains hooks and skills that run on every developer's machine, so treat changes
here like code: protect `main`, require review, and only tag reviewed commits.

## Limits

- Hooks and check scripts are bash for now (macOS, Linux; WSL or Git Bash on Windows) until the
  CLI's `i2g hook` and `i2g check` commands replace them.
- Hooks and skills are Claude Code features. The documents and method work with any agent.
