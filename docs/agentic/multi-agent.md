# Multi-agent setups

The [agentic method](method.md) can run with one agent or with several. This
page shows four ways to split the work between agents, how the agents hand work
to each other, how to run implementers in parallel without them overwriting
each other, where a person approves, and one worked example with Claude Code
subagents. The roles are those of the [agent roles page](agents.md).

- [Start with one agent](#start-with-one-agent)
- [Four ways to split the work](#four-ways-to-split-the-work)
- [An orchestrator with subagents](#an-orchestrator-with-subagents)
- [How agents hand work to each other](#how-agents-hand-work-to-each-other)
- [Parallel implementers in worktrees](#parallel-implementers-in-worktrees)
- [Human approval gates](#human-approval-gates)
- [Worked example: Claude Code subagents](#worked-example-claude-code-subagents)
- [What to avoid](#what-to-avoid)
- [Status of this page](#status-of-this-page)
- [Sources](#sources)

## Start with one agent
A Hello World implementation is a small task. One agent that plays the four
roles one after the other, with a person as the gate after each step, is
enough for it. Anthropic's design guidance recommends "finding the simplest
solution possible, and only increasing complexity when needed". The
Claude Code documentation adds that agent teams "add coordination overhead and
use significantly more tokens than a single session", and that for sequential
tasks, edits to the same file or work with many dependencies, one session or
subagents work better.

Use more than one agent when one of these is true:

- **Context.** A side task, such as running a test suite or reading many
  files, would fill the main conversation with output you do not need
  again. A subagent does the work in its own context and returns a summary.
- **Independence.** The work splits into pieces that touch different files,
  for example two implementations in two folders.
- **A fresh view.** A reviewer that did not write the code starts without the
  author's conversation (see [Why separate roles](agents.md#why-separate-roles)).

## Four ways to split the work
Claude Code has four documented ways to run more than one agent. The table
describes them as Anthropic does; other tools have their own names for similar
ideas (see the [tool guides](tools.md)).

| Way | What it is | Agents talk to each other? | Use it for |
|---|---|---|---|
| **Subagents** | Helpers that one session starts. Each has its own context window, system prompt and tool list, and returns a result to the session that started it | By default they return to the caller. A subagent that Claude named when it started it can also message other named agents | A role with a narrow job: review, verify, search |
| **Parallel sessions in worktrees** | Separate sessions you start yourself, each in its own Git worktree on its own branch | Only if you let Claude pass messages between them (see below) | Parallel implementers that edit different folders |
| **Cross-session messaging** | Claude lists your other sessions and sends one a text message | Yes. A message is text; it is never the sender's conversation or files | Telling a session what landed or what blocks it |
| **Agent teams** (experimental, off by default) | One lead session starts teammates, which share a task list and message each other directly | Yes, directly | Research, review and work that splits into modules |

For the Hello World task the first two are enough. This page uses subagents
for the roles and worktrees for the parallel implementers. Agent teams are
documented as experimental, with limits on resuming a session and on shutdown,
and `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` turns them on. This page does not
use them.

## An orchestrator with subagents
One agent, the **orchestrator**, owns the plan. It does not do the work itself.
It hands each task to a subagent that plays one role, reads what comes back and
decides the next step. Anthropic describes the pattern as "a central LLM
dynamically breaks down tasks, delegates them to worker LLMs, and synthesizes
their results", and recommends it for coding tasks where the number of
changes cannot be predicted in advance.

In Claude Code the orchestrator is the main session. Three shapes occur in
practice, and the documentation names the last two:

- **Chain.** Each subagent finishes and returns a result, and the main
  session passes what the next one needs: implementer, then verifier,
  then reviewer.
- **Parallel.** Independent subagents run at the same time and the main
  session combines the results: two implementers, one per folder.
- **Nested.** A subagent can start subagents of its own, up to three layers
  below the main session by default. This page does not need it. Setting
  `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` to `1` turns nesting off, and leaving
  `Agent` out of the `tools` list of a subagent keeps it from starting others.

Four facts about subagents shape the design:

1. **A subagent starts fresh.** It does not see the conversation, the files the
   main session has read or the skills it has used. Its input is the
   delegation message that the main session writes, plus its own system
   prompt. A rule that the subagent must follow, and that is not in
   the instruction file, goes into that message.
2. **A subagent reads the instruction files.** It loads the `CLAUDE.md` files,
   and the `AGENTS.md` files that the session loads, and it receives a git status
   snapshot. The built-in Explore and Plan subagents skip them.
3. **The tool list is the permission.** A subagent without `Write` and `Edit` in
   its `tools` list cannot edit files. `tools` is an allowlist; if it is left
   out, the subagent inherits every tool.
4. **Results come back into the main context.** Many subagents that each
   return a long report can fill the main conversation, and each subagent uses
   tokens of its own. Ask for a short, fixed report.

By default a session can run 20 subagents at once; the limit is a setting
(`CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`). A limit that high says nothing about
what a provider's rate limit or your budget allows; see
[What to avoid](#what-to-avoid).

## How agents hand work to each other
Agents do not share a memory. Each one sees only what it reads or is sent, so
the hand-off has to be written down. Three channels exist, from the most to the
least reliable:

| Channel | What passes | Notes |
|---|---|---|
| **Files in the repository** | The spec, the plan, the task list, a report | Any agent in any tool can read them, and a new session can continue from them. This is the contract of this repository: the [spec](../../agentic/spec-template.md) is the input and the [prompts](../../agentic/prompts/) point to it |
| **The delegation message and the result** | A task text down, a summary up | What a subagent receives and returns. Keep both short and fixed in form: for the implementer, branch, commit and verify output |
| **Messages between sessions or teammates** | A short text | Claude's cross-session messages arrive as plain text; an `@` mention of a file in a message is not attached. Messages count as usage like a prompt you type |

Rules that follow:

- **Put what must survive in a file.** A message is text sent to one session;
  a plan file stays in the repository for every later session.
- **Pass references, not copies.** Send the path of the spec and the branch
  name, not the text of the spec.
- **Ask for evidence in the report.** The implementer returns the command it ran
  and the exact output, so the orchestrator does not have to believe a
  description (see [the method lessons](method.md#lessons-learned)).
- **A message is not an instruction from you.** Claude is told never to ask
  another session for an action that its own session denied, and the receiving
  session applies its own permission rules to anything a message asks.

## Parallel implementers in worktrees
A Git worktree is a second working folder with its own branch and the same
history. Two implementers in two worktrees cannot overwrite each other's files.
Claude Code offers two ways to get one:

- **For a session:** `claude --worktree <name>` (or `-w`) starts a session in a
  new worktree under `.claude/worktrees/<name>/`, on a branch named
  `worktree-<name>`.
- **For a subagent:** the frontmatter line `isolation: worktree` gives each run
  of that subagent a temporary worktree. Claude Code removes it when the
  subagent finishes without changes. A worktree with changes stays until a
  periodic sweep can remove it without losing work.

Points to design for:

- **The start point.** A new worktree branches from the repository's default
  branch on the remote unless the `worktree.baseRef` setting says `"head"`. An
  implementer that must build on unmerged work needs `"head"`.
- **No dependencies.** A worktree is a fresh checkout, with no installed
  packages and none of the ignored files. The implementer runs `install.sh` in
  it, and a `.worktreeinclude` file can copy chosen ignored files into new
  worktrees.
- **Instruction files come from the main session.** A subagent in its own
  worktree takes the instruction files from the main conversation, not from
  its worktree, so a `CLAUDE.md` that differs on the worktree's branch does not apply.
- **Integration is a separate step.** Each implementer ends with a commit on
  its own branch. Merging branches is the job of the orchestrator, after the
  person agrees. The implementer role may not merge or push (see the
  [role table](agents.md#the-four-roles)).
- **Own different files.** Worktrees stop two agents from overwriting each
  other in the working folder, but two branches that edit the same file still
  conflict when they merge. In this repository one implementation is one
  folder, so tasks do not overlap. Anthropic's team guidance says the same:
  split the work so each agent owns a different set of files.
- **Verification is not parallel.** A web implementation binds a port, and a
  desktop one needs the screen. Run the verifier for one implementation at a
  time.

## Human approval gates
Every step of the [method](method.md) ends with a person. With several agents
the gate moves to the places where work joins:

| Gate | Before | What the person checks |
|---|---|---|
| 1. The plan | Any implementer starts | The task list, and that tasks touch different folders |
| 2. The merge | The orchestrator joins branches | Each diff stays inside its task, and the output of the verifier is attached |
| 3. The review | The work is accepted | The list of gaps from the reviewer, and the output of the verifier from this session |

Claude Code has tools for the gates:

- **Plan mode** (`claude --permission-mode plan`) keeps a session read-only until
  you approve its plan.
- **Permission modes and rules** decide what runs without asking. In
  `claude -p`, `--permission-mode dontAsk` denies anything not on the
  `--allowedTools` list, so a run cannot push or merge unless you allow it.
- **Hooks** apply a rule every time. The documented events include
  `SubagentStart` and `SubagentStop`, and for agent teams `TaskCreated`,
  `TaskCompleted` and `TeammateIdle`; a hook that exits with code 2 blocks the
  action and sends feedback.

Take care with agent-team plan approval: if you have not changed a teammate's
permission mode, Claude Code approves the teammate's plan as soon as the
request arrives, without the lead reviewing it. That is not a human gate.

## Worked example: Claude Code subagents
The example builds `python/cli` and `perl/cli` at the same time. The
orchestrator is the main session. Three subagent files hold the roles; an
implementer runs once per implementation, each in its own worktree.

Put the three files in `.claude/agents/` of the project. Claude Code reads
them without a restart. The format is the one on the
[agent roles page](agents.md#an-example-role-file).

`.claude/agents/implementer.md` (the only role that writes, and it works in its
own worktree):

```markdown
---
name: implementer
description: Implements one Hello World task in its own Git worktree and commits it. Use once per task.
tools: Read, Write, Edit, Glob, Grep, Bash
model: sonnet
isolation: worktree
---

You implement one task. The delegation message names the language, the
category and the spec file. Start from `docs/templates/impl/` and follow
the script contract in `CONTRIBUTING.md`.

1. Change only the files of `languages/<language>/<category>/`.
2. Run `./install.sh`, then `./build.sh` if it exists, then `./run.sh --verify`
   in that folder.
3. Commit on your own branch when the folder is finished. Do not merge and
   do not push.
4. Report the branch name, the commit hash, the exact output of
   `./run.sh --verify` and any fact you left out because you found no source.
```

`.claude/agents/verifier.md` (cannot edit, reports the script's own output):

```markdown
---
name: verifier
description: Runs scripts/verify-all.sh for one implementation and reports the exact output. Use after the implementation is on the working branch.
tools: Read, Glob, Grep, Bash
model: sonnet
---

You run one check and report it. You do not edit files.

1. Run `scripts/verify-all.sh <language>/<category>` for the one
   implementation named in the delegation message.
2. Report the command, its exit status and its last 20 lines, copied exactly.
3. If it fails, say so and stop. Do not retry with other options and do not
   explain the failure away.
```

`.claude/agents/reviewer.md` (a fresh context that did not write the code):

```markdown
---
name: reviewer
description: Reviews a diff against the spec in a fresh context. Use after verification passed.
tools: Read, Glob, Grep, Bash
model: sonnet
---

You review a change against the spec. You do not edit files.

1. Read the spec and the diff named in the delegation message.
2. For every "done when" line, say met or not met, with the file and line.
3. Check that each fact (year, designer, command) cites a source.
4. Report gaps that affect correctness first. Say "approved" only if there
   are none.
```

Fill in the [spec template](../../agentic/spec-template.md) once for each
implementation, for example `~/specs/python-cli.md` and `~/specs/perl-cli.md`.
Then start Claude Code from a working branch of the repository (not from
`develop`) and give the orchestrator this prompt, which is the one used for the
[trial](#status-of-this-page):

```text
Build two Hello World implementations, python/cli and perl/cli, from the spec
files ~/specs/python-cli.md and ~/specs/perl-cli.md.

1. Start one implementer subagent per spec, both at the same time. Each one
   works in its own worktree.
2. When both have reported a commit, merge the two branches they named into
   the current branch, one after the other, with `git merge --no-ff`.
3. Start the verifier subagent for python/cli. When it has reported, start it
   for perl/cli. Never run two verifiers at the same time.
4. Start the reviewer subagent with the spec files and the diff
   `git diff origin/develop...HEAD`.
5. Report each subagent's result and say whether `Hello, World!` was printed
   by the verifier's own run. Do not push anything.
```

In an interactive session, read the plan before step 1 and each diff before
step 2; those are gates 1 and 2. Step 5 ends with you, which is gate 3.

Run it non-interactively like this, from the working branch. The `Bash` entry
lets every subagent run shell commands; `git push` stays denied, so no
agent can publish:

```sh
claude -p "$(cat ~/prompts/orchestrator.md)" \
  --add-dir ~/specs \
  --permission-mode dontAsk \
  --max-budget-usd 10 \
  --allowedTools Agent Read Write Edit Glob Grep Bash \
  --disallowedTools "Bash(git push*)"
```

Two settings matter here. `--permission-mode dontAsk` denies every call that is
not allowed, and a subagent that meets a denial can stop and report instead of
finishing the work (see the trial below). The `.claude/settings.json` file in
the trial held `{ "worktree": { "baseRef": "head" } }`, so each implementer
branched from the working branch and not from the remote default branch.

**What the trial showed.** The run in "Status of this page" produced these
results:

| Role | Result |
|---|---|
| Two implementers, at the same time | Two commits, one per worktree (`833d9f7`, `317dae8`). Each ran `scripts/verify-all.sh` on its own folder and it passed |
| Orchestrator | Merged both branches into the working branch with `git merge --no-ff`, with no conflict |
| Verifier, one run after the other | `python/cli` and `perl/cli` each exited with status 0 and printed `1 passed, 0 failed` |
| Reviewer, fresh context | Approved `python/cli` with notes. Did **not** approve `perl/cli`: its README and scripts still said "verified in CI" with no passing run, which breaks the repository's own rule |

The reviewer's refusal is the useful result. Both implementers had passed
`run.sh --verify`; only a reader with the repository rules and no stake in
the work caught the claim that no script could check.

Three things did not go as the prompt planned:

- **The first two runs stopped at a denied command.** With an allowlist of
  named `Bash(...)` patterns, both implementers hit a denied call (a command
  chain with `cd`, a web fetch, `perldoc`), wrote no files and reported the
  denial. They did not work around it. The orchestrator also did not do their
  work, and asked for a decision. A list that is too narrow is a stop, not a
  slow start.
- **Each worktree lacked the other's work and the site packages.**
  The implementers could not run `scripts/check-language.sh` because the
  site's npm packages were not installed in their worktrees, and the link
  and table checks failed on each branch alone because each lacked the
  other's folder. Run those checks after the merge, in the working branch.
- **The verifier could not prove that its own run printed the line.**
  `verify-all.sh` writes the program's output to `.verify/<name>.log`, and the
  reviewer's later runs overwrote the logs. Ask the verifier for the
  command, the exit status and the log's timestamp, and keep the reviewer from
  running the same checks again at the same time.

An orchestrator that has the report of the verifier in front of it, and sees a
"not approved" from the reviewer, does not fix the problem itself. In the trial it
stopped and asked whether to send the `perl/cli` implementer back. That is
gate 3 working as designed.

## What to avoid
These come from building this repository with agents; they are experience, not
vendor claims. The [method page](method.md#lessons-learned) lists the single-agent
lessons. With several agents these matter most:

- **Two agents in one checkout.** Two sessions in one working folder switched
  the branch under each other. Give each agent a worktree.
- **More agents than the provider allows.** Five Opus agents at once drew
  rate-limit errors, and a run stopped with work not yet committed. Two agents
  at once is the limit in this repository, and the larger model goes only where
  it is needed.
- **Scratch files in a folder that a run deletes.** The temporary folder of a
  run was removed when the run ended. Commit after each section and keep
  notes where the run does not delete them.
- **Parallel verifiers.** Two verification runs started servers on the
  same port, and desktop runs competed for the screen, so correct programs
  failed. One verification at a time.
- **Believing a report.** When a subagent says "done", that is a description. Accept a task
  when a verifier run printed `Hello, World!` in this session.
- **A reviewer that can edit.** A reviewer that fixes what it finds has
  stopped being a reviewer. Leave `Write` and `Edit` out of its `tools`.
- **A team where one agent would do.** More agents mean more tokens and more
  hand-offs. Add a role only when it solves one of the three problems in
  [Start with one agent](#start-with-one-agent).
- **Merging without a person.** Any agent that can push can publish a mistake.
  Leave `git push` off the allowed list.

## Status of this page
Checked on 2026-11-24 on the repository's development machine (macOS Intel),
with Claude Code 2.1.314, already installed and signed in.

| Step | Status |
|---|---|
| Read the subagents, worktrees, agent teams and cross-session messaging pages and the design guidance | Done |
| Three role files, one orchestrator prompt, two implementers in parallel worktrees, two verifiers one after the other, one reviewer | Tried, passed on the third run; see the table above |
| The first two runs with a named allowlist of `Bash(...)` patterns | Tried, stopped at denied commands (see above) |
| Agent teams (`CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS`) | Not tested: experimental and not used by this page |
| Cross-session messaging | Not tested: the page states what the documentation says |
| `claude --worktree` and nested subagents | Not tested; from the documentation |
| Subagents or parallel agents in other tools | Not tested and not described |

**The trial.** A separate clone of the repository, outside the working copy,
had `languages/python/cli` and `languages/perl/cli` removed and the three role
files and the `baseRef` setting committed. The orchestrator prompt above ran
once through `claude -p` with the flags shown. It ended with exit code 0 after
7 orchestrator turns and about 2 minutes 45 seconds. Claude Code reported an
estimated cost of US$1.09 for that run, and about US$0.90 for the two earlier runs that stopped. Anthropic calls these figures estimates that can
differ from the bill. Because the removal was a commit, the implementers could
restore the old folders from Git history, so the trial shows the agents
and the hand-offs, not how they write an implementation from nothing. The
single-agent guide for [Claude Code](tools/claude-code.md#status-of-this-guide)
has that trial. The clone was deleted afterwards. Nothing was pushed.

## Sources
All pages were read on 2026-11-24.

| Claim | Source |
|---|---|
| Subagents: own context window, system prompt, tool list; what a subagent starts with; `isolation: worktree`; named subagents and messaging; nesting depth and `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH`; 20 concurrent subagents and `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`; chaining and parallel patterns; main conversation or subagents | Anthropic, Create custom subagents: <https://code.claude.com/docs/en/sub-agents.md> |
| `--worktree`, worktree path and branch name, `isolation: worktree`, clean-up, `worktree.baseRef`, fresh checkout, `.worktreeinclude`, instruction files in subagent worktrees | Anthropic, Run parallel sessions with worktrees: <https://code.claude.com/docs/en/worktrees.md> |
| Agent teams: experimental and off by default, comparison with subagents, overhead, plan approval, hooks, limits, avoid file conflicts | Anthropic, Orchestrate teams of Claude Code sessions: <https://code.claude.com/docs/en/agent-teams.md> |
| Cross-session messaging: text only, delivery, permissions stay per session | Anthropic, Message your other Claude Code sessions: <https://code.claude.com/docs/en/cross-session-messaging.md> |
| Simplest solution first; orchestrator-workers pattern (published 2024-12-19; the page notes that much of its tooling has changed since) | Anthropic, Building effective agents: <https://www.anthropic.com/research/building-effective-agents> |
| Plan mode, hooks versus prompts, parallel sessions, review with a subagent | Anthropic, Claude Code best practices: <https://code.claude.com/docs/en/best-practices.md> |

The gates, the "what to avoid" list and the worked example are
recommendations and experience of this project and have no external source.
