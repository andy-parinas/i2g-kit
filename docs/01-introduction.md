# Intent to Green: Introduction

## What it is

**Intent to Green** is a process for building software with AI coding agents. It takes a piece
of work from a person's *intent* (what they want and why) to *green* (working code, proven by
passing tests), through a small number of clear, written steps.

It divides the work simply:

- **People decide.** They own the why and the what: the problem, the outcome, the business rules,
  the important choices, and the approval of every step.
- **Agents build.** The AI agent does most of the how: drafting documents, writing tests and
  code, tidying, checking.
- **Tests settle it.** A test written from an agreed example is the contract between the two.
  The work is done when that test passes, not when someone feels it's finished.

The name describes the journey: every line of code can be traced back to an intent, and every
intent ends in a green test.

> **Intent to Green** is the process. **i2g** is the tool that makes the process easier to
> follow. This introduction covers only the process.

---

## The problem it solves

AI coding agents can produce working code in minutes. That speed creates new problems that
older ways of working weren't designed for.

| Problem | What happens without a process |
|---------|--------------------------------|
| **The agent builds the wrong thing well** | A vague request produces confident, polished code that solves a slightly different problem. The mistake shows up late, when it's expensive. |
| **Nobody remembers why** | Decisions are made in chat and lost. A later session, human or agent, "improves" something that was designed that way on purpose. |
| **The agent has no memory** | Every session starts from nothing. Without written context, the agent guesses at conventions, boundaries and earlier decisions. |
| **Too much context is as bad as too little** | Giving the agent everything buries the important rules. It drifts, mixes concerns and makes changes far outside the task. |
| **Code arrives faster than people can review it** | Large changes get skimmed and approved. Quality drops while speed looks good. |
| **"Done" is a feeling** | Without agreed examples, there's no objective point where the work is finished or correct. |
| **Documentation is an afterthought** | It's written late, or never, and goes stale. Agents then trust documents that no longer describe the system. |

Intent to Green answers each of these with the same few habits: write down intent before
building, agree concrete examples, turn every example into a test before the code, work in
small steps, give the agent only what it needs, and have a person approve each step.

---

## How it works

### The six stages

```text
 1 Intent  →  2 Spec  →  3 Plan  →  4 Scenarios  →  5 Build loop  →  6 Release & learn
   why         what        slices      examples        red → green       ship, measure,
                                                       → refactor        feed back
```

| Stage | Question it answers | What it produces | Owned and approved by |
|-------|---------------------|------------------|--------------|
| **1. Intent** | Why are we doing this, and how will we know it worked? | One Intent per goal: a short statement of the problem, the outcome, the users and 2 to 4 measurable success signals. No technology. | The person who owns the product |
| **2. Spec** | What exactly must the system do? | The parts of the system, numbered **Business Rules (BR)** that can each be tested, and records of important decisions | The technical lead, and each part's owner |
| **3. Plan** | In what small steps do we deliver it? | A list of thin stories, each one a change a user can see, small enough for one working session | The product owner |
| **4. Scenarios** | What does "correct" look like, concretely? | Examples for each story in *Given / When / Then* form, including what must **not** happen | The product owner and the technical lead |
| **5. Build loop** | Does the code do exactly what the examples say? | Tests and code, one scenario at a time | A developer, then a reviewer |
| **6. Release and learn** | Did it work, and what did we learn? | Released software, updated documents, lessons turned into better guardrails | The product owner |

Stage 1 happens for each new goal: every goal gets its own Intent, and one Intent drives many
stories. Stage 2 sets up the parts and rules, and is updated as Intents add or change rules.
Stages 3 to 6 repeat for every story.

**The Intent is always written by a person**, never by the agent. It records what a person
wants and why, and everything else traces back to it. The agent's job at this stage is to
review it and ask hard questions (see "Who writes what" below).

### The build loop

Stage 5 is where the agent does most of its work. It repeats for each scenario, in minutes
rather than hours:

1. **Red.** The person or the agent writes a test for one scenario. If the agent wrote it, a
   person approves it before anything else happens. It runs and fails, because the behaviour
   doesn't exist yet. It must fail for the right reason.
2. **Green.** The agent writes the simplest code that makes the test pass.
   **The agent must not change the test.** It may not edit, weaken, skip or delete this test,
   or any other existing test, to make the code pass. The approved test is the definition of
   "correct"; if the agent could change it, it could make anything pass. If the test looks
   wrong, the agent stops and tells the person, who decides whether the test changes.
3. **Refactor.** With all tests passing, the agent tidies the code. No new behaviour.
4. **Verify and commit.** The full test suite and quality checks pass. The change is saved
   with the scenario's ID, so it can be traced later.

Then the next scenario. When every scenario of a story is green, the story moves to review.

### Gates

Between stages sits a **gate**: a short check that must pass before work moves on. Gates keep
mistakes cheap by catching them early.

- **Intent gate:** every success measure can be measured.
- **Spec gate:** every success measure is covered by at least one Business Rule (BR).
- **Plan gate:** every story traces to a Business Rule (BR), and is small enough for one session.
- **Definition of Ready** (before a story is built): it traces to Business Rules (BR), its scenarios are
  approved, the files it may read and must not touch are listed, and it fits in one session.
- **Definition of Done** (before a story is finished): every scenario has a passing test,
  the change was reviewed, documents were updated if a rule changed, and the product owner
  accepted it.

### The whole path: person and agent

The diagram shows who acts at each step, and where work waits for a person's approval. The
person writes and decides; the agent drafts, builds and checks; nothing moves past a gate
without the person.

```mermaid
sequenceDiagram
    actor P as Person
    participant A as Agent

    Note over P,A: 1. Intent
    P->>A: Writes the Intent, asks for a review
    A-->>P: Questions about gaps and vague measures
    P->>P: Revises and approves
    Note over P,A: Intent gate

    Note over P,A: 2. Spec
    A-->>P: Options for each decision
    P->>A: Decides
    A-->>P: Decision record and draft Business Rules (BR)
    P->>P: Corrects and approves
    Note over P,A: Spec gate

    Note over P,A: 3. Plan
    A-->>P: Proposed stories
    P->>P: Orders them, splits any that are too big
    Note over P,A: Plan gate

    Note over P,A: 4. Scenarios
    A-->>P: Draft scenarios and story card
    P->>P: Adds what is missing and approves
    Note over P,A: Definition of Ready

    loop 5. Build loop, for each scenario
        A-->>P: Red: a failing test
        P->>A: Approves the test
        A->>A: Green: simplest code, test unchanged
        A->>A: Refactor, verify, commit
    end

    Note over P,A: 6. Release and learn
    A-->>P: Fresh-session review of the change
    P->>P: Reviews, accepts and releases
    Note over P,A: Definition of Done
    A-->>P: When all its stories have shipped, a draft result for the Intent
    P->>P: Checks the success measures, closes the Intent
```

---

## How it fits agentic coding

An AI coding agent is like a very fast colleague who joins every morning with no memory of
yesterday, follows written instructions closely, and has no judgement about what's worth
building. Intent to Green is designed around exactly that.

**The agent needs written context, because it remembers nothing.** Intent, rules and decisions
live in short documents next to the code. Each session, the agent reads them instead of
guessing.

**The agent needs the *right* context, not all of it.** Each story names the few documents the
agent should read and the areas it must not change. The agent works with a small, focused
picture: the general rules, the part of the system it's changing, and the story in front of it.

**The agent needs a clear target.** A scenario turned into a failing test is the most precise
instruction an agent can get. "Make this test pass without changing it" leaves little room to
wander.

**The agent needs a way to check itself.** Running the tests tells the agent, and the person,
immediately whether the work is right. Self-checking matters more than any amount of
explanation.

**People stay in charge of the decisions that matter.** People write the Intent and make the
important decisions; the agent drafts what follows from them, and people approve it. Tests are written by a person, or written by the agent and approved by a person, before any
code, so the agent can't quietly redefine what "correct" means.

**Speed comes from small steps, not big ones.** One scenario at a time keeps every change small
enough to review properly, so faster code doesn't mean weaker review.

### Who does what

| Activity | Agent | Person |
|----------|-------|--------|
| Intent | Reviews the person's draft: questions vague measures, gaps and solution language | **Writes it** from the template; owns every word |
| Decisions | Lists the options with pros and cons; writes up the record once decided | **Makes the decision** |
| Business Rules (BR) | Drafts them from the approved Intent (or reads them out of existing code) | Corrects and approves them |
| Plan | Proposes story slices | Prioritises, splits stories that are too big |
| Scenarios | Drafts examples, including edge cases | Adds what's missing; approves |
| Tests | Writes them, when asked | Writes them, or approves each one the agent wrote before code is written |
| Code | Writes it, runs the tests, tidies it | Reviews the change |
| Review | A fresh agent session checks the change against the scenarios and rules | Makes the final review |
| Learning | Updates documents, summarises changes | Runs the retrospective, decides what to improve |

---

## The ideas that hold it together

### Traceability

Every piece of work links back to the one before it:

```text
Intent (BLOG-40) → Success measure → Business Rule (BR-POST-1) → Story (POST-001) → Scenario (POST-001.2) → Test → Commit
```

So for any line of code you can answer: *which requirement asked for this?* And for any
requirement: *where is it proven?* Simple shared IDs make this possible: Business Rules (BR),
stories and scenarios are numbered, and tests and commits carry those numbers.

### Three kinds of document

Not all documents are kept the same way. Treating them differently stops them from going stale
or piling up.

| Kind | Examples | How it's kept |
|------|----------|---------------|
| **Living** | Product description, architecture, each part's spec and rules, agent instructions | Edited so it always describes the system **as it is now**. Short. Updated in the same change as the code. |
| **Permanent** | Decision records, closed Intents | Never edited once finished. A changed decision gets a new record; a changed goal gets a new Intent. The history of *why* is kept. |
| **Temporary** | Stories and their scenarios | Used while the work happens, then archived. Once built, the tests carry the scenarios forward. |

An **Intent** sits between living and permanent: it can be corrected while its work is under way,
then it's closed with its result and never edited again (see "Where Intents live" below).

### Where Intents live

Each goal gets its own Intent file. A separate, living **product description** says what the
product is now and which Intents are under way:

```text
docs/
├── product.md                                ← living: what the product is now, which intents are active
└── intents/
    ├── _template.md                          ← copy this to start a new Intent
    ├── BLOG-52-comment-moderation.md         ← open (approved or in delivery)
    ├── BLOG-61-author-profiles.md            ← open (draft)
    └── _done/
        └── BLOG-40-drafts-and-publishing.md  ← closed: result recorded, never edited again
```

- **One Intent, many stories.** An Intent drives several stories; each story serves exactly one
  Intent and names it on its story card (`Intent: BLOG-40`).
- **Each Intent has a key and a life cycle:** *Draft* → *Approved* → *In delivery* → *Closed*.
  Small corrections during delivery are noted, with a date, in the Intent's **Changes** section.
  If the goal itself changes, the Intent is closed and a new one is written.
- **Closing an Intent:** when its stories have shipped, the success measures are checked and the
  **Result** is recorded (achieved, partly achieved or abandoned, and why). The file moves to
  `_done/` and is never edited again, so the product keeps a permanent record of what it set out
  to do and whether it worked.

### Who writes what

The closer a document is to **why** and **what**, the more a person should write it. The
closer it is to **how**, the more the agent can draft it.

An agent's draft is fluent and complete-looking, so a reviewer tends to skim it and approve the
agent's interpretation instead of their own. That's acceptable when the draft can be checked
line by line against an approved document above it, and when it ends in tests a person
approves. The Intent has neither safeguard: nothing sits above it, and no test can show that
the goal itself was wrong. So a person writes it, and the agent's job is to challenge it.

| Document | Written by | Agent's role |
|----------|-----------|--------------|
| Intent | Person, from the template | Critic: asks about gaps, vague measures, solution language |
| Decisions | Person decides | Lists options with pros and cons; writes up the record afterwards |
| Business Rules (BR) | Agent drafts, person approves | Drafts from the approved Intent; in an existing system, reads them out of the code |
| Stories | Agent proposes, person orders | Proposes slices |
| Scenarios | Agent drafts, person adds and approves | Drafts examples and edge cases |
| Tests and code | Agent writes, person approves each test | Builds; never changes an approved test |

### Decisions are written down

When a choice has real alternatives, such as how to store something, which approach to take
or what to leave out, it's recorded in a short **decision record**: the problem, the options,
the choice, and its costs. A person makes the decision; the agent can lay out the options
beforehand and write up the record afterwards. Future people and future agent sessions can then
see *why*, and won't undo it by accident. Each record also says what enforces the decision and
what would make the team revisit it.

### Boundaries

A system is split into **parts**, each with an owner, its own rules, and a public way for other
parts to use it (its *contract*). A story works inside one part and uses other parts only
through their contracts. This keeps changes small and lets the agent work with a small picture.

### Guidance and enforcement

Written instructions *guide* the agent; they don't *guarantee* anything. Anything that must
never happen, such as changing a forbidden area, skipping a test or breaking a boundary, is
also enforced by something the agent can't argue with: a test, an automatic check, or a
setting that blocks the action. People review the rest.

---

## New and existing projects

The process works for both. Only the starting point differs.

| | New project (greenfield) | Existing project (brownfield) |
|---|---|---|
| **Intent** | What we'll build, one goal at a time | The product description records what the system does today; each Intent is the next goal |
| **Spec** | Rules written before the code | Rules read out of the existing code, then confirmed by people |
| **Decisions** | Recorded as they're made | Important past decisions found in the code are recorded too |
| **Tests** | Written before each feature | First, tests that pin down today's behaviour; then tests for the change |
| **Pace** | The whole system follows the process from day one | The process grows in one area at a time, as stories touch it |

In an existing system, the rule is: **understand and pin down before you change.**

---

## What it is not

- **Not waterfall.** Documents are short and written just in time. Only the Intent for the
  current goal and the main structure come first; everything else happens story by story.
- **Not paperwork for its own sake.** Every document is read by someone, very often the agent,
  and does a job. Anything that doesn't is shortened or removed.
- **Not tied to a language, framework or tool.** It's a way of working. Tools make it easier;
  they don't define it.
- **Not hands-off automation.** People approve every stage. The agent's speed is used inside
  small, reviewed steps, never instead of judgement.

---

## Words used in this process

| Word | Meaning |
|------|---------|
| **Intent** | One goal: why the work exists and how success will be measured. Has a key (e.g. BLOG-40), its own file, and a life cycle from Draft to Closed |
| **Product description** | A living summary of what the product is now and which Intents are active |
| **Spec** | What the system must do: its parts, rules and interfaces |
| **Part (module)** | A section of the system with an owner, its own rules and a contract |
| **Contract** | The public way other parts may use a part; nothing else may be relied on |
| **Business Rule (BR)** | One numbered, testable statement of how the system must behave. "BR" stands for Business Rule; e.g. BR-POST-1 is business rule 1 of the Posts part |
| **Decision record (ADR)** | A short, permanent record of a decision, its options and its reasons |
| **Story** | One small change a user can see, sized for one working session |
| **Scenario** | One concrete example of a story, written as Given / When / Then, that becomes one test |
| **Red / Green / Refactor** | Write a failing test; make it pass simply; tidy with tests passing |
| **Gate** | A check between stages that must pass before work moves on |
| **Definition of Ready** | What must be true before a story is built |
| **Definition of Done** | What must be true before a story is finished |
| **Context** | The documents an agent reads for a task; kept small and specific |
| **Guardrail** | A rule or check that keeps the agent inside the task's limits |
| **Traceability** | Being able to follow work from success measure to rule, story, scenario, test and commit |
