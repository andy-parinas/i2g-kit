<PART>-000  Pin down how <area> behaves today
Intent:         <the Intent that needs this area changed>
Ticket:         <key>
Part:           <part>
Business Rules: <the current rules being pinned>
Depends on:     none

<!-- Copy to stories/<PART>-000-current-<area>/story.md, with a scenarios.feature.
     For existing code only: pin today's behaviour before changing it. -->

As the team I want today's <area> behaviour covered by tests
so that changing it can't break anything unnoticed.

Read:
  - <the part's AGENTS.md and SPEC.md>

Don't touch:
  - <the part's code folders>/**     # this story adds tests only

Note: these tests describe existing behaviour, so each new test should pass straight away.
A failing test means the test is wrong or a bug has been found. A person decides which;
bugs go in docs/known-issues.md.
