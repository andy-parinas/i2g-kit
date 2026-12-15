# Intent to Green: Working with the agent

Documents 01 to 03 describe *what* happens at each stage. This one is about *how* to work with
the AI agent from day to day: what it reads, how to instruct it, how to keep it inside the task,
when to step in, and how to review what it produces.

The examples continue with the blog: Intent **BLOG-40** ("Readers only ever see finished
posts"), the **Posts** part, and story **POST-002** ("A draft's address shows 'not found'",
Business Rule BR-POST-3).

---

## 1. How the agent sees the work

An AI coding agent is like a very fast, very capable colleague who:

- **joins every session with no memory** of earlier sessions, decisions or conversations;
- **follows written instructions closely**, including instructions that are vague or out of date;
- **is confident by default**: it rarely says "I'm not sure" unless asked to;
- **has no sense of what's worth building**: it will build exactly what it understood, well;
- **works best on one clear target at a time**, and drifts when the target is vague or the
  context is crowded.

Everything in this document follows from that. Because it has no memory, it needs written
context. Because it follows instructions closely, the instructions must be short, current and
precise. Because it's confident, the important calls stay with people. Because it drifts, every
task has clear edges and a test to aim at.

---

## 2. Context: what the agent reads

Context is everything the agent reads before and during a task. Too little, and it guesses. Too
much, and the rules that matter get buried. Intent to Green keeps context in three layers.

| Layer | What it holds | When the agent reads it | Blog example |
|-------|---------------|-------------------------|--------------|
| **1. General working rules** | How the team works: the story loop, the rule never to change an approved test, when to stop and ask, how to name commits | Every session, always | "One scenario at a time. Never change an approved test. Stop after three failed attempts." |
| **2. Part rules** | What's special about the part being changed: its owner, its boundaries, its key rules and fakes for testing | When the agent works in that part | Posts: "A draft must look exactly like a missing post (BR-POST-3). Use the one shared 'is published?' check." |
| **3. The story card's Read list** | The exact documents this story needs, and nothing else | At the start of the story | POST-002 reads: the Posts spec, ADR-0001 |

The Intent itself is read when the agent is **reviewing it**, or **drafting Business Rules (BR) or
stories** from it. While building a story, the agent works from the Business Rules (BR) and
scenarios, which already carry the Intent's meaning in testable form.

### Keep each layer small

- **General working rules:** a page or two. If it grows, move part-specific rules into the parts,
  and turn rules that must never be broken into checks (section 5).
- **Part rules:** short. Only what's different about this part; never repeat the general rules.
- **Read list:** the fewest documents that let the agent do the story. A spec it doesn't need is
  noise.

### Signs the context is wrong

| Sign | Likely cause | Fix |
|------|--------------|-----|
| The agent asks about things that are written down | The document isn't on the Read list, or isn't where it's expected | Add it to the Read list or the part rules |
| The agent ignores a rule it was given | The rule is buried in a long document, or contradicted elsewhere | Shorten the document; remove the contradiction; consider a check |
| The agent changes things far from the story | Context too broad, or no **Don't touch** | Narrow the Read list; add explicit Don't touch areas |
| The agent invents conventions | The part rules don't say how this part does things | Add the convention to the part rules |
| The agent builds on old behaviour | A spec or rule is out of date | Update the document first; then continue |

**Stale context is worse than missing context.** If a document is out of date, the agent will
trust it and build the wrong thing confidently. Missing information at least makes it ask, or go
and look at the code.

---

## 3. Sessions

### A story session at a glance

```mermaid
flowchart TD
    A["Agent reads its context<br/>rules, part rules, story card"] --> B["Person confirms the plan<br/>the agent summarised it first"]
    B --> C["Red: agent writes a failing test<br/>one scenario, ID in its name"]
    C --> D["Person approves the test<br/>it fails for the right reason"]
    D --> E["Green: simplest code<br/>never changes the test"]
    E -- "stuck or out of scope" --> S["Agent stops<br/>person decides"]
    S -.-> C
    E --> F["Refactor, verify, commit<br/>one commit per scenario"]
    F -- "next scenario" --> C
    F -- "all scenarios pass" --> G["Automatic checks"]
    G --> H["Fresh-session review<br/>by an agent that didn't build it"]
    H --> I["Person reviews and merges<br/>reads every test"]

    classDef agent fill:#E1F5EE,stroke:#0F6E56,color:#085041
    classDef person fill:#EEEDFE,stroke:#534AB7,color:#3C3489
    classDef auto fill:#EFEFEF,stroke:#5E5E5E,color:#444444
    class A,C,E,F,H agent
    class B,D,S,I person
    class G auto
```

Green boxes are the agent's work, purple boxes are the person's, and the grey box runs
automatically. Everything before this session (Intent, spec, plan and scenarios) is described
stage by stage in documents 02 and 03.

A **session** is one continuous conversation with the agent. Its history becomes part of the
context, so long sessions slowly crowd out the rules.

**Good practice:**

1. **One story per session.** Start a fresh session for each story.
2. **Start by summarising back.** Before writing anything, the agent restates the story, the
   Business Rules (BR) it covers and the scenarios in order. You confirm or correct. A wrong
   summary caught here costs a minute; caught in review, it costs the session.
3. **Work scenario by scenario**, committing at each green test. Every commit is a safe point to
   return to.
4. **Review in a different session.** The agent that built the change is the worst reviewer of
   it. A fresh session, with only the story, the rules and the change, sees it without the
   history.

**End the session and start again when:**

- the agent repeats a mistake you've already corrected;
- it has failed the same step several times;
- the conversation has wandered: debugging something unrelated, or discussing other stories;
- it starts contradicting decisions made earlier in the session.

Starting again isn't losing work. The commits, the story card and the tests carry everything
that matters into the next session.

---

## 4. Instructing the agent

Short, specific instructions work best. Each one should say **what to do**, **what not to do**,
and **when to stop**. The prompts below cover each moment in the process. Adapt the wording;
keep the shape.

### Reviewing an Intent (agent as critic)

> Review this Intent. Don't rewrite it. Ask me about anything vague, missing or not measurable,
> and point out anything that describes a solution instead of a problem.

### Listing options for a decision

> We need to decide how to represent whether a post is published. List three or four options
> with their pros, cons and costs. Don't recommend one yet.

After the person decides:

> We chose option 2. Write it up as a decision record using the template, including what will
> enforce it and when we should revisit it.

### Drafting Business Rules (BR)

> Read Intent BLOG-40. Draft numbered Business Rules for the Posts part that together cover its
> success measures. One testable statement per rule. Mark anything you had to assume.

### Drafting scenarios

> Draft scenarios for POST-002 from BR-POST-3, in Given / When / Then. Include at least one thing
> that must not happen, and any boundary cases. Don't write tests or code.

### Starting a story

> Work on story POST-002. Read its story card and only the documents on its Read list. Summarise
> the scenarios and the rules they cover, then stop.

### Red

> Write the test for POST-002.1, with the scenario ID in its name. Run it, show me that it fails
> and why, then stop for my approval. Don't write any other code.

### Green

> Make POST-002.1 pass with the simplest code. Don't change any test. Run the tests for the Posts
> part and show me what you changed.

### Refactor

> With all tests passing, tidy the code you just wrote: names, duplication, structure. No new
> behaviour. Run all the tests again.

### Review, in a fresh session

> Review the changes for story POST-002 against its scenarios, the Posts spec and ADR-0001. Report:
> scenarios with no test, behaviour no scenario asks for, anything that breaks a rule or decision,
> any test that was changed or deleted, and code more complicated than needed. Don't change
> anything.

### Phrases that help

| Say | Because |
|-----|---------|
| "…then stop." | Gives the agent a clear finish line, so it hands back before going further |
| "Don't change any test." | Repeating the most important rule at the moment it matters |
| "Mark anything you had to assume." | Turns hidden guesses into visible questions |
| "Show me what you changed." | Makes review easy and keeps changes visible |
| "Don't recommend one yet." | Keeps the decision with the person |
| "Only the documents on the Read list." | Keeps the context small |

### Phrases to avoid

| Avoid | Because |
|-------|---------|
| "Build the publishing feature." | Too big; no scenario, no finish line |
| "Fix whatever's wrong." | No target; invites changes everywhere |
| "Make the tests pass." (when tests are failing for unknown reasons) | Invites changing the tests |
| "Improve the code." | No limit; often adds behaviour |
| "Do what you think is best." | Hands a person's decision to the agent |

---

## 5. Guardrails: from guidance to enforcement

A **guardrail** keeps the agent inside the task. Written instructions *guide* the agent, and it
follows them almost always. But "almost always" isn't enough for things that must never happen.
Those need guardrails the agent can't argue with.

| Level | Example | Strength | Use it for |
|-------|---------|----------|------------|
| **1. General working rule** | "Never change an approved test" | Guidance: followed almost always | Every rule the agent should know |
| **2. Part rule** | "Posts: use the one shared 'is published?' check" | Guidance, loaded only where it applies | Rules specific to one area |
| **3. Story card boundary** | "Don't touch: anything in Comments" | Guidance for this story | Keeping each change small |
| **4. Automatic check** | "Fail if a change touches a Don't touch area"; "Fail if a scenario has no test"; "Fail if an existing test was changed" | **Enforced** before review | Anything that must never reach review unnoticed |
| **5. Blocking setting** | The agent is not allowed to edit files in a Don't touch area, or read secrets | **Enforced** at the moment of the action | Anything that must never happen at all |
| **6. Test** | A test that fails if a draft is ever shown to a reader | **Enforced** forever, for everyone | The behaviour itself |

**Rule of thumb:** write every rule at level 1, 2 or 3 so the agent understands it. Then, for
anything that would be costly if broken, add a level 4, 5 or 6 guardrail too.

For the blog:

- "A draft must look exactly like a missing post" is written as BR-POST-3 (guidance) **and**
  proven by a scenario test (level 6).
- "Don't touch Comments" is on the POST-002 card (level 3) **and** checked automatically before
  review (level 4).
- "Never change an approved test" is a general rule (level 1) **and** checked automatically
  (level 4): any change to an existing test fails the check unless a person approves it.

---

## 6. When the agent stops, and when you step in

### When the agent must stop and ask

The agent stops and hands back to a person whenever:

| Situation | What the person does |
|-----------|----------------------|
| A test seems wrong, or contradicts the spec | Decide: if the test is wrong, the person changes the scenario first, then the test follows. If the test is right, the agent continues |
| The work needs something not on the Read list | Decide whether it's genuinely needed. If yes, add it to the story card. If it's a sign the story is bigger than planned, split the story |
| The work would change a Don't touch area | Usually: no. The idea becomes its own story |
| A new dependency, data change or decision seems needed | Make the decision; record it if it has real alternatives |
| The same step has failed three times | Read what it tried. Usually the scenario is unclear, the context is missing something, or the session has drifted. Fix that, and start a fresh session if needed |

**A stop is a good outcome.** It's the agent handing back a decision that belongs to a person.
An agent that never stops is more worrying than one that stops too often.

### Warning signs of drift

Step in, even if the agent hasn't stopped, when you see:

| Warning sign | What it usually means |
|--------------|-----------------------|
| It edits, weakens or deletes a test | It's making the test fit the code, not the code fit the test. Stop it and undo the test change |
| The change keeps growing | It's adding things no scenario asks for. Bring it back to the current scenario |
| It reads or changes files far from the story | Context too broad, or it's "improving" nearby code. Bring it back to the story card |
| It writes several tests, then all the code at once | It's skipping the loop. Back to one scenario at a time |
| It says it ran the tests, but shows no results | Ask it to run them and show the output |
| Its summaries stop matching what it does | The session has drifted. Commit what's good and start a fresh session |
| It "fixes" something by catching and hiding an error | Ask what the error was. Hidden errors become bugs later |

### The example: a stop in POST-002

While working on POST-002.2 ("a draft's address returns the same response as a missing post"),
the test fails because the response for a draft includes a slightly different message from the
one for a missing post. The agent stops:

> "POST-002.2 fails because drafts show 'This post is not available' and missing posts show
> 'Page not found'. I can make them match by changing the draft message, or by changing the
> missing-post message, which is used across the whole blog and outside this story's part. Which
> do you want?"

The person chooses the first option, because it stays inside the story. Without the stop, the
agent might have changed the site-wide message: a change far outside Posts, which nobody asked
for.

---

## 7. Reviewing the agent's work

Agent-written work is usually tidy and plausible, which makes it easy to approve too quickly.
Review against the scenarios, not against your impression.

### Tests: read every one

- [ ] Each test checks exactly what its scenario says, no more and no less
- [ ] The scenario ID appears in the test's name or description
- [ ] "Must not happen" scenarios really check the absence (e.g. the draft's title does **not**
      appear), not just that the page loads
- [ ] Boundary scenarios use the exact boundary value (e.g. a publish time of *now*, not *an
      hour ago*)
- [ ] No existing test was changed or removed, unless a person decided it and the reason is written down

### Code

- [ ] It does what the scenarios ask, and **nothing they don't**. Extra behaviour is a finding,
      even if it seems useful
- [ ] It follows the part's rules and decision records (e.g. uses the shared "is published?"
      check from ADR-0001)
- [ ] It stays inside the story card's boundaries
- [ ] It's no more complicated than the scenarios need
- [ ] Errors are handled, not hidden

### Documents

- [ ] If a Business Rule (BR) changed, the part's spec changed in the same piece of work
- [ ] If a decision with real alternatives was made, there's a decision record

### The order that works

1. Read the **fresh-session review** first. It points you at the likely problems.
2. Read the **tests**, line by line.
3. Read the **code** with the scenarios beside you.
4. Check the **documents**.

---

## 8. Learning from the agent

Every slip the agent makes is information about the guardrails. Keep a simple log during each
iteration, and review it at the retrospective.

### The log

```text
Date        Story      What happened                                          Caught by
2026-12-15  POST-001   Proposed changing comment counts (Comments part)       Person, during build
2026-12-15  POST-001   List showed full post text; no scenario asked          Fresh-session review
2026-12-16  POST-002   Wanted to change the site-wide "not found" message     Agent stopped and asked
2026-12-17  POST-003   Edited an existing test's expected date                Automatic check
```

### At the retrospective

For each entry, ask: **if this happened again, what would catch it earlier, or prevent it?** Then
move it one level up the guardrail ladder (section 5):

| Logged slip | Becomes |
|-------------|---------|
| Proposed changes outside the story (twice) | A clearer **Don't touch** on every story card, and an automatic check |
| Extra behaviour no scenario asked for | A line in the general working rules: "Build only what the current scenario asks" |
| Edited an existing test | Already caught by a check; add a reminder to the Green prompt |
| Missed boundary cases | A rule for writing scenarios: "Every time-based rule gets a boundary scenario" |

**Anything that happens twice becomes a guardrail.** Over a few iterations, the agent's working
rules, the scenario checklist and the automatic checks become a record of everything the team
has learned. That's how the process gets better without depending on anyone remembering.

---

## Quick reference

| Moment | Do |
|--------|----|
| Before a story | Make sure the story card has an Intent, Business Rules (BR), a short Read list and clear Don't touch areas |
| Start of a session | One story per session; agent summarises back; you confirm |
| Each scenario | Red (approve the test) → Green (never change the test) → Refactor → commit |
| The agent stops | Make the decision it handed back; record it if it matters |
| You see drift | Bring it back to the current scenario, or commit and start a fresh session |
| Review | Fresh-session review first, then tests line by line, then code, then documents |
| Each iteration | Review the slip log; move repeated slips up the guardrail ladder |
