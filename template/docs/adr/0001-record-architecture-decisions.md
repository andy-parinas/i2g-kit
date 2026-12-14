---
status: accepted
date: {{date}}
decision-makers: <!-- TODO: tech lead -->
modules: all
---
# Record architecture decisions as ADRs

## Context and Problem Statement
AI agents start each session with no memory, and people join and leave. Decisions made
in conversation are lost, and agents may "improve" code that was designed on purpose.

## Decision Outcome
Chosen option: "MADR-format ADRs in docs/adr/, indexed in docs/adr/README.md".

### Consequences
* Good, because the reasons for decisions are versioned next to the code.
* Bad, because writing them takes discipline; the Definition of Done enforces it.

### Confirmation
The Definition of Done requires an ADR for any decision with real alternatives.
