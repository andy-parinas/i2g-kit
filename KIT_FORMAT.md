# Kit format (schema 1)

The contract between this repository and the `i2g` CLI. Content changes that stay within
this format need no new CLI release.

## Layout

```text
kit.toml        Manifest (required)
KIT_VERSION     Current version; must match the git tag without the "v" (1.2.0 -> v1.2.0)
template/       Files copied into projects, paths relative to the project root
presets/        One <name>.preset per stack
```

## Presets

Plain `key=value` lines; `#` starts a comment. A preset must define every placeholder whose
`source` is `"preset"` in `kit.toml`. Values are used as-is (no quoting or escaping).

## Placeholders

`{{name}}` anywhere in a template file (including inside `${...}` and code blocks) is replaced
with its value. Only names declared under `[placeholders]` are replaced; other `{{...}}` text,
such as `${{ github.head_ref }}` in workflow files, is left alone. After applying, no declared
placeholder may remain unfilled.

Human placeholders are not touched by the CLI: `<!-- TODO: ... -->` (complete once during setup)
and `<Angle brackets>` (complete each time a template is copied).

## Strategies

| Strategy | Behaviour when the target is missing | Behaviour when the target exists |
|----------|--------------------------------------|----------------------------------|
| `create-only` (default) | Create from template | Leave untouched; report as skipped (`on_conflict = "warn"` prints a merge note) |
| `block` | Create from template | Replace the text between `block_start` and `block_end`; if no markers, append the block. Everything outside the markers is kept |
| `append-lines` | Create `target` | Append each template line not already present in `target` |

A `[[files]]` entry may set `target` to write to a different path than `path`.
Files keep their executable bit from the template.

## Compatibility

- `schema` changes only when this format changes incompatibly.
- `min_cli` is the oldest CLI that understands everything this kit uses. Older CLIs must refuse
  to apply the kit and say which version is needed.
- Releases are git tags `vMAJOR.MINOR.PATCH`. The CLI applies tags only, except from a local path.
