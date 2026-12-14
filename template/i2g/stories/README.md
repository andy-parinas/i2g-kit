# Stories

One folder per story: `i2g/stories/<ID>-<short-name>/` holding story.md and scenarios.feature.
These are temporary planning packets. Code and tests live in their modules, not here.

- Start from i2g/stories/_template/.
- Work on each story in a branch named story/<ID>; the CI checks read the ID from it.
- When a story is done, /finish-story <ID> moves its folder to i2g/stories/_done/.
