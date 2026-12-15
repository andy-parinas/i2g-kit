# Architecture: {{project_name}}

<!-- TODO: System layer, always short (1-2 pages). New project: add parts as Intents need them.
     Existing project: map only the areas a ticket touches; leave the rest "not yet mapped". -->

Stack: {{stack}}. Parts live in {{modules_dir}}/<Part>/.
<One sentence on the architecture style, e.g. parts that talk only through contracts (ADR-0002).>

## Parts
| Part | Owns (data) | Uses (contracts only) | Code is currently in | Owner | Mapped |
|------|-------------|-----------------------|----------------------|-------|--------|
| <Name> | <data> | <other parts> | <folder, or files if spread out> | <person> | <date> |

## How parts talk
Through each part's CONTRACT.md and published events. Never call another part's internals.

## Cross-cutting rules
- <Rule> (ADR-<nnnn>), enforced by .claude/rules/<file>.md
