---
name: new-hello-world
description: Creates one new Hello World implementation (languages/[language]/[category]/) from the repository templates and checks it with run.sh --verify. Use when the user asks to add a language or a category, or gives a filled-in agentic spec.
license: Apache-2.0
compatibility: Needs a clone of this repository, a POSIX shell, git, and the toolchain of the chosen language.
metadata:
  scope: one implementation per run
---

# New Hello World implementation

Build one implementation, check it, and stop. Do not merge, push or start a second one.

## Before you start

1. Read the spec. If the user gave no spec, ask for the values in `agentic/spec-template.md` (language, category, operating system, toolchain preference, constraints). Do not guess them.
2. Read the "Script contract" section of `CONTRIBUTING.md` and `docs/templates/impl/README.md`.
3. Work in a Git worktree on a new `feat/<language>-<category>` branch, never in the shared checkout. Run `git worktree list` first to see where you are.

## Steps

1. Create the folder from the templates:

   ```sh
   mkdir -p languages/<language>/<category>
   cp docs/templates/impl/README.md docs/templates/impl/*.sh languages/<language>/<category>/
   ```

2. Replace every `TODO(template)` and `<placeholder>`. Keep only the script for your category. Write a comment above each step that says why the step exists.
3. State a fact (year, designer, command) only if you read it in an official source. Cite it in the README. If you find no source, leave the fact out and say so.
4. Register the folder: add it to the language's line in `languages/APPROVED.txt` and under `categories:` in `languages/<language>/meta.yml`. Then run `python3 scripts/gen-readme.py`.
5. Check the work, in this order, and read each output:

   ```sh
   grep -rn 'TODO(template)\|TEMPLATE' languages/<language>/<category>   # must print nothing
   shellcheck -S warning languages/<language>/<category>/*.sh
   scripts/check-language.sh <language>
   scripts/verify-all.sh <language>/<category>
   ```

## Done when

`scripts/verify-all.sh <language>/<category>` has printed `Hello, World!` for this implementation in this session, and the other checks above pass. Paste the command and its output in your answer. If a check fails, fix the cause; do not edit a check, skip it or reword its output. If you cannot fix it, say which check failed and why.

## Gotchas

- Run one `verify-all.sh` at a time: parallel runs clash on port 8080 and on the desktop.
- Web servers must bind to `PORT` (default `8080`).
- Run Node and npm through `/bin/sh`, not `zsh`.
- A new worktree has no installed dependencies; run `./install.sh` there.
- Never put a secret in a script, a README or a commit message.
