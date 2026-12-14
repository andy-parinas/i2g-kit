# Intent to Green (I2G) kit

A delivery framework for agentic development. Humans own the why and the what, AI coding
agents do most of the how, and tests are the contract between them:

Intent -> Spec -> Plan -> Scenarios -> Red/Green/Refactor -> Review -> Release and learn

This repository holds the files a project needs (`template/`), stack presets, a manifest,
and `apply.sh`, a setup script that installs the kit into a project.

---

## Quick start

Your project directory must already exist (created by your framework's installer or by hand).

**Run these commands outside your project**, from the folder that contains it. The kit is
cloned next to your project, never inside it, so it can't end up in your project's git:

```text
projects/            ← run the commands here
├── i2g-kit/         ← the kit (cloned in step 1, deleted after step 2)
└── <project-dir>/   ← your existing project
```

```bash
cd projects                                                               # the folder that contains your project
git clone --depth 1 --branch <version> <kit-url> i2g-kit                  # 1. get a tagged kit release
./i2g-kit/apply.sh <project-dir> --preset <preset> --name <project-name>  # 2. install the kit
```

Already inside your project root? Clone the kit one level up instead, and use `.` as the
project directory:

```bash
git clone --depth 1 --branch <version> <kit-url> ../i2g-kit
../i2g-kit/apply.sh . --preset <preset> --name <project-name>
```

After installing, delete the `i2g-kit` folder. Your project only needs the files the script
copied in.

| Value            | Meaning                                                       | Example                              |
| ---------------- | ------------------------------------------------------------- | ------------------------------------ |
| `<version>`      | A release tag of this repository                              | `v1.0.0`                             |
| `<kit-url>`      | This repository's clone URL                                   | `https://github.com/you/i2g-kit.git` |
| `<project-dir>`  | Path to your existing project                                 | `../shop`                            |
| `<preset>`       | Your stack: a file name in `presets/` without `.preset`       | `laravel`, `rust`, `node`            |
| `<project-name>` | Name used in the docs (optional; defaults to the folder name) | `shop`                               |

Then follow the "Next steps" the script prints.

---

## Using `apply.sh`

### Before you run it

- **Scaffold the app first.** Run `laravel new`, `cargo new` or `npm create` before applying
  the kit. The script adds to an existing project; it never creates the app.
- **Commit the scaffold.** Then `git diff` afterwards shows exactly what the kit added.
- **Use a tagged release** of this repository (step 1 above), not `main`, so you know which
  version you installed.
- **Keep the kit outside the project.** Clone it next to your project, not inside it. The
  script can be run from any folder; `<project-dir>` can be a relative or full path.
- **You need bash.** macOS and Linux have it. On Windows, use WSL or Git Bash.

### Command

```text
./apply.sh <project-dir> --preset <name> [--name <project-name>] [--dry-run]
```

| Option                  | Required | What it does                                                              |
| ----------------------- | -------- | ------------------------------------------------------------------------- |
| `<project-dir>`         | Yes      | Path to the scaffolded project, e.g. `shop` or `../shop`                  |
| `--preset <name>`       | Yes      | Stack values to use: `laravel`, `rust` or `node` (any file in `presets/`) |
| `--name <project-name>` | No       | Project name written into the docs. Defaults to the folder name           |
| `--dry-run`             | No       | Shows what would happen without changing anything                         |

### Examples

```bash
# Laravel app in ./shop
./i2g-kit/apply.sh shop --preset laravel --name shop

# Rust workspace, preview first
./i2g-kit/apply.sh ../invoicer --preset rust --dry-run
./i2g-kit/apply.sh ../invoicer --preset rust

# Node/TypeScript app, name taken from the folder
./i2g-kit/apply.sh ./web --preset node
```

### What it does

1. **Reads the preset** (`presets/<name>.preset`) and adds four values of its own: project
   name, kit version, today's date and the preset name.
2. **Copies every file in `template/`** into the project and replaces each `{{placeholder}}`
   with its value.
3. **Never overwrites.** For files that already exist:

    | File                    | What happens                                                                                                                                                                                         |
    | ----------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
    | `CLAUDE.md`             | The I2G section (between `<!-- i2g:start -->` and `<!-- i2g:end -->`) is **added at the end**. Existing content, e.g. from Laravel Boost, is kept. If the section is already there, nothing changes. |
    | `.gitignore`            | Missing lines are added: `CLAUDE.local.md`, `.claude/settings.local.json`, `.claude/active-story`                                                                                                    |
    | `.claude/settings.json` | **Skipped.** The script tells you to merge the kit's hooks and deny rules in by hand                                                                                                                 |
    | Any other existing file | Skipped and listed in the report                                                                                                                                                                     |

4. **Keeps scripts executable** (`.claude/hooks/*.sh`, `i2g/checks/*.sh`).
5. **Records the install** in `.i2g-kit`: kit version, preset and date.
6. **Checks its work.** If any `{{placeholder}}` is left unfilled, it lists the files.
7. **Prints a report and next steps.**

Running it a second time changes nothing.

### Example output

```text
Intent to Green kit 1.0.0 applied to /home/you/shop (preset: laravel)
  created:  29 files
  appended: CLAUDE.md
  appended: .gitignore: CLAUDE.local.md
  appended: .gitignore: .claude/settings.local.json
  appended: .gitignore: .claude/active-story

Next steps:
  1. Fill in docs/intent.md and get it approved (no code before this).
  2. Complete the TODOs in docs/architecture.md and docs/adr/0001-*.md.
  3. For each module, copy docs/templates/module-*.md and contract.md into app/Modules/<Module>/.
  4. Commit, then in Claude Code run /hooks to confirm the hooks loaded.
  5. Write your first story from i2g/stories/_template/ and run /start-story <ID>.
```

### After running it

1. Read the report. Merge anything it skipped that you want (especially `settings.json`).
2. Review the changes with `git diff` and `git status`.
3. Open Claude Code in the project and run `/hooks`. You should see `guard-story-paths.sh`
   and `after-edit.sh`.
4. Commit: `git commit -m "Apply Intent to Green kit 1.0.0"`.
5. Start Phase 1: write `docs/intent.md`.

### If something goes wrong

| Message or problem                            | Cause                                       | Fix                                                                               |
| --------------------------------------------- | ------------------------------------------- | --------------------------------------------------------------------------------- |
| `Project directory not found`                 | Wrong path, or the app isn't scaffolded yet | Scaffold first; check the path                                                    |
| `Unknown preset`                              | No such file in `presets/`                  | Use one listed in the usage message, or add a preset                              |
| `WARNING: unfilled placeholders remain`       | The preset is missing a value               | Add the missing key to the preset and run again, or fill the listed files by hand |
| `NOTE: .claude/settings.json already existed` | Your project had its own settings           | Copy the kit's `permissions.deny` and `hooks` entries into it by hand             |
| `/hooks` shows nothing in Claude Code         | Settings not merged, or JSON error          | Merge as above; check the JSON is valid; restart Claude Code                      |
| Hook error "permission denied"                | Scripts lost their executable bit           | `chmod +x .claude/hooks/*.sh i2g/checks/*.sh`                                    |
| `Permission denied` running `apply.sh`        | Executable bit lost in download             | Run it as `bash ./i2g-kit/apply.sh ...`                                           |

---

## Upgrading a project to a newer kit

`apply.sh` installs; it doesn't upgrade files that already exist. To move a project from, say,
1.0.0 to 1.1.0:

1. Read the new version's entry in `CHANGELOG.md`.
2. See what changed: `git diff v1.0.0 v1.1.0 -- template/ presets/` in this repository, or
   GitHub's compare view `<kit-url>/compare/v1.0.0...v1.1.0`.
3. Run the new `apply.sh` on the project. It adds any **new** files and leaves existing ones
   alone.
4. Apply changes to **existing** files by hand. For `CLAUDE.md`, replace everything between
   the `i2g:start` and `i2g:end` markers with the new section.
5. Update `version` in the project's `.i2g-kit` and commit.

### From 1.x to 2.0.0

2.0.0 moves `features/` to `i2g/stories/` and `scripts/` to `i2g/checks/`. In the project:

```bash
mkdir -p i2g
git mv features i2g/stories
git mv scripts i2g/checks
```

Then update the files that refer to those paths: the I2G block in `CLAUDE.md`,
`.claude/hooks/lib.sh`, `.claude/hooks/guard-story-paths.sh`, `.claude/rules/testing.md`,
`.claude/skills/*/SKILL.md`, `.github/workflows/i2g-checks.yml`,
`.github/pull_request_template.md`, `docs/workflow.md`, `i2g/stories/README.md` and
`i2g/checks/*.sh`. Easiest is to apply 2.0.0 to an empty folder with the same preset, so the
placeholders are filled, and copy those files from there. If you changed any of them, apply the
diff by hand.

```bash
mkdir /tmp/i2g-fresh && ./i2g-kit/apply.sh /tmp/i2g-fresh --preset <preset> --name <project-name>
```

Review changes under `.claude/hooks/`, `.claude/skills/` and `.claude/settings.json` with
extra care: they run on every developer's machine.

---

## Repository layout

```text
.
├── apply.sh          Setup script: installs template/ into a project
├── kit.toml          Manifest: how each file is applied, and the placeholder list
├── KIT_FORMAT.md     The manifest format: the contract with tools that apply the kit
├── KIT_VERSION       Current version (matches the git tag)
├── presets/          Stack values: laravel.preset, rust.preset, node.preset
├── template/         Everything copied into a project (see below)
├── tests/run.sh      Self-test: applies every preset to throwaway projects
├── CHANGELOG.md
└── LICENSE
```

## What a project gets

| Path                       | Purpose                                                                                                       | Kind      |
| -------------------------- | ------------------------------------------------------------------------------------------------------------- | --------- |
| `CLAUDE.md`                | Root agent instructions, always loaded: story-first workflow, TDD rules, when to ask, commands, commits       | Living    |
| `CLAUDE.local.md.example`  | Template for personal, git-ignored notes                                                                      | -         |
| `.claude/settings.json`    | Denies agent access to `.env` and CI workflow files; turns on the hooks                                       | Living    |
| `.claude/hooks/`           | `guard-story-paths.sh` blocks edits to the story's `do-not-touch` paths; `after-edit.sh` formats edited files | -         |
| `.claude/rules/testing.md` | Loads only when tests are touched: scenario IDs in test names                                                 | Living    |
| `.claude/skills/`          | `/start-story`, `/review-story`, `/finish-story`                                                              | -         |
| `docs/intent.md`           | Problem, outcome, success measures. No technology                                                             | Living    |
| `docs/architecture.md`     | Module map, owners, how modules talk, cross-cutting rules                                                     | Living    |
| `docs/workflow.md`         | Phases, Definition of Ready, build loop, Definition of Done                                                   | Living    |
| `docs/adr/`                | MADR template, ADR-0001, and the index agents read first                                                      | Permanent |
| `docs/templates/`          | Per-module `CLAUDE.md`, `SPEC.md`, `contract.md`, and a path-rule template                                    | -         |
| `i2g/stories/`             | One temporary folder per story; `_done/` archive                                                              | Temporary |
| `i2g/checks/`              | Traceability and story-boundary checks, used by CI                                                            | -         |
| `.github/`                 | Pull request template and the I2G checks workflow                                                             | -         |
| `.i2g-kit`                 | Which kit version and preset the project was set up with                                                      | -         |

`docs/` holds the project's own documents, which outlive the kit, so it stays at the root where
people expect it. The kit's own folders live under one visible `i2g/` folder and are named for
what they hold: `stories/` and `checks/`. Before 2.0.0 they were `features/` and `scripts/` at
the root, which could clash with a project's own `features/` (the Cucumber and Behat default)
or `scripts/` (common in Node projects).

## Placeholder conventions

| Syntax               | Filled by                                             | When                                                 |
| -------------------- | ----------------------------------------------------- | ---------------------------------------------------- |
| `{{snake_case}}`     | `apply.sh`, from the preset (full list in `kit.toml`) | At install                                           |
| `<!-- TODO: ... -->` | A person                                              | Once, during setup                                   |
| `<Angle brackets>`   | A person                                              | Every time a template is copied (story, ADR, module) |

## Adding a stack

1. Copy an existing preset, e.g. `presets/laravel.preset` to `presets/python.preset`.
2. Set every value: stack, package manager, modules folder, tests folder, and the test, lint
   and format commands. Every placeholder marked `source = "preset"` in `kit.toml` must be there.
3. Run `tests/run.sh`; it tests every preset automatically.
4. Release a new MINOR version.

## Developing and releasing the kit

1. Change content; keep within `KIT_FORMAT.md` (or bump `schema` / `min_cli` if not).
2. Run `tests/run.sh`. It must pass (it needs git; rustfmt is optional).
3. Update `KIT_VERSION` and `CHANGELOG.md`.
4. Merge to `main` through a reviewed pull request.
5. Tag the release: `git tag -a v1.1.0 -m "Intent to Green kit 1.1.0"` and
   `git push origin v1.1.0`.

The kit contains hooks and skills that run on every developer's machine, so treat changes
here like code: protect `main`, require review, and only tag reviewed commits. Never move or
reuse a tag; fix mistakes with a new version.

## Limits

- `apply.sh`, the hooks and the check scripts need bash (macOS, Linux; WSL or Git Bash on
  Windows).
- `apply.sh` follows the rules in `kit.toml` but doesn't read the file. If you add a
  `[[files]]` rule with a new strategy, update `apply.sh` to match.
- `apply.sh` installs but doesn't upgrade existing files; see "Upgrading a project".
- Hooks and skills are Claude Code features. The documents and method work with any agent.
