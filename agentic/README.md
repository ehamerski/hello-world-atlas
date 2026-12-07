# Agentic inputs and templates

This folder holds the inputs for the [agentic method](../docs/agentic/method.md):
a spec template and four prompts. With them, a reader can ask any AI coding
tool for a new Hello World implementation by changing only the values in the
spec. The files work with a chat window, an IDE extension, a command-line
agent or a cloud agent; none of them names a vendor.

## What is in this folder

| File | Method step | What it is for |
|---|---|---|
| [`spec-template.md`](spec-template.md) | 1. Spec | The inputs: language, category, operating system, toolchain preference, constraints, and the "done when" condition |
| [`prompts/01-plan.md`](prompts/01-plan.md) | 2. Plan and 3. Tasks | Asks for a plan and a task list, and no file changes |
| [`prompts/02-implement.md`](prompts/02-implement.md) | 4. Implement | Builds one task from the templates |
| [`prompts/03-verify.md`](prompts/03-verify.md) | 5. Verify | Runs the verification script and reports its output |
| [`prompts/04-review.md`](prompts/04-review.md) | 6. Review | A fresh session compares the diff with the spec |

The files reuse what the repository already has: the
[script contract](../CONTRIBUTING.md#script-contract), the files in
[`docs/templates/impl/`](../docs/templates/impl/README.md), and
`scripts/verify-all.sh` as the check. Nothing in this folder repeats them.

## How to use it

1. **Copy the spec.** Copy `spec-template.md` to a place outside this
   folder (or to a new file in a branch of your own) and fill in every field
   in the *Your value* column. Replace each `<placeholder>`. Keep the
   "Done when" lines and add your own below them.
2. **Open a separate working copy.** Create a Git worktree on a new branch
   so the agent cannot change the branch you are working on. A new worktree
   has no installed dependencies, so the agent runs the install step there.
3. **Run the four prompts in order.** Paste a prompt into your tool, replace
   each `<placeholder>` in it with a path or a value, and read the answer.
   Between prompts, you are the gate: continue only when the "What to check
   at the gate" list at the end of the prompt file is satisfied.
4. **Run the implement prompt once per task** of the approved plan, and
   verify each task before you start the next. One task is active at a time.
5. **Start the review in a fresh session.** A reviewer that did not write the
   code does not share its assumptions.
6. **Run the repository checks** listed in
   [CONTRIBUTING.md](../CONTRIBUTING.md) before you open a pull request.

## How to fill in the spec

| Field | How to choose |
|---|---|
| Language | Use the folder name under `languages/`. A language that is not there yet needs its own overview, `meta.yml` and entry in `languages/APPROVED.txt` first; see [CONTRIBUTING.md](../CONTRIBUTING.md) |
| Category | `cli` prints, `desktop` opens a window, `web` serves a page, `web-<frontend>` adds a front-end framework, `mobile-<platform>` runs on a phone or emulator |
| Operating system | Name the one you can verify on. The agent cannot run the script on another system, and the README must say "not verified" for the rest |
| Toolchain preference | Name a compiler, framework or GUI toolkit, or write "agent chooses and justifies". A choice needs an official source |
| Constraints | One line each. A rule that must hold every time belongs in the harness (a permission rule or a hook), not only in the prompt |

## Why the prompts look the way they do

Each design choice follows guidance that the vendors publish. The
[method page](../docs/agentic/method.md#what-current-vendor-guidance-says)
lists the sources and the date they were read (2026-11-24).

- **A "done when" condition in the spec**: Anthropic, OpenAI and GitHub all
  advise a scoped task with a stated end condition.
- **A plan before any file changes**: all three advise planning first for
  complex work.
- **A script the agent runs itself**: Anthropic advises giving the agent a
  check it can run; here the check is `run.sh --verify`.
- **A review against the spec**: Anthropic advises reviewing the diff
  against the spec file, and OpenAI offers `/review`.
- **Short files that point to the repository**: the prompts name the script
  contract instead of copying it, because vendors advise short instruction
  files.

## Limits

- The prompts were written from the method page and the repository's
  contract. They are a starting point: change the wording to suit your tool.
- A prompt does not enforce anything. Only the verification script shows
  that the program runs.
