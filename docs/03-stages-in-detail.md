# Intent to Green: The stages in detail

The introduction explained what Intent to Green is, and the worked example showed it once from
start to finish. This document is the reference: for each of the six stages, what goes in, what
comes out, how to do it, the template to use, and the gate that must pass before moving on.

Every stage ends the same way: **a person approves the result, and a gate checks it** before
the next stage starts. Who writes the first version depends on the stage.

## Who writes what

The closer a document is to **why** and **what**, the more a person should write it. The closer
it is to **how**, the more the agent can draft it.

| Document | Written by | Agent's role |
|----------|-----------|--------------|
| Intent | **Person**, from the template | Critic: asks about gaps, vague measures and solution language. Never the author |
| Parts and decisions | **Person** decides | Lists the options with pros and cons beforehand; writes up the decision record afterwards |
| Business Rules (BR) | Agent drafts, person approves | Drafts from the approved Intent; in an existing system, reads them out of the code |
| Stories | Agent proposes, person orders | Proposes slices |
| Scenarios | Agent drafts, person adds and approves | Drafts examples and edge cases |
| Tests and code | Agent writes, person approves each test | Builds; never changes an approved test |

**Why the line falls there.** An agent's draft is fluent and looks finished, so a reviewer tends
to skim it and approve the agent's interpretation instead of their own. From Business Rules (BR)
onwards that risk is contained: each draft can be checked line by line against an approved
document above it, and everything ends in tests a person approves. The Intent and the key
decisions have no such safety net. Nothing sits above them, and no test can show that the goal or
the choice itself was wrong. So people write those, and the agent challenges them.

---

## The stages at a glance

| Stage | How often | Produces | Gate | Approved by |
|-------|-----------|----------|------|-------------|
| 1. Intent | Once per goal (one Intent per goal) | An Intent file, plus the product description | Intent gate | Product owner |
| 2. Spec | Once per product or release; updated as rules change | Parts, Business Rules (BR), contracts, decision records | Spec gate | Technical lead and part owners |
| 3. Plan | Ongoing; topped up as stories are finished | Ordered list of stories | Plan gate | Product owner |
| 4. Scenarios | Once per story | Scenarios and a story card | Definition of Ready | Product owner and technical lead |
| 5. Build loop | Once per scenario | Tests and code, one commit per scenario | Review | Developer and reviewer |
| 6. Release and learn | Once per story, and each iteration | Released change, updated documents, new guardrails | Definition of Done | Product owner |

Stages 1 and 2 set direction. Stages 3 to 6 repeat for each piece of work.

---

## Stage 1: Intent

### Purpose

To agree **why** the work exists and **how success will be measured**, before anyone discusses
how to build it. A clear intent stops the most expensive mistake: building the wrong thing well.

### When

Whenever a new goal is taken on. Each goal gets its own Intent; one Intent then drives many
stories.

### Inputs

Requests, conversations with stakeholders, user complaints, support tickets, usage data, notes
from meetings.

### Outputs

**1. An Intent file**, one per goal, kept in the intents folder:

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

- **Name:** `<key>-<short-name>.md`. The key identifies the Intent everywhere, e.g. `BLOG-40`.
  If the goal started as a ticket, use the ticket's key.
- **Open Intents** sit directly in `intents/`. **Closed Intents** move to `intents/_done/`.

The Intent template:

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

**2. The product description** (`docs/product.md`): a short, living summary of what the product
is now, who uses it, and which Intents are active. It's updated when an Intent is approved and
when one is closed.

### The life cycle of an Intent

| Status | Means | What can change |
|--------|-------|-----------------|
| **Draft** | Being written by the product owner and reviewed by the agent | Anything |
| **Approved** | Passed the Intent gate; ready for spec and planning | Nothing without the product owner |
| **In delivery** | Its stories are being built | Small corrections only (a clearer measure, an answered question), each noted with a date under **Changes** |
| **Closed** | All its stories have shipped and the result is recorded | Nothing, ever. The file moves to `intents/_done/` |

If the **goal itself** changes during delivery, don't rewrite the Intent. Close it with the
result so far ("partly achieved" or "abandoned", and why), and write a new Intent for the new
goal.

### How to do it

1. **The product owner copies the template** to `intents/<key>-<short-name>.md` and writes the
   intent, using the inputs. It's their
   intent, so they're the author. A one-page template takes minutes, and writing it is what
   forces the decisions: which outcome matters, how success is measured, what's left out.
2. **The agent reviews it, without rewriting it.** For example:
   > *"Review this intent. Don't rewrite it. Ask me about anything vague, missing or not
   > measurable, and point out anything that describes a solution instead of a problem."*
3. **The product owner answers the questions** and revises the intent in their own words.
4. **Answer the open questions**, or record who will answer them and when.
5. **Approve it.** Set its status to *Approved* and list it as active in the product
   description.

### Writing good success measures

| Weak | Strong |
|------|--------|
| "The blog is easier to use" | "An author publishes a finished draft in one step" |
| "Drafts are secure" | "A reader can never see a draft, by any list or address" |
| "Faster checkout" | "A customer goes from cart to paid order in under 3 minutes" |

A good success measure describes something someone can see or measure, without saying how it's
built.

### Intent gate

- [ ] The problem names who is affected and what goes wrong today
- [ ] There are 2 to 4 success measures, and each one can be checked
- [ ] Out of scope is written down, not left implied
- [ ] No technology choices appear
- [ ] Open questions are answered or have an owner
- [ ] It has a key, its own file in `intents/`, and status *Approved*
- [ ] The product description lists it as active
- [ ] The product owner approves it

### Common mistakes

- **Describing the solution, not the problem.** "Add a publish button" is a solution. "Authors
  can't write privately" is the problem it solves.
- **Too many success measures.** More than four usually means the intent covers several goals.
  Split it into separate Intents.
- **One ever-growing Intent.** Putting every new goal into the same document loses the history
  of why. One goal, one Intent, one file.
- **Skipping out of scope.** Unstated limits are where scope creep starts.
- **Letting the agent write it.** The result reads well and gets approved, but it's the agent's
  guess at the goal, not the person's decision. Use the agent to question the intent, not to
  author it.

---

## Stage 2: Spec

### Purpose

To turn the intent into a precise description of **what the system must do**: which parts it
has, the Business Rules (BR) each part follows, how the parts talk to each other, and the
important decisions behind it.

### When

After the intent is approved. The spec is a **living** document: it's updated whenever a rule
changes, in the same piece of work that changes the behaviour.

### Inputs

The approved intent, and for an existing system the current behaviour and code.

### Outputs

**1. The parts of the system.** One short description of how the system is divided:

```text
| Part     | Owns (data)  | Uses (through contracts only) | Owner |
|----------|--------------|-------------------------------|-------|
| Posts    | posts        | -                             | Maya  |
| Comments | comments     | Posts                         | Leo   |
```

Each part has an **owner**, owns its own data, and is used by other parts only through its
**contract**.

**2. Each part's spec**, with its Business Rules (BR):

```text
Spec: <Part>
Serves:        <the Intent keys whose success measures these rules cover>

Data:          <The main things this part stores, and their key details>

Business Rules (BR):
  BR-<PART>-1  <One testable statement>
  BR-<PART>-2  <...>

Interfaces:    <What this part offers: actions, requests, events>
Constraints:   <Speed, security, accessibility and similar requirements>
Decisions:     <Decision records that apply to this part>
```

**3. Each part's contract**: the only way other parts may use it. What it offers, what it
expects, and what it promises. Anything not in the contract is private and may change.

**4. Decision records** for every choice with real alternatives:

```text
ADR-<number>: <The decision, as a short statement>

Status:    Proposed | Accepted | Superseded by ADR-<number>
Date:      <date>
Decided by: <names>
Parts:     <which parts it affects>

Context:   <The problem, and why it needs deciding now>
Options:   1. <...>
           2. <...>
Decision:  <The option chosen>
Because:   <Why, tied to what matters most>
Costs:     <What we give up, or must now take care of>
Enforced by: <How we'll make sure it's followed: a test, a check, a guardrail>
Revisit:   <What change in circumstances would reopen this decision>
```

### How to do it

1. **Divide the system into parts.** The technical lead decides; the agent can suggest
   options first. Aim for parts that change for different reasons and can be worked on
   separately.
2. **Draft each part's Business Rules (BR).** The agent drafts them from the intent; the part's
   owner corrects and approves them. In an existing system, the agent reads the rules out of the
   current code and people confirm which are real and which are accidents.
3. **Write the contracts** between parts.
4. **Make and record the decisions.** Whenever a choice has real alternatives, a person
   decides. The agent can list the options with their pros and cons beforehand, and write up the
   decision record afterwards for the person to check. Give each record the next number; never
   reuse one.
5. **Check coverage.** Every success measure must be covered by at least one Business Rule (BR).

### Writing good Business Rules (BR)

Each Business Rule (BR) is **one statement that a test could prove true or false**.

| Weak | Strong |
|------|--------|
| "Drafts should be handled properly" | "BR-POST-3: A reader asking for a draft gets 'not found', exactly as for a post that doesn't exist" |
| "Posts are sorted" | "BR-POST-4: Lists of posts show newest publish time first" |
| "Comments are moderated and validated and appear under the post" | Three separate rules, one per behaviour |

Rule IDs are permanent. If a rule is removed, its number isn't reused.

### Decision records are permanent

Once accepted, a decision record is **never edited**. If the decision changes, write a new
record that says "Supersedes ADR-0001", and change the old record's status to "Superseded by
ADR-0007". The history of *why* things changed is part of the value.

### Spec gate

- [ ] Every part has an owner, its own data and a contract
- [ ] Every Business Rule (BR) is numbered and testable on its own
- [ ] Every success measure in the intent is covered by at least one Business Rule (BR)
- [ ] Every important choice has a decision record, including what enforces it
- [ ] The technical lead and each part's owner approve

### Common mistakes

- **Rules that describe code instead of behaviour.** "Uses a cache" is a decision, not a rule.
  Rules describe what users and other parts can observe.
- **Writing the whole spec up front for a large system.** Write the parts and rules needed for
  the current release; add the rest as the plan reaches them.
- **Letting the spec go stale.** A spec that no longer matches the system misleads both people
  and agents. Update it in the same change as the behaviour.

---

## Stage 3: Plan

### Purpose

To slice the spec into **stories**: small changes a user can see, each small enough to build,
check and review in one working session.

### When

After the spec, then continuously: as stories are finished, the next ones are refined and
added.

### Output: the story list

```text
| Story    | What a user can see                          | Business Rules (BR)  | Depends on |
|----------|----------------------------------------------|----------------------|------------|
| POST-001 | Readers' post lists show only published posts | BR-POST-2, BR-POST-4 | -          |
| POST-002 | A draft's address shows "not found"           | BR-POST-3            | POST-001   |
| POST-003 | An author publishes a draft                   | BR-POST-1, BR-POST-5 | POST-001   |
```

Story IDs use the part's short name and a number: POST-001, COM-001. Every story serves
exactly **one** Intent; all three above serve BLOG-40. If a story seems to serve two Intents,
it's usually two stories.

### How to do it

1. **The agent proposes stories** from the Business Rules (BR).
2. **The product owner orders them.** Put first:
   - the thinnest slice that works from end to end, to prove the whole loop;
   - the stories that remove the biggest risk;
   - the stories with the most value.
3. **Check each story's size.** If a story covers many rules, several parts, or more than a
   handful of scenarios, split it.

### What makes a good story

| Good story | Poor story |
|------------|------------|
| A change a user can see | A technical task with no visible result ("set up the database") |
| Touches one part, or uses others only through their contracts | Changes several parts at once |
| Covered by a handful of scenarios | Needs a dozen scenarios to describe |
| Built, checked and reviewed in one session | Takes days, so the change is too big to review well |

### Plan gate

- [ ] Every story traces to at least one Business Rule (BR)
- [ ] Every Business Rule (BR) in this release is covered by at least one story
- [ ] Stories are ordered by risk and value, with a thin end-to-end slice first
- [ ] Every story is small enough for one session
- [ ] The product owner approves the order

---

## Stage 4: Scenarios

### Purpose

To agree, with concrete examples, **exactly what "correct" means** for one story, and to give
the agent everything it needs and nothing it doesn't. Each scenario becomes one test.

### When

Just before a story is built, not weeks before. Details are freshest and least likely to
change.

### Outputs

**1. The scenarios**, written as Given / When / Then:

```gherkin
Story: <ID> <Title>   (<Business Rules (BR) covered>)

  Scenario: <ID>.1 <What should happen>
    Given <the starting situation>
    When <the action>
    Then <the observable result>

  Scenario: <ID>.2 <What must NOT happen>
    Given <...>
    When <...>
    Then <...>
```

- **Given** sets up the situation, **When** is a single action, **Then** is what can be
  observed afterwards.
- Number scenarios `<story>.<n>` (POST-001.1, POST-001.2). Tests and commits will carry these
  numbers.

**2. The story card**, which tells the agent what to read and what to leave alone:

```text
<ID>  <Title>
Intent:        <the key of the Intent this story serves, e.g. BLOG-40>
Part:          <the part this story changes>
Business Rules: <BR-...>
Depends on:    <stories that must be done first, or none>

As a <user> I want <behaviour> so that <outcome>.

Read:          <the exact documents the agent needs: the part's spec, contracts of other
                parts it uses, relevant decision records>
Don't touch:   <the parts or areas this story must not change>
```

### How to do it

1. **The agent drafts scenarios** from the story's Business Rules (BR), including edge cases.
2. **People add what's missing.** The technical lead looks for boundaries and failure cases;
   the product owner checks the wording matches what users expect.
3. **Fill in the story card.** Keep **Read** short: only what the agent needs for this story.
   Keep **Don't touch** explicit: every part the story has no reason to change.
4. **Check the Definition of Ready.**

### Writing good scenarios

- **One behaviour per scenario.** If a scenario has several "Then" lines about different
  things, split it.
- **Include what must not happen.** Wrong input, missing permission, the item that should be
  hidden. Agents reliably build the happy path and miss these unless a scenario asks.
- **Test the boundaries.** For anything with a limit or a time, include the case exactly at the
  edge: just before, at, and just after.
- **Use concrete values.** "A post called 'Hello world' published yesterday", not "some post".
- **Describe behaviour, not screens or code.** "Then they don't see 'Secret plans'", not
  "Then the query excludes rows where...".

### Definition of Ready

- [ ] The story names its Intent, and that Intent is *Approved* or *In delivery*
- [ ] The story traces to at least one Business Rule (BR)
- [ ] Scenarios include at least one thing that must not happen, and the boundaries
- [ ] Scenarios are approved by the product owner and technical lead
- [ ] The story card lists what to read and what not to touch
- [ ] Dependencies are done
- [ ] The story fits in one session; if not, split it

Only a story that is Ready may be built.

---

## Stage 5: Build loop

### Purpose

To make the system do **exactly what the scenarios say**: no less, no more. This is where the
agent does most of its work, in short, reviewed steps.

### When

For each scenario of a Ready story, one at a time, on a working branch for that story.

### Starting a session

At the start of each working session, the agent:

1. reads the general working rules;
2. reads the story card, and **only** the documents listed under **Read**;
3. summarises the story's scenarios back, so the person can confirm it understood;
4. begins with the first scenario that has no test yet.

A fresh session per story keeps the agent focused. Long sessions accumulate history that
crowds out the rules.

### The loop, for each scenario

**1. Red: write a failing test.**

- The person or the agent writes a test for this one scenario. The test's name or description
  carries the scenario ID (e.g. POST-001.2).
- If the agent wrote it, a person approves it before anything else happens. Check that it
  tests exactly what the scenario says, nothing more.
- Run it. It must **fail**, and fail **for the right reason**: the behaviour is missing, not a
  typo or a broken setup.

**2. Green: make it pass with the simplest code.**

- The agent writes the simplest code that makes this test pass, and nothing the scenarios
  don't ask for.
- **The agent must not change the test.** It may not edit, weaken, skip or delete this test or
  any other existing test to make the code pass. If a test looks wrong, the agent stops and
  tells the person, who decides.

**3. Refactor: tidy with everything green.**

- With all tests passing, the agent improves names, removes duplication and simplifies.
- No new behaviour. Every test stays green.

**4. Verify and commit.**

- The full test suite and quality checks pass.
- Commit, with the scenario ID first: "POST-001.2: hide drafts from the list".

Then the next scenario.

### When the agent must stop and ask

| Situation | Why it stops |
|-----------|--------------|
| A test seems wrong, or contradicts the spec | Only a person may change what "correct" means |
| The work needs something not listed under **Read** | The story card may be incomplete; a person decides |
| The work would change something under **Don't touch** | It's outside the story; it may need its own story |
| A new dependency, data change or decision seems needed | These need a person, and possibly a decision record |
| The same step has failed three times | Repeated attempts usually mean a misunderstanding, not bad luck |

Stopping is not a failure. It's how the agent hands back the decisions that belong to people.

### Before review: checks

Two checks run automatically on every story:

- **Every scenario has a test.** Each scenario ID in the story appears in at least one test.
- **Nothing outside the story changed.** No change touches anything listed under
  **Don't touch**.

Together with the full test suite and quality checks, these must pass before review.

### Review

1. **A fresh agent session reviews the change.** It hasn't seen the build, so it isn't
   checking its own work. It compares the change with the scenarios, the Business Rules (BR) and
   the decision records, and reports:
   - scenarios without a test;
   - behaviour that no scenario asks for;
   - anything that breaks a rule, contract or decision;
   - tests that were changed or deleted, not just added;
   - code more complicated than the scenarios need.
2. **The person fixes what's valid**, with the agent, inside the same loop.
3. **A second person reviews the change**, reading every test line by line, then approves it.

### Common mistakes

- **Writing several tests, then all the code.** One scenario at a time keeps each step small
  and each failure easy to understand.
- **Approving tests without reading them.** The approved test is the definition of correct.
- **Skipping Refactor.** Simple code that's never tidied becomes hard to change.
- **Big sessions.** If a story is still going after a long session, it was too big. Split it.

---

## Stage 6: Release and learn

### Purpose

To finish each story properly, release it, check the intent's success measures in reality, and
turn what was learned into better guardrails.

### When

At the end of each story, when all of an Intent's stories have shipped, and at the end of each
iteration (every one or two weeks).

### Finishing a story: the Definition of Done

- [ ] Every scenario has a passing test, and both automatic checks pass
- [ ] The full test suite and quality checks pass
- [ ] Reviewed by a fresh agent session and approved by a second person
- [ ] The part's spec is updated if a Business Rule (BR) changed
- [ ] A decision record is written if a decision with real alternatives was made
- [ ] The product owner has tried it and accepted it

Then:

- **Archive the story.** Its scenarios now live on as tests; the story card and scenarios move
  to an archive.
- **Merge and release** the change.

### When an Intent's stories have all shipped: close the Intent

1. **The agent prepares; the person checks.** The agent gathers the Intent's stories, their
   tests and what was released, and drafts the result. The person then checks each success
   measure against what actually happens. Is a reader really never seeing a draft? Can an
   author really publish in one step? Only the person decides whether the outcome was achieved.
2. **Record the result** at the bottom of the Intent: *achieved*, *partly achieved* or
   *abandoned*, with the date, why, and the stories that delivered it.
3. **Set its status to Closed** and move the file to `intents/_done/`. From now on it's never
   edited.
4. **Update the product description** so it describes what the product does now, and lists the
   Intents still active.

If the outcome isn't met, don't reopen the closed Intent. Record that in its result, and start
a new Intent for what's still needed.

### Each iteration: the retrospective

Look back at how the work went, with special attention to the agent:

| Look for | Turn it into |
|----------|--------------|
| The agent changed something it shouldn't have | A clearer **Don't touch**, or an automatic check that blocks it |
| The agent misunderstood a rule | A clearer Business Rule (BR), or a note in that part's working rules |
| A bug slipped past the scenarios | A new rule for writing scenarios (e.g. "always include the time boundary") |
| The agent read or needed documents not on the card | Better story cards, or a missing document |
| Review found the same kind of issue repeatedly | A new automatic check, or a line in the general working rules |
| A document was out of date | An update now, and a reminder in the Definition of Done |

**Anything that happened twice becomes a guardrail**: a rule, a check or a test, so it doesn't
depend on someone remembering next time.

---

## When things change mid-way

New information can arrive at any stage. Go back to the earliest stage it affects, update that
document, and carry the change forward. Don't patch the code around it.

| What changed | Go back to | What to do |
|--------------|------------|------------|
| A success measure needs a small correction | Stage 1 | Correct the Intent and note it, with a date, under **Changes**; check which rules and stories it affects |
| The goal itself changed | Stage 1 | Close the current Intent with its result so far, and write a new Intent |
| A Business Rule (BR) was wrong or missing | Stage 2 | Update the part's spec; add or change scenarios and tests |
| A decision no longer holds | Stage 2 | Write a new decision record that supersedes the old one |
| A story is too big or in the wrong order | Stage 3 | Split it or reorder the plan |
| A scenario was wrong or missing | Stage 4 | A person changes the scenario first; then the test follows it |
| The product owner rejects a finished story | Stage 4 | Add the missing scenario; don't patch the code directly |

The order matters: **documents first, then scenarios, then tests, then code.** That way the
written intent and the system never drift apart.

---

## Summary: inputs, outputs and gates

| Stage | Input | Output | Gate passes when |
|-------|-------|--------|------------------|
| 1. Intent | Requests and evidence | One Intent file per goal; product description updated | Success measures are checkable; scope is clear |
| 2. Spec | Intent | Parts, Business Rules (BR), contracts, decision records | Every success measure is covered by a Business Rule (BR) |
| 3. Plan | Spec | Ordered stories | Every story traces to a Business Rule (BR) and fits in one session |
| 4. Scenarios | One story | Scenarios and story card | Definition of Ready is met |
| 5. Build loop | One Ready story | Tests and code, one commit per scenario | Checks pass; two reviews approve |
| 6. Release and learn | Finished story | Released change, updated documents, new guardrails | Definition of Done is met |
