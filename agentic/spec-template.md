# Spec: <language> · <category>

Copy this file, fill in every field, and give the copy to the agent. The
agent reads this file instead of your chat history, so a new session can
continue from it. See [`README.md`](README.md) for how to fill it in.

## Inputs

| Field | Your value | Allowed values |
|---|---|---|
| Language | `<language>` | A folder name under `languages/`, or a new language that is first added to `languages/APPROVED.txt` |
| Category | `<category>` | `cli`, `desktop`, `web`, `web-<frontend>` or `mobile-<platform>` |
| Operating system | `<os>` | The system you verify on. This repository's development machine is macOS Intel; Linux and Windows (Git Bash or WSL) are documented but checked only where a run passed |
| Toolchain preference | `<toolchain>` | The compiler, framework or GUI toolkit you want, or "agent chooses and justifies" |
| Constraints | see below | Anything the agent must not do or must respect |

## Constraints

List one constraint per line. Delete the examples that do not apply.

- Install nothing without asking, and never run `sudo`.
- No network access at run time.
- Use only the toolchain named above.
- `<your own constraint>`

## Done when

These lines come from this repository's script contract. Keep them, and add
your own lines below them.

- `languages/<language>/<category>/` holds `install.sh`, `run.sh`, a
  `README.md` and, for a compiled language, `build.sh`, all copied from
  `docs/templates/impl/`.
- `scripts/verify-all.sh <language>/<category>` exits with status 0.
- `run.sh --verify` exits on its own and prints `Hello, World!` to standard
  output.
- Every fact in the README (year, designer, command) cites a source that
  was read.
- `<your own acceptance line>`

## Out of scope

List what the agent must not touch, for example other languages, the site
or the scripts folder.

- `<your out-of-scope item>`
