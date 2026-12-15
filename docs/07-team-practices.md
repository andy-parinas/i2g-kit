# Intent to Green: Team practices

Documents 01 to 06 describe the process and how to start a project with it. This document is
about running it as a **team**, week after week: who is responsible for what, how approvals and
reviews work, the rhythm of the work, how to tell whether it's working, and how to bring new
people and new teams in.

The examples continue with the team blog: Ana (product owner), Sam (technical lead), Maya
(Posts owner), Leo (Comments owner) and the developers.

---

## 1. Roles and responsibilities

### The roles

| Role | Responsible for | Not responsible for |
|------|-----------------|---------------------|
| **Product owner** | Writing Intents; ordering stories; accepting finished work; closing Intents | Deciding how things are built |
| **Technical lead** | Dividing the system into parts; founding decisions; approving specs; the general working rules for the agent | Deciding what's worth building |
| **Part owner** | Their part's Business Rules (BR), contract and part rules; approving changes to them | Other parts' rules |
| **Developer** | Working with the agent through the build loop; approving tests; reviewing other developers' work | Approving their own work |
| **Agent** | Drafting, building, checking and reviewing, always inside a story and its guardrails | Any decision that belongs to a person |

One person can hold several roles in a small team. The agent can never hold a person's role.

### Who decides, who approves

| Artifact | Written or drafted by | Approved by | Must not approve it |
|----------|----------------------|-------------|---------------------|
| Intent | Product owner | Product owner, after the agent's review | The agent |
| Decision record | Agent writes up the person's decision | Technical lead (or part owner, for one part) | The agent |
| Business Rules (BR) | Agent drafts | The part's owner | The agent |
| Story order | Agent proposes | Product owner | |
| Scenarios | Agent drafts; people add | Product owner and technical lead | |
| Test | Agent or developer | The developer directing the story | The agent |
| Change (code and tests) | Agent | A second developer, after a fresh-session agent review | The developer who directed it |
| Story done | | Product owner accepts it | |
| Intent closed | Agent drafts the result | Product owner | The agent |

### The one rule that never bends

**Nobody approves their own work.** The developer who directed the agent on a story is not the
person who approves the change. The agent session that built a change doesn't review it. The
person who wrote a rule isn't the only one who checks a story against it.

In a team of one or two, this is hard. Then:

- use a **fresh agent session** for every review, so at least the agent's review is independent;
- leave a gap of time before reviewing your own work, and review it against the scenarios, line
  by line, not from memory;
- get a second person for anything risky: security, payments, data changes, contract changes.

---

## 2. Working agreements

Write the team's agreements down, so they don't depend on memory. Most of them already live in
`docs/workflow.md` (document 05, Step 1.3). Add these:

| Agreement | Blog example |
|-----------|--------------|
| **Story size** | A story fits in one agent session and one day of review. Bigger stories are split |
| **Work in progress** | Each developer has at most one story in progress |
| **Review time** | Reviews are picked up within half a working day |
| **Stops** | When the agent stops and asks, the person answers the same day or reassigns the story |
| **Changes to rules** | A change to a Business Rule (BR) or contract is reviewed by that part's owner |
| **Changes to agent rules** | Changes to `AGENTS.md` or a part's rules file are reviewed by the technical lead |
| **Known issues** | Anything noticed outside the story is written down and raised as a ticket, never fixed in passing |

Review the agreements at the retrospective whenever one keeps being broken: either the
agreement is wrong, or something is making it hard to keep.

---

## 3. The rhythm of the work

### Every day

- **Pick up stories in order.** The next story is whichever Ready story is highest in the
  product owner's order.
- **Answer stops quickly.** An agent waiting for a decision is a developer waiting too.
- **Review promptly.** A small change reviewed today is easier than a pile reviewed on Friday.
- **Keep the slip log.** One line each time the agent does something it shouldn't, or misses
  something (document 04, section 8).

A short daily check-in works well around three questions: *What's ready? What's waiting for a
decision? What's waiting for review?*

### Every iteration (one or two weeks)

| Meeting | Who | What happens |
|---------|-----|--------------|
| **Refinement** | Product owner, technical lead, part owners | Next stories get their scenarios and story cards; the Definition of Ready is checked |
| **Demo** | Everyone, plus interested users | Finished stories are shown working; the product owner accepts them |
| **Retrospective** | The team | The slip log and the working agreements are reviewed; repeated problems become guardrails |

### Every Intent

- **Start:** the product owner writes the Intent; the agent reviews it; it's approved and listed
  in `docs/product.md`.
- **During:** the Intent's success measures guide every refinement decision. If a proposed story
  doesn't serve them, it belongs to a different Intent.
- **End:** the product owner checks the measures against the real system, records the result
  and closes the Intent (document 03, Stage 6).

### Every release

Check that what's being released matches the closed stories, and that `docs/product.md`
describes the product as it will be after the release.

---

## 4. Reviews

Every change gets three reviews, in this order. Each one filters what the next has to look at.

| Review | By | Looks for |
|--------|----|-----------|
| **1. Automatic checks** | Tools | Every scenario has a test; nothing outside the story changed; tests and quality checks pass |
| **2. Fresh-session agent review** | An agent session that didn't build the change | Scenarios without tests; behaviour no scenario asks for; broken rules or decisions; changed tests; needless complexity |
| **3. Person's review** | A developer who didn't direct the story | Every test, line by line; that the code does only what the scenarios ask; documents updated |

### What good review looks like

- **Reviewers read the scenarios first**, then the tests, then the code. The question is never
  "does this look good?" but "does this do exactly what the scenarios say, and nothing else?"
- **Every changed or deleted test is a stop sign.** It's accepted only if a person decided it,
  and the reason is written down.
- **Extra behaviour is a finding**, even if it seems useful. Useful extras become their own
  stories.
- **Comments are about the change, not the person**, and every finding says what would make it
  acceptable.

### Review load

Agent-written changes arrive faster than people can review them, so the team must manage review
as carefully as building:

- keep stories small (one scenario per commit, one session per story);
- don't start a new story while your last one waits for review: review someone else's instead;
- if reviews pile up, stop starting stories until they clear.

---

## 5. The retrospective

The retrospective is where the process improves. With an agent in the team, it has a specific
job: **turn the agent's repeated slips into guardrails.**

### Running it

1. **Read the slip log** from the iteration.
2. **Group the slips:** working outside the story, extra behaviour, missed edge cases, changed
   tests, misunderstood rules, stale documents.
3. **For each slip that happened twice or more**, choose a guardrail one level stronger than
   whatever failed (document 04, section 5):

   | Last time it was caught by... | Add |
   |-------------------------------|-----|
   | Nobody (it reached users) | A test, and a rule for writing scenarios |
   | A person's review | A line in the agent rules, or a part rule |
   | The agent review | An automatic check |
   | An automatic check | Probably fine already; check the check is required |

4. **Review the working agreements:** which were hard to keep, and why?
5. **Pick at most three changes.** More than that rarely all happen.
6. **Write down who makes each change** and check them at the next retrospective.

### Keeping the agent rules healthy

The agent rules (`AGENTS.md` and each part's rules) grow from retrospectives. Left alone, they
also grow stale and long, and long rule files are followed less well. Once a month or so:

- remove rules that no longer apply;
- merge rules that say the same thing;
- move part-specific rules out of the general file and into the part's file;
- replace rules that keep being broken with automatic checks;
- check nothing contradicts anything else.

---

## 6. Measuring whether it's working

Measure a few things consistently, and look at the trend, not single numbers.

| Measure | How | What it tells you |
|---------|-----|-------------------|
| **Intent outcomes** | Of closed Intents, how many were achieved, partly achieved, abandoned | Whether the team builds the right things |
| **Lead time** | Days from Intent approved to Intent closed | How quickly goals become reality |
| **Story time** | Days from a story being Ready to Done | Whether stories are small enough |
| **Review wait** | Hours a change waits for a person's review | Whether review is the bottleneck |
| **Rework** | Stories reopened after the product owner accepted them | Whether scenarios capture what people meant |
| **Escaped defects** | Bugs found in the live system | Whether tests check the right things |
| **Agent slips** | Slip log entries per story, by kind | Whether the guardrails are improving |
| **Stops** | How often the agent stops to ask, and why | Too few may mean it's guessing; too many may mean stories or documents are unclear |

### Watch for these patterns

| Pattern | Usually means | Try |
|---------|---------------|-----|
| Many Intents "partly achieved" | Intents too big, or measures too ambitious | Smaller Intents; sharper measures |
| Story time rising | Stories too big, or too many stops | Split stories; improve story cards |
| Review wait rising | More code than reviewers | Limit stories in progress; review before starting |
| Rework rising | Scenarios missing what users meant | More product owner involvement in scenarios |
| Escaped defects rising | Missing "must not happen" and boundary scenarios | Scenario-writing rules; review scenarios harder |
| Slips not falling | Retrospective changes not landing | Fewer changes per retrospective; check they happened |

---

## 7. Bringing new people in

A new team member learns Intent to Green fastest by doing one story with someone who knows it.

**Their first week:**

1. **Read** documents 01 (introduction) and 02 (worked example).
2. **Read the project's own documents:** `docs/product.md`, the active Intents, `docs/architecture.md`,
   `docs/workflow.md`, `AGENTS.md`.
3. **Pair on one story**, watching: from reading the story card to merging.
4. **Lead one story**, with the experienced person watching and reviewing.
5. **Review someone else's story.**
6. **Read** documents 03 and 04 as reference, as questions come up.

The project's documents are the best onboarding there is. If a new person can't understand
something from them, that's a finding: fix the document.

---

## 8. Several teams on one system

When more than one team works on the same system, the parts and their contracts become the
boundaries between teams.

| Practice | Why |
|----------|-----|
| **Each part has one owning team** | Someone is always responsible for its rules and contract |
| **Teams change other teams' parts only through stories approved by the owner** | No surprise changes |
| **Contract changes need a decision record**, agreed by every team that uses the contract | A contract is a promise to other teams |
| **Shared rules live in the general agent rules; team or part rules live in their own files** | Each team's agent reads what applies to it |
| **Intents can span teams**, but each story belongs to one part and one team | Ownership stays clear |
| **The technical leads meet regularly** to review decisions that affect several parts | Founding decisions stay coherent |

The same Intent can drive stories in several parts and teams. The Intent's product owner keeps
the order across them; each team builds its own stories.

---

## 9. Security and safety

Working with an agent adds a few responsibilities that belong to the team, not to the agent.

| Practice | Why |
|----------|-----|
| **The agent can't read secrets** (passwords, keys, customer data) | It doesn't need them, and anything it reads could end up in code or output |
| **The agent can't change how releases happen, or the automatic checks** | It shouldn't be able to weaken its own guardrails |
| **Changes to agent rules, checks and settings are reviewed like code** | They control what the agent can do |
| **Security-sensitive parts get a second person's review on every change** | Mistakes there cost the most |
| **Anything the agent adds from outside (a dependency, a copied example) is approved by a person** | Outside code is a common way for problems to get in |
| **Test data is never real customer data** | Tests and logs are read by people and agents |

---

## Quick reference

| When | Practice |
|------|----------|
| Always | Nobody approves their own work |
| Every day | Pick up in order; answer stops; review promptly; log slips |
| Every iteration | Refinement, demo, retrospective; at most three improvements |
| Every Intent | Written by the product owner; measured at the end; closed with a result |
| Every change | Automatic checks → fresh-session review → person's review |
| Every month | Clean up the agent rules |
| Every new member | Read 01 and 02, pair on one story, lead one, review one |
