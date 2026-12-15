# Intent to Green: Existing projects (brownfield), starting from a ticket

This is a step-by-step guide to bringing Intent to Green into a project that already exists,
following one real piece of work from the moment it arrives as a **ticket** to the moment it's
released and closed. Like document 05, each step says **what to do**, **which files to create or
change** and **what to ask the agent**.

Document 05 covers starting from nothing. This document covers the more common case: a running
system with users, code written before anyone used this process, few tests, little
documentation, and a ticket that needs doing.

The templates used here are in document 05's appendix (A to G). Two extra templates for existing
projects are at the end of this document (H and I).

---

## The example

The team blog has been live for two years. Posts and comments work, but:

- the code for comments is spread across several folders;
- there are a handful of tests, two of which already fail;
- nothing is written down about how comments are supposed to behave.

The editor, Ana, raises a ticket in the team's ticket tracker:

```text
BLOG-52   Spam comments with links are showing on posts
Type:     Bug
Reporter: Ana (editor)

Since last week, dozens of comments with links to dodgy websites appear under our posts.
Readers have complained, and it's hurting how search engines rank us. Can we stop them?
```

The rest of this document follows BLOG-52 from ticket to closed Intent.

---

## The shape of the work

```text
Step 1          Step 2              Step 3          Step 4            Step 5               Step 6            Step 7           Step 8
Triage the  →   Set up I2G      →   Write the   →   Map only the  →   Pin down today's →   Change the    →   Build the    →   Release and
ticket          (first time only)   Intent          affected area     behaviour            rules, plan       stories          close
```

The key difference from a new project is Steps 4 and 5: **understand and pin down the area you're
about to change, before you change it.** Only that area, never the whole system.

---

## The ticket and the documents: who holds what

A ticket tracker and Intent to Green's documents do different jobs. Keep them apart, and link
them.

| The ticket tracker holds | The project's documents hold |
|--------------------------|------------------------------|
| The **request**, in the reporter's words | The **Intent**, written by the product owner |
| Status: where the work is | Content: what the system must do and why |
| Conversation, comments, attachments | Business Rules (BR), decisions, scenarios |
| Links to the Intent, stories and changes | Links back to the ticket by its key |

The agent reads the documents, not the tracker. So everything the agent needs must end up in the
documents; the ticket links to them rather than holding a second copy.

### How ticket statuses follow the process

| Tracker item | Status | Means | Happens when |
|--------------|--------|-------|--------------|
| Request (BLOG-52) | Triage | Not yet decided | Raised |
| | Intent approved | Worth doing; the Intent passed its gate | Step 3 |
| | In delivery | Its stories are being built | First story starts |
| | Closed | Result recorded | Step 8 |
| Each story (BLOG-53, ...) | Ready | Definition of Ready met | Scenarios approved |
| | In progress | Being built | Branch `story/<ID>` created |
| | In review | Checks pass; reviews under way | Change submitted for review |
| | Done | Definition of Done met | Merged, released, accepted |

Use your tracker's own status names; what matters is that each one matches a gate.

---

## Step 1: Triage the ticket

**Do this:**

1. **The product owner reads the ticket** and decides: is this worth doing now?
2. **If yes**, it gets an Intent. The ticket's key becomes the Intent's key: **BLOG-52**.
   (In trackers with a hierarchy, many teams make the request an epic, and the stories become
   its children.)
3. **Move the ticket to "Intent approved"** only after Step 3. For now, leave it in triage and
   add a comment: *"Accepted. Intent to follow: docs/intents/BLOG-52-..."*

**Don't** start coding from the ticket, and don't paste the ticket into the agent and ask it to
fix the problem. The ticket describes a symptom in one person's words. The Intent turns it into
a goal everyone agrees on and can measure.

---

## Step 2: Set up Intent to Green (first time only)

Do this once, the first time a ticket in this project is handled with Intent to Green. Later
tickets start at Step 3.

### 2.1 Record the starting point

**Do this:**

1. **Make sure nothing is half-finished.** Commit or put aside any work in progress.
2. **Run the existing tests** and write down which ones fail. These are **known failures**: you
   fix them later, each as its own ticket, not as part of BLOG-52.
3. **Create `docs/known-issues.md`** (Template H) and list the failing tests and any bugs you
   already know about.

For the blog:

```text
# Known issues

| Found      | What                                              | Ticket  |
|------------|---------------------------------------------------|---------|
| 2026-12-15 | Test "post list is paginated" fails (page size changed) | BLOG-54 |
| 2026-12-15 | Test "author email is hidden" fails (fixture outdated)  | BLOG-55 |
```

### 2.2 Create the documents

**Do this:** follow document 05, Steps 1 and 2, with these differences for an existing project:

| File | In an existing project |
|------|------------------------|
| `AGENTS.md` | Use document 05's rules, plus the extra section below |
| `docs/workflow.md` | As in document 05 |
| `docs/product.md` | Describes what the product does **today**, not a plan (see below) |
| `docs/architecture.md` | Starts with only the areas you've mapped (Step 4); everything else is "not yet mapped" |
| `docs/intents/`, `docs/adr/`, `stories/` | As in document 05 |

**Add this section to `AGENTS.md`:**

```text
## Working in existing code
- This system existed before these rules. Much of its code has no tests and no written rules.
- Never tidy, rename or "improve" code outside the current story, even if it looks wrong.
  Report it instead, so it can become its own ticket.
- Tests listed in docs/known-issues.md already fail. Don't fix them unless that's the story.
- If the code does something that looks like a bug, don't fix it. Stop and tell me.
```

### 2.3 Write the product description from the system as it is

**Do this:**

1. Ask the agent to help, by reading the system rather than writing the description:
   > *"Look through the project and list what the product does today, from a user's point of
   > view: the main things users can do, and the kinds of users. Plain language, no technology.
   > Mark anything you're unsure about. Don't create or change any files."*
2. **The product owner writes `docs/product.md`** from that list, correcting anything wrong:

```text
# Team blog

A public blog where our team publishes articles for readers outside the company.
Authors sign in to write and publish posts. Readers read posts and leave comments without
signing in. Comments appear immediately.

Active intents: (none yet)
```

### 2.4 Commit the setup

Commit everything as one change: *"Set up Intent to Green"*. From now on, every change goes
through the process.

---

## Step 3: Write the Intent from the ticket

The ticket says what went wrong. The Intent says what "fixed" means, in a way everyone agrees
on and can measure.

**Do this:**

1. **Copy the template:** `docs/intents/_template.md` → `docs/intents/BLOG-52-comment-spam.md`.
2. **The product owner writes it**, using the ticket and any conversation on it. Not the agent.
3. **Ask the agent to review it:**
   > *"Review the Intent in docs/intents/BLOG-52-comment-spam.md. It comes from ticket BLOG-52:
   > <paste the ticket text>. Don't rewrite the Intent. Ask me about anything vague, missing or
   > not measurable, and point out anything that describes a solution instead of a problem."*
4. **Answer the questions by editing the Intent yourself.**
5. **Check the Intent gate** (document 05, Step 3). If it passes, set the status to *Approved*.
6. **List it as active** in `docs/product.md`: `Active intents: BLOG-52`.
7. **Update the ticket:** link to the Intent file and move it to **Intent approved**.

Ana's first draft said only "Block spam comments". The agent asked:

- "'Spam' can't be checked. What makes a comment spam: links, certain words, the sender?"
- "Should genuine comments with links be lost, or held for someone to check?"
- "Who checks held comments, and how quickly?"
- "What about the spam already on the blog?"

The approved Intent:

```text
Intent:  BLOG-52  Stop link spam in comments
Status:  Approved
Ticket:  BLOG-52

Problem:      Comments containing links appear on posts straight away. Spam with links to
              dodgy websites is reaching readers and hurting how search engines rank the blog.
Outcome:      Comments with links are held until an author approves them. Comments without
              links still appear straight away.
Users:        Readers (comment), authors (approve or reject held comments)

Success measures:
  1. No comment containing a link appears on a post without an author's approval.
  2. Comments without links still appear immediately.
  3. An author can see and approve or reject held comments in one place.

In scope:     Holding comments with links; approving and rejecting held comments
Out of scope: Removing spam already published (separate ticket BLOG-56), spam without
              links, blocking senders, automatic spam detection
Constraints:  The editor wants this live within one week

Open questions:
  - Do links in an author's own comments need approval? (Ana: no.)

Changes:      (none yet)
Result:       (filled in when closed)
```

Notice how the agent's questions produced the out-of-scope list: cleaning up old spam became its
own ticket (BLOG-56) instead of quietly growing this one.

---

## Step 4: Map only the affected area

Before changing comments, you need to know where the comments code is and what it touches. Map
**only** that area. The rest of the system stays "not yet mapped" until a ticket needs it.

### 4.1 Ask the agent to map the area

**Do this:**

1. Ask the agent, **read-only**:
   > *"Find everything to do with comments in this project: where comments are stored, where
   > they're created, where they're shown, and anything else that uses them. List the files and
   > what each one does, and which other areas of the system they call. Don't change any files."*
2. **The technical lead checks the map** against what they know, and corrects it.

For the blog, the map shows comments code in three places: the code that saves comments, the
page that shows a post with its comments, and an admin page that lists recent comments. It also
shows that the post page counts comments, which belongs to Posts.

### 4.2 Make Comments a part

**Do this:**

1. **Add Comments to `docs/architecture.md`**, with its owner and the files it currently covers:

```text
# Architecture

| Part     | Owns       | Code is currently in              | Owner | Mapped     |
|----------|------------|-----------------------------------|-------|------------|
| Comments | comments   | (the three places from the map)   | Leo   | 2026-12-15 |
| Posts    | posts      | not yet mapped                    | Maya  | -          |
| Accounts | authors    | not yet mapped                    | Sam   | -          |
```

2. **Create the part's three files** (document 05, Step 4.2): `SPEC.md`, `CONTRACT.md` and the
   part rules `AGENTS.md`. Where to put them:
   - **If the part's code is in one folder**, put the files there.
   - **If it's spread across several folders**, as here, put them in
     `docs/parts/Comments/`, and add `docs/parts/Comments/AGENTS.md` to the Read list of every
     story in this part. (Rules in one folder can't follow code spread across many.)
3. **In the part rules, list where the code is:**

```text
# Comments part

Owner: Leo. Rules: BR-COM-n in docs/parts/Comments/SPEC.md. Owns: comments.

## Where the code is
- <file or folder>: saves new comments
- <file or folder>: shows a post's comments
- <file or folder>: admin list of recent comments

## Things to know
- The post page's comment count belongs to Posts. Don't change it from a Comments story.
- Existing code has almost no tests. COM-000 pins down its current behaviour.
```

Don't move or rename any code to make it "look like a part". The part is a set of documents
about code where it already is. Code moves only when a story gives a reason (Step 8.4).

---

## Step 5: Pin down today's behaviour

You're about to change how comments behave. First, write down how they behave **now**, as rules
and as tests. Then when you change them, you'll know exactly what changed and that nothing else
broke.

### 5.1 Read the rules out of the code

**Do this:**

1. Ask the agent:
   > *"Read the Comments code listed in docs/parts/Comments/AGENTS.md. List the business rules
   > the code follows today, as numbered BR-COM rules: one testable statement each. Mark any you're
   > unsure of, and any that look like accidents rather than intentions. Don't change any files."*
2. **The part owner goes through each rule with the product owner** and decides:

| The rule is... | Do |
|----------------|----|
| Intended | Put it in `SPEC.md` |
| An accident or a bug | Don't make it a rule. Add it to `docs/known-issues.md` and raise a ticket |
| Unclear | Check the live system; ask whoever knows; decide |

For the blog, the confirmed rules:

```text
Comments (docs/parts/Comments/SPEC.md)
  BR-COM-1  Anyone can comment on a published post; a name and some text are required.
  BR-COM-2  A comment appears on the post immediately.
  BR-COM-3  Comments are shown oldest first under the post.
  BR-COM-4  Commenting on a post that doesn't exist, or isn't published, is refused.
```

The agent also noticed that comments over 5,000 characters are silently cut short. Nobody
intended that, so it went into `docs/known-issues.md` as BLOG-57, not into the rules.

### 5.2 Record decisions you find in the code

Some things in the code are deliberate choices that nobody wrote down.

**Do this:** for each one, write a decision record (document 05, Step 4.4) with:

- **Status:** *Accepted*
- **Context:** "Recorded from existing code."
- **Decided by:** whoever confirms it was deliberate, or "unknown, confirmed by <name>".

For the blog: `ADR-0002: Readers comment without signing in`. Recording it stops a future story
from quietly adding sign-in to comments.

### 5.3 Pin the behaviour with tests: the COM-000 story

Tests that describe what the code does **today** are called **characterisation tests**. Write
them as an ordinary story, `COM-000`, so they go through the same loop, checks and review.

**Do this:**

1. **Create the story:** copy `stories/_template/` → `stories/COM-000-current-comments/`.

```text
COM-000  Pin down how comments behave today
Intent:         BLOG-52
Part:           Comments
Business Rules: BR-COM-1, BR-COM-2, BR-COM-3, BR-COM-4
Depends on:     none

As the team I want today's comment behaviour covered by tests
so that changing it for BLOG-52 can't break anything unnoticed.

Read:          docs/parts/Comments/AGENTS.md, docs/parts/Comments/SPEC.md, docs/adr/0002
Don't touch:   any code. This story adds tests only.
```

2. **Ask the agent to draft the scenarios** from the four rules, then review and approve them:

```gherkin
Story: COM-000 Pin down how comments behave today   (BR-COM-1 to BR-COM-4)

  Scenario: COM-000.1 A valid comment is saved and shown
    Given a published post
    When a reader comments with the name "Lee" and the text "Great article"
    Then the comment is shown under the post

  Scenario: COM-000.2 A comment without text is refused
    Given a published post
    When a reader comments with the name "Lee" and no text
    Then the comment is refused

  Scenario: COM-000.3 Comments are shown oldest first
    Given comments added at 9:00 and at 10:00
    When a reader opens the post
    Then the 9:00 comment is shown first

  Scenario: COM-000.4 Commenting on an unpublished post is refused
    Given a post that isn't published
    When a reader tries to comment on it
    Then the comment is refused
```

3. **Build it with one important difference.** Characterisation tests describe behaviour that
   already exists, so a new test should **pass straight away**, not fail:
   > *"Write the test for COM-000.1, with the scenario ID in its name. Run it. It should pass,
   > because this behaviour already exists. Don't change any code. If it fails, stop and tell
   > me why."*

   | The new test... | Means | Do |
   |-----------------|-------|----|
   | Passes | It describes today's behaviour correctly | Approve and commit it |
   | Fails | Either the test is wrong, or you've found a bug | The person decides. A wrong test is fixed. A bug goes in `docs/known-issues.md`; **don't fix it in this story** |

4. **Check, review and merge** COM-000 as usual (document 05, Step 5.3). It changes no code, so
   it's quick to review: read every test.

When COM-000 is merged, comments are safe to change.

---

## Step 6: Change the rules and plan the stories

### 6.1 Change the rules for the Intent

BLOG-52 changes how comments behave, so the rules change **first**, before any code.

**Do this:**

1. Ask the agent:
   > *"Read Intent BLOG-52 and docs/parts/Comments/SPEC.md. Propose changes to the Business Rules
   > so that together they meet BLOG-52's success measures. Show which existing rules change and
   > which are new. Mark anything you had to assume."*
2. **The part owner corrects and approves**, then updates `SPEC.md`:

```text
  BR-COM-2  A comment without links appears on the post immediately.            (changed)
  BR-COM-5  A comment containing a link is held until an author approves it.    (new)
  BR-COM-6  An author can approve or reject each held comment.                  (new)
  BR-COM-7  An author's own comments are never held.                            (new)
```

3. **Check coverage** against BLOG-52's success measures, as in document 05, Step 4.3.
4. **Record any decision** the change needs. For example, "What counts as a link?" became
   `ADR-0003: A link is anything starting with http://, https:// or www.`

### 6.2 Plan the stories

**Do this:**

1. Ask the agent to propose stories (document 05, Step 6.1); the product owner orders them:

| Story | Ticket | What a user can see | Business Rules (BR) |
|-------|--------|---------------------|---------------------|
| COM-000 | BLOG-53 | (Tests only) today's behaviour is pinned | BR-COM-1 to 4 |
| COM-001 | BLOG-58 | A comment with a link is held, not shown | BR-COM-2, BR-COM-5, BR-COM-7 |
| COM-002 | BLOG-59 | An author approves or rejects held comments | BR-COM-6 |

2. **Create a ticket for each story** in the tracker, linked to BLOG-52 (as its children, if
   your tracker has a hierarchy).
3. **Add the ticket key to each story card**, under the Intent:

```text
COM-001  Hold comments that contain links
Intent:         BLOG-52
Ticket:         BLOG-58
Part:           Comments
...
```

   Story IDs stay part-based (`COM-001`) in the documents, branches, tests and commits. The
   ticket key links the card to the tracker.

4. **Set BLOG-52 to *In delivery*** in the Intent file and in the tracker.

---

## Step 7: Build the stories

### 7.1 Write the story card

For an existing project, the **Read** and **Don't touch** lists usually name specific files,
because code isn't neatly grouped yet.

```text
COM-001  Hold comments that contain links
Intent:         BLOG-52
Ticket:         BLOG-58
Part:           Comments
Business Rules: BR-COM-2, BR-COM-5, BR-COM-7
Depends on:     COM-000

As an author I want comments with links held for my approval
so that spam never reaches readers.

Read:          docs/parts/Comments/AGENTS.md, docs/parts/Comments/SPEC.md,
               docs/adr/0002, docs/adr/0003
Don't touch:   the post page's comment count (belongs to Posts), anything to do with
               signing in (belongs to Accounts)
```

```gherkin
Story: COM-001 Hold comments that contain links   (BR-COM-2, BR-COM-5, BR-COM-7)

  Scenario: COM-001.1 A comment with a link is held
    Given a published post
    When a reader comments "Cheap deals at https://spam.example"
    Then the comment is held
    And it is not shown under the post

  Scenario: COM-001.2 A comment without a link still appears straight away
    Given a published post
    When a reader comments "Great article"
    Then the comment is shown under the post

  Scenario: COM-001.3 Each kind of link is held
    Given a published post
    When a reader comments with "http://a.example", "https://b.example" or "www.c.example"
    Then each comment is held

  Scenario: COM-001.4 An author's own comment with a link is not held
    Given a signed-in author
    When they comment "More in https://ourblog.example/part-2"
    Then the comment is shown under the post
```

### 7.2 Build it

**Do this:** exactly as document 05, Step 5.2: branch `story/COM-001`, a fresh session, the
agent summarises back, then red, green, refactor, commit for each scenario, with the same prompts.
Move the ticket BLOG-58 to **In progress** when the branch is created.

**The one extra rule for existing projects:** COM-000's tests must keep passing, **except where a
rule changed on purpose.** Here, BR-COM-2 changed: COM-000.1 uses a comment without a link, so it
still passes. But if a COM-000 test does fail:

| Why it fails | Do |
|--------------|----|
| Because of a rule this Intent changed on purpose | **The person** updates the COM-000 scenario first, with a note of which rule changed and why; then the test is updated to match. The agent never decides this |
| For any other reason | The change broke something. Fix the code, not the test |

### 7.3 Check, review, release

**Do this:** as document 05, Step 5.3. Move the ticket to **In review** when the change is
submitted, and to **Done** when the Definition of Done is met and it's live. Repeat Step 7 for
COM-002.

---

## Step 8: Release and close

### 8.1 Close the Intent

When COM-001 and COM-002 are live:

1. Ask the agent to gather the stories, tests and result (document 05, Step 6.3).
2. **The product owner checks each success measure on the live blog**, and records the result:

```text
Status:  Closed
Result:  Achieved (2026-12-22). No comment with a link has appeared without approval since
         release; comments without links appear immediately; authors approve or reject held
         comments from one page. Stories: COM-000, COM-001, COM-002.
```

3. **Move the Intent** to `docs/intents/_done/`.
4. **Update `docs/product.md`:** *"Comments without links appear immediately; comments with
   links are held until an author approves them."*
5. **Close the ticket BLOG-52**, with a link to the closed Intent and its result.

### 8.2 Tell the reporter

The person who raised the ticket should hear the result in their terms: *"Comments with links are
now held for approval. Spam already on the blog is being handled in BLOG-56."*

### 8.3 Run the retrospective

As in document 05, Step 6.4: go through the slip log and turn repeated slips into guardrails.
In existing code, watch especially for the agent "tidying" code outside the story; if it happens
twice, make the rule in `AGENTS.md` stronger and add a check.

### 8.4 Grow Intent to Green into the rest of the system

Each new ticket brings one more area under the process:

| When a ticket touches... | Do first |
|--------------------------|----------|
| An area already mapped and pinned | Start at Step 3 |
| An area **not yet mapped** | Steps 4 and 5 for that area, then continue |
| A known issue | Treat the known issue as its own ticket and Intent; don't fold it into another |

Over time, the areas that change most become the best documented and tested, without ever
stopping to "document everything".

**Moving code into a proper part folder** is a story of its own, done only when there's a
reason, for example when a story is already rewriting most of that code. Its scenarios are simple:
every existing test still passes, and nothing else changes.

---

## Common brownfield mistakes

| Mistake | Why it hurts | Instead |
|---------|--------------|---------|
| **Feeding the ticket straight to the agent** | It fixes the symptom as it understood it, not the agreed goal | Write the Intent first; the agent reviews it |
| **Documenting the whole system before starting** | Weeks of work, much of it about areas no ticket will touch | Map and pin only the area the ticket needs |
| **Changing code before pinning its behaviour** | You can't tell what you broke | COM-000-style characterisation tests first |
| **Turning bugs into rules** | The bug becomes "required behaviour" and gets protected by tests | Bugs go in known issues, with their own ticket |
| **Fixing everything you notice** | One ticket grows into ten; review becomes impossible | Note it, raise a ticket, stay in the story |
| **Moving code to make it tidy** | Large, risky changes with no user-visible value | Move code only inside a story that already needs to change it |
| **Letting the agent change a pinning test** | The safety net quietly disappears | Only a person changes a characterisation scenario, and only for a rule changed on purpose |

---

## Checklists

### The first ticket in a project

- [ ] Ticket triaged; Intent key decided
- [ ] Starting point recorded: tests run, known failures listed in `docs/known-issues.md`
- [ ] `AGENTS.md` (with the existing-code section), `docs/workflow.md` and the folders created
- [ ] `docs/product.md` describes the system as it is today
- [ ] Intent written by the product owner, reviewed by the agent, approved; ticket linked
- [ ] Affected area mapped; part files created
- [ ] Current rules confirmed; bugs sent to known issues; found decisions recorded
- [ ] Characterisation story (e.g. COM-000) merged
- [ ] Rules changed for the Intent; stories planned, each with its ticket
- [ ] Stories built, released; Intent closed; ticket closed; reporter told

### Every later ticket

- [ ] Triage; Intent written and approved; ticket linked
- [ ] Is the area mapped and pinned? If not: Steps 4 and 5 for that area first
- [ ] Rules changed first, then stories, then code
- [ ] Characterisation tests still pass, except where a person changed a rule on purpose
- [ ] Intent closed; product description updated; ticket closed

---

## Appendix: extra templates for existing projects

Use these alongside document 05's templates (A to G).

### H. Known issues: `docs/known-issues.md`

```text
# Known issues

Problems found but not yet fixed. Each one gets its own ticket. Don't fix them inside
another story.

| Found | What | Where it was found | Ticket |
|-------|------|--------------------|--------|
| <date> | <what's wrong, in plain words> | <story or check that found it> | <key> |
```

### I. Characterisation story: `stories/<PART>-000-current-<name>/story.md`

```text
<PART>-000  Pin down how <area> behaves today
Intent:         <the Intent that needs this area changed>
Ticket:         <key>
Part:           <part>
Business Rules: <the current rules being pinned>
Depends on:     none

As the team I want today's <area> behaviour covered by tests
so that changing it can't break anything unnoticed.

Read:          <the part's rules file and spec>
Don't touch:   any code. This story adds tests only.

Note: these tests describe existing behaviour, so each new test should pass straight away.
A failing test means the test is wrong or a bug has been found. A person decides which;
bugs go in docs/known-issues.md.
```
