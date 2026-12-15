# Stories

One folder per story: `stories/<ID>-<short-name>/` holding story.md (the story card) and
scenarios.feature. These are temporary planning packets. Code and tests live in their parts.

- Start from stories/_template/. For existing code, pin today's behaviour first with a
  characterisation story (docs/templates/characterisation-story.md).
- Each story names its Intent (`Intent:`) and, if there is one, its ticket (`Ticket:`).
- Work on each story in a branch named story/<ID>; the checks read the ID from it.
- When a story is done, /finish-story <ID> moves its folder to stories/_done/.
