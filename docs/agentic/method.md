# The agentic method

This page describes the process that produced the implementations in this
repository, made general so that a reader can apply it to any language and
category with any AI coding tool. The process has six steps, and a person
decides at the end of each one. It does not depend on a vendor: every step
works with a chat window, an IDE extension, a command-line agent or a cloud agent.

- [The method in short](#the-method-in-short)
- [The six steps](#the-six-steps)
- [Why the verification step is a script](#why-the-verification-step-is-a-script)
- [Lessons learned](#lessons-learned)
- [What current vendor guidance says](#what-current-vendor-guidance-says)
- [Sources](#sources)

## The method in short
The agent never decides alone what to build or whether the result is good.
A person writes down what is wanted (the **spec**), the agent proposes how
(the **plan**), the plan is split into small **tasks**, the agent
**implements** one task, a script **verifies** the result, and a **review**
compares the result with the spec. A person approves the output of each step before the
next one starts. This person is called the **gate**.

![Six boxes in a row: spec, plan, tasks, implement, verify, review. A human gate follows each box. An arrow leads from verify and from review back to implement.](method-flow.svg)

*The circle with a G is a gate: the point where a person approves the output of a step before the next one starts.*

## The six steps
| Step | Input | Output | Gate: the person checks that |
|---|---|---|---|
| 1. Spec | The wish: a language, a category (`cli`, `desktop`, `web`, `web-<frontend>`, `mobile-<platform>`), an operating system, a toolchain preference and constraints | A written spec with a "done when" condition | The spec says what done means and lists what is out of scope |
| 2. Plan | The spec and the existing repository | A plan: the files to create, the toolchain, the order of work, the risks | The plan covers every item of the spec, and nothing else |
| 3. Tasks | The plan | Small tasks, each with its own acceptance condition | Each task can be finished and checked on its own |
| 4. Implement | One task, the instruction file and the templates | A change in a separate working copy | The change stays inside the task |
| 5. Verify | The change | The output of a script that installs, builds and runs the program | The script ran and exited with status 0 |
| 6. Review | The diff and the spec | A list of gaps, or approval | Every item of the spec is met, and every claim has a source |

Three rules apply to every step:
- **One task is active at a time.** The next task starts after the
  previous one is reviewed and merged.
- **The "done when" condition is written before the work starts.** The
  agent then has a target, and the reviewer has a measure.
- **The agent reads files, not memory.** Everything the agent needs
  (the script contract, the templates, the spec) is in the repository, so a new
  session can continue where an earlier one stopped.

### Step 1: spec
The spec is a short file that holds the inputs. In this repository the
inputs are the language, the category, the operating system, the toolchain
and the constraints (for example "no network access at run time"). The
"done when" condition is already fixed by the repository: `run.sh --verify`
must exit on its own and print `Hello, World!`.
See [`docs/templates/impl/`](../templates/impl/README.md) for the files an
implementation must contain, and the [`agentic/`](../../agentic/README.md)
folder for a spec template and one prompt for each step.

### Step 2: plan
The agent reads the spec and the repository, then proposes a plan without
changing any file. A person reads the plan before any code exists. A wrong
plan costs a few minutes to fix; wrong code costs more.

### Step 3: tasks
Each task produces one reviewable change, for example one implementation
folder. A task states its acceptance condition and the files it may touch.

### Step 4: implement
The agent works in a separate working copy of the repository (a Git
worktree, see [Lessons learned](#lessons-learned)), starting from the
templates and following the script contract: `install.sh`, `build.sh` (for
compiled languages), `run.sh` and a README. The agent commits after each
finished piece of work.

### Step 5: verify
The check is a script, not an opinion. See the next section.

### Step 6: review
A person, or a second agent started in a fresh session, compares the diff
with the spec. The review asks whether each requirement is met and whether
each fact (a year, a designer, a command from the toolchain's
documentation) comes from a source that was read. A reviewer that did not write the
code is less likely to share its blind spots.

## Why the verification step is a script
An agent that reports "done" is describing its own work. A script that
exits with a status is measuring it. This repository uses
[`scripts/verify-all.sh`](../../scripts/verify-all.sh), which runs
`install.sh`, `build.sh` and `run.sh --verify` for one implementation or for
all of them. It passes only when every step exits with status 0 and the
output contains `Hello, World!`. The same script runs on the machine of the
person who contributes and in the optional CI workflows.

## Lessons learned
These lessons come from building this repository with agents. They are
observations from this project, not vendor claims.

| Lesson | What happened | What to do |
|---|---|---|
| **One task at a time** | With several tasks open at once, it was harder to tell which change belonged to which review | Finish and merge a task before the next one starts; chain dependent tasks so that each waits for the one before it |
| **Worktrees for parallel work** | Two sessions in one checkout switched the branch under each other | Give each agent its own Git worktree on its own branch. A new worktree has no installed dependencies or other ignored files, so run the install step in it |
| **Checkpoints** | A long task that was interrupted lost every change that was not committed | Commit after each finished section, and keep scratch files outside folders that a run deletes |
| **Rate limits** | Many agents that ran at the same time made the provider answer with rate-limit errors, and the work stopped | Run at most two agents at once, and put the larger model only where it is needed |
| **Port clashes between parallel verifiers** | Two verification runs started web servers on the default port 8080, and desktop runs competed for the same screen, so correct programs failed | Run one verification at a time. Web servers read the port from the `PORT` variable, so a second run can use another port |
| **Never trust "done" without `--verify`** | A report of a finished task is the agent's own description of its work; only the script shows whether the program runs | Accept a task only when `run.sh --verify` printed `Hello, World!` in this session, and attach its output to the review |

## What current vendor guidance says
Before this page was written, the current official guidance of three
vendors was read. The practices below appear in all three, and the method
above follows them. The sources are in the [Sources](#sources) section.

- **Write a specific task with a "done when" condition.** Anthropic recommends
  a specific prompt; OpenAI recommends context plus a "Done when" condition;
  GitHub describes an ideal task as a clear problem, complete acceptance
  criteria and the files to change.
- **Plan first for complex work.** Anthropic recommends talking the approach through
  before coding; OpenAI offers a Plan mode; GitHub recommends research and
  planning before a pull request.
- **Give the agent a check it can run.** Anthropic states that without a
  pass or fail check, "looks done" is all the agent has.
  OpenAI recommends tests, checks and `/review`; GitHub recommends
  installing dependencies before the agent starts so that it can build
  and test.
- **Keep the instruction file short.** Anthropic and OpenAI both advise
  that a short, accurate file is more useful than a long one, and that
  repeated procedures move into skills.
- **Enforce hard rules outside the prompt.** Anthropic separates instructions
  the model may ignore from rules that the program applies every time, such as hooks and permission rules.
- **Use one worktree per parallel session.** Anthropic and OpenAI both
  recommend it.
- **Start simple.** Anthropic's design guidance recommends the simplest
  solution that works and more complexity only when needed.

## Sources
All pages were read on 2026-11-24.

| Claim | Source |
|---|---|
| Specific prompt; plan first; short `CLAUDE.md`; check to run; review against the spec; hooks versus prompts; parallel sessions in worktrees | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |
| "Done when" condition; Plan mode; `AGENTS.md`; `/review`; common mistakes (no worktrees, full permission too early) | OpenAI, Codex best practices: <https://learn.chatgpt.com/guides/best-practices.md> |
| Clear, well-scoped tasks; acceptance criteria; research and planning before a pull request; dependencies installed before the agent starts | GitHub, best practices for Copilot cloud agent: <https://docs.github.com/en/copilot/tutorials/cloud-agent/get-the-best-results> |
| Simplest solution first; workflows and agents | Anthropic, Building effective agents (published 2024-12-19): <https://www.anthropic.com/research/building-effective-agents> |

The lessons in the previous section are the experience of this project and
have no external source.
