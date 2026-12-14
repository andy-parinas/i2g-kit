# <Module> module

<!-- Copy to {{modules_dir}}/<Module>/CLAUDE.md. Loads only when the agent works in this folder.
     Add to the root CLAUDE.md; never repeat or contradict it. Keep under ~40 lines. -->

Owner: <name>. Rules: BR-<MOD>-n in ./SPEC.md. Owns data: <tables or stores>.

## Boundaries
- Public entry point for other modules: ./contract.md
- Uses other modules only through their contract.md: <list>
- <Events published / consumed>

## Module specifics
- <Key invariants, state machines, fakes to use in tests>

## Commands
- {{test_module_cmd}}
