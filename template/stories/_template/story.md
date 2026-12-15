<ID>  <Title>
Intent:         <Intent key, e.g. BLOG-10>
Ticket:         <ticket key, or none>
Part:           <the part this story changes>
Business Rules: <BR-...>
Depends on:     <stories that must be done first, or none>

As a <user> I want <behaviour> so that <outcome>.

Read:
  - {{modules_dir}}/<Part>/SPEC.md
  - {{modules_dir}}/<Other>/CONTRACT.md        # contract only
  - docs/adr/<nnnn>-<title>.md

Don't touch:
  - {{modules_dir}}/<Other>/**

Approved test changes:
  # Only if a person decided an existing test must change (e.g. a rule changed on purpose).
  # List each test file and the reason, e.g.:
  # - tests/Feature/Comments/CurrentCommentsTest.php   # BR-COM-2 changed for BLOG-52

Acceptance: ./scenarios.feature
