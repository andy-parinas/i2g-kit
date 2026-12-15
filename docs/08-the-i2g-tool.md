# Intent to Green: The i2g tool

**Intent to Green** is the process. **i2g** is the tool that makes it easier to follow. This
document explains what i2g installs, how each part supports the process, and how to use it day
to day.

Documents 01 to 07 describe the process without naming any tool. This is the only document that
does. i2g is built around **Claude Code**: its instruction files, rules, hooks and skills. The
documents, templates and checks work with any agent; the skills and hooks are specific to Claude
Code.

> **Version note.** This document describes the i2g kit 2.x layout (`stories/`, `checks/`).
> Items marked **(planned)** are part of the process in documents 01 to 06 but aren't in the
> kit yet. They're listed together in section 10.

---

## 1. What i2g is

i2g is a **kit**: a set of files and a setup script, kept in its own repository and released
with version tags (`v2.0.0`, `v2.1.0`...).

| Part | What it is |
|------|------------|
| **Template** | The files every project gets: agent instructions, document templates, skills, hooks, checks |
| **Presets** | The values for each stack: Laravel, Rust, Node. One small file each |
| **`apply.sh`** | The setup script that copies the template into a project and fills in the preset values |
| **`kit.toml`** | A manifest describing how each file is installed |

In harness engineering terms, the kit is the **user harness** around the agent: the instructions,
rules, checks and settings a team controls, as opposed to what's built into the agent itself.

A future `i2g` command-line tool (written in Rust) will do what `apply.sh` does, plus upgrades
and daily helpers. Until then, `apply.sh` and the skills cover setup and the story loop.

---

## 2. Installing i2g in a project

Scaffold your app first, then run `apply.sh` from **outside** the project, from the folder that
contains it:

```text
projects/             ← run the commands here
├── i2g-kit/          ← the kit (delete it after installing)
└── blog/             ← your existing project
```

```bash
git clone --depth 1 --branch v2.0.0 <kit-url> i2g-kit
./i2g-kit/apply.sh blog --preset laravel --name blog
```

`apply.sh` never overwrites a file. It adds the I2G block to an existing `CLAUDE.md` (for example
one written by Laravel Boost), adds missing lines to `.gitignore`, skips anything else that
exists and tells you, and records the kit version in `.i2g-kit`. Use `--dry-run` to preview. The
kit's README has the full details.

After installing:

1. Run `/hooks` in Claude Code: the two i2g hooks should be listed.
2. Run `/context all`: the instruction files should be listed under memory.
3. Commit: *"Apply Intent to Green kit 2.0.0"*.

---

## 3. What gets installed, and what it's for

| File or folder | Process concept | Document |
|----------------|-----------------|----------|
| `CLAUDE.md` (I2G block) | General working rules for the agent | 04 §2, 05 Step 1.2 |
| `AGENTS.md` + one-line `CLAUDE.md` pointer **(planned)** | The same rules, readable by any agent | 05 Step 1.2 |
| `CLAUDE.local.md.example` | Personal, uncommitted notes | — |
| `docs/workflow.md` | Stages, Definition of Ready, Definition of Done | 03, 05 Step 1.3 |
| `docs/intent.md` | The Intent (single file in 2.x) | 03 Stage 1 |
| `docs/product.md` and `docs/intents/` with `_template.md` and `_done/` **(planned)** | Product description and one Intent per goal | 01, 03 Stage 1 |
| `docs/architecture.md` | Parts, owners, how they talk | 03 Stage 2 |
| `docs/adr/` with index and template | Decision records | 03 Stage 2 |
| `docs/templates/` | Part spec, contract, part rules, path rule | 05 Step 4.2 |
| `docs/known-issues.md` **(planned)** | Bugs and failing tests found along the way | 06 Step 2.1 |
| `stories/_template/`, `stories/_done/` | Story card and scenarios; archive | 03 Stage 4 |
| `.claude/rules/` | Path-scoped rules: load only when matching files are touched | 04 §5 (level 2) |
| `.claude/skills/` | `/start-story`, `/review-story`, `/finish-story` | Section 5 |
| `.claude/hooks/` | Do-not-touch guard; format after each edit | Section 6 |
| `.claude/settings.json` | Denied paths (secrets, CI) and hook settings | 07 §9 |
| `checks/` | Traceability and story-boundary checks | Section 6 |
| `.github/` | Pull request template; workflow running the checks | 07 §4 |
| `.i2g-kit` | Kit version and preset used | Section 8 |

---

## 4. How i2g supports each stage

| Stage | What i2g provides | What's still done by people |
|-------|-------------------|-----------------------------|
| **1. Intent** | The Intent template; the agent's rules say never to write an Intent, only question it | Writing it; approving it |
| **2. Spec** | Templates for part spec, contract, part rules and decision records; the ADR index | Deciding parts and decisions; approving rules |
| **3. Plan** | — | Ordering stories |
| **4. Scenarios** | Story card and scenarios templates; `/start-story` checks the Definition of Ready | Approving scenarios |
| **5. Build loop** | `/start-story` writes the first failing test; the agent rules enforce one scenario at a time and never changing a test; the do-not-touch guard; formatting after each edit | Approving each test; answering stops |
| **Review** | Traceability and boundary checks; `/review-story` for the fresh-session review; pull request template | The person's review |
| **6. Release and learn** | `/finish-story` runs the Definition of Done and archives the story; `/close-intent` **(planned)** | Accepting; closing the Intent; the retrospective |

---

## 5. The skills

Skills are reusable instructions you start with a slash command in Claude Code. They turn the
prompts in document 04 into one step each.

### `/start-story <ID>`

1. Finds `stories/<ID>-*/story.md`; stops if it doesn't exist.
2. Offers to create and switch to the branch `story/<ID>`.
3. Writes the ID to `.claude/active-story`, which switches on the do-not-touch guard.
4. Checks the Definition of Ready in `docs/workflow.md`; stops if anything is missing.
5. Reads only the story's Read list and the part's rules.
6. Summarises the story, its rules and scenarios.
7. Writes the test for the first scenario without one, runs it to show it fails, and **stops for
   your approval**.

### `/review-story <ID>`

Run it in a **new** Claude Code session, so the reviewer hasn't seen the build. It reads the
story, scenarios, part spec and listed decisions, runs both checks, reads the change, and
reports: scenarios without tests, behaviour no scenario asks for, rule or decision violations,
changed or deleted tests, and needless complexity. It changes nothing.

### `/finish-story <ID>`

Runs the checks and the full test suite, goes through the Definition of Done, asks whether a
rule changed or a decision was made (and drafts what's missing), then moves the story folder to
`stories/_done/` and switches the guard off. It doesn't merge or push.

### Planned skills

| Skill | Would do |
|-------|----------|
| `/review-intent <key>` | The agent-as-critic review of an Intent, with the "don't rewrite" rule built in |
| `/close-intent <key>` | Gather the Intent's stories and tests, draft the result for the product owner to check |

---

## 6. The guardrails i2g adds

i2g turns the guardrail ladder from document 04 into real files and checks:

| Level | Process guardrail | In i2g |
|-------|-------------------|--------|
| 1 | General working rules | The I2G block in `CLAUDE.md` (or `AGENTS.md`, planned) |
| 2 | Part rules | A part's rules file, plus path rules in `.claude/rules/` that load only when matching files are touched |
| 3 | Story card boundaries | The `Read:` and `Don't touch:` lines, which the hook and checks read |
| 4 | Automatic checks | `checks/check-traceability.sh` (every scenario has a test); `checks/check-story-paths.sh` (nothing in a do-not-touch area changed); a check that no existing test was changed **(planned)**; all run in CI on each pull request |
| 5 | Blocking settings | The **guard hook** blocks the agent's edits to the active story's do-not-touch paths; `settings.json` denies reading `.env` files and editing CI workflows |
| 6 | Tests | Your tests, one per scenario, named with the scenario ID |

### Things to know about the guardrails

- **Instructions guide; hooks, checks and tests enforce.** Claude Code treats its instruction
  files as context, not as rules it can't break. Anything that must never happen belongs at
  level 4, 5 or 6.
- **The guard hook watches the agent's file edits.** Changes made through shell commands get past
  it, which is why `check-story-paths.sh` also runs in CI.
- **`.claude/active-story` must be cleared** when a story ends (`/finish-story` does this), or the
  old story's do-not-touch paths keep blocking edits.
- **The hooks and checks are bash scripts.** They run on macOS and Linux, and on Windows through
  WSL or Git Bash.

---

## 7. A story with i2g, start to finish

The blog, story COM-001 from document 06:

```text
git checkout -b story/COM-001              Create the story branch
/start-story COM-001                       Ready check, context, summary, first failing test
  → approve the test
"Make COM-001.1 pass with the simplest code. Don't change any test."
"Tidy the code with tests green."
"Commit with 'COM-001.1: hold comments with links'."
  … repeat for COM-001.2 to .4 …
checks/check-traceability.sh COM-001       Every scenario has a test
BASE_REF=main checks/check-story-paths.sh COM-001   Nothing outside the story changed
/review-story COM-001                      In a NEW session: independent review
  → fix findings, push, open a pull request (template filled in)
  → CI runs both checks; a second developer reviews
/finish-story COM-001                      Definition of Done, archive, guard off
  → merge and release
```

---

## 8. Claude Code details worth knowing

### Instruction files

- Claude Code reads **`CLAUDE.md`** in the project and the folders above it at the start of a
  session, and a `CLAUDE.md` in a sub-folder when it first works in that folder. Nested files add
  to the root one; they don't replace it. If two contradict each other, Claude may follow either,
  so part rules should only add, never contradict.
- **`AGENTS.md`:** recent versions of Claude Code can read `AGENTS.md`, but by default only when
  there's no `CLAUDE.md` or `CLAUDE.local.md` in the working folder or above it. A `CLAUDE.md`
  written by another tool, or a developer's personal `CLAUDE.local.md`, stops `AGENTS.md` from
  being read. The reliable set-up **(planned for the kit)**: keep all rules in `AGENTS.md`, and
  put a one-line `CLAUDE.md` next to it that imports it with `@AGENTS.md`. Do the same in each
  part's folder.
- **Path rules** in `.claude/rules/` with a `paths:` list load only when Claude reads or edits a
  matching file. Use them for rules that apply across many files, like "money is always in
  cents".
- Keep each instruction file short (well under 200 lines). Long files are followed less closely.

### Useful commands

| Command | Use it to |
|---------|-----------|
| `/hooks` | Confirm the i2g hooks are loaded |
| `/context all` | See which instruction and rule files loaded in this session |
| `/doctor prompt-audit` | Find conflicting or outdated instructions (useful at the monthly rules clean-up) |

### Checking the agent reads the rules

Start a session and ask: *"Summarise the I2G rules you've been given in five bullets."* If the
answer doesn't match your instruction files, they aren't loading; check `/context all`.

---

## 9. Keeping the kit up to date

The kit is released with tags. A project records which version it started from in `.i2g-kit`.
`apply.sh` installs; it doesn't upgrade files that already exist.

**To upgrade a project:**

1. Read the new version's entry in the kit's `CHANGELOG.md`.
2. See what changed: the kit repository's compare view between your version and the new one,
   looking at `template/` and `presets/`.
3. Run the new `apply.sh` on the project. It adds new files and leaves existing ones alone.
4. Apply changes to existing files by hand. For `CLAUDE.md`, replace everything between the
   `i2g:start` and `i2g:end` markers with the new block.
5. Review anything changed in `.claude/` with extra care: hooks and skills run on every
   developer's machine.
6. Update `.i2g-kit` and commit: *"Upgrade Intent to Green kit to 2.1.0"*.

**For the kit itself:** treat it like code. Protect its main branch, review every change, run
`tests/run.sh` before releasing, and never move or reuse a tag.

---

## 10. Planned changes to the kit

To match documents 01 to 06, the kit needs these changes. Until they're in, follow the documents
and make the files by hand.

| Change | Documents |
|--------|-----------|
| Rules in `AGENTS.md`, with a one-line `CLAUDE.md` pointer (root and each part) | 05 Step 1.2, this doc §8 |
| `docs/product.md` and `docs/intents/` (`_template.md`, `_done/`) instead of `docs/intent.md` | 01, 03 Stage 1 |
| Intent template with key, status, Changes and Result | 03 Stage 1, 05 Appendix A |
| `Intent:` and `Ticket:` lines on the story card; the Ready check confirms the Intent is approved | 03 Stage 4, 06 Step 6.2 |
| Agent rules: never write an Intent, list options for decisions, read the linked Intent when drafting rules | 05 Step 1.2 |
| `CONTRACT.md` naming for part contracts | 05 Appendix F |
| `docs/known-issues.md` template and the characterisation story template | 06 Appendix H and I |
| "Working in existing code" section for the agent rules | 06 Step 2.2 |
| A check that fails if an existing test was changed or deleted | 04 §5 |
| `/review-intent` and `/close-intent` skills; `/review-story` also checks the change against the Intent | 03 Stages 1 and 6 |
| `docs/agent-log.md` for the slip log | 05 Step 6.4, 07 §5 |

The future Rust `i2g` command-line tool will add `i2g init`, `i2g new-story`, `i2g new-adr`,
`i2g check`, cross-platform hooks, and `i2g upgrade`, removing the bash requirement.
