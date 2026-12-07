# Agent roles and instruction files

The [agentic method](method.md) has six steps. This page says who does each
step. It splits the work into four roles (planner, implementer, verifier and
reviewer), says what each role may do, and shows where to write the
instructions so that the main coding tools find them.

- [Why separate roles](#why-separate-roles)
- [The four roles](#the-four-roles)
- [What each role reads and writes](#what-each-role-reads-and-writes)
- [Instruction files side by side](#instruction-files-side-by-side)
- [A layout that works with every tool](#a-layout-that-works-with-every-tool)
- [An example role file](#an-example-role-file)
- [Sources](#sources)

## Why separate roles
A role is a set of instructions, a set of allowed actions and a set of files to
read. One agent can play all four roles one after the other, or four agents can
play one each. What matters is that the roles stay separate, for two reasons:

- **A reviewer that did not write the code is less likely to share its blind
  spots.** Anthropic recommends using a subagent to review the diff against the
  spec file, and OpenAI describes `/review` as a way to review changes.
- **Each role needs fewer permissions than a single do-everything agent.** A
  planner needs to read, not write; a reviewer needs to read and run, not edit.

A role is not a product feature. It is a way to write the instructions. A
person is still the gate after each step, as in the method page.

## The four roles
| Role | Method step | Job | May | May not |
|---|---|---|---|---|
| **Planner** | 2. Plan, 3. Tasks | Reads the spec and the repository, proposes the plan, and splits it into small tasks that each have a "done when" condition | Read any file; run read-only commands; write the plan file | Change code, scripts or documents of the product |
| **Implementer** | 4. Implement | Does one task in its own Git worktree, starting from the templates, and commits after each finished piece | Create and edit the files that the task lists; run the implementation's own scripts; commit on its own branch | Touch files outside the task; change the plan or the spec; merge; push to a shared branch; claim the task is done |
| **Verifier** | 5. Verify | Runs the verification script and reports its exact output | Run `scripts/verify-all.sh` for the one implementation in the task; read logs | Edit any file to make a check pass; skip or reword a failing check |
| **Reviewer** | 6. Review | Compares the diff with the spec in a fresh session and lists gaps | Read the diff, the spec and the cited sources; run read-only commands | Edit the code it reviews; approve its own work |

The verifier is a role, but its work is done by a script. The agent
in this role only starts the script and copies what it printed, so the result
does not depend on the agent's opinion (see
[Why the verification step is a script](method.md#why-the-verification-step-is-a-script)).

The "may not" column is what the instruction says. An instruction is advice that
the model may ignore. Anthropic states that rules the program must always apply
belong in deterministic settings (hooks, permission rules, the sandbox), not in
the prompt. For a role such as the reviewer, restrict the tools as well as
asking: the example [below](#an-example-role-file) lists only read tools.

## What each role reads and writes
| Role | Reads | Writes |
|---|---|---|
| Planner | The spec; the instruction file; [`docs/templates/impl/`](../templates/impl/README.md); the existing implementations of the same category | The plan and the task list |
| Implementer | One task; the instruction file; `scripts/common.sh`; the templates | The files of the task, on its own branch |
| Verifier | The task's acceptance condition; the output of `run.sh --verify` | A report that holds the command and its output |
| Reviewer | The spec; the diff; the sources the diff cites | A list of gaps, or approval |

All four read the same instruction file. It holds what none of them can work
out alone: the commands to build and check, and the rules of the repository.

## Instruction files side by side
Each tool reads its own file name. The facts in this table are from each
vendor's documentation (see [Sources](#sources)).

| Tool | File and place | How several files combine |
|---|---|---|
| Claude Code | `CLAUDE.md` in the project root or in `.claude/`; `~/.claude/CLAUDE.md` for all projects; `CLAUDE.local.md` for private notes; `.claude/rules/` for rules scoped to part of the code | Every file found from the working directory upward is concatenated; files in subfolders load on demand. The documentation also says Claude Code can read `AGENTS.md` |
| GitHub Copilot | `.github/copilot-instructions.md` for the repository; `.github/instructions/*.instructions.md` with an `applyTo` pattern for some paths; `AGENTS.md` anywhere in the repository; a single `CLAUDE.md` or `GEMINI.md` in the root | The repository-wide and path-specific sets are both used; the nearest `AGENTS.md` wins; personal instructions rank above repository instructions, which rank above organization instructions |
| OpenAI Codex | `AGENTS.md`, or `AGENTS.override.md`, in `~/.codex` and from the project root down | Concatenated from the root to the current folder, so closer files come later and override broader ones; the combined size has a default cap of 32 KiB |
| Gemini CLI | `GEMINI.md` in `~/.gemini/`, the project folder and its parents, and subfolders; the `context.fileName` setting can add other names such as `AGENTS.md` | All files found are concatenated and sent with every prompt |
| The `AGENTS.md` convention | `AGENTS.md` at the repository root and in subfolders | The nearest file in the tree wins; what the user types in the chat overrides everything |

Two points follow from the table:

- **`AGENTS.md` is the one file that most tools read.** The agents.md site
  lists Codex, Cursor, Gemini CLI and the Copilot coding agent among the tools
  that support it, and the Copilot and Claude Code documentation each
  describe reading it. The site describes the format as a "README for agents",
  stewarded by the Agentic AI Foundation under the Linux Foundation.
- **Tools differ in the details.** Some combine every file, and some let the
  nearest file win. Do not depend on the order in which files load.
  Put each rule in one place.

## A layout that works with every tool
This layout is a recommendation of this project, not a vendor standard. It
keeps one source of truth and lets each tool find it.

```text
AGENTS.md                      # shared rules for every tool: commands, script contract, limits
CLAUDE.md                      # one line that points to AGENTS.md, plus any Claude Code only notes
.github/copilot-instructions.md  # optional: a short pointer, only if Copilot needs it
agentic/
  spec-template.md             # the inputs (step 1)
  prompts/                     # one prompt per role: plan, implement, verify, review
docs/templates/impl/           # the files an implementation starts from
scripts/verify-all.sh          # the check that the verifier role runs
```

Rules for the instruction file:

1. **Keep it short.** Both Anthropic and OpenAI advise that a short, accurate
   file is more useful than a long one that is full of vague rules, because
   it is loaded into every session.
2. **Write what the agent cannot work out.** The exact build, test and
   check commands, the layout of the repository and the rules that differ
   from the usual ones. Do not copy what the code already shows.
3. **Say what done means.** For this repository: `run.sh --verify` exits on its
   own and prints `Hello, World!`.
4. **Point to the script contract and the templates; do not repeat them.** A
   copy goes out of date.
5. **Move repeated procedures into skills** and keep hard rules in settings that the tool enforces.
6. **Do not put secrets or personal data in an instruction file.** The file is
   committed and read by every session.

## An example role file
Claude Code reads a role from a Markdown file in `.claude/agents/`. The file
has YAML frontmatter (`name` and `description` are required; `tools` and
`model` are optional) and a body that becomes the system prompt. This reviewer
can read and search but cannot edit, because Write and Edit are not in `tools`.

```markdown
---
name: reviewer
description: Reviews a diff against the spec. Use after an implementation is verified.
tools: Read, Glob, Grep, Bash
model: sonnet
---

You review a change against the spec. You do not edit files.
1. Read the spec and the diff.
2. For every requirement in the spec, say met or not met, with the file and line.
3. Check that each fact (year, designer, command) cites a source.
4. Run `scripts/check-language.sh` for the language and report its output.
5. Report gaps that affect correctness first. Say "approved" only if there are none.
```

The `Bash` tool is in the list so that the reviewer can run the check in step 4,
but a shell can also write files. To prevent that, add a permission rule or
a hook as well; the prompt alone does not enforce it.

Other tools have their own formats for the same idea: Copilot has custom agents.
See each tool's documentation for its format.

## Sources
All pages were read on 2026-11-24. The research notes are kept by the
maintainers; each row names the page itself.

| Claim | Source |
|---|---|
| Subagent files: location, frontmatter fields, system prompt in the body, `tools` list, example with `Read, Grep, Glob` | Anthropic, Create custom subagents: <https://code.claude.com/docs/en/sub-agents.md> |
| `CLAUDE.md` places and scopes, concatenation, `.claude/rules/`, reading `AGENTS.md`, hooks for enforcement | Anthropic, How Claude remembers your project: <https://code.claude.com/docs/en/memory> |
| Review against the spec with a subagent; short `CLAUDE.md`; hooks versus prompts | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |
| Copilot instruction files, `applyTo`, precedence | GitHub, Adding repository custom instructions for GitHub Copilot: <https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions> |
| Codex `AGENTS.md` and `AGENTS.override.md` discovery, 32 KiB cap; short `AGENTS.md`; `/review` | OpenAI, Custom instructions with AGENTS.md: <https://learn.chatgpt.com/docs/agent-configuration/agents-md> and Codex best practices: <https://learn.chatgpt.com/guides/best-practices.md> |
| `GEMINI.md` load order and `context.fileName` | Google, Gemini CLI, GEMINI.md files: <https://google-gemini.github.io/gemini-cli/docs/cli/gemini-md.html> |
| `AGENTS.md` format, nearest file wins, supporting tools, stewardship | agents.md: <https://agents.md> |

The role split, the "may" and "may not" lists and the folder layout are
recommendations of this project and have no external source.
