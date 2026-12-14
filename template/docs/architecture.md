# Architecture: {{project_name}}

<!-- TODO: System layer, always short (1-2 pages). Fill in once Phase 1 decisions are made. -->

Stack: {{stack}}. Modules live in {{modules_dir}}/<Module>/.
<One sentence on the architecture style, e.g. modular monolith, one database (ADR-0002).>

## Modules
| Module | Owns (data) | Depends on (contracts only) | Owner |
|--------|-------------|------------------------------|-------|
| <Name> | <tables / stores> | <other modules> | <person> |

## How modules talk
Through each module's contract.md and published events. Never call another module's internals.

## Cross-cutting rules
- <Rule> (ADR-<nnnn>), enforced by .claude/rules/<file>.md
