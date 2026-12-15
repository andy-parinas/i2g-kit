# Intent to Green: New projects (greenfield)

This is a step-by-step guide to starting a brand-new project with Intent to Green and an AI
agent. Each step says **what to do**, **which files to create**, **what to put in them** and
**what to ask the agent**. You can follow it from top to bottom on a real project.

Documents 03 and 04 explain *why* each step works the way it does. This document tells you
*what to do*. Every template you need is included at the end (Appendix), so you don't have to
look anything up while you work.

The example is a team blog, built from nothing. The IDs used here (BLOG-10, POST-001 and so on)
belong to this example and are separate from the worked example in document 02.

---

## The shape of the start

```text
Step 1          Step 2           Step 3            Step 4              Step 5              Step 6
Team and     →  Documents     →  First Intent   →  First shape of   →  Walking         →  Story by story
agent rules     set up           approved          the system          skeleton live       and closing the Intent
(day 1)         (day 1)          (days 2–3)        (days 3–4)          (days 4–5)          (week 2 onwards)
```

The aim is a **small, real, released and tested slice within the first week**, built exactly
the way every later story will be built.

---

## Step 1: Set up the team and the agent's rules

### 1.1 Decide the roles

**Do this:** choose a person for each role and write their names at the top of
`docs/workflow.md` (created in 1.3).

| Role | Does | Blog example |
|------|------|--------------|
| **Product owner** | Writes and approves Intents; orders stories; accepts finished work | Ana (editor) |
| **Technical lead** | Decides the parts and the founding decisions; approves the spec | Sam |
| **Part owners** | Own each part's rules and contract (added as parts appear) | Maya (Posts) |
| **Developers** | Work with the agent through the build loop; review each other's work | The team |

In a small team, one person may hold several roles. One rule always applies: **nobody approves
their own work**. Whoever directed the agent on a story is not its final reviewer.

### 1.2 Create the agent's general working rules

These are the agent's standing instructions. It must read them at the start of **every**
session, because it remembers nothing between sessions (document 04).

**Do this:**

1. Create a file called `AGENTS.md` in the project's root folder. Many agents read this file
   automatically at the start of each session.
2. Paste in the rules below, then change the parts in angle brackets.
3. **If your agent reads a different file name**, create that file too, next to `AGENTS.md`,
   containing only a line that tells the agent to read `AGENTS.md` (most agents support a line
   that imports or points to another file). Keep every rule in `AGENTS.md`; the other file is
   only a pointer. This matters because some agents read their own file **instead of**
   `AGENTS.md` whenever their own file exists, for example when another tool has already
   created it.
4. **If your agent doesn't read any file automatically**, start every session with:
   *"Read AGENTS.md before doing anything else."*
5. **Check it works:** start a session and ask *"What are the rules in AGENTS.md?"* If the
   answer doesn't match the file, the agent isn't reading it; fix step 3 or 4.

```text
# How we work (Intent to Green)

Product: <name>. Where things are: docs/product.md, docs/architecture.md, docs/workflow.md.

## Before any task
- You will be given a story ID (e.g. POST-001). Read stories/<ID>-*/story.md first.
- Read only the documents on the story's Read list, plus the rules file in the part you work in.
- Never change anything listed under "Don't touch" on the story card.
- Never contradict an accepted decision record in docs/adr/. If one seems wrong, stop and ask.

## The build loop
- One scenario at a time: red, green, refactor, commit.
- Put the scenario ID in each test's name, e.g. "POST-001.1".
- Never change, skip or delete an approved test. If a test looks wrong, stop and ask.
- Build only what the current scenario asks for.

## Ask before you
- Add a dependency
- Change how data is stored
- Work outside the story's part
Stop and report after three failed attempts at the same step.

## Intents and decisions
- Never write or rewrite an Intent. When asked to review one, ask questions only.
- When asked about a decision, list options with pros and cons. The person decides.

## Commits
- Commit messages start with the scenario ID: "POST-001.1: <what changed>".

## Commands
- Run all tests:  <command>
- Run one part's tests: <command>
- Check quality (lint, analysis, formatting): <command>
```

Keep this file short. It will grow from your retrospectives (Step 6.4); add only what
experience shows you need.

### 1.3 Agree what "Ready" and "Done" mean

The Definition of Ready decides when a story may be built. The Definition of Done decides when
it's finished. Agree them **before** the first story, so nobody argues about them during it.
Document 03 explains each item.

**Do this:** create `docs/workflow.md` with the content below. Walk through it together as a
team, change anything you disagree with, and treat the result as agreed.

```text
# How we deliver

Product owner: <name>     Technical lead: <name>
Part owners: <part>: <name>, ...

## Stages
1 Intent → 2 Spec → 3 Plan → 4 Scenarios → 5 Build loop → 6 Release and learn
Details: Intent to Green documents 01 and 03.

## Definition of Ready (a story may be built when)
- [ ] The story names its Intent, and that Intent is Approved or In delivery
- [ ] The story traces to at least one Business Rule (BR)
- [ ] Scenarios include at least one thing that must not happen, and the boundaries
- [ ] Scenarios are approved by the product owner and technical lead
- [ ] The story card lists what to read and what not to touch
- [ ] Dependencies are done
- [ ] The story fits in one session; if not, split it

## Definition of Done (a story is finished when)
- [ ] Every scenario has a passing test
- [ ] No change touches a "Don't touch" area
- [ ] The full test suite and quality checks pass
- [ ] Reviewed by a fresh agent session and approved by a second person
- [ ] The part's spec is updated if a Business Rule (BR) changed
- [ ] A decision record is written if a decision with real alternatives was made
- [ ] The product owner has tried it and accepted it
- [ ] The story folder is moved to stories/_done/
```

---

## Step 2: Set up the documents

Create the whole structure on day one, even though most of it starts empty. Clear names tell
everyone, including the agent, where things go.

**Do this:** create these folders and files.

```text
AGENTS.md                      ← from Step 1.2
docs/
├── product.md                 ← one paragraph, below
├── workflow.md                ← from Step 1.3
├── architecture.md            ← one line for now, below
├── intents/
│   ├── _template.md           ← Appendix A
│   └── _done/                 ← empty
└── adr/
    ├── README.md              ← index table, below
    └── 0000-template.md       ← Appendix B
stories/
├── _template/
│   ├── story.md               ← Appendix C
│   └── scenarios.feature      ← Appendix D
└── _done/                     ← empty
```

**`docs/product.md`** starts as one paragraph. It always describes what the product is **now**,
never what it might become:

```text
# Team blog

A public blog where our team publishes articles for readers outside the company.

Active intents: (none yet)
```

**`docs/architecture.md`** starts as a single line: *"Parts: none yet. See Step 4."*

**`docs/adr/README.md`** is the index of decision records:

```text
# Decision records

| Number | Decision | Status | Parts |
|--------|----------|--------|-------|
```

Each part of the system will also get its own files, but only once that part exists (Step 4).

---

## Step 3: Write and approve the first Intent

### Keep the first goal small

The first Intent describes the **smallest useful product**, not the whole vision. A big first
Intent leads to a big first design, which is the most expensive thing to get wrong. Everything
else in the vision goes under "Out of scope", where each item waits to become a future Intent.

### Do this

1. **Pick a key and a name.** If the request came in as a ticket, use its key. Otherwise number
   your Intents, e.g. `BLOG-10`.
2. **Copy the template:** `docs/intents/_template.md` → `docs/intents/BLOG-10-read-articles.md`.
3. **The product owner writes it.** Not the agent. Fill in every line. Status: *Draft*.
4. **Ask the agent to review it:**
   > *"Review the Intent in docs/intents/BLOG-10-read-articles.md. Don't rewrite it. Ask me about
   > anything vague, missing or not measurable, and point out anything that describes a solution
   > instead of a problem."*
5. **Answer each question by editing the Intent yourself**, in your own words.
6. **Check the Intent gate** (below). If it passes, set the status to *Approved*.
7. **List it as active** in `docs/product.md`: `Active intents: BLOG-10`.

### The blog's first Intent

```text
Intent:  BLOG-10  Readers can read our articles
Status:  Approved

Problem:      Our team's articles live in shared documents that nobody outside the company
              can read.
Outcome:      Anyone can open the blog and read our articles. Authors can add new ones.
Users:        Readers (read), authors (add articles)

Success measures:
  1. A reader can open the blog and read the newest article without signing in.
  2. An author can add a new article and see it on the blog within 5 minutes of
     finishing writing it.

In scope:     A list of articles, reading one article, authors adding an article
Out of scope: Drafts, comments, search, author profiles, editing after publishing
Constraints:  Live within four weeks

Open questions:
  - Do authors need to sign in to add an article? (Ana: yes.)

Changes:      (none yet)
Result:       (filled in when closed)
```

The agent's review asked two questions that changed it: *"Measure 2 says 'in under 5 minutes'.
From when?"* (now "within 5 minutes of finishing writing") and *"Who can add an article?"* (now
answered as an open question).

### Intent gate

- [ ] The problem names who is affected and what goes wrong today
- [ ] There are 2 to 4 success measures, and each one can be checked
- [ ] Out of scope is written down
- [ ] No technology choices appear
- [ ] Open questions are answered or have an owner
- [ ] It's in `docs/intents/`, status *Approved*, and listed in `docs/product.md`

---

## Step 4: Design the first shape of the system

### 4.1 Choose the first parts

Choose parts for what the **first Intent** needs, not the whole vision. Adding a part later is
easy; redrawing parts that were split too early is expensive.

**Do this:**

1. Optionally, ask the agent for options:
   > *"Read Intent BLOG-10. Suggest how to split the system into the fewest parts that can deliver
   > it. For each, say what it would own. Don't decide."*
2. **The technical lead decides.** Give each part an owner.
3. **Write the parts into `docs/architecture.md`:**

```text
# Architecture

| Part     | Owns                                  | Uses (contracts only) | Owner |
|----------|---------------------------------------|-----------------------|-------|
| Posts    | Articles: title, text, publish date   | Accounts              | Maya  |
| Accounts | Authors and how they sign in          | -                     | Sam   |

Parts talk to each other only through their contracts (ADR-0002).
```

Comments, moderation and search get no part yet. They'll get one when an Intent needs them.

### 4.2 Create each part's files

Each part gets three files, kept in the folder where that part's code will live.

**Do this, for each part:**

1. Create the part's folder (for the blog: a `Posts` folder and an `Accounts` folder, wherever
   your code is organised).
2. Inside it, create:

| File | Holds | Template |
|------|-------|----------|
| `SPEC.md` | The part's data, Business Rules (BR) and interfaces | Appendix E |
| `CONTRACT.md` | What other parts may use, and nothing else | Appendix F |
| Part rules file | The agent's notes for working in this part | Appendix G |

3. **The part rules file:** call it `AGENTS.md`, like the general rules, so agents that read
   rules per folder pick it up when they work in that part. If you created a pointer file for
   your agent in Step 1.2, put the same pointer file in the part's folder too, pointing to that
   folder's `AGENTS.md`. If your agent doesn't read rules per folder at all, add the part's
   `AGENTS.md` to each story card's Read list instead.

### 4.3 Draft and approve the first Business Rules (BR)

**Do this:**

1. Ask the agent:
   > *"Read Intent BLOG-10 and docs/architecture.md. Draft numbered Business Rules for the Posts
   > and Accounts parts that together cover the Intent's success measures. One testable statement
   > per rule. Mark anything you had to assume."*
2. **Each part owner corrects and approves** the rules for their part, then puts them in the
   part's `SPEC.md`.
3. **Check coverage:** every success measure must be covered by at least one rule.

For the blog:

```text
Posts (Posts/SPEC.md)
  BR-POST-1  Readers see articles newest first.
  BR-POST-2  Reading an article shows its title, author, publish date and full text.
  BR-POST-3  Only a signed-in author can add an article.
  BR-POST-4  A new article appears to readers as soon as it is added.

Accounts (Accounts/SPEC.md)
  BR-ACC-1   An author signs in with an email address and a password.
  BR-ACC-2   Readers never need to sign in.
```

| Success measure | Covered by |
|-----------------|------------|
| 1. A reader reads the newest article without signing in | BR-POST-1, BR-POST-2, BR-ACC-2 |
| 2. An author adds an article and sees it within 5 minutes | BR-POST-3, BR-POST-4, BR-ACC-1 |

BR-POST-4 says articles appear immediately, because drafts are out of scope. When a later
Intent brings drafts, this rule changes, and its history stays clear.

### 4.4 Record the founding decisions

Some early choices are expensive to change later. Make each one deliberately and record it.
Only decide what the first Intent needs; "how search works" can wait for the search Intent.

Typical founding decisions for the blog:

| Number | Decision |
|--------|----------|
| ADR-0001 | Record decisions as decision records |
| ADR-0002 | Parts talk only through their contracts |
| ADR-0003 | Articles have a readable address based on their title |
| ADR-0004 | Article text uses a simple formatting language, not a rich editor |
| ADR-0005 | Only authors sign in; readers never do |
| ADR-0006 | One test environment and one live environment; every merge can be released |

**Do this, for each decision:**

1. Ask the agent for options:
   > *"We need to decide <the question>. List three or four options with their pros, cons and
   > costs. Don't recommend one."*
2. **The technical lead decides.**
3. Ask the agent to write it up:
   > *"We chose <option>. Write it up as decision record ADR-<number> using
   > docs/adr/0000-template.md, including what will enforce it and when to revisit it."*
4. **Check the record**, set its status to *Accepted*, and save it as
   `docs/adr/<number>-<short-title>.md`.
5. **Add a row** to `docs/adr/README.md`, e.g. `| 0003 | Articles have readable addresses | Accepted | Posts |`.
6. **Add the decision number** to the *Decisions* line of each affected part's `SPEC.md`.

### 4.5 Spec gate

- [ ] Every part has an owner, a `SPEC.md`, a `CONTRACT.md` and a part rules file
- [ ] Every Business Rule (BR) is numbered and testable on its own
- [ ] Every success measure in BLOG-10 is covered by at least one Business Rule (BR)
- [ ] Every founding decision has an accepted record, listed in the index
- [ ] The technical lead and each part owner approve

---

## Step 5: Build the walking skeleton

The **walking skeleton** is the first story: the thinnest slice that works from end to end,
built and **released** exactly the way every later story will be. It isn't a prototype and it
isn't thrown away. Its job is to prove the whole process works before anything depends on it.

Pick the story that touches the most stages with the least behaviour. For the blog that's
reading, not writing: no sign-in, no forms, just articles visible to a reader.

### 5.1 Write the story

**Do this:**

1. **Copy the folder** `stories/_template/` → `stories/POST-001-newest-article/`.
2. **Fill in `story.md`:**

```text
POST-001  A reader sees the newest article on the home page
Intent:         BLOG-10
Part:           Posts
Business Rules: BR-POST-1, BR-POST-2
Depends on:     none

As a reader I want to see the newest article when I open the blog
so that I can start reading straight away.

Read:          Posts/SPEC.md, docs/adr/0002, docs/adr/0003
Don't touch:   the Accounts folder
```

3. **Ask the agent to draft the scenarios:**
   > *"Draft scenarios for POST-001 from BR-POST-1 and BR-POST-2 in Given / When / Then, in
   > stories/POST-001-newest-article/scenarios.feature. Include at least one thing that must not
   > happen and any boundary cases. Number them POST-001.1, POST-001.2 and so on. Don't write
   > tests or code."*
4. **The product owner and technical lead review them**, add anything missing, and approve.

```gherkin
Story: POST-001 A reader sees the newest article on the home page   (BR-POST-1, BR-POST-2)

  Scenario: POST-001.1 The newest article is shown first
    Given articles published on Monday and on Tuesday
    When a reader opens the home page
    Then the Tuesday article is shown first

  Scenario: POST-001.2 A reader can open an article
    Given an article called "Hello world"
    When a reader opens it from the home page
    Then they see its title, author, publish date and full text

  Scenario: POST-001.3 An empty blog says so
    Given no articles have been published
    When a reader opens the home page
    Then they see "No articles yet"
```

Articles are set up directly by the tests for now. Adding them through the blog comes in
POST-002, which needs Accounts.

5. **Check the Definition of Ready** in `docs/workflow.md`. All ticked? The story is *Ready*.
6. **Set BLOG-10's status to *In delivery*.**

### 5.2 Build it with the agent

**Do this:**

1. **Create a branch** named `story/POST-001`.
2. **Start a fresh agent session** and give it the story:
   > *"Work on story POST-001. Read its story card and only the documents on its Read list.
   > Summarise the scenarios and the rules they cover, then stop."*
3. **Check the summary.** Correct anything the agent misunderstood before going on.
4. **For each scenario, in order:**

   | Step | You say | You check |
   |------|---------|-----------|
   | Red | *"Write the test for POST-001.1, with the scenario ID in its name. Run it, show me that it fails and why, then stop."* | The test checks exactly the scenario; it fails because the feature is missing, not because of a mistake. Approve it |
   | Green | *"Make POST-001.1 pass with the simplest code. Don't change any test. Run the Posts tests and show me what you changed."* | The test is unchanged; the code does only what the scenario asks |
   | Refactor | *"With all tests passing, tidy the code you just wrote. No new behaviour. Run all the tests again."* | Everything still passes |
   | Commit | *"Commit with the message 'POST-001.1: show newest article first'."* | One commit per scenario |

   The first scenario takes longest, because it creates the first of everything: the first
   page, the first stored article, the first test. Later scenarios are quick.

5. **If the agent stops and asks**, make the decision it handed back (document 04, section 6).

### 5.3 Check, review and release

**Do this:**

1. **Run the two checks.** If you don't have a tool that does them automatically yet, do them
   by hand:
   - *Every scenario has a test:* search the tests for `POST-001.1`, `POST-001.2` and
     `POST-001.3`. Each must be found.
   - *Nothing outside the story changed:* list the files changed on the branch. None may be in
     the Accounts folder.
2. **Review in a fresh session:**
   > *"Review the changes on branch story/POST-001 against its scenarios, Posts/SPEC.md and the
   > decision records on its Read list. Report: scenarios with no test, behaviour no scenario asks
   > for, anything that breaks a rule or decision, any test that was changed or deleted, and code
   > more complicated than needed. Don't change anything."*
3. **Fix what's valid** with the agent, in the same loop.
4. **A second person reviews it**, reading every test line by line, and approves.
5. **Merge and release it** to the live environment. The walking skeleton is only finished when
   it's live, even if nobody is reading yet. Problems with releasing are far cheaper to find with
   one tiny story than with twenty.
6. **Tick the Definition of Done** in `docs/workflow.md`.
7. **Move the folder** `stories/POST-001-newest-article/` into `stories/_done/`.

**What the walking skeleton has proven:**

- [ ] The agent works from the general rules and a story card
- [ ] Scenarios become tests, and the tests drive the code
- [ ] The checks run and would catch problems
- [ ] A fresh-session review and a person's review both happened
- [ ] The change was released and is live
- [ ] Everyone has been through the loop once

---

## Step 6: Grow story by story

### 6.1 Plan the rest of the first Intent

**Do this:**

1. Ask the agent:
   > *"Read Intent BLOG-10 and the specs of Posts and Accounts. Propose the stories still needed
   > to meet BLOG-10's success measures. Each must be a change a user can see, fit in one
   > session, and list its Business Rules. Don't write scenarios yet."*
2. **The product owner orders them.** For the blog:

| Story | What it adds | Business Rules (BR) |
|-------|--------------|---------------------|
| POST-001 | Walking skeleton: newest article on the home page (done) | BR-POST-1, BR-POST-2 |
| ACC-001 | An author signs in | BR-ACC-1 |
| POST-002 | A signed-in author adds an article | BR-POST-3, BR-POST-4 |
| ACC-002 | Readers are never asked to sign in | BR-ACC-2 |

### 6.2 Deliver each story

**Do this, for each story:** repeat Step 5: write the story (5.1), build it (5.2), check,
review and release it (5.3).

### 6.3 Close the Intent

When all of BLOG-10's stories are live:

1. Ask the agent:
   > *"List the stories that served Intent BLOG-10 and the tests that prove each success
   > measure. Draft a result for the Intent. Don't change the Intent file."*
2. **The product owner checks each success measure on the live blog.** Only they decide whether
   the outcome was achieved.
3. **Write the result** at the bottom of the Intent, set the status to *Closed*:
   ```text
   Status:  Closed
   Result:  Achieved (2026-12-29). Both measures confirmed on the live blog.
            Stories: POST-001, ACC-001, POST-002, ACC-002.
   ```
4. **Move the file** into `docs/intents/_done/`. It's never edited again.
5. **Update `docs/product.md`** to describe what the blog does now, and list the next active
   Intent (for example drafts, BLOG-40).

### 6.4 Run the retrospective and tighten the guardrails

At the end of each iteration (every one or two weeks):

**Do this:**

1. **Keep a slip log** during the iteration, in `docs/agent-log.md`: one line each time the agent
   did something it shouldn't, or missed something:
   ```text
   2026-12-18  POST-002  Changed the sign-in page (Accounts) while adding the form   Person, during build
   ```
2. **At the retrospective, go through the log.** For anything that happened twice, add a
   guardrail:

   | The agent... | Add |
   |--------------|-----|
   | changed something outside the story | A clearer "Don't touch" on story cards, and a check |
   | built more than the scenario asked | A line in `AGENTS.md`: "Build only what the current scenario asks" |
   | missed an edge case | A rule for writing scenarios, e.g. "Every list gets an empty-list scenario" |
   | misunderstood a part | A note in that part's rules file |

3. **Add new parts only when a story needs them.** When an Intent first needs comments, create
   the Comments part then, with its owner and three files (Step 4.2). The same goes for
   decisions: record them when a story forces the choice.

---

## Common first-project mistakes

| Mistake | Why it hurts | Instead |
|---------|--------------|---------|
| **Designing everything up front** | Big early designs are built on guesses | Design for the first Intent only |
| **Too many parts too early** | Parts split before they're needed are usually split in the wrong place | Start with one or two; add one when a story needs it |
| **Skipping the walking skeleton** | Problems with testing, checks or releasing surface late | Ship one thin story end to end first |
| **Letting the agent write the first Intent** | The project's first goal becomes the agent's guess | The product owner writes it; the agent questions it |
| **"We'll add tests later"** | Later never comes, and the agent has no target | Test-first from the first scenario |
| **A first Intent that's the whole vision** | Nothing ships for weeks | Smallest useful product first; the rest waits in "out of scope" |
| **No release until the end** | Releasing is untested when it matters most | Release the walking skeleton, and every story after it |

---

## Day-one checklist

- [ ] Roles decided and written in `docs/workflow.md`
- [ ] `AGENTS.md` created with the general working rules (plus a pointer file if your agent
      reads a different file name), and checked that the agent reads it
- [ ] `docs/workflow.md` created; Definition of Ready and Done agreed as a team
- [ ] Document folders and templates created (Step 2)
- [ ] `docs/product.md` written (one paragraph)

## The first two weeks

| When | Goal | Done when |
|------|------|-----------|
| Day 1 | Steps 1 and 2 | Day-one checklist ticked |
| Days 2–3 | Step 3 | BLOG-10 is *Approved* and listed in `docs/product.md` |
| Days 3–4 | Step 4 | Spec gate passed; founding decisions recorded |
| Days 4–5 | Step 5 | POST-001 is live and in `stories/_done/` |
| End of week 1 | First retrospective | At least one lesson turned into a guardrail |
| Week 2 | Step 6 | Remaining stories released; BLOG-10 closed, or nearly |

The timings are a guide for a small team; adjust them to your pace.

---

## Appendix: templates to copy

### A. Intent: `docs/intents/_template.md`

```text
Intent:  <key>  <name>
Status:  Draft | Approved | In delivery | Closed

Problem:      <Who is affected, and how? What goes wrong today?>
Outcome:      <What changes for them when this is done?>
Users:        <Who uses it, and what each kind of user does>

Success measures (2 to 4):
  1. <Something observable that proves the outcome>
  2. <...>

In scope:     <Capabilities, in plain language>
Out of scope: <What we are deliberately not doing>
Constraints:  <Deadlines, budget, rules to comply with, systems we must work with>

Open questions:
  - <Anything unclear, with the answer once someone gives it>

Changes:      <Dated notes of small corrections made while in delivery>
Result:       <Filled in when closed: achieved, partly achieved or abandoned, and why>
```

### B. Decision record: `docs/adr/0000-template.md`

```text
ADR-<number>: <The decision, as a short statement>

Status:      Proposed | Accepted | Superseded by ADR-<number>
Date:        <date>
Decided by:  <names>
Parts:       <which parts it affects>

Context:     <The problem, and why it needs deciding now>
Options:     1. <...>
             2. <...>
Decision:    <The option chosen>
Because:     <Why, tied to what matters most>
Costs:       <What we give up, or must now take care of>
Enforced by: <A test, a check, or a rule that makes sure it's followed>
Revisit:     <What change in circumstances would reopen this decision>
```

### C. Story card: `stories/_template/story.md`

```text
<ID>  <Title>
Intent:         <Intent key, e.g. BLOG-10>
Part:           <the part this story changes>
Business Rules: <BR-...>
Depends on:     <stories that must be done first, or none>

As a <user> I want <behaviour> so that <outcome>.

Read:          <the exact documents the agent needs>
Don't touch:   <the parts or areas this story must not change>
```

### D. Scenarios: `stories/_template/scenarios.feature`

```gherkin
Story: <ID> <Title>   (<Business Rules covered>)

  Scenario: <ID>.1 <What should happen>
    Given <the starting situation>
    When <the action>
    Then <the observable result>

  Scenario: <ID>.2 <What must NOT happen>
    Given <...>
    When <...>
    Then <...>
```

### E. Part spec: `<part folder>/SPEC.md`

```text
Spec: <Part>
Owner:          <name>
Serves:         <Intent keys whose success measures these rules cover>

Data:           <The main things this part stores, and their key details>

Business Rules (BR):
  BR-<PART>-1   <One testable statement>
  BR-<PART>-2   <...>

Interfaces:     <What this part offers: actions, requests, events>
Constraints:    <Speed, security, accessibility and similar requirements>
Decisions:      <Decision records that apply to this part>
```

### F. Part contract: `<part folder>/CONTRACT.md`

```text
Contract: <Part>   (version 1)

Other parts may use only what is listed here.

Offers:     <each action or request, what it needs, and what it returns>
Promises:   <what other parts can rely on, e.g. "never returns a draft">
Events:     <anything this part announces, e.g. "article added">

Changing this contract in a way that breaks other parts needs a decision record.
```

### G. Part rules: `<part folder>/AGENTS.md` (plus a pointer file if your agent needs one, as in Step 1.2)

```text
# <Part> part

Owner: <name>. Rules: BR-<PART>-n in SPEC.md. Owns: <data>.

## Boundaries
- Other parts use this part only through CONTRACT.md.
- This part uses other parts only through their CONTRACT.md files: <list>.

## Things to know
- <Anything special about working in this part, e.g. "dates are always shown in the
  reader's time zone">

## Commands
- Run this part's tests: <command>
```
