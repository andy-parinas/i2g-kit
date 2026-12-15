# <Part> part

<!-- Copy to {{modules_dir}}/<Part>/AGENTS.md, together with module-CLAUDE.md (as CLAUDE.md).
     If the part's code is spread across folders, put both in docs/parts/<Part>/ and add
     docs/parts/<Part>/AGENTS.md to the Read list of every story in this part.
     Add to the root AGENTS.md; never repeat or contradict it. Keep it short. -->

Owner: <name>. Rules: BR-<PART>-n in SPEC.md. Owns: <data>.

## Where the code is
- <folder or files>: <what they do>

## Boundaries
- Other parts use this part only through CONTRACT.md.
- This part uses other parts only through their CONTRACT.md: <list>

## Things to know
- <Anything special about working in this part, e.g. fakes to use in tests>

## Commands
- Run this part's tests: {{test_module_cmd}}
