# Prompt 2: implement

Use this prompt for one task of the approved plan, in a separate Git
worktree. Run it once per task, not once per project.

## Prompt

```text
Work on this task only: `<task from the approved plan>`.
Its acceptance condition is: `<acceptance condition of the task>`.

Read the spec file `<path to your spec>` and the approved plan
`<path to your plan>`. Start from the files in `docs/templates/impl/` and
follow the "Script contract" section of `CONTRIBUTING.md`:

- Every script is POSIX `sh`, starts with `set -eu` and changes to its own
  folder.
- Every script announces each step with `step` and says why with `explain`,
  both from `scripts/common.sh`.
- `install.sh` checks the toolchain and never installs without asking.
- `run.sh --verify` exits on its own and prints `Hello, World!`.

Write teaching comments: say why each step exists. State a fact (a year, a
designer, a command) only if you read it in an official source, and cite it
in the README. If you cannot find a source, leave the fact out and tell me.

Change only the files this task needs. Commit when the task's files are
finished. When done, run `./install.sh`, then `./build.sh` if it exists, then
`./run.sh --verify` in this folder and show me the output. Do not say the
task is done until `run.sh --verify` has printed `Hello, World!` in this
session.
```

## What to check at the gate

- The diff stays inside the task.
- The output of `run.sh --verify` is attached and shows `Hello, World!`.
- No template placeholder is left:
  `grep -rn 'TODO(template)\|TEMPLATE' <folder>` prints nothing.
