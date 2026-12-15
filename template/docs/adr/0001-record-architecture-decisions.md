ADR-0001: Record decisions as decision records

Status:      Accepted
Date:        {{date}}
Decided by:  <!-- TODO: technical lead -->
Parts:       all

Context:     AI agents start each session with no memory, and people join and leave. Decisions
             made in conversation are lost, and agents may "improve" code that was designed
             that way on purpose.
Options:     1. Rely on code comments and chat history
             2. Short decision records in docs/adr/, indexed in docs/adr/README.md
Decision:    Option 2.
Because:     The reasons for decisions are versioned next to the code, where people and agents
             can read them.
Costs:       Writing them takes discipline.
Enforced by: The Definition of Done requires a record for any decision with real alternatives.
Revisit:     If records stop being read, or are no longer kept up to date.
