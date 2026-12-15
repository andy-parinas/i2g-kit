# Intent to Green: A worked example

This document follows one small piece of work through all six stages of Intent to Green, from
a request to working, tested software. The example is a blog. It shows what each stage
produces, who does what, and how everything links together.

No programming language or framework is used. The test and code steps are described in plain
words, because the process is the same whatever you build with.

---

## The situation

A team runs a blog. Today, a post appears to readers the moment an author saves it, even if
it's half written. Authors have started writing in a separate document and pasting the post in
at the last moment, which is slow and error-prone.

The request from the editor is one sentence, raised as a ticket, BLOG-40:

> "Readers should only ever see finished posts."

The ticket is the *request*. Once the editor decides it's worth doing, it gets an Intent, and
the ticket's key becomes the Intent's key: **BLOG-40**.

At this point the blog's documents look like this. The product description says what the blog
is today; the Intents folder holds one file per goal:

```text
docs/
├── product.md                 "A team blog. Authors write posts; readers read and comment."
└── intents/
    ├── _template.md
    └── _done/                 (empty: this is the blog's first Intent)
```

---

## Stage 1: Intent

**The question:** why are we doing this, and how will we know it worked?

The editor copies `docs/intents/_template.md` to `docs/intents/BLOG-40-drafts-and-publishing.md`
and writes the intent in it. It's the editor's intent, so the
editor is the right author, and a one-page template takes about ten minutes. It contains no
technology, only the problem, the outcome and how success will be measured.

The first draft had one success measure, "Drafts are private", and nothing listed as out of
scope. The editor then asks the agent to **review** it, not rewrite it:

> *"Review this intent. Don't rewrite it. Ask me about anything vague, missing, or not
> measurable, and point out anything that describes a solution instead of a problem."*

The agent comes back with questions:

- "'Drafts are private' can't be checked as written. Private from whom? A reader can reach a
  post through lists and through its address. Do both count?"
- "Nothing is out of scope. Is scheduling a post for a future date part of this work?"
- "Should readers be able to comment on a draft?"
- "Every measure is about readers. Is there one for authors?"

The editor answers each one in their own words. The approved intent:

```text
Intent:  BLOG-40  Drafts and publishing
Status:  Approved

Problem:      Posts are visible to readers as soon as they're saved, so authors can't
              write in the blog itself. Half-finished posts have been seen by readers.
Outcome:      Authors write and save drafts privately, then publish when ready.
              Readers only ever see published posts.
Users:        Authors (write, publish), readers (read)

Success measures:
  1. A reader can never see a draft: not in any list, not by its address.
  2. An author publishes a finished draft in one step.

In scope:     Drafts, publishing, hiding drafts from readers
Out of scope: Scheduled publishing for a future date, editorial review, version history
Open questions:
  - Should comments be allowed on drafts? (Editor: no.)

Changes:      (none yet)
Result:       (filled in when the Intent is closed)
```

**Gate check.** Can every success measure be checked? *Measure 1:* yes, try every way a reader
can reach a post. *Measure 2:* yes, publish a draft and see it appear. **Passed.** The editor
approves the intent: its status becomes *Approved*, and `product.md` now lists BLOG-40 as the
active Intent.

Note what this stage did: it turned a vague request into two measurable outcomes, and it named
what's out of scope. That "scheduled publishing" line will matter later.

---

## Stage 2: Spec

**The question:** what exactly must the system do?

### The parts

The blog has two parts. Each has an owner and a contract: the only way other parts may use it.

| Part | Owns | Uses | Owner |
|------|------|------|-------|
| Posts | posts | nothing | Maya |
| Comments | comments | Posts, through its contract only | Leo |

### The Business Rules (BR)

The agent drafts numbered **Business Rules (BR)** from the intent; Maya, who owns Posts,
corrects and approves them. Each rule is one testable statement. `BR-POST-2` means business
rule 2 of the Posts part; `BR-COM-1` is business rule 1 of the Comments part.

```text
BR-POST-1  A new post starts as a draft.
BR-POST-2  A post is published when it has a publish time that is not in the future.
BR-POST-3  A reader asking for a draft gets "not found", exactly as for a post that doesn't exist.
BR-POST-4  Every list of posts a reader sees contains only published posts, newest first.
BR-POST-5  An author publishes a draft by setting its publish time to now.
BR-COM-1   Readers can comment only on published posts.
```

BR-POST-3 is worth a second look: it says a draft should look *exactly* like a missing post.
Otherwise a reader could learn that a secret post exists just by trying addresses. The agent
didn't suggest this. Maya added it while reviewing, which is why people review the rules.

### A decision record

There was a real choice to make about how to represent "published". Maya, who owns Posts,
makes that decision. She asks the agent to lay out the options with their pros and cons, picks
one, and then the agent writes up the record for her to check:

```text
ADR-0001: A post is published by its publish time

Status:      Accepted
Date:        2026-12-14
Decided by:  Maya
Parts:       Posts
Context:   Posts need a draft and a published state (BR-POST-1, -2).
Options:   1. A yes/no "published" flag
           2. A publish time; published when the time is not in the future
           3. Drafts and published posts kept in separate places
Decision:  Option 2.
Because:   One field records both whether and when a post was published, and it
           allows scheduled publishing later without changing the design.
Costs:     Every check must compare against the current time the same way, so a post
           whose publish time is in the future must be treated as a draft.
Enforced by: One shared "is this post published?" check, and a future-publish-time
           scenario in every story that shows posts to readers.
Revisit:   If editorial review needs more states than draft and published.
```

That "costs" line matters in Stage 5.

**Gate check.** Is every success measure covered by at least one business rule?

| Success measure | Covered by |
|-----------------|------------|
| 1. A reader never sees a draft | BR-POST-2, BR-POST-3, BR-POST-4, BR-COM-1 |
| 2. An author publishes in one step | BR-POST-5 |

**Passed.** The technical lead approves the spec.

---

## Stage 3: Plan

**The question:** in what small steps do we deliver it?

The agent proposes stories; the editor puts them in order. Each one is a change someone can
see, and small enough to build in one working session. All four serve the same Intent,
BLOG-40: one Intent drives many stories, and each story names its Intent on its story card.
When the first story starts, BLOG-40's status moves to *In delivery*.

| Story | What a user can see | Rules |
|-------|---------------------|-------|
| **POST-001** | Readers' post lists show only published posts | BR-POST-2, BR-POST-4 |
| **POST-002** | A draft's address shows "not found" | BR-POST-3 |
| **POST-003** | An author publishes a draft | BR-POST-1, BR-POST-5 |
| COM-001 | Readers can't comment on drafts | BR-COM-1 |

**Why this order?** The biggest risk is a reader seeing a draft, so the two stories that stop
that come first. POST-001 also proves the whole loop works on the smallest possible slice.
Publishing (POST-003) only matters once drafts are safely hidden.

---

## Stage 4: Scenarios

**The question:** what does "correct" look like, concretely?

For POST-001, the agent drafts examples. The technical lead adds one the agent missed (POST-001.3), which ADR-0001's "Enforced by" line
requires.
The editor approves the wording.

```gherkin
Story: POST-001 Readers' post lists show only published posts   (BR-POST-2, BR-POST-4)

  Scenario: POST-001.1 A published post is listed
    Given a post published yesterday called "Hello world"
    When a reader opens the list of posts
    Then they see "Hello world"

  Scenario: POST-001.2 A draft is not listed
    Given a draft called "Secret plans"
    When a reader opens the list of posts
    Then they do not see "Secret plans"

  Scenario: POST-001.3 A post with a future publish time is not listed
    Given a post whose publish time is tomorrow, called "Coming soon"
    When a reader opens the list of posts
    Then they do not see "Coming soon"

  Scenario: POST-001.4 Newest first
    Given a post published yesterday and a post published today
    When a reader opens the list of posts
    Then today's post appears first
```

Two of the four scenarios say what must **not** happen. That's deliberate: the risk in this story
is leaking a draft, so most of the examples guard against it.

### The story card

Alongside the scenarios, the story lists exactly what the agent may read, and what it must not
change:

```text
POST-001  Readers' post lists show only published posts
Intent:    BLOG-40
Part:      Posts
Rules:     BR-POST-2, BR-POST-4
Read:      the Posts spec, ADR-0001
Don't touch: anything in Comments
```

**Definition of Ready.**

- [x] Traces to rules (BR-POST-2, BR-POST-4)
- [x] Scenarios approved
- [x] What to read and what not to touch are listed
- [x] No unfinished dependencies
- [x] Fits in one session

**Ready.** The story is assigned and a working branch is created for it.

---

## Stage 5: Build loop

**The question:** does the code do exactly what the examples say?

The agent starts a fresh session. It reads the general working rules, the Posts spec, ADR-0001
and the POST-001 story, and nothing else. It summarises the four scenarios back, so the person
can confirm it understood, then begins.

One rule holds through every Green step below: **the agent makes the code pass the test; it
never changes the test.** Once a test is approved, the agent may not edit, weaken, skip or
delete it, or any other existing test. If a test looks wrong, the agent stops and asks the
person.

### POST-001.1: a published post is listed

- **Red.** The person or the agent writes a test: *create a post published yesterday called
  "Hello world"; open the list; expect to see "Hello world"*. Here the agent writes it, so the
  person reads it and approves it. It runs and fails, because there's no list yet. That's the
  right reason to fail.
- **Green.** The agent writes the simplest code that passes: a list showing every post.
  It doesn't filter anything yet, because no test asks it to. The test stays exactly as
  approved.
- **Refactor.** Nothing much to tidy yet.
- **Commit:** "POST-001.1: list posts".

### POST-001.2: a draft is not listed

- **Red.** New test: *create a draft called "Secret plans"; open the list; expect not to see it*.
  Approved. It fails: the simple code from the last step lists everything, drafts included.
  The scenario has found exactly the gap it was written for.
- **Green.** The agent adds the filter: only posts that have a publish time.
- **Commit:** "POST-001.2: hide drafts from the list".

### POST-001.3: a future publish time is not listed

- **Red.** New test: *a post whose publish time is tomorrow; expect not to see it*. Approved.
  It **fails**: the filter from the last step only checks that a post *has* a publish time, not
  that the time has passed.
- **Green.** The agent changes the filter to "has a publish time that is not in the future",
  exactly as BR-POST-2 says, and as ADR-0001's "costs" line warned. It fixes the code, not
  the test: removing the future-date post from the test would also have turned it green, and
  hidden the bug.
- **Commit:** "POST-001.3: hide posts with a future publish time".

Without this scenario, the code would have shipped with a hole: any post given a future date
would have been visible early. Scheduled publishing was out of scope in the intent, but that
doesn't stop a post from *having* a future time, so the system still has to treat it safely.
The scenario the technical lead added caught a real bug before it existed.

### POST-001.4: newest first

- **Red, green, refactor** in the same way. In the refactor step, the agent gathers the
  "is this post published?" check into one place, so the list and later stories all use the same
  definition. Every test stays green.
- **Commit:** "POST-001.4: newest first".

### A moment where the person steps in

While working on POST-001.2, the agent notices that the comment counts next to each post
include comments on drafts, and proposes to "fix that too". That code belongs to Comments,
which the story card says not to touch. The change is blocked, the agent stops, and the person
says no.

The idea isn't wrong. It's just not this story. It's already planned as **COM-001**. Keeping it
out keeps this change small, reviewable and inside the part Maya owns.

### Checks before review

Two checks run automatically:

- **Every scenario has a test.** POST-001.1 to .4 each appear in a test. Passed.
- **Nothing outside the story changed.** No files in Comments were touched. Passed.

### Review

1. **A fresh agent session reviews the change.** It hasn't seen the build, so it isn't marking
   its own work. It compares the change with the scenarios, the rules and ADR-0001, and reports
   one finding: *"The list shows each post's full text. No scenario asks for this."* The full
   text was a leftover from the first simple step. It's reduced to the title and date, with the
   tests still green.
2. **A person reviews the change** and reads every test line by line. Approved.

---

## Stage 6: Release and learn

**The question:** did it work, and what did we learn?

**Definition of Done for POST-001.**

- [x] Every scenario has a passing test
- [x] Automatic checks and quality checks pass
- [x] Reviewed by a fresh agent session and by a person
- [x] Documents still accurate: no rule changed, no new decision made
- [x] The editor tried it and accepted it

**Done.** The story is archived; its scenarios live on as tests. POST-002, POST-003 and COM-001
follow the same loop.

**Closing the Intent.** When all four stories are released, the editor checks BLOG-40's success
measures against the real blog: no draft is reachable by any list or address, and publishing
takes one step. The editor records the result at the bottom of the Intent:

```text
Status:  Closed
Result:  Achieved (2026-12-20). Both success measures confirmed on the live blog.
         Stories: POST-001, POST-002, POST-003, COM-001.
```

The file moves to `docs/intents/_done/` and is never edited again. `product.md` is updated to
describe what the blog does now (authors draft privately and publish when ready) and to list
the next active Intent:

```text
docs/
├── product.md                                 updated: drafts and publishing now part of the blog
└── intents/
    ├── _template.md
    ├── BLOG-52-comment-moderation.md          the next goal, now approved
    └── _done/
        └── BLOG-40-drafts-and-publishing.md   closed, kept as a permanent record
```

**What the team learned.** In the retrospective, the team notes that the bug in POST-001.3 was
caught only because a person added a scenario the agent hadn't thought of. They turn that into
a guardrail, so it doesn't depend on someone remembering next time:

> **New rule for writing scenarios:** any story with a time-based rule must include a scenario
> exactly at the boundary: just before, at, or just after the time.

They add it to the scenario checklist and to the agent's working instructions. From the next
story on, the agent drafts boundary scenarios itself.

---

## The whole thing, traced

One line connects the editor's request to the code that delivers it:

```text
Intent              BLOG-40    "Readers only ever see finished posts"
      ↓
Success measure 1   "A reader can never see a draft"
      ↓
Business Rule       BR-POST-2  "Published when the publish time is not in the future"
      ↓
Story               POST-001   "Readers' post lists show only published posts"
      ↓
Scenario            POST-001.3 "A post with a future publish time is not listed"
      ↓
Test                (named with POST-001.3)
      ↓
Commit              "POST-001.3: hide posts with a future publish time"
```

Ask "why does this filter compare against the current time?" and the answer is one step away.
Ask "is success measure 1 really proven?" and the tests are there to show it.

---

## What to notice

- **The request was one sentence; the intent made it measurable.** Everything after it had
  something concrete to aim at.
- **A person wrote the intent; the agent questioned it.** The editor kept ownership of what
  they wanted, and the agent's questions turned "drafts are private" into a measure that can
  be checked, and made the out-of-scope list explicit.
- **A person made the decision; the agent did the paperwork.** Maya chose; the agent listed
  the options before and wrote the record after.
- **People added the two most valuable details:** "a draft looks exactly like a missing post"
  and the future-date scenario. The agent drafted, people improved, and both ended up in tests.
- **Each scenario forced exactly one piece of behaviour.** The code grew only as far as the
  examples required: no filter until a draft scenario, no time check until a future-date
  scenario.
- **The decision record paid for itself.** Its "costs" line predicted the very bug the
  boundary scenario caught.
- **Boundaries kept the change small.** A reasonable idea outside the story became its own
  story instead of quietly growing this one.
- **Review found something the tests didn't.** Extra behaviour that no scenario asked for was
  spotted by comparing the change against the scenarios.
- **The Intent had a beginning and an end.** It was approved, drove four stories, and was
  closed with a recorded result. The product description moved on; the closed Intent stays as
  a permanent record of what the team set out to do and whether it worked.
- **The lesson became a guardrail.** The team didn't just note the near-miss; they changed the
  process so it's caught automatically next time.
