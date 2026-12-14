# Features

One folder per story: `i2g/features/<ID>-<short-name>/` holding story.md and scenarios.feature.
These are temporary planning packets. Code and tests live in their modules, not here.

- Start from i2g/features/_template/.
- Work on each story in a branch named story/<ID>; the CI checks read the ID from it.
- When a story is done, /finish-story <ID> moves its folder to i2g/features/_done/.
